.intel_syntax noprefix
.section .rodata
.p2align 3
.Lnat_max:
.quad 0x7fffffffffffffff
.Llit_0:
  .quad 44
  .ascii "Vunac.Base.ErrorCatalog.Internal.icCodeText\000"
.Llit_1:
  .quad 16
  .ascii "IC_FuelExhausted"
.Llit_2:
  .quad 20
  .ascii "IC_InvariantViolated"
.Llit_3:
  .quad 44
  .ascii "Vunac.Base.ErrorCatalog.Internal.icTemplate\000"
.Llit_4:
  .quad 32
  .ascii "internal invariant violated: <0>"
.Llit_5:
  .quad 70
  .ascii "<0> ran out of fuel (compiler invariant: the phase must make progress)"
.Llit_6:
  .quad 40
  .ascii "Vunac.Base.ErrorCatalog.Internal.icDesc\000"
.Llit_7:
  .quad 33
  .ascii "\347\274\226\350\257\221\345\231\250\345\206\205\351\203\250\344\270\215\345\217\230\351\207\217\350\242\253\347\240\264\345\235\217"
.Llit_8:
  .quad 63
  .ascii "\351\230\266\346\256\265\347\207\203\346\226\231\350\200\227\345\260\275\357\274\210\347\274\226\350\257\221\345\231\250\344\270\215\345\217\230\351\207\217\357\274\232\351\230\266\346\256\265\345\277\205\351\241\273\346\216\250\350\277\233\357\274\211"
.section .text
.globl vuna_Vunac_x46_Base_x46_ErrorCatalog_x46_Internal_x46_icCodeText
vuna_Vunac_x46_Base_x46_ErrorCatalog_x46_Internal_x46_icCodeText:
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L0:
  mov rax, [rbp-16]
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rbx, [rdx]
  test rbx, rbx
  jne .L1
  lea rax, [rip + .Llit_1]
  jmp .L2
  .L1:
  cmp rbx, 1
  jne .L3
  .L1x:
  lea rax, [rip + .Llit_2]
  jmp .L4
  .L3:
  lea rdi, [rip + .Llit_0]
  add rdi, 8
  mov rsi, rbx
  mov rdx, [rbp-24]
  call rt_trap_case
  .L4:
  .L2:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Vunac_x46_Base_x46_ErrorCatalog_x46_Internal_x46_icTemplate
vuna_Vunac_x46_Base_x46_ErrorCatalog_x46_Internal_x46_icTemplate:
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L5:
  mov rax, [rbp-16]
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rbx, [rdx]
  cmp rbx, 1
  jne .L6
  lea rax, [rip + .Llit_4]
  jmp .L7
  .L6:
  test rbx, rbx
  jne .L8
  .L6x:
  lea rax, [rip + .Llit_5]
  jmp .L9
  .L8:
  lea rdi, [rip + .Llit_3]
  add rdi, 8
  mov rsi, rbx
  mov rdx, [rbp-24]
  call rt_trap_case
  .L9:
  .L7:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Vunac_x46_Base_x46_ErrorCatalog_x46_Internal_x46_icDesc
vuna_Vunac_x46_Base_x46_ErrorCatalog_x46_Internal_x46_icDesc:
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L10:
  mov rax, [rbp-16]
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rbx, [rdx]
  cmp rbx, 1
  jne .L11
  lea rax, [rip + .Llit_7]
  jmp .L12
  .L11:
  test rbx, rbx
  jne .L13
  .L11x:
  lea rax, [rip + .Llit_8]
  jmp .L14
  .L13:
  lea rdi, [rip + .Llit_6]
  add rdi, 8
  mov rsi, rbx
  mov rdx, [rbp-24]
  call rt_trap_case
  .L14:
  .L12:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Vunac_x46_Base_x46_ErrorCatalog_x46_Internal_x46_allIcCodes
vuna_Vunac_x46_Base_x46_ErrorCatalog_x46_Internal_x46_allIcCodes:
  mov rax, [rip + rt_caf_Base_x46_Class_x46_Enumerate_x46_allValues_x36_s9407]
  ret
.globl vuna_Vunac_x46_Base_x46_ErrorCatalog_x46_Internal_x46_icAll
vuna_Vunac_x46_Base_x46_ErrorCatalog_x46_Internal_x46_icAll:
  push rbp
  mov rbp, rsp
  sub rsp, 16
  mov qword ptr [rbp-8], 0
  mov rdi, [rip + rt_caf_Vunac_x46_Base_x46_ErrorCatalog_x46_Internal_x46_allIcCodes]
  mov rsp, rbp
  pop rbp
  jmp vuna_Base_x46_Data_x46_List_x46_map_x36_s9408
.section .note.GNU-stack,"",@progbits
