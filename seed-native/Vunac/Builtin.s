.intel_syntax noprefix
.section .rodata
.Llit_0:
  .quad 4
  .ascii "Core"
.section .text
.globl vuna_Vunac_x46_Builtin_x46_builtinModuleNames
vuna_Vunac_x46_Builtin_x46_builtinModuleNames:
  mov rax, 5817
  mov [rip + rt_alloc_owner], rax
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  lea rax, [rip + .Llit_0]
  mov qword ptr [rbp-16], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-24], rax
  call rt_alloc32
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-16]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-24]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Builtin_x46_isBuiltinModule
vuna_Vunac_x46_Builtin_x46_isBuiltinModule:
  mov rax, 5818
  mov [rip + rt_alloc_owner], rax
  push rbp
  mov rbp, rsp
  sub rsp, 16
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .p2align 4
  .L0:
  mov rdi, [rbp-16]
  mov rsi, [rip + rt_caf_Vunac_x46_Builtin_x46_builtinModuleNames]
  mov rsp, rbp
  pop rbp
  jmp vuna_Base_x46_Data_x46_List_x46_memName
.section .note.GNU-stack,"",@progbits
