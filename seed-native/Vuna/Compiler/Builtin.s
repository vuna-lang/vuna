.intel_syntax noprefix
.section .rodata
.Llit_0:
  .quad 9
  .ascii "Vuna.Core"
.section .text
.globl vuna_Vuna_x46_Compiler_x46_Builtin_x46_builtinModuleSources
vuna_Vuna_x46_Compiler_x46_Builtin_x46_builtinModuleSources:
  push rbp
  mov rbp, rsp
  sub rsp, 64
  mov qword ptr [rbp-8], 0
  lea rax, [rip + .Llit_0]
  mov qword ptr [rbp-16], rax
  mov rax, [rip + rt_caf_Vuna_x46_Compiler_x46_CoreSource_x46_coreSource]
  mov qword ptr [rbp-24], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-32], rax
  mov rax, [rbp-16]
  mov rdx, [rbp-32]
  mov qword ptr [rdx], rax
  mov rax, [rbp-24]
  mov rdx, [rbp-32]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-40], rdx
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-48], rax
  call rt_alloc32
  mov qword ptr [rbp-56], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-40]
  mov rdx, [rbp-56]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-48]
  mov rdx, [rbp-56]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Builtin_x46_builtinModuleNames_lam0
vuna_Vuna_x46_Compiler_x46_Builtin_x46_builtinModuleNames_lam0:
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-24], rsi
  mov rdi, rsi
  mov rsp, rbp
  pop rbp
  jmp vuna_Base_x46_Data_x46_Tuple_x46_Ops_x46_firstOf
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Builtin_x46_builtinModuleNames
vuna_Vuna_x46_Compiler_x46_Builtin_x46_builtinModuleNames:
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  lea rax, [rip + vuna_static_vuna_Vuna_x46_Compiler_x46_Builtin_x46_builtinModuleNames_lam0_1]
  mov qword ptr [rbp-16], rax
  mov rax, [rip + rt_caf_Vuna_x46_Compiler_x46_Builtin_x46_builtinModuleSources]
  mov qword ptr [rbp-24], rax
  mov rdi, [rbp-16]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Base_x46_Data_x46_List_x46_map
.globl vuna_Vuna_x46_Compiler_x46_Builtin_x46_isBuiltinModule
vuna_Vuna_x46_Compiler_x46_Builtin_x46_isBuiltinModule:
  push rbp
  mov rbp, rsp
  sub rsp, 16
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .p2align 4
  .L1:
  mov rdi, [rbp-16]
  mov rsi, [rip + rt_caf_Vuna_x46_Compiler_x46_Builtin_x46_builtinModuleNames]
  mov rsp, rbp
  pop rbp
  jmp vuna_Base_x46_Data_x46_List_x46_memName
.section .note.GNU-stack,"",@progbits
