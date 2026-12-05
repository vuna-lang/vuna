.intel_syntax noprefix
.section .rodata
.Llit_0:
  .quad 11
  .ascii "vuna-addr 1"
.section .text
.globl vuna_Vuna_x46_Compiler_x46_Loader_x46_ContentAddress_x46_addrSchema
vuna_Vuna_x46_Compiler_x46_Loader_x46_ContentAddress_x46_addrSchema:
  lea rax, [rip + .Llit_0]
  ret
.globl vuna_Vuna_x46_Compiler_x46_Loader_x46_ContentAddress_x46_hashHex
vuna_Vuna_x46_Compiler_x46_Loader_x46_ContentAddress_x46_hashHex:
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .p2align 4
  .L0:
  mov rdi, [rbp-16]
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Hash_x46_digestOfString
  mov qword ptr [rbp-24], rax
  mov rdi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Hash_x46_digestHex
.globl vuna_Vuna_x46_Compiler_x46_Loader_x46_ContentAddress_x46_addrOf
vuna_Vuna_x46_Compiler_x46_Loader_x46_ContentAddress_x46_addrOf:
  push rbp
  mov rbp, rsp
  sub rsp, 80
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L1:
  lea rax, [rip + vuna_static_vuna_gv_Vuna_x46_Compiler_x46_Base_x46_Encoding_x46_encList_3]
  mov qword ptr [rbp-24], rax
  lea rax, [rip + vuna_static_vuna_gv_Vuna_x46_Compiler_x46_Base_x46_Encoding_x46_encStr_2]
  mov qword ptr [rbp-32], rax
  mov rax, [rbp-24]
  mov rax, [rax+8]
  cmp rax, 1
  jne .L2
  mov rsi, [rbp-32]
  mov rdi, [rbp-24]
  mov r11, [rdi]
  call r11
  jmp .L3
  .L2:
  sub rsp, 8
  mov rax, [rbp-32]
  push rax
  mov rdx, rsp
  mov rsi, 1
  mov rdi, [rbp-24]
  call rt_apply
  add rsp, 16
  .L3:
  mov qword ptr [rbp-40], rax
  mov rax, [rip + rt_caf_Vuna_x46_Compiler_x46_Loader_x46_ContentAddress_x46_addrSchema]
  mov qword ptr [rbp-48], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-56], rax
  call rt_alloc32
  mov qword ptr [rbp-64], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-48]
  mov rdx, [rbp-64]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-56]
  mov rdx, [rbp-64]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-72], rax
  mov rdi, [rbp-40]
  mov rsi, rax
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Encoding_x46_encTop
  mov qword ptr [rbp-80], rax
  mov rdi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Loader_x46_ContentAddress_x46_hashHex
.globl vuna_Vuna_x46_Compiler_x46_Loader_x46_ContentAddress_x46_importNameOf
vuna_Vuna_x46_Compiler_x46_Loader_x46_ContentAddress_x46_importNameOf:
  push rbp
  mov rbp, rsp
  sub rsp, 64
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .p2align 4
  .L4:
  mov rax, [rbp-16]
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-32], rax
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov rdx, [rbp-24]
  mov rax, [rdx+16]
  mov rdx, [rbp-24]
  mov rax, [rdx+24]
  mov rax, [rbp-32]
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Loader_x46_ContentAddress_x46_exportItemDep
vuna_Vuna_x46_Compiler_x46_Loader_x46_ContentAddress_x46_exportItemDep:
  push rbp
  mov rbp, rsp
  sub rsp, 144
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L5:
  mov rax, [rbp-16]
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-32], rax
  cmp qword ptr [rbp-32], 4
  jne .L6
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov qword ptr [rbp-40], rax
  mov rdx, [rbp-24]
  mov rax, [rdx+16]
  mov rdx, [rbp-24]
  mov rax, [rdx+24]
  mov rax, [rbp-40]
  mov qword ptr [rbp-64], rax
  call rt_alloc16
  mov qword ptr [rbp-72], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov qword ptr [rbp-80], rdx
  call rt_alloc32
  mov qword ptr [rbp-88], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-64]
  mov rdx, [rbp-88]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-80]
  mov rdx, [rbp-88]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  jmp .L7
  .L6:
  cmp qword ptr [rbp-32], 3
  jne .L8
  .L6x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov qword ptr [rbp-96], rax
  mov rdx, [rbp-24]
  mov rax, [rdx+16]
  mov rax, [rbp-96]
  mov qword ptr [rbp-112], rax
  call rt_alloc16
  mov qword ptr [rbp-120], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov qword ptr [rbp-128], rdx
  call rt_alloc32
  mov qword ptr [rbp-136], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-112]
  mov rdx, [rbp-136]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-128]
  mov rdx, [rbp-136]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  jmp .L9
  .L8:
  call rt_alloc16
  mov qword ptr [rbp-144], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  .L9:
  .L7:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Loader_x46_ContentAddress_x46_dedupNames
vuna_Vuna_x46_Compiler_x46_Loader_x46_ContentAddress_x46_dedupNames:
  push rbp
  mov rbp, rsp
  sub rsp, 80
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L10:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-32], rax
  cmp qword ptr [rbp-32], 1
  jne .L11
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov qword ptr [rbp-40], rax
  mov rdx, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-48], rax
  mov rdi, [rbp-40]
  mov rsi, rax
  call vuna_Base_x46_Data_x46_List_x46_memName
  test rax, rax
  je .L13
  mov rax, [rbp-48]
  mov qword ptr [rbp-16], rax
  jmp .L10
  .L13:
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-56], rax
  mov rdi, [rbp-48]
  mov qword ptr [rbp-48], 0
  call vuna_Vuna_x46_Compiler_x46_Loader_x46_ContentAddress_x46_dedupNames
  mov qword ptr [rbp-64], rax
  call rt_alloc32
  mov qword ptr [rbp-72], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov rdx, [rbp-72]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov rdx, [rbp-72]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  .L14:
  jmp .L12
  .L11:
  cmp qword ptr [rbp-32], 0
  jne .L15
  .L11x:
  call rt_alloc16
  mov qword ptr [rbp-80], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  mov qword ptr [rbp-80], 0
  jmp .L16
  .L15:
  call rt_trap_impossible
  .L16:
  .L12:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_gv_Vuna_x46_Compiler_x46_Loader_x46_ContentAddress_x46_importNameOf
vuna_gv_Vuna_x46_Compiler_x46_Loader_x46_ContentAddress_x46_importNameOf:
  mov rdi, rsi
  jmp vuna_Vuna_x46_Compiler_x46_Loader_x46_ContentAddress_x46_importNameOf
.globl vuna_gv_Vuna_x46_Compiler_x46_Loader_x46_ContentAddress_x46_exportItemDep
vuna_gv_Vuna_x46_Compiler_x46_Loader_x46_ContentAddress_x46_exportItemDep:
  mov rdi, rsi
  jmp vuna_Vuna_x46_Compiler_x46_Loader_x46_ContentAddress_x46_exportItemDep
.globl vuna_Vuna_x46_Compiler_x46_Loader_x46_ContentAddress_x46_importNamesOfHeader
vuna_Vuna_x46_Compiler_x46_Loader_x46_ContentAddress_x46_importNamesOfHeader:
  push rbp
  mov rbp, rsp
  sub rsp, 80
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L17:
  lea rax, [rip + vuna_static_vuna_gv_Vuna_x46_Compiler_x46_Loader_x46_ContentAddress_x46_importNameOf_1]
  mov qword ptr [rbp-32], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-40], rax
  mov rdi, [rbp-32]
  mov rsi, rax
  call vuna_Base_x46_Data_x46_List_x46_map
  mov qword ptr [rbp-48], rax
  lea rax, [rip + vuna_static_vuna_gv_Vuna_x46_Compiler_x46_Loader_x46_ContentAddress_x46_exportItemDep_1]
  mov qword ptr [rbp-56], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-64], rax
  mov rdi, [rbp-56]
  mov rsi, rax
  call vuna_Base_x46_Data_x46_List_x46_concatMap
  mov qword ptr [rbp-72], rax
  mov rdi, [rbp-48]
  mov rsi, rax
  call vuna_Base_x46_Data_x46_List_x46_append
  mov qword ptr [rbp-80], rax
  mov rdi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Loader_x46_ContentAddress_x46_dedupNames
.section .note.GNU-stack,"",@progbits
