.intel_syntax noprefix
.section .rodata
.p2align 3
.Lnat_max:
.quad 0x7fffffffffffffff
.Llit_0:
  .quad 5
  .ascii ".vuna"
.Llit_1:
  .quad 1
  .ascii "/"
.Llit_2:
  .quad 41
  .ascii "Vunac.Driver.Compile.Scan.findClosurePkg\000"
.Llit_3:
  .quad 41
  .ascii "Vunac.Driver.Compile.Scan.findClosureMod\000"
.Llit_4:
  .quad 4
  .ascii "core"
.Llit_5:
  .quad 3
  .ascii "pkg"
.Llit_6:
  .quad 0
  .ascii ""
.Llit_7:
  .quad 1
  .ascii "."
.Llit_8:
  .quad 51
  .ascii "Vunac.Driver.Compile.Scan.appendBuiltinClosureMods\000"
.Llit_9:
  .quad 4
  .ascii "Core"
.Llit_10:
  .quad 37
  .ascii "Vunac.Driver.Compile.Scan.scanModEff\000"
.Llit_11:
  .quad 39
  .ascii "Vunac.Driver.Compile.Scan.scanRootsEff\000"
.section .text
.globl vuna_Vunac_x46_Driver_x46_Compile_x46_Scan_x46_textHash
vuna_Vunac_x46_Driver_x46_Compile_x46_Scan_x46_textHash:
  push rbp
  mov rbp, rsp
  sub rsp, 16
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .p2align 4
  .L0:
  mov rdi, [rbp-16]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vunac_x46_Base_x46_Hash_x46_contentKey
.globl vuna_Vunac_x46_Driver_x46_Compile_x46_Scan_x46_collectVunaMeta_lam3
vuna_Vunac_x46_Driver_x46_Compile_x46_Scan_x46_collectVunaMeta_lam3:
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rsi
  lea rax, [rip + .Llit_0]
  mov qword ptr [rbp-24], rax
  mov rax, rsi
  mov qword ptr [rbp-32], rax
  mov rdi, [rbp-24]
  mov rsi, rax
  call vuna_Base_x46_Data_x46_String_x46_endsWith
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Driver_x46_Compile_x46_Scan_x46_collectVunaMeta_lam2
vuna_Vunac_x46_Driver_x46_Compile_x46_Scan_x46_collectVunaMeta_lam2:
  push rbp
  mov rbp, rsp
  sub rsp, 80
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-80], 0
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-32], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov rax, [rdi+24]
  mov qword ptr [rbp-24], rax
  mov rax, rsi
  mov qword ptr [rbp-40], rdx
  lea rax, [rip + vuna_static_vuna_gv_Vunac_x46_Base_x46_Walk_x46_collectFilesEff_4]
  lea rax, [rip + vuna_static_vuna_gv_Vunac_x46_Frontend_x46_Packages_x46_Content_x46_skipSourceDir_1]
  mov qword ptr [rbp-56], rax
  lea rax, [rip + vuna_static_vuna_Vunac_x46_Driver_x46_Compile_x46_Scan_x46_collectVunaMeta_lam3_1]
  mov qword ptr [rbp-64], rax
  mov rdi, [rbp-16]
  mov rsi, [rbp-56]
  mov rdx, rax
  mov rcx, [rbp-24]
  call vuna_Vunac_x46_Base_x46_Walk_x46_collectFilesEff
  mov qword ptr [rbp-72], rax
  mov rdi, rax
  mov rsi, [rbp-40]
  mov rsp, rbp
  pop rbp
  jmp rt_m_run_eff
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Driver_x46_Compile_x46_Scan_x46_collectVunaMeta
vuna_Vunac_x46_Driver_x46_Compile_x46_Scan_x46_collectVunaMeta:
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L1:
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-32], rax
  lea rax, [rip + vuna_Vunac_x46_Driver_x46_Compile_x46_Scan_x46_collectVunaMeta_lam2]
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
.globl vuna_Vunac_x46_Driver_x46_Compile_x46_Scan_x46_dropPrefixMeta
vuna_Vunac_x46_Driver_x46_Compile_x46_Scan_x46_dropPrefixMeta:
  push rbp
  mov rbp, rsp
  sub rsp, 64
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L4:
  mov rdi, [rbp-16]
  mov rsi, [rbp-24]
  call vuna_Base_x46_Data_x46_String_x46_startsWith
  test rax, rax
  je .L5
  mov rdi, [rbp-16]
  call vuna_Base_x46_Data_x46_String_x46_byteLength
  mov qword ptr [rbp-32], rax
  mov rdi, [rbp-24]
  call vuna_Base_x46_Data_x46_String_x46_byteLength
  mov qword ptr [rbp-40], rax
  mov rdi, [rbp-16]
  call vuna_Base_x46_Data_x46_String_x46_byteLength
  mov qword ptr [rbp-48], rax
  mov rdi, [rbp-40]
  mov rsi, rax
  call rt_nat_sub
  mov qword ptr [rbp-56], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-64], rax
  mov rdi, [rbp-32]
  mov rsi, [rbp-56]
  mov rdx, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Base_x46_Data_x46_String_x46_substring
  .L5:
  mov rax, [rbp-24]
  .L6:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Driver_x46_Compile_x46_Scan_x46_slashToDot
vuna_Vunac_x46_Driver_x46_Compile_x46_Scan_x46_slashToDot:
  push rbp
  mov rbp, rsp
  sub rsp, 16
  mov qword ptr [rbp-8], 0
  .p2align 4
  .L7:
  cmp rdi, 47
  jne .L8
  .L7x:
  mov rax, 46
  jmp .L9
  .L8:
  mov rax, rdi
  .L9:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_gv_Vunac_x46_Driver_x46_Compile_x46_Scan_x46_slashToDot
vuna_gv_Vunac_x46_Driver_x46_Compile_x46_Scan_x46_slashToDot:
  mov rdi, rsi
  jmp vuna_Vunac_x46_Driver_x46_Compile_x46_Scan_x46_slashToDot
.globl vuna_Vunac_x46_Driver_x46_Compile_x46_Scan_x46_slashesToDots
vuna_Vunac_x46_Driver_x46_Compile_x46_Scan_x46_slashesToDots:
  push rbp
  mov rbp, rsp
  sub rsp, 48
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .p2align 4
  .L10:
  lea rax, [rip + vuna_static_vuna_gv_Vunac_x46_Driver_x46_Compile_x46_Scan_x46_slashToDot_1]
  mov qword ptr [rbp-24], rax
  mov rdi, [rbp-16]
  call rt_strUnpack
  mov qword ptr [rbp-32], rax
  mov rdi, [rbp-24]
  mov rsi, rax
  call vuna_Base_x46_Data_x46_List_x46_map
  mov qword ptr [rbp-40], rax
  mov rdi, rax
  mov rsp, rbp
  pop rbp
  jmp rt_strPack
.globl vuna_Vunac_x46_Driver_x46_Compile_x46_Scan_x46_moduleNameOfPath
vuna_Vunac_x46_Driver_x46_Compile_x46_Scan_x46_moduleNameOfPath:
  push rbp
  mov rbp, rsp
  sub rsp, 128
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L11:
  mov rax, [rbp-16]
  mov qword ptr [rbp-32], rax
  lea rax, [rip + .Llit_1]
  mov qword ptr [rbp-40], rax
  mov rdi, [rbp-32]
  mov rsi, rax
  call rt_str_concat
  mov qword ptr [rbp-48], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-56], rax
  mov rdi, [rbp-48]
  mov rsi, rax
  call vuna_Vunac_x46_Driver_x46_Compile_x46_Scan_x46_dropPrefixMeta
  mov qword ptr [rbp-64], rax
  lea rax, [rip + .Llit_0]
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-80], rax
  mov rdi, [rbp-72]
  mov rsi, rax
  call vuna_Base_x46_Data_x46_String_x46_endsWith
  test rax, rax
  je .L12
  mov rax, 0
  mov qword ptr [rbp-88], rax
  mov rdi, [rbp-64]
  call vuna_Base_x46_Data_x46_String_x46_byteLength
  mov qword ptr [rbp-96], rax
  mov rax, 5
  mov qword ptr [rbp-104], rax
  mov rdi, [rbp-96]
  mov rsi, rax
  call rt_nat_sub
  mov qword ptr [rbp-112], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-120], rax
  mov rdi, [rbp-88]
  mov rsi, [rbp-112]
  mov rdx, rax
  call vuna_Base_x46_Data_x46_String_x46_substring
  jmp .L13
  .L12:
  mov rax, [rbp-64]
  .L13:
  mov qword ptr [rbp-128], rax
  mov rdi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vunac_x46_Driver_x46_Compile_x46_Scan_x46_slashesToDots
.globl vuna_Vunac_x46_Driver_x46_Compile_x46_Scan_x46_findClosurePkg
vuna_Vunac_x46_Driver_x46_Compile_x46_Scan_x46_findClosurePkg:
  push rbp
  mov rbp, rsp
  sub rsp, 96
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L14:
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 1
  jne .L15
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-48], rax
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-56], rax
  mov rax, [rbp-48]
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
  je .L17
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-88], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-96], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-96], 0
  jmp .L18
  .L17:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-24], rax
  jmp .L14
  .L18:
  jmp .L16
  .L15:
  cmp qword ptr [rbp-40], 0
  jne .L19
  .L15x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L20
  .L19:
  lea rdi, [rip + .Llit_2]
  add rdi, 8
  mov rsi, [rbp-40]
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  call rt_trap_case
  .L20:
  .L16:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Driver_x46_Compile_x46_Scan_x46_findClosureMod
vuna_Vunac_x46_Driver_x46_Compile_x46_Scan_x46_findClosureMod:
  push rbp
  mov rbp, rsp
  sub rsp, 96
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L21:
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 1
  jne .L22
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-48], rax
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-56], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-64], rax
  mov rdx, rax
  mov rax, [rdx+24]
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-80], rax
  mov rdi, [rbp-72]
  mov rsi, rax
  call rt_str_eq
  test rax, rax
  je .L24
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-88], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-96], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-96], 0
  jmp .L25
  .L24:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-24], rax
  jmp .L21
  .L25:
  jmp .L23
  .L22:
  cmp qword ptr [rbp-40], 0
  jne .L26
  .L22x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L27
  .L26:
  lea rdi, [rip + .Llit_3]
  add rdi, 8
  mov rsi, [rbp-40]
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  call rt_trap_case
  .L27:
  .L23:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Driver_x46_Compile_x46_Scan_x46_closureModName
vuna_Vunac_x46_Driver_x46_Compile_x46_Scan_x46_closureModName:
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .p2align 4
  .L28:
  mov rax, [rbp-16]
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx+24]
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Driver_x46_Compile_x46_Scan_x46_corePkg
vuna_Vunac_x46_Driver_x46_Compile_x46_Scan_x46_corePkg:
  push rbp
  mov rbp, rsp
  sub rsp, 112
  mov qword ptr [rbp-8], 0
  lea rax, [rip + .Llit_4]
  mov qword ptr [rbp-16], rax
  lea rax, [rip + .Llit_5]
  mov qword ptr [rbp-24], rax
  lea rax, [rip + .Llit_4]
  mov qword ptr [rbp-32], rax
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
  mov qword ptr [rbp-56], rdx
  call rt_alloc32
  mov qword ptr [rbp-64], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-24]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-56]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-72], rax
  mov rdi, rax
  call vuna_Vunac_x46_Loader_x46_ContentAddress_x46_addrOf
  mov qword ptr [rbp-80], rax
  lea rax, [rip + .Llit_6]
  mov qword ptr [rbp-88], rax
  lea rax, [rip + .Llit_6]
  mov qword ptr [rbp-96], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-104], rax
  mov rax, [rbp-16]
  mov rdx, [rbp-104]
  mov qword ptr [rdx], rax
  mov rax, [rbp-80]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-88]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-96]
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Driver_x46_Compile_x46_Scan_x46_digestPkgFor
vuna_Vunac_x46_Driver_x46_Compile_x46_Scan_x46_digestPkgFor:
  push rbp
  mov rbp, rsp
  sub rsp, 64
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L29:
  mov rdi, [rbp-16]
  call vuna_Vunac_x46_Frontend_x46_Packages_x46_Pkg_x46_rootName
  mov qword ptr [rbp-24], rax
  mov rdi, [rbp-16]
  call vuna_Vunac_x46_Frontend_x46_Packages_x46_Pkg_x46_rootDir
  mov qword ptr [rbp-32], rax
  lea rax, [rip + .Llit_6]
  mov qword ptr [rbp-40], rax
  lea rax, [rip + .Llit_6]
  mov qword ptr [rbp-48], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-56], rax
  mov rax, [rbp-24]
  mov rdx, [rbp-56]
  mov qword ptr [rdx], rax
  mov rax, [rbp-32]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-40]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-48]
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Driver_x46_Compile_x46_Scan_x46_builtinClosureMod
vuna_Vunac_x46_Driver_x46_Compile_x46_Scan_x46_builtinClosureMod:
  push rbp
  mov rbp, rsp
  sub rsp, 208
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  mov qword ptr [rbp-40], rcx
  .L30:
  mov rdi, [rbp-24]
  call vuna_Vunac_x46_Frontend_x46_Packages_x46_Pkg_x46_rootDir
  mov qword ptr [rbp-48], rax
  lea rax, [rip + .Llit_1]
  mov rsi, rax
  mov rdi, [rbp-48]
  call rt_str_concat
  mov qword ptr [rbp-48], rax
  lea rax, [rip + .Llit_1]
  mov qword ptr [rbp-56], rax
  lea rax, [rip + .Llit_7]
  mov qword ptr [rbp-64], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-72], rax
  mov rdi, [rbp-64]
  mov rsi, rax
  call vuna_Base_x46_Data_x46_String_x46_split
  mov qword ptr [rbp-80], rax
  mov rdi, [rbp-56]
  mov rsi, rax
  call vuna_Base_x46_Data_x46_String_x46_join
  mov rsi, rax
  mov rdi, [rbp-48]
  call rt_str_concat
  mov qword ptr [rbp-48], rax
  lea rax, [rip + .Llit_0]
  mov rsi, rax
  mov rdi, [rbp-48]
  call rt_str_concat
  mov qword ptr [rbp-48], rax
  mov qword ptr [rbp-88], rax
  mov rdi, [rbp-40]
  call vuna_Vunac_x46_Driver_x46_Compile_x46_Scan_x46_textHash
  mov qword ptr [rbp-96], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-104], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-112], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-120], rax
  mov rdx, rax
  mov rax, [rdx+16]
  mov qword ptr [rbp-128], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-136], rax
  mov rdx, rax
  mov rax, [rdx+24]
  mov qword ptr [rbp-144], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-152], rax
  mov rax, [rbp-88]
  mov qword ptr [rbp-160], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-168], rax
  mov rax, [rbp-96]
  mov qword ptr [rbp-176], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-184], rax
  lea rax, [rip + .Llit_6]
  mov qword ptr [rbp-192], rax
  mov rdi, 72
  call rt_alloc_fast
  mov qword ptr [rax+72], 0
  mov qword ptr [rax+80], 0
  mov qword ptr [rax+88], 0
  mov qword ptr [rax+96], 0
  mov qword ptr [rax+104], 0
  mov qword ptr [rax+112], 0
  mov qword ptr [rbp-200], rax
  mov rax, [rbp-112]
  mov rdx, [rbp-200]
  mov qword ptr [rdx], rax
  mov rax, [rbp-128]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-144]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-152]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-160]
  mov qword ptr [rdx+32], rax
  mov rax, [rbp-168]
  mov qword ptr [rdx+40], rax
  mov rax, [rbp-176]
  mov qword ptr [rdx+48], rax
  mov rax, [rbp-184]
  mov qword ptr [rdx+56], rax
  mov rax, [rbp-192]
  mov qword ptr [rdx+64], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Driver_x46_Compile_x46_Scan_x46_appendBuiltinClosureMods_lam34
vuna_Vunac_x46_Driver_x46_Compile_x46_Scan_x46_appendBuiltinClosureMods_lam34:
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
.globl vuna_gv_Vunac_x46_Driver_x46_Compile_x46_Scan_x46_closureModName
vuna_gv_Vunac_x46_Driver_x46_Compile_x46_Scan_x46_closureModName:
  mov rdi, rsi
  jmp vuna_Vunac_x46_Driver_x46_Compile_x46_Scan_x46_closureModName
.globl vuna_Vunac_x46_Driver_x46_Compile_x46_Scan_x46_appendBuiltinClosureMods_lam39
vuna_Vunac_x46_Driver_x46_Compile_x46_Scan_x46_appendBuiltinClosureMods_lam39:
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
.globl vuna_Vunac_x46_Driver_x46_Compile_x46_Scan_x46_appendBuiltinClosureMods_lam40
vuna_Vunac_x46_Driver_x46_Compile_x46_Scan_x46_appendBuiltinClosureMods_lam40:
  push rbp
  mov rbp, rsp
  sub rsp, 96
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-96], 0
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-32], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov rax, [rdi+24]
  mov qword ptr [rbp-24], rax
  mov rax, rsi
  mov qword ptr [rbp-48], rdx
  mov rax, [rbp-24]
  mov qword ptr [rbp-56], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-64], rax
  call rt_alloc32
  mov qword ptr [rbp-72], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-56]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-64]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-80], rax
  call rt_alloc32
  mov qword ptr [rbp-88], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-48]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-80]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Driver_x46_Compile_x46_Scan_x46_appendBuiltinClosureMods_lam43
vuna_Vunac_x46_Driver_x46_Compile_x46_Scan_x46_appendBuiltinClosureMods_lam43:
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
.globl vuna_Vunac_x46_Driver_x46_Compile_x46_Scan_x46_appendBuiltinClosureMods
vuna_Vunac_x46_Driver_x46_Compile_x46_Scan_x46_appendBuiltinClosureMods:
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 208
  mov qword ptr [rbp-8], 0
  mov rax, rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  mov rax, rcx
  mov qword ptr [rbp-48], r8
  .L31:
  mov rdx, [rbp-24]
  mov rax, [rdx]
  mov qword ptr [rbp-64], rax
  cmp qword ptr [rbp-64], 0
  jne .L32
  call rt_alloc32
  mov qword ptr [rbp-72], rax
  lea rax, [rip + vuna_Vunac_x46_Driver_x46_Compile_x46_Scan_x46_appendBuiltinClosureMods_lam34]
  mov rdx, [rbp-72]
  mov qword ptr [rdx], rax
  mov qword ptr [rdx+8], 2
  mov rax, [rbp-48]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  jmp .L33
  .L32:
  mov rax, [rbp-32]
  mov qword ptr [rbp-80], rax
  mov rdx, rax
  mov rax, [rdx]
  mov rbx, rax
  cmp rbx, 1
  jne .L35
  mov rdx, [rbp-80]
  mov rax, [rdx+8]
  mov qword ptr [rbp-96], rax
  mov rax, [rdx+16]
  lea rax, [rip + .Llit_9]
  mov qword ptr [rbp-112], rax
  lea rax, [rip + vuna_static_vuna_gv_Vunac_x46_Driver_x46_Compile_x46_Scan_x46_closureModName_1]
  mov qword ptr [rbp-120], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-128], rax
  mov rdi, [rbp-120]
  mov rsi, rax
  call vuna_Base_x46_Data_x46_List_x46_map
  mov qword ptr [rbp-136], rax
  mov rdi, [rbp-112]
  mov rsi, rax
  call vuna_Base_x46_Data_x46_List_x46_memName
  test rax, rax
  je .L37
  call rt_alloc32
  mov qword ptr [rbp-144], rax
  lea rax, [rip + vuna_Vunac_x46_Driver_x46_Compile_x46_Scan_x46_appendBuiltinClosureMods_lam39]
  mov rdx, [rbp-144]
  mov qword ptr [rdx], rax
  mov qword ptr [rdx+8], 2
  mov rax, [rbp-48]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  jmp .L38
  .L37:
  mov rax, [rip + rt_caf_Vunac_x46_Driver_x46_Compile_x46_Scan_x46_corePkg]
  mov qword ptr [rbp-152], rax
  mov rax, [rbp-96]
  mov qword ptr [rbp-160], rax
  lea rax, [rip + .Llit_9]
  mov qword ptr [rbp-168], rax
  mov rax, [rip + rt_caf_Vunac_x46_Builtin_x46_CoreState_x46_coreStateSrcDigest]
  mov qword ptr [rbp-176], rax
  mov rdi, [rbp-152]
  mov rsi, [rbp-160]
  mov rdx, [rbp-168]
  mov rcx, rax
  call vuna_Vunac_x46_Driver_x46_Compile_x46_Scan_x46_builtinClosureMod
  mov qword ptr [rbp-184], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-192], rax
  lea rax, [rip + vuna_Vunac_x46_Driver_x46_Compile_x46_Scan_x46_appendBuiltinClosureMods_lam40]
  mov rdx, [rbp-192]
  mov qword ptr [rdx], rax
  mov qword ptr [rdx+8], 2
  mov rax, [rbp-48]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-184]
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  .L38:
  jmp .L36
  .L35:
  test rbx, rbx
  jne .L41
  .L35x:
  call rt_alloc32
  mov qword ptr [rbp-200], rax
  lea rax, [rip + vuna_Vunac_x46_Driver_x46_Compile_x46_Scan_x46_appendBuiltinClosureMods_lam43]
  mov rdx, [rbp-200]
  mov qword ptr [rdx], rax
  mov qword ptr [rdx+8], 2
  mov rax, [rbp-48]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  jmp .L42
  .L41:
  lea rdi, [rip + .Llit_8]
  add rdi, 8
  mov rsi, rbx
  mov rdx, [rbp-80]
  call rt_trap_case
  .L42:
  .L36:
  .L33:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Vunac_x46_Driver_x46_Compile_x46_Scan_x46_scanModEff_lam48
vuna_Vunac_x46_Driver_x46_Compile_x46_Scan_x46_scanModEff_lam48:
  push rbp
  mov rbp, rsp
  sub rsp, 192
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-56], 0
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
  mov rax, rsi
  mov qword ptr [rbp-72], rdx
  mov rax, [rbp-16]
  mov qword ptr [rbp-80], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-88], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-96], rax
  mov rdx, rax
  mov rax, [rdx+16]
  mov qword ptr [rbp-104], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-112], rax
  mov rdx, rax
  mov rax, [rdx+24]
  mov qword ptr [rbp-120], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-128], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-136], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-144], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-152], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-160], rax
  lea rax, [rip + .Llit_6]
  mov qword ptr [rbp-168], rax
  mov rdi, 72
  call rt_alloc_fast
  mov qword ptr [rax+72], 0
  mov qword ptr [rax+80], 0
  mov qword ptr [rax+88], 0
  mov qword ptr [rax+96], 0
  mov qword ptr [rax+104], 0
  mov qword ptr [rax+112], 0
  mov qword ptr [rbp-176], rax
  mov rax, [rbp-88]
  mov rdx, [rbp-176]
  mov qword ptr [rdx], rax
  mov rax, [rbp-104]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-120]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-128]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-136]
  mov qword ptr [rdx+32], rax
  mov rax, [rbp-144]
  mov qword ptr [rdx+40], rax
  mov rax, [rbp-152]
  mov qword ptr [rdx+48], rax
  mov rax, [rbp-160]
  mov qword ptr [rdx+56], rax
  mov rax, [rbp-168]
  mov qword ptr [rdx+64], rax
  mov rax, rdx
  mov qword ptr [rbp-184], rax
  call rt_alloc32
  mov qword ptr [rbp-192], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-72]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-184]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Driver_x46_Compile_x46_Scan_x46_scanModEff_lam56
vuna_Vunac_x46_Driver_x46_Compile_x46_Scan_x46_scanModEff_lam56:
  push rbp
  mov rbp, rsp
  sub rsp, 208
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-208], 0
  mov qword ptr [rbp-72], 0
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
  mov qword ptr [rbp-80], rdx
  mov rax, [rbp-16]
  mov qword ptr [rbp-88], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-96], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-104], rax
  mov rdx, rax
  mov rax, [rdx+16]
  mov qword ptr [rbp-112], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-120], rax
  mov rdx, rax
  mov rax, [rdx+24]
  mov qword ptr [rbp-128], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-136], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-144], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-152], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-160], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-168], rax
  lea rax, [rip + .Llit_6]
  mov qword ptr [rbp-176], rax
  mov rdi, 72
  call rt_alloc_fast
  mov qword ptr [rax+72], 0
  mov qword ptr [rax+80], 0
  mov qword ptr [rax+88], 0
  mov qword ptr [rax+96], 0
  mov qword ptr [rax+104], 0
  mov qword ptr [rax+112], 0
  mov qword ptr [rbp-184], rax
  mov rax, [rbp-96]
  mov rdx, [rbp-184]
  mov qword ptr [rdx], rax
  mov rax, [rbp-112]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-128]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-136]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-144]
  mov qword ptr [rdx+32], rax
  mov rax, [rbp-152]
  mov qword ptr [rdx+40], rax
  mov rax, [rbp-160]
  mov qword ptr [rdx+48], rax
  mov rax, [rbp-168]
  mov qword ptr [rdx+56], rax
  mov rax, [rbp-176]
  mov qword ptr [rdx+64], rax
  mov rax, rdx
  mov qword ptr [rbp-192], rax
  call rt_alloc32
  mov qword ptr [rbp-200], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-80]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-192]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Driver_x46_Compile_x46_Scan_x46_scanModEff_lam51
vuna_Vunac_x46_Driver_x46_Compile_x46_Scan_x46_scanModEff_lam51:
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 144
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-144], 0
  mov qword ptr [rbp-80], 0
  mov qword ptr [rbp-72], 0
  mov qword ptr [rbp-56], 0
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
  mov rax, rsi
  mov qword ptr [rbp-64], rax
  mov rdx, rax
  mov rax, [rdx]
  mov rbx, rax
  cmp rbx, 1
  jne .L52
  mov rdx, [rbp-64]
  mov rax, [rdx+8]
  lea rax, [rip + rt_zero_ctor]
  jmp .L53
  .L52:
  test rbx, rbx
  jne .L54
  mov rdx, [rbp-64]
  mov rax, [rdx+8]
  mov qword ptr [rbp-88], rax
  mov qword ptr [rbp-96], rax
  mov rdx, rax
  mov rax, [rdx+8]
  mov qword ptr [rbp-104], rax
  mov rax, [rbp-88]
  mov qword ptr [rbp-112], rax
  mov rdx, rax
  mov rax, [rdx+16]
  mov qword ptr [rbp-120], rax
  mov rdi, [rbp-104]
  mov rsi, rax
  call vuna_Vunac_x46_Loader_x46_ContentAddress_x46_importNamesOfHeader
  jmp .L55
  .L54:
  lea rdi, [rip + .Llit_10]
  add rdi, 8
  mov rsi, rbx
  mov rdx, [rbp-64]
  call rt_trap_case
  .L55:
  .L53:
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
  lea rax, [rip + vuna_Vunac_x46_Driver_x46_Compile_x46_Scan_x46_scanModEff_lam56]
  mov rdx, [rbp-136]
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
  mov rax, [rbp-128]
  mov qword ptr [rdx+56], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Vunac_x46_Driver_x46_Compile_x46_Scan_x46_scanModEff_lam58
vuna_Vunac_x46_Driver_x46_Compile_x46_Scan_x46_scanModEff_lam58:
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
  jne .L59
  mov rsi, [rbp-80]
  mov rdx, [rbp-88]
  mov rdi, [rbp-72]
  mov r11, [rdi]
  call r11
  jmp .L60
  .L59:
  mov rax, [rbp-88]
  push rax
  mov rax, [rbp-80]
  push rax
  mov rdx, rsp
  mov rsi, 2
  mov rdi, [rbp-72]
  call rt_apply
  add rsp, 16
  .L60:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Driver_x46_Compile_x46_Scan_x46_scanModEff_lam57
vuna_Vunac_x46_Driver_x46_Compile_x46_Scan_x46_scanModEff_lam57:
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
  lea rax, [rip + vuna_Vunac_x46_Driver_x46_Compile_x46_Scan_x46_scanModEff_lam58]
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
  jne .L61
  mov rsi, [rbp-56]
  mov rdx, [rbp-72]
  mov rdi, [rbp-48]
  mov r11, [rdi]
  call r11
  jmp .L62
  .L61:
  mov rax, [rbp-72]
  push rax
  mov rax, [rbp-56]
  push rax
  mov rdx, rsp
  mov rsi, 2
  mov rdi, [rbp-48]
  call rt_apply
  add rsp, 16
  .L62:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Driver_x46_Compile_x46_Scan_x46_scanModEff_lam45
vuna_Vunac_x46_Driver_x46_Compile_x46_Scan_x46_scanModEff_lam45:
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 160
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-120], 0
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
  mov qword ptr [rbp-56], rsi
  mov rdi, [rbp-40]
  call vuna_Vunac_x46_Frontend_x46_Packages_x46_Pkg_x46_rootDir
  mov qword ptr [rbp-64], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-72], rax
  mov rdi, [rbp-64]
  mov rsi, rax
  call vuna_Vunac_x46_Driver_x46_Compile_x46_Scan_x46_moduleNameOfPath
  mov qword ptr [rbp-80], rax
  mov rdi, [rbp-56]
  call vuna_Vunac_x46_Base_x46_Hash_x46_contentKeyAndAddress
  mov qword ptr [rbp-88], rax
  mov rdi, rax
  call vuna_Base_x46_Data_x46_Tuple_x46_Ops_x46_firstOf
  mov qword ptr [rbp-96], rax
  mov rdi, [rbp-88]
  call vuna_Base_x46_Data_x46_Tuple_x46_Ops_x46_secondOf
  mov qword ptr [rbp-104], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-112], rax
  mov rdx, rax
  mov rax, [rdx]
  mov rbx, rax
  test rbx, rbx
  jne .L46
  mov rdi, 56
  call rt_alloc_fast
  mov qword ptr [rbp-128], rax
  lea rax, [rip + vuna_Vunac_x46_Driver_x46_Compile_x46_Scan_x46_scanModEff_lam48]
  mov rdx, [rbp-128]
  mov qword ptr [rdx], rax
  mov qword ptr [rdx+8], 2
  mov rax, [rbp-32]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-48]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-80]
  mov qword ptr [rdx+32], rax
  mov rax, [rbp-96]
  mov qword ptr [rdx+40], rax
  mov rax, [rbp-104]
  mov qword ptr [rdx+48], rax
  mov rax, rdx
  jmp .L47
  .L46:
  cmp rbx, 1
  jne .L49
  mov rdi, [rbp-16]
  mov rsi, [rbp-48]
  mov rdx, [rbp-56]
  call vuna_Vunac_x46_Loader_x46_Load_x46_parseHeaderWithPath
  mov qword ptr [rbp-136], rax
  mov rdi, 56
  call rt_alloc_fast
  mov qword ptr [rbp-144], rax
  lea rax, [rip + vuna_Vunac_x46_Driver_x46_Compile_x46_Scan_x46_scanModEff_lam51]
  mov rdx, [rbp-144]
  mov qword ptr [rdx], rax
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-32]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-48]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-80]
  mov qword ptr [rdx+32], rax
  mov rax, [rbp-96]
  mov qword ptr [rdx+40], rax
  mov rax, [rbp-104]
  mov qword ptr [rdx+48], rax
  mov rax, rdx
  mov qword ptr [rbp-152], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-160], rax
  lea rax, [rip + vuna_Vunac_x46_Driver_x46_Compile_x46_Scan_x46_scanModEff_lam57]
  mov rdx, [rbp-160]
  mov qword ptr [rdx], rax
  mov qword ptr [rdx+8], 2
  mov rax, [rbp-136]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-152]
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  jmp .L50
  .L49:
  lea rdi, [rip + .Llit_10]
  add rdi, 8
  mov rsi, rbx
  mov rdx, [rbp-112]
  call rt_trap_case
  .L50:
  .L47:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Vunac_x46_Driver_x46_Compile_x46_Scan_x46_scanModEff_lam64
vuna_Vunac_x46_Driver_x46_Compile_x46_Scan_x46_scanModEff_lam64:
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
  jne .L65
  mov rsi, [rbp-80]
  mov rdx, [rbp-88]
  mov rdi, [rbp-72]
  mov r11, [rdi]
  call r11
  jmp .L66
  .L65:
  mov rax, [rbp-88]
  push rax
  mov rax, [rbp-80]
  push rax
  mov rdx, rsp
  mov rsi, 2
  mov rdi, [rbp-72]
  call rt_apply
  add rsp, 16
  .L66:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Driver_x46_Compile_x46_Scan_x46_scanModEff_lam63
vuna_Vunac_x46_Driver_x46_Compile_x46_Scan_x46_scanModEff_lam63:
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
  lea rax, [rip + vuna_Vunac_x46_Driver_x46_Compile_x46_Scan_x46_scanModEff_lam64]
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
  jne .L67
  mov rsi, [rbp-56]
  mov rdx, [rbp-72]
  mov rdi, [rbp-48]
  mov r11, [rdi]
  call r11
  jmp .L68
  .L67:
  mov rax, [rbp-72]
  push rax
  mov rax, [rbp-56]
  push rax
  mov rdx, rsp
  mov rsi, 2
  mov rdi, [rbp-48]
  call rt_apply
  add rsp, 16
  .L68:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Driver_x46_Compile_x46_Scan_x46_scanModEff
vuna_Vunac_x46_Driver_x46_Compile_x46_Scan_x46_scanModEff:
  push rbp
  mov rbp, rsp
  sub rsp, 80
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  mov qword ptr [rbp-40], rcx
  mov qword ptr [rbp-48], r8
  .L44:
  mov rdi, [rbp-16]
  mov rsi, [rbp-48]
  call vuna_Base_x46_Effect_x46_Fs_x46_fsReadFile
  mov qword ptr [rbp-56], rax
  mov rdi, 56
  call rt_alloc_fast
  mov qword ptr [rbp-64], rax
  lea rax, [rip + vuna_Vunac_x46_Driver_x46_Compile_x46_Scan_x46_scanModEff_lam45]
  mov rdx, [rbp-64]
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
  mov qword ptr [rbp-72], rdx
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-80], rax
  lea rax, [rip + vuna_Vunac_x46_Driver_x46_Compile_x46_Scan_x46_scanModEff_lam63]
  mov rdx, [rbp-80]
  mov qword ptr [rdx], rax
  mov qword ptr [rdx+8], 2
  mov rax, [rbp-56]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-72]
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_gv_Vunac_x46_Driver_x46_Compile_x46_Scan_x46_scanModEff
vuna_gv_Vunac_x46_Driver_x46_Compile_x46_Scan_x46_scanModEff:
  mov rdi, rsi
  mov rsi, rdx
  mov rdx, rcx
  mov rcx, r8
  mov r8, r9
  jmp vuna_Vunac_x46_Driver_x46_Compile_x46_Scan_x46_scanModEff
.globl vuna_Vunac_x46_Driver_x46_Compile_x46_Scan_x46_scanRootEff_lam73
vuna_Vunac_x46_Driver_x46_Compile_x46_Scan_x46_scanRootEff_lam73:
  push rbp
  mov rbp, rsp
  sub rsp, 80
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-72], 0
  mov qword ptr [rbp-56], 0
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
  mov rax, rsi
  mov qword ptr [rbp-64], rdx
  lea rax, [rip + vuna_static_vuna_gv_Vunac_x46_Driver_x46_Compile_x46_Scan_x46_scanModEff_5]
  mov rdi, [rbp-16]
  mov rsi, [rbp-24]
  mov rdx, [rbp-32]
  mov rcx, [rbp-40]
  mov r8, [rbp-48]
  call vuna_Vunac_x46_Driver_x46_Compile_x46_Scan_x46_scanModEff
  mov qword ptr [rbp-80], rax
  mov rdi, rax
  mov rsi, [rbp-64]
  call rt_m_run_eff
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Driver_x46_Compile_x46_Scan_x46_scanRootEff_lam72
vuna_Vunac_x46_Driver_x46_Compile_x46_Scan_x46_scanRootEff_lam72:
  push rbp
  mov rbp, rsp
  sub rsp, 64
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-64], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov rax, [rdi+24]
  mov qword ptr [rbp-24], rax
  mov rax, [rdi+32]
  mov qword ptr [rbp-32], rax
  mov rax, [rdi+40]
  mov qword ptr [rbp-40], rax
  mov qword ptr [rbp-48], rsi
  mov rdi, 56
  call rt_alloc_fast
  mov qword ptr [rbp-56], rax
  lea rax, [rip + vuna_Vunac_x46_Driver_x46_Compile_x46_Scan_x46_scanRootEff_lam73]
  mov rdx, [rbp-56]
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
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Driver_x46_Compile_x46_Scan_x46_scanRootEff_lam71
vuna_Vunac_x46_Driver_x46_Compile_x46_Scan_x46_scanRootEff_lam71:
  push rbp
  mov rbp, rsp
  sub rsp, 96
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-72], 0
  mov qword ptr [rbp-56], 0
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
  mov rax, rsi
  mov qword ptr [rbp-64], rdx
  lea rax, [rip + vuna_static_vuna_gv_Vunac_x46_Base_x46_Walk_x46_mapEff_2]
  mov rdi, 48
  call rt_alloc_fast
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-80], rax
  lea rax, [rip + vuna_Vunac_x46_Driver_x46_Compile_x46_Scan_x46_scanRootEff_lam72]
  mov rdx, [rbp-80]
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
  mov rax, rdx
  mov qword ptr [rbp-88], rax
  mov rdi, rax
  mov rsi, [rbp-48]
  call vuna_Vunac_x46_Base_x46_Walk_x46_mapEff
  mov qword ptr [rbp-96], rax
  mov rdi, rax
  mov rsi, [rbp-64]
  mov rsp, rbp
  pop rbp
  jmp rt_m_run_eff
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Driver_x46_Compile_x46_Scan_x46_scanRootEff_lam70
vuna_Vunac_x46_Driver_x46_Compile_x46_Scan_x46_scanRootEff_lam70:
  push rbp
  mov rbp, rsp
  sub rsp, 64
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-64], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov rax, [rdi+24]
  mov qword ptr [rbp-24], rax
  mov rax, [rdi+32]
  mov qword ptr [rbp-32], rax
  mov rax, [rdi+40]
  mov qword ptr [rbp-40], rax
  mov qword ptr [rbp-48], rsi
  mov rdi, 56
  call rt_alloc_fast
  mov qword ptr [rbp-56], rax
  lea rax, [rip + vuna_Vunac_x46_Driver_x46_Compile_x46_Scan_x46_scanRootEff_lam71]
  mov rdx, [rbp-56]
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
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Driver_x46_Compile_x46_Scan_x46_scanRootEff_lam75
vuna_Vunac_x46_Driver_x46_Compile_x46_Scan_x46_scanRootEff_lam75:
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
.globl vuna_Vunac_x46_Driver_x46_Compile_x46_Scan_x46_scanRootEff_lam74
vuna_Vunac_x46_Driver_x46_Compile_x46_Scan_x46_scanRootEff_lam74:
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
  lea rax, [rip + vuna_Vunac_x46_Driver_x46_Compile_x46_Scan_x46_scanRootEff_lam75]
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
.globl vuna_Vunac_x46_Driver_x46_Compile_x46_Scan_x46_scanRootEff
vuna_Vunac_x46_Driver_x46_Compile_x46_Scan_x46_scanRootEff:
  push rbp
  mov rbp, rsp
  sub rsp, 96
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  mov qword ptr [rbp-40], rcx
  mov rax, r8
  .L69:
  mov rax, [rbp-16]
  mov qword ptr [rbp-56], rax
  mov rdi, [rbp-40]
  call vuna_Vunac_x46_Frontend_x46_Packages_x46_Pkg_x46_rootDir
  mov qword ptr [rbp-64], rax
  mov rdi, [rbp-56]
  mov rsi, rax
  call vuna_Vunac_x46_Driver_x46_Compile_x46_Scan_x46_collectVunaMeta
  mov qword ptr [rbp-72], rax
  mov rdi, 48
  call rt_alloc_fast
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-80], rax
  lea rax, [rip + vuna_Vunac_x46_Driver_x46_Compile_x46_Scan_x46_scanRootEff_lam70]
  mov rdx, [rbp-80]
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
  mov qword ptr [rbp-88], rdx
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-96], rax
  lea rax, [rip + vuna_Vunac_x46_Driver_x46_Compile_x46_Scan_x46_scanRootEff_lam74]
  mov rdx, [rbp-96]
  mov qword ptr [rdx], rax
  mov qword ptr [rdx+8], 2
  mov rax, [rbp-72]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-88]
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Driver_x46_Compile_x46_Scan_x46_scanRootsEff_lam88
vuna_Vunac_x46_Driver_x46_Compile_x46_Scan_x46_scanRootsEff_lam88:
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
.globl vuna_Vunac_x46_Driver_x46_Compile_x46_Scan_x46_scanRootsEff_lam81
vuna_Vunac_x46_Driver_x46_Compile_x46_Scan_x46_scanRootsEff_lam81:
  push rbx
  push r12
  push rbp
  mov rbp, rsp
  sub rsp, 192
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-192], 0
  mov qword ptr [rbp-128], 0
  mov qword ptr [rbp-56], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov rax, [rdi+24]
  mov qword ptr [rbp-24], rax
  mov rax, [rdi+32]
  mov qword ptr [rbp-32], rax
  mov qword ptr [rbp-40], rsi
  mov rax, [rbp-24]
  mov qword ptr [rbp-48], rax
  mov rdx, rax
  mov r12, [rdx]
  test r12, r12
  jne .L82
  mov rax, [rbp-16]
  mov qword ptr [rbp-64], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-72], rax
  mov rdi, rsi
  call vuna_Vunac_x46_Driver_x46_Compile_x46_Scan_x46_digestPkgFor
  mov qword ptr [rbp-80], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-88], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-96], rax
  mov rdi, [rbp-64]
  mov rsi, [rbp-72]
  mov rdx, [rbp-80]
  mov rcx, [rbp-88]
  mov r8, rax
  mov rsp, rbp
  pop rbp
  pop r12
  pop rbx
  jmp vuna_Vunac_x46_Driver_x46_Compile_x46_Scan_x46_scanRootEff
  .L82:
  cmp r12, 1
  jne .L84
  mov rdi, [rbp-40]
  call vuna_Vunac_x46_Frontend_x46_Packages_x46_Pkg_x46_rootName
  mov qword ptr [rbp-104], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-112], rax
  mov rdi, [rbp-104]
  mov rsi, rax
  call vuna_Vunac_x46_Driver_x46_Compile_x46_Scan_x46_findClosurePkg
  mov qword ptr [rbp-120], rax
  mov rdx, rax
  mov rbx, [rdx]
  test rbx, rbx
  jne .L86
  lea rax, [rip + vuna_static_vuna_Vunac_x46_Driver_x46_Compile_x46_Scan_x46_scanRootsEff_lam88_2]
  jmp .L87
  .L86:
  cmp rbx, 1
  jne .L89
  mov rdx, [rbp-120]
  mov rax, [rdx+8]
  mov qword ptr [rbp-136], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-144], rax
  call rt_alloc16
  mov qword ptr [rbp-152], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, rdx
  mov qword ptr [rbp-160], rax
  mov rax, [rbp-136]
  mov qword ptr [rbp-168], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-176], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-184], rax
  mov rdi, [rbp-144]
  mov rsi, [rbp-160]
  mov rdx, [rbp-168]
  mov rcx, [rbp-176]
  mov r8, rax
  mov rsp, rbp
  pop rbp
  pop r12
  pop rbx
  jmp vuna_Vunac_x46_Driver_x46_Compile_x46_Scan_x46_scanRootEff
  .L89:
  lea rdi, [rip + .Llit_11]
  add rdi, 8
  mov rsi, rbx
  mov rdx, [rbp-120]
  call rt_trap_case
  .L90:
  .L87:
  jmp .L85
  .L84:
  lea rdi, [rip + .Llit_11]
  add rdi, 8
  mov rsi, r12
  mov rdx, [rbp-48]
  call rt_trap_case
  .L85:
  .L83:
  mov rsp, rbp
  pop rbp
  pop r12
  pop rbx
  ret
.globl vuna_gv_Vunac_x46_Driver_x46_Compile_x46_Scan_x46_appendBuiltinClosureMods
vuna_gv_Vunac_x46_Driver_x46_Compile_x46_Scan_x46_appendBuiltinClosureMods:
  mov rdi, rsi
  mov rsi, rdx
  mov rdx, rcx
  mov rcx, r8
  mov r8, r9
  jmp vuna_Vunac_x46_Driver_x46_Compile_x46_Scan_x46_appendBuiltinClosureMods
.globl vuna_Vunac_x46_Driver_x46_Compile_x46_Scan_x46_scanRootsEff_lam93
vuna_Vunac_x46_Driver_x46_Compile_x46_Scan_x46_scanRootsEff_lam93:
  push rbp
  mov rbp, rsp
  sub rsp, 16
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], 0
  mov rax, rsi
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Driver_x46_Compile_x46_Scan_x46_scanRootsEff_lam92
vuna_Vunac_x46_Driver_x46_Compile_x46_Scan_x46_scanRootsEff_lam92:
  push rbp
  mov rbp, rsp
  sub rsp, 112
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-112], 0
  mov qword ptr [rbp-80], 0
  mov qword ptr [rbp-72], 0
  mov qword ptr [rbp-56], 0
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
  mov rax, rsi
  mov qword ptr [rbp-64], rdx
  lea rax, [rip + vuna_static_vuna_gv_Vunac_x46_Driver_x46_Compile_x46_Scan_x46_appendBuiltinClosureMods_5]
  lea rax, [rip + vuna_static_vuna_gv_Base_x46_Data_x46_List_x46_concatMap_2]
  lea rax, [rip + vuna_static_vuna_Vunac_x46_Driver_x46_Compile_x46_Scan_x46_scanRootsEff_lam93_1]
  mov qword ptr [rbp-88], rax
  mov rdi, rax
  mov rsi, [rbp-48]
  call vuna_Base_x46_Data_x46_List_x46_concatMap
  mov qword ptr [rbp-96], rax
  mov rdi, [rbp-16]
  mov rsi, [rbp-24]
  mov rdx, [rbp-32]
  mov rcx, [rbp-40]
  mov r8, rax
  call vuna_Vunac_x46_Driver_x46_Compile_x46_Scan_x46_appendBuiltinClosureMods
  mov qword ptr [rbp-104], rax
  mov rdi, rax
  mov rsi, [rbp-64]
  mov rsp, rbp
  pop rbp
  jmp rt_m_run_eff
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Driver_x46_Compile_x46_Scan_x46_scanRootsEff_lam91
vuna_Vunac_x46_Driver_x46_Compile_x46_Scan_x46_scanRootsEff_lam91:
  push rbp
  mov rbp, rsp
  sub rsp, 64
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-64], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov rax, [rdi+24]
  mov qword ptr [rbp-24], rax
  mov rax, [rdi+32]
  mov qword ptr [rbp-32], rax
  mov rax, [rdi+40]
  mov qword ptr [rbp-40], rax
  mov qword ptr [rbp-48], rsi
  mov rdi, 56
  call rt_alloc_fast
  mov qword ptr [rbp-56], rax
  lea rax, [rip + vuna_Vunac_x46_Driver_x46_Compile_x46_Scan_x46_scanRootsEff_lam92]
  mov rdx, [rbp-56]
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
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Driver_x46_Compile_x46_Scan_x46_scanRootsEff_lam95
vuna_Vunac_x46_Driver_x46_Compile_x46_Scan_x46_scanRootsEff_lam95:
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
  jne .L96
  mov rsi, [rbp-80]
  mov rdx, [rbp-88]
  mov rdi, [rbp-72]
  mov r11, [rdi]
  call r11
  jmp .L97
  .L96:
  mov rax, [rbp-88]
  push rax
  mov rax, [rbp-80]
  push rax
  mov rdx, rsp
  mov rsi, 2
  mov rdi, [rbp-72]
  call rt_apply
  add rsp, 16
  .L97:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Driver_x46_Compile_x46_Scan_x46_scanRootsEff_lam94
vuna_Vunac_x46_Driver_x46_Compile_x46_Scan_x46_scanRootsEff_lam94:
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
  lea rax, [rip + vuna_Vunac_x46_Driver_x46_Compile_x46_Scan_x46_scanRootsEff_lam95]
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
  jne .L98
  mov rsi, [rbp-56]
  mov rdx, [rbp-72]
  mov rdi, [rbp-48]
  mov r11, [rdi]
  call r11
  jmp .L99
  .L98:
  mov rax, [rbp-72]
  push rax
  mov rax, [rbp-56]
  push rax
  mov rdx, rsp
  mov rsi, 2
  mov rdi, [rbp-48]
  call rt_apply
  add rsp, 16
  .L99:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Driver_x46_Compile_x46_Scan_x46_scanRootsEff
vuna_Vunac_x46_Driver_x46_Compile_x46_Scan_x46_scanRootsEff:
  push rbp
  mov rbp, rsp
  sub rsp, 96
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  mov qword ptr [rbp-40], rcx
  .L80:
  mov rdi, 40
  call rt_alloc_fast
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-48], rax
  lea rax, [rip + vuna_Vunac_x46_Driver_x46_Compile_x46_Scan_x46_scanRootsEff_lam81]
  mov rdx, [rbp-48]
  mov qword ptr [rdx], rax
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-16]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-24]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-40]
  mov qword ptr [rdx+32], rax
  mov qword ptr [rbp-56], rdx
  mov rax, [rbp-32]
  mov qword ptr [rbp-64], rax
  mov rdi, [rbp-56]
  mov rsi, rax
  call vuna_Vunac_x46_Base_x46_Walk_x46_mapEff
  mov qword ptr [rbp-72], rax
  mov rdi, 48
  call rt_alloc_fast
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-80], rax
  lea rax, [rip + vuna_Vunac_x46_Driver_x46_Compile_x46_Scan_x46_scanRootsEff_lam91]
  mov rdx, [rbp-80]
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
  mov qword ptr [rbp-88], rdx
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-96], rax
  lea rax, [rip + vuna_Vunac_x46_Driver_x46_Compile_x46_Scan_x46_scanRootsEff_lam94]
  mov rdx, [rbp-96]
  mov qword ptr [rdx], rax
  mov qword ptr [rdx+8], 2
  mov rax, [rbp-72]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-88]
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_gv_Vunac_x46_Driver_x46_Compile_x46_Scan_x46_scanRootsEff
vuna_gv_Vunac_x46_Driver_x46_Compile_x46_Scan_x46_scanRootsEff:
  mov rdi, rsi
  mov rsi, rdx
  mov rdx, rcx
  mov rcx, r8
  jmp vuna_Vunac_x46_Driver_x46_Compile_x46_Scan_x46_scanRootsEff
.globl vuna_Vunac_x46_Driver_x46_Compile_x46_Scan_x46_closureModsEff_lam101
vuna_Vunac_x46_Driver_x46_Compile_x46_Scan_x46_closureModsEff_lam101:
  push rbp
  mov rbp, rsp
  sub rsp, 128
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-128], 0
  mov qword ptr [rbp-64], 0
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
  lea rax, [rip + vuna_static_vuna_gv_Vunac_x46_Driver_x46_Compile_x46_Scan_x46_scanRootsEff_4]
  lea rax, [rip + vuna_static_vuna_gv_Vunac_x46_Frontend_x46_Packages_x46_Pkg_x46_contextScanRoots_1]
  mov rdi, [rbp-24]
  call vuna_Vunac_x46_Frontend_x46_Packages_x46_Pkg_x46_contextScanRoots
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-80], rax
  call rt_alloc16
  mov qword ptr [rbp-88], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, rdx
  mov qword ptr [rbp-96], rax
  mov rax, [rbp-72]
  mov qword ptr [rbp-104], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-112], rax
  mov rdi, [rbp-80]
  mov rsi, [rbp-96]
  mov rdx, [rbp-104]
  mov rcx, rax
  call vuna_Vunac_x46_Driver_x46_Compile_x46_Scan_x46_scanRootsEff
  mov qword ptr [rbp-120], rax
  mov rdi, rax
  mov rsi, [rbp-48]
  mov rsp, rbp
  pop rbp
  jmp rt_m_run_eff
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Driver_x46_Compile_x46_Scan_x46_closureModsEff
vuna_Vunac_x46_Driver_x46_Compile_x46_Scan_x46_closureModsEff:
  push rbp
  mov rbp, rsp
  sub rsp, 48
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  .L100:
  mov rdi, 40
  call rt_alloc_fast
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-40], rax
  lea rax, [rip + vuna_Vunac_x46_Driver_x46_Compile_x46_Scan_x46_closureModsEff_lam101]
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
.globl vuna_gv_Vunac_x46_Driver_x46_Compile_x46_Scan_x46_findClosureMod
vuna_gv_Vunac_x46_Driver_x46_Compile_x46_Scan_x46_findClosureMod:
  mov rdi, rsi
  mov rsi, rdx
  jmp vuna_Vunac_x46_Driver_x46_Compile_x46_Scan_x46_findClosureMod
.section .note.GNU-stack,"",@progbits
