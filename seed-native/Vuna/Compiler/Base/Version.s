.intel_syntax noprefix
.section .rodata
.Llit_0:
  .quad 5
  .ascii "0.1.0"
.section .text
.globl vuna_Vuna_x46_Compiler_x46_Base_x46_Version_x46_vunaVersion
vuna_Vuna_x46_Compiler_x46_Base_x46_Version_x46_vunaVersion:
  lea rax, [rip + .Llit_0]
  ret
.section .note.GNU-stack,"",@progbits
