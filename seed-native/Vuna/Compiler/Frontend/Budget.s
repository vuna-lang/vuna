.intel_syntax noprefix
.section .text
.globl vuna_Vuna_x46_Compiler_x46_Frontend_x46_Budget_x46_linearFuel
vuna_Vuna_x46_Compiler_x46_Frontend_x46_Budget_x46_linearFuel:
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  .p2align 4
  .L0:
  mov rax, rdi
  imul rax, rsi
  add rax, rdx
  shl rax, 1
  sar rax, 1
  mov rsp, rbp
  pop rbp
  ret
.section .note.GNU-stack,"",@progbits
