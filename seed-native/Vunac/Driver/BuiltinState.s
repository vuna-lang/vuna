.intel_syntax noprefix
.section .rodata
.p2align 3
.Lnat_max:
.quad 0x7fffffffffffffff
.Llit_0:
  .quad 4
  .ascii "Core"
.Llit_1:
  .quad 40
  .ascii "Vunac.Driver.BuiltinState.builtinIfaces\000"
.Llit_2:
  .quad 45
  .ascii "Vunac.Driver.BuiltinState.packageOwnsBuiltin\000"
.section .text
.globl vuna_Vunac_x46_Driver_x46_BuiltinState_x46_builtinIfaceNames
vuna_Vunac_x46_Driver_x46_BuiltinState_x46_builtinIfaceNames:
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
.globl vuna_Vunac_x46_Driver_x46_BuiltinState_x46_builtinIfaces
vuna_Vunac_x46_Driver_x46_BuiltinState_x46_builtinIfaces:
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 64
  mov qword ptr [rbp-8], 0
  mov rdi, [rip + rt_caf_Vunac_x46_Builtin_x46_CoreState_x46_coreStatePayload]
  call vuna_Vunac_x46_Driver_x46_Iface_x46_decElabUnitComplete
  mov qword ptr [rbp-16], rax
  mov rdx, rax
  mov rax, [rdx]
  mov rbx, rax
  cmp rbx, 1
  jne .L0
  mov rdx, [rbp-16]
  mov rax, [rdx+8]
  mov qword ptr [rbp-40], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-48], rax
  call rt_alloc32
  mov qword ptr [rbp-56], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-40]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-48]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  jmp .L1
  .L0:
  test rbx, rbx
  jne .L2
  .L0x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L3
  .L2:
  lea rdi, [rip + .Llit_1]
  add rdi, 8
  mov rsi, rbx
  mov rdx, [rbp-16]
  call rt_trap_case
  .L3:
  .L1:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Vunac_x46_Driver_x46_BuiltinState_x46_packageOwnsBuiltin
vuna_Vunac_x46_Driver_x46_BuiltinState_x46_packageOwnsBuiltin:
  push rbx
  push r12
  push rbp
  mov rbp, rsp
  sub rsp, 80
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L4:
  mov rdi, [rbp-16]
  call vuna_Vunac_x46_Frontend_x46_Packages_x46_Pkg_x46_contextPackageOf
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov r12, [rdx]
  test r12, r12
  jne .L5
  mov rax, 0
  jmp .L6
  .L5:
  cmp r12, 1
  jne .L7
  .L5x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov qword ptr [rbp-40], rax
  mov rdi, rax
  call vuna_Vunac_x46_Frontend_x46_Packages_x46_Pkg_x46_packageExports
  mov qword ptr [rbp-48], rax
  mov rdx, rax
  mov rbx, [rdx]
  test rbx, rbx
  jne .L9
  mov rax, 0
  jmp .L10
  .L9:
  cmp rbx, 1
  jne .L11
  .L9x:
  mov rdx, [rbp-48]
  mov rax, [rdx+8]
  mov qword ptr [rbp-64], rax
  lea rax, [rip + .Llit_0]
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-80], rax
  mov rdi, [rbp-72]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  pop r12
  pop rbx
  jmp vuna_Base_x46_Data_x46_List_x46_memName
  .L11:
  lea rdi, [rip + .Llit_2]
  add rdi, 8
  mov rsi, rbx
  mov rdx, [rbp-48]
  call rt_trap_case
  .L12:
  .L10:
  jmp .L8
  .L7:
  lea rdi, [rip + .Llit_2]
  add rdi, 8
  mov rsi, r12
  mov rdx, [rbp-24]
  call rt_trap_case
  .L8:
  .L6:
  mov rsp, rbp
  pop rbp
  pop r12
  pop rbx
  ret
.globl vuna_Vunac_x46_Driver_x46_BuiltinState_x46_builtinIfacesFor
vuna_Vunac_x46_Driver_x46_BuiltinState_x46_builtinIfacesFor:
  push rbp
  mov rbp, rsp
  sub rsp, 16
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .p2align 4
  .L13:
  mov rdi, [rbp-16]
  call vuna_Vunac_x46_Driver_x46_BuiltinState_x46_packageOwnsBuiltin
  test rax, rax
  je .L14
  lea rax, [rip + rt_zero_ctor]
  jmp .L15
  .L14:
  mov rax, [rip + rt_caf_Vunac_x46_Driver_x46_BuiltinState_x46_builtinIfaces]
  .L15:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Driver_x46_BuiltinState_x46_builtinModulesFor
vuna_Vunac_x46_Driver_x46_BuiltinState_x46_builtinModulesFor:
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .p2align 4
  .L16:
  mov rdi, [rbp-16]
  call vuna_Vunac_x46_Driver_x46_BuiltinState_x46_builtinIfacesFor
  mov qword ptr [rbp-24], rax
  mov rdi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vunac_x46_Driver_x46_Dt_x46_ElabStart_x46_modulesOfIfaces
.globl vuna_Vunac_x46_Driver_x46_BuiltinState_x46_isBuiltinName
vuna_Vunac_x46_Driver_x46_BuiltinState_x46_isBuiltinName:
  push rbp
  mov rbp, rsp
  sub rsp, 16
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .p2align 4
  .L17:
  mov rdi, [rbp-16]
  mov rsi, [rip + rt_caf_Vunac_x46_Driver_x46_BuiltinState_x46_builtinIfaceNames]
  mov rsp, rbp
  pop rbp
  jmp vuna_Base_x46_Data_x46_List_x46_memName
.globl vuna_Vunac_x46_Driver_x46_BuiltinState_x46_withBuiltinIfaces_lam21
vuna_Vunac_x46_Driver_x46_BuiltinState_x46_withBuiltinIfaces_lam21:
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rsi
  mov rdi, rsi
  call vuna_Vunac_x46_Driver_x46_Iface_x46_euNameOf
  mov qword ptr [rbp-24], rax
  mov rdi, rax
  call vuna_Vunac_x46_Driver_x46_BuiltinState_x46_isBuiltinName
  mov qword ptr [rbp-32], rax
  mov rdi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Core_x46_not
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Driver_x46_BuiltinState_x46_withBuiltinIfaces
vuna_Vunac_x46_Driver_x46_BuiltinState_x46_withBuiltinIfaces:
  push rbp
  mov rbp, rsp
  sub rsp, 48
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L18:
  mov rdi, [rbp-16]
  call vuna_Vunac_x46_Driver_x46_BuiltinState_x46_packageOwnsBuiltin
  test rax, rax
  je .L19
  mov rax, [rbp-24]
  jmp .L20
  .L19:
  lea rax, [rip + vuna_static_vuna_Vunac_x46_Driver_x46_BuiltinState_x46_withBuiltinIfaces_lam21_1]
  mov qword ptr [rbp-32], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-40], rax
  mov rdi, [rbp-32]
  mov rsi, rax
  call vuna_Base_x46_Data_x46_List_x46_filter
  mov qword ptr [rbp-48], rax
  mov rdi, [rip + rt_caf_Vunac_x46_Driver_x46_BuiltinState_x46_builtinIfaces]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Base_x46_Data_x46_List_x46_append
  .L20:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Driver_x46_BuiltinState_x46_withBuiltinModules_lam25
vuna_Vunac_x46_Driver_x46_BuiltinState_x46_withBuiltinModules_lam25:
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rsi
  mov rdi, rsi
  call vuna_Vunac_x46_Loader_x46_Modules_x46_moduleNameOf
  mov qword ptr [rbp-24], rax
  mov rdi, rax
  call vuna_Vunac_x46_Driver_x46_BuiltinState_x46_isBuiltinName
  mov qword ptr [rbp-32], rax
  mov rdi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Core_x46_not
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Driver_x46_BuiltinState_x46_withBuiltinModules
vuna_Vunac_x46_Driver_x46_BuiltinState_x46_withBuiltinModules:
  push rbp
  mov rbp, rsp
  sub rsp, 64
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L22:
  mov rdi, [rbp-16]
  call vuna_Vunac_x46_Driver_x46_BuiltinState_x46_packageOwnsBuiltin
  test rax, rax
  je .L23
  mov rax, [rbp-24]
  jmp .L24
  .L23:
  lea rax, [rip + vuna_static_vuna_Vunac_x46_Driver_x46_BuiltinState_x46_withBuiltinModules_lam25_1]
  mov qword ptr [rbp-32], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-40], rax
  mov rdi, [rbp-32]
  mov rsi, rax
  call vuna_Base_x46_Data_x46_List_x46_filter
  mov qword ptr [rbp-48], rax
  mov rdi, [rbp-16]
  call vuna_Vunac_x46_Driver_x46_BuiltinState_x46_builtinModulesFor
  mov qword ptr [rbp-56], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-64], rax
  mov rdi, [rbp-56]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Base_x46_Data_x46_List_x46_append
  .L24:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_gv_Vunac_x46_Driver_x46_BuiltinState_x46_builtinIfacesFor
vuna_gv_Vunac_x46_Driver_x46_BuiltinState_x46_builtinIfacesFor:
  mov rdi, rsi
  jmp vuna_Vunac_x46_Driver_x46_BuiltinState_x46_builtinIfacesFor
.section .note.GNU-stack,"",@progbits
