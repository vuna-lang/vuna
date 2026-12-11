.intel_syntax noprefix
.section .rodata
.p2align 3
.Lnat_max:
.quad 0x7fffffffffffffff
.Llit_0:
  .quad 10
  .ascii "vuna.phase"
.Llit_1:
  .quad 8
  .ascii "vuna.def"
.section .text
.globl vuna_Vunac_x46_Base_x46_CompilerObs_x46_obsCounter
vuna_Vunac_x46_Base_x46_CompilerObs_x46_obsCounter:
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .p2align 4
  .L0:
  mov rdi, [rbp-16]
  mov rsi, [rbp-24]
  mov rsp, rbp
  pop rbp
  jmp rt_obs_counter
.globl vuna_Vunac_x46_Base_x46_CompilerObs_x46_obsSpan
vuna_Vunac_x46_Base_x46_CompilerObs_x46_obsSpan:
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  .p2align 4
  .L1:
  mov rdi, [rbp-16]
  mov rsi, [rbp-24]
  mov rdx, [rbp-32]
  mov rsp, rbp
  pop rbp
  jmp rt_obs_span_run
.globl vuna_Vunac_x46_Base_x46_CompilerObs_x46_obsSpanEff_lam3
vuna_Vunac_x46_Base_x46_CompilerObs_x46_obsSpanEff_lam3:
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
.globl vuna_Vunac_x46_Base_x46_CompilerObs_x46_obsSpanEff_lam7
vuna_Vunac_x46_Base_x46_CompilerObs_x46_obsSpanEff_lam7:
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
.globl vuna_Vunac_x46_Base_x46_CompilerObs_x46_obsSpanEff_lam6
vuna_Vunac_x46_Base_x46_CompilerObs_x46_obsSpanEff_lam6:
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-16], rsi
  call rt_alloc32
  mov qword ptr [rbp-24], rax
  lea rax, [rip + vuna_Vunac_x46_Base_x46_CompilerObs_x46_obsSpanEff_lam7]
  mov rdx, [rbp-24]
  mov qword ptr [rdx], rax
  mov qword ptr [rdx+8], 2
  mov rax, [rbp-16]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Base_x46_CompilerObs_x46_obsSpanEff_lam5
vuna_Vunac_x46_Base_x46_CompilerObs_x46_obsSpanEff_lam5:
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
  lea rax, [rip + vuna_static_vuna_Vunac_x46_Base_x46_CompilerObs_x46_obsSpanEff_lam6_1]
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
.globl vuna_Vunac_x46_Base_x46_CompilerObs_x46_obsSpanEff_lam4
vuna_Vunac_x46_Base_x46_CompilerObs_x46_obsSpanEff_lam4:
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
  lea rax, [rip + vuna_Vunac_x46_Base_x46_CompilerObs_x46_obsSpanEff_lam5]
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
.globl vuna_Vunac_x46_Base_x46_CompilerObs_x46_obsSpanEff_lam9
vuna_Vunac_x46_Base_x46_CompilerObs_x46_obsSpanEff_lam9:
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
  jne .L10
  mov rsi, [rbp-80]
  mov rdx, [rbp-88]
  mov rdi, [rbp-72]
  mov r11, [rdi]
  call r11
  jmp .L11
  .L10:
  mov rax, [rbp-88]
  push rax
  mov rax, [rbp-80]
  push rax
  mov rdx, rsp
  mov rsi, 2
  mov rdi, [rbp-72]
  call rt_apply
  add rsp, 16
  .L11:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Base_x46_CompilerObs_x46_obsSpanEff_lam8
vuna_Vunac_x46_Base_x46_CompilerObs_x46_obsSpanEff_lam8:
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
  lea rax, [rip + vuna_Vunac_x46_Base_x46_CompilerObs_x46_obsSpanEff_lam9]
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
  jne .L12
  mov rsi, [rbp-56]
  mov rdx, [rbp-72]
  mov rdi, [rbp-48]
  mov r11, [rdi]
  call r11
  jmp .L13
  .L12:
  mov rax, [rbp-72]
  push rax
  mov rax, [rbp-56]
  push rax
  mov rdx, rsp
  mov rsi, 2
  mov rdi, [rbp-48]
  call rt_apply
  add rsp, 16
  .L13:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Base_x46_CompilerObs_x46_obsSpanEff
vuna_Vunac_x46_Base_x46_CompilerObs_x46_obsSpanEff:
  push rbp
  mov rbp, rsp
  sub rsp, 80
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  .L2:
  mov rdi, [rbp-16]
  mov rsi, [rbp-24]
  call rt_obs_span_begin
  mov qword ptr [rbp-40], rax
  call rt_alloc32
  mov qword ptr [rbp-48], rax
  lea rax, [rip + vuna_Vunac_x46_Base_x46_CompilerObs_x46_obsSpanEff_lam3]
  mov rdx, [rbp-48]
  mov qword ptr [rdx], rax
  mov qword ptr [rdx+8], 2
  mov rax, [rbp-40]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-56], rdx
  call rt_alloc32
  mov qword ptr [rbp-64], rax
  lea rax, [rip + vuna_Vunac_x46_Base_x46_CompilerObs_x46_obsSpanEff_lam4]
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
  lea rax, [rip + vuna_Vunac_x46_Base_x46_CompilerObs_x46_obsSpanEff_lam8]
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
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .p2align 4
  .L14:
  mov rdi, [rbp-16]
  mov rsi, [rbp-24]
  mov rsp, rbp
  pop rbp
  jmp rt_obs_sample_start
.globl vuna_Vunac_x46_Base_x46_CompilerObs_x46_obsSampleStop
vuna_Vunac_x46_Base_x46_CompilerObs_x46_obsSampleStop:
  push rbp
  mov rbp, rsp
  sub rsp, 16
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .p2align 4
  .L15:
  mov rdi, [rbp-16]
  mov rsp, rbp
  pop rbp
  jmp rt_obs_sample_stop
.globl vuna_Vunac_x46_Base_x46_CompilerObs_x46_obsCheck
vuna_Vunac_x46_Base_x46_CompilerObs_x46_obsCheck:
  push rbp
  mov rbp, rsp
  sub rsp, 48
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .p2align 4
  .L16:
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
  jmp rt_obs_span_run
.globl vuna_Vunac_x46_Base_x46_CompilerObs_x46_obsPure
vuna_Vunac_x46_Base_x46_CompilerObs_x46_obsPure:
  push rbp
  mov rbp, rsp
  sub rsp, 48
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .p2align 4
  .L17:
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
  jmp rt_obs_span_run
.globl vuna_Vunac_x46_Base_x46_CompilerObs_x46_obsCountAt
vuna_Vunac_x46_Base_x46_CompilerObs_x46_obsCountAt:
  push rbp
  mov rbp, rsp
  sub rsp, 48
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  .L18:
  mov rdi, 0
  call rt_obs_level
  mov qword ptr [rbp-40], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-48], rax
  mov rdi, [rbp-40]
  mov rsi, rax
  call rt_ge_int
  test rax, rax
  je .L19
  mov rdi, [rbp-24]
  mov rsi, [rbp-32]
  mov rsp, rbp
  pop rbp
  jmp rt_obs_counter
  .L19:
  mov rax, 0
  .L20:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Base_x46_CompilerObs_x46_obsDefCheckAt_lam24
vuna_Vunac_x46_Base_x46_CompilerObs_x46_obsDefCheckAt_lam24:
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
  jne .L25
  mov rsi, [rbp-40]
  mov rdi, [rbp-32]
  mov r11, [rdi]
  mov rsp, rbp
  pop rbp
  jmp r11
  .L25:
  sub rsp, 8
  mov rax, [rbp-40]
  push rax
  mov rdx, rsp
  mov rsi, 1
  mov rdi, [rbp-32]
  call rt_apply
  add rsp, 16
  .L26:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Base_x46_CompilerObs_x46_obsDefCheckAt
vuna_Vunac_x46_Base_x46_CompilerObs_x46_obsDefCheckAt:
  push rbp
  mov rbp, rsp
  sub rsp, 112
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  mov qword ptr [rbp-40], rcx
  .L21:
  mov rdi, 0
  call rt_obs_level
  mov qword ptr [rbp-48], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-56], rax
  mov rdi, [rbp-48]
  mov rsi, rax
  call rt_ge_int
  test rax, rax
  je .L22
  mov rax, [rbp-24]
  mov qword ptr [rbp-64], rax
  lea rax, [rip + .Llit_1]
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-80], rax
  call rt_alloc32
  mov qword ptr [rbp-88], rax
  lea rax, [rip + vuna_Vunac_x46_Base_x46_CompilerObs_x46_obsDefCheckAt_lam24]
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
  .L22:
  mov rax, [rbp-40]
  mov qword ptr [rbp-104], rax
  mov rax, 0
  mov qword ptr [rbp-112], rax
  mov rax, [rbp-104]
  mov rax, [rax+8]
  cmp rax, 1
  jne .L27
  mov rsi, [rbp-112]
  mov rdi, [rbp-104]
  mov r11, [rdi]
  mov rsp, rbp
  pop rbp
  jmp r11
  .L27:
  sub rsp, 8
  mov rax, [rbp-112]
  push rax
  mov rdx, rsp
  mov rsi, 1
  mov rdi, [rbp-104]
  call rt_apply
  add rsp, 16
  .L28:
  .L23:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Base_x46_CompilerObs_x46_obsDefCheck
vuna_Vunac_x46_Base_x46_CompilerObs_x46_obsDefCheck:
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  .p2align 4
  .L29:
  mov rdi, 2
  mov rsi, [rbp-16]
  mov rdx, [rbp-24]
  mov rcx, [rbp-32]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vunac_x46_Base_x46_CompilerObs_x46_obsDefCheckAt
.globl vuna_Vunac_x46_Base_x46_CompilerObs_x46_obsMarkEff_lam32
vuna_Vunac_x46_Base_x46_CompilerObs_x46_obsMarkEff_lam32:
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
  call rt_obs_mark
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Base_x46_CompilerObs_x46_obsMarkEff_lam31
vuna_Vunac_x46_Base_x46_CompilerObs_x46_obsMarkEff_lam31:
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
  lea rax, [rip + vuna_Vunac_x46_Base_x46_CompilerObs_x46_obsMarkEff_lam32]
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
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .p2align 4
  .L30:
  call rt_alloc32
  mov qword ptr [rbp-24], rax
  lea rax, [rip + vuna_Vunac_x46_Base_x46_CompilerObs_x46_obsMarkEff_lam31]
  mov rdx, [rbp-24]
  mov qword ptr [rdx], rax
  mov qword ptr [rdx+8], 2
  mov rax, [rbp-16]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Base_x46_CompilerObs_x46_obsCountEff_lam35
vuna_Vunac_x46_Base_x46_CompilerObs_x46_obsCountEff_lam35:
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
  call rt_obs_counter
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Base_x46_CompilerObs_x46_obsCountEff_lam34
vuna_Vunac_x46_Base_x46_CompilerObs_x46_obsCountEff_lam34:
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
  lea rax, [rip + vuna_Vunac_x46_Base_x46_CompilerObs_x46_obsCountEff_lam35]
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
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L33:
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-32], rax
  lea rax, [rip + vuna_Vunac_x46_Base_x46_CompilerObs_x46_obsCountEff_lam34]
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
