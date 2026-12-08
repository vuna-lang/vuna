.intel_syntax noprefix
.section .text
.globl vuna_Base_x46_Class_x46_Enumerate_x46_allValues
vuna_Base_x46_Class_x46_Enumerate_x46_allValues:
  push rbp
  mov rbp, rsp
  sub rsp, 48
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .p2align 4
  .L0:
  mov rax, [rbp-16]
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-32], rax
  cmp qword ptr [rbp-32], 0
  jne .L1
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  jmp .L2
  .L1:
  call rt_trap_impossible
  .L2:
  mov rsp, rbp
  pop rbp
  ret
.section .note.GNU-stack,"",@progbits
