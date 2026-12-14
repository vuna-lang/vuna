.intel_syntax noprefix
.section .rodata
.p2align 3
.Lnat_max:
.quad 0x7fffffffffffffff
.Llit_0:
  .quad 12
  .ascii "0.0.0-source"
.section .text
.globl vuna_Vunac_x46_Base_x46_Version_x46_vunaVersion
vuna_Vunac_x46_Base_x46_Version_x46_vunaVersion:
  lea rax, [rip + .Llit_0]
  ret
.section .note.GNU-stack,"",@progbits
