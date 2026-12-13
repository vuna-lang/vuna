.intel_syntax noprefix
.section .rodata
.p2align 3
.Lnat_max:
.quad 0x7fffffffffffffff
.Llit_0:
  .quad 9
  .ascii "ir-unit 1"
.Llit_1:
  .quad 7
  .ascii "ir-unit"
.Llit_2:
  .quad 1
  .ascii "@"
.Llit_3:
  .quad 1
  .ascii "/"
.Llit_4:
  .quad 46
  .ascii "Vunac.Driver.Compile.IrStore.irUnitBaseDirEff\000"
.Llit_5:
  .quad 3
  .ascii ".ir"
.Llit_6:
  .quad 47
  .ascii "Vunac.Driver.Compile.IrStore.decodeIrUnitOfMod\000"
.Llit_7:
  .quad 17
  .ascii "vuna.cache.decode"
.Llit_8:
  .quad 10
  .ascii "vuna.cache"
.Llit_9:
  .quad 17
  .ascii "vuna.cache.lookup"
.Llit_10:
  .quad 16
  .ascii "vuna.cache.write"
.section .text
.globl vuna_Vunac_x46_Driver_x46_Compile_x46_IrStore_x46_irUnitObjectCodec
vuna_Vunac_x46_Driver_x46_Compile_x46_IrStore_x46_irUnitObjectCodec:
  lea rax, [rip + .Llit_0]
  ret
.globl vuna_Vunac_x46_Driver_x46_Compile_x46_IrStore_x46_irUnitKeyOf
vuna_Vunac_x46_Driver_x46_Compile_x46_IrStore_x46_irUnitKeyOf:
  push rbp
  mov rbp, rsp
  sub rsp, 112
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L0:
  lea rax, [rip + .Llit_1]
  mov qword ptr [rbp-24], rax
  mov rax, [rip + rt_caf_Vunac_x46_Driver_x46_Compile_x46_IrStore_x46_irUnitObjectCodec]
  mov qword ptr [rbp-32], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-40], rax
  mov rdx, rax
  mov rax, [rdx+64]
  mov qword ptr [rbp-48], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-56], rax
  call rt_alloc32
  mov qword ptr [rbp-64], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-48]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-56]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-72], rdx
  call rt_alloc32
  mov qword ptr [rbp-80], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-32]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-72]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-88], rdx
  call rt_alloc32
  mov qword ptr [rbp-96], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-24]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-88]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-104], rax
  mov rdi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vunac_x46_Loader_x46_ContentAddress_x46_addrOf
.globl vuna_Vunac_x46_Driver_x46_Compile_x46_IrStore_x46_irUnitCodecOf
vuna_Vunac_x46_Driver_x46_Compile_x46_IrStore_x46_irUnitCodecOf:
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .p2align 4
  .L1:
  mov rax, [rip + rt_caf_Vunac_x46_Driver_x46_Compile_x46_IrStore_x46_irUnitObjectCodec]
  mov qword ptr [rbp-24], rax
  lea rax, [rip + .Llit_2]
  mov rsi, rax
  mov rdi, [rbp-24]
  call rt_str_concat
  mov qword ptr [rbp-24], rax
  mov rsi, [rbp-16]
  mov rdi, rax
  call rt_str_concat
  mov qword ptr [rbp-24], rax
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Driver_x46_Compile_x46_IrStore_x46_irUnitTagDomain
vuna_Vunac_x46_Driver_x46_Compile_x46_IrStore_x46_irUnitTagDomain:
  push rbp
  mov rbp, rsp
  sub rsp, 16
  mov qword ptr [rbp-8], 0
  lea rax, [rip + .Llit_1]
  mov qword ptr [rbp-16], rax
  mov rdi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vunac_x46_Base_x46_Store_x46_storeObjectTag
.globl vuna_Vunac_x46_Driver_x46_Compile_x46_IrStore_x46_irUnitTagOf
vuna_Vunac_x46_Driver_x46_Compile_x46_IrStore_x46_irUnitTagOf:
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .p2align 4
  .L2:
  mov rax, [rip + rt_caf_Vunac_x46_Driver_x46_Compile_x46_IrStore_x46_irUnitTagDomain]
  mov qword ptr [rbp-24], rax
  lea rax, [rip + .Llit_3]
  mov rsi, rax
  mov rdi, [rbp-24]
  call rt_str_concat
  mov qword ptr [rbp-24], rax
  mov rdi, [rbp-16]
  call vuna_Vunac_x46_Loader_x46_ContentAddress_x46_hashHex
  mov rsi, rax
  mov rdi, [rbp-24]
  call rt_str_concat
  mov qword ptr [rbp-24], rax
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Driver_x46_Compile_x46_IrStore_x46_irUnitBaseDirEff_lam4
vuna_Vunac_x46_Driver_x46_Compile_x46_IrStore_x46_irUnitBaseDirEff_lam4:
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 192
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-192], 0
  mov qword ptr [rbp-168], 0
  mov qword ptr [rbp-160], 0
  mov qword ptr [rbp-136], 0
  mov qword ptr [rbp-128], 0
  mov qword ptr [rbp-112], 0
  mov qword ptr [rbp-96], 0
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-32], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov rax, [rdi+24]
  mov qword ptr [rbp-24], rax
  mov rax, rsi
  mov qword ptr [rbp-40], rdx
  lea rax, [rip + vuna_static_vuna_gv_Vunac_x46_Loader_x46_Modules_x46_rootOfName_2]
  lea rax, [rip + vuna_static_vuna_gv_Vunac_x46_Frontend_x46_Packages_x46_Pkg_x46_contextAllRoots_1]
  mov rdi, [rbp-16]
  call vuna_Vunac_x46_Frontend_x46_Packages_x46_Pkg_x46_contextAllRoots
  mov qword ptr [rbp-64], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-72], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-80], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-88], rax
  mov rdi, [rbp-80]
  mov rsi, rax
  call vuna_Vunac_x46_Loader_x46_Modules_x46_rootOfName
  mov qword ptr [rbp-104], rax
  mov rdx, rax
  mov rax, [rdx]
  mov rbx, rax
  cmp rbx, 1
  jne .L5
  mov rdx, [rbp-104]
  mov rax, [rdx+8]
  mov qword ptr [rbp-120], rax
  lea rax, [rip + vuna_static_vuna_gv_Vunac_x46_Frontend_x46_Packages_x46_StateDir_x46_pkgStateDirEff_1]
  lea rax, [rip + vuna_static_vuna_gv_Vunac_x46_Frontend_x46_Packages_x46_Pkg_x46_rootPkgDir_1]
  mov rdi, [rbp-120]
  call vuna_Vunac_x46_Frontend_x46_Packages_x46_Pkg_x46_rootPkgDir
  mov qword ptr [rbp-144], rax
  mov rdi, rax
  call vuna_Vunac_x46_Frontend_x46_Packages_x46_StateDir_x46_pkgStateDirEff
  mov qword ptr [rbp-152], rax
  mov rdi, rax
  mov rsi, [rbp-40]
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp rt_m_run_eff
  .L5:
  test rbx, rbx
  jne .L7
  lea rax, [rip + vuna_static_vuna_gv_Vunac_x46_Frontend_x46_Packages_x46_StateDir_x46_pkgStateDirEff_1]
  lea rax, [rip + vuna_static_vuna_gv_Vunac_x46_Frontend_x46_Packages_x46_Pkg_x46_contextDir_1]
  mov rdi, [rbp-16]
  call vuna_Vunac_x46_Frontend_x46_Packages_x46_Pkg_x46_contextDir
  mov qword ptr [rbp-176], rax
  mov rdi, rax
  call vuna_Vunac_x46_Frontend_x46_Packages_x46_StateDir_x46_pkgStateDirEff
  mov qword ptr [rbp-184], rax
  mov rdi, rax
  mov rsi, [rbp-40]
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp rt_m_run_eff
  .L7:
  lea rdi, [rip + .Llit_4]
  add rdi, 8
  mov rsi, rbx
  mov rdx, [rbp-104]
  call rt_trap_case
  .L8:
  .L6:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Vunac_x46_Driver_x46_Compile_x46_IrStore_x46_irUnitBaseDirEff
vuna_Vunac_x46_Driver_x46_Compile_x46_IrStore_x46_irUnitBaseDirEff:
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L3:
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-32], rax
  lea rax, [rip + vuna_Vunac_x46_Driver_x46_Compile_x46_IrStore_x46_irUnitBaseDirEff_lam4]
  mov rdx, [rbp-32]
  mov qword ptr [rdx], rax
  mov qword ptr [rdx+8], 2
  mov rax, [rbp-16]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-24]
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Driver_x46_Compile_x46_IrStore_x46_irUnitDirEff_lam11
vuna_Vunac_x46_Driver_x46_Compile_x46_IrStore_x46_irUnitDirEff_lam11:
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
.globl vuna_Vunac_x46_Driver_x46_Compile_x46_IrStore_x46_irUnitDirEff_lam10
vuna_Vunac_x46_Driver_x46_Compile_x46_IrStore_x46_irUnitDirEff_lam10:
  push rbp
  mov rbp, rsp
  sub rsp, 64
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-24], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov qword ptr [rbp-32], rsi
  mov qword ptr [rbp-40], rax
  mov rdx, rax
  mov rax, [rdx+8]
  mov qword ptr [rbp-48], rax
  mov rdi, rsi
  mov rsi, rax
  call vuna_Vunac_x46_Frontend_x46_Packages_x46_StateDir_x46_pkgIrDirOf
  mov qword ptr [rbp-56], rax
  call rt_alloc32
  mov qword ptr [rbp-64], rax
  lea rax, [rip + vuna_Vunac_x46_Driver_x46_Compile_x46_IrStore_x46_irUnitDirEff_lam11]
  mov rdx, [rbp-64]
  mov qword ptr [rdx], rax
  mov qword ptr [rdx+8], 2
  mov rax, [rbp-56]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Driver_x46_Compile_x46_IrStore_x46_irUnitDirEff_lam13
vuna_Vunac_x46_Driver_x46_Compile_x46_IrStore_x46_irUnitDirEff_lam13:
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
  jne .L14
  mov rsi, [rbp-80]
  mov rdx, [rbp-88]
  mov rdi, [rbp-72]
  mov r11, [rdi]
  call r11
  jmp .L15
  .L14:
  mov rax, [rbp-88]
  push rax
  mov rax, [rbp-80]
  push rax
  mov rdx, rsp
  mov rsi, 2
  mov rdi, [rbp-72]
  call rt_apply
  add rsp, 16
  .L15:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Driver_x46_Compile_x46_IrStore_x46_irUnitDirEff_lam12
vuna_Vunac_x46_Driver_x46_Compile_x46_IrStore_x46_irUnitDirEff_lam12:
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
  lea rax, [rip + vuna_Vunac_x46_Driver_x46_Compile_x46_IrStore_x46_irUnitDirEff_lam13]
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
  jne .L16
  mov rsi, [rbp-56]
  mov rdx, [rbp-72]
  mov rdi, [rbp-48]
  mov r11, [rdi]
  call r11
  jmp .L17
  .L16:
  mov rax, [rbp-72]
  push rax
  mov rax, [rbp-56]
  push rax
  mov rdx, rsp
  mov rsi, 2
  mov rdi, [rbp-48]
  call rt_apply
  add rsp, 16
  .L17:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Driver_x46_Compile_x46_IrStore_x46_irUnitDirEff
vuna_Vunac_x46_Driver_x46_Compile_x46_IrStore_x46_irUnitDirEff:
  push rbp
  mov rbp, rsp
  sub rsp, 64
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L9:
  mov rdi, [rbp-16]
  mov rsi, [rbp-24]
  call vuna_Vunac_x46_Driver_x46_Compile_x46_IrStore_x46_irUnitBaseDirEff
  mov qword ptr [rbp-32], rax
  call rt_alloc32
  mov qword ptr [rbp-40], rax
  lea rax, [rip + vuna_Vunac_x46_Driver_x46_Compile_x46_IrStore_x46_irUnitDirEff_lam10]
  mov rdx, [rbp-40]
  mov qword ptr [rdx], rax
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-24]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-48], rdx
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-56], rax
  lea rax, [rip + vuna_Vunac_x46_Driver_x46_Compile_x46_IrStore_x46_irUnitDirEff_lam12]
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
.globl vuna_Vunac_x46_Driver_x46_Compile_x46_IrStore_x46_irUnitPathEff_lam20
vuna_Vunac_x46_Driver_x46_Compile_x46_IrStore_x46_irUnitPathEff_lam20:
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
.globl vuna_Vunac_x46_Driver_x46_Compile_x46_IrStore_x46_irUnitPathEff_lam19
vuna_Vunac_x46_Driver_x46_Compile_x46_IrStore_x46_irUnitPathEff_lam19:
  push rbp
  mov rbp, rsp
  sub rsp, 64
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-24], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov qword ptr [rbp-32], rsi
  lea rax, [rip + .Llit_3]
  mov rsi, rax
  mov rdi, [rbp-32]
  call rt_str_concat
  mov qword ptr [rbp-32], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-40], rax
  mov rdx, rax
  mov rax, [rdx+24]
  mov qword ptr [rbp-48], rax
  mov rdi, rax
  call vuna_Vunac_x46_Driver_x46_Compile_x46_IfaceStore_x46_modulePathOf
  mov rsi, rax
  mov rdi, [rbp-32]
  call rt_str_concat
  mov qword ptr [rbp-32], rax
  lea rax, [rip + .Llit_5]
  mov rsi, rax
  mov rdi, [rbp-32]
  call rt_str_concat
  mov qword ptr [rbp-32], rax
  mov qword ptr [rbp-56], rax
  call rt_alloc32
  mov qword ptr [rbp-64], rax
  lea rax, [rip + vuna_Vunac_x46_Driver_x46_Compile_x46_IrStore_x46_irUnitPathEff_lam20]
  mov rdx, [rbp-64]
  mov qword ptr [rdx], rax
  mov qword ptr [rdx+8], 2
  mov rax, [rbp-56]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Driver_x46_Compile_x46_IrStore_x46_irUnitPathEff_lam22
vuna_Vunac_x46_Driver_x46_Compile_x46_IrStore_x46_irUnitPathEff_lam22:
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
  jne .L23
  mov rsi, [rbp-80]
  mov rdx, [rbp-88]
  mov rdi, [rbp-72]
  mov r11, [rdi]
  call r11
  jmp .L24
  .L23:
  mov rax, [rbp-88]
  push rax
  mov rax, [rbp-80]
  push rax
  mov rdx, rsp
  mov rsi, 2
  mov rdi, [rbp-72]
  call rt_apply
  add rsp, 16
  .L24:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Driver_x46_Compile_x46_IrStore_x46_irUnitPathEff_lam21
vuna_Vunac_x46_Driver_x46_Compile_x46_IrStore_x46_irUnitPathEff_lam21:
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
  lea rax, [rip + vuna_Vunac_x46_Driver_x46_Compile_x46_IrStore_x46_irUnitPathEff_lam22]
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
  jne .L25
  mov rsi, [rbp-56]
  mov rdx, [rbp-72]
  mov rdi, [rbp-48]
  mov r11, [rdi]
  call r11
  jmp .L26
  .L25:
  mov rax, [rbp-72]
  push rax
  mov rax, [rbp-56]
  push rax
  mov rdx, rsp
  mov rsi, 2
  mov rdi, [rbp-48]
  call rt_apply
  add rsp, 16
  .L26:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Driver_x46_Compile_x46_IrStore_x46_irUnitPathEff
vuna_Vunac_x46_Driver_x46_Compile_x46_IrStore_x46_irUnitPathEff:
  push rbp
  mov rbp, rsp
  sub rsp, 64
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L18:
  mov rdi, [rbp-16]
  mov rsi, [rbp-24]
  call vuna_Vunac_x46_Driver_x46_Compile_x46_IrStore_x46_irUnitDirEff
  mov qword ptr [rbp-32], rax
  call rt_alloc32
  mov qword ptr [rbp-40], rax
  lea rax, [rip + vuna_Vunac_x46_Driver_x46_Compile_x46_IrStore_x46_irUnitPathEff_lam19]
  mov rdx, [rbp-40]
  mov qword ptr [rdx], rax
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-24]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-48], rdx
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-56], rax
  lea rax, [rip + vuna_Vunac_x46_Driver_x46_Compile_x46_IrStore_x46_irUnitPathEff_lam21]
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
.globl vuna_Vunac_x46_Driver_x46_Compile_x46_IrStore_x46_ownIrUnitPathEff_lam30
vuna_Vunac_x46_Driver_x46_Compile_x46_IrStore_x46_ownIrUnitPathEff_lam30:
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
.globl vuna_Vunac_x46_Driver_x46_Compile_x46_IrStore_x46_ownIrUnitPathEff_lam29
vuna_Vunac_x46_Driver_x46_Compile_x46_IrStore_x46_ownIrUnitPathEff_lam29:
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
  lea rax, [rip + vuna_Vunac_x46_Driver_x46_Compile_x46_IrStore_x46_ownIrUnitPathEff_lam30]
  mov rdx, [rbp-32]
  mov qword ptr [rdx], rax
  mov qword ptr [rdx+8], 2
  mov rax, [rbp-16]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Driver_x46_Compile_x46_IrStore_x46_ownIrUnitPathEff_lam32
vuna_Vunac_x46_Driver_x46_Compile_x46_IrStore_x46_ownIrUnitPathEff_lam32:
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
  jne .L33
  mov rsi, [rbp-80]
  mov rdx, [rbp-88]
  mov rdi, [rbp-72]
  mov r11, [rdi]
  call r11
  jmp .L34
  .L33:
  mov rax, [rbp-88]
  push rax
  mov rax, [rbp-80]
  push rax
  mov rdx, rsp
  mov rsi, 2
  mov rdi, [rbp-72]
  call rt_apply
  add rsp, 16
  .L34:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Driver_x46_Compile_x46_IrStore_x46_ownIrUnitPathEff_lam31
vuna_Vunac_x46_Driver_x46_Compile_x46_IrStore_x46_ownIrUnitPathEff_lam31:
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
  lea rax, [rip + vuna_Vunac_x46_Driver_x46_Compile_x46_IrStore_x46_ownIrUnitPathEff_lam32]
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
  jne .L35
  mov rsi, [rbp-56]
  mov rdx, [rbp-72]
  mov rdi, [rbp-48]
  mov r11, [rdi]
  call r11
  jmp .L36
  .L35:
  mov rax, [rbp-72]
  push rax
  mov rax, [rbp-56]
  push rax
  mov rdx, rsp
  mov rsi, 2
  mov rdi, [rbp-48]
  call rt_apply
  add rsp, 16
  .L36:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Driver_x46_Compile_x46_IrStore_x46_ownIrUnitPathEff_lam28
vuna_Vunac_x46_Driver_x46_Compile_x46_IrStore_x46_ownIrUnitPathEff_lam28:
  push rbp
  mov rbp, rsp
  sub rsp, 144
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-24], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov qword ptr [rbp-32], rsi
  mov qword ptr [rbp-40], rax
  mov rdx, rax
  mov rax, [rdx+8]
  mov qword ptr [rbp-48], rax
  mov rdi, rsi
  mov rsi, rax
  call vuna_Vunac_x46_Frontend_x46_Packages_x46_StateDir_x46_pkgIrDirOf
  mov qword ptr [rbp-56], rax
  lea rax, [rip + .Llit_3]
  mov rsi, rax
  mov rdi, [rbp-56]
  call rt_str_concat
  mov qword ptr [rbp-56], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-64], rax
  mov rdx, rax
  mov rax, [rdx+24]
  mov qword ptr [rbp-72], rax
  mov rdi, rax
  call vuna_Vunac_x46_Driver_x46_Compile_x46_IfaceStore_x46_modulePathOf
  mov rsi, rax
  mov rdi, [rbp-56]
  call rt_str_concat
  mov qword ptr [rbp-56], rax
  lea rax, [rip + .Llit_5]
  mov rsi, rax
  mov rdi, [rbp-56]
  call rt_str_concat
  mov qword ptr [rbp-56], rax
  mov qword ptr [rbp-80], rax
  mov rax, [rax]
  mov qword ptr [rbp-88], rax
  mov rax, 2
  mov qword ptr [rbp-96], rax
  mov rdi, [rbp-88]
  mov rsi, rax
  call rt_add
  mov qword ptr [rbp-104], rax
  mov rdi, [rbp-80]
  call vuna_Vunac_x46_Base_x46_Loc_x46_parentOfPath
  mov qword ptr [rbp-112], rax
  mov rdi, [rbp-104]
  mov rsi, rax
  call vuna_Vunac_x46_Frontend_x46_Packages_x46_StateDir_x46_ensureDirEff
  mov qword ptr [rbp-120], rax
  call rt_alloc32
  mov qword ptr [rbp-128], rax
  lea rax, [rip + vuna_Vunac_x46_Driver_x46_Compile_x46_IrStore_x46_ownIrUnitPathEff_lam29]
  mov rdx, [rbp-128]
  mov qword ptr [rdx], rax
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-80]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-136], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-144], rax
  lea rax, [rip + vuna_Vunac_x46_Driver_x46_Compile_x46_IrStore_x46_ownIrUnitPathEff_lam31]
  mov rdx, [rbp-144]
  mov qword ptr [rdx], rax
  mov qword ptr [rdx+8], 2
  mov rax, [rbp-120]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-136]
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Driver_x46_Compile_x46_IrStore_x46_ownIrUnitPathEff_lam38
vuna_Vunac_x46_Driver_x46_Compile_x46_IrStore_x46_ownIrUnitPathEff_lam38:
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
  jne .L39
  mov rsi, [rbp-80]
  mov rdx, [rbp-88]
  mov rdi, [rbp-72]
  mov r11, [rdi]
  call r11
  jmp .L40
  .L39:
  mov rax, [rbp-88]
  push rax
  mov rax, [rbp-80]
  push rax
  mov rdx, rsp
  mov rsi, 2
  mov rdi, [rbp-72]
  call rt_apply
  add rsp, 16
  .L40:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Driver_x46_Compile_x46_IrStore_x46_ownIrUnitPathEff_lam37
vuna_Vunac_x46_Driver_x46_Compile_x46_IrStore_x46_ownIrUnitPathEff_lam37:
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
  lea rax, [rip + vuna_Vunac_x46_Driver_x46_Compile_x46_IrStore_x46_ownIrUnitPathEff_lam38]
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
  jne .L41
  mov rsi, [rbp-56]
  mov rdx, [rbp-72]
  mov rdi, [rbp-48]
  mov r11, [rdi]
  call r11
  jmp .L42
  .L41:
  mov rax, [rbp-72]
  push rax
  mov rax, [rbp-56]
  push rax
  mov rdx, rsp
  mov rsi, 2
  mov rdi, [rbp-48]
  call rt_apply
  add rsp, 16
  .L42:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Driver_x46_Compile_x46_IrStore_x46_ownIrUnitPathEff
vuna_Vunac_x46_Driver_x46_Compile_x46_IrStore_x46_ownIrUnitPathEff:
  push rbp
  mov rbp, rsp
  sub rsp, 64
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L27:
  mov rdi, [rbp-16]
  call vuna_Vunac_x46_Frontend_x46_Packages_x46_Pkg_x46_contextDir
  mov qword ptr [rbp-32], rax
  mov rdi, rax
  call vuna_Vunac_x46_Frontend_x46_Packages_x46_StateDir_x46_ensurePkgStateDirEff
  mov qword ptr [rbp-40], rax
  call rt_alloc32
  mov qword ptr [rbp-48], rax
  lea rax, [rip + vuna_Vunac_x46_Driver_x46_Compile_x46_IrStore_x46_ownIrUnitPathEff_lam28]
  mov rdx, [rbp-48]
  mov qword ptr [rdx], rax
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-24]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-56], rdx
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-64], rax
  lea rax, [rip + vuna_Vunac_x46_Driver_x46_Compile_x46_IrStore_x46_ownIrUnitPathEff_lam37]
  mov rdx, [rbp-64]
  mov qword ptr [rdx], rax
  mov qword ptr [rdx+8], 2
  mov rax, [rbp-40]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-56]
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Driver_x46_Compile_x46_IrStore_x46_currentIrUnitTagEff_lam44
vuna_Vunac_x46_Driver_x46_Compile_x46_IrStore_x46_currentIrUnitTagEff_lam44:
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
.globl vuna_Vunac_x46_Driver_x46_Compile_x46_IrStore_x46_currentIrUnitTagEff_lam43
vuna_Vunac_x46_Driver_x46_Compile_x46_IrStore_x46_currentIrUnitTagEff_lam43:
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rsi
  mov rdi, rsi
  call vuna_Vunac_x46_Driver_x46_Compile_x46_IrStore_x46_irUnitTagOf
  mov qword ptr [rbp-24], rax
  call rt_alloc32
  mov qword ptr [rbp-32], rax
  lea rax, [rip + vuna_Vunac_x46_Driver_x46_Compile_x46_IrStore_x46_currentIrUnitTagEff_lam44]
  mov rdx, [rbp-32]
  mov qword ptr [rdx], rax
  mov qword ptr [rdx+8], 2
  mov rax, [rbp-24]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Driver_x46_Compile_x46_IrStore_x46_currentIrUnitTagEff_lam46
vuna_Vunac_x46_Driver_x46_Compile_x46_IrStore_x46_currentIrUnitTagEff_lam46:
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
  jne .L47
  mov rsi, [rbp-80]
  mov rdx, [rbp-88]
  mov rdi, [rbp-72]
  mov r11, [rdi]
  call r11
  jmp .L48
  .L47:
  mov rax, [rbp-88]
  push rax
  mov rax, [rbp-80]
  push rax
  mov rdx, rsp
  mov rsi, 2
  mov rdi, [rbp-72]
  call rt_apply
  add rsp, 16
  .L48:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Driver_x46_Compile_x46_IrStore_x46_currentIrUnitTagEff_lam45
vuna_Vunac_x46_Driver_x46_Compile_x46_IrStore_x46_currentIrUnitTagEff_lam45:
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
  lea rax, [rip + vuna_Vunac_x46_Driver_x46_Compile_x46_IrStore_x46_currentIrUnitTagEff_lam46]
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
  jne .L49
  mov rsi, [rbp-56]
  mov rdx, [rbp-72]
  mov rdi, [rbp-48]
  mov r11, [rdi]
  call r11
  jmp .L50
  .L49:
  mov rax, [rbp-72]
  push rax
  mov rax, [rbp-56]
  push rax
  mov rdx, rsp
  mov rsi, 2
  mov rdi, [rbp-48]
  call rt_apply
  add rsp, 16
  .L50:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Driver_x46_Compile_x46_IrStore_x46_currentIrUnitTagEff
vuna_Vunac_x46_Driver_x46_Compile_x46_IrStore_x46_currentIrUnitTagEff:
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  mov rax, [rip + rt_caf_Vunac_x46_Loader_x46_CompilerId_x46_cacheTagEff]
  mov qword ptr [rbp-16], rax
  lea rax, [rip + vuna_static_vuna_Vunac_x46_Driver_x46_Compile_x46_IrStore_x46_currentIrUnitTagEff_lam43_1]
  mov qword ptr [rbp-24], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-32], rax
  lea rax, [rip + vuna_Vunac_x46_Driver_x46_Compile_x46_IrStore_x46_currentIrUnitTagEff_lam45]
  mov rdx, [rbp-32]
  mov qword ptr [rdx], rax
  mov qword ptr [rdx+8], 2
  mov rax, [rbp-16]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-24]
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Driver_x46_Compile_x46_IrStore_x46_decodeIrUnitOfMod_lam64
vuna_Vunac_x46_Driver_x46_Compile_x46_IrStore_x46_decodeIrUnitOfMod_lam64:
  push rbp
  mov rbp, rsp
  sub rsp, 64
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-24], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov rax, rsi
  mov rax, [rbp-16]
  mov rax, [rax]
  mov qword ptr [rbp-32], rax
  mov rax, 1
  mov qword ptr [rbp-40], rax
  mov rdi, [rbp-32]
  mov rsi, rax
  call rt_add
  mov qword ptr [rbp-48], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-56], rax
  mov rdi, [rbp-48]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Ir_x46_Codec_x46_decodeUnit
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Driver_x46_Compile_x46_IrStore_x46_decodeIrUnitOfMod
vuna_Vunac_x46_Driver_x46_Compile_x46_IrStore_x46_decodeIrUnitOfMod:
  push rbx
  push r12
  push rbp
  mov rbp, rsp
  sub rsp, 192
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  .L51:
  mov rdi, [rbp-32]
  call vuna_Vunac_x46_Base_x46_Store_x46_storeHeaderOfRaw
  mov qword ptr [rbp-40], rax
  mov rdx, rax
  mov r12, [rdx]
  test r12, r12
  jne .L52
  lea rax, [rip + rt_zero_ctor]
  jmp .L53
  .L52:
  cmp r12, 1
  jne .L54
  .L52x:
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov qword ptr [rbp-56], rax
  mov qword ptr [rbp-64], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-80], rax
  mov rdi, [rbp-72]
  mov rsi, rax
  call rt_str_eq
  test rax, rax
  je .L56
  mov rax, [rbp-56]
  mov qword ptr [rbp-88], rax
  mov rdx, rax
  mov rax, [rdx+8]
  mov qword ptr [rbp-96], rax
  mov rdi, [rbp-24]
  call vuna_Vunac_x46_Driver_x46_Compile_x46_IrStore_x46_irUnitCodecOf
  mov qword ptr [rbp-104], rax
  mov rdi, [rbp-96]
  mov rsi, rax
  call rt_str_eq
  jmp .L57
  .L56:
  mov rax, 0
  .L57:
  test rax, rax
  je .L58
  .L57x:
  mov rax, [rbp-16]
  mov qword ptr [rbp-112], rax
  mov rdi, [rbp-24]
  call vuna_Vunac_x46_Driver_x46_Compile_x46_IrStore_x46_irUnitCodecOf
  mov qword ptr [rbp-120], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-128], rax
  mov rdi, [rbp-112]
  mov rsi, [rbp-120]
  mov rdx, rax
  call vuna_Vunac_x46_Base_x46_Store_x46_storeDecode
  mov qword ptr [rbp-136], rax
  mov rdx, rax
  mov rbx, [rdx]
  test rbx, rbx
  jne .L60
  lea rax, [rip + rt_zero_ctor]
  jmp .L61
  .L60:
  cmp rbx, 1
  jne .L62
  .L60x:
  mov rdx, [rbp-136]
  mov rax, [rdx+8]
  mov qword ptr [rbp-152], rax
  lea rax, [rip + .Llit_7]
  mov qword ptr [rbp-160], rax
  lea rax, [rip + .Llit_8]
  mov qword ptr [rbp-168], rax
  call rt_alloc32
  mov qword ptr [rbp-176], rax
  lea rax, [rip + vuna_Vunac_x46_Driver_x46_Compile_x46_IrStore_x46_decodeIrUnitOfMod_lam64]
  mov rdx, [rbp-176]
  mov qword ptr [rdx], rax
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-152]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-184], rax
  mov rdi, [rbp-160]
  mov rsi, [rbp-168]
  mov rdx, rax
  mov rsp, rbp
  pop rbp
  pop r12
  pop rbx
  jmp vuna_Vunac_x46_Base_x46_CompilerObs_x46_obsSpan
  .L62:
  lea rdi, [rip + .Llit_6]
  add rdi, 8
  mov rsi, rbx
  mov rdx, [rbp-136]
  call rt_trap_case
  .L63:
  .L61:
  jmp .L59
  .L58:
  lea rax, [rip + rt_zero_ctor]
  .L59:
  jmp .L55
  .L54:
  lea rdi, [rip + .Llit_6]
  add rdi, 8
  mov rsi, r12
  mov rdx, [rbp-40]
  call rt_trap_case
  .L55:
  .L53:
  mov rsp, rbp
  pop rbp
  pop r12
  pop rbx
  ret
.globl vuna_Vunac_x46_Driver_x46_Compile_x46_IrStore_x46_readIrUnitOfModEff_lam71
vuna_Vunac_x46_Driver_x46_Compile_x46_IrStore_x46_readIrUnitOfModEff_lam71:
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
  mov rax, [rbp-48]
  mov rax, [rax+8]
  cmp rax, 1
  jne .L72
  mov rsi, [rbp-56]
  mov rdi, [rbp-48]
  mov r11, [rdi]
  call r11
  jmp .L73
  .L72:
  sub rsp, 8
  mov rax, [rbp-56]
  push rax
  mov rdx, rsp
  mov rsi, 1
  mov rdi, [rbp-48]
  call rt_apply
  add rsp, 16
  .L73:
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-80], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-88], rax
  mov rax, [rbp-72]
  mov rax, [rax+8]
  cmp rax, 2
  jne .L74
  mov rsi, [rbp-80]
  mov rdx, [rbp-88]
  mov rdi, [rbp-72]
  mov r11, [rdi]
  call r11
  jmp .L75
  .L74:
  mov rax, [rbp-88]
  push rax
  mov rax, [rbp-80]
  push rax
  mov rdx, rsp
  mov rsi, 2
  mov rdi, [rbp-72]
  call rt_apply
  add rsp, 16
  .L75:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Driver_x46_Compile_x46_IrStore_x46_readIrUnitOfModEff_lam70
vuna_Vunac_x46_Driver_x46_Compile_x46_IrStore_x46_readIrUnitOfModEff_lam70:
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
  lea rax, [rip + vuna_Vunac_x46_Driver_x46_Compile_x46_IrStore_x46_readIrUnitOfModEff_lam71]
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
  jne .L76
  mov rsi, [rbp-56]
  mov rdx, [rbp-72]
  mov rdi, [rbp-48]
  mov r11, [rdi]
  call r11
  jmp .L77
  .L76:
  mov rax, [rbp-72]
  push rax
  mov rax, [rbp-56]
  push rax
  mov rdx, rsp
  mov rsi, 2
  mov rdi, [rbp-48]
  call rt_apply
  add rsp, 16
  .L77:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Driver_x46_Compile_x46_IrStore_x46_readIrUnitOfModEff_lam69
vuna_Vunac_x46_Driver_x46_Compile_x46_IrStore_x46_readIrUnitOfModEff_lam69:
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rsi
  mov qword ptr [rbp-24], rdx
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-32], rax
  lea rax, [rip + vuna_Vunac_x46_Driver_x46_Compile_x46_IrStore_x46_readIrUnitOfModEff_lam70]
  mov rdx, [rbp-32]
  mov qword ptr [rdx], rax
  mov qword ptr [rdx+8], 2
  mov rax, [rbp-16]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-24]
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Driver_x46_Compile_x46_IrStore_x46_readIrUnitOfModEff_lam82
vuna_Vunac_x46_Driver_x46_Compile_x46_IrStore_x46_readIrUnitOfModEff_lam82:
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
.globl vuna_Vunac_x46_Driver_x46_Compile_x46_IrStore_x46_readIrUnitOfModEff_lam81
vuna_Vunac_x46_Driver_x46_Compile_x46_IrStore_x46_readIrUnitOfModEff_lam81:
  push rbp
  mov rbp, rsp
  sub rsp, 48
  mov qword ptr [rbp-8], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov rax, [rdi+24]
  mov qword ptr [rbp-24], rax
  mov qword ptr [rbp-32], rsi
  mov rdi, rax
  mov rsi, [rbp-16]
  mov rdx, [rbp-32]
  call vuna_Vunac_x46_Driver_x46_Compile_x46_IrStore_x46_decodeIrUnitOfMod
  mov qword ptr [rbp-40], rax
  call rt_alloc32
  mov qword ptr [rbp-48], rax
  lea rax, [rip + vuna_Vunac_x46_Driver_x46_Compile_x46_IrStore_x46_readIrUnitOfModEff_lam82]
  mov rdx, [rbp-48]
  mov qword ptr [rdx], rax
  mov qword ptr [rdx+8], 2
  mov rax, [rbp-40]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Driver_x46_Compile_x46_IrStore_x46_readIrUnitOfModEff_lam84
vuna_Vunac_x46_Driver_x46_Compile_x46_IrStore_x46_readIrUnitOfModEff_lam84:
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
  jne .L85
  mov rsi, [rbp-80]
  mov rdx, [rbp-88]
  mov rdi, [rbp-72]
  mov r11, [rdi]
  call r11
  jmp .L86
  .L85:
  mov rax, [rbp-88]
  push rax
  mov rax, [rbp-80]
  push rax
  mov rdx, rsp
  mov rsi, 2
  mov rdi, [rbp-72]
  call rt_apply
  add rsp, 16
  .L86:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Driver_x46_Compile_x46_IrStore_x46_readIrUnitOfModEff_lam83
vuna_Vunac_x46_Driver_x46_Compile_x46_IrStore_x46_readIrUnitOfModEff_lam83:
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
  lea rax, [rip + vuna_Vunac_x46_Driver_x46_Compile_x46_IrStore_x46_readIrUnitOfModEff_lam84]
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
  jne .L87
  mov rsi, [rbp-56]
  mov rdx, [rbp-72]
  mov rdi, [rbp-48]
  mov r11, [rdi]
  call r11
  jmp .L88
  .L87:
  mov rax, [rbp-72]
  push rax
  mov rax, [rbp-56]
  push rax
  mov rdx, rsp
  mov rsi, 2
  mov rdi, [rbp-48]
  call rt_apply
  add rsp, 16
  .L88:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Driver_x46_Compile_x46_IrStore_x46_readIrUnitOfModEff_lam89
vuna_Vunac_x46_Driver_x46_Compile_x46_IrStore_x46_readIrUnitOfModEff_lam89:
  push rbp
  mov rbp, rsp
  sub rsp, 48
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-16], 0
  mov rax, rsi
  mov qword ptr [rbp-32], rdx
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-40], rax
  call rt_alloc32
  mov qword ptr [rbp-48], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-32]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-40]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Driver_x46_Compile_x46_IrStore_x46_readIrUnitOfModEff_lam78
vuna_Vunac_x46_Driver_x46_Compile_x46_IrStore_x46_readIrUnitOfModEff_lam78:
  push rbp
  mov rbp, rsp
  sub rsp, 80
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-80], 0
  mov qword ptr [rbp-40], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov rax, [rdi+24]
  mov qword ptr [rbp-24], rax
  mov rax, [rdi+32]
  mov qword ptr [rbp-32], rax
  test rsi, rsi
  je .L79
  mov rdi, [rbp-24]
  call vuna_Base_x46_Effect_x46_Fs_x46_fsReadFile
  mov qword ptr [rbp-48], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-56], rax
  lea rax, [rip + vuna_Vunac_x46_Driver_x46_Compile_x46_IrStore_x46_readIrUnitOfModEff_lam81]
  mov rdx, [rbp-56]
  mov qword ptr [rdx], rax
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-16]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-32]
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  mov qword ptr [rbp-64], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-72], rax
  lea rax, [rip + vuna_Vunac_x46_Driver_x46_Compile_x46_IrStore_x46_readIrUnitOfModEff_lam83]
  mov rdx, [rbp-72]
  mov qword ptr [rdx], rax
  mov qword ptr [rdx+8], 2
  mov rax, [rbp-48]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-64]
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  jmp .L80
  .L79:
  lea rax, [rip + vuna_static_vuna_Vunac_x46_Driver_x46_Compile_x46_IrStore_x46_readIrUnitOfModEff_lam89_2]
  .L80:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Driver_x46_Compile_x46_IrStore_x46_readIrUnitOfModEff_lam68
vuna_Vunac_x46_Driver_x46_Compile_x46_IrStore_x46_readIrUnitOfModEff_lam68:
  push rbp
  mov rbp, rsp
  sub rsp, 160
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-72], 0
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-40], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov rax, [rdi+24]
  mov qword ptr [rbp-24], rax
  mov rax, [rdi+32]
  mov qword ptr [rbp-32], rax
  mov rax, rsi
  mov qword ptr [rbp-48], rdx
  lea rax, [rip + vuna_static_vuna_gv_Vunac_x46_Base_x46_CompilerObs_x46_obsSpanEff_3]
  lea rax, [rip + vuna_static_vuna_Vunac_x46_Driver_x46_Compile_x46_IrStore_x46_readIrUnitOfModEff_lam69_2]
  mov qword ptr [rbp-64], rax
  lea rax, [rip + vuna_static_vuna_gv_Base_x46_Effect_x46_Fs_x46_fsFileExists_1]
  mov rdi, [rbp-24]
  call vuna_Base_x46_Effect_x46_Fs_x46_fsFileExists
  mov qword ptr [rbp-80], rax
  mov rdi, 40
  call rt_alloc_fast
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-88], rax
  lea rax, [rip + vuna_Vunac_x46_Driver_x46_Compile_x46_IrStore_x46_readIrUnitOfModEff_lam78]
  mov rdx, [rbp-88]
  mov qword ptr [rdx], rax
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-16]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-24]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-32]
  mov qword ptr [rdx+32], rax
  mov rax, rdx
  mov qword ptr [rbp-96], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-104], rax
  mov rax, [rbp-80]
  mov qword ptr [rbp-112], rax
  mov rax, [rbp-96]
  mov qword ptr [rbp-120], rax
  mov rsi, [rbp-112]
  mov rdx, rax
  mov rdi, [rbp-104]
  mov r11, [rdi]
  call r11
  mov qword ptr [rbp-128], rax
  lea rax, [rip + .Llit_9]
  mov qword ptr [rbp-136], rax
  lea rax, [rip + .Llit_8]
  mov qword ptr [rbp-144], rax
  mov rax, [rbp-128]
  mov qword ptr [rbp-152], rax
  mov rdi, [rbp-136]
  mov rsi, [rbp-144]
  mov rdx, rax
  call vuna_Vunac_x46_Base_x46_CompilerObs_x46_obsSpanEff
  mov qword ptr [rbp-160], rax
  mov rdi, rax
  mov rsi, [rbp-48]
  mov rsp, rbp
  pop rbp
  jmp rt_m_run_eff
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Driver_x46_Compile_x46_IrStore_x46_readIrUnitOfModEff_lam67
vuna_Vunac_x46_Driver_x46_Compile_x46_IrStore_x46_readIrUnitOfModEff_lam67:
  push rbp
  mov rbp, rsp
  sub rsp, 48
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-48], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov rax, [rdi+24]
  mov qword ptr [rbp-24], rax
  mov qword ptr [rbp-32], rsi
  mov rdi, 40
  call rt_alloc_fast
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-40], rax
  lea rax, [rip + vuna_Vunac_x46_Driver_x46_Compile_x46_IrStore_x46_readIrUnitOfModEff_lam68]
  mov rdx, [rbp-40]
  mov qword ptr [rdx], rax
  mov qword ptr [rdx+8], 2
  mov rax, [rbp-16]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-24]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-32]
  mov qword ptr [rdx+32], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Driver_x46_Compile_x46_IrStore_x46_readIrUnitOfModEff_lam91
vuna_Vunac_x46_Driver_x46_Compile_x46_IrStore_x46_readIrUnitOfModEff_lam91:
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
  jne .L92
  mov rsi, [rbp-80]
  mov rdx, [rbp-88]
  mov rdi, [rbp-72]
  mov r11, [rdi]
  call r11
  jmp .L93
  .L92:
  mov rax, [rbp-88]
  push rax
  mov rax, [rbp-80]
  push rax
  mov rdx, rsp
  mov rsi, 2
  mov rdi, [rbp-72]
  call rt_apply
  add rsp, 16
  .L93:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Driver_x46_Compile_x46_IrStore_x46_readIrUnitOfModEff_lam90
vuna_Vunac_x46_Driver_x46_Compile_x46_IrStore_x46_readIrUnitOfModEff_lam90:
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
  lea rax, [rip + vuna_Vunac_x46_Driver_x46_Compile_x46_IrStore_x46_readIrUnitOfModEff_lam91]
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
  jne .L94
  mov rsi, [rbp-56]
  mov rdx, [rbp-72]
  mov rdi, [rbp-48]
  mov r11, [rdi]
  call r11
  jmp .L95
  .L94:
  mov rax, [rbp-72]
  push rax
  mov rax, [rbp-56]
  push rax
  mov rdx, rsp
  mov rsi, 2
  mov rdi, [rbp-48]
  call rt_apply
  add rsp, 16
  .L95:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Driver_x46_Compile_x46_IrStore_x46_readIrUnitOfModEff_lam66
vuna_Vunac_x46_Driver_x46_Compile_x46_IrStore_x46_readIrUnitOfModEff_lam66:
  push rbp
  mov rbp, rsp
  sub rsp, 64
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-64], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov qword ptr [rbp-24], rsi
  mov rax, [rip + rt_caf_Vunac_x46_Driver_x46_Compile_x46_IrStore_x46_currentIrUnitTagEff]
  mov qword ptr [rbp-32], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-40], rax
  lea rax, [rip + vuna_Vunac_x46_Driver_x46_Compile_x46_IrStore_x46_readIrUnitOfModEff_lam67]
  mov rdx, [rbp-40]
  mov qword ptr [rdx], rax
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-16]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-24]
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  mov qword ptr [rbp-48], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-56], rax
  lea rax, [rip + vuna_Vunac_x46_Driver_x46_Compile_x46_IrStore_x46_readIrUnitOfModEff_lam90]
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
.globl vuna_Vunac_x46_Driver_x46_Compile_x46_IrStore_x46_readIrUnitOfModEff_lam97
vuna_Vunac_x46_Driver_x46_Compile_x46_IrStore_x46_readIrUnitOfModEff_lam97:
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
  jne .L98
  mov rsi, [rbp-80]
  mov rdx, [rbp-88]
  mov rdi, [rbp-72]
  mov r11, [rdi]
  call r11
  jmp .L99
  .L98:
  mov rax, [rbp-88]
  push rax
  mov rax, [rbp-80]
  push rax
  mov rdx, rsp
  mov rsi, 2
  mov rdi, [rbp-72]
  call rt_apply
  add rsp, 16
  .L99:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Driver_x46_Compile_x46_IrStore_x46_readIrUnitOfModEff_lam96
vuna_Vunac_x46_Driver_x46_Compile_x46_IrStore_x46_readIrUnitOfModEff_lam96:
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
  lea rax, [rip + vuna_Vunac_x46_Driver_x46_Compile_x46_IrStore_x46_readIrUnitOfModEff_lam97]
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
  jne .L100
  mov rsi, [rbp-56]
  mov rdx, [rbp-72]
  mov rdi, [rbp-48]
  mov r11, [rdi]
  call r11
  jmp .L101
  .L100:
  mov rax, [rbp-72]
  push rax
  mov rax, [rbp-56]
  push rax
  mov rdx, rsp
  mov rsi, 2
  mov rdi, [rbp-48]
  call rt_apply
  add rsp, 16
  .L101:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Driver_x46_Compile_x46_IrStore_x46_readIrUnitOfModEff
vuna_Vunac_x46_Driver_x46_Compile_x46_IrStore_x46_readIrUnitOfModEff:
  push rbp
  mov rbp, rsp
  sub rsp, 64
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  .L65:
  mov rdi, [rbp-16]
  mov rsi, [rbp-24]
  call vuna_Vunac_x46_Driver_x46_Compile_x46_IrStore_x46_irUnitPathEff
  mov qword ptr [rbp-40], rax
  call rt_alloc32
  mov qword ptr [rbp-48], rax
  lea rax, [rip + vuna_Vunac_x46_Driver_x46_Compile_x46_IrStore_x46_readIrUnitOfModEff_lam66]
  mov rdx, [rbp-48]
  mov qword ptr [rdx], rax
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-32]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-56], rdx
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-64], rax
  lea rax, [rip + vuna_Vunac_x46_Driver_x46_Compile_x46_IrStore_x46_readIrUnitOfModEff_lam96]
  mov rdx, [rbp-64]
  mov qword ptr [rdx], rax
  mov qword ptr [rdx+8], 2
  mov rax, [rbp-40]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-56]
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Driver_x46_Compile_x46_IrStore_x46_writeIrUnitOfModEff_lam105
vuna_Vunac_x46_Driver_x46_Compile_x46_IrStore_x46_writeIrUnitOfModEff_lam105:
  push rbp
  mov rbp, rsp
  sub rsp, 144
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-96], 0
  mov qword ptr [rbp-80], 0
  mov qword ptr [rbp-72], 0
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-48], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov rax, [rdi+24]
  mov qword ptr [rbp-24], rax
  mov rax, [rdi+32]
  mov qword ptr [rbp-32], rax
  mov rax, [rdi+40]
  mov qword ptr [rbp-40], rax
  mov rax, rsi
  mov qword ptr [rbp-56], rdx
  lea rax, [rip + vuna_static_vuna_gv_Vunac_x46_Base_x46_CompilerObs_x46_obsSpanEff_3]
  lea rax, [rip + vuna_static_vuna_gv_Vunac_x46_Base_x46_Store_x46_storeWriteIfChangedEff_4]
  lea rax, [rip + vuna_static_vuna_gv_Vunac_x46_Driver_x46_Compile_x46_IrStore_x46_irUnitCodecOf_1]
  mov rdi, [rbp-16]
  call vuna_Vunac_x46_Driver_x46_Compile_x46_IrStore_x46_irUnitCodecOf
  mov qword ptr [rbp-88], rax
  lea rax, [rip + vuna_static_vuna_gv_Vuna_x46_Ir_x46_Codec_x46_encodeUnit_1]
  mov rdi, [rbp-24]
  call vuna_Vuna_x46_Ir_x46_Codec_x46_encodeUnit
  mov qword ptr [rbp-104], rax
  mov rdi, [rbp-40]
  mov rsi, [rbp-88]
  mov rdx, [rbp-32]
  mov rcx, rax
  call vuna_Vunac_x46_Base_x46_Store_x46_storeWriteIfChangedEff
  mov qword ptr [rbp-112], rax
  lea rax, [rip + .Llit_10]
  mov qword ptr [rbp-120], rax
  lea rax, [rip + .Llit_8]
  mov qword ptr [rbp-128], rax
  mov rax, [rbp-112]
  mov qword ptr [rbp-136], rax
  mov rdi, [rbp-120]
  mov rsi, [rbp-128]
  mov rdx, rax
  call vuna_Vunac_x46_Base_x46_CompilerObs_x46_obsSpanEff
  mov qword ptr [rbp-144], rax
  mov rdi, rax
  mov rsi, [rbp-56]
  mov rsp, rbp
  pop rbp
  jmp rt_m_run_eff
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Driver_x46_Compile_x46_IrStore_x46_writeIrUnitOfModEff_lam104
vuna_Vunac_x46_Driver_x46_Compile_x46_IrStore_x46_writeIrUnitOfModEff_lam104:
  push rbp
  mov rbp, rsp
  sub rsp, 48
  mov qword ptr [rbp-8], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov rax, [rdi+24]
  mov qword ptr [rbp-24], rax
  mov rax, [rdi+32]
  mov qword ptr [rbp-32], rax
  mov qword ptr [rbp-40], rsi
  mov rdi, 48
  call rt_alloc_fast
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-48], rax
  lea rax, [rip + vuna_Vunac_x46_Driver_x46_Compile_x46_IrStore_x46_writeIrUnitOfModEff_lam105]
  mov rdx, [rbp-48]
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
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Driver_x46_Compile_x46_IrStore_x46_writeIrUnitOfModEff_lam107
vuna_Vunac_x46_Driver_x46_Compile_x46_IrStore_x46_writeIrUnitOfModEff_lam107:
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
  jne .L108
  mov rsi, [rbp-80]
  mov rdx, [rbp-88]
  mov rdi, [rbp-72]
  mov r11, [rdi]
  call r11
  jmp .L109
  .L108:
  mov rax, [rbp-88]
  push rax
  mov rax, [rbp-80]
  push rax
  mov rdx, rsp
  mov rsi, 2
  mov rdi, [rbp-72]
  call rt_apply
  add rsp, 16
  .L109:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Driver_x46_Compile_x46_IrStore_x46_writeIrUnitOfModEff_lam106
vuna_Vunac_x46_Driver_x46_Compile_x46_IrStore_x46_writeIrUnitOfModEff_lam106:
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
  lea rax, [rip + vuna_Vunac_x46_Driver_x46_Compile_x46_IrStore_x46_writeIrUnitOfModEff_lam107]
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
  jne .L110
  mov rsi, [rbp-56]
  mov rdx, [rbp-72]
  mov rdi, [rbp-48]
  mov r11, [rdi]
  call r11
  jmp .L111
  .L110:
  mov rax, [rbp-72]
  push rax
  mov rax, [rbp-56]
  push rax
  mov rdx, rsp
  mov rsi, 2
  mov rdi, [rbp-48]
  call rt_apply
  add rsp, 16
  .L111:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Driver_x46_Compile_x46_IrStore_x46_writeIrUnitOfModEff_lam103
vuna_Vunac_x46_Driver_x46_Compile_x46_IrStore_x46_writeIrUnitOfModEff_lam103:
  push rbp
  mov rbp, rsp
  sub rsp, 64
  mov qword ptr [rbp-8], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov rax, [rdi+24]
  mov qword ptr [rbp-24], rax
  mov qword ptr [rbp-32], rsi
  mov rax, [rip + rt_caf_Vunac_x46_Driver_x46_Compile_x46_IrStore_x46_currentIrUnitTagEff]
  mov qword ptr [rbp-40], rax
  mov rdi, 40
  call rt_alloc_fast
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-48], rax
  lea rax, [rip + vuna_Vunac_x46_Driver_x46_Compile_x46_IrStore_x46_writeIrUnitOfModEff_lam104]
  mov rdx, [rbp-48]
  mov qword ptr [rdx], rax
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-16]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-24]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-32]
  mov qword ptr [rdx+32], rax
  mov rax, rdx
  mov qword ptr [rbp-56], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-64], rax
  lea rax, [rip + vuna_Vunac_x46_Driver_x46_Compile_x46_IrStore_x46_writeIrUnitOfModEff_lam106]
  mov rdx, [rbp-64]
  mov qword ptr [rdx], rax
  mov qword ptr [rdx+8], 2
  mov rax, [rbp-40]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-56]
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Driver_x46_Compile_x46_IrStore_x46_writeIrUnitOfModEff_lam113
vuna_Vunac_x46_Driver_x46_Compile_x46_IrStore_x46_writeIrUnitOfModEff_lam113:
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
  jne .L114
  mov rsi, [rbp-80]
  mov rdx, [rbp-88]
  mov rdi, [rbp-72]
  mov r11, [rdi]
  call r11
  jmp .L115
  .L114:
  mov rax, [rbp-88]
  push rax
  mov rax, [rbp-80]
  push rax
  mov rdx, rsp
  mov rsi, 2
  mov rdi, [rbp-72]
  call rt_apply
  add rsp, 16
  .L115:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Driver_x46_Compile_x46_IrStore_x46_writeIrUnitOfModEff_lam112
vuna_Vunac_x46_Driver_x46_Compile_x46_IrStore_x46_writeIrUnitOfModEff_lam112:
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
  lea rax, [rip + vuna_Vunac_x46_Driver_x46_Compile_x46_IrStore_x46_writeIrUnitOfModEff_lam113]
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
  jne .L116
  mov rsi, [rbp-56]
  mov rdx, [rbp-72]
  mov rdi, [rbp-48]
  mov r11, [rdi]
  call r11
  jmp .L117
  .L116:
  mov rax, [rbp-72]
  push rax
  mov rax, [rbp-56]
  push rax
  mov rdx, rsp
  mov rsi, 2
  mov rdi, [rbp-48]
  call rt_apply
  add rsp, 16
  .L117:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Driver_x46_Compile_x46_IrStore_x46_writeIrUnitOfModEff
vuna_Vunac_x46_Driver_x46_Compile_x46_IrStore_x46_writeIrUnitOfModEff:
  push rbp
  mov rbp, rsp
  sub rsp, 80
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  mov qword ptr [rbp-40], rcx
  .L102:
  mov rdi, [rbp-16]
  mov rsi, [rbp-24]
  call vuna_Vunac_x46_Driver_x46_Compile_x46_IrStore_x46_ownIrUnitPathEff
  mov qword ptr [rbp-48], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-56], rax
  lea rax, [rip + vuna_Vunac_x46_Driver_x46_Compile_x46_IrStore_x46_writeIrUnitOfModEff_lam103]
  mov rdx, [rbp-56]
  mov qword ptr [rdx], rax
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-32]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-40]
  mov qword ptr [rdx+24], rax
  mov qword ptr [rbp-64], rdx
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-72], rax
  lea rax, [rip + vuna_Vunac_x46_Driver_x46_Compile_x46_IrStore_x46_writeIrUnitOfModEff_lam112]
  mov rdx, [rbp-72]
  mov qword ptr [rdx], rax
  mov qword ptr [rdx+8], 2
  mov rax, [rbp-48]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-64]
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.section .note.GNU-stack,"",@progbits
