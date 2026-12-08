.intel_syntax noprefix
.section .rodata
.Llit_0:
  .quad 18
  .ascii "rt_obs_state_level"
.Llit_1:
  .quad 15
  .ascii "rt_obs_state_fd"
.Llit_2:
  .quad 16
  .ascii "rt_obs_state_pid"
.Llit_3:
  .quad 16
  .ascii "rt_obs_state_seq"
.Llit_4:
  .quad 18
  .ascii "rt_obs_state_spans"
.Llit_5:
  .quad 17
  .ascii "rt_obs_state_line"
.Llit_6:
  .quad 22
  .ascii "rt_obs_state_sample_on"
.Llit_7:
  .quad 24
  .ascii "rt_obs_state_sample_seen"
.Llit_8:
  .quad 24
  .ascii "rt_obs_state_sample_ring"
.Llit_9:
  .quad 25
  .ascii "rt_obs_state_sample_timer"
.Llit_10:
  .quad 23
  .ascii "rt_obs_state_sample_act"
.Llit_11:
  .quad 17
  .ascii "rt_obs_state_path"
.Llit_12:
  .quad 8
  .ascii "VUNA_OBS"
.Llit_13:
  .quad 13
  .ascii "VUNA_OBS_FILE"
.Llit_14:
  .quad 12
  .ascii "VUNA_OBS_DIR"
.Llit_15:
  .quad 41
  .ascii "{\"ph\":\"M\",\"name\":\"vuna.obs.schema\",\"pid\":"
.Llit_16:
  .quad 7
  .ascii ",\"tid\":"
.Llit_17:
  .quad 39
  .ascii ",\"args\":{\"schema\":\"vuna-obs 1\",\"level\":"
.Llit_18:
  .quad 3
  .ascii "}}\012"
.Llit_19:
  .quad 15
  .ascii "{\"ph\":\"i\",\"ts\":"
.Llit_20:
  .quad 15
  .ascii "{\"ph\":\"C\",\"ts\":"
.Llit_21:
  .quad 15
  .ascii "{\"ph\":\"X\",\"ts\":"
.Llit_22:
  .quad 7
  .ascii ",\"pid\":"
.Llit_23:
  .quad 9
  .ascii ",\"name\":\""
.Llit_24:
  .quad 21
  .ascii "\",\"cat\":\"vuna.mark\"}\012"
.Llit_25:
  .quad 39
  .ascii "\",\"cat\":\"vuna.counter\",\"args\":{\"value\":"
.Llit_26:
  .quad 9
  .ascii "\",\"cat\":\""
.Llit_27:
  .quad 8
  .ascii "\",\"dur\":"
.Llit_28:
  .quad 2
  .ascii "}\012"
.Llit_29:
  .quad 16
  .ascii ",\"args\":{\"def\":\""
.Llit_30:
  .quad 4
  .ascii "\"}}\012"
.Llit_31:
  .quad 6
  .ascii "/vuna-"
.Llit_32:
  .quad 6
  .ascii ".jsonl"
.Llit_33:
  .quad 16
  .ascii "0123456789abcdef"
.Llit_34:
  .quad 17
  .ascii "VUNA_OBS_INTERVAL"
.Llit_35:
  .quad 15
  .ascii "VUNA_OBS_SAMPLE"
.Llit_36:
  .quad 44
  .ascii ",\"name\":\"vuna.sample.cpu\",\"args\":{\"stack\":[\""
.Llit_37:
  .quad 12
  .ascii "\"],\"domain\":"
.Llit_38:
  .quad 50
  .ascii ",\"name\":\"vuna.counter.sample.cpu\",\"args\":{\"value\":"
.Llit_39:
  .quad 66
  .ascii ",\"name\":\"vuna.mark.obs.sample.mem.unavailable\",\"cat\":\"vuna.mark\"}\012"
.Llit_40:
  .quad 8
  .ascii "rt_data_"
.Llit_41:
  .quad 13
  .ascii "obs.env.level"
.Llit_42:
  .quad 12
  .ascii "obs.env.file"
.Llit_43:
  .quad 11
  .ascii "obs.env.dir"
.Llit_44:
  .quad 13
  .ascii "obs.meta.head"
.Llit_45:
  .quad 7
  .ascii "obs.tid"
.Llit_46:
  .quad 13
  .ascii "obs.meta.args"
.Llit_47:
  .quad 12
  .ascii "obs.meta.end"
.Llit_48:
  .quad 13
  .ascii "obs.mark.head"
.Llit_49:
  .quad 16
  .ascii "obs.counter.head"
.Llit_50:
  .quad 13
  .ascii "obs.span.head"
.Llit_51:
  .quad 7
  .ascii "obs.pid"
.Llit_52:
  .quad 8
  .ascii "obs.name"
.Llit_53:
  .quad 12
  .ascii "obs.mark.cat"
.Llit_54:
  .quad 15
  .ascii "obs.counter.cat"
.Llit_55:
  .quad 15
  .ascii "obs.counter.end"
.Llit_56:
  .quad 7
  .ascii "obs.cat"
.Llit_57:
  .quad 7
  .ascii "obs.dur"
.Llit_58:
  .quad 12
  .ascii "obs.span.end"
.Llit_59:
  .quad 12
  .ascii "obs.lab.args"
.Llit_60:
  .quad 11
  .ascii "obs.lab.end"
.Llit_61:
  .quad 14
  .ascii "obs.slash.vuna"
.Llit_62:
  .quad 9
  .ascii "obs.jsonl"
.Llit_63:
  .quad 7
  .ascii "obs.hex"
.Llit_64:
  .quad 16
  .ascii "obs.env.interval"
.Llit_65:
  .quad 14
  .ascii "obs.env.sample"
.Llit_66:
  .quad 15
  .ascii "obs.sample.name"
.Llit_67:
  .quad 14
  .ascii "obs.sample.mid"
.Llit_68:
  .quad 14
  .ascii "obs.sample.end"
.Llit_69:
  .quad 18
  .ascii "obs.sample.counter"
.Llit_70:
  .quad 10
  .ascii "obs.mem.na"
.Llit_71:
  .quad 9
  .ascii "obs_write"
.Llit_72:
  .quad 3
  .ascii "rt_"
.Llit_73:
  .quad 23
  .ascii "block_begin_if_parallel"
.Llit_74:
  .quad 3
  .ascii "sub"
.Llit_75:
  .quad 3
  .ascii "jle"
.Llit_76:
  .quad 16
  .ascii ".Lrt_obs_wr_done"
.Llit_77:
  .quad 5
  .ascii "write"
.Llit_78:
  .quad 21
  .ascii "block_end_if_parallel"
.Llit_79:
  .quad 7
  .ascii "obs_esc"
.Llit_80:
  .quad 13
  .ascii ".Lrt_esc_loop"
.Llit_81:
  .quad 2
  .ascii "jz"
.Llit_82:
  .quad 13
  .ascii ".Lrt_esc_done"
.Llit_83:
  .quad 3
  .ascii "add"
.Llit_84:
  .quad 3
  .ascii "jge"
.Llit_85:
  .quad 2
  .ascii "je"
.Llit_86:
  .quad 14
  .ascii ".Lrt_esc_quote"
.Llit_87:
  .quad 14
  .ascii ".Lrt_esc_slash"
.Llit_88:
  .quad 11
  .ascii ".Lrt_esc_nl"
.Llit_89:
  .quad 11
  .ascii ".Lrt_esc_cr"
.Llit_90:
  .quad 12
  .ascii ".Lrt_esc_tab"
.Llit_91:
  .quad 2
  .ascii "jl"
.Llit_92:
  .quad 13
  .ascii ".Lrt_esc_ctrl"
.Llit_93:
  .quad 13
  .ascii ".Lrt_esc_next"
.Llit_94:
  .quad 3
  .ascii "shr"
.Llit_95:
  .quad 3
  .ascii "and"
.Llit_96:
  .quad 9
  .ascii "obs_level"
.Llit_97:
  .quad 3
  .ascii "jnz"
.Llit_98:
  .quad 18
  .ascii ".Lrt_obs_lv_cached"
.Llit_99:
  .quad 10
  .ascii "env_lookup"
.Llit_100:
  .quad 15
  .ascii ".Lrt_obs_lv_off"
.Llit_101:
  .quad 9
  .ascii "parse_u64"
.Llit_102:
  .quad 17
  .ascii ".Lrt_obs_lv_store"
.Llit_103:
  .quad 3
  .ascii "xor"
.Llit_104:
  .quad 6
  .ascii "getpid"
.Llit_105:
  .quad 8
  .ascii "obs_path"
.Llit_106:
  .quad 17
  .ascii ".Lrt_obs_path_dir"
.Llit_107:
  .quad 8
  .ascii "c_strcpy"
.Llit_108:
  .quad 18
  .ascii ".Lrt_obs_path_none"
.Llit_109:
  .quad 7
  .ascii "mkdirat"
.Llit_110:
  .quad 10
  .ascii "u64_to_dec"
.Llit_111:
  .quad 8
  .ascii "obs_meta"
.Llit_112:
  .quad 8
  .ascii "obs_sink"
.Llit_113:
  .quad 18
  .ascii ".Lrt_obs_sink_zero"
.Llit_114:
  .quad 20
  .ascii ".Lrt_obs_sink_cached"
.Llit_115:
  .quad 17
  .ascii ".Lrt_obs_sink_off"
.Llit_116:
  .quad 6
  .ascii "openat"
.Llit_117:
  .quad 18
  .ascii ".Lrt_obs_sink_done"
.Llit_118:
  .quad 8
  .ascii "obs_mark"
.Llit_119:
  .quad 18
  .ascii ".Lrt_obs_mark_zero"
.Llit_120:
  .quad 6
  .ascii "now_us"
.Llit_121:
  .quad 12
  .ascii "obs_name_put"
.Llit_122:
  .quad 11
  .ascii "obs_counter"
.Llit_123:
  .quad 17
  .ascii ".Lrt_obs_cnt_zero"
.Llit_124:
  .quad 14
  .ascii "obs_span_begin"
.Llit_125:
  .quad 16
  .ascii ".Lrt_obs_sb_zero"
.Llit_126:
  .quad 3
  .ascii "shl"
.Llit_127:
  .quad 12
  .ascii "obs_span_end"
.Llit_128:
  .quad 16
  .ascii ".Lrt_obs_se_zero"
.Llit_129:
  .quad 15
  .ascii ".Lrt_obs_se_dur"
.Llit_130:
  .quad 17
  .ascii ".Lrt_obs_se_nolab"
.Llit_131:
  .quad 12
  .ascii "obs_span_run"
.Llit_132:
  .quad 16
  .ascii ".Lrt_obs_sp_call"
.Llit_133:
  .quad 16
  .ascii "obs_span_lab_run"
.Llit_134:
  .quad 17
  .ascii ".Lrt_obs_spl_call"
.Llit_135:
  .quad 19
  .ascii ".Lrt_obs_spl_no_lab"
.Llit_136:
  .quad 7
  .ascii "obs_hex"
.Llit_137:
  .quad 17
  .ascii ".Lrt_obs_hex_loop"
.Llit_138:
  .quad 10
  .ascii "obs_mem_na"
.Llit_139:
  .quad 16
  .ascii ".Lrt_obs_na_zero"
.Llit_140:
  .quad 11
  .ascii "obs_sigprof"
.Llit_141:
  .quad 17
  .ascii ".Lrt_obs_sig_done"
.Llit_142:
  .quad 18
  .ascii ".Lrt_obs_sig_retry"
.Llit_143:
  .quad 3
  .ascii "jne"
.Llit_144:
  .quad 16
  .ascii "obs_sample_start"
.Llit_145:
  .quad 16
  .ascii ".Lrt_obs_ss_zero"
.Llit_146:
  .quad 15
  .ascii ".Lrt_obs_ss_env"
.Llit_147:
  .quad 15
  .ascii ".Lrt_obs_ss_cpu"
.Llit_148:
  .quad 15
  .ascii ".Lrt_obs_ss_mem"
.Llit_149:
  .quad 2
  .ascii "jg"
.Llit_150:
  .quad 17
  .ascii ".Lrt_obs_ss_iv_ok"
.Llit_151:
  .quad 22
  .ascii ".Lrt_obs_ss_iv_default"
.Llit_152:
  .quad 14
  .ascii "sigreturn_stub"
.Llit_153:
  .quad 12
  .ascii "rt_sigaction"
.Llit_154:
  .quad 9
  .ascii "setitimer"
.Llit_155:
  .quad 15
  .ascii "obs_sample_stop"
.Llit_156:
  .quad 17
  .ascii ".Lrt_obs_sst_zero"
.Llit_157:
  .quad 19
  .ascii ".Lrt_obs_sst_cap_ok"
.Llit_158:
  .quad 17
  .ascii ".Lrt_obs_sst_loop"
.Llit_159:
  .quad 20
  .ascii ".Lrt_obs_sst_counter"
.section .text
.globl vuna_Vuna_x46_Target_x46_Native_x46_ObsRuntime_x46_obsLevelLabel
vuna_Vuna_x46_Target_x46_Native_x46_ObsRuntime_x46_obsLevelLabel:
  lea rax, [rip + .Llit_0]
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_ObsRuntime_x46_obsFdLabel
vuna_Vuna_x46_Target_x46_Native_x46_ObsRuntime_x46_obsFdLabel:
  lea rax, [rip + .Llit_1]
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_ObsRuntime_x46_obsPidLabel
vuna_Vuna_x46_Target_x46_Native_x46_ObsRuntime_x46_obsPidLabel:
  lea rax, [rip + .Llit_2]
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_ObsRuntime_x46_obsSeqLabel
vuna_Vuna_x46_Target_x46_Native_x46_ObsRuntime_x46_obsSeqLabel:
  lea rax, [rip + .Llit_3]
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_ObsRuntime_x46_obsSpansLabel
vuna_Vuna_x46_Target_x46_Native_x46_ObsRuntime_x46_obsSpansLabel:
  lea rax, [rip + .Llit_4]
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_ObsRuntime_x46_obsSpanSlots
vuna_Vuna_x46_Target_x46_Native_x46_ObsRuntime_x46_obsSpanSlots:
  mov rax, 256
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_ObsRuntime_x46_obsSpanSlotBytes
vuna_Vuna_x46_Target_x46_Native_x46_ObsRuntime_x46_obsSpanSlotBytes:
  mov rax, 32
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_ObsRuntime_x46_obsLineLabel
vuna_Vuna_x46_Target_x46_Native_x46_ObsRuntime_x46_obsLineLabel:
  lea rax, [rip + .Llit_5]
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_ObsRuntime_x46_obsLineBytes
vuna_Vuna_x46_Target_x46_Native_x46_ObsRuntime_x46_obsLineBytes:
  mov rax, 4096
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_ObsRuntime_x46_obsSampleOnLabel
vuna_Vuna_x46_Target_x46_Native_x46_ObsRuntime_x46_obsSampleOnLabel:
  lea rax, [rip + .Llit_6]
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_ObsRuntime_x46_obsSampleSeenLabel
vuna_Vuna_x46_Target_x46_Native_x46_ObsRuntime_x46_obsSampleSeenLabel:
  lea rax, [rip + .Llit_7]
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_ObsRuntime_x46_obsSampleRingLabel
vuna_Vuna_x46_Target_x46_Native_x46_ObsRuntime_x46_obsSampleRingLabel:
  lea rax, [rip + .Llit_8]
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_ObsRuntime_x46_obsSampleSlots
vuna_Vuna_x46_Target_x46_Native_x46_ObsRuntime_x46_obsSampleSlots:
  mov rax, 4096
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_ObsRuntime_x46_obsSampleTimerLabel
vuna_Vuna_x46_Target_x46_Native_x46_ObsRuntime_x46_obsSampleTimerLabel:
  lea rax, [rip + .Llit_9]
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_ObsRuntime_x46_obsSampleActLabel
vuna_Vuna_x46_Target_x46_Native_x46_ObsRuntime_x46_obsSampleActLabel:
  lea rax, [rip + .Llit_10]
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_ObsRuntime_x46_obsPathLabel
vuna_Vuna_x46_Target_x46_Native_x46_ObsRuntime_x46_obsPathLabel:
  lea rax, [rip + .Llit_11]
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_ObsRuntime_x46_nul
vuna_Vuna_x46_Target_x46_Native_x46_ObsRuntime_x46_nul:
  push rbp
  mov rbp, rsp
  sub rsp, 48
  mov qword ptr [rbp-8], 0
  mov rax, 0
  mov qword ptr [rbp-16], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-24], rax
  call rt_alloc32
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-16]
  mov rdx, [rbp-32]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-24]
  mov rdx, [rbp-32]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-40], rax
  mov rdi, rax
  mov rsp, rbp
  pop rbp
  jmp rt_strPack
.globl vuna_Vuna_x46_Target_x46_Native_x46_ObsRuntime_x46_envLevelKey
vuna_Vuna_x46_Target_x46_Native_x46_ObsRuntime_x46_envLevelKey:
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  lea rax, [rip + .Llit_12]
  mov qword ptr [rbp-16], rax
  mov rax, [rip + rt_caf_Vuna_x46_Target_x46_Native_x46_ObsRuntime_x46_nul]
  mov qword ptr [rbp-24], rax
  mov rdi, [rbp-16]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp rt_str_concat
.globl vuna_Vuna_x46_Target_x46_Native_x46_ObsRuntime_x46_envFileKey
vuna_Vuna_x46_Target_x46_Native_x46_ObsRuntime_x46_envFileKey:
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  lea rax, [rip + .Llit_13]
  mov qword ptr [rbp-16], rax
  mov rax, [rip + rt_caf_Vuna_x46_Target_x46_Native_x46_ObsRuntime_x46_nul]
  mov qword ptr [rbp-24], rax
  mov rdi, [rbp-16]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp rt_str_concat
.globl vuna_Vuna_x46_Target_x46_Native_x46_ObsRuntime_x46_envDirKey
vuna_Vuna_x46_Target_x46_Native_x46_ObsRuntime_x46_envDirKey:
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  lea rax, [rip + .Llit_14]
  mov qword ptr [rbp-16], rax
  mov rax, [rip + rt_caf_Vuna_x46_Target_x46_Native_x46_ObsRuntime_x46_nul]
  mov qword ptr [rbp-24], rax
  mov rdi, [rbp-16]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp rt_str_concat
.globl vuna_Vuna_x46_Target_x46_Native_x46_ObsRuntime_x46_fragMetaHead
vuna_Vuna_x46_Target_x46_Native_x46_ObsRuntime_x46_fragMetaHead:
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  lea rax, [rip + .Llit_15]
  mov qword ptr [rbp-16], rax
  mov rax, [rip + rt_caf_Vuna_x46_Target_x46_Native_x46_ObsRuntime_x46_nul]
  mov qword ptr [rbp-24], rax
  mov rdi, [rbp-16]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp rt_str_concat
.globl vuna_Vuna_x46_Target_x46_Native_x46_ObsRuntime_x46_fragTid
vuna_Vuna_x46_Target_x46_Native_x46_ObsRuntime_x46_fragTid:
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  lea rax, [rip + .Llit_16]
  mov qword ptr [rbp-16], rax
  mov rax, [rip + rt_caf_Vuna_x46_Target_x46_Native_x46_ObsRuntime_x46_nul]
  mov qword ptr [rbp-24], rax
  mov rdi, [rbp-16]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp rt_str_concat
.globl vuna_Vuna_x46_Target_x46_Native_x46_ObsRuntime_x46_fragMetaArgs
vuna_Vuna_x46_Target_x46_Native_x46_ObsRuntime_x46_fragMetaArgs:
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  lea rax, [rip + .Llit_17]
  mov qword ptr [rbp-16], rax
  mov rax, [rip + rt_caf_Vuna_x46_Target_x46_Native_x46_ObsRuntime_x46_nul]
  mov qword ptr [rbp-24], rax
  mov rdi, [rbp-16]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp rt_str_concat
.globl vuna_Vuna_x46_Target_x46_Native_x46_ObsRuntime_x46_fragMetaEnd
vuna_Vuna_x46_Target_x46_Native_x46_ObsRuntime_x46_fragMetaEnd:
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  lea rax, [rip + .Llit_18]
  mov qword ptr [rbp-16], rax
  mov rax, [rip + rt_caf_Vuna_x46_Target_x46_Native_x46_ObsRuntime_x46_nul]
  mov qword ptr [rbp-24], rax
  mov rdi, [rbp-16]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp rt_str_concat
.globl vuna_Vuna_x46_Target_x46_Native_x46_ObsRuntime_x46_fragMarkHead
vuna_Vuna_x46_Target_x46_Native_x46_ObsRuntime_x46_fragMarkHead:
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  lea rax, [rip + .Llit_19]
  mov qword ptr [rbp-16], rax
  mov rax, [rip + rt_caf_Vuna_x46_Target_x46_Native_x46_ObsRuntime_x46_nul]
  mov qword ptr [rbp-24], rax
  mov rdi, [rbp-16]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp rt_str_concat
.globl vuna_Vuna_x46_Target_x46_Native_x46_ObsRuntime_x46_fragCounterHead
vuna_Vuna_x46_Target_x46_Native_x46_ObsRuntime_x46_fragCounterHead:
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  lea rax, [rip + .Llit_20]
  mov qword ptr [rbp-16], rax
  mov rax, [rip + rt_caf_Vuna_x46_Target_x46_Native_x46_ObsRuntime_x46_nul]
  mov qword ptr [rbp-24], rax
  mov rdi, [rbp-16]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp rt_str_concat
.globl vuna_Vuna_x46_Target_x46_Native_x46_ObsRuntime_x46_fragSpanHead
vuna_Vuna_x46_Target_x46_Native_x46_ObsRuntime_x46_fragSpanHead:
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  lea rax, [rip + .Llit_21]
  mov qword ptr [rbp-16], rax
  mov rax, [rip + rt_caf_Vuna_x46_Target_x46_Native_x46_ObsRuntime_x46_nul]
  mov qword ptr [rbp-24], rax
  mov rdi, [rbp-16]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp rt_str_concat
.globl vuna_Vuna_x46_Target_x46_Native_x46_ObsRuntime_x46_fragPid
vuna_Vuna_x46_Target_x46_Native_x46_ObsRuntime_x46_fragPid:
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  lea rax, [rip + .Llit_22]
  mov qword ptr [rbp-16], rax
  mov rax, [rip + rt_caf_Vuna_x46_Target_x46_Native_x46_ObsRuntime_x46_nul]
  mov qword ptr [rbp-24], rax
  mov rdi, [rbp-16]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp rt_str_concat
.globl vuna_Vuna_x46_Target_x46_Native_x46_ObsRuntime_x46_fragName
vuna_Vuna_x46_Target_x46_Native_x46_ObsRuntime_x46_fragName:
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  lea rax, [rip + .Llit_23]
  mov qword ptr [rbp-16], rax
  mov rax, [rip + rt_caf_Vuna_x46_Target_x46_Native_x46_ObsRuntime_x46_nul]
  mov qword ptr [rbp-24], rax
  mov rdi, [rbp-16]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp rt_str_concat
.globl vuna_Vuna_x46_Target_x46_Native_x46_ObsRuntime_x46_fragMarkCat
vuna_Vuna_x46_Target_x46_Native_x46_ObsRuntime_x46_fragMarkCat:
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  lea rax, [rip + .Llit_24]
  mov qword ptr [rbp-16], rax
  mov rax, [rip + rt_caf_Vuna_x46_Target_x46_Native_x46_ObsRuntime_x46_nul]
  mov qword ptr [rbp-24], rax
  mov rdi, [rbp-16]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp rt_str_concat
.globl vuna_Vuna_x46_Target_x46_Native_x46_ObsRuntime_x46_fragCounterCat
vuna_Vuna_x46_Target_x46_Native_x46_ObsRuntime_x46_fragCounterCat:
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  lea rax, [rip + .Llit_25]
  mov qword ptr [rbp-16], rax
  mov rax, [rip + rt_caf_Vuna_x46_Target_x46_Native_x46_ObsRuntime_x46_nul]
  mov qword ptr [rbp-24], rax
  mov rdi, [rbp-16]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp rt_str_concat
.globl vuna_Vuna_x46_Target_x46_Native_x46_ObsRuntime_x46_fragCounterEnd
vuna_Vuna_x46_Target_x46_Native_x46_ObsRuntime_x46_fragCounterEnd:
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  lea rax, [rip + .Llit_18]
  mov qword ptr [rbp-16], rax
  mov rax, [rip + rt_caf_Vuna_x46_Target_x46_Native_x46_ObsRuntime_x46_nul]
  mov qword ptr [rbp-24], rax
  mov rdi, [rbp-16]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp rt_str_concat
.globl vuna_Vuna_x46_Target_x46_Native_x46_ObsRuntime_x46_fragCat
vuna_Vuna_x46_Target_x46_Native_x46_ObsRuntime_x46_fragCat:
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  lea rax, [rip + .Llit_26]
  mov qword ptr [rbp-16], rax
  mov rax, [rip + rt_caf_Vuna_x46_Target_x46_Native_x46_ObsRuntime_x46_nul]
  mov qword ptr [rbp-24], rax
  mov rdi, [rbp-16]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp rt_str_concat
.globl vuna_Vuna_x46_Target_x46_Native_x46_ObsRuntime_x46_fragDur
vuna_Vuna_x46_Target_x46_Native_x46_ObsRuntime_x46_fragDur:
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  lea rax, [rip + .Llit_27]
  mov qword ptr [rbp-16], rax
  mov rax, [rip + rt_caf_Vuna_x46_Target_x46_Native_x46_ObsRuntime_x46_nul]
  mov qword ptr [rbp-24], rax
  mov rdi, [rbp-16]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp rt_str_concat
.globl vuna_Vuna_x46_Target_x46_Native_x46_ObsRuntime_x46_fragSpanEnd
vuna_Vuna_x46_Target_x46_Native_x46_ObsRuntime_x46_fragSpanEnd:
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  lea rax, [rip + .Llit_28]
  mov qword ptr [rbp-16], rax
  mov rax, [rip + rt_caf_Vuna_x46_Target_x46_Native_x46_ObsRuntime_x46_nul]
  mov qword ptr [rbp-24], rax
  mov rdi, [rbp-16]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp rt_str_concat
.globl vuna_Vuna_x46_Target_x46_Native_x46_ObsRuntime_x46_fragLabArgs
vuna_Vuna_x46_Target_x46_Native_x46_ObsRuntime_x46_fragLabArgs:
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  lea rax, [rip + .Llit_29]
  mov qword ptr [rbp-16], rax
  mov rax, [rip + rt_caf_Vuna_x46_Target_x46_Native_x46_ObsRuntime_x46_nul]
  mov qword ptr [rbp-24], rax
  mov rdi, [rbp-16]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp rt_str_concat
.globl vuna_Vuna_x46_Target_x46_Native_x46_ObsRuntime_x46_fragLabEnd
vuna_Vuna_x46_Target_x46_Native_x46_ObsRuntime_x46_fragLabEnd:
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  lea rax, [rip + .Llit_30]
  mov qword ptr [rbp-16], rax
  mov rax, [rip + rt_caf_Vuna_x46_Target_x46_Native_x46_ObsRuntime_x46_nul]
  mov qword ptr [rbp-24], rax
  mov rdi, [rbp-16]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp rt_str_concat
.globl vuna_Vuna_x46_Target_x46_Native_x46_ObsRuntime_x46_fragSlashVuna
vuna_Vuna_x46_Target_x46_Native_x46_ObsRuntime_x46_fragSlashVuna:
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  lea rax, [rip + .Llit_31]
  mov qword ptr [rbp-16], rax
  mov rax, [rip + rt_caf_Vuna_x46_Target_x46_Native_x46_ObsRuntime_x46_nul]
  mov qword ptr [rbp-24], rax
  mov rdi, [rbp-16]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp rt_str_concat
.globl vuna_Vuna_x46_Target_x46_Native_x46_ObsRuntime_x46_fragJsonl
vuna_Vuna_x46_Target_x46_Native_x46_ObsRuntime_x46_fragJsonl:
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  lea rax, [rip + .Llit_32]
  mov qword ptr [rbp-16], rax
  mov rax, [rip + rt_caf_Vuna_x46_Target_x46_Native_x46_ObsRuntime_x46_nul]
  mov qword ptr [rbp-24], rax
  mov rdi, [rbp-16]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp rt_str_concat
.globl vuna_Vuna_x46_Target_x46_Native_x46_ObsRuntime_x46_hexDigits
vuna_Vuna_x46_Target_x46_Native_x46_ObsRuntime_x46_hexDigits:
  lea rax, [rip + .Llit_33]
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_ObsRuntime_x46_envIntervalKey
vuna_Vuna_x46_Target_x46_Native_x46_ObsRuntime_x46_envIntervalKey:
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  lea rax, [rip + .Llit_34]
  mov qword ptr [rbp-16], rax
  mov rax, [rip + rt_caf_Vuna_x46_Target_x46_Native_x46_ObsRuntime_x46_nul]
  mov qword ptr [rbp-24], rax
  mov rdi, [rbp-16]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp rt_str_concat
.globl vuna_Vuna_x46_Target_x46_Native_x46_ObsRuntime_x46_envSampleKey
vuna_Vuna_x46_Target_x46_Native_x46_ObsRuntime_x46_envSampleKey:
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  lea rax, [rip + .Llit_35]
  mov qword ptr [rbp-16], rax
  mov rax, [rip + rt_caf_Vuna_x46_Target_x46_Native_x46_ObsRuntime_x46_nul]
  mov qword ptr [rbp-24], rax
  mov rdi, [rbp-16]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp rt_str_concat
.globl vuna_Vuna_x46_Target_x46_Native_x46_ObsRuntime_x46_fragSampleName
vuna_Vuna_x46_Target_x46_Native_x46_ObsRuntime_x46_fragSampleName:
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  lea rax, [rip + .Llit_36]
  mov qword ptr [rbp-16], rax
  mov rax, [rip + rt_caf_Vuna_x46_Target_x46_Native_x46_ObsRuntime_x46_nul]
  mov qword ptr [rbp-24], rax
  mov rdi, [rbp-16]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp rt_str_concat
.globl vuna_Vuna_x46_Target_x46_Native_x46_ObsRuntime_x46_fragSampleMid
vuna_Vuna_x46_Target_x46_Native_x46_ObsRuntime_x46_fragSampleMid:
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  lea rax, [rip + .Llit_37]
  mov qword ptr [rbp-16], rax
  mov rax, [rip + rt_caf_Vuna_x46_Target_x46_Native_x46_ObsRuntime_x46_nul]
  mov qword ptr [rbp-24], rax
  mov rdi, [rbp-16]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp rt_str_concat
.globl vuna_Vuna_x46_Target_x46_Native_x46_ObsRuntime_x46_fragSampleEnd
vuna_Vuna_x46_Target_x46_Native_x46_ObsRuntime_x46_fragSampleEnd:
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  lea rax, [rip + .Llit_18]
  mov qword ptr [rbp-16], rax
  mov rax, [rip + rt_caf_Vuna_x46_Target_x46_Native_x46_ObsRuntime_x46_nul]
  mov qword ptr [rbp-24], rax
  mov rdi, [rbp-16]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp rt_str_concat
.globl vuna_Vuna_x46_Target_x46_Native_x46_ObsRuntime_x46_fragSampleCounter
vuna_Vuna_x46_Target_x46_Native_x46_ObsRuntime_x46_fragSampleCounter:
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  lea rax, [rip + .Llit_38]
  mov qword ptr [rbp-16], rax
  mov rax, [rip + rt_caf_Vuna_x46_Target_x46_Native_x46_ObsRuntime_x46_nul]
  mov qword ptr [rbp-24], rax
  mov rdi, [rbp-16]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp rt_str_concat
.globl vuna_Vuna_x46_Target_x46_Native_x46_ObsRuntime_x46_fragMemNa
vuna_Vuna_x46_Target_x46_Native_x46_ObsRuntime_x46_fragMemNa:
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  lea rax, [rip + .Llit_39]
  mov qword ptr [rbp-16], rax
  mov rax, [rip + rt_caf_Vuna_x46_Target_x46_Native_x46_ObsRuntime_x46_nul]
  mov qword ptr [rbp-24], rax
  mov rdi, [rbp-16]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp rt_str_concat
.globl vuna_Vuna_x46_Target_x46_Native_x46_ObsRuntime_x46_obsRodata
vuna_Vuna_x46_Target_x46_Native_x46_ObsRuntime_x46_obsRodata:
  push rbp
  mov rbp, rsp
  sub rsp, 2656
  mov qword ptr [rbp-8], 0
  lea rax, [rip + .Llit_40]
  mov qword ptr [rbp-16], rax
  lea rax, [rip + .Llit_41]
  mov qword ptr [rbp-24], rax
  mov rdi, rax
  call rt_strUnpack
  mov qword ptr [rbp-32], rax
  mov rdi, rax
  call vuna_Base_x46_Data_x46_List_x46_concatMap_x36_s9180
  mov qword ptr [rbp-40], rax
  mov rdi, rax
  call rt_strPack
  mov qword ptr [rbp-48], rax
  mov rdi, [rbp-16]
  mov rsi, rax
  call rt_str_concat
  mov qword ptr [rbp-56], rax
  mov rax, [rip + rt_caf_Vuna_x46_Target_x46_Native_x46_ObsRuntime_x46_envLevelKey]
  mov qword ptr [rbp-64], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-56]
  mov rdx, [rbp-72]
  mov qword ptr [rdx], rax
  mov rax, [rbp-64]
  mov rdx, [rbp-72]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-80], rdx
  lea rax, [rip + .Llit_40]
  mov qword ptr [rbp-88], rax
  lea rax, [rip + .Llit_42]
  mov qword ptr [rbp-96], rax
  mov rdi, rax
  call rt_strUnpack
  mov qword ptr [rbp-104], rax
  mov rdi, rax
  call vuna_Base_x46_Data_x46_List_x46_concatMap_x36_s9180
  mov qword ptr [rbp-112], rax
  mov rdi, rax
  call rt_strPack
  mov qword ptr [rbp-120], rax
  mov rdi, [rbp-88]
  mov rsi, rax
  call rt_str_concat
  mov qword ptr [rbp-128], rax
  mov rax, [rip + rt_caf_Vuna_x46_Target_x46_Native_x46_ObsRuntime_x46_envFileKey]
  mov qword ptr [rbp-136], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-144], rax
  mov rax, [rbp-128]
  mov rdx, [rbp-144]
  mov qword ptr [rdx], rax
  mov rax, [rbp-136]
  mov rdx, [rbp-144]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-152], rdx
  lea rax, [rip + .Llit_40]
  mov qword ptr [rbp-160], rax
  lea rax, [rip + .Llit_43]
  mov qword ptr [rbp-168], rax
  mov rdi, rax
  call rt_strUnpack
  mov qword ptr [rbp-176], rax
  mov rdi, rax
  call vuna_Base_x46_Data_x46_List_x46_concatMap_x36_s9180
  mov qword ptr [rbp-184], rax
  mov rdi, rax
  call rt_strPack
  mov qword ptr [rbp-192], rax
  mov rdi, [rbp-160]
  mov rsi, rax
  call rt_str_concat
  mov qword ptr [rbp-200], rax
  mov rax, [rip + rt_caf_Vuna_x46_Target_x46_Native_x46_ObsRuntime_x46_envDirKey]
  mov qword ptr [rbp-208], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-216], rax
  mov rax, [rbp-200]
  mov rdx, [rbp-216]
  mov qword ptr [rdx], rax
  mov rax, [rbp-208]
  mov rdx, [rbp-216]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-224], rdx
  lea rax, [rip + .Llit_40]
  mov qword ptr [rbp-232], rax
  lea rax, [rip + .Llit_44]
  mov qword ptr [rbp-240], rax
  mov rdi, rax
  call rt_strUnpack
  mov qword ptr [rbp-248], rax
  mov rdi, rax
  call vuna_Base_x46_Data_x46_List_x46_concatMap_x36_s9180
  mov qword ptr [rbp-256], rax
  mov rdi, rax
  call rt_strPack
  mov qword ptr [rbp-264], rax
  mov rdi, [rbp-232]
  mov rsi, rax
  call rt_str_concat
  mov qword ptr [rbp-272], rax
  mov rax, [rip + rt_caf_Vuna_x46_Target_x46_Native_x46_ObsRuntime_x46_fragMetaHead]
  mov qword ptr [rbp-280], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-288], rax
  mov rax, [rbp-272]
  mov rdx, [rbp-288]
  mov qword ptr [rdx], rax
  mov rax, [rbp-280]
  mov rdx, [rbp-288]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-296], rdx
  lea rax, [rip + .Llit_40]
  mov qword ptr [rbp-304], rax
  lea rax, [rip + .Llit_45]
  mov qword ptr [rbp-312], rax
  mov rdi, rax
  call rt_strUnpack
  mov qword ptr [rbp-320], rax
  mov rdi, rax
  call vuna_Base_x46_Data_x46_List_x46_concatMap_x36_s9180
  mov qword ptr [rbp-328], rax
  mov rdi, rax
  call rt_strPack
  mov qword ptr [rbp-336], rax
  mov rdi, [rbp-304]
  mov rsi, rax
  call rt_str_concat
  mov qword ptr [rbp-344], rax
  mov rax, [rip + rt_caf_Vuna_x46_Target_x46_Native_x46_ObsRuntime_x46_fragTid]
  mov qword ptr [rbp-352], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-360], rax
  mov rax, [rbp-344]
  mov rdx, [rbp-360]
  mov qword ptr [rdx], rax
  mov rax, [rbp-352]
  mov rdx, [rbp-360]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-368], rdx
  lea rax, [rip + .Llit_40]
  mov qword ptr [rbp-376], rax
  lea rax, [rip + .Llit_46]
  mov qword ptr [rbp-384], rax
  mov rdi, rax
  call rt_strUnpack
  mov qword ptr [rbp-392], rax
  mov rdi, rax
  call vuna_Base_x46_Data_x46_List_x46_concatMap_x36_s9180
  mov qword ptr [rbp-400], rax
  mov rdi, rax
  call rt_strPack
  mov qword ptr [rbp-408], rax
  mov rdi, [rbp-376]
  mov rsi, rax
  call rt_str_concat
  mov qword ptr [rbp-416], rax
  mov rax, [rip + rt_caf_Vuna_x46_Target_x46_Native_x46_ObsRuntime_x46_fragMetaArgs]
  mov qword ptr [rbp-424], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-432], rax
  mov rax, [rbp-416]
  mov rdx, [rbp-432]
  mov qword ptr [rdx], rax
  mov rax, [rbp-424]
  mov rdx, [rbp-432]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-440], rdx
  lea rax, [rip + .Llit_40]
  mov qword ptr [rbp-448], rax
  lea rax, [rip + .Llit_47]
  mov qword ptr [rbp-456], rax
  mov rdi, rax
  call rt_strUnpack
  mov qword ptr [rbp-464], rax
  mov rdi, rax
  call vuna_Base_x46_Data_x46_List_x46_concatMap_x36_s9180
  mov qword ptr [rbp-472], rax
  mov rdi, rax
  call rt_strPack
  mov qword ptr [rbp-480], rax
  mov rdi, [rbp-448]
  mov rsi, rax
  call rt_str_concat
  mov qword ptr [rbp-488], rax
  mov rax, [rip + rt_caf_Vuna_x46_Target_x46_Native_x46_ObsRuntime_x46_fragMetaEnd]
  mov qword ptr [rbp-496], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-504], rax
  mov rax, [rbp-488]
  mov rdx, [rbp-504]
  mov qword ptr [rdx], rax
  mov rax, [rbp-496]
  mov rdx, [rbp-504]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-512], rdx
  lea rax, [rip + .Llit_40]
  mov qword ptr [rbp-520], rax
  lea rax, [rip + .Llit_48]
  mov qword ptr [rbp-528], rax
  mov rdi, rax
  call rt_strUnpack
  mov qword ptr [rbp-536], rax
  mov rdi, rax
  call vuna_Base_x46_Data_x46_List_x46_concatMap_x36_s9180
  mov qword ptr [rbp-544], rax
  mov rdi, rax
  call rt_strPack
  mov qword ptr [rbp-552], rax
  mov rdi, [rbp-520]
  mov rsi, rax
  call rt_str_concat
  mov qword ptr [rbp-560], rax
  mov rax, [rip + rt_caf_Vuna_x46_Target_x46_Native_x46_ObsRuntime_x46_fragMarkHead]
  mov qword ptr [rbp-568], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-576], rax
  mov rax, [rbp-560]
  mov rdx, [rbp-576]
  mov qword ptr [rdx], rax
  mov rax, [rbp-568]
  mov rdx, [rbp-576]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-584], rdx
  lea rax, [rip + .Llit_40]
  mov qword ptr [rbp-592], rax
  lea rax, [rip + .Llit_49]
  mov qword ptr [rbp-600], rax
  mov rdi, rax
  call rt_strUnpack
  mov qword ptr [rbp-608], rax
  mov rdi, rax
  call vuna_Base_x46_Data_x46_List_x46_concatMap_x36_s9180
  mov qword ptr [rbp-616], rax
  mov rdi, rax
  call rt_strPack
  mov qword ptr [rbp-624], rax
  mov rdi, [rbp-592]
  mov rsi, rax
  call rt_str_concat
  mov qword ptr [rbp-632], rax
  mov rax, [rip + rt_caf_Vuna_x46_Target_x46_Native_x46_ObsRuntime_x46_fragCounterHead]
  mov qword ptr [rbp-640], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-648], rax
  mov rax, [rbp-632]
  mov rdx, [rbp-648]
  mov qword ptr [rdx], rax
  mov rax, [rbp-640]
  mov rdx, [rbp-648]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-656], rdx
  lea rax, [rip + .Llit_40]
  mov qword ptr [rbp-664], rax
  lea rax, [rip + .Llit_50]
  mov qword ptr [rbp-672], rax
  mov rdi, rax
  call rt_strUnpack
  mov qword ptr [rbp-680], rax
  mov rdi, rax
  call vuna_Base_x46_Data_x46_List_x46_concatMap_x36_s9180
  mov qword ptr [rbp-688], rax
  mov rdi, rax
  call rt_strPack
  mov qword ptr [rbp-696], rax
  mov rdi, [rbp-664]
  mov rsi, rax
  call rt_str_concat
  mov qword ptr [rbp-704], rax
  mov rax, [rip + rt_caf_Vuna_x46_Target_x46_Native_x46_ObsRuntime_x46_fragSpanHead]
  mov qword ptr [rbp-712], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-720], rax
  mov rax, [rbp-704]
  mov rdx, [rbp-720]
  mov qword ptr [rdx], rax
  mov rax, [rbp-712]
  mov rdx, [rbp-720]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-728], rdx
  lea rax, [rip + .Llit_40]
  mov qword ptr [rbp-736], rax
  lea rax, [rip + .Llit_51]
  mov qword ptr [rbp-744], rax
  mov rdi, rax
  call rt_strUnpack
  mov qword ptr [rbp-752], rax
  mov rdi, rax
  call vuna_Base_x46_Data_x46_List_x46_concatMap_x36_s9180
  mov qword ptr [rbp-760], rax
  mov rdi, rax
  call rt_strPack
  mov qword ptr [rbp-768], rax
  mov rdi, [rbp-736]
  mov rsi, rax
  call rt_str_concat
  mov qword ptr [rbp-776], rax
  mov rax, [rip + rt_caf_Vuna_x46_Target_x46_Native_x46_ObsRuntime_x46_fragPid]
  mov qword ptr [rbp-784], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-792], rax
  mov rax, [rbp-776]
  mov rdx, [rbp-792]
  mov qword ptr [rdx], rax
  mov rax, [rbp-784]
  mov rdx, [rbp-792]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-800], rdx
  lea rax, [rip + .Llit_40]
  mov qword ptr [rbp-808], rax
  lea rax, [rip + .Llit_52]
  mov qword ptr [rbp-816], rax
  mov rdi, rax
  call rt_strUnpack
  mov qword ptr [rbp-824], rax
  mov rdi, rax
  call vuna_Base_x46_Data_x46_List_x46_concatMap_x36_s9180
  mov qword ptr [rbp-832], rax
  mov rdi, rax
  call rt_strPack
  mov qword ptr [rbp-840], rax
  mov rdi, [rbp-808]
  mov rsi, rax
  call rt_str_concat
  mov qword ptr [rbp-848], rax
  mov rax, [rip + rt_caf_Vuna_x46_Target_x46_Native_x46_ObsRuntime_x46_fragName]
  mov qword ptr [rbp-856], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-864], rax
  mov rax, [rbp-848]
  mov rdx, [rbp-864]
  mov qword ptr [rdx], rax
  mov rax, [rbp-856]
  mov rdx, [rbp-864]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-872], rdx
  lea rax, [rip + .Llit_40]
  mov qword ptr [rbp-880], rax
  lea rax, [rip + .Llit_53]
  mov qword ptr [rbp-888], rax
  mov rdi, rax
  call rt_strUnpack
  mov qword ptr [rbp-896], rax
  mov rdi, rax
  call vuna_Base_x46_Data_x46_List_x46_concatMap_x36_s9180
  mov qword ptr [rbp-904], rax
  mov rdi, rax
  call rt_strPack
  mov qword ptr [rbp-912], rax
  mov rdi, [rbp-880]
  mov rsi, rax
  call rt_str_concat
  mov qword ptr [rbp-920], rax
  mov rax, [rip + rt_caf_Vuna_x46_Target_x46_Native_x46_ObsRuntime_x46_fragMarkCat]
  mov qword ptr [rbp-928], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-936], rax
  mov rax, [rbp-920]
  mov rdx, [rbp-936]
  mov qword ptr [rdx], rax
  mov rax, [rbp-928]
  mov rdx, [rbp-936]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-944], rdx
  lea rax, [rip + .Llit_40]
  mov qword ptr [rbp-952], rax
  lea rax, [rip + .Llit_54]
  mov qword ptr [rbp-960], rax
  mov rdi, rax
  call rt_strUnpack
  mov qword ptr [rbp-968], rax
  mov rdi, rax
  call vuna_Base_x46_Data_x46_List_x46_concatMap_x36_s9180
  mov qword ptr [rbp-976], rax
  mov rdi, rax
  call rt_strPack
  mov qword ptr [rbp-984], rax
  mov rdi, [rbp-952]
  mov rsi, rax
  call rt_str_concat
  mov qword ptr [rbp-992], rax
  mov rax, [rip + rt_caf_Vuna_x46_Target_x46_Native_x46_ObsRuntime_x46_fragCounterCat]
  mov qword ptr [rbp-1000], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1008], rax
  mov rax, [rbp-992]
  mov rdx, [rbp-1008]
  mov qword ptr [rdx], rax
  mov rax, [rbp-1000]
  mov rdx, [rbp-1008]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-1016], rdx
  lea rax, [rip + .Llit_40]
  mov qword ptr [rbp-1024], rax
  lea rax, [rip + .Llit_55]
  mov qword ptr [rbp-1032], rax
  mov rdi, rax
  call rt_strUnpack
  mov qword ptr [rbp-1040], rax
  mov rdi, rax
  call vuna_Base_x46_Data_x46_List_x46_concatMap_x36_s9180
  mov qword ptr [rbp-1048], rax
  mov rdi, rax
  call rt_strPack
  mov qword ptr [rbp-1056], rax
  mov rdi, [rbp-1024]
  mov rsi, rax
  call rt_str_concat
  mov qword ptr [rbp-1064], rax
  mov rax, [rip + rt_caf_Vuna_x46_Target_x46_Native_x46_ObsRuntime_x46_fragCounterEnd]
  mov qword ptr [rbp-1072], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1080], rax
  mov rax, [rbp-1064]
  mov rdx, [rbp-1080]
  mov qword ptr [rdx], rax
  mov rax, [rbp-1072]
  mov rdx, [rbp-1080]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-1088], rdx
  lea rax, [rip + .Llit_40]
  mov qword ptr [rbp-1096], rax
  lea rax, [rip + .Llit_56]
  mov qword ptr [rbp-1104], rax
  mov rdi, rax
  call rt_strUnpack
  mov qword ptr [rbp-1112], rax
  mov rdi, rax
  call vuna_Base_x46_Data_x46_List_x46_concatMap_x36_s9180
  mov qword ptr [rbp-1120], rax
  mov rdi, rax
  call rt_strPack
  mov qword ptr [rbp-1128], rax
  mov rdi, [rbp-1096]
  mov rsi, rax
  call rt_str_concat
  mov qword ptr [rbp-1136], rax
  mov rax, [rip + rt_caf_Vuna_x46_Target_x46_Native_x46_ObsRuntime_x46_fragCat]
  mov qword ptr [rbp-1144], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1152], rax
  mov rax, [rbp-1136]
  mov rdx, [rbp-1152]
  mov qword ptr [rdx], rax
  mov rax, [rbp-1144]
  mov rdx, [rbp-1152]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-1160], rdx
  lea rax, [rip + .Llit_40]
  mov qword ptr [rbp-1168], rax
  lea rax, [rip + .Llit_57]
  mov qword ptr [rbp-1176], rax
  mov rdi, rax
  call rt_strUnpack
  mov qword ptr [rbp-1184], rax
  mov rdi, rax
  call vuna_Base_x46_Data_x46_List_x46_concatMap_x36_s9180
  mov qword ptr [rbp-1192], rax
  mov rdi, rax
  call rt_strPack
  mov qword ptr [rbp-1200], rax
  mov rdi, [rbp-1168]
  mov rsi, rax
  call rt_str_concat
  mov qword ptr [rbp-1208], rax
  mov rax, [rip + rt_caf_Vuna_x46_Target_x46_Native_x46_ObsRuntime_x46_fragDur]
  mov qword ptr [rbp-1216], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1224], rax
  mov rax, [rbp-1208]
  mov rdx, [rbp-1224]
  mov qword ptr [rdx], rax
  mov rax, [rbp-1216]
  mov rdx, [rbp-1224]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-1232], rdx
  lea rax, [rip + .Llit_40]
  mov qword ptr [rbp-1240], rax
  lea rax, [rip + .Llit_58]
  mov qword ptr [rbp-1248], rax
  mov rdi, rax
  call rt_strUnpack
  mov qword ptr [rbp-1256], rax
  mov rdi, rax
  call vuna_Base_x46_Data_x46_List_x46_concatMap_x36_s9180
  mov qword ptr [rbp-1264], rax
  mov rdi, rax
  call rt_strPack
  mov qword ptr [rbp-1272], rax
  mov rdi, [rbp-1240]
  mov rsi, rax
  call rt_str_concat
  mov qword ptr [rbp-1280], rax
  mov rax, [rip + rt_caf_Vuna_x46_Target_x46_Native_x46_ObsRuntime_x46_fragSpanEnd]
  mov qword ptr [rbp-1288], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1296], rax
  mov rax, [rbp-1280]
  mov rdx, [rbp-1296]
  mov qword ptr [rdx], rax
  mov rax, [rbp-1288]
  mov rdx, [rbp-1296]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-1304], rdx
  lea rax, [rip + .Llit_40]
  mov qword ptr [rbp-1312], rax
  lea rax, [rip + .Llit_59]
  mov qword ptr [rbp-1320], rax
  mov rdi, rax
  call rt_strUnpack
  mov qword ptr [rbp-1328], rax
  mov rdi, rax
  call vuna_Base_x46_Data_x46_List_x46_concatMap_x36_s9180
  mov qword ptr [rbp-1336], rax
  mov rdi, rax
  call rt_strPack
  mov qword ptr [rbp-1344], rax
  mov rdi, [rbp-1312]
  mov rsi, rax
  call rt_str_concat
  mov qword ptr [rbp-1352], rax
  mov rax, [rip + rt_caf_Vuna_x46_Target_x46_Native_x46_ObsRuntime_x46_fragLabArgs]
  mov qword ptr [rbp-1360], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1368], rax
  mov rax, [rbp-1352]
  mov rdx, [rbp-1368]
  mov qword ptr [rdx], rax
  mov rax, [rbp-1360]
  mov rdx, [rbp-1368]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-1376], rdx
  lea rax, [rip + .Llit_40]
  mov qword ptr [rbp-1384], rax
  lea rax, [rip + .Llit_60]
  mov qword ptr [rbp-1392], rax
  mov rdi, rax
  call rt_strUnpack
  mov qword ptr [rbp-1400], rax
  mov rdi, rax
  call vuna_Base_x46_Data_x46_List_x46_concatMap_x36_s9180
  mov qword ptr [rbp-1408], rax
  mov rdi, rax
  call rt_strPack
  mov qword ptr [rbp-1416], rax
  mov rdi, [rbp-1384]
  mov rsi, rax
  call rt_str_concat
  mov qword ptr [rbp-1424], rax
  mov rax, [rip + rt_caf_Vuna_x46_Target_x46_Native_x46_ObsRuntime_x46_fragLabEnd]
  mov qword ptr [rbp-1432], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1440], rax
  mov rax, [rbp-1424]
  mov rdx, [rbp-1440]
  mov qword ptr [rdx], rax
  mov rax, [rbp-1432]
  mov rdx, [rbp-1440]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-1448], rdx
  lea rax, [rip + .Llit_40]
  mov qword ptr [rbp-1456], rax
  lea rax, [rip + .Llit_61]
  mov qword ptr [rbp-1464], rax
  mov rdi, rax
  call rt_strUnpack
  mov qword ptr [rbp-1472], rax
  mov rdi, rax
  call vuna_Base_x46_Data_x46_List_x46_concatMap_x36_s9180
  mov qword ptr [rbp-1480], rax
  mov rdi, rax
  call rt_strPack
  mov qword ptr [rbp-1488], rax
  mov rdi, [rbp-1456]
  mov rsi, rax
  call rt_str_concat
  mov qword ptr [rbp-1496], rax
  mov rax, [rip + rt_caf_Vuna_x46_Target_x46_Native_x46_ObsRuntime_x46_fragSlashVuna]
  mov qword ptr [rbp-1504], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1512], rax
  mov rax, [rbp-1496]
  mov rdx, [rbp-1512]
  mov qword ptr [rdx], rax
  mov rax, [rbp-1504]
  mov rdx, [rbp-1512]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-1520], rdx
  lea rax, [rip + .Llit_40]
  mov qword ptr [rbp-1528], rax
  lea rax, [rip + .Llit_62]
  mov qword ptr [rbp-1536], rax
  mov rdi, rax
  call rt_strUnpack
  mov qword ptr [rbp-1544], rax
  mov rdi, rax
  call vuna_Base_x46_Data_x46_List_x46_concatMap_x36_s9180
  mov qword ptr [rbp-1552], rax
  mov rdi, rax
  call rt_strPack
  mov qword ptr [rbp-1560], rax
  mov rdi, [rbp-1528]
  mov rsi, rax
  call rt_str_concat
  mov qword ptr [rbp-1568], rax
  mov rax, [rip + rt_caf_Vuna_x46_Target_x46_Native_x46_ObsRuntime_x46_fragJsonl]
  mov qword ptr [rbp-1576], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1584], rax
  mov rax, [rbp-1568]
  mov rdx, [rbp-1584]
  mov qword ptr [rdx], rax
  mov rax, [rbp-1576]
  mov rdx, [rbp-1584]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-1592], rdx
  lea rax, [rip + .Llit_40]
  mov qword ptr [rbp-1600], rax
  lea rax, [rip + .Llit_63]
  mov qword ptr [rbp-1608], rax
  mov rdi, rax
  call rt_strUnpack
  mov qword ptr [rbp-1616], rax
  mov rdi, rax
  call vuna_Base_x46_Data_x46_List_x46_concatMap_x36_s9180
  mov qword ptr [rbp-1624], rax
  mov rdi, rax
  call rt_strPack
  mov qword ptr [rbp-1632], rax
  mov rdi, [rbp-1600]
  mov rsi, rax
  call rt_str_concat
  mov qword ptr [rbp-1640], rax
  mov rax, [rip + rt_caf_Vuna_x46_Target_x46_Native_x46_ObsRuntime_x46_hexDigits]
  mov qword ptr [rbp-1648], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1656], rax
  mov rax, [rbp-1640]
  mov rdx, [rbp-1656]
  mov qword ptr [rdx], rax
  mov rax, [rbp-1648]
  mov rdx, [rbp-1656]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-1664], rdx
  lea rax, [rip + .Llit_40]
  mov qword ptr [rbp-1672], rax
  lea rax, [rip + .Llit_64]
  mov qword ptr [rbp-1680], rax
  mov rdi, rax
  call rt_strUnpack
  mov qword ptr [rbp-1688], rax
  mov rdi, rax
  call vuna_Base_x46_Data_x46_List_x46_concatMap_x36_s9180
  mov qword ptr [rbp-1696], rax
  mov rdi, rax
  call rt_strPack
  mov qword ptr [rbp-1704], rax
  mov rdi, [rbp-1672]
  mov rsi, rax
  call rt_str_concat
  mov qword ptr [rbp-1712], rax
  mov rax, [rip + rt_caf_Vuna_x46_Target_x46_Native_x46_ObsRuntime_x46_envIntervalKey]
  mov qword ptr [rbp-1720], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1728], rax
  mov rax, [rbp-1712]
  mov rdx, [rbp-1728]
  mov qword ptr [rdx], rax
  mov rax, [rbp-1720]
  mov rdx, [rbp-1728]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-1736], rdx
  lea rax, [rip + .Llit_40]
  mov qword ptr [rbp-1744], rax
  lea rax, [rip + .Llit_65]
  mov qword ptr [rbp-1752], rax
  mov rdi, rax
  call rt_strUnpack
  mov qword ptr [rbp-1760], rax
  mov rdi, rax
  call vuna_Base_x46_Data_x46_List_x46_concatMap_x36_s9180
  mov qword ptr [rbp-1768], rax
  mov rdi, rax
  call rt_strPack
  mov qword ptr [rbp-1776], rax
  mov rdi, [rbp-1744]
  mov rsi, rax
  call rt_str_concat
  mov qword ptr [rbp-1784], rax
  mov rax, [rip + rt_caf_Vuna_x46_Target_x46_Native_x46_ObsRuntime_x46_envSampleKey]
  mov qword ptr [rbp-1792], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1800], rax
  mov rax, [rbp-1784]
  mov rdx, [rbp-1800]
  mov qword ptr [rdx], rax
  mov rax, [rbp-1792]
  mov rdx, [rbp-1800]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-1808], rdx
  lea rax, [rip + .Llit_40]
  mov qword ptr [rbp-1816], rax
  lea rax, [rip + .Llit_66]
  mov qword ptr [rbp-1824], rax
  mov rdi, rax
  call rt_strUnpack
  mov qword ptr [rbp-1832], rax
  mov rdi, rax
  call vuna_Base_x46_Data_x46_List_x46_concatMap_x36_s9180
  mov qword ptr [rbp-1840], rax
  mov rdi, rax
  call rt_strPack
  mov qword ptr [rbp-1848], rax
  mov rdi, [rbp-1816]
  mov rsi, rax
  call rt_str_concat
  mov qword ptr [rbp-1856], rax
  mov rax, [rip + rt_caf_Vuna_x46_Target_x46_Native_x46_ObsRuntime_x46_fragSampleName]
  mov qword ptr [rbp-1864], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1872], rax
  mov rax, [rbp-1856]
  mov rdx, [rbp-1872]
  mov qword ptr [rdx], rax
  mov rax, [rbp-1864]
  mov rdx, [rbp-1872]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-1880], rdx
  lea rax, [rip + .Llit_40]
  mov qword ptr [rbp-1888], rax
  lea rax, [rip + .Llit_67]
  mov qword ptr [rbp-1896], rax
  mov rdi, rax
  call rt_strUnpack
  mov qword ptr [rbp-1904], rax
  mov rdi, rax
  call vuna_Base_x46_Data_x46_List_x46_concatMap_x36_s9180
  mov qword ptr [rbp-1912], rax
  mov rdi, rax
  call rt_strPack
  mov qword ptr [rbp-1920], rax
  mov rdi, [rbp-1888]
  mov rsi, rax
  call rt_str_concat
  mov qword ptr [rbp-1928], rax
  mov rax, [rip + rt_caf_Vuna_x46_Target_x46_Native_x46_ObsRuntime_x46_fragSampleMid]
  mov qword ptr [rbp-1936], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1944], rax
  mov rax, [rbp-1928]
  mov rdx, [rbp-1944]
  mov qword ptr [rdx], rax
  mov rax, [rbp-1936]
  mov rdx, [rbp-1944]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-1952], rdx
  lea rax, [rip + .Llit_40]
  mov qword ptr [rbp-1960], rax
  lea rax, [rip + .Llit_68]
  mov qword ptr [rbp-1968], rax
  mov rdi, rax
  call rt_strUnpack
  mov qword ptr [rbp-1976], rax
  mov rdi, rax
  call vuna_Base_x46_Data_x46_List_x46_concatMap_x36_s9180
  mov qword ptr [rbp-1984], rax
  mov rdi, rax
  call rt_strPack
  mov qword ptr [rbp-1992], rax
  mov rdi, [rbp-1960]
  mov rsi, rax
  call rt_str_concat
  mov qword ptr [rbp-2000], rax
  mov rax, [rip + rt_caf_Vuna_x46_Target_x46_Native_x46_ObsRuntime_x46_fragSampleEnd]
  mov qword ptr [rbp-2008], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-2016], rax
  mov rax, [rbp-2000]
  mov rdx, [rbp-2016]
  mov qword ptr [rdx], rax
  mov rax, [rbp-2008]
  mov rdx, [rbp-2016]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-2024], rdx
  lea rax, [rip + .Llit_40]
  mov qword ptr [rbp-2032], rax
  lea rax, [rip + .Llit_69]
  mov qword ptr [rbp-2040], rax
  mov rdi, rax
  call rt_strUnpack
  mov qword ptr [rbp-2048], rax
  mov rdi, rax
  call vuna_Base_x46_Data_x46_List_x46_concatMap_x36_s9180
  mov qword ptr [rbp-2056], rax
  mov rdi, rax
  call rt_strPack
  mov qword ptr [rbp-2064], rax
  mov rdi, [rbp-2032]
  mov rsi, rax
  call rt_str_concat
  mov qword ptr [rbp-2072], rax
  mov rax, [rip + rt_caf_Vuna_x46_Target_x46_Native_x46_ObsRuntime_x46_fragSampleCounter]
  mov qword ptr [rbp-2080], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-2088], rax
  mov rax, [rbp-2072]
  mov rdx, [rbp-2088]
  mov qword ptr [rdx], rax
  mov rax, [rbp-2080]
  mov rdx, [rbp-2088]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-2096], rdx
  lea rax, [rip + .Llit_40]
  mov qword ptr [rbp-2104], rax
  lea rax, [rip + .Llit_70]
  mov qword ptr [rbp-2112], rax
  mov rdi, rax
  call rt_strUnpack
  mov qword ptr [rbp-2120], rax
  mov rdi, rax
  call vuna_Base_x46_Data_x46_List_x46_concatMap_x36_s9180
  mov qword ptr [rbp-2128], rax
  mov rdi, rax
  call rt_strPack
  mov qword ptr [rbp-2136], rax
  mov rdi, [rbp-2104]
  mov rsi, rax
  call rt_str_concat
  mov qword ptr [rbp-2144], rax
  mov rax, [rip + rt_caf_Vuna_x46_Target_x46_Native_x46_ObsRuntime_x46_fragMemNa]
  mov qword ptr [rbp-2152], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-2160], rax
  mov rax, [rbp-2144]
  mov rdx, [rbp-2160]
  mov qword ptr [rdx], rax
  mov rax, [rbp-2152]
  mov rdx, [rbp-2160]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-2168], rdx
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-2176], rax
  call rt_alloc32
  mov qword ptr [rbp-2184], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-2168]
  mov rdx, [rbp-2184]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-2176]
  mov rdx, [rbp-2184]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-2192], rdx
  call rt_alloc32
  mov qword ptr [rbp-2200], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-2096]
  mov rdx, [rbp-2200]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-2192]
  mov rdx, [rbp-2200]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-2208], rdx
  call rt_alloc32
  mov qword ptr [rbp-2216], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-2024]
  mov rdx, [rbp-2216]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-2208]
  mov rdx, [rbp-2216]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-2224], rdx
  call rt_alloc32
  mov qword ptr [rbp-2232], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1952]
  mov rdx, [rbp-2232]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-2224]
  mov rdx, [rbp-2232]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-2240], rdx
  call rt_alloc32
  mov qword ptr [rbp-2248], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1880]
  mov rdx, [rbp-2248]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-2240]
  mov rdx, [rbp-2248]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-2256], rdx
  call rt_alloc32
  mov qword ptr [rbp-2264], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1808]
  mov rdx, [rbp-2264]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-2256]
  mov rdx, [rbp-2264]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-2272], rdx
  call rt_alloc32
  mov qword ptr [rbp-2280], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1736]
  mov rdx, [rbp-2280]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-2272]
  mov rdx, [rbp-2280]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-2288], rdx
  call rt_alloc32
  mov qword ptr [rbp-2296], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1664]
  mov rdx, [rbp-2296]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-2288]
  mov rdx, [rbp-2296]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-2304], rdx
  call rt_alloc32
  mov qword ptr [rbp-2312], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1592]
  mov rdx, [rbp-2312]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-2304]
  mov rdx, [rbp-2312]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-2320], rdx
  call rt_alloc32
  mov qword ptr [rbp-2328], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1520]
  mov rdx, [rbp-2328]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-2320]
  mov rdx, [rbp-2328]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-2336], rdx
  call rt_alloc32
  mov qword ptr [rbp-2344], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1448]
  mov rdx, [rbp-2344]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-2336]
  mov rdx, [rbp-2344]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-2352], rdx
  call rt_alloc32
  mov qword ptr [rbp-2360], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1376]
  mov rdx, [rbp-2360]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-2352]
  mov rdx, [rbp-2360]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-2368], rdx
  call rt_alloc32
  mov qword ptr [rbp-2376], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1304]
  mov rdx, [rbp-2376]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-2368]
  mov rdx, [rbp-2376]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-2384], rdx
  call rt_alloc32
  mov qword ptr [rbp-2392], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1232]
  mov rdx, [rbp-2392]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-2384]
  mov rdx, [rbp-2392]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-2400], rdx
  call rt_alloc32
  mov qword ptr [rbp-2408], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1160]
  mov rdx, [rbp-2408]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-2400]
  mov rdx, [rbp-2408]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-2416], rdx
  call rt_alloc32
  mov qword ptr [rbp-2424], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1088]
  mov rdx, [rbp-2424]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-2416]
  mov rdx, [rbp-2424]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-2432], rdx
  call rt_alloc32
  mov qword ptr [rbp-2440], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1016]
  mov rdx, [rbp-2440]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-2432]
  mov rdx, [rbp-2440]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-2448], rdx
  call rt_alloc32
  mov qword ptr [rbp-2456], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-944]
  mov rdx, [rbp-2456]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-2448]
  mov rdx, [rbp-2456]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-2464], rdx
  call rt_alloc32
  mov qword ptr [rbp-2472], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-872]
  mov rdx, [rbp-2472]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-2464]
  mov rdx, [rbp-2472]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-2480], rdx
  call rt_alloc32
  mov qword ptr [rbp-2488], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-800]
  mov rdx, [rbp-2488]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-2480]
  mov rdx, [rbp-2488]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-2496], rdx
  call rt_alloc32
  mov qword ptr [rbp-2504], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-728]
  mov rdx, [rbp-2504]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-2496]
  mov rdx, [rbp-2504]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-2512], rdx
  call rt_alloc32
  mov qword ptr [rbp-2520], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-656]
  mov rdx, [rbp-2520]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-2512]
  mov rdx, [rbp-2520]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-2528], rdx
  call rt_alloc32
  mov qword ptr [rbp-2536], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-584]
  mov rdx, [rbp-2536]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-2528]
  mov rdx, [rbp-2536]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-2544], rdx
  call rt_alloc32
  mov qword ptr [rbp-2552], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-512]
  mov rdx, [rbp-2552]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-2544]
  mov rdx, [rbp-2552]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-2560], rdx
  call rt_alloc32
  mov qword ptr [rbp-2568], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-440]
  mov rdx, [rbp-2568]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-2560]
  mov rdx, [rbp-2568]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-2576], rdx
  call rt_alloc32
  mov qword ptr [rbp-2584], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-368]
  mov rdx, [rbp-2584]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-2576]
  mov rdx, [rbp-2584]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-2592], rdx
  call rt_alloc32
  mov qword ptr [rbp-2600], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-296]
  mov rdx, [rbp-2600]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-2592]
  mov rdx, [rbp-2600]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-2608], rdx
  call rt_alloc32
  mov qword ptr [rbp-2616], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-224]
  mov rdx, [rbp-2616]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-2608]
  mov rdx, [rbp-2616]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-2624], rdx
  call rt_alloc32
  mov qword ptr [rbp-2632], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-152]
  mov rdx, [rbp-2632]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-2624]
  mov rdx, [rbp-2632]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-2640], rdx
  call rt_alloc32
  mov qword ptr [rbp-2648], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-80]
  mov rdx, [rbp-2648]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-2640]
  mov rdx, [rbp-2648]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_ObsRuntime_x46_obsBss
vuna_Vuna_x46_Target_x46_Native_x46_ObsRuntime_x46_obsBss:
  push rbp
  mov rbp, rsp
  sub rsp, 688
  mov qword ptr [rbp-8], 0
  mov rax, [rip + rt_caf_Vuna_x46_Target_x46_Native_x46_ObsRuntime_x46_obsLevelLabel]
  mov qword ptr [rbp-16], rax
  mov rax, 8
  mov qword ptr [rbp-24], rax
  mov rax, 8
  mov qword ptr [rbp-32], rax
  call rt_alloc32
  mov qword ptr [rbp-40], rax
  mov rax, [rbp-16]
  mov rdx, [rbp-40]
  mov qword ptr [rdx], rax
  mov rax, [rbp-24]
  mov rdx, [rbp-40]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-32]
  mov rdx, [rbp-40]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-48], rdx
  mov rax, [rip + rt_caf_Vuna_x46_Target_x46_Native_x46_ObsRuntime_x46_obsFdLabel]
  mov qword ptr [rbp-56], rax
  mov rax, 8
  mov qword ptr [rbp-64], rax
  mov rax, 8
  mov qword ptr [rbp-72], rax
  call rt_alloc32
  mov qword ptr [rbp-80], rax
  mov rax, [rbp-56]
  mov rdx, [rbp-80]
  mov qword ptr [rdx], rax
  mov rax, [rbp-64]
  mov rdx, [rbp-80]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-72]
  mov rdx, [rbp-80]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-88], rdx
  mov rax, [rip + rt_caf_Vuna_x46_Target_x46_Native_x46_ObsRuntime_x46_obsPidLabel]
  mov qword ptr [rbp-96], rax
  mov rax, 8
  mov qword ptr [rbp-104], rax
  mov rax, 8
  mov qword ptr [rbp-112], rax
  call rt_alloc32
  mov qword ptr [rbp-120], rax
  mov rax, [rbp-96]
  mov rdx, [rbp-120]
  mov qword ptr [rdx], rax
  mov rax, [rbp-104]
  mov rdx, [rbp-120]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-112]
  mov rdx, [rbp-120]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-128], rdx
  mov rax, [rip + rt_caf_Vuna_x46_Target_x46_Native_x46_ObsRuntime_x46_obsSeqLabel]
  mov qword ptr [rbp-136], rax
  mov rax, 8
  mov qword ptr [rbp-144], rax
  mov rax, 8
  mov qword ptr [rbp-152], rax
  call rt_alloc32
  mov qword ptr [rbp-160], rax
  mov rax, [rbp-136]
  mov rdx, [rbp-160]
  mov qword ptr [rdx], rax
  mov rax, [rbp-144]
  mov rdx, [rbp-160]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-152]
  mov rdx, [rbp-160]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-168], rdx
  mov rax, [rip + rt_caf_Vuna_x46_Target_x46_Native_x46_ObsRuntime_x46_obsSpansLabel]
  mov qword ptr [rbp-176], rax
  mov rdi, [rip + rt_caf_Vuna_x46_Target_x46_Native_x46_ObsRuntime_x46_obsSpanSlots]
  mov rsi, [rip + rt_caf_Vuna_x46_Target_x46_Native_x46_ObsRuntime_x46_obsSpanSlotBytes]
  call rt_mul
  mov qword ptr [rbp-184], rax
  mov rax, 8
  mov qword ptr [rbp-192], rax
  call rt_alloc32
  mov qword ptr [rbp-200], rax
  mov rax, [rbp-176]
  mov rdx, [rbp-200]
  mov qword ptr [rdx], rax
  mov rax, [rbp-184]
  mov rdx, [rbp-200]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-192]
  mov rdx, [rbp-200]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-208], rdx
  mov rax, [rip + rt_caf_Vuna_x46_Target_x46_Native_x46_ObsRuntime_x46_obsLineLabel]
  mov qword ptr [rbp-216], rax
  mov rax, [rip + rt_caf_Vuna_x46_Target_x46_Native_x46_ObsRuntime_x46_obsLineBytes]
  mov qword ptr [rbp-224], rax
  mov rax, 8
  mov qword ptr [rbp-232], rax
  call rt_alloc32
  mov qword ptr [rbp-240], rax
  mov rax, [rbp-216]
  mov rdx, [rbp-240]
  mov qword ptr [rdx], rax
  mov rax, [rbp-224]
  mov rdx, [rbp-240]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-232]
  mov rdx, [rbp-240]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-248], rdx
  mov rax, [rip + rt_caf_Vuna_x46_Target_x46_Native_x46_ObsRuntime_x46_obsPathLabel]
  mov qword ptr [rbp-256], rax
  mov rax, [rip + rt_caf_Vuna_x46_Target_x46_Native_x46_Pal_x46_pathMaxBytes]
  mov qword ptr [rbp-264], rax
  mov rax, 8
  mov qword ptr [rbp-272], rax
  call rt_alloc32
  mov qword ptr [rbp-280], rax
  mov rax, [rbp-256]
  mov rdx, [rbp-280]
  mov qword ptr [rdx], rax
  mov rax, [rbp-264]
  mov rdx, [rbp-280]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-272]
  mov rdx, [rbp-280]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-288], rdx
  mov rax, [rip + rt_caf_Vuna_x46_Target_x46_Native_x46_ObsRuntime_x46_obsSampleOnLabel]
  mov qword ptr [rbp-296], rax
  mov rax, 8
  mov qword ptr [rbp-304], rax
  mov rax, 8
  mov qword ptr [rbp-312], rax
  call rt_alloc32
  mov qword ptr [rbp-320], rax
  mov rax, [rbp-296]
  mov rdx, [rbp-320]
  mov qword ptr [rdx], rax
  mov rax, [rbp-304]
  mov rdx, [rbp-320]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-312]
  mov rdx, [rbp-320]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-328], rdx
  mov rax, [rip + rt_caf_Vuna_x46_Target_x46_Native_x46_ObsRuntime_x46_obsSampleSeenLabel]
  mov qword ptr [rbp-336], rax
  mov rax, 8
  mov qword ptr [rbp-344], rax
  mov rax, 8
  mov qword ptr [rbp-352], rax
  call rt_alloc32
  mov qword ptr [rbp-360], rax
  mov rax, [rbp-336]
  mov rdx, [rbp-360]
  mov qword ptr [rdx], rax
  mov rax, [rbp-344]
  mov rdx, [rbp-360]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-352]
  mov rdx, [rbp-360]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-368], rdx
  mov rax, [rip + rt_caf_Vuna_x46_Target_x46_Native_x46_ObsRuntime_x46_obsSampleRingLabel]
  mov qword ptr [rbp-376], rax
  mov rdi, [rip + rt_caf_Vuna_x46_Target_x46_Native_x46_ObsRuntime_x46_obsSampleSlots]
  mov rsi, 16
  call rt_mul
  mov qword ptr [rbp-384], rax
  mov rax, 8
  mov qword ptr [rbp-392], rax
  call rt_alloc32
  mov qword ptr [rbp-400], rax
  mov rax, [rbp-376]
  mov rdx, [rbp-400]
  mov qword ptr [rdx], rax
  mov rax, [rbp-384]
  mov rdx, [rbp-400]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-392]
  mov rdx, [rbp-400]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-408], rdx
  mov rax, [rip + rt_caf_Vuna_x46_Target_x46_Native_x46_ObsRuntime_x46_obsSampleTimerLabel]
  mov qword ptr [rbp-416], rax
  mov rax, 32
  mov qword ptr [rbp-424], rax
  mov rax, 8
  mov qword ptr [rbp-432], rax
  call rt_alloc32
  mov qword ptr [rbp-440], rax
  mov rax, [rbp-416]
  mov rdx, [rbp-440]
  mov qword ptr [rdx], rax
  mov rax, [rbp-424]
  mov rdx, [rbp-440]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-432]
  mov rdx, [rbp-440]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-448], rdx
  mov rax, [rip + rt_caf_Vuna_x46_Target_x46_Native_x46_ObsRuntime_x46_obsSampleActLabel]
  mov qword ptr [rbp-456], rax
  mov rax, 32
  mov qword ptr [rbp-464], rax
  mov rax, 8
  mov qword ptr [rbp-472], rax
  call rt_alloc32
  mov qword ptr [rbp-480], rax
  mov rax, [rbp-456]
  mov rdx, [rbp-480]
  mov qword ptr [rdx], rax
  mov rax, [rbp-464]
  mov rdx, [rbp-480]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-472]
  mov rdx, [rbp-480]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-488], rdx
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-496], rax
  call rt_alloc32
  mov qword ptr [rbp-504], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-488]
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
  mov rax, [rbp-448]
  mov rdx, [rbp-520]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-512]
  mov rdx, [rbp-520]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-528], rdx
  call rt_alloc32
  mov qword ptr [rbp-536], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-408]
  mov rdx, [rbp-536]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-528]
  mov rdx, [rbp-536]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-544], rdx
  call rt_alloc32
  mov qword ptr [rbp-552], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-368]
  mov rdx, [rbp-552]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-544]
  mov rdx, [rbp-552]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-560], rdx
  call rt_alloc32
  mov qword ptr [rbp-568], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-328]
  mov rdx, [rbp-568]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-560]
  mov rdx, [rbp-568]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-576], rdx
  call rt_alloc32
  mov qword ptr [rbp-584], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-288]
  mov rdx, [rbp-584]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-576]
  mov rdx, [rbp-584]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-592], rdx
  call rt_alloc32
  mov qword ptr [rbp-600], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-248]
  mov rdx, [rbp-600]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-592]
  mov rdx, [rbp-600]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-608], rdx
  call rt_alloc32
  mov qword ptr [rbp-616], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-208]
  mov rdx, [rbp-616]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-608]
  mov rdx, [rbp-616]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-624], rdx
  call rt_alloc32
  mov qword ptr [rbp-632], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-168]
  mov rdx, [rbp-632]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-624]
  mov rdx, [rbp-632]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-640], rdx
  call rt_alloc32
  mov qword ptr [rbp-648], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-128]
  mov rdx, [rbp-648]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-640]
  mov rdx, [rbp-648]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-656], rdx
  call rt_alloc32
  mov qword ptr [rbp-664], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-88]
  mov rdx, [rbp-664]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-656]
  mov rdx, [rbp-664]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-672], rdx
  call rt_alloc32
  mov qword ptr [rbp-680], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-48]
  mov rdx, [rbp-680]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-672]
  mov rdx, [rbp-680]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_ObsRuntime_x46_obsWriteFn
vuna_Vuna_x46_Target_x46_Native_x46_ObsRuntime_x46_obsWriteFn:
  push rbp
  mov rbp, rsp
  sub rsp, 1088
  mov qword ptr [rbp-8], 0
  lea rax, [rip + .Llit_71]
  mov qword ptr [rbp-16], rax
  mov rax, 8
  mov qword ptr [rbp-24], rax
  call rt_alloc16
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov qword ptr [rdx], 5
  mov qword ptr [rbp-40], rdx
  mov rax, 0
  mov r11, 8
  mov r10, 0
  mov r8, 2
  add r10, r8
  imul r11, r10
  sub rax, r11
  mov qword ptr [rbp-48], rax
  call rt_alloc32
  mov qword ptr [rbp-56], rax
  mov rdx, rax
  mov qword ptr [rdx], 2
  mov rax, [rbp-40]
  mov rdx, [rbp-56]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-48]
  mov rdx, [rbp-56]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-64], rdx
  call rt_alloc16
  mov qword ptr [rbp-72], rax
  mov rdx, rax
  mov qword ptr [rdx], 4
  mov qword ptr [rbp-80], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-88], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-80]
  mov rdx, [rbp-88]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-96], rdx
  call rt_alloc32
  mov qword ptr [rbp-104], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-64]
  mov rdx, [rbp-104]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-96]
  mov rdx, [rbp-104]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-112], rdx
  lea rax, [rip + .Llit_72]
  mov qword ptr [rbp-120], rax
  lea rax, [rip + .Llit_73]
  mov qword ptr [rbp-128], rax
  mov rdi, rax
  call rt_strUnpack
  mov qword ptr [rbp-136], rax
  mov rdi, rax
  call vuna_Base_x46_Data_x46_List_x46_concatMap_x36_s9180
  mov qword ptr [rbp-144], rax
  mov rdi, rax
  call rt_strPack
  mov qword ptr [rbp-152], rax
  mov rdi, [rbp-120]
  mov rsi, rax
  call rt_str_concat
  mov qword ptr [rbp-160], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-168], rax
  mov rdx, rax
  mov qword ptr [rdx], 38
  mov rax, [rbp-160]
  mov rdx, [rbp-168]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-176], rdx
  call rt_alloc16
  mov qword ptr [rbp-184], rax
  mov rdx, rax
  mov qword ptr [rdx], 4
  mov qword ptr [rbp-192], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-200], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-192]
  mov rdx, [rbp-200]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-208], rdx
  mov rax, [rip + rt_caf_Vuna_x46_Target_x46_Native_x46_ObsRuntime_x46_obsFdLabel]
  mov qword ptr [rbp-216], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-224], rax
  mov rdx, rax
  mov qword ptr [rdx], 5
  mov rax, [rbp-216]
  mov rdx, [rbp-224]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-232], rdx
  call rt_alloc32
  mov qword ptr [rbp-240], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-208]
  mov rdx, [rbp-240]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-232]
  mov rdx, [rbp-240]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-248], rdx
  lea rax, [rip + .Llit_74]
  mov qword ptr [rbp-256], rax
  call rt_alloc16
  mov qword ptr [rbp-264], rax
  mov rdx, rax
  mov qword ptr [rdx], 4
  mov qword ptr [rbp-272], rdx
  mov rax, 2
  mov qword ptr [rbp-280], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-288], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-280]
  mov rdx, [rbp-288]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-296], rdx
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-304], rax
  mov rdx, rax
  mov qword ptr [rdx], 22
  mov rax, [rbp-256]
  mov rdx, [rbp-304]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-272]
  mov rdx, [rbp-304]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-296]
  mov rdx, [rbp-304]
  mov qword ptr [rdx+24], rax
  mov qword ptr [rbp-312], rdx
  call rt_alloc16
  mov qword ptr [rbp-320], rax
  mov rdx, rax
  mov qword ptr [rdx], 3
  mov qword ptr [rbp-328], rdx
  mov rax, [rip + rt_caf_Vuna_x46_Target_x46_Native_x46_ObsRuntime_x46_obsLineLabel]
  mov qword ptr [rbp-336], rax
  call rt_alloc32
  mov qword ptr [rbp-344], rax
  mov rdx, rax
  mov qword ptr [rdx], 18
  mov rax, [rbp-328]
  mov rdx, [rbp-344]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-336]
  mov rdx, [rbp-344]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-352], rdx
  call rt_alloc16
  mov qword ptr [rbp-360], rax
  mov rdx, rax
  mov qword ptr [rdx], 2
  mov qword ptr [rbp-368], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-376], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-368]
  mov rdx, [rbp-376]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-384], rdx
  call rt_alloc16
  mov qword ptr [rbp-392], rax
  mov rdx, rax
  mov qword ptr [rdx], 5
  mov qword ptr [rbp-400], rdx
  mov rax, 0
  mov r11, 8
  mov r10, 0
  mov r8, 2
  add r10, r8
  imul r11, r10
  sub rax, r11
  mov qword ptr [rbp-408], rax
  call rt_alloc32
  mov qword ptr [rbp-416], rax
  mov rdx, rax
  mov qword ptr [rdx], 2
  mov rax, [rbp-400]
  mov rdx, [rbp-416]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-408]
  mov rdx, [rbp-416]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-424], rdx
  call rt_alloc32
  mov qword ptr [rbp-432], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-384]
  mov rdx, [rbp-432]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-424]
  mov rdx, [rbp-432]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-440], rdx
  lea rax, [rip + .Llit_74]
  mov qword ptr [rbp-448], rax
  call rt_alloc16
  mov qword ptr [rbp-456], rax
  mov rdx, rax
  mov qword ptr [rdx], 2
  mov qword ptr [rbp-464], rdx
  call rt_alloc16
  mov qword ptr [rbp-472], rax
  mov rdx, rax
  mov qword ptr [rdx], 3
  mov qword ptr [rbp-480], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-488], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-480]
  mov rdx, [rbp-488]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-496], rdx
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-504], rax
  mov rdx, rax
  mov qword ptr [rdx], 22
  mov rax, [rbp-448]
  mov rdx, [rbp-504]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-464]
  mov rdx, [rbp-504]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-496]
  mov rdx, [rbp-504]
  mov qword ptr [rdx+24], rax
  mov qword ptr [rbp-512], rdx
  call rt_alloc16
  mov qword ptr [rbp-520], rax
  mov rdx, rax
  mov qword ptr [rdx], 2
  mov qword ptr [rbp-528], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-536], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-528]
  mov rdx, [rbp-536]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-544], rdx
  mov rax, 0
  mov qword ptr [rbp-552], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-560], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-552]
  mov rdx, [rbp-560]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-568], rdx
  call rt_alloc32
  mov qword ptr [rbp-576], rax
  mov rdx, rax
  mov qword ptr [rdx], 23
  mov rax, [rbp-544]
  mov rdx, [rbp-576]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-568]
  mov rdx, [rbp-576]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-584], rdx
  lea rax, [rip + .Llit_75]
  mov qword ptr [rbp-592], rax
  lea rax, [rip + .Llit_76]
  mov qword ptr [rbp-600], rax
  call rt_alloc32
  mov qword ptr [rbp-608], rax
  mov rdx, rax
  mov qword ptr [rdx], 37
  mov rax, [rbp-592]
  mov rdx, [rbp-608]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-600]
  mov rdx, [rbp-608]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-616], rdx
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-624], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-632], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-624]
  mov rdx, [rbp-632]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-640], rdx
  lea rax, [rip + .Llit_77]
  mov qword ptr [rbp-648], rax
  mov rdi, rax
  call vuna_Vuna_x46_Target_x46_Native_x46_Pal_x46_sysNr
  mov qword ptr [rbp-656], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-664], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-656]
  mov rdx, [rbp-664]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-672], rdx
  call rt_alloc32
  mov qword ptr [rbp-680], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-640]
  mov rdx, [rbp-680]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-672]
  mov rdx, [rbp-680]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-688], rdx
  call rt_alloc16
  mov qword ptr [rbp-696], rax
  mov rdx, rax
  mov qword ptr [rdx], 56
  mov qword ptr [rbp-704], rdx
  lea rax, [rip + .Llit_76]
  mov qword ptr [rbp-712], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-720], rax
  mov rdx, rax
  mov qword ptr [rdx], 34
  mov rax, [rbp-712]
  mov rdx, [rbp-720]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-728], rdx
  lea rax, [rip + .Llit_72]
  mov qword ptr [rbp-736], rax
  lea rax, [rip + .Llit_78]
  mov qword ptr [rbp-744], rax
  mov rdi, rax
  call rt_strUnpack
  mov qword ptr [rbp-752], rax
  mov rdi, rax
  call vuna_Base_x46_Data_x46_List_x46_concatMap_x36_s9180
  mov qword ptr [rbp-760], rax
  mov rdi, rax
  call rt_strPack
  mov qword ptr [rbp-768], rax
  mov rdi, [rbp-736]
  mov rsi, rax
  call rt_str_concat
  mov qword ptr [rbp-776], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-784], rax
  mov rdx, rax
  mov qword ptr [rdx], 38
  mov rax, [rbp-776]
  mov rdx, [rbp-784]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-792], rdx
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-800], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-808], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-800]
  mov rdx, [rbp-808]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-816], rdx
  mov rax, 0
  mov qword ptr [rbp-824], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-832], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-824]
  mov rdx, [rbp-832]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-840], rdx
  call rt_alloc32
  mov qword ptr [rbp-848], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-816]
  mov rdx, [rbp-848]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-840]
  mov rdx, [rbp-848]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-856], rdx
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-864], rax
  call rt_alloc32
  mov qword ptr [rbp-872], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-856]
  mov rdx, [rbp-872]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-864]
  mov rdx, [rbp-872]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-880], rdx
  call rt_alloc32
  mov qword ptr [rbp-888], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-792]
  mov rdx, [rbp-888]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-880]
  mov rdx, [rbp-888]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-896], rdx
  call rt_alloc32
  mov qword ptr [rbp-904], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-728]
  mov rdx, [rbp-904]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-896]
  mov rdx, [rbp-904]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-912], rdx
  call rt_alloc32
  mov qword ptr [rbp-920], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-704]
  mov rdx, [rbp-920]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-912]
  mov rdx, [rbp-920]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-928], rdx
  call rt_alloc32
  mov qword ptr [rbp-936], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-688]
  mov rdx, [rbp-936]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-928]
  mov rdx, [rbp-936]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-944], rdx
  call rt_alloc32
  mov qword ptr [rbp-952], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-616]
  mov rdx, [rbp-952]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-944]
  mov rdx, [rbp-952]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-960], rdx
  call rt_alloc32
  mov qword ptr [rbp-968], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-584]
  mov rdx, [rbp-968]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-960]
  mov rdx, [rbp-968]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-976], rdx
  call rt_alloc32
  mov qword ptr [rbp-984], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-512]
  mov rdx, [rbp-984]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-976]
  mov rdx, [rbp-984]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-992], rdx
  call rt_alloc32
  mov qword ptr [rbp-1000], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-440]
  mov rdx, [rbp-1000]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-992]
  mov rdx, [rbp-1000]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-1008], rdx
  call rt_alloc32
  mov qword ptr [rbp-1016], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-352]
  mov rdx, [rbp-1016]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1008]
  mov rdx, [rbp-1016]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-1024], rdx
  call rt_alloc32
  mov qword ptr [rbp-1032], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-312]
  mov rdx, [rbp-1032]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1024]
  mov rdx, [rbp-1032]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-1040], rdx
  call rt_alloc32
  mov qword ptr [rbp-1048], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-248]
  mov rdx, [rbp-1048]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1040]
  mov rdx, [rbp-1048]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-1056], rdx
  call rt_alloc32
  mov qword ptr [rbp-1064], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-176]
  mov rdx, [rbp-1064]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1056]
  mov rdx, [rbp-1064]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-1072], rdx
  call rt_alloc32
  mov qword ptr [rbp-1080], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-112]
  mov rdx, [rbp-1080]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1072]
  mov rdx, [rbp-1080]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-1088], rax
  mov rdi, [rbp-16]
  mov rsi, [rbp-24]
  mov rdx, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Target_x46_Native_x46_Abi_x46_rtFunc
.globl vuna_Vuna_x46_Target_x46_Native_x46_ObsRuntime_x46_obsEscFn
vuna_Vuna_x46_Target_x46_Native_x46_ObsRuntime_x46_obsEscFn:
  push rbp
  mov rbp, rsp
  sub rsp, 4800
  mov qword ptr [rbp-8], 0
  lea rax, [rip + .Llit_79]
  mov qword ptr [rbp-16], rax
  mov rax, 0
  mov qword ptr [rbp-24], rax
  lea rax, [rip + .Llit_80]
  mov qword ptr [rbp-32], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-40], rax
  mov rdx, rax
  mov qword ptr [rdx], 34
  mov rax, [rbp-32]
  mov rdx, [rbp-40]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-48], rdx
  call rt_alloc16
  mov qword ptr [rbp-56], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov qword ptr [rbp-64], rdx
  call rt_alloc16
  mov qword ptr [rbp-72], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov qword ptr [rbp-80], rdx
  call rt_alloc32
  mov qword ptr [rbp-88], rax
  mov rdx, rax
  mov qword ptr [rdx], 25
  mov rax, [rbp-64]
  mov rdx, [rbp-88]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-80]
  mov rdx, [rbp-88]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-96], rdx
  lea rax, [rip + .Llit_81]
  mov qword ptr [rbp-104], rax
  lea rax, [rip + .Llit_82]
  mov qword ptr [rbp-112], rax
  call rt_alloc32
  mov qword ptr [rbp-120], rax
  mov rdx, rax
  mov qword ptr [rdx], 37
  mov rax, [rbp-104]
  mov rdx, [rbp-120]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-112]
  mov rdx, [rbp-120]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-128], rdx
  call rt_alloc16
  mov qword ptr [rbp-136], rax
  mov rdx, rax
  mov qword ptr [rdx], 7
  mov qword ptr [rbp-144], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-152], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-144]
  mov rdx, [rbp-152]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-160], rdx
  call rt_alloc16
  mov qword ptr [rbp-168], rax
  mov rdx, rax
  mov qword ptr [rdx], 3
  mov qword ptr [rbp-176], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-184], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-176]
  mov rdx, [rbp-184]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-192], rdx
  call rt_alloc32
  mov qword ptr [rbp-200], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-160]
  mov rdx, [rbp-200]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-192]
  mov rdx, [rbp-200]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-208], rdx
  lea rax, [rip + .Llit_83]
  mov qword ptr [rbp-216], rax
  call rt_alloc16
  mov qword ptr [rbp-224], rax
  mov rdx, rax
  mov qword ptr [rdx], 7
  mov qword ptr [rbp-232], rdx
  mov rax, 8
  mov qword ptr [rbp-240], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-248], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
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
  mov rax, [rbp-232]
  mov rdx, [rbp-264]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-256]
  mov rdx, [rbp-264]
  mov qword ptr [rdx+24], rax
  mov qword ptr [rbp-272], rdx
  call rt_alloc16
  mov qword ptr [rbp-280], rax
  mov rdx, rax
  mov qword ptr [rdx], 7
  mov qword ptr [rbp-288], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-296], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-288]
  mov rdx, [rbp-296]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-304], rdx
  call rt_alloc16
  mov qword ptr [rbp-312], rax
  mov rdx, rax
  mov qword ptr [rdx], 2
  mov qword ptr [rbp-320], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-328], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-320]
  mov rdx, [rbp-328]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-336], rdx
  call rt_alloc32
  mov qword ptr [rbp-344], rax
  mov rdx, rax
  mov qword ptr [rdx], 23
  mov rax, [rbp-304]
  mov rdx, [rbp-344]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-336]
  mov rdx, [rbp-344]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-352], rdx
  lea rax, [rip + .Llit_84]
  mov qword ptr [rbp-360], rax
  lea rax, [rip + .Llit_82]
  mov qword ptr [rbp-368], rax
  call rt_alloc32
  mov qword ptr [rbp-376], rax
  mov rdx, rax
  mov qword ptr [rdx], 37
  mov rax, [rbp-360]
  mov rdx, [rbp-376]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-368]
  mov rdx, [rbp-376]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-384], rdx
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-392], rax
  call rt_alloc16
  mov qword ptr [rbp-400], rax
  mov rdx, rax
  mov qword ptr [rdx], 4
  mov qword ptr [rbp-408], rdx
  mov rax, 0
  mov qword ptr [rbp-416], rax
  call rt_alloc32
  mov qword ptr [rbp-424], rax
  mov rdx, rax
  mov qword ptr [rdx], 2
  mov rax, [rbp-408]
  mov rdx, [rbp-424]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-416]
  mov rdx, [rbp-424]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-432], rdx
  call rt_alloc32
  mov qword ptr [rbp-440], rax
  mov rdx, rax
  mov qword ptr [rdx], 16
  mov rax, [rbp-392]
  mov rdx, [rbp-440]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-432]
  mov rdx, [rbp-440]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-448], rdx
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-456], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-464], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-456]
  mov rdx, [rbp-464]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-472], rdx
  mov rax, 34
  mov qword ptr [rbp-480], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-488], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-480]
  mov rdx, [rbp-488]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-496], rdx
  call rt_alloc32
  mov qword ptr [rbp-504], rax
  mov rdx, rax
  mov qword ptr [rdx], 23
  mov rax, [rbp-472]
  mov rdx, [rbp-504]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-496]
  mov rdx, [rbp-504]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-512], rdx
  lea rax, [rip + .Llit_85]
  mov qword ptr [rbp-520], rax
  lea rax, [rip + .Llit_86]
  mov qword ptr [rbp-528], rax
  call rt_alloc32
  mov qword ptr [rbp-536], rax
  mov rdx, rax
  mov qword ptr [rdx], 37
  mov rax, [rbp-520]
  mov rdx, [rbp-536]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-528]
  mov rdx, [rbp-536]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-544], rdx
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-552], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-560], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-552]
  mov rdx, [rbp-560]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-568], rdx
  mov rax, 92
  mov qword ptr [rbp-576], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-584], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-576]
  mov rdx, [rbp-584]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-592], rdx
  call rt_alloc32
  mov qword ptr [rbp-600], rax
  mov rdx, rax
  mov qword ptr [rdx], 23
  mov rax, [rbp-568]
  mov rdx, [rbp-600]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-592]
  mov rdx, [rbp-600]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-608], rdx
  lea rax, [rip + .Llit_85]
  mov qword ptr [rbp-616], rax
  lea rax, [rip + .Llit_87]
  mov qword ptr [rbp-624], rax
  call rt_alloc32
  mov qword ptr [rbp-632], rax
  mov rdx, rax
  mov qword ptr [rdx], 37
  mov rax, [rbp-616]
  mov rdx, [rbp-632]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-624]
  mov rdx, [rbp-632]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-640], rdx
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-648], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-656], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-648]
  mov rdx, [rbp-656]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-664], rdx
  mov rax, 10
  mov qword ptr [rbp-672], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-680], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-672]
  mov rdx, [rbp-680]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-688], rdx
  call rt_alloc32
  mov qword ptr [rbp-696], rax
  mov rdx, rax
  mov qword ptr [rdx], 23
  mov rax, [rbp-664]
  mov rdx, [rbp-696]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-688]
  mov rdx, [rbp-696]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-704], rdx
  lea rax, [rip + .Llit_85]
  mov qword ptr [rbp-712], rax
  lea rax, [rip + .Llit_88]
  mov qword ptr [rbp-720], rax
  call rt_alloc32
  mov qword ptr [rbp-728], rax
  mov rdx, rax
  mov qword ptr [rdx], 37
  mov rax, [rbp-712]
  mov rdx, [rbp-728]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-720]
  mov rdx, [rbp-728]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-736], rdx
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-744], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-752], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-744]
  mov rdx, [rbp-752]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-760], rdx
  mov rax, 13
  mov qword ptr [rbp-768], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-776], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-768]
  mov rdx, [rbp-776]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-784], rdx
  call rt_alloc32
  mov qword ptr [rbp-792], rax
  mov rdx, rax
  mov qword ptr [rdx], 23
  mov rax, [rbp-760]
  mov rdx, [rbp-792]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-784]
  mov rdx, [rbp-792]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-800], rdx
  lea rax, [rip + .Llit_85]
  mov qword ptr [rbp-808], rax
  lea rax, [rip + .Llit_89]
  mov qword ptr [rbp-816], rax
  call rt_alloc32
  mov qword ptr [rbp-824], rax
  mov rdx, rax
  mov qword ptr [rdx], 37
  mov rax, [rbp-808]
  mov rdx, [rbp-824]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-816]
  mov rdx, [rbp-824]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-832], rdx
  lea rax, [rip + rt_zero_ctor]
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
  mov rax, 9
  mov qword ptr [rbp-864], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-872], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-864]
  mov rdx, [rbp-872]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-880], rdx
  call rt_alloc32
  mov qword ptr [rbp-888], rax
  mov rdx, rax
  mov qword ptr [rdx], 23
  mov rax, [rbp-856]
  mov rdx, [rbp-888]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-880]
  mov rdx, [rbp-888]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-896], rdx
  lea rax, [rip + .Llit_85]
  mov qword ptr [rbp-904], rax
  lea rax, [rip + .Llit_90]
  mov qword ptr [rbp-912], rax
  call rt_alloc32
  mov qword ptr [rbp-920], rax
  mov rdx, rax
  mov qword ptr [rdx], 37
  mov rax, [rbp-904]
  mov rdx, [rbp-920]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-912]
  mov rdx, [rbp-920]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-928], rdx
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-936], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-944], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-936]
  mov rdx, [rbp-944]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-952], rdx
  mov rax, 32
  mov qword ptr [rbp-960], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-968], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-960]
  mov rdx, [rbp-968]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-976], rdx
  call rt_alloc32
  mov qword ptr [rbp-984], rax
  mov rdx, rax
  mov qword ptr [rdx], 23
  mov rax, [rbp-952]
  mov rdx, [rbp-984]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-976]
  mov rdx, [rbp-984]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-992], rdx
  lea rax, [rip + .Llit_91]
  mov qword ptr [rbp-1000], rax
  lea rax, [rip + .Llit_92]
  mov qword ptr [rbp-1008], rax
  call rt_alloc32
  mov qword ptr [rbp-1016], rax
  mov rdx, rax
  mov qword ptr [rdx], 37
  mov rax, [rbp-1000]
  mov rdx, [rbp-1016]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1008]
  mov rdx, [rbp-1016]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-1024], rdx
  call rt_alloc16
  mov qword ptr [rbp-1032], rax
  mov rdx, rax
  mov qword ptr [rdx], 3
  mov qword ptr [rbp-1040], rdx
  mov rax, 0
  mov qword ptr [rbp-1048], rax
  call rt_alloc32
  mov qword ptr [rbp-1056], rax
  mov rdx, rax
  mov qword ptr [rdx], 2
  mov rax, [rbp-1040]
  mov rdx, [rbp-1056]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1048]
  mov rdx, [rbp-1056]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-1064], rdx
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-1072], rax
  call rt_alloc32
  mov qword ptr [rbp-1080], rax
  mov rdx, rax
  mov qword ptr [rdx], 15
  mov rax, [rbp-1064]
  mov rdx, [rbp-1080]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1072]
  mov rdx, [rbp-1080]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-1088], rdx
  lea rax, [rip + .Llit_83]
  mov qword ptr [rbp-1096], rax
  call rt_alloc16
  mov qword ptr [rbp-1104], rax
  mov rdx, rax
  mov qword ptr [rdx], 3
  mov qword ptr [rbp-1112], rdx
  mov rax, 1
  mov qword ptr [rbp-1120], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1128], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1120]
  mov rdx, [rbp-1128]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-1136], rdx
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-1144], rax
  mov rdx, rax
  mov qword ptr [rdx], 22
  mov rax, [rbp-1096]
  mov rdx, [rbp-1144]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1112]
  mov rdx, [rbp-1144]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-1136]
  mov rdx, [rbp-1144]
  mov qword ptr [rdx+24], rax
  mov qword ptr [rbp-1152], rdx
  lea rax, [rip + .Llit_93]
  mov qword ptr [rbp-1160], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1168], rax
  mov rdx, rax
  mov qword ptr [rdx], 35
  mov rax, [rbp-1160]
  mov rdx, [rbp-1168]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-1176], rdx
  lea rax, [rip + .Llit_86]
  mov qword ptr [rbp-1184], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1192], rax
  mov rdx, rax
  mov qword ptr [rdx], 34
  mov rax, [rbp-1184]
  mov rdx, [rbp-1192]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-1200], rdx
  call rt_alloc16
  mov qword ptr [rbp-1208], rax
  mov rdx, rax
  mov qword ptr [rdx], 3
  mov qword ptr [rbp-1216], rdx
  mov rax, 0
  mov qword ptr [rbp-1224], rax
  call rt_alloc32
  mov qword ptr [rbp-1232], rax
  mov rdx, rax
  mov qword ptr [rdx], 2
  mov rax, [rbp-1216]
  mov rdx, [rbp-1232]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1224]
  mov rdx, [rbp-1232]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-1240], rdx
  mov rax, 92
  mov qword ptr [rbp-1248], rax
  call rt_alloc32
  mov qword ptr [rbp-1256], rax
  mov rdx, rax
  mov qword ptr [rdx], 14
  mov rax, [rbp-1240]
  mov rdx, [rbp-1256]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1248]
  mov rdx, [rbp-1256]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-1264], rdx
  call rt_alloc16
  mov qword ptr [rbp-1272], rax
  mov rdx, rax
  mov qword ptr [rdx], 3
  mov qword ptr [rbp-1280], rdx
  mov rax, 1
  mov qword ptr [rbp-1288], rax
  call rt_alloc32
  mov qword ptr [rbp-1296], rax
  mov rdx, rax
  mov qword ptr [rdx], 2
  mov rax, [rbp-1280]
  mov rdx, [rbp-1296]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1288]
  mov rdx, [rbp-1296]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-1304], rdx
  mov rax, 34
  mov qword ptr [rbp-1312], rax
  call rt_alloc32
  mov qword ptr [rbp-1320], rax
  mov rdx, rax
  mov qword ptr [rdx], 14
  mov rax, [rbp-1304]
  mov rdx, [rbp-1320]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1312]
  mov rdx, [rbp-1320]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-1328], rdx
  lea rax, [rip + .Llit_83]
  mov qword ptr [rbp-1336], rax
  call rt_alloc16
  mov qword ptr [rbp-1344], rax
  mov rdx, rax
  mov qword ptr [rdx], 3
  mov qword ptr [rbp-1352], rdx
  mov rax, 2
  mov qword ptr [rbp-1360], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1368], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1360]
  mov rdx, [rbp-1368]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-1376], rdx
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-1384], rax
  mov rdx, rax
  mov qword ptr [rdx], 22
  mov rax, [rbp-1336]
  mov rdx, [rbp-1384]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1352]
  mov rdx, [rbp-1384]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-1376]
  mov rdx, [rbp-1384]
  mov qword ptr [rdx+24], rax
  mov qword ptr [rbp-1392], rdx
  lea rax, [rip + .Llit_93]
  mov qword ptr [rbp-1400], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1408], rax
  mov rdx, rax
  mov qword ptr [rdx], 35
  mov rax, [rbp-1400]
  mov rdx, [rbp-1408]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-1416], rdx
  lea rax, [rip + .Llit_87]
  mov qword ptr [rbp-1424], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1432], rax
  mov rdx, rax
  mov qword ptr [rdx], 34
  mov rax, [rbp-1424]
  mov rdx, [rbp-1432]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-1440], rdx
  call rt_alloc16
  mov qword ptr [rbp-1448], rax
  mov rdx, rax
  mov qword ptr [rdx], 3
  mov qword ptr [rbp-1456], rdx
  mov rax, 0
  mov qword ptr [rbp-1464], rax
  call rt_alloc32
  mov qword ptr [rbp-1472], rax
  mov rdx, rax
  mov qword ptr [rdx], 2
  mov rax, [rbp-1456]
  mov rdx, [rbp-1472]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1464]
  mov rdx, [rbp-1472]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-1480], rdx
  mov rax, 92
  mov qword ptr [rbp-1488], rax
  call rt_alloc32
  mov qword ptr [rbp-1496], rax
  mov rdx, rax
  mov qword ptr [rdx], 14
  mov rax, [rbp-1480]
  mov rdx, [rbp-1496]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1488]
  mov rdx, [rbp-1496]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-1504], rdx
  call rt_alloc16
  mov qword ptr [rbp-1512], rax
  mov rdx, rax
  mov qword ptr [rdx], 3
  mov qword ptr [rbp-1520], rdx
  mov rax, 1
  mov qword ptr [rbp-1528], rax
  call rt_alloc32
  mov qword ptr [rbp-1536], rax
  mov rdx, rax
  mov qword ptr [rdx], 2
  mov rax, [rbp-1520]
  mov rdx, [rbp-1536]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1528]
  mov rdx, [rbp-1536]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-1544], rdx
  mov rax, 92
  mov qword ptr [rbp-1552], rax
  call rt_alloc32
  mov qword ptr [rbp-1560], rax
  mov rdx, rax
  mov qword ptr [rdx], 14
  mov rax, [rbp-1544]
  mov rdx, [rbp-1560]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1552]
  mov rdx, [rbp-1560]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-1568], rdx
  lea rax, [rip + .Llit_83]
  mov qword ptr [rbp-1576], rax
  call rt_alloc16
  mov qword ptr [rbp-1584], rax
  mov rdx, rax
  mov qword ptr [rdx], 3
  mov qword ptr [rbp-1592], rdx
  mov rax, 2
  mov qword ptr [rbp-1600], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1608], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1600]
  mov rdx, [rbp-1608]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-1616], rdx
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-1624], rax
  mov rdx, rax
  mov qword ptr [rdx], 22
  mov rax, [rbp-1576]
  mov rdx, [rbp-1624]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1592]
  mov rdx, [rbp-1624]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-1616]
  mov rdx, [rbp-1624]
  mov qword ptr [rdx+24], rax
  mov qword ptr [rbp-1632], rdx
  lea rax, [rip + .Llit_93]
  mov qword ptr [rbp-1640], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1648], rax
  mov rdx, rax
  mov qword ptr [rdx], 35
  mov rax, [rbp-1640]
  mov rdx, [rbp-1648]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-1656], rdx
  lea rax, [rip + .Llit_88]
  mov qword ptr [rbp-1664], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1672], rax
  mov rdx, rax
  mov qword ptr [rdx], 34
  mov rax, [rbp-1664]
  mov rdx, [rbp-1672]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-1680], rdx
  call rt_alloc16
  mov qword ptr [rbp-1688], rax
  mov rdx, rax
  mov qword ptr [rdx], 3
  mov qword ptr [rbp-1696], rdx
  mov rax, 0
  mov qword ptr [rbp-1704], rax
  call rt_alloc32
  mov qword ptr [rbp-1712], rax
  mov rdx, rax
  mov qword ptr [rdx], 2
  mov rax, [rbp-1696]
  mov rdx, [rbp-1712]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1704]
  mov rdx, [rbp-1712]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-1720], rdx
  mov rax, 92
  mov qword ptr [rbp-1728], rax
  call rt_alloc32
  mov qword ptr [rbp-1736], rax
  mov rdx, rax
  mov qword ptr [rdx], 14
  mov rax, [rbp-1720]
  mov rdx, [rbp-1736]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1728]
  mov rdx, [rbp-1736]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-1744], rdx
  call rt_alloc16
  mov qword ptr [rbp-1752], rax
  mov rdx, rax
  mov qword ptr [rdx], 3
  mov qword ptr [rbp-1760], rdx
  mov rax, 1
  mov qword ptr [rbp-1768], rax
  call rt_alloc32
  mov qword ptr [rbp-1776], rax
  mov rdx, rax
  mov qword ptr [rdx], 2
  mov rax, [rbp-1760]
  mov rdx, [rbp-1776]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1768]
  mov rdx, [rbp-1776]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-1784], rdx
  mov rax, 110
  mov qword ptr [rbp-1792], rax
  call rt_alloc32
  mov qword ptr [rbp-1800], rax
  mov rdx, rax
  mov qword ptr [rdx], 14
  mov rax, [rbp-1784]
  mov rdx, [rbp-1800]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1792]
  mov rdx, [rbp-1800]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-1808], rdx
  lea rax, [rip + .Llit_83]
  mov qword ptr [rbp-1816], rax
  call rt_alloc16
  mov qword ptr [rbp-1824], rax
  mov rdx, rax
  mov qword ptr [rdx], 3
  mov qword ptr [rbp-1832], rdx
  mov rax, 2
  mov qword ptr [rbp-1840], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1848], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1840]
  mov rdx, [rbp-1848]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-1856], rdx
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-1864], rax
  mov rdx, rax
  mov qword ptr [rdx], 22
  mov rax, [rbp-1816]
  mov rdx, [rbp-1864]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1832]
  mov rdx, [rbp-1864]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-1856]
  mov rdx, [rbp-1864]
  mov qword ptr [rdx+24], rax
  mov qword ptr [rbp-1872], rdx
  lea rax, [rip + .Llit_93]
  mov qword ptr [rbp-1880], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1888], rax
  mov rdx, rax
  mov qword ptr [rdx], 35
  mov rax, [rbp-1880]
  mov rdx, [rbp-1888]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-1896], rdx
  lea rax, [rip + .Llit_89]
  mov qword ptr [rbp-1904], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1912], rax
  mov rdx, rax
  mov qword ptr [rdx], 34
  mov rax, [rbp-1904]
  mov rdx, [rbp-1912]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-1920], rdx
  call rt_alloc16
  mov qword ptr [rbp-1928], rax
  mov rdx, rax
  mov qword ptr [rdx], 3
  mov qword ptr [rbp-1936], rdx
  mov rax, 0
  mov qword ptr [rbp-1944], rax
  call rt_alloc32
  mov qword ptr [rbp-1952], rax
  mov rdx, rax
  mov qword ptr [rdx], 2
  mov rax, [rbp-1936]
  mov rdx, [rbp-1952]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1944]
  mov rdx, [rbp-1952]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-1960], rdx
  mov rax, 92
  mov qword ptr [rbp-1968], rax
  call rt_alloc32
  mov qword ptr [rbp-1976], rax
  mov rdx, rax
  mov qword ptr [rdx], 14
  mov rax, [rbp-1960]
  mov rdx, [rbp-1976]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1968]
  mov rdx, [rbp-1976]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-1984], rdx
  call rt_alloc16
  mov qword ptr [rbp-1992], rax
  mov rdx, rax
  mov qword ptr [rdx], 3
  mov qword ptr [rbp-2000], rdx
  mov rax, 1
  mov qword ptr [rbp-2008], rax
  call rt_alloc32
  mov qword ptr [rbp-2016], rax
  mov rdx, rax
  mov qword ptr [rdx], 2
  mov rax, [rbp-2000]
  mov rdx, [rbp-2016]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-2008]
  mov rdx, [rbp-2016]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-2024], rdx
  mov rax, 114
  mov qword ptr [rbp-2032], rax
  call rt_alloc32
  mov qword ptr [rbp-2040], rax
  mov rdx, rax
  mov qword ptr [rdx], 14
  mov rax, [rbp-2024]
  mov rdx, [rbp-2040]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-2032]
  mov rdx, [rbp-2040]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-2048], rdx
  lea rax, [rip + .Llit_83]
  mov qword ptr [rbp-2056], rax
  call rt_alloc16
  mov qword ptr [rbp-2064], rax
  mov rdx, rax
  mov qword ptr [rdx], 3
  mov qword ptr [rbp-2072], rdx
  mov rax, 2
  mov qword ptr [rbp-2080], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-2088], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-2080]
  mov rdx, [rbp-2088]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-2096], rdx
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-2104], rax
  mov rdx, rax
  mov qword ptr [rdx], 22
  mov rax, [rbp-2056]
  mov rdx, [rbp-2104]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-2072]
  mov rdx, [rbp-2104]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-2096]
  mov rdx, [rbp-2104]
  mov qword ptr [rdx+24], rax
  mov qword ptr [rbp-2112], rdx
  lea rax, [rip + .Llit_93]
  mov qword ptr [rbp-2120], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-2128], rax
  mov rdx, rax
  mov qword ptr [rdx], 35
  mov rax, [rbp-2120]
  mov rdx, [rbp-2128]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-2136], rdx
  lea rax, [rip + .Llit_90]
  mov qword ptr [rbp-2144], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-2152], rax
  mov rdx, rax
  mov qword ptr [rdx], 34
  mov rax, [rbp-2144]
  mov rdx, [rbp-2152]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-2160], rdx
  call rt_alloc16
  mov qword ptr [rbp-2168], rax
  mov rdx, rax
  mov qword ptr [rdx], 3
  mov qword ptr [rbp-2176], rdx
  mov rax, 0
  mov qword ptr [rbp-2184], rax
  call rt_alloc32
  mov qword ptr [rbp-2192], rax
  mov rdx, rax
  mov qword ptr [rdx], 2
  mov rax, [rbp-2176]
  mov rdx, [rbp-2192]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-2184]
  mov rdx, [rbp-2192]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-2200], rdx
  mov rax, 92
  mov qword ptr [rbp-2208], rax
  call rt_alloc32
  mov qword ptr [rbp-2216], rax
  mov rdx, rax
  mov qword ptr [rdx], 14
  mov rax, [rbp-2200]
  mov rdx, [rbp-2216]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-2208]
  mov rdx, [rbp-2216]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-2224], rdx
  call rt_alloc16
  mov qword ptr [rbp-2232], rax
  mov rdx, rax
  mov qword ptr [rdx], 3
  mov qword ptr [rbp-2240], rdx
  mov rax, 1
  mov qword ptr [rbp-2248], rax
  call rt_alloc32
  mov qword ptr [rbp-2256], rax
  mov rdx, rax
  mov qword ptr [rdx], 2
  mov rax, [rbp-2240]
  mov rdx, [rbp-2256]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-2248]
  mov rdx, [rbp-2256]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-2264], rdx
  mov rax, 116
  mov qword ptr [rbp-2272], rax
  call rt_alloc32
  mov qword ptr [rbp-2280], rax
  mov rdx, rax
  mov qword ptr [rdx], 14
  mov rax, [rbp-2264]
  mov rdx, [rbp-2280]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-2272]
  mov rdx, [rbp-2280]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-2288], rdx
  lea rax, [rip + .Llit_83]
  mov qword ptr [rbp-2296], rax
  call rt_alloc16
  mov qword ptr [rbp-2304], rax
  mov rdx, rax
  mov qword ptr [rdx], 3
  mov qword ptr [rbp-2312], rdx
  mov rax, 2
  mov qword ptr [rbp-2320], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-2328], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-2320]
  mov rdx, [rbp-2328]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-2336], rdx
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-2344], rax
  mov rdx, rax
  mov qword ptr [rdx], 22
  mov rax, [rbp-2296]
  mov rdx, [rbp-2344]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-2312]
  mov rdx, [rbp-2344]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-2336]
  mov rdx, [rbp-2344]
  mov qword ptr [rdx+24], rax
  mov qword ptr [rbp-2352], rdx
  lea rax, [rip + .Llit_93]
  mov qword ptr [rbp-2360], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-2368], rax
  mov rdx, rax
  mov qword ptr [rdx], 35
  mov rax, [rbp-2360]
  mov rdx, [rbp-2368]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-2376], rdx
  lea rax, [rip + .Llit_92]
  mov qword ptr [rbp-2384], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-2392], rax
  mov rdx, rax
  mov qword ptr [rdx], 34
  mov rax, [rbp-2384]
  mov rdx, [rbp-2392]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-2400], rdx
  call rt_alloc16
  mov qword ptr [rbp-2408], rax
  mov rdx, rax
  mov qword ptr [rdx], 7
  mov qword ptr [rbp-2416], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-2424], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-2416]
  mov rdx, [rbp-2424]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-2432], rdx
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-2440], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-2448], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-2440]
  mov rdx, [rbp-2448]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-2456], rdx
  call rt_alloc32
  mov qword ptr [rbp-2464], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-2432]
  mov rdx, [rbp-2464]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-2456]
  mov rdx, [rbp-2464]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-2472], rdx
  lea rax, [rip + .Llit_94]
  mov qword ptr [rbp-2480], rax
  call rt_alloc16
  mov qword ptr [rbp-2488], rax
  mov rdx, rax
  mov qword ptr [rdx], 7
  mov qword ptr [rbp-2496], rdx
  mov rax, 4
  mov qword ptr [rbp-2504], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-2512], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-2504]
  mov rdx, [rbp-2512]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-2520], rdx
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-2528], rax
  mov rdx, rax
  mov qword ptr [rdx], 22
  mov rax, [rbp-2480]
  mov rdx, [rbp-2528]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-2496]
  mov rdx, [rbp-2528]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-2520]
  mov rdx, [rbp-2528]
  mov qword ptr [rdx+24], rax
  mov qword ptr [rbp-2536], rdx
  lea rax, [rip + .Llit_95]
  mov qword ptr [rbp-2544], rax
  call rt_alloc16
  mov qword ptr [rbp-2552], rax
  mov rdx, rax
  mov qword ptr [rdx], 7
  mov qword ptr [rbp-2560], rdx
  mov rax, 15
  mov qword ptr [rbp-2568], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-2576], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-2568]
  mov rdx, [rbp-2576]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-2584], rdx
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-2592], rax
  mov rdx, rax
  mov qword ptr [rdx], 22
  mov rax, [rbp-2544]
  mov rdx, [rbp-2592]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-2560]
  mov rdx, [rbp-2592]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-2584]
  mov rdx, [rbp-2592]
  mov qword ptr [rdx+24], rax
  mov qword ptr [rbp-2600], rdx
  lea rax, [rip + .Llit_95]
  mov qword ptr [rbp-2608], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-2616], rax
  mov rax, 15
  mov qword ptr [rbp-2624], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-2632], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-2624]
  mov rdx, [rbp-2632]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-2640], rdx
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-2648], rax
  mov rdx, rax
  mov qword ptr [rdx], 22
  mov rax, [rbp-2608]
  mov rdx, [rbp-2648]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-2616]
  mov rdx, [rbp-2648]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-2640]
  mov rdx, [rbp-2648]
  mov qword ptr [rdx+24], rax
  mov qword ptr [rbp-2656], rdx
  call rt_alloc16
  mov qword ptr [rbp-2664], rax
  mov rdx, rax
  mov qword ptr [rdx], 8
  mov qword ptr [rbp-2672], rdx
  lea rax, [rip + .Llit_40]
  mov qword ptr [rbp-2680], rax
  lea rax, [rip + .Llit_63]
  mov qword ptr [rbp-2688], rax
  mov rdi, rax
  call rt_strUnpack
  mov qword ptr [rbp-2696], rax
  mov rdi, rax
  call vuna_Base_x46_Data_x46_List_x46_concatMap_x36_s9180
  mov qword ptr [rbp-2704], rax
  mov rdi, rax
  call rt_strPack
  mov qword ptr [rbp-2712], rax
  mov rdi, [rbp-2680]
  mov rsi, rax
  call rt_str_concat
  mov qword ptr [rbp-2720], rax
  call rt_alloc32
  mov qword ptr [rbp-2728], rax
  mov rdx, rax
  mov qword ptr [rdx], 18
  mov rax, [rbp-2672]
  mov rdx, [rbp-2728]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-2720]
  mov rdx, [rbp-2728]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-2736], rdx
  call rt_alloc16
  mov qword ptr [rbp-2744], rax
  mov rdx, rax
  mov qword ptr [rdx], 3
  mov qword ptr [rbp-2752], rdx
  mov rax, 0
  mov qword ptr [rbp-2760], rax
  call rt_alloc32
  mov qword ptr [rbp-2768], rax
  mov rdx, rax
  mov qword ptr [rdx], 2
  mov rax, [rbp-2752]
  mov rdx, [rbp-2768]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-2760]
  mov rdx, [rbp-2768]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-2776], rdx
  mov rax, 92
  mov qword ptr [rbp-2784], rax
  call rt_alloc32
  mov qword ptr [rbp-2792], rax
  mov rdx, rax
  mov qword ptr [rdx], 14
  mov rax, [rbp-2776]
  mov rdx, [rbp-2792]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-2784]
  mov rdx, [rbp-2792]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-2800], rdx
  call rt_alloc16
  mov qword ptr [rbp-2808], rax
  mov rdx, rax
  mov qword ptr [rdx], 3
  mov qword ptr [rbp-2816], rdx
  mov rax, 1
  mov qword ptr [rbp-2824], rax
  call rt_alloc32
  mov qword ptr [rbp-2832], rax
  mov rdx, rax
  mov qword ptr [rdx], 2
  mov rax, [rbp-2816]
  mov rdx, [rbp-2832]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-2824]
  mov rdx, [rbp-2832]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-2840], rdx
  mov rax, 117
  mov qword ptr [rbp-2848], rax
  call rt_alloc32
  mov qword ptr [rbp-2856], rax
  mov rdx, rax
  mov qword ptr [rdx], 14
  mov rax, [rbp-2840]
  mov rdx, [rbp-2856]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-2848]
  mov rdx, [rbp-2856]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-2864], rdx
  call rt_alloc16
  mov qword ptr [rbp-2872], rax
  mov rdx, rax
  mov qword ptr [rdx], 3
  mov qword ptr [rbp-2880], rdx
  mov rax, 2
  mov qword ptr [rbp-2888], rax
  call rt_alloc32
  mov qword ptr [rbp-2896], rax
  mov rdx, rax
  mov qword ptr [rdx], 2
  mov rax, [rbp-2880]
  mov rdx, [rbp-2896]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-2888]
  mov rdx, [rbp-2896]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-2904], rdx
  mov rax, 48
  mov qword ptr [rbp-2912], rax
  call rt_alloc32
  mov qword ptr [rbp-2920], rax
  mov rdx, rax
  mov qword ptr [rdx], 14
  mov rax, [rbp-2904]
  mov rdx, [rbp-2920]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-2912]
  mov rdx, [rbp-2920]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-2928], rdx
  call rt_alloc16
  mov qword ptr [rbp-2936], rax
  mov rdx, rax
  mov qword ptr [rdx], 3
  mov qword ptr [rbp-2944], rdx
  mov rax, 3
  mov qword ptr [rbp-2952], rax
  call rt_alloc32
  mov qword ptr [rbp-2960], rax
  mov rdx, rax
  mov qword ptr [rdx], 2
  mov rax, [rbp-2944]
  mov rdx, [rbp-2960]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-2952]
  mov rdx, [rbp-2960]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-2968], rdx
  mov rax, 48
  mov qword ptr [rbp-2976], rax
  call rt_alloc32
  mov qword ptr [rbp-2984], rax
  mov rdx, rax
  mov qword ptr [rdx], 14
  mov rax, [rbp-2968]
  mov rdx, [rbp-2984]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-2976]
  mov rdx, [rbp-2984]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-2992], rdx
  call rt_alloc16
  mov qword ptr [rbp-3000], rax
  mov rdx, rax
  mov qword ptr [rdx], 7
  mov qword ptr [rbp-3008], rdx
  call rt_alloc16
  mov qword ptr [rbp-3016], rax
  mov rdx, rax
  mov qword ptr [rdx], 8
  mov qword ptr [rbp-3024], rdx
  call rt_alloc16
  mov qword ptr [rbp-3032], rax
  mov rdx, rax
  mov qword ptr [rdx], 7
  mov qword ptr [rbp-3040], rdx
  mov rax, 0
  mov qword ptr [rbp-3048], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-3056], rax
  mov rdx, rax
  mov qword ptr [rdx], 3
  mov rax, [rbp-3024]
  mov rdx, [rbp-3056]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-3040]
  mov rdx, [rbp-3056]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-3048]
  mov rdx, [rbp-3056]
  mov qword ptr [rdx+24], rax
  mov qword ptr [rbp-3064], rdx
  call rt_alloc32
  mov qword ptr [rbp-3072], rax
  mov rdx, rax
  mov qword ptr [rdx], 16
  mov rax, [rbp-3008]
  mov rdx, [rbp-3072]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-3064]
  mov rdx, [rbp-3072]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-3080], rdx
  call rt_alloc16
  mov qword ptr [rbp-3088], rax
  mov rdx, rax
  mov qword ptr [rdx], 3
  mov qword ptr [rbp-3096], rdx
  mov rax, 4
  mov qword ptr [rbp-3104], rax
  call rt_alloc32
  mov qword ptr [rbp-3112], rax
  mov rdx, rax
  mov qword ptr [rdx], 2
  mov rax, [rbp-3096]
  mov rdx, [rbp-3112]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-3104]
  mov rdx, [rbp-3112]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-3120], rdx
  call rt_alloc16
  mov qword ptr [rbp-3128], rax
  mov rdx, rax
  mov qword ptr [rdx], 7
  mov qword ptr [rbp-3136], rdx
  call rt_alloc32
  mov qword ptr [rbp-3144], rax
  mov rdx, rax
  mov qword ptr [rdx], 15
  mov rax, [rbp-3120]
  mov rdx, [rbp-3144]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-3136]
  mov rdx, [rbp-3144]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-3152], rdx
  call rt_alloc16
  mov qword ptr [rbp-3160], rax
  mov rdx, rax
  mov qword ptr [rdx], 7
  mov qword ptr [rbp-3168], rdx
  call rt_alloc16
  mov qword ptr [rbp-3176], rax
  mov rdx, rax
  mov qword ptr [rdx], 8
  mov qword ptr [rbp-3184], rdx
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-3192], rax
  mov rax, 0
  mov qword ptr [rbp-3200], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-3208], rax
  mov rdx, rax
  mov qword ptr [rdx], 3
  mov rax, [rbp-3184]
  mov rdx, [rbp-3208]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-3192]
  mov rdx, [rbp-3208]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-3200]
  mov rdx, [rbp-3208]
  mov qword ptr [rdx+24], rax
  mov qword ptr [rbp-3216], rdx
  call rt_alloc32
  mov qword ptr [rbp-3224], rax
  mov rdx, rax
  mov qword ptr [rdx], 16
  mov rax, [rbp-3168]
  mov rdx, [rbp-3224]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-3216]
  mov rdx, [rbp-3224]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-3232], rdx
  call rt_alloc16
  mov qword ptr [rbp-3240], rax
  mov rdx, rax
  mov qword ptr [rdx], 3
  mov qword ptr [rbp-3248], rdx
  mov rax, 5
  mov qword ptr [rbp-3256], rax
  call rt_alloc32
  mov qword ptr [rbp-3264], rax
  mov rdx, rax
  mov qword ptr [rdx], 2
  mov rax, [rbp-3248]
  mov rdx, [rbp-3264]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-3256]
  mov rdx, [rbp-3264]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-3272], rdx
  call rt_alloc16
  mov qword ptr [rbp-3280], rax
  mov rdx, rax
  mov qword ptr [rdx], 7
  mov qword ptr [rbp-3288], rdx
  call rt_alloc32
  mov qword ptr [rbp-3296], rax
  mov rdx, rax
  mov qword ptr [rdx], 15
  mov rax, [rbp-3272]
  mov rdx, [rbp-3296]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-3288]
  mov rdx, [rbp-3296]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-3304], rdx
  lea rax, [rip + .Llit_83]
  mov qword ptr [rbp-3312], rax
  call rt_alloc16
  mov qword ptr [rbp-3320], rax
  mov rdx, rax
  mov qword ptr [rdx], 3
  mov qword ptr [rbp-3328], rdx
  mov rax, 6
  mov qword ptr [rbp-3336], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-3344], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-3336]
  mov rdx, [rbp-3344]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-3352], rdx
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-3360], rax
  mov rdx, rax
  mov qword ptr [rdx], 22
  mov rax, [rbp-3312]
  mov rdx, [rbp-3360]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-3328]
  mov rdx, [rbp-3360]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-3352]
  mov rdx, [rbp-3360]
  mov qword ptr [rdx+24], rax
  mov qword ptr [rbp-3368], rdx
  lea rax, [rip + .Llit_93]
  mov qword ptr [rbp-3376], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-3384], rax
  mov rdx, rax
  mov qword ptr [rdx], 35
  mov rax, [rbp-3376]
  mov rdx, [rbp-3384]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-3392], rdx
  lea rax, [rip + .Llit_93]
  mov qword ptr [rbp-3400], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-3408], rax
  mov rdx, rax
  mov qword ptr [rdx], 34
  mov rax, [rbp-3400]
  mov rdx, [rbp-3408]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-3416], rdx
  lea rax, [rip + .Llit_83]
  mov qword ptr [rbp-3424], rax
  call rt_alloc16
  mov qword ptr [rbp-3432], rax
  mov rdx, rax
  mov qword ptr [rdx], 4
  mov qword ptr [rbp-3440], rdx
  mov rax, 1
  mov qword ptr [rbp-3448], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-3456], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-3448]
  mov rdx, [rbp-3456]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-3464], rdx
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-3472], rax
  mov rdx, rax
  mov qword ptr [rdx], 22
  mov rax, [rbp-3424]
  mov rdx, [rbp-3472]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-3440]
  mov rdx, [rbp-3472]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-3464]
  mov rdx, [rbp-3472]
  mov qword ptr [rdx+24], rax
  mov qword ptr [rbp-3480], rdx
  lea rax, [rip + .Llit_74]
  mov qword ptr [rbp-3488], rax
  call rt_alloc16
  mov qword ptr [rbp-3496], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov qword ptr [rbp-3504], rdx
  mov rax, 1
  mov qword ptr [rbp-3512], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-3520], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-3512]
  mov rdx, [rbp-3520]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-3528], rdx
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-3536], rax
  mov rdx, rax
  mov qword ptr [rdx], 22
  mov rax, [rbp-3488]
  mov rdx, [rbp-3536]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-3504]
  mov rdx, [rbp-3536]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-3528]
  mov rdx, [rbp-3536]
  mov qword ptr [rdx+24], rax
  mov qword ptr [rbp-3544], rdx
  lea rax, [rip + .Llit_80]
  mov qword ptr [rbp-3552], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-3560], rax
  mov rdx, rax
  mov qword ptr [rdx], 35
  mov rax, [rbp-3552]
  mov rdx, [rbp-3560]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-3568], rdx
  lea rax, [rip + .Llit_82]
  mov qword ptr [rbp-3576], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-3584], rax
  mov rdx, rax
  mov qword ptr [rdx], 34
  mov rax, [rbp-3576]
  mov rdx, [rbp-3584]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-3592], rdx
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-3600], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-3608], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-3600]
  mov rdx, [rbp-3608]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-3616], rdx
  call rt_alloc16
  mov qword ptr [rbp-3624], rax
  mov rdx, rax
  mov qword ptr [rdx], 3
  mov qword ptr [rbp-3632], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-3640], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-3632]
  mov rdx, [rbp-3640]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-3648], rdx
  call rt_alloc32
  mov qword ptr [rbp-3656], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-3616]
  mov rdx, [rbp-3656]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-3648]
  mov rdx, [rbp-3656]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-3664], rdx
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-3672], rax
  call rt_alloc32
  mov qword ptr [rbp-3680], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-3664]
  mov rdx, [rbp-3680]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-3672]
  mov rdx, [rbp-3680]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-3688], rdx
  call rt_alloc32
  mov qword ptr [rbp-3696], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-3592]
  mov rdx, [rbp-3696]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-3688]
  mov rdx, [rbp-3696]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-3704], rdx
  call rt_alloc32
  mov qword ptr [rbp-3712], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-3568]
  mov rdx, [rbp-3712]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-3704]
  mov rdx, [rbp-3712]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-3720], rdx
  call rt_alloc32
  mov qword ptr [rbp-3728], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-3544]
  mov rdx, [rbp-3728]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-3720]
  mov rdx, [rbp-3728]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-3736], rdx
  call rt_alloc32
  mov qword ptr [rbp-3744], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-3480]
  mov rdx, [rbp-3744]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-3736]
  mov rdx, [rbp-3744]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-3752], rdx
  call rt_alloc32
  mov qword ptr [rbp-3760], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-3416]
  mov rdx, [rbp-3760]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-3752]
  mov rdx, [rbp-3760]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-3768], rdx
  call rt_alloc32
  mov qword ptr [rbp-3776], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-3392]
  mov rdx, [rbp-3776]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-3768]
  mov rdx, [rbp-3776]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-3784], rdx
  call rt_alloc32
  mov qword ptr [rbp-3792], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-3368]
  mov rdx, [rbp-3792]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-3784]
  mov rdx, [rbp-3792]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-3800], rdx
  call rt_alloc32
  mov qword ptr [rbp-3808], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-3304]
  mov rdx, [rbp-3808]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-3800]
  mov rdx, [rbp-3808]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-3816], rdx
  call rt_alloc32
  mov qword ptr [rbp-3824], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-3232]
  mov rdx, [rbp-3824]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-3816]
  mov rdx, [rbp-3824]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-3832], rdx
  call rt_alloc32
  mov qword ptr [rbp-3840], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-3152]
  mov rdx, [rbp-3840]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-3832]
  mov rdx, [rbp-3840]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-3848], rdx
  call rt_alloc32
  mov qword ptr [rbp-3856], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-3080]
  mov rdx, [rbp-3856]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-3848]
  mov rdx, [rbp-3856]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-3864], rdx
  call rt_alloc32
  mov qword ptr [rbp-3872], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-2992]
  mov rdx, [rbp-3872]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-3864]
  mov rdx, [rbp-3872]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-3880], rdx
  call rt_alloc32
  mov qword ptr [rbp-3888], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-2928]
  mov rdx, [rbp-3888]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-3880]
  mov rdx, [rbp-3888]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-3896], rdx
  call rt_alloc32
  mov qword ptr [rbp-3904], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-2864]
  mov rdx, [rbp-3904]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-3896]
  mov rdx, [rbp-3904]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-3912], rdx
  call rt_alloc32
  mov qword ptr [rbp-3920], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-2800]
  mov rdx, [rbp-3920]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-3912]
  mov rdx, [rbp-3920]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-3928], rdx
  call rt_alloc32
  mov qword ptr [rbp-3936], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-2736]
  mov rdx, [rbp-3936]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-3928]
  mov rdx, [rbp-3936]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-3944], rdx
  call rt_alloc32
  mov qword ptr [rbp-3952], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-2656]
  mov rdx, [rbp-3952]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-3944]
  mov rdx, [rbp-3952]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-3960], rdx
  call rt_alloc32
  mov qword ptr [rbp-3968], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-2600]
  mov rdx, [rbp-3968]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-3960]
  mov rdx, [rbp-3968]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-3976], rdx
  call rt_alloc32
  mov qword ptr [rbp-3984], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-2536]
  mov rdx, [rbp-3984]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-3976]
  mov rdx, [rbp-3984]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-3992], rdx
  call rt_alloc32
  mov qword ptr [rbp-4000], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-2472]
  mov rdx, [rbp-4000]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-3992]
  mov rdx, [rbp-4000]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-4008], rdx
  call rt_alloc32
  mov qword ptr [rbp-4016], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-2400]
  mov rdx, [rbp-4016]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-4008]
  mov rdx, [rbp-4016]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-4024], rdx
  call rt_alloc32
  mov qword ptr [rbp-4032], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-2376]
  mov rdx, [rbp-4032]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-4024]
  mov rdx, [rbp-4032]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-4040], rdx
  call rt_alloc32
  mov qword ptr [rbp-4048], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-2352]
  mov rdx, [rbp-4048]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-4040]
  mov rdx, [rbp-4048]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-4056], rdx
  call rt_alloc32
  mov qword ptr [rbp-4064], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-2288]
  mov rdx, [rbp-4064]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-4056]
  mov rdx, [rbp-4064]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-4072], rdx
  call rt_alloc32
  mov qword ptr [rbp-4080], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-2224]
  mov rdx, [rbp-4080]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-4072]
  mov rdx, [rbp-4080]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-4088], rdx
  call rt_alloc32
  mov qword ptr [rbp-4096], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-2160]
  mov rdx, [rbp-4096]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-4088]
  mov rdx, [rbp-4096]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-4104], rdx
  call rt_alloc32
  mov qword ptr [rbp-4112], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-2136]
  mov rdx, [rbp-4112]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-4104]
  mov rdx, [rbp-4112]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-4120], rdx
  call rt_alloc32
  mov qword ptr [rbp-4128], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-2112]
  mov rdx, [rbp-4128]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-4120]
  mov rdx, [rbp-4128]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-4136], rdx
  call rt_alloc32
  mov qword ptr [rbp-4144], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-2048]
  mov rdx, [rbp-4144]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-4136]
  mov rdx, [rbp-4144]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-4152], rdx
  call rt_alloc32
  mov qword ptr [rbp-4160], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1984]
  mov rdx, [rbp-4160]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-4152]
  mov rdx, [rbp-4160]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-4168], rdx
  call rt_alloc32
  mov qword ptr [rbp-4176], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1920]
  mov rdx, [rbp-4176]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-4168]
  mov rdx, [rbp-4176]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-4184], rdx
  call rt_alloc32
  mov qword ptr [rbp-4192], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1896]
  mov rdx, [rbp-4192]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-4184]
  mov rdx, [rbp-4192]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-4200], rdx
  call rt_alloc32
  mov qword ptr [rbp-4208], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1872]
  mov rdx, [rbp-4208]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-4200]
  mov rdx, [rbp-4208]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-4216], rdx
  call rt_alloc32
  mov qword ptr [rbp-4224], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1808]
  mov rdx, [rbp-4224]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-4216]
  mov rdx, [rbp-4224]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-4232], rdx
  call rt_alloc32
  mov qword ptr [rbp-4240], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1744]
  mov rdx, [rbp-4240]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-4232]
  mov rdx, [rbp-4240]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-4248], rdx
  call rt_alloc32
  mov qword ptr [rbp-4256], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1680]
  mov rdx, [rbp-4256]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-4248]
  mov rdx, [rbp-4256]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-4264], rdx
  call rt_alloc32
  mov qword ptr [rbp-4272], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1656]
  mov rdx, [rbp-4272]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-4264]
  mov rdx, [rbp-4272]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-4280], rdx
  call rt_alloc32
  mov qword ptr [rbp-4288], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1632]
  mov rdx, [rbp-4288]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-4280]
  mov rdx, [rbp-4288]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-4296], rdx
  call rt_alloc32
  mov qword ptr [rbp-4304], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1568]
  mov rdx, [rbp-4304]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-4296]
  mov rdx, [rbp-4304]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-4312], rdx
  call rt_alloc32
  mov qword ptr [rbp-4320], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1504]
  mov rdx, [rbp-4320]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-4312]
  mov rdx, [rbp-4320]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-4328], rdx
  call rt_alloc32
  mov qword ptr [rbp-4336], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1440]
  mov rdx, [rbp-4336]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-4328]
  mov rdx, [rbp-4336]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-4344], rdx
  call rt_alloc32
  mov qword ptr [rbp-4352], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1416]
  mov rdx, [rbp-4352]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-4344]
  mov rdx, [rbp-4352]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-4360], rdx
  call rt_alloc32
  mov qword ptr [rbp-4368], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1392]
  mov rdx, [rbp-4368]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-4360]
  mov rdx, [rbp-4368]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-4376], rdx
  call rt_alloc32
  mov qword ptr [rbp-4384], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1328]
  mov rdx, [rbp-4384]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-4376]
  mov rdx, [rbp-4384]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-4392], rdx
  call rt_alloc32
  mov qword ptr [rbp-4400], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1264]
  mov rdx, [rbp-4400]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-4392]
  mov rdx, [rbp-4400]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-4408], rdx
  call rt_alloc32
  mov qword ptr [rbp-4416], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1200]
  mov rdx, [rbp-4416]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-4408]
  mov rdx, [rbp-4416]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-4424], rdx
  call rt_alloc32
  mov qword ptr [rbp-4432], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1176]
  mov rdx, [rbp-4432]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-4424]
  mov rdx, [rbp-4432]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-4440], rdx
  call rt_alloc32
  mov qword ptr [rbp-4448], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1152]
  mov rdx, [rbp-4448]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-4440]
  mov rdx, [rbp-4448]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-4456], rdx
  call rt_alloc32
  mov qword ptr [rbp-4464], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1088]
  mov rdx, [rbp-4464]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-4456]
  mov rdx, [rbp-4464]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-4472], rdx
  call rt_alloc32
  mov qword ptr [rbp-4480], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1024]
  mov rdx, [rbp-4480]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-4472]
  mov rdx, [rbp-4480]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-4488], rdx
  call rt_alloc32
  mov qword ptr [rbp-4496], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-992]
  mov rdx, [rbp-4496]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-4488]
  mov rdx, [rbp-4496]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-4504], rdx
  call rt_alloc32
  mov qword ptr [rbp-4512], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-928]
  mov rdx, [rbp-4512]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-4504]
  mov rdx, [rbp-4512]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-4520], rdx
  call rt_alloc32
  mov qword ptr [rbp-4528], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-896]
  mov rdx, [rbp-4528]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-4520]
  mov rdx, [rbp-4528]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-4536], rdx
  call rt_alloc32
  mov qword ptr [rbp-4544], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-832]
  mov rdx, [rbp-4544]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-4536]
  mov rdx, [rbp-4544]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-4552], rdx
  call rt_alloc32
  mov qword ptr [rbp-4560], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-800]
  mov rdx, [rbp-4560]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-4552]
  mov rdx, [rbp-4560]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-4568], rdx
  call rt_alloc32
  mov qword ptr [rbp-4576], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-736]
  mov rdx, [rbp-4576]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-4568]
  mov rdx, [rbp-4576]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-4584], rdx
  call rt_alloc32
  mov qword ptr [rbp-4592], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-704]
  mov rdx, [rbp-4592]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-4584]
  mov rdx, [rbp-4592]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-4600], rdx
  call rt_alloc32
  mov qword ptr [rbp-4608], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-640]
  mov rdx, [rbp-4608]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-4600]
  mov rdx, [rbp-4608]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-4616], rdx
  call rt_alloc32
  mov qword ptr [rbp-4624], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-608]
  mov rdx, [rbp-4624]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-4616]
  mov rdx, [rbp-4624]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-4632], rdx
  call rt_alloc32
  mov qword ptr [rbp-4640], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-544]
  mov rdx, [rbp-4640]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-4632]
  mov rdx, [rbp-4640]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-4648], rdx
  call rt_alloc32
  mov qword ptr [rbp-4656], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-512]
  mov rdx, [rbp-4656]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-4648]
  mov rdx, [rbp-4656]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-4664], rdx
  call rt_alloc32
  mov qword ptr [rbp-4672], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-448]
  mov rdx, [rbp-4672]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-4664]
  mov rdx, [rbp-4672]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-4680], rdx
  call rt_alloc32
  mov qword ptr [rbp-4688], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-384]
  mov rdx, [rbp-4688]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-4680]
  mov rdx, [rbp-4688]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-4696], rdx
  call rt_alloc32
  mov qword ptr [rbp-4704], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-352]
  mov rdx, [rbp-4704]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-4696]
  mov rdx, [rbp-4704]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-4712], rdx
  call rt_alloc32
  mov qword ptr [rbp-4720], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-272]
  mov rdx, [rbp-4720]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-4712]
  mov rdx, [rbp-4720]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-4728], rdx
  call rt_alloc32
  mov qword ptr [rbp-4736], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-208]
  mov rdx, [rbp-4736]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-4728]
  mov rdx, [rbp-4736]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-4744], rdx
  call rt_alloc32
  mov qword ptr [rbp-4752], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-128]
  mov rdx, [rbp-4752]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-4744]
  mov rdx, [rbp-4752]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-4760], rdx
  call rt_alloc32
  mov qword ptr [rbp-4768], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-96]
  mov rdx, [rbp-4768]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-4760]
  mov rdx, [rbp-4768]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-4776], rdx
  call rt_alloc32
  mov qword ptr [rbp-4784], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-48]
  mov rdx, [rbp-4784]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-4776]
  mov rdx, [rbp-4784]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-4792], rax
  mov rdi, [rbp-16]
  mov rsi, [rbp-24]
  mov rdx, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Target_x46_Native_x46_Abi_x46_rtFunc
.globl vuna_Vuna_x46_Target_x46_Native_x46_ObsRuntime_x46_obsLevelFn
vuna_Vuna_x46_Target_x46_Native_x46_ObsRuntime_x46_obsLevelFn:
  push rbp
  mov rbp, rsp
  sub rsp, 1952
  mov qword ptr [rbp-8], 0
  lea rax, [rip + .Llit_96]
  mov qword ptr [rbp-16], rax
  mov rax, 8
  mov qword ptr [rbp-24], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-32], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-40], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-32]
  mov rdx, [rbp-40]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-48], rdx
  mov rax, [rip + rt_caf_Vuna_x46_Target_x46_Native_x46_ObsRuntime_x46_obsLevelLabel]
  mov qword ptr [rbp-56], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-64], rax
  mov rdx, rax
  mov qword ptr [rdx], 5
  mov rax, [rbp-56]
  mov rdx, [rbp-64]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-72], rdx
  call rt_alloc32
  mov qword ptr [rbp-80], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-48]
  mov rdx, [rbp-80]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-72]
  mov rdx, [rbp-80]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-88], rdx
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-96], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-104], rax
  call rt_alloc32
  mov qword ptr [rbp-112], rax
  mov rdx, rax
  mov qword ptr [rdx], 25
  mov rax, [rbp-96]
  mov rdx, [rbp-112]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-104]
  mov rdx, [rbp-112]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-120], rdx
  lea rax, [rip + .Llit_97]
  mov qword ptr [rbp-128], rax
  lea rax, [rip + .Llit_98]
  mov qword ptr [rbp-136], rax
  call rt_alloc32
  mov qword ptr [rbp-144], rax
  mov rdx, rax
  mov qword ptr [rdx], 37
  mov rax, [rbp-128]
  mov rdx, [rbp-144]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-136]
  mov rdx, [rbp-144]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-152], rdx
  call rt_alloc16
  mov qword ptr [rbp-160], rax
  mov rdx, rax
  mov qword ptr [rdx], 4
  mov qword ptr [rbp-168], rdx
  lea rax, [rip + .Llit_40]
  mov qword ptr [rbp-176], rax
  lea rax, [rip + .Llit_41]
  mov qword ptr [rbp-184], rax
  mov rdi, rax
  call rt_strUnpack
  mov qword ptr [rbp-192], rax
  mov rdi, rax
  call vuna_Base_x46_Data_x46_List_x46_concatMap_x36_s9180
  mov qword ptr [rbp-200], rax
  mov rdi, rax
  call rt_strPack
  mov qword ptr [rbp-208], rax
  mov rdi, [rbp-176]
  mov rsi, rax
  call rt_str_concat
  mov qword ptr [rbp-216], rax
  call rt_alloc32
  mov qword ptr [rbp-224], rax
  mov rdx, rax
  mov qword ptr [rdx], 18
  mov rax, [rbp-168]
  mov rdx, [rbp-224]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-216]
  mov rdx, [rbp-224]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-232], rdx
  lea rax, [rip + .Llit_72]
  mov qword ptr [rbp-240], rax
  lea rax, [rip + .Llit_99]
  mov qword ptr [rbp-248], rax
  mov rdi, rax
  call rt_strUnpack
  mov qword ptr [rbp-256], rax
  mov rdi, rax
  call vuna_Base_x46_Data_x46_List_x46_concatMap_x36_s9180
  mov qword ptr [rbp-264], rax
  mov rdi, rax
  call rt_strPack
  mov qword ptr [rbp-272], rax
  mov rdi, [rbp-240]
  mov rsi, rax
  call rt_str_concat
  mov qword ptr [rbp-280], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-288], rax
  mov rdx, rax
  mov qword ptr [rdx], 38
  mov rax, [rbp-280]
  mov rdx, [rbp-288]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-296], rdx
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-304], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-312], rax
  call rt_alloc32
  mov qword ptr [rbp-320], rax
  mov rdx, rax
  mov qword ptr [rdx], 25
  mov rax, [rbp-304]
  mov rdx, [rbp-320]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-312]
  mov rdx, [rbp-320]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-328], rdx
  lea rax, [rip + .Llit_81]
  mov qword ptr [rbp-336], rax
  lea rax, [rip + .Llit_100]
  mov qword ptr [rbp-344], rax
  call rt_alloc32
  mov qword ptr [rbp-352], rax
  mov rdx, rax
  mov qword ptr [rdx], 37
  mov rax, [rbp-336]
  mov rdx, [rbp-352]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-344]
  mov rdx, [rbp-352]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-360], rdx
  call rt_alloc16
  mov qword ptr [rbp-368], rax
  mov rdx, rax
  mov qword ptr [rdx], 4
  mov qword ptr [rbp-376], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-384], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-376]
  mov rdx, [rbp-384]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-392], rdx
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-400], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-408], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-400]
  mov rdx, [rbp-408]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-416], rdx
  call rt_alloc32
  mov qword ptr [rbp-424], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-392]
  mov rdx, [rbp-424]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-416]
  mov rdx, [rbp-424]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-432], rdx
  lea rax, [rip + .Llit_72]
  mov qword ptr [rbp-440], rax
  lea rax, [rip + .Llit_101]
  mov qword ptr [rbp-448], rax
  mov rdi, rax
  call rt_strUnpack
  mov qword ptr [rbp-456], rax
  mov rdi, rax
  call vuna_Base_x46_Data_x46_List_x46_concatMap_x36_s9180
  mov qword ptr [rbp-464], rax
  mov rdi, rax
  call rt_strPack
  mov qword ptr [rbp-472], rax
  mov rdi, [rbp-440]
  mov rsi, rax
  call rt_str_concat
  mov qword ptr [rbp-480], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-488], rax
  mov rdx, rax
  mov qword ptr [rdx], 38
  mov rax, [rbp-480]
  mov rdx, [rbp-488]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-496], rdx
  call rt_alloc16
  mov qword ptr [rbp-504], rax
  mov rdx, rax
  mov qword ptr [rdx], 2
  mov qword ptr [rbp-512], rdx
  call rt_alloc16
  mov qword ptr [rbp-520], rax
  mov rdx, rax
  mov qword ptr [rdx], 2
  mov qword ptr [rbp-528], rdx
  call rt_alloc32
  mov qword ptr [rbp-536], rax
  mov rdx, rax
  mov qword ptr [rdx], 25
  mov rax, [rbp-512]
  mov rdx, [rbp-536]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-528]
  mov rdx, [rbp-536]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-544], rdx
  lea rax, [rip + .Llit_81]
  mov qword ptr [rbp-552], rax
  lea rax, [rip + .Llit_100]
  mov qword ptr [rbp-560], rax
  call rt_alloc32
  mov qword ptr [rbp-568], rax
  mov rdx, rax
  mov qword ptr [rdx], 37
  mov rax, [rbp-552]
  mov rdx, [rbp-568]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-560]
  mov rdx, [rbp-568]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-576], rdx
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-584], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-592], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-584]
  mov rdx, [rbp-592]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-600], rdx
  mov rax, 3
  mov qword ptr [rbp-608], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-616], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-608]
  mov rdx, [rbp-616]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-624], rdx
  call rt_alloc32
  mov qword ptr [rbp-632], rax
  mov rdx, rax
  mov qword ptr [rdx], 23
  mov rax, [rbp-600]
  mov rdx, [rbp-632]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-624]
  mov rdx, [rbp-632]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-640], rdx
  lea rax, [rip + .Llit_75]
  mov qword ptr [rbp-648], rax
  lea rax, [rip + .Llit_102]
  mov qword ptr [rbp-656], rax
  call rt_alloc32
  mov qword ptr [rbp-664], rax
  mov rdx, rax
  mov qword ptr [rdx], 37
  mov rax, [rbp-648]
  mov rdx, [rbp-664]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-656]
  mov rdx, [rbp-664]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-672], rdx
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-680], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-688], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-680]
  mov rdx, [rbp-688]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-696], rdx
  mov rax, 3
  mov qword ptr [rbp-704], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-712], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-704]
  mov rdx, [rbp-712]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-720], rdx
  call rt_alloc32
  mov qword ptr [rbp-728], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-696]
  mov rdx, [rbp-728]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-720]
  mov rdx, [rbp-728]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-736], rdx
  lea rax, [rip + .Llit_102]
  mov qword ptr [rbp-744], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-752], rax
  mov rdx, rax
  mov qword ptr [rdx], 35
  mov rax, [rbp-744]
  mov rdx, [rbp-752]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-760], rdx
  lea rax, [rip + .Llit_100]
  mov qword ptr [rbp-768], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-776], rax
  mov rdx, rax
  mov qword ptr [rdx], 34
  mov rax, [rbp-768]
  mov rdx, [rbp-776]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-784], rdx
  lea rax, [rip + .Llit_103]
  mov qword ptr [rbp-792], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-800], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-808], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-816], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-808]
  mov rdx, [rbp-816]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-824], rdx
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-832], rax
  mov rdx, rax
  mov qword ptr [rdx], 22
  mov rax, [rbp-792]
  mov rdx, [rbp-832]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-800]
  mov rdx, [rbp-832]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-824]
  mov rdx, [rbp-832]
  mov qword ptr [rdx+24], rax
  mov qword ptr [rbp-840], rdx
  lea rax, [rip + .Llit_102]
  mov qword ptr [rbp-848], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-856], rax
  mov rdx, rax
  mov qword ptr [rdx], 34
  mov rax, [rbp-848]
  mov rdx, [rbp-856]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-864], rdx
  call rt_alloc16
  mov qword ptr [rbp-872], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov qword ptr [rbp-880], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-888], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-880]
  mov rdx, [rbp-888]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-896], rdx
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-904], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-912], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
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
  lea rax, [rip + .Llit_83]
  mov qword ptr [rbp-944], rax
  call rt_alloc16
  mov qword ptr [rbp-952], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov qword ptr [rbp-960], rdx
  mov rax, 1
  mov qword ptr [rbp-968], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-976], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-968]
  mov rdx, [rbp-976]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-984], rdx
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-992], rax
  mov rdx, rax
  mov qword ptr [rdx], 22
  mov rax, [rbp-944]
  mov rdx, [rbp-992]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-960]
  mov rdx, [rbp-992]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-984]
  mov rdx, [rbp-992]
  mov qword ptr [rdx+24], rax
  mov qword ptr [rbp-1000], rdx
  mov rax, [rip + rt_caf_Vuna_x46_Target_x46_Native_x46_ObsRuntime_x46_obsLevelLabel]
  mov qword ptr [rbp-1008], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1016], rax
  mov rdx, rax
  mov qword ptr [rdx], 5
  mov rax, [rbp-1008]
  mov rdx, [rbp-1016]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-1024], rdx
  call rt_alloc16
  mov qword ptr [rbp-1032], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov qword ptr [rbp-1040], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1048], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-1040]
  mov rdx, [rbp-1048]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-1056], rdx
  call rt_alloc32
  mov qword ptr [rbp-1064], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-1024]
  mov rdx, [rbp-1064]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1056]
  mov rdx, [rbp-1064]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-1072], rdx
  call rt_alloc16
  mov qword ptr [rbp-1080], rax
  mov rdx, rax
  mov qword ptr [rdx], 5
  mov qword ptr [rbp-1088], rdx
  mov rax, 0
  mov r11, 8
  mov r10, 0
  mov r8, 2
  add r10, r8
  imul r11, r10
  sub rax, r11
  mov qword ptr [rbp-1096], rax
  call rt_alloc32
  mov qword ptr [rbp-1104], rax
  mov rdx, rax
  mov qword ptr [rdx], 2
  mov rax, [rbp-1088]
  mov rdx, [rbp-1104]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1096]
  mov rdx, [rbp-1104]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-1112], rdx
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-1120], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1128], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-1120]
  mov rdx, [rbp-1128]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-1136], rdx
  call rt_alloc32
  mov qword ptr [rbp-1144], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-1112]
  mov rdx, [rbp-1144]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1136]
  mov rdx, [rbp-1144]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-1152], rdx
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-1160], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1168], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-1160]
  mov rdx, [rbp-1168]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-1176], rdx
  lea rax, [rip + .Llit_104]
  mov qword ptr [rbp-1184], rax
  mov rdi, rax
  call vuna_Vuna_x46_Target_x46_Native_x46_Pal_x46_sysNr
  mov qword ptr [rbp-1192], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1200], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1192]
  mov rdx, [rbp-1200]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-1208], rdx
  call rt_alloc32
  mov qword ptr [rbp-1216], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-1176]
  mov rdx, [rbp-1216]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1208]
  mov rdx, [rbp-1216]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-1224], rdx
  call rt_alloc16
  mov qword ptr [rbp-1232], rax
  mov rdx, rax
  mov qword ptr [rdx], 56
  mov qword ptr [rbp-1240], rdx
  mov rax, [rip + rt_caf_Vuna_x46_Target_x46_Native_x46_ObsRuntime_x46_obsPidLabel]
  mov qword ptr [rbp-1248], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1256], rax
  mov rdx, rax
  mov qword ptr [rdx], 5
  mov rax, [rbp-1248]
  mov rdx, [rbp-1256]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-1264], rdx
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-1272], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1280], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-1272]
  mov rdx, [rbp-1280]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-1288], rdx
  call rt_alloc32
  mov qword ptr [rbp-1296], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-1264]
  mov rdx, [rbp-1296]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1288]
  mov rdx, [rbp-1296]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-1304], rdx
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-1312], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1320], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-1312]
  mov rdx, [rbp-1320]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-1328], rdx
  call rt_alloc16
  mov qword ptr [rbp-1336], rax
  mov rdx, rax
  mov qword ptr [rdx], 5
  mov qword ptr [rbp-1344], rdx
  mov rax, 0
  mov r11, 8
  mov r10, 0
  mov r8, 2
  add r10, r8
  imul r11, r10
  sub rax, r11
  mov qword ptr [rbp-1352], rax
  call rt_alloc32
  mov qword ptr [rbp-1360], rax
  mov rdx, rax
  mov qword ptr [rdx], 2
  mov rax, [rbp-1344]
  mov rdx, [rbp-1360]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1352]
  mov rdx, [rbp-1360]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-1368], rdx
  call rt_alloc32
  mov qword ptr [rbp-1376], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-1328]
  mov rdx, [rbp-1376]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1368]
  mov rdx, [rbp-1376]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-1384], rdx
  call rt_alloc16
  mov qword ptr [rbp-1392], rax
  mov rdx, rax
  mov qword ptr [rdx], 55
  mov qword ptr [rbp-1400], rdx
  lea rax, [rip + .Llit_98]
  mov qword ptr [rbp-1408], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1416], rax
  mov rdx, rax
  mov qword ptr [rdx], 34
  mov rax, [rbp-1408]
  mov rdx, [rbp-1416]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-1424], rdx
  lea rax, [rip + .Llit_74]
  mov qword ptr [rbp-1432], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-1440], rax
  mov rax, 1
  mov qword ptr [rbp-1448], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1456], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1448]
  mov rdx, [rbp-1456]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-1464], rdx
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-1472], rax
  mov rdx, rax
  mov qword ptr [rdx], 22
  mov rax, [rbp-1432]
  mov rdx, [rbp-1472]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1440]
  mov rdx, [rbp-1472]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-1464]
  mov rdx, [rbp-1472]
  mov qword ptr [rdx+24], rax
  mov qword ptr [rbp-1480], rdx
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-1488], rax
  call rt_alloc32
  mov qword ptr [rbp-1496], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1480]
  mov rdx, [rbp-1496]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1488]
  mov rdx, [rbp-1496]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-1504], rdx
  call rt_alloc32
  mov qword ptr [rbp-1512], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1424]
  mov rdx, [rbp-1512]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1504]
  mov rdx, [rbp-1512]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-1520], rdx
  call rt_alloc32
  mov qword ptr [rbp-1528], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1400]
  mov rdx, [rbp-1528]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1520]
  mov rdx, [rbp-1528]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-1536], rdx
  call rt_alloc32
  mov qword ptr [rbp-1544], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1384]
  mov rdx, [rbp-1544]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1536]
  mov rdx, [rbp-1544]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-1552], rdx
  call rt_alloc32
  mov qword ptr [rbp-1560], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1304]
  mov rdx, [rbp-1560]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1552]
  mov rdx, [rbp-1560]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-1568], rdx
  call rt_alloc32
  mov qword ptr [rbp-1576], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1240]
  mov rdx, [rbp-1576]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1568]
  mov rdx, [rbp-1576]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-1584], rdx
  call rt_alloc32
  mov qword ptr [rbp-1592], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1224]
  mov rdx, [rbp-1592]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1584]
  mov rdx, [rbp-1592]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-1600], rdx
  call rt_alloc32
  mov qword ptr [rbp-1608], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1152]
  mov rdx, [rbp-1608]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1600]
  mov rdx, [rbp-1608]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-1616], rdx
  call rt_alloc32
  mov qword ptr [rbp-1624], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1072]
  mov rdx, [rbp-1624]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1616]
  mov rdx, [rbp-1624]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-1632], rdx
  call rt_alloc32
  mov qword ptr [rbp-1640], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1000]
  mov rdx, [rbp-1640]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1632]
  mov rdx, [rbp-1640]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-1648], rdx
  call rt_alloc32
  mov qword ptr [rbp-1656], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-936]
  mov rdx, [rbp-1656]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1648]
  mov rdx, [rbp-1656]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-1664], rdx
  call rt_alloc32
  mov qword ptr [rbp-1672], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-864]
  mov rdx, [rbp-1672]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1664]
  mov rdx, [rbp-1672]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-1680], rdx
  call rt_alloc32
  mov qword ptr [rbp-1688], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-840]
  mov rdx, [rbp-1688]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1680]
  mov rdx, [rbp-1688]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-1696], rdx
  call rt_alloc32
  mov qword ptr [rbp-1704], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-784]
  mov rdx, [rbp-1704]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1696]
  mov rdx, [rbp-1704]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-1712], rdx
  call rt_alloc32
  mov qword ptr [rbp-1720], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-760]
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
  mov rax, [rbp-736]
  mov rdx, [rbp-1736]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1728]
  mov rdx, [rbp-1736]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-1744], rdx
  call rt_alloc32
  mov qword ptr [rbp-1752], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-672]
  mov rdx, [rbp-1752]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1744]
  mov rdx, [rbp-1752]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-1760], rdx
  call rt_alloc32
  mov qword ptr [rbp-1768], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-640]
  mov rdx, [rbp-1768]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1760]
  mov rdx, [rbp-1768]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-1776], rdx
  call rt_alloc32
  mov qword ptr [rbp-1784], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-576]
  mov rdx, [rbp-1784]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1776]
  mov rdx, [rbp-1784]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-1792], rdx
  call rt_alloc32
  mov qword ptr [rbp-1800], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-544]
  mov rdx, [rbp-1800]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1792]
  mov rdx, [rbp-1800]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-1808], rdx
  call rt_alloc32
  mov qword ptr [rbp-1816], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-496]
  mov rdx, [rbp-1816]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1808]
  mov rdx, [rbp-1816]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-1824], rdx
  call rt_alloc32
  mov qword ptr [rbp-1832], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-432]
  mov rdx, [rbp-1832]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1824]
  mov rdx, [rbp-1832]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-1840], rdx
  call rt_alloc32
  mov qword ptr [rbp-1848], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-360]
  mov rdx, [rbp-1848]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1840]
  mov rdx, [rbp-1848]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-1856], rdx
  call rt_alloc32
  mov qword ptr [rbp-1864], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-328]
  mov rdx, [rbp-1864]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1856]
  mov rdx, [rbp-1864]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-1872], rdx
  call rt_alloc32
  mov qword ptr [rbp-1880], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-296]
  mov rdx, [rbp-1880]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1872]
  mov rdx, [rbp-1880]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-1888], rdx
  call rt_alloc32
  mov qword ptr [rbp-1896], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-232]
  mov rdx, [rbp-1896]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1888]
  mov rdx, [rbp-1896]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-1904], rdx
  call rt_alloc32
  mov qword ptr [rbp-1912], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-152]
  mov rdx, [rbp-1912]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1904]
  mov rdx, [rbp-1912]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-1920], rdx
  call rt_alloc32
  mov qword ptr [rbp-1928], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-120]
  mov rdx, [rbp-1928]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1920]
  mov rdx, [rbp-1928]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-1936], rdx
  call rt_alloc32
  mov qword ptr [rbp-1944], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-88]
  mov rdx, [rbp-1944]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1936]
  mov rdx, [rbp-1944]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-1952], rax
  mov rdi, [rbp-16]
  mov rsi, [rbp-24]
  mov rdx, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Target_x46_Native_x46_Abi_x46_rtFunc
.globl vuna_Vuna_x46_Target_x46_Native_x46_ObsRuntime_x46_obsPathFn
vuna_Vuna_x46_Target_x46_Native_x46_ObsRuntime_x46_obsPathFn:
  push rbp
  mov rbp, rsp
  sub rsp, 3200
  mov qword ptr [rbp-8], 0
  lea rax, [rip + .Llit_105]
  mov qword ptr [rbp-16], rax
  mov rax, 8
  mov qword ptr [rbp-24], rax
  call rt_alloc16
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov qword ptr [rdx], 4
  mov qword ptr [rbp-40], rdx
  lea rax, [rip + .Llit_40]
  mov qword ptr [rbp-48], rax
  lea rax, [rip + .Llit_42]
  mov qword ptr [rbp-56], rax
  mov rdi, rax
  call rt_strUnpack
  mov qword ptr [rbp-64], rax
  mov rdi, rax
  call vuna_Base_x46_Data_x46_List_x46_concatMap_x36_s9180
  mov qword ptr [rbp-72], rax
  mov rdi, rax
  call rt_strPack
  mov qword ptr [rbp-80], rax
  mov rdi, [rbp-48]
  mov rsi, rax
  call rt_str_concat
  mov qword ptr [rbp-88], rax
  call rt_alloc32
  mov qword ptr [rbp-96], rax
  mov rdx, rax
  mov qword ptr [rdx], 18
  mov rax, [rbp-40]
  mov rdx, [rbp-96]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-88]
  mov rdx, [rbp-96]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-104], rdx
  lea rax, [rip + .Llit_72]
  mov qword ptr [rbp-112], rax
  lea rax, [rip + .Llit_99]
  mov qword ptr [rbp-120], rax
  mov rdi, rax
  call rt_strUnpack
  mov qword ptr [rbp-128], rax
  mov rdi, rax
  call vuna_Base_x46_Data_x46_List_x46_concatMap_x36_s9180
  mov qword ptr [rbp-136], rax
  mov rdi, rax
  call rt_strPack
  mov qword ptr [rbp-144], rax
  mov rdi, [rbp-112]
  mov rsi, rax
  call rt_str_concat
  mov qword ptr [rbp-152], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-160], rax
  mov rdx, rax
  mov qword ptr [rdx], 38
  mov rax, [rbp-152]
  mov rdx, [rbp-160]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-168], rdx
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-176], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-184], rax
  call rt_alloc32
  mov qword ptr [rbp-192], rax
  mov rdx, rax
  mov qword ptr [rdx], 25
  mov rax, [rbp-176]
  mov rdx, [rbp-192]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-184]
  mov rdx, [rbp-192]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-200], rdx
  lea rax, [rip + .Llit_81]
  mov qword ptr [rbp-208], rax
  lea rax, [rip + .Llit_106]
  mov qword ptr [rbp-216], rax
  call rt_alloc32
  mov qword ptr [rbp-224], rax
  mov rdx, rax
  mov qword ptr [rdx], 37
  mov rax, [rbp-208]
  mov rdx, [rbp-224]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-216]
  mov rdx, [rbp-224]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-232], rdx
  call rt_alloc16
  mov qword ptr [rbp-240], rax
  mov rdx, rax
  mov qword ptr [rdx], 4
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
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-272], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-280], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-272]
  mov rdx, [rbp-280]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-288], rdx
  call rt_alloc32
  mov qword ptr [rbp-296], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-264]
  mov rdx, [rbp-296]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-288]
  mov rdx, [rbp-296]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-304], rdx
  call rt_alloc16
  mov qword ptr [rbp-312], rax
  mov rdx, rax
  mov qword ptr [rdx], 3
  mov qword ptr [rbp-320], rdx
  mov rax, [rip + rt_caf_Vuna_x46_Target_x46_Native_x46_ObsRuntime_x46_obsPathLabel]
  mov qword ptr [rbp-328], rax
  call rt_alloc32
  mov qword ptr [rbp-336], rax
  mov rdx, rax
  mov qword ptr [rdx], 18
  mov rax, [rbp-320]
  mov rdx, [rbp-336]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-328]
  mov rdx, [rbp-336]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-344], rdx
  call rt_alloc16
  mov qword ptr [rbp-352], rax
  mov rdx, rax
  mov qword ptr [rdx], 2
  mov qword ptr [rbp-360], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-368], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-360]
  mov rdx, [rbp-368]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-376], rdx
  mov rax, [rip + rt_caf_Vuna_x46_Target_x46_Native_x46_Pal_x46_pathMaxUsable]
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
  call rt_alloc32
  mov qword ptr [rbp-408], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-376]
  mov rdx, [rbp-408]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-400]
  mov rdx, [rbp-408]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-416], rdx
  lea rax, [rip + .Llit_72]
  mov qword ptr [rbp-424], rax
  lea rax, [rip + .Llit_107]
  mov qword ptr [rbp-432], rax
  mov rdi, rax
  call rt_strUnpack
  mov qword ptr [rbp-440], rax
  mov rdi, rax
  call vuna_Base_x46_Data_x46_List_x46_concatMap_x36_s9180
  mov qword ptr [rbp-448], rax
  mov rdi, rax
  call rt_strPack
  mov qword ptr [rbp-456], rax
  mov rdi, [rbp-424]
  mov rsi, rax
  call rt_str_concat
  mov qword ptr [rbp-464], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-472], rax
  mov rdx, rax
  mov qword ptr [rdx], 38
  mov rax, [rbp-464]
  mov rdx, [rbp-472]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-480], rdx
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-488], rax
  mov rax, [rip + rt_caf_Vuna_x46_Target_x46_Native_x46_ObsRuntime_x46_obsPathLabel]
  mov qword ptr [rbp-496], rax
  call rt_alloc32
  mov qword ptr [rbp-504], rax
  mov rdx, rax
  mov qword ptr [rdx], 18
  mov rax, [rbp-488]
  mov rdx, [rbp-504]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-496]
  mov rdx, [rbp-504]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-512], rdx
  call rt_alloc16
  mov qword ptr [rbp-520], rax
  mov rdx, rax
  mov qword ptr [rdx], 55
  mov qword ptr [rbp-528], rdx
  lea rax, [rip + .Llit_106]
  mov qword ptr [rbp-536], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-544], rax
  mov rdx, rax
  mov qword ptr [rdx], 34
  mov rax, [rbp-536]
  mov rdx, [rbp-544]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-552], rdx
  call rt_alloc16
  mov qword ptr [rbp-560], rax
  mov rdx, rax
  mov qword ptr [rdx], 4
  mov qword ptr [rbp-568], rdx
  lea rax, [rip + .Llit_40]
  mov qword ptr [rbp-576], rax
  lea rax, [rip + .Llit_43]
  mov qword ptr [rbp-584], rax
  mov rdi, rax
  call rt_strUnpack
  mov qword ptr [rbp-592], rax
  mov rdi, rax
  call vuna_Base_x46_Data_x46_List_x46_concatMap_x36_s9180
  mov qword ptr [rbp-600], rax
  mov rdi, rax
  call rt_strPack
  mov qword ptr [rbp-608], rax
  mov rdi, [rbp-576]
  mov rsi, rax
  call rt_str_concat
  mov qword ptr [rbp-616], rax
  call rt_alloc32
  mov qword ptr [rbp-624], rax
  mov rdx, rax
  mov qword ptr [rdx], 18
  mov rax, [rbp-568]
  mov rdx, [rbp-624]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-616]
  mov rdx, [rbp-624]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-632], rdx
  lea rax, [rip + .Llit_72]
  mov qword ptr [rbp-640], rax
  lea rax, [rip + .Llit_99]
  mov qword ptr [rbp-648], rax
  mov rdi, rax
  call rt_strUnpack
  mov qword ptr [rbp-656], rax
  mov rdi, rax
  call vuna_Base_x46_Data_x46_List_x46_concatMap_x36_s9180
  mov qword ptr [rbp-664], rax
  mov rdi, rax
  call rt_strPack
  mov qword ptr [rbp-672], rax
  mov rdi, [rbp-640]
  mov rsi, rax
  call rt_str_concat
  mov qword ptr [rbp-680], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-688], rax
  mov rdx, rax
  mov qword ptr [rdx], 38
  mov rax, [rbp-680]
  mov rdx, [rbp-688]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-696], rdx
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-704], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-712], rax
  call rt_alloc32
  mov qword ptr [rbp-720], rax
  mov rdx, rax
  mov qword ptr [rdx], 25
  mov rax, [rbp-704]
  mov rdx, [rbp-720]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-712]
  mov rdx, [rbp-720]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-728], rdx
  lea rax, [rip + .Llit_81]
  mov qword ptr [rbp-736], rax
  lea rax, [rip + .Llit_108]
  mov qword ptr [rbp-744], rax
  call rt_alloc32
  mov qword ptr [rbp-752], rax
  mov rdx, rax
  mov qword ptr [rdx], 37
  mov rax, [rbp-736]
  mov rdx, [rbp-752]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-744]
  mov rdx, [rbp-752]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-760], rdx
  call rt_alloc16
  mov qword ptr [rbp-768], rax
  mov rdx, rax
  mov qword ptr [rdx], 5
  mov qword ptr [rbp-776], rdx
  mov rax, 0
  mov r11, 8
  mov r10, 0
  mov r8, 2
  add r10, r8
  imul r11, r10
  sub rax, r11
  mov qword ptr [rbp-784], rax
  call rt_alloc32
  mov qword ptr [rbp-792], rax
  mov rdx, rax
  mov qword ptr [rdx], 2
  mov rax, [rbp-776]
  mov rdx, [rbp-792]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-784]
  mov rdx, [rbp-792]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-800], rdx
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-808], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-816], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-808]
  mov rdx, [rbp-816]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-824], rdx
  call rt_alloc32
  mov qword ptr [rbp-832], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-800]
  mov rdx, [rbp-832]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-824]
  mov rdx, [rbp-832]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-840], rdx
  call rt_alloc16
  mov qword ptr [rbp-848], rax
  mov rdx, rax
  mov qword ptr [rdx], 4
  mov qword ptr [rbp-856], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-864], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-856]
  mov rdx, [rbp-864]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-872], rdx
  mov rax, [rip + rt_caf_Vuna_x46_Target_x46_Native_x46_Pal_x46_atFdCwd]
  mov qword ptr [rbp-880], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-888], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-880]
  mov rdx, [rbp-888]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-896], rdx
  call rt_alloc32
  mov qword ptr [rbp-904], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-872]
  mov rdx, [rbp-904]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-896]
  mov rdx, [rbp-904]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-912], rdx
  call rt_alloc16
  mov qword ptr [rbp-920], rax
  mov rdx, rax
  mov qword ptr [rdx], 3
  mov qword ptr [rbp-928], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-936], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-928]
  mov rdx, [rbp-936]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-944], rdx
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-952], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-960], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-952]
  mov rdx, [rbp-960]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-968], rdx
  call rt_alloc32
  mov qword ptr [rbp-976], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-944]
  mov rdx, [rbp-976]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-968]
  mov rdx, [rbp-976]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-984], rdx
  call rt_alloc16
  mov qword ptr [rbp-992], rax
  mov rdx, rax
  mov qword ptr [rdx], 2
  mov qword ptr [rbp-1000], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1008], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-1000]
  mov rdx, [rbp-1008]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-1016], rdx
  mov rax, [rip + rt_caf_Vuna_x46_Target_x46_Native_x46_Pal_x46_modeDirDefault]
  mov qword ptr [rbp-1024], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1032], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1024]
  mov rdx, [rbp-1032]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-1040], rdx
  call rt_alloc32
  mov qword ptr [rbp-1048], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-1016]
  mov rdx, [rbp-1048]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1040]
  mov rdx, [rbp-1048]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-1056], rdx
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-1064], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1072], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-1064]
  mov rdx, [rbp-1072]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-1080], rdx
  lea rax, [rip + .Llit_109]
  mov qword ptr [rbp-1088], rax
  mov rdi, rax
  call vuna_Vuna_x46_Target_x46_Native_x46_Pal_x46_sysNr
  mov qword ptr [rbp-1096], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1104], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1096]
  mov rdx, [rbp-1104]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-1112], rdx
  call rt_alloc32
  mov qword ptr [rbp-1120], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-1080]
  mov rdx, [rbp-1120]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1112]
  mov rdx, [rbp-1120]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-1128], rdx
  call rt_alloc16
  mov qword ptr [rbp-1136], rax
  mov rdx, rax
  mov qword ptr [rdx], 56
  mov qword ptr [rbp-1144], rdx
  call rt_alloc16
  mov qword ptr [rbp-1152], rax
  mov rdx, rax
  mov qword ptr [rdx], 4
  mov qword ptr [rbp-1160], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1168], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-1160]
  mov rdx, [rbp-1168]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-1176], rdx
  call rt_alloc16
  mov qword ptr [rbp-1184], rax
  mov rdx, rax
  mov qword ptr [rdx], 5
  mov qword ptr [rbp-1192], rdx
  mov rax, 0
  mov r11, 8
  mov r10, 0
  mov r8, 2
  add r10, r8
  imul r11, r10
  sub rax, r11
  mov qword ptr [rbp-1200], rax
  call rt_alloc32
  mov qword ptr [rbp-1208], rax
  mov rdx, rax
  mov qword ptr [rdx], 2
  mov rax, [rbp-1192]
  mov rdx, [rbp-1208]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1200]
  mov rdx, [rbp-1208]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-1216], rdx
  call rt_alloc32
  mov qword ptr [rbp-1224], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-1176]
  mov rdx, [rbp-1224]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1216]
  mov rdx, [rbp-1224]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-1232], rdx
  call rt_alloc16
  mov qword ptr [rbp-1240], rax
  mov rdx, rax
  mov qword ptr [rdx], 3
  mov qword ptr [rbp-1248], rdx
  mov rax, [rip + rt_caf_Vuna_x46_Target_x46_Native_x46_ObsRuntime_x46_obsPathLabel]
  mov qword ptr [rbp-1256], rax
  call rt_alloc32
  mov qword ptr [rbp-1264], rax
  mov rdx, rax
  mov qword ptr [rdx], 18
  mov rax, [rbp-1248]
  mov rdx, [rbp-1264]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1256]
  mov rdx, [rbp-1264]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-1272], rdx
  call rt_alloc16
  mov qword ptr [rbp-1280], rax
  mov rdx, rax
  mov qword ptr [rdx], 2
  mov qword ptr [rbp-1288], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1296], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-1288]
  mov rdx, [rbp-1296]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-1304], rdx
  mov rax, [rip + rt_caf_Vuna_x46_Target_x46_Native_x46_Pal_x46_pathMaxUsable]
  mov qword ptr [rbp-1312], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1320], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1312]
  mov rdx, [rbp-1320]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-1328], rdx
  call rt_alloc32
  mov qword ptr [rbp-1336], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-1304]
  mov rdx, [rbp-1336]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1328]
  mov rdx, [rbp-1336]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-1344], rdx
  lea rax, [rip + .Llit_72]
  mov qword ptr [rbp-1352], rax
  lea rax, [rip + .Llit_107]
  mov qword ptr [rbp-1360], rax
  mov rdi, rax
  call rt_strUnpack
  mov qword ptr [rbp-1368], rax
  mov rdi, rax
  call vuna_Base_x46_Data_x46_List_x46_concatMap_x36_s9180
  mov qword ptr [rbp-1376], rax
  mov rdi, rax
  call rt_strPack
  mov qword ptr [rbp-1384], rax
  mov rdi, [rbp-1352]
  mov rsi, rax
  call rt_str_concat
  mov qword ptr [rbp-1392], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1400], rax
  mov rdx, rax
  mov qword ptr [rdx], 38
  mov rax, [rbp-1392]
  mov rdx, [rbp-1400]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-1408], rdx
  call rt_alloc16
  mov qword ptr [rbp-1416], rax
  mov rdx, rax
  mov qword ptr [rdx], 5
  mov qword ptr [rbp-1424], rdx
  mov rax, 0
  mov r11, 8
  mov r10, 0
  mov r8, 2
  add r10, r8
  imul r11, r10
  sub rax, r11
  mov qword ptr [rbp-1432], rax
  call rt_alloc32
  mov qword ptr [rbp-1440], rax
  mov rdx, rax
  mov qword ptr [rdx], 2
  mov rax, [rbp-1424]
  mov rdx, [rbp-1440]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1432]
  mov rdx, [rbp-1440]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-1448], rdx
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-1456], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1464], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-1456]
  mov rdx, [rbp-1464]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-1472], rdx
  call rt_alloc32
  mov qword ptr [rbp-1480], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-1448]
  mov rdx, [rbp-1480]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1472]
  mov rdx, [rbp-1480]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-1488], rdx
  call rt_alloc16
  mov qword ptr [rbp-1496], rax
  mov rdx, rax
  mov qword ptr [rdx], 4
  mov qword ptr [rbp-1504], rdx
  lea rax, [rip + .Llit_40]
  mov qword ptr [rbp-1512], rax
  lea rax, [rip + .Llit_61]
  mov qword ptr [rbp-1520], rax
  mov rdi, rax
  call rt_strUnpack
  mov qword ptr [rbp-1528], rax
  mov rdi, rax
  call vuna_Base_x46_Data_x46_List_x46_concatMap_x36_s9180
  mov qword ptr [rbp-1536], rax
  mov rdi, rax
  call rt_strPack
  mov qword ptr [rbp-1544], rax
  mov rdi, [rbp-1512]
  mov rsi, rax
  call rt_str_concat
  mov qword ptr [rbp-1552], rax
  call rt_alloc32
  mov qword ptr [rbp-1560], rax
  mov rdx, rax
  mov qword ptr [rdx], 18
  mov rax, [rbp-1504]
  mov rdx, [rbp-1560]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1552]
  mov rdx, [rbp-1560]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-1568], rdx
  call rt_alloc16
  mov qword ptr [rbp-1576], rax
  mov rdx, rax
  mov qword ptr [rdx], 3
  mov qword ptr [rbp-1584], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1592], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-1584]
  mov rdx, [rbp-1592]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-1600], rdx
  call rt_alloc16
  mov qword ptr [rbp-1608], rax
  mov rdx, rax
  mov qword ptr [rdx], 5
  mov qword ptr [rbp-1616], rdx
  mov rax, 0
  mov r11, 8
  mov r10, 0
  mov r8, 2
  add r10, r8
  imul r11, r10
  sub rax, r11
  mov qword ptr [rbp-1624], rax
  call rt_alloc32
  mov qword ptr [rbp-1632], rax
  mov rdx, rax
  mov qword ptr [rdx], 2
  mov rax, [rbp-1616]
  mov rdx, [rbp-1632]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1624]
  mov rdx, [rbp-1632]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-1640], rdx
  call rt_alloc32
  mov qword ptr [rbp-1648], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-1600]
  mov rdx, [rbp-1648]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1640]
  mov rdx, [rbp-1648]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-1656], rdx
  call rt_alloc16
  mov qword ptr [rbp-1664], rax
  mov rdx, rax
  mov qword ptr [rdx], 2
  mov qword ptr [rbp-1672], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1680], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-1672]
  mov rdx, [rbp-1680]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-1688], rdx
  mov rax, [rip + rt_caf_Vuna_x46_Target_x46_Native_x46_Pal_x46_pathMaxUsable]
  mov qword ptr [rbp-1696], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1704], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1696]
  mov rdx, [rbp-1704]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-1712], rdx
  call rt_alloc32
  mov qword ptr [rbp-1720], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-1688]
  mov rdx, [rbp-1720]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1712]
  mov rdx, [rbp-1720]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-1728], rdx
  lea rax, [rip + .Llit_72]
  mov qword ptr [rbp-1736], rax
  lea rax, [rip + .Llit_107]
  mov qword ptr [rbp-1744], rax
  mov rdi, rax
  call rt_strUnpack
  mov qword ptr [rbp-1752], rax
  mov rdi, rax
  call vuna_Base_x46_Data_x46_List_x46_concatMap_x36_s9180
  mov qword ptr [rbp-1760], rax
  mov rdi, rax
  call rt_strPack
  mov qword ptr [rbp-1768], rax
  mov rdi, [rbp-1736]
  mov rsi, rax
  call rt_str_concat
  mov qword ptr [rbp-1776], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1784], rax
  mov rdx, rax
  mov qword ptr [rdx], 38
  mov rax, [rbp-1776]
  mov rdx, [rbp-1784]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-1792], rdx
  call rt_alloc16
  mov qword ptr [rbp-1800], rax
  mov rdx, rax
  mov qword ptr [rdx], 5
  mov qword ptr [rbp-1808], rdx
  mov rax, 0
  mov r11, 8
  mov r10, 0
  mov r8, 2
  add r10, r8
  imul r11, r10
  sub rax, r11
  mov qword ptr [rbp-1816], rax
  call rt_alloc32
  mov qword ptr [rbp-1824], rax
  mov rdx, rax
  mov qword ptr [rdx], 2
  mov rax, [rbp-1808]
  mov rdx, [rbp-1824]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1816]
  mov rdx, [rbp-1824]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-1832], rdx
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-1840], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1848], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-1840]
  mov rdx, [rbp-1848]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-1856], rdx
  call rt_alloc32
  mov qword ptr [rbp-1864], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-1832]
  mov rdx, [rbp-1864]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1856]
  mov rdx, [rbp-1864]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-1872], rdx
  call rt_alloc16
  mov qword ptr [rbp-1880], rax
  mov rdx, rax
  mov qword ptr [rdx], 4
  mov qword ptr [rbp-1888], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1896], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-1888]
  mov rdx, [rbp-1896]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-1904], rdx
  mov rax, [rip + rt_caf_Vuna_x46_Target_x46_Native_x46_ObsRuntime_x46_obsPidLabel]
  mov qword ptr [rbp-1912], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1920], rax
  mov rdx, rax
  mov qword ptr [rdx], 5
  mov rax, [rbp-1912]
  mov rdx, [rbp-1920]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-1928], rdx
  call rt_alloc32
  mov qword ptr [rbp-1936], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-1904]
  mov rdx, [rbp-1936]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1928]
  mov rdx, [rbp-1936]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-1944], rdx
  call rt_alloc16
  mov qword ptr [rbp-1952], rax
  mov rdx, rax
  mov qword ptr [rdx], 3
  mov qword ptr [rbp-1960], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1968], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-1960]
  mov rdx, [rbp-1968]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-1976], rdx
  call rt_alloc16
  mov qword ptr [rbp-1984], rax
  mov rdx, rax
  mov qword ptr [rdx], 5
  mov qword ptr [rbp-1992], rdx
  mov rax, 0
  mov r11, 8
  mov r10, 0
  mov r8, 2
  add r10, r8
  imul r11, r10
  sub rax, r11
  mov qword ptr [rbp-2000], rax
  call rt_alloc32
  mov qword ptr [rbp-2008], rax
  mov rdx, rax
  mov qword ptr [rdx], 2
  mov rax, [rbp-1992]
  mov rdx, [rbp-2008]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-2000]
  mov rdx, [rbp-2008]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-2016], rdx
  call rt_alloc32
  mov qword ptr [rbp-2024], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-1976]
  mov rdx, [rbp-2024]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-2016]
  mov rdx, [rbp-2024]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-2032], rdx
  lea rax, [rip + .Llit_72]
  mov qword ptr [rbp-2040], rax
  lea rax, [rip + .Llit_110]
  mov qword ptr [rbp-2048], rax
  mov rdi, rax
  call rt_strUnpack
  mov qword ptr [rbp-2056], rax
  mov rdi, rax
  call vuna_Base_x46_Data_x46_List_x46_concatMap_x36_s9180
  mov qword ptr [rbp-2064], rax
  mov rdi, rax
  call rt_strPack
  mov qword ptr [rbp-2072], rax
  mov rdi, [rbp-2040]
  mov rsi, rax
  call rt_str_concat
  mov qword ptr [rbp-2080], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-2088], rax
  mov rdx, rax
  mov qword ptr [rdx], 38
  mov rax, [rbp-2080]
  mov rdx, [rbp-2088]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-2096], rdx
  call rt_alloc16
  mov qword ptr [rbp-2104], rax
  mov rdx, rax
  mov qword ptr [rdx], 3
  mov qword ptr [rbp-2112], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-2120], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-2112]
  mov rdx, [rbp-2120]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-2128], rdx
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-2136], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-2144], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-2136]
  mov rdx, [rbp-2144]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-2152], rdx
  call rt_alloc32
  mov qword ptr [rbp-2160], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-2128]
  mov rdx, [rbp-2160]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-2152]
  mov rdx, [rbp-2160]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-2168], rdx
  call rt_alloc16
  mov qword ptr [rbp-2176], rax
  mov rdx, rax
  mov qword ptr [rdx], 4
  mov qword ptr [rbp-2184], rdx
  lea rax, [rip + .Llit_40]
  mov qword ptr [rbp-2192], rax
  lea rax, [rip + .Llit_62]
  mov qword ptr [rbp-2200], rax
  mov rdi, rax
  call rt_strUnpack
  mov qword ptr [rbp-2208], rax
  mov rdi, rax
  call vuna_Base_x46_Data_x46_List_x46_concatMap_x36_s9180
  mov qword ptr [rbp-2216], rax
  mov rdi, rax
  call rt_strPack
  mov qword ptr [rbp-2224], rax
  mov rdi, [rbp-2192]
  mov rsi, rax
  call rt_str_concat
  mov qword ptr [rbp-2232], rax
  call rt_alloc32
  mov qword ptr [rbp-2240], rax
  mov rdx, rax
  mov qword ptr [rdx], 18
  mov rax, [rbp-2184]
  mov rdx, [rbp-2240]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-2232]
  mov rdx, [rbp-2240]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-2248], rdx
  call rt_alloc16
  mov qword ptr [rbp-2256], rax
  mov rdx, rax
  mov qword ptr [rdx], 2
  mov qword ptr [rbp-2264], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-2272], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-2264]
  mov rdx, [rbp-2272]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-2280], rdx
  mov rax, [rip + rt_caf_Vuna_x46_Target_x46_Native_x46_Pal_x46_pathMaxUsable]
  mov qword ptr [rbp-2288], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-2296], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-2288]
  mov rdx, [rbp-2296]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-2304], rdx
  call rt_alloc32
  mov qword ptr [rbp-2312], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-2280]
  mov rdx, [rbp-2312]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-2304]
  mov rdx, [rbp-2312]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-2320], rdx
  lea rax, [rip + .Llit_72]
  mov qword ptr [rbp-2328], rax
  lea rax, [rip + .Llit_107]
  mov qword ptr [rbp-2336], rax
  mov rdi, rax
  call rt_strUnpack
  mov qword ptr [rbp-2344], rax
  mov rdi, rax
  call vuna_Base_x46_Data_x46_List_x46_concatMap_x36_s9180
  mov qword ptr [rbp-2352], rax
  mov rdi, rax
  call rt_strPack
  mov qword ptr [rbp-2360], rax
  mov rdi, [rbp-2328]
  mov rsi, rax
  call rt_str_concat
  mov qword ptr [rbp-2368], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-2376], rax
  mov rdx, rax
  mov qword ptr [rdx], 38
  mov rax, [rbp-2368]
  mov rdx, [rbp-2376]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-2384], rdx
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-2392], rax
  mov rax, [rip + rt_caf_Vuna_x46_Target_x46_Native_x46_ObsRuntime_x46_obsPathLabel]
  mov qword ptr [rbp-2400], rax
  call rt_alloc32
  mov qword ptr [rbp-2408], rax
  mov rdx, rax
  mov qword ptr [rdx], 18
  mov rax, [rbp-2392]
  mov rdx, [rbp-2408]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-2400]
  mov rdx, [rbp-2408]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-2416], rdx
  call rt_alloc16
  mov qword ptr [rbp-2424], rax
  mov rdx, rax
  mov qword ptr [rdx], 55
  mov qword ptr [rbp-2432], rdx
  lea rax, [rip + .Llit_108]
  mov qword ptr [rbp-2440], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-2448], rax
  mov rdx, rax
  mov qword ptr [rdx], 34
  mov rax, [rbp-2440]
  mov rdx, [rbp-2448]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-2456], rdx
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-2464], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-2472], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-2464]
  mov rdx, [rbp-2472]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-2480], rdx
  mov rax, 0
  mov qword ptr [rbp-2488], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-2496], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-2488]
  mov rdx, [rbp-2496]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-2504], rdx
  call rt_alloc32
  mov qword ptr [rbp-2512], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-2480]
  mov rdx, [rbp-2512]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-2504]
  mov rdx, [rbp-2512]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-2520], rdx
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-2528], rax
  call rt_alloc32
  mov qword ptr [rbp-2536], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-2520]
  mov rdx, [rbp-2536]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-2528]
  mov rdx, [rbp-2536]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-2544], rdx
  call rt_alloc32
  mov qword ptr [rbp-2552], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-2456]
  mov rdx, [rbp-2552]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-2544]
  mov rdx, [rbp-2552]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-2560], rdx
  call rt_alloc32
  mov qword ptr [rbp-2568], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-2432]
  mov rdx, [rbp-2568]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-2560]
  mov rdx, [rbp-2568]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-2576], rdx
  call rt_alloc32
  mov qword ptr [rbp-2584], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-2416]
  mov rdx, [rbp-2584]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-2576]
  mov rdx, [rbp-2584]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-2592], rdx
  call rt_alloc32
  mov qword ptr [rbp-2600], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-2384]
  mov rdx, [rbp-2600]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-2592]
  mov rdx, [rbp-2600]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-2608], rdx
  call rt_alloc32
  mov qword ptr [rbp-2616], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-2320]
  mov rdx, [rbp-2616]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-2608]
  mov rdx, [rbp-2616]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-2624], rdx
  call rt_alloc32
  mov qword ptr [rbp-2632], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-2248]
  mov rdx, [rbp-2632]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-2624]
  mov rdx, [rbp-2632]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-2640], rdx
  call rt_alloc32
  mov qword ptr [rbp-2648], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-2168]
  mov rdx, [rbp-2648]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-2640]
  mov rdx, [rbp-2648]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-2656], rdx
  call rt_alloc32
  mov qword ptr [rbp-2664], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-2096]
  mov rdx, [rbp-2664]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-2656]
  mov rdx, [rbp-2664]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-2672], rdx
  call rt_alloc32
  mov qword ptr [rbp-2680], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-2032]
  mov rdx, [rbp-2680]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-2672]
  mov rdx, [rbp-2680]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-2688], rdx
  call rt_alloc32
  mov qword ptr [rbp-2696], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1944]
  mov rdx, [rbp-2696]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-2688]
  mov rdx, [rbp-2696]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-2704], rdx
  call rt_alloc32
  mov qword ptr [rbp-2712], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1872]
  mov rdx, [rbp-2712]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-2704]
  mov rdx, [rbp-2712]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-2720], rdx
  call rt_alloc32
  mov qword ptr [rbp-2728], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1792]
  mov rdx, [rbp-2728]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-2720]
  mov rdx, [rbp-2728]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-2736], rdx
  call rt_alloc32
  mov qword ptr [rbp-2744], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1728]
  mov rdx, [rbp-2744]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-2736]
  mov rdx, [rbp-2744]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-2752], rdx
  call rt_alloc32
  mov qword ptr [rbp-2760], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1656]
  mov rdx, [rbp-2760]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-2752]
  mov rdx, [rbp-2760]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-2768], rdx
  call rt_alloc32
  mov qword ptr [rbp-2776], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1568]
  mov rdx, [rbp-2776]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-2768]
  mov rdx, [rbp-2776]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-2784], rdx
  call rt_alloc32
  mov qword ptr [rbp-2792], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1488]
  mov rdx, [rbp-2792]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-2784]
  mov rdx, [rbp-2792]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-2800], rdx
  call rt_alloc32
  mov qword ptr [rbp-2808], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1408]
  mov rdx, [rbp-2808]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-2800]
  mov rdx, [rbp-2808]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-2816], rdx
  call rt_alloc32
  mov qword ptr [rbp-2824], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1344]
  mov rdx, [rbp-2824]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-2816]
  mov rdx, [rbp-2824]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-2832], rdx
  call rt_alloc32
  mov qword ptr [rbp-2840], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1272]
  mov rdx, [rbp-2840]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-2832]
  mov rdx, [rbp-2840]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-2848], rdx
  call rt_alloc32
  mov qword ptr [rbp-2856], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1232]
  mov rdx, [rbp-2856]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-2848]
  mov rdx, [rbp-2856]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-2864], rdx
  call rt_alloc32
  mov qword ptr [rbp-2872], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1144]
  mov rdx, [rbp-2872]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-2864]
  mov rdx, [rbp-2872]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-2880], rdx
  call rt_alloc32
  mov qword ptr [rbp-2888], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1128]
  mov rdx, [rbp-2888]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-2880]
  mov rdx, [rbp-2888]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-2896], rdx
  call rt_alloc32
  mov qword ptr [rbp-2904], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1056]
  mov rdx, [rbp-2904]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-2896]
  mov rdx, [rbp-2904]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-2912], rdx
  call rt_alloc32
  mov qword ptr [rbp-2920], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-984]
  mov rdx, [rbp-2920]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-2912]
  mov rdx, [rbp-2920]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-2928], rdx
  call rt_alloc32
  mov qword ptr [rbp-2936], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-912]
  mov rdx, [rbp-2936]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-2928]
  mov rdx, [rbp-2936]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-2944], rdx
  call rt_alloc32
  mov qword ptr [rbp-2952], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-840]
  mov rdx, [rbp-2952]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-2944]
  mov rdx, [rbp-2952]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-2960], rdx
  call rt_alloc32
  mov qword ptr [rbp-2968], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-760]
  mov rdx, [rbp-2968]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-2960]
  mov rdx, [rbp-2968]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-2976], rdx
  call rt_alloc32
  mov qword ptr [rbp-2984], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-728]
  mov rdx, [rbp-2984]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-2976]
  mov rdx, [rbp-2984]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-2992], rdx
  call rt_alloc32
  mov qword ptr [rbp-3000], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-696]
  mov rdx, [rbp-3000]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-2992]
  mov rdx, [rbp-3000]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-3008], rdx
  call rt_alloc32
  mov qword ptr [rbp-3016], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-632]
  mov rdx, [rbp-3016]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-3008]
  mov rdx, [rbp-3016]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-3024], rdx
  call rt_alloc32
  mov qword ptr [rbp-3032], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-552]
  mov rdx, [rbp-3032]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-3024]
  mov rdx, [rbp-3032]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-3040], rdx
  call rt_alloc32
  mov qword ptr [rbp-3048], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-528]
  mov rdx, [rbp-3048]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-3040]
  mov rdx, [rbp-3048]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-3056], rdx
  call rt_alloc32
  mov qword ptr [rbp-3064], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-512]
  mov rdx, [rbp-3064]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-3056]
  mov rdx, [rbp-3064]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-3072], rdx
  call rt_alloc32
  mov qword ptr [rbp-3080], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-480]
  mov rdx, [rbp-3080]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-3072]
  mov rdx, [rbp-3080]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-3088], rdx
  call rt_alloc32
  mov qword ptr [rbp-3096], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-416]
  mov rdx, [rbp-3096]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-3088]
  mov rdx, [rbp-3096]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-3104], rdx
  call rt_alloc32
  mov qword ptr [rbp-3112], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-344]
  mov rdx, [rbp-3112]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-3104]
  mov rdx, [rbp-3112]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-3120], rdx
  call rt_alloc32
  mov qword ptr [rbp-3128], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-304]
  mov rdx, [rbp-3128]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-3120]
  mov rdx, [rbp-3128]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-3136], rdx
  call rt_alloc32
  mov qword ptr [rbp-3144], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-232]
  mov rdx, [rbp-3144]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-3136]
  mov rdx, [rbp-3144]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-3152], rdx
  call rt_alloc32
  mov qword ptr [rbp-3160], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-200]
  mov rdx, [rbp-3160]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-3152]
  mov rdx, [rbp-3160]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-3168], rdx
  call rt_alloc32
  mov qword ptr [rbp-3176], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-168]
  mov rdx, [rbp-3176]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-3168]
  mov rdx, [rbp-3176]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-3184], rdx
  call rt_alloc32
  mov qword ptr [rbp-3192], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-104]
  mov rdx, [rbp-3192]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-3184]
  mov rdx, [rbp-3192]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-3200], rax
  mov rdi, [rbp-16]
  mov rsi, [rbp-24]
  mov rdx, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Target_x46_Native_x46_Abi_x46_rtFunc
.globl vuna_Vuna_x46_Target_x46_Native_x46_ObsRuntime_x46_obsMetaFn
vuna_Vuna_x46_Target_x46_Native_x46_ObsRuntime_x46_obsMetaFn:
  push rbp
  mov rbp, rsp
  sub rsp, 2848
  mov qword ptr [rbp-8], 0
  lea rax, [rip + .Llit_111]
  mov qword ptr [rbp-16], rax
  mov rax, 8
  mov qword ptr [rbp-24], rax
  call rt_alloc16
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov qword ptr [rdx], 4
  mov qword ptr [rbp-40], rdx
  lea rax, [rip + .Llit_40]
  mov qword ptr [rbp-48], rax
  lea rax, [rip + .Llit_44]
  mov qword ptr [rbp-56], rax
  mov rdi, rax
  call rt_strUnpack
  mov qword ptr [rbp-64], rax
  mov rdi, rax
  call vuna_Base_x46_Data_x46_List_x46_concatMap_x36_s9180
  mov qword ptr [rbp-72], rax
  mov rdi, rax
  call rt_strPack
  mov qword ptr [rbp-80], rax
  mov rdi, [rbp-48]
  mov rsi, rax
  call rt_str_concat
  mov qword ptr [rbp-88], rax
  call rt_alloc32
  mov qword ptr [rbp-96], rax
  mov rdx, rax
  mov qword ptr [rdx], 18
  mov rax, [rbp-40]
  mov rdx, [rbp-96]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-88]
  mov rdx, [rbp-96]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-104], rdx
  call rt_alloc16
  mov qword ptr [rbp-112], rax
  mov rdx, rax
  mov qword ptr [rdx], 3
  mov qword ptr [rbp-120], rdx
  mov rax, [rip + rt_caf_Vuna_x46_Target_x46_Native_x46_ObsRuntime_x46_obsLineLabel]
  mov qword ptr [rbp-128], rax
  call rt_alloc32
  mov qword ptr [rbp-136], rax
  mov rdx, rax
  mov qword ptr [rdx], 18
  mov rax, [rbp-120]
  mov rdx, [rbp-136]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-128]
  mov rdx, [rbp-136]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-144], rdx
  call rt_alloc16
  mov qword ptr [rbp-152], rax
  mov rdx, rax
  mov qword ptr [rdx], 2
  mov qword ptr [rbp-160], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-168], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-160]
  mov rdx, [rbp-168]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-176], rdx
  mov rax, [rip + rt_caf_Vuna_x46_Target_x46_Native_x46_ObsRuntime_x46_obsLineBytes]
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
  call rt_alloc32
  mov qword ptr [rbp-208], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-176]
  mov rdx, [rbp-208]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-200]
  mov rdx, [rbp-208]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-216], rdx
  lea rax, [rip + .Llit_72]
  mov qword ptr [rbp-224], rax
  lea rax, [rip + .Llit_107]
  mov qword ptr [rbp-232], rax
  mov rdi, rax
  call rt_strUnpack
  mov qword ptr [rbp-240], rax
  mov rdi, rax
  call vuna_Base_x46_Data_x46_List_x46_concatMap_x36_s9180
  mov qword ptr [rbp-248], rax
  mov rdi, rax
  call rt_strPack
  mov qword ptr [rbp-256], rax
  mov rdi, [rbp-224]
  mov rsi, rax
  call rt_str_concat
  mov qword ptr [rbp-264], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-272], rax
  mov rdx, rax
  mov qword ptr [rdx], 38
  mov rax, [rbp-264]
  mov rdx, [rbp-272]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-280], rdx
  call rt_alloc16
  mov qword ptr [rbp-288], rax
  mov rdx, rax
  mov qword ptr [rdx], 4
  mov qword ptr [rbp-296], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-304], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-296]
  mov rdx, [rbp-304]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-312], rdx
  mov rax, [rip + rt_caf_Vuna_x46_Target_x46_Native_x46_ObsRuntime_x46_obsPidLabel]
  mov qword ptr [rbp-320], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-328], rax
  mov rdx, rax
  mov qword ptr [rdx], 5
  mov rax, [rbp-320]
  mov rdx, [rbp-328]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-336], rdx
  call rt_alloc32
  mov qword ptr [rbp-344], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-312]
  mov rdx, [rbp-344]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-336]
  mov rdx, [rbp-344]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-352], rdx
  call rt_alloc16
  mov qword ptr [rbp-360], rax
  mov rdx, rax
  mov qword ptr [rdx], 3
  mov qword ptr [rbp-368], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-376], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-368]
  mov rdx, [rbp-376]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-384], rdx
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-392], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-400], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-392]
  mov rdx, [rbp-400]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-408], rdx
  call rt_alloc32
  mov qword ptr [rbp-416], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-384]
  mov rdx, [rbp-416]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-408]
  mov rdx, [rbp-416]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-424], rdx
  lea rax, [rip + .Llit_72]
  mov qword ptr [rbp-432], rax
  lea rax, [rip + .Llit_110]
  mov qword ptr [rbp-440], rax
  mov rdi, rax
  call rt_strUnpack
  mov qword ptr [rbp-448], rax
  mov rdi, rax
  call vuna_Base_x46_Data_x46_List_x46_concatMap_x36_s9180
  mov qword ptr [rbp-456], rax
  mov rdi, rax
  call rt_strPack
  mov qword ptr [rbp-464], rax
  mov rdi, [rbp-432]
  mov rsi, rax
  call rt_str_concat
  mov qword ptr [rbp-472], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-480], rax
  mov rdx, rax
  mov qword ptr [rdx], 38
  mov rax, [rbp-472]
  mov rdx, [rbp-480]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-488], rdx
  call rt_alloc16
  mov qword ptr [rbp-496], rax
  mov rdx, rax
  mov qword ptr [rdx], 5
  mov qword ptr [rbp-504], rdx
  mov rax, 0
  mov r11, 8
  mov r10, 0
  mov r8, 2
  add r10, r8
  imul r11, r10
  sub rax, r11
  mov qword ptr [rbp-512], rax
  call rt_alloc32
  mov qword ptr [rbp-520], rax
  mov rdx, rax
  mov qword ptr [rdx], 2
  mov rax, [rbp-504]
  mov rdx, [rbp-520]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-512]
  mov rdx, [rbp-520]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-528], rdx
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-536], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-544], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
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
  call rt_alloc16
  mov qword ptr [rbp-576], rax
  mov rdx, rax
  mov qword ptr [rdx], 4
  mov qword ptr [rbp-584], rdx
  lea rax, [rip + .Llit_40]
  mov qword ptr [rbp-592], rax
  lea rax, [rip + .Llit_45]
  mov qword ptr [rbp-600], rax
  mov rdi, rax
  call rt_strUnpack
  mov qword ptr [rbp-608], rax
  mov rdi, rax
  call vuna_Base_x46_Data_x46_List_x46_concatMap_x36_s9180
  mov qword ptr [rbp-616], rax
  mov rdi, rax
  call rt_strPack
  mov qword ptr [rbp-624], rax
  mov rdi, [rbp-592]
  mov rsi, rax
  call rt_str_concat
  mov qword ptr [rbp-632], rax
  call rt_alloc32
  mov qword ptr [rbp-640], rax
  mov rdx, rax
  mov qword ptr [rdx], 18
  mov rax, [rbp-584]
  mov rdx, [rbp-640]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-632]
  mov rdx, [rbp-640]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-648], rdx
  call rt_alloc16
  mov qword ptr [rbp-656], rax
  mov rdx, rax
  mov qword ptr [rdx], 3
  mov qword ptr [rbp-664], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-672], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-664]
  mov rdx, [rbp-672]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-680], rdx
  call rt_alloc16
  mov qword ptr [rbp-688], rax
  mov rdx, rax
  mov qword ptr [rdx], 5
  mov qword ptr [rbp-696], rdx
  mov rax, 0
  mov r11, 8
  mov r10, 0
  mov r8, 2
  add r10, r8
  imul r11, r10
  sub rax, r11
  mov qword ptr [rbp-704], rax
  call rt_alloc32
  mov qword ptr [rbp-712], rax
  mov rdx, rax
  mov qword ptr [rdx], 2
  mov rax, [rbp-696]
  mov rdx, [rbp-712]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-704]
  mov rdx, [rbp-712]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-720], rdx
  call rt_alloc32
  mov qword ptr [rbp-728], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-680]
  mov rdx, [rbp-728]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-720]
  mov rdx, [rbp-728]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-736], rdx
  call rt_alloc16
  mov qword ptr [rbp-744], rax
  mov rdx, rax
  mov qword ptr [rdx], 2
  mov qword ptr [rbp-752], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-760], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-752]
  mov rdx, [rbp-760]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-768], rdx
  mov rax, [rip + rt_caf_Vuna_x46_Target_x46_Native_x46_ObsRuntime_x46_obsLineBytes]
  mov qword ptr [rbp-776], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-784], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-776]
  mov rdx, [rbp-784]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-792], rdx
  call rt_alloc32
  mov qword ptr [rbp-800], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-768]
  mov rdx, [rbp-800]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-792]
  mov rdx, [rbp-800]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-808], rdx
  lea rax, [rip + .Llit_72]
  mov qword ptr [rbp-816], rax
  lea rax, [rip + .Llit_107]
  mov qword ptr [rbp-824], rax
  mov rdi, rax
  call rt_strUnpack
  mov qword ptr [rbp-832], rax
  mov rdi, rax
  call vuna_Base_x46_Data_x46_List_x46_concatMap_x36_s9180
  mov qword ptr [rbp-840], rax
  mov rdi, rax
  call rt_strPack
  mov qword ptr [rbp-848], rax
  mov rdi, [rbp-816]
  mov rsi, rax
  call rt_str_concat
  mov qword ptr [rbp-856], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-864], rax
  mov rdx, rax
  mov qword ptr [rdx], 38
  mov rax, [rbp-856]
  mov rdx, [rbp-864]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-872], rdx
  call rt_alloc16
  mov qword ptr [rbp-880], rax
  mov rdx, rax
  mov qword ptr [rdx], 4
  mov qword ptr [rbp-888], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-896], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-888]
  mov rdx, [rbp-896]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-904], rdx
  mov rax, 0
  mov qword ptr [rbp-912], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-920], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-912]
  mov rdx, [rbp-920]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-928], rdx
  call rt_alloc32
  mov qword ptr [rbp-936], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-904]
  mov rdx, [rbp-936]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-928]
  mov rdx, [rbp-936]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-944], rdx
  call rt_alloc16
  mov qword ptr [rbp-952], rax
  mov rdx, rax
  mov qword ptr [rdx], 3
  mov qword ptr [rbp-960], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-968], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-960]
  mov rdx, [rbp-968]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-976], rdx
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-984], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-992], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-984]
  mov rdx, [rbp-992]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-1000], rdx
  call rt_alloc32
  mov qword ptr [rbp-1008], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-976]
  mov rdx, [rbp-1008]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1000]
  mov rdx, [rbp-1008]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-1016], rdx
  lea rax, [rip + .Llit_72]
  mov qword ptr [rbp-1024], rax
  lea rax, [rip + .Llit_110]
  mov qword ptr [rbp-1032], rax
  mov rdi, rax
  call rt_strUnpack
  mov qword ptr [rbp-1040], rax
  mov rdi, rax
  call vuna_Base_x46_Data_x46_List_x46_concatMap_x36_s9180
  mov qword ptr [rbp-1048], rax
  mov rdi, rax
  call rt_strPack
  mov qword ptr [rbp-1056], rax
  mov rdi, [rbp-1024]
  mov rsi, rax
  call rt_str_concat
  mov qword ptr [rbp-1064], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1072], rax
  mov rdx, rax
  mov qword ptr [rdx], 38
  mov rax, [rbp-1064]
  mov rdx, [rbp-1072]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-1080], rdx
  call rt_alloc16
  mov qword ptr [rbp-1088], rax
  mov rdx, rax
  mov qword ptr [rdx], 5
  mov qword ptr [rbp-1096], rdx
  mov rax, 0
  mov r11, 8
  mov r10, 0
  mov r8, 2
  add r10, r8
  imul r11, r10
  sub rax, r11
  mov qword ptr [rbp-1104], rax
  call rt_alloc32
  mov qword ptr [rbp-1112], rax
  mov rdx, rax
  mov qword ptr [rdx], 2
  mov rax, [rbp-1096]
  mov rdx, [rbp-1112]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1104]
  mov rdx, [rbp-1112]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-1120], rdx
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-1128], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1136], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-1128]
  mov rdx, [rbp-1136]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-1144], rdx
  call rt_alloc32
  mov qword ptr [rbp-1152], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-1120]
  mov rdx, [rbp-1152]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1144]
  mov rdx, [rbp-1152]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-1160], rdx
  call rt_alloc16
  mov qword ptr [rbp-1168], rax
  mov rdx, rax
  mov qword ptr [rdx], 4
  mov qword ptr [rbp-1176], rdx
  lea rax, [rip + .Llit_40]
  mov qword ptr [rbp-1184], rax
  lea rax, [rip + .Llit_46]
  mov qword ptr [rbp-1192], rax
  mov rdi, rax
  call rt_strUnpack
  mov qword ptr [rbp-1200], rax
  mov rdi, rax
  call vuna_Base_x46_Data_x46_List_x46_concatMap_x36_s9180
  mov qword ptr [rbp-1208], rax
  mov rdi, rax
  call rt_strPack
  mov qword ptr [rbp-1216], rax
  mov rdi, [rbp-1184]
  mov rsi, rax
  call rt_str_concat
  mov qword ptr [rbp-1224], rax
  call rt_alloc32
  mov qword ptr [rbp-1232], rax
  mov rdx, rax
  mov qword ptr [rdx], 18
  mov rax, [rbp-1176]
  mov rdx, [rbp-1232]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1224]
  mov rdx, [rbp-1232]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-1240], rdx
  call rt_alloc16
  mov qword ptr [rbp-1248], rax
  mov rdx, rax
  mov qword ptr [rdx], 3
  mov qword ptr [rbp-1256], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1264], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-1256]
  mov rdx, [rbp-1264]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-1272], rdx
  call rt_alloc16
  mov qword ptr [rbp-1280], rax
  mov rdx, rax
  mov qword ptr [rdx], 5
  mov qword ptr [rbp-1288], rdx
  mov rax, 0
  mov r11, 8
  mov r10, 0
  mov r8, 2
  add r10, r8
  imul r11, r10
  sub rax, r11
  mov qword ptr [rbp-1296], rax
  call rt_alloc32
  mov qword ptr [rbp-1304], rax
  mov rdx, rax
  mov qword ptr [rdx], 2
  mov rax, [rbp-1288]
  mov rdx, [rbp-1304]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1296]
  mov rdx, [rbp-1304]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-1312], rdx
  call rt_alloc32
  mov qword ptr [rbp-1320], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-1272]
  mov rdx, [rbp-1320]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1312]
  mov rdx, [rbp-1320]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-1328], rdx
  call rt_alloc16
  mov qword ptr [rbp-1336], rax
  mov rdx, rax
  mov qword ptr [rdx], 2
  mov qword ptr [rbp-1344], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1352], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-1344]
  mov rdx, [rbp-1352]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-1360], rdx
  mov rax, [rip + rt_caf_Vuna_x46_Target_x46_Native_x46_ObsRuntime_x46_obsLineBytes]
  mov qword ptr [rbp-1368], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1376], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1368]
  mov rdx, [rbp-1376]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-1384], rdx
  call rt_alloc32
  mov qword ptr [rbp-1392], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-1360]
  mov rdx, [rbp-1392]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1384]
  mov rdx, [rbp-1392]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-1400], rdx
  lea rax, [rip + .Llit_72]
  mov qword ptr [rbp-1408], rax
  lea rax, [rip + .Llit_107]
  mov qword ptr [rbp-1416], rax
  mov rdi, rax
  call rt_strUnpack
  mov qword ptr [rbp-1424], rax
  mov rdi, rax
  call vuna_Base_x46_Data_x46_List_x46_concatMap_x36_s9180
  mov qword ptr [rbp-1432], rax
  mov rdi, rax
  call rt_strPack
  mov qword ptr [rbp-1440], rax
  mov rdi, [rbp-1408]
  mov rsi, rax
  call rt_str_concat
  mov qword ptr [rbp-1448], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1456], rax
  mov rdx, rax
  mov qword ptr [rdx], 38
  mov rax, [rbp-1448]
  mov rdx, [rbp-1456]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-1464], rdx
  call rt_alloc16
  mov qword ptr [rbp-1472], rax
  mov rdx, rax
  mov qword ptr [rdx], 4
  mov qword ptr [rbp-1480], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1488], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-1480]
  mov rdx, [rbp-1488]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-1496], rdx
  mov rax, [rip + rt_caf_Vuna_x46_Target_x46_Native_x46_ObsRuntime_x46_obsLevelLabel]
  mov qword ptr [rbp-1504], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1512], rax
  mov rdx, rax
  mov qword ptr [rdx], 5
  mov rax, [rbp-1504]
  mov rdx, [rbp-1512]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-1520], rdx
  call rt_alloc32
  mov qword ptr [rbp-1528], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-1496]
  mov rdx, [rbp-1528]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1520]
  mov rdx, [rbp-1528]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-1536], rdx
  lea rax, [rip + .Llit_74]
  mov qword ptr [rbp-1544], rax
  call rt_alloc16
  mov qword ptr [rbp-1552], rax
  mov rdx, rax
  mov qword ptr [rdx], 4
  mov qword ptr [rbp-1560], rdx
  mov rax, 1
  mov qword ptr [rbp-1568], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1576], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1568]
  mov rdx, [rbp-1576]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-1584], rdx
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-1592], rax
  mov rdx, rax
  mov qword ptr [rdx], 22
  mov rax, [rbp-1544]
  mov rdx, [rbp-1592]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1560]
  mov rdx, [rbp-1592]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-1584]
  mov rdx, [rbp-1592]
  mov qword ptr [rdx+24], rax
  mov qword ptr [rbp-1600], rdx
  call rt_alloc16
  mov qword ptr [rbp-1608], rax
  mov rdx, rax
  mov qword ptr [rdx], 3
  mov qword ptr [rbp-1616], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1624], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-1616]
  mov rdx, [rbp-1624]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-1632], rdx
  lea rax, [rip + rt_zero_ctor]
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
  mov qword ptr [rdx], 0
  mov rax, [rbp-1632]
  mov rdx, [rbp-1664]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1656]
  mov rdx, [rbp-1664]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-1672], rdx
  lea rax, [rip + .Llit_72]
  mov qword ptr [rbp-1680], rax
  lea rax, [rip + .Llit_110]
  mov qword ptr [rbp-1688], rax
  mov rdi, rax
  call rt_strUnpack
  mov qword ptr [rbp-1696], rax
  mov rdi, rax
  call vuna_Base_x46_Data_x46_List_x46_concatMap_x36_s9180
  mov qword ptr [rbp-1704], rax
  mov rdi, rax
  call rt_strPack
  mov qword ptr [rbp-1712], rax
  mov rdi, [rbp-1680]
  mov rsi, rax
  call rt_str_concat
  mov qword ptr [rbp-1720], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1728], rax
  mov rdx, rax
  mov qword ptr [rdx], 38
  mov rax, [rbp-1720]
  mov rdx, [rbp-1728]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-1736], rdx
  call rt_alloc16
  mov qword ptr [rbp-1744], rax
  mov rdx, rax
  mov qword ptr [rdx], 5
  mov qword ptr [rbp-1752], rdx
  mov rax, 0
  mov r11, 8
  mov r10, 0
  mov r8, 2
  add r10, r8
  imul r11, r10
  sub rax, r11
  mov qword ptr [rbp-1760], rax
  call rt_alloc32
  mov qword ptr [rbp-1768], rax
  mov rdx, rax
  mov qword ptr [rdx], 2
  mov rax, [rbp-1752]
  mov rdx, [rbp-1768]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1760]
  mov rdx, [rbp-1768]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-1776], rdx
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-1784], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1792], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-1784]
  mov rdx, [rbp-1792]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-1800], rdx
  call rt_alloc32
  mov qword ptr [rbp-1808], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-1776]
  mov rdx, [rbp-1808]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1800]
  mov rdx, [rbp-1808]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-1816], rdx
  call rt_alloc16
  mov qword ptr [rbp-1824], rax
  mov rdx, rax
  mov qword ptr [rdx], 4
  mov qword ptr [rbp-1832], rdx
  lea rax, [rip + .Llit_40]
  mov qword ptr [rbp-1840], rax
  lea rax, [rip + .Llit_47]
  mov qword ptr [rbp-1848], rax
  mov rdi, rax
  call rt_strUnpack
  mov qword ptr [rbp-1856], rax
  mov rdi, rax
  call vuna_Base_x46_Data_x46_List_x46_concatMap_x36_s9180
  mov qword ptr [rbp-1864], rax
  mov rdi, rax
  call rt_strPack
  mov qword ptr [rbp-1872], rax
  mov rdi, [rbp-1840]
  mov rsi, rax
  call rt_str_concat
  mov qword ptr [rbp-1880], rax
  call rt_alloc32
  mov qword ptr [rbp-1888], rax
  mov rdx, rax
  mov qword ptr [rdx], 18
  mov rax, [rbp-1832]
  mov rdx, [rbp-1888]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1880]
  mov rdx, [rbp-1888]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-1896], rdx
  call rt_alloc16
  mov qword ptr [rbp-1904], rax
  mov rdx, rax
  mov qword ptr [rdx], 3
  mov qword ptr [rbp-1912], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1920], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-1912]
  mov rdx, [rbp-1920]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-1928], rdx
  call rt_alloc16
  mov qword ptr [rbp-1936], rax
  mov rdx, rax
  mov qword ptr [rdx], 5
  mov qword ptr [rbp-1944], rdx
  mov rax, 0
  mov r11, 8
  mov r10, 0
  mov r8, 2
  add r10, r8
  imul r11, r10
  sub rax, r11
  mov qword ptr [rbp-1952], rax
  call rt_alloc32
  mov qword ptr [rbp-1960], rax
  mov rdx, rax
  mov qword ptr [rdx], 2
  mov rax, [rbp-1944]
  mov rdx, [rbp-1960]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1952]
  mov rdx, [rbp-1960]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-1968], rdx
  call rt_alloc32
  mov qword ptr [rbp-1976], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-1928]
  mov rdx, [rbp-1976]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1968]
  mov rdx, [rbp-1976]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-1984], rdx
  call rt_alloc16
  mov qword ptr [rbp-1992], rax
  mov rdx, rax
  mov qword ptr [rdx], 2
  mov qword ptr [rbp-2000], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-2008], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-2000]
  mov rdx, [rbp-2008]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-2016], rdx
  mov rax, [rip + rt_caf_Vuna_x46_Target_x46_Native_x46_ObsRuntime_x46_obsLineBytes]
  mov qword ptr [rbp-2024], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-2032], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-2024]
  mov rdx, [rbp-2032]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-2040], rdx
  call rt_alloc32
  mov qword ptr [rbp-2048], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-2016]
  mov rdx, [rbp-2048]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-2040]
  mov rdx, [rbp-2048]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-2056], rdx
  lea rax, [rip + .Llit_72]
  mov qword ptr [rbp-2064], rax
  lea rax, [rip + .Llit_107]
  mov qword ptr [rbp-2072], rax
  mov rdi, rax
  call rt_strUnpack
  mov qword ptr [rbp-2080], rax
  mov rdi, rax
  call vuna_Base_x46_Data_x46_List_x46_concatMap_x36_s9180
  mov qword ptr [rbp-2088], rax
  mov rdi, rax
  call rt_strPack
  mov qword ptr [rbp-2096], rax
  mov rdi, [rbp-2064]
  mov rsi, rax
  call rt_str_concat
  mov qword ptr [rbp-2104], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-2112], rax
  mov rdx, rax
  mov qword ptr [rdx], 38
  mov rax, [rbp-2104]
  mov rdx, [rbp-2112]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-2120], rdx
  call rt_alloc16
  mov qword ptr [rbp-2128], rax
  mov rdx, rax
  mov qword ptr [rdx], 4
  mov qword ptr [rbp-2136], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-2144], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-2136]
  mov rdx, [rbp-2144]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-2152], rdx
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-2160], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-2168], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-2160]
  mov rdx, [rbp-2168]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-2176], rdx
  call rt_alloc32
  mov qword ptr [rbp-2184], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-2152]
  mov rdx, [rbp-2184]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-2176]
  mov rdx, [rbp-2184]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-2192], rdx
  lea rax, [rip + .Llit_72]
  mov qword ptr [rbp-2200], rax
  lea rax, [rip + .Llit_71]
  mov qword ptr [rbp-2208], rax
  mov rdi, rax
  call rt_strUnpack
  mov qword ptr [rbp-2216], rax
  mov rdi, rax
  call vuna_Base_x46_Data_x46_List_x46_concatMap_x36_s9180
  mov qword ptr [rbp-2224], rax
  mov rdi, rax
  call rt_strPack
  mov qword ptr [rbp-2232], rax
  mov rdi, [rbp-2200]
  mov rsi, rax
  call rt_str_concat
  mov qword ptr [rbp-2240], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-2248], rax
  mov rdx, rax
  mov qword ptr [rdx], 38
  mov rax, [rbp-2240]
  mov rdx, [rbp-2248]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-2256], rdx
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-2264], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-2272], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-2264]
  mov rdx, [rbp-2272]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-2280], rdx
  mov rax, 0
  mov qword ptr [rbp-2288], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-2296], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-2288]
  mov rdx, [rbp-2296]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-2304], rdx
  call rt_alloc32
  mov qword ptr [rbp-2312], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-2280]
  mov rdx, [rbp-2312]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-2304]
  mov rdx, [rbp-2312]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-2320], rdx
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-2328], rax
  call rt_alloc32
  mov qword ptr [rbp-2336], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-2320]
  mov rdx, [rbp-2336]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-2328]
  mov rdx, [rbp-2336]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-2344], rdx
  call rt_alloc32
  mov qword ptr [rbp-2352], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-2256]
  mov rdx, [rbp-2352]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-2344]
  mov rdx, [rbp-2352]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-2360], rdx
  call rt_alloc32
  mov qword ptr [rbp-2368], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-2192]
  mov rdx, [rbp-2368]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-2360]
  mov rdx, [rbp-2368]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-2376], rdx
  call rt_alloc32
  mov qword ptr [rbp-2384], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-2120]
  mov rdx, [rbp-2384]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-2376]
  mov rdx, [rbp-2384]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-2392], rdx
  call rt_alloc32
  mov qword ptr [rbp-2400], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-2056]
  mov rdx, [rbp-2400]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-2392]
  mov rdx, [rbp-2400]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-2408], rdx
  call rt_alloc32
  mov qword ptr [rbp-2416], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1984]
  mov rdx, [rbp-2416]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-2408]
  mov rdx, [rbp-2416]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-2424], rdx
  call rt_alloc32
  mov qword ptr [rbp-2432], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1896]
  mov rdx, [rbp-2432]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-2424]
  mov rdx, [rbp-2432]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-2440], rdx
  call rt_alloc32
  mov qword ptr [rbp-2448], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1816]
  mov rdx, [rbp-2448]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-2440]
  mov rdx, [rbp-2448]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-2456], rdx
  call rt_alloc32
  mov qword ptr [rbp-2464], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1736]
  mov rdx, [rbp-2464]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-2456]
  mov rdx, [rbp-2464]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-2472], rdx
  call rt_alloc32
  mov qword ptr [rbp-2480], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1672]
  mov rdx, [rbp-2480]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-2472]
  mov rdx, [rbp-2480]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-2488], rdx
  call rt_alloc32
  mov qword ptr [rbp-2496], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1600]
  mov rdx, [rbp-2496]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-2488]
  mov rdx, [rbp-2496]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-2504], rdx
  call rt_alloc32
  mov qword ptr [rbp-2512], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1536]
  mov rdx, [rbp-2512]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-2504]
  mov rdx, [rbp-2512]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-2520], rdx
  call rt_alloc32
  mov qword ptr [rbp-2528], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1464]
  mov rdx, [rbp-2528]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-2520]
  mov rdx, [rbp-2528]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-2536], rdx
  call rt_alloc32
  mov qword ptr [rbp-2544], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1400]
  mov rdx, [rbp-2544]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-2536]
  mov rdx, [rbp-2544]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-2552], rdx
  call rt_alloc32
  mov qword ptr [rbp-2560], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1328]
  mov rdx, [rbp-2560]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-2552]
  mov rdx, [rbp-2560]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-2568], rdx
  call rt_alloc32
  mov qword ptr [rbp-2576], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1240]
  mov rdx, [rbp-2576]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-2568]
  mov rdx, [rbp-2576]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-2584], rdx
  call rt_alloc32
  mov qword ptr [rbp-2592], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1160]
  mov rdx, [rbp-2592]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-2584]
  mov rdx, [rbp-2592]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-2600], rdx
  call rt_alloc32
  mov qword ptr [rbp-2608], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1080]
  mov rdx, [rbp-2608]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-2600]
  mov rdx, [rbp-2608]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-2616], rdx
  call rt_alloc32
  mov qword ptr [rbp-2624], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1016]
  mov rdx, [rbp-2624]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-2616]
  mov rdx, [rbp-2624]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-2632], rdx
  call rt_alloc32
  mov qword ptr [rbp-2640], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-944]
  mov rdx, [rbp-2640]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-2632]
  mov rdx, [rbp-2640]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-2648], rdx
  call rt_alloc32
  mov qword ptr [rbp-2656], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-872]
  mov rdx, [rbp-2656]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-2648]
  mov rdx, [rbp-2656]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-2664], rdx
  call rt_alloc32
  mov qword ptr [rbp-2672], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-808]
  mov rdx, [rbp-2672]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-2664]
  mov rdx, [rbp-2672]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-2680], rdx
  call rt_alloc32
  mov qword ptr [rbp-2688], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-736]
  mov rdx, [rbp-2688]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-2680]
  mov rdx, [rbp-2688]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-2696], rdx
  call rt_alloc32
  mov qword ptr [rbp-2704], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-648]
  mov rdx, [rbp-2704]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-2696]
  mov rdx, [rbp-2704]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-2712], rdx
  call rt_alloc32
  mov qword ptr [rbp-2720], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-568]
  mov rdx, [rbp-2720]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-2712]
  mov rdx, [rbp-2720]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-2728], rdx
  call rt_alloc32
  mov qword ptr [rbp-2736], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-488]
  mov rdx, [rbp-2736]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-2728]
  mov rdx, [rbp-2736]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-2744], rdx
  call rt_alloc32
  mov qword ptr [rbp-2752], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-424]
  mov rdx, [rbp-2752]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-2744]
  mov rdx, [rbp-2752]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-2760], rdx
  call rt_alloc32
  mov qword ptr [rbp-2768], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-352]
  mov rdx, [rbp-2768]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-2760]
  mov rdx, [rbp-2768]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-2776], rdx
  call rt_alloc32
  mov qword ptr [rbp-2784], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-280]
  mov rdx, [rbp-2784]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-2776]
  mov rdx, [rbp-2784]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-2792], rdx
  call rt_alloc32
  mov qword ptr [rbp-2800], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-216]
  mov rdx, [rbp-2800]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-2792]
  mov rdx, [rbp-2800]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-2808], rdx
  call rt_alloc32
  mov qword ptr [rbp-2816], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-144]
  mov rdx, [rbp-2816]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-2808]
  mov rdx, [rbp-2816]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-2824], rdx
  call rt_alloc32
  mov qword ptr [rbp-2832], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-104]
  mov rdx, [rbp-2832]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-2824]
  mov rdx, [rbp-2832]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-2840], rax
  mov rdi, [rbp-16]
  mov rsi, [rbp-24]
  mov rdx, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Target_x46_Native_x46_Abi_x46_rtFunc
.globl vuna_Vuna_x46_Target_x46_Native_x46_ObsRuntime_x46_obsSinkFn
vuna_Vuna_x46_Target_x46_Native_x46_ObsRuntime_x46_obsSinkFn:
  push rbp
  mov rbp, rsp
  sub rsp, 2512
  mov qword ptr [rbp-8], 0
  lea rax, [rip + .Llit_112]
  mov qword ptr [rbp-16], rax
  mov rax, 8
  mov qword ptr [rbp-24], rax
  lea rax, [rip + .Llit_72]
  mov qword ptr [rbp-32], rax
  lea rax, [rip + .Llit_96]
  mov qword ptr [rbp-40], rax
  mov rdi, rax
  call rt_strUnpack
  mov qword ptr [rbp-48], rax
  mov rdi, rax
  call vuna_Base_x46_Data_x46_List_x46_concatMap_x36_s9180
  mov qword ptr [rbp-56], rax
  mov rdi, rax
  call rt_strPack
  mov qword ptr [rbp-64], rax
  mov rdi, [rbp-32]
  mov rsi, rax
  call rt_str_concat
  mov qword ptr [rbp-72], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-80], rax
  mov rdx, rax
  mov qword ptr [rdx], 38
  mov rax, [rbp-72]
  mov rdx, [rbp-80]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-88], rdx
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-96], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-104], rax
  call rt_alloc32
  mov qword ptr [rbp-112], rax
  mov rdx, rax
  mov qword ptr [rdx], 25
  mov rax, [rbp-96]
  mov rdx, [rbp-112]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-104]
  mov rdx, [rbp-112]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-120], rdx
  lea rax, [rip + .Llit_81]
  mov qword ptr [rbp-128], rax
  lea rax, [rip + .Llit_113]
  mov qword ptr [rbp-136], rax
  call rt_alloc32
  mov qword ptr [rbp-144], rax
  mov rdx, rax
  mov qword ptr [rdx], 37
  mov rax, [rbp-128]
  mov rdx, [rbp-144]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-136]
  mov rdx, [rbp-144]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-152], rdx
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-160], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-168], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-160]
  mov rdx, [rbp-168]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-176], rdx
  mov rax, [rip + rt_caf_Vuna_x46_Target_x46_Native_x46_ObsRuntime_x46_obsFdLabel]
  mov qword ptr [rbp-184], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-192], rax
  mov rdx, rax
  mov qword ptr [rdx], 5
  mov rax, [rbp-184]
  mov rdx, [rbp-192]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-200], rdx
  call rt_alloc32
  mov qword ptr [rbp-208], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-176]
  mov rdx, [rbp-208]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-200]
  mov rdx, [rbp-208]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-216], rdx
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-224], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-232], rax
  call rt_alloc32
  mov qword ptr [rbp-240], rax
  mov rdx, rax
  mov qword ptr [rdx], 25
  mov rax, [rbp-224]
  mov rdx, [rbp-240]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-232]
  mov rdx, [rbp-240]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-248], rdx
  lea rax, [rip + .Llit_97]
  mov qword ptr [rbp-256], rax
  lea rax, [rip + .Llit_114]
  mov qword ptr [rbp-264], rax
  call rt_alloc32
  mov qword ptr [rbp-272], rax
  mov rdx, rax
  mov qword ptr [rdx], 37
  mov rax, [rbp-256]
  mov rdx, [rbp-272]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-264]
  mov rdx, [rbp-272]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-280], rdx
  lea rax, [rip + .Llit_72]
  mov qword ptr [rbp-288], rax
  lea rax, [rip + .Llit_105]
  mov qword ptr [rbp-296], rax
  mov rdi, rax
  call rt_strUnpack
  mov qword ptr [rbp-304], rax
  mov rdi, rax
  call vuna_Base_x46_Data_x46_List_x46_concatMap_x36_s9180
  mov qword ptr [rbp-312], rax
  mov rdi, rax
  call rt_strPack
  mov qword ptr [rbp-320], rax
  mov rdi, [rbp-288]
  mov rsi, rax
  call rt_str_concat
  mov qword ptr [rbp-328], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-336], rax
  mov rdx, rax
  mov qword ptr [rdx], 38
  mov rax, [rbp-328]
  mov rdx, [rbp-336]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-344], rdx
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-352], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-360], rax
  call rt_alloc32
  mov qword ptr [rbp-368], rax
  mov rdx, rax
  mov qword ptr [rdx], 25
  mov rax, [rbp-352]
  mov rdx, [rbp-368]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-360]
  mov rdx, [rbp-368]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-376], rdx
  lea rax, [rip + .Llit_81]
  mov qword ptr [rbp-384], rax
  lea rax, [rip + .Llit_115]
  mov qword ptr [rbp-392], rax
  call rt_alloc32
  mov qword ptr [rbp-400], rax
  mov rdx, rax
  mov qword ptr [rdx], 37
  mov rax, [rbp-384]
  mov rdx, [rbp-400]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-392]
  mov rdx, [rbp-400]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-408], rdx
  call rt_alloc16
  mov qword ptr [rbp-416], rax
  mov rdx, rax
  mov qword ptr [rdx], 3
  mov qword ptr [rbp-424], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-432], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-424]
  mov rdx, [rbp-432]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-440], rdx
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-448], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-456], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-448]
  mov rdx, [rbp-456]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-464], rdx
  call rt_alloc32
  mov qword ptr [rbp-472], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-440]
  mov rdx, [rbp-472]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-464]
  mov rdx, [rbp-472]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-480], rdx
  call rt_alloc16
  mov qword ptr [rbp-488], rax
  mov rdx, rax
  mov qword ptr [rdx], 4
  mov qword ptr [rbp-496], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-504], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-496]
  mov rdx, [rbp-504]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-512], rdx
  mov rax, [rip + rt_caf_Vuna_x46_Target_x46_Native_x46_Pal_x46_atFdCwd]
  mov qword ptr [rbp-520], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-528], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-520]
  mov rdx, [rbp-528]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-536], rdx
  call rt_alloc32
  mov qword ptr [rbp-544], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-512]
  mov rdx, [rbp-544]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-536]
  mov rdx, [rbp-544]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-552], rdx
  call rt_alloc16
  mov qword ptr [rbp-560], rax
  mov rdx, rax
  mov qword ptr [rdx], 2
  mov qword ptr [rbp-568], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-576], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-568]
  mov rdx, [rbp-576]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-584], rdx
  mov rax, [rip + rt_caf_Vuna_x46_Target_x46_Native_x46_Pal_x46_openObsAppend]
  mov qword ptr [rbp-592], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-600], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-592]
  mov rdx, [rbp-600]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-608], rdx
  call rt_alloc32
  mov qword ptr [rbp-616], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-584]
  mov rdx, [rbp-616]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-608]
  mov rdx, [rbp-616]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-624], rdx
  call rt_alloc16
  mov qword ptr [rbp-632], rax
  mov rdx, rax
  mov qword ptr [rdx], 9
  mov qword ptr [rbp-640], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-648], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-640]
  mov rdx, [rbp-648]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-656], rdx
  mov rax, [rip + rt_caf_Vuna_x46_Target_x46_Native_x46_Pal_x46_modeFileDefault]
  mov qword ptr [rbp-664], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-672], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-664]
  mov rdx, [rbp-672]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-680], rdx
  call rt_alloc32
  mov qword ptr [rbp-688], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-656]
  mov rdx, [rbp-688]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-680]
  mov rdx, [rbp-688]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-696], rdx
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-704], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-712], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-704]
  mov rdx, [rbp-712]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-720], rdx
  lea rax, [rip + .Llit_116]
  mov qword ptr [rbp-728], rax
  mov rdi, rax
  call vuna_Vuna_x46_Target_x46_Native_x46_Pal_x46_sysNr
  mov qword ptr [rbp-736], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-744], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-736]
  mov rdx, [rbp-744]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-752], rdx
  call rt_alloc32
  mov qword ptr [rbp-760], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-720]
  mov rdx, [rbp-760]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-752]
  mov rdx, [rbp-760]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-768], rdx
  call rt_alloc16
  mov qword ptr [rbp-776], rax
  mov rdx, rax
  mov qword ptr [rdx], 56
  mov qword ptr [rbp-784], rdx
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-792], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-800], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-792]
  mov rdx, [rbp-800]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-808], rdx
  mov rax, 0
  mov qword ptr [rbp-816], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-824], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-816]
  mov rdx, [rbp-824]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-832], rdx
  call rt_alloc32
  mov qword ptr [rbp-840], rax
  mov rdx, rax
  mov qword ptr [rdx], 23
  mov rax, [rbp-808]
  mov rdx, [rbp-840]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-832]
  mov rdx, [rbp-840]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-848], rdx
  lea rax, [rip + .Llit_91]
  mov qword ptr [rbp-856], rax
  lea rax, [rip + .Llit_115]
  mov qword ptr [rbp-864], rax
  call rt_alloc32
  mov qword ptr [rbp-872], rax
  mov rdx, rax
  mov qword ptr [rdx], 37
  mov rax, [rbp-856]
  mov rdx, [rbp-872]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-864]
  mov rdx, [rbp-872]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-880], rdx
  call rt_alloc16
  mov qword ptr [rbp-888], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov qword ptr [rbp-896], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-904], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-896]
  mov rdx, [rbp-904]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-912], rdx
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-920], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-928], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-920]
  mov rdx, [rbp-928]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-936], rdx
  call rt_alloc32
  mov qword ptr [rbp-944], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-912]
  mov rdx, [rbp-944]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-936]
  mov rdx, [rbp-944]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-952], rdx
  lea rax, [rip + .Llit_83]
  mov qword ptr [rbp-960], rax
  call rt_alloc16
  mov qword ptr [rbp-968], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov qword ptr [rbp-976], rdx
  mov rax, 2
  mov qword ptr [rbp-984], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-992], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-984]
  mov rdx, [rbp-992]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-1000], rdx
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-1008], rax
  mov rdx, rax
  mov qword ptr [rdx], 22
  mov rax, [rbp-960]
  mov rdx, [rbp-1008]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-976]
  mov rdx, [rbp-1008]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-1000]
  mov rdx, [rbp-1008]
  mov qword ptr [rdx+24], rax
  mov qword ptr [rbp-1016], rdx
  mov rax, [rip + rt_caf_Vuna_x46_Target_x46_Native_x46_ObsRuntime_x46_obsFdLabel]
  mov qword ptr [rbp-1024], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1032], rax
  mov rdx, rax
  mov qword ptr [rdx], 5
  mov rax, [rbp-1024]
  mov rdx, [rbp-1032]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-1040], rdx
  call rt_alloc16
  mov qword ptr [rbp-1048], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov qword ptr [rbp-1056], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1064], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-1056]
  mov rdx, [rbp-1064]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-1072], rdx
  call rt_alloc32
  mov qword ptr [rbp-1080], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-1040]
  mov rdx, [rbp-1080]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1072]
  mov rdx, [rbp-1080]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-1088], rdx
  lea rax, [rip + .Llit_72]
  mov qword ptr [rbp-1096], rax
  lea rax, [rip + .Llit_111]
  mov qword ptr [rbp-1104], rax
  mov rdi, rax
  call rt_strUnpack
  mov qword ptr [rbp-1112], rax
  mov rdi, rax
  call vuna_Base_x46_Data_x46_List_x46_concatMap_x36_s9180
  mov qword ptr [rbp-1120], rax
  mov rdi, rax
  call rt_strPack
  mov qword ptr [rbp-1128], rax
  mov rdi, [rbp-1096]
  mov rsi, rax
  call rt_str_concat
  mov qword ptr [rbp-1136], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1144], rax
  mov rdx, rax
  mov qword ptr [rdx], 38
  mov rax, [rbp-1136]
  mov rdx, [rbp-1144]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-1152], rdx
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-1160], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1168], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-1160]
  mov rdx, [rbp-1168]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-1176], rdx
  mov rax, [rip + rt_caf_Vuna_x46_Target_x46_Native_x46_ObsRuntime_x46_obsFdLabel]
  mov qword ptr [rbp-1184], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1192], rax
  mov rdx, rax
  mov qword ptr [rdx], 5
  mov rax, [rbp-1184]
  mov rdx, [rbp-1192]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-1200], rdx
  call rt_alloc32
  mov qword ptr [rbp-1208], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-1176]
  mov rdx, [rbp-1208]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1200]
  mov rdx, [rbp-1208]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-1216], rdx
  lea rax, [rip + .Llit_74]
  mov qword ptr [rbp-1224], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-1232], rax
  mov rax, 2
  mov qword ptr [rbp-1240], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1248], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1240]
  mov rdx, [rbp-1248]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-1256], rdx
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-1264], rax
  mov rdx, rax
  mov qword ptr [rdx], 22
  mov rax, [rbp-1224]
  mov rdx, [rbp-1264]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1232]
  mov rdx, [rbp-1264]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-1256]
  mov rdx, [rbp-1264]
  mov qword ptr [rdx+24], rax
  mov qword ptr [rbp-1272], rdx
  call rt_alloc16
  mov qword ptr [rbp-1280], rax
  mov rdx, rax
  mov qword ptr [rdx], 55
  mov qword ptr [rbp-1288], rdx
  lea rax, [rip + .Llit_115]
  mov qword ptr [rbp-1296], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1304], rax
  mov rdx, rax
  mov qword ptr [rdx], 34
  mov rax, [rbp-1296]
  mov rdx, [rbp-1304]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-1312], rdx
  call rt_alloc16
  mov qword ptr [rbp-1320], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov qword ptr [rbp-1328], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1336], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-1328]
  mov rdx, [rbp-1336]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-1344], rdx
  mov rax, 1
  mov qword ptr [rbp-1352], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1360], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1352]
  mov rdx, [rbp-1360]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-1368], rdx
  call rt_alloc32
  mov qword ptr [rbp-1376], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-1344]
  mov rdx, [rbp-1376]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1368]
  mov rdx, [rbp-1376]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-1384], rdx
  mov rax, [rip + rt_caf_Vuna_x46_Target_x46_Native_x46_ObsRuntime_x46_obsFdLabel]
  mov qword ptr [rbp-1392], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1400], rax
  mov rdx, rax
  mov qword ptr [rdx], 5
  mov rax, [rbp-1392]
  mov rdx, [rbp-1400]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-1408], rdx
  call rt_alloc16
  mov qword ptr [rbp-1416], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov qword ptr [rbp-1424], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1432], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-1424]
  mov rdx, [rbp-1432]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-1440], rdx
  call rt_alloc32
  mov qword ptr [rbp-1448], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-1408]
  mov rdx, [rbp-1448]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1440]
  mov rdx, [rbp-1448]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-1456], rdx
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-1464], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1472], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-1464]
  mov rdx, [rbp-1472]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-1480], rdx
  mov rax, 0
  mov qword ptr [rbp-1488], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1496], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1488]
  mov rdx, [rbp-1496]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-1504], rdx
  call rt_alloc32
  mov qword ptr [rbp-1512], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-1480]
  mov rdx, [rbp-1512]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1504]
  mov rdx, [rbp-1512]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-1520], rdx
  call rt_alloc16
  mov qword ptr [rbp-1528], rax
  mov rdx, rax
  mov qword ptr [rdx], 55
  mov qword ptr [rbp-1536], rdx
  lea rax, [rip + .Llit_114]
  mov qword ptr [rbp-1544], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1552], rax
  mov rdx, rax
  mov qword ptr [rdx], 34
  mov rax, [rbp-1544]
  mov rdx, [rbp-1552]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-1560], rdx
  lea rax, [rip + .Llit_74]
  mov qword ptr [rbp-1568], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-1576], rax
  mov rax, 2
  mov qword ptr [rbp-1584], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1592], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1584]
  mov rdx, [rbp-1592]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-1600], rdx
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-1608], rax
  mov rdx, rax
  mov qword ptr [rdx], 22
  mov rax, [rbp-1568]
  mov rdx, [rbp-1608]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1576]
  mov rdx, [rbp-1608]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-1600]
  mov rdx, [rbp-1608]
  mov qword ptr [rdx+24], rax
  mov qword ptr [rbp-1616], rdx
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-1624], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1632], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-1624]
  mov rdx, [rbp-1632]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-1640], rdx
  mov rax, 0
  mov qword ptr [rbp-1648], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1656], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1648]
  mov rdx, [rbp-1656]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-1664], rdx
  call rt_alloc32
  mov qword ptr [rbp-1672], rax
  mov rdx, rax
  mov qword ptr [rdx], 23
  mov rax, [rbp-1640]
  mov rdx, [rbp-1672]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1664]
  mov rdx, [rbp-1672]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-1680], rdx
  lea rax, [rip + .Llit_84]
  mov qword ptr [rbp-1688], rax
  lea rax, [rip + .Llit_117]
  mov qword ptr [rbp-1696], rax
  call rt_alloc32
  mov qword ptr [rbp-1704], rax
  mov rdx, rax
  mov qword ptr [rdx], 37
  mov rax, [rbp-1688]
  mov rdx, [rbp-1704]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1696]
  mov rdx, [rbp-1704]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-1712], rdx
  lea rax, [rip + .Llit_103]
  mov qword ptr [rbp-1720], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-1728], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-1736], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1744], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-1736]
  mov rdx, [rbp-1744]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-1752], rdx
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-1760], rax
  mov rdx, rax
  mov qword ptr [rdx], 22
  mov rax, [rbp-1720]
  mov rdx, [rbp-1760]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1728]
  mov rdx, [rbp-1760]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-1752]
  mov rdx, [rbp-1760]
  mov qword ptr [rdx+24], rax
  mov qword ptr [rbp-1768], rdx
  lea rax, [rip + .Llit_117]
  mov qword ptr [rbp-1776], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1784], rax
  mov rdx, rax
  mov qword ptr [rdx], 34
  mov rax, [rbp-1776]
  mov rdx, [rbp-1784]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-1792], rdx
  call rt_alloc16
  mov qword ptr [rbp-1800], rax
  mov rdx, rax
  mov qword ptr [rdx], 55
  mov qword ptr [rbp-1808], rdx
  lea rax, [rip + .Llit_113]
  mov qword ptr [rbp-1816], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1824], rax
  mov rdx, rax
  mov qword ptr [rdx], 34
  mov rax, [rbp-1816]
  mov rdx, [rbp-1824]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-1832], rdx
  lea rax, [rip + .Llit_103]
  mov qword ptr [rbp-1840], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-1848], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-1856], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1864], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-1856]
  mov rdx, [rbp-1864]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-1872], rdx
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-1880], rax
  mov rdx, rax
  mov qword ptr [rdx], 22
  mov rax, [rbp-1840]
  mov rdx, [rbp-1880]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1848]
  mov rdx, [rbp-1880]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-1872]
  mov rdx, [rbp-1880]
  mov qword ptr [rdx+24], rax
  mov qword ptr [rbp-1888], rdx
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-1896], rax
  call rt_alloc32
  mov qword ptr [rbp-1904], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1888]
  mov rdx, [rbp-1904]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1896]
  mov rdx, [rbp-1904]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-1912], rdx
  call rt_alloc32
  mov qword ptr [rbp-1920], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1832]
  mov rdx, [rbp-1920]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1912]
  mov rdx, [rbp-1920]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-1928], rdx
  call rt_alloc32
  mov qword ptr [rbp-1936], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1808]
  mov rdx, [rbp-1936]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1928]
  mov rdx, [rbp-1936]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-1944], rdx
  call rt_alloc32
  mov qword ptr [rbp-1952], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1792]
  mov rdx, [rbp-1952]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1944]
  mov rdx, [rbp-1952]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-1960], rdx
  call rt_alloc32
  mov qword ptr [rbp-1968], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1768]
  mov rdx, [rbp-1968]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1960]
  mov rdx, [rbp-1968]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-1976], rdx
  call rt_alloc32
  mov qword ptr [rbp-1984], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1712]
  mov rdx, [rbp-1984]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1976]
  mov rdx, [rbp-1984]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-1992], rdx
  call rt_alloc32
  mov qword ptr [rbp-2000], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1680]
  mov rdx, [rbp-2000]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1992]
  mov rdx, [rbp-2000]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-2008], rdx
  call rt_alloc32
  mov qword ptr [rbp-2016], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1616]
  mov rdx, [rbp-2016]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-2008]
  mov rdx, [rbp-2016]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-2024], rdx
  call rt_alloc32
  mov qword ptr [rbp-2032], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1560]
  mov rdx, [rbp-2032]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-2024]
  mov rdx, [rbp-2032]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-2040], rdx
  call rt_alloc32
  mov qword ptr [rbp-2048], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1536]
  mov rdx, [rbp-2048]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-2040]
  mov rdx, [rbp-2048]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-2056], rdx
  call rt_alloc32
  mov qword ptr [rbp-2064], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1520]
  mov rdx, [rbp-2064]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-2056]
  mov rdx, [rbp-2064]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-2072], rdx
  call rt_alloc32
  mov qword ptr [rbp-2080], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1456]
  mov rdx, [rbp-2080]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-2072]
  mov rdx, [rbp-2080]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-2088], rdx
  call rt_alloc32
  mov qword ptr [rbp-2096], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1384]
  mov rdx, [rbp-2096]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-2088]
  mov rdx, [rbp-2096]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-2104], rdx
  call rt_alloc32
  mov qword ptr [rbp-2112], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1312]
  mov rdx, [rbp-2112]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-2104]
  mov rdx, [rbp-2112]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-2120], rdx
  call rt_alloc32
  mov qword ptr [rbp-2128], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1288]
  mov rdx, [rbp-2128]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-2120]
  mov rdx, [rbp-2128]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-2136], rdx
  call rt_alloc32
  mov qword ptr [rbp-2144], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1272]
  mov rdx, [rbp-2144]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-2136]
  mov rdx, [rbp-2144]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-2152], rdx
  call rt_alloc32
  mov qword ptr [rbp-2160], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1216]
  mov rdx, [rbp-2160]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-2152]
  mov rdx, [rbp-2160]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-2168], rdx
  call rt_alloc32
  mov qword ptr [rbp-2176], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1152]
  mov rdx, [rbp-2176]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-2168]
  mov rdx, [rbp-2176]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-2184], rdx
  call rt_alloc32
  mov qword ptr [rbp-2192], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1088]
  mov rdx, [rbp-2192]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-2184]
  mov rdx, [rbp-2192]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-2200], rdx
  call rt_alloc32
  mov qword ptr [rbp-2208], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1016]
  mov rdx, [rbp-2208]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-2200]
  mov rdx, [rbp-2208]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-2216], rdx
  call rt_alloc32
  mov qword ptr [rbp-2224], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-952]
  mov rdx, [rbp-2224]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-2216]
  mov rdx, [rbp-2224]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-2232], rdx
  call rt_alloc32
  mov qword ptr [rbp-2240], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-880]
  mov rdx, [rbp-2240]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-2232]
  mov rdx, [rbp-2240]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-2248], rdx
  call rt_alloc32
  mov qword ptr [rbp-2256], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-848]
  mov rdx, [rbp-2256]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-2248]
  mov rdx, [rbp-2256]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-2264], rdx
  call rt_alloc32
  mov qword ptr [rbp-2272], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-784]
  mov rdx, [rbp-2272]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-2264]
  mov rdx, [rbp-2272]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-2280], rdx
  call rt_alloc32
  mov qword ptr [rbp-2288], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-768]
  mov rdx, [rbp-2288]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-2280]
  mov rdx, [rbp-2288]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-2296], rdx
  call rt_alloc32
  mov qword ptr [rbp-2304], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-696]
  mov rdx, [rbp-2304]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-2296]
  mov rdx, [rbp-2304]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-2312], rdx
  call rt_alloc32
  mov qword ptr [rbp-2320], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-624]
  mov rdx, [rbp-2320]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-2312]
  mov rdx, [rbp-2320]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-2328], rdx
  call rt_alloc32
  mov qword ptr [rbp-2336], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-552]
  mov rdx, [rbp-2336]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-2328]
  mov rdx, [rbp-2336]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-2344], rdx
  call rt_alloc32
  mov qword ptr [rbp-2352], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-480]
  mov rdx, [rbp-2352]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-2344]
  mov rdx, [rbp-2352]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-2360], rdx
  call rt_alloc32
  mov qword ptr [rbp-2368], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-408]
  mov rdx, [rbp-2368]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-2360]
  mov rdx, [rbp-2368]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-2376], rdx
  call rt_alloc32
  mov qword ptr [rbp-2384], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-376]
  mov rdx, [rbp-2384]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-2376]
  mov rdx, [rbp-2384]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-2392], rdx
  call rt_alloc32
  mov qword ptr [rbp-2400], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-344]
  mov rdx, [rbp-2400]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-2392]
  mov rdx, [rbp-2400]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-2408], rdx
  call rt_alloc32
  mov qword ptr [rbp-2416], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-280]
  mov rdx, [rbp-2416]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-2408]
  mov rdx, [rbp-2416]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-2424], rdx
  call rt_alloc32
  mov qword ptr [rbp-2432], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-248]
  mov rdx, [rbp-2432]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-2424]
  mov rdx, [rbp-2432]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-2440], rdx
  call rt_alloc32
  mov qword ptr [rbp-2448], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-216]
  mov rdx, [rbp-2448]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-2440]
  mov rdx, [rbp-2448]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-2456], rdx
  call rt_alloc32
  mov qword ptr [rbp-2464], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-152]
  mov rdx, [rbp-2464]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-2456]
  mov rdx, [rbp-2464]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-2472], rdx
  call rt_alloc32
  mov qword ptr [rbp-2480], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-120]
  mov rdx, [rbp-2480]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-2472]
  mov rdx, [rbp-2480]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-2488], rdx
  call rt_alloc32
  mov qword ptr [rbp-2496], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-88]
  mov rdx, [rbp-2496]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-2488]
  mov rdx, [rbp-2496]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-2504], rax
  mov rdi, [rbp-16]
  mov rsi, [rbp-24]
  mov rdx, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Target_x46_Native_x46_Abi_x46_rtFunc
.globl vuna_Vuna_x46_Target_x46_Native_x46_ObsRuntime_x46_obsMarkFn
vuna_Vuna_x46_Target_x46_Native_x46_ObsRuntime_x46_obsMarkFn:
  push rbp
  mov rbp, rsp
  sub rsp, 4320
  mov qword ptr [rbp-8], 0
  lea rax, [rip + .Llit_118]
  mov qword ptr [rbp-16], rax
  mov rax, 16
  mov qword ptr [rbp-24], rax
  call rt_alloc16
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov qword ptr [rdx], 5
  mov qword ptr [rbp-40], rdx
  mov rax, 0
  mov r11, 8
  mov r10, 0
  mov r8, 2
  add r10, r8
  imul r11, r10
  sub rax, r11
  mov qword ptr [rbp-48], rax
  call rt_alloc32
  mov qword ptr [rbp-56], rax
  mov rdx, rax
  mov qword ptr [rdx], 2
  mov rax, [rbp-40]
  mov rdx, [rbp-56]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-48]
  mov rdx, [rbp-56]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-64], rdx
  call rt_alloc16
  mov qword ptr [rbp-72], rax
  mov rdx, rax
  mov qword ptr [rdx], 4
  mov qword ptr [rbp-80], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-88], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-80]
  mov rdx, [rbp-88]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-96], rdx
  call rt_alloc32
  mov qword ptr [rbp-104], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-64]
  mov rdx, [rbp-104]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-96]
  mov rdx, [rbp-104]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-112], rdx
  lea rax, [rip + .Llit_72]
  mov qword ptr [rbp-120], rax
  lea rax, [rip + .Llit_112]
  mov qword ptr [rbp-128], rax
  mov rdi, rax
  call rt_strUnpack
  mov qword ptr [rbp-136], rax
  mov rdi, rax
  call vuna_Base_x46_Data_x46_List_x46_concatMap_x36_s9180
  mov qword ptr [rbp-144], rax
  mov rdi, rax
  call rt_strPack
  mov qword ptr [rbp-152], rax
  mov rdi, [rbp-120]
  mov rsi, rax
  call rt_str_concat
  mov qword ptr [rbp-160], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-168], rax
  mov rdx, rax
  mov qword ptr [rdx], 38
  mov rax, [rbp-160]
  mov rdx, [rbp-168]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-176], rdx
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-184], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-192], rax
  call rt_alloc32
  mov qword ptr [rbp-200], rax
  mov rdx, rax
  mov qword ptr [rdx], 25
  mov rax, [rbp-184]
  mov rdx, [rbp-200]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-192]
  mov rdx, [rbp-200]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-208], rdx
  lea rax, [rip + .Llit_81]
  mov qword ptr [rbp-216], rax
  lea rax, [rip + .Llit_119]
  mov qword ptr [rbp-224], rax
  call rt_alloc32
  mov qword ptr [rbp-232], rax
  mov rdx, rax
  mov qword ptr [rdx], 37
  mov rax, [rbp-216]
  mov rdx, [rbp-232]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-224]
  mov rdx, [rbp-232]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-240], rdx
  call rt_alloc16
  mov qword ptr [rbp-248], rax
  mov rdx, rax
  mov qword ptr [rdx], 4
  mov qword ptr [rbp-256], rdx
  lea rax, [rip + .Llit_40]
  mov qword ptr [rbp-264], rax
  lea rax, [rip + .Llit_48]
  mov qword ptr [rbp-272], rax
  mov rdi, rax
  call rt_strUnpack
  mov qword ptr [rbp-280], rax
  mov rdi, rax
  call vuna_Base_x46_Data_x46_List_x46_concatMap_x36_s9180
  mov qword ptr [rbp-288], rax
  mov rdi, rax
  call rt_strPack
  mov qword ptr [rbp-296], rax
  mov rdi, [rbp-264]
  mov rsi, rax
  call rt_str_concat
  mov qword ptr [rbp-304], rax
  call rt_alloc32
  mov qword ptr [rbp-312], rax
  mov rdx, rax
  mov qword ptr [rdx], 18
  mov rax, [rbp-256]
  mov rdx, [rbp-312]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-304]
  mov rdx, [rbp-312]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-320], rdx
  call rt_alloc16
  mov qword ptr [rbp-328], rax
  mov rdx, rax
  mov qword ptr [rdx], 3
  mov qword ptr [rbp-336], rdx
  mov rax, [rip + rt_caf_Vuna_x46_Target_x46_Native_x46_ObsRuntime_x46_obsLineLabel]
  mov qword ptr [rbp-344], rax
  call rt_alloc32
  mov qword ptr [rbp-352], rax
  mov rdx, rax
  mov qword ptr [rdx], 18
  mov rax, [rbp-336]
  mov rdx, [rbp-352]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-344]
  mov rdx, [rbp-352]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-360], rdx
  call rt_alloc16
  mov qword ptr [rbp-368], rax
  mov rdx, rax
  mov qword ptr [rdx], 2
  mov qword ptr [rbp-376], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-384], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-376]
  mov rdx, [rbp-384]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-392], rdx
  mov rax, [rip + rt_caf_Vuna_x46_Target_x46_Native_x46_ObsRuntime_x46_obsLineBytes]
  mov qword ptr [rbp-400], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-408], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-400]
  mov rdx, [rbp-408]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-416], rdx
  call rt_alloc32
  mov qword ptr [rbp-424], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-392]
  mov rdx, [rbp-424]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-416]
  mov rdx, [rbp-424]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-432], rdx
  lea rax, [rip + .Llit_72]
  mov qword ptr [rbp-440], rax
  lea rax, [rip + .Llit_107]
  mov qword ptr [rbp-448], rax
  mov rdi, rax
  call rt_strUnpack
  mov qword ptr [rbp-456], rax
  mov rdi, rax
  call vuna_Base_x46_Data_x46_List_x46_concatMap_x36_s9180
  mov qword ptr [rbp-464], rax
  mov rdi, rax
  call rt_strPack
  mov qword ptr [rbp-472], rax
  mov rdi, [rbp-440]
  mov rsi, rax
  call rt_str_concat
  mov qword ptr [rbp-480], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-488], rax
  mov rdx, rax
  mov qword ptr [rdx], 38
  mov rax, [rbp-480]
  mov rdx, [rbp-488]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-496], rdx
  call rt_alloc16
  mov qword ptr [rbp-504], rax
  mov rdx, rax
  mov qword ptr [rdx], 5
  mov qword ptr [rbp-512], rdx
  mov rax, 0
  mov r11, 8
  mov r10, 1
  mov r8, 2
  add r10, r8
  imul r11, r10
  sub rax, r11
  mov qword ptr [rbp-520], rax
  call rt_alloc32
  mov qword ptr [rbp-528], rax
  mov rdx, rax
  mov qword ptr [rdx], 2
  mov rax, [rbp-512]
  mov rdx, [rbp-528]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-520]
  mov rdx, [rbp-528]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-536], rdx
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-544], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-552], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-544]
  mov rdx, [rbp-552]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-560], rdx
  call rt_alloc32
  mov qword ptr [rbp-568], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-536]
  mov rdx, [rbp-568]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-560]
  mov rdx, [rbp-568]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-576], rdx
  lea rax, [rip + .Llit_72]
  mov qword ptr [rbp-584], rax
  lea rax, [rip + .Llit_120]
  mov qword ptr [rbp-592], rax
  mov rdi, rax
  call rt_strUnpack
  mov qword ptr [rbp-600], rax
  mov rdi, rax
  call vuna_Base_x46_Data_x46_List_x46_concatMap_x36_s9180
  mov qword ptr [rbp-608], rax
  mov rdi, rax
  call rt_strPack
  mov qword ptr [rbp-616], rax
  mov rdi, [rbp-584]
  mov rsi, rax
  call rt_str_concat
  mov qword ptr [rbp-624], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-632], rax
  mov rdx, rax
  mov qword ptr [rdx], 38
  mov rax, [rbp-624]
  mov rdx, [rbp-632]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-640], rdx
  call rt_alloc16
  mov qword ptr [rbp-648], rax
  mov rdx, rax
  mov qword ptr [rdx], 4
  mov qword ptr [rbp-656], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-664], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-656]
  mov rdx, [rbp-664]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-672], rdx
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-680], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-688], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-680]
  mov rdx, [rbp-688]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-696], rdx
  call rt_alloc32
  mov qword ptr [rbp-704], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-672]
  mov rdx, [rbp-704]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-696]
  mov rdx, [rbp-704]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-712], rdx
  call rt_alloc16
  mov qword ptr [rbp-720], rax
  mov rdx, rax
  mov qword ptr [rdx], 3
  mov qword ptr [rbp-728], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-736], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-728]
  mov rdx, [rbp-736]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-744], rdx
  call rt_alloc16
  mov qword ptr [rbp-752], rax
  mov rdx, rax
  mov qword ptr [rdx], 5
  mov qword ptr [rbp-760], rdx
  mov rax, 0
  mov r11, 8
  mov r10, 1
  mov r8, 2
  add r10, r8
  imul r11, r10
  sub rax, r11
  mov qword ptr [rbp-768], rax
  call rt_alloc32
  mov qword ptr [rbp-776], rax
  mov rdx, rax
  mov qword ptr [rdx], 2
  mov rax, [rbp-760]
  mov rdx, [rbp-776]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-768]
  mov rdx, [rbp-776]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-784], rdx
  call rt_alloc32
  mov qword ptr [rbp-792], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-744]
  mov rdx, [rbp-792]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-784]
  mov rdx, [rbp-792]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-800], rdx
  lea rax, [rip + .Llit_72]
  mov qword ptr [rbp-808], rax
  lea rax, [rip + .Llit_110]
  mov qword ptr [rbp-816], rax
  mov rdi, rax
  call rt_strUnpack
  mov qword ptr [rbp-824], rax
  mov rdi, rax
  call vuna_Base_x46_Data_x46_List_x46_concatMap_x36_s9180
  mov qword ptr [rbp-832], rax
  mov rdi, rax
  call rt_strPack
  mov qword ptr [rbp-840], rax
  mov rdi, [rbp-808]
  mov rsi, rax
  call rt_str_concat
  mov qword ptr [rbp-848], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-856], rax
  mov rdx, rax
  mov qword ptr [rdx], 38
  mov rax, [rbp-848]
  mov rdx, [rbp-856]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-864], rdx
  call rt_alloc16
  mov qword ptr [rbp-872], rax
  mov rdx, rax
  mov qword ptr [rdx], 5
  mov qword ptr [rbp-880], rdx
  mov rax, 0
  mov r11, 8
  mov r10, 1
  mov r8, 2
  add r10, r8
  imul r11, r10
  sub rax, r11
  mov qword ptr [rbp-888], rax
  call rt_alloc32
  mov qword ptr [rbp-896], rax
  mov rdx, rax
  mov qword ptr [rdx], 2
  mov rax, [rbp-880]
  mov rdx, [rbp-896]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-888]
  mov rdx, [rbp-896]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-904], rdx
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-912], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-920], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-912]
  mov rdx, [rbp-920]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-928], rdx
  call rt_alloc32
  mov qword ptr [rbp-936], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-904]
  mov rdx, [rbp-936]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-928]
  mov rdx, [rbp-936]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-944], rdx
  call rt_alloc16
  mov qword ptr [rbp-952], rax
  mov rdx, rax
  mov qword ptr [rdx], 4
  mov qword ptr [rbp-960], rdx
  lea rax, [rip + .Llit_40]
  mov qword ptr [rbp-968], rax
  lea rax, [rip + .Llit_51]
  mov qword ptr [rbp-976], rax
  mov rdi, rax
  call rt_strUnpack
  mov qword ptr [rbp-984], rax
  mov rdi, rax
  call vuna_Base_x46_Data_x46_List_x46_concatMap_x36_s9180
  mov qword ptr [rbp-992], rax
  mov rdi, rax
  call rt_strPack
  mov qword ptr [rbp-1000], rax
  mov rdi, [rbp-968]
  mov rsi, rax
  call rt_str_concat
  mov qword ptr [rbp-1008], rax
  call rt_alloc32
  mov qword ptr [rbp-1016], rax
  mov rdx, rax
  mov qword ptr [rdx], 18
  mov rax, [rbp-960]
  mov rdx, [rbp-1016]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1008]
  mov rdx, [rbp-1016]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-1024], rdx
  call rt_alloc16
  mov qword ptr [rbp-1032], rax
  mov rdx, rax
  mov qword ptr [rdx], 3
  mov qword ptr [rbp-1040], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1048], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-1040]
  mov rdx, [rbp-1048]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-1056], rdx
  call rt_alloc16
  mov qword ptr [rbp-1064], rax
  mov rdx, rax
  mov qword ptr [rdx], 5
  mov qword ptr [rbp-1072], rdx
  mov rax, 0
  mov r11, 8
  mov r10, 1
  mov r8, 2
  add r10, r8
  imul r11, r10
  sub rax, r11
  mov qword ptr [rbp-1080], rax
  call rt_alloc32
  mov qword ptr [rbp-1088], rax
  mov rdx, rax
  mov qword ptr [rdx], 2
  mov rax, [rbp-1072]
  mov rdx, [rbp-1088]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1080]
  mov rdx, [rbp-1088]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-1096], rdx
  call rt_alloc32
  mov qword ptr [rbp-1104], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-1056]
  mov rdx, [rbp-1104]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1096]
  mov rdx, [rbp-1104]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-1112], rdx
  call rt_alloc16
  mov qword ptr [rbp-1120], rax
  mov rdx, rax
  mov qword ptr [rdx], 2
  mov qword ptr [rbp-1128], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1136], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-1128]
  mov rdx, [rbp-1136]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-1144], rdx
  mov rax, [rip + rt_caf_Vuna_x46_Target_x46_Native_x46_ObsRuntime_x46_obsLineBytes]
  mov qword ptr [rbp-1152], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1160], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1152]
  mov rdx, [rbp-1160]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-1168], rdx
  call rt_alloc32
  mov qword ptr [rbp-1176], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-1144]
  mov rdx, [rbp-1176]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1168]
  mov rdx, [rbp-1176]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-1184], rdx
  lea rax, [rip + .Llit_72]
  mov qword ptr [rbp-1192], rax
  lea rax, [rip + .Llit_107]
  mov qword ptr [rbp-1200], rax
  mov rdi, rax
  call rt_strUnpack
  mov qword ptr [rbp-1208], rax
  mov rdi, rax
  call vuna_Base_x46_Data_x46_List_x46_concatMap_x36_s9180
  mov qword ptr [rbp-1216], rax
  mov rdi, rax
  call rt_strPack
  mov qword ptr [rbp-1224], rax
  mov rdi, [rbp-1192]
  mov rsi, rax
  call rt_str_concat
  mov qword ptr [rbp-1232], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1240], rax
  mov rdx, rax
  mov qword ptr [rdx], 38
  mov rax, [rbp-1232]
  mov rdx, [rbp-1240]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-1248], rdx
  call rt_alloc16
  mov qword ptr [rbp-1256], rax
  mov rdx, rax
  mov qword ptr [rdx], 5
  mov qword ptr [rbp-1264], rdx
  mov rax, 0
  mov r11, 8
  mov r10, 1
  mov r8, 2
  add r10, r8
  imul r11, r10
  sub rax, r11
  mov qword ptr [rbp-1272], rax
  call rt_alloc32
  mov qword ptr [rbp-1280], rax
  mov rdx, rax
  mov qword ptr [rdx], 2
  mov rax, [rbp-1264]
  mov rdx, [rbp-1280]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1272]
  mov rdx, [rbp-1280]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-1288], rdx
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-1296], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1304], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-1296]
  mov rdx, [rbp-1304]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-1312], rdx
  call rt_alloc32
  mov qword ptr [rbp-1320], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-1288]
  mov rdx, [rbp-1320]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1312]
  mov rdx, [rbp-1320]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-1328], rdx
  call rt_alloc16
  mov qword ptr [rbp-1336], rax
  mov rdx, rax
  mov qword ptr [rdx], 4
  mov qword ptr [rbp-1344], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1352], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-1344]
  mov rdx, [rbp-1352]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-1360], rdx
  mov rax, [rip + rt_caf_Vuna_x46_Target_x46_Native_x46_ObsRuntime_x46_obsPidLabel]
  mov qword ptr [rbp-1368], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1376], rax
  mov rdx, rax
  mov qword ptr [rdx], 5
  mov rax, [rbp-1368]
  mov rdx, [rbp-1376]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-1384], rdx
  call rt_alloc32
  mov qword ptr [rbp-1392], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-1360]
  mov rdx, [rbp-1392]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1384]
  mov rdx, [rbp-1392]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-1400], rdx
  call rt_alloc16
  mov qword ptr [rbp-1408], rax
  mov rdx, rax
  mov qword ptr [rdx], 3
  mov qword ptr [rbp-1416], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1424], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-1416]
  mov rdx, [rbp-1424]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-1432], rdx
  call rt_alloc16
  mov qword ptr [rbp-1440], rax
  mov rdx, rax
  mov qword ptr [rdx], 5
  mov qword ptr [rbp-1448], rdx
  mov rax, 0
  mov r11, 8
  mov r10, 1
  mov r8, 2
  add r10, r8
  imul r11, r10
  sub rax, r11
  mov qword ptr [rbp-1456], rax
  call rt_alloc32
  mov qword ptr [rbp-1464], rax
  mov rdx, rax
  mov qword ptr [rdx], 2
  mov rax, [rbp-1448]
  mov rdx, [rbp-1464]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1456]
  mov rdx, [rbp-1464]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-1472], rdx
  call rt_alloc32
  mov qword ptr [rbp-1480], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-1432]
  mov rdx, [rbp-1480]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1472]
  mov rdx, [rbp-1480]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-1488], rdx
  lea rax, [rip + .Llit_72]
  mov qword ptr [rbp-1496], rax
  lea rax, [rip + .Llit_110]
  mov qword ptr [rbp-1504], rax
  mov rdi, rax
  call rt_strUnpack
  mov qword ptr [rbp-1512], rax
  mov rdi, rax
  call vuna_Base_x46_Data_x46_List_x46_concatMap_x36_s9180
  mov qword ptr [rbp-1520], rax
  mov rdi, rax
  call rt_strPack
  mov qword ptr [rbp-1528], rax
  mov rdi, [rbp-1496]
  mov rsi, rax
  call rt_str_concat
  mov qword ptr [rbp-1536], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1544], rax
  mov rdx, rax
  mov qword ptr [rdx], 38
  mov rax, [rbp-1536]
  mov rdx, [rbp-1544]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-1552], rdx
  call rt_alloc16
  mov qword ptr [rbp-1560], rax
  mov rdx, rax
  mov qword ptr [rdx], 5
  mov qword ptr [rbp-1568], rdx
  mov rax, 0
  mov r11, 8
  mov r10, 1
  mov r8, 2
  add r10, r8
  imul r11, r10
  sub rax, r11
  mov qword ptr [rbp-1576], rax
  call rt_alloc32
  mov qword ptr [rbp-1584], rax
  mov rdx, rax
  mov qword ptr [rdx], 2
  mov rax, [rbp-1568]
  mov rdx, [rbp-1584]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1576]
  mov rdx, [rbp-1584]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-1592], rdx
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-1600], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1608], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-1600]
  mov rdx, [rbp-1608]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-1616], rdx
  call rt_alloc32
  mov qword ptr [rbp-1624], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-1592]
  mov rdx, [rbp-1624]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1616]
  mov rdx, [rbp-1624]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-1632], rdx
  call rt_alloc16
  mov qword ptr [rbp-1640], rax
  mov rdx, rax
  mov qword ptr [rdx], 4
  mov qword ptr [rbp-1648], rdx
  lea rax, [rip + .Llit_40]
  mov qword ptr [rbp-1656], rax
  lea rax, [rip + .Llit_45]
  mov qword ptr [rbp-1664], rax
  mov rdi, rax
  call rt_strUnpack
  mov qword ptr [rbp-1672], rax
  mov rdi, rax
  call vuna_Base_x46_Data_x46_List_x46_concatMap_x36_s9180
  mov qword ptr [rbp-1680], rax
  mov rdi, rax
  call rt_strPack
  mov qword ptr [rbp-1688], rax
  mov rdi, [rbp-1656]
  mov rsi, rax
  call rt_str_concat
  mov qword ptr [rbp-1696], rax
  call rt_alloc32
  mov qword ptr [rbp-1704], rax
  mov rdx, rax
  mov qword ptr [rdx], 18
  mov rax, [rbp-1648]
  mov rdx, [rbp-1704]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1696]
  mov rdx, [rbp-1704]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-1712], rdx
  call rt_alloc16
  mov qword ptr [rbp-1720], rax
  mov rdx, rax
  mov qword ptr [rdx], 3
  mov qword ptr [rbp-1728], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1736], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-1728]
  mov rdx, [rbp-1736]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-1744], rdx
  call rt_alloc16
  mov qword ptr [rbp-1752], rax
  mov rdx, rax
  mov qword ptr [rdx], 5
  mov qword ptr [rbp-1760], rdx
  mov rax, 0
  mov r11, 8
  mov r10, 1
  mov r8, 2
  add r10, r8
  imul r11, r10
  sub rax, r11
  mov qword ptr [rbp-1768], rax
  call rt_alloc32
  mov qword ptr [rbp-1776], rax
  mov rdx, rax
  mov qword ptr [rdx], 2
  mov rax, [rbp-1760]
  mov rdx, [rbp-1776]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1768]
  mov rdx, [rbp-1776]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-1784], rdx
  call rt_alloc32
  mov qword ptr [rbp-1792], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-1744]
  mov rdx, [rbp-1792]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1784]
  mov rdx, [rbp-1792]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-1800], rdx
  call rt_alloc16
  mov qword ptr [rbp-1808], rax
  mov rdx, rax
  mov qword ptr [rdx], 2
  mov qword ptr [rbp-1816], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1824], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-1816]
  mov rdx, [rbp-1824]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-1832], rdx
  mov rax, [rip + rt_caf_Vuna_x46_Target_x46_Native_x46_ObsRuntime_x46_obsLineBytes]
  mov qword ptr [rbp-1840], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1848], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1840]
  mov rdx, [rbp-1848]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-1856], rdx
  call rt_alloc32
  mov qword ptr [rbp-1864], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-1832]
  mov rdx, [rbp-1864]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1856]
  mov rdx, [rbp-1864]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-1872], rdx
  lea rax, [rip + .Llit_72]
  mov qword ptr [rbp-1880], rax
  lea rax, [rip + .Llit_107]
  mov qword ptr [rbp-1888], rax
  mov rdi, rax
  call rt_strUnpack
  mov qword ptr [rbp-1896], rax
  mov rdi, rax
  call vuna_Base_x46_Data_x46_List_x46_concatMap_x36_s9180
  mov qword ptr [rbp-1904], rax
  mov rdi, rax
  call rt_strPack
  mov qword ptr [rbp-1912], rax
  mov rdi, [rbp-1880]
  mov rsi, rax
  call rt_str_concat
  mov qword ptr [rbp-1920], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1928], rax
  mov rdx, rax
  mov qword ptr [rdx], 38
  mov rax, [rbp-1920]
  mov rdx, [rbp-1928]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-1936], rdx
  call rt_alloc16
  mov qword ptr [rbp-1944], rax
  mov rdx, rax
  mov qword ptr [rdx], 5
  mov qword ptr [rbp-1952], rdx
  mov rax, 0
  mov r11, 8
  mov r10, 1
  mov r8, 2
  add r10, r8
  imul r11, r10
  sub rax, r11
  mov qword ptr [rbp-1960], rax
  call rt_alloc32
  mov qword ptr [rbp-1968], rax
  mov rdx, rax
  mov qword ptr [rdx], 2
  mov rax, [rbp-1952]
  mov rdx, [rbp-1968]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1960]
  mov rdx, [rbp-1968]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-1976], rdx
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-1984], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1992], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-1984]
  mov rdx, [rbp-1992]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-2000], rdx
  call rt_alloc32
  mov qword ptr [rbp-2008], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-1976]
  mov rdx, [rbp-2008]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-2000]
  mov rdx, [rbp-2008]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-2016], rdx
  call rt_alloc16
  mov qword ptr [rbp-2024], rax
  mov rdx, rax
  mov qword ptr [rdx], 4
  mov qword ptr [rbp-2032], rdx
  mov rax, [rip + rt_caf_Vuna_x46_Target_x46_Native_x46_Abi_x46_nativeTcbIdOff]
  mov qword ptr [rbp-2040], rax
  call rt_alloc32
  mov qword ptr [rbp-2048], rax
  mov rdx, rax
  mov qword ptr [rdx], 12
  mov rax, [rbp-2032]
  mov rdx, [rbp-2048]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-2040]
  mov rdx, [rbp-2048]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-2056], rdx
  call rt_alloc16
  mov qword ptr [rbp-2064], rax
  mov rdx, rax
  mov qword ptr [rdx], 3
  mov qword ptr [rbp-2072], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-2080], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-2072]
  mov rdx, [rbp-2080]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-2088], rdx
  call rt_alloc16
  mov qword ptr [rbp-2096], rax
  mov rdx, rax
  mov qword ptr [rdx], 5
  mov qword ptr [rbp-2104], rdx
  mov rax, 0
  mov r11, 8
  mov r10, 1
  mov r8, 2
  add r10, r8
  imul r11, r10
  sub rax, r11
  mov qword ptr [rbp-2112], rax
  call rt_alloc32
  mov qword ptr [rbp-2120], rax
  mov rdx, rax
  mov qword ptr [rdx], 2
  mov rax, [rbp-2104]
  mov rdx, [rbp-2120]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-2112]
  mov rdx, [rbp-2120]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-2128], rdx
  call rt_alloc32
  mov qword ptr [rbp-2136], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-2088]
  mov rdx, [rbp-2136]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-2128]
  mov rdx, [rbp-2136]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-2144], rdx
  lea rax, [rip + .Llit_72]
  mov qword ptr [rbp-2152], rax
  lea rax, [rip + .Llit_110]
  mov qword ptr [rbp-2160], rax
  mov rdi, rax
  call rt_strUnpack
  mov qword ptr [rbp-2168], rax
  mov rdi, rax
  call vuna_Base_x46_Data_x46_List_x46_concatMap_x36_s9180
  mov qword ptr [rbp-2176], rax
  mov rdi, rax
  call rt_strPack
  mov qword ptr [rbp-2184], rax
  mov rdi, [rbp-2152]
  mov rsi, rax
  call rt_str_concat
  mov qword ptr [rbp-2192], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-2200], rax
  mov rdx, rax
  mov qword ptr [rdx], 38
  mov rax, [rbp-2192]
  mov rdx, [rbp-2200]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-2208], rdx
  call rt_alloc16
  mov qword ptr [rbp-2216], rax
  mov rdx, rax
  mov qword ptr [rdx], 5
  mov qword ptr [rbp-2224], rdx
  mov rax, 0
  mov r11, 8
  mov r10, 1
  mov r8, 2
  add r10, r8
  imul r11, r10
  sub rax, r11
  mov qword ptr [rbp-2232], rax
  call rt_alloc32
  mov qword ptr [rbp-2240], rax
  mov rdx, rax
  mov qword ptr [rdx], 2
  mov rax, [rbp-2224]
  mov rdx, [rbp-2240]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-2232]
  mov rdx, [rbp-2240]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-2248], rdx
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-2256], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-2264], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-2256]
  mov rdx, [rbp-2264]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-2272], rdx
  call rt_alloc32
  mov qword ptr [rbp-2280], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-2248]
  mov rdx, [rbp-2280]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-2272]
  mov rdx, [rbp-2280]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-2288], rdx
  call rt_alloc16
  mov qword ptr [rbp-2296], rax
  mov rdx, rax
  mov qword ptr [rdx], 4
  mov qword ptr [rbp-2304], rdx
  lea rax, [rip + .Llit_40]
  mov qword ptr [rbp-2312], rax
  lea rax, [rip + .Llit_52]
  mov qword ptr [rbp-2320], rax
  mov rdi, rax
  call rt_strUnpack
  mov qword ptr [rbp-2328], rax
  mov rdi, rax
  call vuna_Base_x46_Data_x46_List_x46_concatMap_x36_s9180
  mov qword ptr [rbp-2336], rax
  mov rdi, rax
  call rt_strPack
  mov qword ptr [rbp-2344], rax
  mov rdi, [rbp-2312]
  mov rsi, rax
  call rt_str_concat
  mov qword ptr [rbp-2352], rax
  call rt_alloc32
  mov qword ptr [rbp-2360], rax
  mov rdx, rax
  mov qword ptr [rdx], 18
  mov rax, [rbp-2304]
  mov rdx, [rbp-2360]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-2352]
  mov rdx, [rbp-2360]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-2368], rdx
  call rt_alloc16
  mov qword ptr [rbp-2376], rax
  mov rdx, rax
  mov qword ptr [rdx], 3
  mov qword ptr [rbp-2384], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-2392], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-2384]
  mov rdx, [rbp-2392]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-2400], rdx
  call rt_alloc16
  mov qword ptr [rbp-2408], rax
  mov rdx, rax
  mov qword ptr [rdx], 5
  mov qword ptr [rbp-2416], rdx
  mov rax, 0
  mov r11, 8
  mov r10, 1
  mov r8, 2
  add r10, r8
  imul r11, r10
  sub rax, r11
  mov qword ptr [rbp-2424], rax
  call rt_alloc32
  mov qword ptr [rbp-2432], rax
  mov rdx, rax
  mov qword ptr [rdx], 2
  mov rax, [rbp-2416]
  mov rdx, [rbp-2432]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-2424]
  mov rdx, [rbp-2432]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-2440], rdx
  call rt_alloc32
  mov qword ptr [rbp-2448], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-2400]
  mov rdx, [rbp-2448]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-2440]
  mov rdx, [rbp-2448]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-2456], rdx
  call rt_alloc16
  mov qword ptr [rbp-2464], rax
  mov rdx, rax
  mov qword ptr [rdx], 2
  mov qword ptr [rbp-2472], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-2480], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-2472]
  mov rdx, [rbp-2480]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-2488], rdx
  mov rax, [rip + rt_caf_Vuna_x46_Target_x46_Native_x46_ObsRuntime_x46_obsLineBytes]
  mov qword ptr [rbp-2496], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-2504], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-2496]
  mov rdx, [rbp-2504]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-2512], rdx
  call rt_alloc32
  mov qword ptr [rbp-2520], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-2488]
  mov rdx, [rbp-2520]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-2512]
  mov rdx, [rbp-2520]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-2528], rdx
  lea rax, [rip + .Llit_72]
  mov qword ptr [rbp-2536], rax
  lea rax, [rip + .Llit_107]
  mov qword ptr [rbp-2544], rax
  mov rdi, rax
  call rt_strUnpack
  mov qword ptr [rbp-2552], rax
  mov rdi, rax
  call vuna_Base_x46_Data_x46_List_x46_concatMap_x36_s9180
  mov qword ptr [rbp-2560], rax
  mov rdi, rax
  call rt_strPack
  mov qword ptr [rbp-2568], rax
  mov rdi, [rbp-2536]
  mov rsi, rax
  call rt_str_concat
  mov qword ptr [rbp-2576], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-2584], rax
  mov rdx, rax
  mov qword ptr [rdx], 38
  mov rax, [rbp-2576]
  mov rdx, [rbp-2584]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-2592], rdx
  call rt_alloc16
  mov qword ptr [rbp-2600], rax
  mov rdx, rax
  mov qword ptr [rdx], 5
  mov qword ptr [rbp-2608], rdx
  mov rax, 0
  mov r11, 8
  mov r10, 1
  mov r8, 2
  add r10, r8
  imul r11, r10
  sub rax, r11
  mov qword ptr [rbp-2616], rax
  call rt_alloc32
  mov qword ptr [rbp-2624], rax
  mov rdx, rax
  mov qword ptr [rdx], 2
  mov rax, [rbp-2608]
  mov rdx, [rbp-2624]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-2616]
  mov rdx, [rbp-2624]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-2632], rdx
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-2640], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-2648], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-2640]
  mov rdx, [rbp-2648]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-2656], rdx
  call rt_alloc32
  mov qword ptr [rbp-2664], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-2632]
  mov rdx, [rbp-2664]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-2656]
  mov rdx, [rbp-2664]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-2672], rdx
  call rt_alloc16
  mov qword ptr [rbp-2680], rax
  mov rdx, rax
  mov qword ptr [rdx], 4
  mov qword ptr [rbp-2688], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-2696], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-2688]
  mov rdx, [rbp-2696]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-2704], rdx
  call rt_alloc16
  mov qword ptr [rbp-2712], rax
  mov rdx, rax
  mov qword ptr [rdx], 5
  mov qword ptr [rbp-2720], rdx
  mov rax, 0
  mov r11, 8
  mov r10, 0
  mov r8, 2
  add r10, r8
  imul r11, r10
  sub rax, r11
  mov qword ptr [rbp-2728], rax
  call rt_alloc32
  mov qword ptr [rbp-2736], rax
  mov rdx, rax
  mov qword ptr [rdx], 2
  mov rax, [rbp-2720]
  mov rdx, [rbp-2736]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-2728]
  mov rdx, [rbp-2736]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-2744], rdx
  call rt_alloc32
  mov qword ptr [rbp-2752], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-2704]
  mov rdx, [rbp-2752]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-2744]
  mov rdx, [rbp-2752]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-2760], rdx
  lea rax, [rip + .Llit_72]
  mov qword ptr [rbp-2768], rax
  lea rax, [rip + .Llit_121]
  mov qword ptr [rbp-2776], rax
  mov rdi, rax
  call rt_strUnpack
  mov qword ptr [rbp-2784], rax
  mov rdi, rax
  call vuna_Base_x46_Data_x46_List_x46_concatMap_x36_s9180
  mov qword ptr [rbp-2792], rax
  mov rdi, rax
  call rt_strPack
  mov qword ptr [rbp-2800], rax
  mov rdi, [rbp-2768]
  mov rsi, rax
  call rt_str_concat
  mov qword ptr [rbp-2808], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-2816], rax
  mov rdx, rax
  mov qword ptr [rdx], 38
  mov rax, [rbp-2808]
  mov rdx, [rbp-2816]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-2824], rdx
  call rt_alloc16
  mov qword ptr [rbp-2832], rax
  mov rdx, rax
  mov qword ptr [rdx], 5
  mov qword ptr [rbp-2840], rdx
  mov rax, 0
  mov r11, 8
  mov r10, 1
  mov r8, 2
  add r10, r8
  imul r11, r10
  sub rax, r11
  mov qword ptr [rbp-2848], rax
  call rt_alloc32
  mov qword ptr [rbp-2856], rax
  mov rdx, rax
  mov qword ptr [rdx], 2
  mov rax, [rbp-2840]
  mov rdx, [rbp-2856]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-2848]
  mov rdx, [rbp-2856]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-2864], rdx
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-2872], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-2880], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-2872]
  mov rdx, [rbp-2880]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-2888], rdx
  call rt_alloc32
  mov qword ptr [rbp-2896], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-2864]
  mov rdx, [rbp-2896]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-2888]
  mov rdx, [rbp-2896]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-2904], rdx
  call rt_alloc16
  mov qword ptr [rbp-2912], rax
  mov rdx, rax
  mov qword ptr [rdx], 4
  mov qword ptr [rbp-2920], rdx
  lea rax, [rip + .Llit_40]
  mov qword ptr [rbp-2928], rax
  lea rax, [rip + .Llit_53]
  mov qword ptr [rbp-2936], rax
  mov rdi, rax
  call rt_strUnpack
  mov qword ptr [rbp-2944], rax
  mov rdi, rax
  call vuna_Base_x46_Data_x46_List_x46_concatMap_x36_s9180
  mov qword ptr [rbp-2952], rax
  mov rdi, rax
  call rt_strPack
  mov qword ptr [rbp-2960], rax
  mov rdi, [rbp-2928]
  mov rsi, rax
  call rt_str_concat
  mov qword ptr [rbp-2968], rax
  call rt_alloc32
  mov qword ptr [rbp-2976], rax
  mov rdx, rax
  mov qword ptr [rdx], 18
  mov rax, [rbp-2920]
  mov rdx, [rbp-2976]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-2968]
  mov rdx, [rbp-2976]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-2984], rdx
  call rt_alloc16
  mov qword ptr [rbp-2992], rax
  mov rdx, rax
  mov qword ptr [rdx], 3
  mov qword ptr [rbp-3000], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-3008], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-3000]
  mov rdx, [rbp-3008]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-3016], rdx
  call rt_alloc16
  mov qword ptr [rbp-3024], rax
  mov rdx, rax
  mov qword ptr [rdx], 5
  mov qword ptr [rbp-3032], rdx
  mov rax, 0
  mov r11, 8
  mov r10, 1
  mov r8, 2
  add r10, r8
  imul r11, r10
  sub rax, r11
  mov qword ptr [rbp-3040], rax
  call rt_alloc32
  mov qword ptr [rbp-3048], rax
  mov rdx, rax
  mov qword ptr [rdx], 2
  mov rax, [rbp-3032]
  mov rdx, [rbp-3048]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-3040]
  mov rdx, [rbp-3048]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-3056], rdx
  call rt_alloc32
  mov qword ptr [rbp-3064], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-3016]
  mov rdx, [rbp-3064]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-3056]
  mov rdx, [rbp-3064]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-3072], rdx
  call rt_alloc16
  mov qword ptr [rbp-3080], rax
  mov rdx, rax
  mov qword ptr [rdx], 2
  mov qword ptr [rbp-3088], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-3096], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-3088]
  mov rdx, [rbp-3096]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-3104], rdx
  mov rax, [rip + rt_caf_Vuna_x46_Target_x46_Native_x46_ObsRuntime_x46_obsLineBytes]
  mov qword ptr [rbp-3112], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-3120], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-3112]
  mov rdx, [rbp-3120]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-3128], rdx
  call rt_alloc32
  mov qword ptr [rbp-3136], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-3104]
  mov rdx, [rbp-3136]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-3128]
  mov rdx, [rbp-3136]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-3144], rdx
  lea rax, [rip + .Llit_72]
  mov qword ptr [rbp-3152], rax
  lea rax, [rip + .Llit_107]
  mov qword ptr [rbp-3160], rax
  mov rdi, rax
  call rt_strUnpack
  mov qword ptr [rbp-3168], rax
  mov rdi, rax
  call vuna_Base_x46_Data_x46_List_x46_concatMap_x36_s9180
  mov qword ptr [rbp-3176], rax
  mov rdi, rax
  call rt_strPack
  mov qword ptr [rbp-3184], rax
  mov rdi, [rbp-3152]
  mov rsi, rax
  call rt_str_concat
  mov qword ptr [rbp-3192], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-3200], rax
  mov rdx, rax
  mov qword ptr [rdx], 38
  mov rax, [rbp-3192]
  mov rdx, [rbp-3200]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-3208], rdx
  call rt_alloc16
  mov qword ptr [rbp-3216], rax
  mov rdx, rax
  mov qword ptr [rdx], 4
  mov qword ptr [rbp-3224], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-3232], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-3224]
  mov rdx, [rbp-3232]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-3240], rdx
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-3248], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-3256], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-3248]
  mov rdx, [rbp-3256]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-3264], rdx
  call rt_alloc32
  mov qword ptr [rbp-3272], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-3240]
  mov rdx, [rbp-3272]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-3264]
  mov rdx, [rbp-3272]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-3280], rdx
  lea rax, [rip + .Llit_72]
  mov qword ptr [rbp-3288], rax
  lea rax, [rip + .Llit_71]
  mov qword ptr [rbp-3296], rax
  mov rdi, rax
  call rt_strUnpack
  mov qword ptr [rbp-3304], rax
  mov rdi, rax
  call vuna_Base_x46_Data_x46_List_x46_concatMap_x36_s9180
  mov qword ptr [rbp-3312], rax
  mov rdi, rax
  call rt_strPack
  mov qword ptr [rbp-3320], rax
  mov rdi, [rbp-3288]
  mov rsi, rax
  call rt_str_concat
  mov qword ptr [rbp-3328], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-3336], rax
  mov rdx, rax
  mov qword ptr [rdx], 38
  mov rax, [rbp-3328]
  mov rdx, [rbp-3336]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-3344], rdx
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-3352], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-3360], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-3352]
  mov rdx, [rbp-3360]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-3368], rdx
  mov rax, 0
  mov qword ptr [rbp-3376], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-3384], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-3376]
  mov rdx, [rbp-3384]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-3392], rdx
  call rt_alloc32
  mov qword ptr [rbp-3400], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-3368]
  mov rdx, [rbp-3400]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-3392]
  mov rdx, [rbp-3400]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-3408], rdx
  call rt_alloc16
  mov qword ptr [rbp-3416], rax
  mov rdx, rax
  mov qword ptr [rdx], 55
  mov qword ptr [rbp-3424], rdx
  lea rax, [rip + .Llit_119]
  mov qword ptr [rbp-3432], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-3440], rax
  mov rdx, rax
  mov qword ptr [rdx], 34
  mov rax, [rbp-3432]
  mov rdx, [rbp-3440]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-3448], rdx
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-3456], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-3464], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-3456]
  mov rdx, [rbp-3464]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-3472], rdx
  mov rax, 0
  mov qword ptr [rbp-3480], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-3488], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-3480]
  mov rdx, [rbp-3488]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-3496], rdx
  call rt_alloc32
  mov qword ptr [rbp-3504], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-3472]
  mov rdx, [rbp-3504]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-3496]
  mov rdx, [rbp-3504]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-3512], rdx
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-3520], rax
  call rt_alloc32
  mov qword ptr [rbp-3528], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-3512]
  mov rdx, [rbp-3528]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-3520]
  mov rdx, [rbp-3528]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-3536], rdx
  call rt_alloc32
  mov qword ptr [rbp-3544], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-3448]
  mov rdx, [rbp-3544]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-3536]
  mov rdx, [rbp-3544]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-3552], rdx
  call rt_alloc32
  mov qword ptr [rbp-3560], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-3424]
  mov rdx, [rbp-3560]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-3552]
  mov rdx, [rbp-3560]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-3568], rdx
  call rt_alloc32
  mov qword ptr [rbp-3576], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-3408]
  mov rdx, [rbp-3576]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-3568]
  mov rdx, [rbp-3576]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-3584], rdx
  call rt_alloc32
  mov qword ptr [rbp-3592], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-3344]
  mov rdx, [rbp-3592]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-3584]
  mov rdx, [rbp-3592]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-3600], rdx
  call rt_alloc32
  mov qword ptr [rbp-3608], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-3280]
  mov rdx, [rbp-3608]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-3600]
  mov rdx, [rbp-3608]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-3616], rdx
  call rt_alloc32
  mov qword ptr [rbp-3624], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-3208]
  mov rdx, [rbp-3624]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-3616]
  mov rdx, [rbp-3624]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-3632], rdx
  call rt_alloc32
  mov qword ptr [rbp-3640], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-3144]
  mov rdx, [rbp-3640]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-3632]
  mov rdx, [rbp-3640]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-3648], rdx
  call rt_alloc32
  mov qword ptr [rbp-3656], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-3072]
  mov rdx, [rbp-3656]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-3648]
  mov rdx, [rbp-3656]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-3664], rdx
  call rt_alloc32
  mov qword ptr [rbp-3672], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-2984]
  mov rdx, [rbp-3672]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-3664]
  mov rdx, [rbp-3672]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-3680], rdx
  call rt_alloc32
  mov qword ptr [rbp-3688], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-2904]
  mov rdx, [rbp-3688]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-3680]
  mov rdx, [rbp-3688]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-3696], rdx
  call rt_alloc32
  mov qword ptr [rbp-3704], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-2824]
  mov rdx, [rbp-3704]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-3696]
  mov rdx, [rbp-3704]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-3712], rdx
  call rt_alloc32
  mov qword ptr [rbp-3720], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-2760]
  mov rdx, [rbp-3720]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-3712]
  mov rdx, [rbp-3720]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-3728], rdx
  call rt_alloc32
  mov qword ptr [rbp-3736], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-2672]
  mov rdx, [rbp-3736]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-3728]
  mov rdx, [rbp-3736]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-3744], rdx
  call rt_alloc32
  mov qword ptr [rbp-3752], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-2592]
  mov rdx, [rbp-3752]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-3744]
  mov rdx, [rbp-3752]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-3760], rdx
  call rt_alloc32
  mov qword ptr [rbp-3768], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-2528]
  mov rdx, [rbp-3768]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-3760]
  mov rdx, [rbp-3768]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-3776], rdx
  call rt_alloc32
  mov qword ptr [rbp-3784], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-2456]
  mov rdx, [rbp-3784]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-3776]
  mov rdx, [rbp-3784]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-3792], rdx
  call rt_alloc32
  mov qword ptr [rbp-3800], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-2368]
  mov rdx, [rbp-3800]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-3792]
  mov rdx, [rbp-3800]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-3808], rdx
  call rt_alloc32
  mov qword ptr [rbp-3816], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-2288]
  mov rdx, [rbp-3816]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-3808]
  mov rdx, [rbp-3816]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-3824], rdx
  call rt_alloc32
  mov qword ptr [rbp-3832], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-2208]
  mov rdx, [rbp-3832]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-3824]
  mov rdx, [rbp-3832]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-3840], rdx
  call rt_alloc32
  mov qword ptr [rbp-3848], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-2144]
  mov rdx, [rbp-3848]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-3840]
  mov rdx, [rbp-3848]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-3856], rdx
  call rt_alloc32
  mov qword ptr [rbp-3864], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-2056]
  mov rdx, [rbp-3864]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-3856]
  mov rdx, [rbp-3864]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-3872], rdx
  call rt_alloc32
  mov qword ptr [rbp-3880], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-2016]
  mov rdx, [rbp-3880]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-3872]
  mov rdx, [rbp-3880]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-3888], rdx
  call rt_alloc32
  mov qword ptr [rbp-3896], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1936]
  mov rdx, [rbp-3896]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-3888]
  mov rdx, [rbp-3896]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-3904], rdx
  call rt_alloc32
  mov qword ptr [rbp-3912], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1872]
  mov rdx, [rbp-3912]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-3904]
  mov rdx, [rbp-3912]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-3920], rdx
  call rt_alloc32
  mov qword ptr [rbp-3928], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1800]
  mov rdx, [rbp-3928]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-3920]
  mov rdx, [rbp-3928]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-3936], rdx
  call rt_alloc32
  mov qword ptr [rbp-3944], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1712]
  mov rdx, [rbp-3944]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-3936]
  mov rdx, [rbp-3944]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-3952], rdx
  call rt_alloc32
  mov qword ptr [rbp-3960], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1632]
  mov rdx, [rbp-3960]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-3952]
  mov rdx, [rbp-3960]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-3968], rdx
  call rt_alloc32
  mov qword ptr [rbp-3976], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1552]
  mov rdx, [rbp-3976]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-3968]
  mov rdx, [rbp-3976]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-3984], rdx
  call rt_alloc32
  mov qword ptr [rbp-3992], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1488]
  mov rdx, [rbp-3992]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-3984]
  mov rdx, [rbp-3992]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-4000], rdx
  call rt_alloc32
  mov qword ptr [rbp-4008], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1400]
  mov rdx, [rbp-4008]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-4000]
  mov rdx, [rbp-4008]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-4016], rdx
  call rt_alloc32
  mov qword ptr [rbp-4024], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1328]
  mov rdx, [rbp-4024]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-4016]
  mov rdx, [rbp-4024]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-4032], rdx
  call rt_alloc32
  mov qword ptr [rbp-4040], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1248]
  mov rdx, [rbp-4040]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-4032]
  mov rdx, [rbp-4040]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-4048], rdx
  call rt_alloc32
  mov qword ptr [rbp-4056], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1184]
  mov rdx, [rbp-4056]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-4048]
  mov rdx, [rbp-4056]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-4064], rdx
  call rt_alloc32
  mov qword ptr [rbp-4072], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1112]
  mov rdx, [rbp-4072]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-4064]
  mov rdx, [rbp-4072]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-4080], rdx
  call rt_alloc32
  mov qword ptr [rbp-4088], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1024]
  mov rdx, [rbp-4088]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-4080]
  mov rdx, [rbp-4088]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-4096], rdx
  call rt_alloc32
  mov qword ptr [rbp-4104], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-944]
  mov rdx, [rbp-4104]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-4096]
  mov rdx, [rbp-4104]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-4112], rdx
  call rt_alloc32
  mov qword ptr [rbp-4120], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-864]
  mov rdx, [rbp-4120]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-4112]
  mov rdx, [rbp-4120]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-4128], rdx
  call rt_alloc32
  mov qword ptr [rbp-4136], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-800]
  mov rdx, [rbp-4136]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-4128]
  mov rdx, [rbp-4136]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-4144], rdx
  call rt_alloc32
  mov qword ptr [rbp-4152], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-712]
  mov rdx, [rbp-4152]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-4144]
  mov rdx, [rbp-4152]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-4160], rdx
  call rt_alloc32
  mov qword ptr [rbp-4168], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-640]
  mov rdx, [rbp-4168]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-4160]
  mov rdx, [rbp-4168]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-4176], rdx
  call rt_alloc32
  mov qword ptr [rbp-4184], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-576]
  mov rdx, [rbp-4184]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-4176]
  mov rdx, [rbp-4184]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-4192], rdx
  call rt_alloc32
  mov qword ptr [rbp-4200], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-496]
  mov rdx, [rbp-4200]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-4192]
  mov rdx, [rbp-4200]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-4208], rdx
  call rt_alloc32
  mov qword ptr [rbp-4216], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-432]
  mov rdx, [rbp-4216]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-4208]
  mov rdx, [rbp-4216]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-4224], rdx
  call rt_alloc32
  mov qword ptr [rbp-4232], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-360]
  mov rdx, [rbp-4232]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-4224]
  mov rdx, [rbp-4232]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-4240], rdx
  call rt_alloc32
  mov qword ptr [rbp-4248], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-320]
  mov rdx, [rbp-4248]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-4240]
  mov rdx, [rbp-4248]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-4256], rdx
  call rt_alloc32
  mov qword ptr [rbp-4264], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-240]
  mov rdx, [rbp-4264]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-4256]
  mov rdx, [rbp-4264]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-4272], rdx
  call rt_alloc32
  mov qword ptr [rbp-4280], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-208]
  mov rdx, [rbp-4280]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-4272]
  mov rdx, [rbp-4280]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-4288], rdx
  call rt_alloc32
  mov qword ptr [rbp-4296], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-176]
  mov rdx, [rbp-4296]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-4288]
  mov rdx, [rbp-4296]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-4304], rdx
  call rt_alloc32
  mov qword ptr [rbp-4312], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-112]
  mov rdx, [rbp-4312]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-4304]
  mov rdx, [rbp-4312]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-4320], rax
  mov rdi, [rbp-16]
  mov rsi, [rbp-24]
  mov rdx, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Target_x46_Native_x46_Abi_x46_rtFunc
.globl vuna_Vuna_x46_Target_x46_Native_x46_ObsRuntime_x46_obsNamePutFn
vuna_Vuna_x46_Target_x46_Native_x46_ObsRuntime_x46_obsNamePutFn:
  push rbp
  mov rbp, rsp
  sub rsp, 640
  mov qword ptr [rbp-8], 0
  lea rax, [rip + .Llit_121]
  mov qword ptr [rbp-16], rax
  mov rax, 8
  mov qword ptr [rbp-24], rax
  call rt_alloc16
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov qword ptr [rdx], 5
  mov qword ptr [rbp-40], rdx
  mov rax, 0
  mov r11, 8
  mov r10, 0
  mov r8, 2
  add r10, r8
  imul r11, r10
  sub rax, r11
  mov qword ptr [rbp-48], rax
  call rt_alloc32
  mov qword ptr [rbp-56], rax
  mov rdx, rax
  mov qword ptr [rdx], 2
  mov rax, [rbp-40]
  mov rdx, [rbp-56]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-48]
  mov rdx, [rbp-56]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-64], rdx
  call rt_alloc16
  mov qword ptr [rbp-72], rax
  mov rdx, rax
  mov qword ptr [rdx], 3
  mov qword ptr [rbp-80], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-88], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-80]
  mov rdx, [rbp-88]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-96], rdx
  call rt_alloc32
  mov qword ptr [rbp-104], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-64]
  mov rdx, [rbp-104]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-96]
  mov rdx, [rbp-104]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-112], rdx
  call rt_alloc16
  mov qword ptr [rbp-120], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov qword ptr [rbp-128], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-136], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-128]
  mov rdx, [rbp-136]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-144], rdx
  call rt_alloc16
  mov qword ptr [rbp-152], rax
  mov rdx, rax
  mov qword ptr [rdx], 4
  mov qword ptr [rbp-160], rdx
  mov rax, 0
  mov qword ptr [rbp-168], rax
  call rt_alloc32
  mov qword ptr [rbp-176], rax
  mov rdx, rax
  mov qword ptr [rdx], 2
  mov rax, [rbp-160]
  mov rdx, [rbp-176]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-168]
  mov rdx, [rbp-176]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-184], rdx
  call rt_alloc32
  mov qword ptr [rbp-192], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-144]
  mov rdx, [rbp-192]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-184]
  mov rdx, [rbp-192]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-200], rdx
  call rt_alloc16
  mov qword ptr [rbp-208], rax
  mov rdx, rax
  mov qword ptr [rdx], 4
  mov qword ptr [rbp-216], rdx
  call rt_alloc16
  mov qword ptr [rbp-224], rax
  mov rdx, rax
  mov qword ptr [rdx], 4
  mov qword ptr [rbp-232], rdx
  mov rax, 8
  mov qword ptr [rbp-240], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-248], rax
  mov rdx, rax
  mov qword ptr [rdx], 19
  mov rax, [rbp-216]
  mov rdx, [rbp-248]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-232]
  mov rdx, [rbp-248]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-240]
  mov rdx, [rbp-248]
  mov qword ptr [rdx+24], rax
  mov qword ptr [rbp-256], rdx
  call rt_alloc16
  mov qword ptr [rbp-264], rax
  mov rdx, rax
  mov qword ptr [rdx], 3
  mov qword ptr [rbp-272], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-280], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-272]
  mov rdx, [rbp-280]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-288], rdx
  call rt_alloc16
  mov qword ptr [rbp-296], rax
  mov rdx, rax
  mov qword ptr [rdx], 5
  mov qword ptr [rbp-304], rdx
  mov rax, 0
  mov r11, 8
  mov r10, 0
  mov r8, 2
  add r10, r8
  imul r11, r10
  sub rax, r11
  mov qword ptr [rbp-312], rax
  call rt_alloc32
  mov qword ptr [rbp-320], rax
  mov rdx, rax
  mov qword ptr [rdx], 2
  mov rax, [rbp-304]
  mov rdx, [rbp-320]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-312]
  mov rdx, [rbp-320]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-328], rdx
  call rt_alloc32
  mov qword ptr [rbp-336], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-288]
  mov rdx, [rbp-336]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-328]
  mov rdx, [rbp-336]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-344], rdx
  call rt_alloc16
  mov qword ptr [rbp-352], rax
  mov rdx, rax
  mov qword ptr [rdx], 2
  mov qword ptr [rbp-360], rdx
  mov rax, [rip + rt_caf_Vuna_x46_Target_x46_Native_x46_ObsRuntime_x46_obsLineLabel]
  mov qword ptr [rbp-368], rax
  call rt_alloc32
  mov qword ptr [rbp-376], rax
  mov rdx, rax
  mov qword ptr [rdx], 18
  mov rax, [rbp-360]
  mov rdx, [rbp-376]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-368]
  mov rdx, [rbp-376]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-384], rdx
  lea rax, [rip + .Llit_83]
  mov qword ptr [rbp-392], rax
  call rt_alloc16
  mov qword ptr [rbp-400], rax
  mov rdx, rax
  mov qword ptr [rdx], 2
  mov qword ptr [rbp-408], rdx
  mov rax, [rip + rt_caf_Vuna_x46_Target_x46_Native_x46_ObsRuntime_x46_obsLineBytes]
  mov qword ptr [rbp-416], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-424], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-416]
  mov rdx, [rbp-424]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-432], rdx
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-440], rax
  mov rdx, rax
  mov qword ptr [rdx], 22
  mov rax, [rbp-392]
  mov rdx, [rbp-440]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-408]
  mov rdx, [rbp-440]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-432]
  mov rdx, [rbp-440]
  mov qword ptr [rdx+24], rax
  mov qword ptr [rbp-448], rdx
  lea rax, [rip + .Llit_72]
  mov qword ptr [rbp-456], rax
  lea rax, [rip + .Llit_79]
  mov qword ptr [rbp-464], rax
  mov rdi, rax
  call rt_strUnpack
  mov qword ptr [rbp-472], rax
  mov rdi, rax
  call vuna_Base_x46_Data_x46_List_x46_concatMap_x36_s9180
  mov qword ptr [rbp-480], rax
  mov rdi, rax
  call rt_strPack
  mov qword ptr [rbp-488], rax
  mov rdi, [rbp-456]
  mov rsi, rax
  call rt_str_concat
  mov qword ptr [rbp-496], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-504], rax
  mov rdx, rax
  mov qword ptr [rdx], 38
  mov rax, [rbp-496]
  mov rdx, [rbp-504]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-512], rdx
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-520], rax
  call rt_alloc32
  mov qword ptr [rbp-528], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-512]
  mov rdx, [rbp-528]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-520]
  mov rdx, [rbp-528]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-536], rdx
  call rt_alloc32
  mov qword ptr [rbp-544], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-448]
  mov rdx, [rbp-544]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-536]
  mov rdx, [rbp-544]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-552], rdx
  call rt_alloc32
  mov qword ptr [rbp-560], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-384]
  mov rdx, [rbp-560]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-552]
  mov rdx, [rbp-560]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-568], rdx
  call rt_alloc32
  mov qword ptr [rbp-576], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-344]
  mov rdx, [rbp-576]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-568]
  mov rdx, [rbp-576]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-584], rdx
  call rt_alloc32
  mov qword ptr [rbp-592], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-256]
  mov rdx, [rbp-592]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-584]
  mov rdx, [rbp-592]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-600], rdx
  call rt_alloc32
  mov qword ptr [rbp-608], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-200]
  mov rdx, [rbp-608]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-600]
  mov rdx, [rbp-608]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-616], rdx
  call rt_alloc32
  mov qword ptr [rbp-624], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-112]
  mov rdx, [rbp-624]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-616]
  mov rdx, [rbp-624]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-632], rax
  mov rdi, [rbp-16]
  mov rsi, [rbp-24]
  mov rdx, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Target_x46_Native_x46_Abi_x46_rtFunc
.globl vuna_Vuna_x46_Target_x46_Native_x46_ObsRuntime_x46_obsCounterFn
vuna_Vuna_x46_Target_x46_Native_x46_ObsRuntime_x46_obsCounterFn:
  push rbp
  mov rbp, rsp
  sub rsp, 5280
  mov qword ptr [rbp-8], 0
  lea rax, [rip + .Llit_122]
  mov qword ptr [rbp-16], rax
  mov rax, 24
  mov qword ptr [rbp-24], rax
  call rt_alloc16
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov qword ptr [rdx], 5
  mov qword ptr [rbp-40], rdx
  mov rax, 0
  mov r11, 8
  mov r10, 0
  mov r8, 2
  add r10, r8
  imul r11, r10
  sub rax, r11
  mov qword ptr [rbp-48], rax
  call rt_alloc32
  mov qword ptr [rbp-56], rax
  mov rdx, rax
  mov qword ptr [rdx], 2
  mov rax, [rbp-40]
  mov rdx, [rbp-56]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-48]
  mov rdx, [rbp-56]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-64], rdx
  call rt_alloc16
  mov qword ptr [rbp-72], rax
  mov rdx, rax
  mov qword ptr [rdx], 4
  mov qword ptr [rbp-80], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-88], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-80]
  mov rdx, [rbp-88]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-96], rdx
  call rt_alloc32
  mov qword ptr [rbp-104], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-64]
  mov rdx, [rbp-104]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-96]
  mov rdx, [rbp-104]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-112], rdx
  call rt_alloc16
  mov qword ptr [rbp-120], rax
  mov rdx, rax
  mov qword ptr [rdx], 5
  mov qword ptr [rbp-128], rdx
  mov rax, 0
  mov r11, 8
  mov r10, 2
  mov r8, 2
  add r10, r8
  imul r11, r10
  sub rax, r11
  mov qword ptr [rbp-136], rax
  call rt_alloc32
  mov qword ptr [rbp-144], rax
  mov rdx, rax
  mov qword ptr [rdx], 2
  mov rax, [rbp-128]
  mov rdx, [rbp-144]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-136]
  mov rdx, [rbp-144]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-152], rdx
  call rt_alloc16
  mov qword ptr [rbp-160], rax
  mov rdx, rax
  mov qword ptr [rdx], 3
  mov qword ptr [rbp-168], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-176], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-168]
  mov rdx, [rbp-176]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-184], rdx
  call rt_alloc32
  mov qword ptr [rbp-192], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-152]
  mov rdx, [rbp-192]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-184]
  mov rdx, [rbp-192]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-200], rdx
  lea rax, [rip + .Llit_72]
  mov qword ptr [rbp-208], rax
  lea rax, [rip + .Llit_112]
  mov qword ptr [rbp-216], rax
  mov rdi, rax
  call rt_strUnpack
  mov qword ptr [rbp-224], rax
  mov rdi, rax
  call vuna_Base_x46_Data_x46_List_x46_concatMap_x36_s9180
  mov qword ptr [rbp-232], rax
  mov rdi, rax
  call rt_strPack
  mov qword ptr [rbp-240], rax
  mov rdi, [rbp-208]
  mov rsi, rax
  call rt_str_concat
  mov qword ptr [rbp-248], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-256], rax
  mov rdx, rax
  mov qword ptr [rdx], 38
  mov rax, [rbp-248]
  mov rdx, [rbp-256]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-264], rdx
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-272], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-280], rax
  call rt_alloc32
  mov qword ptr [rbp-288], rax
  mov rdx, rax
  mov qword ptr [rdx], 25
  mov rax, [rbp-272]
  mov rdx, [rbp-288]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-280]
  mov rdx, [rbp-288]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-296], rdx
  lea rax, [rip + .Llit_81]
  mov qword ptr [rbp-304], rax
  lea rax, [rip + .Llit_123]
  mov qword ptr [rbp-312], rax
  call rt_alloc32
  mov qword ptr [rbp-320], rax
  mov rdx, rax
  mov qword ptr [rdx], 37
  mov rax, [rbp-304]
  mov rdx, [rbp-320]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-312]
  mov rdx, [rbp-320]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-328], rdx
  call rt_alloc16
  mov qword ptr [rbp-336], rax
  mov rdx, rax
  mov qword ptr [rdx], 4
  mov qword ptr [rbp-344], rdx
  lea rax, [rip + .Llit_40]
  mov qword ptr [rbp-352], rax
  lea rax, [rip + .Llit_49]
  mov qword ptr [rbp-360], rax
  mov rdi, rax
  call rt_strUnpack
  mov qword ptr [rbp-368], rax
  mov rdi, rax
  call vuna_Base_x46_Data_x46_List_x46_concatMap_x36_s9180
  mov qword ptr [rbp-376], rax
  mov rdi, rax
  call rt_strPack
  mov qword ptr [rbp-384], rax
  mov rdi, [rbp-352]
  mov rsi, rax
  call rt_str_concat
  mov qword ptr [rbp-392], rax
  call rt_alloc32
  mov qword ptr [rbp-400], rax
  mov rdx, rax
  mov qword ptr [rdx], 18
  mov rax, [rbp-344]
  mov rdx, [rbp-400]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-392]
  mov rdx, [rbp-400]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-408], rdx
  call rt_alloc16
  mov qword ptr [rbp-416], rax
  mov rdx, rax
  mov qword ptr [rdx], 3
  mov qword ptr [rbp-424], rdx
  mov rax, [rip + rt_caf_Vuna_x46_Target_x46_Native_x46_ObsRuntime_x46_obsLineLabel]
  mov qword ptr [rbp-432], rax
  call rt_alloc32
  mov qword ptr [rbp-440], rax
  mov rdx, rax
  mov qword ptr [rdx], 18
  mov rax, [rbp-424]
  mov rdx, [rbp-440]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-432]
  mov rdx, [rbp-440]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-448], rdx
  call rt_alloc16
  mov qword ptr [rbp-456], rax
  mov rdx, rax
  mov qword ptr [rdx], 2
  mov qword ptr [rbp-464], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-472], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-464]
  mov rdx, [rbp-472]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-480], rdx
  mov rax, [rip + rt_caf_Vuna_x46_Target_x46_Native_x46_ObsRuntime_x46_obsLineBytes]
  mov qword ptr [rbp-488], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-496], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-488]
  mov rdx, [rbp-496]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-504], rdx
  call rt_alloc32
  mov qword ptr [rbp-512], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-480]
  mov rdx, [rbp-512]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-504]
  mov rdx, [rbp-512]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-520], rdx
  lea rax, [rip + .Llit_72]
  mov qword ptr [rbp-528], rax
  lea rax, [rip + .Llit_107]
  mov qword ptr [rbp-536], rax
  mov rdi, rax
  call rt_strUnpack
  mov qword ptr [rbp-544], rax
  mov rdi, rax
  call vuna_Base_x46_Data_x46_List_x46_concatMap_x36_s9180
  mov qword ptr [rbp-552], rax
  mov rdi, rax
  call rt_strPack
  mov qword ptr [rbp-560], rax
  mov rdi, [rbp-528]
  mov rsi, rax
  call rt_str_concat
  mov qword ptr [rbp-568], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-576], rax
  mov rdx, rax
  mov qword ptr [rdx], 38
  mov rax, [rbp-568]
  mov rdx, [rbp-576]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-584], rdx
  call rt_alloc16
  mov qword ptr [rbp-592], rax
  mov rdx, rax
  mov qword ptr [rdx], 5
  mov qword ptr [rbp-600], rdx
  mov rax, 0
  mov r11, 8
  mov r10, 1
  mov r8, 2
  add r10, r8
  imul r11, r10
  sub rax, r11
  mov qword ptr [rbp-608], rax
  call rt_alloc32
  mov qword ptr [rbp-616], rax
  mov rdx, rax
  mov qword ptr [rdx], 2
  mov rax, [rbp-600]
  mov rdx, [rbp-616]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-608]
  mov rdx, [rbp-616]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-624], rdx
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-632], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-640], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-632]
  mov rdx, [rbp-640]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-648], rdx
  call rt_alloc32
  mov qword ptr [rbp-656], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-624]
  mov rdx, [rbp-656]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-648]
  mov rdx, [rbp-656]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-664], rdx
  lea rax, [rip + .Llit_72]
  mov qword ptr [rbp-672], rax
  lea rax, [rip + .Llit_120]
  mov qword ptr [rbp-680], rax
  mov rdi, rax
  call rt_strUnpack
  mov qword ptr [rbp-688], rax
  mov rdi, rax
  call vuna_Base_x46_Data_x46_List_x46_concatMap_x36_s9180
  mov qword ptr [rbp-696], rax
  mov rdi, rax
  call rt_strPack
  mov qword ptr [rbp-704], rax
  mov rdi, [rbp-672]
  mov rsi, rax
  call rt_str_concat
  mov qword ptr [rbp-712], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-720], rax
  mov rdx, rax
  mov qword ptr [rdx], 38
  mov rax, [rbp-712]
  mov rdx, [rbp-720]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-728], rdx
  call rt_alloc16
  mov qword ptr [rbp-736], rax
  mov rdx, rax
  mov qword ptr [rdx], 4
  mov qword ptr [rbp-744], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-752], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-744]
  mov rdx, [rbp-752]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-760], rdx
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-768], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-776], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-768]
  mov rdx, [rbp-776]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-784], rdx
  call rt_alloc32
  mov qword ptr [rbp-792], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-760]
  mov rdx, [rbp-792]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-784]
  mov rdx, [rbp-792]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-800], rdx
  call rt_alloc16
  mov qword ptr [rbp-808], rax
  mov rdx, rax
  mov qword ptr [rdx], 3
  mov qword ptr [rbp-816], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-824], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-816]
  mov rdx, [rbp-824]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-832], rdx
  call rt_alloc16
  mov qword ptr [rbp-840], rax
  mov rdx, rax
  mov qword ptr [rdx], 5
  mov qword ptr [rbp-848], rdx
  mov rax, 0
  mov r11, 8
  mov r10, 1
  mov r8, 2
  add r10, r8
  imul r11, r10
  sub rax, r11
  mov qword ptr [rbp-856], rax
  call rt_alloc32
  mov qword ptr [rbp-864], rax
  mov rdx, rax
  mov qword ptr [rdx], 2
  mov rax, [rbp-848]
  mov rdx, [rbp-864]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-856]
  mov rdx, [rbp-864]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-872], rdx
  call rt_alloc32
  mov qword ptr [rbp-880], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-832]
  mov rdx, [rbp-880]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-872]
  mov rdx, [rbp-880]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-888], rdx
  lea rax, [rip + .Llit_72]
  mov qword ptr [rbp-896], rax
  lea rax, [rip + .Llit_110]
  mov qword ptr [rbp-904], rax
  mov rdi, rax
  call rt_strUnpack
  mov qword ptr [rbp-912], rax
  mov rdi, rax
  call vuna_Base_x46_Data_x46_List_x46_concatMap_x36_s9180
  mov qword ptr [rbp-920], rax
  mov rdi, rax
  call rt_strPack
  mov qword ptr [rbp-928], rax
  mov rdi, [rbp-896]
  mov rsi, rax
  call rt_str_concat
  mov qword ptr [rbp-936], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-944], rax
  mov rdx, rax
  mov qword ptr [rdx], 38
  mov rax, [rbp-936]
  mov rdx, [rbp-944]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-952], rdx
  call rt_alloc16
  mov qword ptr [rbp-960], rax
  mov rdx, rax
  mov qword ptr [rdx], 5
  mov qword ptr [rbp-968], rdx
  mov rax, 0
  mov r11, 8
  mov r10, 1
  mov r8, 2
  add r10, r8
  imul r11, r10
  sub rax, r11
  mov qword ptr [rbp-976], rax
  call rt_alloc32
  mov qword ptr [rbp-984], rax
  mov rdx, rax
  mov qword ptr [rdx], 2
  mov rax, [rbp-968]
  mov rdx, [rbp-984]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-976]
  mov rdx, [rbp-984]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-992], rdx
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-1000], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1008], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-1000]
  mov rdx, [rbp-1008]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-1016], rdx
  call rt_alloc32
  mov qword ptr [rbp-1024], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-992]
  mov rdx, [rbp-1024]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1016]
  mov rdx, [rbp-1024]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-1032], rdx
  call rt_alloc16
  mov qword ptr [rbp-1040], rax
  mov rdx, rax
  mov qword ptr [rdx], 4
  mov qword ptr [rbp-1048], rdx
  lea rax, [rip + .Llit_40]
  mov qword ptr [rbp-1056], rax
  lea rax, [rip + .Llit_51]
  mov qword ptr [rbp-1064], rax
  mov rdi, rax
  call rt_strUnpack
  mov qword ptr [rbp-1072], rax
  mov rdi, rax
  call vuna_Base_x46_Data_x46_List_x46_concatMap_x36_s9180
  mov qword ptr [rbp-1080], rax
  mov rdi, rax
  call rt_strPack
  mov qword ptr [rbp-1088], rax
  mov rdi, [rbp-1056]
  mov rsi, rax
  call rt_str_concat
  mov qword ptr [rbp-1096], rax
  call rt_alloc32
  mov qword ptr [rbp-1104], rax
  mov rdx, rax
  mov qword ptr [rdx], 18
  mov rax, [rbp-1048]
  mov rdx, [rbp-1104]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1096]
  mov rdx, [rbp-1104]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-1112], rdx
  call rt_alloc16
  mov qword ptr [rbp-1120], rax
  mov rdx, rax
  mov qword ptr [rdx], 3
  mov qword ptr [rbp-1128], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1136], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-1128]
  mov rdx, [rbp-1136]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-1144], rdx
  call rt_alloc16
  mov qword ptr [rbp-1152], rax
  mov rdx, rax
  mov qword ptr [rdx], 5
  mov qword ptr [rbp-1160], rdx
  mov rax, 0
  mov r11, 8
  mov r10, 1
  mov r8, 2
  add r10, r8
  imul r11, r10
  sub rax, r11
  mov qword ptr [rbp-1168], rax
  call rt_alloc32
  mov qword ptr [rbp-1176], rax
  mov rdx, rax
  mov qword ptr [rdx], 2
  mov rax, [rbp-1160]
  mov rdx, [rbp-1176]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1168]
  mov rdx, [rbp-1176]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-1184], rdx
  call rt_alloc32
  mov qword ptr [rbp-1192], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-1144]
  mov rdx, [rbp-1192]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1184]
  mov rdx, [rbp-1192]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-1200], rdx
  call rt_alloc16
  mov qword ptr [rbp-1208], rax
  mov rdx, rax
  mov qword ptr [rdx], 2
  mov qword ptr [rbp-1216], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1224], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-1216]
  mov rdx, [rbp-1224]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-1232], rdx
  mov rax, [rip + rt_caf_Vuna_x46_Target_x46_Native_x46_ObsRuntime_x46_obsLineBytes]
  mov qword ptr [rbp-1240], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1248], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1240]
  mov rdx, [rbp-1248]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-1256], rdx
  call rt_alloc32
  mov qword ptr [rbp-1264], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-1232]
  mov rdx, [rbp-1264]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1256]
  mov rdx, [rbp-1264]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-1272], rdx
  lea rax, [rip + .Llit_72]
  mov qword ptr [rbp-1280], rax
  lea rax, [rip + .Llit_107]
  mov qword ptr [rbp-1288], rax
  mov rdi, rax
  call rt_strUnpack
  mov qword ptr [rbp-1296], rax
  mov rdi, rax
  call vuna_Base_x46_Data_x46_List_x46_concatMap_x36_s9180
  mov qword ptr [rbp-1304], rax
  mov rdi, rax
  call rt_strPack
  mov qword ptr [rbp-1312], rax
  mov rdi, [rbp-1280]
  mov rsi, rax
  call rt_str_concat
  mov qword ptr [rbp-1320], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1328], rax
  mov rdx, rax
  mov qword ptr [rdx], 38
  mov rax, [rbp-1320]
  mov rdx, [rbp-1328]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-1336], rdx
  call rt_alloc16
  mov qword ptr [rbp-1344], rax
  mov rdx, rax
  mov qword ptr [rdx], 5
  mov qword ptr [rbp-1352], rdx
  mov rax, 0
  mov r11, 8
  mov r10, 1
  mov r8, 2
  add r10, r8
  imul r11, r10
  sub rax, r11
  mov qword ptr [rbp-1360], rax
  call rt_alloc32
  mov qword ptr [rbp-1368], rax
  mov rdx, rax
  mov qword ptr [rdx], 2
  mov rax, [rbp-1352]
  mov rdx, [rbp-1368]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1360]
  mov rdx, [rbp-1368]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-1376], rdx
  lea rax, [rip + rt_zero_ctor]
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
  call rt_alloc32
  mov qword ptr [rbp-1408], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-1376]
  mov rdx, [rbp-1408]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1400]
  mov rdx, [rbp-1408]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-1416], rdx
  call rt_alloc16
  mov qword ptr [rbp-1424], rax
  mov rdx, rax
  mov qword ptr [rdx], 4
  mov qword ptr [rbp-1432], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1440], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-1432]
  mov rdx, [rbp-1440]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-1448], rdx
  mov rax, [rip + rt_caf_Vuna_x46_Target_x46_Native_x46_ObsRuntime_x46_obsPidLabel]
  mov qword ptr [rbp-1456], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1464], rax
  mov rdx, rax
  mov qword ptr [rdx], 5
  mov rax, [rbp-1456]
  mov rdx, [rbp-1464]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-1472], rdx
  call rt_alloc32
  mov qword ptr [rbp-1480], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-1448]
  mov rdx, [rbp-1480]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1472]
  mov rdx, [rbp-1480]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-1488], rdx
  call rt_alloc16
  mov qword ptr [rbp-1496], rax
  mov rdx, rax
  mov qword ptr [rdx], 3
  mov qword ptr [rbp-1504], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1512], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-1504]
  mov rdx, [rbp-1512]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-1520], rdx
  call rt_alloc16
  mov qword ptr [rbp-1528], rax
  mov rdx, rax
  mov qword ptr [rdx], 5
  mov qword ptr [rbp-1536], rdx
  mov rax, 0
  mov r11, 8
  mov r10, 1
  mov r8, 2
  add r10, r8
  imul r11, r10
  sub rax, r11
  mov qword ptr [rbp-1544], rax
  call rt_alloc32
  mov qword ptr [rbp-1552], rax
  mov rdx, rax
  mov qword ptr [rdx], 2
  mov rax, [rbp-1536]
  mov rdx, [rbp-1552]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1544]
  mov rdx, [rbp-1552]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-1560], rdx
  call rt_alloc32
  mov qword ptr [rbp-1568], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-1520]
  mov rdx, [rbp-1568]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1560]
  mov rdx, [rbp-1568]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-1576], rdx
  lea rax, [rip + .Llit_72]
  mov qword ptr [rbp-1584], rax
  lea rax, [rip + .Llit_110]
  mov qword ptr [rbp-1592], rax
  mov rdi, rax
  call rt_strUnpack
  mov qword ptr [rbp-1600], rax
  mov rdi, rax
  call vuna_Base_x46_Data_x46_List_x46_concatMap_x36_s9180
  mov qword ptr [rbp-1608], rax
  mov rdi, rax
  call rt_strPack
  mov qword ptr [rbp-1616], rax
  mov rdi, [rbp-1584]
  mov rsi, rax
  call rt_str_concat
  mov qword ptr [rbp-1624], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1632], rax
  mov rdx, rax
  mov qword ptr [rdx], 38
  mov rax, [rbp-1624]
  mov rdx, [rbp-1632]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-1640], rdx
  call rt_alloc16
  mov qword ptr [rbp-1648], rax
  mov rdx, rax
  mov qword ptr [rdx], 5
  mov qword ptr [rbp-1656], rdx
  mov rax, 0
  mov r11, 8
  mov r10, 1
  mov r8, 2
  add r10, r8
  imul r11, r10
  sub rax, r11
  mov qword ptr [rbp-1664], rax
  call rt_alloc32
  mov qword ptr [rbp-1672], rax
  mov rdx, rax
  mov qword ptr [rdx], 2
  mov rax, [rbp-1656]
  mov rdx, [rbp-1672]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1664]
  mov rdx, [rbp-1672]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-1680], rdx
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-1688], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1696], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-1688]
  mov rdx, [rbp-1696]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-1704], rdx
  call rt_alloc32
  mov qword ptr [rbp-1712], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-1680]
  mov rdx, [rbp-1712]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1704]
  mov rdx, [rbp-1712]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-1720], rdx
  call rt_alloc16
  mov qword ptr [rbp-1728], rax
  mov rdx, rax
  mov qword ptr [rdx], 4
  mov qword ptr [rbp-1736], rdx
  lea rax, [rip + .Llit_40]
  mov qword ptr [rbp-1744], rax
  lea rax, [rip + .Llit_45]
  mov qword ptr [rbp-1752], rax
  mov rdi, rax
  call rt_strUnpack
  mov qword ptr [rbp-1760], rax
  mov rdi, rax
  call vuna_Base_x46_Data_x46_List_x46_concatMap_x36_s9180
  mov qword ptr [rbp-1768], rax
  mov rdi, rax
  call rt_strPack
  mov qword ptr [rbp-1776], rax
  mov rdi, [rbp-1744]
  mov rsi, rax
  call rt_str_concat
  mov qword ptr [rbp-1784], rax
  call rt_alloc32
  mov qword ptr [rbp-1792], rax
  mov rdx, rax
  mov qword ptr [rdx], 18
  mov rax, [rbp-1736]
  mov rdx, [rbp-1792]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1784]
  mov rdx, [rbp-1792]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-1800], rdx
  call rt_alloc16
  mov qword ptr [rbp-1808], rax
  mov rdx, rax
  mov qword ptr [rdx], 3
  mov qword ptr [rbp-1816], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1824], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-1816]
  mov rdx, [rbp-1824]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-1832], rdx
  call rt_alloc16
  mov qword ptr [rbp-1840], rax
  mov rdx, rax
  mov qword ptr [rdx], 5
  mov qword ptr [rbp-1848], rdx
  mov rax, 0
  mov r11, 8
  mov r10, 1
  mov r8, 2
  add r10, r8
  imul r11, r10
  sub rax, r11
  mov qword ptr [rbp-1856], rax
  call rt_alloc32
  mov qword ptr [rbp-1864], rax
  mov rdx, rax
  mov qword ptr [rdx], 2
  mov rax, [rbp-1848]
  mov rdx, [rbp-1864]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1856]
  mov rdx, [rbp-1864]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-1872], rdx
  call rt_alloc32
  mov qword ptr [rbp-1880], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-1832]
  mov rdx, [rbp-1880]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1872]
  mov rdx, [rbp-1880]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-1888], rdx
  call rt_alloc16
  mov qword ptr [rbp-1896], rax
  mov rdx, rax
  mov qword ptr [rdx], 2
  mov qword ptr [rbp-1904], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1912], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-1904]
  mov rdx, [rbp-1912]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-1920], rdx
  mov rax, [rip + rt_caf_Vuna_x46_Target_x46_Native_x46_ObsRuntime_x46_obsLineBytes]
  mov qword ptr [rbp-1928], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1936], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1928]
  mov rdx, [rbp-1936]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-1944], rdx
  call rt_alloc32
  mov qword ptr [rbp-1952], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-1920]
  mov rdx, [rbp-1952]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1944]
  mov rdx, [rbp-1952]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-1960], rdx
  lea rax, [rip + .Llit_72]
  mov qword ptr [rbp-1968], rax
  lea rax, [rip + .Llit_107]
  mov qword ptr [rbp-1976], rax
  mov rdi, rax
  call rt_strUnpack
  mov qword ptr [rbp-1984], rax
  mov rdi, rax
  call vuna_Base_x46_Data_x46_List_x46_concatMap_x36_s9180
  mov qword ptr [rbp-1992], rax
  mov rdi, rax
  call rt_strPack
  mov qword ptr [rbp-2000], rax
  mov rdi, [rbp-1968]
  mov rsi, rax
  call rt_str_concat
  mov qword ptr [rbp-2008], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-2016], rax
  mov rdx, rax
  mov qword ptr [rdx], 38
  mov rax, [rbp-2008]
  mov rdx, [rbp-2016]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-2024], rdx
  call rt_alloc16
  mov qword ptr [rbp-2032], rax
  mov rdx, rax
  mov qword ptr [rdx], 5
  mov qword ptr [rbp-2040], rdx
  mov rax, 0
  mov r11, 8
  mov r10, 1
  mov r8, 2
  add r10, r8
  imul r11, r10
  sub rax, r11
  mov qword ptr [rbp-2048], rax
  call rt_alloc32
  mov qword ptr [rbp-2056], rax
  mov rdx, rax
  mov qword ptr [rdx], 2
  mov rax, [rbp-2040]
  mov rdx, [rbp-2056]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-2048]
  mov rdx, [rbp-2056]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-2064], rdx
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-2072], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-2080], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-2072]
  mov rdx, [rbp-2080]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-2088], rdx
  call rt_alloc32
  mov qword ptr [rbp-2096], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-2064]
  mov rdx, [rbp-2096]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-2088]
  mov rdx, [rbp-2096]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-2104], rdx
  call rt_alloc16
  mov qword ptr [rbp-2112], rax
  mov rdx, rax
  mov qword ptr [rdx], 4
  mov qword ptr [rbp-2120], rdx
  mov rax, [rip + rt_caf_Vuna_x46_Target_x46_Native_x46_Abi_x46_nativeTcbIdOff]
  mov qword ptr [rbp-2128], rax
  call rt_alloc32
  mov qword ptr [rbp-2136], rax
  mov rdx, rax
  mov qword ptr [rdx], 12
  mov rax, [rbp-2120]
  mov rdx, [rbp-2136]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-2128]
  mov rdx, [rbp-2136]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-2144], rdx
  call rt_alloc16
  mov qword ptr [rbp-2152], rax
  mov rdx, rax
  mov qword ptr [rdx], 3
  mov qword ptr [rbp-2160], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-2168], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-2160]
  mov rdx, [rbp-2168]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-2176], rdx
  call rt_alloc16
  mov qword ptr [rbp-2184], rax
  mov rdx, rax
  mov qword ptr [rdx], 5
  mov qword ptr [rbp-2192], rdx
  mov rax, 0
  mov r11, 8
  mov r10, 1
  mov r8, 2
  add r10, r8
  imul r11, r10
  sub rax, r11
  mov qword ptr [rbp-2200], rax
  call rt_alloc32
  mov qword ptr [rbp-2208], rax
  mov rdx, rax
  mov qword ptr [rdx], 2
  mov rax, [rbp-2192]
  mov rdx, [rbp-2208]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-2200]
  mov rdx, [rbp-2208]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-2216], rdx
  call rt_alloc32
  mov qword ptr [rbp-2224], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-2176]
  mov rdx, [rbp-2224]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-2216]
  mov rdx, [rbp-2224]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-2232], rdx
  lea rax, [rip + .Llit_72]
  mov qword ptr [rbp-2240], rax
  lea rax, [rip + .Llit_110]
  mov qword ptr [rbp-2248], rax
  mov rdi, rax
  call rt_strUnpack
  mov qword ptr [rbp-2256], rax
  mov rdi, rax
  call vuna_Base_x46_Data_x46_List_x46_concatMap_x36_s9180
  mov qword ptr [rbp-2264], rax
  mov rdi, rax
  call rt_strPack
  mov qword ptr [rbp-2272], rax
  mov rdi, [rbp-2240]
  mov rsi, rax
  call rt_str_concat
  mov qword ptr [rbp-2280], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-2288], rax
  mov rdx, rax
  mov qword ptr [rdx], 38
  mov rax, [rbp-2280]
  mov rdx, [rbp-2288]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-2296], rdx
  call rt_alloc16
  mov qword ptr [rbp-2304], rax
  mov rdx, rax
  mov qword ptr [rdx], 5
  mov qword ptr [rbp-2312], rdx
  mov rax, 0
  mov r11, 8
  mov r10, 1
  mov r8, 2
  add r10, r8
  imul r11, r10
  sub rax, r11
  mov qword ptr [rbp-2320], rax
  call rt_alloc32
  mov qword ptr [rbp-2328], rax
  mov rdx, rax
  mov qword ptr [rdx], 2
  mov rax, [rbp-2312]
  mov rdx, [rbp-2328]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-2320]
  mov rdx, [rbp-2328]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-2336], rdx
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-2344], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-2352], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-2344]
  mov rdx, [rbp-2352]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-2360], rdx
  call rt_alloc32
  mov qword ptr [rbp-2368], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-2336]
  mov rdx, [rbp-2368]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-2360]
  mov rdx, [rbp-2368]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-2376], rdx
  call rt_alloc16
  mov qword ptr [rbp-2384], rax
  mov rdx, rax
  mov qword ptr [rdx], 4
  mov qword ptr [rbp-2392], rdx
  lea rax, [rip + .Llit_40]
  mov qword ptr [rbp-2400], rax
  lea rax, [rip + .Llit_52]
  mov qword ptr [rbp-2408], rax
  mov rdi, rax
  call rt_strUnpack
  mov qword ptr [rbp-2416], rax
  mov rdi, rax
  call vuna_Base_x46_Data_x46_List_x46_concatMap_x36_s9180
  mov qword ptr [rbp-2424], rax
  mov rdi, rax
  call rt_strPack
  mov qword ptr [rbp-2432], rax
  mov rdi, [rbp-2400]
  mov rsi, rax
  call rt_str_concat
  mov qword ptr [rbp-2440], rax
  call rt_alloc32
  mov qword ptr [rbp-2448], rax
  mov rdx, rax
  mov qword ptr [rdx], 18
  mov rax, [rbp-2392]
  mov rdx, [rbp-2448]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-2440]
  mov rdx, [rbp-2448]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-2456], rdx
  call rt_alloc16
  mov qword ptr [rbp-2464], rax
  mov rdx, rax
  mov qword ptr [rdx], 3
  mov qword ptr [rbp-2472], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-2480], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-2472]
  mov rdx, [rbp-2480]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-2488], rdx
  call rt_alloc16
  mov qword ptr [rbp-2496], rax
  mov rdx, rax
  mov qword ptr [rdx], 5
  mov qword ptr [rbp-2504], rdx
  mov rax, 0
  mov r11, 8
  mov r10, 1
  mov r8, 2
  add r10, r8
  imul r11, r10
  sub rax, r11
  mov qword ptr [rbp-2512], rax
  call rt_alloc32
  mov qword ptr [rbp-2520], rax
  mov rdx, rax
  mov qword ptr [rdx], 2
  mov rax, [rbp-2504]
  mov rdx, [rbp-2520]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-2512]
  mov rdx, [rbp-2520]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-2528], rdx
  call rt_alloc32
  mov qword ptr [rbp-2536], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-2488]
  mov rdx, [rbp-2536]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-2528]
  mov rdx, [rbp-2536]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-2544], rdx
  call rt_alloc16
  mov qword ptr [rbp-2552], rax
  mov rdx, rax
  mov qword ptr [rdx], 2
  mov qword ptr [rbp-2560], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-2568], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-2560]
  mov rdx, [rbp-2568]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-2576], rdx
  mov rax, [rip + rt_caf_Vuna_x46_Target_x46_Native_x46_ObsRuntime_x46_obsLineBytes]
  mov qword ptr [rbp-2584], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-2592], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-2584]
  mov rdx, [rbp-2592]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-2600], rdx
  call rt_alloc32
  mov qword ptr [rbp-2608], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-2576]
  mov rdx, [rbp-2608]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-2600]
  mov rdx, [rbp-2608]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-2616], rdx
  lea rax, [rip + .Llit_72]
  mov qword ptr [rbp-2624], rax
  lea rax, [rip + .Llit_107]
  mov qword ptr [rbp-2632], rax
  mov rdi, rax
  call rt_strUnpack
  mov qword ptr [rbp-2640], rax
  mov rdi, rax
  call vuna_Base_x46_Data_x46_List_x46_concatMap_x36_s9180
  mov qword ptr [rbp-2648], rax
  mov rdi, rax
  call rt_strPack
  mov qword ptr [rbp-2656], rax
  mov rdi, [rbp-2624]
  mov rsi, rax
  call rt_str_concat
  mov qword ptr [rbp-2664], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-2672], rax
  mov rdx, rax
  mov qword ptr [rdx], 38
  mov rax, [rbp-2664]
  mov rdx, [rbp-2672]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-2680], rdx
  call rt_alloc16
  mov qword ptr [rbp-2688], rax
  mov rdx, rax
  mov qword ptr [rdx], 5
  mov qword ptr [rbp-2696], rdx
  mov rax, 0
  mov r11, 8
  mov r10, 1
  mov r8, 2
  add r10, r8
  imul r11, r10
  sub rax, r11
  mov qword ptr [rbp-2704], rax
  call rt_alloc32
  mov qword ptr [rbp-2712], rax
  mov rdx, rax
  mov qword ptr [rdx], 2
  mov rax, [rbp-2696]
  mov rdx, [rbp-2712]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-2704]
  mov rdx, [rbp-2712]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-2720], rdx
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-2728], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-2736], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-2728]
  mov rdx, [rbp-2736]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-2744], rdx
  call rt_alloc32
  mov qword ptr [rbp-2752], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-2720]
  mov rdx, [rbp-2752]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-2744]
  mov rdx, [rbp-2752]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-2760], rdx
  call rt_alloc16
  mov qword ptr [rbp-2768], rax
  mov rdx, rax
  mov qword ptr [rdx], 4
  mov qword ptr [rbp-2776], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-2784], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-2776]
  mov rdx, [rbp-2784]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-2792], rdx
  call rt_alloc16
  mov qword ptr [rbp-2800], rax
  mov rdx, rax
  mov qword ptr [rdx], 5
  mov qword ptr [rbp-2808], rdx
  mov rax, 0
  mov r11, 8
  mov r10, 0
  mov r8, 2
  add r10, r8
  imul r11, r10
  sub rax, r11
  mov qword ptr [rbp-2816], rax
  call rt_alloc32
  mov qword ptr [rbp-2824], rax
  mov rdx, rax
  mov qword ptr [rdx], 2
  mov rax, [rbp-2808]
  mov rdx, [rbp-2824]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-2816]
  mov rdx, [rbp-2824]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-2832], rdx
  call rt_alloc32
  mov qword ptr [rbp-2840], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-2792]
  mov rdx, [rbp-2840]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-2832]
  mov rdx, [rbp-2840]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-2848], rdx
  lea rax, [rip + .Llit_72]
  mov qword ptr [rbp-2856], rax
  lea rax, [rip + .Llit_121]
  mov qword ptr [rbp-2864], rax
  mov rdi, rax
  call rt_strUnpack
  mov qword ptr [rbp-2872], rax
  mov rdi, rax
  call vuna_Base_x46_Data_x46_List_x46_concatMap_x36_s9180
  mov qword ptr [rbp-2880], rax
  mov rdi, rax
  call rt_strPack
  mov qword ptr [rbp-2888], rax
  mov rdi, [rbp-2856]
  mov rsi, rax
  call rt_str_concat
  mov qword ptr [rbp-2896], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-2904], rax
  mov rdx, rax
  mov qword ptr [rdx], 38
  mov rax, [rbp-2896]
  mov rdx, [rbp-2904]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-2912], rdx
  call rt_alloc16
  mov qword ptr [rbp-2920], rax
  mov rdx, rax
  mov qword ptr [rdx], 5
  mov qword ptr [rbp-2928], rdx
  mov rax, 0
  mov r11, 8
  mov r10, 1
  mov r8, 2
  add r10, r8
  imul r11, r10
  sub rax, r11
  mov qword ptr [rbp-2936], rax
  call rt_alloc32
  mov qword ptr [rbp-2944], rax
  mov rdx, rax
  mov qword ptr [rdx], 2
  mov rax, [rbp-2928]
  mov rdx, [rbp-2944]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-2936]
  mov rdx, [rbp-2944]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-2952], rdx
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-2960], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-2968], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-2960]
  mov rdx, [rbp-2968]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-2976], rdx
  call rt_alloc32
  mov qword ptr [rbp-2984], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-2952]
  mov rdx, [rbp-2984]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-2976]
  mov rdx, [rbp-2984]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-2992], rdx
  call rt_alloc16
  mov qword ptr [rbp-3000], rax
  mov rdx, rax
  mov qword ptr [rdx], 4
  mov qword ptr [rbp-3008], rdx
  lea rax, [rip + .Llit_40]
  mov qword ptr [rbp-3016], rax
  lea rax, [rip + .Llit_54]
  mov qword ptr [rbp-3024], rax
  mov rdi, rax
  call rt_strUnpack
  mov qword ptr [rbp-3032], rax
  mov rdi, rax
  call vuna_Base_x46_Data_x46_List_x46_concatMap_x36_s9180
  mov qword ptr [rbp-3040], rax
  mov rdi, rax
  call rt_strPack
  mov qword ptr [rbp-3048], rax
  mov rdi, [rbp-3016]
  mov rsi, rax
  call rt_str_concat
  mov qword ptr [rbp-3056], rax
  call rt_alloc32
  mov qword ptr [rbp-3064], rax
  mov rdx, rax
  mov qword ptr [rdx], 18
  mov rax, [rbp-3008]
  mov rdx, [rbp-3064]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-3056]
  mov rdx, [rbp-3064]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-3072], rdx
  call rt_alloc16
  mov qword ptr [rbp-3080], rax
  mov rdx, rax
  mov qword ptr [rdx], 3
  mov qword ptr [rbp-3088], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-3096], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-3088]
  mov rdx, [rbp-3096]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-3104], rdx
  call rt_alloc16
  mov qword ptr [rbp-3112], rax
  mov rdx, rax
  mov qword ptr [rdx], 5
  mov qword ptr [rbp-3120], rdx
  mov rax, 0
  mov r11, 8
  mov r10, 1
  mov r8, 2
  add r10, r8
  imul r11, r10
  sub rax, r11
  mov qword ptr [rbp-3128], rax
  call rt_alloc32
  mov qword ptr [rbp-3136], rax
  mov rdx, rax
  mov qword ptr [rdx], 2
  mov rax, [rbp-3120]
  mov rdx, [rbp-3136]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-3128]
  mov rdx, [rbp-3136]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-3144], rdx
  call rt_alloc32
  mov qword ptr [rbp-3152], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-3104]
  mov rdx, [rbp-3152]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-3144]
  mov rdx, [rbp-3152]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-3160], rdx
  call rt_alloc16
  mov qword ptr [rbp-3168], rax
  mov rdx, rax
  mov qword ptr [rdx], 2
  mov qword ptr [rbp-3176], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-3184], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-3176]
  mov rdx, [rbp-3184]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-3192], rdx
  mov rax, [rip + rt_caf_Vuna_x46_Target_x46_Native_x46_ObsRuntime_x46_obsLineBytes]
  mov qword ptr [rbp-3200], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-3208], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-3200]
  mov rdx, [rbp-3208]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-3216], rdx
  call rt_alloc32
  mov qword ptr [rbp-3224], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-3192]
  mov rdx, [rbp-3224]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-3216]
  mov rdx, [rbp-3224]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-3232], rdx
  lea rax, [rip + .Llit_72]
  mov qword ptr [rbp-3240], rax
  lea rax, [rip + .Llit_107]
  mov qword ptr [rbp-3248], rax
  mov rdi, rax
  call rt_strUnpack
  mov qword ptr [rbp-3256], rax
  mov rdi, rax
  call vuna_Base_x46_Data_x46_List_x46_concatMap_x36_s9180
  mov qword ptr [rbp-3264], rax
  mov rdi, rax
  call rt_strPack
  mov qword ptr [rbp-3272], rax
  mov rdi, [rbp-3240]
  mov rsi, rax
  call rt_str_concat
  mov qword ptr [rbp-3280], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-3288], rax
  mov rdx, rax
  mov qword ptr [rdx], 38
  mov rax, [rbp-3280]
  mov rdx, [rbp-3288]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-3296], rdx
  call rt_alloc16
  mov qword ptr [rbp-3304], rax
  mov rdx, rax
  mov qword ptr [rdx], 5
  mov qword ptr [rbp-3312], rdx
  mov rax, 0
  mov r11, 8
  mov r10, 1
  mov r8, 2
  add r10, r8
  imul r11, r10
  sub rax, r11
  mov qword ptr [rbp-3320], rax
  call rt_alloc32
  mov qword ptr [rbp-3328], rax
  mov rdx, rax
  mov qword ptr [rdx], 2
  mov rax, [rbp-3312]
  mov rdx, [rbp-3328]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-3320]
  mov rdx, [rbp-3328]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-3336], rdx
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-3344], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-3352], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-3344]
  mov rdx, [rbp-3352]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-3360], rdx
  call rt_alloc32
  mov qword ptr [rbp-3368], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-3336]
  mov rdx, [rbp-3368]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-3360]
  mov rdx, [rbp-3368]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-3376], rdx
  call rt_alloc16
  mov qword ptr [rbp-3384], rax
  mov rdx, rax
  mov qword ptr [rdx], 4
  mov qword ptr [rbp-3392], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-3400], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-3392]
  mov rdx, [rbp-3400]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-3408], rdx
  call rt_alloc16
  mov qword ptr [rbp-3416], rax
  mov rdx, rax
  mov qword ptr [rdx], 5
  mov qword ptr [rbp-3424], rdx
  mov rax, 0
  mov r11, 8
  mov r10, 2
  mov r8, 2
  add r10, r8
  imul r11, r10
  sub rax, r11
  mov qword ptr [rbp-3432], rax
  call rt_alloc32
  mov qword ptr [rbp-3440], rax
  mov rdx, rax
  mov qword ptr [rdx], 2
  mov rax, [rbp-3424]
  mov rdx, [rbp-3440]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-3432]
  mov rdx, [rbp-3440]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-3448], rdx
  call rt_alloc32
  mov qword ptr [rbp-3456], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-3408]
  mov rdx, [rbp-3456]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-3448]
  mov rdx, [rbp-3456]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-3464], rdx
  call rt_alloc16
  mov qword ptr [rbp-3472], rax
  mov rdx, rax
  mov qword ptr [rdx], 3
  mov qword ptr [rbp-3480], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-3488], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-3480]
  mov rdx, [rbp-3488]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-3496], rdx
  call rt_alloc16
  mov qword ptr [rbp-3504], rax
  mov rdx, rax
  mov qword ptr [rdx], 5
  mov qword ptr [rbp-3512], rdx
  mov rax, 0
  mov r11, 8
  mov r10, 1
  mov r8, 2
  add r10, r8
  imul r11, r10
  sub rax, r11
  mov qword ptr [rbp-3520], rax
  call rt_alloc32
  mov qword ptr [rbp-3528], rax
  mov rdx, rax
  mov qword ptr [rdx], 2
  mov rax, [rbp-3512]
  mov rdx, [rbp-3528]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-3520]
  mov rdx, [rbp-3528]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-3536], rdx
  call rt_alloc32
  mov qword ptr [rbp-3544], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-3496]
  mov rdx, [rbp-3544]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-3536]
  mov rdx, [rbp-3544]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-3552], rdx
  lea rax, [rip + .Llit_72]
  mov qword ptr [rbp-3560], rax
  lea rax, [rip + .Llit_110]
  mov qword ptr [rbp-3568], rax
  mov rdi, rax
  call rt_strUnpack
  mov qword ptr [rbp-3576], rax
  mov rdi, rax
  call vuna_Base_x46_Data_x46_List_x46_concatMap_x36_s9180
  mov qword ptr [rbp-3584], rax
  mov rdi, rax
  call rt_strPack
  mov qword ptr [rbp-3592], rax
  mov rdi, [rbp-3560]
  mov rsi, rax
  call rt_str_concat
  mov qword ptr [rbp-3600], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-3608], rax
  mov rdx, rax
  mov qword ptr [rdx], 38
  mov rax, [rbp-3600]
  mov rdx, [rbp-3608]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-3616], rdx
  call rt_alloc16
  mov qword ptr [rbp-3624], rax
  mov rdx, rax
  mov qword ptr [rdx], 5
  mov qword ptr [rbp-3632], rdx
  mov rax, 0
  mov r11, 8
  mov r10, 1
  mov r8, 2
  add r10, r8
  imul r11, r10
  sub rax, r11
  mov qword ptr [rbp-3640], rax
  call rt_alloc32
  mov qword ptr [rbp-3648], rax
  mov rdx, rax
  mov qword ptr [rdx], 2
  mov rax, [rbp-3632]
  mov rdx, [rbp-3648]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-3640]
  mov rdx, [rbp-3648]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-3656], rdx
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-3664], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-3672], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-3664]
  mov rdx, [rbp-3672]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-3680], rdx
  call rt_alloc32
  mov qword ptr [rbp-3688], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-3656]
  mov rdx, [rbp-3688]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-3680]
  mov rdx, [rbp-3688]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-3696], rdx
  call rt_alloc16
  mov qword ptr [rbp-3704], rax
  mov rdx, rax
  mov qword ptr [rdx], 4
  mov qword ptr [rbp-3712], rdx
  lea rax, [rip + .Llit_40]
  mov qword ptr [rbp-3720], rax
  lea rax, [rip + .Llit_55]
  mov qword ptr [rbp-3728], rax
  mov rdi, rax
  call rt_strUnpack
  mov qword ptr [rbp-3736], rax
  mov rdi, rax
  call vuna_Base_x46_Data_x46_List_x46_concatMap_x36_s9180
  mov qword ptr [rbp-3744], rax
  mov rdi, rax
  call rt_strPack
  mov qword ptr [rbp-3752], rax
  mov rdi, [rbp-3720]
  mov rsi, rax
  call rt_str_concat
  mov qword ptr [rbp-3760], rax
  call rt_alloc32
  mov qword ptr [rbp-3768], rax
  mov rdx, rax
  mov qword ptr [rdx], 18
  mov rax, [rbp-3712]
  mov rdx, [rbp-3768]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-3760]
  mov rdx, [rbp-3768]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-3776], rdx
  call rt_alloc16
  mov qword ptr [rbp-3784], rax
  mov rdx, rax
  mov qword ptr [rdx], 3
  mov qword ptr [rbp-3792], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-3800], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-3792]
  mov rdx, [rbp-3800]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-3808], rdx
  call rt_alloc16
  mov qword ptr [rbp-3816], rax
  mov rdx, rax
  mov qword ptr [rdx], 5
  mov qword ptr [rbp-3824], rdx
  mov rax, 0
  mov r11, 8
  mov r10, 1
  mov r8, 2
  add r10, r8
  imul r11, r10
  sub rax, r11
  mov qword ptr [rbp-3832], rax
  call rt_alloc32
  mov qword ptr [rbp-3840], rax
  mov rdx, rax
  mov qword ptr [rdx], 2
  mov rax, [rbp-3824]
  mov rdx, [rbp-3840]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-3832]
  mov rdx, [rbp-3840]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-3848], rdx
  call rt_alloc32
  mov qword ptr [rbp-3856], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-3808]
  mov rdx, [rbp-3856]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-3848]
  mov rdx, [rbp-3856]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-3864], rdx
  call rt_alloc16
  mov qword ptr [rbp-3872], rax
  mov rdx, rax
  mov qword ptr [rdx], 2
  mov qword ptr [rbp-3880], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-3888], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-3880]
  mov rdx, [rbp-3888]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-3896], rdx
  mov rax, [rip + rt_caf_Vuna_x46_Target_x46_Native_x46_ObsRuntime_x46_obsLineBytes]
  mov qword ptr [rbp-3904], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-3912], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-3904]
  mov rdx, [rbp-3912]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-3920], rdx
  call rt_alloc32
  mov qword ptr [rbp-3928], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-3896]
  mov rdx, [rbp-3928]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-3920]
  mov rdx, [rbp-3928]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-3936], rdx
  lea rax, [rip + .Llit_72]
  mov qword ptr [rbp-3944], rax
  lea rax, [rip + .Llit_107]
  mov qword ptr [rbp-3952], rax
  mov rdi, rax
  call rt_strUnpack
  mov qword ptr [rbp-3960], rax
  mov rdi, rax
  call vuna_Base_x46_Data_x46_List_x46_concatMap_x36_s9180
  mov qword ptr [rbp-3968], rax
  mov rdi, rax
  call rt_strPack
  mov qword ptr [rbp-3976], rax
  mov rdi, [rbp-3944]
  mov rsi, rax
  call rt_str_concat
  mov qword ptr [rbp-3984], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-3992], rax
  mov rdx, rax
  mov qword ptr [rdx], 38
  mov rax, [rbp-3984]
  mov rdx, [rbp-3992]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-4000], rdx
  call rt_alloc16
  mov qword ptr [rbp-4008], rax
  mov rdx, rax
  mov qword ptr [rdx], 4
  mov qword ptr [rbp-4016], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-4024], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-4016]
  mov rdx, [rbp-4024]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-4032], rdx
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-4040], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-4048], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-4040]
  mov rdx, [rbp-4048]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-4056], rdx
  call rt_alloc32
  mov qword ptr [rbp-4064], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-4032]
  mov rdx, [rbp-4064]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-4056]
  mov rdx, [rbp-4064]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-4072], rdx
  lea rax, [rip + .Llit_72]
  mov qword ptr [rbp-4080], rax
  lea rax, [rip + .Llit_71]
  mov qword ptr [rbp-4088], rax
  mov rdi, rax
  call rt_strUnpack
  mov qword ptr [rbp-4096], rax
  mov rdi, rax
  call vuna_Base_x46_Data_x46_List_x46_concatMap_x36_s9180
  mov qword ptr [rbp-4104], rax
  mov rdi, rax
  call rt_strPack
  mov qword ptr [rbp-4112], rax
  mov rdi, [rbp-4080]
  mov rsi, rax
  call rt_str_concat
  mov qword ptr [rbp-4120], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-4128], rax
  mov rdx, rax
  mov qword ptr [rdx], 38
  mov rax, [rbp-4120]
  mov rdx, [rbp-4128]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-4136], rdx
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-4144], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-4152], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-4144]
  mov rdx, [rbp-4152]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-4160], rdx
  mov rax, 0
  mov qword ptr [rbp-4168], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-4176], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-4168]
  mov rdx, [rbp-4176]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-4184], rdx
  call rt_alloc32
  mov qword ptr [rbp-4192], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-4160]
  mov rdx, [rbp-4192]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-4184]
  mov rdx, [rbp-4192]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-4200], rdx
  call rt_alloc16
  mov qword ptr [rbp-4208], rax
  mov rdx, rax
  mov qword ptr [rdx], 55
  mov qword ptr [rbp-4216], rdx
  lea rax, [rip + .Llit_123]
  mov qword ptr [rbp-4224], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-4232], rax
  mov rdx, rax
  mov qword ptr [rdx], 34
  mov rax, [rbp-4224]
  mov rdx, [rbp-4232]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-4240], rdx
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-4248], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-4256], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-4248]
  mov rdx, [rbp-4256]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-4264], rdx
  mov rax, 0
  mov qword ptr [rbp-4272], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-4280], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-4272]
  mov rdx, [rbp-4280]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-4288], rdx
  call rt_alloc32
  mov qword ptr [rbp-4296], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-4264]
  mov rdx, [rbp-4296]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-4288]
  mov rdx, [rbp-4296]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-4304], rdx
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-4312], rax
  call rt_alloc32
  mov qword ptr [rbp-4320], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-4304]
  mov rdx, [rbp-4320]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-4312]
  mov rdx, [rbp-4320]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-4328], rdx
  call rt_alloc32
  mov qword ptr [rbp-4336], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-4240]
  mov rdx, [rbp-4336]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-4328]
  mov rdx, [rbp-4336]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-4344], rdx
  call rt_alloc32
  mov qword ptr [rbp-4352], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-4216]
  mov rdx, [rbp-4352]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-4344]
  mov rdx, [rbp-4352]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-4360], rdx
  call rt_alloc32
  mov qword ptr [rbp-4368], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-4200]
  mov rdx, [rbp-4368]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-4360]
  mov rdx, [rbp-4368]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-4376], rdx
  call rt_alloc32
  mov qword ptr [rbp-4384], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-4136]
  mov rdx, [rbp-4384]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-4376]
  mov rdx, [rbp-4384]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-4392], rdx
  call rt_alloc32
  mov qword ptr [rbp-4400], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-4072]
  mov rdx, [rbp-4400]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-4392]
  mov rdx, [rbp-4400]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-4408], rdx
  call rt_alloc32
  mov qword ptr [rbp-4416], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-4000]
  mov rdx, [rbp-4416]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-4408]
  mov rdx, [rbp-4416]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-4424], rdx
  call rt_alloc32
  mov qword ptr [rbp-4432], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-3936]
  mov rdx, [rbp-4432]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-4424]
  mov rdx, [rbp-4432]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-4440], rdx
  call rt_alloc32
  mov qword ptr [rbp-4448], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-3864]
  mov rdx, [rbp-4448]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-4440]
  mov rdx, [rbp-4448]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-4456], rdx
  call rt_alloc32
  mov qword ptr [rbp-4464], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-3776]
  mov rdx, [rbp-4464]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-4456]
  mov rdx, [rbp-4464]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-4472], rdx
  call rt_alloc32
  mov qword ptr [rbp-4480], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-3696]
  mov rdx, [rbp-4480]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-4472]
  mov rdx, [rbp-4480]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-4488], rdx
  call rt_alloc32
  mov qword ptr [rbp-4496], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-3616]
  mov rdx, [rbp-4496]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-4488]
  mov rdx, [rbp-4496]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-4504], rdx
  call rt_alloc32
  mov qword ptr [rbp-4512], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-3552]
  mov rdx, [rbp-4512]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-4504]
  mov rdx, [rbp-4512]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-4520], rdx
  call rt_alloc32
  mov qword ptr [rbp-4528], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-3464]
  mov rdx, [rbp-4528]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-4520]
  mov rdx, [rbp-4528]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-4536], rdx
  call rt_alloc32
  mov qword ptr [rbp-4544], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-3376]
  mov rdx, [rbp-4544]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-4536]
  mov rdx, [rbp-4544]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-4552], rdx
  call rt_alloc32
  mov qword ptr [rbp-4560], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-3296]
  mov rdx, [rbp-4560]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-4552]
  mov rdx, [rbp-4560]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-4568], rdx
  call rt_alloc32
  mov qword ptr [rbp-4576], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-3232]
  mov rdx, [rbp-4576]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-4568]
  mov rdx, [rbp-4576]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-4584], rdx
  call rt_alloc32
  mov qword ptr [rbp-4592], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-3160]
  mov rdx, [rbp-4592]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-4584]
  mov rdx, [rbp-4592]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-4600], rdx
  call rt_alloc32
  mov qword ptr [rbp-4608], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-3072]
  mov rdx, [rbp-4608]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-4600]
  mov rdx, [rbp-4608]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-4616], rdx
  call rt_alloc32
  mov qword ptr [rbp-4624], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-2992]
  mov rdx, [rbp-4624]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-4616]
  mov rdx, [rbp-4624]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-4632], rdx
  call rt_alloc32
  mov qword ptr [rbp-4640], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-2912]
  mov rdx, [rbp-4640]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-4632]
  mov rdx, [rbp-4640]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-4648], rdx
  call rt_alloc32
  mov qword ptr [rbp-4656], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-2848]
  mov rdx, [rbp-4656]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-4648]
  mov rdx, [rbp-4656]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-4664], rdx
  call rt_alloc32
  mov qword ptr [rbp-4672], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-2760]
  mov rdx, [rbp-4672]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-4664]
  mov rdx, [rbp-4672]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-4680], rdx
  call rt_alloc32
  mov qword ptr [rbp-4688], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-2680]
  mov rdx, [rbp-4688]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-4680]
  mov rdx, [rbp-4688]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-4696], rdx
  call rt_alloc32
  mov qword ptr [rbp-4704], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-2616]
  mov rdx, [rbp-4704]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-4696]
  mov rdx, [rbp-4704]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-4712], rdx
  call rt_alloc32
  mov qword ptr [rbp-4720], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-2544]
  mov rdx, [rbp-4720]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-4712]
  mov rdx, [rbp-4720]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-4728], rdx
  call rt_alloc32
  mov qword ptr [rbp-4736], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-2456]
  mov rdx, [rbp-4736]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-4728]
  mov rdx, [rbp-4736]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-4744], rdx
  call rt_alloc32
  mov qword ptr [rbp-4752], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-2376]
  mov rdx, [rbp-4752]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-4744]
  mov rdx, [rbp-4752]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-4760], rdx
  call rt_alloc32
  mov qword ptr [rbp-4768], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-2296]
  mov rdx, [rbp-4768]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-4760]
  mov rdx, [rbp-4768]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-4776], rdx
  call rt_alloc32
  mov qword ptr [rbp-4784], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-2232]
  mov rdx, [rbp-4784]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-4776]
  mov rdx, [rbp-4784]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-4792], rdx
  call rt_alloc32
  mov qword ptr [rbp-4800], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-2144]
  mov rdx, [rbp-4800]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-4792]
  mov rdx, [rbp-4800]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-4808], rdx
  call rt_alloc32
  mov qword ptr [rbp-4816], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-2104]
  mov rdx, [rbp-4816]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-4808]
  mov rdx, [rbp-4816]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-4824], rdx
  call rt_alloc32
  mov qword ptr [rbp-4832], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-2024]
  mov rdx, [rbp-4832]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-4824]
  mov rdx, [rbp-4832]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-4840], rdx
  call rt_alloc32
  mov qword ptr [rbp-4848], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1960]
  mov rdx, [rbp-4848]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-4840]
  mov rdx, [rbp-4848]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-4856], rdx
  call rt_alloc32
  mov qword ptr [rbp-4864], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1888]
  mov rdx, [rbp-4864]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-4856]
  mov rdx, [rbp-4864]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-4872], rdx
  call rt_alloc32
  mov qword ptr [rbp-4880], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1800]
  mov rdx, [rbp-4880]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-4872]
  mov rdx, [rbp-4880]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-4888], rdx
  call rt_alloc32
  mov qword ptr [rbp-4896], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1720]
  mov rdx, [rbp-4896]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-4888]
  mov rdx, [rbp-4896]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-4904], rdx
  call rt_alloc32
  mov qword ptr [rbp-4912], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1640]
  mov rdx, [rbp-4912]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-4904]
  mov rdx, [rbp-4912]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-4920], rdx
  call rt_alloc32
  mov qword ptr [rbp-4928], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1576]
  mov rdx, [rbp-4928]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-4920]
  mov rdx, [rbp-4928]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-4936], rdx
  call rt_alloc32
  mov qword ptr [rbp-4944], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1488]
  mov rdx, [rbp-4944]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-4936]
  mov rdx, [rbp-4944]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-4952], rdx
  call rt_alloc32
  mov qword ptr [rbp-4960], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1416]
  mov rdx, [rbp-4960]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-4952]
  mov rdx, [rbp-4960]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-4968], rdx
  call rt_alloc32
  mov qword ptr [rbp-4976], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1336]
  mov rdx, [rbp-4976]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-4968]
  mov rdx, [rbp-4976]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-4984], rdx
  call rt_alloc32
  mov qword ptr [rbp-4992], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1272]
  mov rdx, [rbp-4992]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-4984]
  mov rdx, [rbp-4992]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-5000], rdx
  call rt_alloc32
  mov qword ptr [rbp-5008], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1200]
  mov rdx, [rbp-5008]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-5000]
  mov rdx, [rbp-5008]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-5016], rdx
  call rt_alloc32
  mov qword ptr [rbp-5024], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1112]
  mov rdx, [rbp-5024]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-5016]
  mov rdx, [rbp-5024]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-5032], rdx
  call rt_alloc32
  mov qword ptr [rbp-5040], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1032]
  mov rdx, [rbp-5040]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-5032]
  mov rdx, [rbp-5040]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-5048], rdx
  call rt_alloc32
  mov qword ptr [rbp-5056], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-952]
  mov rdx, [rbp-5056]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-5048]
  mov rdx, [rbp-5056]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-5064], rdx
  call rt_alloc32
  mov qword ptr [rbp-5072], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-888]
  mov rdx, [rbp-5072]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-5064]
  mov rdx, [rbp-5072]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-5080], rdx
  call rt_alloc32
  mov qword ptr [rbp-5088], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-800]
  mov rdx, [rbp-5088]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-5080]
  mov rdx, [rbp-5088]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-5096], rdx
  call rt_alloc32
  mov qword ptr [rbp-5104], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-728]
  mov rdx, [rbp-5104]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-5096]
  mov rdx, [rbp-5104]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-5112], rdx
  call rt_alloc32
  mov qword ptr [rbp-5120], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-664]
  mov rdx, [rbp-5120]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-5112]
  mov rdx, [rbp-5120]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-5128], rdx
  call rt_alloc32
  mov qword ptr [rbp-5136], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-584]
  mov rdx, [rbp-5136]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-5128]
  mov rdx, [rbp-5136]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-5144], rdx
  call rt_alloc32
  mov qword ptr [rbp-5152], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-520]
  mov rdx, [rbp-5152]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-5144]
  mov rdx, [rbp-5152]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-5160], rdx
  call rt_alloc32
  mov qword ptr [rbp-5168], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-448]
  mov rdx, [rbp-5168]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-5160]
  mov rdx, [rbp-5168]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-5176], rdx
  call rt_alloc32
  mov qword ptr [rbp-5184], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-408]
  mov rdx, [rbp-5184]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-5176]
  mov rdx, [rbp-5184]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-5192], rdx
  call rt_alloc32
  mov qword ptr [rbp-5200], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-328]
  mov rdx, [rbp-5200]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-5192]
  mov rdx, [rbp-5200]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-5208], rdx
  call rt_alloc32
  mov qword ptr [rbp-5216], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-296]
  mov rdx, [rbp-5216]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-5208]
  mov rdx, [rbp-5216]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-5224], rdx
  call rt_alloc32
  mov qword ptr [rbp-5232], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-264]
  mov rdx, [rbp-5232]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-5224]
  mov rdx, [rbp-5232]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-5240], rdx
  call rt_alloc32
  mov qword ptr [rbp-5248], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-200]
  mov rdx, [rbp-5248]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-5240]
  mov rdx, [rbp-5248]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-5256], rdx
  call rt_alloc32
  mov qword ptr [rbp-5264], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-112]
  mov rdx, [rbp-5264]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-5256]
  mov rdx, [rbp-5264]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-5272], rax
  mov rdi, [rbp-16]
  mov rsi, [rbp-24]
  mov rdx, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Target_x46_Native_x46_Abi_x46_rtFunc
.globl vuna_Vuna_x46_Target_x46_Native_x46_ObsRuntime_x46_obsSpanBeginFn
vuna_Vuna_x46_Target_x46_Native_x46_ObsRuntime_x46_obsSpanBeginFn:
  push rbp
  mov rbp, rsp
  sub rsp, 2384
  mov qword ptr [rbp-8], 0
  lea rax, [rip + .Llit_124]
  mov qword ptr [rbp-16], rax
  mov rax, 24
  mov qword ptr [rbp-24], rax
  call rt_alloc16
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov qword ptr [rdx], 5
  mov qword ptr [rbp-40], rdx
  mov rax, 0
  mov r11, 8
  mov r10, 0
  mov r8, 2
  add r10, r8
  imul r11, r10
  sub rax, r11
  mov qword ptr [rbp-48], rax
  call rt_alloc32
  mov qword ptr [rbp-56], rax
  mov rdx, rax
  mov qword ptr [rdx], 2
  mov rax, [rbp-40]
  mov rdx, [rbp-56]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-48]
  mov rdx, [rbp-56]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-64], rdx
  call rt_alloc16
  mov qword ptr [rbp-72], rax
  mov rdx, rax
  mov qword ptr [rdx], 4
  mov qword ptr [rbp-80], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-88], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-80]
  mov rdx, [rbp-88]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-96], rdx
  call rt_alloc32
  mov qword ptr [rbp-104], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-64]
  mov rdx, [rbp-104]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-96]
  mov rdx, [rbp-104]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-112], rdx
  call rt_alloc16
  mov qword ptr [rbp-120], rax
  mov rdx, rax
  mov qword ptr [rdx], 5
  mov qword ptr [rbp-128], rdx
  mov rax, 0
  mov r11, 8
  mov r10, 1
  mov r8, 2
  add r10, r8
  imul r11, r10
  sub rax, r11
  mov qword ptr [rbp-136], rax
  call rt_alloc32
  mov qword ptr [rbp-144], rax
  mov rdx, rax
  mov qword ptr [rdx], 2
  mov rax, [rbp-128]
  mov rdx, [rbp-144]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-136]
  mov rdx, [rbp-144]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-152], rdx
  call rt_alloc16
  mov qword ptr [rbp-160], rax
  mov rdx, rax
  mov qword ptr [rdx], 3
  mov qword ptr [rbp-168], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-176], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-168]
  mov rdx, [rbp-176]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-184], rdx
  call rt_alloc32
  mov qword ptr [rbp-192], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-152]
  mov rdx, [rbp-192]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-184]
  mov rdx, [rbp-192]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-200], rdx
  lea rax, [rip + .Llit_72]
  mov qword ptr [rbp-208], rax
  lea rax, [rip + .Llit_112]
  mov qword ptr [rbp-216], rax
  mov rdi, rax
  call rt_strUnpack
  mov qword ptr [rbp-224], rax
  mov rdi, rax
  call vuna_Base_x46_Data_x46_List_x46_concatMap_x36_s9180
  mov qword ptr [rbp-232], rax
  mov rdi, rax
  call rt_strPack
  mov qword ptr [rbp-240], rax
  mov rdi, [rbp-208]
  mov rsi, rax
  call rt_str_concat
  mov qword ptr [rbp-248], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-256], rax
  mov rdx, rax
  mov qword ptr [rdx], 38
  mov rax, [rbp-248]
  mov rdx, [rbp-256]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-264], rdx
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-272], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-280], rax
  call rt_alloc32
  mov qword ptr [rbp-288], rax
  mov rdx, rax
  mov qword ptr [rdx], 25
  mov rax, [rbp-272]
  mov rdx, [rbp-288]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-280]
  mov rdx, [rbp-288]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-296], rdx
  lea rax, [rip + .Llit_81]
  mov qword ptr [rbp-304], rax
  lea rax, [rip + .Llit_125]
  mov qword ptr [rbp-312], rax
  call rt_alloc32
  mov qword ptr [rbp-320], rax
  mov rdx, rax
  mov qword ptr [rdx], 37
  mov rax, [rbp-304]
  mov rdx, [rbp-320]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-312]
  mov rdx, [rbp-320]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-328], rdx
  lea rax, [rip + .Llit_72]
  mov qword ptr [rbp-336], rax
  lea rax, [rip + .Llit_120]
  mov qword ptr [rbp-344], rax
  mov rdi, rax
  call rt_strUnpack
  mov qword ptr [rbp-352], rax
  mov rdi, rax
  call vuna_Base_x46_Data_x46_List_x46_concatMap_x36_s9180
  mov qword ptr [rbp-360], rax
  mov rdi, rax
  call rt_strPack
  mov qword ptr [rbp-368], rax
  mov rdi, [rbp-336]
  mov rsi, rax
  call rt_str_concat
  mov qword ptr [rbp-376], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-384], rax
  mov rdx, rax
  mov qword ptr [rdx], 38
  mov rax, [rbp-376]
  mov rdx, [rbp-384]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-392], rdx
  call rt_alloc16
  mov qword ptr [rbp-400], rax
  mov rdx, rax
  mov qword ptr [rdx], 5
  mov qword ptr [rbp-408], rdx
  mov rax, 0
  mov r11, 8
  mov r10, 2
  mov r8, 2
  add r10, r8
  imul r11, r10
  sub rax, r11
  mov qword ptr [rbp-416], rax
  call rt_alloc32
  mov qword ptr [rbp-424], rax
  mov rdx, rax
  mov qword ptr [rdx], 2
  mov rax, [rbp-408]
  mov rdx, [rbp-424]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-416]
  mov rdx, [rbp-424]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-432], rdx
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-440], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-448], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-440]
  mov rdx, [rbp-448]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-456], rdx
  call rt_alloc32
  mov qword ptr [rbp-464], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-432]
  mov rdx, [rbp-464]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-456]
  mov rdx, [rbp-464]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-472], rdx
  call rt_alloc16
  mov qword ptr [rbp-480], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov qword ptr [rbp-488], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-496], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-488]
  mov rdx, [rbp-496]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-504], rdx
  mov rax, [rip + rt_caf_Vuna_x46_Target_x46_Native_x46_ObsRuntime_x46_obsSeqLabel]
  mov qword ptr [rbp-512], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-520], rax
  mov rdx, rax
  mov qword ptr [rdx], 5
  mov rax, [rbp-512]
  mov rdx, [rbp-520]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-528], rdx
  call rt_alloc32
  mov qword ptr [rbp-536], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-504]
  mov rdx, [rbp-536]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-528]
  mov rdx, [rbp-536]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-544], rdx
  lea rax, [rip + .Llit_83]
  mov qword ptr [rbp-552], rax
  call rt_alloc16
  mov qword ptr [rbp-560], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov qword ptr [rbp-568], rdx
  mov rax, 1
  mov qword ptr [rbp-576], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-584], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-576]
  mov rdx, [rbp-584]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-592], rdx
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-600], rax
  mov rdx, rax
  mov qword ptr [rdx], 22
  mov rax, [rbp-552]
  mov rdx, [rbp-600]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-568]
  mov rdx, [rbp-600]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-592]
  mov rdx, [rbp-600]
  mov qword ptr [rdx+24], rax
  mov qword ptr [rbp-608], rdx
  mov rax, [rip + rt_caf_Vuna_x46_Target_x46_Native_x46_ObsRuntime_x46_obsSeqLabel]
  mov qword ptr [rbp-616], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-624], rax
  mov rdx, rax
  mov qword ptr [rdx], 5
  mov rax, [rbp-616]
  mov rdx, [rbp-624]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-632], rdx
  call rt_alloc16
  mov qword ptr [rbp-640], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov qword ptr [rbp-648], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-656], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-648]
  mov rdx, [rbp-656]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-664], rdx
  call rt_alloc32
  mov qword ptr [rbp-672], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-632]
  mov rdx, [rbp-672]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-664]
  mov rdx, [rbp-672]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-680], rdx
  call rt_alloc16
  mov qword ptr [rbp-688], rax
  mov rdx, rax
  mov qword ptr [rdx], 7
  mov qword ptr [rbp-696], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-704], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-696]
  mov rdx, [rbp-704]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-712], rdx
  call rt_alloc16
  mov qword ptr [rbp-720], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov qword ptr [rbp-728], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-736], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-728]
  mov rdx, [rbp-736]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-744], rdx
  call rt_alloc32
  mov qword ptr [rbp-752], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-712]
  mov rdx, [rbp-752]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-744]
  mov rdx, [rbp-752]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-760], rdx
  lea rax, [rip + .Llit_95]
  mov qword ptr [rbp-768], rax
  call rt_alloc16
  mov qword ptr [rbp-776], rax
  mov rdx, rax
  mov qword ptr [rdx], 7
  mov qword ptr [rbp-784], rdx
  mov rax, 255
  mov qword ptr [rbp-792], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-800], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-792]
  mov rdx, [rbp-800]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-808], rdx
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-816], rax
  mov rdx, rax
  mov qword ptr [rdx], 22
  mov rax, [rbp-768]
  mov rdx, [rbp-816]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-784]
  mov rdx, [rbp-816]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-808]
  mov rdx, [rbp-816]
  mov qword ptr [rdx+24], rax
  mov qword ptr [rbp-824], rdx
  lea rax, [rip + .Llit_126]
  mov qword ptr [rbp-832], rax
  call rt_alloc16
  mov qword ptr [rbp-840], rax
  mov rdx, rax
  mov qword ptr [rdx], 7
  mov qword ptr [rbp-848], rdx
  mov rax, 5
  mov qword ptr [rbp-856], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-864], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-856]
  mov rdx, [rbp-864]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-872], rdx
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-880], rax
  mov rdx, rax
  mov qword ptr [rdx], 22
  mov rax, [rbp-832]
  mov rdx, [rbp-880]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-848]
  mov rdx, [rbp-880]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-872]
  mov rdx, [rbp-880]
  mov qword ptr [rdx+24], rax
  mov qword ptr [rbp-888], rdx
  call rt_alloc16
  mov qword ptr [rbp-896], rax
  mov rdx, rax
  mov qword ptr [rdx], 8
  mov qword ptr [rbp-904], rdx
  mov rax, [rip + rt_caf_Vuna_x46_Target_x46_Native_x46_ObsRuntime_x46_obsSpansLabel]
  mov qword ptr [rbp-912], rax
  call rt_alloc32
  mov qword ptr [rbp-920], rax
  mov rdx, rax
  mov qword ptr [rdx], 18
  mov rax, [rbp-904]
  mov rdx, [rbp-920]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-912]
  mov rdx, [rbp-920]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-928], rdx
  lea rax, [rip + .Llit_83]
  mov qword ptr [rbp-936], rax
  call rt_alloc16
  mov qword ptr [rbp-944], rax
  mov rdx, rax
  mov qword ptr [rdx], 8
  mov qword ptr [rbp-952], rdx
  call rt_alloc16
  mov qword ptr [rbp-960], rax
  mov rdx, rax
  mov qword ptr [rdx], 7
  mov qword ptr [rbp-968], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-976], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-968]
  mov rdx, [rbp-976]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-984], rdx
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-992], rax
  mov rdx, rax
  mov qword ptr [rdx], 22
  mov rax, [rbp-936]
  mov rdx, [rbp-992]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-952]
  mov rdx, [rbp-992]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-984]
  mov rdx, [rbp-992]
  mov qword ptr [rdx+24], rax
  mov qword ptr [rbp-1000], rdx
  call rt_alloc16
  mov qword ptr [rbp-1008], rax
  mov rdx, rax
  mov qword ptr [rdx], 9
  mov qword ptr [rbp-1016], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1024], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-1016]
  mov rdx, [rbp-1024]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-1032], rdx
  call rt_alloc16
  mov qword ptr [rbp-1040], rax
  mov rdx, rax
  mov qword ptr [rdx], 5
  mov qword ptr [rbp-1048], rdx
  mov rax, 0
  mov r11, 8
  mov r10, 2
  mov r8, 2
  add r10, r8
  imul r11, r10
  sub rax, r11
  mov qword ptr [rbp-1056], rax
  call rt_alloc32
  mov qword ptr [rbp-1064], rax
  mov rdx, rax
  mov qword ptr [rdx], 2
  mov rax, [rbp-1048]
  mov rdx, [rbp-1064]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1056]
  mov rdx, [rbp-1064]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-1072], rdx
  call rt_alloc32
  mov qword ptr [rbp-1080], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-1032]
  mov rdx, [rbp-1080]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1072]
  mov rdx, [rbp-1080]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-1088], rdx
  call rt_alloc16
  mov qword ptr [rbp-1096], rax
  mov rdx, rax
  mov qword ptr [rdx], 8
  mov qword ptr [rbp-1104], rdx
  mov rax, 0
  mov qword ptr [rbp-1112], rax
  call rt_alloc32
  mov qword ptr [rbp-1120], rax
  mov rdx, rax
  mov qword ptr [rdx], 2
  mov rax, [rbp-1104]
  mov rdx, [rbp-1120]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1112]
  mov rdx, [rbp-1120]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-1128], rdx
  call rt_alloc16
  mov qword ptr [rbp-1136], rax
  mov rdx, rax
  mov qword ptr [rdx], 9
  mov qword ptr [rbp-1144], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1152], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-1144]
  mov rdx, [rbp-1152]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-1160], rdx
  call rt_alloc32
  mov qword ptr [rbp-1168], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-1128]
  mov rdx, [rbp-1168]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1160]
  mov rdx, [rbp-1168]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-1176], rdx
  call rt_alloc16
  mov qword ptr [rbp-1184], rax
  mov rdx, rax
  mov qword ptr [rdx], 9
  mov qword ptr [rbp-1192], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1200], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-1192]
  mov rdx, [rbp-1200]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-1208], rdx
  call rt_alloc16
  mov qword ptr [rbp-1216], rax
  mov rdx, rax
  mov qword ptr [rdx], 5
  mov qword ptr [rbp-1224], rdx
  mov rax, 0
  mov r11, 8
  mov r10, 0
  mov r8, 2
  add r10, r8
  imul r11, r10
  sub rax, r11
  mov qword ptr [rbp-1232], rax
  call rt_alloc32
  mov qword ptr [rbp-1240], rax
  mov rdx, rax
  mov qword ptr [rdx], 2
  mov rax, [rbp-1224]
  mov rdx, [rbp-1240]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1232]
  mov rdx, [rbp-1240]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-1248], rdx
  call rt_alloc32
  mov qword ptr [rbp-1256], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-1208]
  mov rdx, [rbp-1256]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1248]
  mov rdx, [rbp-1256]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-1264], rdx
  call rt_alloc16
  mov qword ptr [rbp-1272], rax
  mov rdx, rax
  mov qword ptr [rdx], 8
  mov qword ptr [rbp-1280], rdx
  mov rax, 8
  mov qword ptr [rbp-1288], rax
  call rt_alloc32
  mov qword ptr [rbp-1296], rax
  mov rdx, rax
  mov qword ptr [rdx], 2
  mov rax, [rbp-1280]
  mov rdx, [rbp-1296]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1288]
  mov rdx, [rbp-1296]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-1304], rdx
  call rt_alloc16
  mov qword ptr [rbp-1312], rax
  mov rdx, rax
  mov qword ptr [rdx], 9
  mov qword ptr [rbp-1320], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1328], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-1320]
  mov rdx, [rbp-1328]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-1336], rdx
  call rt_alloc32
  mov qword ptr [rbp-1344], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-1304]
  mov rdx, [rbp-1344]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1336]
  mov rdx, [rbp-1344]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-1352], rdx
  call rt_alloc16
  mov qword ptr [rbp-1360], rax
  mov rdx, rax
  mov qword ptr [rdx], 9
  mov qword ptr [rbp-1368], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1376], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-1368]
  mov rdx, [rbp-1376]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-1384], rdx
  call rt_alloc16
  mov qword ptr [rbp-1392], rax
  mov rdx, rax
  mov qword ptr [rdx], 5
  mov qword ptr [rbp-1400], rdx
  mov rax, 0
  mov r11, 8
  mov r10, 1
  mov r8, 2
  add r10, r8
  imul r11, r10
  sub rax, r11
  mov qword ptr [rbp-1408], rax
  call rt_alloc32
  mov qword ptr [rbp-1416], rax
  mov rdx, rax
  mov qword ptr [rdx], 2
  mov rax, [rbp-1400]
  mov rdx, [rbp-1416]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1408]
  mov rdx, [rbp-1416]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-1424], rdx
  call rt_alloc32
  mov qword ptr [rbp-1432], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-1384]
  mov rdx, [rbp-1432]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1424]
  mov rdx, [rbp-1432]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-1440], rdx
  call rt_alloc16
  mov qword ptr [rbp-1448], rax
  mov rdx, rax
  mov qword ptr [rdx], 8
  mov qword ptr [rbp-1456], rdx
  mov rax, 16
  mov qword ptr [rbp-1464], rax
  call rt_alloc32
  mov qword ptr [rbp-1472], rax
  mov rdx, rax
  mov qword ptr [rdx], 2
  mov rax, [rbp-1456]
  mov rdx, [rbp-1472]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1464]
  mov rdx, [rbp-1472]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-1480], rdx
  call rt_alloc16
  mov qword ptr [rbp-1488], rax
  mov rdx, rax
  mov qword ptr [rdx], 9
  mov qword ptr [rbp-1496], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1504], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-1496]
  mov rdx, [rbp-1504]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-1512], rdx
  call rt_alloc32
  mov qword ptr [rbp-1520], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-1480]
  mov rdx, [rbp-1520]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1512]
  mov rdx, [rbp-1520]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-1528], rdx
  call rt_alloc16
  mov qword ptr [rbp-1536], rax
  mov rdx, rax
  mov qword ptr [rdx], 9
  mov qword ptr [rbp-1544], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1552], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-1544]
  mov rdx, [rbp-1552]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-1560], rdx
  mov rax, 0
  mov qword ptr [rbp-1568], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1576], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1568]
  mov rdx, [rbp-1576]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-1584], rdx
  call rt_alloc32
  mov qword ptr [rbp-1592], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-1560]
  mov rdx, [rbp-1592]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1584]
  mov rdx, [rbp-1592]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-1600], rdx
  call rt_alloc16
  mov qword ptr [rbp-1608], rax
  mov rdx, rax
  mov qword ptr [rdx], 8
  mov qword ptr [rbp-1616], rdx
  mov rax, 24
  mov qword ptr [rbp-1624], rax
  call rt_alloc32
  mov qword ptr [rbp-1632], rax
  mov rdx, rax
  mov qword ptr [rdx], 2
  mov rax, [rbp-1616]
  mov rdx, [rbp-1632]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1624]
  mov rdx, [rbp-1632]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-1640], rdx
  call rt_alloc16
  mov qword ptr [rbp-1648], rax
  mov rdx, rax
  mov qword ptr [rdx], 9
  mov qword ptr [rbp-1656], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1664], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-1656]
  mov rdx, [rbp-1664]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-1672], rdx
  call rt_alloc32
  mov qword ptr [rbp-1680], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-1640]
  mov rdx, [rbp-1680]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1672]
  mov rdx, [rbp-1680]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-1688], rdx
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-1696], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1704], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-1696]
  mov rdx, [rbp-1704]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-1712], rdx
  call rt_alloc16
  mov qword ptr [rbp-1720], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov qword ptr [rbp-1728], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1736], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-1728]
  mov rdx, [rbp-1736]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-1744], rdx
  call rt_alloc32
  mov qword ptr [rbp-1752], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-1712]
  mov rdx, [rbp-1752]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1744]
  mov rdx, [rbp-1752]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-1760], rdx
  lea rax, [rip + .Llit_83]
  mov qword ptr [rbp-1768], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-1776], rax
  mov rax, 1
  mov qword ptr [rbp-1784], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1792], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1784]
  mov rdx, [rbp-1792]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-1800], rdx
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-1808], rax
  mov rdx, rax
  mov qword ptr [rdx], 22
  mov rax, [rbp-1768]
  mov rdx, [rbp-1808]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1776]
  mov rdx, [rbp-1808]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-1800]
  mov rdx, [rbp-1808]
  mov qword ptr [rdx+24], rax
  mov qword ptr [rbp-1816], rdx
  call rt_alloc16
  mov qword ptr [rbp-1824], rax
  mov rdx, rax
  mov qword ptr [rdx], 55
  mov qword ptr [rbp-1832], rdx
  lea rax, [rip + .Llit_125]
  mov qword ptr [rbp-1840], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1848], rax
  mov rdx, rax
  mov qword ptr [rdx], 34
  mov rax, [rbp-1840]
  mov rdx, [rbp-1848]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-1856], rdx
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-1864], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1872], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-1864]
  mov rdx, [rbp-1872]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-1880], rdx
  mov rax, 0
  mov qword ptr [rbp-1888], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1896], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1888]
  mov rdx, [rbp-1896]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-1904], rdx
  call rt_alloc32
  mov qword ptr [rbp-1912], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-1880]
  mov rdx, [rbp-1912]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1904]
  mov rdx, [rbp-1912]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-1920], rdx
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-1928], rax
  call rt_alloc32
  mov qword ptr [rbp-1936], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1920]
  mov rdx, [rbp-1936]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1928]
  mov rdx, [rbp-1936]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-1944], rdx
  call rt_alloc32
  mov qword ptr [rbp-1952], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1856]
  mov rdx, [rbp-1952]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1944]
  mov rdx, [rbp-1952]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-1960], rdx
  call rt_alloc32
  mov qword ptr [rbp-1968], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1832]
  mov rdx, [rbp-1968]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1960]
  mov rdx, [rbp-1968]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-1976], rdx
  call rt_alloc32
  mov qword ptr [rbp-1984], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1816]
  mov rdx, [rbp-1984]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1976]
  mov rdx, [rbp-1984]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-1992], rdx
  call rt_alloc32
  mov qword ptr [rbp-2000], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1760]
  mov rdx, [rbp-2000]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1992]
  mov rdx, [rbp-2000]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-2008], rdx
  call rt_alloc32
  mov qword ptr [rbp-2016], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1688]
  mov rdx, [rbp-2016]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-2008]
  mov rdx, [rbp-2016]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-2024], rdx
  call rt_alloc32
  mov qword ptr [rbp-2032], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1600]
  mov rdx, [rbp-2032]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-2024]
  mov rdx, [rbp-2032]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-2040], rdx
  call rt_alloc32
  mov qword ptr [rbp-2048], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1528]
  mov rdx, [rbp-2048]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-2040]
  mov rdx, [rbp-2048]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-2056], rdx
  call rt_alloc32
  mov qword ptr [rbp-2064], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1440]
  mov rdx, [rbp-2064]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-2056]
  mov rdx, [rbp-2064]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-2072], rdx
  call rt_alloc32
  mov qword ptr [rbp-2080], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1352]
  mov rdx, [rbp-2080]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-2072]
  mov rdx, [rbp-2080]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-2088], rdx
  call rt_alloc32
  mov qword ptr [rbp-2096], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1264]
  mov rdx, [rbp-2096]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-2088]
  mov rdx, [rbp-2096]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-2104], rdx
  call rt_alloc32
  mov qword ptr [rbp-2112], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1176]
  mov rdx, [rbp-2112]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-2104]
  mov rdx, [rbp-2112]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-2120], rdx
  call rt_alloc32
  mov qword ptr [rbp-2128], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1088]
  mov rdx, [rbp-2128]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-2120]
  mov rdx, [rbp-2128]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-2136], rdx
  call rt_alloc32
  mov qword ptr [rbp-2144], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1000]
  mov rdx, [rbp-2144]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-2136]
  mov rdx, [rbp-2144]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-2152], rdx
  call rt_alloc32
  mov qword ptr [rbp-2160], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-928]
  mov rdx, [rbp-2160]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-2152]
  mov rdx, [rbp-2160]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-2168], rdx
  call rt_alloc32
  mov qword ptr [rbp-2176], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-888]
  mov rdx, [rbp-2176]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-2168]
  mov rdx, [rbp-2176]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-2184], rdx
  call rt_alloc32
  mov qword ptr [rbp-2192], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-824]
  mov rdx, [rbp-2192]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-2184]
  mov rdx, [rbp-2192]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-2200], rdx
  call rt_alloc32
  mov qword ptr [rbp-2208], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-760]
  mov rdx, [rbp-2208]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-2200]
  mov rdx, [rbp-2208]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-2216], rdx
  call rt_alloc32
  mov qword ptr [rbp-2224], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-680]
  mov rdx, [rbp-2224]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-2216]
  mov rdx, [rbp-2224]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-2232], rdx
  call rt_alloc32
  mov qword ptr [rbp-2240], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-608]
  mov rdx, [rbp-2240]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-2232]
  mov rdx, [rbp-2240]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-2248], rdx
  call rt_alloc32
  mov qword ptr [rbp-2256], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-544]
  mov rdx, [rbp-2256]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-2248]
  mov rdx, [rbp-2256]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-2264], rdx
  call rt_alloc32
  mov qword ptr [rbp-2272], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-472]
  mov rdx, [rbp-2272]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-2264]
  mov rdx, [rbp-2272]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-2280], rdx
  call rt_alloc32
  mov qword ptr [rbp-2288], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-392]
  mov rdx, [rbp-2288]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-2280]
  mov rdx, [rbp-2288]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-2296], rdx
  call rt_alloc32
  mov qword ptr [rbp-2304], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-328]
  mov rdx, [rbp-2304]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-2296]
  mov rdx, [rbp-2304]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-2312], rdx
  call rt_alloc32
  mov qword ptr [rbp-2320], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-296]
  mov rdx, [rbp-2320]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-2312]
  mov rdx, [rbp-2320]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-2328], rdx
  call rt_alloc32
  mov qword ptr [rbp-2336], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-264]
  mov rdx, [rbp-2336]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-2328]
  mov rdx, [rbp-2336]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-2344], rdx
  call rt_alloc32
  mov qword ptr [rbp-2352], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-200]
  mov rdx, [rbp-2352]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-2344]
  mov rdx, [rbp-2352]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-2360], rdx
  call rt_alloc32
  mov qword ptr [rbp-2368], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-112]
  mov rdx, [rbp-2368]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-2360]
  mov rdx, [rbp-2368]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-2376], rax
  mov rdi, [rbp-16]
  mov rsi, [rbp-24]
  mov rdx, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Target_x46_Native_x46_Abi_x46_rtFunc
.globl vuna_Vuna_x46_Target_x46_Native_x46_ObsRuntime_x46_obsSpanEndFn
vuna_Vuna_x46_Target_x46_Native_x46_ObsRuntime_x46_obsSpanEndFn:
  push rbp
  mov rbp, rsp
  sub rsp, 9232
  mov qword ptr [rbp-8], 0
  lea rax, [rip + .Llit_127]
  mov qword ptr [rbp-16], rax
  mov rax, 48
  mov qword ptr [rbp-24], rax
  call rt_alloc16
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov qword ptr [rdx], 4
  mov qword ptr [rbp-40], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-48], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-40]
  mov rdx, [rbp-48]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-56], rdx
  mov rax, 0
  mov qword ptr [rbp-64], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-72], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-64]
  mov rdx, [rbp-72]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-80], rdx
  call rt_alloc32
  mov qword ptr [rbp-88], rax
  mov rdx, rax
  mov qword ptr [rdx], 23
  mov rax, [rbp-56]
  mov rdx, [rbp-88]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-80]
  mov rdx, [rbp-88]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-96], rdx
  lea rax, [rip + .Llit_85]
  mov qword ptr [rbp-104], rax
  lea rax, [rip + .Llit_128]
  mov qword ptr [rbp-112], rax
  call rt_alloc32
  mov qword ptr [rbp-120], rax
  mov rdx, rax
  mov qword ptr [rdx], 37
  mov rax, [rbp-104]
  mov rdx, [rbp-120]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-112]
  mov rdx, [rbp-120]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-128], rdx
  call rt_alloc16
  mov qword ptr [rbp-136], rax
  mov rdx, rax
  mov qword ptr [rdx], 7
  mov qword ptr [rbp-144], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-152], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-144]
  mov rdx, [rbp-152]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-160], rdx
  call rt_alloc16
  mov qword ptr [rbp-168], rax
  mov rdx, rax
  mov qword ptr [rdx], 4
  mov qword ptr [rbp-176], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-184], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-176]
  mov rdx, [rbp-184]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-192], rdx
  call rt_alloc32
  mov qword ptr [rbp-200], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-160]
  mov rdx, [rbp-200]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-192]
  mov rdx, [rbp-200]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-208], rdx
  lea rax, [rip + .Llit_74]
  mov qword ptr [rbp-216], rax
  call rt_alloc16
  mov qword ptr [rbp-224], rax
  mov rdx, rax
  mov qword ptr [rdx], 7
  mov qword ptr [rbp-232], rdx
  mov rax, 1
  mov qword ptr [rbp-240], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-248], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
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
  mov rax, [rbp-232]
  mov rdx, [rbp-264]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-256]
  mov rdx, [rbp-264]
  mov qword ptr [rdx+24], rax
  mov qword ptr [rbp-272], rdx
  lea rax, [rip + .Llit_95]
  mov qword ptr [rbp-280], rax
  call rt_alloc16
  mov qword ptr [rbp-288], rax
  mov rdx, rax
  mov qword ptr [rdx], 7
  mov qword ptr [rbp-296], rdx
  mov rax, 255
  mov qword ptr [rbp-304], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-312], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-304]
  mov rdx, [rbp-312]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-320], rdx
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-328], rax
  mov rdx, rax
  mov qword ptr [rdx], 22
  mov rax, [rbp-280]
  mov rdx, [rbp-328]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-296]
  mov rdx, [rbp-328]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-320]
  mov rdx, [rbp-328]
  mov qword ptr [rdx+24], rax
  mov qword ptr [rbp-336], rdx
  lea rax, [rip + .Llit_126]
  mov qword ptr [rbp-344], rax
  call rt_alloc16
  mov qword ptr [rbp-352], rax
  mov rdx, rax
  mov qword ptr [rdx], 7
  mov qword ptr [rbp-360], rdx
  mov rax, 5
  mov qword ptr [rbp-368], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-376], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-368]
  mov rdx, [rbp-376]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-384], rdx
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-392], rax
  mov rdx, rax
  mov qword ptr [rdx], 22
  mov rax, [rbp-344]
  mov rdx, [rbp-392]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-360]
  mov rdx, [rbp-392]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-384]
  mov rdx, [rbp-392]
  mov qword ptr [rdx+24], rax
  mov qword ptr [rbp-400], rdx
  call rt_alloc16
  mov qword ptr [rbp-408], rax
  mov rdx, rax
  mov qword ptr [rdx], 8
  mov qword ptr [rbp-416], rdx
  mov rax, [rip + rt_caf_Vuna_x46_Target_x46_Native_x46_ObsRuntime_x46_obsSpansLabel]
  mov qword ptr [rbp-424], rax
  call rt_alloc32
  mov qword ptr [rbp-432], rax
  mov rdx, rax
  mov qword ptr [rdx], 18
  mov rax, [rbp-416]
  mov rdx, [rbp-432]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-424]
  mov rdx, [rbp-432]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-440], rdx
  lea rax, [rip + .Llit_83]
  mov qword ptr [rbp-448], rax
  call rt_alloc16
  mov qword ptr [rbp-456], rax
  mov rdx, rax
  mov qword ptr [rdx], 8
  mov qword ptr [rbp-464], rdx
  call rt_alloc16
  mov qword ptr [rbp-472], rax
  mov rdx, rax
  mov qword ptr [rdx], 7
  mov qword ptr [rbp-480], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-488], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-480]
  mov rdx, [rbp-488]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-496], rdx
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-504], rax
  mov rdx, rax
  mov qword ptr [rdx], 22
  mov rax, [rbp-448]
  mov rdx, [rbp-504]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-464]
  mov rdx, [rbp-504]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-496]
  mov rdx, [rbp-504]
  mov qword ptr [rdx+24], rax
  mov qword ptr [rbp-512], rdx
  call rt_alloc16
  mov qword ptr [rbp-520], rax
  mov rdx, rax
  mov qword ptr [rdx], 9
  mov qword ptr [rbp-528], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-536], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-528]
  mov rdx, [rbp-536]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-544], rdx
  call rt_alloc16
  mov qword ptr [rbp-552], rax
  mov rdx, rax
  mov qword ptr [rdx], 8
  mov qword ptr [rbp-560], rdx
  mov rax, 8
  mov qword ptr [rbp-568], rax
  call rt_alloc32
  mov qword ptr [rbp-576], rax
  mov rdx, rax
  mov qword ptr [rdx], 2
  mov rax, [rbp-560]
  mov rdx, [rbp-576]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-568]
  mov rdx, [rbp-576]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-584], rdx
  call rt_alloc32
  mov qword ptr [rbp-592], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-544]
  mov rdx, [rbp-592]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-584]
  mov rdx, [rbp-592]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-600], rdx
  call rt_alloc16
  mov qword ptr [rbp-608], rax
  mov rdx, rax
  mov qword ptr [rdx], 5
  mov qword ptr [rbp-616], rdx
  mov rax, 0
  mov r11, 8
  mov r10, 1
  mov r8, 2
  add r10, r8
  imul r11, r10
  sub rax, r11
  mov qword ptr [rbp-624], rax
  call rt_alloc32
  mov qword ptr [rbp-632], rax
  mov rdx, rax
  mov qword ptr [rdx], 2
  mov rax, [rbp-616]
  mov rdx, [rbp-632]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-624]
  mov rdx, [rbp-632]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-640], rdx
  call rt_alloc16
  mov qword ptr [rbp-648], rax
  mov rdx, rax
  mov qword ptr [rdx], 9
  mov qword ptr [rbp-656], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-664], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-656]
  mov rdx, [rbp-664]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-672], rdx
  call rt_alloc32
  mov qword ptr [rbp-680], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-640]
  mov rdx, [rbp-680]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-672]
  mov rdx, [rbp-680]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-688], rdx
  call rt_alloc16
  mov qword ptr [rbp-696], rax
  mov rdx, rax
  mov qword ptr [rdx], 9
  mov qword ptr [rbp-704], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-712], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-704]
  mov rdx, [rbp-712]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-720], rdx
  call rt_alloc16
  mov qword ptr [rbp-728], rax
  mov rdx, rax
  mov qword ptr [rdx], 8
  mov qword ptr [rbp-736], rdx
  mov rax, 16
  mov qword ptr [rbp-744], rax
  call rt_alloc32
  mov qword ptr [rbp-752], rax
  mov rdx, rax
  mov qword ptr [rdx], 2
  mov rax, [rbp-736]
  mov rdx, [rbp-752]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-744]
  mov rdx, [rbp-752]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-760], rdx
  call rt_alloc32
  mov qword ptr [rbp-768], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-720]
  mov rdx, [rbp-768]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-760]
  mov rdx, [rbp-768]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-776], rdx
  call rt_alloc16
  mov qword ptr [rbp-784], rax
  mov rdx, rax
  mov qword ptr [rdx], 5
  mov qword ptr [rbp-792], rdx
  mov rax, 0
  mov r11, 8
  mov r10, 2
  mov r8, 2
  add r10, r8
  imul r11, r10
  sub rax, r11
  mov qword ptr [rbp-800], rax
  call rt_alloc32
  mov qword ptr [rbp-808], rax
  mov rdx, rax
  mov qword ptr [rdx], 2
  mov rax, [rbp-792]
  mov rdx, [rbp-808]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-800]
  mov rdx, [rbp-808]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-816], rdx
  call rt_alloc16
  mov qword ptr [rbp-824], rax
  mov rdx, rax
  mov qword ptr [rdx], 9
  mov qword ptr [rbp-832], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-840], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-832]
  mov rdx, [rbp-840]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-848], rdx
  call rt_alloc32
  mov qword ptr [rbp-856], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-816]
  mov rdx, [rbp-856]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-848]
  mov rdx, [rbp-856]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-864], rdx
  call rt_alloc16
  mov qword ptr [rbp-872], rax
  mov rdx, rax
  mov qword ptr [rdx], 9
  mov qword ptr [rbp-880], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-888], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-880]
  mov rdx, [rbp-888]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-896], rdx
  call rt_alloc16
  mov qword ptr [rbp-904], rax
  mov rdx, rax
  mov qword ptr [rdx], 8
  mov qword ptr [rbp-912], rdx
  mov rax, 0
  mov qword ptr [rbp-920], rax
  call rt_alloc32
  mov qword ptr [rbp-928], rax
  mov rdx, rax
  mov qword ptr [rdx], 2
  mov rax, [rbp-912]
  mov rdx, [rbp-928]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-920]
  mov rdx, [rbp-928]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-936], rdx
  call rt_alloc32
  mov qword ptr [rbp-944], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-896]
  mov rdx, [rbp-944]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-936]
  mov rdx, [rbp-944]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-952], rdx
  call rt_alloc16
  mov qword ptr [rbp-960], rax
  mov rdx, rax
  mov qword ptr [rdx], 5
  mov qword ptr [rbp-968], rdx
  mov rax, 0
  mov r11, 8
  mov r10, 3
  mov r8, 2
  add r10, r8
  imul r11, r10
  sub rax, r11
  mov qword ptr [rbp-976], rax
  call rt_alloc32
  mov qword ptr [rbp-984], rax
  mov rdx, rax
  mov qword ptr [rdx], 2
  mov rax, [rbp-968]
  mov rdx, [rbp-984]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-976]
  mov rdx, [rbp-984]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-992], rdx
  call rt_alloc16
  mov qword ptr [rbp-1000], rax
  mov rdx, rax
  mov qword ptr [rdx], 9
  mov qword ptr [rbp-1008], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1016], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-1008]
  mov rdx, [rbp-1016]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-1024], rdx
  call rt_alloc32
  mov qword ptr [rbp-1032], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-992]
  mov rdx, [rbp-1032]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1024]
  mov rdx, [rbp-1032]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-1040], rdx
  call rt_alloc16
  mov qword ptr [rbp-1048], rax
  mov rdx, rax
  mov qword ptr [rdx], 9
  mov qword ptr [rbp-1056], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1064], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-1056]
  mov rdx, [rbp-1064]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-1072], rdx
  call rt_alloc16
  mov qword ptr [rbp-1080], rax
  mov rdx, rax
  mov qword ptr [rdx], 8
  mov qword ptr [rbp-1088], rdx
  mov rax, 24
  mov qword ptr [rbp-1096], rax
  call rt_alloc32
  mov qword ptr [rbp-1104], rax
  mov rdx, rax
  mov qword ptr [rdx], 2
  mov rax, [rbp-1088]
  mov rdx, [rbp-1104]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1096]
  mov rdx, [rbp-1104]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-1112], rdx
  call rt_alloc32
  mov qword ptr [rbp-1120], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-1072]
  mov rdx, [rbp-1120]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1112]
  mov rdx, [rbp-1120]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-1128], rdx
  call rt_alloc16
  mov qword ptr [rbp-1136], rax
  mov rdx, rax
  mov qword ptr [rdx], 5
  mov qword ptr [rbp-1144], rdx
  mov rax, 0
  mov r11, 8
  mov r10, 5
  mov r8, 2
  add r10, r8
  imul r11, r10
  sub rax, r11
  mov qword ptr [rbp-1152], rax
  call rt_alloc32
  mov qword ptr [rbp-1160], rax
  mov rdx, rax
  mov qword ptr [rdx], 2
  mov rax, [rbp-1144]
  mov rdx, [rbp-1160]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1152]
  mov rdx, [rbp-1160]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-1168], rdx
  call rt_alloc16
  mov qword ptr [rbp-1176], rax
  mov rdx, rax
  mov qword ptr [rdx], 9
  mov qword ptr [rbp-1184], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1192], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-1184]
  mov rdx, [rbp-1192]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-1200], rdx
  call rt_alloc32
  mov qword ptr [rbp-1208], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-1168]
  mov rdx, [rbp-1208]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1200]
  mov rdx, [rbp-1208]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-1216], rdx
  lea rax, [rip + .Llit_72]
  mov qword ptr [rbp-1224], rax
  lea rax, [rip + .Llit_120]
  mov qword ptr [rbp-1232], rax
  mov rdi, rax
  call rt_strUnpack
  mov qword ptr [rbp-1240], rax
  mov rdi, rax
  call vuna_Base_x46_Data_x46_List_x46_concatMap_x36_s9180
  mov qword ptr [rbp-1248], rax
  mov rdi, rax
  call rt_strPack
  mov qword ptr [rbp-1256], rax
  mov rdi, [rbp-1224]
  mov rsi, rax
  call rt_str_concat
  mov qword ptr [rbp-1264], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1272], rax
  mov rdx, rax
  mov qword ptr [rdx], 38
  mov rax, [rbp-1264]
  mov rdx, [rbp-1272]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-1280], rdx
  call rt_alloc16
  mov qword ptr [rbp-1288], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov qword ptr [rbp-1296], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1304], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-1296]
  mov rdx, [rbp-1304]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-1312], rdx
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-1320], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1328], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-1320]
  mov rdx, [rbp-1328]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-1336], rdx
  call rt_alloc32
  mov qword ptr [rbp-1344], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-1312]
  mov rdx, [rbp-1344]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1336]
  mov rdx, [rbp-1344]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-1352], rdx
  lea rax, [rip + .Llit_74]
  mov qword ptr [rbp-1360], rax
  call rt_alloc16
  mov qword ptr [rbp-1368], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov qword ptr [rbp-1376], rdx
  call rt_alloc16
  mov qword ptr [rbp-1384], rax
  mov rdx, rax
  mov qword ptr [rdx], 5
  mov qword ptr [rbp-1392], rdx
  mov rax, 0
  mov r11, 8
  mov r10, 3
  mov r8, 2
  add r10, r8
  imul r11, r10
  sub rax, r11
  mov qword ptr [rbp-1400], rax
  call rt_alloc32
  mov qword ptr [rbp-1408], rax
  mov rdx, rax
  mov qword ptr [rdx], 2
  mov rax, [rbp-1392]
  mov rdx, [rbp-1408]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1400]
  mov rdx, [rbp-1408]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-1416], rdx
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-1424], rax
  mov rdx, rax
  mov qword ptr [rdx], 22
  mov rax, [rbp-1360]
  mov rdx, [rbp-1424]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1376]
  mov rdx, [rbp-1424]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-1416]
  mov rdx, [rbp-1424]
  mov qword ptr [rdx+24], rax
  mov qword ptr [rbp-1432], rdx
  call rt_alloc16
  mov qword ptr [rbp-1440], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov qword ptr [rbp-1448], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1456], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-1448]
  mov rdx, [rbp-1456]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-1464], rdx
  mov rax, 0
  mov qword ptr [rbp-1472], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1480], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1472]
  mov rdx, [rbp-1480]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-1488], rdx
  call rt_alloc32
  mov qword ptr [rbp-1496], rax
  mov rdx, rax
  mov qword ptr [rdx], 23
  mov rax, [rbp-1464]
  mov rdx, [rbp-1496]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1488]
  mov rdx, [rbp-1496]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-1504], rdx
  lea rax, [rip + .Llit_84]
  mov qword ptr [rbp-1512], rax
  lea rax, [rip + .Llit_129]
  mov qword ptr [rbp-1520], rax
  call rt_alloc32
  mov qword ptr [rbp-1528], rax
  mov rdx, rax
  mov qword ptr [rdx], 37
  mov rax, [rbp-1512]
  mov rdx, [rbp-1528]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1520]
  mov rdx, [rbp-1528]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-1536], rdx
  lea rax, [rip + .Llit_103]
  mov qword ptr [rbp-1544], rax
  call rt_alloc16
  mov qword ptr [rbp-1552], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov qword ptr [rbp-1560], rdx
  call rt_alloc16
  mov qword ptr [rbp-1568], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov qword ptr [rbp-1576], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1584], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-1576]
  mov rdx, [rbp-1584]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-1592], rdx
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-1600], rax
  mov rdx, rax
  mov qword ptr [rdx], 22
  mov rax, [rbp-1544]
  mov rdx, [rbp-1600]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1560]
  mov rdx, [rbp-1600]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-1592]
  mov rdx, [rbp-1600]
  mov qword ptr [rdx+24], rax
  mov qword ptr [rbp-1608], rdx
  lea rax, [rip + .Llit_129]
  mov qword ptr [rbp-1616], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1624], rax
  mov rdx, rax
  mov qword ptr [rdx], 34
  mov rax, [rbp-1616]
  mov rdx, [rbp-1624]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-1632], rdx
  call rt_alloc16
  mov qword ptr [rbp-1640], rax
  mov rdx, rax
  mov qword ptr [rdx], 5
  mov qword ptr [rbp-1648], rdx
  mov rax, 0
  mov r11, 8
  mov r10, 4
  mov r8, 2
  add r10, r8
  imul r11, r10
  sub rax, r11
  mov qword ptr [rbp-1656], rax
  call rt_alloc32
  mov qword ptr [rbp-1664], rax
  mov rdx, rax
  mov qword ptr [rdx], 2
  mov rax, [rbp-1648]
  mov rdx, [rbp-1664]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1656]
  mov rdx, [rbp-1664]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-1672], rdx
  call rt_alloc16
  mov qword ptr [rbp-1680], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov qword ptr [rbp-1688], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1696], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-1688]
  mov rdx, [rbp-1696]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-1704], rdx
  call rt_alloc32
  mov qword ptr [rbp-1712], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-1672]
  mov rdx, [rbp-1712]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1704]
  mov rdx, [rbp-1712]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-1720], rdx
  call rt_alloc16
  mov qword ptr [rbp-1728], rax
  mov rdx, rax
  mov qword ptr [rdx], 4
  mov qword ptr [rbp-1736], rdx
  lea rax, [rip + .Llit_40]
  mov qword ptr [rbp-1744], rax
  lea rax, [rip + .Llit_50]
  mov qword ptr [rbp-1752], rax
  mov rdi, rax
  call rt_strUnpack
  mov qword ptr [rbp-1760], rax
  mov rdi, rax
  call vuna_Base_x46_Data_x46_List_x46_concatMap_x36_s9180
  mov qword ptr [rbp-1768], rax
  mov rdi, rax
  call rt_strPack
  mov qword ptr [rbp-1776], rax
  mov rdi, [rbp-1744]
  mov rsi, rax
  call rt_str_concat
  mov qword ptr [rbp-1784], rax
  call rt_alloc32
  mov qword ptr [rbp-1792], rax
  mov rdx, rax
  mov qword ptr [rdx], 18
  mov rax, [rbp-1736]
  mov rdx, [rbp-1792]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1784]
  mov rdx, [rbp-1792]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-1800], rdx
  call rt_alloc16
  mov qword ptr [rbp-1808], rax
  mov rdx, rax
  mov qword ptr [rdx], 3
  mov qword ptr [rbp-1816], rdx
  mov rax, [rip + rt_caf_Vuna_x46_Target_x46_Native_x46_ObsRuntime_x46_obsLineLabel]
  mov qword ptr [rbp-1824], rax
  call rt_alloc32
  mov qword ptr [rbp-1832], rax
  mov rdx, rax
  mov qword ptr [rdx], 18
  mov rax, [rbp-1816]
  mov rdx, [rbp-1832]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1824]
  mov rdx, [rbp-1832]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-1840], rdx
  call rt_alloc16
  mov qword ptr [rbp-1848], rax
  mov rdx, rax
  mov qword ptr [rdx], 2
  mov qword ptr [rbp-1856], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1864], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-1856]
  mov rdx, [rbp-1864]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-1872], rdx
  mov rax, [rip + rt_caf_Vuna_x46_Target_x46_Native_x46_ObsRuntime_x46_obsLineBytes]
  mov qword ptr [rbp-1880], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1888], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1880]
  mov rdx, [rbp-1888]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-1896], rdx
  call rt_alloc32
  mov qword ptr [rbp-1904], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-1872]
  mov rdx, [rbp-1904]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1896]
  mov rdx, [rbp-1904]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-1912], rdx
  lea rax, [rip + .Llit_72]
  mov qword ptr [rbp-1920], rax
  lea rax, [rip + .Llit_107]
  mov qword ptr [rbp-1928], rax
  mov rdi, rax
  call rt_strUnpack
  mov qword ptr [rbp-1936], rax
  mov rdi, rax
  call vuna_Base_x46_Data_x46_List_x46_concatMap_x36_s9180
  mov qword ptr [rbp-1944], rax
  mov rdi, rax
  call rt_strPack
  mov qword ptr [rbp-1952], rax
  mov rdi, [rbp-1920]
  mov rsi, rax
  call rt_str_concat
  mov qword ptr [rbp-1960], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1968], rax
  mov rdx, rax
  mov qword ptr [rdx], 38
  mov rax, [rbp-1960]
  mov rdx, [rbp-1968]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-1976], rdx
  call rt_alloc16
  mov qword ptr [rbp-1984], rax
  mov rdx, rax
  mov qword ptr [rdx], 5
  mov qword ptr [rbp-1992], rdx
  mov rax, 0
  mov r11, 8
  mov r10, 0
  mov r8, 2
  add r10, r8
  imul r11, r10
  sub rax, r11
  mov qword ptr [rbp-2000], rax
  call rt_alloc32
  mov qword ptr [rbp-2008], rax
  mov rdx, rax
  mov qword ptr [rdx], 2
  mov rax, [rbp-1992]
  mov rdx, [rbp-2008]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-2000]
  mov rdx, [rbp-2008]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-2016], rdx
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-2024], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-2032], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-2024]
  mov rdx, [rbp-2032]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-2040], rdx
  call rt_alloc32
  mov qword ptr [rbp-2048], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-2016]
  mov rdx, [rbp-2048]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-2040]
  mov rdx, [rbp-2048]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-2056], rdx
  call rt_alloc16
  mov qword ptr [rbp-2064], rax
  mov rdx, rax
  mov qword ptr [rdx], 4
  mov qword ptr [rbp-2072], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-2080], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-2072]
  mov rdx, [rbp-2080]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-2088], rdx
  call rt_alloc16
  mov qword ptr [rbp-2096], rax
  mov rdx, rax
  mov qword ptr [rdx], 5
  mov qword ptr [rbp-2104], rdx
  mov rax, 0
  mov r11, 8
  mov r10, 3
  mov r8, 2
  add r10, r8
  imul r11, r10
  sub rax, r11
  mov qword ptr [rbp-2112], rax
  call rt_alloc32
  mov qword ptr [rbp-2120], rax
  mov rdx, rax
  mov qword ptr [rdx], 2
  mov rax, [rbp-2104]
  mov rdx, [rbp-2120]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-2112]
  mov rdx, [rbp-2120]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-2128], rdx
  call rt_alloc32
  mov qword ptr [rbp-2136], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-2088]
  mov rdx, [rbp-2136]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-2128]
  mov rdx, [rbp-2136]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-2144], rdx
  call rt_alloc16
  mov qword ptr [rbp-2152], rax
  mov rdx, rax
  mov qword ptr [rdx], 3
  mov qword ptr [rbp-2160], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-2168], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-2160]
  mov rdx, [rbp-2168]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-2176], rdx
  call rt_alloc16
  mov qword ptr [rbp-2184], rax
  mov rdx, rax
  mov qword ptr [rdx], 5
  mov qword ptr [rbp-2192], rdx
  mov rax, 0
  mov r11, 8
  mov r10, 0
  mov r8, 2
  add r10, r8
  imul r11, r10
  sub rax, r11
  mov qword ptr [rbp-2200], rax
  call rt_alloc32
  mov qword ptr [rbp-2208], rax
  mov rdx, rax
  mov qword ptr [rdx], 2
  mov rax, [rbp-2192]
  mov rdx, [rbp-2208]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-2200]
  mov rdx, [rbp-2208]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-2216], rdx
  call rt_alloc32
  mov qword ptr [rbp-2224], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-2176]
  mov rdx, [rbp-2224]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-2216]
  mov rdx, [rbp-2224]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-2232], rdx
  lea rax, [rip + .Llit_72]
  mov qword ptr [rbp-2240], rax
  lea rax, [rip + .Llit_110]
  mov qword ptr [rbp-2248], rax
  mov rdi, rax
  call rt_strUnpack
  mov qword ptr [rbp-2256], rax
  mov rdi, rax
  call vuna_Base_x46_Data_x46_List_x46_concatMap_x36_s9180
  mov qword ptr [rbp-2264], rax
  mov rdi, rax
  call rt_strPack
  mov qword ptr [rbp-2272], rax
  mov rdi, [rbp-2240]
  mov rsi, rax
  call rt_str_concat
  mov qword ptr [rbp-2280], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-2288], rax
  mov rdx, rax
  mov qword ptr [rdx], 38
  mov rax, [rbp-2280]
  mov rdx, [rbp-2288]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-2296], rdx
  call rt_alloc16
  mov qword ptr [rbp-2304], rax
  mov rdx, rax
  mov qword ptr [rdx], 5
  mov qword ptr [rbp-2312], rdx
  mov rax, 0
  mov r11, 8
  mov r10, 0
  mov r8, 2
  add r10, r8
  imul r11, r10
  sub rax, r11
  mov qword ptr [rbp-2320], rax
  call rt_alloc32
  mov qword ptr [rbp-2328], rax
  mov rdx, rax
  mov qword ptr [rdx], 2
  mov rax, [rbp-2312]
  mov rdx, [rbp-2328]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-2320]
  mov rdx, [rbp-2328]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-2336], rdx
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-2344], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-2352], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-2344]
  mov rdx, [rbp-2352]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-2360], rdx
  call rt_alloc32
  mov qword ptr [rbp-2368], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-2336]
  mov rdx, [rbp-2368]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-2360]
  mov rdx, [rbp-2368]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-2376], rdx
  call rt_alloc16
  mov qword ptr [rbp-2384], rax
  mov rdx, rax
  mov qword ptr [rdx], 4
  mov qword ptr [rbp-2392], rdx
  lea rax, [rip + .Llit_40]
  mov qword ptr [rbp-2400], rax
  lea rax, [rip + .Llit_51]
  mov qword ptr [rbp-2408], rax
  mov rdi, rax
  call rt_strUnpack
  mov qword ptr [rbp-2416], rax
  mov rdi, rax
  call vuna_Base_x46_Data_x46_List_x46_concatMap_x36_s9180
  mov qword ptr [rbp-2424], rax
  mov rdi, rax
  call rt_strPack
  mov qword ptr [rbp-2432], rax
  mov rdi, [rbp-2400]
  mov rsi, rax
  call rt_str_concat
  mov qword ptr [rbp-2440], rax
  call rt_alloc32
  mov qword ptr [rbp-2448], rax
  mov rdx, rax
  mov qword ptr [rdx], 18
  mov rax, [rbp-2392]
  mov rdx, [rbp-2448]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-2440]
  mov rdx, [rbp-2448]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-2456], rdx
  call rt_alloc16
  mov qword ptr [rbp-2464], rax
  mov rdx, rax
  mov qword ptr [rdx], 3
  mov qword ptr [rbp-2472], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-2480], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-2472]
  mov rdx, [rbp-2480]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-2488], rdx
  call rt_alloc16
  mov qword ptr [rbp-2496], rax
  mov rdx, rax
  mov qword ptr [rdx], 5
  mov qword ptr [rbp-2504], rdx
  mov rax, 0
  mov r11, 8
  mov r10, 0
  mov r8, 2
  add r10, r8
  imul r11, r10
  sub rax, r11
  mov qword ptr [rbp-2512], rax
  call rt_alloc32
  mov qword ptr [rbp-2520], rax
  mov rdx, rax
  mov qword ptr [rdx], 2
  mov rax, [rbp-2504]
  mov rdx, [rbp-2520]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-2512]
  mov rdx, [rbp-2520]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-2528], rdx
  call rt_alloc32
  mov qword ptr [rbp-2536], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-2488]
  mov rdx, [rbp-2536]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-2528]
  mov rdx, [rbp-2536]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-2544], rdx
  call rt_alloc16
  mov qword ptr [rbp-2552], rax
  mov rdx, rax
  mov qword ptr [rdx], 2
  mov qword ptr [rbp-2560], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-2568], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-2560]
  mov rdx, [rbp-2568]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-2576], rdx
  mov rax, [rip + rt_caf_Vuna_x46_Target_x46_Native_x46_ObsRuntime_x46_obsLineBytes]
  mov qword ptr [rbp-2584], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-2592], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-2584]
  mov rdx, [rbp-2592]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-2600], rdx
  call rt_alloc32
  mov qword ptr [rbp-2608], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-2576]
  mov rdx, [rbp-2608]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-2600]
  mov rdx, [rbp-2608]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-2616], rdx
  lea rax, [rip + .Llit_72]
  mov qword ptr [rbp-2624], rax
  lea rax, [rip + .Llit_107]
  mov qword ptr [rbp-2632], rax
  mov rdi, rax
  call rt_strUnpack
  mov qword ptr [rbp-2640], rax
  mov rdi, rax
  call vuna_Base_x46_Data_x46_List_x46_concatMap_x36_s9180
  mov qword ptr [rbp-2648], rax
  mov rdi, rax
  call rt_strPack
  mov qword ptr [rbp-2656], rax
  mov rdi, [rbp-2624]
  mov rsi, rax
  call rt_str_concat
  mov qword ptr [rbp-2664], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-2672], rax
  mov rdx, rax
  mov qword ptr [rdx], 38
  mov rax, [rbp-2664]
  mov rdx, [rbp-2672]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-2680], rdx
  call rt_alloc16
  mov qword ptr [rbp-2688], rax
  mov rdx, rax
  mov qword ptr [rdx], 5
  mov qword ptr [rbp-2696], rdx
  mov rax, 0
  mov r11, 8
  mov r10, 0
  mov r8, 2
  add r10, r8
  imul r11, r10
  sub rax, r11
  mov qword ptr [rbp-2704], rax
  call rt_alloc32
  mov qword ptr [rbp-2712], rax
  mov rdx, rax
  mov qword ptr [rdx], 2
  mov rax, [rbp-2696]
  mov rdx, [rbp-2712]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-2704]
  mov rdx, [rbp-2712]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-2720], rdx
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-2728], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-2736], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-2728]
  mov rdx, [rbp-2736]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-2744], rdx
  call rt_alloc32
  mov qword ptr [rbp-2752], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-2720]
  mov rdx, [rbp-2752]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-2744]
  mov rdx, [rbp-2752]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-2760], rdx
  call rt_alloc16
  mov qword ptr [rbp-2768], rax
  mov rdx, rax
  mov qword ptr [rdx], 4
  mov qword ptr [rbp-2776], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-2784], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-2776]
  mov rdx, [rbp-2784]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-2792], rdx
  mov rax, [rip + rt_caf_Vuna_x46_Target_x46_Native_x46_ObsRuntime_x46_obsPidLabel]
  mov qword ptr [rbp-2800], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-2808], rax
  mov rdx, rax
  mov qword ptr [rdx], 5
  mov rax, [rbp-2800]
  mov rdx, [rbp-2808]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-2816], rdx
  call rt_alloc32
  mov qword ptr [rbp-2824], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-2792]
  mov rdx, [rbp-2824]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-2816]
  mov rdx, [rbp-2824]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-2832], rdx
  call rt_alloc16
  mov qword ptr [rbp-2840], rax
  mov rdx, rax
  mov qword ptr [rdx], 3
  mov qword ptr [rbp-2848], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-2856], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-2848]
  mov rdx, [rbp-2856]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-2864], rdx
  call rt_alloc16
  mov qword ptr [rbp-2872], rax
  mov rdx, rax
  mov qword ptr [rdx], 5
  mov qword ptr [rbp-2880], rdx
  mov rax, 0
  mov r11, 8
  mov r10, 0
  mov r8, 2
  add r10, r8
  imul r11, r10
  sub rax, r11
  mov qword ptr [rbp-2888], rax
  call rt_alloc32
  mov qword ptr [rbp-2896], rax
  mov rdx, rax
  mov qword ptr [rdx], 2
  mov rax, [rbp-2880]
  mov rdx, [rbp-2896]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-2888]
  mov rdx, [rbp-2896]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-2904], rdx
  call rt_alloc32
  mov qword ptr [rbp-2912], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-2864]
  mov rdx, [rbp-2912]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-2904]
  mov rdx, [rbp-2912]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-2920], rdx
  lea rax, [rip + .Llit_72]
  mov qword ptr [rbp-2928], rax
  lea rax, [rip + .Llit_110]
  mov qword ptr [rbp-2936], rax
  mov rdi, rax
  call rt_strUnpack
  mov qword ptr [rbp-2944], rax
  mov rdi, rax
  call vuna_Base_x46_Data_x46_List_x46_concatMap_x36_s9180
  mov qword ptr [rbp-2952], rax
  mov rdi, rax
  call rt_strPack
  mov qword ptr [rbp-2960], rax
  mov rdi, [rbp-2928]
  mov rsi, rax
  call rt_str_concat
  mov qword ptr [rbp-2968], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-2976], rax
  mov rdx, rax
  mov qword ptr [rdx], 38
  mov rax, [rbp-2968]
  mov rdx, [rbp-2976]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-2984], rdx
  call rt_alloc16
  mov qword ptr [rbp-2992], rax
  mov rdx, rax
  mov qword ptr [rdx], 5
  mov qword ptr [rbp-3000], rdx
  mov rax, 0
  mov r11, 8
  mov r10, 0
  mov r8, 2
  add r10, r8
  imul r11, r10
  sub rax, r11
  mov qword ptr [rbp-3008], rax
  call rt_alloc32
  mov qword ptr [rbp-3016], rax
  mov rdx, rax
  mov qword ptr [rdx], 2
  mov rax, [rbp-3000]
  mov rdx, [rbp-3016]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-3008]
  mov rdx, [rbp-3016]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-3024], rdx
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-3032], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-3040], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-3032]
  mov rdx, [rbp-3040]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-3048], rdx
  call rt_alloc32
  mov qword ptr [rbp-3056], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-3024]
  mov rdx, [rbp-3056]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-3048]
  mov rdx, [rbp-3056]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-3064], rdx
  call rt_alloc16
  mov qword ptr [rbp-3072], rax
  mov rdx, rax
  mov qword ptr [rdx], 4
  mov qword ptr [rbp-3080], rdx
  lea rax, [rip + .Llit_40]
  mov qword ptr [rbp-3088], rax
  lea rax, [rip + .Llit_45]
  mov qword ptr [rbp-3096], rax
  mov rdi, rax
  call rt_strUnpack
  mov qword ptr [rbp-3104], rax
  mov rdi, rax
  call vuna_Base_x46_Data_x46_List_x46_concatMap_x36_s9180
  mov qword ptr [rbp-3112], rax
  mov rdi, rax
  call rt_strPack
  mov qword ptr [rbp-3120], rax
  mov rdi, [rbp-3088]
  mov rsi, rax
  call rt_str_concat
  mov qword ptr [rbp-3128], rax
  call rt_alloc32
  mov qword ptr [rbp-3136], rax
  mov rdx, rax
  mov qword ptr [rdx], 18
  mov rax, [rbp-3080]
  mov rdx, [rbp-3136]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-3128]
  mov rdx, [rbp-3136]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-3144], rdx
  call rt_alloc16
  mov qword ptr [rbp-3152], rax
  mov rdx, rax
  mov qword ptr [rdx], 3
  mov qword ptr [rbp-3160], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-3168], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-3160]
  mov rdx, [rbp-3168]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-3176], rdx
  call rt_alloc16
  mov qword ptr [rbp-3184], rax
  mov rdx, rax
  mov qword ptr [rdx], 5
  mov qword ptr [rbp-3192], rdx
  mov rax, 0
  mov r11, 8
  mov r10, 0
  mov r8, 2
  add r10, r8
  imul r11, r10
  sub rax, r11
  mov qword ptr [rbp-3200], rax
  call rt_alloc32
  mov qword ptr [rbp-3208], rax
  mov rdx, rax
  mov qword ptr [rdx], 2
  mov rax, [rbp-3192]
  mov rdx, [rbp-3208]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-3200]
  mov rdx, [rbp-3208]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-3216], rdx
  call rt_alloc32
  mov qword ptr [rbp-3224], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-3176]
  mov rdx, [rbp-3224]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-3216]
  mov rdx, [rbp-3224]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-3232], rdx
  call rt_alloc16
  mov qword ptr [rbp-3240], rax
  mov rdx, rax
  mov qword ptr [rdx], 2
  mov qword ptr [rbp-3248], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-3256], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-3248]
  mov rdx, [rbp-3256]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-3264], rdx
  mov rax, [rip + rt_caf_Vuna_x46_Target_x46_Native_x46_ObsRuntime_x46_obsLineBytes]
  mov qword ptr [rbp-3272], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-3280], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-3272]
  mov rdx, [rbp-3280]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-3288], rdx
  call rt_alloc32
  mov qword ptr [rbp-3296], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-3264]
  mov rdx, [rbp-3296]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-3288]
  mov rdx, [rbp-3296]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-3304], rdx
  lea rax, [rip + .Llit_72]
  mov qword ptr [rbp-3312], rax
  lea rax, [rip + .Llit_107]
  mov qword ptr [rbp-3320], rax
  mov rdi, rax
  call rt_strUnpack
  mov qword ptr [rbp-3328], rax
  mov rdi, rax
  call vuna_Base_x46_Data_x46_List_x46_concatMap_x36_s9180
  mov qword ptr [rbp-3336], rax
  mov rdi, rax
  call rt_strPack
  mov qword ptr [rbp-3344], rax
  mov rdi, [rbp-3312]
  mov rsi, rax
  call rt_str_concat
  mov qword ptr [rbp-3352], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-3360], rax
  mov rdx, rax
  mov qword ptr [rdx], 38
  mov rax, [rbp-3352]
  mov rdx, [rbp-3360]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-3368], rdx
  call rt_alloc16
  mov qword ptr [rbp-3376], rax
  mov rdx, rax
  mov qword ptr [rdx], 5
  mov qword ptr [rbp-3384], rdx
  mov rax, 0
  mov r11, 8
  mov r10, 0
  mov r8, 2
  add r10, r8
  imul r11, r10
  sub rax, r11
  mov qword ptr [rbp-3392], rax
  call rt_alloc32
  mov qword ptr [rbp-3400], rax
  mov rdx, rax
  mov qword ptr [rdx], 2
  mov rax, [rbp-3384]
  mov rdx, [rbp-3400]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-3392]
  mov rdx, [rbp-3400]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-3408], rdx
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-3416], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-3424], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-3416]
  mov rdx, [rbp-3424]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-3432], rdx
  call rt_alloc32
  mov qword ptr [rbp-3440], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-3408]
  mov rdx, [rbp-3440]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-3432]
  mov rdx, [rbp-3440]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-3448], rdx
  call rt_alloc16
  mov qword ptr [rbp-3456], rax
  mov rdx, rax
  mov qword ptr [rdx], 4
  mov qword ptr [rbp-3464], rdx
  mov rax, [rip + rt_caf_Vuna_x46_Target_x46_Native_x46_Abi_x46_nativeTcbIdOff]
  mov qword ptr [rbp-3472], rax
  call rt_alloc32
  mov qword ptr [rbp-3480], rax
  mov rdx, rax
  mov qword ptr [rdx], 12
  mov rax, [rbp-3464]
  mov rdx, [rbp-3480]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-3472]
  mov rdx, [rbp-3480]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-3488], rdx
  call rt_alloc16
  mov qword ptr [rbp-3496], rax
  mov rdx, rax
  mov qword ptr [rdx], 3
  mov qword ptr [rbp-3504], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-3512], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-3504]
  mov rdx, [rbp-3512]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-3520], rdx
  call rt_alloc16
  mov qword ptr [rbp-3528], rax
  mov rdx, rax
  mov qword ptr [rdx], 5
  mov qword ptr [rbp-3536], rdx
  mov rax, 0
  mov r11, 8
  mov r10, 0
  mov r8, 2
  add r10, r8
  imul r11, r10
  sub rax, r11
  mov qword ptr [rbp-3544], rax
  call rt_alloc32
  mov qword ptr [rbp-3552], rax
  mov rdx, rax
  mov qword ptr [rdx], 2
  mov rax, [rbp-3536]
  mov rdx, [rbp-3552]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-3544]
  mov rdx, [rbp-3552]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-3560], rdx
  call rt_alloc32
  mov qword ptr [rbp-3568], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-3520]
  mov rdx, [rbp-3568]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-3560]
  mov rdx, [rbp-3568]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-3576], rdx
  lea rax, [rip + .Llit_72]
  mov qword ptr [rbp-3584], rax
  lea rax, [rip + .Llit_110]
  mov qword ptr [rbp-3592], rax
  mov rdi, rax
  call rt_strUnpack
  mov qword ptr [rbp-3600], rax
  mov rdi, rax
  call vuna_Base_x46_Data_x46_List_x46_concatMap_x36_s9180
  mov qword ptr [rbp-3608], rax
  mov rdi, rax
  call rt_strPack
  mov qword ptr [rbp-3616], rax
  mov rdi, [rbp-3584]
  mov rsi, rax
  call rt_str_concat
  mov qword ptr [rbp-3624], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-3632], rax
  mov rdx, rax
  mov qword ptr [rdx], 38
  mov rax, [rbp-3624]
  mov rdx, [rbp-3632]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-3640], rdx
  call rt_alloc16
  mov qword ptr [rbp-3648], rax
  mov rdx, rax
  mov qword ptr [rdx], 5
  mov qword ptr [rbp-3656], rdx
  mov rax, 0
  mov r11, 8
  mov r10, 0
  mov r8, 2
  add r10, r8
  imul r11, r10
  sub rax, r11
  mov qword ptr [rbp-3664], rax
  call rt_alloc32
  mov qword ptr [rbp-3672], rax
  mov rdx, rax
  mov qword ptr [rdx], 2
  mov rax, [rbp-3656]
  mov rdx, [rbp-3672]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-3664]
  mov rdx, [rbp-3672]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-3680], rdx
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-3688], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-3696], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-3688]
  mov rdx, [rbp-3696]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-3704], rdx
  call rt_alloc32
  mov qword ptr [rbp-3712], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-3680]
  mov rdx, [rbp-3712]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-3704]
  mov rdx, [rbp-3712]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-3720], rdx
  call rt_alloc16
  mov qword ptr [rbp-3728], rax
  mov rdx, rax
  mov qword ptr [rdx], 4
  mov qword ptr [rbp-3736], rdx
  lea rax, [rip + .Llit_40]
  mov qword ptr [rbp-3744], rax
  lea rax, [rip + .Llit_52]
  mov qword ptr [rbp-3752], rax
  mov rdi, rax
  call rt_strUnpack
  mov qword ptr [rbp-3760], rax
  mov rdi, rax
  call vuna_Base_x46_Data_x46_List_x46_concatMap_x36_s9180
  mov qword ptr [rbp-3768], rax
  mov rdi, rax
  call rt_strPack
  mov qword ptr [rbp-3776], rax
  mov rdi, [rbp-3744]
  mov rsi, rax
  call rt_str_concat
  mov qword ptr [rbp-3784], rax
  call rt_alloc32
  mov qword ptr [rbp-3792], rax
  mov rdx, rax
  mov qword ptr [rdx], 18
  mov rax, [rbp-3736]
  mov rdx, [rbp-3792]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-3784]
  mov rdx, [rbp-3792]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-3800], rdx
  call rt_alloc16
  mov qword ptr [rbp-3808], rax
  mov rdx, rax
  mov qword ptr [rdx], 3
  mov qword ptr [rbp-3816], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-3824], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-3816]
  mov rdx, [rbp-3824]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-3832], rdx
  call rt_alloc16
  mov qword ptr [rbp-3840], rax
  mov rdx, rax
  mov qword ptr [rdx], 5
  mov qword ptr [rbp-3848], rdx
  mov rax, 0
  mov r11, 8
  mov r10, 0
  mov r8, 2
  add r10, r8
  imul r11, r10
  sub rax, r11
  mov qword ptr [rbp-3856], rax
  call rt_alloc32
  mov qword ptr [rbp-3864], rax
  mov rdx, rax
  mov qword ptr [rdx], 2
  mov rax, [rbp-3848]
  mov rdx, [rbp-3864]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-3856]
  mov rdx, [rbp-3864]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-3872], rdx
  call rt_alloc32
  mov qword ptr [rbp-3880], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-3832]
  mov rdx, [rbp-3880]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-3872]
  mov rdx, [rbp-3880]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-3888], rdx
  call rt_alloc16
  mov qword ptr [rbp-3896], rax
  mov rdx, rax
  mov qword ptr [rdx], 2
  mov qword ptr [rbp-3904], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-3912], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-3904]
  mov rdx, [rbp-3912]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-3920], rdx
  mov rax, [rip + rt_caf_Vuna_x46_Target_x46_Native_x46_ObsRuntime_x46_obsLineBytes]
  mov qword ptr [rbp-3928], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-3936], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-3928]
  mov rdx, [rbp-3936]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-3944], rdx
  call rt_alloc32
  mov qword ptr [rbp-3952], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-3920]
  mov rdx, [rbp-3952]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-3944]
  mov rdx, [rbp-3952]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-3960], rdx
  lea rax, [rip + .Llit_72]
  mov qword ptr [rbp-3968], rax
  lea rax, [rip + .Llit_107]
  mov qword ptr [rbp-3976], rax
  mov rdi, rax
  call rt_strUnpack
  mov qword ptr [rbp-3984], rax
  mov rdi, rax
  call vuna_Base_x46_Data_x46_List_x46_concatMap_x36_s9180
  mov qword ptr [rbp-3992], rax
  mov rdi, rax
  call rt_strPack
  mov qword ptr [rbp-4000], rax
  mov rdi, [rbp-3968]
  mov rsi, rax
  call rt_str_concat
  mov qword ptr [rbp-4008], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-4016], rax
  mov rdx, rax
  mov qword ptr [rdx], 38
  mov rax, [rbp-4008]
  mov rdx, [rbp-4016]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-4024], rdx
  call rt_alloc16
  mov qword ptr [rbp-4032], rax
  mov rdx, rax
  mov qword ptr [rdx], 5
  mov qword ptr [rbp-4040], rdx
  mov rax, 0
  mov r11, 8
  mov r10, 0
  mov r8, 2
  add r10, r8
  imul r11, r10
  sub rax, r11
  mov qword ptr [rbp-4048], rax
  call rt_alloc32
  mov qword ptr [rbp-4056], rax
  mov rdx, rax
  mov qword ptr [rdx], 2
  mov rax, [rbp-4040]
  mov rdx, [rbp-4056]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-4048]
  mov rdx, [rbp-4056]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-4064], rdx
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-4072], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-4080], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-4072]
  mov rdx, [rbp-4080]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-4088], rdx
  call rt_alloc32
  mov qword ptr [rbp-4096], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-4064]
  mov rdx, [rbp-4096]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-4088]
  mov rdx, [rbp-4096]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-4104], rdx
  call rt_alloc16
  mov qword ptr [rbp-4112], rax
  mov rdx, rax
  mov qword ptr [rdx], 4
  mov qword ptr [rbp-4120], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-4128], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-4120]
  mov rdx, [rbp-4128]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-4136], rdx
  call rt_alloc16
  mov qword ptr [rbp-4144], rax
  mov rdx, rax
  mov qword ptr [rdx], 5
  mov qword ptr [rbp-4152], rdx
  mov rax, 0
  mov r11, 8
  mov r10, 1
  mov r8, 2
  add r10, r8
  imul r11, r10
  sub rax, r11
  mov qword ptr [rbp-4160], rax
  call rt_alloc32
  mov qword ptr [rbp-4168], rax
  mov rdx, rax
  mov qword ptr [rdx], 2
  mov rax, [rbp-4152]
  mov rdx, [rbp-4168]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-4160]
  mov rdx, [rbp-4168]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-4176], rdx
  call rt_alloc32
  mov qword ptr [rbp-4184], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-4136]
  mov rdx, [rbp-4184]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-4176]
  mov rdx, [rbp-4184]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-4192], rdx
  lea rax, [rip + .Llit_72]
  mov qword ptr [rbp-4200], rax
  lea rax, [rip + .Llit_121]
  mov qword ptr [rbp-4208], rax
  mov rdi, rax
  call rt_strUnpack
  mov qword ptr [rbp-4216], rax
  mov rdi, rax
  call vuna_Base_x46_Data_x46_List_x46_concatMap_x36_s9180
  mov qword ptr [rbp-4224], rax
  mov rdi, rax
  call rt_strPack
  mov qword ptr [rbp-4232], rax
  mov rdi, [rbp-4200]
  mov rsi, rax
  call rt_str_concat
  mov qword ptr [rbp-4240], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-4248], rax
  mov rdx, rax
  mov qword ptr [rdx], 38
  mov rax, [rbp-4240]
  mov rdx, [rbp-4248]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-4256], rdx
  call rt_alloc16
  mov qword ptr [rbp-4264], rax
  mov rdx, rax
  mov qword ptr [rdx], 5
  mov qword ptr [rbp-4272], rdx
  mov rax, 0
  mov r11, 8
  mov r10, 0
  mov r8, 2
  add r10, r8
  imul r11, r10
  sub rax, r11
  mov qword ptr [rbp-4280], rax
  call rt_alloc32
  mov qword ptr [rbp-4288], rax
  mov rdx, rax
  mov qword ptr [rdx], 2
  mov rax, [rbp-4272]
  mov rdx, [rbp-4288]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-4280]
  mov rdx, [rbp-4288]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-4296], rdx
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-4304], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-4312], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-4304]
  mov rdx, [rbp-4312]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-4320], rdx
  call rt_alloc32
  mov qword ptr [rbp-4328], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-4296]
  mov rdx, [rbp-4328]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-4320]
  mov rdx, [rbp-4328]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-4336], rdx
  call rt_alloc16
  mov qword ptr [rbp-4344], rax
  mov rdx, rax
  mov qword ptr [rdx], 4
  mov qword ptr [rbp-4352], rdx
  lea rax, [rip + .Llit_40]
  mov qword ptr [rbp-4360], rax
  lea rax, [rip + .Llit_56]
  mov qword ptr [rbp-4368], rax
  mov rdi, rax
  call rt_strUnpack
  mov qword ptr [rbp-4376], rax
  mov rdi, rax
  call vuna_Base_x46_Data_x46_List_x46_concatMap_x36_s9180
  mov qword ptr [rbp-4384], rax
  mov rdi, rax
  call rt_strPack
  mov qword ptr [rbp-4392], rax
  mov rdi, [rbp-4360]
  mov rsi, rax
  call rt_str_concat
  mov qword ptr [rbp-4400], rax
  call rt_alloc32
  mov qword ptr [rbp-4408], rax
  mov rdx, rax
  mov qword ptr [rdx], 18
  mov rax, [rbp-4352]
  mov rdx, [rbp-4408]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-4400]
  mov rdx, [rbp-4408]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-4416], rdx
  call rt_alloc16
  mov qword ptr [rbp-4424], rax
  mov rdx, rax
  mov qword ptr [rdx], 3
  mov qword ptr [rbp-4432], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-4440], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-4432]
  mov rdx, [rbp-4440]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-4448], rdx
  call rt_alloc16
  mov qword ptr [rbp-4456], rax
  mov rdx, rax
  mov qword ptr [rdx], 5
  mov qword ptr [rbp-4464], rdx
  mov rax, 0
  mov r11, 8
  mov r10, 0
  mov r8, 2
  add r10, r8
  imul r11, r10
  sub rax, r11
  mov qword ptr [rbp-4472], rax
  call rt_alloc32
  mov qword ptr [rbp-4480], rax
  mov rdx, rax
  mov qword ptr [rdx], 2
  mov rax, [rbp-4464]
  mov rdx, [rbp-4480]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-4472]
  mov rdx, [rbp-4480]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-4488], rdx
  call rt_alloc32
  mov qword ptr [rbp-4496], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-4448]
  mov rdx, [rbp-4496]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-4488]
  mov rdx, [rbp-4496]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-4504], rdx
  call rt_alloc16
  mov qword ptr [rbp-4512], rax
  mov rdx, rax
  mov qword ptr [rdx], 2
  mov qword ptr [rbp-4520], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-4528], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-4520]
  mov rdx, [rbp-4528]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-4536], rdx
  mov rax, [rip + rt_caf_Vuna_x46_Target_x46_Native_x46_ObsRuntime_x46_obsLineBytes]
  mov qword ptr [rbp-4544], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-4552], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-4544]
  mov rdx, [rbp-4552]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-4560], rdx
  call rt_alloc32
  mov qword ptr [rbp-4568], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-4536]
  mov rdx, [rbp-4568]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-4560]
  mov rdx, [rbp-4568]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-4576], rdx
  lea rax, [rip + .Llit_72]
  mov qword ptr [rbp-4584], rax
  lea rax, [rip + .Llit_107]
  mov qword ptr [rbp-4592], rax
  mov rdi, rax
  call rt_strUnpack
  mov qword ptr [rbp-4600], rax
  mov rdi, rax
  call vuna_Base_x46_Data_x46_List_x46_concatMap_x36_s9180
  mov qword ptr [rbp-4608], rax
  mov rdi, rax
  call rt_strPack
  mov qword ptr [rbp-4616], rax
  mov rdi, [rbp-4584]
  mov rsi, rax
  call rt_str_concat
  mov qword ptr [rbp-4624], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-4632], rax
  mov rdx, rax
  mov qword ptr [rdx], 38
  mov rax, [rbp-4624]
  mov rdx, [rbp-4632]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-4640], rdx
  call rt_alloc16
  mov qword ptr [rbp-4648], rax
  mov rdx, rax
  mov qword ptr [rdx], 5
  mov qword ptr [rbp-4656], rdx
  mov rax, 0
  mov r11, 8
  mov r10, 0
  mov r8, 2
  add r10, r8
  imul r11, r10
  sub rax, r11
  mov qword ptr [rbp-4664], rax
  call rt_alloc32
  mov qword ptr [rbp-4672], rax
  mov rdx, rax
  mov qword ptr [rdx], 2
  mov rax, [rbp-4656]
  mov rdx, [rbp-4672]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-4664]
  mov rdx, [rbp-4672]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-4680], rdx
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-4688], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-4696], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-4688]
  mov rdx, [rbp-4696]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-4704], rdx
  call rt_alloc32
  mov qword ptr [rbp-4712], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-4680]
  mov rdx, [rbp-4712]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-4704]
  mov rdx, [rbp-4712]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-4720], rdx
  call rt_alloc16
  mov qword ptr [rbp-4728], rax
  mov rdx, rax
  mov qword ptr [rdx], 4
  mov qword ptr [rbp-4736], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-4744], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-4736]
  mov rdx, [rbp-4744]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-4752], rdx
  call rt_alloc16
  mov qword ptr [rbp-4760], rax
  mov rdx, rax
  mov qword ptr [rdx], 5
  mov qword ptr [rbp-4768], rdx
  mov rax, 0
  mov r11, 8
  mov r10, 2
  mov r8, 2
  add r10, r8
  imul r11, r10
  sub rax, r11
  mov qword ptr [rbp-4776], rax
  call rt_alloc32
  mov qword ptr [rbp-4784], rax
  mov rdx, rax
  mov qword ptr [rdx], 2
  mov rax, [rbp-4768]
  mov rdx, [rbp-4784]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-4776]
  mov rdx, [rbp-4784]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-4792], rdx
  call rt_alloc32
  mov qword ptr [rbp-4800], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-4752]
  mov rdx, [rbp-4800]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-4792]
  mov rdx, [rbp-4800]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-4808], rdx
  lea rax, [rip + .Llit_72]
  mov qword ptr [rbp-4816], rax
  lea rax, [rip + .Llit_121]
  mov qword ptr [rbp-4824], rax
  mov rdi, rax
  call rt_strUnpack
  mov qword ptr [rbp-4832], rax
  mov rdi, rax
  call vuna_Base_x46_Data_x46_List_x46_concatMap_x36_s9180
  mov qword ptr [rbp-4840], rax
  mov rdi, rax
  call rt_strPack
  mov qword ptr [rbp-4848], rax
  mov rdi, [rbp-4816]
  mov rsi, rax
  call rt_str_concat
  mov qword ptr [rbp-4856], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-4864], rax
  mov rdx, rax
  mov qword ptr [rdx], 38
  mov rax, [rbp-4856]
  mov rdx, [rbp-4864]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-4872], rdx
  call rt_alloc16
  mov qword ptr [rbp-4880], rax
  mov rdx, rax
  mov qword ptr [rdx], 5
  mov qword ptr [rbp-4888], rdx
  mov rax, 0
  mov r11, 8
  mov r10, 0
  mov r8, 2
  add r10, r8
  imul r11, r10
  sub rax, r11
  mov qword ptr [rbp-4896], rax
  call rt_alloc32
  mov qword ptr [rbp-4904], rax
  mov rdx, rax
  mov qword ptr [rdx], 2
  mov rax, [rbp-4888]
  mov rdx, [rbp-4904]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-4896]
  mov rdx, [rbp-4904]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-4912], rdx
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-4920], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-4928], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-4920]
  mov rdx, [rbp-4928]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-4936], rdx
  call rt_alloc32
  mov qword ptr [rbp-4944], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-4912]
  mov rdx, [rbp-4944]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-4936]
  mov rdx, [rbp-4944]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-4952], rdx
  call rt_alloc16
  mov qword ptr [rbp-4960], rax
  mov rdx, rax
  mov qword ptr [rdx], 4
  mov qword ptr [rbp-4968], rdx
  lea rax, [rip + .Llit_40]
  mov qword ptr [rbp-4976], rax
  lea rax, [rip + .Llit_57]
  mov qword ptr [rbp-4984], rax
  mov rdi, rax
  call rt_strUnpack
  mov qword ptr [rbp-4992], rax
  mov rdi, rax
  call vuna_Base_x46_Data_x46_List_x46_concatMap_x36_s9180
  mov qword ptr [rbp-5000], rax
  mov rdi, rax
  call rt_strPack
  mov qword ptr [rbp-5008], rax
  mov rdi, [rbp-4976]
  mov rsi, rax
  call rt_str_concat
  mov qword ptr [rbp-5016], rax
  call rt_alloc32
  mov qword ptr [rbp-5024], rax
  mov rdx, rax
  mov qword ptr [rdx], 18
  mov rax, [rbp-4968]
  mov rdx, [rbp-5024]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-5016]
  mov rdx, [rbp-5024]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-5032], rdx
  call rt_alloc16
  mov qword ptr [rbp-5040], rax
  mov rdx, rax
  mov qword ptr [rdx], 3
  mov qword ptr [rbp-5048], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-5056], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-5048]
  mov rdx, [rbp-5056]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-5064], rdx
  call rt_alloc16
  mov qword ptr [rbp-5072], rax
  mov rdx, rax
  mov qword ptr [rdx], 5
  mov qword ptr [rbp-5080], rdx
  mov rax, 0
  mov r11, 8
  mov r10, 0
  mov r8, 2
  add r10, r8
  imul r11, r10
  sub rax, r11
  mov qword ptr [rbp-5088], rax
  call rt_alloc32
  mov qword ptr [rbp-5096], rax
  mov rdx, rax
  mov qword ptr [rdx], 2
  mov rax, [rbp-5080]
  mov rdx, [rbp-5096]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-5088]
  mov rdx, [rbp-5096]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-5104], rdx
  call rt_alloc32
  mov qword ptr [rbp-5112], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-5064]
  mov rdx, [rbp-5112]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-5104]
  mov rdx, [rbp-5112]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-5120], rdx
  call rt_alloc16
  mov qword ptr [rbp-5128], rax
  mov rdx, rax
  mov qword ptr [rdx], 2
  mov qword ptr [rbp-5136], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-5144], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-5136]
  mov rdx, [rbp-5144]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-5152], rdx
  mov rax, [rip + rt_caf_Vuna_x46_Target_x46_Native_x46_ObsRuntime_x46_obsLineBytes]
  mov qword ptr [rbp-5160], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-5168], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-5160]
  mov rdx, [rbp-5168]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-5176], rdx
  call rt_alloc32
  mov qword ptr [rbp-5184], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-5152]
  mov rdx, [rbp-5184]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-5176]
  mov rdx, [rbp-5184]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-5192], rdx
  lea rax, [rip + .Llit_72]
  mov qword ptr [rbp-5200], rax
  lea rax, [rip + .Llit_107]
  mov qword ptr [rbp-5208], rax
  mov rdi, rax
  call rt_strUnpack
  mov qword ptr [rbp-5216], rax
  mov rdi, rax
  call vuna_Base_x46_Data_x46_List_x46_concatMap_x36_s9180
  mov qword ptr [rbp-5224], rax
  mov rdi, rax
  call rt_strPack
  mov qword ptr [rbp-5232], rax
  mov rdi, [rbp-5200]
  mov rsi, rax
  call rt_str_concat
  mov qword ptr [rbp-5240], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-5248], rax
  mov rdx, rax
  mov qword ptr [rdx], 38
  mov rax, [rbp-5240]
  mov rdx, [rbp-5248]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-5256], rdx
  call rt_alloc16
  mov qword ptr [rbp-5264], rax
  mov rdx, rax
  mov qword ptr [rdx], 5
  mov qword ptr [rbp-5272], rdx
  mov rax, 0
  mov r11, 8
  mov r10, 0
  mov r8, 2
  add r10, r8
  imul r11, r10
  sub rax, r11
  mov qword ptr [rbp-5280], rax
  call rt_alloc32
  mov qword ptr [rbp-5288], rax
  mov rdx, rax
  mov qword ptr [rdx], 2
  mov rax, [rbp-5272]
  mov rdx, [rbp-5288]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-5280]
  mov rdx, [rbp-5288]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-5296], rdx
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-5304], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-5312], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-5304]
  mov rdx, [rbp-5312]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-5320], rdx
  call rt_alloc32
  mov qword ptr [rbp-5328], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-5296]
  mov rdx, [rbp-5328]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-5320]
  mov rdx, [rbp-5328]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-5336], rdx
  call rt_alloc16
  mov qword ptr [rbp-5344], rax
  mov rdx, rax
  mov qword ptr [rdx], 4
  mov qword ptr [rbp-5352], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-5360], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-5352]
  mov rdx, [rbp-5360]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-5368], rdx
  call rt_alloc16
  mov qword ptr [rbp-5376], rax
  mov rdx, rax
  mov qword ptr [rdx], 5
  mov qword ptr [rbp-5384], rdx
  mov rax, 0
  mov r11, 8
  mov r10, 4
  mov r8, 2
  add r10, r8
  imul r11, r10
  sub rax, r11
  mov qword ptr [rbp-5392], rax
  call rt_alloc32
  mov qword ptr [rbp-5400], rax
  mov rdx, rax
  mov qword ptr [rdx], 2
  mov rax, [rbp-5384]
  mov rdx, [rbp-5400]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-5392]
  mov rdx, [rbp-5400]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-5408], rdx
  call rt_alloc32
  mov qword ptr [rbp-5416], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-5368]
  mov rdx, [rbp-5416]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-5408]
  mov rdx, [rbp-5416]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-5424], rdx
  call rt_alloc16
  mov qword ptr [rbp-5432], rax
  mov rdx, rax
  mov qword ptr [rdx], 3
  mov qword ptr [rbp-5440], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-5448], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-5440]
  mov rdx, [rbp-5448]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-5456], rdx
  call rt_alloc16
  mov qword ptr [rbp-5464], rax
  mov rdx, rax
  mov qword ptr [rdx], 5
  mov qword ptr [rbp-5472], rdx
  mov rax, 0
  mov r11, 8
  mov r10, 0
  mov r8, 2
  add r10, r8
  imul r11, r10
  sub rax, r11
  mov qword ptr [rbp-5480], rax
  call rt_alloc32
  mov qword ptr [rbp-5488], rax
  mov rdx, rax
  mov qword ptr [rdx], 2
  mov rax, [rbp-5472]
  mov rdx, [rbp-5488]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-5480]
  mov rdx, [rbp-5488]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-5496], rdx
  call rt_alloc32
  mov qword ptr [rbp-5504], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-5456]
  mov rdx, [rbp-5504]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-5496]
  mov rdx, [rbp-5504]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-5512], rdx
  lea rax, [rip + .Llit_72]
  mov qword ptr [rbp-5520], rax
  lea rax, [rip + .Llit_110]
  mov qword ptr [rbp-5528], rax
  mov rdi, rax
  call rt_strUnpack
  mov qword ptr [rbp-5536], rax
  mov rdi, rax
  call vuna_Base_x46_Data_x46_List_x46_concatMap_x36_s9180
  mov qword ptr [rbp-5544], rax
  mov rdi, rax
  call rt_strPack
  mov qword ptr [rbp-5552], rax
  mov rdi, [rbp-5520]
  mov rsi, rax
  call rt_str_concat
  mov qword ptr [rbp-5560], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-5568], rax
  mov rdx, rax
  mov qword ptr [rdx], 38
  mov rax, [rbp-5560]
  mov rdx, [rbp-5568]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-5576], rdx
  call rt_alloc16
  mov qword ptr [rbp-5584], rax
  mov rdx, rax
  mov qword ptr [rdx], 5
  mov qword ptr [rbp-5592], rdx
  mov rax, 0
  mov r11, 8
  mov r10, 0
  mov r8, 2
  add r10, r8
  imul r11, r10
  sub rax, r11
  mov qword ptr [rbp-5600], rax
  call rt_alloc32
  mov qword ptr [rbp-5608], rax
  mov rdx, rax
  mov qword ptr [rdx], 2
  mov rax, [rbp-5592]
  mov rdx, [rbp-5608]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-5600]
  mov rdx, [rbp-5608]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-5616], rdx
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-5624], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-5632], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-5624]
  mov rdx, [rbp-5632]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-5640], rdx
  call rt_alloc32
  mov qword ptr [rbp-5648], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-5616]
  mov rdx, [rbp-5648]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-5640]
  mov rdx, [rbp-5648]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-5656], rdx
  call rt_alloc16
  mov qword ptr [rbp-5664], rax
  mov rdx, rax
  mov qword ptr [rdx], 5
  mov qword ptr [rbp-5672], rdx
  mov rax, 0
  mov r11, 8
  mov r10, 5
  mov r8, 2
  add r10, r8
  imul r11, r10
  sub rax, r11
  mov qword ptr [rbp-5680], rax
  call rt_alloc32
  mov qword ptr [rbp-5688], rax
  mov rdx, rax
  mov qword ptr [rdx], 2
  mov rax, [rbp-5672]
  mov rdx, [rbp-5688]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-5680]
  mov rdx, [rbp-5688]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-5696], rdx
  mov rax, 0
  mov qword ptr [rbp-5704], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-5712], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-5704]
  mov rdx, [rbp-5712]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-5720], rdx
  call rt_alloc32
  mov qword ptr [rbp-5728], rax
  mov rdx, rax
  mov qword ptr [rdx], 23
  mov rax, [rbp-5696]
  mov rdx, [rbp-5728]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-5720]
  mov rdx, [rbp-5728]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-5736], rdx
  lea rax, [rip + .Llit_85]
  mov qword ptr [rbp-5744], rax
  lea rax, [rip + .Llit_130]
  mov qword ptr [rbp-5752], rax
  call rt_alloc32
  mov qword ptr [rbp-5760], rax
  mov rdx, rax
  mov qword ptr [rdx], 37
  mov rax, [rbp-5744]
  mov rdx, [rbp-5760]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-5752]
  mov rdx, [rbp-5760]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-5768], rdx
  call rt_alloc16
  mov qword ptr [rbp-5776], rax
  mov rdx, rax
  mov qword ptr [rdx], 4
  mov qword ptr [rbp-5784], rdx
  lea rax, [rip + .Llit_40]
  mov qword ptr [rbp-5792], rax
  lea rax, [rip + .Llit_59]
  mov qword ptr [rbp-5800], rax
  mov rdi, rax
  call rt_strUnpack
  mov qword ptr [rbp-5808], rax
  mov rdi, rax
  call vuna_Base_x46_Data_x46_List_x46_concatMap_x36_s9180
  mov qword ptr [rbp-5816], rax
  mov rdi, rax
  call rt_strPack
  mov qword ptr [rbp-5824], rax
  mov rdi, [rbp-5792]
  mov rsi, rax
  call rt_str_concat
  mov qword ptr [rbp-5832], rax
  call rt_alloc32
  mov qword ptr [rbp-5840], rax
  mov rdx, rax
  mov qword ptr [rdx], 18
  mov rax, [rbp-5784]
  mov rdx, [rbp-5840]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-5832]
  mov rdx, [rbp-5840]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-5848], rdx
  call rt_alloc16
  mov qword ptr [rbp-5856], rax
  mov rdx, rax
  mov qword ptr [rdx], 3
  mov qword ptr [rbp-5864], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-5872], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-5864]
  mov rdx, [rbp-5872]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-5880], rdx
  call rt_alloc16
  mov qword ptr [rbp-5888], rax
  mov rdx, rax
  mov qword ptr [rdx], 5
  mov qword ptr [rbp-5896], rdx
  mov rax, 0
  mov r11, 8
  mov r10, 0
  mov r8, 2
  add r10, r8
  imul r11, r10
  sub rax, r11
  mov qword ptr [rbp-5904], rax
  call rt_alloc32
  mov qword ptr [rbp-5912], rax
  mov rdx, rax
  mov qword ptr [rdx], 2
  mov rax, [rbp-5896]
  mov rdx, [rbp-5912]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-5904]
  mov rdx, [rbp-5912]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-5920], rdx
  call rt_alloc32
  mov qword ptr [rbp-5928], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-5880]
  mov rdx, [rbp-5928]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-5920]
  mov rdx, [rbp-5928]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-5936], rdx
  call rt_alloc16
  mov qword ptr [rbp-5944], rax
  mov rdx, rax
  mov qword ptr [rdx], 2
  mov qword ptr [rbp-5952], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-5960], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-5952]
  mov rdx, [rbp-5960]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-5968], rdx
  mov rax, [rip + rt_caf_Vuna_x46_Target_x46_Native_x46_ObsRuntime_x46_obsLineBytes]
  mov qword ptr [rbp-5976], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-5984], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-5976]
  mov rdx, [rbp-5984]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-5992], rdx
  call rt_alloc32
  mov qword ptr [rbp-6000], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-5968]
  mov rdx, [rbp-6000]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-5992]
  mov rdx, [rbp-6000]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-6008], rdx
  lea rax, [rip + .Llit_72]
  mov qword ptr [rbp-6016], rax
  lea rax, [rip + .Llit_107]
  mov qword ptr [rbp-6024], rax
  mov rdi, rax
  call rt_strUnpack
  mov qword ptr [rbp-6032], rax
  mov rdi, rax
  call vuna_Base_x46_Data_x46_List_x46_concatMap_x36_s9180
  mov qword ptr [rbp-6040], rax
  mov rdi, rax
  call rt_strPack
  mov qword ptr [rbp-6048], rax
  mov rdi, [rbp-6016]
  mov rsi, rax
  call rt_str_concat
  mov qword ptr [rbp-6056], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-6064], rax
  mov rdx, rax
  mov qword ptr [rdx], 38
  mov rax, [rbp-6056]
  mov rdx, [rbp-6064]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-6072], rdx
  call rt_alloc16
  mov qword ptr [rbp-6080], rax
  mov rdx, rax
  mov qword ptr [rdx], 5
  mov qword ptr [rbp-6088], rdx
  mov rax, 0
  mov r11, 8
  mov r10, 0
  mov r8, 2
  add r10, r8
  imul r11, r10
  sub rax, r11
  mov qword ptr [rbp-6096], rax
  call rt_alloc32
  mov qword ptr [rbp-6104], rax
  mov rdx, rax
  mov qword ptr [rdx], 2
  mov rax, [rbp-6088]
  mov rdx, [rbp-6104]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-6096]
  mov rdx, [rbp-6104]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-6112], rdx
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-6120], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-6128], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-6120]
  mov rdx, [rbp-6128]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-6136], rdx
  call rt_alloc32
  mov qword ptr [rbp-6144], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-6112]
  mov rdx, [rbp-6144]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-6136]
  mov rdx, [rbp-6144]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-6152], rdx
  call rt_alloc16
  mov qword ptr [rbp-6160], rax
  mov rdx, rax
  mov qword ptr [rdx], 4
  mov qword ptr [rbp-6168], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-6176], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-6168]
  mov rdx, [rbp-6176]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-6184], rdx
  call rt_alloc16
  mov qword ptr [rbp-6192], rax
  mov rdx, rax
  mov qword ptr [rdx], 5
  mov qword ptr [rbp-6200], rdx
  mov rax, 0
  mov r11, 8
  mov r10, 5
  mov r8, 2
  add r10, r8
  imul r11, r10
  sub rax, r11
  mov qword ptr [rbp-6208], rax
  call rt_alloc32
  mov qword ptr [rbp-6216], rax
  mov rdx, rax
  mov qword ptr [rdx], 2
  mov rax, [rbp-6200]
  mov rdx, [rbp-6216]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-6208]
  mov rdx, [rbp-6216]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-6224], rdx
  call rt_alloc32
  mov qword ptr [rbp-6232], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-6184]
  mov rdx, [rbp-6232]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-6224]
  mov rdx, [rbp-6232]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-6240], rdx
  lea rax, [rip + .Llit_72]
  mov qword ptr [rbp-6248], rax
  lea rax, [rip + .Llit_121]
  mov qword ptr [rbp-6256], rax
  mov rdi, rax
  call rt_strUnpack
  mov qword ptr [rbp-6264], rax
  mov rdi, rax
  call vuna_Base_x46_Data_x46_List_x46_concatMap_x36_s9180
  mov qword ptr [rbp-6272], rax
  mov rdi, rax
  call rt_strPack
  mov qword ptr [rbp-6280], rax
  mov rdi, [rbp-6248]
  mov rsi, rax
  call rt_str_concat
  mov qword ptr [rbp-6288], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-6296], rax
  mov rdx, rax
  mov qword ptr [rdx], 38
  mov rax, [rbp-6288]
  mov rdx, [rbp-6296]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-6304], rdx
  call rt_alloc16
  mov qword ptr [rbp-6312], rax
  mov rdx, rax
  mov qword ptr [rdx], 5
  mov qword ptr [rbp-6320], rdx
  mov rax, 0
  mov r11, 8
  mov r10, 0
  mov r8, 2
  add r10, r8
  imul r11, r10
  sub rax, r11
  mov qword ptr [rbp-6328], rax
  call rt_alloc32
  mov qword ptr [rbp-6336], rax
  mov rdx, rax
  mov qword ptr [rdx], 2
  mov rax, [rbp-6320]
  mov rdx, [rbp-6336]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-6328]
  mov rdx, [rbp-6336]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-6344], rdx
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-6352], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-6360], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-6352]
  mov rdx, [rbp-6360]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-6368], rdx
  call rt_alloc32
  mov qword ptr [rbp-6376], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-6344]
  mov rdx, [rbp-6376]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-6368]
  mov rdx, [rbp-6376]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-6384], rdx
  call rt_alloc16
  mov qword ptr [rbp-6392], rax
  mov rdx, rax
  mov qword ptr [rdx], 4
  mov qword ptr [rbp-6400], rdx
  lea rax, [rip + .Llit_40]
  mov qword ptr [rbp-6408], rax
  lea rax, [rip + .Llit_60]
  mov qword ptr [rbp-6416], rax
  mov rdi, rax
  call rt_strUnpack
  mov qword ptr [rbp-6424], rax
  mov rdi, rax
  call vuna_Base_x46_Data_x46_List_x46_concatMap_x36_s9180
  mov qword ptr [rbp-6432], rax
  mov rdi, rax
  call rt_strPack
  mov qword ptr [rbp-6440], rax
  mov rdi, [rbp-6408]
  mov rsi, rax
  call rt_str_concat
  mov qword ptr [rbp-6448], rax
  call rt_alloc32
  mov qword ptr [rbp-6456], rax
  mov rdx, rax
  mov qword ptr [rdx], 18
  mov rax, [rbp-6400]
  mov rdx, [rbp-6456]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-6448]
  mov rdx, [rbp-6456]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-6464], rdx
  call rt_alloc16
  mov qword ptr [rbp-6472], rax
  mov rdx, rax
  mov qword ptr [rdx], 3
  mov qword ptr [rbp-6480], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-6488], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-6480]
  mov rdx, [rbp-6488]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-6496], rdx
  call rt_alloc16
  mov qword ptr [rbp-6504], rax
  mov rdx, rax
  mov qword ptr [rdx], 5
  mov qword ptr [rbp-6512], rdx
  mov rax, 0
  mov r11, 8
  mov r10, 0
  mov r8, 2
  add r10, r8
  imul r11, r10
  sub rax, r11
  mov qword ptr [rbp-6520], rax
  call rt_alloc32
  mov qword ptr [rbp-6528], rax
  mov rdx, rax
  mov qword ptr [rdx], 2
  mov rax, [rbp-6512]
  mov rdx, [rbp-6528]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-6520]
  mov rdx, [rbp-6528]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-6536], rdx
  call rt_alloc32
  mov qword ptr [rbp-6544], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-6496]
  mov rdx, [rbp-6544]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-6536]
  mov rdx, [rbp-6544]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-6552], rdx
  call rt_alloc16
  mov qword ptr [rbp-6560], rax
  mov rdx, rax
  mov qword ptr [rdx], 2
  mov qword ptr [rbp-6568], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-6576], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-6568]
  mov rdx, [rbp-6576]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-6584], rdx
  mov rax, [rip + rt_caf_Vuna_x46_Target_x46_Native_x46_ObsRuntime_x46_obsLineBytes]
  mov qword ptr [rbp-6592], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-6600], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-6592]
  mov rdx, [rbp-6600]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-6608], rdx
  call rt_alloc32
  mov qword ptr [rbp-6616], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-6584]
  mov rdx, [rbp-6616]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-6608]
  mov rdx, [rbp-6616]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-6624], rdx
  lea rax, [rip + .Llit_72]
  mov qword ptr [rbp-6632], rax
  lea rax, [rip + .Llit_107]
  mov qword ptr [rbp-6640], rax
  mov rdi, rax
  call rt_strUnpack
  mov qword ptr [rbp-6648], rax
  mov rdi, rax
  call vuna_Base_x46_Data_x46_List_x46_concatMap_x36_s9180
  mov qword ptr [rbp-6656], rax
  mov rdi, rax
  call rt_strPack
  mov qword ptr [rbp-6664], rax
  mov rdi, [rbp-6632]
  mov rsi, rax
  call rt_str_concat
  mov qword ptr [rbp-6672], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-6680], rax
  mov rdx, rax
  mov qword ptr [rdx], 38
  mov rax, [rbp-6672]
  mov rdx, [rbp-6680]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-6688], rdx
  call rt_alloc16
  mov qword ptr [rbp-6696], rax
  mov rdx, rax
  mov qword ptr [rdx], 4
  mov qword ptr [rbp-6704], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-6712], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-6704]
  mov rdx, [rbp-6712]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-6720], rdx
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-6728], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-6736], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-6728]
  mov rdx, [rbp-6736]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-6744], rdx
  call rt_alloc32
  mov qword ptr [rbp-6752], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-6720]
  mov rdx, [rbp-6752]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-6744]
  mov rdx, [rbp-6752]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-6760], rdx
  lea rax, [rip + .Llit_72]
  mov qword ptr [rbp-6768], rax
  lea rax, [rip + .Llit_71]
  mov qword ptr [rbp-6776], rax
  mov rdi, rax
  call rt_strUnpack
  mov qword ptr [rbp-6784], rax
  mov rdi, rax
  call vuna_Base_x46_Data_x46_List_x46_concatMap_x36_s9180
  mov qword ptr [rbp-6792], rax
  mov rdi, rax
  call rt_strPack
  mov qword ptr [rbp-6800], rax
  mov rdi, [rbp-6768]
  mov rsi, rax
  call rt_str_concat
  mov qword ptr [rbp-6808], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-6816], rax
  mov rdx, rax
  mov qword ptr [rdx], 38
  mov rax, [rbp-6808]
  mov rdx, [rbp-6816]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-6824], rdx
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-6832], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-6840], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-6832]
  mov rdx, [rbp-6840]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-6848], rdx
  mov rax, 0
  mov qword ptr [rbp-6856], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-6864], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-6856]
  mov rdx, [rbp-6864]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-6872], rdx
  call rt_alloc32
  mov qword ptr [rbp-6880], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-6848]
  mov rdx, [rbp-6880]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-6872]
  mov rdx, [rbp-6880]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-6888], rdx
  call rt_alloc16
  mov qword ptr [rbp-6896], rax
  mov rdx, rax
  mov qword ptr [rdx], 55
  mov qword ptr [rbp-6904], rdx
  lea rax, [rip + .Llit_130]
  mov qword ptr [rbp-6912], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-6920], rax
  mov rdx, rax
  mov qword ptr [rdx], 34
  mov rax, [rbp-6912]
  mov rdx, [rbp-6920]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-6928], rdx
  call rt_alloc16
  mov qword ptr [rbp-6936], rax
  mov rdx, rax
  mov qword ptr [rdx], 4
  mov qword ptr [rbp-6944], rdx
  lea rax, [rip + .Llit_40]
  mov qword ptr [rbp-6952], rax
  lea rax, [rip + .Llit_58]
  mov qword ptr [rbp-6960], rax
  mov rdi, rax
  call rt_strUnpack
  mov qword ptr [rbp-6968], rax
  mov rdi, rax
  call vuna_Base_x46_Data_x46_List_x46_concatMap_x36_s9180
  mov qword ptr [rbp-6976], rax
  mov rdi, rax
  call rt_strPack
  mov qword ptr [rbp-6984], rax
  mov rdi, [rbp-6952]
  mov rsi, rax
  call rt_str_concat
  mov qword ptr [rbp-6992], rax
  call rt_alloc32
  mov qword ptr [rbp-7000], rax
  mov rdx, rax
  mov qword ptr [rdx], 18
  mov rax, [rbp-6944]
  mov rdx, [rbp-7000]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-6992]
  mov rdx, [rbp-7000]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-7008], rdx
  call rt_alloc16
  mov qword ptr [rbp-7016], rax
  mov rdx, rax
  mov qword ptr [rdx], 3
  mov qword ptr [rbp-7024], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-7032], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-7024]
  mov rdx, [rbp-7032]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-7040], rdx
  call rt_alloc16
  mov qword ptr [rbp-7048], rax
  mov rdx, rax
  mov qword ptr [rdx], 5
  mov qword ptr [rbp-7056], rdx
  mov rax, 0
  mov r11, 8
  mov r10, 0
  mov r8, 2
  add r10, r8
  imul r11, r10
  sub rax, r11
  mov qword ptr [rbp-7064], rax
  call rt_alloc32
  mov qword ptr [rbp-7072], rax
  mov rdx, rax
  mov qword ptr [rdx], 2
  mov rax, [rbp-7056]
  mov rdx, [rbp-7072]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-7064]
  mov rdx, [rbp-7072]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-7080], rdx
  call rt_alloc32
  mov qword ptr [rbp-7088], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-7040]
  mov rdx, [rbp-7088]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-7080]
  mov rdx, [rbp-7088]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-7096], rdx
  call rt_alloc16
  mov qword ptr [rbp-7104], rax
  mov rdx, rax
  mov qword ptr [rdx], 2
  mov qword ptr [rbp-7112], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-7120], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-7112]
  mov rdx, [rbp-7120]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-7128], rdx
  mov rax, [rip + rt_caf_Vuna_x46_Target_x46_Native_x46_ObsRuntime_x46_obsLineBytes]
  mov qword ptr [rbp-7136], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-7144], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-7136]
  mov rdx, [rbp-7144]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-7152], rdx
  call rt_alloc32
  mov qword ptr [rbp-7160], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-7128]
  mov rdx, [rbp-7160]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-7152]
  mov rdx, [rbp-7160]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-7168], rdx
  lea rax, [rip + .Llit_72]
  mov qword ptr [rbp-7176], rax
  lea rax, [rip + .Llit_107]
  mov qword ptr [rbp-7184], rax
  mov rdi, rax
  call rt_strUnpack
  mov qword ptr [rbp-7192], rax
  mov rdi, rax
  call vuna_Base_x46_Data_x46_List_x46_concatMap_x36_s9180
  mov qword ptr [rbp-7200], rax
  mov rdi, rax
  call rt_strPack
  mov qword ptr [rbp-7208], rax
  mov rdi, [rbp-7176]
  mov rsi, rax
  call rt_str_concat
  mov qword ptr [rbp-7216], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-7224], rax
  mov rdx, rax
  mov qword ptr [rdx], 38
  mov rax, [rbp-7216]
  mov rdx, [rbp-7224]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-7232], rdx
  call rt_alloc16
  mov qword ptr [rbp-7240], rax
  mov rdx, rax
  mov qword ptr [rdx], 4
  mov qword ptr [rbp-7248], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-7256], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-7248]
  mov rdx, [rbp-7256]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-7264], rdx
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-7272], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-7280], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-7272]
  mov rdx, [rbp-7280]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-7288], rdx
  call rt_alloc32
  mov qword ptr [rbp-7296], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-7264]
  mov rdx, [rbp-7296]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-7288]
  mov rdx, [rbp-7296]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-7304], rdx
  lea rax, [rip + .Llit_72]
  mov qword ptr [rbp-7312], rax
  lea rax, [rip + .Llit_71]
  mov qword ptr [rbp-7320], rax
  mov rdi, rax
  call rt_strUnpack
  mov qword ptr [rbp-7328], rax
  mov rdi, rax
  call vuna_Base_x46_Data_x46_List_x46_concatMap_x36_s9180
  mov qword ptr [rbp-7336], rax
  mov rdi, rax
  call rt_strPack
  mov qword ptr [rbp-7344], rax
  mov rdi, [rbp-7312]
  mov rsi, rax
  call rt_str_concat
  mov qword ptr [rbp-7352], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-7360], rax
  mov rdx, rax
  mov qword ptr [rdx], 38
  mov rax, [rbp-7352]
  mov rdx, [rbp-7360]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-7368], rdx
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-7376], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-7384], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-7376]
  mov rdx, [rbp-7384]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-7392], rdx
  mov rax, 0
  mov qword ptr [rbp-7400], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-7408], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-7400]
  mov rdx, [rbp-7408]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-7416], rdx
  call rt_alloc32
  mov qword ptr [rbp-7424], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-7392]
  mov rdx, [rbp-7424]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-7416]
  mov rdx, [rbp-7424]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-7432], rdx
  call rt_alloc16
  mov qword ptr [rbp-7440], rax
  mov rdx, rax
  mov qword ptr [rdx], 55
  mov qword ptr [rbp-7448], rdx
  lea rax, [rip + .Llit_128]
  mov qword ptr [rbp-7456], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-7464], rax
  mov rdx, rax
  mov qword ptr [rdx], 34
  mov rax, [rbp-7456]
  mov rdx, [rbp-7464]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-7472], rdx
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-7480], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-7488], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-7480]
  mov rdx, [rbp-7488]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-7496], rdx
  mov rax, 0
  mov qword ptr [rbp-7504], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-7512], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-7504]
  mov rdx, [rbp-7512]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-7520], rdx
  call rt_alloc32
  mov qword ptr [rbp-7528], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-7496]
  mov rdx, [rbp-7528]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-7520]
  mov rdx, [rbp-7528]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-7536], rdx
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-7544], rax
  call rt_alloc32
  mov qword ptr [rbp-7552], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-7536]
  mov rdx, [rbp-7552]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-7544]
  mov rdx, [rbp-7552]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-7560], rdx
  call rt_alloc32
  mov qword ptr [rbp-7568], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-7472]
  mov rdx, [rbp-7568]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-7560]
  mov rdx, [rbp-7568]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-7576], rdx
  call rt_alloc32
  mov qword ptr [rbp-7584], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-7448]
  mov rdx, [rbp-7584]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-7576]
  mov rdx, [rbp-7584]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-7592], rdx
  call rt_alloc32
  mov qword ptr [rbp-7600], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-7432]
  mov rdx, [rbp-7600]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-7592]
  mov rdx, [rbp-7600]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-7608], rdx
  call rt_alloc32
  mov qword ptr [rbp-7616], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-7368]
  mov rdx, [rbp-7616]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-7608]
  mov rdx, [rbp-7616]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-7624], rdx
  call rt_alloc32
  mov qword ptr [rbp-7632], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-7304]
  mov rdx, [rbp-7632]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-7624]
  mov rdx, [rbp-7632]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-7640], rdx
  call rt_alloc32
  mov qword ptr [rbp-7648], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-7232]
  mov rdx, [rbp-7648]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-7640]
  mov rdx, [rbp-7648]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-7656], rdx
  call rt_alloc32
  mov qword ptr [rbp-7664], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-7168]
  mov rdx, [rbp-7664]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-7656]
  mov rdx, [rbp-7664]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-7672], rdx
  call rt_alloc32
  mov qword ptr [rbp-7680], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-7096]
  mov rdx, [rbp-7680]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-7672]
  mov rdx, [rbp-7680]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-7688], rdx
  call rt_alloc32
  mov qword ptr [rbp-7696], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-7008]
  mov rdx, [rbp-7696]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-7688]
  mov rdx, [rbp-7696]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-7704], rdx
  call rt_alloc32
  mov qword ptr [rbp-7712], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-6928]
  mov rdx, [rbp-7712]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-7704]
  mov rdx, [rbp-7712]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-7720], rdx
  call rt_alloc32
  mov qword ptr [rbp-7728], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-6904]
  mov rdx, [rbp-7728]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-7720]
  mov rdx, [rbp-7728]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-7736], rdx
  call rt_alloc32
  mov qword ptr [rbp-7744], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-6888]
  mov rdx, [rbp-7744]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-7736]
  mov rdx, [rbp-7744]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-7752], rdx
  call rt_alloc32
  mov qword ptr [rbp-7760], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-6824]
  mov rdx, [rbp-7760]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-7752]
  mov rdx, [rbp-7760]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-7768], rdx
  call rt_alloc32
  mov qword ptr [rbp-7776], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-6760]
  mov rdx, [rbp-7776]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-7768]
  mov rdx, [rbp-7776]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-7784], rdx
  call rt_alloc32
  mov qword ptr [rbp-7792], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-6688]
  mov rdx, [rbp-7792]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-7784]
  mov rdx, [rbp-7792]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-7800], rdx
  call rt_alloc32
  mov qword ptr [rbp-7808], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-6624]
  mov rdx, [rbp-7808]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-7800]
  mov rdx, [rbp-7808]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-7816], rdx
  call rt_alloc32
  mov qword ptr [rbp-7824], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-6552]
  mov rdx, [rbp-7824]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-7816]
  mov rdx, [rbp-7824]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-7832], rdx
  call rt_alloc32
  mov qword ptr [rbp-7840], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-6464]
  mov rdx, [rbp-7840]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-7832]
  mov rdx, [rbp-7840]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-7848], rdx
  call rt_alloc32
  mov qword ptr [rbp-7856], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-6384]
  mov rdx, [rbp-7856]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-7848]
  mov rdx, [rbp-7856]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-7864], rdx
  call rt_alloc32
  mov qword ptr [rbp-7872], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-6304]
  mov rdx, [rbp-7872]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-7864]
  mov rdx, [rbp-7872]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-7880], rdx
  call rt_alloc32
  mov qword ptr [rbp-7888], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-6240]
  mov rdx, [rbp-7888]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-7880]
  mov rdx, [rbp-7888]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-7896], rdx
  call rt_alloc32
  mov qword ptr [rbp-7904], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-6152]
  mov rdx, [rbp-7904]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-7896]
  mov rdx, [rbp-7904]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-7912], rdx
  call rt_alloc32
  mov qword ptr [rbp-7920], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-6072]
  mov rdx, [rbp-7920]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-7912]
  mov rdx, [rbp-7920]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-7928], rdx
  call rt_alloc32
  mov qword ptr [rbp-7936], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-6008]
  mov rdx, [rbp-7936]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-7928]
  mov rdx, [rbp-7936]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-7944], rdx
  call rt_alloc32
  mov qword ptr [rbp-7952], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-5936]
  mov rdx, [rbp-7952]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-7944]
  mov rdx, [rbp-7952]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-7960], rdx
  call rt_alloc32
  mov qword ptr [rbp-7968], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-5848]
  mov rdx, [rbp-7968]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-7960]
  mov rdx, [rbp-7968]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-7976], rdx
  call rt_alloc32
  mov qword ptr [rbp-7984], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-5768]
  mov rdx, [rbp-7984]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-7976]
  mov rdx, [rbp-7984]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-7992], rdx
  call rt_alloc32
  mov qword ptr [rbp-8000], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-5736]
  mov rdx, [rbp-8000]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-7992]
  mov rdx, [rbp-8000]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-8008], rdx
  call rt_alloc32
  mov qword ptr [rbp-8016], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-5656]
  mov rdx, [rbp-8016]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-8008]
  mov rdx, [rbp-8016]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-8024], rdx
  call rt_alloc32
  mov qword ptr [rbp-8032], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-5576]
  mov rdx, [rbp-8032]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-8024]
  mov rdx, [rbp-8032]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-8040], rdx
  call rt_alloc32
  mov qword ptr [rbp-8048], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-5512]
  mov rdx, [rbp-8048]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-8040]
  mov rdx, [rbp-8048]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-8056], rdx
  call rt_alloc32
  mov qword ptr [rbp-8064], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-5424]
  mov rdx, [rbp-8064]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-8056]
  mov rdx, [rbp-8064]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-8072], rdx
  call rt_alloc32
  mov qword ptr [rbp-8080], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-5336]
  mov rdx, [rbp-8080]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-8072]
  mov rdx, [rbp-8080]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-8088], rdx
  call rt_alloc32
  mov qword ptr [rbp-8096], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-5256]
  mov rdx, [rbp-8096]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-8088]
  mov rdx, [rbp-8096]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-8104], rdx
  call rt_alloc32
  mov qword ptr [rbp-8112], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-5192]
  mov rdx, [rbp-8112]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-8104]
  mov rdx, [rbp-8112]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-8120], rdx
  call rt_alloc32
  mov qword ptr [rbp-8128], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-5120]
  mov rdx, [rbp-8128]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-8120]
  mov rdx, [rbp-8128]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-8136], rdx
  call rt_alloc32
  mov qword ptr [rbp-8144], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-5032]
  mov rdx, [rbp-8144]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-8136]
  mov rdx, [rbp-8144]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-8152], rdx
  call rt_alloc32
  mov qword ptr [rbp-8160], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-4952]
  mov rdx, [rbp-8160]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-8152]
  mov rdx, [rbp-8160]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-8168], rdx
  call rt_alloc32
  mov qword ptr [rbp-8176], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-4872]
  mov rdx, [rbp-8176]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-8168]
  mov rdx, [rbp-8176]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-8184], rdx
  call rt_alloc32
  mov qword ptr [rbp-8192], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-4808]
  mov rdx, [rbp-8192]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-8184]
  mov rdx, [rbp-8192]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-8200], rdx
  call rt_alloc32
  mov qword ptr [rbp-8208], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-4720]
  mov rdx, [rbp-8208]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-8200]
  mov rdx, [rbp-8208]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-8216], rdx
  call rt_alloc32
  mov qword ptr [rbp-8224], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-4640]
  mov rdx, [rbp-8224]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-8216]
  mov rdx, [rbp-8224]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-8232], rdx
  call rt_alloc32
  mov qword ptr [rbp-8240], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-4576]
  mov rdx, [rbp-8240]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-8232]
  mov rdx, [rbp-8240]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-8248], rdx
  call rt_alloc32
  mov qword ptr [rbp-8256], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-4504]
  mov rdx, [rbp-8256]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-8248]
  mov rdx, [rbp-8256]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-8264], rdx
  call rt_alloc32
  mov qword ptr [rbp-8272], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-4416]
  mov rdx, [rbp-8272]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-8264]
  mov rdx, [rbp-8272]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-8280], rdx
  call rt_alloc32
  mov qword ptr [rbp-8288], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-4336]
  mov rdx, [rbp-8288]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-8280]
  mov rdx, [rbp-8288]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-8296], rdx
  call rt_alloc32
  mov qword ptr [rbp-8304], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-4256]
  mov rdx, [rbp-8304]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-8296]
  mov rdx, [rbp-8304]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-8312], rdx
  call rt_alloc32
  mov qword ptr [rbp-8320], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-4192]
  mov rdx, [rbp-8320]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-8312]
  mov rdx, [rbp-8320]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-8328], rdx
  call rt_alloc32
  mov qword ptr [rbp-8336], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-4104]
  mov rdx, [rbp-8336]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-8328]
  mov rdx, [rbp-8336]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-8344], rdx
  call rt_alloc32
  mov qword ptr [rbp-8352], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-4024]
  mov rdx, [rbp-8352]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-8344]
  mov rdx, [rbp-8352]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-8360], rdx
  call rt_alloc32
  mov qword ptr [rbp-8368], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-3960]
  mov rdx, [rbp-8368]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-8360]
  mov rdx, [rbp-8368]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-8376], rdx
  call rt_alloc32
  mov qword ptr [rbp-8384], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-3888]
  mov rdx, [rbp-8384]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-8376]
  mov rdx, [rbp-8384]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-8392], rdx
  call rt_alloc32
  mov qword ptr [rbp-8400], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-3800]
  mov rdx, [rbp-8400]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-8392]
  mov rdx, [rbp-8400]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-8408], rdx
  call rt_alloc32
  mov qword ptr [rbp-8416], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-3720]
  mov rdx, [rbp-8416]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-8408]
  mov rdx, [rbp-8416]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-8424], rdx
  call rt_alloc32
  mov qword ptr [rbp-8432], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-3640]
  mov rdx, [rbp-8432]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-8424]
  mov rdx, [rbp-8432]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-8440], rdx
  call rt_alloc32
  mov qword ptr [rbp-8448], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-3576]
  mov rdx, [rbp-8448]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-8440]
  mov rdx, [rbp-8448]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-8456], rdx
  call rt_alloc32
  mov qword ptr [rbp-8464], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-3488]
  mov rdx, [rbp-8464]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-8456]
  mov rdx, [rbp-8464]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-8472], rdx
  call rt_alloc32
  mov qword ptr [rbp-8480], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-3448]
  mov rdx, [rbp-8480]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-8472]
  mov rdx, [rbp-8480]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-8488], rdx
  call rt_alloc32
  mov qword ptr [rbp-8496], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-3368]
  mov rdx, [rbp-8496]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-8488]
  mov rdx, [rbp-8496]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-8504], rdx
  call rt_alloc32
  mov qword ptr [rbp-8512], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-3304]
  mov rdx, [rbp-8512]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-8504]
  mov rdx, [rbp-8512]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-8520], rdx
  call rt_alloc32
  mov qword ptr [rbp-8528], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-3232]
  mov rdx, [rbp-8528]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-8520]
  mov rdx, [rbp-8528]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-8536], rdx
  call rt_alloc32
  mov qword ptr [rbp-8544], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-3144]
  mov rdx, [rbp-8544]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-8536]
  mov rdx, [rbp-8544]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-8552], rdx
  call rt_alloc32
  mov qword ptr [rbp-8560], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-3064]
  mov rdx, [rbp-8560]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-8552]
  mov rdx, [rbp-8560]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-8568], rdx
  call rt_alloc32
  mov qword ptr [rbp-8576], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-2984]
  mov rdx, [rbp-8576]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-8568]
  mov rdx, [rbp-8576]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-8584], rdx
  call rt_alloc32
  mov qword ptr [rbp-8592], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-2920]
  mov rdx, [rbp-8592]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-8584]
  mov rdx, [rbp-8592]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-8600], rdx
  call rt_alloc32
  mov qword ptr [rbp-8608], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-2832]
  mov rdx, [rbp-8608]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-8600]
  mov rdx, [rbp-8608]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-8616], rdx
  call rt_alloc32
  mov qword ptr [rbp-8624], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-2760]
  mov rdx, [rbp-8624]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-8616]
  mov rdx, [rbp-8624]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-8632], rdx
  call rt_alloc32
  mov qword ptr [rbp-8640], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-2680]
  mov rdx, [rbp-8640]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-8632]
  mov rdx, [rbp-8640]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-8648], rdx
  call rt_alloc32
  mov qword ptr [rbp-8656], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-2616]
  mov rdx, [rbp-8656]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-8648]
  mov rdx, [rbp-8656]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-8664], rdx
  call rt_alloc32
  mov qword ptr [rbp-8672], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-2544]
  mov rdx, [rbp-8672]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-8664]
  mov rdx, [rbp-8672]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-8680], rdx
  call rt_alloc32
  mov qword ptr [rbp-8688], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-2456]
  mov rdx, [rbp-8688]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-8680]
  mov rdx, [rbp-8688]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-8696], rdx
  call rt_alloc32
  mov qword ptr [rbp-8704], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-2376]
  mov rdx, [rbp-8704]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-8696]
  mov rdx, [rbp-8704]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-8712], rdx
  call rt_alloc32
  mov qword ptr [rbp-8720], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-2296]
  mov rdx, [rbp-8720]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-8712]
  mov rdx, [rbp-8720]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-8728], rdx
  call rt_alloc32
  mov qword ptr [rbp-8736], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-2232]
  mov rdx, [rbp-8736]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-8728]
  mov rdx, [rbp-8736]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-8744], rdx
  call rt_alloc32
  mov qword ptr [rbp-8752], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-2144]
  mov rdx, [rbp-8752]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-8744]
  mov rdx, [rbp-8752]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-8760], rdx
  call rt_alloc32
  mov qword ptr [rbp-8768], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-2056]
  mov rdx, [rbp-8768]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-8760]
  mov rdx, [rbp-8768]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-8776], rdx
  call rt_alloc32
  mov qword ptr [rbp-8784], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1976]
  mov rdx, [rbp-8784]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-8776]
  mov rdx, [rbp-8784]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-8792], rdx
  call rt_alloc32
  mov qword ptr [rbp-8800], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1912]
  mov rdx, [rbp-8800]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-8792]
  mov rdx, [rbp-8800]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-8808], rdx
  call rt_alloc32
  mov qword ptr [rbp-8816], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1840]
  mov rdx, [rbp-8816]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-8808]
  mov rdx, [rbp-8816]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-8824], rdx
  call rt_alloc32
  mov qword ptr [rbp-8832], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1800]
  mov rdx, [rbp-8832]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-8824]
  mov rdx, [rbp-8832]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-8840], rdx
  call rt_alloc32
  mov qword ptr [rbp-8848], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1720]
  mov rdx, [rbp-8848]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-8840]
  mov rdx, [rbp-8848]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-8856], rdx
  call rt_alloc32
  mov qword ptr [rbp-8864], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1632]
  mov rdx, [rbp-8864]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-8856]
  mov rdx, [rbp-8864]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-8872], rdx
  call rt_alloc32
  mov qword ptr [rbp-8880], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1608]
  mov rdx, [rbp-8880]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-8872]
  mov rdx, [rbp-8880]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-8888], rdx
  call rt_alloc32
  mov qword ptr [rbp-8896], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1536]
  mov rdx, [rbp-8896]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-8888]
  mov rdx, [rbp-8896]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-8904], rdx
  call rt_alloc32
  mov qword ptr [rbp-8912], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1504]
  mov rdx, [rbp-8912]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-8904]
  mov rdx, [rbp-8912]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-8920], rdx
  call rt_alloc32
  mov qword ptr [rbp-8928], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1432]
  mov rdx, [rbp-8928]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-8920]
  mov rdx, [rbp-8928]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-8936], rdx
  call rt_alloc32
  mov qword ptr [rbp-8944], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1352]
  mov rdx, [rbp-8944]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-8936]
  mov rdx, [rbp-8944]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-8952], rdx
  call rt_alloc32
  mov qword ptr [rbp-8960], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1280]
  mov rdx, [rbp-8960]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-8952]
  mov rdx, [rbp-8960]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-8968], rdx
  call rt_alloc32
  mov qword ptr [rbp-8976], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1216]
  mov rdx, [rbp-8976]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-8968]
  mov rdx, [rbp-8976]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-8984], rdx
  call rt_alloc32
  mov qword ptr [rbp-8992], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1128]
  mov rdx, [rbp-8992]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-8984]
  mov rdx, [rbp-8992]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-9000], rdx
  call rt_alloc32
  mov qword ptr [rbp-9008], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1040]
  mov rdx, [rbp-9008]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-9000]
  mov rdx, [rbp-9008]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-9016], rdx
  call rt_alloc32
  mov qword ptr [rbp-9024], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-952]
  mov rdx, [rbp-9024]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-9016]
  mov rdx, [rbp-9024]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-9032], rdx
  call rt_alloc32
  mov qword ptr [rbp-9040], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-864]
  mov rdx, [rbp-9040]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-9032]
  mov rdx, [rbp-9040]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-9048], rdx
  call rt_alloc32
  mov qword ptr [rbp-9056], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-776]
  mov rdx, [rbp-9056]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-9048]
  mov rdx, [rbp-9056]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-9064], rdx
  call rt_alloc32
  mov qword ptr [rbp-9072], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-688]
  mov rdx, [rbp-9072]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-9064]
  mov rdx, [rbp-9072]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-9080], rdx
  call rt_alloc32
  mov qword ptr [rbp-9088], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-600]
  mov rdx, [rbp-9088]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-9080]
  mov rdx, [rbp-9088]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-9096], rdx
  call rt_alloc32
  mov qword ptr [rbp-9104], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-512]
  mov rdx, [rbp-9104]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-9096]
  mov rdx, [rbp-9104]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-9112], rdx
  call rt_alloc32
  mov qword ptr [rbp-9120], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-440]
  mov rdx, [rbp-9120]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-9112]
  mov rdx, [rbp-9120]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-9128], rdx
  call rt_alloc32
  mov qword ptr [rbp-9136], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-400]
  mov rdx, [rbp-9136]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-9128]
  mov rdx, [rbp-9136]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-9144], rdx
  call rt_alloc32
  mov qword ptr [rbp-9152], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-336]
  mov rdx, [rbp-9152]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-9144]
  mov rdx, [rbp-9152]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-9160], rdx
  call rt_alloc32
  mov qword ptr [rbp-9168], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-272]
  mov rdx, [rbp-9168]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-9160]
  mov rdx, [rbp-9168]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-9176], rdx
  call rt_alloc32
  mov qword ptr [rbp-9184], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-208]
  mov rdx, [rbp-9184]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-9176]
  mov rdx, [rbp-9184]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-9192], rdx
  call rt_alloc32
  mov qword ptr [rbp-9200], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-128]
  mov rdx, [rbp-9200]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-9192]
  mov rdx, [rbp-9200]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-9208], rdx
  call rt_alloc32
  mov qword ptr [rbp-9216], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-96]
  mov rdx, [rbp-9216]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-9208]
  mov rdx, [rbp-9216]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-9224], rax
  mov rdi, [rbp-16]
  mov rsi, [rbp-24]
  mov rdx, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Target_x46_Native_x46_Abi_x46_rtFunc
.globl vuna_Vuna_x46_Target_x46_Native_x46_ObsRuntime_x46_obsSpanFn
vuna_Vuna_x46_Target_x46_Native_x46_ObsRuntime_x46_obsSpanFn:
  push rbp
  mov rbp, rsp
  sub rsp, 2048
  mov qword ptr [rbp-8], 0
  lea rax, [rip + .Llit_131]
  mov qword ptr [rbp-16], rax
  mov rax, 40
  mov qword ptr [rbp-24], rax
  call rt_alloc16
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov qword ptr [rdx], 5
  mov qword ptr [rbp-40], rdx
  mov rax, 0
  mov r11, 8
  mov r10, 0
  mov r8, 2
  add r10, r8
  imul r11, r10
  sub rax, r11
  mov qword ptr [rbp-48], rax
  call rt_alloc32
  mov qword ptr [rbp-56], rax
  mov rdx, rax
  mov qword ptr [rdx], 2
  mov rax, [rbp-40]
  mov rdx, [rbp-56]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-48]
  mov rdx, [rbp-56]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-64], rdx
  call rt_alloc16
  mov qword ptr [rbp-72], rax
  mov rdx, rax
  mov qword ptr [rdx], 2
  mov qword ptr [rbp-80], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-88], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-80]
  mov rdx, [rbp-88]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-96], rdx
  call rt_alloc32
  mov qword ptr [rbp-104], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-64]
  mov rdx, [rbp-104]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-96]
  mov rdx, [rbp-104]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-112], rdx
  call rt_alloc16
  mov qword ptr [rbp-120], rax
  mov rdx, rax
  mov qword ptr [rdx], 5
  mov qword ptr [rbp-128], rdx
  mov rax, 0
  mov r11, 8
  mov r10, 1
  mov r8, 2
  add r10, r8
  imul r11, r10
  sub rax, r11
  mov qword ptr [rbp-136], rax
  call rt_alloc32
  mov qword ptr [rbp-144], rax
  mov rdx, rax
  mov qword ptr [rdx], 2
  mov rax, [rbp-128]
  mov rdx, [rbp-144]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-136]
  mov rdx, [rbp-144]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-152], rdx
  call rt_alloc16
  mov qword ptr [rbp-160], rax
  mov rdx, rax
  mov qword ptr [rdx], 4
  mov qword ptr [rbp-168], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-176], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-168]
  mov rdx, [rbp-176]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-184], rdx
  call rt_alloc32
  mov qword ptr [rbp-192], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-152]
  mov rdx, [rbp-192]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-184]
  mov rdx, [rbp-192]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-200], rdx
  call rt_alloc16
  mov qword ptr [rbp-208], rax
  mov rdx, rax
  mov qword ptr [rdx], 5
  mov qword ptr [rbp-216], rdx
  mov rax, 0
  mov r11, 8
  mov r10, 2
  mov r8, 2
  add r10, r8
  imul r11, r10
  sub rax, r11
  mov qword ptr [rbp-224], rax
  call rt_alloc32
  mov qword ptr [rbp-232], rax
  mov rdx, rax
  mov qword ptr [rdx], 2
  mov rax, [rbp-216]
  mov rdx, [rbp-232]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-224]
  mov rdx, [rbp-232]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-240], rdx
  call rt_alloc16
  mov qword ptr [rbp-248], rax
  mov rdx, rax
  mov qword ptr [rdx], 3
  mov qword ptr [rbp-256], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-264], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-256]
  mov rdx, [rbp-264]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-272], rdx
  call rt_alloc32
  mov qword ptr [rbp-280], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-240]
  mov rdx, [rbp-280]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-272]
  mov rdx, [rbp-280]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-288], rdx
  lea rax, [rip + .Llit_72]
  mov qword ptr [rbp-296], rax
  lea rax, [rip + .Llit_96]
  mov qword ptr [rbp-304], rax
  mov rdi, rax
  call rt_strUnpack
  mov qword ptr [rbp-312], rax
  mov rdi, rax
  call vuna_Base_x46_Data_x46_List_x46_concatMap_x36_s9180
  mov qword ptr [rbp-320], rax
  mov rdi, rax
  call rt_strPack
  mov qword ptr [rbp-328], rax
  mov rdi, [rbp-296]
  mov rsi, rax
  call rt_str_concat
  mov qword ptr [rbp-336], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-344], rax
  mov rdx, rax
  mov qword ptr [rdx], 38
  mov rax, [rbp-336]
  mov rdx, [rbp-344]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-352], rdx
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-360], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-368], rax
  call rt_alloc32
  mov qword ptr [rbp-376], rax
  mov rdx, rax
  mov qword ptr [rdx], 25
  mov rax, [rbp-360]
  mov rdx, [rbp-376]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-368]
  mov rdx, [rbp-376]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-384], rdx
  lea rax, [rip + .Llit_81]
  mov qword ptr [rbp-392], rax
  lea rax, [rip + .Llit_132]
  mov qword ptr [rbp-400], rax
  call rt_alloc32
  mov qword ptr [rbp-408], rax
  mov rdx, rax
  mov qword ptr [rdx], 37
  mov rax, [rbp-392]
  mov rdx, [rbp-408]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-400]
  mov rdx, [rbp-408]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-416], rdx
  call rt_alloc16
  mov qword ptr [rbp-424], rax
  mov rdx, rax
  mov qword ptr [rdx], 4
  mov qword ptr [rbp-432], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-440], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-432]
  mov rdx, [rbp-440]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-448], rdx
  call rt_alloc16
  mov qword ptr [rbp-456], rax
  mov rdx, rax
  mov qword ptr [rdx], 5
  mov qword ptr [rbp-464], rdx
  mov rax, 0
  mov r11, 8
  mov r10, 1
  mov r8, 2
  add r10, r8
  imul r11, r10
  sub rax, r11
  mov qword ptr [rbp-472], rax
  call rt_alloc32
  mov qword ptr [rbp-480], rax
  mov rdx, rax
  mov qword ptr [rdx], 2
  mov rax, [rbp-464]
  mov rdx, [rbp-480]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-472]
  mov rdx, [rbp-480]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-488], rdx
  call rt_alloc32
  mov qword ptr [rbp-496], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-448]
  mov rdx, [rbp-496]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-488]
  mov rdx, [rbp-496]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-504], rdx
  call rt_alloc16
  mov qword ptr [rbp-512], rax
  mov rdx, rax
  mov qword ptr [rdx], 3
  mov qword ptr [rbp-520], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-528], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-520]
  mov rdx, [rbp-528]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-536], rdx
  call rt_alloc16
  mov qword ptr [rbp-544], rax
  mov rdx, rax
  mov qword ptr [rdx], 5
  mov qword ptr [rbp-552], rdx
  mov rax, 0
  mov r11, 8
  mov r10, 2
  mov r8, 2
  add r10, r8
  imul r11, r10
  sub rax, r11
  mov qword ptr [rbp-560], rax
  call rt_alloc32
  mov qword ptr [rbp-568], rax
  mov rdx, rax
  mov qword ptr [rdx], 2
  mov rax, [rbp-552]
  mov rdx, [rbp-568]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-560]
  mov rdx, [rbp-568]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-576], rdx
  call rt_alloc32
  mov qword ptr [rbp-584], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-536]
  mov rdx, [rbp-584]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-576]
  mov rdx, [rbp-584]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-592], rdx
  lea rax, [rip + .Llit_72]
  mov qword ptr [rbp-600], rax
  lea rax, [rip + .Llit_124]
  mov qword ptr [rbp-608], rax
  mov rdi, rax
  call rt_strUnpack
  mov qword ptr [rbp-616], rax
  mov rdi, rax
  call vuna_Base_x46_Data_x46_List_x46_concatMap_x36_s9180
  mov qword ptr [rbp-624], rax
  mov rdi, rax
  call rt_strPack
  mov qword ptr [rbp-632], rax
  mov rdi, [rbp-600]
  mov rsi, rax
  call rt_str_concat
  mov qword ptr [rbp-640], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-648], rax
  mov rdx, rax
  mov qword ptr [rdx], 38
  mov rax, [rbp-640]
  mov rdx, [rbp-648]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-656], rdx
  call rt_alloc16
  mov qword ptr [rbp-664], rax
  mov rdx, rax
  mov qword ptr [rdx], 5
  mov qword ptr [rbp-672], rdx
  mov rax, 0
  mov r11, 8
  mov r10, 3
  mov r8, 2
  add r10, r8
  imul r11, r10
  sub rax, r11
  mov qword ptr [rbp-680], rax
  call rt_alloc32
  mov qword ptr [rbp-688], rax
  mov rdx, rax
  mov qword ptr [rdx], 2
  mov rax, [rbp-672]
  mov rdx, [rbp-688]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-680]
  mov rdx, [rbp-688]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-696], rdx
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-704], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-712], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-704]
  mov rdx, [rbp-712]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-720], rdx
  call rt_alloc32
  mov qword ptr [rbp-728], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-696]
  mov rdx, [rbp-728]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-720]
  mov rdx, [rbp-728]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-736], rdx
  call rt_alloc16
  mov qword ptr [rbp-744], rax
  mov rdx, rax
  mov qword ptr [rdx], 4
  mov qword ptr [rbp-752], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-760], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-752]
  mov rdx, [rbp-760]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-768], rdx
  call rt_alloc16
  mov qword ptr [rbp-776], rax
  mov rdx, rax
  mov qword ptr [rdx], 5
  mov qword ptr [rbp-784], rdx
  mov rax, 0
  mov r11, 8
  mov r10, 0
  mov r8, 2
  add r10, r8
  imul r11, r10
  sub rax, r11
  mov qword ptr [rbp-792], rax
  call rt_alloc32
  mov qword ptr [rbp-800], rax
  mov rdx, rax
  mov qword ptr [rdx], 2
  mov rax, [rbp-784]
  mov rdx, [rbp-800]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-792]
  mov rdx, [rbp-800]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-808], rdx
  call rt_alloc32
  mov qword ptr [rbp-816], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-768]
  mov rdx, [rbp-816]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-808]
  mov rdx, [rbp-816]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-824], rdx
  lea rax, [rip + .Llit_103]
  mov qword ptr [rbp-832], rax
  call rt_alloc16
  mov qword ptr [rbp-840], rax
  mov rdx, rax
  mov qword ptr [rdx], 3
  mov qword ptr [rbp-848], rdx
  call rt_alloc16
  mov qword ptr [rbp-856], rax
  mov rdx, rax
  mov qword ptr [rdx], 3
  mov qword ptr [rbp-864], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-872], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-864]
  mov rdx, [rbp-872]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-880], rdx
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-888], rax
  mov rdx, rax
  mov qword ptr [rdx], 22
  mov rax, [rbp-832]
  mov rdx, [rbp-888]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-848]
  mov rdx, [rbp-888]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-880]
  mov rdx, [rbp-888]
  mov qword ptr [rdx+24], rax
  mov qword ptr [rbp-896], rdx
  call rt_alloc16
  mov qword ptr [rbp-904], rax
  mov rdx, rax
  mov qword ptr [rdx], 10
  mov qword ptr [rbp-912], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-920], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-912]
  mov rdx, [rbp-920]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-928], rdx
  call rt_alloc16
  mov qword ptr [rbp-936], rax
  mov rdx, rax
  mov qword ptr [rdx], 4
  mov qword ptr [rbp-944], rdx
  mov rax, 0
  mov qword ptr [rbp-952], rax
  call rt_alloc32
  mov qword ptr [rbp-960], rax
  mov rdx, rax
  mov qword ptr [rdx], 2
  mov rax, [rbp-944]
  mov rdx, [rbp-960]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-952]
  mov rdx, [rbp-960]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-968], rdx
  call rt_alloc32
  mov qword ptr [rbp-976], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-928]
  mov rdx, [rbp-976]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-968]
  mov rdx, [rbp-976]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-984], rdx
  call rt_alloc16
  mov qword ptr [rbp-992], rax
  mov rdx, rax
  mov qword ptr [rdx], 10
  mov qword ptr [rbp-1000], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1008], rax
  mov rdx, rax
  mov qword ptr [rdx], 39
  mov rax, [rbp-1000]
  mov rdx, [rbp-1008]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-1016], rdx
  call rt_alloc16
  mov qword ptr [rbp-1024], rax
  mov rdx, rax
  mov qword ptr [rdx], 5
  mov qword ptr [rbp-1032], rdx
  mov rax, 0
  mov r11, 8
  mov r10, 4
  mov r8, 2
  add r10, r8
  imul r11, r10
  sub rax, r11
  mov qword ptr [rbp-1040], rax
  call rt_alloc32
  mov qword ptr [rbp-1048], rax
  mov rdx, rax
  mov qword ptr [rdx], 2
  mov rax, [rbp-1032]
  mov rdx, [rbp-1048]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1040]
  mov rdx, [rbp-1048]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-1056], rdx
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-1064], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1072], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-1064]
  mov rdx, [rbp-1072]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-1080], rdx
  call rt_alloc32
  mov qword ptr [rbp-1088], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-1056]
  mov rdx, [rbp-1088]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1080]
  mov rdx, [rbp-1088]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-1096], rdx
  call rt_alloc16
  mov qword ptr [rbp-1104], rax
  mov rdx, rax
  mov qword ptr [rdx], 4
  mov qword ptr [rbp-1112], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1120], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-1112]
  mov rdx, [rbp-1120]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-1128], rdx
  call rt_alloc16
  mov qword ptr [rbp-1136], rax
  mov rdx, rax
  mov qword ptr [rdx], 5
  mov qword ptr [rbp-1144], rdx
  mov rax, 0
  mov r11, 8
  mov r10, 3
  mov r8, 2
  add r10, r8
  imul r11, r10
  sub rax, r11
  mov qword ptr [rbp-1152], rax
  call rt_alloc32
  mov qword ptr [rbp-1160], rax
  mov rdx, rax
  mov qword ptr [rdx], 2
  mov rax, [rbp-1144]
  mov rdx, [rbp-1160]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1152]
  mov rdx, [rbp-1160]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-1168], rdx
  call rt_alloc32
  mov qword ptr [rbp-1176], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-1128]
  mov rdx, [rbp-1176]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1168]
  mov rdx, [rbp-1176]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-1184], rdx
  lea rax, [rip + .Llit_72]
  mov qword ptr [rbp-1192], rax
  lea rax, [rip + .Llit_127]
  mov qword ptr [rbp-1200], rax
  mov rdi, rax
  call rt_strUnpack
  mov qword ptr [rbp-1208], rax
  mov rdi, rax
  call vuna_Base_x46_Data_x46_List_x46_concatMap_x36_s9180
  mov qword ptr [rbp-1216], rax
  mov rdi, rax
  call rt_strPack
  mov qword ptr [rbp-1224], rax
  mov rdi, [rbp-1192]
  mov rsi, rax
  call rt_str_concat
  mov qword ptr [rbp-1232], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1240], rax
  mov rdx, rax
  mov qword ptr [rdx], 38
  mov rax, [rbp-1232]
  mov rdx, [rbp-1240]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-1248], rdx
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-1256], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1264], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-1256]
  mov rdx, [rbp-1264]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-1272], rdx
  call rt_alloc16
  mov qword ptr [rbp-1280], rax
  mov rdx, rax
  mov qword ptr [rdx], 5
  mov qword ptr [rbp-1288], rdx
  mov rax, 0
  mov r11, 8
  mov r10, 4
  mov r8, 2
  add r10, r8
  imul r11, r10
  sub rax, r11
  mov qword ptr [rbp-1296], rax
  call rt_alloc32
  mov qword ptr [rbp-1304], rax
  mov rdx, rax
  mov qword ptr [rdx], 2
  mov rax, [rbp-1288]
  mov rdx, [rbp-1304]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1296]
  mov rdx, [rbp-1304]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-1312], rdx
  call rt_alloc32
  mov qword ptr [rbp-1320], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-1272]
  mov rdx, [rbp-1320]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1312]
  mov rdx, [rbp-1320]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-1328], rdx
  call rt_alloc16
  mov qword ptr [rbp-1336], rax
  mov rdx, rax
  mov qword ptr [rdx], 55
  mov qword ptr [rbp-1344], rdx
  lea rax, [rip + .Llit_132]
  mov qword ptr [rbp-1352], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1360], rax
  mov rdx, rax
  mov qword ptr [rdx], 34
  mov rax, [rbp-1352]
  mov rdx, [rbp-1360]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-1368], rdx
  call rt_alloc16
  mov qword ptr [rbp-1376], rax
  mov rdx, rax
  mov qword ptr [rdx], 4
  mov qword ptr [rbp-1384], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1392], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-1384]
  mov rdx, [rbp-1392]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-1400], rdx
  call rt_alloc16
  mov qword ptr [rbp-1408], rax
  mov rdx, rax
  mov qword ptr [rdx], 5
  mov qword ptr [rbp-1416], rdx
  mov rax, 0
  mov r11, 8
  mov r10, 0
  mov r8, 2
  add r10, r8
  imul r11, r10
  sub rax, r11
  mov qword ptr [rbp-1424], rax
  call rt_alloc32
  mov qword ptr [rbp-1432], rax
  mov rdx, rax
  mov qword ptr [rdx], 2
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
  mov qword ptr [rdx], 0
  mov rax, [rbp-1400]
  mov rdx, [rbp-1448]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1440]
  mov rdx, [rbp-1448]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-1456], rdx
  lea rax, [rip + .Llit_103]
  mov qword ptr [rbp-1464], rax
  call rt_alloc16
  mov qword ptr [rbp-1472], rax
  mov rdx, rax
  mov qword ptr [rdx], 3
  mov qword ptr [rbp-1480], rdx
  call rt_alloc16
  mov qword ptr [rbp-1488], rax
  mov rdx, rax
  mov qword ptr [rdx], 3
  mov qword ptr [rbp-1496], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1504], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-1496]
  mov rdx, [rbp-1504]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-1512], rdx
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-1520], rax
  mov rdx, rax
  mov qword ptr [rdx], 22
  mov rax, [rbp-1464]
  mov rdx, [rbp-1520]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1480]
  mov rdx, [rbp-1520]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-1512]
  mov rdx, [rbp-1520]
  mov qword ptr [rdx+24], rax
  mov qword ptr [rbp-1528], rdx
  call rt_alloc16
  mov qword ptr [rbp-1536], rax
  mov rdx, rax
  mov qword ptr [rdx], 10
  mov qword ptr [rbp-1544], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1552], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-1544]
  mov rdx, [rbp-1552]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-1560], rdx
  call rt_alloc16
  mov qword ptr [rbp-1568], rax
  mov rdx, rax
  mov qword ptr [rdx], 4
  mov qword ptr [rbp-1576], rdx
  mov rax, 0
  mov qword ptr [rbp-1584], rax
  call rt_alloc32
  mov qword ptr [rbp-1592], rax
  mov rdx, rax
  mov qword ptr [rdx], 2
  mov rax, [rbp-1576]
  mov rdx, [rbp-1592]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1584]
  mov rdx, [rbp-1592]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-1600], rdx
  call rt_alloc32
  mov qword ptr [rbp-1608], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-1560]
  mov rdx, [rbp-1608]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1600]
  mov rdx, [rbp-1608]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-1616], rdx
  call rt_alloc16
  mov qword ptr [rbp-1624], rax
  mov rdx, rax
  mov qword ptr [rdx], 10
  mov qword ptr [rbp-1632], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1640], rax
  mov rdx, rax
  mov qword ptr [rdx], 39
  mov rax, [rbp-1632]
  mov rdx, [rbp-1640]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-1648], rdx
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-1656], rax
  call rt_alloc32
  mov qword ptr [rbp-1664], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1648]
  mov rdx, [rbp-1664]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1656]
  mov rdx, [rbp-1664]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-1672], rdx
  call rt_alloc32
  mov qword ptr [rbp-1680], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1616]
  mov rdx, [rbp-1680]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1672]
  mov rdx, [rbp-1680]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-1688], rdx
  call rt_alloc32
  mov qword ptr [rbp-1696], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1528]
  mov rdx, [rbp-1696]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1688]
  mov rdx, [rbp-1696]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-1704], rdx
  call rt_alloc32
  mov qword ptr [rbp-1712], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1456]
  mov rdx, [rbp-1712]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1704]
  mov rdx, [rbp-1712]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-1720], rdx
  call rt_alloc32
  mov qword ptr [rbp-1728], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1368]
  mov rdx, [rbp-1728]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1720]
  mov rdx, [rbp-1728]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-1736], rdx
  call rt_alloc32
  mov qword ptr [rbp-1744], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1344]
  mov rdx, [rbp-1744]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1736]
  mov rdx, [rbp-1744]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-1752], rdx
  call rt_alloc32
  mov qword ptr [rbp-1760], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1328]
  mov rdx, [rbp-1760]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1752]
  mov rdx, [rbp-1760]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-1768], rdx
  call rt_alloc32
  mov qword ptr [rbp-1776], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1248]
  mov rdx, [rbp-1776]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1768]
  mov rdx, [rbp-1776]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-1784], rdx
  call rt_alloc32
  mov qword ptr [rbp-1792], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1184]
  mov rdx, [rbp-1792]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1784]
  mov rdx, [rbp-1792]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-1800], rdx
  call rt_alloc32
  mov qword ptr [rbp-1808], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1096]
  mov rdx, [rbp-1808]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1800]
  mov rdx, [rbp-1808]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-1816], rdx
  call rt_alloc32
  mov qword ptr [rbp-1824], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1016]
  mov rdx, [rbp-1824]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1816]
  mov rdx, [rbp-1824]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-1832], rdx
  call rt_alloc32
  mov qword ptr [rbp-1840], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-984]
  mov rdx, [rbp-1840]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1832]
  mov rdx, [rbp-1840]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-1848], rdx
  call rt_alloc32
  mov qword ptr [rbp-1856], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-896]
  mov rdx, [rbp-1856]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1848]
  mov rdx, [rbp-1856]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-1864], rdx
  call rt_alloc32
  mov qword ptr [rbp-1872], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-824]
  mov rdx, [rbp-1872]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1864]
  mov rdx, [rbp-1872]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-1880], rdx
  call rt_alloc32
  mov qword ptr [rbp-1888], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-736]
  mov rdx, [rbp-1888]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1880]
  mov rdx, [rbp-1888]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-1896], rdx
  call rt_alloc32
  mov qword ptr [rbp-1904], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-656]
  mov rdx, [rbp-1904]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1896]
  mov rdx, [rbp-1904]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-1912], rdx
  call rt_alloc32
  mov qword ptr [rbp-1920], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-592]
  mov rdx, [rbp-1920]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1912]
  mov rdx, [rbp-1920]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-1928], rdx
  call rt_alloc32
  mov qword ptr [rbp-1936], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-504]
  mov rdx, [rbp-1936]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1928]
  mov rdx, [rbp-1936]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-1944], rdx
  call rt_alloc32
  mov qword ptr [rbp-1952], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-416]
  mov rdx, [rbp-1952]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1944]
  mov rdx, [rbp-1952]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-1960], rdx
  call rt_alloc32
  mov qword ptr [rbp-1968], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-384]
  mov rdx, [rbp-1968]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1960]
  mov rdx, [rbp-1968]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-1976], rdx
  call rt_alloc32
  mov qword ptr [rbp-1984], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-352]
  mov rdx, [rbp-1984]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1976]
  mov rdx, [rbp-1984]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-1992], rdx
  call rt_alloc32
  mov qword ptr [rbp-2000], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-288]
  mov rdx, [rbp-2000]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1992]
  mov rdx, [rbp-2000]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-2008], rdx
  call rt_alloc32
  mov qword ptr [rbp-2016], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-200]
  mov rdx, [rbp-2016]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-2008]
  mov rdx, [rbp-2016]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-2024], rdx
  call rt_alloc32
  mov qword ptr [rbp-2032], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-112]
  mov rdx, [rbp-2032]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-2024]
  mov rdx, [rbp-2032]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-2040], rax
  mov rdi, [rbp-16]
  mov rsi, [rbp-24]
  mov rdx, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Target_x46_Native_x46_Abi_x46_rtFunc
.globl vuna_Vuna_x46_Target_x46_Native_x46_ObsRuntime_x46_obsSpanLabFn
vuna_Vuna_x46_Target_x46_Native_x46_ObsRuntime_x46_obsSpanLabFn:
  push rbp
  mov rbp, rsp
  sub rsp, 2992
  mov qword ptr [rbp-8], 0
  lea rax, [rip + .Llit_133]
  mov qword ptr [rbp-16], rax
  mov rax, 48
  mov qword ptr [rbp-24], rax
  call rt_alloc16
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov qword ptr [rdx], 5
  mov qword ptr [rbp-40], rdx
  mov rax, 0
  mov r11, 8
  mov r10, 0
  mov r8, 2
  add r10, r8
  imul r11, r10
  sub rax, r11
  mov qword ptr [rbp-48], rax
  call rt_alloc32
  mov qword ptr [rbp-56], rax
  mov rdx, rax
  mov qword ptr [rdx], 2
  mov rax, [rbp-40]
  mov rdx, [rbp-56]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-48]
  mov rdx, [rbp-56]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-64], rdx
  call rt_alloc16
  mov qword ptr [rbp-72], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov qword ptr [rbp-80], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-88], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-80]
  mov rdx, [rbp-88]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-96], rdx
  call rt_alloc32
  mov qword ptr [rbp-104], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-64]
  mov rdx, [rbp-104]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-96]
  mov rdx, [rbp-104]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-112], rdx
  call rt_alloc16
  mov qword ptr [rbp-120], rax
  mov rdx, rax
  mov qword ptr [rdx], 5
  mov qword ptr [rbp-128], rdx
  mov rax, 0
  mov r11, 8
  mov r10, 1
  mov r8, 2
  add r10, r8
  imul r11, r10
  sub rax, r11
  mov qword ptr [rbp-136], rax
  call rt_alloc32
  mov qword ptr [rbp-144], rax
  mov rdx, rax
  mov qword ptr [rdx], 2
  mov rax, [rbp-128]
  mov rdx, [rbp-144]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-136]
  mov rdx, [rbp-144]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-152], rdx
  call rt_alloc16
  mov qword ptr [rbp-160], rax
  mov rdx, rax
  mov qword ptr [rdx], 4
  mov qword ptr [rbp-168], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-176], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-168]
  mov rdx, [rbp-176]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-184], rdx
  call rt_alloc32
  mov qword ptr [rbp-192], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-152]
  mov rdx, [rbp-192]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-184]
  mov rdx, [rbp-192]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-200], rdx
  call rt_alloc16
  mov qword ptr [rbp-208], rax
  mov rdx, rax
  mov qword ptr [rdx], 5
  mov qword ptr [rbp-216], rdx
  mov rax, 0
  mov r11, 8
  mov r10, 2
  mov r8, 2
  add r10, r8
  imul r11, r10
  sub rax, r11
  mov qword ptr [rbp-224], rax
  call rt_alloc32
  mov qword ptr [rbp-232], rax
  mov rdx, rax
  mov qword ptr [rdx], 2
  mov rax, [rbp-216]
  mov rdx, [rbp-232]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-224]
  mov rdx, [rbp-232]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-240], rdx
  call rt_alloc16
  mov qword ptr [rbp-248], rax
  mov rdx, rax
  mov qword ptr [rdx], 3
  mov qword ptr [rbp-256], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-264], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-256]
  mov rdx, [rbp-264]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-272], rdx
  call rt_alloc32
  mov qword ptr [rbp-280], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-240]
  mov rdx, [rbp-280]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-272]
  mov rdx, [rbp-280]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-288], rdx
  call rt_alloc16
  mov qword ptr [rbp-296], rax
  mov rdx, rax
  mov qword ptr [rdx], 5
  mov qword ptr [rbp-304], rdx
  mov rax, 0
  mov r11, 8
  mov r10, 3
  mov r8, 2
  add r10, r8
  imul r11, r10
  sub rax, r11
  mov qword ptr [rbp-312], rax
  call rt_alloc32
  mov qword ptr [rbp-320], rax
  mov rdx, rax
  mov qword ptr [rdx], 2
  mov rax, [rbp-304]
  mov rdx, [rbp-320]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-312]
  mov rdx, [rbp-320]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-328], rdx
  call rt_alloc16
  mov qword ptr [rbp-336], rax
  mov rdx, rax
  mov qword ptr [rdx], 2
  mov qword ptr [rbp-344], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-352], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-344]
  mov rdx, [rbp-352]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-360], rdx
  call rt_alloc32
  mov qword ptr [rbp-368], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-328]
  mov rdx, [rbp-368]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-360]
  mov rdx, [rbp-368]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-376], rdx
  lea rax, [rip + .Llit_72]
  mov qword ptr [rbp-384], rax
  lea rax, [rip + .Llit_96]
  mov qword ptr [rbp-392], rax
  mov rdi, rax
  call rt_strUnpack
  mov qword ptr [rbp-400], rax
  mov rdi, rax
  call vuna_Base_x46_Data_x46_List_x46_concatMap_x36_s9180
  mov qword ptr [rbp-408], rax
  mov rdi, rax
  call rt_strPack
  mov qword ptr [rbp-416], rax
  mov rdi, [rbp-384]
  mov rsi, rax
  call rt_str_concat
  mov qword ptr [rbp-424], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-432], rax
  mov rdx, rax
  mov qword ptr [rdx], 38
  mov rax, [rbp-424]
  mov rdx, [rbp-432]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-440], rdx
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-448], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-456], rax
  call rt_alloc32
  mov qword ptr [rbp-464], rax
  mov rdx, rax
  mov qword ptr [rdx], 25
  mov rax, [rbp-448]
  mov rdx, [rbp-464]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-456]
  mov rdx, [rbp-464]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-472], rdx
  lea rax, [rip + .Llit_81]
  mov qword ptr [rbp-480], rax
  lea rax, [rip + .Llit_134]
  mov qword ptr [rbp-488], rax
  call rt_alloc32
  mov qword ptr [rbp-496], rax
  mov rdx, rax
  mov qword ptr [rdx], 37
  mov rax, [rbp-480]
  mov rdx, [rbp-496]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-488]
  mov rdx, [rbp-496]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-504], rdx
  call rt_alloc16
  mov qword ptr [rbp-512], rax
  mov rdx, rax
  mov qword ptr [rdx], 4
  mov qword ptr [rbp-520], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-528], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-520]
  mov rdx, [rbp-528]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-536], rdx
  call rt_alloc16
  mov qword ptr [rbp-544], rax
  mov rdx, rax
  mov qword ptr [rdx], 5
  mov qword ptr [rbp-552], rdx
  mov rax, 0
  mov r11, 8
  mov r10, 1
  mov r8, 2
  add r10, r8
  imul r11, r10
  sub rax, r11
  mov qword ptr [rbp-560], rax
  call rt_alloc32
  mov qword ptr [rbp-568], rax
  mov rdx, rax
  mov qword ptr [rdx], 2
  mov rax, [rbp-552]
  mov rdx, [rbp-568]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-560]
  mov rdx, [rbp-568]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-576], rdx
  call rt_alloc32
  mov qword ptr [rbp-584], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-536]
  mov rdx, [rbp-584]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-576]
  mov rdx, [rbp-584]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-592], rdx
  call rt_alloc16
  mov qword ptr [rbp-600], rax
  mov rdx, rax
  mov qword ptr [rdx], 3
  mov qword ptr [rbp-608], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-616], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-608]
  mov rdx, [rbp-616]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-624], rdx
  call rt_alloc16
  mov qword ptr [rbp-632], rax
  mov rdx, rax
  mov qword ptr [rdx], 5
  mov qword ptr [rbp-640], rdx
  mov rax, 0
  mov r11, 8
  mov r10, 2
  mov r8, 2
  add r10, r8
  imul r11, r10
  sub rax, r11
  mov qword ptr [rbp-648], rax
  call rt_alloc32
  mov qword ptr [rbp-656], rax
  mov rdx, rax
  mov qword ptr [rdx], 2
  mov rax, [rbp-640]
  mov rdx, [rbp-656]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-648]
  mov rdx, [rbp-656]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-664], rdx
  call rt_alloc32
  mov qword ptr [rbp-672], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-624]
  mov rdx, [rbp-672]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-664]
  mov rdx, [rbp-672]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-680], rdx
  lea rax, [rip + .Llit_72]
  mov qword ptr [rbp-688], rax
  lea rax, [rip + .Llit_124]
  mov qword ptr [rbp-696], rax
  mov rdi, rax
  call rt_strUnpack
  mov qword ptr [rbp-704], rax
  mov rdi, rax
  call vuna_Base_x46_Data_x46_List_x46_concatMap_x36_s9180
  mov qword ptr [rbp-712], rax
  mov rdi, rax
  call rt_strPack
  mov qword ptr [rbp-720], rax
  mov rdi, [rbp-688]
  mov rsi, rax
  call rt_str_concat
  mov qword ptr [rbp-728], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-736], rax
  mov rdx, rax
  mov qword ptr [rdx], 38
  mov rax, [rbp-728]
  mov rdx, [rbp-736]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-744], rdx
  call rt_alloc16
  mov qword ptr [rbp-752], rax
  mov rdx, rax
  mov qword ptr [rdx], 5
  mov qword ptr [rbp-760], rdx
  mov rax, 0
  mov r11, 8
  mov r10, 4
  mov r8, 2
  add r10, r8
  imul r11, r10
  sub rax, r11
  mov qword ptr [rbp-768], rax
  call rt_alloc32
  mov qword ptr [rbp-776], rax
  mov rdx, rax
  mov qword ptr [rdx], 2
  mov rax, [rbp-760]
  mov rdx, [rbp-776]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-768]
  mov rdx, [rbp-776]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-784], rdx
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-792], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-800], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-792]
  mov rdx, [rbp-800]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-808], rdx
  call rt_alloc32
  mov qword ptr [rbp-816], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-784]
  mov rdx, [rbp-816]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-808]
  mov rdx, [rbp-816]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-824], rdx
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-832], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-840], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-832]
  mov rdx, [rbp-840]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-848], rdx
  mov rax, 0
  mov qword ptr [rbp-856], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-864], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-856]
  mov rdx, [rbp-864]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-872], rdx
  call rt_alloc32
  mov qword ptr [rbp-880], rax
  mov rdx, rax
  mov qword ptr [rdx], 23
  mov rax, [rbp-848]
  mov rdx, [rbp-880]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-872]
  mov rdx, [rbp-880]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-888], rdx
  lea rax, [rip + .Llit_85]
  mov qword ptr [rbp-896], rax
  lea rax, [rip + .Llit_135]
  mov qword ptr [rbp-904], rax
  call rt_alloc32
  mov qword ptr [rbp-912], rax
  mov rdx, rax
  mov qword ptr [rdx], 37
  mov rax, [rbp-896]
  mov rdx, [rbp-912]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-904]
  mov rdx, [rbp-912]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-920], rdx
  call rt_alloc16
  mov qword ptr [rbp-928], rax
  mov rdx, rax
  mov qword ptr [rdx], 7
  mov qword ptr [rbp-936], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-944], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-936]
  mov rdx, [rbp-944]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-952], rdx
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-960], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-968], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-960]
  mov rdx, [rbp-968]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-976], rdx
  call rt_alloc32
  mov qword ptr [rbp-984], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-952]
  mov rdx, [rbp-984]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-976]
  mov rdx, [rbp-984]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-992], rdx
  lea rax, [rip + .Llit_74]
  mov qword ptr [rbp-1000], rax
  call rt_alloc16
  mov qword ptr [rbp-1008], rax
  mov rdx, rax
  mov qword ptr [rdx], 7
  mov qword ptr [rbp-1016], rdx
  mov rax, 1
  mov qword ptr [rbp-1024], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1032], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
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
  mov qword ptr [rdx], 22
  mov rax, [rbp-1000]
  mov rdx, [rbp-1048]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1016]
  mov rdx, [rbp-1048]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-1040]
  mov rdx, [rbp-1048]
  mov qword ptr [rdx+24], rax
  mov qword ptr [rbp-1056], rdx
  lea rax, [rip + .Llit_95]
  mov qword ptr [rbp-1064], rax
  call rt_alloc16
  mov qword ptr [rbp-1072], rax
  mov rdx, rax
  mov qword ptr [rdx], 7
  mov qword ptr [rbp-1080], rdx
  mov rax, 255
  mov qword ptr [rbp-1088], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1096], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1088]
  mov rdx, [rbp-1096]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-1104], rdx
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-1112], rax
  mov rdx, rax
  mov qword ptr [rdx], 22
  mov rax, [rbp-1064]
  mov rdx, [rbp-1112]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1080]
  mov rdx, [rbp-1112]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-1104]
  mov rdx, [rbp-1112]
  mov qword ptr [rdx+24], rax
  mov qword ptr [rbp-1120], rdx
  lea rax, [rip + .Llit_126]
  mov qword ptr [rbp-1128], rax
  call rt_alloc16
  mov qword ptr [rbp-1136], rax
  mov rdx, rax
  mov qword ptr [rdx], 7
  mov qword ptr [rbp-1144], rdx
  mov rax, 5
  mov qword ptr [rbp-1152], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1160], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1152]
  mov rdx, [rbp-1160]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-1168], rdx
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-1176], rax
  mov rdx, rax
  mov qword ptr [rdx], 22
  mov rax, [rbp-1128]
  mov rdx, [rbp-1176]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1144]
  mov rdx, [rbp-1176]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-1168]
  mov rdx, [rbp-1176]
  mov qword ptr [rdx+24], rax
  mov qword ptr [rbp-1184], rdx
  call rt_alloc16
  mov qword ptr [rbp-1192], rax
  mov rdx, rax
  mov qword ptr [rdx], 8
  mov qword ptr [rbp-1200], rdx
  mov rax, [rip + rt_caf_Vuna_x46_Target_x46_Native_x46_ObsRuntime_x46_obsSpansLabel]
  mov qword ptr [rbp-1208], rax
  call rt_alloc32
  mov qword ptr [rbp-1216], rax
  mov rdx, rax
  mov qword ptr [rdx], 18
  mov rax, [rbp-1200]
  mov rdx, [rbp-1216]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1208]
  mov rdx, [rbp-1216]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-1224], rdx
  lea rax, [rip + .Llit_83]
  mov qword ptr [rbp-1232], rax
  call rt_alloc16
  mov qword ptr [rbp-1240], rax
  mov rdx, rax
  mov qword ptr [rdx], 8
  mov qword ptr [rbp-1248], rdx
  call rt_alloc16
  mov qword ptr [rbp-1256], rax
  mov rdx, rax
  mov qword ptr [rdx], 7
  mov qword ptr [rbp-1264], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1272], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-1264]
  mov rdx, [rbp-1272]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-1280], rdx
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-1288], rax
  mov rdx, rax
  mov qword ptr [rdx], 22
  mov rax, [rbp-1232]
  mov rdx, [rbp-1288]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1248]
  mov rdx, [rbp-1288]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-1280]
  mov rdx, [rbp-1288]
  mov qword ptr [rdx+24], rax
  mov qword ptr [rbp-1296], rdx
  call rt_alloc16
  mov qword ptr [rbp-1304], rax
  mov rdx, rax
  mov qword ptr [rdx], 9
  mov qword ptr [rbp-1312], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1320], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-1312]
  mov rdx, [rbp-1320]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-1328], rdx
  call rt_alloc16
  mov qword ptr [rbp-1336], rax
  mov rdx, rax
  mov qword ptr [rdx], 5
  mov qword ptr [rbp-1344], rdx
  mov rax, 0
  mov r11, 8
  mov r10, 3
  mov r8, 2
  add r10, r8
  imul r11, r10
  sub rax, r11
  mov qword ptr [rbp-1352], rax
  call rt_alloc32
  mov qword ptr [rbp-1360], rax
  mov rdx, rax
  mov qword ptr [rdx], 2
  mov rax, [rbp-1344]
  mov rdx, [rbp-1360]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1352]
  mov rdx, [rbp-1360]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-1368], rdx
  call rt_alloc32
  mov qword ptr [rbp-1376], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-1328]
  mov rdx, [rbp-1376]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1368]
  mov rdx, [rbp-1376]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-1384], rdx
  call rt_alloc16
  mov qword ptr [rbp-1392], rax
  mov rdx, rax
  mov qword ptr [rdx], 8
  mov qword ptr [rbp-1400], rdx
  mov rax, 24
  mov qword ptr [rbp-1408], rax
  call rt_alloc32
  mov qword ptr [rbp-1416], rax
  mov rdx, rax
  mov qword ptr [rdx], 2
  mov rax, [rbp-1400]
  mov rdx, [rbp-1416]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1408]
  mov rdx, [rbp-1416]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-1424], rdx
  call rt_alloc16
  mov qword ptr [rbp-1432], rax
  mov rdx, rax
  mov qword ptr [rdx], 9
  mov qword ptr [rbp-1440], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1448], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-1440]
  mov rdx, [rbp-1448]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-1456], rdx
  call rt_alloc32
  mov qword ptr [rbp-1464], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-1424]
  mov rdx, [rbp-1464]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1456]
  mov rdx, [rbp-1464]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-1472], rdx
  lea rax, [rip + .Llit_135]
  mov qword ptr [rbp-1480], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1488], rax
  mov rdx, rax
  mov qword ptr [rdx], 34
  mov rax, [rbp-1480]
  mov rdx, [rbp-1488]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-1496], rdx
  call rt_alloc16
  mov qword ptr [rbp-1504], rax
  mov rdx, rax
  mov qword ptr [rdx], 4
  mov qword ptr [rbp-1512], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1520], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-1512]
  mov rdx, [rbp-1520]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-1528], rdx
  call rt_alloc16
  mov qword ptr [rbp-1536], rax
  mov rdx, rax
  mov qword ptr [rdx], 5
  mov qword ptr [rbp-1544], rdx
  mov rax, 0
  mov r11, 8
  mov r10, 0
  mov r8, 2
  add r10, r8
  imul r11, r10
  sub rax, r11
  mov qword ptr [rbp-1552], rax
  call rt_alloc32
  mov qword ptr [rbp-1560], rax
  mov rdx, rax
  mov qword ptr [rdx], 2
  mov rax, [rbp-1544]
  mov rdx, [rbp-1560]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1552]
  mov rdx, [rbp-1560]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-1568], rdx
  call rt_alloc32
  mov qword ptr [rbp-1576], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-1528]
  mov rdx, [rbp-1576]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1568]
  mov rdx, [rbp-1576]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-1584], rdx
  lea rax, [rip + .Llit_103]
  mov qword ptr [rbp-1592], rax
  call rt_alloc16
  mov qword ptr [rbp-1600], rax
  mov rdx, rax
  mov qword ptr [rdx], 3
  mov qword ptr [rbp-1608], rdx
  call rt_alloc16
  mov qword ptr [rbp-1616], rax
  mov rdx, rax
  mov qword ptr [rdx], 3
  mov qword ptr [rbp-1624], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1632], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-1624]
  mov rdx, [rbp-1632]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-1640], rdx
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-1648], rax
  mov rdx, rax
  mov qword ptr [rdx], 22
  mov rax, [rbp-1592]
  mov rdx, [rbp-1648]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1608]
  mov rdx, [rbp-1648]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-1640]
  mov rdx, [rbp-1648]
  mov qword ptr [rdx+24], rax
  mov qword ptr [rbp-1656], rdx
  call rt_alloc16
  mov qword ptr [rbp-1664], rax
  mov rdx, rax
  mov qword ptr [rdx], 10
  mov qword ptr [rbp-1672], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1680], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-1672]
  mov rdx, [rbp-1680]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-1688], rdx
  call rt_alloc16
  mov qword ptr [rbp-1696], rax
  mov rdx, rax
  mov qword ptr [rdx], 4
  mov qword ptr [rbp-1704], rdx
  mov rax, 0
  mov qword ptr [rbp-1712], rax
  call rt_alloc32
  mov qword ptr [rbp-1720], rax
  mov rdx, rax
  mov qword ptr [rdx], 2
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
  mov qword ptr [rdx], 0
  mov rax, [rbp-1688]
  mov rdx, [rbp-1736]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1728]
  mov rdx, [rbp-1736]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-1744], rdx
  call rt_alloc16
  mov qword ptr [rbp-1752], rax
  mov rdx, rax
  mov qword ptr [rdx], 10
  mov qword ptr [rbp-1760], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1768], rax
  mov rdx, rax
  mov qword ptr [rdx], 39
  mov rax, [rbp-1760]
  mov rdx, [rbp-1768]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-1776], rdx
  call rt_alloc16
  mov qword ptr [rbp-1784], rax
  mov rdx, rax
  mov qword ptr [rdx], 5
  mov qword ptr [rbp-1792], rdx
  mov rax, 0
  mov r11, 8
  mov r10, 5
  mov r8, 2
  add r10, r8
  imul r11, r10
  sub rax, r11
  mov qword ptr [rbp-1800], rax
  call rt_alloc32
  mov qword ptr [rbp-1808], rax
  mov rdx, rax
  mov qword ptr [rdx], 2
  mov rax, [rbp-1792]
  mov rdx, [rbp-1808]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1800]
  mov rdx, [rbp-1808]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-1816], rdx
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-1824], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1832], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-1824]
  mov rdx, [rbp-1832]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-1840], rdx
  call rt_alloc32
  mov qword ptr [rbp-1848], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-1816]
  mov rdx, [rbp-1848]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1840]
  mov rdx, [rbp-1848]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-1856], rdx
  call rt_alloc16
  mov qword ptr [rbp-1864], rax
  mov rdx, rax
  mov qword ptr [rdx], 4
  mov qword ptr [rbp-1872], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1880], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-1872]
  mov rdx, [rbp-1880]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-1888], rdx
  call rt_alloc16
  mov qword ptr [rbp-1896], rax
  mov rdx, rax
  mov qword ptr [rdx], 5
  mov qword ptr [rbp-1904], rdx
  mov rax, 0
  mov r11, 8
  mov r10, 4
  mov r8, 2
  add r10, r8
  imul r11, r10
  sub rax, r11
  mov qword ptr [rbp-1912], rax
  call rt_alloc32
  mov qword ptr [rbp-1920], rax
  mov rdx, rax
  mov qword ptr [rdx], 2
  mov rax, [rbp-1904]
  mov rdx, [rbp-1920]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1912]
  mov rdx, [rbp-1920]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-1928], rdx
  call rt_alloc32
  mov qword ptr [rbp-1936], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-1888]
  mov rdx, [rbp-1936]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1928]
  mov rdx, [rbp-1936]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-1944], rdx
  lea rax, [rip + .Llit_72]
  mov qword ptr [rbp-1952], rax
  lea rax, [rip + .Llit_127]
  mov qword ptr [rbp-1960], rax
  mov rdi, rax
  call rt_strUnpack
  mov qword ptr [rbp-1968], rax
  mov rdi, rax
  call vuna_Base_x46_Data_x46_List_x46_concatMap_x36_s9180
  mov qword ptr [rbp-1976], rax
  mov rdi, rax
  call rt_strPack
  mov qword ptr [rbp-1984], rax
  mov rdi, [rbp-1952]
  mov rsi, rax
  call rt_str_concat
  mov qword ptr [rbp-1992], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-2000], rax
  mov rdx, rax
  mov qword ptr [rdx], 38
  mov rax, [rbp-1992]
  mov rdx, [rbp-2000]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-2008], rdx
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-2016], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-2024], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-2016]
  mov rdx, [rbp-2024]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-2032], rdx
  call rt_alloc16
  mov qword ptr [rbp-2040], rax
  mov rdx, rax
  mov qword ptr [rdx], 5
  mov qword ptr [rbp-2048], rdx
  mov rax, 0
  mov r11, 8
  mov r10, 5
  mov r8, 2
  add r10, r8
  imul r11, r10
  sub rax, r11
  mov qword ptr [rbp-2056], rax
  call rt_alloc32
  mov qword ptr [rbp-2064], rax
  mov rdx, rax
  mov qword ptr [rdx], 2
  mov rax, [rbp-2048]
  mov rdx, [rbp-2064]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-2056]
  mov rdx, [rbp-2064]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-2072], rdx
  call rt_alloc32
  mov qword ptr [rbp-2080], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-2032]
  mov rdx, [rbp-2080]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-2072]
  mov rdx, [rbp-2080]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-2088], rdx
  call rt_alloc16
  mov qword ptr [rbp-2096], rax
  mov rdx, rax
  mov qword ptr [rdx], 55
  mov qword ptr [rbp-2104], rdx
  lea rax, [rip + .Llit_134]
  mov qword ptr [rbp-2112], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-2120], rax
  mov rdx, rax
  mov qword ptr [rdx], 34
  mov rax, [rbp-2112]
  mov rdx, [rbp-2120]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-2128], rdx
  call rt_alloc16
  mov qword ptr [rbp-2136], rax
  mov rdx, rax
  mov qword ptr [rdx], 4
  mov qword ptr [rbp-2144], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-2152], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-2144]
  mov rdx, [rbp-2152]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-2160], rdx
  call rt_alloc16
  mov qword ptr [rbp-2168], rax
  mov rdx, rax
  mov qword ptr [rdx], 5
  mov qword ptr [rbp-2176], rdx
  mov rax, 0
  mov r11, 8
  mov r10, 0
  mov r8, 2
  add r10, r8
  imul r11, r10
  sub rax, r11
  mov qword ptr [rbp-2184], rax
  call rt_alloc32
  mov qword ptr [rbp-2192], rax
  mov rdx, rax
  mov qword ptr [rdx], 2
  mov rax, [rbp-2176]
  mov rdx, [rbp-2192]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-2184]
  mov rdx, [rbp-2192]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-2200], rdx
  call rt_alloc32
  mov qword ptr [rbp-2208], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-2160]
  mov rdx, [rbp-2208]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-2200]
  mov rdx, [rbp-2208]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-2216], rdx
  lea rax, [rip + .Llit_103]
  mov qword ptr [rbp-2224], rax
  call rt_alloc16
  mov qword ptr [rbp-2232], rax
  mov rdx, rax
  mov qword ptr [rdx], 3
  mov qword ptr [rbp-2240], rdx
  call rt_alloc16
  mov qword ptr [rbp-2248], rax
  mov rdx, rax
  mov qword ptr [rdx], 3
  mov qword ptr [rbp-2256], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-2264], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-2256]
  mov rdx, [rbp-2264]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-2272], rdx
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-2280], rax
  mov rdx, rax
  mov qword ptr [rdx], 22
  mov rax, [rbp-2224]
  mov rdx, [rbp-2280]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-2240]
  mov rdx, [rbp-2280]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-2272]
  mov rdx, [rbp-2280]
  mov qword ptr [rdx+24], rax
  mov qword ptr [rbp-2288], rdx
  call rt_alloc16
  mov qword ptr [rbp-2296], rax
  mov rdx, rax
  mov qword ptr [rdx], 10
  mov qword ptr [rbp-2304], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-2312], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-2304]
  mov rdx, [rbp-2312]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-2320], rdx
  call rt_alloc16
  mov qword ptr [rbp-2328], rax
  mov rdx, rax
  mov qword ptr [rdx], 4
  mov qword ptr [rbp-2336], rdx
  mov rax, 0
  mov qword ptr [rbp-2344], rax
  call rt_alloc32
  mov qword ptr [rbp-2352], rax
  mov rdx, rax
  mov qword ptr [rdx], 2
  mov rax, [rbp-2336]
  mov rdx, [rbp-2352]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-2344]
  mov rdx, [rbp-2352]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-2360], rdx
  call rt_alloc32
  mov qword ptr [rbp-2368], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-2320]
  mov rdx, [rbp-2368]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-2360]
  mov rdx, [rbp-2368]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-2376], rdx
  call rt_alloc16
  mov qword ptr [rbp-2384], rax
  mov rdx, rax
  mov qword ptr [rdx], 10
  mov qword ptr [rbp-2392], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-2400], rax
  mov rdx, rax
  mov qword ptr [rdx], 39
  mov rax, [rbp-2392]
  mov rdx, [rbp-2400]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-2408], rdx
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-2416], rax
  call rt_alloc32
  mov qword ptr [rbp-2424], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-2408]
  mov rdx, [rbp-2424]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-2416]
  mov rdx, [rbp-2424]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-2432], rdx
  call rt_alloc32
  mov qword ptr [rbp-2440], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-2376]
  mov rdx, [rbp-2440]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-2432]
  mov rdx, [rbp-2440]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-2448], rdx
  call rt_alloc32
  mov qword ptr [rbp-2456], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-2288]
  mov rdx, [rbp-2456]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-2448]
  mov rdx, [rbp-2456]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-2464], rdx
  call rt_alloc32
  mov qword ptr [rbp-2472], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-2216]
  mov rdx, [rbp-2472]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-2464]
  mov rdx, [rbp-2472]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-2480], rdx
  call rt_alloc32
  mov qword ptr [rbp-2488], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-2128]
  mov rdx, [rbp-2488]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-2480]
  mov rdx, [rbp-2488]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-2496], rdx
  call rt_alloc32
  mov qword ptr [rbp-2504], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-2104]
  mov rdx, [rbp-2504]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-2496]
  mov rdx, [rbp-2504]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-2512], rdx
  call rt_alloc32
  mov qword ptr [rbp-2520], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-2088]
  mov rdx, [rbp-2520]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-2512]
  mov rdx, [rbp-2520]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-2528], rdx
  call rt_alloc32
  mov qword ptr [rbp-2536], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-2008]
  mov rdx, [rbp-2536]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-2528]
  mov rdx, [rbp-2536]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-2544], rdx
  call rt_alloc32
  mov qword ptr [rbp-2552], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1944]
  mov rdx, [rbp-2552]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-2544]
  mov rdx, [rbp-2552]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-2560], rdx
  call rt_alloc32
  mov qword ptr [rbp-2568], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1856]
  mov rdx, [rbp-2568]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-2560]
  mov rdx, [rbp-2568]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-2576], rdx
  call rt_alloc32
  mov qword ptr [rbp-2584], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1776]
  mov rdx, [rbp-2584]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-2576]
  mov rdx, [rbp-2584]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-2592], rdx
  call rt_alloc32
  mov qword ptr [rbp-2600], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1744]
  mov rdx, [rbp-2600]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-2592]
  mov rdx, [rbp-2600]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-2608], rdx
  call rt_alloc32
  mov qword ptr [rbp-2616], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1656]
  mov rdx, [rbp-2616]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-2608]
  mov rdx, [rbp-2616]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-2624], rdx
  call rt_alloc32
  mov qword ptr [rbp-2632], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1584]
  mov rdx, [rbp-2632]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-2624]
  mov rdx, [rbp-2632]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-2640], rdx
  call rt_alloc32
  mov qword ptr [rbp-2648], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1496]
  mov rdx, [rbp-2648]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-2640]
  mov rdx, [rbp-2648]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-2656], rdx
  call rt_alloc32
  mov qword ptr [rbp-2664], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1472]
  mov rdx, [rbp-2664]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-2656]
  mov rdx, [rbp-2664]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-2672], rdx
  call rt_alloc32
  mov qword ptr [rbp-2680], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1384]
  mov rdx, [rbp-2680]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-2672]
  mov rdx, [rbp-2680]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-2688], rdx
  call rt_alloc32
  mov qword ptr [rbp-2696], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1296]
  mov rdx, [rbp-2696]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-2688]
  mov rdx, [rbp-2696]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-2704], rdx
  call rt_alloc32
  mov qword ptr [rbp-2712], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1224]
  mov rdx, [rbp-2712]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-2704]
  mov rdx, [rbp-2712]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-2720], rdx
  call rt_alloc32
  mov qword ptr [rbp-2728], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1184]
  mov rdx, [rbp-2728]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-2720]
  mov rdx, [rbp-2728]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-2736], rdx
  call rt_alloc32
  mov qword ptr [rbp-2744], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1120]
  mov rdx, [rbp-2744]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-2736]
  mov rdx, [rbp-2744]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-2752], rdx
  call rt_alloc32
  mov qword ptr [rbp-2760], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1056]
  mov rdx, [rbp-2760]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-2752]
  mov rdx, [rbp-2760]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-2768], rdx
  call rt_alloc32
  mov qword ptr [rbp-2776], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-992]
  mov rdx, [rbp-2776]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-2768]
  mov rdx, [rbp-2776]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-2784], rdx
  call rt_alloc32
  mov qword ptr [rbp-2792], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-920]
  mov rdx, [rbp-2792]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-2784]
  mov rdx, [rbp-2792]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-2800], rdx
  call rt_alloc32
  mov qword ptr [rbp-2808], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-888]
  mov rdx, [rbp-2808]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-2800]
  mov rdx, [rbp-2808]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-2816], rdx
  call rt_alloc32
  mov qword ptr [rbp-2824], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-824]
  mov rdx, [rbp-2824]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-2816]
  mov rdx, [rbp-2824]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-2832], rdx
  call rt_alloc32
  mov qword ptr [rbp-2840], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-744]
  mov rdx, [rbp-2840]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-2832]
  mov rdx, [rbp-2840]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-2848], rdx
  call rt_alloc32
  mov qword ptr [rbp-2856], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-680]
  mov rdx, [rbp-2856]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-2848]
  mov rdx, [rbp-2856]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-2864], rdx
  call rt_alloc32
  mov qword ptr [rbp-2872], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-592]
  mov rdx, [rbp-2872]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-2864]
  mov rdx, [rbp-2872]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-2880], rdx
  call rt_alloc32
  mov qword ptr [rbp-2888], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-504]
  mov rdx, [rbp-2888]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-2880]
  mov rdx, [rbp-2888]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-2896], rdx
  call rt_alloc32
  mov qword ptr [rbp-2904], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-472]
  mov rdx, [rbp-2904]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-2896]
  mov rdx, [rbp-2904]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-2912], rdx
  call rt_alloc32
  mov qword ptr [rbp-2920], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-440]
  mov rdx, [rbp-2920]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-2912]
  mov rdx, [rbp-2920]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-2928], rdx
  call rt_alloc32
  mov qword ptr [rbp-2936], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-376]
  mov rdx, [rbp-2936]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-2928]
  mov rdx, [rbp-2936]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-2944], rdx
  call rt_alloc32
  mov qword ptr [rbp-2952], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-288]
  mov rdx, [rbp-2952]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-2944]
  mov rdx, [rbp-2952]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-2960], rdx
  call rt_alloc32
  mov qword ptr [rbp-2968], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-200]
  mov rdx, [rbp-2968]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-2960]
  mov rdx, [rbp-2968]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-2976], rdx
  call rt_alloc32
  mov qword ptr [rbp-2984], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-112]
  mov rdx, [rbp-2984]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-2976]
  mov rdx, [rbp-2984]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-2992], rax
  mov rdi, [rbp-16]
  mov rsi, [rbp-24]
  mov rdx, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Target_x46_Native_x46_Abi_x46_rtFunc
.globl vuna_Vuna_x46_Target_x46_Native_x46_ObsRuntime_x46_obsHexFn
vuna_Vuna_x46_Target_x46_Native_x46_ObsRuntime_x46_obsHexFn:
  push rbp
  mov rbp, rsp
  sub rsp, 1216
  mov qword ptr [rbp-8], 0
  lea rax, [rip + .Llit_136]
  mov qword ptr [rbp-16], rax
  mov rax, 0
  mov qword ptr [rbp-24], rax
  call rt_alloc16
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov qword ptr [rdx], 3
  mov qword ptr [rbp-40], rdx
  mov rax, 0
  mov qword ptr [rbp-48], rax
  call rt_alloc32
  mov qword ptr [rbp-56], rax
  mov rdx, rax
  mov qword ptr [rdx], 2
  mov rax, [rbp-40]
  mov rdx, [rbp-56]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-48]
  mov rdx, [rbp-56]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-64], rdx
  mov rax, 48
  mov qword ptr [rbp-72], rax
  call rt_alloc32
  mov qword ptr [rbp-80], rax
  mov rdx, rax
  mov qword ptr [rdx], 14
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
  mov qword ptr [rdx], 3
  mov qword ptr [rbp-104], rdx
  mov rax, 1
  mov qword ptr [rbp-112], rax
  call rt_alloc32
  mov qword ptr [rbp-120], rax
  mov rdx, rax
  mov qword ptr [rdx], 2
  mov rax, [rbp-104]
  mov rdx, [rbp-120]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-112]
  mov rdx, [rbp-120]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-128], rdx
  mov rax, 120
  mov qword ptr [rbp-136], rax
  call rt_alloc32
  mov qword ptr [rbp-144], rax
  mov rdx, rax
  mov qword ptr [rdx], 14
  mov rax, [rbp-128]
  mov rdx, [rbp-144]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-136]
  mov rdx, [rbp-144]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-152], rdx
  lea rax, [rip + .Llit_83]
  mov qword ptr [rbp-160], rax
  call rt_alloc16
  mov qword ptr [rbp-168], rax
  mov rdx, rax
  mov qword ptr [rdx], 3
  mov qword ptr [rbp-176], rdx
  mov rax, 2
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
  call rt_alloc16
  mov qword ptr [rbp-224], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov qword ptr [rbp-232], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-240], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-232]
  mov rdx, [rbp-240]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-248], rdx
  mov rax, 44
  mov qword ptr [rbp-256], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-264], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-256]
  mov rdx, [rbp-264]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-272], rdx
  call rt_alloc32
  mov qword ptr [rbp-280], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-248]
  mov rdx, [rbp-280]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-272]
  mov rdx, [rbp-280]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-288], rdx
  call rt_alloc16
  mov qword ptr [rbp-296], rax
  mov rdx, rax
  mov qword ptr [rdx], 7
  mov qword ptr [rbp-304], rdx
  lea rax, [rip + .Llit_40]
  mov qword ptr [rbp-312], rax
  lea rax, [rip + .Llit_63]
  mov qword ptr [rbp-320], rax
  mov rdi, rax
  call rt_strUnpack
  mov qword ptr [rbp-328], rax
  mov rdi, rax
  call vuna_Base_x46_Data_x46_List_x46_concatMap_x36_s9180
  mov qword ptr [rbp-336], rax
  mov rdi, rax
  call rt_strPack
  mov qword ptr [rbp-344], rax
  mov rdi, [rbp-312]
  mov rsi, rax
  call rt_str_concat
  mov qword ptr [rbp-352], rax
  call rt_alloc32
  mov qword ptr [rbp-360], rax
  mov rdx, rax
  mov qword ptr [rdx], 18
  mov rax, [rbp-304]
  mov rdx, [rbp-360]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-352]
  mov rdx, [rbp-360]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-368], rdx
  lea rax, [rip + .Llit_137]
  mov qword ptr [rbp-376], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-384], rax
  mov rdx, rax
  mov qword ptr [rdx], 34
  mov rax, [rbp-376]
  mov rdx, [rbp-384]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-392], rdx
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-400], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-408], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-400]
  mov rdx, [rbp-408]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-416], rdx
  call rt_alloc16
  mov qword ptr [rbp-424], rax
  mov rdx, rax
  mov qword ptr [rdx], 4
  mov qword ptr [rbp-432], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-440], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-432]
  mov rdx, [rbp-440]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-448], rdx
  call rt_alloc32
  mov qword ptr [rbp-456], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-416]
  mov rdx, [rbp-456]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-448]
  mov rdx, [rbp-456]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-464], rdx
  lea rax, [rip + .Llit_94]
  mov qword ptr [rbp-472], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-480], rax
  call rt_alloc16
  mov qword ptr [rbp-488], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov qword ptr [rbp-496], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-504], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-496]
  mov rdx, [rbp-504]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-512], rdx
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-520], rax
  mov rdx, rax
  mov qword ptr [rdx], 22
  mov rax, [rbp-472]
  mov rdx, [rbp-520]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-480]
  mov rdx, [rbp-520]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-512]
  mov rdx, [rbp-520]
  mov qword ptr [rdx+24], rax
  mov qword ptr [rbp-528], rdx
  lea rax, [rip + .Llit_95]
  mov qword ptr [rbp-536], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-544], rax
  mov rax, 15
  mov qword ptr [rbp-552], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-560], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-552]
  mov rdx, [rbp-560]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-568], rdx
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-576], rax
  mov rdx, rax
  mov qword ptr [rdx], 22
  mov rax, [rbp-536]
  mov rdx, [rbp-576]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-544]
  mov rdx, [rbp-576]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-568]
  mov rdx, [rbp-576]
  mov qword ptr [rdx+24], rax
  mov qword ptr [rbp-584], rdx
  call rt_alloc16
  mov qword ptr [rbp-592], rax
  mov rdx, rax
  mov qword ptr [rdx], 8
  mov qword ptr [rbp-600], rdx
  call rt_alloc16
  mov qword ptr [rbp-608], rax
  mov rdx, rax
  mov qword ptr [rdx], 7
  mov qword ptr [rbp-616], rdx
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-624], rax
  mov rax, 0
  mov qword ptr [rbp-632], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-640], rax
  mov rdx, rax
  mov qword ptr [rdx], 3
  mov rax, [rbp-616]
  mov rdx, [rbp-640]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-624]
  mov rdx, [rbp-640]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-632]
  mov rdx, [rbp-640]
  mov qword ptr [rdx+24], rax
  mov qword ptr [rbp-648], rdx
  call rt_alloc32
  mov qword ptr [rbp-656], rax
  mov rdx, rax
  mov qword ptr [rdx], 16
  mov rax, [rbp-600]
  mov rdx, [rbp-656]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-648]
  mov rdx, [rbp-656]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-664], rdx
  call rt_alloc16
  mov qword ptr [rbp-672], rax
  mov rdx, rax
  mov qword ptr [rdx], 3
  mov qword ptr [rbp-680], rdx
  mov rax, 0
  mov qword ptr [rbp-688], rax
  call rt_alloc32
  mov qword ptr [rbp-696], rax
  mov rdx, rax
  mov qword ptr [rdx], 2
  mov rax, [rbp-680]
  mov rdx, [rbp-696]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-688]
  mov rdx, [rbp-696]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-704], rdx
  call rt_alloc16
  mov qword ptr [rbp-712], rax
  mov rdx, rax
  mov qword ptr [rdx], 8
  mov qword ptr [rbp-720], rdx
  call rt_alloc32
  mov qword ptr [rbp-728], rax
  mov rdx, rax
  mov qword ptr [rdx], 15
  mov rax, [rbp-704]
  mov rdx, [rbp-728]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-720]
  mov rdx, [rbp-728]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-736], rdx
  lea rax, [rip + .Llit_83]
  mov qword ptr [rbp-744], rax
  call rt_alloc16
  mov qword ptr [rbp-752], rax
  mov rdx, rax
  mov qword ptr [rdx], 3
  mov qword ptr [rbp-760], rdx
  mov rax, 1
  mov qword ptr [rbp-768], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-776], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-768]
  mov rdx, [rbp-776]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-784], rdx
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-792], rax
  mov rdx, rax
  mov qword ptr [rdx], 22
  mov rax, [rbp-744]
  mov rdx, [rbp-792]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-760]
  mov rdx, [rbp-792]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-784]
  mov rdx, [rbp-792]
  mov qword ptr [rdx+24], rax
  mov qword ptr [rbp-800], rdx
  lea rax, [rip + .Llit_74]
  mov qword ptr [rbp-808], rax
  call rt_alloc16
  mov qword ptr [rbp-816], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov qword ptr [rbp-824], rdx
  mov rax, 4
  mov qword ptr [rbp-832], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-840], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-832]
  mov rdx, [rbp-840]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-848], rdx
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-856], rax
  mov rdx, rax
  mov qword ptr [rdx], 22
  mov rax, [rbp-808]
  mov rdx, [rbp-856]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-824]
  mov rdx, [rbp-856]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-848]
  mov rdx, [rbp-856]
  mov qword ptr [rdx+24], rax
  mov qword ptr [rbp-864], rdx
  lea rax, [rip + .Llit_84]
  mov qword ptr [rbp-872], rax
  lea rax, [rip + .Llit_137]
  mov qword ptr [rbp-880], rax
  call rt_alloc32
  mov qword ptr [rbp-888], rax
  mov rdx, rax
  mov qword ptr [rdx], 37
  mov rax, [rbp-872]
  mov rdx, [rbp-888]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-880]
  mov rdx, [rbp-888]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-896], rdx
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-904], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-912], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-904]
  mov rdx, [rbp-912]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-920], rdx
  call rt_alloc16
  mov qword ptr [rbp-928], rax
  mov rdx, rax
  mov qword ptr [rdx], 3
  mov qword ptr [rbp-936], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-944], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-936]
  mov rdx, [rbp-944]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-952], rdx
  call rt_alloc32
  mov qword ptr [rbp-960], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-920]
  mov rdx, [rbp-960]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-952]
  mov rdx, [rbp-960]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-968], rdx
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-976], rax
  call rt_alloc32
  mov qword ptr [rbp-984], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-968]
  mov rdx, [rbp-984]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-976]
  mov rdx, [rbp-984]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-992], rdx
  call rt_alloc32
  mov qword ptr [rbp-1000], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-896]
  mov rdx, [rbp-1000]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-992]
  mov rdx, [rbp-1000]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-1008], rdx
  call rt_alloc32
  mov qword ptr [rbp-1016], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-864]
  mov rdx, [rbp-1016]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1008]
  mov rdx, [rbp-1016]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-1024], rdx
  call rt_alloc32
  mov qword ptr [rbp-1032], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-800]
  mov rdx, [rbp-1032]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1024]
  mov rdx, [rbp-1032]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-1040], rdx
  call rt_alloc32
  mov qword ptr [rbp-1048], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-736]
  mov rdx, [rbp-1048]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1040]
  mov rdx, [rbp-1048]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-1056], rdx
  call rt_alloc32
  mov qword ptr [rbp-1064], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-664]
  mov rdx, [rbp-1064]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1056]
  mov rdx, [rbp-1064]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-1072], rdx
  call rt_alloc32
  mov qword ptr [rbp-1080], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-584]
  mov rdx, [rbp-1080]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1072]
  mov rdx, [rbp-1080]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-1088], rdx
  call rt_alloc32
  mov qword ptr [rbp-1096], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-528]
  mov rdx, [rbp-1096]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1088]
  mov rdx, [rbp-1096]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-1104], rdx
  call rt_alloc32
  mov qword ptr [rbp-1112], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-464]
  mov rdx, [rbp-1112]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1104]
  mov rdx, [rbp-1112]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-1120], rdx
  call rt_alloc32
  mov qword ptr [rbp-1128], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-392]
  mov rdx, [rbp-1128]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1120]
  mov rdx, [rbp-1128]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-1136], rdx
  call rt_alloc32
  mov qword ptr [rbp-1144], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-368]
  mov rdx, [rbp-1144]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1136]
  mov rdx, [rbp-1144]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-1152], rdx
  call rt_alloc32
  mov qword ptr [rbp-1160], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-288]
  mov rdx, [rbp-1160]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1152]
  mov rdx, [rbp-1160]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-1168], rdx
  call rt_alloc32
  mov qword ptr [rbp-1176], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-216]
  mov rdx, [rbp-1176]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1168]
  mov rdx, [rbp-1176]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-1184], rdx
  call rt_alloc32
  mov qword ptr [rbp-1192], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-152]
  mov rdx, [rbp-1192]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1184]
  mov rdx, [rbp-1192]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-1200], rdx
  call rt_alloc32
  mov qword ptr [rbp-1208], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-88]
  mov rdx, [rbp-1208]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1200]
  mov rdx, [rbp-1208]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-1216], rax
  mov rdi, [rbp-16]
  mov rsi, [rbp-24]
  mov rdx, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Target_x46_Native_x46_Abi_x46_rtFunc
.globl vuna_Vuna_x46_Target_x46_Native_x46_ObsRuntime_x46_obsMemNaFn
vuna_Vuna_x46_Target_x46_Native_x46_ObsRuntime_x46_obsMemNaFn:
  push rbp
  mov rbp, rsp
  sub rsp, 3472
  mov qword ptr [rbp-8], 0
  lea rax, [rip + .Llit_138]
  mov qword ptr [rbp-16], rax
  mov rax, 24
  mov qword ptr [rbp-24], rax
  lea rax, [rip + .Llit_72]
  mov qword ptr [rbp-32], rax
  lea rax, [rip + .Llit_112]
  mov qword ptr [rbp-40], rax
  mov rdi, rax
  call rt_strUnpack
  mov qword ptr [rbp-48], rax
  mov rdi, rax
  call vuna_Base_x46_Data_x46_List_x46_concatMap_x36_s9180
  mov qword ptr [rbp-56], rax
  mov rdi, rax
  call rt_strPack
  mov qword ptr [rbp-64], rax
  mov rdi, [rbp-32]
  mov rsi, rax
  call rt_str_concat
  mov qword ptr [rbp-72], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-80], rax
  mov rdx, rax
  mov qword ptr [rdx], 38
  mov rax, [rbp-72]
  mov rdx, [rbp-80]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-88], rdx
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-96], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-104], rax
  call rt_alloc32
  mov qword ptr [rbp-112], rax
  mov rdx, rax
  mov qword ptr [rdx], 25
  mov rax, [rbp-96]
  mov rdx, [rbp-112]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-104]
  mov rdx, [rbp-112]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-120], rdx
  lea rax, [rip + .Llit_81]
  mov qword ptr [rbp-128], rax
  lea rax, [rip + .Llit_139]
  mov qword ptr [rbp-136], rax
  call rt_alloc32
  mov qword ptr [rbp-144], rax
  mov rdx, rax
  mov qword ptr [rdx], 37
  mov rax, [rbp-128]
  mov rdx, [rbp-144]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-136]
  mov rdx, [rbp-144]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-152], rdx
  call rt_alloc16
  mov qword ptr [rbp-160], rax
  mov rdx, rax
  mov qword ptr [rdx], 4
  mov qword ptr [rbp-168], rdx
  lea rax, [rip + .Llit_40]
  mov qword ptr [rbp-176], rax
  lea rax, [rip + .Llit_48]
  mov qword ptr [rbp-184], rax
  mov rdi, rax
  call rt_strUnpack
  mov qword ptr [rbp-192], rax
  mov rdi, rax
  call vuna_Base_x46_Data_x46_List_x46_concatMap_x36_s9180
  mov qword ptr [rbp-200], rax
  mov rdi, rax
  call rt_strPack
  mov qword ptr [rbp-208], rax
  mov rdi, [rbp-176]
  mov rsi, rax
  call rt_str_concat
  mov qword ptr [rbp-216], rax
  call rt_alloc32
  mov qword ptr [rbp-224], rax
  mov rdx, rax
  mov qword ptr [rdx], 18
  mov rax, [rbp-168]
  mov rdx, [rbp-224]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-216]
  mov rdx, [rbp-224]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-232], rdx
  call rt_alloc16
  mov qword ptr [rbp-240], rax
  mov rdx, rax
  mov qword ptr [rdx], 3
  mov qword ptr [rbp-248], rdx
  mov rax, [rip + rt_caf_Vuna_x46_Target_x46_Native_x46_ObsRuntime_x46_obsLineLabel]
  mov qword ptr [rbp-256], rax
  call rt_alloc32
  mov qword ptr [rbp-264], rax
  mov rdx, rax
  mov qword ptr [rdx], 18
  mov rax, [rbp-248]
  mov rdx, [rbp-264]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-256]
  mov rdx, [rbp-264]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-272], rdx
  call rt_alloc16
  mov qword ptr [rbp-280], rax
  mov rdx, rax
  mov qword ptr [rdx], 2
  mov qword ptr [rbp-288], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-296], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-288]
  mov rdx, [rbp-296]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-304], rdx
  mov rax, [rip + rt_caf_Vuna_x46_Target_x46_Native_x46_ObsRuntime_x46_obsLineBytes]
  mov qword ptr [rbp-312], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-320], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-312]
  mov rdx, [rbp-320]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-328], rdx
  call rt_alloc32
  mov qword ptr [rbp-336], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-304]
  mov rdx, [rbp-336]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-328]
  mov rdx, [rbp-336]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-344], rdx
  lea rax, [rip + .Llit_72]
  mov qword ptr [rbp-352], rax
  lea rax, [rip + .Llit_107]
  mov qword ptr [rbp-360], rax
  mov rdi, rax
  call rt_strUnpack
  mov qword ptr [rbp-368], rax
  mov rdi, rax
  call vuna_Base_x46_Data_x46_List_x46_concatMap_x36_s9180
  mov qword ptr [rbp-376], rax
  mov rdi, rax
  call rt_strPack
  mov qword ptr [rbp-384], rax
  mov rdi, [rbp-352]
  mov rsi, rax
  call rt_str_concat
  mov qword ptr [rbp-392], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-400], rax
  mov rdx, rax
  mov qword ptr [rdx], 38
  mov rax, [rbp-392]
  mov rdx, [rbp-400]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-408], rdx
  call rt_alloc16
  mov qword ptr [rbp-416], rax
  mov rdx, rax
  mov qword ptr [rdx], 5
  mov qword ptr [rbp-424], rdx
  mov rax, 0
  mov r11, 8
  mov r10, 0
  mov r8, 2
  add r10, r8
  imul r11, r10
  sub rax, r11
  mov qword ptr [rbp-432], rax
  call rt_alloc32
  mov qword ptr [rbp-440], rax
  mov rdx, rax
  mov qword ptr [rdx], 2
  mov rax, [rbp-424]
  mov rdx, [rbp-440]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-432]
  mov rdx, [rbp-440]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-448], rdx
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-456], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-464], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-456]
  mov rdx, [rbp-464]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-472], rdx
  call rt_alloc32
  mov qword ptr [rbp-480], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-448]
  mov rdx, [rbp-480]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-472]
  mov rdx, [rbp-480]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-488], rdx
  lea rax, [rip + .Llit_72]
  mov qword ptr [rbp-496], rax
  lea rax, [rip + .Llit_120]
  mov qword ptr [rbp-504], rax
  mov rdi, rax
  call rt_strUnpack
  mov qword ptr [rbp-512], rax
  mov rdi, rax
  call vuna_Base_x46_Data_x46_List_x46_concatMap_x36_s9180
  mov qword ptr [rbp-520], rax
  mov rdi, rax
  call rt_strPack
  mov qword ptr [rbp-528], rax
  mov rdi, [rbp-496]
  mov rsi, rax
  call rt_str_concat
  mov qword ptr [rbp-536], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-544], rax
  mov rdx, rax
  mov qword ptr [rdx], 38
  mov rax, [rbp-536]
  mov rdx, [rbp-544]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-552], rdx
  call rt_alloc16
  mov qword ptr [rbp-560], rax
  mov rdx, rax
  mov qword ptr [rdx], 4
  mov qword ptr [rbp-568], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-576], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-568]
  mov rdx, [rbp-576]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-584], rdx
  lea rax, [rip + rt_zero_ctor]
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
  call rt_alloc32
  mov qword ptr [rbp-616], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-584]
  mov rdx, [rbp-616]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-608]
  mov rdx, [rbp-616]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-624], rdx
  call rt_alloc16
  mov qword ptr [rbp-632], rax
  mov rdx, rax
  mov qword ptr [rdx], 3
  mov qword ptr [rbp-640], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-648], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-640]
  mov rdx, [rbp-648]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-656], rdx
  call rt_alloc16
  mov qword ptr [rbp-664], rax
  mov rdx, rax
  mov qword ptr [rdx], 5
  mov qword ptr [rbp-672], rdx
  mov rax, 0
  mov r11, 8
  mov r10, 0
  mov r8, 2
  add r10, r8
  imul r11, r10
  sub rax, r11
  mov qword ptr [rbp-680], rax
  call rt_alloc32
  mov qword ptr [rbp-688], rax
  mov rdx, rax
  mov qword ptr [rdx], 2
  mov rax, [rbp-672]
  mov rdx, [rbp-688]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-680]
  mov rdx, [rbp-688]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-696], rdx
  call rt_alloc32
  mov qword ptr [rbp-704], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-656]
  mov rdx, [rbp-704]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-696]
  mov rdx, [rbp-704]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-712], rdx
  lea rax, [rip + .Llit_72]
  mov qword ptr [rbp-720], rax
  lea rax, [rip + .Llit_110]
  mov qword ptr [rbp-728], rax
  mov rdi, rax
  call rt_strUnpack
  mov qword ptr [rbp-736], rax
  mov rdi, rax
  call vuna_Base_x46_Data_x46_List_x46_concatMap_x36_s9180
  mov qword ptr [rbp-744], rax
  mov rdi, rax
  call rt_strPack
  mov qword ptr [rbp-752], rax
  mov rdi, [rbp-720]
  mov rsi, rax
  call rt_str_concat
  mov qword ptr [rbp-760], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-768], rax
  mov rdx, rax
  mov qword ptr [rdx], 38
  mov rax, [rbp-760]
  mov rdx, [rbp-768]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-776], rdx
  call rt_alloc16
  mov qword ptr [rbp-784], rax
  mov rdx, rax
  mov qword ptr [rdx], 5
  mov qword ptr [rbp-792], rdx
  mov rax, 0
  mov r11, 8
  mov r10, 0
  mov r8, 2
  add r10, r8
  imul r11, r10
  sub rax, r11
  mov qword ptr [rbp-800], rax
  call rt_alloc32
  mov qword ptr [rbp-808], rax
  mov rdx, rax
  mov qword ptr [rdx], 2
  mov rax, [rbp-792]
  mov rdx, [rbp-808]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-800]
  mov rdx, [rbp-808]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-816], rdx
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-824], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-832], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-824]
  mov rdx, [rbp-832]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-840], rdx
  call rt_alloc32
  mov qword ptr [rbp-848], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-816]
  mov rdx, [rbp-848]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-840]
  mov rdx, [rbp-848]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-856], rdx
  call rt_alloc16
  mov qword ptr [rbp-864], rax
  mov rdx, rax
  mov qword ptr [rdx], 4
  mov qword ptr [rbp-872], rdx
  lea rax, [rip + .Llit_40]
  mov qword ptr [rbp-880], rax
  lea rax, [rip + .Llit_51]
  mov qword ptr [rbp-888], rax
  mov rdi, rax
  call rt_strUnpack
  mov qword ptr [rbp-896], rax
  mov rdi, rax
  call vuna_Base_x46_Data_x46_List_x46_concatMap_x36_s9180
  mov qword ptr [rbp-904], rax
  mov rdi, rax
  call rt_strPack
  mov qword ptr [rbp-912], rax
  mov rdi, [rbp-880]
  mov rsi, rax
  call rt_str_concat
  mov qword ptr [rbp-920], rax
  call rt_alloc32
  mov qword ptr [rbp-928], rax
  mov rdx, rax
  mov qword ptr [rdx], 18
  mov rax, [rbp-872]
  mov rdx, [rbp-928]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-920]
  mov rdx, [rbp-928]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-936], rdx
  call rt_alloc16
  mov qword ptr [rbp-944], rax
  mov rdx, rax
  mov qword ptr [rdx], 3
  mov qword ptr [rbp-952], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-960], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-952]
  mov rdx, [rbp-960]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-968], rdx
  call rt_alloc16
  mov qword ptr [rbp-976], rax
  mov rdx, rax
  mov qword ptr [rdx], 5
  mov qword ptr [rbp-984], rdx
  mov rax, 0
  mov r11, 8
  mov r10, 0
  mov r8, 2
  add r10, r8
  imul r11, r10
  sub rax, r11
  mov qword ptr [rbp-992], rax
  call rt_alloc32
  mov qword ptr [rbp-1000], rax
  mov rdx, rax
  mov qword ptr [rdx], 2
  mov rax, [rbp-984]
  mov rdx, [rbp-1000]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-992]
  mov rdx, [rbp-1000]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-1008], rdx
  call rt_alloc32
  mov qword ptr [rbp-1016], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-968]
  mov rdx, [rbp-1016]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1008]
  mov rdx, [rbp-1016]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-1024], rdx
  call rt_alloc16
  mov qword ptr [rbp-1032], rax
  mov rdx, rax
  mov qword ptr [rdx], 2
  mov qword ptr [rbp-1040], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1048], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-1040]
  mov rdx, [rbp-1048]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-1056], rdx
  mov rax, [rip + rt_caf_Vuna_x46_Target_x46_Native_x46_ObsRuntime_x46_obsLineBytes]
  mov qword ptr [rbp-1064], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1072], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1064]
  mov rdx, [rbp-1072]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-1080], rdx
  call rt_alloc32
  mov qword ptr [rbp-1088], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-1056]
  mov rdx, [rbp-1088]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1080]
  mov rdx, [rbp-1088]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-1096], rdx
  lea rax, [rip + .Llit_72]
  mov qword ptr [rbp-1104], rax
  lea rax, [rip + .Llit_107]
  mov qword ptr [rbp-1112], rax
  mov rdi, rax
  call rt_strUnpack
  mov qword ptr [rbp-1120], rax
  mov rdi, rax
  call vuna_Base_x46_Data_x46_List_x46_concatMap_x36_s9180
  mov qword ptr [rbp-1128], rax
  mov rdi, rax
  call rt_strPack
  mov qword ptr [rbp-1136], rax
  mov rdi, [rbp-1104]
  mov rsi, rax
  call rt_str_concat
  mov qword ptr [rbp-1144], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1152], rax
  mov rdx, rax
  mov qword ptr [rdx], 38
  mov rax, [rbp-1144]
  mov rdx, [rbp-1152]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-1160], rdx
  call rt_alloc16
  mov qword ptr [rbp-1168], rax
  mov rdx, rax
  mov qword ptr [rdx], 5
  mov qword ptr [rbp-1176], rdx
  mov rax, 0
  mov r11, 8
  mov r10, 0
  mov r8, 2
  add r10, r8
  imul r11, r10
  sub rax, r11
  mov qword ptr [rbp-1184], rax
  call rt_alloc32
  mov qword ptr [rbp-1192], rax
  mov rdx, rax
  mov qword ptr [rdx], 2
  mov rax, [rbp-1176]
  mov rdx, [rbp-1192]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1184]
  mov rdx, [rbp-1192]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-1200], rdx
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-1208], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1216], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-1208]
  mov rdx, [rbp-1216]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-1224], rdx
  call rt_alloc32
  mov qword ptr [rbp-1232], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-1200]
  mov rdx, [rbp-1232]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1224]
  mov rdx, [rbp-1232]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-1240], rdx
  call rt_alloc16
  mov qword ptr [rbp-1248], rax
  mov rdx, rax
  mov qword ptr [rdx], 4
  mov qword ptr [rbp-1256], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1264], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-1256]
  mov rdx, [rbp-1264]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-1272], rdx
  mov rax, [rip + rt_caf_Vuna_x46_Target_x46_Native_x46_ObsRuntime_x46_obsPidLabel]
  mov qword ptr [rbp-1280], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1288], rax
  mov rdx, rax
  mov qword ptr [rdx], 5
  mov rax, [rbp-1280]
  mov rdx, [rbp-1288]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-1296], rdx
  call rt_alloc32
  mov qword ptr [rbp-1304], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-1272]
  mov rdx, [rbp-1304]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1296]
  mov rdx, [rbp-1304]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-1312], rdx
  call rt_alloc16
  mov qword ptr [rbp-1320], rax
  mov rdx, rax
  mov qword ptr [rdx], 3
  mov qword ptr [rbp-1328], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1336], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-1328]
  mov rdx, [rbp-1336]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-1344], rdx
  call rt_alloc16
  mov qword ptr [rbp-1352], rax
  mov rdx, rax
  mov qword ptr [rdx], 5
  mov qword ptr [rbp-1360], rdx
  mov rax, 0
  mov r11, 8
  mov r10, 0
  mov r8, 2
  add r10, r8
  imul r11, r10
  sub rax, r11
  mov qword ptr [rbp-1368], rax
  call rt_alloc32
  mov qword ptr [rbp-1376], rax
  mov rdx, rax
  mov qword ptr [rdx], 2
  mov rax, [rbp-1360]
  mov rdx, [rbp-1376]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1368]
  mov rdx, [rbp-1376]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-1384], rdx
  call rt_alloc32
  mov qword ptr [rbp-1392], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-1344]
  mov rdx, [rbp-1392]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1384]
  mov rdx, [rbp-1392]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-1400], rdx
  lea rax, [rip + .Llit_72]
  mov qword ptr [rbp-1408], rax
  lea rax, [rip + .Llit_110]
  mov qword ptr [rbp-1416], rax
  mov rdi, rax
  call rt_strUnpack
  mov qword ptr [rbp-1424], rax
  mov rdi, rax
  call vuna_Base_x46_Data_x46_List_x46_concatMap_x36_s9180
  mov qword ptr [rbp-1432], rax
  mov rdi, rax
  call rt_strPack
  mov qword ptr [rbp-1440], rax
  mov rdi, [rbp-1408]
  mov rsi, rax
  call rt_str_concat
  mov qword ptr [rbp-1448], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1456], rax
  mov rdx, rax
  mov qword ptr [rdx], 38
  mov rax, [rbp-1448]
  mov rdx, [rbp-1456]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-1464], rdx
  call rt_alloc16
  mov qword ptr [rbp-1472], rax
  mov rdx, rax
  mov qword ptr [rdx], 5
  mov qword ptr [rbp-1480], rdx
  mov rax, 0
  mov r11, 8
  mov r10, 0
  mov r8, 2
  add r10, r8
  imul r11, r10
  sub rax, r11
  mov qword ptr [rbp-1488], rax
  call rt_alloc32
  mov qword ptr [rbp-1496], rax
  mov rdx, rax
  mov qword ptr [rdx], 2
  mov rax, [rbp-1480]
  mov rdx, [rbp-1496]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1488]
  mov rdx, [rbp-1496]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-1504], rdx
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-1512], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1520], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-1512]
  mov rdx, [rbp-1520]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-1528], rdx
  call rt_alloc32
  mov qword ptr [rbp-1536], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-1504]
  mov rdx, [rbp-1536]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1528]
  mov rdx, [rbp-1536]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-1544], rdx
  call rt_alloc16
  mov qword ptr [rbp-1552], rax
  mov rdx, rax
  mov qword ptr [rdx], 4
  mov qword ptr [rbp-1560], rdx
  lea rax, [rip + .Llit_40]
  mov qword ptr [rbp-1568], rax
  lea rax, [rip + .Llit_45]
  mov qword ptr [rbp-1576], rax
  mov rdi, rax
  call rt_strUnpack
  mov qword ptr [rbp-1584], rax
  mov rdi, rax
  call vuna_Base_x46_Data_x46_List_x46_concatMap_x36_s9180
  mov qword ptr [rbp-1592], rax
  mov rdi, rax
  call rt_strPack
  mov qword ptr [rbp-1600], rax
  mov rdi, [rbp-1568]
  mov rsi, rax
  call rt_str_concat
  mov qword ptr [rbp-1608], rax
  call rt_alloc32
  mov qword ptr [rbp-1616], rax
  mov rdx, rax
  mov qword ptr [rdx], 18
  mov rax, [rbp-1560]
  mov rdx, [rbp-1616]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1608]
  mov rdx, [rbp-1616]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-1624], rdx
  call rt_alloc16
  mov qword ptr [rbp-1632], rax
  mov rdx, rax
  mov qword ptr [rdx], 3
  mov qword ptr [rbp-1640], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1648], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-1640]
  mov rdx, [rbp-1648]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-1656], rdx
  call rt_alloc16
  mov qword ptr [rbp-1664], rax
  mov rdx, rax
  mov qword ptr [rdx], 5
  mov qword ptr [rbp-1672], rdx
  mov rax, 0
  mov r11, 8
  mov r10, 0
  mov r8, 2
  add r10, r8
  imul r11, r10
  sub rax, r11
  mov qword ptr [rbp-1680], rax
  call rt_alloc32
  mov qword ptr [rbp-1688], rax
  mov rdx, rax
  mov qword ptr [rdx], 2
  mov rax, [rbp-1672]
  mov rdx, [rbp-1688]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1680]
  mov rdx, [rbp-1688]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-1696], rdx
  call rt_alloc32
  mov qword ptr [rbp-1704], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-1656]
  mov rdx, [rbp-1704]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1696]
  mov rdx, [rbp-1704]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-1712], rdx
  call rt_alloc16
  mov qword ptr [rbp-1720], rax
  mov rdx, rax
  mov qword ptr [rdx], 2
  mov qword ptr [rbp-1728], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1736], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-1728]
  mov rdx, [rbp-1736]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-1744], rdx
  mov rax, [rip + rt_caf_Vuna_x46_Target_x46_Native_x46_ObsRuntime_x46_obsLineBytes]
  mov qword ptr [rbp-1752], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1760], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1752]
  mov rdx, [rbp-1760]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-1768], rdx
  call rt_alloc32
  mov qword ptr [rbp-1776], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-1744]
  mov rdx, [rbp-1776]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1768]
  mov rdx, [rbp-1776]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-1784], rdx
  lea rax, [rip + .Llit_72]
  mov qword ptr [rbp-1792], rax
  lea rax, [rip + .Llit_107]
  mov qword ptr [rbp-1800], rax
  mov rdi, rax
  call rt_strUnpack
  mov qword ptr [rbp-1808], rax
  mov rdi, rax
  call vuna_Base_x46_Data_x46_List_x46_concatMap_x36_s9180
  mov qword ptr [rbp-1816], rax
  mov rdi, rax
  call rt_strPack
  mov qword ptr [rbp-1824], rax
  mov rdi, [rbp-1792]
  mov rsi, rax
  call rt_str_concat
  mov qword ptr [rbp-1832], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1840], rax
  mov rdx, rax
  mov qword ptr [rdx], 38
  mov rax, [rbp-1832]
  mov rdx, [rbp-1840]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-1848], rdx
  call rt_alloc16
  mov qword ptr [rbp-1856], rax
  mov rdx, rax
  mov qword ptr [rdx], 5
  mov qword ptr [rbp-1864], rdx
  mov rax, 0
  mov r11, 8
  mov r10, 0
  mov r8, 2
  add r10, r8
  imul r11, r10
  sub rax, r11
  mov qword ptr [rbp-1872], rax
  call rt_alloc32
  mov qword ptr [rbp-1880], rax
  mov rdx, rax
  mov qword ptr [rdx], 2
  mov rax, [rbp-1864]
  mov rdx, [rbp-1880]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1872]
  mov rdx, [rbp-1880]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-1888], rdx
  lea rax, [rip + rt_zero_ctor]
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
  call rt_alloc32
  mov qword ptr [rbp-1920], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-1888]
  mov rdx, [rbp-1920]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1912]
  mov rdx, [rbp-1920]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-1928], rdx
  call rt_alloc16
  mov qword ptr [rbp-1936], rax
  mov rdx, rax
  mov qword ptr [rdx], 4
  mov qword ptr [rbp-1944], rdx
  mov rax, [rip + rt_caf_Vuna_x46_Target_x46_Native_x46_Abi_x46_nativeTcbIdOff]
  mov qword ptr [rbp-1952], rax
  call rt_alloc32
  mov qword ptr [rbp-1960], rax
  mov rdx, rax
  mov qword ptr [rdx], 12
  mov rax, [rbp-1944]
  mov rdx, [rbp-1960]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1952]
  mov rdx, [rbp-1960]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-1968], rdx
  call rt_alloc16
  mov qword ptr [rbp-1976], rax
  mov rdx, rax
  mov qword ptr [rdx], 3
  mov qword ptr [rbp-1984], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1992], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-1984]
  mov rdx, [rbp-1992]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-2000], rdx
  call rt_alloc16
  mov qword ptr [rbp-2008], rax
  mov rdx, rax
  mov qword ptr [rdx], 5
  mov qword ptr [rbp-2016], rdx
  mov rax, 0
  mov r11, 8
  mov r10, 0
  mov r8, 2
  add r10, r8
  imul r11, r10
  sub rax, r11
  mov qword ptr [rbp-2024], rax
  call rt_alloc32
  mov qword ptr [rbp-2032], rax
  mov rdx, rax
  mov qword ptr [rdx], 2
  mov rax, [rbp-2016]
  mov rdx, [rbp-2032]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-2024]
  mov rdx, [rbp-2032]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-2040], rdx
  call rt_alloc32
  mov qword ptr [rbp-2048], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-2000]
  mov rdx, [rbp-2048]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-2040]
  mov rdx, [rbp-2048]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-2056], rdx
  lea rax, [rip + .Llit_72]
  mov qword ptr [rbp-2064], rax
  lea rax, [rip + .Llit_110]
  mov qword ptr [rbp-2072], rax
  mov rdi, rax
  call rt_strUnpack
  mov qword ptr [rbp-2080], rax
  mov rdi, rax
  call vuna_Base_x46_Data_x46_List_x46_concatMap_x36_s9180
  mov qword ptr [rbp-2088], rax
  mov rdi, rax
  call rt_strPack
  mov qword ptr [rbp-2096], rax
  mov rdi, [rbp-2064]
  mov rsi, rax
  call rt_str_concat
  mov qword ptr [rbp-2104], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-2112], rax
  mov rdx, rax
  mov qword ptr [rdx], 38
  mov rax, [rbp-2104]
  mov rdx, [rbp-2112]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-2120], rdx
  call rt_alloc16
  mov qword ptr [rbp-2128], rax
  mov rdx, rax
  mov qword ptr [rdx], 5
  mov qword ptr [rbp-2136], rdx
  mov rax, 0
  mov r11, 8
  mov r10, 0
  mov r8, 2
  add r10, r8
  imul r11, r10
  sub rax, r11
  mov qword ptr [rbp-2144], rax
  call rt_alloc32
  mov qword ptr [rbp-2152], rax
  mov rdx, rax
  mov qword ptr [rdx], 2
  mov rax, [rbp-2136]
  mov rdx, [rbp-2152]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-2144]
  mov rdx, [rbp-2152]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-2160], rdx
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-2168], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-2176], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-2168]
  mov rdx, [rbp-2176]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-2184], rdx
  call rt_alloc32
  mov qword ptr [rbp-2192], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-2160]
  mov rdx, [rbp-2192]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-2184]
  mov rdx, [rbp-2192]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-2200], rdx
  call rt_alloc16
  mov qword ptr [rbp-2208], rax
  mov rdx, rax
  mov qword ptr [rdx], 4
  mov qword ptr [rbp-2216], rdx
  lea rax, [rip + .Llit_40]
  mov qword ptr [rbp-2224], rax
  lea rax, [rip + .Llit_70]
  mov qword ptr [rbp-2232], rax
  mov rdi, rax
  call rt_strUnpack
  mov qword ptr [rbp-2240], rax
  mov rdi, rax
  call vuna_Base_x46_Data_x46_List_x46_concatMap_x36_s9180
  mov qword ptr [rbp-2248], rax
  mov rdi, rax
  call rt_strPack
  mov qword ptr [rbp-2256], rax
  mov rdi, [rbp-2224]
  mov rsi, rax
  call rt_str_concat
  mov qword ptr [rbp-2264], rax
  call rt_alloc32
  mov qword ptr [rbp-2272], rax
  mov rdx, rax
  mov qword ptr [rdx], 18
  mov rax, [rbp-2216]
  mov rdx, [rbp-2272]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-2264]
  mov rdx, [rbp-2272]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-2280], rdx
  call rt_alloc16
  mov qword ptr [rbp-2288], rax
  mov rdx, rax
  mov qword ptr [rdx], 3
  mov qword ptr [rbp-2296], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-2304], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-2296]
  mov rdx, [rbp-2304]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-2312], rdx
  call rt_alloc16
  mov qword ptr [rbp-2320], rax
  mov rdx, rax
  mov qword ptr [rdx], 5
  mov qword ptr [rbp-2328], rdx
  mov rax, 0
  mov r11, 8
  mov r10, 0
  mov r8, 2
  add r10, r8
  imul r11, r10
  sub rax, r11
  mov qword ptr [rbp-2336], rax
  call rt_alloc32
  mov qword ptr [rbp-2344], rax
  mov rdx, rax
  mov qword ptr [rdx], 2
  mov rax, [rbp-2328]
  mov rdx, [rbp-2344]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-2336]
  mov rdx, [rbp-2344]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-2352], rdx
  call rt_alloc32
  mov qword ptr [rbp-2360], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-2312]
  mov rdx, [rbp-2360]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-2352]
  mov rdx, [rbp-2360]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-2368], rdx
  call rt_alloc16
  mov qword ptr [rbp-2376], rax
  mov rdx, rax
  mov qword ptr [rdx], 2
  mov qword ptr [rbp-2384], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-2392], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-2384]
  mov rdx, [rbp-2392]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-2400], rdx
  mov rax, [rip + rt_caf_Vuna_x46_Target_x46_Native_x46_ObsRuntime_x46_obsLineBytes]
  mov qword ptr [rbp-2408], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-2416], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-2408]
  mov rdx, [rbp-2416]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-2424], rdx
  call rt_alloc32
  mov qword ptr [rbp-2432], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-2400]
  mov rdx, [rbp-2432]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-2424]
  mov rdx, [rbp-2432]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-2440], rdx
  lea rax, [rip + .Llit_72]
  mov qword ptr [rbp-2448], rax
  lea rax, [rip + .Llit_107]
  mov qword ptr [rbp-2456], rax
  mov rdi, rax
  call rt_strUnpack
  mov qword ptr [rbp-2464], rax
  mov rdi, rax
  call vuna_Base_x46_Data_x46_List_x46_concatMap_x36_s9180
  mov qword ptr [rbp-2472], rax
  mov rdi, rax
  call rt_strPack
  mov qword ptr [rbp-2480], rax
  mov rdi, [rbp-2448]
  mov rsi, rax
  call rt_str_concat
  mov qword ptr [rbp-2488], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-2496], rax
  mov rdx, rax
  mov qword ptr [rdx], 38
  mov rax, [rbp-2488]
  mov rdx, [rbp-2496]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-2504], rdx
  call rt_alloc16
  mov qword ptr [rbp-2512], rax
  mov rdx, rax
  mov qword ptr [rdx], 4
  mov qword ptr [rbp-2520], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-2528], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-2520]
  mov rdx, [rbp-2528]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-2536], rdx
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-2544], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-2552], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-2544]
  mov rdx, [rbp-2552]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-2560], rdx
  call rt_alloc32
  mov qword ptr [rbp-2568], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-2536]
  mov rdx, [rbp-2568]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-2560]
  mov rdx, [rbp-2568]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-2576], rdx
  lea rax, [rip + .Llit_72]
  mov qword ptr [rbp-2584], rax
  lea rax, [rip + .Llit_71]
  mov qword ptr [rbp-2592], rax
  mov rdi, rax
  call rt_strUnpack
  mov qword ptr [rbp-2600], rax
  mov rdi, rax
  call vuna_Base_x46_Data_x46_List_x46_concatMap_x36_s9180
  mov qword ptr [rbp-2608], rax
  mov rdi, rax
  call rt_strPack
  mov qword ptr [rbp-2616], rax
  mov rdi, [rbp-2584]
  mov rsi, rax
  call rt_str_concat
  mov qword ptr [rbp-2624], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-2632], rax
  mov rdx, rax
  mov qword ptr [rdx], 38
  mov rax, [rbp-2624]
  mov rdx, [rbp-2632]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-2640], rdx
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-2648], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-2656], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-2648]
  mov rdx, [rbp-2656]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-2664], rdx
  mov rax, 0
  mov qword ptr [rbp-2672], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-2680], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-2672]
  mov rdx, [rbp-2680]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-2688], rdx
  call rt_alloc32
  mov qword ptr [rbp-2696], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-2664]
  mov rdx, [rbp-2696]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-2688]
  mov rdx, [rbp-2696]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-2704], rdx
  call rt_alloc16
  mov qword ptr [rbp-2712], rax
  mov rdx, rax
  mov qword ptr [rdx], 55
  mov qword ptr [rbp-2720], rdx
  lea rax, [rip + .Llit_139]
  mov qword ptr [rbp-2728], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-2736], rax
  mov rdx, rax
  mov qword ptr [rdx], 34
  mov rax, [rbp-2728]
  mov rdx, [rbp-2736]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-2744], rdx
  lea rax, [rip + .Llit_103]
  mov qword ptr [rbp-2752], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-2760], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-2768], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-2776], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-2768]
  mov rdx, [rbp-2776]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-2784], rdx
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-2792], rax
  mov rdx, rax
  mov qword ptr [rdx], 22
  mov rax, [rbp-2752]
  mov rdx, [rbp-2792]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-2760]
  mov rdx, [rbp-2792]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-2784]
  mov rdx, [rbp-2792]
  mov qword ptr [rdx+24], rax
  mov qword ptr [rbp-2800], rdx
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-2808], rax
  call rt_alloc32
  mov qword ptr [rbp-2816], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-2800]
  mov rdx, [rbp-2816]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-2808]
  mov rdx, [rbp-2816]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-2824], rdx
  call rt_alloc32
  mov qword ptr [rbp-2832], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-2744]
  mov rdx, [rbp-2832]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-2824]
  mov rdx, [rbp-2832]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-2840], rdx
  call rt_alloc32
  mov qword ptr [rbp-2848], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-2720]
  mov rdx, [rbp-2848]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-2840]
  mov rdx, [rbp-2848]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-2856], rdx
  call rt_alloc32
  mov qword ptr [rbp-2864], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-2704]
  mov rdx, [rbp-2864]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-2856]
  mov rdx, [rbp-2864]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-2872], rdx
  call rt_alloc32
  mov qword ptr [rbp-2880], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-2640]
  mov rdx, [rbp-2880]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-2872]
  mov rdx, [rbp-2880]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-2888], rdx
  call rt_alloc32
  mov qword ptr [rbp-2896], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-2576]
  mov rdx, [rbp-2896]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-2888]
  mov rdx, [rbp-2896]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-2904], rdx
  call rt_alloc32
  mov qword ptr [rbp-2912], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-2504]
  mov rdx, [rbp-2912]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-2904]
  mov rdx, [rbp-2912]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-2920], rdx
  call rt_alloc32
  mov qword ptr [rbp-2928], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-2440]
  mov rdx, [rbp-2928]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-2920]
  mov rdx, [rbp-2928]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-2936], rdx
  call rt_alloc32
  mov qword ptr [rbp-2944], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-2368]
  mov rdx, [rbp-2944]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-2936]
  mov rdx, [rbp-2944]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-2952], rdx
  call rt_alloc32
  mov qword ptr [rbp-2960], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-2280]
  mov rdx, [rbp-2960]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-2952]
  mov rdx, [rbp-2960]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-2968], rdx
  call rt_alloc32
  mov qword ptr [rbp-2976], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-2200]
  mov rdx, [rbp-2976]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-2968]
  mov rdx, [rbp-2976]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-2984], rdx
  call rt_alloc32
  mov qword ptr [rbp-2992], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-2120]
  mov rdx, [rbp-2992]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-2984]
  mov rdx, [rbp-2992]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-3000], rdx
  call rt_alloc32
  mov qword ptr [rbp-3008], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-2056]
  mov rdx, [rbp-3008]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-3000]
  mov rdx, [rbp-3008]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-3016], rdx
  call rt_alloc32
  mov qword ptr [rbp-3024], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1968]
  mov rdx, [rbp-3024]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-3016]
  mov rdx, [rbp-3024]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-3032], rdx
  call rt_alloc32
  mov qword ptr [rbp-3040], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1928]
  mov rdx, [rbp-3040]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-3032]
  mov rdx, [rbp-3040]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-3048], rdx
  call rt_alloc32
  mov qword ptr [rbp-3056], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1848]
  mov rdx, [rbp-3056]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-3048]
  mov rdx, [rbp-3056]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-3064], rdx
  call rt_alloc32
  mov qword ptr [rbp-3072], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1784]
  mov rdx, [rbp-3072]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-3064]
  mov rdx, [rbp-3072]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-3080], rdx
  call rt_alloc32
  mov qword ptr [rbp-3088], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1712]
  mov rdx, [rbp-3088]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-3080]
  mov rdx, [rbp-3088]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-3096], rdx
  call rt_alloc32
  mov qword ptr [rbp-3104], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1624]
  mov rdx, [rbp-3104]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-3096]
  mov rdx, [rbp-3104]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-3112], rdx
  call rt_alloc32
  mov qword ptr [rbp-3120], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1544]
  mov rdx, [rbp-3120]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-3112]
  mov rdx, [rbp-3120]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-3128], rdx
  call rt_alloc32
  mov qword ptr [rbp-3136], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1464]
  mov rdx, [rbp-3136]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-3128]
  mov rdx, [rbp-3136]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-3144], rdx
  call rt_alloc32
  mov qword ptr [rbp-3152], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1400]
  mov rdx, [rbp-3152]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-3144]
  mov rdx, [rbp-3152]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-3160], rdx
  call rt_alloc32
  mov qword ptr [rbp-3168], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1312]
  mov rdx, [rbp-3168]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-3160]
  mov rdx, [rbp-3168]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-3176], rdx
  call rt_alloc32
  mov qword ptr [rbp-3184], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1240]
  mov rdx, [rbp-3184]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-3176]
  mov rdx, [rbp-3184]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-3192], rdx
  call rt_alloc32
  mov qword ptr [rbp-3200], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1160]
  mov rdx, [rbp-3200]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-3192]
  mov rdx, [rbp-3200]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-3208], rdx
  call rt_alloc32
  mov qword ptr [rbp-3216], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1096]
  mov rdx, [rbp-3216]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-3208]
  mov rdx, [rbp-3216]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-3224], rdx
  call rt_alloc32
  mov qword ptr [rbp-3232], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1024]
  mov rdx, [rbp-3232]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-3224]
  mov rdx, [rbp-3232]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-3240], rdx
  call rt_alloc32
  mov qword ptr [rbp-3248], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-936]
  mov rdx, [rbp-3248]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-3240]
  mov rdx, [rbp-3248]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-3256], rdx
  call rt_alloc32
  mov qword ptr [rbp-3264], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-856]
  mov rdx, [rbp-3264]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-3256]
  mov rdx, [rbp-3264]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-3272], rdx
  call rt_alloc32
  mov qword ptr [rbp-3280], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-776]
  mov rdx, [rbp-3280]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-3272]
  mov rdx, [rbp-3280]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-3288], rdx
  call rt_alloc32
  mov qword ptr [rbp-3296], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-712]
  mov rdx, [rbp-3296]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-3288]
  mov rdx, [rbp-3296]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-3304], rdx
  call rt_alloc32
  mov qword ptr [rbp-3312], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-624]
  mov rdx, [rbp-3312]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-3304]
  mov rdx, [rbp-3312]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-3320], rdx
  call rt_alloc32
  mov qword ptr [rbp-3328], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-552]
  mov rdx, [rbp-3328]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-3320]
  mov rdx, [rbp-3328]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-3336], rdx
  call rt_alloc32
  mov qword ptr [rbp-3344], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-488]
  mov rdx, [rbp-3344]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-3336]
  mov rdx, [rbp-3344]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-3352], rdx
  call rt_alloc32
  mov qword ptr [rbp-3360], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-408]
  mov rdx, [rbp-3360]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-3352]
  mov rdx, [rbp-3360]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-3368], rdx
  call rt_alloc32
  mov qword ptr [rbp-3376], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-344]
  mov rdx, [rbp-3376]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-3368]
  mov rdx, [rbp-3376]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-3384], rdx
  call rt_alloc32
  mov qword ptr [rbp-3392], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-272]
  mov rdx, [rbp-3392]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-3384]
  mov rdx, [rbp-3392]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-3400], rdx
  call rt_alloc32
  mov qword ptr [rbp-3408], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-232]
  mov rdx, [rbp-3408]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-3400]
  mov rdx, [rbp-3408]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-3416], rdx
  call rt_alloc32
  mov qword ptr [rbp-3424], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-152]
  mov rdx, [rbp-3424]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-3416]
  mov rdx, [rbp-3424]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-3432], rdx
  call rt_alloc32
  mov qword ptr [rbp-3440], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-120]
  mov rdx, [rbp-3440]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-3432]
  mov rdx, [rbp-3440]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-3448], rdx
  call rt_alloc32
  mov qword ptr [rbp-3456], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-88]
  mov rdx, [rbp-3456]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-3448]
  mov rdx, [rbp-3456]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-3464], rax
  mov rdi, [rbp-16]
  mov rsi, [rbp-24]
  mov rdx, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Target_x46_Native_x46_Abi_x46_rtFunc
.globl vuna_Vuna_x46_Target_x46_Native_x46_ObsRuntime_x46_obsSigprofFn
vuna_Vuna_x46_Target_x46_Native_x46_ObsRuntime_x46_obsSigprofFn:
  push rbp
  mov rbp, rsp
  sub rsp, 1504
  mov qword ptr [rbp-8], 0
  lea rax, [rip + .Llit_72]
  mov qword ptr [rbp-16], rax
  lea rax, [rip + .Llit_140]
  mov qword ptr [rbp-24], rax
  mov rdi, rax
  call rt_strUnpack
  mov qword ptr [rbp-32], rax
  mov rdi, rax
  call vuna_Base_x46_Data_x46_List_x46_concatMap_x36_s9180
  mov qword ptr [rbp-40], rax
  mov rdi, rax
  call rt_strPack
  mov qword ptr [rbp-48], rax
  mov rdi, [rbp-16]
  mov rsi, rax
  call rt_str_concat
  mov qword ptr [rbp-56], rax
  mov rax, 0
  mov qword ptr [rbp-64], rax
  lea rax, [rip + rt_zero_ctor]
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
  mov rax, [rip + rt_caf_Vuna_x46_Target_x46_Native_x46_ObsRuntime_x46_obsSampleOnLabel]
  mov qword ptr [rbp-96], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-104], rax
  mov rdx, rax
  mov qword ptr [rdx], 5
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
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-144], rax
  call rt_alloc32
  mov qword ptr [rbp-152], rax
  mov rdx, rax
  mov qword ptr [rdx], 25
  mov rax, [rbp-136]
  mov rdx, [rbp-152]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-144]
  mov rdx, [rbp-152]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-160], rdx
  lea rax, [rip + .Llit_81]
  mov qword ptr [rbp-168], rax
  lea rax, [rip + .Llit_141]
  mov qword ptr [rbp-176], rax
  call rt_alloc32
  mov qword ptr [rbp-184], rax
  mov rdx, rax
  mov qword ptr [rdx], 37
  mov rax, [rbp-168]
  mov rdx, [rbp-184]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-176]
  mov rdx, [rbp-184]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-192], rdx
  call rt_alloc16
  mov qword ptr [rbp-200], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov qword ptr [rbp-208], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-216], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-208]
  mov rdx, [rbp-216]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-224], rdx
  call rt_alloc16
  mov qword ptr [rbp-232], rax
  mov rdx, rax
  mov qword ptr [rdx], 2
  mov qword ptr [rbp-240], rdx
  mov rax, 168
  mov qword ptr [rbp-248], rax
  call rt_alloc32
  mov qword ptr [rbp-256], rax
  mov rdx, rax
  mov qword ptr [rdx], 2
  mov rax, [rbp-240]
  mov rdx, [rbp-256]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-248]
  mov rdx, [rbp-256]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-264], rdx
  call rt_alloc32
  mov qword ptr [rbp-272], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-224]
  mov rdx, [rbp-272]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-264]
  mov rdx, [rbp-272]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-280], rdx
  call rt_alloc16
  mov qword ptr [rbp-288], rax
  mov rdx, rax
  mov qword ptr [rdx], 7
  mov qword ptr [rbp-296], rdx
  mov rax, [rip + rt_caf_Vuna_x46_Target_x46_Native_x46_Abi_x46_nativeTcbIdOff]
  mov qword ptr [rbp-304], rax
  call rt_alloc32
  mov qword ptr [rbp-312], rax
  mov rdx, rax
  mov qword ptr [rdx], 12
  mov rax, [rbp-296]
  mov rdx, [rbp-312]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-304]
  mov rdx, [rbp-312]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-320], rdx
  lea rax, [rip + rt_zero_ctor]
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
  mov rax, [rip + rt_caf_Vuna_x46_Target_x46_Native_x46_ObsRuntime_x46_obsSampleSeenLabel]
  mov qword ptr [rbp-352], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-360], rax
  mov rdx, rax
  mov qword ptr [rdx], 5
  mov rax, [rbp-352]
  mov rdx, [rbp-360]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-368], rdx
  call rt_alloc32
  mov qword ptr [rbp-376], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-344]
  mov rdx, [rbp-376]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-368]
  mov rdx, [rbp-376]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-384], rdx
  lea rax, [rip + .Llit_142]
  mov qword ptr [rbp-392], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-400], rax
  mov rdx, rax
  mov qword ptr [rdx], 34
  mov rax, [rbp-392]
  mov rdx, [rbp-400]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-408], rdx
  call rt_alloc16
  mov qword ptr [rbp-416], rax
  mov rdx, rax
  mov qword ptr [rdx], 8
  mov qword ptr [rbp-424], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-432], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-424]
  mov rdx, [rbp-432]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-440], rdx
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-448], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-456], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-448]
  mov rdx, [rbp-456]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-464], rdx
  call rt_alloc32
  mov qword ptr [rbp-472], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-440]
  mov rdx, [rbp-472]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-464]
  mov rdx, [rbp-472]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-480], rdx
  lea rax, [rip + .Llit_83]
  mov qword ptr [rbp-488], rax
  call rt_alloc16
  mov qword ptr [rbp-496], rax
  mov rdx, rax
  mov qword ptr [rdx], 8
  mov qword ptr [rbp-504], rdx
  mov rax, 1
  mov qword ptr [rbp-512], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-520], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-512]
  mov rdx, [rbp-520]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-528], rdx
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-536], rax
  mov rdx, rax
  mov qword ptr [rdx], 22
  mov rax, [rbp-488]
  mov rdx, [rbp-536]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-504]
  mov rdx, [rbp-536]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-528]
  mov rdx, [rbp-536]
  mov qword ptr [rdx+24], rax
  mov qword ptr [rbp-544], rdx
  mov rax, [rip + rt_caf_Vuna_x46_Target_x46_Native_x46_ObsRuntime_x46_obsSampleSeenLabel]
  mov qword ptr [rbp-552], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-560], rax
  mov rdx, rax
  mov qword ptr [rdx], 5
  mov rax, [rbp-552]
  mov rdx, [rbp-560]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-568], rdx
  call rt_alloc16
  mov qword ptr [rbp-576], rax
  mov rdx, rax
  mov qword ptr [rdx], 8
  mov qword ptr [rbp-584], rdx
  call rt_alloc32
  mov qword ptr [rbp-592], rax
  mov rdx, rax
  mov qword ptr [rdx], 5
  mov rax, [rbp-568]
  mov rdx, [rbp-592]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-584]
  mov rdx, [rbp-592]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-600], rdx
  lea rax, [rip + .Llit_143]
  mov qword ptr [rbp-608], rax
  lea rax, [rip + .Llit_142]
  mov qword ptr [rbp-616], rax
  call rt_alloc32
  mov qword ptr [rbp-624], rax
  mov rdx, rax
  mov qword ptr [rdx], 37
  mov rax, [rbp-608]
  mov rdx, [rbp-624]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-616]
  mov rdx, [rbp-624]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-632], rdx
  call rt_alloc16
  mov qword ptr [rbp-640], rax
  mov rdx, rax
  mov qword ptr [rdx], 9
  mov qword ptr [rbp-648], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-656], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-648]
  mov rdx, [rbp-656]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-664], rdx
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-672], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-680], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-672]
  mov rdx, [rbp-680]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-688], rdx
  call rt_alloc32
  mov qword ptr [rbp-696], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-664]
  mov rdx, [rbp-696]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-688]
  mov rdx, [rbp-696]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-704], rdx
  lea rax, [rip + .Llit_95]
  mov qword ptr [rbp-712], rax
  call rt_alloc16
  mov qword ptr [rbp-720], rax
  mov rdx, rax
  mov qword ptr [rdx], 9
  mov qword ptr [rbp-728], rdx
  mov rax, 4095
  mov qword ptr [rbp-736], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-744], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-736]
  mov rdx, [rbp-744]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-752], rdx
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-760], rax
  mov rdx, rax
  mov qword ptr [rdx], 22
  mov rax, [rbp-712]
  mov rdx, [rbp-760]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-728]
  mov rdx, [rbp-760]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-752]
  mov rdx, [rbp-760]
  mov qword ptr [rdx+24], rax
  mov qword ptr [rbp-768], rdx
  lea rax, [rip + .Llit_126]
  mov qword ptr [rbp-776], rax
  call rt_alloc16
  mov qword ptr [rbp-784], rax
  mov rdx, rax
  mov qword ptr [rdx], 9
  mov qword ptr [rbp-792], rdx
  mov rax, 4
  mov qword ptr [rbp-800], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-808], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-800]
  mov rdx, [rbp-808]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-816], rdx
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-824], rax
  mov rdx, rax
  mov qword ptr [rdx], 22
  mov rax, [rbp-776]
  mov rdx, [rbp-824]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-792]
  mov rdx, [rbp-824]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-816]
  mov rdx, [rbp-824]
  mov qword ptr [rdx+24], rax
  mov qword ptr [rbp-832], rdx
  call rt_alloc16
  mov qword ptr [rbp-840], rax
  mov rdx, rax
  mov qword ptr [rdx], 10
  mov qword ptr [rbp-848], rdx
  mov rax, [rip + rt_caf_Vuna_x46_Target_x46_Native_x46_ObsRuntime_x46_obsSampleRingLabel]
  mov qword ptr [rbp-856], rax
  call rt_alloc32
  mov qword ptr [rbp-864], rax
  mov rdx, rax
  mov qword ptr [rdx], 18
  mov rax, [rbp-848]
  mov rdx, [rbp-864]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-856]
  mov rdx, [rbp-864]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-872], rdx
  lea rax, [rip + .Llit_83]
  mov qword ptr [rbp-880], rax
  call rt_alloc16
  mov qword ptr [rbp-888], rax
  mov rdx, rax
  mov qword ptr [rdx], 10
  mov qword ptr [rbp-896], rdx
  call rt_alloc16
  mov qword ptr [rbp-904], rax
  mov rdx, rax
  mov qword ptr [rdx], 9
  mov qword ptr [rbp-912], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-920], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-912]
  mov rdx, [rbp-920]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-928], rdx
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-936], rax
  mov rdx, rax
  mov qword ptr [rdx], 22
  mov rax, [rbp-880]
  mov rdx, [rbp-936]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-896]
  mov rdx, [rbp-936]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-928]
  mov rdx, [rbp-936]
  mov qword ptr [rdx+24], rax
  mov qword ptr [rbp-944], rdx
  call rt_alloc16
  mov qword ptr [rbp-952], rax
  mov rdx, rax
  mov qword ptr [rdx], 10
  mov qword ptr [rbp-960], rdx
  mov rax, 0
  mov qword ptr [rbp-968], rax
  call rt_alloc32
  mov qword ptr [rbp-976], rax
  mov rdx, rax
  mov qword ptr [rdx], 2
  mov rax, [rbp-960]
  mov rdx, [rbp-976]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-968]
  mov rdx, [rbp-976]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-984], rdx
  call rt_alloc16
  mov qword ptr [rbp-992], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov qword ptr [rbp-1000], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1008], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-1000]
  mov rdx, [rbp-1008]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-1016], rdx
  call rt_alloc32
  mov qword ptr [rbp-1024], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-984]
  mov rdx, [rbp-1024]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1016]
  mov rdx, [rbp-1024]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-1032], rdx
  call rt_alloc16
  mov qword ptr [rbp-1040], rax
  mov rdx, rax
  mov qword ptr [rdx], 10
  mov qword ptr [rbp-1048], rdx
  mov rax, 8
  mov qword ptr [rbp-1056], rax
  call rt_alloc32
  mov qword ptr [rbp-1064], rax
  mov rdx, rax
  mov qword ptr [rdx], 2
  mov rax, [rbp-1048]
  mov rdx, [rbp-1064]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1056]
  mov rdx, [rbp-1064]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-1072], rdx
  call rt_alloc16
  mov qword ptr [rbp-1080], rax
  mov rdx, rax
  mov qword ptr [rdx], 7
  mov qword ptr [rbp-1088], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1096], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-1088]
  mov rdx, [rbp-1096]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-1104], rdx
  call rt_alloc32
  mov qword ptr [rbp-1112], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-1072]
  mov rdx, [rbp-1112]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1104]
  mov rdx, [rbp-1112]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-1120], rdx
  lea rax, [rip + .Llit_141]
  mov qword ptr [rbp-1128], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1136], rax
  mov rdx, rax
  mov qword ptr [rdx], 34
  mov rax, [rbp-1128]
  mov rdx, [rbp-1136]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-1144], rdx
  call rt_alloc16
  mov qword ptr [rbp-1152], rax
  mov rdx, rax
  mov qword ptr [rdx], 55
  mov qword ptr [rbp-1160], rdx
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-1168], rax
  call rt_alloc32
  mov qword ptr [rbp-1176], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1160]
  mov rdx, [rbp-1176]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1168]
  mov rdx, [rbp-1176]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-1184], rdx
  call rt_alloc32
  mov qword ptr [rbp-1192], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1144]
  mov rdx, [rbp-1192]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1184]
  mov rdx, [rbp-1192]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-1200], rdx
  call rt_alloc32
  mov qword ptr [rbp-1208], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1120]
  mov rdx, [rbp-1208]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1200]
  mov rdx, [rbp-1208]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-1216], rdx
  call rt_alloc32
  mov qword ptr [rbp-1224], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1032]
  mov rdx, [rbp-1224]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1216]
  mov rdx, [rbp-1224]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-1232], rdx
  call rt_alloc32
  mov qword ptr [rbp-1240], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-944]
  mov rdx, [rbp-1240]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1232]
  mov rdx, [rbp-1240]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-1248], rdx
  call rt_alloc32
  mov qword ptr [rbp-1256], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-872]
  mov rdx, [rbp-1256]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1248]
  mov rdx, [rbp-1256]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-1264], rdx
  call rt_alloc32
  mov qword ptr [rbp-1272], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-832]
  mov rdx, [rbp-1272]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1264]
  mov rdx, [rbp-1272]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-1280], rdx
  call rt_alloc32
  mov qword ptr [rbp-1288], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-768]
  mov rdx, [rbp-1288]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1280]
  mov rdx, [rbp-1288]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-1296], rdx
  call rt_alloc32
  mov qword ptr [rbp-1304], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-704]
  mov rdx, [rbp-1304]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1296]
  mov rdx, [rbp-1304]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-1312], rdx
  call rt_alloc32
  mov qword ptr [rbp-1320], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-632]
  mov rdx, [rbp-1320]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1312]
  mov rdx, [rbp-1320]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-1328], rdx
  call rt_alloc32
  mov qword ptr [rbp-1336], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-600]
  mov rdx, [rbp-1336]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1328]
  mov rdx, [rbp-1336]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-1344], rdx
  call rt_alloc32
  mov qword ptr [rbp-1352], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-544]
  mov rdx, [rbp-1352]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1344]
  mov rdx, [rbp-1352]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-1360], rdx
  call rt_alloc32
  mov qword ptr [rbp-1368], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-480]
  mov rdx, [rbp-1368]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1360]
  mov rdx, [rbp-1368]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-1376], rdx
  call rt_alloc32
  mov qword ptr [rbp-1384], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-408]
  mov rdx, [rbp-1384]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1376]
  mov rdx, [rbp-1384]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-1392], rdx
  call rt_alloc32
  mov qword ptr [rbp-1400], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-384]
  mov rdx, [rbp-1400]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1392]
  mov rdx, [rbp-1400]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-1408], rdx
  call rt_alloc32
  mov qword ptr [rbp-1416], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-320]
  mov rdx, [rbp-1416]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1408]
  mov rdx, [rbp-1416]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-1424], rdx
  call rt_alloc32
  mov qword ptr [rbp-1432], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-280]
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
  mov rax, [rbp-192]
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
  mov rax, [rbp-160]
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
  mov rax, [rbp-128]
  mov rdx, [rbp-1480]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1472]
  mov rdx, [rbp-1480]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-1488], rdx
  mov rax, [rip + rt_caf_Vuna_x46_Target_x46_Native_x46_Abi_x46_nativeRuntimeModule]
  mov qword ptr [rbp-1496], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-1504], rax
  mov rax, [rbp-56]
  mov rdx, [rbp-1504]
  mov qword ptr [rdx], rax
  mov rax, [rbp-64]
  mov rdx, [rbp-1504]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1488]
  mov rdx, [rbp-1504]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-1496]
  mov rdx, [rbp-1504]
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_ObsRuntime_x46_obsSampleStartFn
vuna_Vuna_x46_Target_x46_Native_x46_ObsRuntime_x46_obsSampleStartFn:
  push rbp
  mov rbp, rsp
  sub rsp, 6832
  mov qword ptr [rbp-8], 0
  lea rax, [rip + .Llit_144]
  mov qword ptr [rbp-16], rax
  mov rax, 32
  mov qword ptr [rbp-24], rax
  call rt_alloc16
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov qword ptr [rdx], 5
  mov qword ptr [rbp-40], rdx
  mov rax, 0
  mov r11, 8
  mov r10, 0
  mov r8, 2
  add r10, r8
  imul r11, r10
  sub rax, r11
  mov qword ptr [rbp-48], rax
  call rt_alloc32
  mov qword ptr [rbp-56], rax
  mov rdx, rax
  mov qword ptr [rdx], 2
  mov rax, [rbp-40]
  mov rdx, [rbp-56]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-48]
  mov rdx, [rbp-56]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-64], rdx
  call rt_alloc16
  mov qword ptr [rbp-72], rax
  mov rdx, rax
  mov qword ptr [rdx], 4
  mov qword ptr [rbp-80], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-88], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-80]
  mov rdx, [rbp-88]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-96], rdx
  call rt_alloc32
  mov qword ptr [rbp-104], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-64]
  mov rdx, [rbp-104]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-96]
  mov rdx, [rbp-104]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-112], rdx
  call rt_alloc16
  mov qword ptr [rbp-120], rax
  mov rdx, rax
  mov qword ptr [rdx], 5
  mov qword ptr [rbp-128], rdx
  mov rax, 0
  mov r11, 8
  mov r10, 1
  mov r8, 2
  add r10, r8
  imul r11, r10
  sub rax, r11
  mov qword ptr [rbp-136], rax
  call rt_alloc32
  mov qword ptr [rbp-144], rax
  mov rdx, rax
  mov qword ptr [rdx], 2
  mov rax, [rbp-128]
  mov rdx, [rbp-144]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-136]
  mov rdx, [rbp-144]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-152], rdx
  call rt_alloc16
  mov qword ptr [rbp-160], rax
  mov rdx, rax
  mov qword ptr [rdx], 3
  mov qword ptr [rbp-168], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-176], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-168]
  mov rdx, [rbp-176]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-184], rdx
  call rt_alloc32
  mov qword ptr [rbp-192], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-152]
  mov rdx, [rbp-192]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-184]
  mov rdx, [rbp-192]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-200], rdx
  lea rax, [rip + .Llit_72]
  mov qword ptr [rbp-208], rax
  lea rax, [rip + .Llit_112]
  mov qword ptr [rbp-216], rax
  mov rdi, rax
  call rt_strUnpack
  mov qword ptr [rbp-224], rax
  mov rdi, rax
  call vuna_Base_x46_Data_x46_List_x46_concatMap_x36_s9180
  mov qword ptr [rbp-232], rax
  mov rdi, rax
  call rt_strPack
  mov qword ptr [rbp-240], rax
  mov rdi, [rbp-208]
  mov rsi, rax
  call rt_str_concat
  mov qword ptr [rbp-248], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-256], rax
  mov rdx, rax
  mov qword ptr [rdx], 38
  mov rax, [rbp-248]
  mov rdx, [rbp-256]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-264], rdx
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-272], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-280], rax
  call rt_alloc32
  mov qword ptr [rbp-288], rax
  mov rdx, rax
  mov qword ptr [rdx], 25
  mov rax, [rbp-272]
  mov rdx, [rbp-288]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-280]
  mov rdx, [rbp-288]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-296], rdx
  lea rax, [rip + .Llit_81]
  mov qword ptr [rbp-304], rax
  lea rax, [rip + .Llit_145]
  mov qword ptr [rbp-312], rax
  call rt_alloc32
  mov qword ptr [rbp-320], rax
  mov rdx, rax
  mov qword ptr [rdx], 37
  mov rax, [rbp-304]
  mov rdx, [rbp-320]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-312]
  mov rdx, [rbp-320]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-328], rdx
  call rt_alloc16
  mov qword ptr [rbp-336], rax
  mov rdx, rax
  mov qword ptr [rdx], 4
  mov qword ptr [rbp-344], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-352], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-344]
  mov rdx, [rbp-352]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-360], rdx
  call rt_alloc16
  mov qword ptr [rbp-368], rax
  mov rdx, rax
  mov qword ptr [rdx], 5
  mov qword ptr [rbp-376], rdx
  mov rax, 0
  mov r11, 8
  mov r10, 0
  mov r8, 2
  add r10, r8
  imul r11, r10
  sub rax, r11
  mov qword ptr [rbp-384], rax
  call rt_alloc32
  mov qword ptr [rbp-392], rax
  mov rdx, rax
  mov qword ptr [rdx], 2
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
  mov qword ptr [rdx], 0
  mov rax, [rbp-360]
  mov rdx, [rbp-408]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-400]
  mov rdx, [rbp-408]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-416], rdx
  call rt_alloc16
  mov qword ptr [rbp-424], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov qword ptr [rbp-432], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-440], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-432]
  mov rdx, [rbp-440]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-448], rdx
  call rt_alloc16
  mov qword ptr [rbp-456], rax
  mov rdx, rax
  mov qword ptr [rdx], 4
  mov qword ptr [rbp-464], rdx
  mov rax, 0
  mov qword ptr [rbp-472], rax
  call rt_alloc32
  mov qword ptr [rbp-480], rax
  mov rdx, rax
  mov qword ptr [rdx], 2
  mov rax, [rbp-464]
  mov rdx, [rbp-480]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-472]
  mov rdx, [rbp-480]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-488], rdx
  call rt_alloc32
  mov qword ptr [rbp-496], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-448]
  mov rdx, [rbp-496]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-488]
  mov rdx, [rbp-496]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-504], rdx
  call rt_alloc16
  mov qword ptr [rbp-512], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov qword ptr [rbp-520], rdx
  call rt_alloc16
  mov qword ptr [rbp-528], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov qword ptr [rbp-536], rdx
  call rt_alloc32
  mov qword ptr [rbp-544], rax
  mov rdx, rax
  mov qword ptr [rdx], 25
  mov rax, [rbp-520]
  mov rdx, [rbp-544]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-536]
  mov rdx, [rbp-544]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-552], rdx
  lea rax, [rip + .Llit_81]
  mov qword ptr [rbp-560], rax
  lea rax, [rip + .Llit_146]
  mov qword ptr [rbp-568], rax
  call rt_alloc32
  mov qword ptr [rbp-576], rax
  mov rdx, rax
  mov qword ptr [rdx], 37
  mov rax, [rbp-560]
  mov rdx, [rbp-576]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-568]
  mov rdx, [rbp-576]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-584], rdx
  call rt_alloc16
  mov qword ptr [rbp-592], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov qword ptr [rbp-600], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-608], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-600]
  mov rdx, [rbp-608]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-616], rdx
  mov rax, 3
  mov qword ptr [rbp-624], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-632], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-624]
  mov rdx, [rbp-632]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-640], rdx
  call rt_alloc32
  mov qword ptr [rbp-648], rax
  mov rdx, rax
  mov qword ptr [rdx], 23
  mov rax, [rbp-616]
  mov rdx, [rbp-648]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-640]
  mov rdx, [rbp-648]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-656], rdx
  lea rax, [rip + .Llit_143]
  mov qword ptr [rbp-664], rax
  lea rax, [rip + .Llit_147]
  mov qword ptr [rbp-672], rax
  call rt_alloc32
  mov qword ptr [rbp-680], rax
  mov rdx, rax
  mov qword ptr [rdx], 37
  mov rax, [rbp-664]
  mov rdx, [rbp-680]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-672]
  mov rdx, [rbp-680]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-688], rdx
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-696], rax
  call rt_alloc16
  mov qword ptr [rbp-704], rax
  mov rdx, rax
  mov qword ptr [rdx], 4
  mov qword ptr [rbp-712], rdx
  mov rax, 8
  mov qword ptr [rbp-720], rax
  call rt_alloc32
  mov qword ptr [rbp-728], rax
  mov rdx, rax
  mov qword ptr [rdx], 2
  mov rax, [rbp-712]
  mov rdx, [rbp-728]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-720]
  mov rdx, [rbp-728]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-736], rdx
  call rt_alloc32
  mov qword ptr [rbp-744], rax
  mov rdx, rax
  mov qword ptr [rdx], 16
  mov rax, [rbp-696]
  mov rdx, [rbp-744]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-736]
  mov rdx, [rbp-744]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-752], rdx
  lea rax, [rip + rt_zero_ctor]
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
  mov rax, 109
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
  mov qword ptr [rdx], 23
  mov rax, [rbp-776]
  mov rdx, [rbp-808]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-800]
  mov rdx, [rbp-808]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-816], rdx
  lea rax, [rip + .Llit_143]
  mov qword ptr [rbp-824], rax
  lea rax, [rip + .Llit_147]
  mov qword ptr [rbp-832], rax
  call rt_alloc32
  mov qword ptr [rbp-840], rax
  mov rdx, rax
  mov qword ptr [rdx], 37
  mov rax, [rbp-824]
  mov rdx, [rbp-840]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-832]
  mov rdx, [rbp-840]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-848], rdx
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-856], rax
  call rt_alloc16
  mov qword ptr [rbp-864], rax
  mov rdx, rax
  mov qword ptr [rdx], 4
  mov qword ptr [rbp-872], rdx
  mov rax, 9
  mov qword ptr [rbp-880], rax
  call rt_alloc32
  mov qword ptr [rbp-888], rax
  mov rdx, rax
  mov qword ptr [rdx], 2
  mov rax, [rbp-872]
  mov rdx, [rbp-888]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-880]
  mov rdx, [rbp-888]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-896], rdx
  call rt_alloc32
  mov qword ptr [rbp-904], rax
  mov rdx, rax
  mov qword ptr [rdx], 16
  mov rax, [rbp-856]
  mov rdx, [rbp-904]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-896]
  mov rdx, [rbp-904]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-912], rdx
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-920], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-928], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-920]
  mov rdx, [rbp-928]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-936], rdx
  mov rax, 101
  mov qword ptr [rbp-944], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-952], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-944]
  mov rdx, [rbp-952]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-960], rdx
  call rt_alloc32
  mov qword ptr [rbp-968], rax
  mov rdx, rax
  mov qword ptr [rdx], 23
  mov rax, [rbp-936]
  mov rdx, [rbp-968]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-960]
  mov rdx, [rbp-968]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-976], rdx
  lea rax, [rip + .Llit_143]
  mov qword ptr [rbp-984], rax
  lea rax, [rip + .Llit_147]
  mov qword ptr [rbp-992], rax
  call rt_alloc32
  mov qword ptr [rbp-1000], rax
  mov rdx, rax
  mov qword ptr [rdx], 37
  mov rax, [rbp-984]
  mov rdx, [rbp-1000]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-992]
  mov rdx, [rbp-1000]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-1008], rdx
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-1016], rax
  call rt_alloc16
  mov qword ptr [rbp-1024], rax
  mov rdx, rax
  mov qword ptr [rdx], 4
  mov qword ptr [rbp-1032], rdx
  mov rax, 10
  mov qword ptr [rbp-1040], rax
  call rt_alloc32
  mov qword ptr [rbp-1048], rax
  mov rdx, rax
  mov qword ptr [rdx], 2
  mov rax, [rbp-1032]
  mov rdx, [rbp-1048]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1040]
  mov rdx, [rbp-1048]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-1056], rdx
  call rt_alloc32
  mov qword ptr [rbp-1064], rax
  mov rdx, rax
  mov qword ptr [rdx], 16
  mov rax, [rbp-1016]
  mov rdx, [rbp-1064]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1056]
  mov rdx, [rbp-1064]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-1072], rdx
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-1080], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1088], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-1080]
  mov rdx, [rbp-1088]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-1096], rdx
  mov rax, 109
  mov qword ptr [rbp-1104], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1112], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1104]
  mov rdx, [rbp-1112]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-1120], rdx
  call rt_alloc32
  mov qword ptr [rbp-1128], rax
  mov rdx, rax
  mov qword ptr [rdx], 23
  mov rax, [rbp-1096]
  mov rdx, [rbp-1128]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1120]
  mov rdx, [rbp-1128]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-1136], rdx
  lea rax, [rip + .Llit_143]
  mov qword ptr [rbp-1144], rax
  lea rax, [rip + .Llit_147]
  mov qword ptr [rbp-1152], rax
  call rt_alloc32
  mov qword ptr [rbp-1160], rax
  mov rdx, rax
  mov qword ptr [rdx], 37
  mov rax, [rbp-1144]
  mov rdx, [rbp-1160]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1152]
  mov rdx, [rbp-1160]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-1168], rdx
  lea rax, [rip + .Llit_148]
  mov qword ptr [rbp-1176], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1184], rax
  mov rdx, rax
  mov qword ptr [rdx], 35
  mov rax, [rbp-1176]
  mov rdx, [rbp-1184]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-1192], rdx
  lea rax, [rip + .Llit_146]
  mov qword ptr [rbp-1200], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1208], rax
  mov rdx, rax
  mov qword ptr [rdx], 34
  mov rax, [rbp-1200]
  mov rdx, [rbp-1208]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-1216], rdx
  call rt_alloc16
  mov qword ptr [rbp-1224], rax
  mov rdx, rax
  mov qword ptr [rdx], 4
  mov qword ptr [rbp-1232], rdx
  lea rax, [rip + .Llit_40]
  mov qword ptr [rbp-1240], rax
  lea rax, [rip + .Llit_65]
  mov qword ptr [rbp-1248], rax
  mov rdi, rax
  call rt_strUnpack
  mov qword ptr [rbp-1256], rax
  mov rdi, rax
  call vuna_Base_x46_Data_x46_List_x46_concatMap_x36_s9180
  mov qword ptr [rbp-1264], rax
  mov rdi, rax
  call rt_strPack
  mov qword ptr [rbp-1272], rax
  mov rdi, [rbp-1240]
  mov rsi, rax
  call rt_str_concat
  mov qword ptr [rbp-1280], rax
  call rt_alloc32
  mov qword ptr [rbp-1288], rax
  mov rdx, rax
  mov qword ptr [rdx], 18
  mov rax, [rbp-1232]
  mov rdx, [rbp-1288]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1280]
  mov rdx, [rbp-1288]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-1296], rdx
  lea rax, [rip + .Llit_72]
  mov qword ptr [rbp-1304], rax
  lea rax, [rip + .Llit_99]
  mov qword ptr [rbp-1312], rax
  mov rdi, rax
  call rt_strUnpack
  mov qword ptr [rbp-1320], rax
  mov rdi, rax
  call vuna_Base_x46_Data_x46_List_x46_concatMap_x36_s9180
  mov qword ptr [rbp-1328], rax
  mov rdi, rax
  call rt_strPack
  mov qword ptr [rbp-1336], rax
  mov rdi, [rbp-1304]
  mov rsi, rax
  call rt_str_concat
  mov qword ptr [rbp-1344], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1352], rax
  mov rdx, rax
  mov qword ptr [rdx], 38
  mov rax, [rbp-1344]
  mov rdx, [rbp-1352]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-1360], rdx
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-1368], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-1376], rax
  call rt_alloc32
  mov qword ptr [rbp-1384], rax
  mov rdx, rax
  mov qword ptr [rdx], 25
  mov rax, [rbp-1368]
  mov rdx, [rbp-1384]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1376]
  mov rdx, [rbp-1384]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-1392], rdx
  lea rax, [rip + .Llit_81]
  mov qword ptr [rbp-1400], rax
  lea rax, [rip + .Llit_147]
  mov qword ptr [rbp-1408], rax
  call rt_alloc32
  mov qword ptr [rbp-1416], rax
  mov rdx, rax
  mov qword ptr [rdx], 37
  mov rax, [rbp-1400]
  mov rdx, [rbp-1416]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1408]
  mov rdx, [rbp-1416]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-1424], rdx
  call rt_alloc16
  mov qword ptr [rbp-1432], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov qword ptr [rbp-1440], rdx
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-1448], rax
  mov rax, 0
  mov qword ptr [rbp-1456], rax
  call rt_alloc32
  mov qword ptr [rbp-1464], rax
  mov rdx, rax
  mov qword ptr [rdx], 2
  mov rax, [rbp-1448]
  mov rdx, [rbp-1464]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1456]
  mov rdx, [rbp-1464]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-1472], rdx
  call rt_alloc32
  mov qword ptr [rbp-1480], rax
  mov rdx, rax
  mov qword ptr [rdx], 16
  mov rax, [rbp-1440]
  mov rdx, [rbp-1480]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1472]
  mov rdx, [rbp-1480]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-1488], rdx
  call rt_alloc16
  mov qword ptr [rbp-1496], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov qword ptr [rbp-1504], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1512], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-1504]
  mov rdx, [rbp-1512]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-1520], rdx
  mov rax, 109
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
  call rt_alloc32
  mov qword ptr [rbp-1552], rax
  mov rdx, rax
  mov qword ptr [rdx], 23
  mov rax, [rbp-1520]
  mov rdx, [rbp-1552]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1544]
  mov rdx, [rbp-1552]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-1560], rdx
  lea rax, [rip + .Llit_143]
  mov qword ptr [rbp-1568], rax
  lea rax, [rip + .Llit_147]
  mov qword ptr [rbp-1576], rax
  call rt_alloc32
  mov qword ptr [rbp-1584], rax
  mov rdx, rax
  mov qword ptr [rdx], 37
  mov rax, [rbp-1568]
  mov rdx, [rbp-1584]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1576]
  mov rdx, [rbp-1584]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-1592], rdx
  call rt_alloc16
  mov qword ptr [rbp-1600], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov qword ptr [rbp-1608], rdx
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-1616], rax
  mov rax, 1
  mov qword ptr [rbp-1624], rax
  call rt_alloc32
  mov qword ptr [rbp-1632], rax
  mov rdx, rax
  mov qword ptr [rdx], 2
  mov rax, [rbp-1616]
  mov rdx, [rbp-1632]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1624]
  mov rdx, [rbp-1632]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-1640], rdx
  call rt_alloc32
  mov qword ptr [rbp-1648], rax
  mov rdx, rax
  mov qword ptr [rdx], 16
  mov rax, [rbp-1608]
  mov rdx, [rbp-1648]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1640]
  mov rdx, [rbp-1648]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-1656], rdx
  call rt_alloc16
  mov qword ptr [rbp-1664], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov qword ptr [rbp-1672], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1680], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-1672]
  mov rdx, [rbp-1680]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-1688], rdx
  mov rax, 101
  mov qword ptr [rbp-1696], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1704], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1696]
  mov rdx, [rbp-1704]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-1712], rdx
  call rt_alloc32
  mov qword ptr [rbp-1720], rax
  mov rdx, rax
  mov qword ptr [rdx], 23
  mov rax, [rbp-1688]
  mov rdx, [rbp-1720]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1712]
  mov rdx, [rbp-1720]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-1728], rdx
  lea rax, [rip + .Llit_143]
  mov qword ptr [rbp-1736], rax
  lea rax, [rip + .Llit_147]
  mov qword ptr [rbp-1744], rax
  call rt_alloc32
  mov qword ptr [rbp-1752], rax
  mov rdx, rax
  mov qword ptr [rdx], 37
  mov rax, [rbp-1736]
  mov rdx, [rbp-1752]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1744]
  mov rdx, [rbp-1752]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-1760], rdx
  call rt_alloc16
  mov qword ptr [rbp-1768], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov qword ptr [rbp-1776], rdx
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-1784], rax
  mov rax, 2
  mov qword ptr [rbp-1792], rax
  call rt_alloc32
  mov qword ptr [rbp-1800], rax
  mov rdx, rax
  mov qword ptr [rdx], 2
  mov rax, [rbp-1784]
  mov rdx, [rbp-1800]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1792]
  mov rdx, [rbp-1800]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-1808], rdx
  call rt_alloc32
  mov qword ptr [rbp-1816], rax
  mov rdx, rax
  mov qword ptr [rdx], 16
  mov rax, [rbp-1776]
  mov rdx, [rbp-1816]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1808]
  mov rdx, [rbp-1816]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-1824], rdx
  call rt_alloc16
  mov qword ptr [rbp-1832], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov qword ptr [rbp-1840], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1848], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-1840]
  mov rdx, [rbp-1848]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-1856], rdx
  mov rax, 109
  mov qword ptr [rbp-1864], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1872], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1864]
  mov rdx, [rbp-1872]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-1880], rdx
  call rt_alloc32
  mov qword ptr [rbp-1888], rax
  mov rdx, rax
  mov qword ptr [rdx], 23
  mov rax, [rbp-1856]
  mov rdx, [rbp-1888]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1880]
  mov rdx, [rbp-1888]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-1896], rdx
  lea rax, [rip + .Llit_143]
  mov qword ptr [rbp-1904], rax
  lea rax, [rip + .Llit_147]
  mov qword ptr [rbp-1912], rax
  call rt_alloc32
  mov qword ptr [rbp-1920], rax
  mov rdx, rax
  mov qword ptr [rdx], 37
  mov rax, [rbp-1904]
  mov rdx, [rbp-1920]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1912]
  mov rdx, [rbp-1920]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-1928], rdx
  call rt_alloc16
  mov qword ptr [rbp-1936], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov qword ptr [rbp-1944], rdx
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-1952], rax
  mov rax, 3
  mov qword ptr [rbp-1960], rax
  call rt_alloc32
  mov qword ptr [rbp-1968], rax
  mov rdx, rax
  mov qword ptr [rdx], 2
  mov rax, [rbp-1952]
  mov rdx, [rbp-1968]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1960]
  mov rdx, [rbp-1968]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-1976], rdx
  call rt_alloc32
  mov qword ptr [rbp-1984], rax
  mov rdx, rax
  mov qword ptr [rdx], 16
  mov rax, [rbp-1944]
  mov rdx, [rbp-1984]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1976]
  mov rdx, [rbp-1984]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-1992], rdx
  call rt_alloc16
  mov qword ptr [rbp-2000], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov qword ptr [rbp-2008], rdx
  call rt_alloc16
  mov qword ptr [rbp-2016], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov qword ptr [rbp-2024], rdx
  call rt_alloc32
  mov qword ptr [rbp-2032], rax
  mov rdx, rax
  mov qword ptr [rdx], 25
  mov rax, [rbp-2008]
  mov rdx, [rbp-2032]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-2024]
  mov rdx, [rbp-2032]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-2040], rdx
  lea rax, [rip + .Llit_81]
  mov qword ptr [rbp-2048], rax
  lea rax, [rip + .Llit_148]
  mov qword ptr [rbp-2056], rax
  call rt_alloc32
  mov qword ptr [rbp-2064], rax
  mov rdx, rax
  mov qword ptr [rdx], 37
  mov rax, [rbp-2048]
  mov rdx, [rbp-2064]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-2056]
  mov rdx, [rbp-2064]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-2072], rdx
  lea rax, [rip + .Llit_147]
  mov qword ptr [rbp-2080], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-2088], rax
  mov rdx, rax
  mov qword ptr [rdx], 35
  mov rax, [rbp-2080]
  mov rdx, [rbp-2088]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-2096], rdx
  lea rax, [rip + .Llit_148]
  mov qword ptr [rbp-2104], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-2112], rax
  mov rdx, rax
  mov qword ptr [rdx], 34
  mov rax, [rbp-2104]
  mov rdx, [rbp-2112]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-2120], rdx
  lea rax, [rip + .Llit_72]
  mov qword ptr [rbp-2128], rax
  lea rax, [rip + .Llit_138]
  mov qword ptr [rbp-2136], rax
  mov rdi, rax
  call rt_strUnpack
  mov qword ptr [rbp-2144], rax
  mov rdi, rax
  call vuna_Base_x46_Data_x46_List_x46_concatMap_x36_s9180
  mov qword ptr [rbp-2152], rax
  mov rdi, rax
  call rt_strPack
  mov qword ptr [rbp-2160], rax
  mov rdi, [rbp-2128]
  mov rsi, rax
  call rt_str_concat
  mov qword ptr [rbp-2168], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-2176], rax
  mov rdx, rax
  mov qword ptr [rdx], 38
  mov rax, [rbp-2168]
  mov rdx, [rbp-2176]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-2184], rdx
  lea rax, [rip + .Llit_145]
  mov qword ptr [rbp-2192], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-2200], rax
  mov rdx, rax
  mov qword ptr [rdx], 35
  mov rax, [rbp-2192]
  mov rdx, [rbp-2200]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-2208], rdx
  lea rax, [rip + .Llit_147]
  mov qword ptr [rbp-2216], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-2224], rax
  mov rdx, rax
  mov qword ptr [rdx], 34
  mov rax, [rbp-2216]
  mov rdx, [rbp-2224]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-2232], rdx
  call rt_alloc16
  mov qword ptr [rbp-2240], rax
  mov rdx, rax
  mov qword ptr [rdx], 4
  mov qword ptr [rbp-2248], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-2256], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-2248]
  mov rdx, [rbp-2256]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-2264], rdx
  call rt_alloc16
  mov qword ptr [rbp-2272], rax
  mov rdx, rax
  mov qword ptr [rdx], 5
  mov qword ptr [rbp-2280], rdx
  mov rax, 0
  mov r11, 8
  mov r10, 1
  mov r8, 2
  add r10, r8
  imul r11, r10
  sub rax, r11
  mov qword ptr [rbp-2288], rax
  call rt_alloc32
  mov qword ptr [rbp-2296], rax
  mov rdx, rax
  mov qword ptr [rdx], 2
  mov rax, [rbp-2280]
  mov rdx, [rbp-2296]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-2288]
  mov rdx, [rbp-2296]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-2304], rdx
  call rt_alloc32
  mov qword ptr [rbp-2312], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-2264]
  mov rdx, [rbp-2312]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-2304]
  mov rdx, [rbp-2312]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-2320], rdx
  call rt_alloc16
  mov qword ptr [rbp-2328], rax
  mov rdx, rax
  mov qword ptr [rdx], 4
  mov qword ptr [rbp-2336], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-2344], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-2336]
  mov rdx, [rbp-2344]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-2352], rdx
  mov rax, 0
  mov qword ptr [rbp-2360], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-2368], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-2360]
  mov rdx, [rbp-2368]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-2376], rdx
  call rt_alloc32
  mov qword ptr [rbp-2384], rax
  mov rdx, rax
  mov qword ptr [rdx], 23
  mov rax, [rbp-2352]
  mov rdx, [rbp-2384]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-2376]
  mov rdx, [rbp-2384]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-2392], rdx
  lea rax, [rip + .Llit_149]
  mov qword ptr [rbp-2400], rax
  lea rax, [rip + .Llit_150]
  mov qword ptr [rbp-2408], rax
  call rt_alloc32
  mov qword ptr [rbp-2416], rax
  mov rdx, rax
  mov qword ptr [rdx], 37
  mov rax, [rbp-2400]
  mov rdx, [rbp-2416]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-2408]
  mov rdx, [rbp-2416]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-2424], rdx
  call rt_alloc16
  mov qword ptr [rbp-2432], rax
  mov rdx, rax
  mov qword ptr [rdx], 4
  mov qword ptr [rbp-2440], rdx
  lea rax, [rip + .Llit_40]
  mov qword ptr [rbp-2448], rax
  lea rax, [rip + .Llit_64]
  mov qword ptr [rbp-2456], rax
  mov rdi, rax
  call rt_strUnpack
  mov qword ptr [rbp-2464], rax
  mov rdi, rax
  call vuna_Base_x46_Data_x46_List_x46_concatMap_x36_s9180
  mov qword ptr [rbp-2472], rax
  mov rdi, rax
  call rt_strPack
  mov qword ptr [rbp-2480], rax
  mov rdi, [rbp-2448]
  mov rsi, rax
  call rt_str_concat
  mov qword ptr [rbp-2488], rax
  call rt_alloc32
  mov qword ptr [rbp-2496], rax
  mov rdx, rax
  mov qword ptr [rdx], 18
  mov rax, [rbp-2440]
  mov rdx, [rbp-2496]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-2488]
  mov rdx, [rbp-2496]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-2504], rdx
  lea rax, [rip + .Llit_72]
  mov qword ptr [rbp-2512], rax
  lea rax, [rip + .Llit_99]
  mov qword ptr [rbp-2520], rax
  mov rdi, rax
  call rt_strUnpack
  mov qword ptr [rbp-2528], rax
  mov rdi, rax
  call vuna_Base_x46_Data_x46_List_x46_concatMap_x36_s9180
  mov qword ptr [rbp-2536], rax
  mov rdi, rax
  call rt_strPack
  mov qword ptr [rbp-2544], rax
  mov rdi, [rbp-2512]
  mov rsi, rax
  call rt_str_concat
  mov qword ptr [rbp-2552], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-2560], rax
  mov rdx, rax
  mov qword ptr [rdx], 38
  mov rax, [rbp-2552]
  mov rdx, [rbp-2560]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-2568], rdx
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-2576], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-2584], rax
  call rt_alloc32
  mov qword ptr [rbp-2592], rax
  mov rdx, rax
  mov qword ptr [rdx], 25
  mov rax, [rbp-2576]
  mov rdx, [rbp-2592]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-2584]
  mov rdx, [rbp-2592]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-2600], rdx
  lea rax, [rip + .Llit_81]
  mov qword ptr [rbp-2608], rax
  lea rax, [rip + .Llit_151]
  mov qword ptr [rbp-2616], rax
  call rt_alloc32
  mov qword ptr [rbp-2624], rax
  mov rdx, rax
  mov qword ptr [rdx], 37
  mov rax, [rbp-2608]
  mov rdx, [rbp-2624]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-2616]
  mov rdx, [rbp-2624]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-2632], rdx
  call rt_alloc16
  mov qword ptr [rbp-2640], rax
  mov rdx, rax
  mov qword ptr [rdx], 4
  mov qword ptr [rbp-2648], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-2656], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-2648]
  mov rdx, [rbp-2656]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-2664], rdx
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-2672], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-2680], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-2672]
  mov rdx, [rbp-2680]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-2688], rdx
  call rt_alloc32
  mov qword ptr [rbp-2696], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-2664]
  mov rdx, [rbp-2696]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-2688]
  mov rdx, [rbp-2696]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-2704], rdx
  lea rax, [rip + .Llit_72]
  mov qword ptr [rbp-2712], rax
  lea rax, [rip + .Llit_101]
  mov qword ptr [rbp-2720], rax
  mov rdi, rax
  call rt_strUnpack
  mov qword ptr [rbp-2728], rax
  mov rdi, rax
  call vuna_Base_x46_Data_x46_List_x46_concatMap_x36_s9180
  mov qword ptr [rbp-2736], rax
  mov rdi, rax
  call rt_strPack
  mov qword ptr [rbp-2744], rax
  mov rdi, [rbp-2712]
  mov rsi, rax
  call rt_str_concat
  mov qword ptr [rbp-2752], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-2760], rax
  mov rdx, rax
  mov qword ptr [rdx], 38
  mov rax, [rbp-2752]
  mov rdx, [rbp-2760]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-2768], rdx
  call rt_alloc16
  mov qword ptr [rbp-2776], rax
  mov rdx, rax
  mov qword ptr [rdx], 2
  mov qword ptr [rbp-2784], rdx
  call rt_alloc16
  mov qword ptr [rbp-2792], rax
  mov rdx, rax
  mov qword ptr [rdx], 2
  mov qword ptr [rbp-2800], rdx
  call rt_alloc32
  mov qword ptr [rbp-2808], rax
  mov rdx, rax
  mov qword ptr [rdx], 25
  mov rax, [rbp-2784]
  mov rdx, [rbp-2808]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-2800]
  mov rdx, [rbp-2808]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-2816], rdx
  lea rax, [rip + .Llit_81]
  mov qword ptr [rbp-2824], rax
  lea rax, [rip + .Llit_151]
  mov qword ptr [rbp-2832], rax
  call rt_alloc32
  mov qword ptr [rbp-2840], rax
  mov rdx, rax
  mov qword ptr [rdx], 37
  mov rax, [rbp-2824]
  mov rdx, [rbp-2840]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-2832]
  mov rdx, [rbp-2840]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-2848], rdx
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-2856], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-2864], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-2856]
  mov rdx, [rbp-2864]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-2872], rdx
  mov rax, 0
  mov qword ptr [rbp-2880], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-2888], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-2880]
  mov rdx, [rbp-2888]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-2896], rdx
  call rt_alloc32
  mov qword ptr [rbp-2904], rax
  mov rdx, rax
  mov qword ptr [rdx], 23
  mov rax, [rbp-2872]
  mov rdx, [rbp-2904]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-2896]
  mov rdx, [rbp-2904]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-2912], rdx
  lea rax, [rip + .Llit_97]
  mov qword ptr [rbp-2920], rax
  lea rax, [rip + .Llit_150]
  mov qword ptr [rbp-2928], rax
  call rt_alloc32
  mov qword ptr [rbp-2936], rax
  mov rdx, rax
  mov qword ptr [rdx], 37
  mov rax, [rbp-2920]
  mov rdx, [rbp-2936]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-2928]
  mov rdx, [rbp-2936]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-2944], rdx
  lea rax, [rip + .Llit_151]
  mov qword ptr [rbp-2952], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-2960], rax
  mov rdx, rax
  mov qword ptr [rdx], 34
  mov rax, [rbp-2952]
  mov rdx, [rbp-2960]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-2968], rdx
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-2976], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-2984], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-2976]
  mov rdx, [rbp-2984]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-2992], rdx
  mov rax, 1000
  mov qword ptr [rbp-3000], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-3008], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-3000]
  mov rdx, [rbp-3008]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-3016], rdx
  call rt_alloc32
  mov qword ptr [rbp-3024], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-2992]
  mov rdx, [rbp-3024]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-3016]
  mov rdx, [rbp-3024]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-3032], rdx
  lea rax, [rip + .Llit_150]
  mov qword ptr [rbp-3040], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-3048], rax
  mov rdx, rax
  mov qword ptr [rdx], 34
  mov rax, [rbp-3040]
  mov rdx, [rbp-3048]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-3056], rdx
  call rt_alloc16
  mov qword ptr [rbp-3064], rax
  mov rdx, rax
  mov qword ptr [rdx], 5
  mov qword ptr [rbp-3072], rdx
  mov rax, 0
  mov r11, 8
  mov r10, 2
  mov r8, 2
  add r10, r8
  imul r11, r10
  sub rax, r11
  mov qword ptr [rbp-3080], rax
  call rt_alloc32
  mov qword ptr [rbp-3088], rax
  mov rdx, rax
  mov qword ptr [rdx], 2
  mov rax, [rbp-3072]
  mov rdx, [rbp-3088]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-3080]
  mov rdx, [rbp-3088]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-3096], rdx
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-3104], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-3112], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-3104]
  mov rdx, [rbp-3112]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-3120], rdx
  call rt_alloc32
  mov qword ptr [rbp-3128], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-3096]
  mov rdx, [rbp-3128]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-3120]
  mov rdx, [rbp-3128]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-3136], rdx
  lea rax, [rip + .Llit_103]
  mov qword ptr [rbp-3144], rax
  call rt_alloc16
  mov qword ptr [rbp-3152], rax
  mov rdx, rax
  mov qword ptr [rdx], 2
  mov qword ptr [rbp-3160], rdx
  call rt_alloc16
  mov qword ptr [rbp-3168], rax
  mov rdx, rax
  mov qword ptr [rdx], 2
  mov qword ptr [rbp-3176], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-3184], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-3176]
  mov rdx, [rbp-3184]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-3192], rdx
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-3200], rax
  mov rdx, rax
  mov qword ptr [rdx], 22
  mov rax, [rbp-3144]
  mov rdx, [rbp-3200]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-3160]
  mov rdx, [rbp-3200]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-3192]
  mov rdx, [rbp-3200]
  mov qword ptr [rdx+24], rax
  mov qword ptr [rbp-3208], rdx
  call rt_alloc16
  mov qword ptr [rbp-3216], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov qword ptr [rbp-3224], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-3232], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-3224]
  mov rdx, [rbp-3232]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-3240], rdx
  mov rax, 1000000
  mov qword ptr [rbp-3248], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-3256], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-3248]
  mov rdx, [rbp-3256]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-3264], rdx
  call rt_alloc32
  mov qword ptr [rbp-3272], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-3240]
  mov rdx, [rbp-3272]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-3264]
  mov rdx, [rbp-3272]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-3280], rdx
  call rt_alloc16
  mov qword ptr [rbp-3288], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov qword ptr [rbp-3296], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-3304], rax
  mov rdx, rax
  mov qword ptr [rdx], 30
  mov rax, [rbp-3296]
  mov rdx, [rbp-3304]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-3312], rdx
  call rt_alloc16
  mov qword ptr [rbp-3320], rax
  mov rdx, rax
  mov qword ptr [rdx], 9
  mov qword ptr [rbp-3328], rdx
  mov rax, [rip + rt_caf_Vuna_x46_Target_x46_Native_x46_ObsRuntime_x46_obsSampleTimerLabel]
  mov qword ptr [rbp-3336], rax
  call rt_alloc32
  mov qword ptr [rbp-3344], rax
  mov rdx, rax
  mov qword ptr [rdx], 18
  mov rax, [rbp-3328]
  mov rdx, [rbp-3344]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-3336]
  mov rdx, [rbp-3344]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-3352], rdx
  call rt_alloc16
  mov qword ptr [rbp-3360], rax
  mov rdx, rax
  mov qword ptr [rdx], 9
  mov qword ptr [rbp-3368], rdx
  mov rax, 0
  mov qword ptr [rbp-3376], rax
  call rt_alloc32
  mov qword ptr [rbp-3384], rax
  mov rdx, rax
  mov qword ptr [rdx], 2
  mov rax, [rbp-3368]
  mov rdx, [rbp-3384]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-3376]
  mov rdx, [rbp-3384]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-3392], rdx
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-3400], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-3408], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-3400]
  mov rdx, [rbp-3408]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-3416], rdx
  call rt_alloc32
  mov qword ptr [rbp-3424], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-3392]
  mov rdx, [rbp-3424]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-3416]
  mov rdx, [rbp-3424]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-3432], rdx
  call rt_alloc16
  mov qword ptr [rbp-3440], rax
  mov rdx, rax
  mov qword ptr [rdx], 9
  mov qword ptr [rbp-3448], rdx
  mov rax, 8
  mov qword ptr [rbp-3456], rax
  call rt_alloc32
  mov qword ptr [rbp-3464], rax
  mov rdx, rax
  mov qword ptr [rdx], 2
  mov rax, [rbp-3448]
  mov rdx, [rbp-3464]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-3456]
  mov rdx, [rbp-3464]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-3472], rdx
  call rt_alloc16
  mov qword ptr [rbp-3480], rax
  mov rdx, rax
  mov qword ptr [rdx], 2
  mov qword ptr [rbp-3488], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-3496], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-3488]
  mov rdx, [rbp-3496]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-3504], rdx
  call rt_alloc32
  mov qword ptr [rbp-3512], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-3472]
  mov rdx, [rbp-3512]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-3504]
  mov rdx, [rbp-3512]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-3520], rdx
  call rt_alloc16
  mov qword ptr [rbp-3528], rax
  mov rdx, rax
  mov qword ptr [rdx], 9
  mov qword ptr [rbp-3536], rdx
  mov rax, 16
  mov qword ptr [rbp-3544], rax
  call rt_alloc32
  mov qword ptr [rbp-3552], rax
  mov rdx, rax
  mov qword ptr [rdx], 2
  mov rax, [rbp-3536]
  mov rdx, [rbp-3552]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-3544]
  mov rdx, [rbp-3552]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-3560], rdx
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-3568], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-3576], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-3568]
  mov rdx, [rbp-3576]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-3584], rdx
  call rt_alloc32
  mov qword ptr [rbp-3592], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-3560]
  mov rdx, [rbp-3592]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-3584]
  mov rdx, [rbp-3592]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-3600], rdx
  call rt_alloc16
  mov qword ptr [rbp-3608], rax
  mov rdx, rax
  mov qword ptr [rdx], 9
  mov qword ptr [rbp-3616], rdx
  mov rax, 24
  mov qword ptr [rbp-3624], rax
  call rt_alloc32
  mov qword ptr [rbp-3632], rax
  mov rdx, rax
  mov qword ptr [rdx], 2
  mov rax, [rbp-3616]
  mov rdx, [rbp-3632]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-3624]
  mov rdx, [rbp-3632]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-3640], rdx
  call rt_alloc16
  mov qword ptr [rbp-3648], rax
  mov rdx, rax
  mov qword ptr [rdx], 2
  mov qword ptr [rbp-3656], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-3664], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-3656]
  mov rdx, [rbp-3664]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-3672], rdx
  call rt_alloc32
  mov qword ptr [rbp-3680], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-3640]
  mov rdx, [rbp-3680]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-3672]
  mov rdx, [rbp-3680]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-3688], rdx
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-3696], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-3704], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-3696]
  mov rdx, [rbp-3704]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-3712], rdx
  mov rax, 0
  mov qword ptr [rbp-3720], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-3728], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-3720]
  mov rdx, [rbp-3728]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-3736], rdx
  call rt_alloc32
  mov qword ptr [rbp-3744], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-3712]
  mov rdx, [rbp-3744]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-3736]
  mov rdx, [rbp-3744]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-3752], rdx
  mov rax, [rip + rt_caf_Vuna_x46_Target_x46_Native_x46_ObsRuntime_x46_obsSampleSeenLabel]
  mov qword ptr [rbp-3760], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-3768], rax
  mov rdx, rax
  mov qword ptr [rdx], 5
  mov rax, [rbp-3760]
  mov rdx, [rbp-3768]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-3776], rdx
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-3784], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-3792], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-3784]
  mov rdx, [rbp-3792]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-3800], rdx
  call rt_alloc32
  mov qword ptr [rbp-3808], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-3776]
  mov rdx, [rbp-3808]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-3800]
  mov rdx, [rbp-3808]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-3816], rdx
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-3824], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-3832], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-3824]
  mov rdx, [rbp-3832]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-3840], rdx
  mov rax, 1
  mov qword ptr [rbp-3848], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-3856], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-3848]
  mov rdx, [rbp-3856]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-3864], rdx
  call rt_alloc32
  mov qword ptr [rbp-3872], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-3840]
  mov rdx, [rbp-3872]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-3864]
  mov rdx, [rbp-3872]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-3880], rdx
  mov rax, [rip + rt_caf_Vuna_x46_Target_x46_Native_x46_ObsRuntime_x46_obsSampleOnLabel]
  mov qword ptr [rbp-3888], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-3896], rax
  mov rdx, rax
  mov qword ptr [rdx], 5
  mov rax, [rbp-3888]
  mov rdx, [rbp-3896]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-3904], rdx
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-3912], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-3920], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-3912]
  mov rdx, [rbp-3920]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-3928], rdx
  call rt_alloc32
  mov qword ptr [rbp-3936], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-3904]
  mov rdx, [rbp-3936]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-3928]
  mov rdx, [rbp-3936]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-3944], rdx
  call rt_alloc16
  mov qword ptr [rbp-3952], rax
  mov rdx, rax
  mov qword ptr [rdx], 9
  mov qword ptr [rbp-3960], rdx
  mov rax, [rip + rt_caf_Vuna_x46_Target_x46_Native_x46_ObsRuntime_x46_obsSampleActLabel]
  mov qword ptr [rbp-3968], rax
  call rt_alloc32
  mov qword ptr [rbp-3976], rax
  mov rdx, rax
  mov qword ptr [rdx], 18
  mov rax, [rbp-3960]
  mov rdx, [rbp-3976]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-3968]
  mov rdx, [rbp-3976]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-3984], rdx
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-3992], rax
  lea rax, [rip + .Llit_72]
  mov qword ptr [rbp-4000], rax
  lea rax, [rip + .Llit_140]
  mov qword ptr [rbp-4008], rax
  mov rdi, rax
  call rt_strUnpack
  mov qword ptr [rbp-4016], rax
  mov rdi, rax
  call vuna_Base_x46_Data_x46_List_x46_concatMap_x36_s9180
  mov qword ptr [rbp-4024], rax
  mov rdi, rax
  call rt_strPack
  mov qword ptr [rbp-4032], rax
  mov rdi, [rbp-4000]
  mov rsi, rax
  call rt_str_concat
  mov qword ptr [rbp-4040], rax
  call rt_alloc32
  mov qword ptr [rbp-4048], rax
  mov rdx, rax
  mov qword ptr [rdx], 18
  mov rax, [rbp-3992]
  mov rdx, [rbp-4048]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-4040]
  mov rdx, [rbp-4048]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-4056], rdx
  call rt_alloc16
  mov qword ptr [rbp-4064], rax
  mov rdx, rax
  mov qword ptr [rdx], 9
  mov qword ptr [rbp-4072], rdx
  mov rax, 0
  mov qword ptr [rbp-4080], rax
  call rt_alloc32
  mov qword ptr [rbp-4088], rax
  mov rdx, rax
  mov qword ptr [rdx], 2
  mov rax, [rbp-4072]
  mov rdx, [rbp-4088]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-4080]
  mov rdx, [rbp-4088]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-4096], rdx
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-4104], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-4112], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-4104]
  mov rdx, [rbp-4112]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-4120], rdx
  call rt_alloc32
  mov qword ptr [rbp-4128], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-4096]
  mov rdx, [rbp-4128]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-4120]
  mov rdx, [rbp-4128]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-4136], rdx
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-4144], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-4152], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-4144]
  mov rdx, [rbp-4152]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-4160], rdx
  mov rax, 67108868
  mov qword ptr [rbp-4168], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-4176], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-4168]
  mov rdx, [rbp-4176]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-4184], rdx
  call rt_alloc32
  mov qword ptr [rbp-4192], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-4160]
  mov rdx, [rbp-4192]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-4184]
  mov rdx, [rbp-4192]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-4200], rdx
  call rt_alloc16
  mov qword ptr [rbp-4208], rax
  mov rdx, rax
  mov qword ptr [rdx], 9
  mov qword ptr [rbp-4216], rdx
  mov rax, 8
  mov qword ptr [rbp-4224], rax
  call rt_alloc32
  mov qword ptr [rbp-4232], rax
  mov rdx, rax
  mov qword ptr [rdx], 2
  mov rax, [rbp-4216]
  mov rdx, [rbp-4232]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-4224]
  mov rdx, [rbp-4232]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-4240], rdx
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-4248], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-4256], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-4248]
  mov rdx, [rbp-4256]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-4264], rdx
  call rt_alloc32
  mov qword ptr [rbp-4272], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-4240]
  mov rdx, [rbp-4272]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-4264]
  mov rdx, [rbp-4272]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-4280], rdx
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-4288], rax
  lea rax, [rip + .Llit_72]
  mov qword ptr [rbp-4296], rax
  lea rax, [rip + .Llit_152]
  mov qword ptr [rbp-4304], rax
  mov rdi, rax
  call rt_strUnpack
  mov qword ptr [rbp-4312], rax
  mov rdi, rax
  call vuna_Base_x46_Data_x46_List_x46_concatMap_x36_s9180
  mov qword ptr [rbp-4320], rax
  mov rdi, rax
  call rt_strPack
  mov qword ptr [rbp-4328], rax
  mov rdi, [rbp-4296]
  mov rsi, rax
  call rt_str_concat
  mov qword ptr [rbp-4336], rax
  call rt_alloc32
  mov qword ptr [rbp-4344], rax
  mov rdx, rax
  mov qword ptr [rdx], 18
  mov rax, [rbp-4288]
  mov rdx, [rbp-4344]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-4336]
  mov rdx, [rbp-4344]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-4352], rdx
  call rt_alloc16
  mov qword ptr [rbp-4360], rax
  mov rdx, rax
  mov qword ptr [rdx], 9
  mov qword ptr [rbp-4368], rdx
  mov rax, 16
  mov qword ptr [rbp-4376], rax
  call rt_alloc32
  mov qword ptr [rbp-4384], rax
  mov rdx, rax
  mov qword ptr [rdx], 2
  mov rax, [rbp-4368]
  mov rdx, [rbp-4384]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-4376]
  mov rdx, [rbp-4384]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-4392], rdx
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-4400], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-4408], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-4400]
  mov rdx, [rbp-4408]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-4416], rdx
  call rt_alloc32
  mov qword ptr [rbp-4424], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-4392]
  mov rdx, [rbp-4424]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-4416]
  mov rdx, [rbp-4424]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-4432], rdx
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-4440], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-4448], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-4440]
  mov rdx, [rbp-4448]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-4456], rdx
  mov rax, 0
  mov qword ptr [rbp-4464], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-4472], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-4464]
  mov rdx, [rbp-4472]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-4480], rdx
  call rt_alloc32
  mov qword ptr [rbp-4488], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-4456]
  mov rdx, [rbp-4488]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-4480]
  mov rdx, [rbp-4488]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-4496], rdx
  call rt_alloc16
  mov qword ptr [rbp-4504], rax
  mov rdx, rax
  mov qword ptr [rdx], 9
  mov qword ptr [rbp-4512], rdx
  mov rax, 24
  mov qword ptr [rbp-4520], rax
  call rt_alloc32
  mov qword ptr [rbp-4528], rax
  mov rdx, rax
  mov qword ptr [rdx], 2
  mov rax, [rbp-4512]
  mov rdx, [rbp-4528]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-4520]
  mov rdx, [rbp-4528]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-4536], rdx
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-4544], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-4552], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-4544]
  mov rdx, [rbp-4552]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-4560], rdx
  call rt_alloc32
  mov qword ptr [rbp-4568], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-4536]
  mov rdx, [rbp-4568]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-4560]
  mov rdx, [rbp-4568]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-4576], rdx
  call rt_alloc16
  mov qword ptr [rbp-4584], rax
  mov rdx, rax
  mov qword ptr [rdx], 4
  mov qword ptr [rbp-4592], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-4600], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-4592]
  mov rdx, [rbp-4600]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-4608], rdx
  mov rax, 27
  mov qword ptr [rbp-4616], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-4624], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-4616]
  mov rdx, [rbp-4624]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-4632], rdx
  call rt_alloc32
  mov qword ptr [rbp-4640], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-4608]
  mov rdx, [rbp-4640]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-4632]
  mov rdx, [rbp-4640]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-4648], rdx
  call rt_alloc16
  mov qword ptr [rbp-4656], rax
  mov rdx, rax
  mov qword ptr [rdx], 3
  mov qword ptr [rbp-4664], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-4672], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-4664]
  mov rdx, [rbp-4672]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-4680], rdx
  call rt_alloc16
  mov qword ptr [rbp-4688], rax
  mov rdx, rax
  mov qword ptr [rdx], 9
  mov qword ptr [rbp-4696], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-4704], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-4696]
  mov rdx, [rbp-4704]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-4712], rdx
  call rt_alloc32
  mov qword ptr [rbp-4720], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-4680]
  mov rdx, [rbp-4720]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-4712]
  mov rdx, [rbp-4720]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-4728], rdx
  lea rax, [rip + .Llit_103]
  mov qword ptr [rbp-4736], rax
  call rt_alloc16
  mov qword ptr [rbp-4744], rax
  mov rdx, rax
  mov qword ptr [rdx], 2
  mov qword ptr [rbp-4752], rdx
  call rt_alloc16
  mov qword ptr [rbp-4760], rax
  mov rdx, rax
  mov qword ptr [rdx], 2
  mov qword ptr [rbp-4768], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-4776], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-4768]
  mov rdx, [rbp-4776]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-4784], rdx
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-4792], rax
  mov rdx, rax
  mov qword ptr [rdx], 22
  mov rax, [rbp-4736]
  mov rdx, [rbp-4792]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-4752]
  mov rdx, [rbp-4792]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-4784]
  mov rdx, [rbp-4792]
  mov qword ptr [rdx+24], rax
  mov qword ptr [rbp-4800], rdx
  call rt_alloc16
  mov qword ptr [rbp-4808], rax
  mov rdx, rax
  mov qword ptr [rdx], 9
  mov qword ptr [rbp-4816], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-4824], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-4816]
  mov rdx, [rbp-4824]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-4832], rdx
  mov rax, 8
  mov qword ptr [rbp-4840], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-4848], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-4840]
  mov rdx, [rbp-4848]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-4856], rdx
  call rt_alloc32
  mov qword ptr [rbp-4864], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-4832]
  mov rdx, [rbp-4864]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-4856]
  mov rdx, [rbp-4864]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-4872], rdx
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-4880], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-4888], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-4880]
  mov rdx, [rbp-4888]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-4896], rdx
  lea rax, [rip + .Llit_153]
  mov qword ptr [rbp-4904], rax
  mov rdi, rax
  call vuna_Vuna_x46_Target_x46_Native_x46_Pal_x46_sysNr
  mov qword ptr [rbp-4912], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-4920], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-4912]
  mov rdx, [rbp-4920]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-4928], rdx
  call rt_alloc32
  mov qword ptr [rbp-4936], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-4896]
  mov rdx, [rbp-4936]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-4928]
  mov rdx, [rbp-4936]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-4944], rdx
  call rt_alloc16
  mov qword ptr [rbp-4952], rax
  mov rdx, rax
  mov qword ptr [rdx], 56
  mov qword ptr [rbp-4960], rdx
  call rt_alloc16
  mov qword ptr [rbp-4968], rax
  mov rdx, rax
  mov qword ptr [rdx], 4
  mov qword ptr [rbp-4976], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-4984], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-4976]
  mov rdx, [rbp-4984]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-4992], rdx
  mov rax, 2
  mov qword ptr [rbp-5000], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-5008], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-5000]
  mov rdx, [rbp-5008]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-5016], rdx
  call rt_alloc32
  mov qword ptr [rbp-5024], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-4992]
  mov rdx, [rbp-5024]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-5016]
  mov rdx, [rbp-5024]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-5032], rdx
  call rt_alloc16
  mov qword ptr [rbp-5040], rax
  mov rdx, rax
  mov qword ptr [rdx], 3
  mov qword ptr [rbp-5048], rdx
  mov rax, [rip + rt_caf_Vuna_x46_Target_x46_Native_x46_ObsRuntime_x46_obsSampleTimerLabel]
  mov qword ptr [rbp-5056], rax
  call rt_alloc32
  mov qword ptr [rbp-5064], rax
  mov rdx, rax
  mov qword ptr [rdx], 18
  mov rax, [rbp-5048]
  mov rdx, [rbp-5064]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-5056]
  mov rdx, [rbp-5064]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-5072], rdx
  lea rax, [rip + .Llit_103]
  mov qword ptr [rbp-5080], rax
  call rt_alloc16
  mov qword ptr [rbp-5088], rax
  mov rdx, rax
  mov qword ptr [rdx], 2
  mov qword ptr [rbp-5096], rdx
  call rt_alloc16
  mov qword ptr [rbp-5104], rax
  mov rdx, rax
  mov qword ptr [rdx], 2
  mov qword ptr [rbp-5112], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-5120], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-5112]
  mov rdx, [rbp-5120]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-5128], rdx
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-5136], rax
  mov rdx, rax
  mov qword ptr [rdx], 22
  mov rax, [rbp-5080]
  mov rdx, [rbp-5136]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-5096]
  mov rdx, [rbp-5136]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-5128]
  mov rdx, [rbp-5136]
  mov qword ptr [rdx+24], rax
  mov qword ptr [rbp-5144], rdx
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-5152], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-5160], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-5152]
  mov rdx, [rbp-5160]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-5168], rdx
  lea rax, [rip + .Llit_154]
  mov qword ptr [rbp-5176], rax
  mov rdi, rax
  call vuna_Vuna_x46_Target_x46_Native_x46_Pal_x46_sysNr
  mov qword ptr [rbp-5184], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-5192], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-5184]
  mov rdx, [rbp-5192]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-5200], rdx
  call rt_alloc32
  mov qword ptr [rbp-5208], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-5168]
  mov rdx, [rbp-5208]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-5200]
  mov rdx, [rbp-5208]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-5216], rdx
  call rt_alloc16
  mov qword ptr [rbp-5224], rax
  mov rdx, rax
  mov qword ptr [rdx], 56
  mov qword ptr [rbp-5232], rdx
  lea rax, [rip + .Llit_145]
  mov qword ptr [rbp-5240], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-5248], rax
  mov rdx, rax
  mov qword ptr [rdx], 34
  mov rax, [rbp-5240]
  mov rdx, [rbp-5248]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-5256], rdx
  lea rax, [rip + .Llit_103]
  mov qword ptr [rbp-5264], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-5272], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-5280], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-5288], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-5280]
  mov rdx, [rbp-5288]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-5296], rdx
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-5304], rax
  mov rdx, rax
  mov qword ptr [rdx], 22
  mov rax, [rbp-5264]
  mov rdx, [rbp-5304]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-5272]
  mov rdx, [rbp-5304]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-5296]
  mov rdx, [rbp-5304]
  mov qword ptr [rdx+24], rax
  mov qword ptr [rbp-5312], rdx
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-5320], rax
  call rt_alloc32
  mov qword ptr [rbp-5328], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-5312]
  mov rdx, [rbp-5328]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-5320]
  mov rdx, [rbp-5328]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-5336], rdx
  call rt_alloc32
  mov qword ptr [rbp-5344], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-5256]
  mov rdx, [rbp-5344]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-5336]
  mov rdx, [rbp-5344]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-5352], rdx
  call rt_alloc32
  mov qword ptr [rbp-5360], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-5232]
  mov rdx, [rbp-5360]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-5352]
  mov rdx, [rbp-5360]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-5368], rdx
  call rt_alloc32
  mov qword ptr [rbp-5376], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-5216]
  mov rdx, [rbp-5376]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-5368]
  mov rdx, [rbp-5376]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-5384], rdx
  call rt_alloc32
  mov qword ptr [rbp-5392], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-5144]
  mov rdx, [rbp-5392]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-5384]
  mov rdx, [rbp-5392]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-5400], rdx
  call rt_alloc32
  mov qword ptr [rbp-5408], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-5072]
  mov rdx, [rbp-5408]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-5400]
  mov rdx, [rbp-5408]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-5416], rdx
  call rt_alloc32
  mov qword ptr [rbp-5424], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-5032]
  mov rdx, [rbp-5424]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-5416]
  mov rdx, [rbp-5424]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-5432], rdx
  call rt_alloc32
  mov qword ptr [rbp-5440], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-4960]
  mov rdx, [rbp-5440]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-5432]
  mov rdx, [rbp-5440]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-5448], rdx
  call rt_alloc32
  mov qword ptr [rbp-5456], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-4944]
  mov rdx, [rbp-5456]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-5448]
  mov rdx, [rbp-5456]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-5464], rdx
  call rt_alloc32
  mov qword ptr [rbp-5472], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-4872]
  mov rdx, [rbp-5472]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-5464]
  mov rdx, [rbp-5472]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-5480], rdx
  call rt_alloc32
  mov qword ptr [rbp-5488], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-4800]
  mov rdx, [rbp-5488]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-5480]
  mov rdx, [rbp-5488]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-5496], rdx
  call rt_alloc32
  mov qword ptr [rbp-5504], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-4728]
  mov rdx, [rbp-5504]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-5496]
  mov rdx, [rbp-5504]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-5512], rdx
  call rt_alloc32
  mov qword ptr [rbp-5520], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-4648]
  mov rdx, [rbp-5520]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-5512]
  mov rdx, [rbp-5520]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-5528], rdx
  call rt_alloc32
  mov qword ptr [rbp-5536], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-4576]
  mov rdx, [rbp-5536]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-5528]
  mov rdx, [rbp-5536]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-5544], rdx
  call rt_alloc32
  mov qword ptr [rbp-5552], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-4496]
  mov rdx, [rbp-5552]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-5544]
  mov rdx, [rbp-5552]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-5560], rdx
  call rt_alloc32
  mov qword ptr [rbp-5568], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-4432]
  mov rdx, [rbp-5568]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-5560]
  mov rdx, [rbp-5568]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-5576], rdx
  call rt_alloc32
  mov qword ptr [rbp-5584], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-4352]
  mov rdx, [rbp-5584]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-5576]
  mov rdx, [rbp-5584]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-5592], rdx
  call rt_alloc32
  mov qword ptr [rbp-5600], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-4280]
  mov rdx, [rbp-5600]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-5592]
  mov rdx, [rbp-5600]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-5608], rdx
  call rt_alloc32
  mov qword ptr [rbp-5616], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-4200]
  mov rdx, [rbp-5616]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-5608]
  mov rdx, [rbp-5616]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-5624], rdx
  call rt_alloc32
  mov qword ptr [rbp-5632], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-4136]
  mov rdx, [rbp-5632]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-5624]
  mov rdx, [rbp-5632]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-5640], rdx
  call rt_alloc32
  mov qword ptr [rbp-5648], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-4056]
  mov rdx, [rbp-5648]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-5640]
  mov rdx, [rbp-5648]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-5656], rdx
  call rt_alloc32
  mov qword ptr [rbp-5664], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-3984]
  mov rdx, [rbp-5664]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-5656]
  mov rdx, [rbp-5664]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-5672], rdx
  call rt_alloc32
  mov qword ptr [rbp-5680], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-3944]
  mov rdx, [rbp-5680]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-5672]
  mov rdx, [rbp-5680]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-5688], rdx
  call rt_alloc32
  mov qword ptr [rbp-5696], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-3880]
  mov rdx, [rbp-5696]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-5688]
  mov rdx, [rbp-5696]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-5704], rdx
  call rt_alloc32
  mov qword ptr [rbp-5712], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-3816]
  mov rdx, [rbp-5712]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-5704]
  mov rdx, [rbp-5712]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-5720], rdx
  call rt_alloc32
  mov qword ptr [rbp-5728], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-3752]
  mov rdx, [rbp-5728]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-5720]
  mov rdx, [rbp-5728]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-5736], rdx
  call rt_alloc32
  mov qword ptr [rbp-5744], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-3688]
  mov rdx, [rbp-5744]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-5736]
  mov rdx, [rbp-5744]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-5752], rdx
  call rt_alloc32
  mov qword ptr [rbp-5760], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-3600]
  mov rdx, [rbp-5760]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-5752]
  mov rdx, [rbp-5760]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-5768], rdx
  call rt_alloc32
  mov qword ptr [rbp-5776], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-3520]
  mov rdx, [rbp-5776]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-5768]
  mov rdx, [rbp-5776]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-5784], rdx
  call rt_alloc32
  mov qword ptr [rbp-5792], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-3432]
  mov rdx, [rbp-5792]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-5784]
  mov rdx, [rbp-5792]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-5800], rdx
  call rt_alloc32
  mov qword ptr [rbp-5808], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-3352]
  mov rdx, [rbp-5808]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-5800]
  mov rdx, [rbp-5808]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-5816], rdx
  call rt_alloc32
  mov qword ptr [rbp-5824], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-3312]
  mov rdx, [rbp-5824]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-5816]
  mov rdx, [rbp-5824]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-5832], rdx
  call rt_alloc32
  mov qword ptr [rbp-5840], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-3280]
  mov rdx, [rbp-5840]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-5832]
  mov rdx, [rbp-5840]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-5848], rdx
  call rt_alloc32
  mov qword ptr [rbp-5856], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-3208]
  mov rdx, [rbp-5856]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-5848]
  mov rdx, [rbp-5856]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-5864], rdx
  call rt_alloc32
  mov qword ptr [rbp-5872], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-3136]
  mov rdx, [rbp-5872]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-5864]
  mov rdx, [rbp-5872]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-5880], rdx
  call rt_alloc32
  mov qword ptr [rbp-5888], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-3056]
  mov rdx, [rbp-5888]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-5880]
  mov rdx, [rbp-5888]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-5896], rdx
  call rt_alloc32
  mov qword ptr [rbp-5904], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-3032]
  mov rdx, [rbp-5904]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-5896]
  mov rdx, [rbp-5904]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-5912], rdx
  call rt_alloc32
  mov qword ptr [rbp-5920], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-2968]
  mov rdx, [rbp-5920]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-5912]
  mov rdx, [rbp-5920]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-5928], rdx
  call rt_alloc32
  mov qword ptr [rbp-5936], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-2944]
  mov rdx, [rbp-5936]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-5928]
  mov rdx, [rbp-5936]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-5944], rdx
  call rt_alloc32
  mov qword ptr [rbp-5952], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-2912]
  mov rdx, [rbp-5952]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-5944]
  mov rdx, [rbp-5952]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-5960], rdx
  call rt_alloc32
  mov qword ptr [rbp-5968], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-2848]
  mov rdx, [rbp-5968]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-5960]
  mov rdx, [rbp-5968]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-5976], rdx
  call rt_alloc32
  mov qword ptr [rbp-5984], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-2816]
  mov rdx, [rbp-5984]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-5976]
  mov rdx, [rbp-5984]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-5992], rdx
  call rt_alloc32
  mov qword ptr [rbp-6000], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-2768]
  mov rdx, [rbp-6000]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-5992]
  mov rdx, [rbp-6000]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-6008], rdx
  call rt_alloc32
  mov qword ptr [rbp-6016], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-2704]
  mov rdx, [rbp-6016]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-6008]
  mov rdx, [rbp-6016]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-6024], rdx
  call rt_alloc32
  mov qword ptr [rbp-6032], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-2632]
  mov rdx, [rbp-6032]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-6024]
  mov rdx, [rbp-6032]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-6040], rdx
  call rt_alloc32
  mov qword ptr [rbp-6048], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-2600]
  mov rdx, [rbp-6048]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-6040]
  mov rdx, [rbp-6048]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-6056], rdx
  call rt_alloc32
  mov qword ptr [rbp-6064], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-2568]
  mov rdx, [rbp-6064]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-6056]
  mov rdx, [rbp-6064]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-6072], rdx
  call rt_alloc32
  mov qword ptr [rbp-6080], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-2504]
  mov rdx, [rbp-6080]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-6072]
  mov rdx, [rbp-6080]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-6088], rdx
  call rt_alloc32
  mov qword ptr [rbp-6096], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-2424]
  mov rdx, [rbp-6096]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-6088]
  mov rdx, [rbp-6096]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-6104], rdx
  call rt_alloc32
  mov qword ptr [rbp-6112], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-2392]
  mov rdx, [rbp-6112]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-6104]
  mov rdx, [rbp-6112]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-6120], rdx
  call rt_alloc32
  mov qword ptr [rbp-6128], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-2320]
  mov rdx, [rbp-6128]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-6120]
  mov rdx, [rbp-6128]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-6136], rdx
  call rt_alloc32
  mov qword ptr [rbp-6144], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-2232]
  mov rdx, [rbp-6144]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-6136]
  mov rdx, [rbp-6144]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-6152], rdx
  call rt_alloc32
  mov qword ptr [rbp-6160], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-2208]
  mov rdx, [rbp-6160]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-6152]
  mov rdx, [rbp-6160]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-6168], rdx
  call rt_alloc32
  mov qword ptr [rbp-6176], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-2184]
  mov rdx, [rbp-6176]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-6168]
  mov rdx, [rbp-6176]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-6184], rdx
  call rt_alloc32
  mov qword ptr [rbp-6192], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-2120]
  mov rdx, [rbp-6192]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-6184]
  mov rdx, [rbp-6192]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-6200], rdx
  call rt_alloc32
  mov qword ptr [rbp-6208], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-2096]
  mov rdx, [rbp-6208]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-6200]
  mov rdx, [rbp-6208]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-6216], rdx
  call rt_alloc32
  mov qword ptr [rbp-6224], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-2072]
  mov rdx, [rbp-6224]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-6216]
  mov rdx, [rbp-6224]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-6232], rdx
  call rt_alloc32
  mov qword ptr [rbp-6240], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-2040]
  mov rdx, [rbp-6240]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-6232]
  mov rdx, [rbp-6240]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-6248], rdx
  call rt_alloc32
  mov qword ptr [rbp-6256], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1992]
  mov rdx, [rbp-6256]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-6248]
  mov rdx, [rbp-6256]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-6264], rdx
  call rt_alloc32
  mov qword ptr [rbp-6272], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1928]
  mov rdx, [rbp-6272]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-6264]
  mov rdx, [rbp-6272]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-6280], rdx
  call rt_alloc32
  mov qword ptr [rbp-6288], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1896]
  mov rdx, [rbp-6288]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-6280]
  mov rdx, [rbp-6288]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-6296], rdx
  call rt_alloc32
  mov qword ptr [rbp-6304], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1824]
  mov rdx, [rbp-6304]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-6296]
  mov rdx, [rbp-6304]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-6312], rdx
  call rt_alloc32
  mov qword ptr [rbp-6320], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1760]
  mov rdx, [rbp-6320]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-6312]
  mov rdx, [rbp-6320]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-6328], rdx
  call rt_alloc32
  mov qword ptr [rbp-6336], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1728]
  mov rdx, [rbp-6336]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-6328]
  mov rdx, [rbp-6336]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-6344], rdx
  call rt_alloc32
  mov qword ptr [rbp-6352], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1656]
  mov rdx, [rbp-6352]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-6344]
  mov rdx, [rbp-6352]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-6360], rdx
  call rt_alloc32
  mov qword ptr [rbp-6368], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1592]
  mov rdx, [rbp-6368]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-6360]
  mov rdx, [rbp-6368]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-6376], rdx
  call rt_alloc32
  mov qword ptr [rbp-6384], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1560]
  mov rdx, [rbp-6384]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-6376]
  mov rdx, [rbp-6384]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-6392], rdx
  call rt_alloc32
  mov qword ptr [rbp-6400], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1488]
  mov rdx, [rbp-6400]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-6392]
  mov rdx, [rbp-6400]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-6408], rdx
  call rt_alloc32
  mov qword ptr [rbp-6416], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1424]
  mov rdx, [rbp-6416]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-6408]
  mov rdx, [rbp-6416]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-6424], rdx
  call rt_alloc32
  mov qword ptr [rbp-6432], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1392]
  mov rdx, [rbp-6432]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-6424]
  mov rdx, [rbp-6432]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-6440], rdx
  call rt_alloc32
  mov qword ptr [rbp-6448], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1360]
  mov rdx, [rbp-6448]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-6440]
  mov rdx, [rbp-6448]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-6456], rdx
  call rt_alloc32
  mov qword ptr [rbp-6464], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1296]
  mov rdx, [rbp-6464]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-6456]
  mov rdx, [rbp-6464]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-6472], rdx
  call rt_alloc32
  mov qword ptr [rbp-6480], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1216]
  mov rdx, [rbp-6480]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-6472]
  mov rdx, [rbp-6480]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-6488], rdx
  call rt_alloc32
  mov qword ptr [rbp-6496], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1192]
  mov rdx, [rbp-6496]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-6488]
  mov rdx, [rbp-6496]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-6504], rdx
  call rt_alloc32
  mov qword ptr [rbp-6512], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1168]
  mov rdx, [rbp-6512]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-6504]
  mov rdx, [rbp-6512]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-6520], rdx
  call rt_alloc32
  mov qword ptr [rbp-6528], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1136]
  mov rdx, [rbp-6528]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-6520]
  mov rdx, [rbp-6528]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-6536], rdx
  call rt_alloc32
  mov qword ptr [rbp-6544], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1072]
  mov rdx, [rbp-6544]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-6536]
  mov rdx, [rbp-6544]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-6552], rdx
  call rt_alloc32
  mov qword ptr [rbp-6560], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1008]
  mov rdx, [rbp-6560]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-6552]
  mov rdx, [rbp-6560]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-6568], rdx
  call rt_alloc32
  mov qword ptr [rbp-6576], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-976]
  mov rdx, [rbp-6576]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-6568]
  mov rdx, [rbp-6576]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-6584], rdx
  call rt_alloc32
  mov qword ptr [rbp-6592], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-912]
  mov rdx, [rbp-6592]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-6584]
  mov rdx, [rbp-6592]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-6600], rdx
  call rt_alloc32
  mov qword ptr [rbp-6608], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-848]
  mov rdx, [rbp-6608]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-6600]
  mov rdx, [rbp-6608]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-6616], rdx
  call rt_alloc32
  mov qword ptr [rbp-6624], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-816]
  mov rdx, [rbp-6624]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-6616]
  mov rdx, [rbp-6624]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-6632], rdx
  call rt_alloc32
  mov qword ptr [rbp-6640], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-752]
  mov rdx, [rbp-6640]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-6632]
  mov rdx, [rbp-6640]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-6648], rdx
  call rt_alloc32
  mov qword ptr [rbp-6656], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-688]
  mov rdx, [rbp-6656]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-6648]
  mov rdx, [rbp-6656]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-6664], rdx
  call rt_alloc32
  mov qword ptr [rbp-6672], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-656]
  mov rdx, [rbp-6672]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-6664]
  mov rdx, [rbp-6672]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-6680], rdx
  call rt_alloc32
  mov qword ptr [rbp-6688], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-584]
  mov rdx, [rbp-6688]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-6680]
  mov rdx, [rbp-6688]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-6696], rdx
  call rt_alloc32
  mov qword ptr [rbp-6704], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-552]
  mov rdx, [rbp-6704]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-6696]
  mov rdx, [rbp-6704]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-6712], rdx
  call rt_alloc32
  mov qword ptr [rbp-6720], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-504]
  mov rdx, [rbp-6720]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-6712]
  mov rdx, [rbp-6720]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-6728], rdx
  call rt_alloc32
  mov qword ptr [rbp-6736], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-416]
  mov rdx, [rbp-6736]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-6728]
  mov rdx, [rbp-6736]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-6744], rdx
  call rt_alloc32
  mov qword ptr [rbp-6752], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-328]
  mov rdx, [rbp-6752]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-6744]
  mov rdx, [rbp-6752]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-6760], rdx
  call rt_alloc32
  mov qword ptr [rbp-6768], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-296]
  mov rdx, [rbp-6768]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-6760]
  mov rdx, [rbp-6768]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-6776], rdx
  call rt_alloc32
  mov qword ptr [rbp-6784], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-264]
  mov rdx, [rbp-6784]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-6776]
  mov rdx, [rbp-6784]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-6792], rdx
  call rt_alloc32
  mov qword ptr [rbp-6800], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-200]
  mov rdx, [rbp-6800]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-6792]
  mov rdx, [rbp-6800]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-6808], rdx
  call rt_alloc32
  mov qword ptr [rbp-6816], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-112]
  mov rdx, [rbp-6816]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-6808]
  mov rdx, [rbp-6816]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-6824], rax
  mov rdi, [rbp-16]
  mov rsi, [rbp-24]
  mov rdx, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Target_x46_Native_x46_Abi_x46_rtFunc
.globl vuna_Vuna_x46_Target_x46_Native_x46_ObsRuntime_x46_obsSampleStopFn
vuna_Vuna_x46_Target_x46_Native_x46_ObsRuntime_x46_obsSampleStopFn:
  push rbp
  mov rbp, rsp
  sub rsp, 11968
  mov qword ptr [rbp-8], 0
  lea rax, [rip + .Llit_155]
  mov qword ptr [rbp-16], rax
  mov rax, 56
  mov qword ptr [rbp-24], rax
  lea rax, [rip + .Llit_72]
  mov qword ptr [rbp-32], rax
  lea rax, [rip + .Llit_112]
  mov qword ptr [rbp-40], rax
  mov rdi, rax
  call rt_strUnpack
  mov qword ptr [rbp-48], rax
  mov rdi, rax
  call vuna_Base_x46_Data_x46_List_x46_concatMap_x36_s9180
  mov qword ptr [rbp-56], rax
  mov rdi, rax
  call rt_strPack
  mov qword ptr [rbp-64], rax
  mov rdi, [rbp-32]
  mov rsi, rax
  call rt_str_concat
  mov qword ptr [rbp-72], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-80], rax
  mov rdx, rax
  mov qword ptr [rdx], 38
  mov rax, [rbp-72]
  mov rdx, [rbp-80]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-88], rdx
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-96], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-104], rax
  call rt_alloc32
  mov qword ptr [rbp-112], rax
  mov rdx, rax
  mov qword ptr [rdx], 25
  mov rax, [rbp-96]
  mov rdx, [rbp-112]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-104]
  mov rdx, [rbp-112]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-120], rdx
  lea rax, [rip + .Llit_81]
  mov qword ptr [rbp-128], rax
  lea rax, [rip + .Llit_156]
  mov qword ptr [rbp-136], rax
  call rt_alloc32
  mov qword ptr [rbp-144], rax
  mov rdx, rax
  mov qword ptr [rdx], 37
  mov rax, [rbp-128]
  mov rdx, [rbp-144]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-136]
  mov rdx, [rbp-144]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-152], rdx
  lea rax, [rip + .Llit_103]
  mov qword ptr [rbp-160], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-168], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-176], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-184], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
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
  mov rax, [rbp-160]
  mov rdx, [rbp-200]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-168]
  mov rdx, [rbp-200]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-192]
  mov rdx, [rbp-200]
  mov qword ptr [rdx+24], rax
  mov qword ptr [rbp-208], rdx
  mov rax, [rip + rt_caf_Vuna_x46_Target_x46_Native_x46_ObsRuntime_x46_obsSampleOnLabel]
  mov qword ptr [rbp-216], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-224], rax
  mov rdx, rax
  mov qword ptr [rdx], 5
  mov rax, [rbp-216]
  mov rdx, [rbp-224]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-232], rdx
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-240], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-248], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-240]
  mov rdx, [rbp-248]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-256], rdx
  call rt_alloc32
  mov qword ptr [rbp-264], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-232]
  mov rdx, [rbp-264]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-256]
  mov rdx, [rbp-264]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-272], rdx
  call rt_alloc16
  mov qword ptr [rbp-280], rax
  mov rdx, rax
  mov qword ptr [rdx], 9
  mov qword ptr [rbp-288], rdx
  mov rax, [rip + rt_caf_Vuna_x46_Target_x46_Native_x46_ObsRuntime_x46_obsSampleTimerLabel]
  mov qword ptr [rbp-296], rax
  call rt_alloc32
  mov qword ptr [rbp-304], rax
  mov rdx, rax
  mov qword ptr [rdx], 18
  mov rax, [rbp-288]
  mov rdx, [rbp-304]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-296]
  mov rdx, [rbp-304]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-312], rdx
  call rt_alloc16
  mov qword ptr [rbp-320], rax
  mov rdx, rax
  mov qword ptr [rdx], 9
  mov qword ptr [rbp-328], rdx
  mov rax, 0
  mov qword ptr [rbp-336], rax
  call rt_alloc32
  mov qword ptr [rbp-344], rax
  mov rdx, rax
  mov qword ptr [rdx], 2
  mov rax, [rbp-328]
  mov rdx, [rbp-344]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-336]
  mov rdx, [rbp-344]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-352], rdx
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-360], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-368], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-360]
  mov rdx, [rbp-368]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-376], rdx
  call rt_alloc32
  mov qword ptr [rbp-384], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-352]
  mov rdx, [rbp-384]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-376]
  mov rdx, [rbp-384]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-392], rdx
  call rt_alloc16
  mov qword ptr [rbp-400], rax
  mov rdx, rax
  mov qword ptr [rdx], 9
  mov qword ptr [rbp-408], rdx
  mov rax, 8
  mov qword ptr [rbp-416], rax
  call rt_alloc32
  mov qword ptr [rbp-424], rax
  mov rdx, rax
  mov qword ptr [rdx], 2
  mov rax, [rbp-408]
  mov rdx, [rbp-424]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-416]
  mov rdx, [rbp-424]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-432], rdx
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-440], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-448], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-440]
  mov rdx, [rbp-448]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-456], rdx
  call rt_alloc32
  mov qword ptr [rbp-464], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-432]
  mov rdx, [rbp-464]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-456]
  mov rdx, [rbp-464]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-472], rdx
  call rt_alloc16
  mov qword ptr [rbp-480], rax
  mov rdx, rax
  mov qword ptr [rdx], 9
  mov qword ptr [rbp-488], rdx
  mov rax, 16
  mov qword ptr [rbp-496], rax
  call rt_alloc32
  mov qword ptr [rbp-504], rax
  mov rdx, rax
  mov qword ptr [rdx], 2
  mov rax, [rbp-488]
  mov rdx, [rbp-504]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-496]
  mov rdx, [rbp-504]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-512], rdx
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-520], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-528], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-520]
  mov rdx, [rbp-528]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-536], rdx
  call rt_alloc32
  mov qword ptr [rbp-544], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-512]
  mov rdx, [rbp-544]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-536]
  mov rdx, [rbp-544]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-552], rdx
  call rt_alloc16
  mov qword ptr [rbp-560], rax
  mov rdx, rax
  mov qword ptr [rdx], 9
  mov qword ptr [rbp-568], rdx
  mov rax, 24
  mov qword ptr [rbp-576], rax
  call rt_alloc32
  mov qword ptr [rbp-584], rax
  mov rdx, rax
  mov qword ptr [rdx], 2
  mov rax, [rbp-568]
  mov rdx, [rbp-584]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-576]
  mov rdx, [rbp-584]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-592], rdx
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-600], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-608], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-600]
  mov rdx, [rbp-608]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-616], rdx
  call rt_alloc32
  mov qword ptr [rbp-624], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-592]
  mov rdx, [rbp-624]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-616]
  mov rdx, [rbp-624]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-632], rdx
  call rt_alloc16
  mov qword ptr [rbp-640], rax
  mov rdx, rax
  mov qword ptr [rdx], 4
  mov qword ptr [rbp-648], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-656], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-648]
  mov rdx, [rbp-656]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-664], rdx
  mov rax, 2
  mov qword ptr [rbp-672], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-680], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-672]
  mov rdx, [rbp-680]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-688], rdx
  call rt_alloc32
  mov qword ptr [rbp-696], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-664]
  mov rdx, [rbp-696]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-688]
  mov rdx, [rbp-696]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-704], rdx
  call rt_alloc16
  mov qword ptr [rbp-712], rax
  mov rdx, rax
  mov qword ptr [rdx], 3
  mov qword ptr [rbp-720], rdx
  mov rax, [rip + rt_caf_Vuna_x46_Target_x46_Native_x46_ObsRuntime_x46_obsSampleTimerLabel]
  mov qword ptr [rbp-728], rax
  call rt_alloc32
  mov qword ptr [rbp-736], rax
  mov rdx, rax
  mov qword ptr [rdx], 18
  mov rax, [rbp-720]
  mov rdx, [rbp-736]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-728]
  mov rdx, [rbp-736]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-744], rdx
  lea rax, [rip + .Llit_103]
  mov qword ptr [rbp-752], rax
  call rt_alloc16
  mov qword ptr [rbp-760], rax
  mov rdx, rax
  mov qword ptr [rdx], 2
  mov qword ptr [rbp-768], rdx
  call rt_alloc16
  mov qword ptr [rbp-776], rax
  mov rdx, rax
  mov qword ptr [rdx], 2
  mov qword ptr [rbp-784], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-792], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-784]
  mov rdx, [rbp-792]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-800], rdx
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-808], rax
  mov rdx, rax
  mov qword ptr [rdx], 22
  mov rax, [rbp-752]
  mov rdx, [rbp-808]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-768]
  mov rdx, [rbp-808]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-800]
  mov rdx, [rbp-808]
  mov qword ptr [rdx+24], rax
  mov qword ptr [rbp-816], rdx
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-824], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-832], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-824]
  mov rdx, [rbp-832]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-840], rdx
  lea rax, [rip + .Llit_154]
  mov qword ptr [rbp-848], rax
  mov rdi, rax
  call vuna_Vuna_x46_Target_x46_Native_x46_Pal_x46_sysNr
  mov qword ptr [rbp-856], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-864], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-856]
  mov rdx, [rbp-864]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-872], rdx
  call rt_alloc32
  mov qword ptr [rbp-880], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-840]
  mov rdx, [rbp-880]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-872]
  mov rdx, [rbp-880]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-888], rdx
  call rt_alloc16
  mov qword ptr [rbp-896], rax
  mov rdx, rax
  mov qword ptr [rdx], 56
  mov qword ptr [rbp-904], rdx
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-912], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-920], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-912]
  mov rdx, [rbp-920]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-928], rdx
  mov rax, [rip + rt_caf_Vuna_x46_Target_x46_Native_x46_ObsRuntime_x46_obsSampleSeenLabel]
  mov qword ptr [rbp-936], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-944], rax
  mov rdx, rax
  mov qword ptr [rdx], 5
  mov rax, [rbp-936]
  mov rdx, [rbp-944]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-952], rdx
  call rt_alloc32
  mov qword ptr [rbp-960], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-928]
  mov rdx, [rbp-960]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-952]
  mov rdx, [rbp-960]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-968], rdx
  call rt_alloc16
  mov qword ptr [rbp-976], rax
  mov rdx, rax
  mov qword ptr [rdx], 5
  mov qword ptr [rbp-984], rdx
  mov rax, 0
  mov r11, 8
  mov r10, 1
  mov r8, 2
  add r10, r8
  imul r11, r10
  sub rax, r11
  mov qword ptr [rbp-992], rax
  call rt_alloc32
  mov qword ptr [rbp-1000], rax
  mov rdx, rax
  mov qword ptr [rdx], 2
  mov rax, [rbp-984]
  mov rdx, [rbp-1000]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-992]
  mov rdx, [rbp-1000]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-1008], rdx
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-1016], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1024], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-1016]
  mov rdx, [rbp-1024]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-1032], rdx
  call rt_alloc32
  mov qword ptr [rbp-1040], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-1008]
  mov rdx, [rbp-1040]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1032]
  mov rdx, [rbp-1040]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-1048], rdx
  call rt_alloc16
  mov qword ptr [rbp-1056], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov qword ptr [rbp-1064], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1072], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-1064]
  mov rdx, [rbp-1072]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-1080], rdx
  mov rax, 4096
  mov qword ptr [rbp-1088], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1096], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1088]
  mov rdx, [rbp-1096]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-1104], rdx
  call rt_alloc32
  mov qword ptr [rbp-1112], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-1080]
  mov rdx, [rbp-1112]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1104]
  mov rdx, [rbp-1112]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-1120], rdx
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-1128], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1136], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-1128]
  mov rdx, [rbp-1136]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-1144], rdx
  call rt_alloc16
  mov qword ptr [rbp-1152], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov qword ptr [rbp-1160], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1168], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-1160]
  mov rdx, [rbp-1168]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-1176], rdx
  call rt_alloc32
  mov qword ptr [rbp-1184], rax
  mov rdx, rax
  mov qword ptr [rdx], 23
  mov rax, [rbp-1144]
  mov rdx, [rbp-1184]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1176]
  mov rdx, [rbp-1184]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-1192], rdx
  lea rax, [rip + .Llit_75]
  mov qword ptr [rbp-1200], rax
  lea rax, [rip + .Llit_157]
  mov qword ptr [rbp-1208], rax
  call rt_alloc32
  mov qword ptr [rbp-1216], rax
  mov rdx, rax
  mov qword ptr [rdx], 37
  mov rax, [rbp-1200]
  mov rdx, [rbp-1216]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1208]
  mov rdx, [rbp-1216]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-1224], rdx
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-1232], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1240], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-1232]
  mov rdx, [rbp-1240]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-1248], rdx
  call rt_alloc16
  mov qword ptr [rbp-1256], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov qword ptr [rbp-1264], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1272], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-1264]
  mov rdx, [rbp-1272]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-1280], rdx
  call rt_alloc32
  mov qword ptr [rbp-1288], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-1248]
  mov rdx, [rbp-1288]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1280]
  mov rdx, [rbp-1288]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-1296], rdx
  lea rax, [rip + .Llit_157]
  mov qword ptr [rbp-1304], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1312], rax
  mov rdx, rax
  mov qword ptr [rdx], 34
  mov rax, [rbp-1304]
  mov rdx, [rbp-1312]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-1320], rdx
  call rt_alloc16
  mov qword ptr [rbp-1328], rax
  mov rdx, rax
  mov qword ptr [rdx], 5
  mov qword ptr [rbp-1336], rdx
  mov rax, 0
  mov r11, 8
  mov r10, 2
  mov r8, 2
  add r10, r8
  imul r11, r10
  sub rax, r11
  mov qword ptr [rbp-1344], rax
  call rt_alloc32
  mov qword ptr [rbp-1352], rax
  mov rdx, rax
  mov qword ptr [rdx], 2
  mov rax, [rbp-1336]
  mov rdx, [rbp-1352]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1344]
  mov rdx, [rbp-1352]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-1360], rdx
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-1368], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1376], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-1368]
  mov rdx, [rbp-1376]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-1384], rdx
  call rt_alloc32
  mov qword ptr [rbp-1392], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-1360]
  mov rdx, [rbp-1392]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1384]
  mov rdx, [rbp-1392]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-1400], rdx
  lea rax, [rip + .Llit_103]
  mov qword ptr [rbp-1408], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-1416], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-1424], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1432], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-1424]
  mov rdx, [rbp-1432]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-1440], rdx
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-1448], rax
  mov rdx, rax
  mov qword ptr [rdx], 22
  mov rax, [rbp-1408]
  mov rdx, [rbp-1448]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1416]
  mov rdx, [rbp-1448]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-1440]
  mov rdx, [rbp-1448]
  mov qword ptr [rdx+24], rax
  mov qword ptr [rbp-1456], rdx
  call rt_alloc16
  mov qword ptr [rbp-1464], rax
  mov rdx, rax
  mov qword ptr [rdx], 5
  mov qword ptr [rbp-1472], rdx
  mov rax, 0
  mov r11, 8
  mov r10, 0
  mov r8, 2
  add r10, r8
  imul r11, r10
  sub rax, r11
  mov qword ptr [rbp-1480], rax
  call rt_alloc32
  mov qword ptr [rbp-1488], rax
  mov rdx, rax
  mov qword ptr [rdx], 2
  mov rax, [rbp-1472]
  mov rdx, [rbp-1488]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1480]
  mov rdx, [rbp-1488]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-1496], rdx
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-1504], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1512], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-1504]
  mov rdx, [rbp-1512]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-1520], rdx
  call rt_alloc32
  mov qword ptr [rbp-1528], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-1496]
  mov rdx, [rbp-1528]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1520]
  mov rdx, [rbp-1528]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-1536], rdx
  lea rax, [rip + .Llit_158]
  mov qword ptr [rbp-1544], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1552], rax
  mov rdx, rax
  mov qword ptr [rdx], 34
  mov rax, [rbp-1544]
  mov rdx, [rbp-1552]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-1560], rdx
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-1568], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1576], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-1568]
  mov rdx, [rbp-1576]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-1584], rdx
  call rt_alloc16
  mov qword ptr [rbp-1592], rax
  mov rdx, rax
  mov qword ptr [rdx], 5
  mov qword ptr [rbp-1600], rdx
  mov rax, 0
  mov r11, 8
  mov r10, 0
  mov r8, 2
  add r10, r8
  imul r11, r10
  sub rax, r11
  mov qword ptr [rbp-1608], rax
  call rt_alloc32
  mov qword ptr [rbp-1616], rax
  mov rdx, rax
  mov qword ptr [rdx], 2
  mov rax, [rbp-1600]
  mov rdx, [rbp-1616]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1608]
  mov rdx, [rbp-1616]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-1624], rdx
  call rt_alloc32
  mov qword ptr [rbp-1632], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-1584]
  mov rdx, [rbp-1632]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1624]
  mov rdx, [rbp-1632]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-1640], rdx
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-1648], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1656], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-1648]
  mov rdx, [rbp-1656]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-1664], rdx
  call rt_alloc16
  mov qword ptr [rbp-1672], rax
  mov rdx, rax
  mov qword ptr [rdx], 5
  mov qword ptr [rbp-1680], rdx
  mov rax, 0
  mov r11, 8
  mov r10, 2
  mov r8, 2
  add r10, r8
  imul r11, r10
  sub rax, r11
  mov qword ptr [rbp-1688], rax
  call rt_alloc32
  mov qword ptr [rbp-1696], rax
  mov rdx, rax
  mov qword ptr [rdx], 2
  mov rax, [rbp-1680]
  mov rdx, [rbp-1696]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1688]
  mov rdx, [rbp-1696]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-1704], rdx
  call rt_alloc32
  mov qword ptr [rbp-1712], rax
  mov rdx, rax
  mov qword ptr [rdx], 23
  mov rax, [rbp-1664]
  mov rdx, [rbp-1712]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1704]
  mov rdx, [rbp-1712]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-1720], rdx
  lea rax, [rip + .Llit_84]
  mov qword ptr [rbp-1728], rax
  lea rax, [rip + .Llit_159]
  mov qword ptr [rbp-1736], rax
  call rt_alloc32
  mov qword ptr [rbp-1744], rax
  mov rdx, rax
  mov qword ptr [rdx], 37
  mov rax, [rbp-1728]
  mov rdx, [rbp-1744]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1736]
  mov rdx, [rbp-1744]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-1752], rdx
  lea rax, [rip + .Llit_126]
  mov qword ptr [rbp-1760], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-1768], rax
  mov rax, 4
  mov qword ptr [rbp-1776], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1784], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1776]
  mov rdx, [rbp-1784]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-1792], rdx
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-1800], rax
  mov rdx, rax
  mov qword ptr [rdx], 22
  mov rax, [rbp-1760]
  mov rdx, [rbp-1800]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1768]
  mov rdx, [rbp-1800]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-1792]
  mov rdx, [rbp-1800]
  mov qword ptr [rdx+24], rax
  mov qword ptr [rbp-1808], rdx
  call rt_alloc16
  mov qword ptr [rbp-1816], rax
  mov rdx, rax
  mov qword ptr [rdx], 9
  mov qword ptr [rbp-1824], rdx
  mov rax, [rip + rt_caf_Vuna_x46_Target_x46_Native_x46_ObsRuntime_x46_obsSampleRingLabel]
  mov qword ptr [rbp-1832], rax
  call rt_alloc32
  mov qword ptr [rbp-1840], rax
  mov rdx, rax
  mov qword ptr [rdx], 18
  mov rax, [rbp-1824]
  mov rdx, [rbp-1840]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1832]
  mov rdx, [rbp-1840]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-1848], rdx
  lea rax, [rip + .Llit_83]
  mov qword ptr [rbp-1856], rax
  call rt_alloc16
  mov qword ptr [rbp-1864], rax
  mov rdx, rax
  mov qword ptr [rdx], 9
  mov qword ptr [rbp-1872], rdx
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-1880], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1888], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-1880]
  mov rdx, [rbp-1888]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-1896], rdx
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-1904], rax
  mov rdx, rax
  mov qword ptr [rdx], 22
  mov rax, [rbp-1856]
  mov rdx, [rbp-1904]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1872]
  mov rdx, [rbp-1904]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-1896]
  mov rdx, [rbp-1904]
  mov qword ptr [rdx+24], rax
  mov qword ptr [rbp-1912], rdx
  call rt_alloc16
  mov qword ptr [rbp-1920], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov qword ptr [rbp-1928], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1936], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-1928]
  mov rdx, [rbp-1936]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-1944], rdx
  call rt_alloc16
  mov qword ptr [rbp-1952], rax
  mov rdx, rax
  mov qword ptr [rdx], 9
  mov qword ptr [rbp-1960], rdx
  mov rax, 0
  mov qword ptr [rbp-1968], rax
  call rt_alloc32
  mov qword ptr [rbp-1976], rax
  mov rdx, rax
  mov qword ptr [rdx], 2
  mov rax, [rbp-1960]
  mov rdx, [rbp-1976]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1968]
  mov rdx, [rbp-1976]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-1984], rdx
  call rt_alloc32
  mov qword ptr [rbp-1992], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-1944]
  mov rdx, [rbp-1992]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1984]
  mov rdx, [rbp-1992]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-2000], rdx
  call rt_alloc16
  mov qword ptr [rbp-2008], rax
  mov rdx, rax
  mov qword ptr [rdx], 5
  mov qword ptr [rbp-2016], rdx
  mov rax, 0
  mov r11, 8
  mov r10, 3
  mov r8, 2
  add r10, r8
  imul r11, r10
  sub rax, r11
  mov qword ptr [rbp-2024], rax
  call rt_alloc32
  mov qword ptr [rbp-2032], rax
  mov rdx, rax
  mov qword ptr [rdx], 2
  mov rax, [rbp-2016]
  mov rdx, [rbp-2032]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-2024]
  mov rdx, [rbp-2032]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-2040], rdx
  call rt_alloc16
  mov qword ptr [rbp-2048], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov qword ptr [rbp-2056], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-2064], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-2056]
  mov rdx, [rbp-2064]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-2072], rdx
  call rt_alloc32
  mov qword ptr [rbp-2080], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-2040]
  mov rdx, [rbp-2080]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-2072]
  mov rdx, [rbp-2080]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-2088], rdx
  call rt_alloc16
  mov qword ptr [rbp-2096], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov qword ptr [rbp-2104], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-2112], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-2104]
  mov rdx, [rbp-2112]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-2120], rdx
  call rt_alloc16
  mov qword ptr [rbp-2128], rax
  mov rdx, rax
  mov qword ptr [rdx], 9
  mov qword ptr [rbp-2136], rdx
  mov rax, 8
  mov qword ptr [rbp-2144], rax
  call rt_alloc32
  mov qword ptr [rbp-2152], rax
  mov rdx, rax
  mov qword ptr [rdx], 2
  mov rax, [rbp-2136]
  mov rdx, [rbp-2152]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-2144]
  mov rdx, [rbp-2152]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-2160], rdx
  call rt_alloc32
  mov qword ptr [rbp-2168], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-2120]
  mov rdx, [rbp-2168]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-2160]
  mov rdx, [rbp-2168]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-2176], rdx
  call rt_alloc16
  mov qword ptr [rbp-2184], rax
  mov rdx, rax
  mov qword ptr [rdx], 5
  mov qword ptr [rbp-2192], rdx
  mov rax, 0
  mov r11, 8
  mov r10, 4
  mov r8, 2
  add r10, r8
  imul r11, r10
  sub rax, r11
  mov qword ptr [rbp-2200], rax
  call rt_alloc32
  mov qword ptr [rbp-2208], rax
  mov rdx, rax
  mov qword ptr [rdx], 2
  mov rax, [rbp-2192]
  mov rdx, [rbp-2208]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-2200]
  mov rdx, [rbp-2208]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-2216], rdx
  call rt_alloc16
  mov qword ptr [rbp-2224], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov qword ptr [rbp-2232], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-2240], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-2232]
  mov rdx, [rbp-2240]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-2248], rdx
  call rt_alloc32
  mov qword ptr [rbp-2256], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-2216]
  mov rdx, [rbp-2256]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-2248]
  mov rdx, [rbp-2256]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-2264], rdx
  call rt_alloc16
  mov qword ptr [rbp-2272], rax
  mov rdx, rax
  mov qword ptr [rdx], 4
  mov qword ptr [rbp-2280], rdx
  lea rax, [rip + .Llit_40]
  mov qword ptr [rbp-2288], rax
  lea rax, [rip + .Llit_48]
  mov qword ptr [rbp-2296], rax
  mov rdi, rax
  call rt_strUnpack
  mov qword ptr [rbp-2304], rax
  mov rdi, rax
  call vuna_Base_x46_Data_x46_List_x46_concatMap_x36_s9180
  mov qword ptr [rbp-2312], rax
  mov rdi, rax
  call rt_strPack
  mov qword ptr [rbp-2320], rax
  mov rdi, [rbp-2288]
  mov rsi, rax
  call rt_str_concat
  mov qword ptr [rbp-2328], rax
  call rt_alloc32
  mov qword ptr [rbp-2336], rax
  mov rdx, rax
  mov qword ptr [rdx], 18
  mov rax, [rbp-2280]
  mov rdx, [rbp-2336]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-2328]
  mov rdx, [rbp-2336]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-2344], rdx
  call rt_alloc16
  mov qword ptr [rbp-2352], rax
  mov rdx, rax
  mov qword ptr [rdx], 3
  mov qword ptr [rbp-2360], rdx
  mov rax, [rip + rt_caf_Vuna_x46_Target_x46_Native_x46_ObsRuntime_x46_obsLineLabel]
  mov qword ptr [rbp-2368], rax
  call rt_alloc32
  mov qword ptr [rbp-2376], rax
  mov rdx, rax
  mov qword ptr [rdx], 18
  mov rax, [rbp-2360]
  mov rdx, [rbp-2376]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-2368]
  mov rdx, [rbp-2376]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-2384], rdx
  call rt_alloc16
  mov qword ptr [rbp-2392], rax
  mov rdx, rax
  mov qword ptr [rdx], 2
  mov qword ptr [rbp-2400], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-2408], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-2400]
  mov rdx, [rbp-2408]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-2416], rdx
  mov rax, [rip + rt_caf_Vuna_x46_Target_x46_Native_x46_ObsRuntime_x46_obsLineBytes]
  mov qword ptr [rbp-2424], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-2432], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-2424]
  mov rdx, [rbp-2432]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-2440], rdx
  call rt_alloc32
  mov qword ptr [rbp-2448], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-2416]
  mov rdx, [rbp-2448]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-2440]
  mov rdx, [rbp-2448]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-2456], rdx
  lea rax, [rip + .Llit_72]
  mov qword ptr [rbp-2464], rax
  lea rax, [rip + .Llit_107]
  mov qword ptr [rbp-2472], rax
  mov rdi, rax
  call rt_strUnpack
  mov qword ptr [rbp-2480], rax
  mov rdi, rax
  call vuna_Base_x46_Data_x46_List_x46_concatMap_x36_s9180
  mov qword ptr [rbp-2488], rax
  mov rdi, rax
  call rt_strPack
  mov qword ptr [rbp-2496], rax
  mov rdi, [rbp-2464]
  mov rsi, rax
  call rt_str_concat
  mov qword ptr [rbp-2504], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-2512], rax
  mov rdx, rax
  mov qword ptr [rdx], 38
  mov rax, [rbp-2504]
  mov rdx, [rbp-2512]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-2520], rdx
  call rt_alloc16
  mov qword ptr [rbp-2528], rax
  mov rdx, rax
  mov qword ptr [rdx], 5
  mov qword ptr [rbp-2536], rdx
  mov rax, 0
  mov r11, 8
  mov r10, 5
  mov r8, 2
  add r10, r8
  imul r11, r10
  sub rax, r11
  mov qword ptr [rbp-2544], rax
  call rt_alloc32
  mov qword ptr [rbp-2552], rax
  mov rdx, rax
  mov qword ptr [rdx], 2
  mov rax, [rbp-2536]
  mov rdx, [rbp-2552]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-2544]
  mov rdx, [rbp-2552]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-2560], rdx
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-2568], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-2576], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-2568]
  mov rdx, [rbp-2576]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-2584], rdx
  call rt_alloc32
  mov qword ptr [rbp-2592], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-2560]
  mov rdx, [rbp-2592]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-2584]
  mov rdx, [rbp-2592]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-2600], rdx
  lea rax, [rip + .Llit_72]
  mov qword ptr [rbp-2608], rax
  lea rax, [rip + .Llit_120]
  mov qword ptr [rbp-2616], rax
  mov rdi, rax
  call rt_strUnpack
  mov qword ptr [rbp-2624], rax
  mov rdi, rax
  call vuna_Base_x46_Data_x46_List_x46_concatMap_x36_s9180
  mov qword ptr [rbp-2632], rax
  mov rdi, rax
  call rt_strPack
  mov qword ptr [rbp-2640], rax
  mov rdi, [rbp-2608]
  mov rsi, rax
  call rt_str_concat
  mov qword ptr [rbp-2648], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-2656], rax
  mov rdx, rax
  mov qword ptr [rdx], 38
  mov rax, [rbp-2648]
  mov rdx, [rbp-2656]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-2664], rdx
  call rt_alloc16
  mov qword ptr [rbp-2672], rax
  mov rdx, rax
  mov qword ptr [rdx], 4
  mov qword ptr [rbp-2680], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-2688], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-2680]
  mov rdx, [rbp-2688]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-2696], rdx
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-2704], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-2712], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-2704]
  mov rdx, [rbp-2712]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-2720], rdx
  call rt_alloc32
  mov qword ptr [rbp-2728], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-2696]
  mov rdx, [rbp-2728]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-2720]
  mov rdx, [rbp-2728]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-2736], rdx
  call rt_alloc16
  mov qword ptr [rbp-2744], rax
  mov rdx, rax
  mov qword ptr [rdx], 3
  mov qword ptr [rbp-2752], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-2760], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-2752]
  mov rdx, [rbp-2760]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-2768], rdx
  call rt_alloc16
  mov qword ptr [rbp-2776], rax
  mov rdx, rax
  mov qword ptr [rdx], 5
  mov qword ptr [rbp-2784], rdx
  mov rax, 0
  mov r11, 8
  mov r10, 5
  mov r8, 2
  add r10, r8
  imul r11, r10
  sub rax, r11
  mov qword ptr [rbp-2792], rax
  call rt_alloc32
  mov qword ptr [rbp-2800], rax
  mov rdx, rax
  mov qword ptr [rdx], 2
  mov rax, [rbp-2784]
  mov rdx, [rbp-2800]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-2792]
  mov rdx, [rbp-2800]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-2808], rdx
  call rt_alloc32
  mov qword ptr [rbp-2816], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-2768]
  mov rdx, [rbp-2816]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-2808]
  mov rdx, [rbp-2816]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-2824], rdx
  lea rax, [rip + .Llit_72]
  mov qword ptr [rbp-2832], rax
  lea rax, [rip + .Llit_110]
  mov qword ptr [rbp-2840], rax
  mov rdi, rax
  call rt_strUnpack
  mov qword ptr [rbp-2848], rax
  mov rdi, rax
  call vuna_Base_x46_Data_x46_List_x46_concatMap_x36_s9180
  mov qword ptr [rbp-2856], rax
  mov rdi, rax
  call rt_strPack
  mov qword ptr [rbp-2864], rax
  mov rdi, [rbp-2832]
  mov rsi, rax
  call rt_str_concat
  mov qword ptr [rbp-2872], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-2880], rax
  mov rdx, rax
  mov qword ptr [rdx], 38
  mov rax, [rbp-2872]
  mov rdx, [rbp-2880]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-2888], rdx
  call rt_alloc16
  mov qword ptr [rbp-2896], rax
  mov rdx, rax
  mov qword ptr [rdx], 5
  mov qword ptr [rbp-2904], rdx
  mov rax, 0
  mov r11, 8
  mov r10, 5
  mov r8, 2
  add r10, r8
  imul r11, r10
  sub rax, r11
  mov qword ptr [rbp-2912], rax
  call rt_alloc32
  mov qword ptr [rbp-2920], rax
  mov rdx, rax
  mov qword ptr [rdx], 2
  mov rax, [rbp-2904]
  mov rdx, [rbp-2920]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-2912]
  mov rdx, [rbp-2920]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-2928], rdx
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-2936], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-2944], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-2936]
  mov rdx, [rbp-2944]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-2952], rdx
  call rt_alloc32
  mov qword ptr [rbp-2960], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-2928]
  mov rdx, [rbp-2960]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-2952]
  mov rdx, [rbp-2960]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-2968], rdx
  call rt_alloc16
  mov qword ptr [rbp-2976], rax
  mov rdx, rax
  mov qword ptr [rdx], 4
  mov qword ptr [rbp-2984], rdx
  lea rax, [rip + .Llit_40]
  mov qword ptr [rbp-2992], rax
  lea rax, [rip + .Llit_51]
  mov qword ptr [rbp-3000], rax
  mov rdi, rax
  call rt_strUnpack
  mov qword ptr [rbp-3008], rax
  mov rdi, rax
  call vuna_Base_x46_Data_x46_List_x46_concatMap_x36_s9180
  mov qword ptr [rbp-3016], rax
  mov rdi, rax
  call rt_strPack
  mov qword ptr [rbp-3024], rax
  mov rdi, [rbp-2992]
  mov rsi, rax
  call rt_str_concat
  mov qword ptr [rbp-3032], rax
  call rt_alloc32
  mov qword ptr [rbp-3040], rax
  mov rdx, rax
  mov qword ptr [rdx], 18
  mov rax, [rbp-2984]
  mov rdx, [rbp-3040]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-3032]
  mov rdx, [rbp-3040]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-3048], rdx
  call rt_alloc16
  mov qword ptr [rbp-3056], rax
  mov rdx, rax
  mov qword ptr [rdx], 3
  mov qword ptr [rbp-3064], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-3072], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-3064]
  mov rdx, [rbp-3072]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-3080], rdx
  call rt_alloc16
  mov qword ptr [rbp-3088], rax
  mov rdx, rax
  mov qword ptr [rdx], 5
  mov qword ptr [rbp-3096], rdx
  mov rax, 0
  mov r11, 8
  mov r10, 5
  mov r8, 2
  add r10, r8
  imul r11, r10
  sub rax, r11
  mov qword ptr [rbp-3104], rax
  call rt_alloc32
  mov qword ptr [rbp-3112], rax
  mov rdx, rax
  mov qword ptr [rdx], 2
  mov rax, [rbp-3096]
  mov rdx, [rbp-3112]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-3104]
  mov rdx, [rbp-3112]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-3120], rdx
  call rt_alloc32
  mov qword ptr [rbp-3128], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-3080]
  mov rdx, [rbp-3128]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-3120]
  mov rdx, [rbp-3128]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-3136], rdx
  call rt_alloc16
  mov qword ptr [rbp-3144], rax
  mov rdx, rax
  mov qword ptr [rdx], 2
  mov qword ptr [rbp-3152], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-3160], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-3152]
  mov rdx, [rbp-3160]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-3168], rdx
  mov rax, [rip + rt_caf_Vuna_x46_Target_x46_Native_x46_ObsRuntime_x46_obsLineBytes]
  mov qword ptr [rbp-3176], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-3184], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-3176]
  mov rdx, [rbp-3184]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-3192], rdx
  call rt_alloc32
  mov qword ptr [rbp-3200], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-3168]
  mov rdx, [rbp-3200]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-3192]
  mov rdx, [rbp-3200]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-3208], rdx
  lea rax, [rip + .Llit_72]
  mov qword ptr [rbp-3216], rax
  lea rax, [rip + .Llit_107]
  mov qword ptr [rbp-3224], rax
  mov rdi, rax
  call rt_strUnpack
  mov qword ptr [rbp-3232], rax
  mov rdi, rax
  call vuna_Base_x46_Data_x46_List_x46_concatMap_x36_s9180
  mov qword ptr [rbp-3240], rax
  mov rdi, rax
  call rt_strPack
  mov qword ptr [rbp-3248], rax
  mov rdi, [rbp-3216]
  mov rsi, rax
  call rt_str_concat
  mov qword ptr [rbp-3256], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-3264], rax
  mov rdx, rax
  mov qword ptr [rdx], 38
  mov rax, [rbp-3256]
  mov rdx, [rbp-3264]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-3272], rdx
  call rt_alloc16
  mov qword ptr [rbp-3280], rax
  mov rdx, rax
  mov qword ptr [rdx], 5
  mov qword ptr [rbp-3288], rdx
  mov rax, 0
  mov r11, 8
  mov r10, 5
  mov r8, 2
  add r10, r8
  imul r11, r10
  sub rax, r11
  mov qword ptr [rbp-3296], rax
  call rt_alloc32
  mov qword ptr [rbp-3304], rax
  mov rdx, rax
  mov qword ptr [rdx], 2
  mov rax, [rbp-3288]
  mov rdx, [rbp-3304]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-3296]
  mov rdx, [rbp-3304]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-3312], rdx
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-3320], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-3328], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-3320]
  mov rdx, [rbp-3328]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-3336], rdx
  call rt_alloc32
  mov qword ptr [rbp-3344], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-3312]
  mov rdx, [rbp-3344]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-3336]
  mov rdx, [rbp-3344]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-3352], rdx
  call rt_alloc16
  mov qword ptr [rbp-3360], rax
  mov rdx, rax
  mov qword ptr [rdx], 4
  mov qword ptr [rbp-3368], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-3376], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-3368]
  mov rdx, [rbp-3376]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-3384], rdx
  mov rax, [rip + rt_caf_Vuna_x46_Target_x46_Native_x46_ObsRuntime_x46_obsPidLabel]
  mov qword ptr [rbp-3392], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-3400], rax
  mov rdx, rax
  mov qword ptr [rdx], 5
  mov rax, [rbp-3392]
  mov rdx, [rbp-3400]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-3408], rdx
  call rt_alloc32
  mov qword ptr [rbp-3416], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-3384]
  mov rdx, [rbp-3416]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-3408]
  mov rdx, [rbp-3416]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-3424], rdx
  call rt_alloc16
  mov qword ptr [rbp-3432], rax
  mov rdx, rax
  mov qword ptr [rdx], 3
  mov qword ptr [rbp-3440], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-3448], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-3440]
  mov rdx, [rbp-3448]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-3456], rdx
  call rt_alloc16
  mov qword ptr [rbp-3464], rax
  mov rdx, rax
  mov qword ptr [rdx], 5
  mov qword ptr [rbp-3472], rdx
  mov rax, 0
  mov r11, 8
  mov r10, 5
  mov r8, 2
  add r10, r8
  imul r11, r10
  sub rax, r11
  mov qword ptr [rbp-3480], rax
  call rt_alloc32
  mov qword ptr [rbp-3488], rax
  mov rdx, rax
  mov qword ptr [rdx], 2
  mov rax, [rbp-3472]
  mov rdx, [rbp-3488]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-3480]
  mov rdx, [rbp-3488]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-3496], rdx
  call rt_alloc32
  mov qword ptr [rbp-3504], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-3456]
  mov rdx, [rbp-3504]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-3496]
  mov rdx, [rbp-3504]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-3512], rdx
  lea rax, [rip + .Llit_72]
  mov qword ptr [rbp-3520], rax
  lea rax, [rip + .Llit_110]
  mov qword ptr [rbp-3528], rax
  mov rdi, rax
  call rt_strUnpack
  mov qword ptr [rbp-3536], rax
  mov rdi, rax
  call vuna_Base_x46_Data_x46_List_x46_concatMap_x36_s9180
  mov qword ptr [rbp-3544], rax
  mov rdi, rax
  call rt_strPack
  mov qword ptr [rbp-3552], rax
  mov rdi, [rbp-3520]
  mov rsi, rax
  call rt_str_concat
  mov qword ptr [rbp-3560], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-3568], rax
  mov rdx, rax
  mov qword ptr [rdx], 38
  mov rax, [rbp-3560]
  mov rdx, [rbp-3568]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-3576], rdx
  call rt_alloc16
  mov qword ptr [rbp-3584], rax
  mov rdx, rax
  mov qword ptr [rdx], 5
  mov qword ptr [rbp-3592], rdx
  mov rax, 0
  mov r11, 8
  mov r10, 5
  mov r8, 2
  add r10, r8
  imul r11, r10
  sub rax, r11
  mov qword ptr [rbp-3600], rax
  call rt_alloc32
  mov qword ptr [rbp-3608], rax
  mov rdx, rax
  mov qword ptr [rdx], 2
  mov rax, [rbp-3592]
  mov rdx, [rbp-3608]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-3600]
  mov rdx, [rbp-3608]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-3616], rdx
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-3624], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-3632], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-3624]
  mov rdx, [rbp-3632]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-3640], rdx
  call rt_alloc32
  mov qword ptr [rbp-3648], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-3616]
  mov rdx, [rbp-3648]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-3640]
  mov rdx, [rbp-3648]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-3656], rdx
  call rt_alloc16
  mov qword ptr [rbp-3664], rax
  mov rdx, rax
  mov qword ptr [rdx], 4
  mov qword ptr [rbp-3672], rdx
  lea rax, [rip + .Llit_40]
  mov qword ptr [rbp-3680], rax
  lea rax, [rip + .Llit_45]
  mov qword ptr [rbp-3688], rax
  mov rdi, rax
  call rt_strUnpack
  mov qword ptr [rbp-3696], rax
  mov rdi, rax
  call vuna_Base_x46_Data_x46_List_x46_concatMap_x36_s9180
  mov qword ptr [rbp-3704], rax
  mov rdi, rax
  call rt_strPack
  mov qword ptr [rbp-3712], rax
  mov rdi, [rbp-3680]
  mov rsi, rax
  call rt_str_concat
  mov qword ptr [rbp-3720], rax
  call rt_alloc32
  mov qword ptr [rbp-3728], rax
  mov rdx, rax
  mov qword ptr [rdx], 18
  mov rax, [rbp-3672]
  mov rdx, [rbp-3728]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-3720]
  mov rdx, [rbp-3728]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-3736], rdx
  call rt_alloc16
  mov qword ptr [rbp-3744], rax
  mov rdx, rax
  mov qword ptr [rdx], 3
  mov qword ptr [rbp-3752], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-3760], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-3752]
  mov rdx, [rbp-3760]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-3768], rdx
  call rt_alloc16
  mov qword ptr [rbp-3776], rax
  mov rdx, rax
  mov qword ptr [rdx], 5
  mov qword ptr [rbp-3784], rdx
  mov rax, 0
  mov r11, 8
  mov r10, 5
  mov r8, 2
  add r10, r8
  imul r11, r10
  sub rax, r11
  mov qword ptr [rbp-3792], rax
  call rt_alloc32
  mov qword ptr [rbp-3800], rax
  mov rdx, rax
  mov qword ptr [rdx], 2
  mov rax, [rbp-3784]
  mov rdx, [rbp-3800]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-3792]
  mov rdx, [rbp-3800]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-3808], rdx
  call rt_alloc32
  mov qword ptr [rbp-3816], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-3768]
  mov rdx, [rbp-3816]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-3808]
  mov rdx, [rbp-3816]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-3824], rdx
  call rt_alloc16
  mov qword ptr [rbp-3832], rax
  mov rdx, rax
  mov qword ptr [rdx], 2
  mov qword ptr [rbp-3840], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-3848], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-3840]
  mov rdx, [rbp-3848]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-3856], rdx
  mov rax, [rip + rt_caf_Vuna_x46_Target_x46_Native_x46_ObsRuntime_x46_obsLineBytes]
  mov qword ptr [rbp-3864], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-3872], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-3864]
  mov rdx, [rbp-3872]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-3880], rdx
  call rt_alloc32
  mov qword ptr [rbp-3888], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-3856]
  mov rdx, [rbp-3888]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-3880]
  mov rdx, [rbp-3888]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-3896], rdx
  lea rax, [rip + .Llit_72]
  mov qword ptr [rbp-3904], rax
  lea rax, [rip + .Llit_107]
  mov qword ptr [rbp-3912], rax
  mov rdi, rax
  call rt_strUnpack
  mov qword ptr [rbp-3920], rax
  mov rdi, rax
  call vuna_Base_x46_Data_x46_List_x46_concatMap_x36_s9180
  mov qword ptr [rbp-3928], rax
  mov rdi, rax
  call rt_strPack
  mov qword ptr [rbp-3936], rax
  mov rdi, [rbp-3904]
  mov rsi, rax
  call rt_str_concat
  mov qword ptr [rbp-3944], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-3952], rax
  mov rdx, rax
  mov qword ptr [rdx], 38
  mov rax, [rbp-3944]
  mov rdx, [rbp-3952]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-3960], rdx
  call rt_alloc16
  mov qword ptr [rbp-3968], rax
  mov rdx, rax
  mov qword ptr [rdx], 5
  mov qword ptr [rbp-3976], rdx
  mov rax, 0
  mov r11, 8
  mov r10, 5
  mov r8, 2
  add r10, r8
  imul r11, r10
  sub rax, r11
  mov qword ptr [rbp-3984], rax
  call rt_alloc32
  mov qword ptr [rbp-3992], rax
  mov rdx, rax
  mov qword ptr [rdx], 2
  mov rax, [rbp-3976]
  mov rdx, [rbp-3992]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-3984]
  mov rdx, [rbp-3992]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-4000], rdx
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-4008], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-4016], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-4008]
  mov rdx, [rbp-4016]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-4024], rdx
  call rt_alloc32
  mov qword ptr [rbp-4032], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-4000]
  mov rdx, [rbp-4032]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-4024]
  mov rdx, [rbp-4032]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-4040], rdx
  call rt_alloc16
  mov qword ptr [rbp-4048], rax
  mov rdx, rax
  mov qword ptr [rdx], 4
  mov qword ptr [rbp-4056], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-4064], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-4056]
  mov rdx, [rbp-4064]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-4072], rdx
  call rt_alloc16
  mov qword ptr [rbp-4080], rax
  mov rdx, rax
  mov qword ptr [rdx], 5
  mov qword ptr [rbp-4088], rdx
  mov rax, 0
  mov r11, 8
  mov r10, 4
  mov r8, 2
  add r10, r8
  imul r11, r10
  sub rax, r11
  mov qword ptr [rbp-4096], rax
  call rt_alloc32
  mov qword ptr [rbp-4104], rax
  mov rdx, rax
  mov qword ptr [rdx], 2
  mov rax, [rbp-4088]
  mov rdx, [rbp-4104]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-4096]
  mov rdx, [rbp-4104]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-4112], rdx
  call rt_alloc32
  mov qword ptr [rbp-4120], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-4072]
  mov rdx, [rbp-4120]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-4112]
  mov rdx, [rbp-4120]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-4128], rdx
  call rt_alloc16
  mov qword ptr [rbp-4136], rax
  mov rdx, rax
  mov qword ptr [rdx], 3
  mov qword ptr [rbp-4144], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-4152], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-4144]
  mov rdx, [rbp-4152]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-4160], rdx
  call rt_alloc16
  mov qword ptr [rbp-4168], rax
  mov rdx, rax
  mov qword ptr [rdx], 5
  mov qword ptr [rbp-4176], rdx
  mov rax, 0
  mov r11, 8
  mov r10, 5
  mov r8, 2
  add r10, r8
  imul r11, r10
  sub rax, r11
  mov qword ptr [rbp-4184], rax
  call rt_alloc32
  mov qword ptr [rbp-4192], rax
  mov rdx, rax
  mov qword ptr [rdx], 2
  mov rax, [rbp-4176]
  mov rdx, [rbp-4192]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-4184]
  mov rdx, [rbp-4192]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-4200], rdx
  call rt_alloc32
  mov qword ptr [rbp-4208], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-4160]
  mov rdx, [rbp-4208]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-4200]
  mov rdx, [rbp-4208]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-4216], rdx
  lea rax, [rip + .Llit_72]
  mov qword ptr [rbp-4224], rax
  lea rax, [rip + .Llit_110]
  mov qword ptr [rbp-4232], rax
  mov rdi, rax
  call rt_strUnpack
  mov qword ptr [rbp-4240], rax
  mov rdi, rax
  call vuna_Base_x46_Data_x46_List_x46_concatMap_x36_s9180
  mov qword ptr [rbp-4248], rax
  mov rdi, rax
  call rt_strPack
  mov qword ptr [rbp-4256], rax
  mov rdi, [rbp-4224]
  mov rsi, rax
  call rt_str_concat
  mov qword ptr [rbp-4264], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-4272], rax
  mov rdx, rax
  mov qword ptr [rdx], 38
  mov rax, [rbp-4264]
  mov rdx, [rbp-4272]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-4280], rdx
  call rt_alloc16
  mov qword ptr [rbp-4288], rax
  mov rdx, rax
  mov qword ptr [rdx], 5
  mov qword ptr [rbp-4296], rdx
  mov rax, 0
  mov r11, 8
  mov r10, 5
  mov r8, 2
  add r10, r8
  imul r11, r10
  sub rax, r11
  mov qword ptr [rbp-4304], rax
  call rt_alloc32
  mov qword ptr [rbp-4312], rax
  mov rdx, rax
  mov qword ptr [rdx], 2
  mov rax, [rbp-4296]
  mov rdx, [rbp-4312]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-4304]
  mov rdx, [rbp-4312]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-4320], rdx
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-4328], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-4336], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-4328]
  mov rdx, [rbp-4336]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-4344], rdx
  call rt_alloc32
  mov qword ptr [rbp-4352], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-4320]
  mov rdx, [rbp-4352]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-4344]
  mov rdx, [rbp-4352]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-4360], rdx
  call rt_alloc16
  mov qword ptr [rbp-4368], rax
  mov rdx, rax
  mov qword ptr [rdx], 4
  mov qword ptr [rbp-4376], rdx
  lea rax, [rip + .Llit_40]
  mov qword ptr [rbp-4384], rax
  lea rax, [rip + .Llit_66]
  mov qword ptr [rbp-4392], rax
  mov rdi, rax
  call rt_strUnpack
  mov qword ptr [rbp-4400], rax
  mov rdi, rax
  call vuna_Base_x46_Data_x46_List_x46_concatMap_x36_s9180
  mov qword ptr [rbp-4408], rax
  mov rdi, rax
  call rt_strPack
  mov qword ptr [rbp-4416], rax
  mov rdi, [rbp-4384]
  mov rsi, rax
  call rt_str_concat
  mov qword ptr [rbp-4424], rax
  call rt_alloc32
  mov qword ptr [rbp-4432], rax
  mov rdx, rax
  mov qword ptr [rdx], 18
  mov rax, [rbp-4376]
  mov rdx, [rbp-4432]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-4424]
  mov rdx, [rbp-4432]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-4440], rdx
  call rt_alloc16
  mov qword ptr [rbp-4448], rax
  mov rdx, rax
  mov qword ptr [rdx], 3
  mov qword ptr [rbp-4456], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-4464], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-4456]
  mov rdx, [rbp-4464]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-4472], rdx
  call rt_alloc16
  mov qword ptr [rbp-4480], rax
  mov rdx, rax
  mov qword ptr [rdx], 5
  mov qword ptr [rbp-4488], rdx
  mov rax, 0
  mov r11, 8
  mov r10, 5
  mov r8, 2
  add r10, r8
  imul r11, r10
  sub rax, r11
  mov qword ptr [rbp-4496], rax
  call rt_alloc32
  mov qword ptr [rbp-4504], rax
  mov rdx, rax
  mov qword ptr [rdx], 2
  mov rax, [rbp-4488]
  mov rdx, [rbp-4504]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-4496]
  mov rdx, [rbp-4504]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-4512], rdx
  call rt_alloc32
  mov qword ptr [rbp-4520], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-4472]
  mov rdx, [rbp-4520]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-4512]
  mov rdx, [rbp-4520]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-4528], rdx
  call rt_alloc16
  mov qword ptr [rbp-4536], rax
  mov rdx, rax
  mov qword ptr [rdx], 2
  mov qword ptr [rbp-4544], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-4552], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-4544]
  mov rdx, [rbp-4552]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-4560], rdx
  mov rax, [rip + rt_caf_Vuna_x46_Target_x46_Native_x46_ObsRuntime_x46_obsLineBytes]
  mov qword ptr [rbp-4568], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-4576], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-4568]
  mov rdx, [rbp-4576]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-4584], rdx
  call rt_alloc32
  mov qword ptr [rbp-4592], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-4560]
  mov rdx, [rbp-4592]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-4584]
  mov rdx, [rbp-4592]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-4600], rdx
  lea rax, [rip + .Llit_72]
  mov qword ptr [rbp-4608], rax
  lea rax, [rip + .Llit_107]
  mov qword ptr [rbp-4616], rax
  mov rdi, rax
  call rt_strUnpack
  mov qword ptr [rbp-4624], rax
  mov rdi, rax
  call vuna_Base_x46_Data_x46_List_x46_concatMap_x36_s9180
  mov qword ptr [rbp-4632], rax
  mov rdi, rax
  call rt_strPack
  mov qword ptr [rbp-4640], rax
  mov rdi, [rbp-4608]
  mov rsi, rax
  call rt_str_concat
  mov qword ptr [rbp-4648], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-4656], rax
  mov rdx, rax
  mov qword ptr [rdx], 38
  mov rax, [rbp-4648]
  mov rdx, [rbp-4656]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-4664], rdx
  call rt_alloc16
  mov qword ptr [rbp-4672], rax
  mov rdx, rax
  mov qword ptr [rdx], 5
  mov qword ptr [rbp-4680], rdx
  mov rax, 0
  mov r11, 8
  mov r10, 5
  mov r8, 2
  add r10, r8
  imul r11, r10
  sub rax, r11
  mov qword ptr [rbp-4688], rax
  call rt_alloc32
  mov qword ptr [rbp-4696], rax
  mov rdx, rax
  mov qword ptr [rdx], 2
  mov rax, [rbp-4680]
  mov rdx, [rbp-4696]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-4688]
  mov rdx, [rbp-4696]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-4704], rdx
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-4712], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-4720], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-4712]
  mov rdx, [rbp-4720]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-4728], rdx
  call rt_alloc32
  mov qword ptr [rbp-4736], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-4704]
  mov rdx, [rbp-4736]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-4728]
  mov rdx, [rbp-4736]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-4744], rdx
  call rt_alloc16
  mov qword ptr [rbp-4752], rax
  mov rdx, rax
  mov qword ptr [rdx], 4
  mov qword ptr [rbp-4760], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-4768], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-4760]
  mov rdx, [rbp-4768]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-4776], rdx
  call rt_alloc16
  mov qword ptr [rbp-4784], rax
  mov rdx, rax
  mov qword ptr [rdx], 5
  mov qword ptr [rbp-4792], rdx
  mov rax, 0
  mov r11, 8
  mov r10, 3
  mov r8, 2
  add r10, r8
  imul r11, r10
  sub rax, r11
  mov qword ptr [rbp-4800], rax
  call rt_alloc32
  mov qword ptr [rbp-4808], rax
  mov rdx, rax
  mov qword ptr [rdx], 2
  mov rax, [rbp-4792]
  mov rdx, [rbp-4808]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-4800]
  mov rdx, [rbp-4808]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-4816], rdx
  call rt_alloc32
  mov qword ptr [rbp-4824], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-4776]
  mov rdx, [rbp-4824]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-4816]
  mov rdx, [rbp-4824]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-4832], rdx
  call rt_alloc16
  mov qword ptr [rbp-4840], rax
  mov rdx, rax
  mov qword ptr [rdx], 3
  mov qword ptr [rbp-4848], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-4856], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-4848]
  mov rdx, [rbp-4856]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-4864], rdx
  call rt_alloc16
  mov qword ptr [rbp-4872], rax
  mov rdx, rax
  mov qword ptr [rdx], 5
  mov qword ptr [rbp-4880], rdx
  mov rax, 0
  mov r11, 8
  mov r10, 5
  mov r8, 2
  add r10, r8
  imul r11, r10
  sub rax, r11
  mov qword ptr [rbp-4888], rax
  call rt_alloc32
  mov qword ptr [rbp-4896], rax
  mov rdx, rax
  mov qword ptr [rdx], 2
  mov rax, [rbp-4880]
  mov rdx, [rbp-4896]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-4888]
  mov rdx, [rbp-4896]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-4904], rdx
  call rt_alloc32
  mov qword ptr [rbp-4912], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-4864]
  mov rdx, [rbp-4912]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-4904]
  mov rdx, [rbp-4912]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-4920], rdx
  lea rax, [rip + .Llit_72]
  mov qword ptr [rbp-4928], rax
  lea rax, [rip + .Llit_136]
  mov qword ptr [rbp-4936], rax
  mov rdi, rax
  call rt_strUnpack
  mov qword ptr [rbp-4944], rax
  mov rdi, rax
  call vuna_Base_x46_Data_x46_List_x46_concatMap_x36_s9180
  mov qword ptr [rbp-4952], rax
  mov rdi, rax
  call rt_strPack
  mov qword ptr [rbp-4960], rax
  mov rdi, [rbp-4928]
  mov rsi, rax
  call rt_str_concat
  mov qword ptr [rbp-4968], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-4976], rax
  mov rdx, rax
  mov qword ptr [rdx], 38
  mov rax, [rbp-4968]
  mov rdx, [rbp-4976]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-4984], rdx
  call rt_alloc16
  mov qword ptr [rbp-4992], rax
  mov rdx, rax
  mov qword ptr [rdx], 5
  mov qword ptr [rbp-5000], rdx
  mov rax, 0
  mov r11, 8
  mov r10, 5
  mov r8, 2
  add r10, r8
  imul r11, r10
  sub rax, r11
  mov qword ptr [rbp-5008], rax
  call rt_alloc32
  mov qword ptr [rbp-5016], rax
  mov rdx, rax
  mov qword ptr [rdx], 2
  mov rax, [rbp-5000]
  mov rdx, [rbp-5016]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-5008]
  mov rdx, [rbp-5016]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-5024], rdx
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-5032], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-5040], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-5032]
  mov rdx, [rbp-5040]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-5048], rdx
  call rt_alloc32
  mov qword ptr [rbp-5056], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-5024]
  mov rdx, [rbp-5056]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-5048]
  mov rdx, [rbp-5056]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-5064], rdx
  call rt_alloc16
  mov qword ptr [rbp-5072], rax
  mov rdx, rax
  mov qword ptr [rdx], 4
  mov qword ptr [rbp-5080], rdx
  lea rax, [rip + .Llit_40]
  mov qword ptr [rbp-5088], rax
  lea rax, [rip + .Llit_67]
  mov qword ptr [rbp-5096], rax
  mov rdi, rax
  call rt_strUnpack
  mov qword ptr [rbp-5104], rax
  mov rdi, rax
  call vuna_Base_x46_Data_x46_List_x46_concatMap_x36_s9180
  mov qword ptr [rbp-5112], rax
  mov rdi, rax
  call rt_strPack
  mov qword ptr [rbp-5120], rax
  mov rdi, [rbp-5088]
  mov rsi, rax
  call rt_str_concat
  mov qword ptr [rbp-5128], rax
  call rt_alloc32
  mov qword ptr [rbp-5136], rax
  mov rdx, rax
  mov qword ptr [rdx], 18
  mov rax, [rbp-5080]
  mov rdx, [rbp-5136]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-5128]
  mov rdx, [rbp-5136]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-5144], rdx
  call rt_alloc16
  mov qword ptr [rbp-5152], rax
  mov rdx, rax
  mov qword ptr [rdx], 3
  mov qword ptr [rbp-5160], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-5168], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-5160]
  mov rdx, [rbp-5168]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-5176], rdx
  call rt_alloc16
  mov qword ptr [rbp-5184], rax
  mov rdx, rax
  mov qword ptr [rdx], 5
  mov qword ptr [rbp-5192], rdx
  mov rax, 0
  mov r11, 8
  mov r10, 5
  mov r8, 2
  add r10, r8
  imul r11, r10
  sub rax, r11
  mov qword ptr [rbp-5200], rax
  call rt_alloc32
  mov qword ptr [rbp-5208], rax
  mov rdx, rax
  mov qword ptr [rdx], 2
  mov rax, [rbp-5192]
  mov rdx, [rbp-5208]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-5200]
  mov rdx, [rbp-5208]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-5216], rdx
  call rt_alloc32
  mov qword ptr [rbp-5224], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-5176]
  mov rdx, [rbp-5224]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-5216]
  mov rdx, [rbp-5224]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-5232], rdx
  call rt_alloc16
  mov qword ptr [rbp-5240], rax
  mov rdx, rax
  mov qword ptr [rdx], 2
  mov qword ptr [rbp-5248], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-5256], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-5248]
  mov rdx, [rbp-5256]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-5264], rdx
  mov rax, [rip + rt_caf_Vuna_x46_Target_x46_Native_x46_ObsRuntime_x46_obsLineBytes]
  mov qword ptr [rbp-5272], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-5280], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-5272]
  mov rdx, [rbp-5280]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-5288], rdx
  call rt_alloc32
  mov qword ptr [rbp-5296], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-5264]
  mov rdx, [rbp-5296]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-5288]
  mov rdx, [rbp-5296]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-5304], rdx
  lea rax, [rip + .Llit_72]
  mov qword ptr [rbp-5312], rax
  lea rax, [rip + .Llit_107]
  mov qword ptr [rbp-5320], rax
  mov rdi, rax
  call rt_strUnpack
  mov qword ptr [rbp-5328], rax
  mov rdi, rax
  call vuna_Base_x46_Data_x46_List_x46_concatMap_x36_s9180
  mov qword ptr [rbp-5336], rax
  mov rdi, rax
  call rt_strPack
  mov qword ptr [rbp-5344], rax
  mov rdi, [rbp-5312]
  mov rsi, rax
  call rt_str_concat
  mov qword ptr [rbp-5352], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-5360], rax
  mov rdx, rax
  mov qword ptr [rdx], 38
  mov rax, [rbp-5352]
  mov rdx, [rbp-5360]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-5368], rdx
  call rt_alloc16
  mov qword ptr [rbp-5376], rax
  mov rdx, rax
  mov qword ptr [rdx], 5
  mov qword ptr [rbp-5384], rdx
  mov rax, 0
  mov r11, 8
  mov r10, 5
  mov r8, 2
  add r10, r8
  imul r11, r10
  sub rax, r11
  mov qword ptr [rbp-5392], rax
  call rt_alloc32
  mov qword ptr [rbp-5400], rax
  mov rdx, rax
  mov qword ptr [rdx], 2
  mov rax, [rbp-5384]
  mov rdx, [rbp-5400]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-5392]
  mov rdx, [rbp-5400]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-5408], rdx
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-5416], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-5424], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-5416]
  mov rdx, [rbp-5424]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-5432], rdx
  call rt_alloc32
  mov qword ptr [rbp-5440], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-5408]
  mov rdx, [rbp-5440]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-5432]
  mov rdx, [rbp-5440]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-5448], rdx
  call rt_alloc16
  mov qword ptr [rbp-5456], rax
  mov rdx, rax
  mov qword ptr [rdx], 4
  mov qword ptr [rbp-5464], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-5472], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-5464]
  mov rdx, [rbp-5472]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-5480], rdx
  call rt_alloc16
  mov qword ptr [rbp-5488], rax
  mov rdx, rax
  mov qword ptr [rdx], 5
  mov qword ptr [rbp-5496], rdx
  mov rax, 0
  mov r11, 8
  mov r10, 4
  mov r8, 2
  add r10, r8
  imul r11, r10
  sub rax, r11
  mov qword ptr [rbp-5504], rax
  call rt_alloc32
  mov qword ptr [rbp-5512], rax
  mov rdx, rax
  mov qword ptr [rdx], 2
  mov rax, [rbp-5496]
  mov rdx, [rbp-5512]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-5504]
  mov rdx, [rbp-5512]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-5520], rdx
  call rt_alloc32
  mov qword ptr [rbp-5528], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-5480]
  mov rdx, [rbp-5528]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-5520]
  mov rdx, [rbp-5528]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-5536], rdx
  call rt_alloc16
  mov qword ptr [rbp-5544], rax
  mov rdx, rax
  mov qword ptr [rdx], 3
  mov qword ptr [rbp-5552], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-5560], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-5552]
  mov rdx, [rbp-5560]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-5568], rdx
  call rt_alloc16
  mov qword ptr [rbp-5576], rax
  mov rdx, rax
  mov qword ptr [rdx], 5
  mov qword ptr [rbp-5584], rdx
  mov rax, 0
  mov r11, 8
  mov r10, 5
  mov r8, 2
  add r10, r8
  imul r11, r10
  sub rax, r11
  mov qword ptr [rbp-5592], rax
  call rt_alloc32
  mov qword ptr [rbp-5600], rax
  mov rdx, rax
  mov qword ptr [rdx], 2
  mov rax, [rbp-5584]
  mov rdx, [rbp-5600]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-5592]
  mov rdx, [rbp-5600]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-5608], rdx
  call rt_alloc32
  mov qword ptr [rbp-5616], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-5568]
  mov rdx, [rbp-5616]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-5608]
  mov rdx, [rbp-5616]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-5624], rdx
  lea rax, [rip + .Llit_72]
  mov qword ptr [rbp-5632], rax
  lea rax, [rip + .Llit_110]
  mov qword ptr [rbp-5640], rax
  mov rdi, rax
  call rt_strUnpack
  mov qword ptr [rbp-5648], rax
  mov rdi, rax
  call vuna_Base_x46_Data_x46_List_x46_concatMap_x36_s9180
  mov qword ptr [rbp-5656], rax
  mov rdi, rax
  call rt_strPack
  mov qword ptr [rbp-5664], rax
  mov rdi, [rbp-5632]
  mov rsi, rax
  call rt_str_concat
  mov qword ptr [rbp-5672], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-5680], rax
  mov rdx, rax
  mov qword ptr [rdx], 38
  mov rax, [rbp-5672]
  mov rdx, [rbp-5680]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-5688], rdx
  call rt_alloc16
  mov qword ptr [rbp-5696], rax
  mov rdx, rax
  mov qword ptr [rdx], 5
  mov qword ptr [rbp-5704], rdx
  mov rax, 0
  mov r11, 8
  mov r10, 5
  mov r8, 2
  add r10, r8
  imul r11, r10
  sub rax, r11
  mov qword ptr [rbp-5712], rax
  call rt_alloc32
  mov qword ptr [rbp-5720], rax
  mov rdx, rax
  mov qword ptr [rdx], 2
  mov rax, [rbp-5704]
  mov rdx, [rbp-5720]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-5712]
  mov rdx, [rbp-5720]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-5728], rdx
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-5736], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-5744], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-5736]
  mov rdx, [rbp-5744]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-5752], rdx
  call rt_alloc32
  mov qword ptr [rbp-5760], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-5728]
  mov rdx, [rbp-5760]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-5752]
  mov rdx, [rbp-5760]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-5768], rdx
  call rt_alloc16
  mov qword ptr [rbp-5776], rax
  mov rdx, rax
  mov qword ptr [rdx], 4
  mov qword ptr [rbp-5784], rdx
  lea rax, [rip + .Llit_40]
  mov qword ptr [rbp-5792], rax
  lea rax, [rip + .Llit_68]
  mov qword ptr [rbp-5800], rax
  mov rdi, rax
  call rt_strUnpack
  mov qword ptr [rbp-5808], rax
  mov rdi, rax
  call vuna_Base_x46_Data_x46_List_x46_concatMap_x36_s9180
  mov qword ptr [rbp-5816], rax
  mov rdi, rax
  call rt_strPack
  mov qword ptr [rbp-5824], rax
  mov rdi, [rbp-5792]
  mov rsi, rax
  call rt_str_concat
  mov qword ptr [rbp-5832], rax
  call rt_alloc32
  mov qword ptr [rbp-5840], rax
  mov rdx, rax
  mov qword ptr [rdx], 18
  mov rax, [rbp-5784]
  mov rdx, [rbp-5840]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-5832]
  mov rdx, [rbp-5840]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-5848], rdx
  call rt_alloc16
  mov qword ptr [rbp-5856], rax
  mov rdx, rax
  mov qword ptr [rdx], 3
  mov qword ptr [rbp-5864], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-5872], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-5864]
  mov rdx, [rbp-5872]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-5880], rdx
  call rt_alloc16
  mov qword ptr [rbp-5888], rax
  mov rdx, rax
  mov qword ptr [rdx], 5
  mov qword ptr [rbp-5896], rdx
  mov rax, 0
  mov r11, 8
  mov r10, 5
  mov r8, 2
  add r10, r8
  imul r11, r10
  sub rax, r11
  mov qword ptr [rbp-5904], rax
  call rt_alloc32
  mov qword ptr [rbp-5912], rax
  mov rdx, rax
  mov qword ptr [rdx], 2
  mov rax, [rbp-5896]
  mov rdx, [rbp-5912]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-5904]
  mov rdx, [rbp-5912]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-5920], rdx
  call rt_alloc32
  mov qword ptr [rbp-5928], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-5880]
  mov rdx, [rbp-5928]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-5920]
  mov rdx, [rbp-5928]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-5936], rdx
  call rt_alloc16
  mov qword ptr [rbp-5944], rax
  mov rdx, rax
  mov qword ptr [rdx], 2
  mov qword ptr [rbp-5952], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-5960], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-5952]
  mov rdx, [rbp-5960]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-5968], rdx
  mov rax, [rip + rt_caf_Vuna_x46_Target_x46_Native_x46_ObsRuntime_x46_obsLineBytes]
  mov qword ptr [rbp-5976], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-5984], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-5976]
  mov rdx, [rbp-5984]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-5992], rdx
  call rt_alloc32
  mov qword ptr [rbp-6000], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-5968]
  mov rdx, [rbp-6000]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-5992]
  mov rdx, [rbp-6000]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-6008], rdx
  lea rax, [rip + .Llit_72]
  mov qword ptr [rbp-6016], rax
  lea rax, [rip + .Llit_107]
  mov qword ptr [rbp-6024], rax
  mov rdi, rax
  call rt_strUnpack
  mov qword ptr [rbp-6032], rax
  mov rdi, rax
  call vuna_Base_x46_Data_x46_List_x46_concatMap_x36_s9180
  mov qword ptr [rbp-6040], rax
  mov rdi, rax
  call rt_strPack
  mov qword ptr [rbp-6048], rax
  mov rdi, [rbp-6016]
  mov rsi, rax
  call rt_str_concat
  mov qword ptr [rbp-6056], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-6064], rax
  mov rdx, rax
  mov qword ptr [rdx], 38
  mov rax, [rbp-6056]
  mov rdx, [rbp-6064]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-6072], rdx
  call rt_alloc16
  mov qword ptr [rbp-6080], rax
  mov rdx, rax
  mov qword ptr [rdx], 4
  mov qword ptr [rbp-6088], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-6096], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-6088]
  mov rdx, [rbp-6096]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-6104], rdx
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-6112], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-6120], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-6112]
  mov rdx, [rbp-6120]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-6128], rdx
  call rt_alloc32
  mov qword ptr [rbp-6136], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-6104]
  mov rdx, [rbp-6136]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-6128]
  mov rdx, [rbp-6136]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-6144], rdx
  lea rax, [rip + .Llit_72]
  mov qword ptr [rbp-6152], rax
  lea rax, [rip + .Llit_71]
  mov qword ptr [rbp-6160], rax
  mov rdi, rax
  call rt_strUnpack
  mov qword ptr [rbp-6168], rax
  mov rdi, rax
  call vuna_Base_x46_Data_x46_List_x46_concatMap_x36_s9180
  mov qword ptr [rbp-6176], rax
  mov rdi, rax
  call rt_strPack
  mov qword ptr [rbp-6184], rax
  mov rdi, [rbp-6152]
  mov rsi, rax
  call rt_str_concat
  mov qword ptr [rbp-6192], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-6200], rax
  mov rdx, rax
  mov qword ptr [rdx], 38
  mov rax, [rbp-6192]
  mov rdx, [rbp-6200]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-6208], rdx
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-6216], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-6224], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-6216]
  mov rdx, [rbp-6224]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-6232], rdx
  call rt_alloc16
  mov qword ptr [rbp-6240], rax
  mov rdx, rax
  mov qword ptr [rdx], 5
  mov qword ptr [rbp-6248], rdx
  mov rax, 0
  mov r11, 8
  mov r10, 0
  mov r8, 2
  add r10, r8
  imul r11, r10
  sub rax, r11
  mov qword ptr [rbp-6256], rax
  call rt_alloc32
  mov qword ptr [rbp-6264], rax
  mov rdx, rax
  mov qword ptr [rdx], 2
  mov rax, [rbp-6248]
  mov rdx, [rbp-6264]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-6256]
  mov rdx, [rbp-6264]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-6272], rdx
  call rt_alloc32
  mov qword ptr [rbp-6280], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-6232]
  mov rdx, [rbp-6280]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-6272]
  mov rdx, [rbp-6280]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-6288], rdx
  lea rax, [rip + .Llit_83]
  mov qword ptr [rbp-6296], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-6304], rax
  mov rax, 1
  mov qword ptr [rbp-6312], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-6320], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-6312]
  mov rdx, [rbp-6320]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-6328], rdx
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-6336], rax
  mov rdx, rax
  mov qword ptr [rdx], 22
  mov rax, [rbp-6296]
  mov rdx, [rbp-6336]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-6304]
  mov rdx, [rbp-6336]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-6328]
  mov rdx, [rbp-6336]
  mov qword ptr [rdx+24], rax
  mov qword ptr [rbp-6344], rdx
  call rt_alloc16
  mov qword ptr [rbp-6352], rax
  mov rdx, rax
  mov qword ptr [rdx], 5
  mov qword ptr [rbp-6360], rdx
  mov rax, 0
  mov r11, 8
  mov r10, 0
  mov r8, 2
  add r10, r8
  imul r11, r10
  sub rax, r11
  mov qword ptr [rbp-6368], rax
  call rt_alloc32
  mov qword ptr [rbp-6376], rax
  mov rdx, rax
  mov qword ptr [rdx], 2
  mov rax, [rbp-6360]
  mov rdx, [rbp-6376]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-6368]
  mov rdx, [rbp-6376]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-6384], rdx
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-6392], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-6400], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-6392]
  mov rdx, [rbp-6400]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-6408], rdx
  call rt_alloc32
  mov qword ptr [rbp-6416], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-6384]
  mov rdx, [rbp-6416]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-6408]
  mov rdx, [rbp-6416]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-6424], rdx
  lea rax, [rip + .Llit_158]
  mov qword ptr [rbp-6432], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-6440], rax
  mov rdx, rax
  mov qword ptr [rdx], 35
  mov rax, [rbp-6432]
  mov rdx, [rbp-6440]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-6448], rdx
  lea rax, [rip + .Llit_159]
  mov qword ptr [rbp-6456], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-6464], rax
  mov rdx, rax
  mov qword ptr [rdx], 34
  mov rax, [rbp-6456]
  mov rdx, [rbp-6464]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-6472], rdx
  call rt_alloc16
  mov qword ptr [rbp-6480], rax
  mov rdx, rax
  mov qword ptr [rdx], 4
  mov qword ptr [rbp-6488], rdx
  lea rax, [rip + .Llit_40]
  mov qword ptr [rbp-6496], rax
  lea rax, [rip + .Llit_49]
  mov qword ptr [rbp-6504], rax
  mov rdi, rax
  call rt_strUnpack
  mov qword ptr [rbp-6512], rax
  mov rdi, rax
  call vuna_Base_x46_Data_x46_List_x46_concatMap_x36_s9180
  mov qword ptr [rbp-6520], rax
  mov rdi, rax
  call rt_strPack
  mov qword ptr [rbp-6528], rax
  mov rdi, [rbp-6496]
  mov rsi, rax
  call rt_str_concat
  mov qword ptr [rbp-6536], rax
  call rt_alloc32
  mov qword ptr [rbp-6544], rax
  mov rdx, rax
  mov qword ptr [rdx], 18
  mov rax, [rbp-6488]
  mov rdx, [rbp-6544]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-6536]
  mov rdx, [rbp-6544]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-6552], rdx
  call rt_alloc16
  mov qword ptr [rbp-6560], rax
  mov rdx, rax
  mov qword ptr [rdx], 3
  mov qword ptr [rbp-6568], rdx
  mov rax, [rip + rt_caf_Vuna_x46_Target_x46_Native_x46_ObsRuntime_x46_obsLineLabel]
  mov qword ptr [rbp-6576], rax
  call rt_alloc32
  mov qword ptr [rbp-6584], rax
  mov rdx, rax
  mov qword ptr [rdx], 18
  mov rax, [rbp-6568]
  mov rdx, [rbp-6584]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-6576]
  mov rdx, [rbp-6584]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-6592], rdx
  call rt_alloc16
  mov qword ptr [rbp-6600], rax
  mov rdx, rax
  mov qword ptr [rdx], 2
  mov qword ptr [rbp-6608], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-6616], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-6608]
  mov rdx, [rbp-6616]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-6624], rdx
  mov rax, [rip + rt_caf_Vuna_x46_Target_x46_Native_x46_ObsRuntime_x46_obsLineBytes]
  mov qword ptr [rbp-6632], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-6640], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-6632]
  mov rdx, [rbp-6640]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-6648], rdx
  call rt_alloc32
  mov qword ptr [rbp-6656], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-6624]
  mov rdx, [rbp-6656]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-6648]
  mov rdx, [rbp-6656]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-6664], rdx
  lea rax, [rip + .Llit_72]
  mov qword ptr [rbp-6672], rax
  lea rax, [rip + .Llit_107]
  mov qword ptr [rbp-6680], rax
  mov rdi, rax
  call rt_strUnpack
  mov qword ptr [rbp-6688], rax
  mov rdi, rax
  call vuna_Base_x46_Data_x46_List_x46_concatMap_x36_s9180
  mov qword ptr [rbp-6696], rax
  mov rdi, rax
  call rt_strPack
  mov qword ptr [rbp-6704], rax
  mov rdi, [rbp-6672]
  mov rsi, rax
  call rt_str_concat
  mov qword ptr [rbp-6712], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-6720], rax
  mov rdx, rax
  mov qword ptr [rdx], 38
  mov rax, [rbp-6712]
  mov rdx, [rbp-6720]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-6728], rdx
  call rt_alloc16
  mov qword ptr [rbp-6736], rax
  mov rdx, rax
  mov qword ptr [rdx], 5
  mov qword ptr [rbp-6744], rdx
  mov rax, 0
  mov r11, 8
  mov r10, 5
  mov r8, 2
  add r10, r8
  imul r11, r10
  sub rax, r11
  mov qword ptr [rbp-6752], rax
  call rt_alloc32
  mov qword ptr [rbp-6760], rax
  mov rdx, rax
  mov qword ptr [rdx], 2
  mov rax, [rbp-6744]
  mov rdx, [rbp-6760]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-6752]
  mov rdx, [rbp-6760]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-6768], rdx
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-6776], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-6784], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-6776]
  mov rdx, [rbp-6784]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-6792], rdx
  call rt_alloc32
  mov qword ptr [rbp-6800], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-6768]
  mov rdx, [rbp-6800]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-6792]
  mov rdx, [rbp-6800]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-6808], rdx
  lea rax, [rip + .Llit_72]
  mov qword ptr [rbp-6816], rax
  lea rax, [rip + .Llit_120]
  mov qword ptr [rbp-6824], rax
  mov rdi, rax
  call rt_strUnpack
  mov qword ptr [rbp-6832], rax
  mov rdi, rax
  call vuna_Base_x46_Data_x46_List_x46_concatMap_x36_s9180
  mov qword ptr [rbp-6840], rax
  mov rdi, rax
  call rt_strPack
  mov qword ptr [rbp-6848], rax
  mov rdi, [rbp-6816]
  mov rsi, rax
  call rt_str_concat
  mov qword ptr [rbp-6856], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-6864], rax
  mov rdx, rax
  mov qword ptr [rdx], 38
  mov rax, [rbp-6856]
  mov rdx, [rbp-6864]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-6872], rdx
  call rt_alloc16
  mov qword ptr [rbp-6880], rax
  mov rdx, rax
  mov qword ptr [rdx], 4
  mov qword ptr [rbp-6888], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-6896], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-6888]
  mov rdx, [rbp-6896]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-6904], rdx
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-6912], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-6920], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-6912]
  mov rdx, [rbp-6920]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-6928], rdx
  call rt_alloc32
  mov qword ptr [rbp-6936], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-6904]
  mov rdx, [rbp-6936]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-6928]
  mov rdx, [rbp-6936]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-6944], rdx
  call rt_alloc16
  mov qword ptr [rbp-6952], rax
  mov rdx, rax
  mov qword ptr [rdx], 3
  mov qword ptr [rbp-6960], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-6968], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-6960]
  mov rdx, [rbp-6968]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-6976], rdx
  call rt_alloc16
  mov qword ptr [rbp-6984], rax
  mov rdx, rax
  mov qword ptr [rdx], 5
  mov qword ptr [rbp-6992], rdx
  mov rax, 0
  mov r11, 8
  mov r10, 5
  mov r8, 2
  add r10, r8
  imul r11, r10
  sub rax, r11
  mov qword ptr [rbp-7000], rax
  call rt_alloc32
  mov qword ptr [rbp-7008], rax
  mov rdx, rax
  mov qword ptr [rdx], 2
  mov rax, [rbp-6992]
  mov rdx, [rbp-7008]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-7000]
  mov rdx, [rbp-7008]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-7016], rdx
  call rt_alloc32
  mov qword ptr [rbp-7024], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-6976]
  mov rdx, [rbp-7024]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-7016]
  mov rdx, [rbp-7024]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-7032], rdx
  lea rax, [rip + .Llit_72]
  mov qword ptr [rbp-7040], rax
  lea rax, [rip + .Llit_110]
  mov qword ptr [rbp-7048], rax
  mov rdi, rax
  call rt_strUnpack
  mov qword ptr [rbp-7056], rax
  mov rdi, rax
  call vuna_Base_x46_Data_x46_List_x46_concatMap_x36_s9180
  mov qword ptr [rbp-7064], rax
  mov rdi, rax
  call rt_strPack
  mov qword ptr [rbp-7072], rax
  mov rdi, [rbp-7040]
  mov rsi, rax
  call rt_str_concat
  mov qword ptr [rbp-7080], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-7088], rax
  mov rdx, rax
  mov qword ptr [rdx], 38
  mov rax, [rbp-7080]
  mov rdx, [rbp-7088]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-7096], rdx
  call rt_alloc16
  mov qword ptr [rbp-7104], rax
  mov rdx, rax
  mov qword ptr [rdx], 5
  mov qword ptr [rbp-7112], rdx
  mov rax, 0
  mov r11, 8
  mov r10, 5
  mov r8, 2
  add r10, r8
  imul r11, r10
  sub rax, r11
  mov qword ptr [rbp-7120], rax
  call rt_alloc32
  mov qword ptr [rbp-7128], rax
  mov rdx, rax
  mov qword ptr [rdx], 2
  mov rax, [rbp-7112]
  mov rdx, [rbp-7128]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-7120]
  mov rdx, [rbp-7128]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-7136], rdx
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-7144], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-7152], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-7144]
  mov rdx, [rbp-7152]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-7160], rdx
  call rt_alloc32
  mov qword ptr [rbp-7168], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-7136]
  mov rdx, [rbp-7168]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-7160]
  mov rdx, [rbp-7168]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-7176], rdx
  call rt_alloc16
  mov qword ptr [rbp-7184], rax
  mov rdx, rax
  mov qword ptr [rdx], 4
  mov qword ptr [rbp-7192], rdx
  lea rax, [rip + .Llit_40]
  mov qword ptr [rbp-7200], rax
  lea rax, [rip + .Llit_51]
  mov qword ptr [rbp-7208], rax
  mov rdi, rax
  call rt_strUnpack
  mov qword ptr [rbp-7216], rax
  mov rdi, rax
  call vuna_Base_x46_Data_x46_List_x46_concatMap_x36_s9180
  mov qword ptr [rbp-7224], rax
  mov rdi, rax
  call rt_strPack
  mov qword ptr [rbp-7232], rax
  mov rdi, [rbp-7200]
  mov rsi, rax
  call rt_str_concat
  mov qword ptr [rbp-7240], rax
  call rt_alloc32
  mov qword ptr [rbp-7248], rax
  mov rdx, rax
  mov qword ptr [rdx], 18
  mov rax, [rbp-7192]
  mov rdx, [rbp-7248]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-7240]
  mov rdx, [rbp-7248]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-7256], rdx
  call rt_alloc16
  mov qword ptr [rbp-7264], rax
  mov rdx, rax
  mov qword ptr [rdx], 3
  mov qword ptr [rbp-7272], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-7280], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-7272]
  mov rdx, [rbp-7280]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-7288], rdx
  call rt_alloc16
  mov qword ptr [rbp-7296], rax
  mov rdx, rax
  mov qword ptr [rdx], 5
  mov qword ptr [rbp-7304], rdx
  mov rax, 0
  mov r11, 8
  mov r10, 5
  mov r8, 2
  add r10, r8
  imul r11, r10
  sub rax, r11
  mov qword ptr [rbp-7312], rax
  call rt_alloc32
  mov qword ptr [rbp-7320], rax
  mov rdx, rax
  mov qword ptr [rdx], 2
  mov rax, [rbp-7304]
  mov rdx, [rbp-7320]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-7312]
  mov rdx, [rbp-7320]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-7328], rdx
  call rt_alloc32
  mov qword ptr [rbp-7336], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-7288]
  mov rdx, [rbp-7336]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-7328]
  mov rdx, [rbp-7336]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-7344], rdx
  call rt_alloc16
  mov qword ptr [rbp-7352], rax
  mov rdx, rax
  mov qword ptr [rdx], 2
  mov qword ptr [rbp-7360], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-7368], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-7360]
  mov rdx, [rbp-7368]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-7376], rdx
  mov rax, [rip + rt_caf_Vuna_x46_Target_x46_Native_x46_ObsRuntime_x46_obsLineBytes]
  mov qword ptr [rbp-7384], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-7392], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-7384]
  mov rdx, [rbp-7392]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-7400], rdx
  call rt_alloc32
  mov qword ptr [rbp-7408], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-7376]
  mov rdx, [rbp-7408]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-7400]
  mov rdx, [rbp-7408]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-7416], rdx
  lea rax, [rip + .Llit_72]
  mov qword ptr [rbp-7424], rax
  lea rax, [rip + .Llit_107]
  mov qword ptr [rbp-7432], rax
  mov rdi, rax
  call rt_strUnpack
  mov qword ptr [rbp-7440], rax
  mov rdi, rax
  call vuna_Base_x46_Data_x46_List_x46_concatMap_x36_s9180
  mov qword ptr [rbp-7448], rax
  mov rdi, rax
  call rt_strPack
  mov qword ptr [rbp-7456], rax
  mov rdi, [rbp-7424]
  mov rsi, rax
  call rt_str_concat
  mov qword ptr [rbp-7464], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-7472], rax
  mov rdx, rax
  mov qword ptr [rdx], 38
  mov rax, [rbp-7464]
  mov rdx, [rbp-7472]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-7480], rdx
  call rt_alloc16
  mov qword ptr [rbp-7488], rax
  mov rdx, rax
  mov qword ptr [rdx], 5
  mov qword ptr [rbp-7496], rdx
  mov rax, 0
  mov r11, 8
  mov r10, 5
  mov r8, 2
  add r10, r8
  imul r11, r10
  sub rax, r11
  mov qword ptr [rbp-7504], rax
  call rt_alloc32
  mov qword ptr [rbp-7512], rax
  mov rdx, rax
  mov qword ptr [rdx], 2
  mov rax, [rbp-7496]
  mov rdx, [rbp-7512]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-7504]
  mov rdx, [rbp-7512]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-7520], rdx
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-7528], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-7536], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-7528]
  mov rdx, [rbp-7536]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-7544], rdx
  call rt_alloc32
  mov qword ptr [rbp-7552], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-7520]
  mov rdx, [rbp-7552]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-7544]
  mov rdx, [rbp-7552]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-7560], rdx
  call rt_alloc16
  mov qword ptr [rbp-7568], rax
  mov rdx, rax
  mov qword ptr [rdx], 4
  mov qword ptr [rbp-7576], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-7584], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-7576]
  mov rdx, [rbp-7584]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-7592], rdx
  mov rax, [rip + rt_caf_Vuna_x46_Target_x46_Native_x46_ObsRuntime_x46_obsPidLabel]
  mov qword ptr [rbp-7600], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-7608], rax
  mov rdx, rax
  mov qword ptr [rdx], 5
  mov rax, [rbp-7600]
  mov rdx, [rbp-7608]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-7616], rdx
  call rt_alloc32
  mov qword ptr [rbp-7624], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-7592]
  mov rdx, [rbp-7624]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-7616]
  mov rdx, [rbp-7624]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-7632], rdx
  call rt_alloc16
  mov qword ptr [rbp-7640], rax
  mov rdx, rax
  mov qword ptr [rdx], 3
  mov qword ptr [rbp-7648], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-7656], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-7648]
  mov rdx, [rbp-7656]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-7664], rdx
  call rt_alloc16
  mov qword ptr [rbp-7672], rax
  mov rdx, rax
  mov qword ptr [rdx], 5
  mov qword ptr [rbp-7680], rdx
  mov rax, 0
  mov r11, 8
  mov r10, 5
  mov r8, 2
  add r10, r8
  imul r11, r10
  sub rax, r11
  mov qword ptr [rbp-7688], rax
  call rt_alloc32
  mov qword ptr [rbp-7696], rax
  mov rdx, rax
  mov qword ptr [rdx], 2
  mov rax, [rbp-7680]
  mov rdx, [rbp-7696]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-7688]
  mov rdx, [rbp-7696]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-7704], rdx
  call rt_alloc32
  mov qword ptr [rbp-7712], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-7664]
  mov rdx, [rbp-7712]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-7704]
  mov rdx, [rbp-7712]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-7720], rdx
  lea rax, [rip + .Llit_72]
  mov qword ptr [rbp-7728], rax
  lea rax, [rip + .Llit_110]
  mov qword ptr [rbp-7736], rax
  mov rdi, rax
  call rt_strUnpack
  mov qword ptr [rbp-7744], rax
  mov rdi, rax
  call vuna_Base_x46_Data_x46_List_x46_concatMap_x36_s9180
  mov qword ptr [rbp-7752], rax
  mov rdi, rax
  call rt_strPack
  mov qword ptr [rbp-7760], rax
  mov rdi, [rbp-7728]
  mov rsi, rax
  call rt_str_concat
  mov qword ptr [rbp-7768], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-7776], rax
  mov rdx, rax
  mov qword ptr [rdx], 38
  mov rax, [rbp-7768]
  mov rdx, [rbp-7776]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-7784], rdx
  call rt_alloc16
  mov qword ptr [rbp-7792], rax
  mov rdx, rax
  mov qword ptr [rdx], 5
  mov qword ptr [rbp-7800], rdx
  mov rax, 0
  mov r11, 8
  mov r10, 5
  mov r8, 2
  add r10, r8
  imul r11, r10
  sub rax, r11
  mov qword ptr [rbp-7808], rax
  call rt_alloc32
  mov qword ptr [rbp-7816], rax
  mov rdx, rax
  mov qword ptr [rdx], 2
  mov rax, [rbp-7800]
  mov rdx, [rbp-7816]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-7808]
  mov rdx, [rbp-7816]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-7824], rdx
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-7832], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-7840], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-7832]
  mov rdx, [rbp-7840]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-7848], rdx
  call rt_alloc32
  mov qword ptr [rbp-7856], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-7824]
  mov rdx, [rbp-7856]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-7848]
  mov rdx, [rbp-7856]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-7864], rdx
  call rt_alloc16
  mov qword ptr [rbp-7872], rax
  mov rdx, rax
  mov qword ptr [rdx], 4
  mov qword ptr [rbp-7880], rdx
  lea rax, [rip + .Llit_40]
  mov qword ptr [rbp-7888], rax
  lea rax, [rip + .Llit_45]
  mov qword ptr [rbp-7896], rax
  mov rdi, rax
  call rt_strUnpack
  mov qword ptr [rbp-7904], rax
  mov rdi, rax
  call vuna_Base_x46_Data_x46_List_x46_concatMap_x36_s9180
  mov qword ptr [rbp-7912], rax
  mov rdi, rax
  call rt_strPack
  mov qword ptr [rbp-7920], rax
  mov rdi, [rbp-7888]
  mov rsi, rax
  call rt_str_concat
  mov qword ptr [rbp-7928], rax
  call rt_alloc32
  mov qword ptr [rbp-7936], rax
  mov rdx, rax
  mov qword ptr [rdx], 18
  mov rax, [rbp-7880]
  mov rdx, [rbp-7936]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-7928]
  mov rdx, [rbp-7936]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-7944], rdx
  call rt_alloc16
  mov qword ptr [rbp-7952], rax
  mov rdx, rax
  mov qword ptr [rdx], 3
  mov qword ptr [rbp-7960], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-7968], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-7960]
  mov rdx, [rbp-7968]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-7976], rdx
  call rt_alloc16
  mov qword ptr [rbp-7984], rax
  mov rdx, rax
  mov qword ptr [rdx], 5
  mov qword ptr [rbp-7992], rdx
  mov rax, 0
  mov r11, 8
  mov r10, 5
  mov r8, 2
  add r10, r8
  imul r11, r10
  sub rax, r11
  mov qword ptr [rbp-8000], rax
  call rt_alloc32
  mov qword ptr [rbp-8008], rax
  mov rdx, rax
  mov qword ptr [rdx], 2
  mov rax, [rbp-7992]
  mov rdx, [rbp-8008]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-8000]
  mov rdx, [rbp-8008]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-8016], rdx
  call rt_alloc32
  mov qword ptr [rbp-8024], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-7976]
  mov rdx, [rbp-8024]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-8016]
  mov rdx, [rbp-8024]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-8032], rdx
  call rt_alloc16
  mov qword ptr [rbp-8040], rax
  mov rdx, rax
  mov qword ptr [rdx], 2
  mov qword ptr [rbp-8048], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-8056], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-8048]
  mov rdx, [rbp-8056]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-8064], rdx
  mov rax, [rip + rt_caf_Vuna_x46_Target_x46_Native_x46_ObsRuntime_x46_obsLineBytes]
  mov qword ptr [rbp-8072], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-8080], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-8072]
  mov rdx, [rbp-8080]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-8088], rdx
  call rt_alloc32
  mov qword ptr [rbp-8096], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-8064]
  mov rdx, [rbp-8096]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-8088]
  mov rdx, [rbp-8096]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-8104], rdx
  lea rax, [rip + .Llit_72]
  mov qword ptr [rbp-8112], rax
  lea rax, [rip + .Llit_107]
  mov qword ptr [rbp-8120], rax
  mov rdi, rax
  call rt_strUnpack
  mov qword ptr [rbp-8128], rax
  mov rdi, rax
  call vuna_Base_x46_Data_x46_List_x46_concatMap_x36_s9180
  mov qword ptr [rbp-8136], rax
  mov rdi, rax
  call rt_strPack
  mov qword ptr [rbp-8144], rax
  mov rdi, [rbp-8112]
  mov rsi, rax
  call rt_str_concat
  mov qword ptr [rbp-8152], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-8160], rax
  mov rdx, rax
  mov qword ptr [rdx], 38
  mov rax, [rbp-8152]
  mov rdx, [rbp-8160]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-8168], rdx
  call rt_alloc16
  mov qword ptr [rbp-8176], rax
  mov rdx, rax
  mov qword ptr [rdx], 5
  mov qword ptr [rbp-8184], rdx
  mov rax, 0
  mov r11, 8
  mov r10, 5
  mov r8, 2
  add r10, r8
  imul r11, r10
  sub rax, r11
  mov qword ptr [rbp-8192], rax
  call rt_alloc32
  mov qword ptr [rbp-8200], rax
  mov rdx, rax
  mov qword ptr [rdx], 2
  mov rax, [rbp-8184]
  mov rdx, [rbp-8200]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-8192]
  mov rdx, [rbp-8200]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-8208], rdx
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-8216], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-8224], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-8216]
  mov rdx, [rbp-8224]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-8232], rdx
  call rt_alloc32
  mov qword ptr [rbp-8240], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-8208]
  mov rdx, [rbp-8240]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-8232]
  mov rdx, [rbp-8240]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-8248], rdx
  call rt_alloc16
  mov qword ptr [rbp-8256], rax
  mov rdx, rax
  mov qword ptr [rdx], 4
  mov qword ptr [rbp-8264], rdx
  mov rax, [rip + rt_caf_Vuna_x46_Target_x46_Native_x46_Abi_x46_nativeTcbIdOff]
  mov qword ptr [rbp-8272], rax
  call rt_alloc32
  mov qword ptr [rbp-8280], rax
  mov rdx, rax
  mov qword ptr [rdx], 12
  mov rax, [rbp-8264]
  mov rdx, [rbp-8280]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-8272]
  mov rdx, [rbp-8280]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-8288], rdx
  call rt_alloc16
  mov qword ptr [rbp-8296], rax
  mov rdx, rax
  mov qword ptr [rdx], 3
  mov qword ptr [rbp-8304], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-8312], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-8304]
  mov rdx, [rbp-8312]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-8320], rdx
  call rt_alloc16
  mov qword ptr [rbp-8328], rax
  mov rdx, rax
  mov qword ptr [rdx], 5
  mov qword ptr [rbp-8336], rdx
  mov rax, 0
  mov r11, 8
  mov r10, 5
  mov r8, 2
  add r10, r8
  imul r11, r10
  sub rax, r11
  mov qword ptr [rbp-8344], rax
  call rt_alloc32
  mov qword ptr [rbp-8352], rax
  mov rdx, rax
  mov qword ptr [rdx], 2
  mov rax, [rbp-8336]
  mov rdx, [rbp-8352]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-8344]
  mov rdx, [rbp-8352]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-8360], rdx
  call rt_alloc32
  mov qword ptr [rbp-8368], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-8320]
  mov rdx, [rbp-8368]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-8360]
  mov rdx, [rbp-8368]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-8376], rdx
  lea rax, [rip + .Llit_72]
  mov qword ptr [rbp-8384], rax
  lea rax, [rip + .Llit_110]
  mov qword ptr [rbp-8392], rax
  mov rdi, rax
  call rt_strUnpack
  mov qword ptr [rbp-8400], rax
  mov rdi, rax
  call vuna_Base_x46_Data_x46_List_x46_concatMap_x36_s9180
  mov qword ptr [rbp-8408], rax
  mov rdi, rax
  call rt_strPack
  mov qword ptr [rbp-8416], rax
  mov rdi, [rbp-8384]
  mov rsi, rax
  call rt_str_concat
  mov qword ptr [rbp-8424], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-8432], rax
  mov rdx, rax
  mov qword ptr [rdx], 38
  mov rax, [rbp-8424]
  mov rdx, [rbp-8432]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-8440], rdx
  call rt_alloc16
  mov qword ptr [rbp-8448], rax
  mov rdx, rax
  mov qword ptr [rdx], 5
  mov qword ptr [rbp-8456], rdx
  mov rax, 0
  mov r11, 8
  mov r10, 5
  mov r8, 2
  add r10, r8
  imul r11, r10
  sub rax, r11
  mov qword ptr [rbp-8464], rax
  call rt_alloc32
  mov qword ptr [rbp-8472], rax
  mov rdx, rax
  mov qword ptr [rdx], 2
  mov rax, [rbp-8456]
  mov rdx, [rbp-8472]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-8464]
  mov rdx, [rbp-8472]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-8480], rdx
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-8488], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-8496], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-8488]
  mov rdx, [rbp-8496]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-8504], rdx
  call rt_alloc32
  mov qword ptr [rbp-8512], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-8480]
  mov rdx, [rbp-8512]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-8504]
  mov rdx, [rbp-8512]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-8520], rdx
  call rt_alloc16
  mov qword ptr [rbp-8528], rax
  mov rdx, rax
  mov qword ptr [rdx], 4
  mov qword ptr [rbp-8536], rdx
  lea rax, [rip + .Llit_40]
  mov qword ptr [rbp-8544], rax
  lea rax, [rip + .Llit_69]
  mov qword ptr [rbp-8552], rax
  mov rdi, rax
  call rt_strUnpack
  mov qword ptr [rbp-8560], rax
  mov rdi, rax
  call vuna_Base_x46_Data_x46_List_x46_concatMap_x36_s9180
  mov qword ptr [rbp-8568], rax
  mov rdi, rax
  call rt_strPack
  mov qword ptr [rbp-8576], rax
  mov rdi, [rbp-8544]
  mov rsi, rax
  call rt_str_concat
  mov qword ptr [rbp-8584], rax
  call rt_alloc32
  mov qword ptr [rbp-8592], rax
  mov rdx, rax
  mov qword ptr [rdx], 18
  mov rax, [rbp-8536]
  mov rdx, [rbp-8592]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-8584]
  mov rdx, [rbp-8592]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-8600], rdx
  call rt_alloc16
  mov qword ptr [rbp-8608], rax
  mov rdx, rax
  mov qword ptr [rdx], 3
  mov qword ptr [rbp-8616], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-8624], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-8616]
  mov rdx, [rbp-8624]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-8632], rdx
  call rt_alloc16
  mov qword ptr [rbp-8640], rax
  mov rdx, rax
  mov qword ptr [rdx], 5
  mov qword ptr [rbp-8648], rdx
  mov rax, 0
  mov r11, 8
  mov r10, 5
  mov r8, 2
  add r10, r8
  imul r11, r10
  sub rax, r11
  mov qword ptr [rbp-8656], rax
  call rt_alloc32
  mov qword ptr [rbp-8664], rax
  mov rdx, rax
  mov qword ptr [rdx], 2
  mov rax, [rbp-8648]
  mov rdx, [rbp-8664]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-8656]
  mov rdx, [rbp-8664]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-8672], rdx
  call rt_alloc32
  mov qword ptr [rbp-8680], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-8632]
  mov rdx, [rbp-8680]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-8672]
  mov rdx, [rbp-8680]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-8688], rdx
  call rt_alloc16
  mov qword ptr [rbp-8696], rax
  mov rdx, rax
  mov qword ptr [rdx], 2
  mov qword ptr [rbp-8704], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-8712], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-8704]
  mov rdx, [rbp-8712]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-8720], rdx
  mov rax, [rip + rt_caf_Vuna_x46_Target_x46_Native_x46_ObsRuntime_x46_obsLineBytes]
  mov qword ptr [rbp-8728], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-8736], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-8728]
  mov rdx, [rbp-8736]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-8744], rdx
  call rt_alloc32
  mov qword ptr [rbp-8752], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-8720]
  mov rdx, [rbp-8752]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-8744]
  mov rdx, [rbp-8752]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-8760], rdx
  lea rax, [rip + .Llit_72]
  mov qword ptr [rbp-8768], rax
  lea rax, [rip + .Llit_107]
  mov qword ptr [rbp-8776], rax
  mov rdi, rax
  call rt_strUnpack
  mov qword ptr [rbp-8784], rax
  mov rdi, rax
  call vuna_Base_x46_Data_x46_List_x46_concatMap_x36_s9180
  mov qword ptr [rbp-8792], rax
  mov rdi, rax
  call rt_strPack
  mov qword ptr [rbp-8800], rax
  mov rdi, [rbp-8768]
  mov rsi, rax
  call rt_str_concat
  mov qword ptr [rbp-8808], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-8816], rax
  mov rdx, rax
  mov qword ptr [rdx], 38
  mov rax, [rbp-8808]
  mov rdx, [rbp-8816]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-8824], rdx
  call rt_alloc16
  mov qword ptr [rbp-8832], rax
  mov rdx, rax
  mov qword ptr [rdx], 5
  mov qword ptr [rbp-8840], rdx
  mov rax, 0
  mov r11, 8
  mov r10, 5
  mov r8, 2
  add r10, r8
  imul r11, r10
  sub rax, r11
  mov qword ptr [rbp-8848], rax
  call rt_alloc32
  mov qword ptr [rbp-8856], rax
  mov rdx, rax
  mov qword ptr [rdx], 2
  mov rax, [rbp-8840]
  mov rdx, [rbp-8856]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-8848]
  mov rdx, [rbp-8856]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-8864], rdx
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-8872], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-8880], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-8872]
  mov rdx, [rbp-8880]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-8888], rdx
  call rt_alloc32
  mov qword ptr [rbp-8896], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-8864]
  mov rdx, [rbp-8896]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-8888]
  mov rdx, [rbp-8896]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-8904], rdx
  call rt_alloc16
  mov qword ptr [rbp-8912], rax
  mov rdx, rax
  mov qword ptr [rdx], 4
  mov qword ptr [rbp-8920], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-8928], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-8920]
  mov rdx, [rbp-8928]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-8936], rdx
  call rt_alloc16
  mov qword ptr [rbp-8944], rax
  mov rdx, rax
  mov qword ptr [rdx], 5
  mov qword ptr [rbp-8952], rdx
  mov rax, 0
  mov r11, 8
  mov r10, 1
  mov r8, 2
  add r10, r8
  imul r11, r10
  sub rax, r11
  mov qword ptr [rbp-8960], rax
  call rt_alloc32
  mov qword ptr [rbp-8968], rax
  mov rdx, rax
  mov qword ptr [rdx], 2
  mov rax, [rbp-8952]
  mov rdx, [rbp-8968]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-8960]
  mov rdx, [rbp-8968]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-8976], rdx
  call rt_alloc32
  mov qword ptr [rbp-8984], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-8936]
  mov rdx, [rbp-8984]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-8976]
  mov rdx, [rbp-8984]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-8992], rdx
  call rt_alloc16
  mov qword ptr [rbp-9000], rax
  mov rdx, rax
  mov qword ptr [rdx], 3
  mov qword ptr [rbp-9008], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-9016], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-9008]
  mov rdx, [rbp-9016]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-9024], rdx
  call rt_alloc16
  mov qword ptr [rbp-9032], rax
  mov rdx, rax
  mov qword ptr [rdx], 5
  mov qword ptr [rbp-9040], rdx
  mov rax, 0
  mov r11, 8
  mov r10, 5
  mov r8, 2
  add r10, r8
  imul r11, r10
  sub rax, r11
  mov qword ptr [rbp-9048], rax
  call rt_alloc32
  mov qword ptr [rbp-9056], rax
  mov rdx, rax
  mov qword ptr [rdx], 2
  mov rax, [rbp-9040]
  mov rdx, [rbp-9056]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-9048]
  mov rdx, [rbp-9056]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-9064], rdx
  call rt_alloc32
  mov qword ptr [rbp-9072], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-9024]
  mov rdx, [rbp-9072]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-9064]
  mov rdx, [rbp-9072]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-9080], rdx
  lea rax, [rip + .Llit_72]
  mov qword ptr [rbp-9088], rax
  lea rax, [rip + .Llit_110]
  mov qword ptr [rbp-9096], rax
  mov rdi, rax
  call rt_strUnpack
  mov qword ptr [rbp-9104], rax
  mov rdi, rax
  call vuna_Base_x46_Data_x46_List_x46_concatMap_x36_s9180
  mov qword ptr [rbp-9112], rax
  mov rdi, rax
  call rt_strPack
  mov qword ptr [rbp-9120], rax
  mov rdi, [rbp-9088]
  mov rsi, rax
  call rt_str_concat
  mov qword ptr [rbp-9128], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-9136], rax
  mov rdx, rax
  mov qword ptr [rdx], 38
  mov rax, [rbp-9128]
  mov rdx, [rbp-9136]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-9144], rdx
  call rt_alloc16
  mov qword ptr [rbp-9152], rax
  mov rdx, rax
  mov qword ptr [rdx], 5
  mov qword ptr [rbp-9160], rdx
  mov rax, 0
  mov r11, 8
  mov r10, 5
  mov r8, 2
  add r10, r8
  imul r11, r10
  sub rax, r11
  mov qword ptr [rbp-9168], rax
  call rt_alloc32
  mov qword ptr [rbp-9176], rax
  mov rdx, rax
  mov qword ptr [rdx], 2
  mov rax, [rbp-9160]
  mov rdx, [rbp-9176]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-9168]
  mov rdx, [rbp-9176]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-9184], rdx
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-9192], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-9200], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-9192]
  mov rdx, [rbp-9200]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-9208], rdx
  call rt_alloc32
  mov qword ptr [rbp-9216], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-9184]
  mov rdx, [rbp-9216]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-9208]
  mov rdx, [rbp-9216]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-9224], rdx
  call rt_alloc16
  mov qword ptr [rbp-9232], rax
  mov rdx, rax
  mov qword ptr [rdx], 4
  mov qword ptr [rbp-9240], rdx
  lea rax, [rip + .Llit_40]
  mov qword ptr [rbp-9248], rax
  lea rax, [rip + .Llit_55]
  mov qword ptr [rbp-9256], rax
  mov rdi, rax
  call rt_strUnpack
  mov qword ptr [rbp-9264], rax
  mov rdi, rax
  call vuna_Base_x46_Data_x46_List_x46_concatMap_x36_s9180
  mov qword ptr [rbp-9272], rax
  mov rdi, rax
  call rt_strPack
  mov qword ptr [rbp-9280], rax
  mov rdi, [rbp-9248]
  mov rsi, rax
  call rt_str_concat
  mov qword ptr [rbp-9288], rax
  call rt_alloc32
  mov qword ptr [rbp-9296], rax
  mov rdx, rax
  mov qword ptr [rdx], 18
  mov rax, [rbp-9240]
  mov rdx, [rbp-9296]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-9288]
  mov rdx, [rbp-9296]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-9304], rdx
  call rt_alloc16
  mov qword ptr [rbp-9312], rax
  mov rdx, rax
  mov qword ptr [rdx], 3
  mov qword ptr [rbp-9320], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-9328], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-9320]
  mov rdx, [rbp-9328]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-9336], rdx
  call rt_alloc16
  mov qword ptr [rbp-9344], rax
  mov rdx, rax
  mov qword ptr [rdx], 5
  mov qword ptr [rbp-9352], rdx
  mov rax, 0
  mov r11, 8
  mov r10, 5
  mov r8, 2
  add r10, r8
  imul r11, r10
  sub rax, r11
  mov qword ptr [rbp-9360], rax
  call rt_alloc32
  mov qword ptr [rbp-9368], rax
  mov rdx, rax
  mov qword ptr [rdx], 2
  mov rax, [rbp-9352]
  mov rdx, [rbp-9368]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-9360]
  mov rdx, [rbp-9368]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-9376], rdx
  call rt_alloc32
  mov qword ptr [rbp-9384], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-9336]
  mov rdx, [rbp-9384]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-9376]
  mov rdx, [rbp-9384]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-9392], rdx
  call rt_alloc16
  mov qword ptr [rbp-9400], rax
  mov rdx, rax
  mov qword ptr [rdx], 2
  mov qword ptr [rbp-9408], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-9416], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-9408]
  mov rdx, [rbp-9416]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-9424], rdx
  mov rax, [rip + rt_caf_Vuna_x46_Target_x46_Native_x46_ObsRuntime_x46_obsLineBytes]
  mov qword ptr [rbp-9432], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-9440], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-9432]
  mov rdx, [rbp-9440]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-9448], rdx
  call rt_alloc32
  mov qword ptr [rbp-9456], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-9424]
  mov rdx, [rbp-9456]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-9448]
  mov rdx, [rbp-9456]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-9464], rdx
  lea rax, [rip + .Llit_72]
  mov qword ptr [rbp-9472], rax
  lea rax, [rip + .Llit_107]
  mov qword ptr [rbp-9480], rax
  mov rdi, rax
  call rt_strUnpack
  mov qword ptr [rbp-9488], rax
  mov rdi, rax
  call vuna_Base_x46_Data_x46_List_x46_concatMap_x36_s9180
  mov qword ptr [rbp-9496], rax
  mov rdi, rax
  call rt_strPack
  mov qword ptr [rbp-9504], rax
  mov rdi, [rbp-9472]
  mov rsi, rax
  call rt_str_concat
  mov qword ptr [rbp-9512], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-9520], rax
  mov rdx, rax
  mov qword ptr [rdx], 38
  mov rax, [rbp-9512]
  mov rdx, [rbp-9520]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-9528], rdx
  call rt_alloc16
  mov qword ptr [rbp-9536], rax
  mov rdx, rax
  mov qword ptr [rdx], 4
  mov qword ptr [rbp-9544], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-9552], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-9544]
  mov rdx, [rbp-9552]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-9560], rdx
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-9568], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-9576], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-9568]
  mov rdx, [rbp-9576]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-9584], rdx
  call rt_alloc32
  mov qword ptr [rbp-9592], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-9560]
  mov rdx, [rbp-9592]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-9584]
  mov rdx, [rbp-9592]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-9600], rdx
  lea rax, [rip + .Llit_72]
  mov qword ptr [rbp-9608], rax
  lea rax, [rip + .Llit_71]
  mov qword ptr [rbp-9616], rax
  mov rdi, rax
  call rt_strUnpack
  mov qword ptr [rbp-9624], rax
  mov rdi, rax
  call vuna_Base_x46_Data_x46_List_x46_concatMap_x36_s9180
  mov qword ptr [rbp-9632], rax
  mov rdi, rax
  call rt_strPack
  mov qword ptr [rbp-9640], rax
  mov rdi, [rbp-9608]
  mov rsi, rax
  call rt_str_concat
  mov qword ptr [rbp-9648], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-9656], rax
  mov rdx, rax
  mov qword ptr [rdx], 38
  mov rax, [rbp-9648]
  mov rdx, [rbp-9656]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-9664], rdx
  lea rax, [rip + .Llit_156]
  mov qword ptr [rbp-9672], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-9680], rax
  mov rdx, rax
  mov qword ptr [rdx], 34
  mov rax, [rbp-9672]
  mov rdx, [rbp-9680]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-9688], rdx
  lea rax, [rip + .Llit_103]
  mov qword ptr [rbp-9696], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-9704], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-9712], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-9720], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-9712]
  mov rdx, [rbp-9720]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-9728], rdx
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-9736], rax
  mov rdx, rax
  mov qword ptr [rdx], 22
  mov rax, [rbp-9696]
  mov rdx, [rbp-9736]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-9704]
  mov rdx, [rbp-9736]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-9728]
  mov rdx, [rbp-9736]
  mov qword ptr [rdx+24], rax
  mov qword ptr [rbp-9744], rdx
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-9752], rax
  call rt_alloc32
  mov qword ptr [rbp-9760], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-9744]
  mov rdx, [rbp-9760]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-9752]
  mov rdx, [rbp-9760]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-9768], rdx
  call rt_alloc32
  mov qword ptr [rbp-9776], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-9688]
  mov rdx, [rbp-9776]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-9768]
  mov rdx, [rbp-9776]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-9784], rdx
  call rt_alloc32
  mov qword ptr [rbp-9792], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-9664]
  mov rdx, [rbp-9792]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-9784]
  mov rdx, [rbp-9792]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-9800], rdx
  call rt_alloc32
  mov qword ptr [rbp-9808], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-9600]
  mov rdx, [rbp-9808]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-9800]
  mov rdx, [rbp-9808]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-9816], rdx
  call rt_alloc32
  mov qword ptr [rbp-9824], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-9528]
  mov rdx, [rbp-9824]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-9816]
  mov rdx, [rbp-9824]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-9832], rdx
  call rt_alloc32
  mov qword ptr [rbp-9840], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-9464]
  mov rdx, [rbp-9840]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-9832]
  mov rdx, [rbp-9840]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-9848], rdx
  call rt_alloc32
  mov qword ptr [rbp-9856], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-9392]
  mov rdx, [rbp-9856]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-9848]
  mov rdx, [rbp-9856]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-9864], rdx
  call rt_alloc32
  mov qword ptr [rbp-9872], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-9304]
  mov rdx, [rbp-9872]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-9864]
  mov rdx, [rbp-9872]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-9880], rdx
  call rt_alloc32
  mov qword ptr [rbp-9888], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-9224]
  mov rdx, [rbp-9888]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-9880]
  mov rdx, [rbp-9888]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-9896], rdx
  call rt_alloc32
  mov qword ptr [rbp-9904], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-9144]
  mov rdx, [rbp-9904]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-9896]
  mov rdx, [rbp-9904]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-9912], rdx
  call rt_alloc32
  mov qword ptr [rbp-9920], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-9080]
  mov rdx, [rbp-9920]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-9912]
  mov rdx, [rbp-9920]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-9928], rdx
  call rt_alloc32
  mov qword ptr [rbp-9936], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-8992]
  mov rdx, [rbp-9936]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-9928]
  mov rdx, [rbp-9936]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-9944], rdx
  call rt_alloc32
  mov qword ptr [rbp-9952], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-8904]
  mov rdx, [rbp-9952]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-9944]
  mov rdx, [rbp-9952]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-9960], rdx
  call rt_alloc32
  mov qword ptr [rbp-9968], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-8824]
  mov rdx, [rbp-9968]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-9960]
  mov rdx, [rbp-9968]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-9976], rdx
  call rt_alloc32
  mov qword ptr [rbp-9984], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-8760]
  mov rdx, [rbp-9984]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-9976]
  mov rdx, [rbp-9984]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-9992], rdx
  call rt_alloc32
  mov qword ptr [rbp-10000], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-8688]
  mov rdx, [rbp-10000]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-9992]
  mov rdx, [rbp-10000]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-10008], rdx
  call rt_alloc32
  mov qword ptr [rbp-10016], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-8600]
  mov rdx, [rbp-10016]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-10008]
  mov rdx, [rbp-10016]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-10024], rdx
  call rt_alloc32
  mov qword ptr [rbp-10032], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-8520]
  mov rdx, [rbp-10032]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-10024]
  mov rdx, [rbp-10032]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-10040], rdx
  call rt_alloc32
  mov qword ptr [rbp-10048], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-8440]
  mov rdx, [rbp-10048]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-10040]
  mov rdx, [rbp-10048]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-10056], rdx
  call rt_alloc32
  mov qword ptr [rbp-10064], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-8376]
  mov rdx, [rbp-10064]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-10056]
  mov rdx, [rbp-10064]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-10072], rdx
  call rt_alloc32
  mov qword ptr [rbp-10080], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-8288]
  mov rdx, [rbp-10080]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-10072]
  mov rdx, [rbp-10080]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-10088], rdx
  call rt_alloc32
  mov qword ptr [rbp-10096], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-8248]
  mov rdx, [rbp-10096]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-10088]
  mov rdx, [rbp-10096]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-10104], rdx
  call rt_alloc32
  mov qword ptr [rbp-10112], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-8168]
  mov rdx, [rbp-10112]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-10104]
  mov rdx, [rbp-10112]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-10120], rdx
  call rt_alloc32
  mov qword ptr [rbp-10128], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-8104]
  mov rdx, [rbp-10128]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-10120]
  mov rdx, [rbp-10128]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-10136], rdx
  call rt_alloc32
  mov qword ptr [rbp-10144], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-8032]
  mov rdx, [rbp-10144]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-10136]
  mov rdx, [rbp-10144]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-10152], rdx
  call rt_alloc32
  mov qword ptr [rbp-10160], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-7944]
  mov rdx, [rbp-10160]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-10152]
  mov rdx, [rbp-10160]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-10168], rdx
  call rt_alloc32
  mov qword ptr [rbp-10176], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-7864]
  mov rdx, [rbp-10176]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-10168]
  mov rdx, [rbp-10176]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-10184], rdx
  call rt_alloc32
  mov qword ptr [rbp-10192], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-7784]
  mov rdx, [rbp-10192]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-10184]
  mov rdx, [rbp-10192]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-10200], rdx
  call rt_alloc32
  mov qword ptr [rbp-10208], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-7720]
  mov rdx, [rbp-10208]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-10200]
  mov rdx, [rbp-10208]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-10216], rdx
  call rt_alloc32
  mov qword ptr [rbp-10224], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-7632]
  mov rdx, [rbp-10224]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-10216]
  mov rdx, [rbp-10224]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-10232], rdx
  call rt_alloc32
  mov qword ptr [rbp-10240], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-7560]
  mov rdx, [rbp-10240]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-10232]
  mov rdx, [rbp-10240]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-10248], rdx
  call rt_alloc32
  mov qword ptr [rbp-10256], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-7480]
  mov rdx, [rbp-10256]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-10248]
  mov rdx, [rbp-10256]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-10264], rdx
  call rt_alloc32
  mov qword ptr [rbp-10272], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-7416]
  mov rdx, [rbp-10272]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-10264]
  mov rdx, [rbp-10272]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-10280], rdx
  call rt_alloc32
  mov qword ptr [rbp-10288], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-7344]
  mov rdx, [rbp-10288]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-10280]
  mov rdx, [rbp-10288]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-10296], rdx
  call rt_alloc32
  mov qword ptr [rbp-10304], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-7256]
  mov rdx, [rbp-10304]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-10296]
  mov rdx, [rbp-10304]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-10312], rdx
  call rt_alloc32
  mov qword ptr [rbp-10320], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-7176]
  mov rdx, [rbp-10320]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-10312]
  mov rdx, [rbp-10320]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-10328], rdx
  call rt_alloc32
  mov qword ptr [rbp-10336], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-7096]
  mov rdx, [rbp-10336]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-10328]
  mov rdx, [rbp-10336]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-10344], rdx
  call rt_alloc32
  mov qword ptr [rbp-10352], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-7032]
  mov rdx, [rbp-10352]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-10344]
  mov rdx, [rbp-10352]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-10360], rdx
  call rt_alloc32
  mov qword ptr [rbp-10368], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-6944]
  mov rdx, [rbp-10368]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-10360]
  mov rdx, [rbp-10368]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-10376], rdx
  call rt_alloc32
  mov qword ptr [rbp-10384], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-6872]
  mov rdx, [rbp-10384]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-10376]
  mov rdx, [rbp-10384]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-10392], rdx
  call rt_alloc32
  mov qword ptr [rbp-10400], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-6808]
  mov rdx, [rbp-10400]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-10392]
  mov rdx, [rbp-10400]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-10408], rdx
  call rt_alloc32
  mov qword ptr [rbp-10416], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-6728]
  mov rdx, [rbp-10416]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-10408]
  mov rdx, [rbp-10416]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-10424], rdx
  call rt_alloc32
  mov qword ptr [rbp-10432], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-6664]
  mov rdx, [rbp-10432]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-10424]
  mov rdx, [rbp-10432]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-10440], rdx
  call rt_alloc32
  mov qword ptr [rbp-10448], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-6592]
  mov rdx, [rbp-10448]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-10440]
  mov rdx, [rbp-10448]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-10456], rdx
  call rt_alloc32
  mov qword ptr [rbp-10464], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-6552]
  mov rdx, [rbp-10464]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-10456]
  mov rdx, [rbp-10464]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-10472], rdx
  call rt_alloc32
  mov qword ptr [rbp-10480], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-6472]
  mov rdx, [rbp-10480]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-10472]
  mov rdx, [rbp-10480]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-10488], rdx
  call rt_alloc32
  mov qword ptr [rbp-10496], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-6448]
  mov rdx, [rbp-10496]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-10488]
  mov rdx, [rbp-10496]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-10504], rdx
  call rt_alloc32
  mov qword ptr [rbp-10512], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-6424]
  mov rdx, [rbp-10512]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-10504]
  mov rdx, [rbp-10512]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-10520], rdx
  call rt_alloc32
  mov qword ptr [rbp-10528], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-6344]
  mov rdx, [rbp-10528]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-10520]
  mov rdx, [rbp-10528]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-10536], rdx
  call rt_alloc32
  mov qword ptr [rbp-10544], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-6288]
  mov rdx, [rbp-10544]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-10536]
  mov rdx, [rbp-10544]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-10552], rdx
  call rt_alloc32
  mov qword ptr [rbp-10560], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-6208]
  mov rdx, [rbp-10560]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-10552]
  mov rdx, [rbp-10560]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-10568], rdx
  call rt_alloc32
  mov qword ptr [rbp-10576], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-6144]
  mov rdx, [rbp-10576]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-10568]
  mov rdx, [rbp-10576]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-10584], rdx
  call rt_alloc32
  mov qword ptr [rbp-10592], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-6072]
  mov rdx, [rbp-10592]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-10584]
  mov rdx, [rbp-10592]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-10600], rdx
  call rt_alloc32
  mov qword ptr [rbp-10608], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-6008]
  mov rdx, [rbp-10608]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-10600]
  mov rdx, [rbp-10608]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-10616], rdx
  call rt_alloc32
  mov qword ptr [rbp-10624], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-5936]
  mov rdx, [rbp-10624]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-10616]
  mov rdx, [rbp-10624]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-10632], rdx
  call rt_alloc32
  mov qword ptr [rbp-10640], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-5848]
  mov rdx, [rbp-10640]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-10632]
  mov rdx, [rbp-10640]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-10648], rdx
  call rt_alloc32
  mov qword ptr [rbp-10656], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-5768]
  mov rdx, [rbp-10656]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-10648]
  mov rdx, [rbp-10656]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-10664], rdx
  call rt_alloc32
  mov qword ptr [rbp-10672], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-5688]
  mov rdx, [rbp-10672]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-10664]
  mov rdx, [rbp-10672]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-10680], rdx
  call rt_alloc32
  mov qword ptr [rbp-10688], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-5624]
  mov rdx, [rbp-10688]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-10680]
  mov rdx, [rbp-10688]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-10696], rdx
  call rt_alloc32
  mov qword ptr [rbp-10704], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-5536]
  mov rdx, [rbp-10704]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-10696]
  mov rdx, [rbp-10704]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-10712], rdx
  call rt_alloc32
  mov qword ptr [rbp-10720], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-5448]
  mov rdx, [rbp-10720]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-10712]
  mov rdx, [rbp-10720]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-10728], rdx
  call rt_alloc32
  mov qword ptr [rbp-10736], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-5368]
  mov rdx, [rbp-10736]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-10728]
  mov rdx, [rbp-10736]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-10744], rdx
  call rt_alloc32
  mov qword ptr [rbp-10752], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-5304]
  mov rdx, [rbp-10752]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-10744]
  mov rdx, [rbp-10752]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-10760], rdx
  call rt_alloc32
  mov qword ptr [rbp-10768], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-5232]
  mov rdx, [rbp-10768]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-10760]
  mov rdx, [rbp-10768]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-10776], rdx
  call rt_alloc32
  mov qword ptr [rbp-10784], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-5144]
  mov rdx, [rbp-10784]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-10776]
  mov rdx, [rbp-10784]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-10792], rdx
  call rt_alloc32
  mov qword ptr [rbp-10800], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-5064]
  mov rdx, [rbp-10800]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-10792]
  mov rdx, [rbp-10800]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-10808], rdx
  call rt_alloc32
  mov qword ptr [rbp-10816], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-4984]
  mov rdx, [rbp-10816]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-10808]
  mov rdx, [rbp-10816]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-10824], rdx
  call rt_alloc32
  mov qword ptr [rbp-10832], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-4920]
  mov rdx, [rbp-10832]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-10824]
  mov rdx, [rbp-10832]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-10840], rdx
  call rt_alloc32
  mov qword ptr [rbp-10848], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-4832]
  mov rdx, [rbp-10848]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-10840]
  mov rdx, [rbp-10848]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-10856], rdx
  call rt_alloc32
  mov qword ptr [rbp-10864], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-4744]
  mov rdx, [rbp-10864]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-10856]
  mov rdx, [rbp-10864]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-10872], rdx
  call rt_alloc32
  mov qword ptr [rbp-10880], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-4664]
  mov rdx, [rbp-10880]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-10872]
  mov rdx, [rbp-10880]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-10888], rdx
  call rt_alloc32
  mov qword ptr [rbp-10896], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-4600]
  mov rdx, [rbp-10896]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-10888]
  mov rdx, [rbp-10896]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-10904], rdx
  call rt_alloc32
  mov qword ptr [rbp-10912], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-4528]
  mov rdx, [rbp-10912]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-10904]
  mov rdx, [rbp-10912]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-10920], rdx
  call rt_alloc32
  mov qword ptr [rbp-10928], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-4440]
  mov rdx, [rbp-10928]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-10920]
  mov rdx, [rbp-10928]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-10936], rdx
  call rt_alloc32
  mov qword ptr [rbp-10944], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-4360]
  mov rdx, [rbp-10944]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-10936]
  mov rdx, [rbp-10944]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-10952], rdx
  call rt_alloc32
  mov qword ptr [rbp-10960], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-4280]
  mov rdx, [rbp-10960]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-10952]
  mov rdx, [rbp-10960]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-10968], rdx
  call rt_alloc32
  mov qword ptr [rbp-10976], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-4216]
  mov rdx, [rbp-10976]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-10968]
  mov rdx, [rbp-10976]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-10984], rdx
  call rt_alloc32
  mov qword ptr [rbp-10992], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-4128]
  mov rdx, [rbp-10992]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-10984]
  mov rdx, [rbp-10992]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-11000], rdx
  call rt_alloc32
  mov qword ptr [rbp-11008], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-4040]
  mov rdx, [rbp-11008]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-11000]
  mov rdx, [rbp-11008]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-11016], rdx
  call rt_alloc32
  mov qword ptr [rbp-11024], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-3960]
  mov rdx, [rbp-11024]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-11016]
  mov rdx, [rbp-11024]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-11032], rdx
  call rt_alloc32
  mov qword ptr [rbp-11040], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-3896]
  mov rdx, [rbp-11040]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-11032]
  mov rdx, [rbp-11040]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-11048], rdx
  call rt_alloc32
  mov qword ptr [rbp-11056], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-3824]
  mov rdx, [rbp-11056]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-11048]
  mov rdx, [rbp-11056]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-11064], rdx
  call rt_alloc32
  mov qword ptr [rbp-11072], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-3736]
  mov rdx, [rbp-11072]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-11064]
  mov rdx, [rbp-11072]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-11080], rdx
  call rt_alloc32
  mov qword ptr [rbp-11088], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-3656]
  mov rdx, [rbp-11088]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-11080]
  mov rdx, [rbp-11088]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-11096], rdx
  call rt_alloc32
  mov qword ptr [rbp-11104], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-3576]
  mov rdx, [rbp-11104]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-11096]
  mov rdx, [rbp-11104]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-11112], rdx
  call rt_alloc32
  mov qword ptr [rbp-11120], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-3512]
  mov rdx, [rbp-11120]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-11112]
  mov rdx, [rbp-11120]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-11128], rdx
  call rt_alloc32
  mov qword ptr [rbp-11136], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-3424]
  mov rdx, [rbp-11136]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-11128]
  mov rdx, [rbp-11136]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-11144], rdx
  call rt_alloc32
  mov qword ptr [rbp-11152], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-3352]
  mov rdx, [rbp-11152]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-11144]
  mov rdx, [rbp-11152]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-11160], rdx
  call rt_alloc32
  mov qword ptr [rbp-11168], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-3272]
  mov rdx, [rbp-11168]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-11160]
  mov rdx, [rbp-11168]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-11176], rdx
  call rt_alloc32
  mov qword ptr [rbp-11184], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-3208]
  mov rdx, [rbp-11184]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-11176]
  mov rdx, [rbp-11184]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-11192], rdx
  call rt_alloc32
  mov qword ptr [rbp-11200], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-3136]
  mov rdx, [rbp-11200]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-11192]
  mov rdx, [rbp-11200]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-11208], rdx
  call rt_alloc32
  mov qword ptr [rbp-11216], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-3048]
  mov rdx, [rbp-11216]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-11208]
  mov rdx, [rbp-11216]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-11224], rdx
  call rt_alloc32
  mov qword ptr [rbp-11232], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-2968]
  mov rdx, [rbp-11232]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-11224]
  mov rdx, [rbp-11232]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-11240], rdx
  call rt_alloc32
  mov qword ptr [rbp-11248], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-2888]
  mov rdx, [rbp-11248]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-11240]
  mov rdx, [rbp-11248]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-11256], rdx
  call rt_alloc32
  mov qword ptr [rbp-11264], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-2824]
  mov rdx, [rbp-11264]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-11256]
  mov rdx, [rbp-11264]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-11272], rdx
  call rt_alloc32
  mov qword ptr [rbp-11280], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-2736]
  mov rdx, [rbp-11280]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-11272]
  mov rdx, [rbp-11280]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-11288], rdx
  call rt_alloc32
  mov qword ptr [rbp-11296], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-2664]
  mov rdx, [rbp-11296]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-11288]
  mov rdx, [rbp-11296]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-11304], rdx
  call rt_alloc32
  mov qword ptr [rbp-11312], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-2600]
  mov rdx, [rbp-11312]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-11304]
  mov rdx, [rbp-11312]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-11320], rdx
  call rt_alloc32
  mov qword ptr [rbp-11328], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-2520]
  mov rdx, [rbp-11328]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-11320]
  mov rdx, [rbp-11328]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-11336], rdx
  call rt_alloc32
  mov qword ptr [rbp-11344], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-2456]
  mov rdx, [rbp-11344]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-11336]
  mov rdx, [rbp-11344]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-11352], rdx
  call rt_alloc32
  mov qword ptr [rbp-11360], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-2384]
  mov rdx, [rbp-11360]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-11352]
  mov rdx, [rbp-11360]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-11368], rdx
  call rt_alloc32
  mov qword ptr [rbp-11376], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-2344]
  mov rdx, [rbp-11376]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-11368]
  mov rdx, [rbp-11376]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-11384], rdx
  call rt_alloc32
  mov qword ptr [rbp-11392], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-2264]
  mov rdx, [rbp-11392]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-11384]
  mov rdx, [rbp-11392]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-11400], rdx
  call rt_alloc32
  mov qword ptr [rbp-11408], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-2176]
  mov rdx, [rbp-11408]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-11400]
  mov rdx, [rbp-11408]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-11416], rdx
  call rt_alloc32
  mov qword ptr [rbp-11424], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-2088]
  mov rdx, [rbp-11424]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-11416]
  mov rdx, [rbp-11424]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-11432], rdx
  call rt_alloc32
  mov qword ptr [rbp-11440], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-2000]
  mov rdx, [rbp-11440]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-11432]
  mov rdx, [rbp-11440]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-11448], rdx
  call rt_alloc32
  mov qword ptr [rbp-11456], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1912]
  mov rdx, [rbp-11456]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-11448]
  mov rdx, [rbp-11456]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-11464], rdx
  call rt_alloc32
  mov qword ptr [rbp-11472], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1848]
  mov rdx, [rbp-11472]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-11464]
  mov rdx, [rbp-11472]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-11480], rdx
  call rt_alloc32
  mov qword ptr [rbp-11488], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1808]
  mov rdx, [rbp-11488]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-11480]
  mov rdx, [rbp-11488]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-11496], rdx
  call rt_alloc32
  mov qword ptr [rbp-11504], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1752]
  mov rdx, [rbp-11504]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-11496]
  mov rdx, [rbp-11504]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-11512], rdx
  call rt_alloc32
  mov qword ptr [rbp-11520], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1720]
  mov rdx, [rbp-11520]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-11512]
  mov rdx, [rbp-11520]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-11528], rdx
  call rt_alloc32
  mov qword ptr [rbp-11536], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1640]
  mov rdx, [rbp-11536]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-11528]
  mov rdx, [rbp-11536]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-11544], rdx
  call rt_alloc32
  mov qword ptr [rbp-11552], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1560]
  mov rdx, [rbp-11552]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-11544]
  mov rdx, [rbp-11552]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-11560], rdx
  call rt_alloc32
  mov qword ptr [rbp-11568], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1536]
  mov rdx, [rbp-11568]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-11560]
  mov rdx, [rbp-11568]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-11576], rdx
  call rt_alloc32
  mov qword ptr [rbp-11584], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1456]
  mov rdx, [rbp-11584]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-11576]
  mov rdx, [rbp-11584]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-11592], rdx
  call rt_alloc32
  mov qword ptr [rbp-11600], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1400]
  mov rdx, [rbp-11600]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-11592]
  mov rdx, [rbp-11600]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-11608], rdx
  call rt_alloc32
  mov qword ptr [rbp-11616], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1320]
  mov rdx, [rbp-11616]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-11608]
  mov rdx, [rbp-11616]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-11624], rdx
  call rt_alloc32
  mov qword ptr [rbp-11632], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1296]
  mov rdx, [rbp-11632]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-11624]
  mov rdx, [rbp-11632]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-11640], rdx
  call rt_alloc32
  mov qword ptr [rbp-11648], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1224]
  mov rdx, [rbp-11648]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-11640]
  mov rdx, [rbp-11648]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-11656], rdx
  call rt_alloc32
  mov qword ptr [rbp-11664], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1192]
  mov rdx, [rbp-11664]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-11656]
  mov rdx, [rbp-11664]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-11672], rdx
  call rt_alloc32
  mov qword ptr [rbp-11680], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1120]
  mov rdx, [rbp-11680]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-11672]
  mov rdx, [rbp-11680]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-11688], rdx
  call rt_alloc32
  mov qword ptr [rbp-11696], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1048]
  mov rdx, [rbp-11696]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-11688]
  mov rdx, [rbp-11696]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-11704], rdx
  call rt_alloc32
  mov qword ptr [rbp-11712], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-968]
  mov rdx, [rbp-11712]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-11704]
  mov rdx, [rbp-11712]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-11720], rdx
  call rt_alloc32
  mov qword ptr [rbp-11728], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-904]
  mov rdx, [rbp-11728]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-11720]
  mov rdx, [rbp-11728]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-11736], rdx
  call rt_alloc32
  mov qword ptr [rbp-11744], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-888]
  mov rdx, [rbp-11744]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-11736]
  mov rdx, [rbp-11744]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-11752], rdx
  call rt_alloc32
  mov qword ptr [rbp-11760], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-816]
  mov rdx, [rbp-11760]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-11752]
  mov rdx, [rbp-11760]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-11768], rdx
  call rt_alloc32
  mov qword ptr [rbp-11776], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-744]
  mov rdx, [rbp-11776]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-11768]
  mov rdx, [rbp-11776]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-11784], rdx
  call rt_alloc32
  mov qword ptr [rbp-11792], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-704]
  mov rdx, [rbp-11792]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-11784]
  mov rdx, [rbp-11792]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-11800], rdx
  call rt_alloc32
  mov qword ptr [rbp-11808], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-632]
  mov rdx, [rbp-11808]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-11800]
  mov rdx, [rbp-11808]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-11816], rdx
  call rt_alloc32
  mov qword ptr [rbp-11824], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-552]
  mov rdx, [rbp-11824]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-11816]
  mov rdx, [rbp-11824]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-11832], rdx
  call rt_alloc32
  mov qword ptr [rbp-11840], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-472]
  mov rdx, [rbp-11840]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-11832]
  mov rdx, [rbp-11840]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-11848], rdx
  call rt_alloc32
  mov qword ptr [rbp-11856], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-392]
  mov rdx, [rbp-11856]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-11848]
  mov rdx, [rbp-11856]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-11864], rdx
  call rt_alloc32
  mov qword ptr [rbp-11872], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-312]
  mov rdx, [rbp-11872]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-11864]
  mov rdx, [rbp-11872]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-11880], rdx
  call rt_alloc32
  mov qword ptr [rbp-11888], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-272]
  mov rdx, [rbp-11888]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-11880]
  mov rdx, [rbp-11888]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-11896], rdx
  call rt_alloc32
  mov qword ptr [rbp-11904], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-208]
  mov rdx, [rbp-11904]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-11896]
  mov rdx, [rbp-11904]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-11912], rdx
  call rt_alloc32
  mov qword ptr [rbp-11920], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-152]
  mov rdx, [rbp-11920]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-11912]
  mov rdx, [rbp-11920]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-11928], rdx
  call rt_alloc32
  mov qword ptr [rbp-11936], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-120]
  mov rdx, [rbp-11936]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-11928]
  mov rdx, [rbp-11936]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-11944], rdx
  call rt_alloc32
  mov qword ptr [rbp-11952], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-88]
  mov rdx, [rbp-11952]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-11944]
  mov rdx, [rbp-11952]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-11960], rax
  mov rdi, [rbp-16]
  mov rsi, [rbp-24]
  mov rdx, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Target_x46_Native_x46_Abi_x46_rtFunc
.globl vuna_Vuna_x46_Target_x46_Native_x46_ObsRuntime_x46_obsRuntimeFuncs
vuna_Vuna_x46_Target_x46_Native_x46_ObsRuntime_x46_obsRuntimeFuncs:
  push rbp
  mov rbp, rsp
  sub rsp, 448
  mov qword ptr [rbp-8], 0
  mov rax, [rip + rt_caf_Vuna_x46_Target_x46_Native_x46_ObsRuntime_x46_obsWriteFn]
  mov qword ptr [rbp-16], rax
  mov rax, [rip + rt_caf_Vuna_x46_Target_x46_Native_x46_ObsRuntime_x46_obsEscFn]
  mov qword ptr [rbp-24], rax
  mov rax, [rip + rt_caf_Vuna_x46_Target_x46_Native_x46_ObsRuntime_x46_obsNamePutFn]
  mov qword ptr [rbp-32], rax
  mov rax, [rip + rt_caf_Vuna_x46_Target_x46_Native_x46_ObsRuntime_x46_obsLevelFn]
  mov qword ptr [rbp-40], rax
  mov rax, [rip + rt_caf_Vuna_x46_Target_x46_Native_x46_ObsRuntime_x46_obsPathFn]
  mov qword ptr [rbp-48], rax
  mov rax, [rip + rt_caf_Vuna_x46_Target_x46_Native_x46_ObsRuntime_x46_obsMetaFn]
  mov qword ptr [rbp-56], rax
  mov rax, [rip + rt_caf_Vuna_x46_Target_x46_Native_x46_ObsRuntime_x46_obsSinkFn]
  mov qword ptr [rbp-64], rax
  mov rax, [rip + rt_caf_Vuna_x46_Target_x46_Native_x46_ObsRuntime_x46_obsMarkFn]
  mov qword ptr [rbp-72], rax
  mov rax, [rip + rt_caf_Vuna_x46_Target_x46_Native_x46_ObsRuntime_x46_obsCounterFn]
  mov qword ptr [rbp-80], rax
  mov rax, [rip + rt_caf_Vuna_x46_Target_x46_Native_x46_ObsRuntime_x46_obsSpanBeginFn]
  mov qword ptr [rbp-88], rax
  mov rax, [rip + rt_caf_Vuna_x46_Target_x46_Native_x46_ObsRuntime_x46_obsSpanEndFn]
  mov qword ptr [rbp-96], rax
  mov rax, [rip + rt_caf_Vuna_x46_Target_x46_Native_x46_ObsRuntime_x46_obsSpanFn]
  mov qword ptr [rbp-104], rax
  mov rax, [rip + rt_caf_Vuna_x46_Target_x46_Native_x46_ObsRuntime_x46_obsSpanLabFn]
  mov qword ptr [rbp-112], rax
  mov rax, [rip + rt_caf_Vuna_x46_Target_x46_Native_x46_ObsRuntime_x46_obsHexFn]
  mov qword ptr [rbp-120], rax
  mov rax, [rip + rt_caf_Vuna_x46_Target_x46_Native_x46_ObsRuntime_x46_obsMemNaFn]
  mov qword ptr [rbp-128], rax
  mov rax, [rip + rt_caf_Vuna_x46_Target_x46_Native_x46_ObsRuntime_x46_obsSigprofFn]
  mov qword ptr [rbp-136], rax
  mov rax, [rip + rt_caf_Vuna_x46_Target_x46_Native_x46_ObsRuntime_x46_obsSampleStartFn]
  mov qword ptr [rbp-144], rax
  mov rax, [rip + rt_caf_Vuna_x46_Target_x46_Native_x46_ObsRuntime_x46_obsSampleStopFn]
  mov qword ptr [rbp-152], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-160], rax
  call rt_alloc32
  mov qword ptr [rbp-168], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-152]
  mov rdx, [rbp-168]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-160]
  mov rdx, [rbp-168]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-176], rdx
  call rt_alloc32
  mov qword ptr [rbp-184], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-144]
  mov rdx, [rbp-184]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-176]
  mov rdx, [rbp-184]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-192], rdx
  call rt_alloc32
  mov qword ptr [rbp-200], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-136]
  mov rdx, [rbp-200]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-192]
  mov rdx, [rbp-200]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-208], rdx
  call rt_alloc32
  mov qword ptr [rbp-216], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-128]
  mov rdx, [rbp-216]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-208]
  mov rdx, [rbp-216]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-224], rdx
  call rt_alloc32
  mov qword ptr [rbp-232], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-120]
  mov rdx, [rbp-232]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-224]
  mov rdx, [rbp-232]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-240], rdx
  call rt_alloc32
  mov qword ptr [rbp-248], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-112]
  mov rdx, [rbp-248]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-240]
  mov rdx, [rbp-248]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-256], rdx
  call rt_alloc32
  mov qword ptr [rbp-264], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-104]
  mov rdx, [rbp-264]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-256]
  mov rdx, [rbp-264]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-272], rdx
  call rt_alloc32
  mov qword ptr [rbp-280], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-96]
  mov rdx, [rbp-280]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-272]
  mov rdx, [rbp-280]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-288], rdx
  call rt_alloc32
  mov qword ptr [rbp-296], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-88]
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
  mov rax, [rbp-80]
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
  mov rax, [rbp-72]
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
  mov rax, [rbp-64]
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
  mov rax, [rbp-56]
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
  mov rax, [rbp-48]
  mov rdx, [rbp-376]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-368]
  mov rdx, [rbp-376]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-384], rdx
  call rt_alloc32
  mov qword ptr [rbp-392], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-40]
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
  mov rax, [rbp-32]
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
  mov rax, [rbp-24]
  mov rdx, [rbp-424]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-416]
  mov rdx, [rbp-424]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-432], rdx
  call rt_alloc32
  mov qword ptr [rbp-440], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-16]
  mov rdx, [rbp-440]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-432]
  mov rdx, [rbp-440]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.section .note.GNU-stack,"",@progbits
