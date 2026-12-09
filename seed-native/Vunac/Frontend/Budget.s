.intel_syntax noprefix
.section .text
.globl vuna_Vunac_x46_Frontend_x46_Budget_x46_linearFuel
vuna_Vunac_x46_Frontend_x46_Budget_x46_linearFuel:
  mov rax, 1835
  mov [rip + rt_alloc_owner], rax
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
