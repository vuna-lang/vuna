.intel_syntax noprefix
.section .rodata
.p2align 3
.Lnat_max:
.quad 0x7fffffffffffffff
.Llit_0:
  .quad 28
  .ascii "Base.Data.Tuple.Ops.firstOf\000"
.Llit_1:
  .quad 29
  .ascii "Base.Data.Tuple.Ops.secondOf\000"
.section .text
.globl vuna_Base_x46_Data_x46_Tuple_x46_Ops_x46_firstOf
vuna_Base_x46_Data_x46_Tuple_x46_Ops_x46_firstOf:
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
  mov rax, [rdx+8]
  mov rax, [rbp-32]
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Base_x46_Data_x46_Tuple_x46_Ops_x46_secondOf
vuna_Base_x46_Data_x46_Tuple_x46_Ops_x46_secondOf:
  push rbp
  mov rbp, rsp
  sub rsp, 48
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .p2align 4
  .L1:
  mov rax, [rbp-16]
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov rax, [rdx+8]
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_gv_Base_x46_Data_x46_Tuple_x46_Ops_x46_firstOf
vuna_gv_Base_x46_Data_x46_Tuple_x46_Ops_x46_firstOf:
  mov rdi, rsi
  jmp vuna_Base_x46_Data_x46_Tuple_x46_Ops_x46_firstOf
.globl vuna_gv_Base_x46_Data_x46_Tuple_x46_Ops_x46_secondOf
vuna_gv_Base_x46_Data_x46_Tuple_x46_Ops_x46_secondOf:
  mov rdi, rsi
  jmp vuna_Base_x46_Data_x46_Tuple_x46_Ops_x46_secondOf
.section .note.GNU-stack,"",@progbits
