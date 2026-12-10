.intel_syntax noprefix
.section .rodata
.Llit_0:
  .quad 11
  .ascii "vuna-addr 1"
.section .text
.globl vuna_Vunac_x46_Loader_x46_ContentAddress_x46_addrSchema
vuna_Vunac_x46_Loader_x46_ContentAddress_x46_addrSchema:
  mov rax, 1155
  mov [rip + rt_alloc_owner], rax
  lea rax, [rip + .Llit_0]
  ret
.globl vuna_Vunac_x46_Loader_x46_ContentAddress_x46_hashHex
vuna_Vunac_x46_Loader_x46_ContentAddress_x46_hashHex:
  mov rax, 1156
  mov [rip + rt_alloc_owner], rax
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .p2align 4
  .L0:
  mov rdi, [rbp-16]
  call vuna_Vunac_x46_Base_x46_Hash_x46_digestOfString
  mov qword ptr [rbp-24], rax
  mov rdi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vunac_x46_Base_x46_Hash_x46_digestHex
.globl vuna_Vunac_x46_Loader_x46_ContentAddress_x46_addrOf
vuna_Vunac_x46_Loader_x46_ContentAddress_x46_addrOf:
  mov rax, 1157
  mov [rip + rt_alloc_owner], rax
  push rbp
  mov rbp, rsp
  sub rsp, 64
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L1:
  mov rax, [rip + rt_caf_Vunac_x46_Loader_x46_ContentAddress_x46_addrSchema]
  mov qword ptr [rbp-24], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-32], rax
  call rt_alloc32
  mov qword ptr [rbp-40], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-24]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-32]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-48], rax
  mov rdi, rax
  call vuna_Vunac_x46_Base_x46_Encoding_x46_encTop_x36_s9081
  mov qword ptr [rbp-56], rax
  mov rdi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vunac_x46_Loader_x46_ContentAddress_x46_hashHex
.globl vuna_Vunac_x46_Loader_x46_ContentAddress_x46_importNameOf
vuna_Vunac_x46_Loader_x46_ContentAddress_x46_importNameOf:
  mov rax, 1158
  mov [rip + rt_alloc_owner], rax
  push rbp
  mov rbp, rsp
  sub rsp, 64
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .p2align 4
  .L2:
  mov rax, [rbp-16]
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-32], rax
  mov rax, [rdx+8]
  mov rax, [rdx+16]
  mov rax, [rdx+24]
  mov rax, [rbp-32]
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Loader_x46_ContentAddress_x46_exportItemDep
vuna_Vunac_x46_Loader_x46_ContentAddress_x46_exportItemDep:
  mov rax, 1159
  mov [rip + rt_alloc_owner], rax
  push rbp
  mov rbp, rsp
  sub rsp, 128
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L3:
  mov rax, [rbp-16]
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-32], rax
  cmp qword ptr [rbp-32], 4
  jne .L4
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov qword ptr [rbp-40], rax
  mov rax, [rdx+16]
  mov rax, [rdx+24]
  mov rax, [rbp-40]
  mov qword ptr [rbp-64], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-72], rax
  call rt_alloc32
  mov qword ptr [rbp-80], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-64]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-72]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  jmp .L5
  .L4:
  cmp qword ptr [rbp-32], 3
  jne .L6
  .L4x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov qword ptr [rbp-88], rax
  mov rax, [rdx+16]
  mov rax, [rbp-88]
  mov qword ptr [rbp-104], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-112], rax
  call rt_alloc32
  mov qword ptr [rbp-120], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-104]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-112]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  jmp .L7
  .L6:
  lea rax, [rip + rt_zero_ctor]
  .L7:
  .L5:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Loader_x46_ContentAddress_x46_dedupNames
vuna_Vunac_x46_Loader_x46_ContentAddress_x46_dedupNames:
  mov rax, 1160
  mov [rip + rt_alloc_owner], rax
  push rbp
  mov rbp, rsp
  sub rsp, 80
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-80], 0
  mov qword ptr [rbp-16], rdi
  .L8:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-32], rax
  cmp qword ptr [rbp-32], 1
  jne .L9
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov qword ptr [rbp-40], rax
  mov qword ptr [rbp-24], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-48], rax
  mov rdi, [rbp-40]
  mov rsi, rax
  call vuna_Base_x46_Data_x46_List_x46_memName
  test rax, rax
  je .L11
  mov rax, [rbp-48]
  mov qword ptr [rbp-16], rax
  jmp .L8
  .L11:
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-56], rax
  mov rdi, [rbp-48]
  mov qword ptr [rbp-48], 0
  call vuna_Vunac_x46_Loader_x46_ContentAddress_x46_dedupNames
  mov qword ptr [rbp-64], rax
  call rt_alloc32
  mov qword ptr [rbp-72], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  .L12:
  jmp .L10
  .L9:
  cmp qword ptr [rbp-32], 0
  jne .L13
  .L9x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L14
  .L13:
  call rt_trap_impossible
  .L14:
  .L10:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_gv_Vunac_x46_Loader_x46_ContentAddress_x46_importNameOf
vuna_gv_Vunac_x46_Loader_x46_ContentAddress_x46_importNameOf:
  mov rdi, rsi
  jmp vuna_Vunac_x46_Loader_x46_ContentAddress_x46_importNameOf
.globl vuna_Vunac_x46_Loader_x46_ContentAddress_x46_importNamesOfHeader
vuna_Vunac_x46_Loader_x46_ContentAddress_x46_importNamesOfHeader:
  mov rax, 1161
  mov [rip + rt_alloc_owner], rax
  push rbp
  mov rbp, rsp
  sub rsp, 64
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L15:
  lea rax, [rip + vuna_static_vuna_gv_Vunac_x46_Loader_x46_ContentAddress_x46_importNameOf_1]
  mov qword ptr [rbp-32], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-40], rax
  mov rdi, [rbp-32]
  mov rsi, rax
  call vuna_Base_x46_Data_x46_List_x46_map
  mov qword ptr [rbp-48], rax
  mov rdi, [rbp-24]
  call vuna_Base_x46_Data_x46_List_x46_concatMap_x36_s9082
  mov qword ptr [rbp-56], rax
  mov rdi, [rbp-48]
  mov rsi, rax
  call vuna_Base_x46_Data_x46_List_x46_append
  mov qword ptr [rbp-64], rax
  mov rdi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vunac_x46_Loader_x46_ContentAddress_x46_dedupNames
.globl vuna_gv_Vunac_x46_Loader_x46_ContentAddress_x46_exportItemDep
vuna_gv_Vunac_x46_Loader_x46_ContentAddress_x46_exportItemDep:
  mov rdi, rsi
  jmp vuna_Vunac_x46_Loader_x46_ContentAddress_x46_exportItemDep
.section .note.GNU-stack,"",@progbits
