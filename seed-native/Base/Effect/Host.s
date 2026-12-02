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
  jmp vuna_Base_x46_Effect_x46_Core_x46_runEff
.globl vuna_Base_x46_Effect_x46_Host_x46_hostSync
vuna_Base_x46_Effect_x46_Host_x46_hostSync:
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .p2align 4
  .L1:
  mov rdi, [rbp-16]
  call vuna_Base_x46_Effect_x46_Core_x46_dropEffHead
  mov qword ptr [rbp-24], rax
  mov rdi, [rbp-24]
  mov rsp, rbp
  pop rbp
  jmp vuna_Base_x46_Effect_x46_Core_x46_raise
.globl vuna_gv_Base_x46_Effect_x46_Host_x46_hostSync
vuna_gv_Base_x46_Effect_x46_Host_x46_hostSync:
  mov rdi, rsi
  jmp vuna_Base_x46_Effect_x46_Host_x46_hostSync
.section .note.GNU-stack,"",@progbits
