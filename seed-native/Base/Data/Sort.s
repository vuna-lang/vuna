.intel_syntax noprefix
.section .rodata
.p2align 3
.Lnat_max:
.quad 0x7fffffffffffffff
.Llit_0:
  .quad 24
  .ascii "Base.Data.Sort.lenIntGo\000"
.Llit_1:
  .quad 24
  .ascii "Base.Data.Sort.sortedBy\000"
.Llit_2:
  .quad 25
  .ascii "Base.Data.Sort.shortList\000"
.Llit_3:
  .quad 24
  .ascii "Base.Data.Sort.insertBy\000"
.Llit_4:
  .quad 31
  .ascii "Base.Data.Sort.insertionSortBy\000"
.Llit_5:
  .quad 23
  .ascii "Base.Data.Sort.revOnto\000"
.Llit_6:
  .quad 27
  .ascii "Base.Data.Sort.splitHalves\000"
.Llit_7:
  .quad 25
  .ascii "Base.Data.Sort.mergeOnto\000"
.Llit_8:
  .quad 21
  .ascii "Base.Data.Sort.msort\000"
.section .text
.globl vuna_Base_x46_Data_x46_Sort_x46_lenIntGo
vuna_Base_x46_Data_x46_Sort_x46_lenIntGo:
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 64
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-16], 0
  mov rbx, rdi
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
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-56], rax
  add rbx, 1
  mov qword ptr [rbp-24], rax
  jmp .L0
  .L1:
  cmp qword ptr [rbp-40], 0
  jne .L3
  .L1x:
  mov rax, rbx
  jmp .L4
  .L3:
  lea rdi, [rip + .Llit_0]
  add rdi, 8
  mov rsi, [rbp-40]
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  call rt_trap_case
  .L4:
  .L2:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Base_x46_Data_x46_Sort_x46_lenInt
vuna_Base_x46_Data_x46_Sort_x46_lenInt:
  push rbp
  mov rbp, rsp
  sub rsp, 16
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .p2align 4
  .L5:
  mov rdi, 0
  mov rsi, [rbp-16]
  mov rsp, rbp
  pop rbp
  jmp vuna_Base_x46_Data_x46_Sort_x46_lenIntGo
.globl vuna_Base_x46_Data_x46_Sort_x46_sortedBy
vuna_Base_x46_Data_x46_Sort_x46_sortedBy:
  push rbp
  mov rbp, rsp
  sub rsp, 144
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-144], 0
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L6:
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 1
  jne .L7
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-48], rax
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-64], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-72], rax
  cmp qword ptr [rbp-72], 1
  jne .L9
  mov rdx, [rbp-64]
  mov rax, [rdx+8]
  mov qword ptr [rbp-80], rax
  mov qword ptr [rbp-64], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-88], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-96], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-104], rax
  mov rax, [rbp-80]
  mov qword ptr [rbp-112], rax
  mov rax, [rbp-96]
  mov rax, [rax+8]
  cmp rax, 2
  jne .L11
  mov rsi, [rbp-104]
  mov qword ptr [rbp-104], 0
  mov rdx, [rbp-112]
  mov qword ptr [rbp-112], 0
  mov rdi, [rbp-96]
  mov r11, [rdi]
  call r11
  jmp .L12
  .L11:
  mov rax, [rbp-112]
  push rax
  mov rax, [rbp-104]
  push rax
  mov rdx, rsp
  mov rsi, 2
  mov rdi, [rbp-96]
  call rt_apply
  add rsp, 16
  .L12:
  test rax, rax
  je .L13
  .L12x:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], rax
  mov rax, [rbp-80]
  mov qword ptr [rbp-120], rax
  mov rax, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov qword ptr [rbp-128], rax
  call rt_alloc32
  mov qword ptr [rbp-136], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-120]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-128]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-24], rdx
  jmp .L6
  .L13:
  mov rax, 0
  .L14:
  jmp .L10
  .L9:
  cmp qword ptr [rbp-72], 0
  jne .L15
  .L9x:
  mov rax, 1
  jmp .L16
  .L15:
  lea rdi, [rip + .Llit_1]
  add rdi, 8
  mov rsi, [rbp-72]
  mov rdx, [rbp-64]
  mov qword ptr [rbp-64], 0
  call rt_trap_case
  .L16:
  .L10:
  jmp .L8
  .L7:
  cmp qword ptr [rbp-40], 0
  jne .L17
  .L7x:
  mov rax, 1
  jmp .L18
  .L17:
  lea rdi, [rip + .Llit_1]
  add rdi, 8
  mov rsi, [rbp-40]
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  call rt_trap_case
  .L18:
  .L8:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Base_x46_Data_x46_Sort_x46_shortList
vuna_Base_x46_Data_x46_Sort_x46_shortList:
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 64
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-16], 0
  mov rbx, rdi
  mov qword ptr [rbp-24], rsi
  .L19:
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 1
  jne .L20
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-56], rax
  test rbx, rbx
  jg .L22
  mov rax, 0
  jmp .L23
  .L22:
  sub rbx, 1
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-24], rax
  jmp .L19
  .L23:
  jmp .L21
  .L20:
  cmp qword ptr [rbp-40], 0
  jne .L24
  .L20x:
  mov rax, 1
  jmp .L25
  .L24:
  lea rdi, [rip + .Llit_2]
  add rdi, 8
  mov rsi, [rbp-40]
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  call rt_trap_case
  .L25:
  .L21:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Base_x46_Data_x46_Sort_x46_insertBy
vuna_Base_x46_Data_x46_Sort_x46_insertBy:
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 192
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-192], 0
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  .L26:
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-40], rax
  mov rdx, rax
  mov rax, [rdx]
  mov rbx, rax
  cmp rbx, 1
  jne .L27
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov qword ptr [rbp-56], rax
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-64], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-80], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-88], rax
  mov rax, [rbp-72]
  mov rax, [rax+8]
  cmp rax, 2
  jne .L29
  mov rsi, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov rdx, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov rdi, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov r11, [rdi]
  call r11
  jmp .L30
  .L29:
  mov rax, [rbp-88]
  push rax
  mov rax, [rbp-80]
  push rax
  mov rdx, rsp
  mov rsi, 2
  mov rdi, [rbp-72]
  call rt_apply
  add rsp, 16
  .L30:
  test rax, rax
  je .L31
  .L30x:
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-96], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-104], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-112], rax
  call rt_alloc32
  mov qword ptr [rbp-120], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-104]
  mov qword ptr [rbp-104], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-112]
  mov qword ptr [rbp-112], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-120], 0
  mov qword ptr [rbp-128], rax
  call rt_alloc32
  mov qword ptr [rbp-136], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-96]
  mov qword ptr [rbp-96], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-128]
  mov qword ptr [rbp-128], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-136], 0
  jmp .L32
  .L31:
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-144], rax
  mov rdi, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov rsi, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rdx, [rbp-64]
  mov qword ptr [rbp-64], 0
  call vuna_Base_x46_Data_x46_Sort_x46_insertBy
  mov qword ptr [rbp-152], rax
  call rt_alloc32
  mov qword ptr [rbp-160], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-144]
  mov qword ptr [rbp-144], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-152]
  mov qword ptr [rbp-152], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  .L32:
  jmp .L28
  .L27:
  test rbx, rbx
  jne .L33
  .L27x:
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-168], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-176], rax
  call rt_alloc32
  mov qword ptr [rbp-184], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-168]
  mov qword ptr [rbp-168], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-176]
  mov qword ptr [rbp-176], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-184], 0
  jmp .L34
  .L33:
  lea rdi, [rip + .Llit_3]
  add rdi, 8
  mov rsi, rbx
  mov rdx, [rbp-40]
  mov qword ptr [rbp-40], 0
  call rt_trap_case
  .L34:
  .L28:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Base_x46_Data_x46_Sort_x46_insertionSortBy
vuna_Base_x46_Data_x46_Sort_x46_insertionSortBy:
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 80
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L35:
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov rbx, rax
  cmp rbx, 1
  jne .L36
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-48], rax
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-56], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-64], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-72], rax
  mov rdi, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov rsi, [rbp-56]
  mov qword ptr [rbp-56], 0
  call vuna_Base_x46_Data_x46_Sort_x46_insertionSortBy
  mov qword ptr [rbp-80], rax
  mov rdi, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov rsi, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov rdx, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Base_x46_Data_x46_Sort_x46_insertBy
  .L36:
  test rbx, rbx
  jne .L38
  .L36x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L39
  .L38:
  lea rdi, [rip + .Llit_4]
  add rdi, 8
  mov rsi, rbx
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  call rt_trap_case
  .L39:
  .L37:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Base_x46_Data_x46_Sort_x46_revOnto
vuna_Base_x46_Data_x46_Sort_x46_revOnto:
  push rbp
  mov rbp, rsp
  sub rsp, 80
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L40:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 1
  jne .L41
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-48], rax
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-16], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-64], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-72], rax
  call rt_alloc32
  mov qword ptr [rbp-80], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-64]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-72]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-24], rdx
  jmp .L40
  .L41:
  cmp qword ptr [rbp-40], 0
  jne .L43
  .L41x:
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  jmp .L44
  .L43:
  lea rdi, [rip + .Llit_5]
  add rdi, 8
  mov rsi, [rbp-40]
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  call rt_trap_case
  .L44:
  .L42:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Base_x46_Data_x46_Sort_x46_splitHalves
vuna_Base_x46_Data_x46_Sort_x46_splitHalves:
  push rbp
  mov rbp, rsp
  sub rsp, 224
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-224], 0
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  .L45:
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-40], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-48], rax
  cmp qword ptr [rbp-48], 1
  jne .L46
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov qword ptr [rbp-56], rax
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-72], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-80], rax
  cmp qword ptr [rbp-80], 0
  jne .L48
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-88], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-96], rax
  call rt_alloc32
  mov qword ptr [rbp-104], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-96]
  mov qword ptr [rbp-96], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-104], 0
  mov qword ptr [rbp-112], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-120], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-128], rax
  mov rax, [rbp-112]
  mov qword ptr [rbp-112], 0
  mov rdx, [rbp-128]
  mov qword ptr [rdx], rax
  mov rax, [rbp-120]
  mov qword ptr [rbp-120], 0
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-128], 0
  jmp .L49
  .L48:
  cmp qword ptr [rbp-80], 1
  jne .L50
  .L48x:
  mov rdx, [rbp-72]
  mov rax, [rdx+8]
  mov qword ptr [rbp-136], rax
  mov qword ptr [rbp-72], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-144], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-152], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-160], rax
  call rt_alloc32
  mov qword ptr [rbp-168], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-152]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-160]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-16], rdx
  mov rax, [rbp-136]
  mov qword ptr [rbp-176], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-184], rax
  call rt_alloc32
  mov qword ptr [rbp-192], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-176]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-184]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-24], rdx
  mov rax, [rbp-144]
  mov qword ptr [rbp-32], rax
  jmp .L45
  .L50:
  lea rdi, [rip + .Llit_6]
  add rdi, 8
  mov rsi, [rbp-80]
  mov rdx, [rbp-72]
  mov qword ptr [rbp-72], 0
  call rt_trap_case
  .L51:
  .L49:
  jmp .L47
  .L46:
  cmp qword ptr [rbp-48], 0
  jne .L52
  .L46x:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-200], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-208], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-216], rax
  mov rax, [rbp-200]
  mov qword ptr [rbp-200], 0
  mov rdx, [rbp-216]
  mov qword ptr [rdx], rax
  mov rax, [rbp-208]
  mov qword ptr [rbp-208], 0
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-216], 0
  jmp .L53
  .L52:
  lea rdi, [rip + .Llit_6]
  add rdi, 8
  mov rsi, [rbp-48]
  mov rdx, [rbp-40]
  mov qword ptr [rbp-40], 0
  call rt_trap_case
  .L53:
  .L47:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Base_x46_Data_x46_Sort_x46_mergeOnto
vuna_Base_x46_Data_x46_Sort_x46_mergeOnto:
  push rbp
  mov rbp, rsp
  sub rsp, 224
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  mov qword ptr [rbp-40], rcx
  .L54:
  mov rax, [rbp-32]
  mov qword ptr [rbp-48], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-56], rax
  cmp qword ptr [rbp-56], 1
  jne .L55
  mov rdx, [rbp-48]
  mov rax, [rdx+8]
  mov qword ptr [rbp-64], rax
  mov qword ptr [rbp-48], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-80], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-88], rax
  cmp qword ptr [rbp-88], 1
  jne .L57
  mov rdx, [rbp-80]
  mov rax, [rdx+8]
  mov qword ptr [rbp-96], rax
  mov qword ptr [rbp-80], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-104], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-112], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-120], rax
  mov rax, [rbp-96]
  mov qword ptr [rbp-128], rax
  mov rax, [rbp-112]
  mov rax, [rax+8]
  cmp rax, 2
  jne .L59
  mov rsi, [rbp-120]
  mov qword ptr [rbp-120], 0
  mov rdx, [rbp-128]
  mov qword ptr [rbp-128], 0
  mov rdi, [rbp-112]
  mov r11, [rdi]
  call r11
  jmp .L60
  .L59:
  mov rax, [rbp-128]
  push rax
  mov rax, [rbp-120]
  push rax
  mov rdx, rsp
  mov rsi, 2
  mov rdi, [rbp-112]
  call rt_apply
  add rsp, 16
  .L60:
  test rax, rax
  je .L61
  .L60x:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-136], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-144], rax
  call rt_alloc32
  mov qword ptr [rbp-152], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-136]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-144]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-24], rdx
  mov rax, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov qword ptr [rbp-32], rax
  mov rax, [rbp-96]
  mov qword ptr [rbp-160], rax
  mov rax, [rbp-104]
  mov qword ptr [rbp-104], 0
  mov qword ptr [rbp-168], rax
  call rt_alloc32
  mov qword ptr [rbp-176], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-160]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-168]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-40], rdx
  jmp .L54
  .L61:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], rax
  mov rax, [rbp-96]
  mov qword ptr [rbp-184], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-192], rax
  call rt_alloc32
  mov qword ptr [rbp-200], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-184]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-192]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-24], rdx
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-208], rax
  mov rax, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov qword ptr [rbp-216], rax
  call rt_alloc32
  mov qword ptr [rbp-224], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-208]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-216]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-32], rdx
  mov rax, [rbp-104]
  mov qword ptr [rbp-104], 0
  mov qword ptr [rbp-40], rax
  jmp .L54
  .L57:
  cmp qword ptr [rbp-88], 0
  jne .L63
  .L57x:
  mov rdi, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rsi, [rbp-32]
  mov rsp, rbp
  pop rbp
  jmp vuna_Base_x46_Data_x46_Sort_x46_revOnto
  .L63:
  lea rdi, [rip + .Llit_7]
  add rdi, 8
  mov rsi, [rbp-88]
  mov rdx, [rbp-80]
  mov qword ptr [rbp-80], 0
  call rt_trap_case
  .L64:
  .L58:
  jmp .L56
  .L55:
  cmp qword ptr [rbp-56], 0
  jne .L65
  .L55x:
  mov rdi, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rsi, [rbp-40]
  mov rsp, rbp
  pop rbp
  jmp vuna_Base_x46_Data_x46_Sort_x46_revOnto
  .L65:
  lea rdi, [rip + .Llit_7]
  add rdi, 8
  mov rsi, [rbp-56]
  mov rdx, [rbp-48]
  mov qword ptr [rbp-48], 0
  call rt_trap_case
  .L66:
  .L56:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Base_x46_Data_x46_Sort_x46_msort
vuna_Base_x46_Data_x46_Sort_x46_msort:
  push rbx
  push r12
  push r13
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 224
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-96], 0
  mov qword ptr [rbp-88], 0
  mov qword ptr [rbp-80], 0
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-16], rdi
  mov r13, rsi
  mov qword ptr [rbp-32], rdx
  .L67:
  test r13, r13
  jg .L68
  .L67x:
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  jmp .L69
  .L68:
  mov rax, [rbp-32]
  mov qword ptr [rbp-40], rax
  mov rdx, rax
  mov rax, [rdx]
  mov r12, rax
  cmp r12, 1
  jne .L70
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-72], rax
  mov rdx, rax
  mov rax, [rdx]
  mov rbx, rax
  cmp rbx, 1
  jne .L72
  mov rdx, [rbp-72]
  mov rax, [rdx+8]
  mov qword ptr [rbp-72], 0
  mov rax, [rdx+16]
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-104], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-112], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-120], rax
  mov rdi, [rbp-104]
  mov qword ptr [rbp-104], 0
  mov rsi, [rbp-112]
  mov qword ptr [rbp-112], 0
  mov rdx, rax
  mov qword ptr [rbp-120], 0
  call vuna_Base_x46_Data_x46_Sort_x46_splitHalves
  mov qword ptr [rbp-128], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-136], rax
  mov qword ptr [rbp-128], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-144], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-152], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-160], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-168], rax
  mov rax, r13
  sub rax, 1
  mov qword ptr [rbp-176], rax
  mov rax, [rbp-136]
  mov qword ptr [rbp-136], 0
  mov qword ptr [rbp-184], rax
  mov rdi, [rbp-168]
  mov qword ptr [rbp-168], 0
  mov rsi, [rbp-176]
  mov rdx, rax
  mov qword ptr [rbp-184], 0
  call vuna_Base_x46_Data_x46_Sort_x46_msort
  mov qword ptr [rbp-192], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-200], rax
  mov rax, r13
  sub rax, 1
  mov qword ptr [rbp-208], rax
  mov rax, [rbp-144]
  mov qword ptr [rbp-144], 0
  mov qword ptr [rbp-216], rax
  mov rdi, [rbp-200]
  mov qword ptr [rbp-200], 0
  mov rsi, [rbp-208]
  mov rdx, rax
  mov qword ptr [rbp-216], 0
  call vuna_Base_x46_Data_x46_Sort_x46_msort
  mov qword ptr [rbp-224], rax
  mov rdi, [rbp-152]
  mov qword ptr [rbp-152], 0
  mov rsi, [rbp-160]
  mov qword ptr [rbp-160], 0
  mov rdx, [rbp-192]
  mov qword ptr [rbp-192], 0
  mov rcx, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop r13
  pop r12
  pop rbx
  jmp vuna_Base_x46_Data_x46_Sort_x46_mergeOnto
  .L72:
  test rbx, rbx
  jne .L74
  .L72x:
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  jmp .L75
  .L74:
  lea rdi, [rip + .Llit_8]
  add rdi, 8
  mov rsi, rbx
  mov rdx, [rbp-72]
  mov qword ptr [rbp-72], 0
  call rt_trap_case
  .L75:
  .L73:
  jmp .L71
  .L70:
  test r12, r12
  jne .L76
  .L70x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L77
  .L76:
  lea rdi, [rip + .Llit_8]
  add rdi, 8
  mov rsi, r12
  mov rdx, [rbp-40]
  mov qword ptr [rbp-40], 0
  call rt_trap_case
  .L77:
  .L71:
  .L69:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop r13
  pop r12
  pop rbx
  ret
.globl vuna_Base_x46_Data_x46_Sort_x46_sortBy
vuna_Base_x46_Data_x46_Sort_x46_sortBy:
  push rbp
  mov rbp, rsp
  sub rsp, 48
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L78:
  mov rdi, [rbp-16]
  mov rsi, [rbp-24]
  call vuna_Base_x46_Data_x46_Sort_x46_sortedBy
  test rax, rax
  je .L79
  mov rax, [rbp-24]
  jmp .L80
  .L79:
  mov rdi, 16
  mov rsi, [rbp-24]
  call vuna_Base_x46_Data_x46_Sort_x46_shortList
  test rax, rax
  je .L81
  mov rdi, [rbp-16]
  mov rsi, [rbp-24]
  mov rsp, rbp
  pop rbp
  jmp vuna_Base_x46_Data_x46_Sort_x46_insertionSortBy
  .L81:
  mov rax, [rbp-16]
  mov qword ptr [rbp-32], rax
  mov rdi, 0
  mov rsi, [rbp-24]
  call vuna_Base_x46_Data_x46_Sort_x46_lenIntGo
  mov qword ptr [rbp-40], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-48], rax
  mov rdi, [rbp-32]
  mov rsi, [rbp-40]
  mov rdx, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Base_x46_Data_x46_Sort_x46_msort
  .L80:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Base_x46_Data_x46_Sort_x46_mergeSort_lam84
vuna_Base_x46_Data_x46_Sort_x46_mergeSort_lam84:
  push rbp
  mov rbp, rsp
  sub rsp, 64
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-64], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  mov qword ptr [rbp-40], rax
  mov rax, rsi
  mov qword ptr [rbp-48], rax
  mov rax, rdx
  mov qword ptr [rbp-56], rax
  mov rdi, [rbp-40]
  mov rsi, [rbp-48]
  mov rdx, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Core_x46__x60__x61_
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Base_x46_Data_x46_Sort_x46_mergeSort
vuna_Base_x46_Data_x46_Sort_x46_mergeSort:
  push rbp
  mov rbp, rsp
  sub rsp, 48
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L83:
  call rt_alloc32
  mov qword ptr [rbp-32], rax
  lea rax, [rip + vuna_Base_x46_Data_x46_Sort_x46_mergeSort_lam84]
  mov rdx, [rbp-32]
  mov qword ptr [rdx], rax
  mov qword ptr [rdx+8], 2
  mov rax, [rbp-16]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-40], rdx
  mov rax, [rbp-24]
  mov qword ptr [rbp-48], rax
  mov rdi, [rbp-40]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Base_x46_Data_x46_Sort_x46_sortBy
.globl vuna_Base_x46_Data_x46_Sort_x46_sortBy_x36_s9474_lam86
vuna_Base_x46_Data_x46_Sort_x46_sortBy_x36_s9474_lam86:
  push rbp
  mov rbp, rsp
  sub rsp, 48
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-16], rsi
  mov qword ptr [rbp-24], rdx
  mov rax, rsi
  mov qword ptr [rbp-32], rax
  mov rax, rdx
  mov qword ptr [rbp-40], rax
  mov rdi, [rbp-32]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Core_x46__x60__x61__x36_s9475
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Base_x46_Data_x46_Sort_x46_sortBy_x36_s9474_lam91
vuna_Base_x46_Data_x46_Sort_x46_sortBy_x36_s9474_lam91:
  push rbp
  mov rbp, rsp
  sub rsp, 48
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-16], rsi
  mov qword ptr [rbp-24], rdx
  mov rax, rsi
  mov qword ptr [rbp-32], rax
  mov rax, rdx
  mov qword ptr [rbp-40], rax
  mov rdi, [rbp-32]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Core_x46__x60__x61__x36_s9475
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Base_x46_Data_x46_Sort_x46_sortBy_x36_s9474_lam92
vuna_Base_x46_Data_x46_Sort_x46_sortBy_x36_s9474_lam92:
  push rbp
  mov rbp, rsp
  sub rsp, 48
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-16], rsi
  mov qword ptr [rbp-24], rdx
  mov rax, rsi
  mov qword ptr [rbp-32], rax
  mov rax, rdx
  mov qword ptr [rbp-40], rax
  mov rdi, [rbp-32]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Core_x46__x60__x61__x36_s9475
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Base_x46_Data_x46_Sort_x46_sortBy_x36_s9474
vuna_Base_x46_Data_x46_Sort_x46_sortBy_x36_s9474:
  push rbp
  mov rbp, rsp
  sub rsp, 80
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L85:
  lea rax, [rip + vuna_static_vuna_Base_x46_Data_x46_Sort_x46_sortBy_x36_s9474_lam86_2]
  mov qword ptr [rbp-24], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-32], rax
  mov rdi, [rbp-24]
  mov rsi, rax
  call vuna_Base_x46_Data_x46_Sort_x46_sortedBy
  test rax, rax
  je .L87
  mov rax, [rbp-16]
  jmp .L88
  .L87:
  mov rdi, 16
  mov rsi, [rbp-16]
  call vuna_Base_x46_Data_x46_Sort_x46_shortList
  test rax, rax
  je .L89
  lea rax, [rip + vuna_static_vuna_Base_x46_Data_x46_Sort_x46_sortBy_x36_s9474_lam91_2]
  mov qword ptr [rbp-40], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-48], rax
  mov rdi, [rbp-40]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Base_x46_Data_x46_Sort_x46_insertionSortBy
  .L89:
  lea rax, [rip + vuna_static_vuna_Base_x46_Data_x46_Sort_x46_sortBy_x36_s9474_lam92_2]
  mov qword ptr [rbp-56], rax
  mov rdi, [rbp-16]
  call vuna_Base_x46_Data_x46_Sort_x46_lenInt
  mov qword ptr [rbp-64], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-72], rax
  mov rdi, [rbp-56]
  mov rsi, [rbp-64]
  mov rdx, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Base_x46_Data_x46_Sort_x46_msort
  .L88:
  mov rsp, rbp
  pop rbp
  ret
.section .note.GNU-stack,"",@progbits
