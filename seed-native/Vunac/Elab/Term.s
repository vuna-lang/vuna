.intel_syntax noprefix
.section .text
.globl vuna_Vunac_x46_Elab_x46_Term_x46_checkE
vuna_Vunac_x46_Elab_x46_Term_x46_checkE:
  mov rax, 3762
  mov [rip + rt_alloc_owner], rax
  push rbp
  mov rbp, rsp
  sub rsp, 96
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  mov qword ptr [rbp-40], rcx
  mov qword ptr [rbp-48], r8
  .L0:
  mov rdi, 256
  mov rsi, [rbp-40]
  call vuna_Vunac_x46_Frontend_x46_AstWeight_x46_exprBudget
  mov qword ptr [rbp-56], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-64], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-80], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-88], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-96], rax
  mov rdi, [rbp-56]
  mov rsi, [rbp-64]
  mov rdx, [rbp-72]
  mov rcx, [rbp-80]
  mov r8, [rbp-88]
  mov r9, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vunac_x46_Elab_x46_Term_x46_Impl_x46_checkEFuel
.globl vuna_Vunac_x46_Elab_x46_Term_x46_checkType
vuna_Vunac_x46_Elab_x46_Term_x46_checkType:
  mov rax, 3763
  mov [rip + rt_alloc_owner], rax
  push rbp
  mov rbp, rsp
  sub rsp, 80
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  mov qword ptr [rbp-40], rcx
  .L1:
  mov rdi, 256
  mov rsi, [rbp-40]
  call vuna_Vunac_x46_Frontend_x46_AstWeight_x46_exprBudget
  mov qword ptr [rbp-48], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-56], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-64], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-80], rax
  mov rdi, [rbp-48]
  mov rsi, [rbp-56]
  mov rdx, [rbp-64]
  mov rcx, [rbp-72]
  mov r8, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vunac_x46_Elab_x46_Term_x46_Impl_x46_checkTypeFuel
.globl vuna_Vunac_x46_Elab_x46_Term_x46_resolveOverFunPats
vuna_Vunac_x46_Elab_x46_Term_x46_resolveOverFunPats:
  mov rax, 3764
  mov [rip + rt_alloc_owner], rax
  push rbp
  mov rbp, rsp
  sub rsp, 48
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  mov qword ptr [rbp-40], rcx
  .p2align 4
  .L2:
  mov rdi, [rbp-16]
  mov rsi, [rbp-24]
  mov rdx, [rbp-32]
  mov rcx, [rbp-40]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vunac_x46_Elab_x46_Term_x46_Impl_x46_resolveOverFunPats
.section .note.GNU-stack,"",@progbits
