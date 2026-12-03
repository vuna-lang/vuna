.intel_syntax noprefix
.section .rodata
.Llit_0:
  .quad 0
  .ascii ""
.Llit_1:
  .quad 2
  .ascii "::"
.Llit_2:
  .quad 4
  .ascii "Cons"
.Llit_3:
  .quad 3
  .ascii "Nil"
.Llit_4:
  .quad 1
  .ascii "_"
.Llit_5:
  .quad 1
  .ascii "("
.Llit_6:
  .quad 1
  .ascii ")"
.Llit_7:
  .quad 1
  .ascii " "
.Llit_8:
  .quad 1
  .ascii "\""
.Llit_9:
  .quad 2
  .ascii "{ "
.Llit_10:
  .quad 2
  .ascii " }"
.Llit_11:
  .quad 16
  .ascii "TC_NotExhaustive"
.section .text
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Coverage_x46_emptyPatSpan
vuna_Vuna_x46_Compiler_x46_Elab_x46_Coverage_x46_emptyPatSpan:
  push rbp
  mov rbp, rsp
  sub rsp, 80
  mov qword ptr [rbp-8], 0
  lea rax, [rip + .Llit_0]
  mov qword ptr [rbp-16], rax
  mov rax, 0
  mov qword ptr [rbp-24], rax
  mov rax, 0
  mov qword ptr [rbp-32], rax
  mov rax, 0
  mov qword ptr [rbp-40], rax
  mov rax, 0
  mov qword ptr [rbp-48], rax
  mov rax, 0
  mov qword ptr [rbp-56], rax
  mov rax, 0
  mov qword ptr [rbp-64], rax
  mov rdi, 56
  call rt_alloc_fast
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-16]
  mov rdx, [rbp-72]
  mov qword ptr [rdx], rax
  mov rax, [rbp-24]
  mov rdx, [rbp-72]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-32]
  mov rdx, [rbp-72]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-40]
  mov rdx, [rbp-72]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-48]
  mov rdx, [rbp-72]
  mov qword ptr [rdx+32], rax
  mov rax, [rbp-56]
  mov rdx, [rbp-72]
  mov qword ptr [rdx+40], rax
  mov rax, [rbp-64]
  mov rdx, [rbp-72]
  mov qword ptr [rdx+48], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Coverage_x46_specializationCover
vuna_Vuna_x46_Compiler_x46_Elab_x46_Coverage_x46_specializationCover:
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .p2align 4
  .L0:
  mov rax, [rbp-16]
  test rax, rax
  je .L1
  call rt_alloc16
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  jmp .L2
  .L1:
  call rt_alloc16
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, rdx
  .L2:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Coverage_x46_wilds
vuna_Vuna_x46_Compiler_x46_Elab_x46_Coverage_x46_wilds:
  push rbp
  mov rbp, rsp
  sub rsp, 80
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-80], 0
  mov qword ptr [rbp-16], rdi
  .L3:
  mov rax, [rbp-16]
  test rax, rax
  jg .L4
  call rt_alloc16
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  mov qword ptr [rbp-24], 0
  jmp .L5
  .L4:
  mov rdi, [rip + rt_caf_Vuna_x46_Compiler_x46_Elab_x46_Coverage_x46_emptyPatSpan]
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Ast_x46_detachedNodeRef
  mov qword ptr [rbp-32], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-40], rax
  mov rdx, rax
  mov qword ptr [rdx], 2
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rdx, [rbp-40]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-48], rax
  mov rax, [rbp-16]
  sub rax, 1
  mov qword ptr [rbp-56], rax
  mov rdi, rax
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Coverage_x46_wilds
  mov qword ptr [rbp-64], rax
  call rt_alloc32
  mov qword ptr [rbp-72], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rdx, [rbp-72]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov rdx, [rbp-72]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  .L5:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Coverage_x46_patHead
vuna_Vuna_x46_Compiler_x46_Elab_x46_Coverage_x46_patHead:
  push rbp
  mov rbp, rsp
  sub rsp, 64
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-16], rdi
  .L6:
  mov rax, [rbp-16]
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-32], rax
  cmp qword ptr [rbp-32], 1
  jne .L7
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov rdx, [rbp-24]
  mov rax, [rdx+16]
  mov qword ptr [rbp-48], rax
  mov rdx, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rax, [rdx+24]
  mov rax, [rbp-48]
  mov qword ptr [rbp-16], rax
  jmp .L6
  .L7:
  mov rax, [rbp-16]
  .L8:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Coverage_x46_headCtorName
vuna_Vuna_x46_Compiler_x46_Elab_x46_Coverage_x46_headCtorName:
  push rbp
  mov rbp, rsp
  sub rsp, 128
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L9:
  mov rax, [rbp-16]
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-32], rax
  cmp qword ptr [rbp-32], 1
  jne .L10
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov qword ptr [rbp-40], rax
  mov rdx, [rbp-24]
  mov rax, [rdx+16]
  mov rdi, [rbp-40]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Coverage_x46_patHead
  mov qword ptr [rbp-56], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-64], rax
  cmp qword ptr [rbp-64], 3
  jne .L12
  mov rdx, [rbp-56]
  mov rax, [rdx+8]
  mov qword ptr [rbp-72], rax
  mov rdx, [rbp-56]
  mov rax, [rdx+16]
  mov rdx, [rbp-56]
  mov rax, [rdx+24]
  mov rax, [rbp-72]
  mov qword ptr [rbp-96], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-104], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-96]
  mov rdx, [rbp-104]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L13
  .L12:
  call rt_alloc16
  mov qword ptr [rbp-112], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  .L13:
  jmp .L11
  .L10:
  cmp qword ptr [rbp-32], 0
  jne .L14
  .L10x:
  call rt_alloc16
  mov qword ptr [rbp-120], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  jmp .L15
  .L14:
  call rt_trap_impossible
  .L15:
  .L11:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_gv_Vuna_x46_Compiler_x46_Elab_x46_Coverage_x46_headCtorName
vuna_gv_Vuna_x46_Compiler_x46_Elab_x46_Coverage_x46_headCtorName:
  mov rdi, rsi
  jmp vuna_Vuna_x46_Compiler_x46_Elab_x46_Coverage_x46_headCtorName
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Coverage_x46_ctorHeadsOf
vuna_Vuna_x46_Compiler_x46_Elab_x46_Coverage_x46_ctorHeadsOf:
  push rbp
  mov rbp, rsp
  sub rsp, 48
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .p2align 4
  .L16:
  lea rax, [rip + vuna_static_vuna_gv_Vuna_x46_Compiler_x46_Elab_x46_Coverage_x46_headCtorName_1]
  mov qword ptr [rbp-24], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-32], rax
  mov rdi, [rbp-24]
  mov rsi, rax
  call vuna_Base_x46_Data_x46_List_x46_mapMaybe
  mov qword ptr [rbp-40], rax
  mov rdi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Base_x46_Data_x46_List_x46_nubNames
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Coverage_x46_hasNatCtorHead
vuna_Vuna_x46_Compiler_x46_Elab_x46_Coverage_x46_hasNatCtorHead:
  push rbp
  mov rbp, rsp
  sub rsp, 48
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L17:
  mov rdi, [rbp-16]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Coverage_x46_ctorHeadsOf
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-32], rax
  cmp qword ptr [rbp-32], 0
  jne .L18
  mov rax, 0
  jmp .L19
  .L18:
  cmp qword ptr [rbp-32], 1
  jne .L20
  .L18x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov qword ptr [rbp-40], rax
  mov rdx, [rbp-24]
  mov rax, [rdx+16]
  mov rdi, [rbp-40]
  mov rsi, [rip + rt_caf_Vuna_x46_Compiler_x46_Base_x46_Intrinsics_x46_natZeroCtor]
  call rt_str_eq
  test rax, rax
  je .L22
  mov rax, 1
  jmp .L23
  .L22:
  mov rdi, [rbp-40]
  mov rsi, [rip + rt_caf_Vuna_x46_Compiler_x46_Base_x46_Intrinsics_x46_natSuccCtor]
  mov rsp, rbp
  pop rbp
  jmp rt_str_eq
  .L23:
  jmp .L21
  .L20:
  call rt_trap_impossible
  .L21:
  .L19:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Coverage_x46_patIsBinder
vuna_Vuna_x46_Compiler_x46_Elab_x46_Coverage_x46_patIsBinder:
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 160
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L24:
  mov rax, [rbp-16]
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov rbx, rax
  cmp rbx, 6
  jne .L25
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov rdx, [rbp-24]
  mov rax, [rdx+16]
  mov rdx, [rbp-24]
  mov rax, [rdx+24]
  mov rax, 0
  jmp .L26
  .L25:
  cmp rbx, 5
  jne .L27
  .L25x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov rdx, [rbp-24]
  mov rax, [rdx+16]
  mov rax, 0
  jmp .L28
  .L27:
  cmp rbx, 4
  jne .L29
  .L27x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov rdx, [rbp-24]
  mov rax, [rdx+16]
  mov rax, 0
  jmp .L30
  .L29:
  cmp rbx, 3
  jne .L31
  .L29x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov rdx, [rbp-24]
  mov rax, [rdx+16]
  mov rdx, [rbp-24]
  mov rax, [rdx+24]
  mov rax, 0
  jmp .L32
  .L31:
  cmp rbx, 1
  jne .L33
  .L31x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov rdx, [rbp-24]
  mov rax, [rdx+16]
  mov rdx, [rbp-24]
  mov rax, [rdx+24]
  mov rax, 0
  jmp .L34
  .L33:
  cmp rbx, 2
  jne .L35
  .L33x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov rax, 1
  jmp .L36
  .L35:
  test rbx, rbx
  jne .L37
  .L35x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov rdx, [rbp-24]
  mov rax, [rdx+16]
  mov rax, 1
  jmp .L38
  .L37:
  call rt_trap_impossible
  .L38:
  .L36:
  .L34:
  .L32:
  .L30:
  .L28:
  .L26:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Coverage_x46_isWildHead
vuna_Vuna_x46_Compiler_x46_Elab_x46_Coverage_x46_isWildHead:
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .p2align 4
  .L39:
  mov rdi, [rbp-16]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Coverage_x46_patHead
  mov qword ptr [rbp-24], rax
  mov rdi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Elab_x46_Coverage_x46_patIsBinder
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Coverage_x46_defaultRows
vuna_Vuna_x46_Compiler_x46_Elab_x46_Coverage_x46_defaultRows:
  push rbp
  mov rbp, rsp
  sub rsp, 112
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L40:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-32], rax
  cmp qword ptr [rbp-32], 1
  jne .L41
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov qword ptr [rbp-40], rax
  mov rdx, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-48], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-56], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-64], rax
  cmp qword ptr [rbp-64], 0
  jne .L43
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-16], rax
  jmp .L40
  .L43:
  cmp qword ptr [rbp-64], 1
  jne .L45
  .L43x:
  mov rdx, [rbp-56]
  mov rax, [rdx+8]
  mov qword ptr [rbp-72], rax
  mov rdx, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-80], rax
  mov rdi, [rbp-72]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Coverage_x46_isWildHead
  test rax, rax
  je .L47
  mov rax, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov qword ptr [rbp-88], rax
  mov rdi, [rbp-48]
  mov qword ptr [rbp-48], 0
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Coverage_x46_defaultRows
  mov qword ptr [rbp-96], rax
  call rt_alloc32
  mov qword ptr [rbp-104], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov rdx, [rbp-104]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-96]
  mov qword ptr [rbp-96], 0
  mov rdx, [rbp-104]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-104], 0
  jmp .L48
  .L47:
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-16], rax
  jmp .L40
  .L48:
  jmp .L46
  .L45:
  call rt_trap_impossible
  .L46:
  .L44:
  jmp .L42
  .L41:
  cmp qword ptr [rbp-32], 0
  jne .L49
  .L41x:
  call rt_alloc16
  mov qword ptr [rbp-112], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  mov qword ptr [rbp-112], 0
  jmp .L50
  .L49:
  call rt_trap_impossible
  .L50:
  .L42:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Coverage_x46_concatMapRow
vuna_Vuna_x46_Compiler_x46_Elab_x46_Coverage_x46_concatMapRow:
  push rbp
  mov rbp, rsp
  sub rsp, 96
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L51:
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 1
  jne .L52
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-48], rax
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-56], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-64], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-64]
  mov rax, [rax+8]
  cmp rax, 1
  jne .L54
  mov rsi, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov rdi, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov r11, [rdi]
  call r11
  jmp .L55
  .L54:
  sub rsp, 8
  mov rax, [rbp-72]
  push rax
  mov rdx, rsp
  mov rsi, 1
  mov rdi, [rbp-64]
  call rt_apply
  add rsp, 16
  .L55:
  mov qword ptr [rbp-80], rax
  mov rdi, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov rsi, [rbp-56]
  mov qword ptr [rbp-56], 0
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Coverage_x46_concatMapRow
  mov qword ptr [rbp-88], rax
  mov rdi, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Base_x46_Data_x46_List_x46_append
  .L52:
  cmp qword ptr [rbp-40], 0
  jne .L56
  .L52x:
  call rt_alloc16
  mov qword ptr [rbp-96], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  mov qword ptr [rbp-96], 0
  jmp .L57
  .L56:
  call rt_trap_impossible
  .L57:
  .L53:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Coverage_x46_specializeRow
vuna_Vuna_x46_Compiler_x46_Elab_x46_Coverage_x46_specializeRow:
  push rbx
  push r12
  push rbp
  mov rbp, rsp
  sub rsp, 512
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  .L58:
  mov rax, [rbp-32]
  mov qword ptr [rbp-40], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-48], rax
  cmp qword ptr [rbp-48], 1
  jne .L59
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov qword ptr [rbp-56], rax
  mov rdx, [rbp-40]
  mov rax, [rdx+16]
  mov qword ptr [rbp-64], rax
  mov rdi, [rbp-56]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Coverage_x46_patHead
  mov qword ptr [rbp-72], rax
  mov rdx, rax
  mov rax, [rdx]
  mov rbx, rax
  cmp rbx, 3
  jne .L61
  mov rdx, [rbp-72]
  mov rax, [rdx+8]
  mov qword ptr [rbp-88], rax
  mov rdx, [rbp-72]
  mov rax, [rdx+16]
  mov qword ptr [rbp-96], rax
  mov rdx, [rbp-72]
  mov rax, [rdx+24]
  mov rdi, [rbp-88]
  mov rsi, [rbp-24]
  call rt_str_eq
  test rax, rax
  je .L63
  mov rdi, [rbp-96]
  mov rsi, [rbp-64]
  call vuna_Base_x46_Data_x46_List_x46_append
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
  jmp .L64
  .L63:
  call rt_alloc16
  mov qword ptr [rbp-144], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  .L64:
  jmp .L62
  .L61:
  test rbx, rbx
  jne .L65
  .L61x:
  mov rdx, [rbp-72]
  mov rax, [rdx+8]
  mov rdx, [rbp-72]
  mov rax, [rdx+16]
  mov rdi, [rbp-16]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Coverage_x46_wilds
  mov qword ptr [rbp-168], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-176], rax
  mov rdi, [rbp-168]
  mov rsi, rax
  call vuna_Base_x46_Data_x46_List_x46_append
  mov qword ptr [rbp-184], rax
  call rt_alloc16
  mov qword ptr [rbp-192], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov qword ptr [rbp-200], rdx
  call rt_alloc32
  mov qword ptr [rbp-208], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-184]
  mov rdx, [rbp-208]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-200]
  mov rdx, [rbp-208]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  jmp .L66
  .L65:
  cmp rbx, 2
  jne .L67
  .L65x:
  mov rdx, [rbp-72]
  mov rax, [rdx+8]
  mov rdi, [rbp-16]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Coverage_x46_wilds
  mov qword ptr [rbp-224], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-232], rax
  mov rdi, [rbp-224]
  mov rsi, rax
  call vuna_Base_x46_Data_x46_List_x46_append
  mov qword ptr [rbp-240], rax
  call rt_alloc16
  mov qword ptr [rbp-248], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov qword ptr [rbp-256], rdx
  call rt_alloc32
  mov qword ptr [rbp-264], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-240]
  mov rdx, [rbp-264]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-256]
  mov rdx, [rbp-264]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  jmp .L68
  .L67:
  cmp rbx, 1
  jne .L69
  .L67x:
  mov rdx, [rbp-72]
  mov rax, [rdx+8]
  mov rdx, [rbp-72]
  mov rax, [rdx+16]
  mov rdx, [rbp-72]
  mov rax, [rdx+24]
  call rt_alloc16
  mov qword ptr [rbp-296], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  jmp .L70
  .L69:
  cmp rbx, 4
  jne .L71
  .L69x:
  mov rdx, [rbp-72]
  mov r12, [rdx+8]
  mov rdx, [rbp-72]
  mov rax, [rdx+16]
  mov qword ptr [rbp-312], rax
  mov rdi, [rbp-24]
  mov rsi, [rip + rt_caf_Vuna_x46_Compiler_x46_Base_x46_Intrinsics_x46_natZeroCtor]
  call rt_str_eq
  test rax, rax
  je .L73
  test r12, r12
  jne .L75
  mov rax, [rbp-64]
  mov qword ptr [rbp-320], rax
  call rt_alloc16
  mov qword ptr [rbp-328], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov qword ptr [rbp-336], rdx
  call rt_alloc32
  mov qword ptr [rbp-344], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-320]
  mov rdx, [rbp-344]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-336]
  mov rdx, [rbp-344]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  jmp .L76
  .L75:
  call rt_alloc16
  mov qword ptr [rbp-352], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  .L76:
  jmp .L74
  .L73:
  mov rdi, [rbp-24]
  mov rsi, [rip + rt_caf_Vuna_x46_Compiler_x46_Base_x46_Intrinsics_x46_natSuccCtor]
  call rt_str_eq
  test rax, rax
  je .L77
  test r12, r12
  jle .L79
  mov rax, r12
  sub rax, 1
  mov qword ptr [rbp-360], rax
  mov rax, [rbp-312]
  mov qword ptr [rbp-368], rax
  call rt_alloc32
  mov qword ptr [rbp-376], rax
  mov rdx, rax
  mov qword ptr [rdx], 4
  mov rax, [rbp-360]
  mov rdx, [rbp-376]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-368]
  mov rdx, [rbp-376]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-384], rdx
  mov rax, [rbp-64]
  mov qword ptr [rbp-392], rax
  call rt_alloc32
  mov qword ptr [rbp-400], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-384]
  mov rdx, [rbp-400]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-392]
  mov rdx, [rbp-400]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-408], rdx
  call rt_alloc16
  mov qword ptr [rbp-416], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov qword ptr [rbp-424], rdx
  call rt_alloc32
  mov qword ptr [rbp-432], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-408]
  mov rdx, [rbp-432]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-424]
  mov rdx, [rbp-432]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  jmp .L80
  .L79:
  call rt_alloc16
  mov qword ptr [rbp-440], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  .L80:
  jmp .L78
  .L77:
  call rt_alloc16
  mov qword ptr [rbp-448], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  .L78:
  .L74:
  jmp .L72
  .L71:
  cmp rbx, 5
  jne .L81
  .L71x:
  mov rdx, [rbp-72]
  mov rax, [rdx+8]
  mov rdx, [rbp-72]
  mov rax, [rdx+16]
  call rt_alloc16
  mov qword ptr [rbp-472], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  jmp .L82
  .L81:
  cmp rbx, 6
  jne .L83
  .L81x:
  mov rdx, [rbp-72]
  mov rax, [rdx+8]
  mov rdx, [rbp-72]
  mov rax, [rdx+16]
  mov rdx, [rbp-72]
  mov rax, [rdx+24]
  call rt_alloc16
  mov qword ptr [rbp-504], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  jmp .L84
  .L83:
  call rt_trap_impossible
  .L84:
  .L82:
  .L72:
  .L70:
  .L68:
  .L66:
  .L62:
  jmp .L60
  .L59:
  cmp qword ptr [rbp-48], 0
  jne .L85
  .L59x:
  call rt_alloc16
  mov qword ptr [rbp-512], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  jmp .L86
  .L85:
  call rt_trap_impossible
  .L86:
  .L60:
  mov rsp, rbp
  pop rbp
  pop r12
  pop rbx
  ret
.globl vuna_gv_Vuna_x46_Compiler_x46_Elab_x46_Coverage_x46_specializeRow
vuna_gv_Vuna_x46_Compiler_x46_Elab_x46_Coverage_x46_specializeRow:
  mov rdi, rsi
  mov rsi, rdx
  mov rdx, rcx
  jmp vuna_Vuna_x46_Compiler_x46_Elab_x46_Coverage_x46_specializeRow
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Coverage_x46_specializeCtor
vuna_Vuna_x46_Compiler_x46_Elab_x46_Coverage_x46_specializeCtor:
  push rbp
  mov rbp, rsp
  sub rsp, 80
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  .L87:
  lea rax, [rip + vuna_static_vuna_gv_Vuna_x46_Compiler_x46_Elab_x46_Coverage_x46_specializeRow_3]
  mov qword ptr [rbp-40], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-48], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-56], rax
  mov rax, [rbp-40]
  mov rax, [rax+8]
  cmp rax, 2
  jne .L88
  mov rsi, [rbp-48]
  mov rdx, [rbp-56]
  mov rdi, [rbp-40]
  mov r11, [rdi]
  call r11
  jmp .L89
  .L88:
  mov rax, [rbp-56]
  push rax
  mov rax, [rbp-48]
  push rax
  mov rdx, rsp
  mov rsi, 2
  mov rdi, [rbp-40]
  call rt_apply
  add rsp, 16
  .L89:
  mov qword ptr [rbp-64], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-72], rax
  mov rdi, [rbp-64]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Elab_x46_Coverage_x46_concatMapRow
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Coverage_x46_hasNilRow
vuna_Vuna_x46_Compiler_x46_Elab_x46_Coverage_x46_hasNilRow:
  push rbp
  mov rbp, rsp
  sub rsp, 64
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-16], rdi
  .L90:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-32], rax
  cmp qword ptr [rbp-32], 1
  jne .L91
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov qword ptr [rbp-40], rax
  mov rdx, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-48], rax
  mov rdx, [rbp-40]
  mov rax, [rdx]
  mov qword ptr [rbp-64], rax
  cmp qword ptr [rbp-64], 0
  jne .L93
  mov rax, 1
  jmp .L94
  .L93:
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-16], rax
  jmp .L90
  .L94:
  jmp .L92
  .L91:
  cmp qword ptr [rbp-32], 0
  jne .L95
  .L91x:
  mov rax, 0
  jmp .L96
  .L95:
  call rt_trap_impossible
  .L96:
  .L92:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Coverage_x46_lookupEntry
vuna_Vuna_x46_Compiler_x46_Elab_x46_Coverage_x46_lookupEntry:
  push rbp
  mov rbp, rsp
  sub rsp, 112
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-112], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L97:
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 1
  jne .L98
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-48], rax
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-56], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-64], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-72], rax
  mov rdx, [rbp-64]
  mov rax, [rdx+8]
  mov qword ptr [rbp-80], rax
  mov rdi, [rbp-72]
  mov rsi, [rbp-16]
  call rt_str_eq
  test rax, rax
  je .L100
  mov rax, [rbp-80]
  mov qword ptr [rbp-88], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-96], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-88]
  mov rdx, [rbp-96]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-96], 0
  jmp .L101
  .L100:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-24], rax
  jmp .L97
  .L101:
  jmp .L99
  .L98:
  cmp qword ptr [rbp-40], 0
  jne .L102
  .L98x:
  call rt_alloc16
  mov qword ptr [rbp-104], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  mov qword ptr [rbp-104], 0
  jmp .L103
  .L102:
  call rt_trap_impossible
  .L103:
  .L99:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Coverage_x46_entryMatches
vuna_Vuna_x46_Compiler_x46_Elab_x46_Coverage_x46_entryMatches:
  push rbp
  mov rbp, rsp
  sub rsp, 96
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L104:
  mov rax, [rbp-24]
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov rdx, [rbp-32]
  mov rax, [rdx+16]
  mov qword ptr [rbp-56], rax
  mov rdi, [rip + rt_caf_Eq_3a1097edcb32d251_Int]
  call vuna_Eq_3a1097edcb32d251_Base_x36_46_x36_Data_x36_46_x36_Maybe_x36_46_x36_Maybe_a
  mov qword ptr [rbp-64], rax
  mov rdi, [rbp-16]
  mov rsi, [rbp-56]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Coverage_x46_lookupEntry
  mov qword ptr [rbp-72], rax
  call rt_alloc16
  mov qword ptr [rbp-80], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  mov qword ptr [rbp-88], rax
  mov rdi, [rbp-64]
  mov rsi, [rbp-72]
  mov rdx, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Base_x46_Class_x46_Eq_x46__x47__x61_
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Coverage_x46_familyOfEntry
vuna_Vuna_x46_Compiler_x46_Elab_x46_Coverage_x46_familyOfEntry:
  push rbp
  mov rbp, rsp
  sub rsp, 80
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L105:
  mov rax, [rbp-16]
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov qword ptr [rbp-40], rax
  mov rdx, [rbp-24]
  mov rax, [rdx+16]
  mov qword ptr [rbp-48], rax
  mov rax, [rbp-40]
  test rax, rax
  je .L106
  mov rax, [rbp-48]
  mov qword ptr [rbp-56], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-64], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-56]
  mov rdx, [rbp-64]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L107
  .L106:
  mov rax, [rbp-48]
  mov qword ptr [rbp-72], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-80], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-72]
  mov rdx, [rbp-80]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  .L107:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_gv_Vuna_x46_Compiler_x46_Elab_x46_Coverage_x46_entryMatches
vuna_gv_Vuna_x46_Compiler_x46_Elab_x46_Coverage_x46_entryMatches:
  mov rdi, rsi
  mov rsi, rdx
  jmp vuna_Vuna_x46_Compiler_x46_Elab_x46_Coverage_x46_entryMatches
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Coverage_x46_ctorFamily
vuna_Vuna_x46_Compiler_x46_Elab_x46_Coverage_x46_ctorFamily:
  push rbp
  mov rbp, rsp
  sub rsp, 128
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L108:
  lea rax, [rip + vuna_static_vuna_gv_Vuna_x46_Compiler_x46_Elab_x46_Coverage_x46_entryMatches_2]
  mov qword ptr [rbp-32], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-40], rax
  mov rax, [rbp-32]
  mov rax, [rax+8]
  cmp rax, 1
  jne .L109
  mov rsi, [rbp-40]
  mov rdi, [rbp-32]
  mov r11, [rdi]
  call r11
  jmp .L110
  .L109:
  sub rsp, 8
  mov rax, [rbp-40]
  push rax
  mov rdx, rsp
  mov rsi, 1
  mov rdi, [rbp-32]
  call rt_apply
  add rsp, 16
  .L110:
  mov qword ptr [rbp-48], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-56], rax
  mov rdi, [rbp-48]
  mov rsi, rax
  call vuna_Base_x46_Data_x46_List_x46_filter
  mov qword ptr [rbp-72], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-80], rax
  cmp qword ptr [rbp-80], 1
  jne .L111
  mov rdx, [rbp-72]
  mov rax, [rdx+8]
  mov qword ptr [rbp-88], rax
  mov rdx, [rbp-72]
  mov rdx, [rdx+16]
  mov rax, [rdx]
  mov qword ptr [rbp-112], rax
  cmp qword ptr [rbp-112], 0
  jne .L113
  mov rdi, [rbp-88]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Elab_x46_Coverage_x46_familyOfEntry
  .L113:
  call rt_alloc16
  mov qword ptr [rbp-120], rax
  mov rdx, rax
  mov qword ptr [rdx], 2
  mov rax, rdx
  .L114:
  jmp .L112
  .L111:
  call rt_alloc16
  mov qword ptr [rbp-128], rax
  mov rdx, rax
  mov qword ptr [rdx], 2
  mov rax, rdx
  .L112:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Coverage_x46_ctorNeedsReachOracle
vuna_Vuna_x46_Compiler_x46_Elab_x46_Coverage_x46_ctorNeedsReachOracle:
  push rbp
  mov rbp, rsp
  sub rsp, 48
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L115:
  mov rdi, [rbp-16]
  mov rsi, [rbp-24]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Coverage_x46_ctorFamily
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 0
  jne .L116
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov rax, 0
  jmp .L117
  .L116:
  mov rax, 1
  .L117:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Coverage_x46_familyCtors
vuna_Vuna_x46_Compiler_x46_Elab_x46_Coverage_x46_familyCtors:
  push rbp
  mov rbp, rsp
  sub rsp, 80
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L118:
  mov rdi, [rbp-16]
  mov rsi, [rbp-24]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Coverage_x46_ctorFamily
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 0
  jne .L119
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-56], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-64], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-56]
  mov rdx, [rbp-64]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L120
  .L119:
  call rt_alloc16
  mov qword ptr [rbp-72], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  .L120:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Coverage_x46_familyOfEntryMaybe
vuna_Vuna_x46_Compiler_x46_Elab_x46_Coverage_x46_familyOfEntryMaybe:
  push rbp
  mov rbp, rsp
  sub rsp, 80
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L121:
  mov rax, [rbp-16]
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov qword ptr [rbp-40], rax
  mov rdx, [rbp-24]
  mov rax, [rdx+16]
  mov qword ptr [rbp-48], rax
  mov rax, [rbp-40]
  test rax, rax
  je .L122
  mov rax, [rbp-48]
  mov qword ptr [rbp-56], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-64], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-56]
  mov rdx, [rbp-64]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L123
  .L122:
  call rt_alloc16
  mov qword ptr [rbp-72], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  .L123:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Coverage_x46_hasShortCtor
vuna_Vuna_x46_Compiler_x46_Elab_x46_Coverage_x46_hasShortCtor:
  push rbp
  mov rbp, rsp
  sub rsp, 96
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-80], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L124:
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 1
  jne .L125
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-48], rax
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-56], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-64], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-72], rax
  mov rdx, [rbp-64]
  mov rax, [rdx+8]
  mov rdi, [rbp-72]
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Ast_x46_ctorShortName
  mov qword ptr [rbp-88], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-96], rax
  mov rdi, [rbp-88]
  mov rsi, rax
  call rt_str_eq
  test rax, rax
  je .L127
  mov rax, 1
  jmp .L128
  .L127:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-24], rax
  jmp .L124
  .L128:
  jmp .L126
  .L125:
  cmp qword ptr [rbp-40], 0
  jne .L129
  .L125x:
  mov rax, 0
  jmp .L130
  .L129:
  call rt_trap_impossible
  .L130:
  .L126:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Coverage_x46_anyShortCtor
vuna_Vuna_x46_Compiler_x46_Elab_x46_Coverage_x46_anyShortCtor:
  push rbp
  mov rbp, rsp
  sub rsp, 64
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L131:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 1
  jne .L132
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-48], rax
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-56], rax
  mov rdi, [rbp-48]
  mov rsi, [rbp-24]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Coverage_x46_hasShortCtor
  test rax, rax
  je .L134
  mov rax, 1
  jmp .L135
  .L134:
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-16], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], rax
  jmp .L131
  .L135:
  jmp .L133
  .L132:
  cmp qword ptr [rbp-40], 0
  jne .L136
  .L132x:
  mov rax, 0
  jmp .L137
  .L136:
  call rt_trap_impossible
  .L137:
  .L133:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Coverage_x46_entryHasShort
vuna_Vuna_x46_Compiler_x46_Elab_x46_Coverage_x46_entryHasShort:
  push rbp
  mov rbp, rsp
  sub rsp, 64
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .p2align 4
  .L138:
  mov rax, [rbp-24]
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov rdx, [rbp-32]
  mov rax, [rdx+16]
  mov qword ptr [rbp-56], rax
  mov rdi, [rbp-16]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Elab_x46_Coverage_x46_anyShortCtor
.globl vuna_gv_Vuna_x46_Compiler_x46_Elab_x46_Coverage_x46_entryHasShort
vuna_gv_Vuna_x46_Compiler_x46_Elab_x46_Coverage_x46_entryHasShort:
  mov rdi, rsi
  mov rsi, rdx
  jmp vuna_Vuna_x46_Compiler_x46_Elab_x46_Coverage_x46_entryHasShort
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Coverage_x46_familyOfShortCtors
vuna_Vuna_x46_Compiler_x46_Elab_x46_Coverage_x46_familyOfShortCtors:
  push rbp
  mov rbp, rsp
  sub rsp, 128
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L139:
  lea rax, [rip + vuna_static_vuna_gv_Vuna_x46_Compiler_x46_Elab_x46_Coverage_x46_entryHasShort_2]
  mov qword ptr [rbp-32], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-40], rax
  mov rax, [rbp-32]
  mov rax, [rax+8]
  cmp rax, 1
  jne .L140
  mov rsi, [rbp-40]
  mov rdi, [rbp-32]
  mov r11, [rdi]
  call r11
  jmp .L141
  .L140:
  sub rsp, 8
  mov rax, [rbp-40]
  push rax
  mov rdx, rsp
  mov rsi, 1
  mov rdi, [rbp-32]
  call rt_apply
  add rsp, 16
  .L141:
  mov qword ptr [rbp-48], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-56], rax
  mov rdi, [rbp-48]
  mov rsi, rax
  call vuna_Base_x46_Data_x46_List_x46_filter
  mov qword ptr [rbp-72], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-80], rax
  cmp qword ptr [rbp-80], 1
  jne .L142
  mov rdx, [rbp-72]
  mov rax, [rdx+8]
  mov qword ptr [rbp-88], rax
  mov rdx, [rbp-72]
  mov rdx, [rdx+16]
  mov rax, [rdx]
  mov qword ptr [rbp-112], rax
  cmp qword ptr [rbp-112], 0
  jne .L144
  mov rdi, [rbp-88]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Elab_x46_Coverage_x46_familyOfEntryMaybe
  .L144:
  call rt_alloc16
  mov qword ptr [rbp-120], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  .L145:
  jmp .L143
  .L142:
  call rt_alloc16
  mov qword ptr [rbp-128], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  .L143:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Coverage_x46_findShortCtor
vuna_Vuna_x46_Compiler_x46_Elab_x46_Coverage_x46_findShortCtor:
  push rbp
  mov rbp, rsp
  sub rsp, 112
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-112], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L146:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 1
  jne .L147
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-48], rax
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-56], rax
  mov rdi, [rbp-48]
  call vuna_Base_x46_Data_x46_Tuple_x46_Ops_x46_firstOf
  mov qword ptr [rbp-64], rax
  mov rdi, rax
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Ast_x46_ctorShortName
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-80], rax
  mov rdi, [rbp-72]
  mov rsi, rax
  call vuna_Base_x46_Data_x46_List_x46_memName
  test rax, rax
  je .L149
  mov rdi, [rbp-48]
  mov qword ptr [rbp-48], 0
  call vuna_Base_x46_Data_x46_Tuple_x46_Ops_x46_firstOf
  mov qword ptr [rbp-88], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-96], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov rdx, [rbp-96]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-96], 0
  jmp .L150
  .L149:
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-16], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], rax
  jmp .L146
  .L150:
  jmp .L148
  .L147:
  cmp qword ptr [rbp-40], 0
  jne .L151
  .L147x:
  call rt_alloc16
  mov qword ptr [rbp-104], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  mov qword ptr [rbp-104], 0
  jmp .L152
  .L151:
  call rt_trap_impossible
  .L152:
  .L148:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Coverage_x46_sentinelCtorIn
vuna_Vuna_x46_Compiler_x46_Elab_x46_Coverage_x46_sentinelCtorIn:
  push rbp
  mov rbp, rsp
  sub rsp, 224
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L153:
  mov rdi, [rbp-24]
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Reserved_x46_classify
  mov qword ptr [rbp-40], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-48], rax
  cmp qword ptr [rbp-48], 1
  jne .L154
  mov rdx, [rbp-40]
  mov rdx, [rdx+8]
  mov rax, [rdx]
  mov qword ptr [rbp-72], rax
  cmp qword ptr [rbp-72], 1
  jne .L156
  mov rax, [rbp-16]
  mov qword ptr [rbp-80], rax
  lea rax, [rip + .Llit_1]
  mov qword ptr [rbp-88], rax
  lea rax, [rip + .Llit_2]
  mov qword ptr [rbp-96], rax
  call rt_alloc16
  mov qword ptr [rbp-104], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov qword ptr [rbp-112], rdx
  call rt_alloc32
  mov qword ptr [rbp-120], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-96]
  mov rdx, [rbp-120]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-112]
  mov rdx, [rbp-120]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-128], rdx
  call rt_alloc32
  mov qword ptr [rbp-136], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-88]
  mov rdx, [rbp-136]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-128]
  mov rdx, [rbp-136]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-144], rax
  mov rdi, [rbp-80]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Elab_x46_Coverage_x46_findShortCtor
  .L156:
  cmp qword ptr [rbp-72], 0
  jne .L158
  .L156x:
  mov rax, [rbp-16]
  mov qword ptr [rbp-152], rax
  lea rax, [rip + .Llit_3]
  mov qword ptr [rbp-160], rax
  call rt_alloc16
  mov qword ptr [rbp-168], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov qword ptr [rbp-176], rdx
  call rt_alloc32
  mov qword ptr [rbp-184], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-160]
  mov rdx, [rbp-184]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-176]
  mov rdx, [rbp-184]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-192], rax
  mov rdi, [rbp-152]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Elab_x46_Coverage_x46_findShortCtor
  .L158:
  mov rax, [rbp-24]
  mov qword ptr [rbp-200], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-208], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-200]
  mov rdx, [rbp-208]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  .L159:
  .L157:
  jmp .L155
  .L154:
  mov rax, [rbp-24]
  mov qword ptr [rbp-216], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-224], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-216]
  mov rdx, [rbp-224]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  .L155:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Coverage_x46_orderedCtors_lam161
vuna_Vuna_x46_Compiler_x46_Elab_x46_Coverage_x46_orderedCtors_lam161:
  push rbp
  mov rbp, rsp
  sub rsp, 64
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-24], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov qword ptr [rbp-32], rsi
  mov rdi, rsi
  call vuna_Base_x46_Data_x46_Tuple_x46_Ops_x46_firstOf
  mov qword ptr [rbp-40], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-48], rax
  mov rdi, [rbp-40]
  mov rsi, rax
  call vuna_Base_x46_Data_x46_List_x46_memName
  mov qword ptr [rbp-56], rax
  mov rdi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Base_x46_Data_x46_Bool_x46_not
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Coverage_x46_orderedCtors_lam162
vuna_Vuna_x46_Compiler_x46_Elab_x46_Coverage_x46_orderedCtors_lam162:
  push rbp
  mov rbp, rsp
  sub rsp, 48
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-24], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov qword ptr [rbp-32], rsi
  mov rdi, rsi
  call vuna_Base_x46_Data_x46_Tuple_x46_Ops_x46_firstOf
  mov qword ptr [rbp-40], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-48], rax
  mov rdi, [rbp-40]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Base_x46_Data_x46_List_x46_memName
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Coverage_x46_orderedCtors
vuna_Vuna_x46_Compiler_x46_Elab_x46_Coverage_x46_orderedCtors:
  push rbp
  mov rbp, rsp
  sub rsp, 96
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L160:
  call rt_alloc32
  mov qword ptr [rbp-32], rax
  lea rax, [rip + vuna_Vuna_x46_Compiler_x46_Elab_x46_Coverage_x46_orderedCtors_lam161]
  mov rdx, [rbp-32]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-32]
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-24]
  mov rdx, [rbp-32]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-40], rdx
  mov rax, [rbp-16]
  mov qword ptr [rbp-48], rax
  mov rdi, [rbp-40]
  mov rsi, rax
  call vuna_Base_x46_Data_x46_List_x46_filter
  mov qword ptr [rbp-56], rax
  call rt_alloc32
  mov qword ptr [rbp-64], rax
  lea rax, [rip + vuna_Vuna_x46_Compiler_x46_Elab_x46_Coverage_x46_orderedCtors_lam162]
  mov rdx, [rbp-64]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-64]
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-24]
  mov rdx, [rbp-64]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-72], rdx
  mov rax, [rbp-16]
  mov qword ptr [rbp-80], rax
  mov rdi, [rbp-72]
  mov rsi, rax
  call vuna_Base_x46_Data_x46_List_x46_filter
  mov qword ptr [rbp-88], rax
  mov rdi, [rbp-56]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Base_x46_Data_x46_List_x46_append
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Coverage_x46_takePats
vuna_Vuna_x46_Compiler_x46_Elab_x46_Coverage_x46_takePats:
  push rbp
  mov rbp, rsp
  sub rsp, 112
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L163:
  mov rax, [rbp-16]
  test rax, rax
  jg .L164
  call rt_alloc16
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  mov qword ptr [rbp-32], 0
  jmp .L165
  .L164:
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-40], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-48], rax
  cmp qword ptr [rbp-48], 0
  jne .L166
  call rt_alloc16
  mov qword ptr [rbp-56], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  mov qword ptr [rbp-56], 0
  jmp .L167
  .L166:
  cmp qword ptr [rbp-48], 1
  jne .L168
  .L166x:
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov qword ptr [rbp-64], rax
  mov rdx, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-80], rax
  mov rax, [rbp-16]
  sub rax, 1
  mov qword ptr [rbp-88], rax
  mov rax, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov qword ptr [rbp-96], rax
  mov rdi, [rbp-88]
  mov rsi, rax
  mov qword ptr [rbp-96], 0
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Coverage_x46_takePats
  mov qword ptr [rbp-104], rax
  call rt_alloc32
  mov qword ptr [rbp-112], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov rdx, [rbp-112]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-104]
  mov qword ptr [rbp-104], 0
  mov rdx, [rbp-112]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-112], 0
  jmp .L169
  .L168:
  call rt_trap_impossible
  .L169:
  .L167:
  .L165:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Coverage_x46_dropPats
vuna_Vuna_x46_Compiler_x46_Elab_x46_Coverage_x46_dropPats:
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 64
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-16], 0
  mov rbx, rdi
  mov qword ptr [rbp-24], rsi
  .L170:
  test rbx, rbx
  jg .L171
  .L170x:
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  jmp .L172
  .L171:
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 0
  jne .L173
  call rt_alloc16
  mov qword ptr [rbp-48], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  mov qword ptr [rbp-48], 0
  jmp .L174
  .L173:
  cmp qword ptr [rbp-40], 1
  jne .L175
  .L173x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-64], rax
  sub rbx, 1
  mov rax, [rbp-64]
  mov qword ptr [rbp-24], rax
  jmp .L170
  .L175:
  call rt_trap_impossible
  .L176:
  .L174:
  .L172:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Coverage_x46_coverageWitness
vuna_Vuna_x46_Compiler_x46_Elab_x46_Coverage_x46_coverageWitness:
  push rbx
  push r12
  push rbp
  mov rbp, rsp
  sub rsp, 432
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-432], 0
  mov qword ptr [rbp-360], 0
  mov qword ptr [rbp-344], 0
  mov qword ptr [rbp-184], 0
  mov qword ptr [rbp-96], 0
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-16], rdi
  mov rbx, rsi
  mov qword ptr [rbp-32], rdx
  mov qword ptr [rbp-40], rcx
  mov qword ptr [rbp-48], r8
  .L177:
  test rbx, rbx
  je .L178
  .L177x:
  sub rbx, 1
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-64], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-72], rax
  cmp qword ptr [rbp-72], 1
  jne .L180
  mov rdx, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-80], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-88], rax
  mov r11, rbx
  mov rax, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov qword ptr [rbp-104], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-112], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-120], rax
  mov rax, 0
  mov qword ptr [rbp-128], rax
  mov rdi, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov rsi, r11
  mov rdx, [rbp-104]
  mov qword ptr [rbp-104], 0
  mov rcx, [rbp-112]
  mov qword ptr [rbp-112], 0
  mov r8, [rbp-120]
  mov qword ptr [rbp-120], 0
  mov r9, rax
  mov rsp, rbp
  pop rbp
  pop r12
  pop rbx
  jmp vuna_Vuna_x46_Compiler_x46_Elab_x46_Coverage_x46_coverageCtorTries
  .L180:
  cmp qword ptr [rbp-72], 0
  jne .L182
  .L180x:
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-136], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-144], rax
  cmp qword ptr [rbp-144], 0
  jne .L184
  mov rdi, [rbp-40]
  mov qword ptr [rbp-40], 0
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Coverage_x46_hasNilRow
  test rax, rax
  je .L186
  call rt_alloc16
  mov qword ptr [rbp-152], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  mov qword ptr [rbp-152], 0
  jmp .L187
  .L186:
  call rt_alloc16
  mov qword ptr [rbp-160], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  mov qword ptr [rbp-160], 0
  mov qword ptr [rbp-168], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-176], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-168]
  mov qword ptr [rbp-168], 0
  mov rdx, [rbp-176]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  .L187:
  jmp .L185
  .L184:
  cmp qword ptr [rbp-144], 1
  jne .L188
  .L184x:
  mov rdx, [rbp-136]
  mov rax, [rdx+8]
  mov rdx, [rbp-136]
  mov qword ptr [rbp-136], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-192], rax
  mov rdi, [rbp-40]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Coverage_x46_ctorHeadsOf
  mov qword ptr [rbp-200], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-208], rax
  cmp qword ptr [rbp-208], 0
  jne .L190
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-216], rax
  mov qword ptr [rbp-224], rbx
  call rt_alloc16
  mov qword ptr [rbp-232], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  mov qword ptr [rbp-232], 0
  mov qword ptr [rbp-240], rax
  mov rdi, [rbp-40]
  mov qword ptr [rbp-40], 0
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Coverage_x46_defaultRows
  mov qword ptr [rbp-248], rax
  mov rax, [rbp-192]
  mov qword ptr [rbp-192], 0
  mov qword ptr [rbp-256], rax
  mov rdi, [rbp-216]
  mov qword ptr [rbp-216], 0
  mov rsi, rbx
  mov rdx, [rbp-240]
  mov qword ptr [rbp-240], 0
  mov rcx, [rbp-248]
  mov qword ptr [rbp-248], 0
  mov r8, rax
  mov qword ptr [rbp-256], 0
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Coverage_x46_coverageWitness
  mov qword ptr [rbp-264], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-272], rax
  cmp qword ptr [rbp-272], 1
  jne .L192
  mov rdx, [rbp-264]
  mov qword ptr [rbp-264], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-280], rax
  mov rdi, [rip + rt_caf_Vuna_x46_Compiler_x46_Elab_x46_Coverage_x46_emptyPatSpan]
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Ast_x46_detachedNodeRef
  mov qword ptr [rbp-288], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-296], rax
  mov rdx, rax
  mov qword ptr [rdx], 2
  mov rax, [rbp-288]
  mov qword ptr [rbp-288], 0
  mov rdx, [rbp-296]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-296], 0
  mov qword ptr [rbp-304], rax
  mov rax, [rbp-280]
  mov qword ptr [rbp-280], 0
  mov qword ptr [rbp-312], rax
  call rt_alloc32
  mov qword ptr [rbp-320], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-304]
  mov qword ptr [rbp-304], 0
  mov rdx, [rbp-320]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-312]
  mov qword ptr [rbp-312], 0
  mov rdx, [rbp-320]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-320], 0
  mov qword ptr [rbp-328], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-336], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-328]
  mov qword ptr [rbp-328], 0
  mov rdx, [rbp-336]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-336], 0
  jmp .L193
  .L192:
  mov rax, [rbp-264]
  .L193:
  jmp .L191
  .L190:
  cmp qword ptr [rbp-208], 1
  jne .L194
  .L190x:
  mov rdx, [rbp-200]
  mov rax, [rdx+8]
  mov qword ptr [rbp-352], rax
  mov rdx, [rbp-200]
  mov qword ptr [rbp-200], 0
  mov rax, [rdx+16]
  mov rdi, [rbp-16]
  mov rsi, [rbp-352]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Coverage_x46_familyCtors
  mov qword ptr [rbp-368], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-376], rax
  cmp qword ptr [rbp-376], 0
  jne .L196
  call rt_alloc16
  mov qword ptr [rbp-384], rax
  mov rdx, rax
  mov qword ptr [rdx], 2
  mov rax, rdx
  mov qword ptr [rbp-384], 0
  jmp .L197
  .L196:
  cmp qword ptr [rbp-376], 1
  jne .L198
  .L196x:
  mov rdx, [rbp-368]
  mov qword ptr [rbp-368], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-392], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], rax
  mov rax, [rbp-392]
  mov qword ptr [rbp-400], rax
  mov rdi, [rbp-40]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Coverage_x46_ctorHeadsOf
  mov qword ptr [rbp-408], rax
  mov rdi, [rbp-400]
  mov rsi, rax
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Coverage_x46_orderedCtors
  mov qword ptr [rbp-416], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-424], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-416]
  mov rdx, [rbp-424]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-32], rdx
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], rax
  mov rax, [rbp-192]
  mov qword ptr [rbp-192], 0
  mov qword ptr [rbp-48], rax
  jmp .L177
  .L198:
  call rt_trap_impossible
  .L199:
  .L197:
  jmp .L195
  .L194:
  call rt_trap_impossible
  .L195:
  .L191:
  jmp .L189
  .L188:
  call rt_trap_impossible
  .L189:
  .L185:
  jmp .L183
  .L182:
  call rt_trap_impossible
  .L183:
  .L181:
  jmp .L179
  .L178:
  call rt_alloc16
  mov qword ptr [rbp-56], rax
  mov rdx, rax
  mov qword ptr [rdx], 2
  mov rax, rdx
  .L179:
  mov rsp, rbp
  pop rbp
  pop r12
  pop rbx
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Coverage_x46_coverageCtorTries
vuna_Vuna_x46_Compiler_x46_Elab_x46_Coverage_x46_coverageCtorTries:
  push rbx
  push r12
  push rbp
  mov rbp, rsp
  sub rsp, 304
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-192], 0
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-16], rdi
  mov rbx, rsi
  mov qword ptr [rbp-32], rdx
  mov qword ptr [rbp-40], rcx
  mov qword ptr [rbp-48], r8
  mov r12, r9
  .L200:
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-64], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-72], rax
  cmp qword ptr [rbp-72], 1
  jne .L201
  mov rdx, [rbp-64]
  mov rax, [rdx+8]
  mov qword ptr [rbp-80], rax
  mov rdx, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-88], rax
  mov rdi, [rbp-80]
  call vuna_Base_x46_Data_x46_Tuple_x46_Ops_x46_secondOf
  mov qword ptr [rbp-96], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-104], rax
  mov qword ptr [rbp-112], rbx
  call rt_alloc16
  mov qword ptr [rbp-120], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov qword ptr [rbp-128], rdx
  mov rax, [rbp-96]
  mov qword ptr [rbp-136], rax
  mov rdi, [rbp-80]
  call vuna_Base_x46_Data_x46_Tuple_x46_Ops_x46_firstOf
  mov qword ptr [rbp-144], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-152], rax
  mov rdi, [rbp-136]
  mov rsi, [rbp-144]
  mov rdx, rax
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Coverage_x46_specializeCtor
  mov qword ptr [rbp-160], rax
  mov rdi, [rbp-96]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Coverage_x46_wilds
  mov qword ptr [rbp-168], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-176], rax
  mov rdi, [rbp-168]
  mov rsi, rax
  call vuna_Base_x46_Data_x46_List_x46_append
  mov qword ptr [rbp-184], rax
  mov rdi, [rbp-104]
  mov rsi, rbx
  mov rdx, [rbp-128]
  mov rcx, [rbp-160]
  mov r8, rax
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Coverage_x46_coverageWitness
  mov qword ptr [rbp-200], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-208], rax
  cmp qword ptr [rbp-208], 1
  jne .L203
  mov rdx, [rbp-200]
  mov qword ptr [rbp-200], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-216], rax
  mov rdi, [rbp-80]
  mov qword ptr [rbp-80], 0
  call vuna_Base_x46_Data_x46_Tuple_x46_Ops_x46_firstOf
  mov qword ptr [rbp-224], rax
  mov rdi, [rbp-96]
  mov rsi, [rbp-216]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Coverage_x46_takePats
  mov qword ptr [rbp-232], rax
  mov rdi, [rip + rt_caf_Vuna_x46_Compiler_x46_Elab_x46_Coverage_x46_emptyPatSpan]
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Ast_x46_detachedNodeRef
  mov qword ptr [rbp-240], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-248], rax
  mov rdx, rax
  mov qword ptr [rdx], 3
  mov rax, [rbp-224]
  mov qword ptr [rbp-224], 0
  mov rdx, [rbp-248]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-232]
  mov qword ptr [rbp-232], 0
  mov rdx, [rbp-248]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-240]
  mov qword ptr [rbp-240], 0
  mov rdx, [rbp-248]
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  mov qword ptr [rbp-248], 0
  mov qword ptr [rbp-256], rax
  mov rdi, [rbp-96]
  mov qword ptr [rbp-96], 0
  mov rsi, [rbp-216]
  mov qword ptr [rbp-216], 0
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Coverage_x46_dropPats
  mov qword ptr [rbp-264], rax
  call rt_alloc32
  mov qword ptr [rbp-272], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-256]
  mov qword ptr [rbp-256], 0
  mov rdx, [rbp-272]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-264]
  mov qword ptr [rbp-264], 0
  mov rdx, [rbp-272]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-272], 0
  mov qword ptr [rbp-280], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-288], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-280]
  mov qword ptr [rbp-280], 0
  mov rdx, [rbp-288]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-288], 0
  jmp .L204
  .L203:
  cmp qword ptr [rbp-208], 0
  jne .L205
  .L203x:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], rax
  mov rax, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov qword ptr [rbp-32], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], rax
  jmp .L200
  .L205:
  cmp qword ptr [rbp-208], 2
  jne .L207
  .L205x:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], rax
  mov rax, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov qword ptr [rbp-32], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], rax
  mov r12, 1
  jmp .L200
  .L207:
  call rt_trap_impossible
  .L208:
  .L206:
  .L204:
  jmp .L202
  .L201:
  cmp qword ptr [rbp-72], 0
  jne .L209
  .L201x:
  test r12, r12
  je .L211
  call rt_alloc16
  mov qword ptr [rbp-296], rax
  mov rdx, rax
  mov qword ptr [rdx], 2
  mov rax, rdx
  mov qword ptr [rbp-296], 0
  jmp .L212
  .L211:
  call rt_alloc16
  mov qword ptr [rbp-304], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  .L212:
  jmp .L210
  .L209:
  call rt_trap_impossible
  .L210:
  .L202:
  mov rsp, rbp
  pop rbp
  pop r12
  pop rbx
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Coverage_x46_clauseCover
vuna_Vuna_x46_Compiler_x46_Elab_x46_Coverage_x46_clauseCover:
  push rbx
  push r12
  push rbp
  mov rbp, rsp
  sub rsp, 464
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-464], 0
  mov qword ptr [rbp-456], 0
  mov qword ptr [rbp-448], 0
  mov qword ptr [rbp-440], 0
  mov qword ptr [rbp-432], 0
  mov qword ptr [rbp-424], 0
  mov qword ptr [rbp-416], 0
  mov qword ptr [rbp-408], 0
  mov qword ptr [rbp-400], 0
  mov qword ptr [rbp-192], 0
  mov qword ptr [rbp-184], 0
  mov qword ptr [rbp-176], 0
  mov qword ptr [rbp-136], 0
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-16], rdi
  mov rbx, rsi
  mov qword ptr [rbp-32], rdx
  mov qword ptr [rbp-40], rcx
  .L213:
  test rbx, rbx
  je .L214
  .L213x:
  sub rbx, 1
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-56], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-64], rax
  cmp qword ptr [rbp-64], 0
  jne .L216
  mov rdi, [rbp-32]
  mov qword ptr [rbp-32], 0
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Coverage_x46_hasNilRow
  test rax, rax
  je .L218
  call rt_alloc16
  mov qword ptr [rbp-72], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  mov qword ptr [rbp-72], 0
  jmp .L219
  .L218:
  call rt_alloc16
  mov qword ptr [rbp-80], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, rdx
  .L219:
  jmp .L217
  .L216:
  cmp qword ptr [rbp-64], 1
  jne .L220
  .L216x:
  mov rdx, [rbp-56]
  mov rax, [rdx+8]
  mov qword ptr [rbp-88], rax
  mov rdx, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-96], rax
  mov rdi, [rbp-88]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Coverage_x46_patHead
  mov qword ptr [rbp-104], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-112], rax
  cmp qword ptr [rbp-112], 3
  jne .L222
  mov rdx, [rbp-104]
  mov rax, [rdx+8]
  mov qword ptr [rbp-120], rax
  mov rdx, [rbp-104]
  mov rax, [rdx+16]
  mov qword ptr [rbp-128], rax
  mov rdx, [rbp-104]
  mov qword ptr [rbp-104], 0
  mov rax, [rdx+24]
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], rax
  mov rdi, [rbp-128]
  call vuna_Base_x46_Data_x46_List_x46_length
  mov qword ptr [rbp-144], rax
  mov rdi, rax
  call rt_nat_to_int
  mov qword ptr [rbp-152], rax
  mov rax, [rbp-120]
  mov qword ptr [rbp-160], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-168], rax
  mov rdi, [rbp-152]
  mov rsi, [rbp-160]
  mov rdx, rax
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Coverage_x46_specializeCtor
  mov qword ptr [rbp-32], rax
  mov rdi, [rbp-128]
  mov rsi, [rbp-96]
  mov qword ptr [rbp-96], 0
  call vuna_Base_x46_Data_x46_List_x46_append
  mov qword ptr [rbp-40], rax
  jmp .L213
  .L222:
  cmp qword ptr [rbp-112], 6
  jne .L224
  .L222x:
  mov rdx, [rbp-104]
  mov rax, [rdx+8]
  mov rdx, [rbp-104]
  mov rax, [rdx+16]
  mov rdx, [rbp-104]
  mov qword ptr [rbp-104], 0
  mov rax, [rdx+24]
  call rt_alloc16
  mov qword ptr [rbp-200], rax
  mov rdx, rax
  mov qword ptr [rdx], 2
  mov rax, rdx
  mov qword ptr [rbp-200], 0
  jmp .L225
  .L224:
  cmp qword ptr [rbp-112], 4
  jne .L226
  .L224x:
  mov rdx, [rbp-104]
  mov rax, [rdx+8]
  mov qword ptr [rbp-208], rax
  mov rdx, [rbp-104]
  mov qword ptr [rbp-104], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-216], rax
  mov rdi, [rbp-32]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Coverage_x46_hasNatCtorHead
  test rax, rax
  je .L228
  mov rax, [rbp-208]
  test rax, rax
  jne .L230
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], rax
  mov rax, [rip + rt_caf_Vuna_x46_Compiler_x46_Base_x46_Intrinsics_x46_natZeroCtor]
  mov qword ptr [rbp-224], rax
  call rt_alloc16
  mov qword ptr [rbp-232], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov qword ptr [rbp-240], rdx
  mov rax, [rbp-216]
  mov qword ptr [rbp-216], 0
  mov qword ptr [rbp-248], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-256], rax
  mov rdx, rax
  mov qword ptr [rdx], 3
  mov rax, [rbp-224]
  mov rdx, [rbp-256]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-240]
  mov rdx, [rbp-256]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-248]
  mov rdx, [rbp-256]
  mov qword ptr [rdx+24], rax
  mov qword ptr [rbp-264], rdx
  mov rax, [rbp-96]
  mov qword ptr [rbp-96], 0
  mov qword ptr [rbp-272], rax
  call rt_alloc32
  mov qword ptr [rbp-280], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-264]
  mov rdx, [rbp-280]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-272]
  mov rdx, [rbp-280]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-40], rdx
  jmp .L213
  .L230:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], rax
  mov rax, [rip + rt_caf_Vuna_x46_Compiler_x46_Base_x46_Intrinsics_x46_natSuccCtor]
  mov qword ptr [rbp-288], rax
  mov rax, [rbp-208]
  sub rax, 1
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-296], rax
  mov rax, [rbp-216]
  mov qword ptr [rbp-304], rax
  call rt_alloc32
  mov qword ptr [rbp-312], rax
  mov rdx, rax
  mov qword ptr [rdx], 4
  mov rax, [rbp-296]
  mov rdx, [rbp-312]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-304]
  mov rdx, [rbp-312]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-320], rdx
  call rt_alloc16
  mov qword ptr [rbp-328], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov qword ptr [rbp-336], rdx
  call rt_alloc32
  mov qword ptr [rbp-344], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-320]
  mov rdx, [rbp-344]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-336]
  mov rdx, [rbp-344]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-352], rdx
  mov rax, [rbp-216]
  mov qword ptr [rbp-216], 0
  mov qword ptr [rbp-360], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-368], rax
  mov rdx, rax
  mov qword ptr [rdx], 3
  mov rax, [rbp-288]
  mov rdx, [rbp-368]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-352]
  mov rdx, [rbp-368]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-360]
  mov rdx, [rbp-368]
  mov qword ptr [rdx+24], rax
  mov qword ptr [rbp-376], rdx
  mov rax, [rbp-96]
  mov qword ptr [rbp-96], 0
  mov qword ptr [rbp-384], rax
  call rt_alloc32
  mov qword ptr [rbp-392], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-376]
  mov rdx, [rbp-392]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-384]
  mov rdx, [rbp-392]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-40], rdx
  jmp .L213
  .L228:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], rax
  mov rdi, [rbp-32]
  mov qword ptr [rbp-32], 0
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Coverage_x46_defaultRows
  mov qword ptr [rbp-32], rax
  mov rax, [rbp-96]
  mov qword ptr [rbp-96], 0
  mov qword ptr [rbp-40], rax
  jmp .L213
  .L229:
  jmp .L227
  .L226:
  cmp qword ptr [rbp-112], 5
  jne .L232
  .L226x:
  mov rdx, [rbp-104]
  mov rax, [rdx+8]
  mov rdx, [rbp-104]
  mov qword ptr [rbp-104], 0
  mov rax, [rdx+16]
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], rax
  mov rdi, [rbp-32]
  mov qword ptr [rbp-32], 0
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Coverage_x46_defaultRows
  mov qword ptr [rbp-32], rax
  mov rax, [rbp-96]
  mov qword ptr [rbp-96], 0
  mov qword ptr [rbp-40], rax
  jmp .L213
  .L232:
  cmp qword ptr [rbp-112], 0
  jne .L234
  .L232x:
  mov rdx, [rbp-104]
  mov rax, [rdx+8]
  mov rdx, [rbp-104]
  mov qword ptr [rbp-104], 0
  mov rax, [rdx+16]
  mov rdi, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov rsi, rbx
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rcx, [rbp-96]
  mov rsp, rbp
  pop rbp
  pop r12
  pop rbx
  jmp vuna_Vuna_x46_Compiler_x46_Elab_x46_Coverage_x46_coverVarColumn
  .L234:
  cmp qword ptr [rbp-112], 2
  jne .L236
  .L234x:
  mov rdx, [rbp-104]
  mov qword ptr [rbp-104], 0
  mov rax, [rdx+8]
  mov rdi, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov rsi, rbx
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rcx, [rbp-96]
  mov rsp, rbp
  pop rbp
  pop r12
  pop rbx
  jmp vuna_Vuna_x46_Compiler_x46_Elab_x46_Coverage_x46_coverVarColumn
  .L236:
  cmp qword ptr [rbp-112], 1
  jne .L238
  .L236x:
  mov rdx, [rbp-104]
  mov rax, [rdx+8]
  mov rdx, [rbp-104]
  mov rax, [rdx+16]
  mov rdx, [rbp-104]
  mov qword ptr [rbp-104], 0
  mov rax, [rdx+24]
  mov rdi, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov rsi, rbx
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rcx, [rbp-96]
  mov rsp, rbp
  pop rbp
  pop r12
  pop rbx
  jmp vuna_Vuna_x46_Compiler_x46_Elab_x46_Coverage_x46_coverVarColumn
  .L238:
  call rt_trap_impossible
  .L239:
  .L237:
  .L235:
  .L233:
  .L227:
  .L225:
  .L223:
  jmp .L221
  .L220:
  call rt_trap_impossible
  .L221:
  .L217:
  jmp .L215
  .L214:
  call rt_alloc16
  mov qword ptr [rbp-48], rax
  mov rdx, rax
  mov qword ptr [rdx], 2
  mov rax, rdx
  .L215:
  mov rsp, rbp
  pop rbp
  pop r12
  pop rbx
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Coverage_x46_coverVarColumn
vuna_Vuna_x46_Compiler_x46_Elab_x46_Coverage_x46_coverVarColumn:
  push rbp
  mov rbp, rsp
  sub rsp, 208
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-104], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  mov qword ptr [rbp-40], rcx
  .L240:
  mov rdi, [rbp-32]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Coverage_x46_ctorHeadsOf
  mov qword ptr [rbp-48], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-56], rax
  cmp qword ptr [rbp-56], 0
  jne .L241
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-64], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-72], rax
  mov rdi, [rbp-32]
  mov qword ptr [rbp-32], 0
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Coverage_x46_defaultRows
  mov qword ptr [rbp-80], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-88], rax
  mov rdi, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov rsi, [rbp-72]
  mov rdx, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov rcx, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Elab_x46_Coverage_x46_clauseCover
  .L241:
  cmp qword ptr [rbp-56], 1
  jne .L243
  .L241x:
  mov rdx, [rbp-48]
  mov rax, [rdx+8]
  mov qword ptr [rbp-96], rax
  mov rdx, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rax, [rdx+16]
  mov rdi, [rbp-16]
  mov rsi, [rbp-96]
  mov qword ptr [rbp-96], 0
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Coverage_x46_familyCtors
  mov qword ptr [rbp-112], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-120], rax
  cmp qword ptr [rbp-120], 0
  jne .L245
  call rt_alloc16
  mov qword ptr [rbp-128], rax
  mov rdx, rax
  mov qword ptr [rdx], 2
  mov rax, rdx
  mov qword ptr [rbp-128], 0
  jmp .L246
  .L245:
  cmp qword ptr [rbp-120], 1
  jne .L247
  .L245x:
  mov rdx, [rbp-112]
  mov qword ptr [rbp-112], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-136], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-144], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-152], rax
  mov rax, [rbp-136]
  mov qword ptr [rbp-136], 0
  mov qword ptr [rbp-160], rax
  mov rdi, [rbp-32]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Coverage_x46_ctorHeadsOf
  mov qword ptr [rbp-168], rax
  mov rdi, [rbp-160]
  mov qword ptr [rbp-160], 0
  mov rsi, rax
  mov qword ptr [rbp-168], 0
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Coverage_x46_orderedCtors
  mov qword ptr [rbp-176], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-184], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-192], rax
  call rt_alloc16
  mov qword ptr [rbp-200], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  mov qword ptr [rbp-200], 0
  mov qword ptr [rbp-208], rax
  mov rdi, [rbp-144]
  mov qword ptr [rbp-144], 0
  mov rsi, [rbp-152]
  mov rdx, [rbp-176]
  mov qword ptr [rbp-176], 0
  mov rcx, [rbp-184]
  mov qword ptr [rbp-184], 0
  mov r8, [rbp-192]
  mov qword ptr [rbp-192], 0
  mov r9, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Elab_x46_Coverage_x46_clauseCoverCtorsGo
  .L247:
  call rt_trap_impossible
  .L248:
  .L246:
  jmp .L244
  .L243:
  call rt_trap_impossible
  .L244:
  .L242:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Coverage_x46_clauseCoverCtorsGo
vuna_Vuna_x46_Compiler_x46_Elab_x46_Coverage_x46_clauseCoverCtorsGo:
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 208
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-208], 0
  mov qword ptr [rbp-176], 0
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-16], rdi
  mov rbx, rsi
  mov qword ptr [rbp-32], rdx
  mov qword ptr [rbp-40], rcx
  mov qword ptr [rbp-48], r8
  mov qword ptr [rbp-56], r9
  .L249:
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-64], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-72], rax
  cmp qword ptr [rbp-72], 1
  jne .L250
  mov rdx, [rbp-64]
  mov rax, [rdx+8]
  mov qword ptr [rbp-80], rax
  mov rdx, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-88], rax
  mov rdi, [rbp-80]
  call vuna_Base_x46_Data_x46_Tuple_x46_Ops_x46_secondOf
  mov qword ptr [rbp-96], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-104], rax
  mov qword ptr [rbp-112], rbx
  mov rax, [rbp-96]
  mov qword ptr [rbp-120], rax
  mov rdi, [rbp-80]
  call vuna_Base_x46_Data_x46_Tuple_x46_Ops_x46_firstOf
  mov qword ptr [rbp-128], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-136], rax
  mov rdi, [rbp-120]
  mov rsi, [rbp-128]
  mov rdx, rax
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Coverage_x46_specializeCtor
  mov qword ptr [rbp-144], rax
  mov rdi, [rbp-96]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Coverage_x46_wilds
  mov qword ptr [rbp-152], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-160], rax
  mov rdi, [rbp-152]
  mov rsi, rax
  call vuna_Base_x46_Data_x46_List_x46_append
  mov qword ptr [rbp-168], rax
  mov rdi, [rbp-104]
  mov rsi, rbx
  mov rdx, [rbp-144]
  mov rcx, rax
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Coverage_x46_clauseCover
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-184], rax
  cmp qword ptr [rbp-184], 1
  jne .L252
  call rt_alloc16
  mov qword ptr [rbp-192], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, rdx
  mov qword ptr [rbp-192], 0
  jmp .L253
  .L252:
  cmp qword ptr [rbp-184], 2
  jne .L254
  .L252x:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], rax
  mov rax, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov qword ptr [rbp-32], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], rax
  call rt_alloc16
  mov qword ptr [rbp-200], rax
  mov rdx, rax
  mov qword ptr [rdx], 2
  mov qword ptr [rbp-56], rdx
  jmp .L249
  .L254:
  cmp qword ptr [rbp-184], 0
  jne .L256
  .L254x:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], rax
  mov rax, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov qword ptr [rbp-32], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], rax
  jmp .L249
  .L256:
  call rt_trap_impossible
  .L257:
  .L255:
  .L253:
  jmp .L251
  .L250:
  cmp qword ptr [rbp-72], 0
  jne .L258
  .L250x:
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  jmp .L259
  .L258:
  call rt_trap_impossible
  .L259:
  .L251:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Coverage_x46_filterReachable
vuna_Vuna_x46_Compiler_x46_Elab_x46_Coverage_x46_filterReachable:
  push rbp
  mov rbp, rsp
  sub rsp, 112
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-112], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L260:
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 1
  jne .L261
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-48], rax
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-56], rax
  mov rdi, [rbp-48]
  call vuna_Base_x46_Data_x46_Tuple_x46_Ops_x46_firstOf
  mov qword ptr [rbp-64], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-72], rax
  mov rdi, [rbp-64]
  mov rsi, rax
  call vuna_Base_x46_Data_x46_List_x46_memName
  test rax, rax
  je .L263
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-80], rax
  mov rdi, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov rsi, [rbp-56]
  mov qword ptr [rbp-56], 0
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Coverage_x46_filterReachable
  mov qword ptr [rbp-88], rax
  call rt_alloc32
  mov qword ptr [rbp-96], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov rdx, [rbp-96]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov rdx, [rbp-96]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-96], 0
  jmp .L264
  .L263:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-24], rax
  jmp .L260
  .L264:
  jmp .L262
  .L261:
  cmp qword ptr [rbp-40], 0
  jne .L265
  .L261x:
  call rt_alloc16
  mov qword ptr [rbp-104], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  mov qword ptr [rbp-104], 0
  jmp .L266
  .L265:
  call rt_trap_impossible
  .L266:
  .L262:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Coverage_x46_clauseCoverRootReach
vuna_Vuna_x46_Compiler_x46_Elab_x46_Coverage_x46_clauseCoverRootReach:
  push rbp
  mov rbp, rsp
  sub rsp, 208
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  mov qword ptr [rbp-40], rcx
  mov qword ptr [rbp-48], r8
  mov qword ptr [rbp-56], r9
  .L267:
  mov rdi, [rbp-48]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Coverage_x46_ctorHeadsOf
  mov qword ptr [rbp-64], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-72], rax
  cmp qword ptr [rbp-72], 0
  jne .L268
  mov rax, [rbp-32]
  mov qword ptr [rbp-80], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-88], rax
  mov rdi, [rbp-48]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Coverage_x46_defaultRows
  mov qword ptr [rbp-96], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-104], rax
  mov rdi, [rbp-80]
  mov rsi, [rbp-88]
  mov rdx, [rbp-96]
  mov rcx, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Elab_x46_Coverage_x46_clauseCover
  .L268:
  mov rax, [rbp-64]
  mov qword ptr [rbp-112], rax
  mov rdi, [rbp-24]
  mov rsi, [rbp-16]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Coverage_x46_filterReachable
  mov qword ptr [rbp-120], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-128], rax
  cmp qword ptr [rbp-128], 0
  jne .L270
  call rt_alloc16
  mov qword ptr [rbp-136], rax
  mov rdx, rax
  mov qword ptr [rdx], 2
  mov rax, rdx
  jmp .L271
  .L270:
  mov rax, [rbp-120]
  mov qword ptr [rbp-144], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-152], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-160], rax
  mov rdi, [rbp-144]
  mov rsi, [rbp-112]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Coverage_x46_orderedCtors
  mov qword ptr [rbp-168], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-176], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-184], rax
  call rt_alloc16
  mov qword ptr [rbp-192], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  mov qword ptr [rbp-200], rax
  mov rdi, [rbp-152]
  mov rsi, [rbp-160]
  mov rdx, [rbp-168]
  mov rcx, [rbp-176]
  mov r8, [rbp-184]
  mov r9, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Elab_x46_Coverage_x46_clauseCoverCtorsGo
  .L271:
  .L269:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Coverage_x46_clauseCoverWith
vuna_Vuna_x46_Compiler_x46_Elab_x46_Coverage_x46_clauseCoverWith:
  push rbx
  push r12
  push rbp
  mov rbp, rsp
  sub rsp, 288
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov rbx, rdx
  mov qword ptr [rbp-40], rcx
  mov qword ptr [rbp-48], r8
  .L272:
  mov rax, [rbp-16]
  mov qword ptr [rbp-56], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-64], rax
  cmp qword ptr [rbp-64], 1
  jne .L273
  mov rdx, [rbp-56]
  mov rax, [rdx+8]
  mov qword ptr [rbp-80], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-88], rax
  mov rdx, [rbp-80]
  mov rax, [rdx+8]
  mov qword ptr [rbp-96], rax
  test rbx, rbx
  je .L275
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-112], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-120], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-128], rax
  cmp qword ptr [rbp-128], 0
  jne .L277
  mov rdi, [rbp-24]
  mov rsi, rbx
  mov rdx, [rbp-40]
  mov rcx, [rbp-48]
  mov rsp, rbp
  pop rbp
  pop r12
  pop rbx
  jmp vuna_Vuna_x46_Compiler_x46_Elab_x46_Coverage_x46_clauseCover
  .L277:
  cmp qword ptr [rbp-128], 1
  jne .L279
  .L277x:
  mov rdx, [rbp-120]
  mov rax, [rdx+8]
  mov qword ptr [rbp-136], rax
  mov rdx, [rbp-120]
  mov rax, [rdx+16]
  mov qword ptr [rbp-144], rax
  mov rdi, [rbp-136]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Coverage_x46_patHead
  mov qword ptr [rbp-152], rax
  mov rdx, rax
  mov rax, [rdx]
  mov r12, rax
  test r12, r12
  jne .L281
  mov rdx, [rbp-152]
  mov rax, [rdx+8]
  mov rdx, [rbp-152]
  mov rax, [rdx+16]
  mov rdi, [rbp-88]
  mov rsi, [rbp-96]
  mov rdx, [rbp-24]
  mov rcx, [rbp-112]
  mov r8, [rbp-40]
  mov r9, [rbp-144]
  mov rsp, rbp
  pop rbp
  pop r12
  pop rbx
  jmp vuna_Vuna_x46_Compiler_x46_Elab_x46_Coverage_x46_clauseCoverRootReach
  .L281:
  cmp r12, 2
  jne .L283
  .L281x:
  mov rdx, [rbp-152]
  mov rax, [rdx+8]
  mov rdi, [rbp-88]
  mov rsi, [rbp-96]
  mov rdx, [rbp-24]
  mov rcx, [rbp-112]
  mov r8, [rbp-40]
  mov r9, [rbp-144]
  mov rsp, rbp
  pop rbp
  pop r12
  pop rbx
  jmp vuna_Vuna_x46_Compiler_x46_Elab_x46_Coverage_x46_clauseCoverRootReach
  .L283:
  cmp r12, 1
  jne .L285
  .L283x:
  mov rdx, [rbp-152]
  mov rax, [rdx+8]
  mov rdx, [rbp-152]
  mov rax, [rdx+16]
  mov rdx, [rbp-152]
  mov rax, [rdx+24]
  mov rdi, [rbp-24]
  mov rsi, rbx
  mov rdx, [rbp-40]
  mov rcx, [rbp-48]
  mov rsp, rbp
  pop rbp
  pop r12
  pop rbx
  jmp vuna_Vuna_x46_Compiler_x46_Elab_x46_Coverage_x46_clauseCover
  .L285:
  cmp r12, 3
  jne .L287
  .L285x:
  mov rdx, [rbp-152]
  mov rax, [rdx+8]
  mov rdx, [rbp-152]
  mov rax, [rdx+16]
  mov rdx, [rbp-152]
  mov rax, [rdx+24]
  mov rdi, [rbp-24]
  mov rsi, rbx
  mov rdx, [rbp-40]
  mov rcx, [rbp-48]
  mov rsp, rbp
  pop rbp
  pop r12
  pop rbx
  jmp vuna_Vuna_x46_Compiler_x46_Elab_x46_Coverage_x46_clauseCover
  .L287:
  cmp r12, 4
  jne .L289
  .L287x:
  mov rdx, [rbp-152]
  mov rax, [rdx+8]
  mov rdx, [rbp-152]
  mov rax, [rdx+16]
  mov rdi, [rbp-24]
  mov rsi, rbx
  mov rdx, [rbp-40]
  mov rcx, [rbp-48]
  mov rsp, rbp
  pop rbp
  pop r12
  pop rbx
  jmp vuna_Vuna_x46_Compiler_x46_Elab_x46_Coverage_x46_clauseCover
  .L289:
  cmp r12, 5
  jne .L291
  .L289x:
  mov rdx, [rbp-152]
  mov rax, [rdx+8]
  mov rdx, [rbp-152]
  mov rax, [rdx+16]
  mov rdi, [rbp-24]
  mov rsi, rbx
  mov rdx, [rbp-40]
  mov rcx, [rbp-48]
  mov rsp, rbp
  pop rbp
  pop r12
  pop rbx
  jmp vuna_Vuna_x46_Compiler_x46_Elab_x46_Coverage_x46_clauseCover
  .L291:
  cmp r12, 6
  jne .L293
  .L291x:
  mov rdx, [rbp-152]
  mov rax, [rdx+8]
  mov rdx, [rbp-152]
  mov rax, [rdx+16]
  mov rdx, [rbp-152]
  mov rax, [rdx+24]
  mov rdi, [rbp-24]
  mov rsi, rbx
  mov rdx, [rbp-40]
  mov rcx, [rbp-48]
  mov rsp, rbp
  pop rbp
  pop r12
  pop rbx
  jmp vuna_Vuna_x46_Compiler_x46_Elab_x46_Coverage_x46_clauseCover
  .L293:
  call rt_trap_impossible
  .L294:
  .L292:
  .L290:
  .L288:
  .L286:
  .L284:
  .L282:
  jmp .L280
  .L279:
  call rt_trap_impossible
  .L280:
  .L278:
  jmp .L276
  .L275:
  call rt_alloc16
  mov qword ptr [rbp-104], rax
  mov rdx, rax
  mov qword ptr [rdx], 2
  mov rax, rdx
  .L276:
  jmp .L274
  .L273:
  cmp qword ptr [rbp-64], 0
  jne .L295
  .L273x:
  mov rdi, [rbp-24]
  mov rsi, rbx
  mov rdx, [rbp-40]
  mov rcx, [rbp-48]
  mov rsp, rbp
  pop rbp
  pop r12
  pop rbx
  jmp vuna_Vuna_x46_Compiler_x46_Elab_x46_Coverage_x46_clauseCover
  .L295:
  call rt_trap_impossible
  .L296:
  .L274:
  mov rsp, rbp
  pop rbp
  pop r12
  pop rbx
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Coverage_x46_patNodes
vuna_Vuna_x46_Compiler_x46_Elab_x46_Coverage_x46_patNodes:
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 160
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-160], 0
  mov qword ptr [rbp-136], 0
  mov qword ptr [rbp-120], 0
  mov qword ptr [rbp-96], 0
  mov qword ptr [rbp-80], 0
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-16], rdi
  .L297:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov rbx, rax
  cmp rbx, 6
  jne .L298
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov rdx, [rbp-24]
  mov rax, [rdx+16]
  mov qword ptr [rbp-48], rax
  mov rdx, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rax, [rdx+24]
  mov rax, 1
  mov qword ptr [rbp-64], rax
  mov rdi, [rbp-48]
  mov qword ptr [rbp-48], 0
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Coverage_x46_patNodesFields
  mov qword ptr [rbp-72], rax
  mov rdi, [rbp-64]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp rt_add
  .L298:
  cmp rbx, 1
  jne .L300
  .L298x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov rdx, [rbp-24]
  mov rax, [rdx+16]
  mov qword ptr [rbp-88], rax
  mov rdx, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rax, [rdx+24]
  mov rax, 1
  mov qword ptr [rbp-104], rax
  mov rdi, [rbp-88]
  mov qword ptr [rbp-88], 0
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Coverage_x46_patNodes
  mov qword ptr [rbp-112], rax
  mov rdi, [rbp-104]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp rt_add
  .L300:
  cmp rbx, 3
  jne .L302
  .L300x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov rdx, [rbp-24]
  mov rax, [rdx+16]
  mov qword ptr [rbp-128], rax
  mov rdx, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rax, [rdx+24]
  mov rax, 1
  mov qword ptr [rbp-144], rax
  mov rdi, [rbp-128]
  mov qword ptr [rbp-128], 0
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Coverage_x46_patNodesList
  mov qword ptr [rbp-152], rax
  mov rdi, [rbp-144]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp rt_add
  .L302:
  mov rax, 1
  .L303:
  .L301:
  .L299:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Coverage_x46_patNodesList
vuna_Vuna_x46_Compiler_x46_Elab_x46_Coverage_x46_patNodesList:
  push rbp
  mov rbp, rsp
  sub rsp, 64
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L304:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-32], rax
  cmp qword ptr [rbp-32], 1
  jne .L305
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov qword ptr [rbp-40], rax
  mov rdx, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-48], rax
  mov rdi, [rbp-40]
  mov qword ptr [rbp-40], 0
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Coverage_x46_patNodes
  mov qword ptr [rbp-56], rax
  mov rdi, [rbp-48]
  mov qword ptr [rbp-48], 0
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Coverage_x46_patNodesList
  mov qword ptr [rbp-64], rax
  mov rdi, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp rt_add
  .L305:
  cmp qword ptr [rbp-32], 0
  jne .L307
  .L305x:
  mov rax, 0
  jmp .L308
  .L307:
  call rt_trap_impossible
  .L308:
  .L306:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Coverage_x46_patNodesFields
vuna_Vuna_x46_Compiler_x46_Elab_x46_Coverage_x46_patNodesFields:
  push rbp
  mov rbp, rsp
  sub rsp, 96
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-96], 0
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-16], rdi
  .L309:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-32], rax
  cmp qword ptr [rbp-32], 1
  jne .L310
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov qword ptr [rbp-40], rax
  mov rdx, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-48], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-56], rax
  mov rdx, rax
  mov rax, [rdx]
  mov rdx, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-72], rax
  mov rdi, rax
  mov qword ptr [rbp-72], 0
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Coverage_x46_patNodes
  mov qword ptr [rbp-80], rax
  mov rdi, [rbp-48]
  mov qword ptr [rbp-48], 0
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Coverage_x46_patNodesFields
  mov qword ptr [rbp-88], rax
  mov rdi, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp rt_add
  .L310:
  cmp qword ptr [rbp-32], 0
  jne .L312
  .L310x:
  mov rax, 0
  jmp .L313
  .L312:
  call rt_trap_impossible
  .L313:
  .L311:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Coverage_x46_matrixNodes
vuna_Vuna_x46_Compiler_x46_Elab_x46_Coverage_x46_matrixNodes:
  push rbp
  mov rbp, rsp
  sub rsp, 64
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L314:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-32], rax
  cmp qword ptr [rbp-32], 1
  jne .L315
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov qword ptr [rbp-40], rax
  mov rdx, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-48], rax
  mov rdi, [rbp-40]
  mov qword ptr [rbp-40], 0
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Coverage_x46_patNodesList
  mov qword ptr [rbp-56], rax
  mov rdi, [rbp-48]
  mov qword ptr [rbp-48], 0
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Coverage_x46_matrixNodes
  mov qword ptr [rbp-64], rax
  mov rdi, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp rt_add
  .L315:
  cmp qword ptr [rbp-32], 0
  jne .L317
  .L315x:
  mov rax, 0
  jmp .L318
  .L317:
  call rt_trap_impossible
  .L318:
  .L316:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Coverage_x46_coverageFuelMax
vuna_Vuna_x46_Compiler_x46_Elab_x46_Coverage_x46_coverageFuelMax:
  mov rax, 1000000
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Coverage_x46_coverageFuelFor
vuna_Vuna_x46_Compiler_x46_Elab_x46_Coverage_x46_coverageFuelFor:
  push rbp
  mov rbp, rsp
  sub rsp, 64
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L319:
  mov rax, 256
  mov qword ptr [rbp-24], rax
  mov rax, 4
  mov qword ptr [rbp-32], rax
  mov rdi, [rbp-16]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Coverage_x46_matrixNodes
  mov qword ptr [rbp-40], rax
  mov rdi, [rbp-32]
  mov rsi, rax
  call rt_mul
  mov qword ptr [rbp-48], rax
  mov rdi, [rbp-24]
  mov rsi, rax
  call rt_add
  mov qword ptr [rbp-56], rax
  mov rdi, rax
  mov rsi, [rip + rt_caf_Vuna_x46_Compiler_x46_Elab_x46_Coverage_x46_coverageFuelMax]
  call rt_gt_int
  test rax, rax
  je .L320
  mov rax, [rip + rt_caf_Vuna_x46_Compiler_x46_Elab_x46_Coverage_x46_coverageFuelMax]
  jmp .L321
  .L320:
  mov rax, [rbp-56]
  .L321:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Coverage_x46_allSameLen
vuna_Vuna_x46_Compiler_x46_Elab_x46_Coverage_x46_allSameLen:
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 80
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-80], 0
  mov qword ptr [rbp-16], 0
  mov rbx, rdi
  mov qword ptr [rbp-24], rsi
  .L322:
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 1
  jne .L323
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-48], rax
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-56], rax
  mov rdi, [rbp-48]
  call vuna_Base_x46_Data_x46_List_x46_length
  mov qword ptr [rbp-64], rax
  mov rdi, rax
  call rt_nat_to_int
  mov qword ptr [rbp-72], rax
  mov r11, rbx
  mov rdi, rax
  mov rsi, r11
  call rt_eq_int
  test rax, rax
  je .L325
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-24], rax
  jmp .L322
  .L325:
  mov rax, 0
  .L326:
  jmp .L324
  .L323:
  cmp qword ptr [rbp-40], 0
  jne .L327
  .L323x:
  mov rax, 1
  jmp .L328
  .L327:
  call rt_trap_impossible
  .L328:
  .L324:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Coverage_x46_uniformArity
vuna_Vuna_x46_Compiler_x46_Elab_x46_Coverage_x46_uniformArity:
  push rbp
  mov rbp, rsp
  sub rsp, 80
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L329:
  mov rax, [rbp-16]
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-32], rax
  cmp qword ptr [rbp-32], 1
  jne .L330
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov qword ptr [rbp-40], rax
  mov rdx, [rbp-24]
  mov rax, [rdx+16]
  mov qword ptr [rbp-48], rax
  mov rdi, [rbp-40]
  call vuna_Base_x46_Data_x46_List_x46_length
  mov qword ptr [rbp-56], rax
  mov rdi, rax
  call rt_nat_to_int
  mov qword ptr [rbp-64], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-72], rax
  mov rdi, [rbp-64]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Elab_x46_Coverage_x46_allSameLen
  .L330:
  cmp qword ptr [rbp-32], 0
  jne .L332
  .L330x:
  mov rax, 0
  jmp .L333
  .L332:
  call rt_trap_impossible
  .L333:
  .L331:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Coverage_x46_matrixArity
vuna_Vuna_x46_Compiler_x46_Elab_x46_Coverage_x46_matrixArity:
  push rbp
  mov rbp, rsp
  sub rsp, 64
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L334:
  mov rax, [rbp-16]
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-32], rax
  cmp qword ptr [rbp-32], 1
  jne .L335
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov qword ptr [rbp-40], rax
  mov rdx, [rbp-24]
  mov rax, [rdx+16]
  mov rdi, [rbp-40]
  call vuna_Base_x46_Data_x46_List_x46_length
  mov qword ptr [rbp-56], rax
  mov rdi, rax
  mov rsp, rbp
  pop rbp
  jmp rt_nat_to_int
  .L335:
  cmp qword ptr [rbp-32], 0
  jne .L337
  .L335x:
  mov rax, 0
  jmp .L338
  .L337:
  call rt_trap_impossible
  .L338:
  .L336:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Coverage_x46_matrixWitness
vuna_Vuna_x46_Compiler_x46_Elab_x46_Coverage_x46_matrixWitness:
  push rbp
  mov rbp, rsp
  sub rsp, 96
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L339:
  mov rdi, [rbp-24]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Coverage_x46_uniformArity
  test rax, rax
  je .L340
  mov rax, [rbp-16]
  mov qword ptr [rbp-32], rax
  mov rdi, [rbp-24]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Coverage_x46_coverageFuelFor
  mov qword ptr [rbp-40], rax
  mov rdi, rax
  call rt_nat_from_int
  mov qword ptr [rbp-48], rax
  call rt_alloc16
  mov qword ptr [rbp-56], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov qword ptr [rbp-64], rdx
  mov rax, [rbp-24]
  mov qword ptr [rbp-72], rax
  mov rdi, rax
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Coverage_x46_matrixArity
  mov qword ptr [rbp-80], rax
  mov rdi, rax
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Coverage_x46_wilds
  mov qword ptr [rbp-88], rax
  mov rdi, [rbp-32]
  mov rsi, [rbp-48]
  mov rdx, [rbp-64]
  mov rcx, [rbp-72]
  mov r8, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Elab_x46_Coverage_x46_coverageWitness
  .L340:
  call rt_alloc16
  mov qword ptr [rbp-96], rax
  mov rdx, rax
  mov qword ptr [rdx], 2
  mov rax, rdx
  .L341:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Coverage_x46_witnessNamesCtor
vuna_Vuna_x46_Compiler_x46_Elab_x46_Coverage_x46_witnessNamesCtor:
  push rbp
  mov rbp, rsp
  sub rsp, 96
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L342:
  mov rax, [rbp-16]
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-32], rax
  cmp qword ptr [rbp-32], 1
  jne .L343
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov qword ptr [rbp-40], rax
  mov rdx, [rbp-24]
  mov rax, [rdx+16]
  mov rdi, [rbp-40]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Coverage_x46_patHead
  mov qword ptr [rbp-56], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-64], rax
  cmp qword ptr [rbp-64], 3
  jne .L345
  mov rdx, [rbp-56]
  mov rax, [rdx+8]
  mov rdx, [rbp-56]
  mov rax, [rdx+16]
  mov rdx, [rbp-56]
  mov rax, [rdx+24]
  mov rax, 1
  jmp .L346
  .L345:
  mov rax, 0
  .L346:
  jmp .L344
  .L343:
  cmp qword ptr [rbp-32], 0
  jne .L347
  .L343x:
  mov rax, 0
  jmp .L348
  .L347:
  call rt_trap_impossible
  .L348:
  .L344:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Coverage_x46_renderPatIn
vuna_Vuna_x46_Compiler_x46_Elab_x46_Coverage_x46_renderPatIn:
  push rbx
  push r12
  push rbp
  mov rbp, rsp
  sub rsp, 304
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-304], 0
  mov qword ptr [rbp-296], 0
  mov qword ptr [rbp-280], 0
  mov qword ptr [rbp-264], 0
  mov qword ptr [rbp-256], 0
  mov qword ptr [rbp-232], 0
  mov qword ptr [rbp-216], 0
  mov qword ptr [rbp-200], 0
  mov qword ptr [rbp-192], 0
  mov qword ptr [rbp-184], 0
  mov qword ptr [rbp-72], 0
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-16], 0
  mov rbx, rdi
  mov r12, rsi
  mov qword ptr [rbp-32], rdx
  .L349:
  test rbx, rbx
  jg .L350
  .L349x:
  lea rax, [rip + .Llit_4]
  jmp .L351
  .L350:
  mov rdi, [rbp-32]
  mov qword ptr [rbp-32], 0
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Coverage_x46_patHead
  mov qword ptr [rbp-40], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-48], rax
  cmp qword ptr [rbp-48], 3
  jne .L352
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov qword ptr [rbp-56], rax
  mov rdx, [rbp-40]
  mov rax, [rdx+16]
  mov qword ptr [rbp-64], rax
  mov rdx, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+24]
  mov rdi, [rbp-64]
  call vuna_Base_x46_Data_x46_List_x46_length
  mov qword ptr [rbp-80], rax
  mov rdi, rax
  mov qword ptr [rbp-80], 0
  call rt_nat_to_int
  mov qword ptr [rbp-88], rax
  mov rax, 0
  mov qword ptr [rbp-96], rax
  mov rdi, [rbp-88]
  mov rsi, rax
  call rt_eq_int
  test rax, rax
  je .L354
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  jmp .L355
  .L354:
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-104], rax
  lea rax, [rip + .Llit_7]
  mov rsi, rax
  mov rdi, [rbp-104]
  mov qword ptr [rbp-104], 0
  call rt_str_concat
  mov qword ptr [rbp-104], rax
  lea rax, [rip + .Llit_7]
  mov qword ptr [rbp-112], rax
  lea rax, [rip + vuna_static_vuna_gv_Vuna_x46_Compiler_x46_Elab_x46_Coverage_x46_renderPatIn_3]
  mov qword ptr [rbp-120], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-128], rax
  mov rax, 1
  mov qword ptr [rbp-136], rax
  mov rax, [rbp-120]
  mov rax, [rax+8]
  cmp rax, 2
  jne .L356
  mov rsi, [rbp-128]
  mov rdx, [rbp-136]
  mov rdi, [rbp-120]
  mov qword ptr [rbp-120], 0
  mov r11, [rdi]
  call r11
  jmp .L357
  .L356:
  mov rax, [rbp-136]
  push rax
  mov rax, [rbp-128]
  push rax
  mov rdx, rsp
  mov rsi, 2
  mov rdi, [rbp-120]
  call rt_apply
  add rsp, 16
  .L357:
  mov qword ptr [rbp-144], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-152], rax
  mov rdi, [rbp-144]
  mov qword ptr [rbp-144], 0
  mov rsi, rax
  mov qword ptr [rbp-152], 0
  call vuna_Base_x46_Data_x46_List_x46_map
  mov qword ptr [rbp-160], rax
  mov rdi, [rbp-112]
  mov qword ptr [rbp-112], 0
  mov rsi, rax
  mov qword ptr [rbp-160], 0
  call vuna_Base_x46_Data_x46_String_x46_join
  mov rsi, rax
  mov rdi, [rbp-104]
  mov qword ptr [rbp-104], 0
  call rt_str_concat
  mov qword ptr [rbp-104], rax
  mov qword ptr [rbp-168], rax
  test r12, r12
  je .L358
  lea rax, [rip + .Llit_5]
  mov qword ptr [rbp-176], rax
  mov rax, [rbp-168]
  mov qword ptr [rbp-168], 0
  mov rsi, rax
  mov rdi, [rbp-176]
  mov qword ptr [rbp-176], 0
  call rt_str_concat
  mov qword ptr [rbp-176], rax
  lea rax, [rip + .Llit_6]
  mov rsi, rax
  mov rdi, [rbp-176]
  mov qword ptr [rbp-176], 0
  call rt_str_concat
  mov qword ptr [rbp-176], rax
  jmp .L359
  .L358:
  mov rax, [rbp-168]
  .L359:
  .L355:
  jmp .L353
  .L352:
  cmp qword ptr [rbp-48], 0
  jne .L360
  .L352x:
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov rdx, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+16]
  lea rax, [rip + .Llit_4]
  jmp .L361
  .L360:
  cmp qword ptr [rbp-48], 2
  jne .L362
  .L360x:
  mov rdx, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+8]
  lea rax, [rip + .Llit_4]
  jmp .L363
  .L362:
  cmp qword ptr [rbp-48], 4
  jne .L364
  .L362x:
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov qword ptr [rbp-208], rax
  mov rdx, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+16]
  mov rdi, [rbp-208]
  mov rsp, rbp
  pop rbp
  pop r12
  pop rbx
  jmp rt_str_from_int
  .L364:
  cmp qword ptr [rbp-48], 5
  jne .L366
  .L364x:
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov qword ptr [rbp-224], rax
  mov rdx, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+16]
  lea rax, [rip + .Llit_8]
  mov qword ptr [rbp-240], rax
  mov rax, [rbp-224]
  mov qword ptr [rbp-224], 0
  mov rsi, rax
  mov rdi, [rbp-240]
  mov qword ptr [rbp-240], 0
  call rt_str_concat
  mov qword ptr [rbp-240], rax
  lea rax, [rip + .Llit_8]
  mov rsi, rax
  mov rdi, [rbp-240]
  mov qword ptr [rbp-240], 0
  call rt_str_concat
  mov qword ptr [rbp-240], rax
  jmp .L367
  .L366:
  cmp qword ptr [rbp-48], 6
  jne .L368
  .L366x:
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov qword ptr [rbp-248], rax
  mov rdx, [rbp-40]
  mov rax, [rdx+16]
  mov rdx, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+24]
  lea rax, [rip + .Llit_9]
  mov qword ptr [rbp-272], rax
  mov rax, [rbp-248]
  mov qword ptr [rbp-248], 0
  mov rsi, rax
  mov rdi, [rbp-272]
  mov qword ptr [rbp-272], 0
  call rt_str_concat
  mov qword ptr [rbp-272], rax
  lea rax, [rip + .Llit_10]
  mov rsi, rax
  mov rdi, [rbp-272]
  mov qword ptr [rbp-272], 0
  call rt_str_concat
  mov qword ptr [rbp-272], rax
  jmp .L369
  .L368:
  cmp qword ptr [rbp-48], 1
  jne .L370
  .L368x:
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov rdx, [rbp-40]
  mov rax, [rdx+16]
  mov qword ptr [rbp-288], rax
  mov rdx, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+24]
  sub rbx, 1
  mov rax, [rbp-288]
  mov qword ptr [rbp-32], rax
  jmp .L349
  .L370:
  call rt_trap_impossible
  .L371:
  .L369:
  .L367:
  .L365:
  .L363:
  .L361:
  .L353:
  .L351:
  mov rsp, rbp
  pop rbp
  pop r12
  pop rbx
  ret
.globl vuna_gv_Vuna_x46_Compiler_x46_Elab_x46_Coverage_x46_renderPatIn
vuna_gv_Vuna_x46_Compiler_x46_Elab_x46_Coverage_x46_renderPatIn:
  mov rdi, rsi
  mov rsi, rdx
  mov rdx, rcx
  jmp vuna_Vuna_x46_Compiler_x46_Elab_x46_Coverage_x46_renderPatIn
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Coverage_x46_renderWitness
vuna_Vuna_x46_Compiler_x46_Elab_x46_Coverage_x46_renderWitness:
  push rbp
  mov rbp, rsp
  sub rsp, 80
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L372:
  lea rax, [rip + .Llit_7]
  mov qword ptr [rbp-24], rax
  lea rax, [rip + vuna_static_vuna_gv_Vuna_x46_Compiler_x46_Elab_x46_Coverage_x46_renderPatIn_3]
  mov qword ptr [rbp-32], rax
  mov rax, 64
  mov qword ptr [rbp-40], rax
  mov rax, 1
  mov qword ptr [rbp-48], rax
  mov rax, [rbp-32]
  mov rax, [rax+8]
  cmp rax, 2
  jne .L373
  mov rsi, [rbp-40]
  mov rdx, [rbp-48]
  mov rdi, [rbp-32]
  mov r11, [rdi]
  call r11
  jmp .L374
  .L373:
  mov rax, [rbp-48]
  push rax
  mov rax, [rbp-40]
  push rax
  mov rdx, rsp
  mov rsi, 2
  mov rdi, [rbp-32]
  call rt_apply
  add rsp, 16
  .L374:
  mov qword ptr [rbp-56], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-64], rax
  mov rdi, [rbp-56]
  mov rsi, rax
  call vuna_Base_x46_Data_x46_List_x46_map
  mov qword ptr [rbp-72], rax
  mov rdi, [rbp-24]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Base_x46_Data_x46_String_x46_join
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Coverage_x46_improveDiag
vuna_Vuna_x46_Compiler_x46_Elab_x46_Coverage_x46_improveDiag:
  push rbp
  mov rbp, rsp
  sub rsp, 176
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  mov qword ptr [rbp-40], rcx
  .L375:
  mov rax, [rbp-40]
  mov qword ptr [rbp-48], rax
  mov rdx, rax
  mov rax, [rdx+32]
  mov qword ptr [rbp-56], rax
  lea rax, [rip + .Llit_11]
  mov qword ptr [rbp-64], rax
  mov rdi, [rbp-56]
  mov rsi, rax
  call rt_str_neq
  test rax, rax
  je .L376
  mov rax, [rbp-40]
  jmp .L377
  .L376:
  mov rdi, [rbp-16]
  mov rsi, [rbp-24]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Coverage_x46_matrixWitness
  mov qword ptr [rbp-72], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-80], rax
  cmp qword ptr [rbp-80], 1
  jne .L378
  mov rdx, [rbp-72]
  mov rax, [rdx+8]
  mov qword ptr [rbp-88], rax
  mov rdi, rax
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Coverage_x46_witnessNamesCtor
  test rax, rax
  je .L380
  mov rdi, [rbp-88]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Coverage_x46_renderWitness
  mov qword ptr [rbp-96], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-104], rax
  mov rax, [rbp-96]
  mov qword ptr [rbp-112], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-120], rax
  mov rdx, rax
  mov qword ptr [rdx], 62
  mov rax, [rbp-112]
  mov rdx, [rbp-120]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-128], rdx
  mov rax, [rbp-96]
  mov qword ptr [rbp-136], rax
  call rt_alloc16
  mov qword ptr [rbp-144], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov qword ptr [rbp-152], rdx
  call rt_alloc32
  mov qword ptr [rbp-160], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-136]
  mov rdx, [rbp-160]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-152]
  mov rdx, [rbp-160]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-168], rax
  mov rdi, [rbp-128]
  mov rsi, rax
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Diagnostics_x46_Tc_x46_tcMsg
  mov qword ptr [rbp-176], rax
  mov rdi, [rbp-104]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Diag_x46_withFallbackSpan
  .L380:
  mov rax, [rbp-40]
  .L381:
  jmp .L379
  .L378:
  mov rax, [rbp-40]
  .L379:
  .L377:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Coverage_x46_improveExhaustive
vuna_Vuna_x46_Compiler_x46_Elab_x46_Coverage_x46_improveExhaustive:
  push rbp
  mov rbp, rsp
  sub rsp, 160
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  mov qword ptr [rbp-40], rcx
  .L382:
  mov rax, [rbp-40]
  mov qword ptr [rbp-48], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-56], rax
  cmp qword ptr [rbp-56], 1
  jne .L383
  mov rdx, [rbp-48]
  mov rax, [rdx+8]
  mov qword ptr [rbp-64], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-80], rax
  mov rax, 0
  mov qword ptr [rbp-88], rax
  mov rax, [rbp-80]
  mov rax, [rax+8]
  cmp rax, 1
  jne .L385
  mov rsi, [rbp-88]
  mov rdi, [rbp-80]
  mov r11, [rdi]
  call r11
  jmp .L386
  .L385:
  sub rsp, 8
  mov rax, [rbp-88]
  push rax
  mov rdx, rsp
  mov rsi, 1
  mov rdi, [rbp-80]
  call rt_apply
  add rsp, 16
  .L386:
  mov qword ptr [rbp-96], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-104], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-112], rax
  mov rdi, [rbp-72]
  mov rsi, [rbp-96]
  mov rdx, [rbp-104]
  mov rcx, rax
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Coverage_x46_improveDiag
  mov qword ptr [rbp-120], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-128], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-120]
  mov rdx, [rbp-128]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L384
  .L383:
  cmp qword ptr [rbp-56], 0
  jne .L387
  .L383x:
  mov rdx, [rbp-48]
  mov rax, [rdx+8]
  mov qword ptr [rbp-144], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-152], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-144]
  mov rdx, [rbp-152]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L388
  .L387:
  call rt_trap_impossible
  .L388:
  .L384:
  mov rsp, rbp
  pop rbp
  ret
.section .note.GNU-stack,"",@progbits
