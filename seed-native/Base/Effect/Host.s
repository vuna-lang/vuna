.intel_syntax noprefix
.section .text
.globl vuna_Base_x46_Effect_x46_Host_x46_runHost
vuna_Base_x46_Effect_x46_Host_x46_runHost:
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
  jmp vuna_Core_x46_runEff
.globl vuna_Base_x46_Effect_x46_Host_x46_hostSync
vuna_Base_x46_Effect_x46_Host_x46_hostSync:
  push rbp
  mov rbp, rsp
  sub rsp, 48
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L1:
  mov rax, [rip + rt_caf_Core_x46_effThunk]
  mov qword ptr [rbp-24], rax
  mov rdi, [rbp-16]
  call vuna_Base_x46_Effect_x46_Core_x46_dropEffHead
  mov qword ptr [rbp-32], rax
  mov rax, [rbp-24]
  mov rax, [rax+8]
  cmp rax, 1
  jne .L2
  mov rsi, [rbp-32]
  mov rdi, [rbp-24]
  mov r11, [rdi]
  call r11
  jmp .L3
  .L2:
  sub rsp, 8
  mov rax, [rbp-32]
  push rax
  mov rdx, rsp
  mov rsi, 1
  mov rdi, [rbp-24]
  call rt_apply
  add rsp, 16
  .L3:
  mov qword ptr [rbp-40], rax
  mov rdi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Core_x46_effPrim
.globl vuna_gv_Base_x46_Effect_x46_Host_x46_hostSync
vuna_gv_Base_x46_Effect_x46_Host_x46_hostSync:
  mov rdi, rsi
  jmp vuna_Base_x46_Effect_x46_Host_x46_hostSync
.section .note.GNU-stack,"",@progbits
