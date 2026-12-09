.intel_syntax noprefix
.section .text
.globl vuna_Base_x46_Data_x46_Tuple_x46_Ops_x46_firstOf
vuna_Base_x46_Data_x46_Tuple_x46_Ops_x46_firstOf:
  mov rax, 89
  mov [rip + rt_alloc_owner], rax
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
  mov rax, 90
  mov [rip + rt_alloc_owner], rax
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
