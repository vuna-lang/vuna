.intel_syntax noprefix
.section .text
.globl vuna_Vuna_x46_Compiler_x46_Frontend_x46_Canonical_x46_Pkg_x46_contentTag
vuna_Vuna_x46_Compiler_x46_Frontend_x46_Canonical_x46_Pkg_x46_contentTag:
  mov rax, 1
  ret
.globl vuna_Vuna_x46_Compiler_x46_Frontend_x46_Canonical_x46_Pkg_x46_identityTag
vuna_Vuna_x46_Compiler_x46_Frontend_x46_Canonical_x46_Pkg_x46_identityTag:
  mov rax, 2
  ret
.globl vuna_Vuna_x46_Compiler_x46_Frontend_x46_Canonical_x46_Pkg_x46_encFile
vuna_Vuna_x46_Compiler_x46_Frontend_x46_Canonical_x46_Pkg_x46_encFile:
  push rbp
  mov rbp, rsp
  sub rsp, 80
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L0:
  mov rax, [rbp-16]
  mov qword ptr [rbp-32], rax
  mov rdx, [rbp-32]
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-48], rax
  mov rdx, [rbp-48]
  mov rax, [rdx+8]
  mov qword ptr [rbp-56], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-64], rax
  mov rdi, [rbp-56]
  mov rsi, [rbp-64]
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Bytes_x46_encStr
  mov qword ptr [rbp-72], rax
  mov rdi, [rbp-40]
  mov rsi, [rbp-72]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Bytes_x46_encStr
.globl vuna_gv_Vuna_x46_Compiler_x46_Frontend_x46_Canonical_x46_Pkg_x46_encFile
vuna_gv_Vuna_x46_Compiler_x46_Frontend_x46_Canonical_x46_Pkg_x46_encFile:
  mov rdi, rsi
  mov rsi, rdx
  jmp vuna_Vuna_x46_Compiler_x46_Frontend_x46_Canonical_x46_Pkg_x46_encFile
.globl vuna_Vuna_x46_Compiler_x46_Frontend_x46_Canonical_x46_Pkg_x46_encFiles
vuna_Vuna_x46_Compiler_x46_Frontend_x46_Canonical_x46_Pkg_x46_encFiles:
  push rbp
  mov rbp, rsp
  sub rsp, 64
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L1:
  mov rax, [rip + rt_caf_Vuna_x46_Compiler_x46_Frontend_x46_Canonical_x46_Pkg_x46_contentTag]
  mov qword ptr [rbp-32], rax
  lea rax, [rip + vuna_static_vuna_gv_Vuna_x46_Compiler_x46_Frontend_x46_Canonical_x46_Pkg_x46_encFile_2]
  mov qword ptr [rbp-40], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-48], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-56], rax
  mov rdi, [rbp-40]
  mov rsi, [rbp-48]
  mov rdx, [rbp-56]
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Bytes_x46_encList
  mov qword ptr [rbp-64], rax
  mov rdi, [rbp-32]
  mov rsi, [rbp-64]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Bytes_x46_encTag
.globl vuna_gv_Vuna_x46_Compiler_x46_Frontend_x46_Canonical_x46_Pkg_x46_encFiles
vuna_gv_Vuna_x46_Compiler_x46_Frontend_x46_Canonical_x46_Pkg_x46_encFiles:
  mov rdi, rsi
  mov rsi, rdx
  jmp vuna_Vuna_x46_Compiler_x46_Frontend_x46_Canonical_x46_Pkg_x46_encFiles
.globl vuna_Vuna_x46_Compiler_x46_Frontend_x46_Canonical_x46_Pkg_x46_encPackageContent
vuna_Vuna_x46_Compiler_x46_Frontend_x46_Canonical_x46_Pkg_x46_encPackageContent:
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .p2align 4
  .L2:
  lea rax, [rip + vuna_static_vuna_gv_Vuna_x46_Compiler_x46_Frontend_x46_Canonical_x46_Pkg_x46_encFiles_2]
  mov qword ptr [rbp-24], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-32], rax
  mov rdi, [rbp-24]
  mov rsi, [rbp-32]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Bytes_x46_encTop
.globl vuna_Vuna_x46_Compiler_x46_Frontend_x46_Canonical_x46_Pkg_x46_hashFile
vuna_Vuna_x46_Compiler_x46_Frontend_x46_Canonical_x46_Pkg_x46_hashFile:
  push rbp
  mov rbp, rsp
  sub rsp, 64
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L3:
  mov rax, [rbp-16]
  mov qword ptr [rbp-24], rax
  mov rdx, [rbp-24]
  mov rax, [rdx]
  mov qword ptr [rbp-32], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-40], rax
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov qword ptr [rbp-48], rax
  mov rdi, [rbp-48]
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Hash_x46_contentAddress
  mov qword ptr [rbp-56], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-64], rax
  mov rax, [rbp-32]
  mov rdx, [rbp-64]
  mov qword ptr [rdx], rax
  mov rax, [rbp-56]
  mov rdx, [rbp-64]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-64]
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_gv_Vuna_x46_Compiler_x46_Frontend_x46_Canonical_x46_Pkg_x46_hashFile
vuna_gv_Vuna_x46_Compiler_x46_Frontend_x46_Canonical_x46_Pkg_x46_hashFile:
  mov rdi, rsi
  jmp vuna_Vuna_x46_Compiler_x46_Frontend_x46_Canonical_x46_Pkg_x46_hashFile
.globl vuna_Vuna_x46_Compiler_x46_Frontend_x46_Canonical_x46_Pkg_x46_identityOfSource
vuna_Vuna_x46_Compiler_x46_Frontend_x46_Canonical_x46_Pkg_x46_identityOfSource:
  push rbp
  mov rbp, rsp
  sub rsp, 112
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L4:
  mov rax, [rbp-16]
  mov qword ptr [rbp-24], rax
  mov rdx, [rbp-24]
  mov rax, [rdx]
  mov qword ptr [rbp-32], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-40], rax
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov qword ptr [rbp-48], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-56], rax
  mov rdx, [rbp-56]
  mov rax, [rdx+16]
  mov qword ptr [rbp-64], rax
  lea rax, [rip + vuna_static_vuna_gv_Vuna_x46_Compiler_x46_Frontend_x46_Canonical_x46_Pkg_x46_hashFile_1]
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-80], rax
  mov rdx, [rbp-80]
  mov rax, [rdx+24]
  mov qword ptr [rbp-88], rax
  mov rdi, [rbp-72]
  mov rsi, [rbp-88]
  call vuna_Base_x46_Data_x46_List_x46_map
  mov qword ptr [rbp-96], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-104], rax
  mov rax, [rbp-32]
  mov rdx, [rbp-104]
  mov qword ptr [rdx], rax
  mov rax, [rbp-48]
  mov rdx, [rbp-104]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-64]
  mov rdx, [rbp-104]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-96]
  mov rdx, [rbp-104]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-104]
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Frontend_x46_Canonical_x46_Pkg_x46_encStrPair
vuna_Vuna_x46_Compiler_x46_Frontend_x46_Canonical_x46_Pkg_x46_encStrPair:
  push rbp
  mov rbp, rsp
  sub rsp, 64
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L5:
  mov rdi, [rbp-16]
  call vuna_Base_x46_Data_x46_Pair_x46_firstOf
  mov qword ptr [rbp-32], rax
  mov rdi, [rbp-16]
  call vuna_Base_x46_Data_x46_Pair_x46_secondOf
  mov qword ptr [rbp-40], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-48], rax
  mov rdi, [rbp-40]
  mov rsi, [rbp-48]
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Bytes_x46_encStr
  mov qword ptr [rbp-56], rax
  mov rdi, [rbp-32]
  mov rsi, [rbp-56]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Bytes_x46_encStr
.globl vuna_gv_Vuna_x46_Compiler_x46_Frontend_x46_Canonical_x46_Pkg_x46_encStrPair
vuna_gv_Vuna_x46_Compiler_x46_Frontend_x46_Canonical_x46_Pkg_x46_encStrPair:
  mov rdi, rsi
  mov rsi, rdx
  jmp vuna_Vuna_x46_Compiler_x46_Frontend_x46_Canonical_x46_Pkg_x46_encStrPair
.globl vuna_Vuna_x46_Compiler_x46_Frontend_x46_Canonical_x46_Pkg_x46_encIdentity
vuna_Vuna_x46_Compiler_x46_Frontend_x46_Canonical_x46_Pkg_x46_encIdentity:
  push rbp
  mov rbp, rsp
  sub rsp, 160
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L6:
  mov rax, [rip + rt_caf_Vuna_x46_Compiler_x46_Frontend_x46_Canonical_x46_Pkg_x46_identityTag]
  mov qword ptr [rbp-32], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-40], rax
  mov rdx, [rbp-40]
  mov rax, [rdx]
  mov qword ptr [rbp-48], rax
  lea rax, [rip + vuna_static_vuna_gv_Vuna_x46_Compiler_x46_Base_x46_Bytes_x46_encStr_2]
  mov qword ptr [rbp-56], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-64], rax
  mov rdx, [rbp-64]
  mov rax, [rdx+8]
  mov qword ptr [rbp-72], rax
  lea rax, [rip + vuna_static_vuna_gv_Vuna_x46_Compiler_x46_Frontend_x46_Canonical_x46_Pkg_x46_encStrPair_2]
  mov qword ptr [rbp-80], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-88], rax
  mov rdx, [rbp-88]
  mov rax, [rdx+16]
  mov qword ptr [rbp-96], rax
  lea rax, [rip + vuna_static_vuna_gv_Vuna_x46_Compiler_x46_Frontend_x46_Canonical_x46_Pkg_x46_encStrPair_2]
  mov qword ptr [rbp-104], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-112], rax
  mov rdx, [rbp-112]
  mov rax, [rdx+24]
  mov qword ptr [rbp-120], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-128], rax
  mov rdi, [rbp-104]
  mov rsi, [rbp-120]
  mov rdx, [rbp-128]
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Bytes_x46_encList
  mov qword ptr [rbp-136], rax
  mov rdi, [rbp-80]
  mov rsi, [rbp-96]
  mov rdx, [rbp-136]
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Bytes_x46_encList
  mov qword ptr [rbp-144], rax
  mov rdi, [rbp-56]
  mov rsi, [rbp-72]
  mov rdx, [rbp-144]
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Bytes_x46_encList
  mov qword ptr [rbp-152], rax
  mov rdi, [rbp-48]
  mov rsi, [rbp-152]
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Bytes_x46_encStr
  mov qword ptr [rbp-160], rax
  mov rdi, [rbp-32]
  mov rsi, [rbp-160]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Bytes_x46_encTag
.globl vuna_gv_Vuna_x46_Compiler_x46_Frontend_x46_Canonical_x46_Pkg_x46_encIdentity
vuna_gv_Vuna_x46_Compiler_x46_Frontend_x46_Canonical_x46_Pkg_x46_encIdentity:
  mov rdi, rsi
  mov rsi, rdx
  jmp vuna_Vuna_x46_Compiler_x46_Frontend_x46_Canonical_x46_Pkg_x46_encIdentity
.globl vuna_Vuna_x46_Compiler_x46_Frontend_x46_Canonical_x46_Pkg_x46_encPackageIdentity
vuna_Vuna_x46_Compiler_x46_Frontend_x46_Canonical_x46_Pkg_x46_encPackageIdentity:
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .p2align 4
  .L7:
  lea rax, [rip + vuna_static_vuna_gv_Vuna_x46_Compiler_x46_Frontend_x46_Canonical_x46_Pkg_x46_encIdentity_2]
  mov qword ptr [rbp-24], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-32], rax
  mov rdi, [rbp-24]
  mov rsi, [rbp-32]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Bytes_x46_encTop
.section .note.GNU-stack,"",@progbits
