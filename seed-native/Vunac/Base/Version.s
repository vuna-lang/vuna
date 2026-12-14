.intel_syntax noprefix
.section .rodata
.p2align 3
.Lnat_max:
.quad 0x7fffffffffffffff
.Llit_0:
  .quad 27
  .ascii "0.1.0-alpha.0+hlx3px3aclrb7"
.section .text
.globl vuna_Vunac_x46_Base_x46_Version_x46_vunaVersion
vuna_Vunac_x46_Base_x46_Version_x46_vunaVersion:
  lea rax, [rip + .Llit_0]
  ret
.section .note.GNU-stack,"",@progbits
