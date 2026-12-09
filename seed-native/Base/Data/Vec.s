.intel_syntax noprefix
.section .text
.globl vuna_Base_x46_Data_x46_Vec_x46_substTemplate
vuna_Base_x46_Data_x46_Vec_x46_substTemplate:
  mov rax, 496
  mov [rip + rt_alloc_owner], rax
  push rbp
  mov rbp, rsp
  sub rsp, 48
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .p2align 4
  .L0:
  mov rax, [rbp-16]
  mov qword ptr [rbp-32], rax
  mov rdi, [rbp-24]
  call vuna_Core_x46_vecToList
  mov qword ptr [rbp-40], rax
  mov rdi, [rbp-32]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp rt_strSubstTemplate
.section .note.GNU-stack,"",@progbits
