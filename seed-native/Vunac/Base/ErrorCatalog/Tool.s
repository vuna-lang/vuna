.intel_syntax noprefix
.section .rodata
.p2align 3
.Lnat_max:
.quad 0x7fffffffffffffff
.Llit_0:
  .quad 42
  .ascii "Vunac.Base.ErrorCatalog.Tool.toolCodeText\000"
.Llit_1:
  .quad 10
  .ascii "TOOL_Error"
.Llit_2:
  .quad 42
  .ascii "Vunac.Base.ErrorCatalog.Tool.toolTemplate\000"
.Llit_3:
  .quad 3
  .ascii "<0>"
.Llit_4:
  .quad 38
  .ascii "Vunac.Base.ErrorCatalog.Tool.toolDesc\000"
.Llit_5:
  .quad 44
  .ascii "\345\267\245\345\205\267\345\221\275\344\273\244\345\244\261\350\264\245\357\274\210\345\217\202\346\225\260/\350\276\223\345\205\245/\347\216\257\345\242\203\357\274\211"
.section .text
.globl vuna_Vunac_x46_Base_x46_ErrorCatalog_x46_Tool_x46_toolCodeText
vuna_Vunac_x46_Base_x46_ErrorCatalog_x46_Tool_x46_toolCodeText:
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L0:
  mov rax, [rbp-16]
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-32], rax
  cmp qword ptr [rbp-32], 0
  jne .L1
  lea rax, [rip + .Llit_1]
  jmp .L2
  .L1:
  lea rdi, [rip + .Llit_0]
  add rdi, 8
  mov rsi, [rbp-32]
  mov rdx, [rbp-24]
  call rt_trap_case
  .L2:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Base_x46_ErrorCatalog_x46_Tool_x46_toolTemplate
vuna_Vunac_x46_Base_x46_ErrorCatalog_x46_Tool_x46_toolTemplate:
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L3:
  mov rax, [rbp-16]
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-32], rax
  cmp qword ptr [rbp-32], 0
  jne .L4
  lea rax, [rip + .Llit_3]
  jmp .L5
  .L4:
  lea rdi, [rip + .Llit_2]
  add rdi, 8
  mov rsi, [rbp-32]
  mov rdx, [rbp-24]
  call rt_trap_case
  .L5:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Base_x46_ErrorCatalog_x46_Tool_x46_toolDesc
vuna_Vunac_x46_Base_x46_ErrorCatalog_x46_Tool_x46_toolDesc:
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L6:
  mov rax, [rbp-16]
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-32], rax
  cmp qword ptr [rbp-32], 0
  jne .L7
  lea rax, [rip + .Llit_5]
  jmp .L8
  .L7:
  lea rdi, [rip + .Llit_4]
  add rdi, 8
  mov rsi, [rbp-32]
  mov rdx, [rbp-24]
  call rt_trap_case
  .L8:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Base_x46_ErrorCatalog_x46_Tool_x46_allToolCodes
vuna_Vunac_x46_Base_x46_ErrorCatalog_x46_Tool_x46_allToolCodes:
  mov rax, [rip + rt_caf_Base_x46_Class_x46_Enumerate_x46_allValues_x36_s9554]
  ret
.globl vuna_Vunac_x46_Base_x46_ErrorCatalog_x46_Tool_x46_toolAll
vuna_Vunac_x46_Base_x46_ErrorCatalog_x46_Tool_x46_toolAll:
  push rbp
  mov rbp, rsp
  sub rsp, 16
  mov qword ptr [rbp-8], 0
  mov rdi, [rip + rt_caf_Vunac_x46_Base_x46_ErrorCatalog_x46_Tool_x46_allToolCodes]
  mov rsp, rbp
  pop rbp
  jmp vuna_Base_x46_Data_x46_List_x46_map_x36_s9555
.section .note.GNU-stack,"",@progbits
