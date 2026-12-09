.intel_syntax noprefix
.section .rodata
.Llit_0:
  .quad 16
  .ascii "IC_FuelExhausted"
.Llit_1:
  .quad 20
  .ascii "IC_InvariantViolated"
.Llit_2:
  .quad 32
  .ascii "internal invariant violated: <0>"
.Llit_3:
  .quad 70
  .ascii "<0> ran out of fuel (compiler invariant: the phase must make progress)"
.Llit_4:
  .quad 33
  .ascii "\347\274\226\350\257\221\345\231\250\345\206\205\351\203\250\344\270\215\345\217\230\351\207\217\350\242\253\347\240\264\345\235\217"
.Llit_5:
  .quad 63
  .ascii "\351\230\266\346\256\265\347\207\203\346\226\231\350\200\227\345\260\275\357\274\210\347\274\226\350\257\221\345\231\250\344\270\215\345\217\230\351\207\217\357\274\232\351\230\266\346\256\265\345\277\205\351\241\273\346\216\250\350\277\233\357\274\211"
.section .text
.globl vuna_Vunac_x46_Base_x46_ErrorCatalog_x46_Internal_x46_icCodeText
vuna_Vunac_x46_Base_x46_ErrorCatalog_x46_Internal_x46_icCodeText:
  mov rax, 238
  mov [rip + rt_alloc_owner], rax
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L0:
  mov rdx, [rbp-16]
  mov rax, [rdx]
  mov qword ptr [rbp-32], rax
  cmp qword ptr [rbp-32], 0
  jne .L1
  lea rax, [rip + .Llit_0]
  jmp .L2
  .L1:
  cmp qword ptr [rbp-32], 1
  jne .L3
  .L1x:
  lea rax, [rip + .Llit_1]
  jmp .L4
  .L3:
  call rt_trap_impossible
  .L4:
  .L2:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Base_x46_ErrorCatalog_x46_Internal_x46_icTemplate
vuna_Vunac_x46_Base_x46_ErrorCatalog_x46_Internal_x46_icTemplate:
  mov rax, 239
  mov [rip + rt_alloc_owner], rax
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L5:
  mov rdx, [rbp-16]
  mov rax, [rdx]
  mov qword ptr [rbp-32], rax
  cmp qword ptr [rbp-32], 1
  jne .L6
  lea rax, [rip + .Llit_2]
  jmp .L7
  .L6:
  cmp qword ptr [rbp-32], 0
  jne .L8
  .L6x:
  lea rax, [rip + .Llit_3]
  jmp .L9
  .L8:
  call rt_trap_impossible
  .L9:
  .L7:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Base_x46_ErrorCatalog_x46_Internal_x46_icDesc
vuna_Vunac_x46_Base_x46_ErrorCatalog_x46_Internal_x46_icDesc:
  mov rax, 240
  mov [rip + rt_alloc_owner], rax
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L10:
  mov rdx, [rbp-16]
  mov rax, [rdx]
  mov qword ptr [rbp-32], rax
  cmp qword ptr [rbp-32], 1
  jne .L11
  lea rax, [rip + .Llit_4]
  jmp .L12
  .L11:
  cmp qword ptr [rbp-32], 0
  jne .L13
  .L11x:
  lea rax, [rip + .Llit_5]
  jmp .L14
  .L13:
  call rt_trap_impossible
  .L14:
  .L12:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Base_x46_ErrorCatalog_x46_Internal_x46_allIcCodes
vuna_Vunac_x46_Base_x46_ErrorCatalog_x46_Internal_x46_allIcCodes:
  mov rax, 241
  mov [rip + rt_alloc_owner], rax
  mov rax, [rip + rt_caf_Base_x46_Class_x46_Enumerate_x46_allValues_x36_s9316]
  ret
.globl vuna_Vunac_x46_Base_x46_ErrorCatalog_x46_Internal_x46_icAll
vuna_Vunac_x46_Base_x46_ErrorCatalog_x46_Internal_x46_icAll:
  mov rax, 242
  mov [rip + rt_alloc_owner], rax
  push rbp
  mov rbp, rsp
  sub rsp, 16
  mov qword ptr [rbp-8], 0
  mov rdi, [rip + rt_caf_Vunac_x46_Base_x46_ErrorCatalog_x46_Internal_x46_allIcCodes]
  mov rsp, rbp
  pop rbp
  jmp vuna_Base_x46_Data_x46_List_x46_map_x36_s9317
.section .note.GNU-stack,"",@progbits
