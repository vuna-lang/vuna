.intel_syntax noprefix
.section .rodata
.p2align 3
.Lnat_max:
.quad 0x7fffffffffffffff
.section .text
.globl vuna_Base_x46_Data_x46_Int_x46_maxInt
vuna_Base_x46_Data_x46_Int_x46_maxInt:
  push rbp
  mov rbp, rsp
  sub rsp, 16
  mov qword ptr [rbp-8], 0
  mov rdi, -1
  mov rsi, 1
  mov rsp, rbp
  pop rbp
  jmp rt_bit_shr
.globl vuna_Base_x46_Data_x46_Int_x46_minInt
vuna_Base_x46_Data_x46_Int_x46_minInt:
  mov rax, 0
  mov r11, [rip + rt_caf_Base_x46_Data_x46_Int_x46_maxInt]
  sub rax, r11
  sub rax, 1
  ret
.section .note.GNU-stack,"",@progbits
