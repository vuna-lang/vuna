.intel_syntax noprefix
.section .text
.globl vuna_Base_x46_Data_x46_Bool_x46_not
vuna_Base_x46_Data_x46_Bool_x46_not:
  push rbp
  mov rbp, rsp
  sub rsp, 16
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .p2align 4
  .L0:
  mov rax, [rbp-16]
  xor rax, 1
  mov rsp, rbp
  pop rbp
  ret
.section .note.GNU-stack,"",@progbits
