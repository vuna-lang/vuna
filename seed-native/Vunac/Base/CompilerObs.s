.intel_syntax noprefix
.section .rodata
.Llit_0:
  .quad 10
  .ascii "vuna.phase"
.Llit_1:
  .quad 8
  .ascii "vuna.def"
.section .text
.globl vuna_Vunac_x46_Base_x46_CompilerObs_x46_obsLevel
vuna_Vunac_x46_Base_x46_CompilerObs_x46_obsLevel:
  mov rax, 1171
  mov [rip + rt_alloc_owner], rax
  push rbp
  mov rbp, rsp
  sub rsp, 16
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .p2align 4
  .L0:
  mov rdi, [rbp-16]
  mov rsp, rbp
  pop rbp
  jmp rt_obs_level
.globl vuna_Vunac_x46_Base_x46_CompilerObs_x46_obsCounter
vuna_Vunac_x46_Base_x46_CompilerObs_x46_obsCounter:
  mov rax, 1172
  mov [rip + rt_alloc_owner], rax
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .p2align 4
  .L1:
  mov rdi, [rbp-16]
  mov rsi, [rbp-24]
  mov rsp, rbp
  pop rbp
  jmp rt_obs_counter
.globl vuna_Vunac_x46_Base_x46_CompilerObs_x46_obsMark
vuna_Vunac_x46_Base_x46_CompilerObs_x46_obsMark:
  mov rax, 1173
  mov [rip + rt_alloc_owner], rax
  push rbp
  mov rbp, rsp
  sub rsp, 16
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .p2align 4
  .L2:
  mov rdi, [rbp-16]
  mov rsp, rbp
  pop rbp
  jmp rt_obs_mark
.globl vuna_Vunac_x46_Base_x46_CompilerObs_x46_obsSpan
vuna_Vunac_x46_Base_x46_CompilerObs_x46_obsSpan:
  mov rax, 1174
  mov [rip + rt_alloc_owner], rax
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  .p2align 4
  .L3:
  mov rdi, [rbp-16]
  mov rsi, [rbp-24]
  mov rdx, [rbp-32]
  mov rsp, rbp
  pop rbp
  jmp rt_obs_span_run
.globl vuna_Vunac_x46_Base_x46_CompilerObs_x46_obsSpanEff_lam5
vuna_Vunac_x46_Base_x46_CompilerObs_x46_obsSpanEff_lam5:
  push rbp
  mov rbp, rsp
  sub rsp, 64
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-24], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov rax, rsi
  mov qword ptr [rbp-40], rdx
  mov rax, [rbp-16]
  mov qword ptr [rbp-48], rax
  call rt_alloc32
  mov qword ptr [rbp-56], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-40]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-48]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Base_x46_CompilerObs_x46_obsSpanEff_lam9
vuna_Vunac_x46_Base_x46_CompilerObs_x46_obsSpanEff_lam9:
  push rbp
  mov rbp, rsp
  sub rsp, 64
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-24], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov rax, rsi
  mov qword ptr [rbp-40], rdx
  mov rax, [rbp-16]
  mov qword ptr [rbp-48], rax
  call rt_alloc32
  mov qword ptr [rbp-56], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-40]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-48]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Base_x46_CompilerObs_x46_obsSpanEff_lam8
vuna_Vunac_x46_Base_x46_CompilerObs_x46_obsSpanEff_lam8:
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-16], rsi
  call rt_alloc32
  mov qword ptr [rbp-24], rax
  lea rax, [rip + vuna_Vunac_x46_Base_x46_CompilerObs_x46_obsSpanEff_lam9]
  mov rdx, [rbp-24]
  mov qword ptr [rdx], rax
  mov qword ptr [rdx+8], 2
  mov rax, [rbp-16]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Base_x46_CompilerObs_x46_obsSpanEff_lam7
vuna_Vunac_x46_Base_x46_CompilerObs_x46_obsSpanEff_lam7:
  push rbp
  mov rbp, rsp
  sub rsp, 96
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-32], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov rax, [rdi+24]
  mov qword ptr [rbp-24], rax
  mov rax, rsi
  mov qword ptr [rbp-40], rdx
  lea rax, [rip + vuna_static_vuna_gv_Base_x46_Effect_x46_Core_x46_finally_2]
  lea rax, [rip + vuna_static_vuna_Vunac_x46_Base_x46_CompilerObs_x46_obsSpanEff_lam8_1]
  mov qword ptr [rbp-56], rax
  mov rdi, [rbp-24]
  call rt_obs_span_end
  mov qword ptr [rbp-64], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-80], rax
  mov rsi, rax
  mov rdi, [rbp-72]
  mov r11, [rdi]
  call r11
  mov qword ptr [rbp-88], rax
  mov rdi, [rbp-16]
  mov rsi, rax
  call vuna_Base_x46_Effect_x46_Core_x46_finally
  mov qword ptr [rbp-96], rax
  mov rdi, rax
  mov rsi, [rbp-40]
  mov rsp, rbp
  pop rbp
  jmp rt_m_run_eff
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Base_x46_CompilerObs_x46_obsSpanEff_lam6
vuna_Vunac_x46_Base_x46_CompilerObs_x46_obsSpanEff_lam6:
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov qword ptr [rbp-24], rsi
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-32], rax
  lea rax, [rip + vuna_Vunac_x46_Base_x46_CompilerObs_x46_obsSpanEff_lam7]
  mov rdx, [rbp-32]
  mov qword ptr [rdx], rax
  mov qword ptr [rdx+8], 2
  mov rax, [rbp-16]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-24]
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Base_x46_CompilerObs_x46_obsSpanEff_lam11
vuna_Vunac_x46_Base_x46_CompilerObs_x46_obsSpanEff_lam11:
  push rbp
  mov rbp, rsp
  sub rsp, 96
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-96], 0
  mov qword ptr [rbp-64], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov rax, [rdi+24]
  mov qword ptr [rbp-24], rax
  mov rax, [rdi+32]
  mov qword ptr [rbp-32], rax
  mov qword ptr [rbp-40], rsi
  mov rax, [rbp-16]
  mov qword ptr [rbp-48], rax
  mov rax, rsi
  mov qword ptr [rbp-56], rax
  mov rsi, rax
  mov rdi, [rbp-48]
  mov r11, [rdi]
  call r11
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-80], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-88], rax
  mov rax, [rbp-72]
  mov rax, [rax+8]
  cmp rax, 2
  jne .L12
  mov rsi, [rbp-80]
  mov rdx, [rbp-88]
  mov rdi, [rbp-72]
  mov r11, [rdi]
  call r11
  jmp .L13
  .L12:
  mov rax, [rbp-88]
  push rax
  mov rax, [rbp-80]
  push rax
  mov rdx, rsp
  mov rsi, 2
  mov rdi, [rbp-72]
  call rt_apply
  add rsp, 16
  .L13:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Base_x46_CompilerObs_x46_obsSpanEff_lam10
vuna_Vunac_x46_Base_x46_CompilerObs_x46_obsSpanEff_lam10:
  push rbp
  mov rbp, rsp
  sub rsp, 80
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-80], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov rax, [rdi+24]
  mov qword ptr [rbp-24], rax
  mov qword ptr [rbp-32], rsi
  mov qword ptr [rbp-40], rdx
  mov rax, [rbp-16]
  mov qword ptr [rbp-48], rax
  mov rax, rsi
  mov qword ptr [rbp-56], rax
  mov rdi, 40
  call rt_alloc_fast
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-64], rax
  lea rax, [rip + vuna_Vunac_x46_Base_x46_CompilerObs_x46_obsSpanEff_lam11]
  mov rdx, [rbp-64]
  mov qword ptr [rdx], rax
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-24]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-32]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-40]
  mov qword ptr [rdx+32], rax
  mov rax, rdx
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-48]
  mov rax, [rax+8]
  cmp rax, 2
  jne .L14
  mov rsi, [rbp-56]
  mov rdx, [rbp-72]
  mov rdi, [rbp-48]
  mov r11, [rdi]
  call r11
  jmp .L15
  .L14:
  mov rax, [rbp-72]
  push rax
  mov rax, [rbp-56]
  push rax
  mov rdx, rsp
  mov rsi, 2
  mov rdi, [rbp-48]
  call rt_apply
  add rsp, 16
  .L15:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Base_x46_CompilerObs_x46_obsSpanEff
vuna_Vunac_x46_Base_x46_CompilerObs_x46_obsSpanEff:
  mov rax, 1175
  mov [rip + rt_alloc_owner], rax
  push rbp
  mov rbp, rsp
  sub rsp, 80
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  .L4:
  mov rdi, [rbp-16]
  mov rsi, [rbp-24]
  call rt_obs_span_begin
  mov qword ptr [rbp-40], rax
  call rt_alloc32
  mov qword ptr [rbp-48], rax
  lea rax, [rip + vuna_Vunac_x46_Base_x46_CompilerObs_x46_obsSpanEff_lam5]
  mov rdx, [rbp-48]
  mov qword ptr [rdx], rax
  mov qword ptr [rdx+8], 2
  mov rax, [rbp-40]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-56], rdx
  call rt_alloc32
  mov qword ptr [rbp-64], rax
  lea rax, [rip + vuna_Vunac_x46_Base_x46_CompilerObs_x46_obsSpanEff_lam6]
  mov rdx, [rbp-64]
  mov qword ptr [rdx], rax
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-32]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-72], rdx
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-80], rax
  lea rax, [rip + vuna_Vunac_x46_Base_x46_CompilerObs_x46_obsSpanEff_lam10]
  mov rdx, [rbp-80]
  mov qword ptr [rdx], rax
  mov qword ptr [rdx+8], 2
  mov rax, [rbp-56]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-72]
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Base_x46_CompilerObs_x46_obsSampleStart
vuna_Vunac_x46_Base_x46_CompilerObs_x46_obsSampleStart:
  mov rax, 1176
  mov [rip + rt_alloc_owner], rax
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .p2align 4
  .L16:
  mov rdi, [rbp-16]
  mov rsi, [rbp-24]
  mov rsp, rbp
  pop rbp
  jmp rt_obs_sample_start
.globl vuna_Vunac_x46_Base_x46_CompilerObs_x46_obsSampleStop
vuna_Vunac_x46_Base_x46_CompilerObs_x46_obsSampleStop:
  mov rax, 1177
  mov [rip + rt_alloc_owner], rax
  push rbp
  mov rbp, rsp
  sub rsp, 16
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .p2align 4
  .L17:
  mov rdi, [rbp-16]
  mov rsp, rbp
  pop rbp
  jmp rt_obs_sample_stop
.globl vuna_Vunac_x46_Base_x46_CompilerObs_x46_obsCheck
vuna_Vunac_x46_Base_x46_CompilerObs_x46_obsCheck:
  mov rax, 1178
  mov [rip + rt_alloc_owner], rax
  push rbp
  mov rbp, rsp
  sub rsp, 48
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .p2align 4
  .L18:
  mov rax, [rbp-16]
  mov qword ptr [rbp-32], rax
  lea rax, [rip + .Llit_0]
  mov qword ptr [rbp-40], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-48], rax
  mov rdi, [rbp-32]
  mov rsi, [rbp-40]
  mov rdx, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vunac_x46_Base_x46_CompilerObs_x46_obsSpan
.globl vuna_Vunac_x46_Base_x46_CompilerObs_x46_obsPure
vuna_Vunac_x46_Base_x46_CompilerObs_x46_obsPure:
  mov rax, 1179
  mov [rip + rt_alloc_owner], rax
  push rbp
  mov rbp, rsp
  sub rsp, 48
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .p2align 4
  .L19:
  mov rax, [rbp-16]
  mov qword ptr [rbp-32], rax
  lea rax, [rip + .Llit_0]
  mov qword ptr [rbp-40], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-48], rax
  mov rdi, [rbp-32]
  mov rsi, [rbp-40]
  mov rdx, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vunac_x46_Base_x46_CompilerObs_x46_obsSpan
.globl vuna_Vunac_x46_Base_x46_CompilerObs_x46_obsCountAt
vuna_Vunac_x46_Base_x46_CompilerObs_x46_obsCountAt:
  mov rax, 1180
  mov [rip + rt_alloc_owner], rax
  push rbp
  mov rbp, rsp
  sub rsp, 48
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  .L20:
  mov rdi, 0
  call vuna_Vunac_x46_Base_x46_CompilerObs_x46_obsLevel
  mov qword ptr [rbp-40], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-48], rax
  mov rdi, [rbp-40]
  mov rsi, rax
  call rt_ge_int
  test rax, rax
  je .L21
  mov rdi, [rbp-24]
  mov rsi, [rbp-32]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vunac_x46_Base_x46_CompilerObs_x46_obsCounter
  .L21:
  mov rax, 0
  .L22:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Base_x46_CompilerObs_x46_obsDefCheckAt_lam26
vuna_Vunac_x46_Base_x46_CompilerObs_x46_obsDefCheckAt_lam26:
  push rbp
  mov rbp, rsp
  sub rsp, 48
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-48], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rax
  mov rax, rsi
  mov qword ptr [rbp-40], rax
  mov rax, [rbp-32]
  mov rax, [rax+8]
  cmp rax, 1
  jne .L27
  mov rsi, [rbp-40]
  mov rdi, [rbp-32]
  mov r11, [rdi]
  mov rsp, rbp
  pop rbp
  jmp r11
  .L27:
  sub rsp, 8
  mov rax, [rbp-40]
  push rax
  mov rdx, rsp
  mov rsi, 1
  mov rdi, [rbp-32]
  call rt_apply
  add rsp, 16
  .L28:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Base_x46_CompilerObs_x46_obsDefCheckAt
vuna_Vunac_x46_Base_x46_CompilerObs_x46_obsDefCheckAt:
  mov rax, 1181
  mov [rip + rt_alloc_owner], rax
  push rbp
  mov rbp, rsp
  sub rsp, 112
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  mov qword ptr [rbp-40], rcx
  .L23:
  mov rdi, 0
  call vuna_Vunac_x46_Base_x46_CompilerObs_x46_obsLevel
  mov qword ptr [rbp-48], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-56], rax
  mov rdi, [rbp-48]
  mov rsi, rax
  call rt_ge_int
  test rax, rax
  je .L24
  mov rax, [rbp-24]
  mov qword ptr [rbp-64], rax
  lea rax, [rip + .Llit_1]
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-80], rax
  call rt_alloc32
  mov qword ptr [rbp-88], rax
  lea rax, [rip + vuna_Vunac_x46_Base_x46_CompilerObs_x46_obsDefCheckAt_lam26]
  mov rdx, [rbp-88]
  mov qword ptr [rdx], rax
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-40]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-96], rax
  mov rdi, [rbp-64]
  mov rsi, [rbp-72]
  mov rdx, [rbp-80]
  mov rcx, rax
  mov rsp, rbp
  pop rbp
  jmp rt_obs_span_lab_run
  .L24:
  mov rax, [rbp-40]
  mov qword ptr [rbp-104], rax
  mov rax, 0
  mov qword ptr [rbp-112], rax
  mov rax, [rbp-104]
  mov rax, [rax+8]
  cmp rax, 1
  jne .L29
  mov rsi, [rbp-112]
  mov rdi, [rbp-104]
  mov r11, [rdi]
  mov rsp, rbp
  pop rbp
  jmp r11
  .L29:
  sub rsp, 8
  mov rax, [rbp-112]
  push rax
  mov rdx, rsp
  mov rsi, 1
  mov rdi, [rbp-104]
  call rt_apply
  add rsp, 16
  .L30:
  .L25:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Base_x46_CompilerObs_x46_obsDefCheck
vuna_Vunac_x46_Base_x46_CompilerObs_x46_obsDefCheck:
  mov rax, 1182
  mov [rip + rt_alloc_owner], rax
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  .p2align 4
  .L31:
  mov rdi, 2
  mov rsi, [rbp-16]
  mov rdx, [rbp-24]
  mov rcx, [rbp-32]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vunac_x46_Base_x46_CompilerObs_x46_obsDefCheckAt
.globl vuna_Vunac_x46_Base_x46_CompilerObs_x46_obsMarkEff_lam34
vuna_Vunac_x46_Base_x46_CompilerObs_x46_obsMarkEff_lam34:
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-24], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov rax, rsi
  mov rdi, [rbp-16]
  call vuna_Vunac_x46_Base_x46_CompilerObs_x46_obsMark
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Base_x46_CompilerObs_x46_obsMarkEff_lam33
vuna_Vunac_x46_Base_x46_CompilerObs_x46_obsMarkEff_lam33:
  push rbp
  mov rbp, rsp
  sub rsp, 64
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-24], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov rax, rsi
  mov qword ptr [rbp-32], rdx
  lea rax, [rip + vuna_static_vuna_gv_Core_x46_effPrim_1]
  call rt_alloc32
  mov qword ptr [rbp-48], rax
  lea rax, [rip + vuna_Vunac_x46_Base_x46_CompilerObs_x46_obsMarkEff_lam34]
  mov rdx, [rbp-48]
  mov qword ptr [rdx], rax
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-16]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-56], rax
  mov rdi, rax
  call vuna_Core_x46_effPrim
  mov qword ptr [rbp-64], rax
  mov rdi, rax
  mov rsi, [rbp-32]
  mov rsp, rbp
  pop rbp
  jmp rt_m_run_eff
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Base_x46_CompilerObs_x46_obsMarkEff
vuna_Vunac_x46_Base_x46_CompilerObs_x46_obsMarkEff:
  mov rax, 1183
  mov [rip + rt_alloc_owner], rax
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .p2align 4
  .L32:
  call rt_alloc32
  mov qword ptr [rbp-24], rax
  lea rax, [rip + vuna_Vunac_x46_Base_x46_CompilerObs_x46_obsMarkEff_lam33]
  mov rdx, [rbp-24]
  mov qword ptr [rdx], rax
  mov qword ptr [rdx+8], 2
  mov rax, [rbp-16]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Base_x46_CompilerObs_x46_obsCountEff_lam37
vuna_Vunac_x46_Base_x46_CompilerObs_x46_obsCountEff_lam37:
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-32], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov rax, [rdi+24]
  mov qword ptr [rbp-24], rax
  mov rax, rsi
  mov rdi, [rbp-16]
  mov rsi, [rbp-24]
  call vuna_Vunac_x46_Base_x46_CompilerObs_x46_obsCounter
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Base_x46_CompilerObs_x46_obsCountEff_lam36
vuna_Vunac_x46_Base_x46_CompilerObs_x46_obsCountEff_lam36:
  push rbp
  mov rbp, rsp
  sub rsp, 80
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-80], 0
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-32], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov rax, [rdi+24]
  mov qword ptr [rbp-24], rax
  mov rax, rsi
  mov qword ptr [rbp-40], rdx
  lea rax, [rip + vuna_static_vuna_gv_Core_x46_effPrim_1]
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-56], rax
  lea rax, [rip + vuna_Vunac_x46_Base_x46_CompilerObs_x46_obsCountEff_lam37]
  mov rdx, [rbp-56]
  mov qword ptr [rdx], rax
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-16]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-24]
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  mov qword ptr [rbp-64], rax
  mov rdi, rax
  call vuna_Core_x46_effPrim
  mov qword ptr [rbp-72], rax
  mov rdi, rax
  mov rsi, [rbp-40]
  mov rsp, rbp
  pop rbp
  jmp rt_m_run_eff
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Base_x46_CompilerObs_x46_obsCountEff
vuna_Vunac_x46_Base_x46_CompilerObs_x46_obsCountEff:
  mov rax, 1184
  mov [rip + rt_alloc_owner], rax
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L35:
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-32], rax
  lea rax, [rip + vuna_Vunac_x46_Base_x46_CompilerObs_x46_obsCountEff_lam36]
  mov rdx, [rbp-32]
  mov qword ptr [rdx], rax
  mov qword ptr [rdx+8], 2
  mov rax, [rbp-16]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-24]
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_gv_Vunac_x46_Base_x46_CompilerObs_x46_obsSpanEff
vuna_gv_Vunac_x46_Base_x46_CompilerObs_x46_obsSpanEff:
  mov rdi, rsi
  mov rsi, rdx
  mov rdx, rcx
  jmp vuna_Vunac_x46_Base_x46_CompilerObs_x46_obsSpanEff
.section .note.GNU-stack,"",@progbits
