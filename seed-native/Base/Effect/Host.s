.intel_syntax noprefix
.section .text
.globl vuna_Base_x46_Effect_x46_Host_x46_runHost
vuna_Base_x46_Effect_x46_Host_x46_runHost:
  mov rax, 1838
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
  jmp vuna_Core_x46_runEff
.globl vuna_Base_x46_Effect_x46_Host_x46_hostSync_lam2
vuna_Base_x46_Effect_x46_Host_x46_hostSync_lam2:
  push rbp
  mov rbp, rsp
  sub rsp, 64
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-24], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov rax, rsi
  mov qword ptr [rbp-32], rdx
  lea rax, [rip + vuna_static_vuna_gv_Core_x46_raise_1]
  lea rax, [rip + vuna_static_vuna_gv_Core_x46_dropEffHead_1]
  mov rdi, [rbp-16]
  call vuna_Core_x46_dropEffHead
  mov qword ptr [rbp-56], rax
  mov rdi, rax
  call vuna_Core_x46_raise
  mov qword ptr [rbp-64], rax
  mov rdi, rax
  mov rsi, [rbp-32]
  mov rsp, rbp
  pop rbp
  jmp rt_m_run_eff
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Base_x46_Effect_x46_Host_x46_hostSync
vuna_Base_x46_Effect_x46_Host_x46_hostSync:
  mov rax, 1839
  mov [rip + rt_alloc_owner], rax
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .p2align 4
  .L1:
  call rt_alloc32
  mov qword ptr [rbp-24], rax
  lea rax, [rip + vuna_Base_x46_Effect_x46_Host_x46_hostSync_lam2]
  mov rdx, [rbp-24]
  mov qword ptr [rdx], rax
  mov qword ptr [rdx+8], 2
  mov rax, [rbp-16]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_gv_Base_x46_Effect_x46_Host_x46_hostSync
vuna_gv_Base_x46_Effect_x46_Host_x46_hostSync:
  mov rdi, rsi
  jmp vuna_Base_x46_Effect_x46_Host_x46_hostSync
.section .note.GNU-stack,"",@progbits
