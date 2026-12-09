.intel_syntax noprefix
.section .rodata
.Llit_0:
  .quad 20
  .ascii "Vunac.Driver.Dt.Emit"
.Llit_1:
  .quad 17
  .ascii "cg-generate-start"
.Llit_2:
  .quad 18
  .ascii "vuna.codegen.split"
.section .text
.globl vuna_Vunac_x46_Driver_x46_Dt_x46_Emit_x46_findModuleIface
vuna_Vunac_x46_Driver_x46_Dt_x46_Emit_x46_findModuleIface:
  mov rax, 6849
  mov [rip + rt_alloc_owner], rax
  push rbp
  mov rbp, rsp
  sub rsp, 96
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-96], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L0:
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 1
  jne .L1
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-48], rax
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-56], rax
  mov rdi, [rbp-48]
  call vuna_Vunac_x46_Driver_x46_Iface_x46_msNameOf
  mov qword ptr [rbp-64], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-72], rax
  mov rdi, [rbp-64]
  mov rsi, rax
  call rt_str_eq
  test rax, rax
  je .L3
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-80], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-88], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-88], 0
  jmp .L4
  .L3:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-24], rax
  jmp .L0
  .L4:
  jmp .L2
  .L1:
  cmp qword ptr [rbp-40], 0
  jne .L5
  .L1x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L6
  .L5:
  call rt_trap_impossible
  .L6:
  .L2:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Driver_x46_Dt_x46_Emit_x46_ownersOfModule
vuna_Vunac_x46_Driver_x46_Dt_x46_Emit_x46_ownersOfModule:
  mov rax, 6850
  mov [rip + rt_alloc_owner], rax
  push rbp
  mov rbp, rsp
  sub rsp, 96
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L7:
  mov rdi, [rbp-24]
  call vuna_Vunac_x46_Loader_x46_Modules_x46_moduleNameOf
  mov qword ptr [rbp-32], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-40], rax
  mov rdi, [rbp-32]
  mov rsi, rax
  call vuna_Vunac_x46_Driver_x46_Dt_x46_Emit_x46_findModuleIface
  mov qword ptr [rbp-48], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-56], rax
  cmp qword ptr [rbp-56], 1
  jne .L8
  mov rdx, [rbp-48]
  mov rax, [rdx+8]
  mov qword ptr [rbp-64], rax
  mov rdi, [rbp-24]
  call vuna_Vunac_x46_Loader_x46_Modules_x46_moduleNameOf
  mov qword ptr [rbp-72], rax
  mov rdi, [rbp-64]
  call vuna_Vunac_x46_Driver_x46_Iface_x46_msCachedOf
  mov qword ptr [rbp-80], rax
  mov rdi, [rbp-72]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vunac_x46_Driver_x46_Owner_x46_unitOwnersOfCached
  .L8:
  cmp qword ptr [rbp-56], 0
  jne .L10
  .L8x:
  mov rdi, [rbp-24]
  call vuna_Vunac_x46_Loader_x46_Modules_x46_moduleNameOf
  mov qword ptr [rbp-88], rax
  mov rdi, [rbp-24]
  call vuna_Vunac_x46_Loader_x46_Modules_x46_moduleDeclsOf
  mov qword ptr [rbp-96], rax
  mov rdi, [rbp-88]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vunac_x46_Driver_x46_Owner_x46_unitOwnersOfDecls
  .L10:
  call rt_trap_impossible
  .L11:
  .L9:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_gv_Vunac_x46_Driver_x46_Dt_x46_Emit_x46_ownersOfModule
vuna_gv_Vunac_x46_Driver_x46_Dt_x46_Emit_x46_ownersOfModule:
  mov rdi, rsi
  mov rsi, rdx
  jmp vuna_Vunac_x46_Driver_x46_Dt_x46_Emit_x46_ownersOfModule
.globl vuna_Vunac_x46_Driver_x46_Dt_x46_Emit_x46_unitOwnersOfModules
vuna_Vunac_x46_Driver_x46_Dt_x46_Emit_x46_unitOwnersOfModules:
  mov rax, 6851
  mov [rip + rt_alloc_owner], rax
  push rbp
  mov rbp, rsp
  sub rsp, 64
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  .L12:
  lea rax, [rip + vuna_static_vuna_gv_Vunac_x46_Driver_x46_Dt_x46_Emit_x46_ownersOfModule_2]
  mov qword ptr [rbp-40], rax
  mov rdi, [rbp-16]
  mov rsi, [rbp-32]
  call vuna_Vunac_x46_Driver_x46_BuiltinState_x46_withBuiltinIfaces
  mov qword ptr [rbp-48], rax
  mov rax, [rbp-40]
  mov rax, [rax+8]
  cmp rax, 1
  jne .L13
  mov rsi, [rbp-48]
  mov rdi, [rbp-40]
  mov r11, [rdi]
  call r11
  jmp .L14
  .L13:
  sub rsp, 8
  mov rax, [rbp-48]
  push rax
  mov rdx, rsp
  mov rsi, 1
  mov rdi, [rbp-40]
  call rt_apply
  add rsp, 16
  .L14:
  mov qword ptr [rbp-56], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-64], rax
  mov rdi, [rbp-56]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Base_x46_Data_x46_List_x46_map
.globl vuna_Vunac_x46_Driver_x46_Dt_x46_Emit_x46_splitGenerate_lam22
vuna_Vunac_x46_Driver_x46_Dt_x46_Emit_x46_splitGenerate_lam22:
  push rbp
  mov rbp, rsp
  sub rsp, 192
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-192], 0
  mov qword ptr [rbp-104], 0
  mov qword ptr [rbp-88], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov rax, [rdi+24]
  mov qword ptr [rbp-24], rax
  mov rax, [rdi+32]
  mov qword ptr [rbp-32], rax
  mov rax, [rdi+40]
  mov qword ptr [rbp-40], rax
  mov rax, [rdi+48]
  mov qword ptr [rbp-48], rax
  mov rax, [rdi+56]
  mov qword ptr [rbp-56], rax
  mov rax, [rdi+64]
  mov qword ptr [rbp-64], rax
  mov rax, [rdi+72]
  mov qword ptr [rbp-72], rax
  mov rax, [rdi+80]
  mov qword ptr [rbp-80], rax
  mov rax, rsi
  mov qword ptr [rbp-96], rdx
  lea rax, [rip + vuna_static_vuna_gv_Vunac_x46_Driver_x46_SplitGen_x46_generateDtSplitProgram_9]
  mov rax, [rbp-16]
  mov qword ptr [rbp-112], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-120], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-128], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-136], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-144], rax
  mov rax, [rbp-72]
  mov qword ptr [rbp-152], rax
  mov rax, [rbp-80]
  mov qword ptr [rbp-160], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-168], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-176], rax
  sub rsp, 8
  push rax
  mov rax, [rbp-168]
  push rax
  mov rax, [rbp-160]
  push rax
  mov rdi, [rbp-112]
  mov rsi, [rbp-120]
  mov rdx, [rbp-128]
  mov rcx, [rbp-136]
  mov r8, [rbp-144]
  mov r9, [rbp-152]
  call vuna_Vunac_x46_Driver_x46_SplitGen_x46_generateDtSplitProgram
  add rsp, 32
  mov qword ptr [rbp-184], rax
  mov rdi, rax
  mov rsi, [rbp-96]
  mov rsp, rbp
  pop rbp
  jmp rt_m_run_eff
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Driver_x46_Dt_x46_Emit_x46_splitGenerate_lam21
vuna_Vunac_x46_Driver_x46_Dt_x46_Emit_x46_splitGenerate_lam21:
  push rbp
  mov rbp, rsp
  sub rsp, 96
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-88], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov rax, [rdi+24]
  mov qword ptr [rbp-24], rax
  mov rax, [rdi+32]
  mov qword ptr [rbp-32], rax
  mov rax, [rdi+40]
  mov qword ptr [rbp-40], rax
  mov rax, [rdi+48]
  mov qword ptr [rbp-48], rax
  mov rax, [rdi+56]
  mov qword ptr [rbp-56], rax
  mov rax, [rdi+64]
  mov qword ptr [rbp-64], rax
  mov rax, [rdi+72]
  mov qword ptr [rbp-72], rax
  mov rax, [rdi+80]
  mov qword ptr [rbp-80], rax
  mov rax, rsi
  mov rdi, 88
  call rt_alloc_fast
  mov qword ptr [rax+88], 0
  mov qword ptr [rax+96], 0
  mov qword ptr [rax+104], 0
  mov qword ptr [rax+112], 0
  mov qword ptr [rbp-96], rax
  lea rax, [rip + vuna_Vunac_x46_Driver_x46_Dt_x46_Emit_x46_splitGenerate_lam22]
  mov rdx, [rbp-96]
  mov qword ptr [rdx], rax
  mov qword ptr [rdx+8], 2
  mov rax, [rbp-16]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-24]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-32]
  mov qword ptr [rdx+32], rax
  mov rax, [rbp-40]
  mov qword ptr [rdx+40], rax
  mov rax, [rbp-48]
  mov qword ptr [rdx+48], rax
  mov rax, [rbp-56]
  mov qword ptr [rdx+56], rax
  mov rax, [rbp-64]
  mov qword ptr [rdx+64], rax
  mov rax, [rbp-72]
  mov qword ptr [rdx+72], rax
  mov rax, [rbp-80]
  mov qword ptr [rdx+80], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Driver_x46_Dt_x46_Emit_x46_splitGenerate_lam20
vuna_Vunac_x46_Driver_x46_Dt_x46_Emit_x46_splitGenerate_lam20:
  push rbp
  mov rbp, rsp
  sub rsp, 224
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-224], 0
  mov qword ptr [rbp-136], 0
  mov qword ptr [rbp-88], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov rax, [rdi+24]
  mov qword ptr [rbp-24], rax
  mov rax, [rdi+32]
  mov qword ptr [rbp-32], rax
  mov rax, [rdi+40]
  mov qword ptr [rbp-40], rax
  mov rax, [rdi+48]
  mov qword ptr [rbp-48], rax
  mov rax, [rdi+56]
  mov qword ptr [rbp-56], rax
  mov rax, [rdi+64]
  mov qword ptr [rbp-64], rax
  mov rax, [rdi+72]
  mov qword ptr [rbp-72], rax
  mov rax, [rdi+80]
  mov qword ptr [rbp-80], rax
  mov rax, rsi
  mov qword ptr [rbp-96], rdx
  mov rdi, 88
  call rt_alloc_fast
  mov qword ptr [rax+88], 0
  mov qword ptr [rax+96], 0
  mov qword ptr [rax+104], 0
  mov qword ptr [rax+112], 0
  mov qword ptr [rbp-104], rax
  lea rax, [rip + vuna_Vunac_x46_Driver_x46_Dt_x46_Emit_x46_splitGenerate_lam21]
  mov rdx, [rbp-104]
  mov qword ptr [rdx], rax
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-16]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-24]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-32]
  mov qword ptr [rdx+32], rax
  mov rax, [rbp-40]
  mov qword ptr [rdx+40], rax
  mov rax, [rbp-48]
  mov qword ptr [rdx+48], rax
  mov rax, [rbp-56]
  mov qword ptr [rdx+56], rax
  mov rax, [rbp-64]
  mov qword ptr [rdx+64], rax
  mov rax, [rbp-72]
  mov qword ptr [rdx+72], rax
  mov rax, [rbp-80]
  mov qword ptr [rdx+80], rax
  mov rax, rdx
  mov qword ptr [rbp-112], rax
  mov rax, 2
  mov qword ptr [rbp-120], rax
  lea rax, [rip + .Llit_0]
  mov qword ptr [rbp-128], rax
  mov rdi, [rbp-120]
  mov rsi, rax
  call rt_log_on
  test rax, rax
  je .L23
  mov rax, 2
  mov qword ptr [rbp-144], rax
  lea rax, [rip + .Llit_0]
  mov qword ptr [rbp-152], rax
  lea rax, [rip + .Llit_1]
  mov qword ptr [rbp-160], rax
  mov rdi, [rbp-144]
  mov rsi, [rbp-152]
  mov rdx, rax
  call rt_log_emit
  mov qword ptr [rbp-168], rax
  mov rax, [rbp-112]
  mov qword ptr [rbp-176], rax
  mov rax, [rbp-168]
  mov qword ptr [rbp-184], rax
  mov rsi, rax
  mov rdi, [rbp-176]
  mov r11, [rdi]
  call r11
  mov qword ptr [rbp-192], rax
  mov rdi, rax
  mov rsi, [rbp-96]
  mov rsp, rbp
  pop rbp
  jmp rt_m_run_eff
  .L23:
  mov rax, [rbp-112]
  mov qword ptr [rbp-200], rax
  mov rax, 0
  mov qword ptr [rbp-208], rax
  mov rsi, rax
  mov rdi, [rbp-200]
  mov r11, [rdi]
  call r11
  mov qword ptr [rbp-216], rax
  mov rdi, rax
  mov rsi, [rbp-96]
  mov rsp, rbp
  pop rbp
  jmp rt_m_run_eff
  .L24:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Driver_x46_Dt_x46_Emit_x46_splitGenerate_lam19
vuna_Vunac_x46_Driver_x46_Dt_x46_Emit_x46_splitGenerate_lam19:
  push rbp
  mov rbp, rsp
  sub rsp, 96
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-96], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov rax, [rdi+24]
  mov qword ptr [rbp-24], rax
  mov rax, [rdi+32]
  mov qword ptr [rbp-32], rax
  mov rax, [rdi+40]
  mov qword ptr [rbp-40], rax
  mov rax, [rdi+48]
  mov qword ptr [rbp-48], rax
  mov rax, [rdi+56]
  mov qword ptr [rbp-56], rax
  mov rax, [rdi+64]
  mov qword ptr [rbp-64], rax
  mov rax, [rdi+72]
  mov qword ptr [rbp-72], rax
  mov qword ptr [rbp-80], rsi
  mov rdi, 88
  call rt_alloc_fast
  mov qword ptr [rax+88], 0
  mov qword ptr [rax+96], 0
  mov qword ptr [rax+104], 0
  mov qword ptr [rax+112], 0
  mov qword ptr [rbp-88], rax
  lea rax, [rip + vuna_Vunac_x46_Driver_x46_Dt_x46_Emit_x46_splitGenerate_lam20]
  mov rdx, [rbp-88]
  mov qword ptr [rdx], rax
  mov qword ptr [rdx+8], 2
  mov rax, [rbp-16]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-24]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-32]
  mov qword ptr [rdx+32], rax
  mov rax, [rbp-40]
  mov qword ptr [rdx+40], rax
  mov rax, [rbp-48]
  mov qword ptr [rdx+48], rax
  mov rax, [rbp-56]
  mov qword ptr [rdx+56], rax
  mov rax, [rbp-64]
  mov qword ptr [rdx+64], rax
  mov rax, [rbp-72]
  mov qword ptr [rdx+72], rax
  mov rax, [rbp-80]
  mov qword ptr [rdx+80], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Driver_x46_Dt_x46_Emit_x46_splitGenerate_lam18
vuna_Vunac_x46_Driver_x46_Dt_x46_Emit_x46_splitGenerate_lam18:
  push rbp
  mov rbp, rsp
  sub rsp, 160
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-160], 0
  mov qword ptr [rbp-120], 0
  mov qword ptr [rbp-88], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov rax, [rdi+24]
  mov qword ptr [rbp-24], rax
  mov rax, [rdi+32]
  mov qword ptr [rbp-32], rax
  mov rax, [rdi+40]
  mov qword ptr [rbp-40], rax
  mov rax, [rdi+48]
  mov qword ptr [rbp-48], rax
  mov rax, [rdi+56]
  mov qword ptr [rbp-56], rax
  mov rax, [rdi+64]
  mov qword ptr [rbp-64], rax
  mov rax, [rdi+72]
  mov qword ptr [rbp-72], rax
  mov rax, [rdi+80]
  mov qword ptr [rbp-80], rax
  mov rax, rsi
  mov qword ptr [rbp-96], rdx
  mov rdi, 80
  call rt_alloc_fast
  mov qword ptr [rax+80], 0
  mov qword ptr [rax+88], 0
  mov qword ptr [rax+96], 0
  mov qword ptr [rax+104], 0
  mov qword ptr [rax+112], 0
  mov qword ptr [rbp-104], rax
  lea rax, [rip + vuna_Vunac_x46_Driver_x46_Dt_x46_Emit_x46_splitGenerate_lam19]
  mov rdx, [rbp-104]
  mov qword ptr [rdx], rax
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-16]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-32]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-40]
  mov qword ptr [rdx+32], rax
  mov rax, [rbp-48]
  mov qword ptr [rdx+40], rax
  mov rax, [rbp-56]
  mov qword ptr [rdx+48], rax
  mov rax, [rbp-64]
  mov qword ptr [rdx+56], rax
  mov rax, [rbp-72]
  mov qword ptr [rdx+64], rax
  mov rax, [rbp-80]
  mov qword ptr [rdx+72], rax
  mov rax, rdx
  mov qword ptr [rbp-112], rax
  lea rax, [rip + vuna_static_vuna_gv_Vunac_x46_Frontend_x46_Packages_x46_Pkg_x46_contextDir_1]
  mov rdi, [rbp-24]
  call vuna_Vunac_x46_Frontend_x46_Packages_x46_Pkg_x46_contextDir
  mov qword ptr [rbp-128], rax
  mov rax, [rbp-112]
  mov qword ptr [rbp-136], rax
  mov rax, [rbp-128]
  mov qword ptr [rbp-144], rax
  mov rsi, rax
  mov rdi, [rbp-136]
  mov r11, [rdi]
  call r11
  mov qword ptr [rbp-152], rax
  mov rdi, rax
  mov rsi, [rbp-96]
  mov rsp, rbp
  pop rbp
  jmp rt_m_run_eff
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Driver_x46_Dt_x46_Emit_x46_splitGenerate_lam17
vuna_Vunac_x46_Driver_x46_Dt_x46_Emit_x46_splitGenerate_lam17:
  push rbp
  mov rbp, rsp
  sub rsp, 96
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-96], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov rax, [rdi+24]
  mov qword ptr [rbp-24], rax
  mov rax, [rdi+32]
  mov qword ptr [rbp-32], rax
  mov rax, [rdi+40]
  mov qword ptr [rbp-40], rax
  mov rax, [rdi+48]
  mov qword ptr [rbp-48], rax
  mov rax, [rdi+56]
  mov qword ptr [rbp-56], rax
  mov rax, [rdi+64]
  mov qword ptr [rbp-64], rax
  mov rax, [rdi+72]
  mov qword ptr [rbp-72], rax
  mov qword ptr [rbp-80], rsi
  mov rdi, 88
  call rt_alloc_fast
  mov qword ptr [rax+88], 0
  mov qword ptr [rax+96], 0
  mov qword ptr [rax+104], 0
  mov qword ptr [rax+112], 0
  mov qword ptr [rbp-88], rax
  lea rax, [rip + vuna_Vunac_x46_Driver_x46_Dt_x46_Emit_x46_splitGenerate_lam18]
  mov rdx, [rbp-88]
  mov qword ptr [rdx], rax
  mov qword ptr [rdx+8], 2
  mov rax, [rbp-16]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-24]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-32]
  mov qword ptr [rdx+32], rax
  mov rax, [rbp-40]
  mov qword ptr [rdx+40], rax
  mov rax, [rbp-48]
  mov qword ptr [rdx+48], rax
  mov rax, [rbp-56]
  mov qword ptr [rdx+56], rax
  mov rax, [rbp-64]
  mov qword ptr [rdx+64], rax
  mov rax, [rbp-72]
  mov qword ptr [rdx+72], rax
  mov rax, [rbp-80]
  mov qword ptr [rdx+80], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Driver_x46_Dt_x46_Emit_x46_splitGenerate_lam16
vuna_Vunac_x46_Driver_x46_Dt_x46_Emit_x46_splitGenerate_lam16:
  push rbp
  mov rbp, rsp
  sub rsp, 176
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-176], 0
  mov qword ptr [rbp-128], 0
  mov qword ptr [rbp-112], 0
  mov qword ptr [rbp-80], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov rax, [rdi+24]
  mov qword ptr [rbp-24], rax
  mov rax, [rdi+32]
  mov qword ptr [rbp-32], rax
  mov rax, [rdi+40]
  mov qword ptr [rbp-40], rax
  mov rax, [rdi+48]
  mov qword ptr [rbp-48], rax
  mov rax, [rdi+56]
  mov qword ptr [rbp-56], rax
  mov rax, [rdi+64]
  mov qword ptr [rbp-64], rax
  mov rax, [rdi+72]
  mov qword ptr [rbp-72], rax
  mov rax, rsi
  mov qword ptr [rbp-88], rdx
  mov rdi, 80
  call rt_alloc_fast
  mov qword ptr [rax+80], 0
  mov qword ptr [rax+88], 0
  mov qword ptr [rax+96], 0
  mov qword ptr [rax+104], 0
  mov qword ptr [rax+112], 0
  mov qword ptr [rbp-96], rax
  lea rax, [rip + vuna_Vunac_x46_Driver_x46_Dt_x46_Emit_x46_splitGenerate_lam17]
  mov rdx, [rbp-96]
  mov qword ptr [rdx], rax
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-16]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-24]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-32]
  mov qword ptr [rdx+32], rax
  mov rax, [rbp-40]
  mov qword ptr [rdx+40], rax
  mov rax, [rbp-48]
  mov qword ptr [rdx+48], rax
  mov rax, [rbp-56]
  mov qword ptr [rdx+56], rax
  mov rax, [rbp-64]
  mov qword ptr [rdx+64], rax
  mov rax, [rbp-72]
  mov qword ptr [rdx+72], rax
  mov rax, rdx
  mov qword ptr [rbp-104], rax
  lea rax, [rip + vuna_static_vuna_gv_Base_x46_Data_x46_List_x46_map_2]
  lea rax, [rip + vuna_static_vuna_gv_Vunac_x46_Frontend_x46_Packages_x46_Pkg_x46_rootDir_1]
  mov qword ptr [rbp-120], rax
  lea rax, [rip + vuna_static_vuna_gv_Vunac_x46_Frontend_x46_Packages_x46_Pkg_x46_contextAllRoots_1]
  mov rdi, [rbp-24]
  call vuna_Vunac_x46_Frontend_x46_Packages_x46_Pkg_x46_contextAllRoots
  mov qword ptr [rbp-136], rax
  mov rdi, [rbp-120]
  mov rsi, rax
  call vuna_Base_x46_Data_x46_List_x46_map
  mov qword ptr [rbp-144], rax
  mov rax, [rbp-104]
  mov qword ptr [rbp-152], rax
  mov rax, [rbp-144]
  mov qword ptr [rbp-160], rax
  mov rsi, rax
  mov rdi, [rbp-152]
  mov r11, [rdi]
  call r11
  mov qword ptr [rbp-168], rax
  mov rdi, rax
  mov rsi, [rbp-88]
  mov rsp, rbp
  pop rbp
  jmp rt_m_run_eff
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Driver_x46_Dt_x46_Emit_x46_splitGenerate
vuna_Vunac_x46_Driver_x46_Dt_x46_Emit_x46_splitGenerate:
  mov rax, 6852
  mov [rip + rt_alloc_owner], rax
  push rbp
  mov rbp, rsp
  sub rsp, 112
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov rax, rsi
  mov rax, rdx
  mov rax, rcx
  mov qword ptr [rbp-48], r8
  mov qword ptr [rbp-56], r9
  mov rax, [rbp+16]
  mov qword ptr [rbp-64], rax
  mov rax, [rbp+24]
  mov qword ptr [rbp-72], rax
  mov rax, [rbp+32]
  mov qword ptr [rbp-80], rax
  mov rax, [rbp+40]
  mov qword ptr [rbp-88], rax
  mov rax, [rbp+48]
  mov qword ptr [rbp-96], rax
  .L15:
  mov rdi, 80
  call rt_alloc_fast
  mov qword ptr [rax+80], 0
  mov qword ptr [rax+88], 0
  mov qword ptr [rax+96], 0
  mov qword ptr [rax+104], 0
  mov qword ptr [rax+112], 0
  mov qword ptr [rbp-104], rax
  lea rax, [rip + vuna_Vunac_x46_Driver_x46_Dt_x46_Emit_x46_splitGenerate_lam16]
  mov rdx, [rbp-104]
  mov qword ptr [rdx], rax
  mov qword ptr [rdx+8], 2
  mov rax, [rbp-16]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-48]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-56]
  mov qword ptr [rdx+32], rax
  mov rax, [rbp-64]
  mov qword ptr [rdx+40], rax
  mov rax, [rbp-72]
  mov qword ptr [rdx+48], rax
  mov rax, [rbp-80]
  mov qword ptr [rdx+56], rax
  mov rax, [rbp-88]
  mov qword ptr [rdx+64], rax
  mov rax, [rbp-96]
  mov qword ptr [rdx+72], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Driver_x46_Dt_x46_Emit_x46_dtSplitPartsOursWith_lam26
vuna_Vunac_x46_Driver_x46_Dt_x46_Emit_x46_dtSplitPartsOursWith_lam26:
  push rbp
  mov rbp, rsp
  sub rsp, 48
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-48], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov qword ptr [rbp-24], rsi
  mov rdi, rsi
  call vuna_Vunac_x46_Loader_x46_Modules_x46_modulePackageOf
  mov qword ptr [rbp-32], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-40], rax
  mov rdi, [rbp-32]
  mov rsi, rax
  call rt_str_eq
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Driver_x46_Dt_x46_Emit_x46_dtSplitPartsOursWith_lam29
vuna_Vunac_x46_Driver_x46_Dt_x46_Emit_x46_dtSplitPartsOursWith_lam29:
  push rbp
  mov rbp, rsp
  sub rsp, 80
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-80], 0
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-24], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov rax, rsi
  mov qword ptr [rbp-40], rdx
  mov rax, [rbp-16]
  mov qword ptr [rbp-48], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-56], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-48]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-64], rax
  call rt_alloc32
  mov qword ptr [rbp-72], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-40]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-64]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Driver_x46_Dt_x46_Emit_x46_dtSplitPartsOursWith_lam37
vuna_Vunac_x46_Driver_x46_Dt_x46_Emit_x46_dtSplitPartsOursWith_lam37:
  push rbp
  mov rbp, rsp
  sub rsp, 64
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-24], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov rax, rsi
  mov qword ptr [rbp-40], rdx
  mov rax, [rbp-16]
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
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Driver_x46_Dt_x46_Emit_x46_dtSplitPartsOursWith_lam32
vuna_Vunac_x46_Driver_x46_Dt_x46_Emit_x46_dtSplitPartsOursWith_lam32:
  push rbp
  mov rbp, rsp
  sub rsp, 128
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-72], 0
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-24], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov rax, rsi
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 1
  jne .L33
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-56], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-64], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-56]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L34
  .L33:
  cmp qword ptr [rbp-40], 0
  jne .L35
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-80], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-88], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-96], rax
  mov rax, [rbp-80]
  mov rdx, [rbp-96]
  mov qword ptr [rdx], rax
  mov rax, [rbp-88]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-104], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-112], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-104]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L36
  .L35:
  call rt_trap_impossible
  .L36:
  .L34:
  mov qword ptr [rbp-120], rax
  call rt_alloc32
  mov qword ptr [rbp-128], rax
  lea rax, [rip + vuna_Vunac_x46_Driver_x46_Dt_x46_Emit_x46_dtSplitPartsOursWith_lam37]
  mov rdx, [rbp-128]
  mov qword ptr [rdx], rax
  mov qword ptr [rdx+8], 2
  mov rax, [rbp-120]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Driver_x46_Dt_x46_Emit_x46_dtSplitPartsOursWith_lam39
vuna_Vunac_x46_Driver_x46_Dt_x46_Emit_x46_dtSplitPartsOursWith_lam39:
  push rbp
  mov rbp, rsp
  sub rsp, 96
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-96], 0
  mov qword ptr [rbp-64], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov rax, [rdi+24]
  mov qword ptr [rbp-24], rax
  mov rax, [rdi+32]
  mov qword ptr [rbp-32], rax
  mov qword ptr [rbp-40], rsi
  mov rax, [rbp-16]
  mov qword ptr [rbp-48], rax
  mov rax, rsi
  mov qword ptr [rbp-56], rax
  mov rsi, rax
  mov rdi, [rbp-48]
  mov r11, [rdi]
  call r11
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-80], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-88], rax
  mov rax, [rbp-72]
  mov rax, [rax+8]
  cmp rax, 2
  jne .L40
  mov rsi, [rbp-80]
  mov rdx, [rbp-88]
  mov rdi, [rbp-72]
  mov r11, [rdi]
  call r11
  jmp .L41
  .L40:
  mov rax, [rbp-88]
  push rax
  mov rax, [rbp-80]
  push rax
  mov rdx, rsp
  mov rsi, 2
  mov rdi, [rbp-72]
  call rt_apply
  add rsp, 16
  .L41:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Driver_x46_Dt_x46_Emit_x46_dtSplitPartsOursWith_lam38
vuna_Vunac_x46_Driver_x46_Dt_x46_Emit_x46_dtSplitPartsOursWith_lam38:
  push rbp
  mov rbp, rsp
  sub rsp, 80
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-80], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov rax, [rdi+24]
  mov qword ptr [rbp-24], rax
  mov qword ptr [rbp-32], rsi
  mov qword ptr [rbp-40], rdx
  mov rax, [rbp-16]
  mov qword ptr [rbp-48], rax
  mov rax, rsi
  mov qword ptr [rbp-56], rax
  mov rdi, 40
  call rt_alloc_fast
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-64], rax
  lea rax, [rip + vuna_Vunac_x46_Driver_x46_Dt_x46_Emit_x46_dtSplitPartsOursWith_lam39]
  mov rdx, [rbp-64]
  mov qword ptr [rdx], rax
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-24]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-32]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-40]
  mov qword ptr [rdx+32], rax
  mov rax, rdx
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-48]
  mov rax, [rax+8]
  cmp rax, 2
  jne .L42
  mov rsi, [rbp-56]
  mov rdx, [rbp-72]
  mov rdi, [rbp-48]
  mov r11, [rdi]
  call r11
  jmp .L43
  .L42:
  mov rax, [rbp-72]
  push rax
  mov rax, [rbp-56]
  push rax
  mov rdx, rsp
  mov rsi, 2
  mov rdi, [rbp-48]
  call rt_apply
  add rsp, 16
  .L43:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Driver_x46_Dt_x46_Emit_x46_dtSplitPartsOursWith
vuna_Vunac_x46_Driver_x46_Dt_x46_Emit_x46_dtSplitPartsOursWith:
  mov rax, 6853
  mov [rip + rt_alloc_owner], rax
  push rbp
  mov rbp, rsp
  sub rsp, 688
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  mov qword ptr [rbp-40], rcx
  mov qword ptr [rbp-48], r8
  mov rax, r9
  mov rax, [rbp+16]
  mov qword ptr [rbp-64], rax
  mov rax, [rbp+24]
  mov qword ptr [rbp-72], rax
  mov rax, [rbp+32]
  mov qword ptr [rbp-80], rax
  mov rax, [rbp+40]
  mov qword ptr [rbp-88], rax
  mov rax, [rbp+48]
  mov qword ptr [rbp-96], rax
  .L25:
  mov rdi, [rbp-48]
  call vuna_Vunac_x46_Frontend_x46_Packages_x46_Pkg_x46_contextPackageName
  mov qword ptr [rbp-104], rax
  mov rdi, [rbp-64]
  call vuna_Base_x46_Data_x46_Tuple_x46_Ops_x46_secondOf
  mov qword ptr [rbp-112], rax
  mov rdi, rax
  call vuna_Vunac_x46_Loader_x46_Modules_x46_moduleTopoOrder
  mov qword ptr [rbp-120], rax
  call rt_alloc32
  mov qword ptr [rbp-128], rax
  lea rax, [rip + vuna_Vunac_x46_Driver_x46_Dt_x46_Emit_x46_dtSplitPartsOursWith_lam26]
  mov rdx, [rbp-128]
  mov qword ptr [rdx], rax
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-104]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-136], rdx
  mov rax, [rbp-120]
  mov qword ptr [rbp-144], rax
  mov rdi, [rbp-136]
  mov rsi, rax
  call vuna_Base_x46_Data_x46_List_x46_filter
  mov qword ptr [rbp-152], rax
  lea rax, [rip + vuna_static_vuna_gv_Vunac_x46_Loader_x46_Modules_x46_moduleDeclsOf_1]
  mov qword ptr [rbp-160], rax
  mov rax, [rbp-152]
  mov qword ptr [rbp-168], rax
  mov rdi, [rbp-160]
  mov rsi, rax
  call vuna_Base_x46_Data_x46_List_x46_concatMap
  mov qword ptr [rbp-176], rax
  mov rdi, [rbp-64]
  call vuna_Base_x46_Data_x46_Tuple_x46_Ops_x46_firstOf
  mov qword ptr [rbp-184], rax
  mov rdi, [rbp-176]
  mov rsi, rax
  call vuna_Base_x46_Data_x46_List_x46_append
  mov qword ptr [rbp-192], rax
  lea rax, [rip + vuna_static_vuna_gv_Vunac_x46_Driver_x46_Iface_x46_msRecordsOf_1]
  mov qword ptr [rbp-200], rax
  mov rax, [rbp-80]
  mov qword ptr [rbp-208], rax
  mov rdi, [rbp-200]
  mov rsi, rax
  call vuna_Base_x46_Data_x46_List_x46_concatMap
  mov qword ptr [rbp-216], rax
  lea rax, [rip + vuna_static_vuna_gv_Vunac_x46_Driver_x46_Iface_x46_msPreparedOf_1]
  mov qword ptr [rbp-224], rax
  mov rax, [rbp-80]
  mov qword ptr [rbp-232], rax
  mov rdi, [rbp-224]
  mov rsi, rax
  call vuna_Base_x46_Data_x46_List_x46_concatMap
  mov qword ptr [rbp-240], rax
  mov rdi, [rbp-72]
  call vuna_Vunac_x46_Driver_x46_Dt_x46_ElabStart_x46_depStartOf
  mov qword ptr [rbp-248], rax
  mov rdi, rax
  call vuna_Base_x46_Data_x46_Tuple_x46_Ops_x46_firstOf
  mov qword ptr [rbp-256], rax
  mov rdi, [rbp-248]
  call vuna_Base_x46_Data_x46_Tuple_x46_Ops_x46_secondOf
  mov qword ptr [rbp-264], rax
  mov rax, [rbp-216]
  mov qword ptr [rbp-272], rax
  mov rax, [rbp-240]
  mov qword ptr [rbp-280], rax
  mov rax, [rbp-192]
  mov qword ptr [rbp-288], rax
  mov rdi, [rbp-256]
  mov rsi, [rbp-264]
  mov rdx, [rbp-272]
  mov rcx, [rbp-280]
  mov r8, rax
  call vuna_Vunac_x46_Driver_x46_Dt_x46_Util_x46_dtElabFullWithPrepared
  mov qword ptr [rbp-296], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-304], rax
  cmp qword ptr [rbp-304], 1
  jne .L27
  mov rdx, [rbp-296]
  mov rax, [rdx+8]
  mov qword ptr [rbp-312], rax
  call rt_alloc32
  mov qword ptr [rbp-320], rax
  lea rax, [rip + vuna_Vunac_x46_Driver_x46_Dt_x46_Emit_x46_dtSplitPartsOursWith_lam29]
  mov rdx, [rbp-320]
  mov qword ptr [rdx], rax
  mov qword ptr [rdx+8], 2
  mov rax, [rbp-312]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  jmp .L28
  .L27:
  cmp qword ptr [rbp-304], 0
  jne .L30
  .L27x:
  mov rdx, [rbp-296]
  mov rax, [rdx+8]
  mov qword ptr [rbp-328], rax
  lea rax, [rip + vuna_static_vuna_gv_Vunac_x46_Driver_x46_Cache_x46_cachedDatas_1]
  mov qword ptr [rbp-336], rax
  mov rax, [rbp-72]
  mov qword ptr [rbp-344], rax
  mov rdi, [rbp-336]
  mov rsi, rax
  call vuna_Base_x46_Data_x46_List_x46_concatMap
  mov qword ptr [rbp-352], rax
  mov rdi, [rbp-328]
  call vuna_Vunac_x46_Elab_x46_Types_x46_dtProgDatas
  mov qword ptr [rbp-360], rax
  mov rdi, [rbp-352]
  mov rsi, rax
  call vuna_Base_x46_Data_x46_List_x46_append
  mov qword ptr [rbp-368], rax
  lea rax, [rip + vuna_static_vuna_gv_Vunac_x46_Driver_x46_Cache_x46_cachedDefs_1]
  mov qword ptr [rbp-376], rax
  mov rax, [rbp-72]
  mov qword ptr [rbp-384], rax
  mov rdi, [rbp-376]
  mov rsi, rax
  call vuna_Base_x46_Data_x46_List_x46_concatMap
  mov qword ptr [rbp-392], rax
  mov rdi, [rbp-328]
  call vuna_Vunac_x46_Elab_x46_Types_x46_dtProgDefs
  mov qword ptr [rbp-400], rax
  mov rdi, [rbp-392]
  mov rsi, rax
  call vuna_Base_x46_Data_x46_List_x46_append
  mov qword ptr [rbp-408], rax
  mov rdi, [rbp-328]
  call vuna_Vunac_x46_Elab_x46_Types_x46_dtProgGoals
  mov qword ptr [rbp-416], rax
  mov rdi, [rbp-328]
  call vuna_Vunac_x46_Elab_x46_Types_x46_dtProgSols
  mov qword ptr [rbp-424], rax
  mov rdi, [rbp-328]
  call vuna_Vunac_x46_Elab_x46_Types_x46_dtProgGlobals
  mov qword ptr [rbp-432], rax
  mov rdi, [rbp-328]
  call vuna_Vunac_x46_Elab_x46_Types_x46_dtProgInsts
  mov qword ptr [rbp-440], rax
  mov rdi, [rbp-328]
  call vuna_Vunac_x46_Elab_x46_Types_x46_dtProgClasses
  mov qword ptr [rbp-448], rax
  mov rax, [rbp-328]
  mov qword ptr [rbp-456], rax
  mov rdx, rax
  mov rax, [rdx+56]
  mov qword ptr [rbp-464], rax
  mov rax, [rbp-328]
  mov qword ptr [rbp-472], rax
  mov rdx, rax
  mov rax, [rdx+64]
  mov qword ptr [rbp-480], rax
  mov rdi, [rbp-328]
  call vuna_Vunac_x46_Elab_x46_Types_x46_dtProgWarnings
  mov qword ptr [rbp-488], rax
  mov rdi, 80
  call rt_alloc_fast
  mov qword ptr [rax+80], 0
  mov qword ptr [rax+88], 0
  mov qword ptr [rax+96], 0
  mov qword ptr [rax+104], 0
  mov qword ptr [rax+112], 0
  mov qword ptr [rbp-496], rax
  mov rax, [rbp-368]
  mov rdx, [rbp-496]
  mov qword ptr [rdx], rax
  mov rax, [rbp-408]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-416]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-424]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-432]
  mov qword ptr [rdx+32], rax
  mov rax, [rbp-440]
  mov qword ptr [rdx+40], rax
  mov rax, [rbp-448]
  mov qword ptr [rdx+48], rax
  mov rax, [rbp-464]
  mov qword ptr [rdx+56], rax
  mov rax, [rbp-480]
  mov qword ptr [rdx+64], rax
  mov rax, [rbp-488]
  mov qword ptr [rdx+72], rax
  mov qword ptr [rbp-504], rdx
  mov rdi, [rbp-48]
  mov rsi, [rbp-120]
  mov rdx, [rbp-80]
  call vuna_Vunac_x46_Driver_x46_Dt_x46_Emit_x46_unitOwnersOfModules
  mov qword ptr [rbp-512], rax
  mov rax, [rbp-328]
  mov qword ptr [rbp-520], rax
  mov rdi, [rbp-64]
  call vuna_Base_x46_Data_x46_Tuple_x46_Ops_x46_secondOf
  mov qword ptr [rbp-528], rax
  mov rdi, [rbp-64]
  call vuna_Base_x46_Data_x46_Tuple_x46_Ops_x46_firstOf
  mov qword ptr [rbp-536], rax
  mov rdi, [rbp-72]
  call vuna_Vunac_x46_Driver_x46_Dt_x46_Util_x46_cachedNamesOf
  mov qword ptr [rbp-544], rax
  mov rdi, [rbp-328]
  call vuna_Vunac_x46_Elab_x46_Types_x46_dtProgWarnings
  mov qword ptr [rbp-552], rax
  mov rdi, 40
  call rt_alloc_fast
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-560], rax
  mov rax, [rbp-520]
  mov rdx, [rbp-560]
  mov qword ptr [rdx], rax
  mov rax, [rbp-528]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-536]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-544]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-552]
  mov qword ptr [rdx+32], rax
  mov qword ptr [rbp-568], rdx
  mov rax, [rbp-16]
  mov qword ptr [rbp-576], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-584], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-592], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-600], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-608], rax
  mov rax, [rbp-512]
  mov qword ptr [rbp-616], rax
  mov rdi, [rbp-64]
  call vuna_Base_x46_Data_x46_Tuple_x46_Ops_x46_firstOf
  mov qword ptr [rbp-624], rax
  mov rax, [rbp-504]
  mov qword ptr [rbp-632], rax
  mov rax, [rbp-88]
  mov qword ptr [rbp-640], rax
  mov rax, [rbp-96]
  mov qword ptr [rbp-648], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-656], rax
  sub rsp, 8
  push rax
  mov rax, [rbp-648]
  push rax
  mov rax, [rbp-640]
  push rax
  mov rax, [rbp-632]
  push rax
  mov rax, [rbp-624]
  push rax
  mov rdi, [rbp-576]
  mov rsi, [rbp-584]
  mov rdx, [rbp-592]
  mov rcx, [rbp-600]
  mov r8, [rbp-608]
  mov r9, [rbp-616]
  call vuna_Vunac_x46_Driver_x46_Dt_x46_Emit_x46_splitGenerate
  add rsp, 48
  mov qword ptr [rbp-664], rax
  call rt_alloc32
  mov qword ptr [rbp-672], rax
  lea rax, [rip + vuna_Vunac_x46_Driver_x46_Dt_x46_Emit_x46_dtSplitPartsOursWith_lam32]
  mov rdx, [rbp-672]
  mov qword ptr [rdx], rax
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-568]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-680], rdx
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-688], rax
  lea rax, [rip + vuna_Vunac_x46_Driver_x46_Dt_x46_Emit_x46_dtSplitPartsOursWith_lam38]
  mov rdx, [rbp-688]
  mov qword ptr [rdx], rax
  mov qword ptr [rdx+8], 2
  mov rax, [rbp-664]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-680]
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  jmp .L31
  .L30:
  call rt_trap_impossible
  .L31:
  .L28:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Driver_x46_Dt_x46_Emit_x46_dtSplitProjectWithIfaces_lam49
vuna_Vunac_x46_Driver_x46_Dt_x46_Emit_x46_dtSplitProjectWithIfaces_lam49:
  push rbp
  mov rbp, rsp
  sub rsp, 80
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-80], 0
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-24], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov rax, rsi
  mov qword ptr [rbp-40], rdx
  mov rax, [rbp-16]
  mov qword ptr [rbp-48], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-56], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-48]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-64], rax
  call rt_alloc32
  mov qword ptr [rbp-72], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-40]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-64]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_gv_Vunac_x46_Driver_x46_Dt_x46_Emit_x46_dtSplitPartsOursWith
vuna_gv_Vunac_x46_Driver_x46_Dt_x46_Emit_x46_dtSplitPartsOursWith:
  push rbp
  mov rbp, rsp
  sub rsp, 96
  mov qword ptr [rbp-8], 0
  mov rax, rsi
  mov qword ptr [rbp-16], rax
  mov rax, rdx
  mov qword ptr [rbp-24], rax
  mov rax, rcx
  mov qword ptr [rbp-32], rax
  mov rax, r8
  mov qword ptr [rbp-40], rax
  mov rax, r9
  mov qword ptr [rbp-48], rax
  mov rax, [rbp+16]
  mov qword ptr [rbp-56], rax
  mov rax, [rbp+24]
  mov qword ptr [rbp-64], rax
  mov rax, [rbp+32]
  mov qword ptr [rbp-72], rax
  mov rax, [rbp+40]
  mov qword ptr [rbp-80], rax
  mov rax, [rbp+48]
  mov qword ptr [rbp-88], rax
  mov rax, [rbp+56]
  mov qword ptr [rbp-96], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp+16], rax
  mov rax, [rbp-72]
  mov qword ptr [rbp+24], rax
  mov rax, [rbp-80]
  mov qword ptr [rbp+32], rax
  mov rax, [rbp-88]
  mov qword ptr [rbp+40], rax
  mov rax, [rbp-96]
  mov qword ptr [rbp+48], rax
  mov rdi, [rbp-16]
  mov rsi, [rbp-24]
  mov rdx, [rbp-32]
  mov rcx, [rbp-40]
  mov r8, [rbp-48]
  mov r9, [rbp-56]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vunac_x46_Driver_x46_Dt_x46_Emit_x46_dtSplitPartsOursWith
.globl vuna_Vunac_x46_Driver_x46_Dt_x46_Emit_x46_dtSplitProjectWithIfaces_lam52
vuna_Vunac_x46_Driver_x46_Dt_x46_Emit_x46_dtSplitProjectWithIfaces_lam52:
  push rbp
  mov rbp, rsp
  sub rsp, 224
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-120], 0
  mov qword ptr [rbp-112], 0
  mov qword ptr [rbp-96], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov rax, [rdi+24]
  mov qword ptr [rbp-24], rax
  mov rax, [rdi+32]
  mov qword ptr [rbp-32], rax
  mov rax, [rdi+40]
  mov qword ptr [rbp-40], rax
  mov rax, [rdi+48]
  mov qword ptr [rbp-48], rax
  mov rax, [rdi+56]
  mov qword ptr [rbp-56], rax
  mov rax, [rdi+64]
  mov qword ptr [rbp-64], rax
  mov rax, [rdi+72]
  mov qword ptr [rbp-72], rax
  mov rax, [rdi+80]
  mov qword ptr [rbp-80], rax
  mov rax, [rdi+88]
  mov qword ptr [rbp-88], rax
  mov rax, rsi
  mov qword ptr [rbp-104], rdx
  lea rax, [rip + vuna_static_vuna_gv_Vunac_x46_Driver_x46_Dt_x46_Emit_x46_dtSplitPartsOursWith_11]
  lea rax, [rip + vuna_static_vuna_gv_Vunac_x46_Driver_x46_Dt_x46_Util_x46_resolvedParts_1]
  mov rdi, [rbp-80]
  call vuna_Vunac_x46_Driver_x46_Dt_x46_Util_x46_resolvedParts
  mov qword ptr [rbp-128], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-136], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-144], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-152], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-160], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-168], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-176], rax
  mov rax, [rbp-128]
  mov qword ptr [rbp-184], rax
  mov rax, [rbp-88]
  mov qword ptr [rbp-192], rax
  mov rax, [rbp-72]
  mov qword ptr [rbp-200], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-208], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-216], rax
  sub rsp, 8
  push rax
  mov rax, [rbp-208]
  push rax
  mov rax, [rbp-200]
  push rax
  mov rax, [rbp-192]
  push rax
  mov rax, [rbp-184]
  push rax
  mov rdi, [rbp-136]
  mov rsi, [rbp-144]
  mov rdx, [rbp-152]
  mov rcx, [rbp-160]
  mov r8, [rbp-168]
  mov r9, [rbp-176]
  call vuna_Vunac_x46_Driver_x46_Dt_x46_Emit_x46_dtSplitPartsOursWith
  add rsp, 48
  mov qword ptr [rbp-224], rax
  mov rdi, rax
  mov rsi, [rbp-104]
  call rt_m_run_eff
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Driver_x46_Dt_x46_Emit_x46_dtSplitProjectWithIfaces_lam55
vuna_Vunac_x46_Driver_x46_Dt_x46_Emit_x46_dtSplitProjectWithIfaces_lam55:
  push rbp
  mov rbp, rsp
  sub rsp, 64
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-24], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov rax, rsi
  mov qword ptr [rbp-40], rdx
  mov rax, [rbp-16]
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
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Driver_x46_Dt_x46_Emit_x46_dtSplitProjectWithIfaces_lam54
vuna_Vunac_x46_Driver_x46_Dt_x46_Emit_x46_dtSplitProjectWithIfaces_lam54:
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-24], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov rax, rsi
  call rt_alloc32
  mov qword ptr [rbp-32], rax
  lea rax, [rip + vuna_Vunac_x46_Driver_x46_Dt_x46_Emit_x46_dtSplitProjectWithIfaces_lam55]
  mov rdx, [rbp-32]
  mov qword ptr [rdx], rax
  mov qword ptr [rdx+8], 2
  mov rax, [rbp-16]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Driver_x46_Dt_x46_Emit_x46_dtSplitProjectWithIfaces_lam57
vuna_Vunac_x46_Driver_x46_Dt_x46_Emit_x46_dtSplitProjectWithIfaces_lam57:
  push rbp
  mov rbp, rsp
  sub rsp, 96
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-96], 0
  mov qword ptr [rbp-64], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov rax, [rdi+24]
  mov qword ptr [rbp-24], rax
  mov rax, [rdi+32]
  mov qword ptr [rbp-32], rax
  mov qword ptr [rbp-40], rsi
  mov rax, [rbp-16]
  mov qword ptr [rbp-48], rax
  mov rax, rsi
  mov qword ptr [rbp-56], rax
  mov rsi, rax
  mov rdi, [rbp-48]
  mov r11, [rdi]
  call r11
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-80], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-88], rax
  mov rax, [rbp-72]
  mov rax, [rax+8]
  cmp rax, 2
  jne .L58
  mov rsi, [rbp-80]
  mov rdx, [rbp-88]
  mov rdi, [rbp-72]
  mov r11, [rdi]
  call r11
  jmp .L59
  .L58:
  mov rax, [rbp-88]
  push rax
  mov rax, [rbp-80]
  push rax
  mov rdx, rsp
  mov rsi, 2
  mov rdi, [rbp-72]
  call rt_apply
  add rsp, 16
  .L59:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Driver_x46_Dt_x46_Emit_x46_dtSplitProjectWithIfaces_lam56
vuna_Vunac_x46_Driver_x46_Dt_x46_Emit_x46_dtSplitProjectWithIfaces_lam56:
  push rbp
  mov rbp, rsp
  sub rsp, 80
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-80], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov rax, [rdi+24]
  mov qword ptr [rbp-24], rax
  mov qword ptr [rbp-32], rsi
  mov qword ptr [rbp-40], rdx
  mov rax, [rbp-16]
  mov qword ptr [rbp-48], rax
  mov rax, rsi
  mov qword ptr [rbp-56], rax
  mov rdi, 40
  call rt_alloc_fast
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-64], rax
  lea rax, [rip + vuna_Vunac_x46_Driver_x46_Dt_x46_Emit_x46_dtSplitProjectWithIfaces_lam57]
  mov rdx, [rbp-64]
  mov qword ptr [rdx], rax
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-24]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-32]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-40]
  mov qword ptr [rdx+32], rax
  mov rax, rdx
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-48]
  mov rax, [rax+8]
  cmp rax, 2
  jne .L60
  mov rsi, [rbp-56]
  mov rdx, [rbp-72]
  mov rdi, [rbp-48]
  mov r11, [rdi]
  call r11
  jmp .L61
  .L60:
  mov rax, [rbp-72]
  push rax
  mov rax, [rbp-56]
  push rax
  mov rdx, rsp
  mov rsi, 2
  mov rdi, [rbp-48]
  call rt_apply
  add rsp, 16
  .L61:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Driver_x46_Dt_x46_Emit_x46_dtSplitProjectWithIfaces_lam53
vuna_Vunac_x46_Driver_x46_Dt_x46_Emit_x46_dtSplitProjectWithIfaces_lam53:
  push rbp
  mov rbp, rsp
  sub rsp, 64
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-16], rsi
  lea rax, [rip + .Llit_2]
  mov qword ptr [rbp-24], rax
  mov rdi, rax
  call vuna_Vunac_x46_Base_x46_CompilerObs_x46_obsMarkEff
  mov qword ptr [rbp-32], rax
  call rt_alloc32
  mov qword ptr [rbp-40], rax
  lea rax, [rip + vuna_Vunac_x46_Driver_x46_Dt_x46_Emit_x46_dtSplitProjectWithIfaces_lam54]
  mov rdx, [rbp-40]
  mov qword ptr [rdx], rax
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-16]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-48], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-56], rax
  lea rax, [rip + vuna_Vunac_x46_Driver_x46_Dt_x46_Emit_x46_dtSplitProjectWithIfaces_lam56]
  mov rdx, [rbp-56]
  mov qword ptr [rdx], rax
  mov qword ptr [rdx+8], 2
  mov rax, [rbp-32]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-48]
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Driver_x46_Dt_x46_Emit_x46_dtSplitProjectWithIfaces_lam63
vuna_Vunac_x46_Driver_x46_Dt_x46_Emit_x46_dtSplitProjectWithIfaces_lam63:
  push rbp
  mov rbp, rsp
  sub rsp, 96
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-96], 0
  mov qword ptr [rbp-64], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov rax, [rdi+24]
  mov qword ptr [rbp-24], rax
  mov rax, [rdi+32]
  mov qword ptr [rbp-32], rax
  mov qword ptr [rbp-40], rsi
  mov rax, [rbp-16]
  mov qword ptr [rbp-48], rax
  mov rax, rsi
  mov qword ptr [rbp-56], rax
  mov rsi, rax
  mov rdi, [rbp-48]
  mov r11, [rdi]
  call r11
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-80], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-88], rax
  mov rax, [rbp-72]
  mov rax, [rax+8]
  cmp rax, 2
  jne .L64
  mov rsi, [rbp-80]
  mov rdx, [rbp-88]
  mov rdi, [rbp-72]
  mov r11, [rdi]
  call r11
  jmp .L65
  .L64:
  mov rax, [rbp-88]
  push rax
  mov rax, [rbp-80]
  push rax
  mov rdx, rsp
  mov rsi, 2
  mov rdi, [rbp-72]
  call rt_apply
  add rsp, 16
  .L65:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Driver_x46_Dt_x46_Emit_x46_dtSplitProjectWithIfaces_lam62
vuna_Vunac_x46_Driver_x46_Dt_x46_Emit_x46_dtSplitProjectWithIfaces_lam62:
  push rbp
  mov rbp, rsp
  sub rsp, 80
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-80], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov rax, [rdi+24]
  mov qword ptr [rbp-24], rax
  mov qword ptr [rbp-32], rsi
  mov qword ptr [rbp-40], rdx
  mov rax, [rbp-16]
  mov qword ptr [rbp-48], rax
  mov rax, rsi
  mov qword ptr [rbp-56], rax
  mov rdi, 40
  call rt_alloc_fast
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-64], rax
  lea rax, [rip + vuna_Vunac_x46_Driver_x46_Dt_x46_Emit_x46_dtSplitProjectWithIfaces_lam63]
  mov rdx, [rbp-64]
  mov qword ptr [rdx], rax
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-24]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-32]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-40]
  mov qword ptr [rdx+32], rax
  mov rax, rdx
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-48]
  mov rax, [rax+8]
  cmp rax, 2
  jne .L66
  mov rsi, [rbp-56]
  mov rdx, [rbp-72]
  mov rdi, [rbp-48]
  mov r11, [rdi]
  call r11
  jmp .L67
  .L66:
  mov rax, [rbp-72]
  push rax
  mov rax, [rbp-56]
  push rax
  mov rdx, rsp
  mov rsi, 2
  mov rdi, [rbp-48]
  call rt_apply
  add rsp, 16
  .L67:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Driver_x46_Dt_x46_Emit_x46_dtSplitProjectWithIfaces_lam46
vuna_Vunac_x46_Driver_x46_Dt_x46_Emit_x46_dtSplitProjectWithIfaces_lam46:
  push rbp
  mov rbp, rsp
  sub rsp, 208
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-208], 0
  mov qword ptr [rbp-80], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov rax, [rdi+24]
  mov qword ptr [rbp-24], rax
  mov rax, [rdi+32]
  mov qword ptr [rbp-32], rax
  mov rax, [rdi+40]
  mov qword ptr [rbp-40], rax
  mov rax, [rdi+48]
  mov qword ptr [rbp-48], rax
  mov rax, [rdi+56]
  mov qword ptr [rbp-56], rax
  mov rax, [rdi+64]
  mov qword ptr [rbp-64], rax
  mov rax, [rdi+72]
  mov qword ptr [rbp-72], rax
  mov rax, rsi
  mov qword ptr [rbp-88], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-96], rax
  cmp qword ptr [rbp-96], 1
  jne .L47
  mov rdx, [rbp-88]
  mov rax, [rdx+8]
  mov qword ptr [rbp-104], rax
  call rt_alloc32
  mov qword ptr [rbp-112], rax
  lea rax, [rip + vuna_Vunac_x46_Driver_x46_Dt_x46_Emit_x46_dtSplitProjectWithIfaces_lam49]
  mov rdx, [rbp-112]
  mov qword ptr [rdx], rax
  mov qword ptr [rdx+8], 2
  mov rax, [rbp-104]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  jmp .L48
  .L47:
  cmp qword ptr [rbp-96], 0
  jne .L50
  mov rdx, [rbp-88]
  mov rax, [rdx+8]
  mov qword ptr [rbp-120], rax
  mov rax, [rip + rt_caf_Vunac_x46_Driver_x46_Dt_x46_ElabStart_x46_depProgramsOf]
  mov qword ptr [rbp-128], rax
  mov rdi, [rbp-48]
  call vuna_Vunac_x46_Frontend_x46_Packages_x46_Pkg_x46_contextPackageName
  mov qword ptr [rbp-136], rax
  mov rdi, [rbp-120]
  call vuna_Vunac_x46_Driver_x46_Dt_x46_Util_x46_resolvedParts
  mov qword ptr [rbp-144], rax
  mov rdi, [rbp-72]
  call vuna_Vunac_x46_Driver_x46_Iface_x46_restoreDefLocsSpans
  mov qword ptr [rbp-152], rax
  mov rdi, [rbp-136]
  mov rsi, [rbp-144]
  mov rdx, rax
  call vuna_Vunac_x46_Driver_x46_Dt_x46_Materialize_x46_materializedDeps
  mov qword ptr [rbp-160], rax
  mov rsi, rax
  mov rdi, [rbp-128]
  mov r11, [rdi]
  call r11
  mov qword ptr [rbp-168], rax
  mov rdi, 96
  call rt_alloc_fast
  mov qword ptr [rax+96], 0
  mov qword ptr [rax+104], 0
  mov qword ptr [rax+112], 0
  mov qword ptr [rbp-176], rax
  lea rax, [rip + vuna_Vunac_x46_Driver_x46_Dt_x46_Emit_x46_dtSplitProjectWithIfaces_lam52]
  mov rdx, [rbp-176]
  mov qword ptr [rdx], rax
  mov qword ptr [rdx+8], 2
  mov rax, [rbp-16]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-24]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-32]
  mov qword ptr [rdx+32], rax
  mov rax, [rbp-40]
  mov qword ptr [rdx+40], rax
  mov rax, [rbp-48]
  mov qword ptr [rdx+48], rax
  mov rax, [rbp-56]
  mov qword ptr [rdx+56], rax
  mov rax, [rbp-64]
  mov qword ptr [rdx+64], rax
  mov rax, [rbp-72]
  mov qword ptr [rdx+72], rax
  mov rax, [rbp-120]
  mov qword ptr [rdx+80], rax
  mov rax, [rbp-168]
  mov qword ptr [rdx+88], rax
  mov rax, rdx
  jmp .L51
  .L50:
  call rt_trap_impossible
  .L51:
  .L48:
  mov qword ptr [rbp-184], rax
  lea rax, [rip + vuna_static_vuna_Vunac_x46_Driver_x46_Dt_x46_Emit_x46_dtSplitProjectWithIfaces_lam53_1]
  mov qword ptr [rbp-192], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-200], rax
  lea rax, [rip + vuna_Vunac_x46_Driver_x46_Dt_x46_Emit_x46_dtSplitProjectWithIfaces_lam62]
  mov rdx, [rbp-200]
  mov qword ptr [rdx], rax
  mov qword ptr [rdx+8], 2
  mov rax, [rbp-184]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-192]
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Driver_x46_Dt_x46_Emit_x46_dtSplitProjectWithIfaces_lam69
vuna_Vunac_x46_Driver_x46_Dt_x46_Emit_x46_dtSplitProjectWithIfaces_lam69:
  push rbp
  mov rbp, rsp
  sub rsp, 96
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-96], 0
  mov qword ptr [rbp-64], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov rax, [rdi+24]
  mov qword ptr [rbp-24], rax
  mov rax, [rdi+32]
  mov qword ptr [rbp-32], rax
  mov qword ptr [rbp-40], rsi
  mov rax, [rbp-16]
  mov qword ptr [rbp-48], rax
  mov rax, rsi
  mov qword ptr [rbp-56], rax
  mov rsi, rax
  mov rdi, [rbp-48]
  mov r11, [rdi]
  call r11
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-80], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-88], rax
  mov rax, [rbp-72]
  mov rax, [rax+8]
  cmp rax, 2
  jne .L70
  mov rsi, [rbp-80]
  mov rdx, [rbp-88]
  mov rdi, [rbp-72]
  mov r11, [rdi]
  call r11
  jmp .L71
  .L70:
  mov rax, [rbp-88]
  push rax
  mov rax, [rbp-80]
  push rax
  mov rdx, rsp
  mov rsi, 2
  mov rdi, [rbp-72]
  call rt_apply
  add rsp, 16
  .L71:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Driver_x46_Dt_x46_Emit_x46_dtSplitProjectWithIfaces_lam68
vuna_Vunac_x46_Driver_x46_Dt_x46_Emit_x46_dtSplitProjectWithIfaces_lam68:
  push rbp
  mov rbp, rsp
  sub rsp, 80
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-80], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov rax, [rdi+24]
  mov qword ptr [rbp-24], rax
  mov qword ptr [rbp-32], rsi
  mov qword ptr [rbp-40], rdx
  mov rax, [rbp-16]
  mov qword ptr [rbp-48], rax
  mov rax, rsi
  mov qword ptr [rbp-56], rax
  mov rdi, 40
  call rt_alloc_fast
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-64], rax
  lea rax, [rip + vuna_Vunac_x46_Driver_x46_Dt_x46_Emit_x46_dtSplitProjectWithIfaces_lam69]
  mov rdx, [rbp-64]
  mov qword ptr [rdx], rax
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-24]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-32]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-40]
  mov qword ptr [rdx+32], rax
  mov rax, rdx
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-48]
  mov rax, [rax+8]
  cmp rax, 2
  jne .L72
  mov rsi, [rbp-56]
  mov rdx, [rbp-72]
  mov rdi, [rbp-48]
  mov r11, [rdi]
  call r11
  jmp .L73
  .L72:
  mov rax, [rbp-72]
  push rax
  mov rax, [rbp-56]
  push rax
  mov rdx, rsp
  mov rsi, 2
  mov rdi, [rbp-48]
  call rt_apply
  add rsp, 16
  .L73:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Driver_x46_Dt_x46_Emit_x46_dtSplitProjectWithIfaces_lam45
vuna_Vunac_x46_Driver_x46_Dt_x46_Emit_x46_dtSplitProjectWithIfaces_lam45:
  push rbp
  mov rbp, rsp
  sub rsp, 176
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-80], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov rax, [rdi+24]
  mov qword ptr [rbp-24], rax
  mov rax, [rdi+32]
  mov qword ptr [rbp-32], rax
  mov rax, [rdi+40]
  mov qword ptr [rbp-40], rax
  mov rax, [rdi+48]
  mov qword ptr [rbp-48], rax
  mov rax, [rdi+56]
  mov qword ptr [rbp-56], rax
  mov rax, [rdi+64]
  mov qword ptr [rbp-64], rax
  mov rax, [rdi+72]
  mov qword ptr [rbp-72], rax
  mov rax, rsi
  mov rax, [rbp-16]
  mov qword ptr [rbp-88], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-96], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-104], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-112], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-120], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-128], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-120]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-136], rax
  mov rax, [rbp-72]
  mov qword ptr [rbp-144], rax
  mov rdi, [rbp-88]
  mov rsi, [rbp-96]
  mov rdx, [rbp-104]
  mov rcx, [rbp-112]
  mov r8, [rbp-136]
  mov r9, rax
  call vuna_Vunac_x46_Driver_x46_Dt_x46_Load_x46_dtLoadTargetPartsWithIfaces
  mov qword ptr [rbp-152], rax
  mov rdi, 80
  call rt_alloc_fast
  mov qword ptr [rax+80], 0
  mov qword ptr [rax+88], 0
  mov qword ptr [rax+96], 0
  mov qword ptr [rax+104], 0
  mov qword ptr [rax+112], 0
  mov qword ptr [rbp-160], rax
  lea rax, [rip + vuna_Vunac_x46_Driver_x46_Dt_x46_Emit_x46_dtSplitProjectWithIfaces_lam46]
  mov rdx, [rbp-160]
  mov qword ptr [rdx], rax
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-16]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-24]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-32]
  mov qword ptr [rdx+32], rax
  mov rax, [rbp-40]
  mov qword ptr [rdx+40], rax
  mov rax, [rbp-48]
  mov qword ptr [rdx+48], rax
  mov rax, [rbp-56]
  mov qword ptr [rdx+56], rax
  mov rax, [rbp-64]
  mov qword ptr [rdx+64], rax
  mov rax, [rbp-72]
  mov qword ptr [rdx+72], rax
  mov rax, rdx
  mov qword ptr [rbp-168], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-176], rax
  lea rax, [rip + vuna_Vunac_x46_Driver_x46_Dt_x46_Emit_x46_dtSplitProjectWithIfaces_lam68]
  mov rdx, [rbp-176]
  mov qword ptr [rdx], rax
  mov qword ptr [rdx+8], 2
  mov rax, [rbp-152]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-168]
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Driver_x46_Dt_x46_Emit_x46_dtSplitProjectWithIfaces_lam75
vuna_Vunac_x46_Driver_x46_Dt_x46_Emit_x46_dtSplitProjectWithIfaces_lam75:
  push rbp
  mov rbp, rsp
  sub rsp, 96
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-96], 0
  mov qword ptr [rbp-64], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov rax, [rdi+24]
  mov qword ptr [rbp-24], rax
  mov rax, [rdi+32]
  mov qword ptr [rbp-32], rax
  mov qword ptr [rbp-40], rsi
  mov rax, [rbp-16]
  mov qword ptr [rbp-48], rax
  mov rax, rsi
  mov qword ptr [rbp-56], rax
  mov rsi, rax
  mov rdi, [rbp-48]
  mov r11, [rdi]
  call r11
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-80], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-88], rax
  mov rax, [rbp-72]
  mov rax, [rax+8]
  cmp rax, 2
  jne .L76
  mov rsi, [rbp-80]
  mov rdx, [rbp-88]
  mov rdi, [rbp-72]
  mov r11, [rdi]
  call r11
  jmp .L77
  .L76:
  mov rax, [rbp-88]
  push rax
  mov rax, [rbp-80]
  push rax
  mov rdx, rsp
  mov rsi, 2
  mov rdi, [rbp-72]
  call rt_apply
  add rsp, 16
  .L77:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Driver_x46_Dt_x46_Emit_x46_dtSplitProjectWithIfaces_lam74
vuna_Vunac_x46_Driver_x46_Dt_x46_Emit_x46_dtSplitProjectWithIfaces_lam74:
  push rbp
  mov rbp, rsp
  sub rsp, 80
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-80], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov rax, [rdi+24]
  mov qword ptr [rbp-24], rax
  mov qword ptr [rbp-32], rsi
  mov qword ptr [rbp-40], rdx
  mov rax, [rbp-16]
  mov qword ptr [rbp-48], rax
  mov rax, rsi
  mov qword ptr [rbp-56], rax
  mov rdi, 40
  call rt_alloc_fast
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-64], rax
  lea rax, [rip + vuna_Vunac_x46_Driver_x46_Dt_x46_Emit_x46_dtSplitProjectWithIfaces_lam75]
  mov rdx, [rbp-64]
  mov qword ptr [rdx], rax
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-24]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-32]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-40]
  mov qword ptr [rdx+32], rax
  mov rax, rdx
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-48]
  mov rax, [rax+8]
  cmp rax, 2
  jne .L78
  mov rsi, [rbp-56]
  mov rdx, [rbp-72]
  mov rdi, [rbp-48]
  mov r11, [rdi]
  call r11
  jmp .L79
  .L78:
  mov rax, [rbp-72]
  push rax
  mov rax, [rbp-56]
  push rax
  mov rdx, rsp
  mov rsi, 2
  mov rdi, [rbp-48]
  call rt_apply
  add rsp, 16
  .L79:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Driver_x46_Dt_x46_Emit_x46_dtSplitProjectWithIfaces
vuna_Vunac_x46_Driver_x46_Dt_x46_Emit_x46_dtSplitProjectWithIfaces:
  mov rax, 6854
  mov [rip + rt_alloc_owner], rax
  push rbp
  mov rbp, rsp
  sub rsp, 112
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  mov qword ptr [rbp-40], rcx
  mov qword ptr [rbp-48], r8
  mov qword ptr [rbp-56], r9
  mov rax, [rbp+16]
  mov qword ptr [rbp-64], rax
  mov rax, [rbp+24]
  mov qword ptr [rbp-72], rax
  .L44:
  lea rax, [rip + .Llit_2]
  mov qword ptr [rbp-80], rax
  mov rdi, rax
  call vuna_Vunac_x46_Base_x46_CompilerObs_x46_obsMarkEff
  mov qword ptr [rbp-88], rax
  mov rdi, 80
  call rt_alloc_fast
  mov qword ptr [rax+80], 0
  mov qword ptr [rax+88], 0
  mov qword ptr [rax+96], 0
  mov qword ptr [rax+104], 0
  mov qword ptr [rax+112], 0
  mov qword ptr [rbp-96], rax
  lea rax, [rip + vuna_Vunac_x46_Driver_x46_Dt_x46_Emit_x46_dtSplitProjectWithIfaces_lam45]
  mov rdx, [rbp-96]
  mov qword ptr [rdx], rax
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-16]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-24]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-32]
  mov qword ptr [rdx+32], rax
  mov rax, [rbp-40]
  mov qword ptr [rdx+40], rax
  mov rax, [rbp-48]
  mov qword ptr [rdx+48], rax
  mov rax, [rbp-56]
  mov qword ptr [rdx+56], rax
  mov rax, [rbp-64]
  mov qword ptr [rdx+64], rax
  mov rax, [rbp-72]
  mov qword ptr [rdx+72], rax
  mov qword ptr [rbp-104], rdx
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-112], rax
  lea rax, [rip + vuna_Vunac_x46_Driver_x46_Dt_x46_Emit_x46_dtSplitProjectWithIfaces_lam74]
  mov rdx, [rbp-112]
  mov qword ptr [rdx], rax
  mov qword ptr [rdx+8], 2
  mov rax, [rbp-88]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-104]
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Driver_x46_Dt_x46_Emit_x46_dtSplitProjectParts_lam84
vuna_Vunac_x46_Driver_x46_Dt_x46_Emit_x46_dtSplitProjectParts_lam84:
  push rbp
  mov rbp, rsp
  sub rsp, 80
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-80], 0
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-24], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov rax, rsi
  mov qword ptr [rbp-40], rdx
  mov rax, [rbp-16]
  mov qword ptr [rbp-48], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-56], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-48]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-64], rax
  call rt_alloc32
  mov qword ptr [rbp-72], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-40]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-64]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Driver_x46_Dt_x46_Emit_x46_dtSplitProjectParts_lam89
vuna_Vunac_x46_Driver_x46_Dt_x46_Emit_x46_dtSplitProjectParts_lam89:
  push rbp
  mov rbp, rsp
  sub rsp, 80
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-80], 0
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-24], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov rax, rsi
  mov qword ptr [rbp-40], rdx
  mov rax, [rbp-16]
  mov qword ptr [rbp-48], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-56], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-48]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-64], rax
  call rt_alloc32
  mov qword ptr [rbp-72], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-40]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-64]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Driver_x46_Dt_x46_Emit_x46_dtSplitProjectParts_lam97
vuna_Vunac_x46_Driver_x46_Dt_x46_Emit_x46_dtSplitProjectParts_lam97:
  push rbp
  mov rbp, rsp
  sub rsp, 64
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-24], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov rax, rsi
  mov qword ptr [rbp-40], rdx
  mov rax, [rbp-16]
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
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Driver_x46_Dt_x46_Emit_x46_dtSplitProjectParts_lam92
vuna_Vunac_x46_Driver_x46_Dt_x46_Emit_x46_dtSplitProjectParts_lam92:
  push rbp
  mov rbp, rsp
  sub rsp, 224
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-224], 0
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-40], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov rax, [rdi+24]
  mov qword ptr [rbp-24], rax
  mov rax, [rdi+32]
  mov qword ptr [rbp-32], rax
  mov rax, rsi
  mov qword ptr [rbp-48], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-56], rax
  cmp qword ptr [rbp-56], 1
  jne .L93
  mov rdx, [rbp-48]
  mov rax, [rdx+8]
  mov qword ptr [rbp-72], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-80], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-72]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L94
  .L93:
  cmp qword ptr [rbp-56], 0
  jne .L95
  mov rdx, [rbp-48]
  mov rax, [rdx+8]
  mov qword ptr [rbp-88], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-96], rax
  mov rdi, [rbp-32]
  call vuna_Vunac_x46_Elab_x46_Types_x46_dtProgWarnings
  mov qword ptr [rbp-104], rax
  mov rdi, [rbp-96]
  mov rsi, rax
  call vuna_Base_x46_Data_x46_List_x46_append
  mov qword ptr [rbp-112], rax
  mov rax, [rbp-88]
  mov qword ptr [rbp-120], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-128], rax
  mov rdi, [rbp-16]
  call vuna_Base_x46_Data_x46_Tuple_x46_Ops_x46_secondOf
  mov qword ptr [rbp-136], rax
  mov rdi, [rbp-16]
  call vuna_Base_x46_Data_x46_Tuple_x46_Ops_x46_firstOf
  mov qword ptr [rbp-144], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-152], rax
  mov rax, [rbp-112]
  mov qword ptr [rbp-160], rax
  mov rdi, 40
  call rt_alloc_fast
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-168], rax
  mov rax, [rbp-128]
  mov rdx, [rbp-168]
  mov qword ptr [rdx], rax
  mov rax, [rbp-136]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-144]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-152]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-160]
  mov qword ptr [rdx+32], rax
  mov rax, rdx
  mov qword ptr [rbp-176], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-184], rax
  mov rax, [rbp-120]
  mov rdx, [rbp-184]
  mov qword ptr [rdx], rax
  mov rax, [rbp-176]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-192], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-200], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-192]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L96
  .L95:
  call rt_trap_impossible
  .L96:
  .L94:
  mov qword ptr [rbp-208], rax
  call rt_alloc32
  mov qword ptr [rbp-216], rax
  lea rax, [rip + vuna_Vunac_x46_Driver_x46_Dt_x46_Emit_x46_dtSplitProjectParts_lam97]
  mov rdx, [rbp-216]
  mov qword ptr [rdx], rax
  mov qword ptr [rdx+8], 2
  mov rax, [rbp-208]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Driver_x46_Dt_x46_Emit_x46_dtSplitProjectParts_lam99
vuna_Vunac_x46_Driver_x46_Dt_x46_Emit_x46_dtSplitProjectParts_lam99:
  push rbp
  mov rbp, rsp
  sub rsp, 96
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-96], 0
  mov qword ptr [rbp-64], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov rax, [rdi+24]
  mov qword ptr [rbp-24], rax
  mov rax, [rdi+32]
  mov qword ptr [rbp-32], rax
  mov qword ptr [rbp-40], rsi
  mov rax, [rbp-16]
  mov qword ptr [rbp-48], rax
  mov rax, rsi
  mov qword ptr [rbp-56], rax
  mov rsi, rax
  mov rdi, [rbp-48]
  mov r11, [rdi]
  call r11
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-80], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-88], rax
  mov rax, [rbp-72]
  mov rax, [rax+8]
  cmp rax, 2
  jne .L100
  mov rsi, [rbp-80]
  mov rdx, [rbp-88]
  mov rdi, [rbp-72]
  mov r11, [rdi]
  call r11
  jmp .L101
  .L100:
  mov rax, [rbp-88]
  push rax
  mov rax, [rbp-80]
  push rax
  mov rdx, rsp
  mov rsi, 2
  mov rdi, [rbp-72]
  call rt_apply
  add rsp, 16
  .L101:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Driver_x46_Dt_x46_Emit_x46_dtSplitProjectParts_lam98
vuna_Vunac_x46_Driver_x46_Dt_x46_Emit_x46_dtSplitProjectParts_lam98:
  push rbp
  mov rbp, rsp
  sub rsp, 80
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-80], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov rax, [rdi+24]
  mov qword ptr [rbp-24], rax
  mov qword ptr [rbp-32], rsi
  mov qword ptr [rbp-40], rdx
  mov rax, [rbp-16]
  mov qword ptr [rbp-48], rax
  mov rax, rsi
  mov qword ptr [rbp-56], rax
  mov rdi, 40
  call rt_alloc_fast
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-64], rax
  lea rax, [rip + vuna_Vunac_x46_Driver_x46_Dt_x46_Emit_x46_dtSplitProjectParts_lam99]
  mov rdx, [rbp-64]
  mov qword ptr [rdx], rax
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-24]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-32]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-40]
  mov qword ptr [rdx+32], rax
  mov rax, rdx
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-48]
  mov rax, [rax+8]
  cmp rax, 2
  jne .L102
  mov rsi, [rbp-56]
  mov rdx, [rbp-72]
  mov rdi, [rbp-48]
  mov r11, [rdi]
  call r11
  jmp .L103
  .L102:
  mov rax, [rbp-72]
  push rax
  mov rax, [rbp-56]
  push rax
  mov rdx, rsp
  mov rsi, 2
  mov rdi, [rbp-48]
  call rt_apply
  add rsp, 16
  .L103:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Driver_x46_Dt_x46_Emit_x46_dtSplitProjectParts_lam81
vuna_Vunac_x46_Driver_x46_Dt_x46_Emit_x46_dtSplitProjectParts_lam81:
  push rbp
  mov rbp, rsp
  sub rsp, 368
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-368], 0
  mov qword ptr [rbp-64], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov rax, [rdi+24]
  mov qword ptr [rbp-24], rax
  mov rax, [rdi+32]
  mov qword ptr [rbp-32], rax
  mov rax, [rdi+40]
  mov qword ptr [rbp-40], rax
  mov rax, [rdi+48]
  mov qword ptr [rbp-48], rax
  mov rax, [rdi+56]
  mov qword ptr [rbp-56], rax
  mov rax, rsi
  mov qword ptr [rbp-72], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-80], rax
  cmp qword ptr [rbp-80], 1
  jne .L82
  mov rdx, [rbp-72]
  mov rax, [rdx+8]
  mov qword ptr [rbp-88], rax
  call rt_alloc32
  mov qword ptr [rbp-96], rax
  lea rax, [rip + vuna_Vunac_x46_Driver_x46_Dt_x46_Emit_x46_dtSplitProjectParts_lam84]
  mov rdx, [rbp-96]
  mov qword ptr [rdx], rax
  mov qword ptr [rdx+8], 2
  mov rax, [rbp-88]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  jmp .L83
  .L82:
  cmp qword ptr [rbp-80], 0
  jne .L85
  mov rdx, [rbp-72]
  mov rax, [rdx+8]
  mov qword ptr [rbp-104], rax
  mov rdi, rax
  call vuna_Vunac_x46_Driver_x46_Dt_x46_Util_x46_resolvedParts
  mov qword ptr [rbp-112], rax
  mov rdi, [rbp-104]
  call vuna_Vunac_x46_Driver_x46_Dt_x46_Util_x46_resolvedWarns
  mov qword ptr [rbp-120], rax
  mov rdi, [rbp-112]
  call vuna_Base_x46_Data_x46_Tuple_x46_Ops_x46_secondOf
  mov qword ptr [rbp-128], rax
  mov rdi, rax
  call vuna_Vunac_x46_Loader_x46_Modules_x46_moduleTopoOrder
  mov qword ptr [rbp-136], rax
  lea rax, [rip + vuna_static_vuna_gv_Vunac_x46_Loader_x46_Modules_x46_moduleDeclsOf_1]
  mov qword ptr [rbp-144], rax
  mov rax, [rbp-136]
  mov qword ptr [rbp-152], rax
  mov rdi, [rbp-144]
  mov rsi, rax
  call vuna_Base_x46_Data_x46_List_x46_concatMap
  mov qword ptr [rbp-160], rax
  mov rdi, [rbp-112]
  call vuna_Base_x46_Data_x46_Tuple_x46_Ops_x46_firstOf
  mov qword ptr [rbp-168], rax
  mov rdi, [rbp-160]
  mov rsi, rax
  call vuna_Base_x46_Data_x46_List_x46_append
  mov qword ptr [rbp-176], rax
  mov rdi, [rbp-48]
  mov rsi, rax
  call vuna_Vunac_x46_Driver_x46_Dt_x46_BuiltinElab_x46_elabProgramWithBuiltin
  mov qword ptr [rbp-184], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-192], rax
  cmp qword ptr [rbp-192], 1
  jne .L87
  mov rdx, [rbp-184]
  mov rax, [rdx+8]
  mov qword ptr [rbp-200], rax
  call rt_alloc32
  mov qword ptr [rbp-208], rax
  lea rax, [rip + vuna_Vunac_x46_Driver_x46_Dt_x46_Emit_x46_dtSplitProjectParts_lam89]
  mov rdx, [rbp-208]
  mov qword ptr [rdx], rax
  mov qword ptr [rdx+8], 2
  mov rax, [rbp-200]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  jmp .L88
  .L87:
  cmp qword ptr [rbp-192], 0
  jne .L90
  mov rdx, [rbp-184]
  mov rax, [rdx+8]
  mov qword ptr [rbp-216], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-224], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-232], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-240], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-248], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-256], rax
  mov qword ptr [rbp-264], rax
  mov rax, [rbp-136]
  mov qword ptr [rbp-272], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-280], rax
  mov rdi, [rbp-264]
  mov rsi, [rbp-272]
  mov rdx, rax
  call vuna_Vunac_x46_Driver_x46_Dt_x46_Emit_x46_unitOwnersOfModules
  mov qword ptr [rbp-288], rax
  mov rdi, [rbp-112]
  call vuna_Base_x46_Data_x46_Tuple_x46_Ops_x46_firstOf
  mov qword ptr [rbp-296], rax
  mov rax, [rbp-216]
  mov qword ptr [rbp-304], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-312], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-320], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-328], rax
  sub rsp, 8
  push rax
  mov rax, [rbp-320]
  push rax
  mov rax, [rbp-312]
  push rax
  mov rax, [rbp-304]
  push rax
  mov rax, [rbp-296]
  push rax
  mov rdi, [rbp-224]
  mov rsi, [rbp-232]
  mov rdx, [rbp-240]
  mov rcx, [rbp-248]
  mov r8, [rbp-256]
  mov r9, [rbp-288]
  call vuna_Vunac_x46_Driver_x46_Dt_x46_Emit_x46_splitGenerate
  add rsp, 48
  mov qword ptr [rbp-336], rax
  mov rdi, 40
  call rt_alloc_fast
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-344], rax
  lea rax, [rip + vuna_Vunac_x46_Driver_x46_Dt_x46_Emit_x46_dtSplitProjectParts_lam92]
  mov rdx, [rbp-344]
  mov qword ptr [rdx], rax
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-112]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-120]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-216]
  mov qword ptr [rdx+32], rax
  mov rax, rdx
  mov qword ptr [rbp-352], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-360], rax
  lea rax, [rip + vuna_Vunac_x46_Driver_x46_Dt_x46_Emit_x46_dtSplitProjectParts_lam98]
  mov rdx, [rbp-360]
  mov qword ptr [rdx], rax
  mov qword ptr [rdx+8], 2
  mov rax, [rbp-336]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-352]
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  jmp .L91
  .L90:
  call rt_trap_impossible
  .L91:
  .L88:
  jmp .L86
  .L85:
  call rt_trap_impossible
  .L86:
  .L83:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Driver_x46_Dt_x46_Emit_x46_dtSplitProjectParts_lam105
vuna_Vunac_x46_Driver_x46_Dt_x46_Emit_x46_dtSplitProjectParts_lam105:
  push rbp
  mov rbp, rsp
  sub rsp, 96
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-96], 0
  mov qword ptr [rbp-64], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov rax, [rdi+24]
  mov qword ptr [rbp-24], rax
  mov rax, [rdi+32]
  mov qword ptr [rbp-32], rax
  mov qword ptr [rbp-40], rsi
  mov rax, [rbp-16]
  mov qword ptr [rbp-48], rax
  mov rax, rsi
  mov qword ptr [rbp-56], rax
  mov rsi, rax
  mov rdi, [rbp-48]
  mov r11, [rdi]
  call r11
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-80], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-88], rax
  mov rax, [rbp-72]
  mov rax, [rax+8]
  cmp rax, 2
  jne .L106
  mov rsi, [rbp-80]
  mov rdx, [rbp-88]
  mov rdi, [rbp-72]
  mov r11, [rdi]
  call r11
  jmp .L107
  .L106:
  mov rax, [rbp-88]
  push rax
  mov rax, [rbp-80]
  push rax
  mov rdx, rsp
  mov rsi, 2
  mov rdi, [rbp-72]
  call rt_apply
  add rsp, 16
  .L107:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Driver_x46_Dt_x46_Emit_x46_dtSplitProjectParts_lam104
vuna_Vunac_x46_Driver_x46_Dt_x46_Emit_x46_dtSplitProjectParts_lam104:
  push rbp
  mov rbp, rsp
  sub rsp, 80
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-80], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov rax, [rdi+24]
  mov qword ptr [rbp-24], rax
  mov qword ptr [rbp-32], rsi
  mov qword ptr [rbp-40], rdx
  mov rax, [rbp-16]
  mov qword ptr [rbp-48], rax
  mov rax, rsi
  mov qword ptr [rbp-56], rax
  mov rdi, 40
  call rt_alloc_fast
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-64], rax
  lea rax, [rip + vuna_Vunac_x46_Driver_x46_Dt_x46_Emit_x46_dtSplitProjectParts_lam105]
  mov rdx, [rbp-64]
  mov qword ptr [rdx], rax
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-24]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-32]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-40]
  mov qword ptr [rdx+32], rax
  mov rax, rdx
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-48]
  mov rax, [rax+8]
  cmp rax, 2
  jne .L108
  mov rsi, [rbp-56]
  mov rdx, [rbp-72]
  mov rdi, [rbp-48]
  mov r11, [rdi]
  call r11
  jmp .L109
  .L108:
  mov rax, [rbp-72]
  push rax
  mov rax, [rbp-56]
  push rax
  mov rdx, rsp
  mov rsi, 2
  mov rdi, [rbp-48]
  call rt_apply
  add rsp, 16
  .L109:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Driver_x46_Dt_x46_Emit_x46_dtSplitProjectParts
vuna_Vunac_x46_Driver_x46_Dt_x46_Emit_x46_dtSplitProjectParts:
  mov rax, 6855
  mov [rip + rt_alloc_owner], rax
  push rbp
  mov rbp, rsp
  sub rsp, 160
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  mov qword ptr [rbp-40], rcx
  mov qword ptr [rbp-48], r8
  mov qword ptr [rbp-56], r9
  mov rax, [rbp+16]
  mov qword ptr [rbp-64], rax
  .L80:
  mov rax, [rbp-16]
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-80], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-88], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-96], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-104], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-112], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-104]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-120], rax
  mov rdi, [rbp-72]
  mov rsi, [rbp-80]
  mov rdx, [rbp-88]
  mov rcx, [rbp-96]
  mov r8, rax
  call vuna_Vunac_x46_Driver_x46_Dt_x46_Load_x46_dtLoadParts
  mov qword ptr [rbp-128], rax
  mov rdi, 64
  call rt_alloc_fast
  mov qword ptr [rax+64], 0
  mov qword ptr [rax+72], 0
  mov qword ptr [rax+80], 0
  mov qword ptr [rax+88], 0
  mov qword ptr [rax+96], 0
  mov qword ptr [rax+104], 0
  mov qword ptr [rax+112], 0
  mov qword ptr [rbp-136], rax
  lea rax, [rip + vuna_Vunac_x46_Driver_x46_Dt_x46_Emit_x46_dtSplitProjectParts_lam81]
  mov rdx, [rbp-136]
  mov qword ptr [rdx], rax
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-16]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-24]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-32]
  mov qword ptr [rdx+32], rax
  mov rax, [rbp-40]
  mov qword ptr [rdx+40], rax
  mov rax, [rbp-48]
  mov qword ptr [rdx+48], rax
  mov rax, [rbp-64]
  mov qword ptr [rdx+56], rax
  mov qword ptr [rbp-144], rdx
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-152], rax
  lea rax, [rip + vuna_Vunac_x46_Driver_x46_Dt_x46_Emit_x46_dtSplitProjectParts_lam104]
  mov rdx, [rbp-152]
  mov qword ptr [rdx], rax
  mov qword ptr [rdx+8], 2
  mov rax, [rbp-128]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-144]
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_gv_Vunac_x46_Driver_x46_Dt_x46_Emit_x46_dtSplitProjectParts
vuna_gv_Vunac_x46_Driver_x46_Dt_x46_Emit_x46_dtSplitProjectParts:
  push rbp
  mov rbp, rsp
  sub rsp, 64
  mov qword ptr [rbp-8], 0
  mov rax, rsi
  mov qword ptr [rbp-16], rax
  mov rax, rdx
  mov qword ptr [rbp-24], rax
  mov rax, rcx
  mov qword ptr [rbp-32], rax
  mov rax, r8
  mov qword ptr [rbp-40], rax
  mov rax, r9
  mov qword ptr [rbp-48], rax
  mov rax, [rbp+16]
  mov qword ptr [rbp-56], rax
  mov rax, [rbp+24]
  mov qword ptr [rbp-64], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp+16], rax
  mov rdi, [rbp-16]
  mov rsi, [rbp-24]
  mov rdx, [rbp-32]
  mov rcx, [rbp-40]
  mov r8, [rbp-48]
  mov r9, [rbp-56]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vunac_x46_Driver_x46_Dt_x46_Emit_x46_dtSplitProjectParts
.globl vuna_gv_Vunac_x46_Driver_x46_Dt_x46_Emit_x46_dtSplitProjectWithIfaces
vuna_gv_Vunac_x46_Driver_x46_Dt_x46_Emit_x46_dtSplitProjectWithIfaces:
  push rbp
  mov rbp, rsp
  sub rsp, 80
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-80], 0
  mov rax, rsi
  mov qword ptr [rbp-16], rax
  mov rax, rdx
  mov qword ptr [rbp-24], rax
  mov rax, rcx
  mov qword ptr [rbp-32], rax
  mov rax, r8
  mov qword ptr [rbp-40], rax
  mov rax, r9
  mov qword ptr [rbp-48], rax
  mov rax, [rbp+16]
  mov qword ptr [rbp-56], rax
  mov rax, [rbp+24]
  mov qword ptr [rbp-64], rax
  mov rax, [rbp+32]
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp+16], rax
  mov rax, [rbp-72]
  mov qword ptr [rbp+24], rax
  mov rdi, [rbp-16]
  mov rsi, [rbp-24]
  mov rdx, [rbp-32]
  mov rcx, [rbp-40]
  mov r8, [rbp-48]
  mov r9, [rbp-56]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vunac_x46_Driver_x46_Dt_x46_Emit_x46_dtSplitProjectWithIfaces
.section .note.GNU-stack,"",@progbits
