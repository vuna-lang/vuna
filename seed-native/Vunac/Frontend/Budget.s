.intel_syntax noprefix
.section .rodata
.p2align 3
.Lnat_max:
.quad 0x7fffffffffffffff
.section .text
.globl vuna_Vunac_x46_Frontend_x46_Budget_x46_linearFuel
vuna_Vunac_x46_Frontend_x46_Budget_x46_linearFuel:
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  .p2align 4
  .L0:
  mov rax, rdi
  imul rax, rsi
  add rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.section .note.GNU-stack,"",@progbits
