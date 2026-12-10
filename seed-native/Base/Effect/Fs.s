.intel_syntax noprefix
.section .rodata
.Llit_0:
  .quad 4
  .ascii "fs: "
.Llit_1:
  .quad 16
  .ascii ": host I/O error"
.Llit_2:
  .quad 16
  .ascii ": already exists"
.Llit_3:
  .quad 16
  .ascii ": is a directory"
.Llit_4:
  .quad 17
  .ascii ": not a directory"
.Llit_5:
  .quad 25
  .ascii ": no space left on device"
.Llit_6:
  .quad 19
  .ascii ": permission denied"
.Llit_7:
  .quad 27
  .ascii ": no such file or directory"
.Llit_8:
  .quad 1
  .ascii "."
.Llit_9:
  .quad 2
  .ascii ".."
.Llit_10:
  .quad 2
  .ascii "fs"
.Llit_11:
  .quad 8
  .ascii "fs-error"
.Llit_12:
  .quad 9
  .ascii "readFile "
.Llit_13:
  .quad 14
  .ascii "readFileRange "
.Llit_14:
  .quad 10
  .ascii "writeFile "
.Llit_15:
  .quad 16
  .ascii "writeFileAtomic "
.Llit_16:
  .quad 8
  .ascii "readDir "
.Llit_17:
  .quad 12
  .ascii "isDirectory "
.Llit_18:
  .quad 8
  .ascii "makeDir "
.Llit_19:
  .quad 11
  .ascii "removeFile "
.Llit_20:
  .quad 11
  .ascii "removeTree "
.Llit_21:
  .quad 7
  .ascii "rename "
.Llit_22:
  .quad 4
  .ascii " -> "
.Llit_23:
  .quad 8
  .ascii "symlink "
.Llit_24:
  .quad 17
  .ascii "makeDirExclusive "
.Llit_25:
  .quad 7
  .ascii "default"
.Llit_26:
  .quad 6
  .ascii "vuna: "
.Llit_27:
  .quad 1
  .ascii "\012"
.Llit_28:
  .quad 29
  .ascii "unreachable: fs error handler"
.section .text
.globl vuna_Base_x46_Effect_x46_Fs_x46_fsErrorOfCode
vuna_Base_x46_Effect_x46_Fs_x46_fsErrorOfCode:
  mov rax, 1839
  mov [rip + rt_alloc_owner], rax
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 144
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov rbx, rsi
  .L0:
  cmp rbx, 1
  jne .L1
  .L0x:
  mov rax, [rbp-16]
  mov qword ptr [rbp-32], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-40], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-32]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L2
  .L1:
  cmp rbx, 2
  jne .L3
  .L1x:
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
  jmp .L4
  .L3:
  cmp rbx, 3
  jne .L5
  .L3x:
  mov rax, [rbp-16]
  mov qword ptr [rbp-64], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-72], rax
  mov rdx, rax
  mov qword ptr [rdx], 2
  mov rax, [rbp-64]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L6
  .L5:
  cmp rbx, 4
  jne .L7
  .L5x:
  mov rax, [rbp-16]
  mov qword ptr [rbp-80], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-88], rax
  mov rdx, rax
  mov qword ptr [rdx], 3
  mov rax, [rbp-80]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L8
  .L7:
  cmp rbx, 5
  jne .L9
  .L7x:
  mov rax, [rbp-16]
  mov qword ptr [rbp-96], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-104], rax
  mov rdx, rax
  mov qword ptr [rdx], 4
  mov rax, [rbp-96]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L10
  .L9:
  cmp rbx, 6
  jne .L11
  .L9x:
  mov rax, [rbp-16]
  mov qword ptr [rbp-112], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-120], rax
  mov rdx, rax
  mov qword ptr [rdx], 5
  mov rax, [rbp-112]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L12
  .L11:
  mov rax, [rbp-16]
  mov qword ptr [rbp-128], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-136], rax
  mov rdx, rax
  mov qword ptr [rdx], 6
  mov rax, [rbp-128]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  .L12:
  .L10:
  .L8:
  .L6:
  .L4:
  .L2:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Base_x46_Effect_x46_Fs_x46_fsErrorText
vuna_Base_x46_Effect_x46_Fs_x46_fsErrorText:
  mov rax, 1840
  mov [rip + rt_alloc_owner], rax
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 144
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L13:
  mov rax, [rbp-16]
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov rbx, rax
  cmp rbx, 6
  jne .L14
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov qword ptr [rbp-40], rax
  lea rax, [rip + .Llit_0]
  mov qword ptr [rbp-48], rax
  mov rsi, [rbp-40]
  mov rdi, rax
  call rt_str_concat
  mov qword ptr [rbp-48], rax
  lea rax, [rip + .Llit_1]
  mov rsi, rax
  mov rdi, [rbp-48]
  call rt_str_concat
  mov qword ptr [rbp-48], rax
  jmp .L15
  .L14:
  cmp rbx, 5
  jne .L16
  .L14x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov qword ptr [rbp-56], rax
  lea rax, [rip + .Llit_0]
  mov qword ptr [rbp-64], rax
  mov rsi, [rbp-56]
  mov rdi, rax
  call rt_str_concat
  mov qword ptr [rbp-64], rax
  lea rax, [rip + .Llit_2]
  mov rsi, rax
  mov rdi, [rbp-64]
  call rt_str_concat
  mov qword ptr [rbp-64], rax
  jmp .L17
  .L16:
  cmp rbx, 4
  jne .L18
  .L16x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov qword ptr [rbp-72], rax
  lea rax, [rip + .Llit_0]
  mov qword ptr [rbp-80], rax
  mov rsi, [rbp-72]
  mov rdi, rax
  call rt_str_concat
  mov qword ptr [rbp-80], rax
  lea rax, [rip + .Llit_3]
  mov rsi, rax
  mov rdi, [rbp-80]
  call rt_str_concat
  mov qword ptr [rbp-80], rax
  jmp .L19
  .L18:
  cmp rbx, 3
  jne .L20
  .L18x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov qword ptr [rbp-88], rax
  lea rax, [rip + .Llit_0]
  mov qword ptr [rbp-96], rax
  mov rsi, [rbp-88]
  mov rdi, rax
  call rt_str_concat
  mov qword ptr [rbp-96], rax
  lea rax, [rip + .Llit_4]
  mov rsi, rax
  mov rdi, [rbp-96]
  call rt_str_concat
  mov qword ptr [rbp-96], rax
  jmp .L21
  .L20:
  cmp rbx, 2
  jne .L22
  .L20x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov qword ptr [rbp-104], rax
  lea rax, [rip + .Llit_0]
  mov qword ptr [rbp-112], rax
  mov rsi, [rbp-104]
  mov rdi, rax
  call rt_str_concat
  mov qword ptr [rbp-112], rax
  lea rax, [rip + .Llit_5]
  mov rsi, rax
  mov rdi, [rbp-112]
  call rt_str_concat
  mov qword ptr [rbp-112], rax
  jmp .L23
  .L22:
  cmp rbx, 1
  jne .L24
  .L22x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov qword ptr [rbp-120], rax
  lea rax, [rip + .Llit_0]
  mov qword ptr [rbp-128], rax
  mov rsi, [rbp-120]
  mov rdi, rax
  call rt_str_concat
  mov qword ptr [rbp-128], rax
  lea rax, [rip + .Llit_6]
  mov rsi, rax
  mov rdi, [rbp-128]
  call rt_str_concat
  mov qword ptr [rbp-128], rax
  jmp .L25
  .L24:
  test rbx, rbx
  jne .L26
  .L24x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov qword ptr [rbp-136], rax
  lea rax, [rip + .Llit_0]
  mov qword ptr [rbp-144], rax
  mov rsi, [rbp-136]
  mov rdi, rax
  call rt_str_concat
  mov qword ptr [rbp-144], rax
  lea rax, [rip + .Llit_7]
  mov rsi, rax
  mov rdi, [rbp-144]
  call rt_str_concat
  mov qword ptr [rbp-144], rax
  jmp .L27
  .L26:
  call rt_trap_impossible
  .L27:
  .L25:
  .L23:
  .L21:
  .L19:
  .L17:
  .L15:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Base_x46_Effect_x46_Fs_x46_isDotEntry
vuna_Base_x46_Effect_x46_Fs_x46_isDotEntry:
  mov rax, 1841
  mov [rip + rt_alloc_owner], rax
  push rbp
  mov rbp, rsp
  sub rsp, 48
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L28:
  mov rax, [rbp-16]
  mov qword ptr [rbp-24], rax
  lea rax, [rip + .Llit_8]
  mov qword ptr [rbp-32], rax
  mov rdi, [rbp-24]
  mov rsi, rax
  call rt_str_eq
  test rax, rax
  je .L29
  mov rax, 1
  jmp .L30
  .L29:
  mov rax, [rbp-16]
  mov qword ptr [rbp-40], rax
  lea rax, [rip + .Llit_9]
  mov qword ptr [rbp-48], rax
  mov rdi, [rbp-40]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp rt_str_eq
  .L30:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Base_x46_Effect_x46_Fs_x46_sortEntries_lam32
vuna_Base_x46_Effect_x46_Fs_x46_sortEntries_lam32:
  push rbp
  mov rbp, rsp
  sub rsp, 48
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rsi
  mov qword ptr [rbp-24], rdx
  mov rax, [rip + rt_caf_Ord_a2c7c5ae522c2e5b_Core_x36_46_x36_String]
  mov qword ptr [rbp-32], rax
  mov rax, rsi
  mov qword ptr [rbp-40], rax
  mov rax, rdx
  mov qword ptr [rbp-48], rax
  mov rdi, [rbp-32]
  mov rsi, [rbp-40]
  mov rdx, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Core_x46__x60__x61_
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Base_x46_Effect_x46_Fs_x46_sortEntries_lam33
vuna_Base_x46_Effect_x46_Fs_x46_sortEntries_lam33:
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-16], rsi
  mov rdi, rsi
  call vuna_Base_x46_Effect_x46_Fs_x46_isDotEntry
  mov qword ptr [rbp-24], rax
  mov rdi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Core_x46_not
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Base_x46_Effect_x46_Fs_x46_sortEntries
vuna_Base_x46_Effect_x46_Fs_x46_sortEntries:
  mov rax, 1842
  mov [rip + rt_alloc_owner], rax
  push rbp
  mov rbp, rsp
  sub rsp, 48
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .p2align 4
  .L31:
  lea rax, [rip + vuna_static_vuna_Base_x46_Effect_x46_Fs_x46_sortEntries_lam32_2]
  mov qword ptr [rbp-24], rax
  lea rax, [rip + vuna_static_vuna_Base_x46_Effect_x46_Fs_x46_sortEntries_lam33_1]
  mov qword ptr [rbp-32], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-40], rax
  mov rdi, [rbp-32]
  mov rsi, rax
  call vuna_Base_x46_Data_x46_List_x46_filter
  mov qword ptr [rbp-48], rax
  mov rdi, [rbp-24]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Base_x46_Data_x46_Sort_x46_sortBy
.globl vuna_Base_x46_Effect_x46_Fs_x46_fsReadFile_lam35
vuna_Base_x46_Effect_x46_Fs_x46_fsReadFile_lam35:
  push rbp
  mov rbp, rsp
  sub rsp, 128
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-128], 0
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-32], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov rax, [rdi+24]
  mov qword ptr [rbp-24], rax
  mov rax, rsi
  mov qword ptr [rbp-40], rdx
  lea rax, [rip + vuna_static_vuna_gv_Core_x46_sendCoreId_5]
  mov rdi, [rbp-16]
  call rt_effect_id
  mov qword ptr [rbp-56], rax
  lea rax, [rip + .Llit_10]
  mov qword ptr [rbp-64], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-72], rax
  mov rax, 371381598
  mov qword ptr [rbp-80], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-88], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-96], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-104], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-96]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-112], rax
  mov rdi, [rbp-64]
  mov rsi, [rbp-72]
  mov rdx, [rbp-80]
  mov rcx, [rbp-88]
  mov r8, rax
  call vuna_Core_x46_sendCoreId
  mov qword ptr [rbp-120], rax
  mov rdi, rax
  mov rsi, [rbp-40]
  mov rsp, rbp
  pop rbp
  jmp rt_m_run_eff
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Base_x46_Effect_x46_Fs_x46_fsReadFile
vuna_Base_x46_Effect_x46_Fs_x46_fsReadFile:
  mov rax, 1843
  mov [rip + rt_alloc_owner], rax
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L34:
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-32], rax
  lea rax, [rip + vuna_Base_x46_Effect_x46_Fs_x46_fsReadFile_lam35]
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
.globl vuna_Base_x46_Effect_x46_Fs_x46_fsReadFileRange_lam37
vuna_Base_x46_Effect_x46_Fs_x46_fsReadFileRange_lam37:
  push rbp
  mov rbp, rsp
  sub rsp, 160
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-160], 0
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
  lea rax, [rip + vuna_static_vuna_gv_Core_x46_sendCoreId_5]
  mov rdi, [rbp-16]
  call rt_effect_id
  mov qword ptr [rbp-72], rax
  lea rax, [rip + .Llit_10]
  mov qword ptr [rbp-80], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-88], rax
  mov rax, 371381598
  mov qword ptr [rbp-96], rax
  mov rax, [rbp-72]
  mov qword ptr [rbp-104], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-112], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-120], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-128], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-136], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-112]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-120]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-128]
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  mov qword ptr [rbp-144], rax
  mov rdi, [rbp-80]
  mov rsi, [rbp-88]
  mov rdx, [rbp-96]
  mov rcx, [rbp-104]
  mov r8, rax
  call vuna_Core_x46_sendCoreId
  mov qword ptr [rbp-152], rax
  mov rdi, rax
  mov rsi, [rbp-56]
  mov rsp, rbp
  pop rbp
  jmp rt_m_run_eff
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Base_x46_Effect_x46_Fs_x46_fsReadFileRange
vuna_Base_x46_Effect_x46_Fs_x46_fsReadFileRange:
  mov rax, 1844
  mov [rip + rt_alloc_owner], rax
  push rbp
  mov rbp, rsp
  sub rsp, 48
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  mov qword ptr [rbp-40], rcx
  .L36:
  mov rdi, 48
  call rt_alloc_fast
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-48], rax
  lea rax, [rip + vuna_Base_x46_Effect_x46_Fs_x46_fsReadFileRange_lam37]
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
.globl vuna_Base_x46_Effect_x46_Fs_x46_fsWriteFile_lam39
vuna_Base_x46_Effect_x46_Fs_x46_fsWriteFile_lam39:
  push rbp
  mov rbp, rsp
  sub rsp, 144
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-144], 0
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
  lea rax, [rip + vuna_static_vuna_gv_Core_x46_sendCoreId_5]
  mov rdi, [rbp-16]
  call rt_effect_id
  mov qword ptr [rbp-64], rax
  lea rax, [rip + .Llit_10]
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-80], rax
  mov rax, 371381598
  mov qword ptr [rbp-88], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-96], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-104], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-112], rax
  call rt_alloc32
  mov qword ptr [rbp-120], rax
  mov rdx, rax
  mov qword ptr [rdx], 2
  mov rax, [rbp-104]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-112]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-128], rax
  mov rdi, [rbp-72]
  mov rsi, [rbp-80]
  mov rdx, [rbp-88]
  mov rcx, [rbp-96]
  mov r8, rax
  call vuna_Core_x46_sendCoreId
  mov qword ptr [rbp-136], rax
  mov rdi, rax
  mov rsi, [rbp-48]
  mov rsp, rbp
  pop rbp
  jmp rt_m_run_eff
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Base_x46_Effect_x46_Fs_x46_fsWriteFile
vuna_Base_x46_Effect_x46_Fs_x46_fsWriteFile:
  mov rax, 1845
  mov [rip + rt_alloc_owner], rax
  push rbp
  mov rbp, rsp
  sub rsp, 48
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  .L38:
  mov rdi, 40
  call rt_alloc_fast
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-40], rax
  lea rax, [rip + vuna_Base_x46_Effect_x46_Fs_x46_fsWriteFile_lam39]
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
.globl vuna_Base_x46_Effect_x46_Fs_x46_fsWriteFileAtomic_lam41
vuna_Base_x46_Effect_x46_Fs_x46_fsWriteFileAtomic_lam41:
  push rbp
  mov rbp, rsp
  sub rsp, 144
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-144], 0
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
  lea rax, [rip + vuna_static_vuna_gv_Core_x46_sendCoreId_5]
  mov rdi, [rbp-16]
  call rt_effect_id
  mov qword ptr [rbp-64], rax
  lea rax, [rip + .Llit_10]
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-80], rax
  mov rax, 371381598
  mov qword ptr [rbp-88], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-96], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-104], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-112], rax
  call rt_alloc32
  mov qword ptr [rbp-120], rax
  mov rdx, rax
  mov qword ptr [rdx], 3
  mov rax, [rbp-104]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-112]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-128], rax
  mov rdi, [rbp-72]
  mov rsi, [rbp-80]
  mov rdx, [rbp-88]
  mov rcx, [rbp-96]
  mov r8, rax
  call vuna_Core_x46_sendCoreId
  mov qword ptr [rbp-136], rax
  mov rdi, rax
  mov rsi, [rbp-48]
  mov rsp, rbp
  pop rbp
  jmp rt_m_run_eff
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Base_x46_Effect_x46_Fs_x46_fsWriteFileAtomic
vuna_Base_x46_Effect_x46_Fs_x46_fsWriteFileAtomic:
  mov rax, 1846
  mov [rip + rt_alloc_owner], rax
  push rbp
  mov rbp, rsp
  sub rsp, 48
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  .L40:
  mov rdi, 40
  call rt_alloc_fast
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-40], rax
  lea rax, [rip + vuna_Base_x46_Effect_x46_Fs_x46_fsWriteFileAtomic_lam41]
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
.globl vuna_Base_x46_Effect_x46_Fs_x46_fsReadDir_lam43
vuna_Base_x46_Effect_x46_Fs_x46_fsReadDir_lam43:
  push rbp
  mov rbp, rsp
  sub rsp, 128
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-128], 0
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-32], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov rax, [rdi+24]
  mov qword ptr [rbp-24], rax
  mov rax, rsi
  mov qword ptr [rbp-40], rdx
  lea rax, [rip + vuna_static_vuna_gv_Core_x46_sendCoreId_5]
  mov rdi, [rbp-16]
  call rt_effect_id
  mov qword ptr [rbp-56], rax
  lea rax, [rip + .Llit_10]
  mov qword ptr [rbp-64], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-72], rax
  mov rax, 371381598
  mov qword ptr [rbp-80], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-88], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-96], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-104], rax
  mov rdx, rax
  mov qword ptr [rdx], 4
  mov rax, [rbp-96]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-112], rax
  mov rdi, [rbp-64]
  mov rsi, [rbp-72]
  mov rdx, [rbp-80]
  mov rcx, [rbp-88]
  mov r8, rax
  call vuna_Core_x46_sendCoreId
  mov qword ptr [rbp-120], rax
  mov rdi, rax
  mov rsi, [rbp-40]
  mov rsp, rbp
  pop rbp
  jmp rt_m_run_eff
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Base_x46_Effect_x46_Fs_x46_fsReadDir
vuna_Base_x46_Effect_x46_Fs_x46_fsReadDir:
  mov rax, 1847
  mov [rip + rt_alloc_owner], rax
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L42:
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-32], rax
  lea rax, [rip + vuna_Base_x46_Effect_x46_Fs_x46_fsReadDir_lam43]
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
.globl vuna_Base_x46_Effect_x46_Fs_x46_fsIsDirectory_lam45
vuna_Base_x46_Effect_x46_Fs_x46_fsIsDirectory_lam45:
  push rbp
  mov rbp, rsp
  sub rsp, 128
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-128], 0
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-32], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov rax, [rdi+24]
  mov qword ptr [rbp-24], rax
  mov rax, rsi
  mov qword ptr [rbp-40], rdx
  lea rax, [rip + vuna_static_vuna_gv_Core_x46_sendCoreId_5]
  mov rdi, [rbp-16]
  call rt_effect_id
  mov qword ptr [rbp-56], rax
  lea rax, [rip + .Llit_10]
  mov qword ptr [rbp-64], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-72], rax
  mov rax, 371381598
  mov qword ptr [rbp-80], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-88], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-96], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-104], rax
  mov rdx, rax
  mov qword ptr [rdx], 5
  mov rax, [rbp-96]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-112], rax
  mov rdi, [rbp-64]
  mov rsi, [rbp-72]
  mov rdx, [rbp-80]
  mov rcx, [rbp-88]
  mov r8, rax
  call vuna_Core_x46_sendCoreId
  mov qword ptr [rbp-120], rax
  mov rdi, rax
  mov rsi, [rbp-40]
  mov rsp, rbp
  pop rbp
  jmp rt_m_run_eff
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Base_x46_Effect_x46_Fs_x46_fsIsDirectory
vuna_Base_x46_Effect_x46_Fs_x46_fsIsDirectory:
  mov rax, 1848
  mov [rip + rt_alloc_owner], rax
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L44:
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-32], rax
  lea rax, [rip + vuna_Base_x46_Effect_x46_Fs_x46_fsIsDirectory_lam45]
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
.globl vuna_Base_x46_Effect_x46_Fs_x46_fsMakeDir_lam47
vuna_Base_x46_Effect_x46_Fs_x46_fsMakeDir_lam47:
  push rbp
  mov rbp, rsp
  sub rsp, 128
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-128], 0
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-32], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov rax, [rdi+24]
  mov qword ptr [rbp-24], rax
  mov rax, rsi
  mov qword ptr [rbp-40], rdx
  lea rax, [rip + vuna_static_vuna_gv_Core_x46_sendCoreId_5]
  mov rdi, [rbp-16]
  call rt_effect_id
  mov qword ptr [rbp-56], rax
  lea rax, [rip + .Llit_10]
  mov qword ptr [rbp-64], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-72], rax
  mov rax, 371381598
  mov qword ptr [rbp-80], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-88], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-96], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-104], rax
  mov rdx, rax
  mov qword ptr [rdx], 6
  mov rax, [rbp-96]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-112], rax
  mov rdi, [rbp-64]
  mov rsi, [rbp-72]
  mov rdx, [rbp-80]
  mov rcx, [rbp-88]
  mov r8, rax
  call vuna_Core_x46_sendCoreId
  mov qword ptr [rbp-120], rax
  mov rdi, rax
  mov rsi, [rbp-40]
  mov rsp, rbp
  pop rbp
  jmp rt_m_run_eff
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Base_x46_Effect_x46_Fs_x46_fsMakeDir
vuna_Base_x46_Effect_x46_Fs_x46_fsMakeDir:
  mov rax, 1849
  mov [rip + rt_alloc_owner], rax
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L46:
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-32], rax
  lea rax, [rip + vuna_Base_x46_Effect_x46_Fs_x46_fsMakeDir_lam47]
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
.globl vuna_Base_x46_Effect_x46_Fs_x46_fsRemoveFile_lam49
vuna_Base_x46_Effect_x46_Fs_x46_fsRemoveFile_lam49:
  push rbp
  mov rbp, rsp
  sub rsp, 128
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-128], 0
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-32], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov rax, [rdi+24]
  mov qword ptr [rbp-24], rax
  mov rax, rsi
  mov qword ptr [rbp-40], rdx
  lea rax, [rip + vuna_static_vuna_gv_Core_x46_sendCoreId_5]
  mov rdi, [rbp-16]
  call rt_effect_id
  mov qword ptr [rbp-56], rax
  lea rax, [rip + .Llit_10]
  mov qword ptr [rbp-64], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-72], rax
  mov rax, 371381598
  mov qword ptr [rbp-80], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-88], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-96], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-104], rax
  mov rdx, rax
  mov qword ptr [rdx], 7
  mov rax, [rbp-96]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-112], rax
  mov rdi, [rbp-64]
  mov rsi, [rbp-72]
  mov rdx, [rbp-80]
  mov rcx, [rbp-88]
  mov r8, rax
  call vuna_Core_x46_sendCoreId
  mov qword ptr [rbp-120], rax
  mov rdi, rax
  mov rsi, [rbp-40]
  mov rsp, rbp
  pop rbp
  jmp rt_m_run_eff
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Base_x46_Effect_x46_Fs_x46_fsRemoveFile
vuna_Base_x46_Effect_x46_Fs_x46_fsRemoveFile:
  mov rax, 1850
  mov [rip + rt_alloc_owner], rax
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L48:
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-32], rax
  lea rax, [rip + vuna_Base_x46_Effect_x46_Fs_x46_fsRemoveFile_lam49]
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
.globl vuna_Base_x46_Effect_x46_Fs_x46_fsFileExists_lam51
vuna_Base_x46_Effect_x46_Fs_x46_fsFileExists_lam51:
  push rbp
  mov rbp, rsp
  sub rsp, 128
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-128], 0
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-32], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov rax, [rdi+24]
  mov qword ptr [rbp-24], rax
  mov rax, rsi
  mov qword ptr [rbp-40], rdx
  lea rax, [rip + vuna_static_vuna_gv_Core_x46_sendCoreId_5]
  mov rdi, [rbp-16]
  call rt_effect_id
  mov qword ptr [rbp-56], rax
  lea rax, [rip + .Llit_10]
  mov qword ptr [rbp-64], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-72], rax
  mov rax, 371381598
  mov qword ptr [rbp-80], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-88], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-96], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-104], rax
  mov rdx, rax
  mov qword ptr [rdx], 8
  mov rax, [rbp-96]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-112], rax
  mov rdi, [rbp-64]
  mov rsi, [rbp-72]
  mov rdx, [rbp-80]
  mov rcx, [rbp-88]
  mov r8, rax
  call vuna_Core_x46_sendCoreId
  mov qword ptr [rbp-120], rax
  mov rdi, rax
  mov rsi, [rbp-40]
  mov rsp, rbp
  pop rbp
  jmp rt_m_run_eff
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Base_x46_Effect_x46_Fs_x46_fsFileExists
vuna_Base_x46_Effect_x46_Fs_x46_fsFileExists:
  mov rax, 1851
  mov [rip + rt_alloc_owner], rax
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L50:
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-32], rax
  lea rax, [rip + vuna_Base_x46_Effect_x46_Fs_x46_fsFileExists_lam51]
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
.globl vuna_Base_x46_Effect_x46_Fs_x46_fsFileMtime_lam53
vuna_Base_x46_Effect_x46_Fs_x46_fsFileMtime_lam53:
  push rbp
  mov rbp, rsp
  sub rsp, 128
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-128], 0
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-32], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov rax, [rdi+24]
  mov qword ptr [rbp-24], rax
  mov rax, rsi
  mov qword ptr [rbp-40], rdx
  lea rax, [rip + vuna_static_vuna_gv_Core_x46_sendCoreId_5]
  mov rdi, [rbp-16]
  call rt_effect_id
  mov qword ptr [rbp-56], rax
  lea rax, [rip + .Llit_10]
  mov qword ptr [rbp-64], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-72], rax
  mov rax, 371381598
  mov qword ptr [rbp-80], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-88], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-96], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-104], rax
  mov rdx, rax
  mov qword ptr [rdx], 9
  mov rax, [rbp-96]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-112], rax
  mov rdi, [rbp-64]
  mov rsi, [rbp-72]
  mov rdx, [rbp-80]
  mov rcx, [rbp-88]
  mov r8, rax
  call vuna_Core_x46_sendCoreId
  mov qword ptr [rbp-120], rax
  mov rdi, rax
  mov rsi, [rbp-40]
  mov rsp, rbp
  pop rbp
  jmp rt_m_run_eff
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Base_x46_Effect_x46_Fs_x46_fsFileMtime
vuna_Base_x46_Effect_x46_Fs_x46_fsFileMtime:
  mov rax, 1852
  mov [rip + rt_alloc_owner], rax
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L52:
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-32], rax
  lea rax, [rip + vuna_Base_x46_Effect_x46_Fs_x46_fsFileMtime_lam53]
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
.globl vuna_Base_x46_Effect_x46_Fs_x46_fsFileSize_lam55
vuna_Base_x46_Effect_x46_Fs_x46_fsFileSize_lam55:
  push rbp
  mov rbp, rsp
  sub rsp, 128
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-128], 0
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-32], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov rax, [rdi+24]
  mov qword ptr [rbp-24], rax
  mov rax, rsi
  mov qword ptr [rbp-40], rdx
  lea rax, [rip + vuna_static_vuna_gv_Core_x46_sendCoreId_5]
  mov rdi, [rbp-16]
  call rt_effect_id
  mov qword ptr [rbp-56], rax
  lea rax, [rip + .Llit_10]
  mov qword ptr [rbp-64], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-72], rax
  mov rax, 371381598
  mov qword ptr [rbp-80], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-88], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-96], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-104], rax
  mov rdx, rax
  mov qword ptr [rdx], 10
  mov rax, [rbp-96]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-112], rax
  mov rdi, [rbp-64]
  mov rsi, [rbp-72]
  mov rdx, [rbp-80]
  mov rcx, [rbp-88]
  mov r8, rax
  call vuna_Core_x46_sendCoreId
  mov qword ptr [rbp-120], rax
  mov rdi, rax
  mov rsi, [rbp-40]
  mov rsp, rbp
  pop rbp
  jmp rt_m_run_eff
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Base_x46_Effect_x46_Fs_x46_fsFileSize
vuna_Base_x46_Effect_x46_Fs_x46_fsFileSize:
  mov rax, 1853
  mov [rip + rt_alloc_owner], rax
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L54:
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-32], rax
  lea rax, [rip + vuna_Base_x46_Effect_x46_Fs_x46_fsFileSize_lam55]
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
.globl vuna_Base_x46_Effect_x46_Fs_x46_fsRemoveTree_lam57
vuna_Base_x46_Effect_x46_Fs_x46_fsRemoveTree_lam57:
  push rbp
  mov rbp, rsp
  sub rsp, 128
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-128], 0
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-32], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov rax, [rdi+24]
  mov qword ptr [rbp-24], rax
  mov rax, rsi
  mov qword ptr [rbp-40], rdx
  lea rax, [rip + vuna_static_vuna_gv_Core_x46_sendCoreId_5]
  mov rdi, [rbp-16]
  call rt_effect_id
  mov qword ptr [rbp-56], rax
  lea rax, [rip + .Llit_10]
  mov qword ptr [rbp-64], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-72], rax
  mov rax, 371381598
  mov qword ptr [rbp-80], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-88], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-96], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-104], rax
  mov rdx, rax
  mov qword ptr [rdx], 11
  mov rax, [rbp-96]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-112], rax
  mov rdi, [rbp-64]
  mov rsi, [rbp-72]
  mov rdx, [rbp-80]
  mov rcx, [rbp-88]
  mov r8, rax
  call vuna_Core_x46_sendCoreId
  mov qword ptr [rbp-120], rax
  mov rdi, rax
  mov rsi, [rbp-40]
  mov rsp, rbp
  pop rbp
  jmp rt_m_run_eff
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Base_x46_Effect_x46_Fs_x46_fsRemoveTree
vuna_Base_x46_Effect_x46_Fs_x46_fsRemoveTree:
  mov rax, 1854
  mov [rip + rt_alloc_owner], rax
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L56:
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-32], rax
  lea rax, [rip + vuna_Base_x46_Effect_x46_Fs_x46_fsRemoveTree_lam57]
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
.globl vuna_Base_x46_Effect_x46_Fs_x46_fsHostStatus_lam59
vuna_Base_x46_Effect_x46_Fs_x46_fsHostStatus_lam59:
  push rbp
  mov rbp, rsp
  sub rsp, 48
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-16], 0
  mov rax, rsi
  mov qword ptr [rbp-32], rdx
  call rt_host_status_get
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
.globl vuna_Base_x46_Effect_x46_Fs_x46_fsHostStatus_lam58
vuna_Base_x46_Effect_x46_Fs_x46_fsHostStatus_lam58:
  push rbp
  mov rbp, rsp
  sub rsp, 48
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-16], 0
  mov rax, rsi
  mov qword ptr [rbp-24], rdx
  lea rax, [rip + vuna_static_vuna_gv_Base_x46_Effect_x46_Host_x46_hostSync_1]
  lea rax, [rip + vuna_static_vuna_Base_x46_Effect_x46_Fs_x46_fsHostStatus_lam59_2]
  mov qword ptr [rbp-40], rax
  mov rdi, rax
  call vuna_Base_x46_Effect_x46_Host_x46_hostSync
  mov qword ptr [rbp-48], rax
  mov rdi, rax
  mov rsi, [rbp-24]
  mov rsp, rbp
  pop rbp
  jmp rt_m_run_eff
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Base_x46_Effect_x46_Fs_x46_fsHostStatus
vuna_Base_x46_Effect_x46_Fs_x46_fsHostStatus:
  mov rax, 1855
  mov [rip + rt_alloc_owner], rax
  lea rax, [rip + vuna_static_vuna_Base_x46_Effect_x46_Fs_x46_fsHostStatus_lam58_2]
  ret
.globl vuna_Base_x46_Effect_x46_Fs_x46_fsFailAt_lam61
vuna_Base_x46_Effect_x46_Fs_x46_fsFailAt_lam61:
  push rbp
  mov rbp, rsp
  sub rsp, 112
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-112], 0
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-24], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov rax, rsi
  mov qword ptr [rbp-32], rdx
  lea rax, [rip + vuna_static_vuna_gv_Core_x46_sendCoreId_5]
  lea rax, [rip + .Llit_11]
  mov qword ptr [rbp-48], rax
  lea rax, [rip + .Llit_11]
  mov qword ptr [rbp-56], rax
  mov rax, 1044473165
  mov qword ptr [rbp-64], rax
  mov rax, 1044473165
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-80], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-88], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-80]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-96], rax
  mov rdi, [rbp-48]
  mov rsi, [rbp-56]
  mov rdx, [rbp-64]
  mov rcx, [rbp-72]
  mov r8, rax
  call vuna_Core_x46_sendCoreId
  mov qword ptr [rbp-104], rax
  mov rdi, rax
  mov rsi, [rbp-32]
  mov rsp, rbp
  pop rbp
  jmp rt_m_run_eff
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Base_x46_Effect_x46_Fs_x46_fsFailAt
vuna_Base_x46_Effect_x46_Fs_x46_fsFailAt:
  mov rax, 1856
  mov [rip + rt_alloc_owner], rax
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .p2align 4
  .L60:
  call rt_alloc32
  mov qword ptr [rbp-24], rax
  lea rax, [rip + vuna_Base_x46_Effect_x46_Fs_x46_fsFailAt_lam61]
  mov rdx, [rbp-24]
  mov qword ptr [rdx], rax
  mov qword ptr [rdx+8], 2
  mov rax, [rbp-16]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Base_x46_Effect_x46_Fs_x46_fsOpHIOHost_lam67
vuna_Base_x46_Effect_x46_Fs_x46_fsOpHIOHost_lam67:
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
  jne .L68
  mov rsi, [rbp-56]
  mov rdi, [rbp-48]
  mov r11, [rdi]
  call r11
  jmp .L69
  .L68:
  sub rsp, 8
  mov rax, [rbp-56]
  push rax
  mov rdx, rsp
  mov rsi, 1
  mov rdi, [rbp-48]
  call rt_apply
  add rsp, 16
  .L69:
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
  mov rsp, rbp
  pop rbp
  jmp r11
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
.globl vuna_Base_x46_Effect_x46_Fs_x46_fsOpHIOHost_lam66
vuna_Base_x46_Effect_x46_Fs_x46_fsOpHIOHost_lam66:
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
  lea rax, [rip + vuna_Base_x46_Effect_x46_Fs_x46_fsOpHIOHost_lam67]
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
  mov rsp, rbp
  pop rbp
  jmp r11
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
.globl vuna_Base_x46_Effect_x46_Fs_x46_fsOpHIOHost_lam65
vuna_Base_x46_Effect_x46_Fs_x46_fsOpHIOHost_lam65:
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
  lea rax, [rip + vuna_Base_x46_Effect_x46_Fs_x46_fsOpHIOHost_lam66]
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
.globl vuna_Base_x46_Effect_x46_Fs_x46_fsOpHIOHost_lam75
vuna_Base_x46_Effect_x46_Fs_x46_fsOpHIOHost_lam75:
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
  mov rdi, [rbp-16]
  call rt_try_read_file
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
.globl vuna_Base_x46_Effect_x46_Fs_x46_fsOpHIOHost_lam74
vuna_Base_x46_Effect_x46_Fs_x46_fsOpHIOHost_lam74:
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-16], rsi
  call rt_alloc32
  mov qword ptr [rbp-24], rax
  lea rax, [rip + vuna_Base_x46_Effect_x46_Fs_x46_fsOpHIOHost_lam75]
  mov rdx, [rbp-24]
  mov qword ptr [rdx], rax
  mov qword ptr [rdx+8], 2
  mov rax, [rbp-16]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Base_x46_Effect_x46_Fs_x46_fsOpHIOHost_lam80
vuna_Base_x46_Effect_x46_Fs_x46_fsOpHIOHost_lam80:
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
  jne .L81
  mov rsi, [rbp-56]
  mov rdi, [rbp-48]
  mov r11, [rdi]
  call r11
  jmp .L82
  .L81:
  sub rsp, 8
  mov rax, [rbp-56]
  push rax
  mov rdx, rsp
  mov rsi, 1
  mov rdi, [rbp-48]
  call rt_apply
  add rsp, 16
  .L82:
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-80], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-88], rax
  mov rax, [rbp-72]
  mov rax, [rax+8]
  cmp rax, 2
  jne .L83
  mov rsi, [rbp-80]
  mov rdx, [rbp-88]
  mov rdi, [rbp-72]
  mov r11, [rdi]
  call r11
  jmp .L84
  .L83:
  mov rax, [rbp-88]
  push rax
  mov rax, [rbp-80]
  push rax
  mov rdx, rsp
  mov rsi, 2
  mov rdi, [rbp-72]
  call rt_apply
  add rsp, 16
  .L84:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Base_x46_Effect_x46_Fs_x46_fsOpHIOHost_lam79
vuna_Base_x46_Effect_x46_Fs_x46_fsOpHIOHost_lam79:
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
  lea rax, [rip + vuna_Base_x46_Effect_x46_Fs_x46_fsOpHIOHost_lam80]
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
  jne .L85
  mov rsi, [rbp-56]
  mov rdx, [rbp-72]
  mov rdi, [rbp-48]
  mov r11, [rdi]
  call r11
  jmp .L86
  .L85:
  mov rax, [rbp-72]
  push rax
  mov rax, [rbp-56]
  push rax
  mov rdx, rsp
  mov rsi, 2
  mov rdi, [rbp-48]
  call rt_apply
  add rsp, 16
  .L86:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Base_x46_Effect_x46_Fs_x46_fsOpHIOHost_lam78
vuna_Base_x46_Effect_x46_Fs_x46_fsOpHIOHost_lam78:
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
  lea rax, [rip + vuna_Base_x46_Effect_x46_Fs_x46_fsOpHIOHost_lam79]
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
.globl vuna_Base_x46_Effect_x46_Fs_x46_fsOpHIOHost_lam91
vuna_Base_x46_Effect_x46_Fs_x46_fsOpHIOHost_lam91:
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-32], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov qword ptr [rbp-24], rsi
  mov rdi, rsi
  mov rsi, rax
  call rt_m_run_eff
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Base_x46_Effect_x46_Fs_x46_fsOpHIOHost_lam88
vuna_Base_x46_Effect_x46_Fs_x46_fsOpHIOHost_lam88:
  push rbp
  mov rbp, rsp
  sub rsp, 176
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-176], 0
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
  mov rax, rdx
  mov qword ptr [rbp-56], rax
  xor rax, rax
  mov r11, [rbp-40]
  test r11, r11
  setne al
  test rax, rax
  je .L89
  lea rax, [rip + vuna_static_vuna_gv_Base_x46_Effect_x46_Fs_x46_fsFailAt_1]
  lea rax, [rip + vuna_static_vuna_gv_Base_x46_Effect_x46_Fs_x46_fsErrorOfCode_2]
  lea rax, [rip + .Llit_12]
  mov qword ptr [rbp-88], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-96], rax
  mov rdi, [rbp-88]
  mov rsi, rax
  call rt_str_concat
  mov qword ptr [rbp-104], rax
  mov rdi, rax
  mov rsi, [rbp-40]
  call vuna_Base_x46_Effect_x46_Fs_x46_fsErrorOfCode
  mov qword ptr [rbp-112], rax
  mov rdi, rax
  call vuna_Base_x46_Effect_x46_Fs_x46_fsFailAt
  mov qword ptr [rbp-120], rax
  mov rdi, rax
  mov rsi, [rbp-56]
  call rt_m_run_eff
  jmp .L90
  .L89:
  mov rax, [rbp-16]
  mov qword ptr [rbp-128], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-136], rax
  call rt_alloc32
  mov qword ptr [rbp-144], rax
  lea rax, [rip + vuna_Base_x46_Effect_x46_Fs_x46_fsOpHIOHost_lam91]
  mov rdx, [rbp-144]
  mov qword ptr [rdx], rax
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-56]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-152], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-160], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-152]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-168], rax
  mov rax, [rbp-128]
  mov rax, [rax+8]
  cmp rax, 2
  jne .L92
  mov rsi, [rbp-136]
  mov rdx, [rbp-168]
  mov rdi, [rbp-128]
  mov r11, [rdi]
  call r11
  jmp .L93
  .L92:
  mov rax, [rbp-168]
  push rax
  mov rax, [rbp-136]
  push rax
  mov rdx, rsp
  mov rsi, 2
  mov rdi, [rbp-128]
  call rt_apply
  add rsp, 16
  .L93:
  .L90:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Base_x46_Effect_x46_Fs_x46_fsOpHIOHost_lam87
vuna_Base_x46_Effect_x46_Fs_x46_fsOpHIOHost_lam87:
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
  lea rax, [rip + vuna_Base_x46_Effect_x46_Fs_x46_fsOpHIOHost_lam88]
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
.globl vuna_Base_x46_Effect_x46_Fs_x46_fsOpHIOHost_lam77
vuna_Base_x46_Effect_x46_Fs_x46_fsOpHIOHost_lam77:
  push rbp
  mov rbp, rsp
  sub rsp, 128
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-32], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov rax, [rdi+24]
  mov qword ptr [rbp-24], rax
  mov rax, [rdi+32]
  mov rax, [rdi+40]
  mov rax, [rdi+48]
  mov qword ptr [rbp-48], rax
  mov rax, rsi
  mov qword ptr [rbp-64], rdx
  lea rax, [rip + vuna_static_vuna_Base_x46_Effect_x46_Fs_x46_fsOpHIOHost_lam78_2]
  mov qword ptr [rbp-72], rax
  mov rax, [rip + rt_caf_Base_x46_Effect_x46_Fs_x46_fsHostStatus]
  mov qword ptr [rbp-80], rax
  mov rdi, 40
  call rt_alloc_fast
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-88], rax
  lea rax, [rip + vuna_Base_x46_Effect_x46_Fs_x46_fsOpHIOHost_lam87]
  mov rdx, [rbp-88]
  mov qword ptr [rdx], rax
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-16]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-24]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-48]
  mov qword ptr [rdx+32], rax
  mov rax, rdx
  mov qword ptr [rbp-96], rax
  mov rax, [rbp-72]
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
  mov rdi, rax
  mov rsi, [rbp-64]
  call rt_m_run_eff
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Base_x46_Effect_x46_Fs_x46_fsOpHIOHost_lam76
vuna_Base_x46_Effect_x46_Fs_x46_fsOpHIOHost_lam76:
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
  lea rax, [rip + vuna_Base_x46_Effect_x46_Fs_x46_fsOpHIOHost_lam77]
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
.globl vuna_Base_x46_Effect_x46_Fs_x46_fsOpHIOHost_lam98
vuna_Base_x46_Effect_x46_Fs_x46_fsOpHIOHost_lam98:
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
  jne .L99
  mov rsi, [rbp-56]
  mov rdi, [rbp-48]
  mov r11, [rdi]
  call r11
  jmp .L100
  .L99:
  sub rsp, 8
  mov rax, [rbp-56]
  push rax
  mov rdx, rsp
  mov rsi, 1
  mov rdi, [rbp-48]
  call rt_apply
  add rsp, 16
  .L100:
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-80], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-88], rax
  mov rax, [rbp-72]
  mov rax, [rax+8]
  cmp rax, 2
  jne .L101
  mov rsi, [rbp-80]
  mov rdx, [rbp-88]
  mov rdi, [rbp-72]
  mov r11, [rdi]
  mov rsp, rbp
  pop rbp
  jmp r11
  .L101:
  mov rax, [rbp-88]
  push rax
  mov rax, [rbp-80]
  push rax
  mov rdx, rsp
  mov rsi, 2
  mov rdi, [rbp-72]
  call rt_apply
  add rsp, 16
  .L102:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Base_x46_Effect_x46_Fs_x46_fsOpHIOHost_lam97
vuna_Base_x46_Effect_x46_Fs_x46_fsOpHIOHost_lam97:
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
  lea rax, [rip + vuna_Base_x46_Effect_x46_Fs_x46_fsOpHIOHost_lam98]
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
  jne .L103
  mov rsi, [rbp-56]
  mov rdx, [rbp-72]
  mov rdi, [rbp-48]
  mov r11, [rdi]
  mov rsp, rbp
  pop rbp
  jmp r11
  .L103:
  mov rax, [rbp-72]
  push rax
  mov rax, [rbp-56]
  push rax
  mov rdx, rsp
  mov rsi, 2
  mov rdi, [rbp-48]
  call rt_apply
  add rsp, 16
  .L104:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Base_x46_Effect_x46_Fs_x46_fsOpHIOHost_lam96
vuna_Base_x46_Effect_x46_Fs_x46_fsOpHIOHost_lam96:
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
  lea rax, [rip + vuna_Base_x46_Effect_x46_Fs_x46_fsOpHIOHost_lam97]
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
.globl vuna_Base_x46_Effect_x46_Fs_x46_fsOpHIOHost_lam106
vuna_Base_x46_Effect_x46_Fs_x46_fsOpHIOHost_lam106:
  push rbp
  mov rbp, rsp
  sub rsp, 80
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-80], 0
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-40], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov rax, [rdi+24]
  mov qword ptr [rbp-24], rax
  mov rax, [rdi+32]
  mov qword ptr [rbp-32], rax
  mov rax, rsi
  mov qword ptr [rbp-56], rdx
  mov rdi, [rbp-16]
  mov rsi, [rbp-24]
  mov rdx, [rbp-32]
  call rt_try_read_file_range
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
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Base_x46_Effect_x46_Fs_x46_fsOpHIOHost_lam105
vuna_Base_x46_Effect_x46_Fs_x46_fsOpHIOHost_lam105:
  push rbp
  mov rbp, rsp
  sub rsp, 48
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-16], rsi
  mov qword ptr [rbp-24], rdx
  mov qword ptr [rbp-32], rcx
  mov rdi, 40
  call rt_alloc_fast
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-40], rax
  lea rax, [rip + vuna_Base_x46_Effect_x46_Fs_x46_fsOpHIOHost_lam106]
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
.globl vuna_Base_x46_Effect_x46_Fs_x46_fsOpHIOHost_lam111
vuna_Base_x46_Effect_x46_Fs_x46_fsOpHIOHost_lam111:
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
  jne .L112
  mov rsi, [rbp-56]
  mov rdi, [rbp-48]
  mov r11, [rdi]
  call r11
  jmp .L113
  .L112:
  sub rsp, 8
  mov rax, [rbp-56]
  push rax
  mov rdx, rsp
  mov rsi, 1
  mov rdi, [rbp-48]
  call rt_apply
  add rsp, 16
  .L113:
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
.globl vuna_Base_x46_Effect_x46_Fs_x46_fsOpHIOHost_lam110
vuna_Base_x46_Effect_x46_Fs_x46_fsOpHIOHost_lam110:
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
  lea rax, [rip + vuna_Base_x46_Effect_x46_Fs_x46_fsOpHIOHost_lam111]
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
.globl vuna_Base_x46_Effect_x46_Fs_x46_fsOpHIOHost_lam109
vuna_Base_x46_Effect_x46_Fs_x46_fsOpHIOHost_lam109:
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
  lea rax, [rip + vuna_Base_x46_Effect_x46_Fs_x46_fsOpHIOHost_lam110]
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
.globl vuna_Base_x46_Effect_x46_Fs_x46_fsOpHIOHost_lam122
vuna_Base_x46_Effect_x46_Fs_x46_fsOpHIOHost_lam122:
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-32], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov qword ptr [rbp-24], rsi
  mov rdi, rsi
  mov rsi, rax
  call rt_m_run_eff
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Base_x46_Effect_x46_Fs_x46_fsOpHIOHost_lam119
vuna_Base_x46_Effect_x46_Fs_x46_fsOpHIOHost_lam119:
  push rbp
  mov rbp, rsp
  sub rsp, 176
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-176], 0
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
  mov rax, rdx
  mov qword ptr [rbp-56], rax
  xor rax, rax
  mov r11, [rbp-40]
  test r11, r11
  setne al
  test rax, rax
  je .L120
  lea rax, [rip + vuna_static_vuna_gv_Base_x46_Effect_x46_Fs_x46_fsFailAt_1]
  lea rax, [rip + vuna_static_vuna_gv_Base_x46_Effect_x46_Fs_x46_fsErrorOfCode_2]
  lea rax, [rip + .Llit_13]
  mov qword ptr [rbp-88], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-96], rax
  mov rdi, [rbp-88]
  mov rsi, rax
  call rt_str_concat
  mov qword ptr [rbp-104], rax
  mov rdi, rax
  mov rsi, [rbp-40]
  call vuna_Base_x46_Effect_x46_Fs_x46_fsErrorOfCode
  mov qword ptr [rbp-112], rax
  mov rdi, rax
  call vuna_Base_x46_Effect_x46_Fs_x46_fsFailAt
  mov qword ptr [rbp-120], rax
  mov rdi, rax
  mov rsi, [rbp-56]
  call rt_m_run_eff
  jmp .L121
  .L120:
  mov rax, [rbp-16]
  mov qword ptr [rbp-128], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-136], rax
  call rt_alloc32
  mov qword ptr [rbp-144], rax
  lea rax, [rip + vuna_Base_x46_Effect_x46_Fs_x46_fsOpHIOHost_lam122]
  mov rdx, [rbp-144]
  mov qword ptr [rdx], rax
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-56]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-152], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-160], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-152]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-168], rax
  mov rax, [rbp-128]
  mov rax, [rax+8]
  cmp rax, 2
  jne .L123
  mov rsi, [rbp-136]
  mov rdx, [rbp-168]
  mov rdi, [rbp-128]
  mov r11, [rdi]
  call r11
  jmp .L124
  .L123:
  mov rax, [rbp-168]
  push rax
  mov rax, [rbp-136]
  push rax
  mov rdx, rsp
  mov rsi, 2
  mov rdi, [rbp-128]
  call rt_apply
  add rsp, 16
  .L124:
  .L121:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Base_x46_Effect_x46_Fs_x46_fsOpHIOHost_lam118
vuna_Base_x46_Effect_x46_Fs_x46_fsOpHIOHost_lam118:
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
  lea rax, [rip + vuna_Base_x46_Effect_x46_Fs_x46_fsOpHIOHost_lam119]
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
.globl vuna_Base_x46_Effect_x46_Fs_x46_fsOpHIOHost_lam108
vuna_Base_x46_Effect_x46_Fs_x46_fsOpHIOHost_lam108:
  push rbp
  mov rbp, rsp
  sub rsp, 128
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-32], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov rax, [rdi+24]
  mov qword ptr [rbp-24], rax
  mov rax, [rdi+32]
  mov rax, [rdi+40]
  mov rax, [rdi+48]
  mov qword ptr [rbp-48], rax
  mov rax, rsi
  mov qword ptr [rbp-64], rdx
  lea rax, [rip + vuna_static_vuna_Base_x46_Effect_x46_Fs_x46_fsOpHIOHost_lam109_2]
  mov qword ptr [rbp-72], rax
  mov rax, [rip + rt_caf_Base_x46_Effect_x46_Fs_x46_fsHostStatus]
  mov qword ptr [rbp-80], rax
  mov rdi, 40
  call rt_alloc_fast
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-88], rax
  lea rax, [rip + vuna_Base_x46_Effect_x46_Fs_x46_fsOpHIOHost_lam118]
  mov rdx, [rbp-88]
  mov qword ptr [rdx], rax
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-16]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-24]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-48]
  mov qword ptr [rdx+32], rax
  mov rax, rdx
  mov qword ptr [rbp-96], rax
  mov rax, [rbp-72]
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
  mov rdi, rax
  mov rsi, [rbp-64]
  call rt_m_run_eff
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Base_x46_Effect_x46_Fs_x46_fsOpHIOHost_lam107
vuna_Base_x46_Effect_x46_Fs_x46_fsOpHIOHost_lam107:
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
  lea rax, [rip + vuna_Base_x46_Effect_x46_Fs_x46_fsOpHIOHost_lam108]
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
.globl vuna_Base_x46_Effect_x46_Fs_x46_fsOpHIOHost_lam129
vuna_Base_x46_Effect_x46_Fs_x46_fsOpHIOHost_lam129:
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
  jne .L130
  mov rsi, [rbp-56]
  mov rdi, [rbp-48]
  mov r11, [rdi]
  call r11
  jmp .L131
  .L130:
  sub rsp, 8
  mov rax, [rbp-56]
  push rax
  mov rdx, rsp
  mov rsi, 1
  mov rdi, [rbp-48]
  call rt_apply
  add rsp, 16
  .L131:
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-80], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-88], rax
  mov rax, [rbp-72]
  mov rax, [rax+8]
  cmp rax, 2
  jne .L132
  mov rsi, [rbp-80]
  mov rdx, [rbp-88]
  mov rdi, [rbp-72]
  mov r11, [rdi]
  mov rsp, rbp
  pop rbp
  jmp r11
  .L132:
  mov rax, [rbp-88]
  push rax
  mov rax, [rbp-80]
  push rax
  mov rdx, rsp
  mov rsi, 2
  mov rdi, [rbp-72]
  call rt_apply
  add rsp, 16
  .L133:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Base_x46_Effect_x46_Fs_x46_fsOpHIOHost_lam128
vuna_Base_x46_Effect_x46_Fs_x46_fsOpHIOHost_lam128:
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
  lea rax, [rip + vuna_Base_x46_Effect_x46_Fs_x46_fsOpHIOHost_lam129]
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
  jne .L134
  mov rsi, [rbp-56]
  mov rdx, [rbp-72]
  mov rdi, [rbp-48]
  mov r11, [rdi]
  mov rsp, rbp
  pop rbp
  jmp r11
  .L134:
  mov rax, [rbp-72]
  push rax
  mov rax, [rbp-56]
  push rax
  mov rdx, rsp
  mov rsi, 2
  mov rdi, [rbp-48]
  call rt_apply
  add rsp, 16
  .L135:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Base_x46_Effect_x46_Fs_x46_fsOpHIOHost_lam127
vuna_Base_x46_Effect_x46_Fs_x46_fsOpHIOHost_lam127:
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
  lea rax, [rip + vuna_Base_x46_Effect_x46_Fs_x46_fsOpHIOHost_lam128]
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
.globl vuna_Base_x46_Effect_x46_Fs_x46_fsOpHIOHost_lam137
vuna_Base_x46_Effect_x46_Fs_x46_fsOpHIOHost_lam137:
  push rbp
  mov rbp, rsp
  sub rsp, 64
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-32], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov rax, [rdi+24]
  mov qword ptr [rbp-24], rax
  mov rax, rsi
  mov qword ptr [rbp-48], rdx
  mov rdi, [rbp-16]
  mov rsi, [rbp-24]
  call rt_try_write_file
  mov qword ptr [rbp-56], rax
  call rt_alloc32
  mov qword ptr [rbp-64], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-48]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-56]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Base_x46_Effect_x46_Fs_x46_fsOpHIOHost_lam136
vuna_Base_x46_Effect_x46_Fs_x46_fsOpHIOHost_lam136:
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
  lea rax, [rip + vuna_Base_x46_Effect_x46_Fs_x46_fsOpHIOHost_lam137]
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
.globl vuna_Base_x46_Effect_x46_Fs_x46_fsOpHIOHost_lam142
vuna_Base_x46_Effect_x46_Fs_x46_fsOpHIOHost_lam142:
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
  jne .L143
  mov rsi, [rbp-56]
  mov rdi, [rbp-48]
  mov r11, [rdi]
  call r11
  jmp .L144
  .L143:
  sub rsp, 8
  mov rax, [rbp-56]
  push rax
  mov rdx, rsp
  mov rsi, 1
  mov rdi, [rbp-48]
  call rt_apply
  add rsp, 16
  .L144:
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-80], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-88], rax
  mov rax, [rbp-72]
  mov rax, [rax+8]
  cmp rax, 2
  jne .L145
  mov rsi, [rbp-80]
  mov rdx, [rbp-88]
  mov rdi, [rbp-72]
  mov r11, [rdi]
  call r11
  jmp .L146
  .L145:
  mov rax, [rbp-88]
  push rax
  mov rax, [rbp-80]
  push rax
  mov rdx, rsp
  mov rsi, 2
  mov rdi, [rbp-72]
  call rt_apply
  add rsp, 16
  .L146:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Base_x46_Effect_x46_Fs_x46_fsOpHIOHost_lam141
vuna_Base_x46_Effect_x46_Fs_x46_fsOpHIOHost_lam141:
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
  lea rax, [rip + vuna_Base_x46_Effect_x46_Fs_x46_fsOpHIOHost_lam142]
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
  jne .L147
  mov rsi, [rbp-56]
  mov rdx, [rbp-72]
  mov rdi, [rbp-48]
  mov r11, [rdi]
  call r11
  jmp .L148
  .L147:
  mov rax, [rbp-72]
  push rax
  mov rax, [rbp-56]
  push rax
  mov rdx, rsp
  mov rsi, 2
  mov rdi, [rbp-48]
  call rt_apply
  add rsp, 16
  .L148:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Base_x46_Effect_x46_Fs_x46_fsOpHIOHost_lam140
vuna_Base_x46_Effect_x46_Fs_x46_fsOpHIOHost_lam140:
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
  lea rax, [rip + vuna_Base_x46_Effect_x46_Fs_x46_fsOpHIOHost_lam141]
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
.globl vuna_Base_x46_Effect_x46_Fs_x46_fsOpHIOHost_lam153
vuna_Base_x46_Effect_x46_Fs_x46_fsOpHIOHost_lam153:
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-32], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov qword ptr [rbp-24], rsi
  mov rdi, rsi
  mov rsi, rax
  call rt_m_run_eff
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Base_x46_Effect_x46_Fs_x46_fsOpHIOHost_lam150
vuna_Base_x46_Effect_x46_Fs_x46_fsOpHIOHost_lam150:
  push rbp
  mov rbp, rsp
  sub rsp, 176
  mov qword ptr [rbp-8], 0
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
  mov rax, rdx
  mov qword ptr [rbp-56], rax
  xor rax, rax
  mov r11, [rbp-40]
  test r11, r11
  setne al
  test rax, rax
  je .L151
  lea rax, [rip + vuna_static_vuna_gv_Base_x46_Effect_x46_Fs_x46_fsFailAt_1]
  lea rax, [rip + vuna_static_vuna_gv_Base_x46_Effect_x46_Fs_x46_fsErrorOfCode_2]
  lea rax, [rip + .Llit_14]
  mov qword ptr [rbp-88], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-96], rax
  mov rdi, [rbp-88]
  mov rsi, rax
  call rt_str_concat
  mov qword ptr [rbp-104], rax
  mov rdi, rax
  mov rsi, [rbp-40]
  call vuna_Base_x46_Effect_x46_Fs_x46_fsErrorOfCode
  mov qword ptr [rbp-112], rax
  mov rdi, rax
  call vuna_Base_x46_Effect_x46_Fs_x46_fsFailAt
  mov qword ptr [rbp-120], rax
  mov rdi, rax
  mov rsi, [rbp-56]
  call rt_m_run_eff
  jmp .L152
  .L151:
  mov rax, [rbp-16]
  mov qword ptr [rbp-128], rax
  mov rax, [rbp-32]
  mov rax, [rax]
  mov qword ptr [rbp-136], rax
  mov rdi, rax
  call rt_nat_from_int
  mov qword ptr [rbp-144], rax
  call rt_alloc32
  mov qword ptr [rbp-152], rax
  lea rax, [rip + vuna_Base_x46_Effect_x46_Fs_x46_fsOpHIOHost_lam153]
  mov rdx, [rbp-152]
  mov qword ptr [rdx], rax
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-56]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-160], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-168], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-160]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-176], rax
  mov rax, [rbp-128]
  mov rax, [rax+8]
  cmp rax, 2
  jne .L154
  mov rsi, [rbp-144]
  mov rdx, [rbp-176]
  mov rdi, [rbp-128]
  mov r11, [rdi]
  call r11
  jmp .L155
  .L154:
  mov rax, [rbp-176]
  push rax
  mov rax, [rbp-144]
  push rax
  mov rdx, rsp
  mov rsi, 2
  mov rdi, [rbp-128]
  call rt_apply
  add rsp, 16
  .L155:
  .L152:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Base_x46_Effect_x46_Fs_x46_fsOpHIOHost_lam149
vuna_Base_x46_Effect_x46_Fs_x46_fsOpHIOHost_lam149:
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
  lea rax, [rip + vuna_Base_x46_Effect_x46_Fs_x46_fsOpHIOHost_lam150]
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
.globl vuna_Base_x46_Effect_x46_Fs_x46_fsOpHIOHost_lam139
vuna_Base_x46_Effect_x46_Fs_x46_fsOpHIOHost_lam139:
  push rbp
  mov rbp, rsp
  sub rsp, 128
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-40], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov rax, [rdi+24]
  mov qword ptr [rbp-24], rax
  mov rax, [rdi+32]
  mov qword ptr [rbp-32], rax
  mov rax, [rdi+40]
  mov rax, [rdi+48]
  mov rax, rsi
  mov qword ptr [rbp-64], rdx
  lea rax, [rip + vuna_static_vuna_Base_x46_Effect_x46_Fs_x46_fsOpHIOHost_lam140_2]
  mov qword ptr [rbp-72], rax
  mov rax, [rip + rt_caf_Base_x46_Effect_x46_Fs_x46_fsHostStatus]
  mov qword ptr [rbp-80], rax
  mov rdi, 40
  call rt_alloc_fast
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-88], rax
  lea rax, [rip + vuna_Base_x46_Effect_x46_Fs_x46_fsOpHIOHost_lam149]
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
  mov rax, [rbp-72]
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
  mov rdi, rax
  mov rsi, [rbp-64]
  call rt_m_run_eff
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Base_x46_Effect_x46_Fs_x46_fsOpHIOHost_lam138
vuna_Base_x46_Effect_x46_Fs_x46_fsOpHIOHost_lam138:
  push rbp
  mov rbp, rsp
  sub rsp, 64
  mov qword ptr [rbp-8], 0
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
  mov rdi, 56
  call rt_alloc_fast
  mov qword ptr [rbp-64], rax
  lea rax, [rip + vuna_Base_x46_Effect_x46_Fs_x46_fsOpHIOHost_lam139]
  mov rdx, [rbp-64]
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
.globl vuna_Base_x46_Effect_x46_Fs_x46_fsOpHIOHost_lam160
vuna_Base_x46_Effect_x46_Fs_x46_fsOpHIOHost_lam160:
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
  jne .L161
  mov rsi, [rbp-56]
  mov rdi, [rbp-48]
  mov r11, [rdi]
  call r11
  jmp .L162
  .L161:
  sub rsp, 8
  mov rax, [rbp-56]
  push rax
  mov rdx, rsp
  mov rsi, 1
  mov rdi, [rbp-48]
  call rt_apply
  add rsp, 16
  .L162:
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-80], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-88], rax
  mov rax, [rbp-72]
  mov rax, [rax+8]
  cmp rax, 2
  jne .L163
  mov rsi, [rbp-80]
  mov rdx, [rbp-88]
  mov rdi, [rbp-72]
  mov r11, [rdi]
  mov rsp, rbp
  pop rbp
  jmp r11
  .L163:
  mov rax, [rbp-88]
  push rax
  mov rax, [rbp-80]
  push rax
  mov rdx, rsp
  mov rsi, 2
  mov rdi, [rbp-72]
  call rt_apply
  add rsp, 16
  .L164:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Base_x46_Effect_x46_Fs_x46_fsOpHIOHost_lam159
vuna_Base_x46_Effect_x46_Fs_x46_fsOpHIOHost_lam159:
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
  lea rax, [rip + vuna_Base_x46_Effect_x46_Fs_x46_fsOpHIOHost_lam160]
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
  jne .L165
  mov rsi, [rbp-56]
  mov rdx, [rbp-72]
  mov rdi, [rbp-48]
  mov r11, [rdi]
  mov rsp, rbp
  pop rbp
  jmp r11
  .L165:
  mov rax, [rbp-72]
  push rax
  mov rax, [rbp-56]
  push rax
  mov rdx, rsp
  mov rsi, 2
  mov rdi, [rbp-48]
  call rt_apply
  add rsp, 16
  .L166:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Base_x46_Effect_x46_Fs_x46_fsOpHIOHost_lam158
vuna_Base_x46_Effect_x46_Fs_x46_fsOpHIOHost_lam158:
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
  lea rax, [rip + vuna_Base_x46_Effect_x46_Fs_x46_fsOpHIOHost_lam159]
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
.globl vuna_Base_x46_Effect_x46_Fs_x46_fsOpHIOHost_lam168
vuna_Base_x46_Effect_x46_Fs_x46_fsOpHIOHost_lam168:
  push rbp
  mov rbp, rsp
  sub rsp, 64
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-32], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov rax, [rdi+24]
  mov qword ptr [rbp-24], rax
  mov rax, rsi
  mov qword ptr [rbp-48], rdx
  mov rdi, [rbp-16]
  mov rsi, [rbp-24]
  call rt_try_write_file_atomic
  mov qword ptr [rbp-56], rax
  call rt_alloc32
  mov qword ptr [rbp-64], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-48]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-56]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Base_x46_Effect_x46_Fs_x46_fsOpHIOHost_lam167
vuna_Base_x46_Effect_x46_Fs_x46_fsOpHIOHost_lam167:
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
  lea rax, [rip + vuna_Base_x46_Effect_x46_Fs_x46_fsOpHIOHost_lam168]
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
.globl vuna_Base_x46_Effect_x46_Fs_x46_fsOpHIOHost_lam173
vuna_Base_x46_Effect_x46_Fs_x46_fsOpHIOHost_lam173:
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
  jne .L174
  mov rsi, [rbp-56]
  mov rdi, [rbp-48]
  mov r11, [rdi]
  call r11
  jmp .L175
  .L174:
  sub rsp, 8
  mov rax, [rbp-56]
  push rax
  mov rdx, rsp
  mov rsi, 1
  mov rdi, [rbp-48]
  call rt_apply
  add rsp, 16
  .L175:
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-80], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-88], rax
  mov rax, [rbp-72]
  mov rax, [rax+8]
  cmp rax, 2
  jne .L176
  mov rsi, [rbp-80]
  mov rdx, [rbp-88]
  mov rdi, [rbp-72]
  mov r11, [rdi]
  call r11
  jmp .L177
  .L176:
  mov rax, [rbp-88]
  push rax
  mov rax, [rbp-80]
  push rax
  mov rdx, rsp
  mov rsi, 2
  mov rdi, [rbp-72]
  call rt_apply
  add rsp, 16
  .L177:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Base_x46_Effect_x46_Fs_x46_fsOpHIOHost_lam172
vuna_Base_x46_Effect_x46_Fs_x46_fsOpHIOHost_lam172:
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
  lea rax, [rip + vuna_Base_x46_Effect_x46_Fs_x46_fsOpHIOHost_lam173]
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
  jne .L178
  mov rsi, [rbp-56]
  mov rdx, [rbp-72]
  mov rdi, [rbp-48]
  mov r11, [rdi]
  call r11
  jmp .L179
  .L178:
  mov rax, [rbp-72]
  push rax
  mov rax, [rbp-56]
  push rax
  mov rdx, rsp
  mov rsi, 2
  mov rdi, [rbp-48]
  call rt_apply
  add rsp, 16
  .L179:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Base_x46_Effect_x46_Fs_x46_fsOpHIOHost_lam171
vuna_Base_x46_Effect_x46_Fs_x46_fsOpHIOHost_lam171:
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
  lea rax, [rip + vuna_Base_x46_Effect_x46_Fs_x46_fsOpHIOHost_lam172]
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
.globl vuna_Base_x46_Effect_x46_Fs_x46_fsOpHIOHost_lam184
vuna_Base_x46_Effect_x46_Fs_x46_fsOpHIOHost_lam184:
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-32], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov qword ptr [rbp-24], rsi
  mov rdi, rsi
  mov rsi, rax
  call rt_m_run_eff
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Base_x46_Effect_x46_Fs_x46_fsOpHIOHost_lam181
vuna_Base_x46_Effect_x46_Fs_x46_fsOpHIOHost_lam181:
  push rbp
  mov rbp, rsp
  sub rsp, 176
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-176], 0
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
  mov rax, rdx
  mov qword ptr [rbp-56], rax
  xor rax, rax
  mov r11, [rbp-40]
  test r11, r11
  setne al
  test rax, rax
  je .L182
  lea rax, [rip + vuna_static_vuna_gv_Base_x46_Effect_x46_Fs_x46_fsFailAt_1]
  lea rax, [rip + vuna_static_vuna_gv_Base_x46_Effect_x46_Fs_x46_fsErrorOfCode_2]
  lea rax, [rip + .Llit_15]
  mov qword ptr [rbp-88], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-96], rax
  mov rdi, [rbp-88]
  mov rsi, rax
  call rt_str_concat
  mov qword ptr [rbp-104], rax
  mov rdi, rax
  mov rsi, [rbp-40]
  call vuna_Base_x46_Effect_x46_Fs_x46_fsErrorOfCode
  mov qword ptr [rbp-112], rax
  mov rdi, rax
  call vuna_Base_x46_Effect_x46_Fs_x46_fsFailAt
  mov qword ptr [rbp-120], rax
  mov rdi, rax
  mov rsi, [rbp-56]
  call rt_m_run_eff
  jmp .L183
  .L182:
  mov rax, [rbp-16]
  mov qword ptr [rbp-128], rax
  mov rax, [rbp-32]
  mov rax, [rax]
  mov qword ptr [rbp-136], rax
  call rt_alloc32
  mov qword ptr [rbp-144], rax
  lea rax, [rip + vuna_Base_x46_Effect_x46_Fs_x46_fsOpHIOHost_lam184]
  mov rdx, [rbp-144]
  mov qword ptr [rdx], rax
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-56]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-152], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-160], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-152]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-168], rax
  mov rax, [rbp-128]
  mov rax, [rax+8]
  cmp rax, 2
  jne .L185
  mov rsi, [rbp-136]
  mov rdx, [rbp-168]
  mov rdi, [rbp-128]
  mov r11, [rdi]
  call r11
  jmp .L186
  .L185:
  mov rax, [rbp-168]
  push rax
  mov rax, [rbp-136]
  push rax
  mov rdx, rsp
  mov rsi, 2
  mov rdi, [rbp-128]
  call rt_apply
  add rsp, 16
  .L186:
  .L183:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Base_x46_Effect_x46_Fs_x46_fsOpHIOHost_lam180
vuna_Base_x46_Effect_x46_Fs_x46_fsOpHIOHost_lam180:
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
  lea rax, [rip + vuna_Base_x46_Effect_x46_Fs_x46_fsOpHIOHost_lam181]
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
.globl vuna_Base_x46_Effect_x46_Fs_x46_fsOpHIOHost_lam170
vuna_Base_x46_Effect_x46_Fs_x46_fsOpHIOHost_lam170:
  push rbp
  mov rbp, rsp
  sub rsp, 128
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-40], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov rax, [rdi+24]
  mov qword ptr [rbp-24], rax
  mov rax, [rdi+32]
  mov qword ptr [rbp-32], rax
  mov rax, [rdi+40]
  mov rax, [rdi+48]
  mov rax, rsi
  mov qword ptr [rbp-64], rdx
  lea rax, [rip + vuna_static_vuna_Base_x46_Effect_x46_Fs_x46_fsOpHIOHost_lam171_2]
  mov qword ptr [rbp-72], rax
  mov rax, [rip + rt_caf_Base_x46_Effect_x46_Fs_x46_fsHostStatus]
  mov qword ptr [rbp-80], rax
  mov rdi, 40
  call rt_alloc_fast
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-88], rax
  lea rax, [rip + vuna_Base_x46_Effect_x46_Fs_x46_fsOpHIOHost_lam180]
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
  mov rax, [rbp-72]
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
  mov rdi, rax
  mov rsi, [rbp-64]
  call rt_m_run_eff
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Base_x46_Effect_x46_Fs_x46_fsOpHIOHost_lam169
vuna_Base_x46_Effect_x46_Fs_x46_fsOpHIOHost_lam169:
  push rbp
  mov rbp, rsp
  sub rsp, 64
  mov qword ptr [rbp-8], 0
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
  mov rdi, 56
  call rt_alloc_fast
  mov qword ptr [rbp-64], rax
  lea rax, [rip + vuna_Base_x46_Effect_x46_Fs_x46_fsOpHIOHost_lam170]
  mov rdx, [rbp-64]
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
.globl vuna_Base_x46_Effect_x46_Fs_x46_fsOpHIOHost_lam191
vuna_Base_x46_Effect_x46_Fs_x46_fsOpHIOHost_lam191:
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
  jne .L192
  mov rsi, [rbp-56]
  mov rdi, [rbp-48]
  mov r11, [rdi]
  call r11
  jmp .L193
  .L192:
  sub rsp, 8
  mov rax, [rbp-56]
  push rax
  mov rdx, rsp
  mov rsi, 1
  mov rdi, [rbp-48]
  call rt_apply
  add rsp, 16
  .L193:
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-80], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-88], rax
  mov rax, [rbp-72]
  mov rax, [rax+8]
  cmp rax, 2
  jne .L194
  mov rsi, [rbp-80]
  mov rdx, [rbp-88]
  mov rdi, [rbp-72]
  mov r11, [rdi]
  mov rsp, rbp
  pop rbp
  jmp r11
  .L194:
  mov rax, [rbp-88]
  push rax
  mov rax, [rbp-80]
  push rax
  mov rdx, rsp
  mov rsi, 2
  mov rdi, [rbp-72]
  call rt_apply
  add rsp, 16
  .L195:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Base_x46_Effect_x46_Fs_x46_fsOpHIOHost_lam190
vuna_Base_x46_Effect_x46_Fs_x46_fsOpHIOHost_lam190:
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
  lea rax, [rip + vuna_Base_x46_Effect_x46_Fs_x46_fsOpHIOHost_lam191]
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
  jne .L196
  mov rsi, [rbp-56]
  mov rdx, [rbp-72]
  mov rdi, [rbp-48]
  mov r11, [rdi]
  mov rsp, rbp
  pop rbp
  jmp r11
  .L196:
  mov rax, [rbp-72]
  push rax
  mov rax, [rbp-56]
  push rax
  mov rdx, rsp
  mov rsi, 2
  mov rdi, [rbp-48]
  call rt_apply
  add rsp, 16
  .L197:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Base_x46_Effect_x46_Fs_x46_fsOpHIOHost_lam189
vuna_Base_x46_Effect_x46_Fs_x46_fsOpHIOHost_lam189:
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
  lea rax, [rip + vuna_Base_x46_Effect_x46_Fs_x46_fsOpHIOHost_lam190]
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
.globl vuna_Base_x46_Effect_x46_Fs_x46_fsOpHIOHost_lam199
vuna_Base_x46_Effect_x46_Fs_x46_fsOpHIOHost_lam199:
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
  mov rdi, [rbp-16]
  call rt_tryReadDir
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
.globl vuna_Base_x46_Effect_x46_Fs_x46_fsOpHIOHost_lam198
vuna_Base_x46_Effect_x46_Fs_x46_fsOpHIOHost_lam198:
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-16], rsi
  call rt_alloc32
  mov qword ptr [rbp-24], rax
  lea rax, [rip + vuna_Base_x46_Effect_x46_Fs_x46_fsOpHIOHost_lam199]
  mov rdx, [rbp-24]
  mov qword ptr [rdx], rax
  mov qword ptr [rdx+8], 2
  mov rax, [rbp-16]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Base_x46_Effect_x46_Fs_x46_fsOpHIOHost_lam204
vuna_Base_x46_Effect_x46_Fs_x46_fsOpHIOHost_lam204:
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
  jne .L205
  mov rsi, [rbp-56]
  mov rdi, [rbp-48]
  mov r11, [rdi]
  call r11
  jmp .L206
  .L205:
  sub rsp, 8
  mov rax, [rbp-56]
  push rax
  mov rdx, rsp
  mov rsi, 1
  mov rdi, [rbp-48]
  call rt_apply
  add rsp, 16
  .L206:
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-80], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-88], rax
  mov rax, [rbp-72]
  mov rax, [rax+8]
  cmp rax, 2
  jne .L207
  mov rsi, [rbp-80]
  mov rdx, [rbp-88]
  mov rdi, [rbp-72]
  mov r11, [rdi]
  call r11
  jmp .L208
  .L207:
  mov rax, [rbp-88]
  push rax
  mov rax, [rbp-80]
  push rax
  mov rdx, rsp
  mov rsi, 2
  mov rdi, [rbp-72]
  call rt_apply
  add rsp, 16
  .L208:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Base_x46_Effect_x46_Fs_x46_fsOpHIOHost_lam203
vuna_Base_x46_Effect_x46_Fs_x46_fsOpHIOHost_lam203:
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
  lea rax, [rip + vuna_Base_x46_Effect_x46_Fs_x46_fsOpHIOHost_lam204]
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
  jne .L209
  mov rsi, [rbp-56]
  mov rdx, [rbp-72]
  mov rdi, [rbp-48]
  mov r11, [rdi]
  call r11
  jmp .L210
  .L209:
  mov rax, [rbp-72]
  push rax
  mov rax, [rbp-56]
  push rax
  mov rdx, rsp
  mov rsi, 2
  mov rdi, [rbp-48]
  call rt_apply
  add rsp, 16
  .L210:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Base_x46_Effect_x46_Fs_x46_fsOpHIOHost_lam202
vuna_Base_x46_Effect_x46_Fs_x46_fsOpHIOHost_lam202:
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
  lea rax, [rip + vuna_Base_x46_Effect_x46_Fs_x46_fsOpHIOHost_lam203]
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
.globl vuna_Base_x46_Effect_x46_Fs_x46_fsOpHIOHost_lam215
vuna_Base_x46_Effect_x46_Fs_x46_fsOpHIOHost_lam215:
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-32], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov qword ptr [rbp-24], rsi
  mov rdi, rsi
  mov rsi, rax
  call rt_m_run_eff
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Base_x46_Effect_x46_Fs_x46_fsOpHIOHost_lam212
vuna_Base_x46_Effect_x46_Fs_x46_fsOpHIOHost_lam212:
  push rbp
  mov rbp, rsp
  sub rsp, 176
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-176], 0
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
  mov rax, rdx
  mov qword ptr [rbp-56], rax
  xor rax, rax
  mov r11, [rbp-40]
  test r11, r11
  setne al
  test rax, rax
  je .L213
  lea rax, [rip + vuna_static_vuna_gv_Base_x46_Effect_x46_Fs_x46_fsFailAt_1]
  lea rax, [rip + vuna_static_vuna_gv_Base_x46_Effect_x46_Fs_x46_fsErrorOfCode_2]
  lea rax, [rip + .Llit_16]
  mov qword ptr [rbp-88], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-96], rax
  mov rdi, [rbp-88]
  mov rsi, rax
  call rt_str_concat
  mov qword ptr [rbp-104], rax
  mov rdi, rax
  mov rsi, [rbp-40]
  call vuna_Base_x46_Effect_x46_Fs_x46_fsErrorOfCode
  mov qword ptr [rbp-112], rax
  mov rdi, rax
  call vuna_Base_x46_Effect_x46_Fs_x46_fsFailAt
  mov qword ptr [rbp-120], rax
  mov rdi, rax
  mov rsi, [rbp-56]
  call rt_m_run_eff
  jmp .L214
  .L213:
  mov rax, [rbp-16]
  mov qword ptr [rbp-128], rax
  mov rdi, [rbp-32]
  call vuna_Base_x46_Effect_x46_Fs_x46_sortEntries
  mov qword ptr [rbp-136], rax
  call rt_alloc32
  mov qword ptr [rbp-144], rax
  lea rax, [rip + vuna_Base_x46_Effect_x46_Fs_x46_fsOpHIOHost_lam215]
  mov rdx, [rbp-144]
  mov qword ptr [rdx], rax
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-56]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-152], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-160], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-152]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-168], rax
  mov rax, [rbp-128]
  mov rax, [rax+8]
  cmp rax, 2
  jne .L216
  mov rsi, [rbp-136]
  mov rdx, [rbp-168]
  mov rdi, [rbp-128]
  mov r11, [rdi]
  call r11
  jmp .L217
  .L216:
  mov rax, [rbp-168]
  push rax
  mov rax, [rbp-136]
  push rax
  mov rdx, rsp
  mov rsi, 2
  mov rdi, [rbp-128]
  call rt_apply
  add rsp, 16
  .L217:
  .L214:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Base_x46_Effect_x46_Fs_x46_fsOpHIOHost_lam211
vuna_Base_x46_Effect_x46_Fs_x46_fsOpHIOHost_lam211:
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
  lea rax, [rip + vuna_Base_x46_Effect_x46_Fs_x46_fsOpHIOHost_lam212]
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
.globl vuna_Base_x46_Effect_x46_Fs_x46_fsOpHIOHost_lam201
vuna_Base_x46_Effect_x46_Fs_x46_fsOpHIOHost_lam201:
  push rbp
  mov rbp, rsp
  sub rsp, 128
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-32], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov rax, [rdi+24]
  mov qword ptr [rbp-24], rax
  mov rax, [rdi+32]
  mov rax, [rdi+40]
  mov rax, [rdi+48]
  mov qword ptr [rbp-48], rax
  mov rax, rsi
  mov qword ptr [rbp-64], rdx
  lea rax, [rip + vuna_static_vuna_Base_x46_Effect_x46_Fs_x46_fsOpHIOHost_lam202_2]
  mov qword ptr [rbp-72], rax
  mov rax, [rip + rt_caf_Base_x46_Effect_x46_Fs_x46_fsHostStatus]
  mov qword ptr [rbp-80], rax
  mov rdi, 40
  call rt_alloc_fast
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-88], rax
  lea rax, [rip + vuna_Base_x46_Effect_x46_Fs_x46_fsOpHIOHost_lam211]
  mov rdx, [rbp-88]
  mov qword ptr [rdx], rax
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-16]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-24]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-48]
  mov qword ptr [rdx+32], rax
  mov rax, rdx
  mov qword ptr [rbp-96], rax
  mov rax, [rbp-72]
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
  mov rdi, rax
  mov rsi, [rbp-64]
  call rt_m_run_eff
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Base_x46_Effect_x46_Fs_x46_fsOpHIOHost_lam200
vuna_Base_x46_Effect_x46_Fs_x46_fsOpHIOHost_lam200:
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
  lea rax, [rip + vuna_Base_x46_Effect_x46_Fs_x46_fsOpHIOHost_lam201]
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
.globl vuna_Base_x46_Effect_x46_Fs_x46_fsOpHIOHost_lam222
vuna_Base_x46_Effect_x46_Fs_x46_fsOpHIOHost_lam222:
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
  jne .L223
  mov rsi, [rbp-56]
  mov rdi, [rbp-48]
  mov r11, [rdi]
  call r11
  jmp .L224
  .L223:
  sub rsp, 8
  mov rax, [rbp-56]
  push rax
  mov rdx, rsp
  mov rsi, 1
  mov rdi, [rbp-48]
  call rt_apply
  add rsp, 16
  .L224:
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-80], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-88], rax
  mov rax, [rbp-72]
  mov rax, [rax+8]
  cmp rax, 2
  jne .L225
  mov rsi, [rbp-80]
  mov rdx, [rbp-88]
  mov rdi, [rbp-72]
  mov r11, [rdi]
  mov rsp, rbp
  pop rbp
  jmp r11
  .L225:
  mov rax, [rbp-88]
  push rax
  mov rax, [rbp-80]
  push rax
  mov rdx, rsp
  mov rsi, 2
  mov rdi, [rbp-72]
  call rt_apply
  add rsp, 16
  .L226:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Base_x46_Effect_x46_Fs_x46_fsOpHIOHost_lam221
vuna_Base_x46_Effect_x46_Fs_x46_fsOpHIOHost_lam221:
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
  lea rax, [rip + vuna_Base_x46_Effect_x46_Fs_x46_fsOpHIOHost_lam222]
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
  jne .L227
  mov rsi, [rbp-56]
  mov rdx, [rbp-72]
  mov rdi, [rbp-48]
  mov r11, [rdi]
  mov rsp, rbp
  pop rbp
  jmp r11
  .L227:
  mov rax, [rbp-72]
  push rax
  mov rax, [rbp-56]
  push rax
  mov rdx, rsp
  mov rsi, 2
  mov rdi, [rbp-48]
  call rt_apply
  add rsp, 16
  .L228:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Base_x46_Effect_x46_Fs_x46_fsOpHIOHost_lam220
vuna_Base_x46_Effect_x46_Fs_x46_fsOpHIOHost_lam220:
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
  lea rax, [rip + vuna_Base_x46_Effect_x46_Fs_x46_fsOpHIOHost_lam221]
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
.globl vuna_Base_x46_Effect_x46_Fs_x46_fsOpHIOHost_lam230
vuna_Base_x46_Effect_x46_Fs_x46_fsOpHIOHost_lam230:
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
  mov rdi, [rbp-16]
  call rt_try_is_dir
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
.globl vuna_Base_x46_Effect_x46_Fs_x46_fsOpHIOHost_lam229
vuna_Base_x46_Effect_x46_Fs_x46_fsOpHIOHost_lam229:
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-16], rsi
  call rt_alloc32
  mov qword ptr [rbp-24], rax
  lea rax, [rip + vuna_Base_x46_Effect_x46_Fs_x46_fsOpHIOHost_lam230]
  mov rdx, [rbp-24]
  mov qword ptr [rdx], rax
  mov qword ptr [rdx+8], 2
  mov rax, [rbp-16]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Base_x46_Effect_x46_Fs_x46_fsOpHIOHost_lam235
vuna_Base_x46_Effect_x46_Fs_x46_fsOpHIOHost_lam235:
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
  jne .L236
  mov rsi, [rbp-56]
  mov rdi, [rbp-48]
  mov r11, [rdi]
  call r11
  jmp .L237
  .L236:
  sub rsp, 8
  mov rax, [rbp-56]
  push rax
  mov rdx, rsp
  mov rsi, 1
  mov rdi, [rbp-48]
  call rt_apply
  add rsp, 16
  .L237:
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-80], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-88], rax
  mov rax, [rbp-72]
  mov rax, [rax+8]
  cmp rax, 2
  jne .L238
  mov rsi, [rbp-80]
  mov rdx, [rbp-88]
  mov rdi, [rbp-72]
  mov r11, [rdi]
  call r11
  jmp .L239
  .L238:
  mov rax, [rbp-88]
  push rax
  mov rax, [rbp-80]
  push rax
  mov rdx, rsp
  mov rsi, 2
  mov rdi, [rbp-72]
  call rt_apply
  add rsp, 16
  .L239:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Base_x46_Effect_x46_Fs_x46_fsOpHIOHost_lam234
vuna_Base_x46_Effect_x46_Fs_x46_fsOpHIOHost_lam234:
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
  lea rax, [rip + vuna_Base_x46_Effect_x46_Fs_x46_fsOpHIOHost_lam235]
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
  jne .L240
  mov rsi, [rbp-56]
  mov rdx, [rbp-72]
  mov rdi, [rbp-48]
  mov r11, [rdi]
  call r11
  jmp .L241
  .L240:
  mov rax, [rbp-72]
  push rax
  mov rax, [rbp-56]
  push rax
  mov rdx, rsp
  mov rsi, 2
  mov rdi, [rbp-48]
  call rt_apply
  add rsp, 16
  .L241:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Base_x46_Effect_x46_Fs_x46_fsOpHIOHost_lam233
vuna_Base_x46_Effect_x46_Fs_x46_fsOpHIOHost_lam233:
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
  lea rax, [rip + vuna_Base_x46_Effect_x46_Fs_x46_fsOpHIOHost_lam234]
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
.globl vuna_Base_x46_Effect_x46_Fs_x46_fsOpHIOHost_lam246
vuna_Base_x46_Effect_x46_Fs_x46_fsOpHIOHost_lam246:
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-32], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov qword ptr [rbp-24], rsi
  mov rdi, rsi
  mov rsi, rax
  call rt_m_run_eff
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Base_x46_Effect_x46_Fs_x46_fsOpHIOHost_lam243
vuna_Base_x46_Effect_x46_Fs_x46_fsOpHIOHost_lam243:
  push rbp
  mov rbp, rsp
  sub rsp, 176
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-176], 0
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
  mov rax, rdx
  mov qword ptr [rbp-56], rax
  xor rax, rax
  mov r11, [rbp-40]
  test r11, r11
  setne al
  test rax, rax
  je .L244
  lea rax, [rip + vuna_static_vuna_gv_Base_x46_Effect_x46_Fs_x46_fsFailAt_1]
  lea rax, [rip + vuna_static_vuna_gv_Base_x46_Effect_x46_Fs_x46_fsErrorOfCode_2]
  lea rax, [rip + .Llit_17]
  mov qword ptr [rbp-88], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-96], rax
  mov rdi, [rbp-88]
  mov rsi, rax
  call rt_str_concat
  mov qword ptr [rbp-104], rax
  mov rdi, rax
  mov rsi, [rbp-40]
  call vuna_Base_x46_Effect_x46_Fs_x46_fsErrorOfCode
  mov qword ptr [rbp-112], rax
  mov rdi, rax
  call vuna_Base_x46_Effect_x46_Fs_x46_fsFailAt
  mov qword ptr [rbp-120], rax
  mov rdi, rax
  mov rsi, [rbp-56]
  call rt_m_run_eff
  jmp .L245
  .L244:
  mov rax, [rbp-16]
  mov qword ptr [rbp-128], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-136], rax
  call rt_alloc32
  mov qword ptr [rbp-144], rax
  lea rax, [rip + vuna_Base_x46_Effect_x46_Fs_x46_fsOpHIOHost_lam246]
  mov rdx, [rbp-144]
  mov qword ptr [rdx], rax
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-56]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-152], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-160], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-152]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-168], rax
  mov rax, [rbp-128]
  mov rax, [rax+8]
  cmp rax, 2
  jne .L247
  mov rsi, [rbp-136]
  mov rdx, [rbp-168]
  mov rdi, [rbp-128]
  mov r11, [rdi]
  call r11
  jmp .L248
  .L247:
  mov rax, [rbp-168]
  push rax
  mov rax, [rbp-136]
  push rax
  mov rdx, rsp
  mov rsi, 2
  mov rdi, [rbp-128]
  call rt_apply
  add rsp, 16
  .L248:
  .L245:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Base_x46_Effect_x46_Fs_x46_fsOpHIOHost_lam242
vuna_Base_x46_Effect_x46_Fs_x46_fsOpHIOHost_lam242:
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
  lea rax, [rip + vuna_Base_x46_Effect_x46_Fs_x46_fsOpHIOHost_lam243]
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
.globl vuna_Base_x46_Effect_x46_Fs_x46_fsOpHIOHost_lam232
vuna_Base_x46_Effect_x46_Fs_x46_fsOpHIOHost_lam232:
  push rbp
  mov rbp, rsp
  sub rsp, 128
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-32], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov rax, [rdi+24]
  mov qword ptr [rbp-24], rax
  mov rax, [rdi+32]
  mov rax, [rdi+40]
  mov rax, [rdi+48]
  mov qword ptr [rbp-48], rax
  mov rax, rsi
  mov qword ptr [rbp-64], rdx
  lea rax, [rip + vuna_static_vuna_Base_x46_Effect_x46_Fs_x46_fsOpHIOHost_lam233_2]
  mov qword ptr [rbp-72], rax
  mov rax, [rip + rt_caf_Base_x46_Effect_x46_Fs_x46_fsHostStatus]
  mov qword ptr [rbp-80], rax
  mov rdi, 40
  call rt_alloc_fast
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-88], rax
  lea rax, [rip + vuna_Base_x46_Effect_x46_Fs_x46_fsOpHIOHost_lam242]
  mov rdx, [rbp-88]
  mov qword ptr [rdx], rax
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-16]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-24]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-48]
  mov qword ptr [rdx+32], rax
  mov rax, rdx
  mov qword ptr [rbp-96], rax
  mov rax, [rbp-72]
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
  mov rdi, rax
  mov rsi, [rbp-64]
  call rt_m_run_eff
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Base_x46_Effect_x46_Fs_x46_fsOpHIOHost_lam231
vuna_Base_x46_Effect_x46_Fs_x46_fsOpHIOHost_lam231:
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
  lea rax, [rip + vuna_Base_x46_Effect_x46_Fs_x46_fsOpHIOHost_lam232]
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
.globl vuna_Base_x46_Effect_x46_Fs_x46_fsOpHIOHost_lam253
vuna_Base_x46_Effect_x46_Fs_x46_fsOpHIOHost_lam253:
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
  jne .L254
  mov rsi, [rbp-56]
  mov rdi, [rbp-48]
  mov r11, [rdi]
  call r11
  jmp .L255
  .L254:
  sub rsp, 8
  mov rax, [rbp-56]
  push rax
  mov rdx, rsp
  mov rsi, 1
  mov rdi, [rbp-48]
  call rt_apply
  add rsp, 16
  .L255:
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-80], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-88], rax
  mov rax, [rbp-72]
  mov rax, [rax+8]
  cmp rax, 2
  jne .L256
  mov rsi, [rbp-80]
  mov rdx, [rbp-88]
  mov rdi, [rbp-72]
  mov r11, [rdi]
  mov rsp, rbp
  pop rbp
  jmp r11
  .L256:
  mov rax, [rbp-88]
  push rax
  mov rax, [rbp-80]
  push rax
  mov rdx, rsp
  mov rsi, 2
  mov rdi, [rbp-72]
  call rt_apply
  add rsp, 16
  .L257:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Base_x46_Effect_x46_Fs_x46_fsOpHIOHost_lam252
vuna_Base_x46_Effect_x46_Fs_x46_fsOpHIOHost_lam252:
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
  lea rax, [rip + vuna_Base_x46_Effect_x46_Fs_x46_fsOpHIOHost_lam253]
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
  jne .L258
  mov rsi, [rbp-56]
  mov rdx, [rbp-72]
  mov rdi, [rbp-48]
  mov r11, [rdi]
  mov rsp, rbp
  pop rbp
  jmp r11
  .L258:
  mov rax, [rbp-72]
  push rax
  mov rax, [rbp-56]
  push rax
  mov rdx, rsp
  mov rsi, 2
  mov rdi, [rbp-48]
  call rt_apply
  add rsp, 16
  .L259:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Base_x46_Effect_x46_Fs_x46_fsOpHIOHost_lam251
vuna_Base_x46_Effect_x46_Fs_x46_fsOpHIOHost_lam251:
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
  lea rax, [rip + vuna_Base_x46_Effect_x46_Fs_x46_fsOpHIOHost_lam252]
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
.globl vuna_Base_x46_Effect_x46_Fs_x46_fsOpHIOHost_lam261
vuna_Base_x46_Effect_x46_Fs_x46_fsOpHIOHost_lam261:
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
  mov rdi, [rbp-16]
  call rt_try_make_dir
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
.globl vuna_Base_x46_Effect_x46_Fs_x46_fsOpHIOHost_lam260
vuna_Base_x46_Effect_x46_Fs_x46_fsOpHIOHost_lam260:
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-16], rsi
  call rt_alloc32
  mov qword ptr [rbp-24], rax
  lea rax, [rip + vuna_Base_x46_Effect_x46_Fs_x46_fsOpHIOHost_lam261]
  mov rdx, [rbp-24]
  mov qword ptr [rdx], rax
  mov qword ptr [rdx+8], 2
  mov rax, [rbp-16]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Base_x46_Effect_x46_Fs_x46_fsOpHIOHost_lam266
vuna_Base_x46_Effect_x46_Fs_x46_fsOpHIOHost_lam266:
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
  jne .L267
  mov rsi, [rbp-56]
  mov rdi, [rbp-48]
  mov r11, [rdi]
  call r11
  jmp .L268
  .L267:
  sub rsp, 8
  mov rax, [rbp-56]
  push rax
  mov rdx, rsp
  mov rsi, 1
  mov rdi, [rbp-48]
  call rt_apply
  add rsp, 16
  .L268:
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-80], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-88], rax
  mov rax, [rbp-72]
  mov rax, [rax+8]
  cmp rax, 2
  jne .L269
  mov rsi, [rbp-80]
  mov rdx, [rbp-88]
  mov rdi, [rbp-72]
  mov r11, [rdi]
  call r11
  jmp .L270
  .L269:
  mov rax, [rbp-88]
  push rax
  mov rax, [rbp-80]
  push rax
  mov rdx, rsp
  mov rsi, 2
  mov rdi, [rbp-72]
  call rt_apply
  add rsp, 16
  .L270:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Base_x46_Effect_x46_Fs_x46_fsOpHIOHost_lam265
vuna_Base_x46_Effect_x46_Fs_x46_fsOpHIOHost_lam265:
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
  lea rax, [rip + vuna_Base_x46_Effect_x46_Fs_x46_fsOpHIOHost_lam266]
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
  jne .L271
  mov rsi, [rbp-56]
  mov rdx, [rbp-72]
  mov rdi, [rbp-48]
  mov r11, [rdi]
  call r11
  jmp .L272
  .L271:
  mov rax, [rbp-72]
  push rax
  mov rax, [rbp-56]
  push rax
  mov rdx, rsp
  mov rsi, 2
  mov rdi, [rbp-48]
  call rt_apply
  add rsp, 16
  .L272:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Base_x46_Effect_x46_Fs_x46_fsOpHIOHost_lam264
vuna_Base_x46_Effect_x46_Fs_x46_fsOpHIOHost_lam264:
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
  lea rax, [rip + vuna_Base_x46_Effect_x46_Fs_x46_fsOpHIOHost_lam265]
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
.globl vuna_Base_x46_Effect_x46_Fs_x46_fsOpHIOHost_lam277
vuna_Base_x46_Effect_x46_Fs_x46_fsOpHIOHost_lam277:
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-32], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov qword ptr [rbp-24], rsi
  mov rdi, rsi
  mov rsi, rax
  call rt_m_run_eff
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Base_x46_Effect_x46_Fs_x46_fsOpHIOHost_lam274
vuna_Base_x46_Effect_x46_Fs_x46_fsOpHIOHost_lam274:
  push rbp
  mov rbp, rsp
  sub rsp, 160
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-72], 0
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
  mov rax, rdx
  mov qword ptr [rbp-48], rax
  xor rax, rax
  mov r11, [rbp-32]
  test r11, r11
  setne al
  test rax, rax
  je .L275
  lea rax, [rip + vuna_static_vuna_gv_Base_x46_Effect_x46_Fs_x46_fsFailAt_1]
  lea rax, [rip + vuna_static_vuna_gv_Base_x46_Effect_x46_Fs_x46_fsErrorOfCode_2]
  lea rax, [rip + .Llit_18]
  mov qword ptr [rbp-80], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-88], rax
  mov rdi, [rbp-80]
  mov rsi, rax
  call rt_str_concat
  mov qword ptr [rbp-96], rax
  mov rdi, rax
  mov rsi, [rbp-32]
  call vuna_Base_x46_Effect_x46_Fs_x46_fsErrorOfCode
  mov qword ptr [rbp-104], rax
  mov rdi, rax
  call vuna_Base_x46_Effect_x46_Fs_x46_fsFailAt
  mov qword ptr [rbp-112], rax
  mov rdi, rax
  mov rsi, [rbp-48]
  call rt_m_run_eff
  jmp .L276
  .L275:
  mov rax, [rbp-16]
  mov qword ptr [rbp-120], rax
  mov rax, 0
  mov qword ptr [rbp-128], rax
  call rt_alloc32
  mov qword ptr [rbp-136], rax
  lea rax, [rip + vuna_Base_x46_Effect_x46_Fs_x46_fsOpHIOHost_lam277]
  mov rdx, [rbp-136]
  mov qword ptr [rdx], rax
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-48]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-144], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-152], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-144]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-160], rax
  mov rax, [rbp-120]
  mov rax, [rax+8]
  cmp rax, 2
  jne .L278
  mov rsi, [rbp-128]
  mov rdx, [rbp-160]
  mov rdi, [rbp-120]
  mov r11, [rdi]
  call r11
  jmp .L279
  .L278:
  mov rax, [rbp-160]
  push rax
  mov rax, [rbp-128]
  push rax
  mov rdx, rsp
  mov rsi, 2
  mov rdi, [rbp-120]
  call rt_apply
  add rsp, 16
  .L279:
  .L276:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Base_x46_Effect_x46_Fs_x46_fsOpHIOHost_lam273
vuna_Base_x46_Effect_x46_Fs_x46_fsOpHIOHost_lam273:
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
  lea rax, [rip + vuna_Base_x46_Effect_x46_Fs_x46_fsOpHIOHost_lam274]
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
.globl vuna_Base_x46_Effect_x46_Fs_x46_fsOpHIOHost_lam263
vuna_Base_x46_Effect_x46_Fs_x46_fsOpHIOHost_lam263:
  push rbp
  mov rbp, rsp
  sub rsp, 128
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-128], 0
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-32], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov rax, [rdi+24]
  mov qword ptr [rbp-24], rax
  mov rax, [rdi+32]
  mov rax, [rdi+40]
  mov rax, rsi
  mov qword ptr [rbp-56], rdx
  lea rax, [rip + vuna_static_vuna_Base_x46_Effect_x46_Fs_x46_fsOpHIOHost_lam264_2]
  mov qword ptr [rbp-64], rax
  mov rax, [rip + rt_caf_Base_x46_Effect_x46_Fs_x46_fsHostStatus]
  mov qword ptr [rbp-72], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-80], rax
  lea rax, [rip + vuna_Base_x46_Effect_x46_Fs_x46_fsOpHIOHost_lam273]
  mov rdx, [rbp-80]
  mov qword ptr [rdx], rax
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-16]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-24]
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  mov qword ptr [rbp-88], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-96], rax
  mov rax, [rbp-72]
  mov qword ptr [rbp-104], rax
  mov rax, [rbp-88]
  mov qword ptr [rbp-112], rax
  mov rsi, [rbp-104]
  mov rdx, rax
  mov rdi, [rbp-96]
  mov r11, [rdi]
  call r11
  mov qword ptr [rbp-120], rax
  mov rdi, rax
  mov rsi, [rbp-56]
  call rt_m_run_eff
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Base_x46_Effect_x46_Fs_x46_fsOpHIOHost_lam262
vuna_Base_x46_Effect_x46_Fs_x46_fsOpHIOHost_lam262:
  push rbp
  mov rbp, rsp
  sub rsp, 64
  mov qword ptr [rbp-8], 0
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
  mov rdi, 48
  call rt_alloc_fast
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-56], rax
  lea rax, [rip + vuna_Base_x46_Effect_x46_Fs_x46_fsOpHIOHost_lam263]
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
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Base_x46_Effect_x46_Fs_x46_fsOpHIOHost_lam284
vuna_Base_x46_Effect_x46_Fs_x46_fsOpHIOHost_lam284:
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
  jne .L285
  mov rsi, [rbp-56]
  mov rdi, [rbp-48]
  mov r11, [rdi]
  call r11
  jmp .L286
  .L285:
  sub rsp, 8
  mov rax, [rbp-56]
  push rax
  mov rdx, rsp
  mov rsi, 1
  mov rdi, [rbp-48]
  call rt_apply
  add rsp, 16
  .L286:
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-80], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-88], rax
  mov rax, [rbp-72]
  mov rax, [rax+8]
  cmp rax, 2
  jne .L287
  mov rsi, [rbp-80]
  mov rdx, [rbp-88]
  mov rdi, [rbp-72]
  mov r11, [rdi]
  mov rsp, rbp
  pop rbp
  jmp r11
  .L287:
  mov rax, [rbp-88]
  push rax
  mov rax, [rbp-80]
  push rax
  mov rdx, rsp
  mov rsi, 2
  mov rdi, [rbp-72]
  call rt_apply
  add rsp, 16
  .L288:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Base_x46_Effect_x46_Fs_x46_fsOpHIOHost_lam283
vuna_Base_x46_Effect_x46_Fs_x46_fsOpHIOHost_lam283:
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
  lea rax, [rip + vuna_Base_x46_Effect_x46_Fs_x46_fsOpHIOHost_lam284]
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
  jne .L289
  mov rsi, [rbp-56]
  mov rdx, [rbp-72]
  mov rdi, [rbp-48]
  mov r11, [rdi]
  mov rsp, rbp
  pop rbp
  jmp r11
  .L289:
  mov rax, [rbp-72]
  push rax
  mov rax, [rbp-56]
  push rax
  mov rdx, rsp
  mov rsi, 2
  mov rdi, [rbp-48]
  call rt_apply
  add rsp, 16
  .L290:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Base_x46_Effect_x46_Fs_x46_fsOpHIOHost_lam282
vuna_Base_x46_Effect_x46_Fs_x46_fsOpHIOHost_lam282:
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
  lea rax, [rip + vuna_Base_x46_Effect_x46_Fs_x46_fsOpHIOHost_lam283]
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
.globl vuna_Base_x46_Effect_x46_Fs_x46_fsOpHIOHost_lam292
vuna_Base_x46_Effect_x46_Fs_x46_fsOpHIOHost_lam292:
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
  mov rdi, [rbp-16]
  call rt_try_remove_file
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
.globl vuna_Base_x46_Effect_x46_Fs_x46_fsOpHIOHost_lam291
vuna_Base_x46_Effect_x46_Fs_x46_fsOpHIOHost_lam291:
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-16], rsi
  call rt_alloc32
  mov qword ptr [rbp-24], rax
  lea rax, [rip + vuna_Base_x46_Effect_x46_Fs_x46_fsOpHIOHost_lam292]
  mov rdx, [rbp-24]
  mov qword ptr [rdx], rax
  mov qword ptr [rdx+8], 2
  mov rax, [rbp-16]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Base_x46_Effect_x46_Fs_x46_fsOpHIOHost_lam297
vuna_Base_x46_Effect_x46_Fs_x46_fsOpHIOHost_lam297:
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
  jne .L298
  mov rsi, [rbp-56]
  mov rdi, [rbp-48]
  mov r11, [rdi]
  call r11
  jmp .L299
  .L298:
  sub rsp, 8
  mov rax, [rbp-56]
  push rax
  mov rdx, rsp
  mov rsi, 1
  mov rdi, [rbp-48]
  call rt_apply
  add rsp, 16
  .L299:
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-80], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-88], rax
  mov rax, [rbp-72]
  mov rax, [rax+8]
  cmp rax, 2
  jne .L300
  mov rsi, [rbp-80]
  mov rdx, [rbp-88]
  mov rdi, [rbp-72]
  mov r11, [rdi]
  call r11
  jmp .L301
  .L300:
  mov rax, [rbp-88]
  push rax
  mov rax, [rbp-80]
  push rax
  mov rdx, rsp
  mov rsi, 2
  mov rdi, [rbp-72]
  call rt_apply
  add rsp, 16
  .L301:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Base_x46_Effect_x46_Fs_x46_fsOpHIOHost_lam296
vuna_Base_x46_Effect_x46_Fs_x46_fsOpHIOHost_lam296:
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
  lea rax, [rip + vuna_Base_x46_Effect_x46_Fs_x46_fsOpHIOHost_lam297]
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
  jne .L302
  mov rsi, [rbp-56]
  mov rdx, [rbp-72]
  mov rdi, [rbp-48]
  mov r11, [rdi]
  call r11
  jmp .L303
  .L302:
  mov rax, [rbp-72]
  push rax
  mov rax, [rbp-56]
  push rax
  mov rdx, rsp
  mov rsi, 2
  mov rdi, [rbp-48]
  call rt_apply
  add rsp, 16
  .L303:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Base_x46_Effect_x46_Fs_x46_fsOpHIOHost_lam295
vuna_Base_x46_Effect_x46_Fs_x46_fsOpHIOHost_lam295:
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
  lea rax, [rip + vuna_Base_x46_Effect_x46_Fs_x46_fsOpHIOHost_lam296]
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
.globl vuna_Base_x46_Effect_x46_Fs_x46_fsOpHIOHost_lam308
vuna_Base_x46_Effect_x46_Fs_x46_fsOpHIOHost_lam308:
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-32], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov qword ptr [rbp-24], rsi
  mov rdi, rsi
  mov rsi, rax
  call rt_m_run_eff
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Base_x46_Effect_x46_Fs_x46_fsOpHIOHost_lam305
vuna_Base_x46_Effect_x46_Fs_x46_fsOpHIOHost_lam305:
  push rbp
  mov rbp, rsp
  sub rsp, 160
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-72], 0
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
  mov rax, rdx
  mov qword ptr [rbp-48], rax
  xor rax, rax
  mov r11, [rbp-32]
  test r11, r11
  setne al
  test rax, rax
  je .L306
  lea rax, [rip + vuna_static_vuna_gv_Base_x46_Effect_x46_Fs_x46_fsFailAt_1]
  lea rax, [rip + vuna_static_vuna_gv_Base_x46_Effect_x46_Fs_x46_fsErrorOfCode_2]
  lea rax, [rip + .Llit_19]
  mov qword ptr [rbp-80], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-88], rax
  mov rdi, [rbp-80]
  mov rsi, rax
  call rt_str_concat
  mov qword ptr [rbp-96], rax
  mov rdi, rax
  mov rsi, [rbp-32]
  call vuna_Base_x46_Effect_x46_Fs_x46_fsErrorOfCode
  mov qword ptr [rbp-104], rax
  mov rdi, rax
  call vuna_Base_x46_Effect_x46_Fs_x46_fsFailAt
  mov qword ptr [rbp-112], rax
  mov rdi, rax
  mov rsi, [rbp-48]
  call rt_m_run_eff
  jmp .L307
  .L306:
  mov rax, [rbp-16]
  mov qword ptr [rbp-120], rax
  mov rax, 0
  mov qword ptr [rbp-128], rax
  call rt_alloc32
  mov qword ptr [rbp-136], rax
  lea rax, [rip + vuna_Base_x46_Effect_x46_Fs_x46_fsOpHIOHost_lam308]
  mov rdx, [rbp-136]
  mov qword ptr [rdx], rax
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-48]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-144], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-152], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-144]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-160], rax
  mov rax, [rbp-120]
  mov rax, [rax+8]
  cmp rax, 2
  jne .L309
  mov rsi, [rbp-128]
  mov rdx, [rbp-160]
  mov rdi, [rbp-120]
  mov r11, [rdi]
  call r11
  jmp .L310
  .L309:
  mov rax, [rbp-160]
  push rax
  mov rax, [rbp-128]
  push rax
  mov rdx, rsp
  mov rsi, 2
  mov rdi, [rbp-120]
  call rt_apply
  add rsp, 16
  .L310:
  .L307:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Base_x46_Effect_x46_Fs_x46_fsOpHIOHost_lam304
vuna_Base_x46_Effect_x46_Fs_x46_fsOpHIOHost_lam304:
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
  lea rax, [rip + vuna_Base_x46_Effect_x46_Fs_x46_fsOpHIOHost_lam305]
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
.globl vuna_Base_x46_Effect_x46_Fs_x46_fsOpHIOHost_lam294
vuna_Base_x46_Effect_x46_Fs_x46_fsOpHIOHost_lam294:
  push rbp
  mov rbp, rsp
  sub rsp, 128
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-128], 0
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-32], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov rax, [rdi+24]
  mov qword ptr [rbp-24], rax
  mov rax, [rdi+32]
  mov rax, [rdi+40]
  mov rax, rsi
  mov qword ptr [rbp-56], rdx
  lea rax, [rip + vuna_static_vuna_Base_x46_Effect_x46_Fs_x46_fsOpHIOHost_lam295_2]
  mov qword ptr [rbp-64], rax
  mov rax, [rip + rt_caf_Base_x46_Effect_x46_Fs_x46_fsHostStatus]
  mov qword ptr [rbp-72], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-80], rax
  lea rax, [rip + vuna_Base_x46_Effect_x46_Fs_x46_fsOpHIOHost_lam304]
  mov rdx, [rbp-80]
  mov qword ptr [rdx], rax
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-16]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-24]
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  mov qword ptr [rbp-88], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-96], rax
  mov rax, [rbp-72]
  mov qword ptr [rbp-104], rax
  mov rax, [rbp-88]
  mov qword ptr [rbp-112], rax
  mov rsi, [rbp-104]
  mov rdx, rax
  mov rdi, [rbp-96]
  mov r11, [rdi]
  call r11
  mov qword ptr [rbp-120], rax
  mov rdi, rax
  mov rsi, [rbp-56]
  call rt_m_run_eff
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Base_x46_Effect_x46_Fs_x46_fsOpHIOHost_lam293
vuna_Base_x46_Effect_x46_Fs_x46_fsOpHIOHost_lam293:
  push rbp
  mov rbp, rsp
  sub rsp, 64
  mov qword ptr [rbp-8], 0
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
  mov rdi, 48
  call rt_alloc_fast
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-56], rax
  lea rax, [rip + vuna_Base_x46_Effect_x46_Fs_x46_fsOpHIOHost_lam294]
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
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Base_x46_Effect_x46_Fs_x46_fsOpHIOHost_lam315
vuna_Base_x46_Effect_x46_Fs_x46_fsOpHIOHost_lam315:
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
  jne .L316
  mov rsi, [rbp-56]
  mov rdi, [rbp-48]
  mov r11, [rdi]
  call r11
  jmp .L317
  .L316:
  sub rsp, 8
  mov rax, [rbp-56]
  push rax
  mov rdx, rsp
  mov rsi, 1
  mov rdi, [rbp-48]
  call rt_apply
  add rsp, 16
  .L317:
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-80], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-88], rax
  mov rax, [rbp-72]
  mov rax, [rax+8]
  cmp rax, 2
  jne .L318
  mov rsi, [rbp-80]
  mov rdx, [rbp-88]
  mov rdi, [rbp-72]
  mov r11, [rdi]
  mov rsp, rbp
  pop rbp
  jmp r11
  .L318:
  mov rax, [rbp-88]
  push rax
  mov rax, [rbp-80]
  push rax
  mov rdx, rsp
  mov rsi, 2
  mov rdi, [rbp-72]
  call rt_apply
  add rsp, 16
  .L319:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Base_x46_Effect_x46_Fs_x46_fsOpHIOHost_lam314
vuna_Base_x46_Effect_x46_Fs_x46_fsOpHIOHost_lam314:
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
  lea rax, [rip + vuna_Base_x46_Effect_x46_Fs_x46_fsOpHIOHost_lam315]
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
  jne .L320
  mov rsi, [rbp-56]
  mov rdx, [rbp-72]
  mov rdi, [rbp-48]
  mov r11, [rdi]
  mov rsp, rbp
  pop rbp
  jmp r11
  .L320:
  mov rax, [rbp-72]
  push rax
  mov rax, [rbp-56]
  push rax
  mov rdx, rsp
  mov rsi, 2
  mov rdi, [rbp-48]
  call rt_apply
  add rsp, 16
  .L321:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Base_x46_Effect_x46_Fs_x46_fsOpHIOHost_lam313
vuna_Base_x46_Effect_x46_Fs_x46_fsOpHIOHost_lam313:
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
  lea rax, [rip + vuna_Base_x46_Effect_x46_Fs_x46_fsOpHIOHost_lam314]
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
.globl vuna_Base_x46_Effect_x46_Fs_x46_fsOpHIOHost_lam323
vuna_Base_x46_Effect_x46_Fs_x46_fsOpHIOHost_lam323:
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
  mov rdi, [rbp-16]
  call rt_try_remove_tree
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
.globl vuna_Base_x46_Effect_x46_Fs_x46_fsOpHIOHost_lam322
vuna_Base_x46_Effect_x46_Fs_x46_fsOpHIOHost_lam322:
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-16], rsi
  call rt_alloc32
  mov qword ptr [rbp-24], rax
  lea rax, [rip + vuna_Base_x46_Effect_x46_Fs_x46_fsOpHIOHost_lam323]
  mov rdx, [rbp-24]
  mov qword ptr [rdx], rax
  mov qword ptr [rdx+8], 2
  mov rax, [rbp-16]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Base_x46_Effect_x46_Fs_x46_fsOpHIOHost_lam328
vuna_Base_x46_Effect_x46_Fs_x46_fsOpHIOHost_lam328:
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
  jne .L329
  mov rsi, [rbp-56]
  mov rdi, [rbp-48]
  mov r11, [rdi]
  call r11
  jmp .L330
  .L329:
  sub rsp, 8
  mov rax, [rbp-56]
  push rax
  mov rdx, rsp
  mov rsi, 1
  mov rdi, [rbp-48]
  call rt_apply
  add rsp, 16
  .L330:
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-80], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-88], rax
  mov rax, [rbp-72]
  mov rax, [rax+8]
  cmp rax, 2
  jne .L331
  mov rsi, [rbp-80]
  mov rdx, [rbp-88]
  mov rdi, [rbp-72]
  mov r11, [rdi]
  call r11
  jmp .L332
  .L331:
  mov rax, [rbp-88]
  push rax
  mov rax, [rbp-80]
  push rax
  mov rdx, rsp
  mov rsi, 2
  mov rdi, [rbp-72]
  call rt_apply
  add rsp, 16
  .L332:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Base_x46_Effect_x46_Fs_x46_fsOpHIOHost_lam327
vuna_Base_x46_Effect_x46_Fs_x46_fsOpHIOHost_lam327:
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
  lea rax, [rip + vuna_Base_x46_Effect_x46_Fs_x46_fsOpHIOHost_lam328]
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
  jne .L333
  mov rsi, [rbp-56]
  mov rdx, [rbp-72]
  mov rdi, [rbp-48]
  mov r11, [rdi]
  call r11
  jmp .L334
  .L333:
  mov rax, [rbp-72]
  push rax
  mov rax, [rbp-56]
  push rax
  mov rdx, rsp
  mov rsi, 2
  mov rdi, [rbp-48]
  call rt_apply
  add rsp, 16
  .L334:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Base_x46_Effect_x46_Fs_x46_fsOpHIOHost_lam326
vuna_Base_x46_Effect_x46_Fs_x46_fsOpHIOHost_lam326:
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
  lea rax, [rip + vuna_Base_x46_Effect_x46_Fs_x46_fsOpHIOHost_lam327]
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
.globl vuna_Base_x46_Effect_x46_Fs_x46_fsOpHIOHost_lam339
vuna_Base_x46_Effect_x46_Fs_x46_fsOpHIOHost_lam339:
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-32], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov qword ptr [rbp-24], rsi
  mov rdi, rsi
  mov rsi, rax
  call rt_m_run_eff
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Base_x46_Effect_x46_Fs_x46_fsOpHIOHost_lam336
vuna_Base_x46_Effect_x46_Fs_x46_fsOpHIOHost_lam336:
  push rbp
  mov rbp, rsp
  sub rsp, 160
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-72], 0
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
  mov rax, rdx
  mov qword ptr [rbp-48], rax
  xor rax, rax
  mov r11, [rbp-32]
  test r11, r11
  setne al
  test rax, rax
  je .L337
  lea rax, [rip + vuna_static_vuna_gv_Base_x46_Effect_x46_Fs_x46_fsFailAt_1]
  lea rax, [rip + vuna_static_vuna_gv_Base_x46_Effect_x46_Fs_x46_fsErrorOfCode_2]
  lea rax, [rip + .Llit_20]
  mov qword ptr [rbp-80], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-88], rax
  mov rdi, [rbp-80]
  mov rsi, rax
  call rt_str_concat
  mov qword ptr [rbp-96], rax
  mov rdi, rax
  mov rsi, [rbp-32]
  call vuna_Base_x46_Effect_x46_Fs_x46_fsErrorOfCode
  mov qword ptr [rbp-104], rax
  mov rdi, rax
  call vuna_Base_x46_Effect_x46_Fs_x46_fsFailAt
  mov qword ptr [rbp-112], rax
  mov rdi, rax
  mov rsi, [rbp-48]
  call rt_m_run_eff
  jmp .L338
  .L337:
  mov rax, [rbp-16]
  mov qword ptr [rbp-120], rax
  mov rax, 0
  mov qword ptr [rbp-128], rax
  call rt_alloc32
  mov qword ptr [rbp-136], rax
  lea rax, [rip + vuna_Base_x46_Effect_x46_Fs_x46_fsOpHIOHost_lam339]
  mov rdx, [rbp-136]
  mov qword ptr [rdx], rax
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-48]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-144], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-152], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-144]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-160], rax
  mov rax, [rbp-120]
  mov rax, [rax+8]
  cmp rax, 2
  jne .L340
  mov rsi, [rbp-128]
  mov rdx, [rbp-160]
  mov rdi, [rbp-120]
  mov r11, [rdi]
  call r11
  jmp .L341
  .L340:
  mov rax, [rbp-160]
  push rax
  mov rax, [rbp-128]
  push rax
  mov rdx, rsp
  mov rsi, 2
  mov rdi, [rbp-120]
  call rt_apply
  add rsp, 16
  .L341:
  .L338:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Base_x46_Effect_x46_Fs_x46_fsOpHIOHost_lam335
vuna_Base_x46_Effect_x46_Fs_x46_fsOpHIOHost_lam335:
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
  lea rax, [rip + vuna_Base_x46_Effect_x46_Fs_x46_fsOpHIOHost_lam336]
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
.globl vuna_Base_x46_Effect_x46_Fs_x46_fsOpHIOHost_lam325
vuna_Base_x46_Effect_x46_Fs_x46_fsOpHIOHost_lam325:
  push rbp
  mov rbp, rsp
  sub rsp, 128
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-128], 0
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-32], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov rax, [rdi+24]
  mov qword ptr [rbp-24], rax
  mov rax, [rdi+32]
  mov rax, [rdi+40]
  mov rax, rsi
  mov qword ptr [rbp-56], rdx
  lea rax, [rip + vuna_static_vuna_Base_x46_Effect_x46_Fs_x46_fsOpHIOHost_lam326_2]
  mov qword ptr [rbp-64], rax
  mov rax, [rip + rt_caf_Base_x46_Effect_x46_Fs_x46_fsHostStatus]
  mov qword ptr [rbp-72], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-80], rax
  lea rax, [rip + vuna_Base_x46_Effect_x46_Fs_x46_fsOpHIOHost_lam335]
  mov rdx, [rbp-80]
  mov qword ptr [rdx], rax
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-16]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-24]
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  mov qword ptr [rbp-88], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-96], rax
  mov rax, [rbp-72]
  mov qword ptr [rbp-104], rax
  mov rax, [rbp-88]
  mov qword ptr [rbp-112], rax
  mov rsi, [rbp-104]
  mov rdx, rax
  mov rdi, [rbp-96]
  mov r11, [rdi]
  call r11
  mov qword ptr [rbp-120], rax
  mov rdi, rax
  mov rsi, [rbp-56]
  call rt_m_run_eff
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Base_x46_Effect_x46_Fs_x46_fsOpHIOHost_lam324
vuna_Base_x46_Effect_x46_Fs_x46_fsOpHIOHost_lam324:
  push rbp
  mov rbp, rsp
  sub rsp, 64
  mov qword ptr [rbp-8], 0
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
  mov rdi, 48
  call rt_alloc_fast
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-56], rax
  lea rax, [rip + vuna_Base_x46_Effect_x46_Fs_x46_fsOpHIOHost_lam325]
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
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Base_x46_Effect_x46_Fs_x46_fsOpHIOHost_lam346
vuna_Base_x46_Effect_x46_Fs_x46_fsOpHIOHost_lam346:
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
  jne .L347
  mov rsi, [rbp-56]
  mov rdi, [rbp-48]
  mov r11, [rdi]
  call r11
  jmp .L348
  .L347:
  sub rsp, 8
  mov rax, [rbp-56]
  push rax
  mov rdx, rsp
  mov rsi, 1
  mov rdi, [rbp-48]
  call rt_apply
  add rsp, 16
  .L348:
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-80], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-88], rax
  mov rax, [rbp-72]
  mov rax, [rax+8]
  cmp rax, 2
  jne .L349
  mov rsi, [rbp-80]
  mov rdx, [rbp-88]
  mov rdi, [rbp-72]
  mov r11, [rdi]
  mov rsp, rbp
  pop rbp
  jmp r11
  .L349:
  mov rax, [rbp-88]
  push rax
  mov rax, [rbp-80]
  push rax
  mov rdx, rsp
  mov rsi, 2
  mov rdi, [rbp-72]
  call rt_apply
  add rsp, 16
  .L350:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Base_x46_Effect_x46_Fs_x46_fsOpHIOHost_lam345
vuna_Base_x46_Effect_x46_Fs_x46_fsOpHIOHost_lam345:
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
  lea rax, [rip + vuna_Base_x46_Effect_x46_Fs_x46_fsOpHIOHost_lam346]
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
  jne .L351
  mov rsi, [rbp-56]
  mov rdx, [rbp-72]
  mov rdi, [rbp-48]
  mov r11, [rdi]
  mov rsp, rbp
  pop rbp
  jmp r11
  .L351:
  mov rax, [rbp-72]
  push rax
  mov rax, [rbp-56]
  push rax
  mov rdx, rsp
  mov rsi, 2
  mov rdi, [rbp-48]
  call rt_apply
  add rsp, 16
  .L352:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Base_x46_Effect_x46_Fs_x46_fsOpHIOHost_lam344
vuna_Base_x46_Effect_x46_Fs_x46_fsOpHIOHost_lam344:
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
  lea rax, [rip + vuna_Base_x46_Effect_x46_Fs_x46_fsOpHIOHost_lam345]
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
.globl vuna_Base_x46_Effect_x46_Fs_x46_fsOpHIOHost_lam354
vuna_Base_x46_Effect_x46_Fs_x46_fsOpHIOHost_lam354:
  push rbp
  mov rbp, rsp
  sub rsp, 64
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-32], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov rax, [rdi+24]
  mov qword ptr [rbp-24], rax
  mov rax, rsi
  mov qword ptr [rbp-48], rdx
  mov rdi, [rbp-16]
  mov rsi, [rbp-24]
  call rt_try_rename
  mov qword ptr [rbp-56], rax
  call rt_alloc32
  mov qword ptr [rbp-64], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-48]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-56]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Base_x46_Effect_x46_Fs_x46_fsOpHIOHost_lam353
vuna_Base_x46_Effect_x46_Fs_x46_fsOpHIOHost_lam353:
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
  lea rax, [rip + vuna_Base_x46_Effect_x46_Fs_x46_fsOpHIOHost_lam354]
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
.globl vuna_Base_x46_Effect_x46_Fs_x46_fsOpHIOHost_lam359
vuna_Base_x46_Effect_x46_Fs_x46_fsOpHIOHost_lam359:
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
  jne .L360
  mov rsi, [rbp-56]
  mov rdi, [rbp-48]
  mov r11, [rdi]
  call r11
  jmp .L361
  .L360:
  sub rsp, 8
  mov rax, [rbp-56]
  push rax
  mov rdx, rsp
  mov rsi, 1
  mov rdi, [rbp-48]
  call rt_apply
  add rsp, 16
  .L361:
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-80], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-88], rax
  mov rax, [rbp-72]
  mov rax, [rax+8]
  cmp rax, 2
  jne .L362
  mov rsi, [rbp-80]
  mov rdx, [rbp-88]
  mov rdi, [rbp-72]
  mov r11, [rdi]
  call r11
  jmp .L363
  .L362:
  mov rax, [rbp-88]
  push rax
  mov rax, [rbp-80]
  push rax
  mov rdx, rsp
  mov rsi, 2
  mov rdi, [rbp-72]
  call rt_apply
  add rsp, 16
  .L363:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Base_x46_Effect_x46_Fs_x46_fsOpHIOHost_lam358
vuna_Base_x46_Effect_x46_Fs_x46_fsOpHIOHost_lam358:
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
  lea rax, [rip + vuna_Base_x46_Effect_x46_Fs_x46_fsOpHIOHost_lam359]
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
  jne .L364
  mov rsi, [rbp-56]
  mov rdx, [rbp-72]
  mov rdi, [rbp-48]
  mov r11, [rdi]
  call r11
  jmp .L365
  .L364:
  mov rax, [rbp-72]
  push rax
  mov rax, [rbp-56]
  push rax
  mov rdx, rsp
  mov rsi, 2
  mov rdi, [rbp-48]
  call rt_apply
  add rsp, 16
  .L365:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Base_x46_Effect_x46_Fs_x46_fsOpHIOHost_lam357
vuna_Base_x46_Effect_x46_Fs_x46_fsOpHIOHost_lam357:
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
  lea rax, [rip + vuna_Base_x46_Effect_x46_Fs_x46_fsOpHIOHost_lam358]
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
.globl vuna_Base_x46_Effect_x46_Fs_x46_fsOpHIOHost_lam370
vuna_Base_x46_Effect_x46_Fs_x46_fsOpHIOHost_lam370:
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-32], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov qword ptr [rbp-24], rsi
  mov rdi, rsi
  mov rsi, rax
  call rt_m_run_eff
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Base_x46_Effect_x46_Fs_x46_fsOpHIOHost_lam367
vuna_Base_x46_Effect_x46_Fs_x46_fsOpHIOHost_lam367:
  push rbp
  mov rbp, rsp
  sub rsp, 160
  mov qword ptr [rbp-8], 0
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
  mov rax, rdx
  mov qword ptr [rbp-56], rax
  xor rax, rax
  mov r11, [rbp-40]
  test r11, r11
  setne al
  test rax, rax
  je .L368
  lea rax, [rip + vuna_static_vuna_gv_Base_x46_Effect_x46_Fs_x46_fsFailAt_1]
  lea rax, [rip + vuna_static_vuna_gv_Base_x46_Effect_x46_Fs_x46_fsErrorOfCode_2]
  lea rax, [rip + .Llit_21]
  mov qword ptr [rbp-88], rax
  mov rsi, [rbp-24]
  mov rdi, rax
  call rt_str_concat
  mov qword ptr [rbp-88], rax
  lea rax, [rip + .Llit_22]
  mov rsi, rax
  mov rdi, [rbp-88]
  call rt_str_concat
  mov qword ptr [rbp-88], rax
  mov rsi, [rbp-32]
  mov rdi, rax
  call rt_str_concat
  mov qword ptr [rbp-88], rax
  mov qword ptr [rbp-96], rax
  mov rdi, rax
  mov rsi, [rbp-40]
  call vuna_Base_x46_Effect_x46_Fs_x46_fsErrorOfCode
  mov qword ptr [rbp-104], rax
  mov rdi, rax
  call vuna_Base_x46_Effect_x46_Fs_x46_fsFailAt
  mov qword ptr [rbp-112], rax
  mov rdi, rax
  mov rsi, [rbp-56]
  call rt_m_run_eff
  jmp .L369
  .L368:
  mov rax, [rbp-16]
  mov qword ptr [rbp-120], rax
  mov rax, 0
  mov qword ptr [rbp-128], rax
  call rt_alloc32
  mov qword ptr [rbp-136], rax
  lea rax, [rip + vuna_Base_x46_Effect_x46_Fs_x46_fsOpHIOHost_lam370]
  mov rdx, [rbp-136]
  mov qword ptr [rdx], rax
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-56]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-144], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-152], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-144]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-160], rax
  mov rax, [rbp-120]
  mov rax, [rax+8]
  cmp rax, 2
  jne .L371
  mov rsi, [rbp-128]
  mov rdx, [rbp-160]
  mov rdi, [rbp-120]
  mov r11, [rdi]
  call r11
  jmp .L372
  .L371:
  mov rax, [rbp-160]
  push rax
  mov rax, [rbp-128]
  push rax
  mov rdx, rsp
  mov rsi, 2
  mov rdi, [rbp-120]
  call rt_apply
  add rsp, 16
  .L372:
  .L369:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Base_x46_Effect_x46_Fs_x46_fsOpHIOHost_lam366
vuna_Base_x46_Effect_x46_Fs_x46_fsOpHIOHost_lam366:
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
  lea rax, [rip + vuna_Base_x46_Effect_x46_Fs_x46_fsOpHIOHost_lam367]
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
.globl vuna_Base_x46_Effect_x46_Fs_x46_fsOpHIOHost_lam356
vuna_Base_x46_Effect_x46_Fs_x46_fsOpHIOHost_lam356:
  push rbp
  mov rbp, rsp
  sub rsp, 128
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-40], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov rax, [rdi+24]
  mov qword ptr [rbp-24], rax
  mov rax, [rdi+32]
  mov qword ptr [rbp-32], rax
  mov rax, [rdi+40]
  mov rax, [rdi+48]
  mov rax, rsi
  mov qword ptr [rbp-64], rdx
  lea rax, [rip + vuna_static_vuna_Base_x46_Effect_x46_Fs_x46_fsOpHIOHost_lam357_2]
  mov qword ptr [rbp-72], rax
  mov rax, [rip + rt_caf_Base_x46_Effect_x46_Fs_x46_fsHostStatus]
  mov qword ptr [rbp-80], rax
  mov rdi, 40
  call rt_alloc_fast
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-88], rax
  lea rax, [rip + vuna_Base_x46_Effect_x46_Fs_x46_fsOpHIOHost_lam366]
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
  mov rax, [rbp-72]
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
  mov rdi, rax
  mov rsi, [rbp-64]
  call rt_m_run_eff
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Base_x46_Effect_x46_Fs_x46_fsOpHIOHost_lam355
vuna_Base_x46_Effect_x46_Fs_x46_fsOpHIOHost_lam355:
  push rbp
  mov rbp, rsp
  sub rsp, 64
  mov qword ptr [rbp-8], 0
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
  mov rdi, 56
  call rt_alloc_fast
  mov qword ptr [rbp-64], rax
  lea rax, [rip + vuna_Base_x46_Effect_x46_Fs_x46_fsOpHIOHost_lam356]
  mov rdx, [rbp-64]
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
.globl vuna_Base_x46_Effect_x46_Fs_x46_fsOpHIOHost_lam377
vuna_Base_x46_Effect_x46_Fs_x46_fsOpHIOHost_lam377:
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
  jne .L378
  mov rsi, [rbp-56]
  mov rdi, [rbp-48]
  mov r11, [rdi]
  call r11
  jmp .L379
  .L378:
  sub rsp, 8
  mov rax, [rbp-56]
  push rax
  mov rdx, rsp
  mov rsi, 1
  mov rdi, [rbp-48]
  call rt_apply
  add rsp, 16
  .L379:
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-80], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-88], rax
  mov rax, [rbp-72]
  mov rax, [rax+8]
  cmp rax, 2
  jne .L380
  mov rsi, [rbp-80]
  mov rdx, [rbp-88]
  mov rdi, [rbp-72]
  mov r11, [rdi]
  mov rsp, rbp
  pop rbp
  jmp r11
  .L380:
  mov rax, [rbp-88]
  push rax
  mov rax, [rbp-80]
  push rax
  mov rdx, rsp
  mov rsi, 2
  mov rdi, [rbp-72]
  call rt_apply
  add rsp, 16
  .L381:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Base_x46_Effect_x46_Fs_x46_fsOpHIOHost_lam376
vuna_Base_x46_Effect_x46_Fs_x46_fsOpHIOHost_lam376:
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
  lea rax, [rip + vuna_Base_x46_Effect_x46_Fs_x46_fsOpHIOHost_lam377]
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
  jne .L382
  mov rsi, [rbp-56]
  mov rdx, [rbp-72]
  mov rdi, [rbp-48]
  mov r11, [rdi]
  mov rsp, rbp
  pop rbp
  jmp r11
  .L382:
  mov rax, [rbp-72]
  push rax
  mov rax, [rbp-56]
  push rax
  mov rdx, rsp
  mov rsi, 2
  mov rdi, [rbp-48]
  call rt_apply
  add rsp, 16
  .L383:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Base_x46_Effect_x46_Fs_x46_fsOpHIOHost_lam375
vuna_Base_x46_Effect_x46_Fs_x46_fsOpHIOHost_lam375:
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
  lea rax, [rip + vuna_Base_x46_Effect_x46_Fs_x46_fsOpHIOHost_lam376]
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
.globl vuna_Base_x46_Effect_x46_Fs_x46_fsOpHIOHost_lam385
vuna_Base_x46_Effect_x46_Fs_x46_fsOpHIOHost_lam385:
  push rbp
  mov rbp, rsp
  sub rsp, 64
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-32], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov rax, [rdi+24]
  mov qword ptr [rbp-24], rax
  mov rax, rsi
  mov qword ptr [rbp-48], rdx
  mov rdi, [rbp-16]
  mov rsi, [rbp-24]
  call rt_try_symlink
  mov qword ptr [rbp-56], rax
  call rt_alloc32
  mov qword ptr [rbp-64], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-48]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-56]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Base_x46_Effect_x46_Fs_x46_fsOpHIOHost_lam384
vuna_Base_x46_Effect_x46_Fs_x46_fsOpHIOHost_lam384:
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
  lea rax, [rip + vuna_Base_x46_Effect_x46_Fs_x46_fsOpHIOHost_lam385]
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
.globl vuna_Base_x46_Effect_x46_Fs_x46_fsOpHIOHost_lam390
vuna_Base_x46_Effect_x46_Fs_x46_fsOpHIOHost_lam390:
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
  jne .L391
  mov rsi, [rbp-56]
  mov rdi, [rbp-48]
  mov r11, [rdi]
  call r11
  jmp .L392
  .L391:
  sub rsp, 8
  mov rax, [rbp-56]
  push rax
  mov rdx, rsp
  mov rsi, 1
  mov rdi, [rbp-48]
  call rt_apply
  add rsp, 16
  .L392:
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-80], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-88], rax
  mov rax, [rbp-72]
  mov rax, [rax+8]
  cmp rax, 2
  jne .L393
  mov rsi, [rbp-80]
  mov rdx, [rbp-88]
  mov rdi, [rbp-72]
  mov r11, [rdi]
  call r11
  jmp .L394
  .L393:
  mov rax, [rbp-88]
  push rax
  mov rax, [rbp-80]
  push rax
  mov rdx, rsp
  mov rsi, 2
  mov rdi, [rbp-72]
  call rt_apply
  add rsp, 16
  .L394:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Base_x46_Effect_x46_Fs_x46_fsOpHIOHost_lam389
vuna_Base_x46_Effect_x46_Fs_x46_fsOpHIOHost_lam389:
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
  lea rax, [rip + vuna_Base_x46_Effect_x46_Fs_x46_fsOpHIOHost_lam390]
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
  jne .L395
  mov rsi, [rbp-56]
  mov rdx, [rbp-72]
  mov rdi, [rbp-48]
  mov r11, [rdi]
  call r11
  jmp .L396
  .L395:
  mov rax, [rbp-72]
  push rax
  mov rax, [rbp-56]
  push rax
  mov rdx, rsp
  mov rsi, 2
  mov rdi, [rbp-48]
  call rt_apply
  add rsp, 16
  .L396:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Base_x46_Effect_x46_Fs_x46_fsOpHIOHost_lam388
vuna_Base_x46_Effect_x46_Fs_x46_fsOpHIOHost_lam388:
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
  lea rax, [rip + vuna_Base_x46_Effect_x46_Fs_x46_fsOpHIOHost_lam389]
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
.globl vuna_Base_x46_Effect_x46_Fs_x46_fsOpHIOHost_lam401
vuna_Base_x46_Effect_x46_Fs_x46_fsOpHIOHost_lam401:
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-32], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov qword ptr [rbp-24], rsi
  mov rdi, rsi
  mov rsi, rax
  call rt_m_run_eff
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Base_x46_Effect_x46_Fs_x46_fsOpHIOHost_lam398
vuna_Base_x46_Effect_x46_Fs_x46_fsOpHIOHost_lam398:
  push rbp
  mov rbp, rsp
  sub rsp, 160
  mov qword ptr [rbp-8], 0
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
  mov rax, rdx
  mov qword ptr [rbp-56], rax
  xor rax, rax
  mov r11, [rbp-40]
  test r11, r11
  setne al
  test rax, rax
  je .L399
  lea rax, [rip + vuna_static_vuna_gv_Base_x46_Effect_x46_Fs_x46_fsFailAt_1]
  lea rax, [rip + vuna_static_vuna_gv_Base_x46_Effect_x46_Fs_x46_fsErrorOfCode_2]
  lea rax, [rip + .Llit_23]
  mov qword ptr [rbp-88], rax
  mov rsi, [rbp-24]
  mov rdi, rax
  call rt_str_concat
  mov qword ptr [rbp-88], rax
  lea rax, [rip + .Llit_22]
  mov rsi, rax
  mov rdi, [rbp-88]
  call rt_str_concat
  mov qword ptr [rbp-88], rax
  mov rsi, [rbp-32]
  mov rdi, rax
  call rt_str_concat
  mov qword ptr [rbp-88], rax
  mov qword ptr [rbp-96], rax
  mov rdi, rax
  mov rsi, [rbp-40]
  call vuna_Base_x46_Effect_x46_Fs_x46_fsErrorOfCode
  mov qword ptr [rbp-104], rax
  mov rdi, rax
  call vuna_Base_x46_Effect_x46_Fs_x46_fsFailAt
  mov qword ptr [rbp-112], rax
  mov rdi, rax
  mov rsi, [rbp-56]
  call rt_m_run_eff
  jmp .L400
  .L399:
  mov rax, [rbp-16]
  mov qword ptr [rbp-120], rax
  mov rax, 0
  mov qword ptr [rbp-128], rax
  call rt_alloc32
  mov qword ptr [rbp-136], rax
  lea rax, [rip + vuna_Base_x46_Effect_x46_Fs_x46_fsOpHIOHost_lam401]
  mov rdx, [rbp-136]
  mov qword ptr [rdx], rax
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-56]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-144], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-152], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-144]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-160], rax
  mov rax, [rbp-120]
  mov rax, [rax+8]
  cmp rax, 2
  jne .L402
  mov rsi, [rbp-128]
  mov rdx, [rbp-160]
  mov rdi, [rbp-120]
  mov r11, [rdi]
  call r11
  jmp .L403
  .L402:
  mov rax, [rbp-160]
  push rax
  mov rax, [rbp-128]
  push rax
  mov rdx, rsp
  mov rsi, 2
  mov rdi, [rbp-120]
  call rt_apply
  add rsp, 16
  .L403:
  .L400:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Base_x46_Effect_x46_Fs_x46_fsOpHIOHost_lam397
vuna_Base_x46_Effect_x46_Fs_x46_fsOpHIOHost_lam397:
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
  lea rax, [rip + vuna_Base_x46_Effect_x46_Fs_x46_fsOpHIOHost_lam398]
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
.globl vuna_Base_x46_Effect_x46_Fs_x46_fsOpHIOHost_lam387
vuna_Base_x46_Effect_x46_Fs_x46_fsOpHIOHost_lam387:
  push rbp
  mov rbp, rsp
  sub rsp, 128
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-40], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov rax, [rdi+24]
  mov qword ptr [rbp-24], rax
  mov rax, [rdi+32]
  mov qword ptr [rbp-32], rax
  mov rax, [rdi+40]
  mov rax, [rdi+48]
  mov rax, rsi
  mov qword ptr [rbp-64], rdx
  lea rax, [rip + vuna_static_vuna_Base_x46_Effect_x46_Fs_x46_fsOpHIOHost_lam388_2]
  mov qword ptr [rbp-72], rax
  mov rax, [rip + rt_caf_Base_x46_Effect_x46_Fs_x46_fsHostStatus]
  mov qword ptr [rbp-80], rax
  mov rdi, 40
  call rt_alloc_fast
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-88], rax
  lea rax, [rip + vuna_Base_x46_Effect_x46_Fs_x46_fsOpHIOHost_lam397]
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
  mov rax, [rbp-72]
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
  mov rdi, rax
  mov rsi, [rbp-64]
  call rt_m_run_eff
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Base_x46_Effect_x46_Fs_x46_fsOpHIOHost_lam386
vuna_Base_x46_Effect_x46_Fs_x46_fsOpHIOHost_lam386:
  push rbp
  mov rbp, rsp
  sub rsp, 64
  mov qword ptr [rbp-8], 0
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
  mov rdi, 56
  call rt_alloc_fast
  mov qword ptr [rbp-64], rax
  lea rax, [rip + vuna_Base_x46_Effect_x46_Fs_x46_fsOpHIOHost_lam387]
  mov rdx, [rbp-64]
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
.globl vuna_Base_x46_Effect_x46_Fs_x46_fsOpHIOHost_lam408
vuna_Base_x46_Effect_x46_Fs_x46_fsOpHIOHost_lam408:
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
  jne .L409
  mov rsi, [rbp-56]
  mov rdi, [rbp-48]
  mov r11, [rdi]
  call r11
  jmp .L410
  .L409:
  sub rsp, 8
  mov rax, [rbp-56]
  push rax
  mov rdx, rsp
  mov rsi, 1
  mov rdi, [rbp-48]
  call rt_apply
  add rsp, 16
  .L410:
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-80], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-88], rax
  mov rax, [rbp-72]
  mov rax, [rax+8]
  cmp rax, 2
  jne .L411
  mov rsi, [rbp-80]
  mov rdx, [rbp-88]
  mov rdi, [rbp-72]
  mov r11, [rdi]
  mov rsp, rbp
  pop rbp
  jmp r11
  .L411:
  mov rax, [rbp-88]
  push rax
  mov rax, [rbp-80]
  push rax
  mov rdx, rsp
  mov rsi, 2
  mov rdi, [rbp-72]
  call rt_apply
  add rsp, 16
  .L412:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Base_x46_Effect_x46_Fs_x46_fsOpHIOHost_lam407
vuna_Base_x46_Effect_x46_Fs_x46_fsOpHIOHost_lam407:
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
  lea rax, [rip + vuna_Base_x46_Effect_x46_Fs_x46_fsOpHIOHost_lam408]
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
  jne .L413
  mov rsi, [rbp-56]
  mov rdx, [rbp-72]
  mov rdi, [rbp-48]
  mov r11, [rdi]
  mov rsp, rbp
  pop rbp
  jmp r11
  .L413:
  mov rax, [rbp-72]
  push rax
  mov rax, [rbp-56]
  push rax
  mov rdx, rsp
  mov rsi, 2
  mov rdi, [rbp-48]
  call rt_apply
  add rsp, 16
  .L414:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Base_x46_Effect_x46_Fs_x46_fsOpHIOHost_lam406
vuna_Base_x46_Effect_x46_Fs_x46_fsOpHIOHost_lam406:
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
  lea rax, [rip + vuna_Base_x46_Effect_x46_Fs_x46_fsOpHIOHost_lam407]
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
.globl vuna_Base_x46_Effect_x46_Fs_x46_fsOpHIOHost_lam416
vuna_Base_x46_Effect_x46_Fs_x46_fsOpHIOHost_lam416:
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
  mov rdi, [rbp-16]
  call rt_try_make_dir_excl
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
.globl vuna_Base_x46_Effect_x46_Fs_x46_fsOpHIOHost_lam415
vuna_Base_x46_Effect_x46_Fs_x46_fsOpHIOHost_lam415:
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-16], rsi
  call rt_alloc32
  mov qword ptr [rbp-24], rax
  lea rax, [rip + vuna_Base_x46_Effect_x46_Fs_x46_fsOpHIOHost_lam416]
  mov rdx, [rbp-24]
  mov qword ptr [rdx], rax
  mov qword ptr [rdx+8], 2
  mov rax, [rbp-16]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Base_x46_Effect_x46_Fs_x46_fsOpHIOHost_lam421
vuna_Base_x46_Effect_x46_Fs_x46_fsOpHIOHost_lam421:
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
  jne .L422
  mov rsi, [rbp-56]
  mov rdi, [rbp-48]
  mov r11, [rdi]
  call r11
  jmp .L423
  .L422:
  sub rsp, 8
  mov rax, [rbp-56]
  push rax
  mov rdx, rsp
  mov rsi, 1
  mov rdi, [rbp-48]
  call rt_apply
  add rsp, 16
  .L423:
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-80], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-88], rax
  mov rax, [rbp-72]
  mov rax, [rax+8]
  cmp rax, 2
  jne .L424
  mov rsi, [rbp-80]
  mov rdx, [rbp-88]
  mov rdi, [rbp-72]
  mov r11, [rdi]
  call r11
  jmp .L425
  .L424:
  mov rax, [rbp-88]
  push rax
  mov rax, [rbp-80]
  push rax
  mov rdx, rsp
  mov rsi, 2
  mov rdi, [rbp-72]
  call rt_apply
  add rsp, 16
  .L425:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Base_x46_Effect_x46_Fs_x46_fsOpHIOHost_lam420
vuna_Base_x46_Effect_x46_Fs_x46_fsOpHIOHost_lam420:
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
  lea rax, [rip + vuna_Base_x46_Effect_x46_Fs_x46_fsOpHIOHost_lam421]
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
  jne .L426
  mov rsi, [rbp-56]
  mov rdx, [rbp-72]
  mov rdi, [rbp-48]
  mov r11, [rdi]
  call r11
  jmp .L427
  .L426:
  mov rax, [rbp-72]
  push rax
  mov rax, [rbp-56]
  push rax
  mov rdx, rsp
  mov rsi, 2
  mov rdi, [rbp-48]
  call rt_apply
  add rsp, 16
  .L427:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Base_x46_Effect_x46_Fs_x46_fsOpHIOHost_lam419
vuna_Base_x46_Effect_x46_Fs_x46_fsOpHIOHost_lam419:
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
  lea rax, [rip + vuna_Base_x46_Effect_x46_Fs_x46_fsOpHIOHost_lam420]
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
.globl vuna_Base_x46_Effect_x46_Fs_x46_fsOpHIOHost_lam432
vuna_Base_x46_Effect_x46_Fs_x46_fsOpHIOHost_lam432:
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-32], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov qword ptr [rbp-24], rsi
  mov rdi, rsi
  mov rsi, rax
  call rt_m_run_eff
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Base_x46_Effect_x46_Fs_x46_fsOpHIOHost_lam437
vuna_Base_x46_Effect_x46_Fs_x46_fsOpHIOHost_lam437:
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-32], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov qword ptr [rbp-24], rsi
  mov rdi, rsi
  mov rsi, rax
  call rt_m_run_eff
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_gv_Base_x46_Effect_x46_Fs_x46_fsFailAt
vuna_gv_Base_x46_Effect_x46_Fs_x46_fsFailAt:
  mov rdi, rsi
  jmp vuna_Base_x46_Effect_x46_Fs_x46_fsFailAt
.globl vuna_gv_Base_x46_Effect_x46_Fs_x46_fsErrorOfCode
vuna_gv_Base_x46_Effect_x46_Fs_x46_fsErrorOfCode:
  mov rdi, rsi
  mov rsi, rdx
  jmp vuna_Base_x46_Effect_x46_Fs_x46_fsErrorOfCode
.globl vuna_Base_x46_Effect_x46_Fs_x46_fsOpHIOHost_lam429
vuna_Base_x46_Effect_x46_Fs_x46_fsOpHIOHost_lam429:
  push rbp
  mov rbp, rsp
  sub rsp, 224
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-224], 0
  mov qword ptr [rbp-176], 0
  mov qword ptr [rbp-168], 0
  mov qword ptr [rbp-112], 0
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-40], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov rax, [rdi+24]
  mov qword ptr [rbp-24], rax
  mov rax, [rdi+32]
  mov qword ptr [rbp-32], rax
  mov rax, rsi
  mov rax, rdx
  mov qword ptr [rbp-48], rax
  xor rax, rax
  mov r11, [rbp-32]
  test r11, r11
  sete al
  test rax, rax
  je .L430
  mov rax, [rbp-16]
  mov qword ptr [rbp-64], rax
  mov rax, 1
  mov qword ptr [rbp-72], rax
  call rt_alloc32
  mov qword ptr [rbp-80], rax
  lea rax, [rip + vuna_Base_x46_Effect_x46_Fs_x46_fsOpHIOHost_lam432]
  mov rdx, [rbp-80]
  mov qword ptr [rdx], rax
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-48]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-88], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-96], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-88]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-104], rax
  mov rax, [rbp-64]
  mov rax, [rax+8]
  cmp rax, 2
  jne .L433
  mov rsi, [rbp-72]
  mov rdx, [rbp-104]
  mov rdi, [rbp-64]
  mov r11, [rdi]
  call r11
  jmp .L434
  .L433:
  mov rax, [rbp-104]
  push rax
  mov rax, [rbp-72]
  push rax
  mov rdx, rsp
  mov rsi, 2
  mov rdi, [rbp-64]
  call rt_apply
  add rsp, 16
  .L434:
  jmp .L431
  .L430:
  xor rax, rax
  mov r11, [rbp-32]
  cmp r11, 6
  sete al
  test rax, rax
  je .L435
  mov rax, [rbp-16]
  mov qword ptr [rbp-120], rax
  mov rax, 0
  mov qword ptr [rbp-128], rax
  call rt_alloc32
  mov qword ptr [rbp-136], rax
  lea rax, [rip + vuna_Base_x46_Effect_x46_Fs_x46_fsOpHIOHost_lam437]
  mov rdx, [rbp-136]
  mov qword ptr [rdx], rax
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-48]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-144], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-152], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-144]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-160], rax
  mov rax, [rbp-120]
  mov rax, [rax+8]
  cmp rax, 2
  jne .L438
  mov rsi, [rbp-128]
  mov rdx, [rbp-160]
  mov rdi, [rbp-120]
  mov r11, [rdi]
  call r11
  jmp .L439
  .L438:
  mov rax, [rbp-160]
  push rax
  mov rax, [rbp-128]
  push rax
  mov rdx, rsp
  mov rsi, 2
  mov rdi, [rbp-120]
  call rt_apply
  add rsp, 16
  .L439:
  jmp .L436
  .L435:
  lea rax, [rip + vuna_static_vuna_gv_Base_x46_Effect_x46_Fs_x46_fsFailAt_1]
  lea rax, [rip + vuna_static_vuna_gv_Base_x46_Effect_x46_Fs_x46_fsErrorOfCode_2]
  lea rax, [rip + .Llit_24]
  mov qword ptr [rbp-184], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-192], rax
  mov rdi, [rbp-184]
  mov rsi, rax
  call rt_str_concat
  mov qword ptr [rbp-200], rax
  mov rdi, rax
  mov rsi, [rbp-32]
  call vuna_Base_x46_Effect_x46_Fs_x46_fsErrorOfCode
  mov qword ptr [rbp-208], rax
  mov rdi, rax
  call vuna_Base_x46_Effect_x46_Fs_x46_fsFailAt
  mov qword ptr [rbp-216], rax
  mov rdi, rax
  mov rsi, [rbp-48]
  call rt_m_run_eff
  .L436:
  .L431:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Base_x46_Effect_x46_Fs_x46_fsOpHIOHost_lam428
vuna_Base_x46_Effect_x46_Fs_x46_fsOpHIOHost_lam428:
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
  lea rax, [rip + vuna_Base_x46_Effect_x46_Fs_x46_fsOpHIOHost_lam429]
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
.globl vuna_Base_x46_Effect_x46_Fs_x46_fsOpHIOHost_lam418
vuna_Base_x46_Effect_x46_Fs_x46_fsOpHIOHost_lam418:
  push rbp
  mov rbp, rsp
  sub rsp, 128
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-128], 0
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-32], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov rax, [rdi+24]
  mov qword ptr [rbp-24], rax
  mov rax, [rdi+32]
  mov rax, [rdi+40]
  mov rax, rsi
  mov qword ptr [rbp-56], rdx
  lea rax, [rip + vuna_static_vuna_Base_x46_Effect_x46_Fs_x46_fsOpHIOHost_lam419_2]
  mov qword ptr [rbp-64], rax
  mov rax, [rip + rt_caf_Base_x46_Effect_x46_Fs_x46_fsHostStatus]
  mov qword ptr [rbp-72], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-80], rax
  lea rax, [rip + vuna_Base_x46_Effect_x46_Fs_x46_fsOpHIOHost_lam428]
  mov rdx, [rbp-80]
  mov qword ptr [rdx], rax
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-16]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-24]
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  mov qword ptr [rbp-88], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-96], rax
  mov rax, [rbp-72]
  mov qword ptr [rbp-104], rax
  mov rax, [rbp-88]
  mov qword ptr [rbp-112], rax
  mov rsi, [rbp-104]
  mov rdx, rax
  mov rdi, [rbp-96]
  mov r11, [rdi]
  call r11
  mov qword ptr [rbp-120], rax
  mov rdi, rax
  mov rsi, [rbp-56]
  call rt_m_run_eff
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Base_x46_Effect_x46_Fs_x46_fsOpHIOHost_lam417
vuna_Base_x46_Effect_x46_Fs_x46_fsOpHIOHost_lam417:
  push rbp
  mov rbp, rsp
  sub rsp, 64
  mov qword ptr [rbp-8], 0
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
  mov rdi, 48
  call rt_alloc_fast
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-56], rax
  lea rax, [rip + vuna_Base_x46_Effect_x46_Fs_x46_fsOpHIOHost_lam418]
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
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Base_x46_Effect_x46_Fs_x46_fsOpHIOHost_lam444
vuna_Base_x46_Effect_x46_Fs_x46_fsOpHIOHost_lam444:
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
  jne .L445
  mov rsi, [rbp-56]
  mov rdi, [rbp-48]
  mov r11, [rdi]
  call r11
  jmp .L446
  .L445:
  sub rsp, 8
  mov rax, [rbp-56]
  push rax
  mov rdx, rsp
  mov rsi, 1
  mov rdi, [rbp-48]
  call rt_apply
  add rsp, 16
  .L446:
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-80], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-88], rax
  mov rax, [rbp-72]
  mov rax, [rax+8]
  cmp rax, 2
  jne .L447
  mov rsi, [rbp-80]
  mov rdx, [rbp-88]
  mov rdi, [rbp-72]
  mov r11, [rdi]
  mov rsp, rbp
  pop rbp
  jmp r11
  .L447:
  mov rax, [rbp-88]
  push rax
  mov rax, [rbp-80]
  push rax
  mov rdx, rsp
  mov rsi, 2
  mov rdi, [rbp-72]
  call rt_apply
  add rsp, 16
  .L448:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Base_x46_Effect_x46_Fs_x46_fsOpHIOHost_lam443
vuna_Base_x46_Effect_x46_Fs_x46_fsOpHIOHost_lam443:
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
  lea rax, [rip + vuna_Base_x46_Effect_x46_Fs_x46_fsOpHIOHost_lam444]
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
  jne .L449
  mov rsi, [rbp-56]
  mov rdx, [rbp-72]
  mov rdi, [rbp-48]
  mov r11, [rdi]
  mov rsp, rbp
  pop rbp
  jmp r11
  .L449:
  mov rax, [rbp-72]
  push rax
  mov rax, [rbp-56]
  push rax
  mov rdx, rsp
  mov rsi, 2
  mov rdi, [rbp-48]
  call rt_apply
  add rsp, 16
  .L450:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Base_x46_Effect_x46_Fs_x46_fsOpHIOHost_lam442
vuna_Base_x46_Effect_x46_Fs_x46_fsOpHIOHost_lam442:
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
  lea rax, [rip + vuna_Base_x46_Effect_x46_Fs_x46_fsOpHIOHost_lam443]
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
.globl vuna_Base_x46_Effect_x46_Fs_x46_fsOpHIOHost_lam452
vuna_Base_x46_Effect_x46_Fs_x46_fsOpHIOHost_lam452:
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
  mov rdi, [rbp-16]
  call rt_file_exists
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
.globl vuna_Base_x46_Effect_x46_Fs_x46_fsOpHIOHost_lam451
vuna_Base_x46_Effect_x46_Fs_x46_fsOpHIOHost_lam451:
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-16], rsi
  call rt_alloc32
  mov qword ptr [rbp-24], rax
  lea rax, [rip + vuna_Base_x46_Effect_x46_Fs_x46_fsOpHIOHost_lam452]
  mov rdx, [rbp-24]
  mov qword ptr [rdx], rax
  mov qword ptr [rdx+8], 2
  mov rax, [rbp-16]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Base_x46_Effect_x46_Fs_x46_fsOpHIOHost_lam455
vuna_Base_x46_Effect_x46_Fs_x46_fsOpHIOHost_lam455:
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], 0
  mov rax, [rdi+16]
  mov rax, [rdi+24]
  mov qword ptr [rbp-24], rax
  mov qword ptr [rbp-32], rsi
  mov rdi, rsi
  mov rsi, rax
  call rt_m_run_eff
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Base_x46_Effect_x46_Fs_x46_fsOpHIOHost_lam454
vuna_Base_x46_Effect_x46_Fs_x46_fsOpHIOHost_lam454:
  push rbp
  mov rbp, rsp
  sub rsp, 96
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-40], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov rax, [rdi+24]
  mov qword ptr [rbp-24], rax
  mov rax, [rdi+32]
  mov qword ptr [rbp-32], rax
  mov rax, rsi
  mov qword ptr [rbp-48], rdx
  mov rax, [rbp-16]
  mov qword ptr [rbp-56], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-64], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-72], rax
  lea rax, [rip + vuna_Base_x46_Effect_x46_Fs_x46_fsOpHIOHost_lam455]
  mov rdx, [rbp-72]
  mov qword ptr [rdx], rax
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-24]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-48]
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  mov qword ptr [rbp-80], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-88], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-80]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-96], rax
  mov rax, [rbp-56]
  mov rax, [rax+8]
  cmp rax, 2
  jne .L456
  mov rsi, [rbp-64]
  mov rdx, [rbp-96]
  mov rdi, [rbp-56]
  mov r11, [rdi]
  call r11
  jmp .L457
  .L456:
  mov rax, [rbp-96]
  push rax
  mov rax, [rbp-64]
  push rax
  mov rdx, rsp
  mov rsi, 2
  mov rdi, [rbp-56]
  call rt_apply
  add rsp, 16
  .L457:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Base_x46_Effect_x46_Fs_x46_fsOpHIOHost_lam453
vuna_Base_x46_Effect_x46_Fs_x46_fsOpHIOHost_lam453:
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
  lea rax, [rip + vuna_Base_x46_Effect_x46_Fs_x46_fsOpHIOHost_lam454]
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
.globl vuna_Base_x46_Effect_x46_Fs_x46_fsOpHIOHost_lam462
vuna_Base_x46_Effect_x46_Fs_x46_fsOpHIOHost_lam462:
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
  jne .L463
  mov rsi, [rbp-56]
  mov rdi, [rbp-48]
  mov r11, [rdi]
  call r11
  jmp .L464
  .L463:
  sub rsp, 8
  mov rax, [rbp-56]
  push rax
  mov rdx, rsp
  mov rsi, 1
  mov rdi, [rbp-48]
  call rt_apply
  add rsp, 16
  .L464:
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-80], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-88], rax
  mov rax, [rbp-72]
  mov rax, [rax+8]
  cmp rax, 2
  jne .L465
  mov rsi, [rbp-80]
  mov rdx, [rbp-88]
  mov rdi, [rbp-72]
  mov r11, [rdi]
  mov rsp, rbp
  pop rbp
  jmp r11
  .L465:
  mov rax, [rbp-88]
  push rax
  mov rax, [rbp-80]
  push rax
  mov rdx, rsp
  mov rsi, 2
  mov rdi, [rbp-72]
  call rt_apply
  add rsp, 16
  .L466:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Base_x46_Effect_x46_Fs_x46_fsOpHIOHost_lam461
vuna_Base_x46_Effect_x46_Fs_x46_fsOpHIOHost_lam461:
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
  lea rax, [rip + vuna_Base_x46_Effect_x46_Fs_x46_fsOpHIOHost_lam462]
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
  jne .L467
  mov rsi, [rbp-56]
  mov rdx, [rbp-72]
  mov rdi, [rbp-48]
  mov r11, [rdi]
  mov rsp, rbp
  pop rbp
  jmp r11
  .L467:
  mov rax, [rbp-72]
  push rax
  mov rax, [rbp-56]
  push rax
  mov rdx, rsp
  mov rsi, 2
  mov rdi, [rbp-48]
  call rt_apply
  add rsp, 16
  .L468:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Base_x46_Effect_x46_Fs_x46_fsOpHIOHost_lam460
vuna_Base_x46_Effect_x46_Fs_x46_fsOpHIOHost_lam460:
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
  lea rax, [rip + vuna_Base_x46_Effect_x46_Fs_x46_fsOpHIOHost_lam461]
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
.globl vuna_Base_x46_Effect_x46_Fs_x46_fsOpHIOHost_lam470
vuna_Base_x46_Effect_x46_Fs_x46_fsOpHIOHost_lam470:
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
  mov rdi, [rbp-16]
  call rt_file_mtime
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
.globl vuna_Base_x46_Effect_x46_Fs_x46_fsOpHIOHost_lam469
vuna_Base_x46_Effect_x46_Fs_x46_fsOpHIOHost_lam469:
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-16], rsi
  call rt_alloc32
  mov qword ptr [rbp-24], rax
  lea rax, [rip + vuna_Base_x46_Effect_x46_Fs_x46_fsOpHIOHost_lam470]
  mov rdx, [rbp-24]
  mov qword ptr [rdx], rax
  mov qword ptr [rdx+8], 2
  mov rax, [rbp-16]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Base_x46_Effect_x46_Fs_x46_fsOpHIOHost_lam475
vuna_Base_x46_Effect_x46_Fs_x46_fsOpHIOHost_lam475:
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
  jne .L476
  mov rsi, [rbp-56]
  mov rdi, [rbp-48]
  mov r11, [rdi]
  call r11
  jmp .L477
  .L476:
  sub rsp, 8
  mov rax, [rbp-56]
  push rax
  mov rdx, rsp
  mov rsi, 1
  mov rdi, [rbp-48]
  call rt_apply
  add rsp, 16
  .L477:
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-80], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-88], rax
  mov rax, [rbp-72]
  mov rax, [rax+8]
  cmp rax, 2
  jne .L478
  mov rsi, [rbp-80]
  mov rdx, [rbp-88]
  mov rdi, [rbp-72]
  mov r11, [rdi]
  call r11
  jmp .L479
  .L478:
  mov rax, [rbp-88]
  push rax
  mov rax, [rbp-80]
  push rax
  mov rdx, rsp
  mov rsi, 2
  mov rdi, [rbp-72]
  call rt_apply
  add rsp, 16
  .L479:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Base_x46_Effect_x46_Fs_x46_fsOpHIOHost_lam474
vuna_Base_x46_Effect_x46_Fs_x46_fsOpHIOHost_lam474:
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
  lea rax, [rip + vuna_Base_x46_Effect_x46_Fs_x46_fsOpHIOHost_lam475]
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
  jne .L480
  mov rsi, [rbp-56]
  mov rdx, [rbp-72]
  mov rdi, [rbp-48]
  mov r11, [rdi]
  call r11
  jmp .L481
  .L480:
  mov rax, [rbp-72]
  push rax
  mov rax, [rbp-56]
  push rax
  mov rdx, rsp
  mov rsi, 2
  mov rdi, [rbp-48]
  call rt_apply
  add rsp, 16
  .L481:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Base_x46_Effect_x46_Fs_x46_fsOpHIOHost_lam473
vuna_Base_x46_Effect_x46_Fs_x46_fsOpHIOHost_lam473:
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
  lea rax, [rip + vuna_Base_x46_Effect_x46_Fs_x46_fsOpHIOHost_lam474]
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
.globl vuna_Base_x46_Effect_x46_Fs_x46_fsOpHIOHost_lam486
vuna_Base_x46_Effect_x46_Fs_x46_fsOpHIOHost_lam486:
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-32], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov qword ptr [rbp-24], rsi
  mov rdi, rsi
  mov rsi, rax
  call rt_m_run_eff
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Base_x46_Effect_x46_Fs_x46_fsOpHIOHost_lam489
vuna_Base_x46_Effect_x46_Fs_x46_fsOpHIOHost_lam489:
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-32], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov qword ptr [rbp-24], rsi
  mov rdi, rsi
  mov rsi, rax
  call rt_m_run_eff
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Base_x46_Effect_x46_Fs_x46_fsOpHIOHost_lam483
vuna_Base_x46_Effect_x46_Fs_x46_fsOpHIOHost_lam483:
  push rbp
  mov rbp, rsp
  sub rsp, 176
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-176], 0
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-40], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov rax, [rdi+24]
  mov qword ptr [rbp-24], rax
  mov rax, [rdi+32]
  mov qword ptr [rbp-32], rax
  mov rax, rsi
  mov rax, rdx
  mov qword ptr [rbp-48], rax
  xor rax, rax
  mov r11, [rbp-32]
  test r11, r11
  setne al
  test rax, rax
  je .L484
  mov rax, [rbp-16]
  mov qword ptr [rbp-64], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-72], rax
  call rt_alloc32
  mov qword ptr [rbp-80], rax
  lea rax, [rip + vuna_Base_x46_Effect_x46_Fs_x46_fsOpHIOHost_lam486]
  mov rdx, [rbp-80]
  mov qword ptr [rdx], rax
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-48]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-88], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-96], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-88]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-104], rax
  mov rax, [rbp-64]
  mov rax, [rax+8]
  cmp rax, 2
  jne .L487
  mov rsi, [rbp-72]
  mov rdx, [rbp-104]
  mov rdi, [rbp-64]
  mov r11, [rdi]
  call r11
  jmp .L488
  .L487:
  mov rax, [rbp-104]
  push rax
  mov rax, [rbp-72]
  push rax
  mov rdx, rsp
  mov rsi, 2
  mov rdi, [rbp-64]
  call rt_apply
  add rsp, 16
  .L488:
  jmp .L485
  .L484:
  mov rax, [rbp-16]
  mov qword ptr [rbp-112], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-120], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-128], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-120]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-136], rax
  call rt_alloc32
  mov qword ptr [rbp-144], rax
  lea rax, [rip + vuna_Base_x46_Effect_x46_Fs_x46_fsOpHIOHost_lam489]
  mov rdx, [rbp-144]
  mov qword ptr [rdx], rax
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-48]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-152], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-160], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-152]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-168], rax
  mov rax, [rbp-112]
  mov rax, [rax+8]
  cmp rax, 2
  jne .L490
  mov rsi, [rbp-136]
  mov rdx, [rbp-168]
  mov rdi, [rbp-112]
  mov r11, [rdi]
  call r11
  jmp .L491
  .L490:
  mov rax, [rbp-168]
  push rax
  mov rax, [rbp-136]
  push rax
  mov rdx, rsp
  mov rsi, 2
  mov rdi, [rbp-112]
  call rt_apply
  add rsp, 16
  .L491:
  .L485:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Base_x46_Effect_x46_Fs_x46_fsOpHIOHost_lam482
vuna_Base_x46_Effect_x46_Fs_x46_fsOpHIOHost_lam482:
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
  lea rax, [rip + vuna_Base_x46_Effect_x46_Fs_x46_fsOpHIOHost_lam483]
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
.globl vuna_Base_x46_Effect_x46_Fs_x46_fsOpHIOHost_lam472
vuna_Base_x46_Effect_x46_Fs_x46_fsOpHIOHost_lam472:
  push rbp
  mov rbp, rsp
  sub rsp, 128
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-128], 0
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-24], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov rax, [rdi+24]
  mov rax, [rdi+32]
  mov rax, [rdi+40]
  mov qword ptr [rbp-40], rax
  mov rax, rsi
  mov qword ptr [rbp-56], rdx
  lea rax, [rip + vuna_static_vuna_Base_x46_Effect_x46_Fs_x46_fsOpHIOHost_lam473_2]
  mov qword ptr [rbp-64], rax
  mov rax, [rip + rt_caf_Base_x46_Effect_x46_Fs_x46_fsHostStatus]
  mov qword ptr [rbp-72], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-80], rax
  lea rax, [rip + vuna_Base_x46_Effect_x46_Fs_x46_fsOpHIOHost_lam482]
  mov rdx, [rbp-80]
  mov qword ptr [rdx], rax
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-16]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-40]
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  mov qword ptr [rbp-88], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-96], rax
  mov rax, [rbp-72]
  mov qword ptr [rbp-104], rax
  mov rax, [rbp-88]
  mov qword ptr [rbp-112], rax
  mov rsi, [rbp-104]
  mov rdx, rax
  mov rdi, [rbp-96]
  mov r11, [rdi]
  call r11
  mov qword ptr [rbp-120], rax
  mov rdi, rax
  mov rsi, [rbp-56]
  call rt_m_run_eff
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Base_x46_Effect_x46_Fs_x46_fsOpHIOHost_lam471
vuna_Base_x46_Effect_x46_Fs_x46_fsOpHIOHost_lam471:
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
  lea rax, [rip + vuna_Base_x46_Effect_x46_Fs_x46_fsOpHIOHost_lam472]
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
.globl vuna_Base_x46_Effect_x46_Fs_x46_fsOpHIOHost_lam496
vuna_Base_x46_Effect_x46_Fs_x46_fsOpHIOHost_lam496:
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
  jne .L497
  mov rsi, [rbp-56]
  mov rdi, [rbp-48]
  mov r11, [rdi]
  call r11
  jmp .L498
  .L497:
  sub rsp, 8
  mov rax, [rbp-56]
  push rax
  mov rdx, rsp
  mov rsi, 1
  mov rdi, [rbp-48]
  call rt_apply
  add rsp, 16
  .L498:
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-80], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-88], rax
  mov rax, [rbp-72]
  mov rax, [rax+8]
  cmp rax, 2
  jne .L499
  mov rsi, [rbp-80]
  mov rdx, [rbp-88]
  mov rdi, [rbp-72]
  mov r11, [rdi]
  mov rsp, rbp
  pop rbp
  jmp r11
  .L499:
  mov rax, [rbp-88]
  push rax
  mov rax, [rbp-80]
  push rax
  mov rdx, rsp
  mov rsi, 2
  mov rdi, [rbp-72]
  call rt_apply
  add rsp, 16
  .L500:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Base_x46_Effect_x46_Fs_x46_fsOpHIOHost_lam495
vuna_Base_x46_Effect_x46_Fs_x46_fsOpHIOHost_lam495:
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
  lea rax, [rip + vuna_Base_x46_Effect_x46_Fs_x46_fsOpHIOHost_lam496]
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
  jne .L501
  mov rsi, [rbp-56]
  mov rdx, [rbp-72]
  mov rdi, [rbp-48]
  mov r11, [rdi]
  mov rsp, rbp
  pop rbp
  jmp r11
  .L501:
  mov rax, [rbp-72]
  push rax
  mov rax, [rbp-56]
  push rax
  mov rdx, rsp
  mov rsi, 2
  mov rdi, [rbp-48]
  call rt_apply
  add rsp, 16
  .L502:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Base_x46_Effect_x46_Fs_x46_fsOpHIOHost_lam494
vuna_Base_x46_Effect_x46_Fs_x46_fsOpHIOHost_lam494:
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
  lea rax, [rip + vuna_Base_x46_Effect_x46_Fs_x46_fsOpHIOHost_lam495]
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
.globl vuna_Base_x46_Effect_x46_Fs_x46_fsOpHIOHost_lam505
vuna_Base_x46_Effect_x46_Fs_x46_fsOpHIOHost_lam505:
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
  mov qword ptr [rbp-40], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-48], rax
  mov rax, rsi
  mov qword ptr [rbp-56], rax
  mov rax, [rbp-48]
  mov rax, [rax+8]
  cmp rax, 1
  jne .L506
  mov rsi, [rbp-56]
  mov rdi, [rbp-48]
  mov r11, [rdi]
  call r11
  jmp .L507
  .L506:
  sub rsp, 8
  mov rax, [rbp-56]
  push rax
  mov rdx, rsp
  mov rsi, 1
  mov rdi, [rbp-48]
  call rt_apply
  add rsp, 16
  .L507:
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
.globl vuna_Base_x46_Effect_x46_Fs_x46_fsOpHIOHost_lam504
vuna_Base_x46_Effect_x46_Fs_x46_fsOpHIOHost_lam504:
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
  mov qword ptr [rbp-48], rax
  mov rax, rsi
  mov qword ptr [rbp-56], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-64], rax
  lea rax, [rip + vuna_Base_x46_Effect_x46_Fs_x46_fsOpHIOHost_lam505]
  mov rdx, [rbp-64]
  mov qword ptr [rdx], rax
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-16]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-40]
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-48]
  mov rax, [rax+8]
  cmp rax, 2
  jne .L508
  mov rsi, [rbp-56]
  mov rdx, [rbp-72]
  mov rdi, [rbp-48]
  mov r11, [rdi]
  call r11
  jmp .L509
  .L508:
  mov rax, [rbp-72]
  push rax
  mov rax, [rbp-56]
  push rax
  mov rdx, rsp
  mov rsi, 2
  mov rdi, [rbp-48]
  call rt_apply
  add rsp, 16
  .L509:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Base_x46_Effect_x46_Fs_x46_fsOpHIOHost_lam503
vuna_Base_x46_Effect_x46_Fs_x46_fsOpHIOHost_lam503:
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
  lea rax, [rip + vuna_Base_x46_Effect_x46_Fs_x46_fsOpHIOHost_lam504]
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
.globl vuna_Base_x46_Effect_x46_Fs_x46_fsOpHIOHost_lam511
vuna_Base_x46_Effect_x46_Fs_x46_fsOpHIOHost_lam511:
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
  mov rdi, [rbp-16]
  call rt_file_size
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
.globl vuna_Base_x46_Effect_x46_Fs_x46_fsOpHIOHost_lam510
vuna_Base_x46_Effect_x46_Fs_x46_fsOpHIOHost_lam510:
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-16], rsi
  call rt_alloc32
  mov qword ptr [rbp-24], rax
  lea rax, [rip + vuna_Base_x46_Effect_x46_Fs_x46_fsOpHIOHost_lam511]
  mov rdx, [rbp-24]
  mov qword ptr [rdx], rax
  mov qword ptr [rdx+8], 2
  mov rax, [rbp-16]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Base_x46_Effect_x46_Fs_x46_fsOpHIOHost_lam516
vuna_Base_x46_Effect_x46_Fs_x46_fsOpHIOHost_lam516:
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
  jne .L517
  mov rsi, [rbp-56]
  mov rdi, [rbp-48]
  mov r11, [rdi]
  call r11
  jmp .L518
  .L517:
  sub rsp, 8
  mov rax, [rbp-56]
  push rax
  mov rdx, rsp
  mov rsi, 1
  mov rdi, [rbp-48]
  call rt_apply
  add rsp, 16
  .L518:
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-80], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-88], rax
  mov rax, [rbp-72]
  mov rax, [rax+8]
  cmp rax, 2
  jne .L519
  mov rsi, [rbp-80]
  mov rdx, [rbp-88]
  mov rdi, [rbp-72]
  mov r11, [rdi]
  call r11
  jmp .L520
  .L519:
  mov rax, [rbp-88]
  push rax
  mov rax, [rbp-80]
  push rax
  mov rdx, rsp
  mov rsi, 2
  mov rdi, [rbp-72]
  call rt_apply
  add rsp, 16
  .L520:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Base_x46_Effect_x46_Fs_x46_fsOpHIOHost_lam515
vuna_Base_x46_Effect_x46_Fs_x46_fsOpHIOHost_lam515:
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
  lea rax, [rip + vuna_Base_x46_Effect_x46_Fs_x46_fsOpHIOHost_lam516]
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
  jne .L521
  mov rsi, [rbp-56]
  mov rdx, [rbp-72]
  mov rdi, [rbp-48]
  mov r11, [rdi]
  call r11
  jmp .L522
  .L521:
  mov rax, [rbp-72]
  push rax
  mov rax, [rbp-56]
  push rax
  mov rdx, rsp
  mov rsi, 2
  mov rdi, [rbp-48]
  call rt_apply
  add rsp, 16
  .L522:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Base_x46_Effect_x46_Fs_x46_fsOpHIOHost_lam514
vuna_Base_x46_Effect_x46_Fs_x46_fsOpHIOHost_lam514:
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
  lea rax, [rip + vuna_Base_x46_Effect_x46_Fs_x46_fsOpHIOHost_lam515]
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
.globl vuna_Base_x46_Effect_x46_Fs_x46_fsOpHIOHost_lam527
vuna_Base_x46_Effect_x46_Fs_x46_fsOpHIOHost_lam527:
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], 0
  mov rax, [rdi+16]
  mov rax, [rdi+24]
  mov qword ptr [rbp-24], rax
  mov qword ptr [rbp-32], rsi
  mov rdi, rsi
  mov rsi, rax
  call rt_m_run_eff
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Base_x46_Effect_x46_Fs_x46_fsOpHIOHost_lam530
vuna_Base_x46_Effect_x46_Fs_x46_fsOpHIOHost_lam530:
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], 0
  mov rax, [rdi+16]
  mov rax, [rdi+24]
  mov qword ptr [rbp-24], rax
  mov qword ptr [rbp-32], rsi
  mov rdi, rsi
  mov rsi, rax
  call rt_m_run_eff
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Base_x46_Effect_x46_Fs_x46_fsOpHIOHost_lam524
vuna_Base_x46_Effect_x46_Fs_x46_fsOpHIOHost_lam524:
  push rbp
  mov rbp, rsp
  sub rsp, 176
  mov qword ptr [rbp-8], 0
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
  mov rax, rdx
  mov qword ptr [rbp-56], rax
  xor rax, rax
  mov r11, [rbp-40]
  test r11, r11
  setne al
  test rax, rax
  je .L525
  mov rax, [rbp-16]
  mov qword ptr [rbp-72], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-80], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-88], rax
  lea rax, [rip + vuna_Base_x46_Effect_x46_Fs_x46_fsOpHIOHost_lam527]
  mov rdx, [rbp-88]
  mov qword ptr [rdx], rax
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-24]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-56]
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  mov qword ptr [rbp-96], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-104], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-96]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-112], rax
  mov rax, [rbp-72]
  mov rax, [rax+8]
  cmp rax, 2
  jne .L528
  mov rsi, [rbp-80]
  mov rdx, [rbp-112]
  mov rdi, [rbp-72]
  mov r11, [rdi]
  call r11
  jmp .L529
  .L528:
  mov rax, [rbp-112]
  push rax
  mov rax, [rbp-80]
  push rax
  mov rdx, rsp
  mov rsi, 2
  mov rdi, [rbp-72]
  call rt_apply
  add rsp, 16
  .L529:
  jmp .L526
  .L525:
  mov rax, [rbp-16]
  mov qword ptr [rbp-120], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-128], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-136], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-128]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-144], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-152], rax
  lea rax, [rip + vuna_Base_x46_Effect_x46_Fs_x46_fsOpHIOHost_lam530]
  mov rdx, [rbp-152]
  mov qword ptr [rdx], rax
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-24]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-56]
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  mov qword ptr [rbp-160], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-168], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-160]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-176], rax
  mov rax, [rbp-120]
  mov rax, [rax+8]
  cmp rax, 2
  jne .L531
  mov rsi, [rbp-144]
  mov rdx, [rbp-176]
  mov rdi, [rbp-120]
  mov r11, [rdi]
  call r11
  jmp .L532
  .L531:
  mov rax, [rbp-176]
  push rax
  mov rax, [rbp-144]
  push rax
  mov rdx, rsp
  mov rsi, 2
  mov rdi, [rbp-120]
  call rt_apply
  add rsp, 16
  .L532:
  .L526:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Base_x46_Effect_x46_Fs_x46_fsOpHIOHost_lam523
vuna_Base_x46_Effect_x46_Fs_x46_fsOpHIOHost_lam523:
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
  lea rax, [rip + vuna_Base_x46_Effect_x46_Fs_x46_fsOpHIOHost_lam524]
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
.globl vuna_Base_x46_Effect_x46_Fs_x46_fsOpHIOHost_lam513
vuna_Base_x46_Effect_x46_Fs_x46_fsOpHIOHost_lam513:
  push rbp
  mov rbp, rsp
  sub rsp, 128
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-24], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov rax, [rdi+24]
  mov rax, [rdi+32]
  mov qword ptr [rbp-32], rax
  mov rax, [rdi+40]
  mov rax, [rdi+48]
  mov qword ptr [rbp-48], rax
  mov rax, rsi
  mov qword ptr [rbp-64], rdx
  lea rax, [rip + vuna_static_vuna_Base_x46_Effect_x46_Fs_x46_fsOpHIOHost_lam514_2]
  mov qword ptr [rbp-72], rax
  mov rax, [rip + rt_caf_Base_x46_Effect_x46_Fs_x46_fsHostStatus]
  mov qword ptr [rbp-80], rax
  mov rdi, 40
  call rt_alloc_fast
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-88], rax
  lea rax, [rip + vuna_Base_x46_Effect_x46_Fs_x46_fsOpHIOHost_lam523]
  mov rdx, [rbp-88]
  mov qword ptr [rdx], rax
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-16]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-32]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-48]
  mov qword ptr [rdx+32], rax
  mov rax, rdx
  mov qword ptr [rbp-96], rax
  mov rax, [rbp-72]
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
  mov rdi, rax
  mov rsi, [rbp-64]
  call rt_m_run_eff
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Base_x46_Effect_x46_Fs_x46_fsOpHIOHost_lam512
vuna_Base_x46_Effect_x46_Fs_x46_fsOpHIOHost_lam512:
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
  lea rax, [rip + vuna_Base_x46_Effect_x46_Fs_x46_fsOpHIOHost_lam513]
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
.globl vuna_Base_x46_Effect_x46_Fs_x46_fsOpHIOHost
vuna_Base_x46_Effect_x46_Fs_x46_fsOpHIOHost:
  mov rax, 1857
  mov [rip + rt_alloc_owner], rax
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 2112
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  mov rax, rcx
  .L62:
  mov rax, [rbp-16]
  mov qword ptr [rbp-48], rax
  mov rdx, rax
  mov rax, [rdx]
  mov rbx, rax
  test rbx, rbx
  jne .L63
  mov rdx, [rbp-48]
  mov rax, [rdx+8]
  mov qword ptr [rbp-64], rax
  lea rax, [rip + vuna_static_vuna_Base_x46_Effect_x46_Fs_x46_fsOpHIOHost_lam65_2]
  mov qword ptr [rbp-72], rax
  lea rax, [rip + vuna_static_vuna_gv_Base_x46_Effect_x46_Host_x46_hostSync_1]
  lea rax, [rip + vuna_static_vuna_Base_x46_Effect_x46_Fs_x46_fsOpHIOHost_lam74_1]
  mov qword ptr [rbp-88], rax
  mov qword ptr [rbp-96], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-104], rax
  mov rsi, rax
  mov rdi, [rbp-96]
  mov r11, [rdi]
  call r11
  mov qword ptr [rbp-112], rax
  mov rdi, rax
  call vuna_Base_x46_Effect_x46_Host_x46_hostSync
  mov qword ptr [rbp-120], rax
  mov rdi, 48
  call rt_alloc_fast
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-128], rax
  lea rax, [rip + vuna_Base_x46_Effect_x46_Fs_x46_fsOpHIOHost_lam76]
  mov rdx, [rbp-128]
  mov qword ptr [rdx], rax
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-24]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-64]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-88]
  mov qword ptr [rdx+32], rax
  mov rax, [rbp-112]
  mov qword ptr [rdx+40], rax
  mov qword ptr [rbp-136], rdx
  mov rax, [rbp-32]
  mov qword ptr [rbp-144], rax
  mov rax, [rbp-72]
  mov qword ptr [rbp-152], rax
  mov rax, [rbp-120]
  mov qword ptr [rbp-160], rax
  mov rax, [rbp-136]
  mov qword ptr [rbp-168], rax
  mov rsi, [rbp-160]
  mov rdx, rax
  mov rdi, [rbp-152]
  mov r11, [rdi]
  call r11
  mov qword ptr [rbp-176], rax
  call rt_alloc32
  mov qword ptr [rbp-184], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-144]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-176]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  jmp .L64
  .L63:
  cmp rbx, 1
  jne .L94
  .L63x:
  mov rdx, [rbp-48]
  mov rax, [rdx+8]
  mov qword ptr [rbp-192], rax
  mov rax, [rdx+16]
  mov qword ptr [rbp-200], rax
  mov rax, [rdx+24]
  mov qword ptr [rbp-208], rax
  lea rax, [rip + vuna_static_vuna_Base_x46_Effect_x46_Fs_x46_fsOpHIOHost_lam96_2]
  mov qword ptr [rbp-216], rax
  lea rax, [rip + vuna_static_vuna_gv_Base_x46_Effect_x46_Host_x46_hostSync_1]
  lea rax, [rip + vuna_static_vuna_Base_x46_Effect_x46_Fs_x46_fsOpHIOHost_lam105_3]
  mov qword ptr [rbp-232], rax
  mov qword ptr [rbp-240], rax
  mov rax, [rbp-192]
  mov qword ptr [rbp-248], rax
  mov rax, [rbp-200]
  mov qword ptr [rbp-256], rax
  mov rax, [rbp-208]
  mov qword ptr [rbp-264], rax
  mov rsi, [rbp-248]
  mov rdx, [rbp-256]
  mov rcx, rax
  mov rdi, [rbp-240]
  mov r11, [rdi]
  call r11
  mov qword ptr [rbp-272], rax
  mov rdi, rax
  call vuna_Base_x46_Effect_x46_Host_x46_hostSync
  mov qword ptr [rbp-280], rax
  mov rdi, 48
  call rt_alloc_fast
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-288], rax
  lea rax, [rip + vuna_Base_x46_Effect_x46_Fs_x46_fsOpHIOHost_lam107]
  mov rdx, [rbp-288]
  mov qword ptr [rdx], rax
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-24]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-192]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-232]
  mov qword ptr [rdx+32], rax
  mov rax, [rbp-272]
  mov qword ptr [rdx+40], rax
  mov qword ptr [rbp-296], rdx
  mov rax, [rbp-32]
  mov qword ptr [rbp-304], rax
  mov rax, [rbp-216]
  mov qword ptr [rbp-312], rax
  mov rax, [rbp-280]
  mov qword ptr [rbp-320], rax
  mov rax, [rbp-296]
  mov qword ptr [rbp-328], rax
  mov rsi, [rbp-320]
  mov rdx, rax
  mov rdi, [rbp-312]
  mov r11, [rdi]
  call r11
  mov qword ptr [rbp-336], rax
  call rt_alloc32
  mov qword ptr [rbp-344], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-304]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-336]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  jmp .L95
  .L94:
  cmp rbx, 2
  jne .L125
  .L94x:
  mov rdx, [rbp-48]
  mov rax, [rdx+8]
  mov qword ptr [rbp-352], rax
  mov rax, [rdx+16]
  mov qword ptr [rbp-360], rax
  lea rax, [rip + vuna_static_vuna_Base_x46_Effect_x46_Fs_x46_fsOpHIOHost_lam127_2]
  mov qword ptr [rbp-368], rax
  lea rax, [rip + vuna_static_vuna_gv_Base_x46_Effect_x46_Host_x46_hostSync_1]
  lea rax, [rip + vuna_static_vuna_Base_x46_Effect_x46_Fs_x46_fsOpHIOHost_lam136_2]
  mov qword ptr [rbp-384], rax
  mov qword ptr [rbp-392], rax
  mov rax, [rbp-352]
  mov qword ptr [rbp-400], rax
  mov rax, [rbp-360]
  mov qword ptr [rbp-408], rax
  mov rsi, [rbp-400]
  mov rdx, rax
  mov rdi, [rbp-392]
  mov r11, [rdi]
  call r11
  mov qword ptr [rbp-416], rax
  mov rdi, rax
  call vuna_Base_x46_Effect_x46_Host_x46_hostSync
  mov qword ptr [rbp-424], rax
  mov rdi, 56
  call rt_alloc_fast
  mov qword ptr [rbp-432], rax
  lea rax, [rip + vuna_Base_x46_Effect_x46_Fs_x46_fsOpHIOHost_lam138]
  mov rdx, [rbp-432]
  mov qword ptr [rdx], rax
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-24]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-352]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-360]
  mov qword ptr [rdx+32], rax
  mov rax, [rbp-384]
  mov qword ptr [rdx+40], rax
  mov rax, [rbp-416]
  mov qword ptr [rdx+48], rax
  mov qword ptr [rbp-440], rdx
  mov rax, [rbp-32]
  mov qword ptr [rbp-448], rax
  mov rax, [rbp-368]
  mov qword ptr [rbp-456], rax
  mov rax, [rbp-424]
  mov qword ptr [rbp-464], rax
  mov rax, [rbp-440]
  mov qword ptr [rbp-472], rax
  mov rsi, [rbp-464]
  mov rdx, rax
  mov rdi, [rbp-456]
  mov r11, [rdi]
  call r11
  mov qword ptr [rbp-480], rax
  call rt_alloc32
  mov qword ptr [rbp-488], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-448]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-480]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  jmp .L126
  .L125:
  cmp rbx, 3
  jne .L156
  .L125x:
  mov rdx, [rbp-48]
  mov rax, [rdx+8]
  mov qword ptr [rbp-496], rax
  mov rax, [rdx+16]
  mov qword ptr [rbp-504], rax
  lea rax, [rip + vuna_static_vuna_Base_x46_Effect_x46_Fs_x46_fsOpHIOHost_lam158_2]
  mov qword ptr [rbp-512], rax
  lea rax, [rip + vuna_static_vuna_gv_Base_x46_Effect_x46_Host_x46_hostSync_1]
  lea rax, [rip + vuna_static_vuna_Base_x46_Effect_x46_Fs_x46_fsOpHIOHost_lam167_2]
  mov qword ptr [rbp-528], rax
  mov qword ptr [rbp-536], rax
  mov rax, [rbp-496]
  mov qword ptr [rbp-544], rax
  mov rax, [rbp-504]
  mov qword ptr [rbp-552], rax
  mov rsi, [rbp-544]
  mov rdx, rax
  mov rdi, [rbp-536]
  mov r11, [rdi]
  call r11
  mov qword ptr [rbp-560], rax
  mov rdi, rax
  call vuna_Base_x46_Effect_x46_Host_x46_hostSync
  mov qword ptr [rbp-568], rax
  mov rdi, 56
  call rt_alloc_fast
  mov qword ptr [rbp-576], rax
  lea rax, [rip + vuna_Base_x46_Effect_x46_Fs_x46_fsOpHIOHost_lam169]
  mov rdx, [rbp-576]
  mov qword ptr [rdx], rax
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-24]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-496]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-504]
  mov qword ptr [rdx+32], rax
  mov rax, [rbp-528]
  mov qword ptr [rdx+40], rax
  mov rax, [rbp-560]
  mov qword ptr [rdx+48], rax
  mov qword ptr [rbp-584], rdx
  mov rax, [rbp-32]
  mov qword ptr [rbp-592], rax
  mov rax, [rbp-512]
  mov qword ptr [rbp-600], rax
  mov rax, [rbp-568]
  mov qword ptr [rbp-608], rax
  mov rax, [rbp-584]
  mov qword ptr [rbp-616], rax
  mov rsi, [rbp-608]
  mov rdx, rax
  mov rdi, [rbp-600]
  mov r11, [rdi]
  call r11
  mov qword ptr [rbp-624], rax
  call rt_alloc32
  mov qword ptr [rbp-632], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-592]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-624]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  jmp .L157
  .L156:
  cmp rbx, 4
  jne .L187
  .L156x:
  mov rdx, [rbp-48]
  mov rax, [rdx+8]
  mov qword ptr [rbp-640], rax
  lea rax, [rip + vuna_static_vuna_Base_x46_Effect_x46_Fs_x46_fsOpHIOHost_lam189_2]
  mov qword ptr [rbp-648], rax
  lea rax, [rip + vuna_static_vuna_gv_Base_x46_Effect_x46_Host_x46_hostSync_1]
  lea rax, [rip + vuna_static_vuna_Base_x46_Effect_x46_Fs_x46_fsOpHIOHost_lam198_1]
  mov qword ptr [rbp-664], rax
  mov qword ptr [rbp-672], rax
  mov rax, [rbp-640]
  mov qword ptr [rbp-680], rax
  mov rsi, rax
  mov rdi, [rbp-672]
  mov r11, [rdi]
  call r11
  mov qword ptr [rbp-688], rax
  mov rdi, rax
  call vuna_Base_x46_Effect_x46_Host_x46_hostSync
  mov qword ptr [rbp-696], rax
  mov rdi, 48
  call rt_alloc_fast
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-704], rax
  lea rax, [rip + vuna_Base_x46_Effect_x46_Fs_x46_fsOpHIOHost_lam200]
  mov rdx, [rbp-704]
  mov qword ptr [rdx], rax
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-24]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-640]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-664]
  mov qword ptr [rdx+32], rax
  mov rax, [rbp-688]
  mov qword ptr [rdx+40], rax
  mov qword ptr [rbp-712], rdx
  mov rax, [rbp-32]
  mov qword ptr [rbp-720], rax
  mov rax, [rbp-648]
  mov qword ptr [rbp-728], rax
  mov rax, [rbp-696]
  mov qword ptr [rbp-736], rax
  mov rax, [rbp-712]
  mov qword ptr [rbp-744], rax
  mov rsi, [rbp-736]
  mov rdx, rax
  mov rdi, [rbp-728]
  mov r11, [rdi]
  call r11
  mov qword ptr [rbp-752], rax
  call rt_alloc32
  mov qword ptr [rbp-760], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-720]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-752]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  jmp .L188
  .L187:
  cmp rbx, 5
  jne .L218
  .L187x:
  mov rdx, [rbp-48]
  mov rax, [rdx+8]
  mov qword ptr [rbp-768], rax
  lea rax, [rip + vuna_static_vuna_Base_x46_Effect_x46_Fs_x46_fsOpHIOHost_lam220_2]
  mov qword ptr [rbp-776], rax
  lea rax, [rip + vuna_static_vuna_gv_Base_x46_Effect_x46_Host_x46_hostSync_1]
  lea rax, [rip + vuna_static_vuna_Base_x46_Effect_x46_Fs_x46_fsOpHIOHost_lam229_1]
  mov qword ptr [rbp-792], rax
  mov qword ptr [rbp-800], rax
  mov rax, [rbp-768]
  mov qword ptr [rbp-808], rax
  mov rsi, rax
  mov rdi, [rbp-800]
  mov r11, [rdi]
  call r11
  mov qword ptr [rbp-816], rax
  mov rdi, rax
  call vuna_Base_x46_Effect_x46_Host_x46_hostSync
  mov qword ptr [rbp-824], rax
  mov rdi, 48
  call rt_alloc_fast
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-832], rax
  lea rax, [rip + vuna_Base_x46_Effect_x46_Fs_x46_fsOpHIOHost_lam231]
  mov rdx, [rbp-832]
  mov qword ptr [rdx], rax
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-24]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-768]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-792]
  mov qword ptr [rdx+32], rax
  mov rax, [rbp-816]
  mov qword ptr [rdx+40], rax
  mov qword ptr [rbp-840], rdx
  mov rax, [rbp-32]
  mov qword ptr [rbp-848], rax
  mov rax, [rbp-776]
  mov qword ptr [rbp-856], rax
  mov rax, [rbp-824]
  mov qword ptr [rbp-864], rax
  mov rax, [rbp-840]
  mov qword ptr [rbp-872], rax
  mov rsi, [rbp-864]
  mov rdx, rax
  mov rdi, [rbp-856]
  mov r11, [rdi]
  call r11
  mov qword ptr [rbp-880], rax
  call rt_alloc32
  mov qword ptr [rbp-888], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-848]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-880]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  jmp .L219
  .L218:
  cmp rbx, 6
  jne .L249
  .L218x:
  mov rdx, [rbp-48]
  mov rax, [rdx+8]
  mov qword ptr [rbp-896], rax
  lea rax, [rip + vuna_static_vuna_Base_x46_Effect_x46_Fs_x46_fsOpHIOHost_lam251_2]
  mov qword ptr [rbp-904], rax
  lea rax, [rip + vuna_static_vuna_gv_Base_x46_Effect_x46_Host_x46_hostSync_1]
  lea rax, [rip + vuna_static_vuna_Base_x46_Effect_x46_Fs_x46_fsOpHIOHost_lam260_1]
  mov qword ptr [rbp-920], rax
  mov qword ptr [rbp-928], rax
  mov rax, [rbp-896]
  mov qword ptr [rbp-936], rax
  mov rsi, rax
  mov rdi, [rbp-928]
  mov r11, [rdi]
  call r11
  mov qword ptr [rbp-944], rax
  mov rdi, rax
  call vuna_Base_x46_Effect_x46_Host_x46_hostSync
  mov qword ptr [rbp-952], rax
  mov rdi, 48
  call rt_alloc_fast
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-960], rax
  lea rax, [rip + vuna_Base_x46_Effect_x46_Fs_x46_fsOpHIOHost_lam262]
  mov rdx, [rbp-960]
  mov qword ptr [rdx], rax
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-24]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-896]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-920]
  mov qword ptr [rdx+32], rax
  mov rax, [rbp-944]
  mov qword ptr [rdx+40], rax
  mov qword ptr [rbp-968], rdx
  mov rax, [rbp-32]
  mov qword ptr [rbp-976], rax
  mov rax, [rbp-904]
  mov qword ptr [rbp-984], rax
  mov rax, [rbp-952]
  mov qword ptr [rbp-992], rax
  mov rax, [rbp-968]
  mov qword ptr [rbp-1000], rax
  mov rsi, [rbp-992]
  mov rdx, rax
  mov rdi, [rbp-984]
  mov r11, [rdi]
  call r11
  mov qword ptr [rbp-1008], rax
  call rt_alloc32
  mov qword ptr [rbp-1016], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-976]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1008]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  jmp .L250
  .L249:
  cmp rbx, 7
  jne .L280
  .L249x:
  mov rdx, [rbp-48]
  mov rax, [rdx+8]
  mov qword ptr [rbp-1024], rax
  lea rax, [rip + vuna_static_vuna_Base_x46_Effect_x46_Fs_x46_fsOpHIOHost_lam282_2]
  mov qword ptr [rbp-1032], rax
  lea rax, [rip + vuna_static_vuna_gv_Base_x46_Effect_x46_Host_x46_hostSync_1]
  lea rax, [rip + vuna_static_vuna_Base_x46_Effect_x46_Fs_x46_fsOpHIOHost_lam291_1]
  mov qword ptr [rbp-1048], rax
  mov qword ptr [rbp-1056], rax
  mov rax, [rbp-1024]
  mov qword ptr [rbp-1064], rax
  mov rsi, rax
  mov rdi, [rbp-1056]
  mov r11, [rdi]
  call r11
  mov qword ptr [rbp-1072], rax
  mov rdi, rax
  call vuna_Base_x46_Effect_x46_Host_x46_hostSync
  mov qword ptr [rbp-1080], rax
  mov rdi, 48
  call rt_alloc_fast
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-1088], rax
  lea rax, [rip + vuna_Base_x46_Effect_x46_Fs_x46_fsOpHIOHost_lam293]
  mov rdx, [rbp-1088]
  mov qword ptr [rdx], rax
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-24]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-1024]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-1048]
  mov qword ptr [rdx+32], rax
  mov rax, [rbp-1072]
  mov qword ptr [rdx+40], rax
  mov qword ptr [rbp-1096], rdx
  mov rax, [rbp-32]
  mov qword ptr [rbp-1104], rax
  mov rax, [rbp-1032]
  mov qword ptr [rbp-1112], rax
  mov rax, [rbp-1080]
  mov qword ptr [rbp-1120], rax
  mov rax, [rbp-1096]
  mov qword ptr [rbp-1128], rax
  mov rsi, [rbp-1120]
  mov rdx, rax
  mov rdi, [rbp-1112]
  mov r11, [rdi]
  call r11
  mov qword ptr [rbp-1136], rax
  call rt_alloc32
  mov qword ptr [rbp-1144], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1104]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1136]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  jmp .L281
  .L280:
  cmp rbx, 11
  jne .L311
  .L280x:
  mov rdx, [rbp-48]
  mov rax, [rdx+8]
  mov qword ptr [rbp-1152], rax
  lea rax, [rip + vuna_static_vuna_Base_x46_Effect_x46_Fs_x46_fsOpHIOHost_lam313_2]
  mov qword ptr [rbp-1160], rax
  lea rax, [rip + vuna_static_vuna_gv_Base_x46_Effect_x46_Host_x46_hostSync_1]
  lea rax, [rip + vuna_static_vuna_Base_x46_Effect_x46_Fs_x46_fsOpHIOHost_lam322_1]
  mov qword ptr [rbp-1176], rax
  mov qword ptr [rbp-1184], rax
  mov rax, [rbp-1152]
  mov qword ptr [rbp-1192], rax
  mov rsi, rax
  mov rdi, [rbp-1184]
  mov r11, [rdi]
  call r11
  mov qword ptr [rbp-1200], rax
  mov rdi, rax
  call vuna_Base_x46_Effect_x46_Host_x46_hostSync
  mov qword ptr [rbp-1208], rax
  mov rdi, 48
  call rt_alloc_fast
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-1216], rax
  lea rax, [rip + vuna_Base_x46_Effect_x46_Fs_x46_fsOpHIOHost_lam324]
  mov rdx, [rbp-1216]
  mov qword ptr [rdx], rax
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-24]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-1152]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-1176]
  mov qword ptr [rdx+32], rax
  mov rax, [rbp-1200]
  mov qword ptr [rdx+40], rax
  mov qword ptr [rbp-1224], rdx
  mov rax, [rbp-32]
  mov qword ptr [rbp-1232], rax
  mov rax, [rbp-1160]
  mov qword ptr [rbp-1240], rax
  mov rax, [rbp-1208]
  mov qword ptr [rbp-1248], rax
  mov rax, [rbp-1224]
  mov qword ptr [rbp-1256], rax
  mov rsi, [rbp-1248]
  mov rdx, rax
  mov rdi, [rbp-1240]
  mov r11, [rdi]
  call r11
  mov qword ptr [rbp-1264], rax
  call rt_alloc32
  mov qword ptr [rbp-1272], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1232]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1264]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  jmp .L312
  .L311:
  cmp rbx, 12
  jne .L342
  .L311x:
  mov rdx, [rbp-48]
  mov rax, [rdx+8]
  mov qword ptr [rbp-1280], rax
  mov rax, [rdx+16]
  mov qword ptr [rbp-1288], rax
  lea rax, [rip + vuna_static_vuna_Base_x46_Effect_x46_Fs_x46_fsOpHIOHost_lam344_2]
  mov qword ptr [rbp-1296], rax
  lea rax, [rip + vuna_static_vuna_gv_Base_x46_Effect_x46_Host_x46_hostSync_1]
  lea rax, [rip + vuna_static_vuna_Base_x46_Effect_x46_Fs_x46_fsOpHIOHost_lam353_2]
  mov qword ptr [rbp-1312], rax
  mov qword ptr [rbp-1320], rax
  mov rax, [rbp-1280]
  mov qword ptr [rbp-1328], rax
  mov rax, [rbp-1288]
  mov qword ptr [rbp-1336], rax
  mov rsi, [rbp-1328]
  mov rdx, rax
  mov rdi, [rbp-1320]
  mov r11, [rdi]
  call r11
  mov qword ptr [rbp-1344], rax
  mov rdi, rax
  call vuna_Base_x46_Effect_x46_Host_x46_hostSync
  mov qword ptr [rbp-1352], rax
  mov rdi, 56
  call rt_alloc_fast
  mov qword ptr [rbp-1360], rax
  lea rax, [rip + vuna_Base_x46_Effect_x46_Fs_x46_fsOpHIOHost_lam355]
  mov rdx, [rbp-1360]
  mov qword ptr [rdx], rax
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-24]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-1280]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-1288]
  mov qword ptr [rdx+32], rax
  mov rax, [rbp-1312]
  mov qword ptr [rdx+40], rax
  mov rax, [rbp-1344]
  mov qword ptr [rdx+48], rax
  mov qword ptr [rbp-1368], rdx
  mov rax, [rbp-32]
  mov qword ptr [rbp-1376], rax
  mov rax, [rbp-1296]
  mov qword ptr [rbp-1384], rax
  mov rax, [rbp-1352]
  mov qword ptr [rbp-1392], rax
  mov rax, [rbp-1368]
  mov qword ptr [rbp-1400], rax
  mov rsi, [rbp-1392]
  mov rdx, rax
  mov rdi, [rbp-1384]
  mov r11, [rdi]
  call r11
  mov qword ptr [rbp-1408], rax
  call rt_alloc32
  mov qword ptr [rbp-1416], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1376]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1408]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  jmp .L343
  .L342:
  cmp rbx, 13
  jne .L373
  .L342x:
  mov rdx, [rbp-48]
  mov rax, [rdx+8]
  mov qword ptr [rbp-1424], rax
  mov rax, [rdx+16]
  mov qword ptr [rbp-1432], rax
  lea rax, [rip + vuna_static_vuna_Base_x46_Effect_x46_Fs_x46_fsOpHIOHost_lam375_2]
  mov qword ptr [rbp-1440], rax
  lea rax, [rip + vuna_static_vuna_gv_Base_x46_Effect_x46_Host_x46_hostSync_1]
  lea rax, [rip + vuna_static_vuna_Base_x46_Effect_x46_Fs_x46_fsOpHIOHost_lam384_2]
  mov qword ptr [rbp-1456], rax
  mov qword ptr [rbp-1464], rax
  mov rax, [rbp-1424]
  mov qword ptr [rbp-1472], rax
  mov rax, [rbp-1432]
  mov qword ptr [rbp-1480], rax
  mov rsi, [rbp-1472]
  mov rdx, rax
  mov rdi, [rbp-1464]
  mov r11, [rdi]
  call r11
  mov qword ptr [rbp-1488], rax
  mov rdi, rax
  call vuna_Base_x46_Effect_x46_Host_x46_hostSync
  mov qword ptr [rbp-1496], rax
  mov rdi, 56
  call rt_alloc_fast
  mov qword ptr [rbp-1504], rax
  lea rax, [rip + vuna_Base_x46_Effect_x46_Fs_x46_fsOpHIOHost_lam386]
  mov rdx, [rbp-1504]
  mov qword ptr [rdx], rax
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-24]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-1424]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-1432]
  mov qword ptr [rdx+32], rax
  mov rax, [rbp-1456]
  mov qword ptr [rdx+40], rax
  mov rax, [rbp-1488]
  mov qword ptr [rdx+48], rax
  mov qword ptr [rbp-1512], rdx
  mov rax, [rbp-32]
  mov qword ptr [rbp-1520], rax
  mov rax, [rbp-1440]
  mov qword ptr [rbp-1528], rax
  mov rax, [rbp-1496]
  mov qword ptr [rbp-1536], rax
  mov rax, [rbp-1512]
  mov qword ptr [rbp-1544], rax
  mov rsi, [rbp-1536]
  mov rdx, rax
  mov rdi, [rbp-1528]
  mov r11, [rdi]
  call r11
  mov qword ptr [rbp-1552], rax
  call rt_alloc32
  mov qword ptr [rbp-1560], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1520]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1552]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  jmp .L374
  .L373:
  cmp rbx, 14
  jne .L404
  .L373x:
  mov rdx, [rbp-48]
  mov rax, [rdx+8]
  mov qword ptr [rbp-1568], rax
  lea rax, [rip + vuna_static_vuna_Base_x46_Effect_x46_Fs_x46_fsOpHIOHost_lam406_2]
  mov qword ptr [rbp-1576], rax
  lea rax, [rip + vuna_static_vuna_gv_Base_x46_Effect_x46_Host_x46_hostSync_1]
  lea rax, [rip + vuna_static_vuna_Base_x46_Effect_x46_Fs_x46_fsOpHIOHost_lam415_1]
  mov qword ptr [rbp-1592], rax
  mov qword ptr [rbp-1600], rax
  mov rax, [rbp-1568]
  mov qword ptr [rbp-1608], rax
  mov rsi, rax
  mov rdi, [rbp-1600]
  mov r11, [rdi]
  call r11
  mov qword ptr [rbp-1616], rax
  mov rdi, rax
  call vuna_Base_x46_Effect_x46_Host_x46_hostSync
  mov qword ptr [rbp-1624], rax
  mov rdi, 48
  call rt_alloc_fast
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-1632], rax
  lea rax, [rip + vuna_Base_x46_Effect_x46_Fs_x46_fsOpHIOHost_lam417]
  mov rdx, [rbp-1632]
  mov qword ptr [rdx], rax
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-24]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-1568]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-1592]
  mov qword ptr [rdx+32], rax
  mov rax, [rbp-1616]
  mov qword ptr [rdx+40], rax
  mov qword ptr [rbp-1640], rdx
  mov rax, [rbp-32]
  mov qword ptr [rbp-1648], rax
  mov rax, [rbp-1576]
  mov qword ptr [rbp-1656], rax
  mov rax, [rbp-1624]
  mov qword ptr [rbp-1664], rax
  mov rax, [rbp-1640]
  mov qword ptr [rbp-1672], rax
  mov rsi, [rbp-1664]
  mov rdx, rax
  mov rdi, [rbp-1656]
  mov r11, [rdi]
  call r11
  mov qword ptr [rbp-1680], rax
  call rt_alloc32
  mov qword ptr [rbp-1688], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1648]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1680]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  jmp .L405
  .L404:
  cmp rbx, 8
  jne .L440
  .L404x:
  mov rdx, [rbp-48]
  mov rax, [rdx+8]
  mov qword ptr [rbp-1696], rax
  lea rax, [rip + vuna_static_vuna_Base_x46_Effect_x46_Fs_x46_fsOpHIOHost_lam442_2]
  mov qword ptr [rbp-1704], rax
  lea rax, [rip + vuna_static_vuna_gv_Base_x46_Effect_x46_Host_x46_hostSync_1]
  lea rax, [rip + vuna_static_vuna_Base_x46_Effect_x46_Fs_x46_fsOpHIOHost_lam451_1]
  mov qword ptr [rbp-1728], rax
  mov rax, [rbp-1696]
  mov qword ptr [rbp-1736], rax
  mov rsi, rax
  mov rdi, [rbp-1728]
  mov r11, [rdi]
  call r11
  mov qword ptr [rbp-1744], rax
  mov rdi, rax
  call vuna_Base_x46_Effect_x46_Host_x46_hostSync
  mov qword ptr [rbp-1752], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-1760], rax
  lea rax, [rip + vuna_Base_x46_Effect_x46_Fs_x46_fsOpHIOHost_lam453]
  mov rdx, [rbp-1760]
  mov qword ptr [rdx], rax
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-24]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-1744]
  mov qword ptr [rdx+24], rax
  mov qword ptr [rbp-1768], rdx
  mov rax, [rbp-32]
  mov qword ptr [rbp-1776], rax
  mov rax, [rbp-1704]
  mov qword ptr [rbp-1784], rax
  mov rax, [rbp-1752]
  mov qword ptr [rbp-1792], rax
  mov rax, [rbp-1768]
  mov qword ptr [rbp-1800], rax
  mov rsi, [rbp-1792]
  mov rdx, rax
  mov rdi, [rbp-1784]
  mov r11, [rdi]
  call r11
  mov qword ptr [rbp-1808], rax
  call rt_alloc32
  mov qword ptr [rbp-1816], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1776]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1808]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  jmp .L441
  .L440:
  cmp rbx, 9
  jne .L458
  .L440x:
  mov rdx, [rbp-48]
  mov rax, [rdx+8]
  mov qword ptr [rbp-1824], rax
  lea rax, [rip + vuna_static_vuna_Base_x46_Effect_x46_Fs_x46_fsOpHIOHost_lam460_2]
  mov qword ptr [rbp-1832], rax
  lea rax, [rip + vuna_static_vuna_gv_Base_x46_Effect_x46_Host_x46_hostSync_1]
  lea rax, [rip + vuna_static_vuna_Base_x46_Effect_x46_Fs_x46_fsOpHIOHost_lam469_1]
  mov qword ptr [rbp-1848], rax
  mov qword ptr [rbp-1856], rax
  mov rax, [rbp-1824]
  mov qword ptr [rbp-1864], rax
  mov rsi, rax
  mov rdi, [rbp-1856]
  mov r11, [rdi]
  call r11
  mov qword ptr [rbp-1872], rax
  mov rdi, rax
  call vuna_Base_x46_Effect_x46_Host_x46_hostSync
  mov qword ptr [rbp-1880], rax
  mov rdi, 40
  call rt_alloc_fast
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-1888], rax
  lea rax, [rip + vuna_Base_x46_Effect_x46_Fs_x46_fsOpHIOHost_lam471]
  mov rdx, [rbp-1888]
  mov qword ptr [rdx], rax
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-24]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-1848]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-1872]
  mov qword ptr [rdx+32], rax
  mov qword ptr [rbp-1896], rdx
  mov rax, [rbp-32]
  mov qword ptr [rbp-1904], rax
  mov rax, [rbp-1832]
  mov qword ptr [rbp-1912], rax
  mov rax, [rbp-1880]
  mov qword ptr [rbp-1920], rax
  mov rax, [rbp-1896]
  mov qword ptr [rbp-1928], rax
  mov rsi, [rbp-1920]
  mov rdx, rax
  mov rdi, [rbp-1912]
  mov r11, [rdi]
  call r11
  mov qword ptr [rbp-1936], rax
  call rt_alloc32
  mov qword ptr [rbp-1944], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1904]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1936]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  jmp .L459
  .L458:
  cmp rbx, 10
  jne .L492
  .L458x:
  mov rdx, [rbp-48]
  mov rax, [rdx+8]
  mov qword ptr [rbp-1952], rax
  lea rax, [rip + vuna_static_vuna_Base_x46_Effect_x46_Fs_x46_fsOpHIOHost_lam494_2]
  mov qword ptr [rbp-1960], rax
  lea rax, [rip + vuna_static_vuna_Base_x46_Effect_x46_Fs_x46_fsOpHIOHost_lam503_2]
  mov qword ptr [rbp-1968], rax
  lea rax, [rip + vuna_static_vuna_gv_Base_x46_Effect_x46_Host_x46_hostSync_1]
  mov qword ptr [rbp-1976], rax
  lea rax, [rip + vuna_static_vuna_Base_x46_Effect_x46_Fs_x46_fsOpHIOHost_lam510_1]
  mov qword ptr [rbp-1984], rax
  mov qword ptr [rbp-1992], rax
  mov rax, [rbp-1952]
  mov qword ptr [rbp-2000], rax
  mov rsi, rax
  mov rdi, [rbp-1992]
  mov r11, [rdi]
  call r11
  mov qword ptr [rbp-2008], rax
  mov rdi, rax
  call vuna_Base_x46_Effect_x46_Host_x46_hostSync
  mov qword ptr [rbp-2016], rax
  mov rax, [rbp-1968]
  mov qword ptr [rbp-2024], rax
  lea rax, [rip + vuna_static_rt_gv_natFromInt_1]
  mov qword ptr [rbp-2032], rax
  mov rax, [rbp-2016]
  mov qword ptr [rbp-2040], rax
  mov rsi, [rbp-2032]
  mov rdx, rax
  mov rdi, [rbp-2024]
  mov r11, [rdi]
  call r11
  mov qword ptr [rbp-2048], rax
  mov rdi, 48
  call rt_alloc_fast
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-2056], rax
  lea rax, [rip + vuna_Base_x46_Effect_x46_Fs_x46_fsOpHIOHost_lam512]
  mov rdx, [rbp-2056]
  mov qword ptr [rdx], rax
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-24]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-1976]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-1984]
  mov qword ptr [rdx+32], rax
  mov rax, [rbp-2008]
  mov qword ptr [rdx+40], rax
  mov qword ptr [rbp-2064], rdx
  mov rax, [rbp-32]
  mov qword ptr [rbp-2072], rax
  mov rax, [rbp-1960]
  mov qword ptr [rbp-2080], rax
  mov rax, [rbp-2048]
  mov qword ptr [rbp-2088], rax
  mov rax, [rbp-2064]
  mov qword ptr [rbp-2096], rax
  mov rsi, [rbp-2088]
  mov rdx, rax
  mov rdi, [rbp-2080]
  mov r11, [rdi]
  call r11
  mov qword ptr [rbp-2104], rax
  call rt_alloc32
  mov qword ptr [rbp-2112], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-2072]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-2104]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  jmp .L493
  .L492:
  call rt_trap_impossible
  .L493:
  .L459:
  .L441:
  .L405:
  .L374:
  .L343:
  .L312:
  .L281:
  .L250:
  .L219:
  .L188:
  .L157:
  .L126:
  .L95:
  .L64:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Base_x46_Effect_x46_Fs_x46_handleFsHostHost_lam536
vuna_Base_x46_Effect_x46_Fs_x46_handleFsHostHost_lam536:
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
.globl vuna_Base_x46_Effect_x46_Fs_x46_handleFsHostHost_lam535
vuna_Base_x46_Effect_x46_Fs_x46_handleFsHostHost_lam535:
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-24], rsi
  call rt_alloc32
  mov qword ptr [rbp-32], rax
  lea rax, [rip + vuna_Base_x46_Effect_x46_Fs_x46_handleFsHostHost_lam536]
  mov rdx, [rbp-32]
  mov qword ptr [rdx], rax
  mov qword ptr [rdx+8], 2
  mov rax, [rbp-24]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_gv_Base_x46_Effect_x46_Fs_x46_fsOpHIOHost
vuna_gv_Base_x46_Effect_x46_Fs_x46_fsOpHIOHost:
  mov rdi, rsi
  mov rsi, rdx
  mov rdx, rcx
  mov rcx, r8
  jmp vuna_Base_x46_Effect_x46_Fs_x46_fsOpHIOHost
.globl vuna_Base_x46_Effect_x46_Fs_x46_handleFsHostHost_lam534
vuna_Base_x46_Effect_x46_Fs_x46_handleFsHostHost_lam534:
  push rbp
  mov rbp, rsp
  sub rsp, 144
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-144], 0
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-32], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov rax, [rdi+24]
  mov qword ptr [rbp-24], rax
  mov rax, rsi
  mov qword ptr [rbp-40], rdx
  lea rax, [rip + vuna_static_vuna_gv_Core_x46_handleCoreAtId_7]
  mov rdi, [rbp-16]
  call rt_effect_id
  mov qword ptr [rbp-56], rax
  lea rax, [rip + vuna_static_vuna_Base_x46_Effect_x46_Fs_x46_handleFsHostHost_lam535_1]
  mov qword ptr [rbp-64], rax
  lea rax, [rip + vuna_static_vuna_gv_Base_x46_Effect_x46_Fs_x46_fsOpHIOHost_4]
  mov qword ptr [rbp-72], rax
  lea rax, [rip + .Llit_10]
  mov qword ptr [rbp-80], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-88], rax
  mov rax, 371381598
  mov qword ptr [rbp-96], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-104], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-112], rax
  mov rax, [rbp-72]
  mov qword ptr [rbp-120], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-128], rax
  sub rsp, 8
  push rax
  mov rdi, [rbp-80]
  mov rsi, [rbp-88]
  mov rdx, [rbp-96]
  mov rcx, [rbp-104]
  mov r8, [rbp-112]
  mov r9, [rbp-120]
  call vuna_Core_x46_handleCoreAtId
  add rsp, 16
  mov qword ptr [rbp-136], rax
  mov rdi, rax
  mov rsi, [rbp-40]
  mov rsp, rbp
  pop rbp
  jmp rt_m_run_eff
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Base_x46_Effect_x46_Fs_x46_handleFsHostHost
vuna_Base_x46_Effect_x46_Fs_x46_handleFsHostHost:
  mov rax, 1858
  mov [rip + rt_alloc_owner], rax
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L533:
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-32], rax
  lea rax, [rip + vuna_Base_x46_Effect_x46_Fs_x46_handleFsHostHost_lam534]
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
.globl vuna_gv_Base_x46_Effect_x46_Fs_x46_handleFsHostHost
vuna_gv_Base_x46_Effect_x46_Fs_x46_handleFsHostHost:
  mov rdi, rsi
  mov rsi, rdx
  jmp vuna_Base_x46_Effect_x46_Fs_x46_handleFsHostHost
.globl vuna_Base_x46_Effect_x46_Fs_x46_runFsHost_lam538
vuna_Base_x46_Effect_x46_Fs_x46_runFsHost_lam538:
  push rbp
  mov rbp, rsp
  sub rsp, 80
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-24], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov rax, rsi
  mov qword ptr [rbp-32], rdx
  lea rax, [rip + vuna_static_vuna_gv_Core_x46_joinEff_1]
  lea rax, [rip + vuna_static_vuna_gv_Base_x46_Effect_x46_Fs_x46_handleFsHostHost_2]
  lea rax, [rip + .Llit_25]
  mov qword ptr [rbp-56], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-64], rax
  mov rdi, [rbp-56]
  mov rsi, rax
  call vuna_Base_x46_Effect_x46_Fs_x46_handleFsHostHost
  mov qword ptr [rbp-72], rax
  mov rdi, rax
  call vuna_Core_x46_joinEff
  mov qword ptr [rbp-80], rax
  mov rdi, rax
  mov rsi, [rbp-32]
  mov rsp, rbp
  pop rbp
  jmp rt_m_run_eff
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Base_x46_Effect_x46_Fs_x46_runFsHost
vuna_Base_x46_Effect_x46_Fs_x46_runFsHost:
  mov rax, 1859
  mov [rip + rt_alloc_owner], rax
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .p2align 4
  .L537:
  call rt_alloc32
  mov qword ptr [rbp-24], rax
  lea rax, [rip + vuna_Base_x46_Effect_x46_Fs_x46_runFsHost_lam538]
  mov rdx, [rbp-24]
  mov qword ptr [rdx], rax
  mov qword ptr [rdx+8], 2
  mov rax, [rbp-16]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Base_x46_Effect_x46_Fs_x46_fsErrorRet
vuna_Base_x46_Effect_x46_Fs_x46_fsErrorRet:
  mov rax, 1860
  mov [rip + rt_alloc_owner], rax
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .p2align 4
  .L539:
  mov rax, [rbp-16]
  mov qword ptr [rbp-24], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-24]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Base_x46_Effect_x46_Fs_x46_fsErrorOpHR
vuna_Base_x46_Effect_x46_Fs_x46_fsErrorOpHR:
  mov rax, 1861
  mov [rip + rt_alloc_owner], rax
  push rbp
  mov rbp, rsp
  sub rsp, 112
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov rax, rsi
  mov qword ptr [rbp-32], rdx
  mov rax, rcx
  .L540:
  mov rax, [rbp-16]
  mov qword ptr [rbp-48], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-56], rax
  cmp qword ptr [rbp-56], 0
  jne .L541
  mov rdx, [rbp-48]
  mov rax, [rdx+8]
  mov qword ptr [rbp-64], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-72], rax
  mov rdi, [rbp-64]
  call vuna_Base_x46_Effect_x46_Fs_x46_fsErrorText
  mov qword ptr [rbp-80], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-88], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-80]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-96], rdx
  call rt_alloc32
  mov qword ptr [rbp-104], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-72]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-96]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  jmp .L542
  .L541:
  call rt_trap_impossible
  .L542:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_gv_Base_x46_Effect_x46_Fs_x46_fsErrorRet
vuna_gv_Base_x46_Effect_x46_Fs_x46_fsErrorRet:
  mov rdi, rsi
  jmp vuna_Base_x46_Effect_x46_Fs_x46_fsErrorRet
.globl vuna_gv_Base_x46_Effect_x46_Fs_x46_fsErrorOpHR
vuna_gv_Base_x46_Effect_x46_Fs_x46_fsErrorOpHR:
  mov rdi, rsi
  mov rsi, rdx
  mov rdx, rcx
  mov rcx, r8
  jmp vuna_Base_x46_Effect_x46_Fs_x46_fsErrorOpHR
.globl vuna_Base_x46_Effect_x46_Fs_x46_runFsError_lam544
vuna_Base_x46_Effect_x46_Fs_x46_runFsError_lam544:
  push rbp
  mov rbp, rsp
  sub rsp, 144
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-144], 0
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-32], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov rax, [rdi+24]
  mov qword ptr [rbp-24], rax
  mov rax, rsi
  mov qword ptr [rbp-40], rdx
  lea rax, [rip + vuna_static_vuna_gv_Core_x46_handleCoreAtId_7]
  mov rdi, [rbp-16]
  call rt_effect_id
  mov qword ptr [rbp-56], rax
  lea rax, [rip + vuna_static_vuna_gv_Base_x46_Effect_x46_Fs_x46_fsErrorRet_1]
  mov qword ptr [rbp-64], rax
  lea rax, [rip + vuna_static_vuna_gv_Base_x46_Effect_x46_Fs_x46_fsErrorOpHR_4]
  mov qword ptr [rbp-72], rax
  lea rax, [rip + .Llit_11]
  mov qword ptr [rbp-80], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-88], rax
  mov rax, 1044473165
  mov qword ptr [rbp-96], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-104], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-112], rax
  mov rax, [rbp-72]
  mov qword ptr [rbp-120], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-128], rax
  sub rsp, 8
  push rax
  mov rdi, [rbp-80]
  mov rsi, [rbp-88]
  mov rdx, [rbp-96]
  mov rcx, [rbp-104]
  mov r8, [rbp-112]
  mov r9, [rbp-120]
  call vuna_Core_x46_handleCoreAtId
  add rsp, 16
  mov qword ptr [rbp-136], rax
  mov rdi, rax
  mov rsi, [rbp-40]
  mov rsp, rbp
  pop rbp
  jmp rt_m_run_eff
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Base_x46_Effect_x46_Fs_x46_runFsError
vuna_Base_x46_Effect_x46_Fs_x46_runFsError:
  mov rax, 1862
  mov [rip + rt_alloc_owner], rax
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L543:
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-32], rax
  lea rax, [rip + vuna_Base_x46_Effect_x46_Fs_x46_runFsError_lam544]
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
.globl vuna_Base_x46_Effect_x46_Fs_x46_runFsErrorHost_lam549
vuna_Base_x46_Effect_x46_Fs_x46_runFsErrorHost_lam549:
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
.globl vuna_Base_x46_Effect_x46_Fs_x46_runFsErrorHost_lam552
vuna_Base_x46_Effect_x46_Fs_x46_runFsErrorHost_lam552:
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
  mov rdi, [rbp-16]
  call rt_prim_eff_eprint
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
.globl vuna_Base_x46_Effect_x46_Fs_x46_runFsErrorHost_lam554
vuna_Base_x46_Effect_x46_Fs_x46_runFsErrorHost_lam554:
  push rbp
  mov rbp, rsp
  sub rsp, 48
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-16], 0
  mov rax, rsi
  mov qword ptr [rbp-32], rdx
  mov rdi, 1
  call rt_prim_eff_exit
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
.globl vuna_Base_x46_Effect_x46_Fs_x46_runFsErrorHost_lam556
vuna_Base_x46_Effect_x46_Fs_x46_runFsErrorHost_lam556:
  push rbp
  mov rbp, rsp
  sub rsp, 48
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-16], 0
  mov rax, rsi
  mov qword ptr [rbp-24], rdx
  lea rax, [rip + .Llit_28]
  mov qword ptr [rbp-32], rax
  mov rdi, rax
  call rt_prim_fail
  mov qword ptr [rbp-40], rax
  mov rdi, rax
  mov rsi, [rbp-24]
  mov rsp, rbp
  pop rbp
  jmp rt_m_run_eff
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Base_x46_Effect_x46_Fs_x46_runFsErrorHost_lam555
vuna_Base_x46_Effect_x46_Fs_x46_runFsErrorHost_lam555:
  push rbp
  mov rbp, rsp
  sub rsp, 16
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], 0
  mov rax, rsi
  lea rax, [rip + vuna_static_vuna_Base_x46_Effect_x46_Fs_x46_runFsErrorHost_lam556_2]
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Base_x46_Effect_x46_Fs_x46_runFsErrorHost_lam558
vuna_Base_x46_Effect_x46_Fs_x46_runFsErrorHost_lam558:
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
  jne .L559
  mov rsi, [rbp-80]
  mov rdx, [rbp-88]
  mov rdi, [rbp-72]
  mov r11, [rdi]
  call r11
  jmp .L560
  .L559:
  mov rax, [rbp-88]
  push rax
  mov rax, [rbp-80]
  push rax
  mov rdx, rsp
  mov rsi, 2
  mov rdi, [rbp-72]
  call rt_apply
  add rsp, 16
  .L560:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Base_x46_Effect_x46_Fs_x46_runFsErrorHost_lam557
vuna_Base_x46_Effect_x46_Fs_x46_runFsErrorHost_lam557:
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
  lea rax, [rip + vuna_Base_x46_Effect_x46_Fs_x46_runFsErrorHost_lam558]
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
  jne .L561
  mov rsi, [rbp-56]
  mov rdx, [rbp-72]
  mov rdi, [rbp-48]
  mov r11, [rdi]
  call r11
  jmp .L562
  .L561:
  mov rax, [rbp-72]
  push rax
  mov rax, [rbp-56]
  push rax
  mov rdx, rsp
  mov rsi, 2
  mov rdi, [rbp-48]
  call rt_apply
  add rsp, 16
  .L562:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Base_x46_Effect_x46_Fs_x46_runFsErrorHost_lam553
vuna_Base_x46_Effect_x46_Fs_x46_runFsErrorHost_lam553:
  push rbp
  mov rbp, rsp
  sub rsp, 48
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], 0
  mov rax, rsi
  lea rax, [rip + vuna_static_vuna_Base_x46_Effect_x46_Fs_x46_runFsErrorHost_lam554_2]
  mov qword ptr [rbp-24], rax
  mov rdi, rax
  call vuna_Base_x46_Effect_x46_Host_x46_hostSync
  mov qword ptr [rbp-32], rax
  lea rax, [rip + vuna_static_vuna_Base_x46_Effect_x46_Fs_x46_runFsErrorHost_lam555_1]
  mov qword ptr [rbp-40], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-48], rax
  lea rax, [rip + vuna_Base_x46_Effect_x46_Fs_x46_runFsErrorHost_lam557]
  mov rdx, [rbp-48]
  mov qword ptr [rdx], rax
  mov qword ptr [rdx+8], 2
  mov rax, [rbp-32]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-40]
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Base_x46_Effect_x46_Fs_x46_runFsErrorHost_lam564
vuna_Base_x46_Effect_x46_Fs_x46_runFsErrorHost_lam564:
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
  jne .L565
  mov rsi, [rbp-80]
  mov rdx, [rbp-88]
  mov rdi, [rbp-72]
  mov r11, [rdi]
  call r11
  jmp .L566
  .L565:
  mov rax, [rbp-88]
  push rax
  mov rax, [rbp-80]
  push rax
  mov rdx, rsp
  mov rsi, 2
  mov rdi, [rbp-72]
  call rt_apply
  add rsp, 16
  .L566:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Base_x46_Effect_x46_Fs_x46_runFsErrorHost_lam563
vuna_Base_x46_Effect_x46_Fs_x46_runFsErrorHost_lam563:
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
  lea rax, [rip + vuna_Base_x46_Effect_x46_Fs_x46_runFsErrorHost_lam564]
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
  jne .L567
  mov rsi, [rbp-56]
  mov rdx, [rbp-72]
  mov rdi, [rbp-48]
  mov r11, [rdi]
  call r11
  jmp .L568
  .L567:
  mov rax, [rbp-72]
  push rax
  mov rax, [rbp-56]
  push rax
  mov rdx, rsp
  mov rsi, 2
  mov rdi, [rbp-48]
  call rt_apply
  add rsp, 16
  .L568:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Base_x46_Effect_x46_Fs_x46_runFsErrorHost_lam546
vuna_Base_x46_Effect_x46_Fs_x46_runFsErrorHost_lam546:
  push rbp
  mov rbp, rsp
  sub rsp, 112
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], 0
  mov rax, rsi
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-32], rax
  cmp qword ptr [rbp-32], 0
  jne .L547
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov qword ptr [rbp-40], rax
  call rt_alloc32
  mov qword ptr [rbp-48], rax
  lea rax, [rip + vuna_Base_x46_Effect_x46_Fs_x46_runFsErrorHost_lam549]
  mov rdx, [rbp-48]
  mov qword ptr [rdx], rax
  mov qword ptr [rdx+8], 2
  mov rax, [rbp-40]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  jmp .L548
  .L547:
  cmp qword ptr [rbp-32], 1
  jne .L550
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov qword ptr [rbp-56], rax
  lea rax, [rip + .Llit_26]
  mov qword ptr [rbp-64], rax
  mov rsi, [rbp-56]
  mov rdi, rax
  call rt_str_concat
  mov qword ptr [rbp-64], rax
  lea rax, [rip + .Llit_27]
  mov rsi, rax
  mov rdi, [rbp-64]
  call rt_str_concat
  mov qword ptr [rbp-64], rax
  mov qword ptr [rbp-72], rax
  call rt_alloc32
  mov qword ptr [rbp-80], rax
  lea rax, [rip + vuna_Base_x46_Effect_x46_Fs_x46_runFsErrorHost_lam552]
  mov rdx, [rbp-80]
  mov qword ptr [rdx], rax
  mov qword ptr [rdx+8], 2
  mov rax, [rbp-72]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-88], rax
  mov rdi, rax
  call vuna_Base_x46_Effect_x46_Host_x46_hostSync
  mov qword ptr [rbp-96], rax
  lea rax, [rip + vuna_static_vuna_Base_x46_Effect_x46_Fs_x46_runFsErrorHost_lam553_1]
  mov qword ptr [rbp-104], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-112], rax
  lea rax, [rip + vuna_Base_x46_Effect_x46_Fs_x46_runFsErrorHost_lam563]
  mov rdx, [rbp-112]
  mov qword ptr [rdx], rax
  mov qword ptr [rdx+8], 2
  mov rax, [rbp-96]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-104]
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  jmp .L551
  .L550:
  call rt_trap_impossible
  .L551:
  .L548:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Base_x46_Effect_x46_Fs_x46_runFsErrorHost_lam570
vuna_Base_x46_Effect_x46_Fs_x46_runFsErrorHost_lam570:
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
  jne .L571
  mov rsi, [rbp-80]
  mov rdx, [rbp-88]
  mov rdi, [rbp-72]
  mov r11, [rdi]
  call r11
  jmp .L572
  .L571:
  mov rax, [rbp-88]
  push rax
  mov rax, [rbp-80]
  push rax
  mov rdx, rsp
  mov rsi, 2
  mov rdi, [rbp-72]
  call rt_apply
  add rsp, 16
  .L572:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Base_x46_Effect_x46_Fs_x46_runFsErrorHost_lam569
vuna_Base_x46_Effect_x46_Fs_x46_runFsErrorHost_lam569:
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
  lea rax, [rip + vuna_Base_x46_Effect_x46_Fs_x46_runFsErrorHost_lam570]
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
  jne .L573
  mov rsi, [rbp-56]
  mov rdx, [rbp-72]
  mov rdi, [rbp-48]
  mov r11, [rdi]
  call r11
  jmp .L574
  .L573:
  mov rax, [rbp-72]
  push rax
  mov rax, [rbp-56]
  push rax
  mov rdx, rsp
  mov rsi, 2
  mov rdi, [rbp-48]
  call rt_apply
  add rsp, 16
  .L574:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Base_x46_Effect_x46_Fs_x46_runFsErrorHost
vuna_Base_x46_Effect_x46_Fs_x46_runFsErrorHost:
  mov rax, 1863
  mov [rip + rt_alloc_owner], rax
  push rbp
  mov rbp, rsp
  sub rsp, 64
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L545:
  lea rax, [rip + .Llit_11]
  mov qword ptr [rbp-24], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-32], rax
  mov rdi, [rbp-24]
  mov rsi, rax
  call vuna_Base_x46_Effect_x46_Fs_x46_runFsError
  mov qword ptr [rbp-40], rax
  lea rax, [rip + vuna_static_vuna_Base_x46_Effect_x46_Fs_x46_runFsErrorHost_lam546_1]
  mov qword ptr [rbp-48], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-56], rax
  lea rax, [rip + vuna_Base_x46_Effect_x46_Fs_x46_runFsErrorHost_lam569]
  mov rdx, [rbp-56]
  mov qword ptr [rdx], rax
  mov qword ptr [rdx+8], 2
  mov rax, [rbp-40]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-48]
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_gv_Base_x46_Effect_x46_Fs_x46_fsMakeDir
vuna_gv_Base_x46_Effect_x46_Fs_x46_fsMakeDir:
  mov rdi, rsi
  mov rsi, rdx
  jmp vuna_Base_x46_Effect_x46_Fs_x46_fsMakeDir
.globl vuna_gv_Base_x46_Effect_x46_Fs_x46_fsFileExists
vuna_gv_Base_x46_Effect_x46_Fs_x46_fsFileExists:
  mov rdi, rsi
  mov rsi, rdx
  jmp vuna_Base_x46_Effect_x46_Fs_x46_fsFileExists
.globl vuna_gv_Base_x46_Effect_x46_Fs_x46_fsReadFile
vuna_gv_Base_x46_Effect_x46_Fs_x46_fsReadFile:
  mov rdi, rsi
  mov rsi, rdx
  jmp vuna_Base_x46_Effect_x46_Fs_x46_fsReadFile
.globl vuna_gv_Base_x46_Effect_x46_Fs_x46_fsIsDirectory
vuna_gv_Base_x46_Effect_x46_Fs_x46_fsIsDirectory:
  mov rdi, rsi
  mov rsi, rdx
  jmp vuna_Base_x46_Effect_x46_Fs_x46_fsIsDirectory
.section .note.GNU-stack,"",@progbits
