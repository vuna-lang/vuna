.intel_syntax noprefix
.section .rodata
.Llit_0:
  .quad 2
  .ascii " ?"
.Llit_1:
  .quad 7
  .ascii "erasure"
.Llit_2:
  .quad 25
  .ascii "unbound runtime variable "
.Llit_3:
  .quad 8
  .ascii " (index "
.Llit_4:
  .quad 10
  .ascii ", binders "
.Llit_5:
  .quad 1
  .ascii ")"
.Llit_6:
  .quad 29
  .ascii "out-of-scope de Bruijn index "
.Llit_7:
  .quad 8
  .ascii " (depth "
.Llit_8:
  .quad 25
  .ascii "negative de Bruijn index "
.Llit_9:
  .quad 65
  .ascii "axiom reached the runtime erasure check (partition must erase it)"
.section .text
.globl vuna_Vuna_x46_Compiler_x46_Lowering_x46_Checks_x46_flattenAppSpineGo
vuna_Vuna_x46_Compiler_x46_Lowering_x46_Checks_x46_flattenAppSpineGo:
  push rbp
  mov rbp, rsp
  sub rsp, 144
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-72], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L0:
  mov rax, [rbp-16]
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 6
  jne .L1
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-48], rax
  mov rdx, [rbp-32]
  mov rax, [rdx+16]
  mov qword ptr [rbp-56], rax
  mov rdx, [rbp-32]
  mov rax, [rdx+24]
  mov qword ptr [rbp-64], rax
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+32]
  mov rax, [rbp-48]
  mov qword ptr [rbp-16], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-80], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-88], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-96], rax
  mov rax, [rbp-80]
  mov rdx, [rbp-96]
  mov qword ptr [rdx], rax
  mov rax, [rbp-88]
  mov rdx, [rbp-96]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-104], rdx
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-112], rax
  call rt_alloc32
  mov qword ptr [rbp-120], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-104]
  mov rdx, [rbp-120]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-112]
  mov rdx, [rbp-120]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-24], rdx
  jmp .L0
  .L1:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-128], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-136], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-144], rax
  mov rax, [rbp-128]
  mov qword ptr [rbp-128], 0
  mov rdx, [rbp-144]
  mov qword ptr [rdx], rax
  mov rax, [rbp-136]
  mov qword ptr [rbp-136], 0
  mov rdx, [rbp-144]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  .L2:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Lowering_x46_Checks_x46_flattenAppSpine
vuna_Vuna_x46_Compiler_x46_Lowering_x46_Checks_x46_flattenAppSpine:
  push rbp
  mov rbp, rsp
  sub rsp, 48
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .p2align 4
  .L3:
  mov rax, [rbp-16]
  mov qword ptr [rbp-24], rax
  call rt_alloc16
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  mov qword ptr [rbp-40], rax
  mov rdi, [rbp-24]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Lowering_x46_Checks_x46_flattenAppSpineGo
.globl vuna_Vuna_x46_Compiler_x46_Lowering_x46_Checks_x46_flattenConApp
vuna_Vuna_x46_Compiler_x46_Lowering_x46_Checks_x46_flattenConApp:
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 640
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L4:
  mov rdi, [rbp-16]
  call vuna_Vuna_x46_Compiler_x46_Lowering_x46_Checks_x46_flattenAppSpine
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-32], rax
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov qword ptr [rbp-40], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-48], rax
  mov rdx, rax
  mov rax, [rdx]
  mov rbx, rax
  cmp rbx, 7
  jne .L5
  mov rdx, [rbp-48]
  mov rax, [rdx+8]
  mov qword ptr [rbp-64], rax
  mov rdx, [rbp-48]
  mov rax, [rdx+16]
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-80], rax
  mov rdi, [rbp-72]
  mov rsi, [rbp-40]
  call vuna_Base_x46_Data_x46_List_x46_append
  mov qword ptr [rbp-88], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-96], rax
  mov rax, [rbp-80]
  mov rdx, [rbp-96]
  mov qword ptr [rdx], rax
  mov rax, [rbp-88]
  mov rdx, [rbp-96]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-104], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-112], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-104]
  mov rdx, [rbp-112]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L6
  .L5:
  cmp rbx, 8
  jne .L7
  .L5x:
  mov rdx, [rbp-48]
  mov rax, [rdx+8]
  mov qword ptr [rbp-120], rax
  mov rdx, [rbp-48]
  mov rax, [rdx+16]
  mov qword ptr [rbp-128], rax
  mov rax, [rbp-120]
  mov qword ptr [rbp-136], rax
  mov rdi, [rbp-128]
  mov rsi, [rbp-40]
  call vuna_Base_x46_Data_x46_List_x46_append
  mov qword ptr [rbp-144], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-152], rax
  mov rax, [rbp-136]
  mov rdx, [rbp-152]
  mov qword ptr [rdx], rax
  mov rax, [rbp-144]
  mov rdx, [rbp-152]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-160], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-168], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-160]
  mov rdx, [rbp-168]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L8
  .L7:
  test rbx, rbx
  jne .L9
  .L7x:
  mov rdx, [rbp-48]
  mov rax, [rdx+8]
  mov rdx, [rbp-48]
  mov rax, [rdx+16]
  mov rdx, [rbp-48]
  mov rax, [rdx+24]
  call rt_alloc16
  mov qword ptr [rbp-200], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  jmp .L10
  .L9:
  cmp rbx, 1
  jne .L11
  .L9x:
  mov rdx, [rbp-48]
  mov rax, [rdx+8]
  call rt_alloc16
  mov qword ptr [rbp-216], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  jmp .L12
  .L11:
  cmp rbx, 2
  jne .L13
  .L11x:
  mov rdx, [rbp-48]
  mov rax, [rdx+8]
  call rt_alloc16
  mov qword ptr [rbp-232], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  jmp .L14
  .L13:
  cmp rbx, 3
  jne .L15
  .L13x:
  mov rdx, [rbp-48]
  mov rax, [rdx+8]
  call rt_alloc16
  mov qword ptr [rbp-248], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  jmp .L16
  .L15:
  cmp rbx, 4
  jne .L17
  .L15x:
  mov rdx, [rbp-48]
  mov rax, [rdx+8]
  mov rdx, [rbp-48]
  mov rax, [rdx+16]
  mov rdx, [rbp-48]
  mov rax, [rdx+24]
  mov rdx, [rbp-48]
  mov rax, [rdx+32]
  mov rdx, [rbp-48]
  mov rax, [rdx+40]
  call rt_alloc16
  mov qword ptr [rbp-296], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  jmp .L18
  .L17:
  cmp rbx, 5
  jne .L19
  .L17x:
  mov rdx, [rbp-48]
  mov rax, [rdx+8]
  mov rdx, [rbp-48]
  mov rax, [rdx+16]
  mov rdx, [rbp-48]
  mov rax, [rdx+24]
  mov rdx, [rbp-48]
  mov rax, [rdx+32]
  mov rdx, [rbp-48]
  mov rax, [rdx+40]
  call rt_alloc16
  mov qword ptr [rbp-344], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  jmp .L20
  .L19:
  cmp rbx, 6
  jne .L21
  .L19x:
  mov rdx, [rbp-48]
  mov rax, [rdx+8]
  mov rdx, [rbp-48]
  mov rax, [rdx+16]
  mov rdx, [rbp-48]
  mov rax, [rdx+24]
  mov rdx, [rbp-48]
  mov rax, [rdx+32]
  call rt_alloc16
  mov qword ptr [rbp-384], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  jmp .L22
  .L21:
  cmp rbx, 9
  jne .L23
  .L21x:
  mov rdx, [rbp-48]
  mov rax, [rdx+8]
  mov rdx, [rbp-48]
  mov rax, [rdx+16]
  call rt_alloc16
  mov qword ptr [rbp-408], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  jmp .L24
  .L23:
  cmp rbx, 10
  jne .L25
  .L23x:
  mov rdx, [rbp-48]
  mov rax, [rdx+8]
  mov rdx, [rbp-48]
  mov rax, [rdx+16]
  mov rdx, [rbp-48]
  mov rax, [rdx+24]
  mov rdx, [rbp-48]
  mov rax, [rdx+32]
  mov rdx, [rbp-48]
  mov rax, [rdx+40]
  call rt_alloc16
  mov qword ptr [rbp-456], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  jmp .L26
  .L25:
  cmp rbx, 11
  jne .L27
  .L25x:
  mov rdx, [rbp-48]
  mov rax, [rdx+8]
  mov rdx, [rbp-48]
  mov rax, [rdx+16]
  mov rdx, [rbp-48]
  mov rax, [rdx+24]
  mov rdx, [rbp-48]
  mov rax, [rdx+32]
  mov rdx, [rbp-48]
  mov rax, [rdx+40]
  call rt_alloc16
  mov qword ptr [rbp-504], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  jmp .L28
  .L27:
  cmp rbx, 12
  jne .L29
  .L27x:
  mov rdx, [rbp-48]
  mov rax, [rdx+8]
  call rt_alloc16
  mov qword ptr [rbp-520], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  jmp .L30
  .L29:
  cmp rbx, 18
  jne .L31
  .L29x:
  mov rdx, [rbp-48]
  mov rax, [rdx+8]
  call rt_alloc16
  mov qword ptr [rbp-536], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  jmp .L32
  .L31:
  cmp rbx, 13
  jne .L33
  .L31x:
  mov rdx, [rbp-48]
  mov rax, [rdx+8]
  call rt_alloc16
  mov qword ptr [rbp-552], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  jmp .L34
  .L33:
  cmp rbx, 14
  jne .L35
  .L33x:
  mov rdx, [rbp-48]
  mov rax, [rdx+8]
  call rt_alloc16
  mov qword ptr [rbp-568], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  jmp .L36
  .L35:
  cmp rbx, 15
  jne .L37
  .L35x:
  mov rdx, [rbp-48]
  mov rax, [rdx+8]
  mov rdx, [rbp-48]
  mov rax, [rdx+16]
  mov rdx, [rbp-48]
  mov rax, [rdx+24]
  call rt_alloc16
  mov qword ptr [rbp-600], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  jmp .L38
  .L37:
  cmp rbx, 16
  jne .L39
  .L37x:
  mov rdx, [rbp-48]
  mov rax, [rdx+8]
  call rt_alloc16
  mov qword ptr [rbp-616], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  jmp .L40
  .L39:
  cmp rbx, 17
  jne .L41
  .L39x:
  mov rdx, [rbp-48]
  mov rax, [rdx+8]
  mov rdx, [rbp-48]
  mov rax, [rdx+16]
  call rt_alloc16
  mov qword ptr [rbp-640], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  jmp .L42
  .L41:
  call rt_trap_impossible
  .L42:
  .L40:
  .L38:
  .L36:
  .L34:
  .L32:
  .L30:
  .L28:
  .L26:
  .L24:
  .L22:
  .L20:
  .L18:
  .L16:
  .L14:
  .L12:
  .L10:
  .L8:
  .L6:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Vuna_x46_Compiler_x46_Lowering_x46_Checks_x46_defTable
vuna_Vuna_x46_Compiler_x46_Lowering_x46_Checks_x46_defTable:
  push rbp
  mov rbp, rsp
  sub rsp, 128
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L43:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-32], rax
  cmp qword ptr [rbp-32], 1
  jne .L44
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov qword ptr [rbp-40], rax
  mov rdx, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-48], rax
  mov rdi, [rbp-40]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_dtDefBody
  mov qword ptr [rbp-56], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-64], rax
  cmp qword ptr [rbp-64], 1
  jne .L46
  mov rdx, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-72], rax
  mov rdi, [rbp-40]
  mov qword ptr [rbp-40], 0
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_dtDefName
  mov qword ptr [rbp-80], rax
  mov rax, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov qword ptr [rbp-88], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-96], rax
  mov rax, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov rdx, [rbp-96]
  mov qword ptr [rdx], rax
  mov rax, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov rdx, [rbp-96]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-96], 0
  mov qword ptr [rbp-104], rax
  mov rdi, [rbp-48]
  mov qword ptr [rbp-48], 0
  call vuna_Vuna_x46_Compiler_x46_Lowering_x46_Checks_x46_defTable
  mov qword ptr [rbp-112], rax
  call rt_alloc32
  mov qword ptr [rbp-120], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-104]
  mov qword ptr [rbp-104], 0
  mov rdx, [rbp-120]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-112]
  mov qword ptr [rbp-112], 0
  mov rdx, [rbp-120]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-120], 0
  jmp .L47
  .L46:
  cmp qword ptr [rbp-64], 0
  jne .L48
  .L46x:
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-16], rax
  jmp .L43
  .L48:
  call rt_trap_impossible
  .L49:
  .L47:
  jmp .L45
  .L44:
  cmp qword ptr [rbp-32], 0
  jne .L50
  .L44x:
  call rt_alloc16
  mov qword ptr [rbp-128], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  mov qword ptr [rbp-128], 0
  jmp .L51
  .L50:
  call rt_trap_impossible
  .L51:
  .L45:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Lowering_x46_Checks_x46_findDtDef
vuna_Vuna_x46_Compiler_x46_Lowering_x46_Checks_x46_findDtDef:
  push rbp
  mov rbp, rsp
  sub rsp, 96
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L52:
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 1
  jne .L53
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-48], rax
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-56], rax
  mov rdi, [rbp-48]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_dtDefName
  mov qword ptr [rbp-64], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-72], rax
  mov rdi, [rbp-64]
  mov rsi, rax
  call rt_str_eq
  test rax, rax
  je .L55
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
  mov rdx, [rbp-88]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-88], 0
  jmp .L56
  .L55:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-24], rax
  jmp .L52
  .L56:
  jmp .L54
  .L53:
  cmp qword ptr [rbp-40], 0
  jne .L57
  .L53x:
  call rt_alloc16
  mov qword ptr [rbp-96], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  mov qword ptr [rbp-96], 0
  jmp .L58
  .L57:
  call rt_trap_impossible
  .L58:
  .L54:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Lowering_x46_Checks_x46_isAxiomDef
vuna_Vuna_x46_Compiler_x46_Lowering_x46_Checks_x46_isAxiomDef:
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .p2align 4
  .L59:
  mov rdi, [rbp-16]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_dtDefHasBody
  mov qword ptr [rbp-24], rax
  mov rdi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Base_x46_Data_x46_Bool_x46_not
.globl vuna_Vuna_x46_Compiler_x46_Lowering_x46_Checks_x46_axiomNamesOf
vuna_Vuna_x46_Compiler_x46_Lowering_x46_Checks_x46_axiomNamesOf:
  push rbp
  mov rbp, rsp
  sub rsp, 80
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L60:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-32], rax
  cmp qword ptr [rbp-32], 1
  jne .L61
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov qword ptr [rbp-40], rax
  mov rdx, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-48], rax
  mov rdi, [rbp-40]
  call vuna_Vuna_x46_Compiler_x46_Lowering_x46_Checks_x46_isAxiomDef
  test rax, rax
  je .L63
  mov rdi, [rbp-40]
  mov qword ptr [rbp-40], 0
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_dtDefName
  mov qword ptr [rbp-56], rax
  mov rdi, [rbp-48]
  mov qword ptr [rbp-48], 0
  call vuna_Vuna_x46_Compiler_x46_Lowering_x46_Checks_x46_axiomNamesOf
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
  mov qword ptr [rbp-72], 0
  jmp .L64
  .L63:
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-16], rax
  jmp .L60
  .L64:
  jmp .L62
  .L61:
  cmp qword ptr [rbp-32], 0
  jne .L65
  .L61x:
  call rt_alloc16
  mov qword ptr [rbp-80], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  mov qword ptr [rbp-80], 0
  jmp .L66
  .L65:
  call rt_trap_impossible
  .L66:
  .L62:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Lowering_x46_Checks_x46_isTypeLevelDef
vuna_Vuna_x46_Compiler_x46_Lowering_x46_Checks_x46_isTypeLevelDef:
  push rbp
  mov rbp, rsp
  sub rsp, 96
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L67:
  mov rax, [rbp-16]
  mov qword ptr [rbp-32], rax
  mov rax, [rip + rt_caf_Vuna_x46_Compiler_x46_Core_x46_Term_x46_solsEmpty]
  mov qword ptr [rbp-40], rax
  mov rax, [rip + rt_caf_Vuna_x46_Compiler_x46_Core_x46_Term_x46_defaultFuel]
  mov qword ptr [rbp-48], rax
  call rt_alloc16
  mov qword ptr [rbp-56], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov qword ptr [rbp-64], rdx
  mov rdi, [rbp-24]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_dtDefType
  mov qword ptr [rbp-72], rax
  mov rdi, [rbp-64]
  mov rsi, rax
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Eval_x46_eval
  mov qword ptr [rbp-80], rax
  mov rdi, [rbp-32]
  mov rsi, [rbp-40]
  mov rdx, [rbp-48]
  mov rcx, rax
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Eval_x46_force
  mov qword ptr [rbp-88], rax
  mov rdi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Elab_x46_Meta_x46_isTypeLayerSignature
.globl vuna_Vuna_x46_Compiler_x46_Lowering_x46_Checks_x46_partitionDefsGo
vuna_Vuna_x46_Compiler_x46_Lowering_x46_Checks_x46_partitionDefsGo:
  push rbp
  mov rbp, rsp
  sub rsp, 176
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-176], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  mov qword ptr [rbp-40], rcx
  .L68:
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-48], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-56], rax
  cmp qword ptr [rbp-56], 1
  jne .L69
  mov rdx, [rbp-48]
  mov rax, [rdx+8]
  mov qword ptr [rbp-64], rax
  mov rdx, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-72], rax
  mov rdi, [rbp-64]
  call vuna_Vuna_x46_Compiler_x46_Lowering_x46_Checks_x46_isAxiomDef
  test rax, rax
  je .L71
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], rax
  mov rax, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov qword ptr [rbp-24], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], rax
  mov rdi, [rbp-64]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_dtDefName
  mov qword ptr [rbp-80], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-88], rax
  call rt_alloc32
  mov qword ptr [rbp-96], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-80]
  mov rdx, [rbp-96]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-88]
  mov rdx, [rbp-96]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-40], rdx
  jmp .L68
  .L71:
  mov rdi, [rbp-16]
  mov rsi, [rbp-64]
  call vuna_Vuna_x46_Compiler_x46_Lowering_x46_Checks_x46_isTypeLevelDef
  test rax, rax
  je .L73
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], rax
  mov rax, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov qword ptr [rbp-24], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], rax
  mov rdi, [rbp-64]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_dtDefName
  mov qword ptr [rbp-104], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-112], rax
  call rt_alloc32
  mov qword ptr [rbp-120], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-104]
  mov rdx, [rbp-120]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-112]
  mov rdx, [rbp-120]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-40], rdx
  jmp .L68
  .L73:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], rax
  mov rax, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov qword ptr [rbp-24], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-128], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-136], rax
  call rt_alloc32
  mov qword ptr [rbp-144], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-128]
  mov rdx, [rbp-144]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-136]
  mov rdx, [rbp-144]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-32], rdx
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], rax
  jmp .L68
  .L69:
  cmp qword ptr [rbp-56], 0
  jne .L75
  .L69x:
  mov rdi, [rbp-32]
  mov qword ptr [rbp-32], 0
  call vuna_Base_x46_Data_x46_List_x46_reverse
  mov qword ptr [rbp-152], rax
  mov rdi, [rbp-40]
  mov qword ptr [rbp-40], 0
  call vuna_Base_x46_Data_x46_List_x46_reverse
  mov qword ptr [rbp-160], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-168], rax
  mov rax, [rbp-152]
  mov qword ptr [rbp-152], 0
  mov rdx, [rbp-168]
  mov qword ptr [rdx], rax
  mov rax, [rbp-160]
  mov qword ptr [rbp-160], 0
  mov rdx, [rbp-168]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-168], 0
  jmp .L76
  .L75:
  call rt_trap_impossible
  .L76:
  .L70:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Lowering_x46_Checks_x46_partitionDefs
vuna_Vuna_x46_Compiler_x46_Lowering_x46_Checks_x46_partitionDefs:
  push rbp
  mov rbp, rsp
  sub rsp, 80
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L77:
  mov rdi, [rip + rt_caf_Hashable_6a959e8f52297980_String]
  mov rsi, [rip + rt_caf_Eq_3a1097edcb32d251_String]
  mov rdx, [rbp-16]
  call vuna_Base_x46_Container_x46_HashMap_x46_fromList
  mov qword ptr [rbp-32], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-40], rax
  call rt_alloc16
  mov qword ptr [rbp-48], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov qword ptr [rbp-56], rdx
  call rt_alloc16
  mov qword ptr [rbp-64], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  mov qword ptr [rbp-72], rax
  mov rdi, [rbp-32]
  mov rsi, [rbp-40]
  mov rdx, [rbp-56]
  mov rcx, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Lowering_x46_Checks_x46_partitionDefsGo
.globl vuna_Vuna_x46_Compiler_x46_Lowering_x46_Checks_x46_defLocDiag
vuna_Vuna_x46_Compiler_x46_Lowering_x46_Checks_x46_defLocDiag:
  push rbp
  mov rbp, rsp
  sub rsp, 48
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .p2align 4
  .L78:
  mov rdi, [rbp-16]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_dtDefSpan
  mov qword ptr [rbp-32], rax
  mov rdi, [rbp-16]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_dtDefName
  mov qword ptr [rbp-40], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-48], rax
  mov rdi, [rbp-32]
  mov rsi, [rbp-40]
  mov rdx, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Diagnostic_x46_withContext
.globl vuna_Vuna_x46_Compiler_x46_Lowering_x46_Checks_x46_showMetaHint
vuna_Vuna_x46_Compiler_x46_Lowering_x46_Checks_x46_showMetaHint:
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .p2align 4
  .L79:
  lea rax, [rip + .Llit_0]
  mov qword ptr [rbp-24], rax
  mov rdi, [rbp-16]
  call rt_str_from_int
  mov qword ptr [rbp-32], rax
  mov rdi, [rbp-24]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp rt_str_concat
.globl vuna_Vuna_x46_Compiler_x46_Lowering_x46_Checks_x46_binderAt
vuna_Vuna_x46_Compiler_x46_Lowering_x46_Checks_x46_binderAt:
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 80
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], 0
  mov rbx, rdi
  mov qword ptr [rbp-24], rsi
  .L80:
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 1
  jne .L81
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-48], rax
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-56], rax
  test rbx, rbx
  jg .L83
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-64], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-72], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov rdx, [rbp-72]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-72], 0
  jmp .L84
  .L83:
  sub rbx, 1
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-24], rax
  jmp .L80
  .L84:
  jmp .L82
  .L81:
  cmp qword ptr [rbp-40], 0
  jne .L85
  .L81x:
  call rt_alloc16
  mov qword ptr [rbp-80], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  mov qword ptr [rbp-80], 0
  jmp .L86
  .L85:
  call rt_trap_impossible
  .L86:
  .L82:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Vuna_x46_Compiler_x46_Lowering_x46_Checks_x46_checkErasureNode_lam116
vuna_Vuna_x46_Compiler_x46_Lowering_x46_Checks_x46_checkErasureNode_lam116:
  push rbp
  mov rbp, rsp
  sub rsp, 80
  mov qword ptr [rbp-8], 0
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
  mov rax, [rbp-16]
  sub rax, 1
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-56], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-64], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-80], rax
  mov rdi, [rbp-56]
  mov rsi, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov rdx, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov rcx, rax
  mov qword ptr [rbp-80], 0
  call vuna_Vuna_x46_Compiler_x46_Lowering_x46_Checks_x46_checkErasureFuel
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Lowering_x46_Checks_x46_checkErasureNode_lam129
vuna_Vuna_x46_Compiler_x46_Lowering_x46_Checks_x46_checkErasureNode_lam129:
  push rbp
  mov rbp, rsp
  sub rsp, 160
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
  mov rax, [rdi+48]
  mov qword ptr [rbp-48], rax
  mov rax, [rdi+56]
  mov qword ptr [rbp-56], rax
  mov rax, rsi
  mov rax, [rbp-16]
  sub rax, 1
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-80], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-88], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-96], rax
  mov rdi, [rbp-48]
  mov qword ptr [rbp-48], 0
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_bindersOfPairs
  mov qword ptr [rbp-104], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-112], rax
  call rt_alloc32
  mov qword ptr [rbp-120], rax
  mov rax, [rbp-96]
  mov qword ptr [rbp-96], 0
  mov rdx, [rbp-120]
  mov qword ptr [rdx], rax
  mov rax, [rbp-104]
  mov qword ptr [rbp-104], 0
  mov rdx, [rbp-120]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-112]
  mov qword ptr [rbp-112], 0
  mov rdx, [rbp-120]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-120], 0
  mov qword ptr [rbp-128], rax
  call rt_alloc16
  mov qword ptr [rbp-136], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  mov qword ptr [rbp-136], 0
  mov qword ptr [rbp-144], rax
  call rt_alloc32
  mov qword ptr [rbp-152], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-128]
  mov qword ptr [rbp-128], 0
  mov rdx, [rbp-152]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-144]
  mov qword ptr [rbp-144], 0
  mov rdx, [rbp-152]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-152], 0
  mov qword ptr [rbp-160], rax
  mov rdi, [rbp-72]
  mov rsi, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov rdx, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov rcx, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Lowering_x46_Checks_x46_checkAltErasureFuel
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Lowering_x46_Checks_x46_checkErasureNode_lam132
vuna_Vuna_x46_Compiler_x46_Lowering_x46_Checks_x46_checkErasureNode_lam132:
  push rbp
  mov rbp, rsp
  sub rsp, 80
  mov qword ptr [rbp-8], 0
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
  mov rax, [rbp-16]
  sub rax, 1
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-56], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-64], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-80], rax
  mov rdi, [rbp-56]
  mov rsi, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov rdx, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov rcx, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Lowering_x46_Checks_x46_checkAltErasureFuel
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Lowering_x46_Checks_x46_checkErasureNode_lam146
vuna_Vuna_x46_Compiler_x46_Lowering_x46_Checks_x46_checkErasureNode_lam146:
  push rbp
  mov rbp, rsp
  sub rsp, 80
  mov qword ptr [rbp-8], 0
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
  mov rax, [rbp-16]
  sub rax, 1
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-56], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-64], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-80], rax
  mov rdi, [rbp-56]
  mov rsi, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov rdx, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov rcx, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Lowering_x46_Checks_x46_checkErasureFuel
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Lowering_x46_Checks_x46_checkErasureNode_lam145
vuna_Vuna_x46_Compiler_x46_Lowering_x46_Checks_x46_checkErasureNode_lam145:
  push rbp
  mov rbp, rsp
  sub rsp, 112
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
  mov rax, [rbp-16]
  sub rax, 1
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-64], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-80], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-88], rax
  mov rdi, [rbp-64]
  mov rsi, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov rdx, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov rcx, rax
  mov qword ptr [rbp-88], 0
  call vuna_Vuna_x46_Compiler_x46_Lowering_x46_Checks_x46_checkErasureFuel
  mov qword ptr [rbp-96], rax
  mov rdi, 48
  call rt_alloc_fast
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-104], rax
  lea rax, [rip + vuna_Vuna_x46_Compiler_x46_Lowering_x46_Checks_x46_checkErasureNode_lam146]
  mov rdx, [rbp-104]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-104]
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-16]
  mov rdx, [rbp-104]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rdx, [rbp-104]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rdx, [rbp-104]
  mov qword ptr [rdx+32], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rdx, [rbp-104]
  mov qword ptr [rdx+40], rax
  mov rax, rdx
  mov qword ptr [rbp-104], 0
  mov qword ptr [rbp-112], rax
  mov rdi, [rbp-96]
  mov qword ptr [rbp-96], 0
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Common_x46_bind
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Lowering_x46_Checks_x46_checkErasureNode
vuna_Vuna_x46_Compiler_x46_Lowering_x46_Checks_x46_checkErasureNode:
  push rbx
  push r12
  push rbp
  mov rbp, rsp
  sub rsp, 1296
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-1200], 0
  mov qword ptr [rbp-1176], 0
  mov qword ptr [rbp-1152], 0
  mov qword ptr [rbp-1128], 0
  mov qword ptr [rbp-1104], 0
  mov qword ptr [rbp-960], 0
  mov qword ptr [rbp-896], 0
  mov qword ptr [rbp-888], 0
  mov qword ptr [rbp-880], 0
  mov qword ptr [rbp-872], 0
  mov qword ptr [rbp-840], 0
  mov qword ptr [rbp-832], 0
  mov qword ptr [rbp-784], 0
  mov qword ptr [rbp-736], 0
  mov qword ptr [rbp-688], 0
  mov qword ptr [rbp-672], 0
  mov qword ptr [rbp-560], 0
  mov qword ptr [rbp-552], 0
  mov qword ptr [rbp-432], 0
  mov qword ptr [rbp-424], 0
  mov qword ptr [rbp-344], 0
  mov qword ptr [rbp-336], 0
  mov qword ptr [rbp-328], 0
  mov qword ptr [rbp-320], 0
  mov qword ptr [rbp-312], 0
  mov qword ptr [rbp-288], 0
  mov qword ptr [rbp-168], 0
  mov qword ptr [rbp-152], 0
  mov qword ptr [rbp-96], 0
  mov qword ptr [rbp-88], 0
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-16], 0
  mov r12, rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  mov qword ptr [rbp-40], rcx
  .L87:
  test r12, r12
  jg .L88
  .L87x:
  lea rax, [rip + .Llit_1]
  mov qword ptr [rbp-48], rax
  mov rdi, rax
  mov rsp, rbp
  pop rbp
  pop r12
  pop rbx
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Diagnostic_x46_icFuel
  .L88:
  mov rax, [rbp-40]
  mov qword ptr [rbp-56], rax
  mov rdx, rax
  mov rax, [rdx]
  mov rbx, rax
  test rbx, rbx
  jne .L90
  mov rdx, [rbp-56]
  mov rax, [rdx+8]
  mov qword ptr [rbp-72], rax
  mov rdx, [rbp-56]
  mov rax, [rdx+16]
  mov qword ptr [rbp-80], rax
  mov rdx, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov rax, [rdx+24]
  mov rdi, [rbp-80]
  mov rsi, [rbp-32]
  call vuna_Vuna_x46_Compiler_x46_Lowering_x46_Checks_x46_binderAt
  mov qword ptr [rbp-104], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-112], rax
  cmp qword ptr [rbp-112], 0
  jne .L92
  lea rax, [rip + .Llit_2]
  mov qword ptr [rbp-120], rax
  mov rax, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov rsi, rax
  mov rdi, [rbp-120]
  mov qword ptr [rbp-120], 0
  call rt_str_concat
  mov qword ptr [rbp-120], rax
  lea rax, [rip + .Llit_3]
  mov rsi, rax
  mov rdi, [rbp-120]
  mov qword ptr [rbp-120], 0
  call rt_str_concat
  mov qword ptr [rbp-120], rax
  mov rdi, [rbp-80]
  call rt_str_from_int
  mov rsi, rax
  mov rdi, [rbp-120]
  mov qword ptr [rbp-120], 0
  call rt_str_concat
  mov qword ptr [rbp-120], rax
  lea rax, [rip + .Llit_4]
  mov rsi, rax
  mov rdi, [rbp-120]
  mov qword ptr [rbp-120], 0
  call rt_str_concat
  mov qword ptr [rbp-120], rax
  mov rdi, [rbp-32]
  mov qword ptr [rbp-32], 0
  call vuna_Base_x46_Data_x46_List_x46_length
  mov qword ptr [rbp-128], rax
  mov rdi, rax
  mov qword ptr [rbp-128], 0
  call rt_nat_to_int
  mov qword ptr [rbp-136], rax
  mov rdi, rax
  call rt_str_from_int
  mov rsi, rax
  mov rdi, [rbp-120]
  mov qword ptr [rbp-120], 0
  call rt_str_concat
  mov qword ptr [rbp-120], rax
  lea rax, [rip + .Llit_5]
  mov rsi, rax
  mov rdi, [rbp-120]
  mov qword ptr [rbp-120], 0
  call rt_str_concat
  mov qword ptr [rbp-120], rax
  mov qword ptr [rbp-144], rax
  mov rdi, rax
  mov rsp, rbp
  pop rbp
  pop r12
  pop rbx
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Diagnostic_x46_icInternal
  .L92:
  cmp qword ptr [rbp-112], 1
  jne .L94
  .L92x:
  mov rdx, [rbp-104]
  mov qword ptr [rbp-104], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-160], rax
  mov rdx, rax
  mov rax, [rdx]
  mov rdx, [rbp-160]
  mov qword ptr [rbp-160], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-176], rax
  mov rdi, rax
  mov qword ptr [rbp-176], 0
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_rigIsErased
  test rax, rax
  je .L96
  mov rax, [rbp-72]
  mov qword ptr [rbp-184], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-192], rax
  mov rdx, rax
  mov qword ptr [rdx], 8
  mov rax, [rbp-184]
  mov qword ptr [rbp-184], 0
  mov rdx, [rbp-192]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-192], 0
  mov qword ptr [rbp-200], rax
  mov rax, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov qword ptr [rbp-208], rax
  mov rdi, [rbp-200]
  mov qword ptr [rbp-200], 0
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  pop r12
  pop rbx
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_ErrorCatalog_x46_Codegen_x46_cgErr1
  .L96:
  mov rax, 0
  mov qword ptr [rbp-216], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-224], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-216]
  mov rdx, [rbp-224]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  .L97:
  jmp .L95
  .L94:
  call rt_trap_impossible
  .L95:
  .L93:
  jmp .L91
  .L90:
  cmp rbx, 2
  jne .L98
  .L90x:
  mov rdx, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-232], rax
  mov rdi, [rip + rt_caf_Hashable_6a959e8f52297980_String]
  mov rsi, [rip + rt_caf_Eq_3a1097edcb32d251_String]
  mov rdx, rax
  mov rcx, [rbp-24]
  mov qword ptr [rbp-24], 0
  call vuna_Base_x46_Container_x46_HashMap_x46_member
  test rax, rax
  je .L100
  mov rax, [rbp-232]
  mov qword ptr [rbp-240], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-248], rax
  mov rdx, rax
  mov qword ptr [rdx], 9
  mov rax, [rbp-240]
  mov qword ptr [rbp-240], 0
  mov rdx, [rbp-248]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-248], 0
  mov qword ptr [rbp-256], rax
  mov rax, [rbp-232]
  mov qword ptr [rbp-232], 0
  mov qword ptr [rbp-264], rax
  mov rdi, [rbp-256]
  mov qword ptr [rbp-256], 0
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  pop r12
  pop rbx
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_ErrorCatalog_x46_Codegen_x46_cgErr1
  .L100:
  mov rax, 0
  mov qword ptr [rbp-272], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-280], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-272]
  mov rdx, [rbp-280]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  .L101:
  jmp .L99
  .L98:
  cmp rbx, 3
  jne .L102
  .L98x:
  mov rdx, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov rax, [rdx+8]
  call rt_alloc16
  mov qword ptr [rbp-296], rax
  mov rdx, rax
  mov qword ptr [rdx], 3
  mov rax, rdx
  mov qword ptr [rbp-296], 0
  mov qword ptr [rbp-304], rax
  mov rdi, rax
  mov rsp, rbp
  pop rbp
  pop r12
  pop rbx
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_ErrorCatalog_x46_Codegen_x46_cgErr0
  .L102:
  cmp rbx, 4
  jne .L104
  .L102x:
  mov rdx, [rbp-56]
  mov rax, [rdx+8]
  mov rdx, [rbp-56]
  mov rax, [rdx+16]
  mov rdx, [rbp-56]
  mov rax, [rdx+24]
  mov rdx, [rbp-56]
  mov rax, [rdx+32]
  mov rdx, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov rax, [rdx+40]
  call rt_alloc16
  mov qword ptr [rbp-352], rax
  mov rdx, rax
  mov qword ptr [rdx], 3
  mov rax, rdx
  mov qword ptr [rbp-352], 0
  mov qword ptr [rbp-360], rax
  mov rdi, rax
  mov rsp, rbp
  pop rbp
  pop r12
  pop rbx
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_ErrorCatalog_x46_Codegen_x46_cgErr0
  .L104:
  cmp rbx, 1
  jne .L106
  .L104x:
  mov rdx, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-368], rax
  mov rdi, rax
  call vuna_Vuna_x46_Compiler_x46_Lowering_x46_Checks_x46_showMetaHint
  mov qword ptr [rbp-376], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-384], rax
  mov rdx, rax
  mov qword ptr [rdx], 10
  mov rax, [rbp-376]
  mov qword ptr [rbp-376], 0
  mov rdx, [rbp-384]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-384], 0
  mov qword ptr [rbp-392], rax
  mov rdi, [rbp-368]
  call vuna_Vuna_x46_Compiler_x46_Lowering_x46_Checks_x46_showMetaHint
  mov qword ptr [rbp-400], rax
  mov rdi, [rbp-392]
  mov qword ptr [rbp-392], 0
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  pop r12
  pop rbx
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_ErrorCatalog_x46_Codegen_x46_cgErr1
  .L106:
  cmp rbx, 5
  jne .L108
  .L106x:
  mov rdx, [rbp-56]
  mov rax, [rdx+8]
  mov qword ptr [rbp-408], rax
  mov rdx, [rbp-56]
  mov rax, [rdx+16]
  mov qword ptr [rbp-416], rax
  mov rdx, [rbp-56]
  mov rax, [rdx+24]
  mov rdx, [rbp-56]
  mov rax, [rdx+32]
  mov rdx, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov rax, [rdx+40]
  mov qword ptr [rbp-440], rax
  mov rax, r12
  sub rax, 1
  mov qword ptr [rbp-448], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-456], rax
  mov rax, [rbp-408]
  mov qword ptr [rbp-408], 0
  mov qword ptr [rbp-464], rax
  mov rax, [rbp-416]
  mov qword ptr [rbp-416], 0
  mov qword ptr [rbp-472], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-480], rax
  mov rax, [rbp-464]
  mov qword ptr [rbp-464], 0
  mov rdx, [rbp-480]
  mov qword ptr [rdx], rax
  mov rax, [rbp-472]
  mov qword ptr [rbp-472], 0
  mov rdx, [rbp-480]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-480], 0
  mov qword ptr [rbp-488], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-496], rax
  call rt_alloc32
  mov qword ptr [rbp-504], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-488]
  mov qword ptr [rbp-488], 0
  mov rdx, [rbp-504]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-496]
  mov qword ptr [rbp-496], 0
  mov rdx, [rbp-504]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-504], 0
  mov qword ptr [rbp-512], rax
  mov rax, [rbp-440]
  mov qword ptr [rbp-440], 0
  mov qword ptr [rbp-520], rax
  mov rdi, [rbp-448]
  mov rsi, [rbp-456]
  mov qword ptr [rbp-456], 0
  mov rdx, [rbp-512]
  mov qword ptr [rbp-512], 0
  mov rcx, rax
  mov rsp, rbp
  pop rbp
  pop r12
  pop rbx
  jmp vuna_Vuna_x46_Compiler_x46_Lowering_x46_Checks_x46_checkErasureFuel
  .L108:
  cmp rbx, 6
  jne .L110
  .L108x:
  mov rdx, [rbp-56]
  mov rax, [rdx+8]
  mov qword ptr [rbp-528], rax
  mov rdx, [rbp-56]
  mov rax, [rdx+16]
  mov qword ptr [rbp-536], rax
  mov rdx, [rbp-56]
  mov rax, [rdx+24]
  mov qword ptr [rbp-544], rax
  mov rdx, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov rax, [rdx+32]
  mov rdi, [rbp-40]
  mov qword ptr [rbp-40], 0
  call vuna_Vuna_x46_Compiler_x46_Lowering_x46_Checks_x46_flattenConApp
  mov qword ptr [rbp-568], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-576], rax
  cmp qword ptr [rbp-576], 0
  jne .L112
  mov rdi, [rbp-544]
  mov qword ptr [rbp-544], 0
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_rigIsErased
  test rax, rax
  je .L114
  mov rax, r12
  sub rax, 1
  mov qword ptr [rbp-584], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-592], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-600], rax
  mov rax, [rbp-528]
  mov qword ptr [rbp-528], 0
  mov qword ptr [rbp-608], rax
  mov rdi, [rbp-584]
  mov rsi, [rbp-592]
  mov qword ptr [rbp-592], 0
  mov rdx, [rbp-600]
  mov qword ptr [rbp-600], 0
  mov rcx, rax
  mov rsp, rbp
  pop rbp
  pop r12
  pop rbx
  jmp vuna_Vuna_x46_Compiler_x46_Lowering_x46_Checks_x46_checkErasureFuel
  .L114:
  mov rax, r12
  sub rax, 1
  mov qword ptr [rbp-616], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-624], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-632], rax
  mov rax, [rbp-528]
  mov qword ptr [rbp-528], 0
  mov qword ptr [rbp-640], rax
  mov rdi, [rbp-616]
  mov rsi, [rbp-624]
  mov qword ptr [rbp-624], 0
  mov rdx, [rbp-632]
  mov qword ptr [rbp-632], 0
  mov rcx, rax
  mov qword ptr [rbp-640], 0
  call vuna_Vuna_x46_Compiler_x46_Lowering_x46_Checks_x46_checkErasureFuel
  mov qword ptr [rbp-648], rax
  mov rdi, 48
  call rt_alloc_fast
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-656], rax
  lea rax, [rip + vuna_Vuna_x46_Compiler_x46_Lowering_x46_Checks_x46_checkErasureNode_lam116]
  mov rdx, [rbp-656]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-656]
  mov qword ptr [rdx+8], 1
  mov rax, r12
  mov rdx, [rbp-656]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rdx, [rbp-656]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rdx, [rbp-656]
  mov qword ptr [rdx+32], rax
  mov rax, [rbp-536]
  mov qword ptr [rbp-536], 0
  mov rdx, [rbp-656]
  mov qword ptr [rdx+40], rax
  mov rax, rdx
  mov qword ptr [rbp-656], 0
  mov qword ptr [rbp-664], rax
  mov rdi, [rbp-648]
  mov qword ptr [rbp-648], 0
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  pop r12
  pop rbx
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Common_x46_bind
  .L112:
  cmp qword ptr [rbp-576], 1
  jne .L117
  .L112x:
  mov rdx, [rbp-568]
  mov qword ptr [rbp-568], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-680], rax
  mov rdx, rax
  mov rax, [rdx]
  mov rdx, [rbp-680]
  mov qword ptr [rbp-680], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-696], rax
  mov rax, r12
  sub rax, 1
  mov qword ptr [rbp-704], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-712], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-720], rax
  mov rax, [rbp-696]
  mov qword ptr [rbp-696], 0
  mov qword ptr [rbp-728], rax
  mov rdi, [rbp-704]
  mov rsi, [rbp-712]
  mov qword ptr [rbp-712], 0
  mov rdx, [rbp-720]
  mov qword ptr [rbp-720], 0
  mov rcx, rax
  mov rsp, rbp
  pop rbp
  pop r12
  pop rbx
  jmp vuna_Vuna_x46_Compiler_x46_Lowering_x46_Checks_x46_checkConArgsErasureFuel
  .L117:
  call rt_trap_impossible
  .L118:
  .L113:
  jmp .L111
  .L110:
  cmp rbx, 7
  jne .L119
  .L110x:
  mov rdx, [rbp-56]
  mov rax, [rdx+8]
  mov rdx, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-744], rax
  mov rax, r12
  sub rax, 1
  mov qword ptr [rbp-752], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-760], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-768], rax
  mov rax, [rbp-744]
  mov qword ptr [rbp-744], 0
  mov qword ptr [rbp-776], rax
  mov rdi, [rbp-752]
  mov rsi, [rbp-760]
  mov qword ptr [rbp-760], 0
  mov rdx, [rbp-768]
  mov qword ptr [rbp-768], 0
  mov rcx, rax
  mov rsp, rbp
  pop rbp
  pop r12
  pop rbx
  jmp vuna_Vuna_x46_Compiler_x46_Lowering_x46_Checks_x46_checkConArgsErasureFuel
  .L119:
  cmp rbx, 8
  jne .L121
  .L119x:
  mov rdx, [rbp-56]
  mov rax, [rdx+8]
  mov rdx, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-792], rax
  mov rax, r12
  sub rax, 1
  mov qword ptr [rbp-800], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-808], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-816], rax
  mov rax, [rbp-792]
  mov qword ptr [rbp-792], 0
  mov qword ptr [rbp-824], rax
  mov rdi, [rbp-800]
  mov rsi, [rbp-808]
  mov qword ptr [rbp-808], 0
  mov rdx, [rbp-816]
  mov qword ptr [rbp-816], 0
  mov rcx, rax
  mov rsp, rbp
  pop rbp
  pop r12
  pop rbx
  jmp vuna_Vuna_x46_Compiler_x46_Lowering_x46_Checks_x46_checkConArgsErasureFuel
  .L121:
  cmp rbx, 17
  jne .L123
  .L121x:
  mov rdx, [rbp-56]
  mov rax, [rdx+8]
  mov rdx, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov rax, [rdx+16]
  mov rax, 0
  mov qword ptr [rbp-848], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-856], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-848]
  mov rdx, [rbp-856]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-856], 0
  jmp .L124
  .L123:
  cmp rbx, 10
  jne .L125
  .L123x:
  mov rdx, [rbp-56]
  mov rax, [rdx+8]
  mov qword ptr [rbp-864], rax
  mov rdx, [rbp-56]
  mov rax, [rdx+16]
  mov rdx, [rbp-56]
  mov rax, [rdx+24]
  mov rdx, [rbp-56]
  mov rax, [rdx+32]
  mov rdx, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov rax, [rdx+40]
  mov rax, r12
  sub rax, 1
  mov qword ptr [rbp-904], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-912], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-920], rax
  mov rax, [rbp-864]
  mov qword ptr [rbp-864], 0
  mov qword ptr [rbp-928], rax
  mov rdi, [rbp-904]
  mov rsi, [rbp-912]
  mov qword ptr [rbp-912], 0
  mov rdx, [rbp-920]
  mov qword ptr [rbp-920], 0
  mov rcx, rax
  mov rsp, rbp
  pop rbp
  pop r12
  pop rbx
  jmp vuna_Vuna_x46_Compiler_x46_Lowering_x46_Checks_x46_checkErasureFuel
  .L125:
  cmp rbx, 11
  jne .L127
  .L125x:
  mov rdx, [rbp-56]
  mov rax, [rdx+8]
  mov qword ptr [rbp-936], rax
  mov rdx, [rbp-56]
  mov rax, [rdx+16]
  mov qword ptr [rbp-944], rax
  mov rdx, [rbp-56]
  mov rax, [rdx+24]
  mov qword ptr [rbp-952], rax
  mov rdx, [rbp-56]
  mov rax, [rdx+32]
  mov rdx, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov rax, [rdx+40]
  mov qword ptr [rbp-968], rax
  mov rax, r12
  sub rax, 1
  mov qword ptr [rbp-976], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-984], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-992], rax
  mov rax, [rbp-936]
  mov qword ptr [rbp-936], 0
  mov qword ptr [rbp-1000], rax
  mov rdi, [rbp-976]
  mov rsi, [rbp-984]
  mov qword ptr [rbp-984], 0
  mov rdx, [rbp-992]
  mov qword ptr [rbp-992], 0
  mov rcx, rax
  mov qword ptr [rbp-1000], 0
  call vuna_Vuna_x46_Compiler_x46_Lowering_x46_Checks_x46_checkErasureFuel
  mov qword ptr [rbp-1008], rax
  mov rdi, 64
  call rt_alloc_fast
  mov qword ptr [rax+64], 0
  mov qword ptr [rax+72], 0
  mov qword ptr [rax+80], 0
  mov qword ptr [rax+88], 0
  mov qword ptr [rax+96], 0
  mov qword ptr [rax+104], 0
  mov qword ptr [rax+112], 0
  mov qword ptr [rbp-1016], rax
  lea rax, [rip + vuna_Vuna_x46_Compiler_x46_Lowering_x46_Checks_x46_checkErasureNode_lam129]
  mov rdx, [rbp-1016]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-1016]
  mov qword ptr [rdx+8], 1
  mov rax, r12
  mov rdx, [rbp-1016]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rdx, [rbp-1016]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rdx, [rbp-1016]
  mov qword ptr [rdx+32], rax
  mov rax, [rbp-944]
  mov qword ptr [rbp-944], 0
  mov rdx, [rbp-1016]
  mov qword ptr [rdx+40], rax
  mov rax, [rbp-952]
  mov qword ptr [rbp-952], 0
  mov rdx, [rbp-1016]
  mov qword ptr [rdx+48], rax
  mov rax, [rbp-968]
  mov qword ptr [rbp-968], 0
  mov rdx, [rbp-1016]
  mov qword ptr [rdx+56], rax
  mov rax, rdx
  mov qword ptr [rbp-1016], 0
  mov qword ptr [rbp-1024], rax
  mov rdi, [rbp-1008]
  mov qword ptr [rbp-1008], 0
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  pop r12
  pop rbx
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Common_x46_bind
  .L127:
  cmp rbx, 9
  jne .L130
  .L127x:
  mov rdx, [rbp-56]
  mov rax, [rdx+8]
  mov qword ptr [rbp-1032], rax
  mov rdx, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-1040], rax
  mov rax, r12
  sub rax, 1
  mov qword ptr [rbp-1048], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-1056], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-1064], rax
  mov rax, [rbp-1032]
  mov qword ptr [rbp-1032], 0
  mov qword ptr [rbp-1072], rax
  mov rdi, [rbp-1048]
  mov rsi, [rbp-1056]
  mov qword ptr [rbp-1056], 0
  mov rdx, [rbp-1064]
  mov qword ptr [rbp-1064], 0
  mov rcx, rax
  mov qword ptr [rbp-1072], 0
  call vuna_Vuna_x46_Compiler_x46_Lowering_x46_Checks_x46_checkErasureFuel
  mov qword ptr [rbp-1080], rax
  mov rdi, 48
  call rt_alloc_fast
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-1088], rax
  lea rax, [rip + vuna_Vuna_x46_Compiler_x46_Lowering_x46_Checks_x46_checkErasureNode_lam132]
  mov rdx, [rbp-1088]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-1088]
  mov qword ptr [rdx+8], 1
  mov rax, r12
  mov rdx, [rbp-1088]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rdx, [rbp-1088]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rdx, [rbp-1088]
  mov qword ptr [rdx+32], rax
  mov rax, [rbp-1040]
  mov qword ptr [rbp-1040], 0
  mov rdx, [rbp-1088]
  mov qword ptr [rdx+40], rax
  mov rax, rdx
  mov qword ptr [rbp-1088], 0
  mov qword ptr [rbp-1096], rax
  mov rdi, [rbp-1080]
  mov qword ptr [rbp-1080], 0
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  pop r12
  pop rbx
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Common_x46_bind
  .L130:
  cmp rbx, 12
  jne .L133
  .L130x:
  mov rdx, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov rax, [rdx+8]
  mov rax, 0
  mov qword ptr [rbp-1112], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1120], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-1112]
  mov rdx, [rbp-1120]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-1120], 0
  jmp .L134
  .L133:
  cmp rbx, 18
  jne .L135
  .L133x:
  mov rdx, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov rax, [rdx+8]
  mov rax, 0
  mov qword ptr [rbp-1136], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1144], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-1136]
  mov rdx, [rbp-1144]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-1144], 0
  jmp .L136
  .L135:
  cmp rbx, 13
  jne .L137
  .L135x:
  mov rdx, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov rax, [rdx+8]
  mov rax, 0
  mov qword ptr [rbp-1160], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1168], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-1160]
  mov rdx, [rbp-1168]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-1168], 0
  jmp .L138
  .L137:
  cmp rbx, 16
  jne .L139
  .L137x:
  mov rdx, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov rax, [rdx+8]
  mov rax, 0
  mov qword ptr [rbp-1184], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1192], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-1184]
  mov rdx, [rbp-1192]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-1192], 0
  jmp .L140
  .L139:
  cmp rbx, 14
  jne .L141
  .L139x:
  mov rdx, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov rax, [rdx+8]
  mov rax, 0
  mov qword ptr [rbp-1208], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1216], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-1208]
  mov rdx, [rbp-1216]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-1216], 0
  jmp .L142
  .L141:
  cmp rbx, 15
  jne .L143
  .L141x:
  mov rdx, [rbp-56]
  mov rax, [rdx+8]
  mov qword ptr [rbp-1224], rax
  mov rdx, [rbp-56]
  mov rax, [rdx+16]
  mov qword ptr [rbp-1232], rax
  mov rdx, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov rax, [rdx+24]
  mov qword ptr [rbp-1240], rax
  mov rax, r12
  sub rax, 1
  mov qword ptr [rbp-1248], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-1256], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-1264], rax
  mov rax, [rbp-1224]
  mov qword ptr [rbp-1224], 0
  mov qword ptr [rbp-1272], rax
  mov rdi, [rbp-1248]
  mov rsi, [rbp-1256]
  mov qword ptr [rbp-1256], 0
  mov rdx, [rbp-1264]
  mov qword ptr [rbp-1264], 0
  mov rcx, rax
  mov qword ptr [rbp-1272], 0
  call vuna_Vuna_x46_Compiler_x46_Lowering_x46_Checks_x46_checkErasureFuel
  mov qword ptr [rbp-1280], rax
  mov rdi, 56
  call rt_alloc_fast
  mov qword ptr [rbp-1288], rax
  lea rax, [rip + vuna_Vuna_x46_Compiler_x46_Lowering_x46_Checks_x46_checkErasureNode_lam145]
  mov rdx, [rbp-1288]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-1288]
  mov qword ptr [rdx+8], 1
  mov rax, r12
  mov rdx, [rbp-1288]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rdx, [rbp-1288]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rdx, [rbp-1288]
  mov qword ptr [rdx+32], rax
  mov rax, [rbp-1232]
  mov qword ptr [rbp-1232], 0
  mov rdx, [rbp-1288]
  mov qword ptr [rdx+40], rax
  mov rax, [rbp-1240]
  mov qword ptr [rbp-1240], 0
  mov rdx, [rbp-1288]
  mov qword ptr [rdx+48], rax
  mov rax, rdx
  mov qword ptr [rbp-1288], 0
  mov qword ptr [rbp-1296], rax
  mov rdi, [rbp-1280]
  mov qword ptr [rbp-1280], 0
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  pop r12
  pop rbx
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Common_x46_bind
  .L143:
  call rt_trap_impossible
  .L144:
  .L142:
  .L140:
  .L138:
  .L136:
  .L134:
  .L131:
  .L128:
  .L126:
  .L124:
  .L122:
  .L120:
  .L111:
  .L109:
  .L107:
  .L105:
  .L103:
  .L99:
  .L91:
  .L89:
  mov rsp, rbp
  pop rbp
  pop r12
  pop rbx
  ret
.globl vuna_Vuna_x46_Compiler_x46_Lowering_x46_Checks_x46_checkConArgsErasureFuel_lam154
vuna_Vuna_x46_Compiler_x46_Lowering_x46_Checks_x46_checkConArgsErasureFuel_lam154:
  push rbp
  mov rbp, rsp
  sub rsp, 80
  mov qword ptr [rbp-8], 0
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
  mov rax, [rbp-16]
  sub rax, 1
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-56], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-64], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-80], rax
  mov rdi, [rbp-56]
  mov rsi, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov rdx, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov rcx, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Lowering_x46_Checks_x46_checkConArgsErasureFuel
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Lowering_x46_Checks_x46_checkConArgsErasureFuel
vuna_Vuna_x46_Compiler_x46_Lowering_x46_Checks_x46_checkConArgsErasureFuel:
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 192
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-192], 0
  mov qword ptr [rbp-16], 0
  mov rbx, rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  mov qword ptr [rbp-40], rcx
  .L147:
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-48], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-56], rax
  cmp qword ptr [rbp-56], 1
  jne .L148
  mov rdx, [rbp-48]
  mov rax, [rdx+8]
  mov qword ptr [rbp-64], rax
  mov rdx, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-80], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-88], rax
  mov rdx, [rbp-80]
  mov rax, [rdx+8]
  mov qword ptr [rbp-96], rax
  test rbx, rbx
  jg .L150
  lea rax, [rip + .Llit_1]
  mov qword ptr [rbp-104], rax
  mov rdi, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Diagnostic_x46_icFuel
  .L150:
  mov rdi, [rbp-96]
  mov qword ptr [rbp-96], 0
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_rigIsErased
  test rax, rax
  je .L152
  sub rbx, 1
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], rax
  mov rax, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov qword ptr [rbp-40], rax
  jmp .L147
  .L152:
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-112], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-120], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-128], rax
  mov rax, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov qword ptr [rbp-136], rax
  mov rdi, [rbp-112]
  mov rsi, [rbp-120]
  mov qword ptr [rbp-120], 0
  mov rdx, [rbp-128]
  mov qword ptr [rbp-128], 0
  mov rcx, rax
  mov qword ptr [rbp-136], 0
  call vuna_Vuna_x46_Compiler_x46_Lowering_x46_Checks_x46_checkErasureFuel
  mov qword ptr [rbp-144], rax
  mov rdi, 48
  call rt_alloc_fast
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-152], rax
  lea rax, [rip + vuna_Vuna_x46_Compiler_x46_Lowering_x46_Checks_x46_checkConArgsErasureFuel_lam154]
  mov rdx, [rbp-152]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-152]
  mov qword ptr [rdx+8], 1
  mov rax, rbx
  mov rdx, [rbp-152]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rdx, [rbp-152]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rdx, [rbp-152]
  mov qword ptr [rdx+32], rax
  mov rax, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov rdx, [rbp-152]
  mov qword ptr [rdx+40], rax
  mov rax, rdx
  mov qword ptr [rbp-152], 0
  mov qword ptr [rbp-160], rax
  mov rdi, [rbp-144]
  mov qword ptr [rbp-144], 0
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Common_x46_bind
  .L148:
  cmp qword ptr [rbp-56], 0
  jne .L155
  .L148x:
  test rbx, rbx
  jg .L157
  lea rax, [rip + .Llit_1]
  mov qword ptr [rbp-168], rax
  mov rdi, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Diagnostic_x46_icFuel
  .L157:
  mov rax, 0
  mov qword ptr [rbp-176], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-184], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-176]
  mov rdx, [rbp-184]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  .L158:
  jmp .L156
  .L155:
  call rt_trap_impossible
  .L156:
  .L149:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Vuna_x46_Compiler_x46_Lowering_x46_Checks_x46_checkAltErasureFuel_lam164
vuna_Vuna_x46_Compiler_x46_Lowering_x46_Checks_x46_checkAltErasureFuel_lam164:
  push rbp
  mov rbp, rsp
  sub rsp, 80
  mov qword ptr [rbp-8], 0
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
  mov rax, [rbp-16]
  sub rax, 1
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-56], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-64], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-80], rax
  mov rdi, [rbp-56]
  mov rsi, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov rdx, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov rcx, rax
  mov qword ptr [rbp-80], 0
  call vuna_Vuna_x46_Compiler_x46_Lowering_x46_Checks_x46_checkAltErasureFuel
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Lowering_x46_Checks_x46_checkAltErasureFuel
vuna_Vuna_x46_Compiler_x46_Lowering_x46_Checks_x46_checkAltErasureFuel:
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 208
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-208], 0
  mov qword ptr [rbp-16], 0
  mov rbx, rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  mov qword ptr [rbp-40], rcx
  .L159:
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-48], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-56], rax
  cmp qword ptr [rbp-56], 1
  jne .L160
  mov rdx, [rbp-48]
  mov rax, [rdx+8]
  mov qword ptr [rbp-64], rax
  mov rdx, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-72], rax
  test rbx, rbx
  jg .L162
  lea rax, [rip + .Llit_1]
  mov qword ptr [rbp-80], rax
  mov rdi, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Diagnostic_x46_icFuel
  .L162:
  mov rdi, [rbp-64]
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_caseAltBinders
  mov qword ptr [rbp-88], rax
  mov rdi, rax
  mov qword ptr [rbp-88], 0
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_binderPairs
  mov qword ptr [rbp-96], rax
  mov rdi, rax
  mov qword ptr [rbp-96], 0
  call vuna_Base_x46_Data_x46_List_x46_reverse
  mov qword ptr [rbp-104], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-112], rax
  mov rdi, [rbp-104]
  mov qword ptr [rbp-104], 0
  mov rsi, rax
  mov qword ptr [rbp-112], 0
  call vuna_Base_x46_Data_x46_List_x46_append
  mov qword ptr [rbp-120], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-128], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-136], rax
  mov rax, [rbp-120]
  mov qword ptr [rbp-120], 0
  mov qword ptr [rbp-144], rax
  mov rdi, [rbp-64]
  mov qword ptr [rbp-64], 0
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_caseAltBody
  mov qword ptr [rbp-152], rax
  mov rdi, [rbp-128]
  mov rsi, [rbp-136]
  mov qword ptr [rbp-136], 0
  mov rdx, [rbp-144]
  mov qword ptr [rbp-144], 0
  mov rcx, rax
  mov qword ptr [rbp-152], 0
  call vuna_Vuna_x46_Compiler_x46_Lowering_x46_Checks_x46_checkErasureFuel
  mov qword ptr [rbp-160], rax
  mov rdi, 48
  call rt_alloc_fast
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-168], rax
  lea rax, [rip + vuna_Vuna_x46_Compiler_x46_Lowering_x46_Checks_x46_checkAltErasureFuel_lam164]
  mov rdx, [rbp-168]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-168]
  mov qword ptr [rdx+8], 1
  mov rax, rbx
  mov rdx, [rbp-168]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rdx, [rbp-168]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rdx, [rbp-168]
  mov qword ptr [rdx+32], rax
  mov rax, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov rdx, [rbp-168]
  mov qword ptr [rdx+40], rax
  mov rax, rdx
  mov qword ptr [rbp-168], 0
  mov qword ptr [rbp-176], rax
  mov rdi, [rbp-160]
  mov qword ptr [rbp-160], 0
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Common_x46_bind
  .L160:
  cmp qword ptr [rbp-56], 0
  jne .L165
  .L160x:
  test rbx, rbx
  jg .L167
  lea rax, [rip + .Llit_1]
  mov qword ptr [rbp-184], rax
  mov rdi, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Diagnostic_x46_icFuel
  .L167:
  mov rax, 0
  mov qword ptr [rbp-192], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-200], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-192]
  mov rdx, [rbp-200]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  .L168:
  jmp .L166
  .L165:
  call rt_trap_impossible
  .L166:
  .L161:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Vuna_x46_Compiler_x46_Lowering_x46_Checks_x46_checkErasureFuel
vuna_Vuna_x46_Compiler_x46_Lowering_x46_Checks_x46_checkErasureFuel:
  push rbp
  mov rbp, rsp
  sub rsp, 96
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-96], 0
  mov qword ptr [rbp-72], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  mov qword ptr [rbp-40], rcx
  .L169:
  mov rax, [rbp-16]
  test rax, rax
  jg .L170
  lea rax, [rip + .Llit_1]
  mov qword ptr [rbp-48], rax
  mov rdi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Diagnostic_x46_icFuel
  .L170:
  mov rdi, [rbp-40]
  call vuna_Vuna_x46_Compiler_x46_Core_x46_NatView_x46_natTermValue
  mov qword ptr [rbp-56], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-64], rax
  cmp qword ptr [rbp-64], 1
  jne .L172
  mov rdx, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov rax, [rdx+8]
  mov rax, 0
  mov qword ptr [rbp-80], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-88], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-80]
  mov rdx, [rbp-88]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-88], 0
  jmp .L173
  .L172:
  cmp qword ptr [rbp-64], 0
  jne .L174
  .L172x:
  mov rdi, [rbp-16]
  mov rsi, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rcx, [rbp-40]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Lowering_x46_Checks_x46_checkErasureNode
  .L174:
  call rt_trap_impossible
  .L175:
  .L173:
  .L171:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Lowering_x46_Checks_x46_addName
vuna_Vuna_x46_Compiler_x46_Lowering_x46_Checks_x46_addName:
  push rbp
  mov rbp, rsp
  sub rsp, 144
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-144], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L176:
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 1
  jne .L177
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-48], rax
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-56], rax
  mov rdi, [rbp-48]
  mov rsi, [rbp-16]
  call rt_str_eq
  test rax, rax
  je .L179
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-64], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-72], rax
  call rt_alloc32
  mov qword ptr [rbp-80], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov rdx, [rbp-80]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov rdx, [rbp-80]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-80], 0
  jmp .L180
  .L179:
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-88], rax
  mov rdi, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov rsi, [rbp-56]
  mov qword ptr [rbp-56], 0
  call vuna_Vuna_x46_Compiler_x46_Lowering_x46_Checks_x46_addName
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
  .L180:
  jmp .L178
  .L177:
  cmp qword ptr [rbp-40], 0
  jne .L181
  .L177x:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-112], rax
  call rt_alloc16
  mov qword ptr [rbp-120], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  mov qword ptr [rbp-120], 0
  mov qword ptr [rbp-128], rax
  call rt_alloc32
  mov qword ptr [rbp-136], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-112]
  mov qword ptr [rbp-112], 0
  mov rdx, [rbp-136]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-128]
  mov qword ptr [rbp-128], 0
  mov rdx, [rbp-136]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-136], 0
  jmp .L182
  .L181:
  call rt_trap_impossible
  .L182:
  .L178:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Lowering_x46_Checks_x46_termDepsIntoFuel
vuna_Vuna_x46_Compiler_x46_Lowering_x46_Checks_x46_termDepsIntoFuel:
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 896
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-792], 0
  mov qword ptr [rbp-784], 0
  mov qword ptr [rbp-776], 0
  mov qword ptr [rbp-768], 0
  mov qword ptr [rbp-760], 0
  mov qword ptr [rbp-536], 0
  mov qword ptr [rbp-504], 0
  mov qword ptr [rbp-496], 0
  mov qword ptr [rbp-488], 0
  mov qword ptr [rbp-480], 0
  mov qword ptr [rbp-464], 0
  mov qword ptr [rbp-456], 0
  mov qword ptr [rbp-408], 0
  mov qword ptr [rbp-360], 0
  mov qword ptr [rbp-312], 0
  mov qword ptr [rbp-296], 0
  mov qword ptr [rbp-224], 0
  mov qword ptr [rbp-216], 0
  mov qword ptr [rbp-176], 0
  mov qword ptr [rbp-168], 0
  mov qword ptr [rbp-160], 0
  mov qword ptr [rbp-152], 0
  mov qword ptr [rbp-144], 0
  mov qword ptr [rbp-136], 0
  mov qword ptr [rbp-128], 0
  mov qword ptr [rbp-120], 0
  mov qword ptr [rbp-112], 0
  mov qword ptr [rbp-104], 0
  mov qword ptr [rbp-96], 0
  mov qword ptr [rbp-88], 0
  mov qword ptr [rbp-80], 0
  mov qword ptr [rbp-72], 0
  mov qword ptr [rbp-16], 0
  mov rbx, rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  mov qword ptr [rbp-40], rcx
  .L183:
  test rbx, rbx
  jg .L184
  .L183x:
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  jmp .L185
  .L184:
  mov rax, [rbp-40]
  mov qword ptr [rbp-48], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-56], rax
  cmp qword ptr [rbp-56], 2
  jne .L186
  mov rdx, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-64], rax
  mov rdi, [rip + rt_caf_Hashable_6a959e8f52297980_String]
  mov rsi, [rip + rt_caf_Eq_3a1097edcb32d251_String]
  mov rdx, rax
  mov rcx, [rbp-24]
  mov qword ptr [rbp-24], 0
  call vuna_Base_x46_Container_x46_HashMap_x46_member
  test rax, rax
  je .L188
  mov rdi, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov rsi, [rbp-32]
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Vuna_x46_Compiler_x46_Lowering_x46_Checks_x46_addName
  .L188:
  mov rax, [rbp-32]
  .L189:
  jmp .L187
  .L186:
  cmp qword ptr [rbp-56], 0
  jne .L190
  .L186x:
  mov rdx, [rbp-48]
  mov rax, [rdx+8]
  mov rdx, [rbp-48]
  mov rax, [rdx+16]
  mov rdx, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rax, [rdx+24]
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  jmp .L191
  .L190:
  cmp qword ptr [rbp-56], 1
  jne .L192
  .L190x:
  mov rdx, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rax, [rdx+8]
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  jmp .L193
  .L192:
  cmp qword ptr [rbp-56], 3
  jne .L194
  .L192x:
  mov rdx, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rax, [rdx+8]
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  jmp .L195
  .L194:
  cmp qword ptr [rbp-56], 4
  jne .L196
  .L194x:
  mov rdx, [rbp-48]
  mov rax, [rdx+8]
  mov rdx, [rbp-48]
  mov rax, [rdx+16]
  mov rdx, [rbp-48]
  mov rax, [rdx+24]
  mov rdx, [rbp-48]
  mov rax, [rdx+32]
  mov rdx, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rax, [rdx+40]
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  jmp .L197
  .L196:
  cmp qword ptr [rbp-56], 5
  jne .L198
  .L196x:
  mov rdx, [rbp-48]
  mov rax, [rdx+8]
  mov rdx, [rbp-48]
  mov rax, [rdx+16]
  mov rdx, [rbp-48]
  mov rax, [rdx+24]
  mov rdx, [rbp-48]
  mov rax, [rdx+32]
  mov rdx, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rax, [rdx+40]
  mov qword ptr [rbp-184], rax
  sub rbx, 1
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], rax
  mov rax, [rbp-184]
  mov qword ptr [rbp-40], rax
  jmp .L183
  .L198:
  cmp qword ptr [rbp-56], 6
  jne .L200
  .L198x:
  mov rdx, [rbp-48]
  mov rax, [rdx+8]
  mov qword ptr [rbp-192], rax
  mov rdx, [rbp-48]
  mov rax, [rdx+16]
  mov qword ptr [rbp-200], rax
  mov rdx, [rbp-48]
  mov rax, [rdx+24]
  mov qword ptr [rbp-208], rax
  mov rdx, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rax, [rdx+32]
  mov rdi, [rbp-40]
  mov qword ptr [rbp-40], 0
  call vuna_Vuna_x46_Compiler_x46_Lowering_x46_Checks_x46_flattenConApp
  mov qword ptr [rbp-232], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-240], rax
  cmp qword ptr [rbp-240], 0
  jne .L202
  mov rdi, [rbp-208]
  mov qword ptr [rbp-208], 0
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_rigIsErased
  test rax, rax
  je .L204
  sub rbx, 1
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], rax
  mov rax, [rbp-192]
  mov qword ptr [rbp-192], 0
  mov qword ptr [rbp-40], rax
  jmp .L183
  .L204:
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-248], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-256], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-264], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-272], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-280], rax
  mov rax, [rbp-192]
  mov qword ptr [rbp-192], 0
  mov qword ptr [rbp-288], rax
  mov rdi, [rbp-264]
  mov rsi, [rbp-272]
  mov rdx, [rbp-280]
  mov rcx, rax
  call vuna_Vuna_x46_Compiler_x46_Lowering_x46_Checks_x46_termDepsIntoFuel
  mov qword ptr [rbp-32], rax
  mov rax, [rbp-200]
  mov qword ptr [rbp-200], 0
  mov qword ptr [rbp-40], rax
  mov rbx, [rbp-248]
  mov rax, [rbp-256]
  mov qword ptr [rbp-24], rax
  jmp .L183
  .L202:
  cmp qword ptr [rbp-240], 1
  jne .L206
  .L202x:
  mov rdx, [rbp-232]
  mov qword ptr [rbp-232], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-304], rax
  mov rdx, rax
  mov rax, [rdx]
  mov rdx, [rbp-304]
  mov qword ptr [rbp-304], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-320], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-328], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-336], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-344], rax
  mov rax, [rbp-320]
  mov qword ptr [rbp-320], 0
  mov qword ptr [rbp-352], rax
  mov rdi, [rbp-328]
  mov rsi, [rbp-336]
  mov qword ptr [rbp-336], 0
  mov rdx, [rbp-344]
  mov qword ptr [rbp-344], 0
  mov rcx, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Vuna_x46_Compiler_x46_Lowering_x46_Checks_x46_termDepsArgsFuel
  .L206:
  call rt_trap_impossible
  .L207:
  .L203:
  jmp .L201
  .L200:
  cmp qword ptr [rbp-56], 7
  jne .L208
  .L200x:
  mov rdx, [rbp-48]
  mov rax, [rdx+8]
  mov rdx, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-368], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-376], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-384], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-392], rax
  mov rax, [rbp-368]
  mov qword ptr [rbp-368], 0
  mov qword ptr [rbp-400], rax
  mov rdi, [rbp-376]
  mov rsi, [rbp-384]
  mov qword ptr [rbp-384], 0
  mov rdx, [rbp-392]
  mov qword ptr [rbp-392], 0
  mov rcx, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Vuna_x46_Compiler_x46_Lowering_x46_Checks_x46_termDepsArgsFuel
  .L208:
  cmp qword ptr [rbp-56], 8
  jne .L210
  .L208x:
  mov rdx, [rbp-48]
  mov rax, [rdx+8]
  mov rdx, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-416], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-424], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-432], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-440], rax
  mov rax, [rbp-416]
  mov qword ptr [rbp-416], 0
  mov qword ptr [rbp-448], rax
  mov rdi, [rbp-424]
  mov rsi, [rbp-432]
  mov qword ptr [rbp-432], 0
  mov rdx, [rbp-440]
  mov qword ptr [rbp-440], 0
  mov rcx, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Vuna_x46_Compiler_x46_Lowering_x46_Checks_x46_termDepsArgsFuel
  .L210:
  cmp qword ptr [rbp-56], 17
  jne .L212
  .L210x:
  mov rdx, [rbp-48]
  mov rax, [rdx+8]
  mov rdx, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rax, [rdx+16]
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  jmp .L213
  .L212:
  cmp qword ptr [rbp-56], 10
  jne .L214
  .L212x:
  mov rdx, [rbp-48]
  mov rax, [rdx+8]
  mov qword ptr [rbp-472], rax
  mov rdx, [rbp-48]
  mov rax, [rdx+16]
  mov rdx, [rbp-48]
  mov rax, [rdx+24]
  mov rdx, [rbp-48]
  mov rax, [rdx+32]
  mov rdx, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rax, [rdx+40]
  sub rbx, 1
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], rax
  mov rax, [rbp-472]
  mov qword ptr [rbp-40], rax
  jmp .L183
  .L214:
  cmp qword ptr [rbp-56], 11
  jne .L216
  .L214x:
  mov rdx, [rbp-48]
  mov rax, [rdx+8]
  mov qword ptr [rbp-512], rax
  mov rdx, [rbp-48]
  mov rax, [rdx+16]
  mov qword ptr [rbp-520], rax
  mov rdx, [rbp-48]
  mov rax, [rdx+24]
  mov qword ptr [rbp-528], rax
  mov rdx, [rbp-48]
  mov rax, [rdx+32]
  mov rdx, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rax, [rdx+40]
  mov qword ptr [rbp-544], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-552], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-560], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-568], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-576], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-584], rax
  mov rax, [rbp-512]
  mov qword ptr [rbp-512], 0
  mov qword ptr [rbp-592], rax
  mov rdi, [rbp-568]
  mov rsi, [rbp-576]
  mov qword ptr [rbp-576], 0
  mov rdx, [rbp-584]
  mov qword ptr [rbp-584], 0
  mov rcx, rax
  mov qword ptr [rbp-592], 0
  call vuna_Vuna_x46_Compiler_x46_Lowering_x46_Checks_x46_termDepsIntoFuel
  mov qword ptr [rbp-600], rax
  mov rax, [rbp-520]
  mov qword ptr [rbp-520], 0
  mov qword ptr [rbp-608], rax
  mov rdi, [rbp-528]
  mov qword ptr [rbp-528], 0
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_bindersOfPairs
  mov qword ptr [rbp-616], rax
  mov rax, [rbp-544]
  mov qword ptr [rbp-544], 0
  mov qword ptr [rbp-624], rax
  call rt_alloc32
  mov qword ptr [rbp-632], rax
  mov rax, [rbp-608]
  mov qword ptr [rbp-608], 0
  mov rdx, [rbp-632]
  mov qword ptr [rdx], rax
  mov rax, [rbp-616]
  mov qword ptr [rbp-616], 0
  mov rdx, [rbp-632]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-624]
  mov qword ptr [rbp-624], 0
  mov rdx, [rbp-632]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-632], 0
  mov qword ptr [rbp-640], rax
  call rt_alloc16
  mov qword ptr [rbp-648], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  mov qword ptr [rbp-648], 0
  mov qword ptr [rbp-656], rax
  call rt_alloc32
  mov qword ptr [rbp-664], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-640]
  mov qword ptr [rbp-640], 0
  mov rdx, [rbp-664]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-656]
  mov qword ptr [rbp-656], 0
  mov rdx, [rbp-664]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-664], 0
  mov qword ptr [rbp-672], rax
  mov rdi, [rbp-552]
  mov rsi, [rbp-560]
  mov qword ptr [rbp-560], 0
  mov rdx, [rbp-600]
  mov qword ptr [rbp-600], 0
  mov rcx, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Vuna_x46_Compiler_x46_Lowering_x46_Checks_x46_termDepsAltsFuel
  .L216:
  cmp qword ptr [rbp-56], 9
  jne .L218
  .L216x:
  mov rdx, [rbp-48]
  mov rax, [rdx+8]
  mov qword ptr [rbp-680], rax
  mov rdx, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-688], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-696], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-704], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-712], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-720], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-728], rax
  mov rax, [rbp-680]
  mov qword ptr [rbp-680], 0
  mov qword ptr [rbp-736], rax
  mov rdi, [rbp-712]
  mov rsi, [rbp-720]
  mov qword ptr [rbp-720], 0
  mov rdx, [rbp-728]
  mov qword ptr [rbp-728], 0
  mov rcx, rax
  mov qword ptr [rbp-736], 0
  call vuna_Vuna_x46_Compiler_x46_Lowering_x46_Checks_x46_termDepsIntoFuel
  mov qword ptr [rbp-744], rax
  mov rax, [rbp-688]
  mov qword ptr [rbp-688], 0
  mov qword ptr [rbp-752], rax
  mov rdi, [rbp-696]
  mov rsi, [rbp-704]
  mov qword ptr [rbp-704], 0
  mov rdx, [rbp-744]
  mov qword ptr [rbp-744], 0
  mov rcx, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Vuna_x46_Compiler_x46_Lowering_x46_Checks_x46_termDepsAltsFuel
  .L218:
  cmp qword ptr [rbp-56], 12
  jne .L220
  .L218x:
  mov rdx, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rax, [rdx+8]
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  jmp .L221
  .L220:
  cmp qword ptr [rbp-56], 18
  jne .L222
  .L220x:
  mov rdx, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rax, [rdx+8]
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  jmp .L223
  .L222:
  cmp qword ptr [rbp-56], 13
  jne .L224
  .L222x:
  mov rdx, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rax, [rdx+8]
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  jmp .L225
  .L224:
  cmp qword ptr [rbp-56], 16
  jne .L226
  .L224x:
  mov rdx, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rax, [rdx+8]
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  jmp .L227
  .L226:
  cmp qword ptr [rbp-56], 14
  jne .L228
  .L226x:
  mov rdx, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rax, [rdx+8]
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  jmp .L229
  .L228:
  cmp qword ptr [rbp-56], 15
  jne .L230
  .L228x:
  mov rdx, [rbp-48]
  mov rax, [rdx+8]
  mov qword ptr [rbp-800], rax
  mov rdx, [rbp-48]
  mov rax, [rdx+16]
  mov qword ptr [rbp-808], rax
  mov rdx, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rax, [rdx+24]
  mov qword ptr [rbp-816], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-824], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-832], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-840], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-848], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-856], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-864], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-872], rax
  mov rax, [rbp-800]
  mov qword ptr [rbp-880], rax
  mov rdi, [rbp-856]
  mov rsi, [rbp-864]
  mov rdx, [rbp-872]
  mov rcx, rax
  call vuna_Vuna_x46_Compiler_x46_Lowering_x46_Checks_x46_termDepsIntoFuel
  mov qword ptr [rbp-888], rax
  mov rax, [rbp-808]
  mov qword ptr [rbp-896], rax
  mov rdi, [rbp-840]
  mov rsi, [rbp-848]
  mov rdx, [rbp-888]
  mov rcx, rax
  call vuna_Vuna_x46_Compiler_x46_Lowering_x46_Checks_x46_termDepsIntoFuel
  mov qword ptr [rbp-32], rax
  mov rax, [rbp-816]
  mov qword ptr [rbp-40], rax
  mov rbx, [rbp-824]
  mov rax, [rbp-832]
  mov qword ptr [rbp-24], rax
  jmp .L183
  .L230:
  call rt_trap_impossible
  .L231:
  .L229:
  .L227:
  .L225:
  .L223:
  .L221:
  .L219:
  .L217:
  .L215:
  .L213:
  .L211:
  .L209:
  .L201:
  .L199:
  .L197:
  .L195:
  .L193:
  .L191:
  .L187:
  .L185:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Vuna_x46_Compiler_x46_Lowering_x46_Checks_x46_termDepsArgsFuel
vuna_Vuna_x46_Compiler_x46_Lowering_x46_Checks_x46_termDepsArgsFuel:
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 144
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], 0
  mov rbx, rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  mov qword ptr [rbp-40], rcx
  .L232:
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-48], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-56], rax
  cmp qword ptr [rbp-56], 1
  jne .L233
  mov rdx, [rbp-48]
  mov rax, [rdx+8]
  mov qword ptr [rbp-64], rax
  mov rdx, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-80], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-88], rax
  mov rdx, [rbp-80]
  mov rax, [rdx+8]
  mov qword ptr [rbp-96], rax
  test rbx, rbx
  jg .L235
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  jmp .L236
  .L235:
  mov rdi, [rbp-96]
  mov qword ptr [rbp-96], 0
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_rigIsErased
  test rax, rax
  je .L237
  sub rbx, 1
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], rax
  mov rax, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov qword ptr [rbp-40], rax
  jmp .L232
  .L237:
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-104], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-112], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-120], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-128], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-136], rax
  mov rax, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov qword ptr [rbp-144], rax
  mov rdi, [rbp-120]
  mov rsi, [rbp-128]
  mov rdx, [rbp-136]
  mov rcx, rax
  call vuna_Vuna_x46_Compiler_x46_Lowering_x46_Checks_x46_termDepsIntoFuel
  mov qword ptr [rbp-32], rax
  mov rax, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov qword ptr [rbp-40], rax
  mov rbx, [rbp-104]
  mov rax, [rbp-112]
  mov qword ptr [rbp-24], rax
  jmp .L232
  .L236:
  jmp .L234
  .L233:
  cmp qword ptr [rbp-56], 0
  jne .L239
  .L233x:
  test rbx, rbx
  jg .L241
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  jmp .L242
  .L241:
  mov rax, [rbp-32]
  .L242:
  jmp .L240
  .L239:
  call rt_trap_impossible
  .L240:
  .L234:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Vuna_x46_Compiler_x46_Lowering_x46_Checks_x46_termDepsAltsFuel
vuna_Vuna_x46_Compiler_x46_Lowering_x46_Checks_x46_termDepsAltsFuel:
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 128
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-128], 0
  mov qword ptr [rbp-16], 0
  mov rbx, rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  mov qword ptr [rbp-40], rcx
  .L243:
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-48], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-56], rax
  cmp qword ptr [rbp-56], 1
  jne .L244
  mov rdx, [rbp-48]
  mov rax, [rdx+8]
  mov qword ptr [rbp-64], rax
  mov rdx, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-72], rax
  test rbx, rbx
  jg .L246
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  jmp .L247
  .L246:
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-80], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-88], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-96], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-104], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-112], rax
  mov rdi, [rbp-64]
  mov qword ptr [rbp-64], 0
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_caseAltBody
  mov qword ptr [rbp-120], rax
  mov rdi, [rbp-96]
  mov rsi, [rbp-104]
  mov rdx, [rbp-112]
  mov rcx, rax
  call vuna_Vuna_x46_Compiler_x46_Lowering_x46_Checks_x46_termDepsIntoFuel
  mov qword ptr [rbp-32], rax
  mov rax, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov qword ptr [rbp-40], rax
  mov rbx, [rbp-80]
  mov rax, [rbp-88]
  mov qword ptr [rbp-24], rax
  jmp .L243
  .L247:
  jmp .L245
  .L244:
  cmp qword ptr [rbp-56], 0
  jne .L248
  .L244x:
  test rbx, rbx
  jg .L250
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  jmp .L251
  .L250:
  mov rax, [rbp-32]
  .L251:
  jmp .L249
  .L248:
  call rt_trap_impossible
  .L249:
  .L245:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Vuna_x46_Compiler_x46_Lowering_x46_Checks_x46_noUseFlags
vuna_Vuna_x46_Compiler_x46_Lowering_x46_Checks_x46_noUseFlags:
  push rbp
  mov rbp, rsp
  sub rsp, 64
  mov qword ptr [rbp-8], 0
  mov rax, 0
  mov qword ptr [rbp-16], rax
  mov rax, 0
  mov qword ptr [rbp-24], rax
  mov rax, 0
  mov qword ptr [rbp-32], rax
  mov rax, 0
  mov qword ptr [rbp-40], rax
  mov rax, 0
  mov qword ptr [rbp-48], rax
  mov rdi, 40
  call rt_alloc_fast
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-56], rax
  mov rax, [rbp-16]
  mov rdx, [rbp-56]
  mov qword ptr [rdx], rax
  mov rax, [rbp-24]
  mov rdx, [rbp-56]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-32]
  mov rdx, [rbp-56]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-40]
  mov rdx, [rbp-56]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-48]
  mov rdx, [rbp-56]
  mov qword ptr [rdx+32], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Lowering_x46_Checks_x46_orUseFlags
vuna_Vuna_x46_Compiler_x46_Lowering_x46_Checks_x46_orUseFlags:
  push rbp
  mov rbp, rsp
  sub rsp, 160
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L252:
  mov rax, [rbp-16]
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  test rax, rax
  je .L253
  mov rax, 1
  jmp .L254
  .L253:
  mov rax, [rbp-24]
  mov qword ptr [rbp-40], rax
  mov rdx, rax
  mov rax, [rdx]
  .L254:
  mov qword ptr [rbp-48], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-56], rax
  mov rdx, rax
  mov rax, [rdx+8]
  test rax, rax
  je .L255
  mov rax, 1
  jmp .L256
  .L255:
  mov rax, [rbp-24]
  mov qword ptr [rbp-64], rax
  mov rdx, rax
  mov rax, [rdx+8]
  .L256:
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-80], rax
  mov rdx, rax
  mov rax, [rdx+16]
  test rax, rax
  je .L257
  mov rax, 1
  jmp .L258
  .L257:
  mov rax, [rbp-24]
  mov qword ptr [rbp-88], rax
  mov rdx, rax
  mov rax, [rdx+16]
  .L258:
  mov qword ptr [rbp-96], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-104], rax
  mov rdx, rax
  mov rax, [rdx+24]
  test rax, rax
  je .L259
  mov rax, 1
  jmp .L260
  .L259:
  mov rax, [rbp-24]
  mov qword ptr [rbp-112], rax
  mov rdx, rax
  mov rax, [rdx+24]
  .L260:
  mov qword ptr [rbp-120], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-128], rax
  mov rdx, rax
  mov rax, [rdx+32]
  test rax, rax
  je .L261
  mov rax, 1
  jmp .L262
  .L261:
  mov rax, [rbp-24]
  mov qword ptr [rbp-136], rax
  mov rdx, rax
  mov rax, [rdx+32]
  .L262:
  mov qword ptr [rbp-144], rax
  mov rdi, 40
  call rt_alloc_fast
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-152], rax
  mov rax, [rbp-48]
  mov rdx, [rbp-152]
  mov qword ptr [rdx], rax
  mov rax, [rbp-72]
  mov rdx, [rbp-152]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-96]
  mov rdx, [rbp-152]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-120]
  mov rdx, [rbp-152]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-144]
  mov rdx, [rbp-152]
  mov qword ptr [rdx+32], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Lowering_x46_Checks_x46_useBudgetFor
vuna_Vuna_x46_Compiler_x46_Lowering_x46_Checks_x46_useBudgetFor:
  push rbp
  mov rbp, rsp
  sub rsp, 16
  mov qword ptr [rbp-8], 0
  .p2align 4
  .L263:
  mov rax, 512
  mov r11, 4
  imul r11, rdi
  add rax, r11
  shl rax, 1
  sar rax, 1
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Lowering_x46_Checks_x46_addRuntimeDep
vuna_Vuna_x46_Compiler_x46_Lowering_x46_Checks_x46_addRuntimeDep:
  push rbp
  mov rbp, rsp
  sub rsp, 112
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  mov qword ptr [rbp-40], rcx
  .L264:
  mov rax, [rbp-24]
  test rax, rax
  je .L265
  mov rdi, [rip + rt_caf_Hashable_6a959e8f52297980_String]
  mov rsi, [rip + rt_caf_Eq_3a1097edcb32d251_String]
  mov rdx, [rbp-32]
  mov rcx, [rbp-16]
  call vuna_Base_x46_Container_x46_HashMap_x46_member
  jmp .L266
  .L265:
  mov rax, 0
  .L266:
  test rax, rax
  je .L267
  .L266x:
  mov rax, [rbp-32]
  mov qword ptr [rbp-48], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-56], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-64], rax
  mov rdi, [rbp-48]
  mov rsi, rax
  call vuna_Vuna_x46_Compiler_x46_Lowering_x46_Checks_x46_addName
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-80], rax
  mov rdx, rax
  mov rax, [rdx+8]
  mov qword ptr [rbp-88], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-96], rax
  mov rdx, rax
  mov rax, [rdx+16]
  mov qword ptr [rbp-104], rax
  call rt_alloc32
  mov qword ptr [rbp-112], rax
  mov rax, [rbp-72]
  mov rdx, [rbp-112]
  mov qword ptr [rdx], rax
  mov rax, [rbp-88]
  mov rdx, [rbp-112]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-104]
  mov rdx, [rbp-112]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  jmp .L268
  .L267:
  mov rax, [rbp-40]
  .L268:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Lowering_x46_Checks_x46_withFlags
vuna_Vuna_x46_Compiler_x46_Lowering_x46_Checks_x46_withFlags:
  push rbp
  mov rbp, rsp
  sub rsp, 96
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L269:
  mov rax, [rbp-24]
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-48], rax
  mov rdx, rax
  mov rax, [rdx+8]
  mov qword ptr [rbp-56], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-64], rax
  mov rdi, [rbp-56]
  mov rsi, rax
  call vuna_Vuna_x46_Compiler_x46_Lowering_x46_Checks_x46_orUseFlags
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-80], rax
  mov rdx, rax
  mov rax, [rdx+16]
  mov qword ptr [rbp-88], rax
  call rt_alloc32
  mov qword ptr [rbp-96], rax
  mov rax, [rbp-40]
  mov rdx, [rbp-96]
  mov qword ptr [rdx], rax
  mov rax, [rbp-72]
  mov rdx, [rbp-96]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-88]
  mov rdx, [rbp-96]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Lowering_x46_Checks_x46_termUseFuel
vuna_Vuna_x46_Compiler_x46_Lowering_x46_Checks_x46_termUseFuel:
  push rbx
  push r12
  push rbp
  mov rbp, rsp
  sub rsp, 1136
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-1136], 0
  mov qword ptr [rbp-1096], 0
  mov qword ptr [rbp-944], 0
  mov qword ptr [rbp-848], 0
  mov qword ptr [rbp-776], 0
  mov qword ptr [rbp-768], 0
  mov qword ptr [rbp-760], 0
  mov qword ptr [rbp-744], 0
  mov qword ptr [rbp-736], 0
  mov qword ptr [rbp-728], 0
  mov qword ptr [rbp-720], 0
  mov qword ptr [rbp-648], 0
  mov qword ptr [rbp-624], 0
  mov qword ptr [rbp-584], 0
  mov qword ptr [rbp-560], 0
  mov qword ptr [rbp-520], 0
  mov qword ptr [rbp-496], 0
  mov qword ptr [rbp-424], 0
  mov qword ptr [rbp-384], 0
  mov qword ptr [rbp-376], 0
  mov qword ptr [rbp-368], 0
  mov qword ptr [rbp-360], 0
  mov qword ptr [rbp-264], 0
  mov qword ptr [rbp-256], 0
  mov qword ptr [rbp-248], 0
  mov qword ptr [rbp-240], 0
  mov qword ptr [rbp-232], 0
  mov qword ptr [rbp-224], 0
  mov qword ptr [rbp-216], 0
  mov qword ptr [rbp-208], 0
  mov qword ptr [rbp-200], 0
  mov qword ptr [rbp-192], 0
  mov qword ptr [rbp-184], 0
  mov qword ptr [rbp-176], 0
  mov qword ptr [rbp-120], 0
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-16], 0
  mov rbx, rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  mov r12, rcx
  mov qword ptr [rbp-48], r8
  mov qword ptr [rbp-56], r9
  .L270:
  test rbx, rbx
  jg .L271
  .L270x:
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  jmp .L272
  .L271:
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-64], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-72], rax
  cmp qword ptr [rbp-72], 2
  jne .L273
  mov rdx, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-80], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-88], rax
  mov rax, [rbp-80]
  mov qword ptr [rbp-96], rax
  mov rax, [rbp-88]
  mov rax, [rax+8]
  cmp rax, 1
  jne .L275
  mov rsi, [rbp-96]
  mov qword ptr [rbp-96], 0
  mov rdi, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov r11, [rdi]
  call r11
  jmp .L276
  .L275:
  sub rsp, 8
  mov rax, [rbp-96]
  push rax
  mov rdx, rsp
  mov rsi, 1
  mov rdi, [rbp-88]
  call rt_apply
  add rsp, 16
  .L276:
  mov qword ptr [rbp-104], rax
  mov rdi, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rsi, r12
  mov rdx, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov rcx, [rbp-48]
  mov qword ptr [rbp-48], 0
  call vuna_Vuna_x46_Compiler_x46_Lowering_x46_Checks_x46_addRuntimeDep
  mov qword ptr [rbp-112], rax
  mov rdi, [rbp-104]
  mov qword ptr [rbp-104], 0
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  pop r12
  pop rbx
  jmp vuna_Vuna_x46_Compiler_x46_Lowering_x46_Checks_x46_withFlags
  .L273:
  cmp qword ptr [rbp-72], 16
  jne .L277
  .L273x:
  mov rdx, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov rax, [rdx+8]
  mov rax, [rbp-48]
  mov qword ptr [rbp-128], rax
  mov rdx, rax
  mov qword ptr [rbp-128], 0
  mov rax, [rdx]
  mov qword ptr [rbp-136], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-144], rax
  mov rdx, rax
  mov qword ptr [rbp-144], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-152], rax
  mov rax, 1
  mov qword ptr [rbp-160], rax
  call rt_alloc32
  mov qword ptr [rbp-168], rax
  mov rax, [rbp-136]
  mov qword ptr [rbp-136], 0
  mov rdx, [rbp-168]
  mov qword ptr [rdx], rax
  mov rax, [rbp-152]
  mov qword ptr [rbp-152], 0
  mov rdx, [rbp-168]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-160]
  mov rdx, [rbp-168]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-168], 0
  jmp .L278
  .L277:
  cmp qword ptr [rbp-72], 0
  jne .L279
  .L277x:
  mov rdx, [rbp-64]
  mov rax, [rdx+8]
  mov rdx, [rbp-64]
  mov rax, [rdx+16]
  mov rdx, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov rax, [rdx+24]
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  jmp .L280
  .L279:
  cmp qword ptr [rbp-72], 1
  jne .L281
  .L279x:
  mov rdx, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov rax, [rdx+8]
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  jmp .L282
  .L281:
  cmp qword ptr [rbp-72], 3
  jne .L283
  .L281x:
  mov rdx, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov rax, [rdx+8]
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  jmp .L284
  .L283:
  cmp qword ptr [rbp-72], 12
  jne .L285
  .L283x:
  mov rdx, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov rax, [rdx+8]
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  jmp .L286
  .L285:
  cmp qword ptr [rbp-72], 18
  jne .L287
  .L285x:
  mov rdx, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov rax, [rdx+8]
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  jmp .L288
  .L287:
  cmp qword ptr [rbp-72], 13
  jne .L289
  .L287x:
  mov rdx, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov rax, [rdx+8]
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  jmp .L290
  .L289:
  cmp qword ptr [rbp-72], 14
  jne .L291
  .L289x:
  mov rdx, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov rax, [rdx+8]
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  jmp .L292
  .L291:
  cmp qword ptr [rbp-72], 4
  jne .L293
  .L291x:
  mov rdx, [rbp-64]
  mov rax, [rdx+8]
  mov rdx, [rbp-64]
  mov rax, [rdx+16]
  mov rdx, [rbp-64]
  mov rax, [rdx+24]
  mov rdx, [rbp-64]
  mov rax, [rdx+32]
  mov qword ptr [rbp-272], rax
  mov rdx, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov rax, [rdx+40]
  mov qword ptr [rbp-280], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-288], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-296], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-304], rax
  mov r12, 0
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-312], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-320], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-328], rax
  mov rax, 0
  mov qword ptr [rbp-336], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-344], rax
  mov rax, [rbp-272]
  mov qword ptr [rbp-352], rax
  mov rdi, [rbp-312]
  mov rsi, [rbp-320]
  mov rdx, [rbp-328]
  mov rcx, [rbp-336]
  mov r8, [rbp-344]
  mov r9, rax
  call vuna_Vuna_x46_Compiler_x46_Lowering_x46_Checks_x46_termUseFuel
  mov qword ptr [rbp-48], rax
  mov rax, [rbp-280]
  mov qword ptr [rbp-56], rax
  mov rbx, [rbp-288]
  mov rax, [rbp-296]
  mov qword ptr [rbp-24], rax
  mov rax, [rbp-304]
  mov qword ptr [rbp-32], rax
  jmp .L270
  .L293:
  cmp qword ptr [rbp-72], 5
  jne .L295
  .L293x:
  mov rdx, [rbp-64]
  mov rax, [rdx+8]
  mov rdx, [rbp-64]
  mov rax, [rdx+16]
  mov rdx, [rbp-64]
  mov rax, [rdx+24]
  mov rdx, [rbp-64]
  mov rax, [rdx+32]
  mov rdx, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov rax, [rdx+40]
  mov qword ptr [rbp-392], rax
  sub rbx, 1
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], rax
  mov rax, [rbp-392]
  mov qword ptr [rbp-56], rax
  jmp .L270
  .L295:
  cmp qword ptr [rbp-72], 6
  jne .L297
  .L295x:
  mov rdx, [rbp-64]
  mov rax, [rdx+8]
  mov qword ptr [rbp-400], rax
  mov rdx, [rbp-64]
  mov rax, [rdx+16]
  mov qword ptr [rbp-408], rax
  mov rdx, [rbp-64]
  mov rax, [rdx+24]
  mov qword ptr [rbp-416], rax
  mov rdx, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov rax, [rdx+32]
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-432], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-440], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-448], rax
  test r12, r12
  je .L299
  mov rdi, [rbp-416]
  mov qword ptr [rbp-416], 0
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_rigIsErased
  mov qword ptr [rbp-464], rax
  mov rdi, rax
  call vuna_Base_x46_Data_x46_Bool_x46_not
  jmp .L300
  .L299:
  mov rax, 0
  .L300:
  mov qword ptr [rbp-456], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-472], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-480], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-488], rax
  mov r11, r12
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-504], rax
  mov rax, [rbp-400]
  mov qword ptr [rbp-400], 0
  mov qword ptr [rbp-512], rax
  mov rdi, [rbp-472]
  mov rsi, [rbp-480]
  mov rdx, [rbp-488]
  mov rcx, r11
  mov r8, [rbp-504]
  mov r9, rax
  call vuna_Vuna_x46_Compiler_x46_Lowering_x46_Checks_x46_termUseFuel
  mov qword ptr [rbp-48], rax
  mov rax, [rbp-408]
  mov qword ptr [rbp-408], 0
  mov qword ptr [rbp-56], rax
  mov rax, [rbp-432]
  mov qword ptr [rbp-432], 0
  mov rbx, rax
  mov rax, [rbp-440]
  mov qword ptr [rbp-440], 0
  mov qword ptr [rbp-24], rax
  mov rax, [rbp-448]
  mov qword ptr [rbp-448], 0
  mov qword ptr [rbp-32], rax
  mov rax, [rbp-456]
  mov r12, rax
  jmp .L270
  .L297:
  cmp qword ptr [rbp-72], 7
  jne .L301
  .L297x:
  mov rdx, [rbp-64]
  mov rax, [rdx+8]
  mov rdx, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-528], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-536], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-544], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-552], rax
  mov r11, r12
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-568], rax
  mov rax, [rbp-528]
  mov qword ptr [rbp-528], 0
  mov qword ptr [rbp-576], rax
  mov rdi, [rbp-536]
  mov rsi, [rbp-544]
  mov qword ptr [rbp-544], 0
  mov rdx, [rbp-552]
  mov qword ptr [rbp-552], 0
  mov rcx, r11
  mov r8, [rbp-568]
  mov qword ptr [rbp-568], 0
  mov r9, rax
  mov rsp, rbp
  pop rbp
  pop r12
  pop rbx
  jmp vuna_Vuna_x46_Compiler_x46_Lowering_x46_Checks_x46_termUseArgsFuel
  .L301:
  cmp qword ptr [rbp-72], 8
  jne .L303
  .L301x:
  mov rdx, [rbp-64]
  mov rax, [rdx+8]
  mov rdx, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-592], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-600], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-608], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-616], rax
  mov r11, r12
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-632], rax
  mov rax, [rbp-592]
  mov qword ptr [rbp-592], 0
  mov qword ptr [rbp-640], rax
  mov rdi, [rbp-600]
  mov rsi, [rbp-608]
  mov qword ptr [rbp-608], 0
  mov rdx, [rbp-616]
  mov qword ptr [rbp-616], 0
  mov rcx, r11
  mov r8, [rbp-632]
  mov qword ptr [rbp-632], 0
  mov r9, rax
  mov rsp, rbp
  pop rbp
  pop r12
  pop rbx
  jmp vuna_Vuna_x46_Compiler_x46_Lowering_x46_Checks_x46_termUseArgsFuel
  .L303:
  cmp qword ptr [rbp-72], 17
  jne .L305
  .L303x:
  mov rdx, [rbp-64]
  mov rax, [rdx+8]
  mov rdx, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-656], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-664], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-672], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-680], rax
  mov rax, 0
  mov qword ptr [rbp-688], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-696], rax
  mov rax, [rbp-656]
  mov qword ptr [rbp-656], 0
  mov qword ptr [rbp-704], rax
  mov rdi, [rbp-664]
  mov rsi, [rbp-672]
  mov qword ptr [rbp-672], 0
  mov rdx, [rbp-680]
  mov qword ptr [rbp-680], 0
  mov rcx, [rbp-688]
  mov r8, [rbp-696]
  mov qword ptr [rbp-696], 0
  mov r9, rax
  mov rsp, rbp
  pop rbp
  pop r12
  pop rbx
  jmp vuna_Vuna_x46_Compiler_x46_Lowering_x46_Checks_x46_termUseArgsFuel
  .L305:
  cmp qword ptr [rbp-72], 10
  jne .L307
  .L305x:
  mov rdx, [rbp-64]
  mov rax, [rdx+8]
  mov qword ptr [rbp-712], rax
  mov rdx, [rbp-64]
  mov rax, [rdx+16]
  mov rdx, [rbp-64]
  mov rax, [rdx+24]
  mov rdx, [rbp-64]
  mov rax, [rdx+32]
  mov rdx, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov rax, [rdx+40]
  sub rbx, 1
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], rax
  mov rax, [rbp-712]
  mov qword ptr [rbp-56], rax
  jmp .L270
  .L307:
  cmp qword ptr [rbp-72], 11
  jne .L309
  .L307x:
  mov rdx, [rbp-64]
  mov rax, [rdx+8]
  mov qword ptr [rbp-752], rax
  mov rdx, [rbp-64]
  mov rax, [rdx+16]
  mov rdx, [rbp-64]
  mov rax, [rdx+24]
  mov rdx, [rbp-64]
  mov rax, [rdx+32]
  mov rdx, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov rax, [rdx+40]
  mov qword ptr [rbp-784], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-792], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-800], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-808], rax
  mov qword ptr [rbp-816], r12
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-824], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-832], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-840], rax
  mov r11, r12
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-856], rax
  mov rax, [rbp-752]
  mov qword ptr [rbp-864], rax
  mov rdi, [rbp-824]
  mov rsi, [rbp-832]
  mov rdx, [rbp-840]
  mov rcx, r11
  mov r8, [rbp-856]
  mov r9, rax
  call vuna_Vuna_x46_Compiler_x46_Lowering_x46_Checks_x46_termUseFuel
  mov qword ptr [rbp-48], rax
  mov rax, [rbp-784]
  mov qword ptr [rbp-56], rax
  mov rbx, [rbp-792]
  mov rax, [rbp-800]
  mov qword ptr [rbp-24], rax
  mov rax, [rbp-808]
  mov qword ptr [rbp-32], rax
  mov rax, r12
  mov r12, rax
  jmp .L270
  .L309:
  cmp qword ptr [rbp-72], 9
  jne .L311
  .L309x:
  mov rdx, [rbp-64]
  mov rax, [rdx+8]
  mov qword ptr [rbp-872], rax
  mov rdx, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-880], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-888], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-896], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-904], rax
  mov qword ptr [rbp-912], r12
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-920], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-928], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-936], rax
  mov r11, r12
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-952], rax
  mov rax, [rbp-872]
  mov qword ptr [rbp-872], 0
  mov qword ptr [rbp-960], rax
  mov rdi, [rbp-920]
  mov rsi, [rbp-928]
  mov qword ptr [rbp-928], 0
  mov rdx, [rbp-936]
  mov qword ptr [rbp-936], 0
  mov rcx, r11
  mov r8, [rbp-952]
  mov qword ptr [rbp-952], 0
  mov r9, rax
  mov qword ptr [rbp-960], 0
  call vuna_Vuna_x46_Compiler_x46_Lowering_x46_Checks_x46_termUseFuel
  mov qword ptr [rbp-968], rax
  mov rax, [rbp-880]
  mov qword ptr [rbp-880], 0
  mov qword ptr [rbp-976], rax
  mov rdi, [rbp-888]
  mov rsi, [rbp-896]
  mov qword ptr [rbp-896], 0
  mov rdx, [rbp-904]
  mov qword ptr [rbp-904], 0
  mov rcx, r12
  mov r8, [rbp-968]
  mov qword ptr [rbp-968], 0
  mov r9, rax
  mov rsp, rbp
  pop rbp
  pop r12
  pop rbx
  jmp vuna_Vuna_x46_Compiler_x46_Lowering_x46_Checks_x46_termUseAltsFuel
  .L311:
  cmp qword ptr [rbp-72], 15
  jne .L313
  .L311x:
  mov rdx, [rbp-64]
  mov rax, [rdx+8]
  mov qword ptr [rbp-984], rax
  mov rdx, [rbp-64]
  mov rax, [rdx+16]
  mov qword ptr [rbp-992], rax
  mov rdx, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov rax, [rdx+24]
  mov qword ptr [rbp-1000], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-1008], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-1016], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-1024], rax
  mov qword ptr [rbp-1032], r12
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-1040], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-1048], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-1056], rax
  mov qword ptr [rbp-1064], r12
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-1072], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-1080], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-1088], rax
  mov r11, r12
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-1104], rax
  mov rax, [rbp-984]
  mov qword ptr [rbp-1112], rax
  mov rdi, [rbp-1072]
  mov rsi, [rbp-1080]
  mov rdx, [rbp-1088]
  mov rcx, r11
  mov r8, [rbp-1104]
  mov r9, rax
  call vuna_Vuna_x46_Compiler_x46_Lowering_x46_Checks_x46_termUseFuel
  mov qword ptr [rbp-1120], rax
  mov rax, [rbp-992]
  mov qword ptr [rbp-1128], rax
  mov rdi, [rbp-1040]
  mov rsi, [rbp-1048]
  mov rdx, [rbp-1056]
  mov rcx, r12
  mov r8, [rbp-1120]
  mov r9, rax
  call vuna_Vuna_x46_Compiler_x46_Lowering_x46_Checks_x46_termUseFuel
  mov qword ptr [rbp-48], rax
  mov rax, [rbp-1000]
  mov qword ptr [rbp-56], rax
  mov rbx, [rbp-1008]
  mov rax, [rbp-1016]
  mov qword ptr [rbp-24], rax
  mov rax, [rbp-1024]
  mov qword ptr [rbp-32], rax
  mov rax, [rbp-1032]
  mov r12, rax
  jmp .L270
  .L313:
  call rt_trap_impossible
  .L314:
  .L312:
  .L310:
  .L308:
  .L306:
  .L304:
  .L302:
  .L298:
  .L296:
  .L294:
  .L292:
  .L290:
  .L288:
  .L286:
  .L284:
  .L282:
  .L280:
  .L278:
  .L274:
  .L272:
  mov rsp, rbp
  pop rbp
  pop r12
  pop rbx
  ret
.globl vuna_Vuna_x46_Compiler_x46_Lowering_x46_Checks_x46_termUseArgsFuel
vuna_Vuna_x46_Compiler_x46_Lowering_x46_Checks_x46_termUseArgsFuel:
  push rbx
  push r12
  push rbp
  mov rbp, rsp
  sub rsp, 208
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-208], 0
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-16], 0
  mov rbx, rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  mov r12, rcx
  mov qword ptr [rbp-48], r8
  mov qword ptr [rbp-56], r9
  .L315:
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-64], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-72], rax
  cmp qword ptr [rbp-72], 1
  jne .L316
  mov rdx, [rbp-64]
  mov rax, [rdx+8]
  mov qword ptr [rbp-80], rax
  mov rdx, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-88], rax
  mov rax, [rbp-80]
  mov qword ptr [rbp-96], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-104], rax
  mov rdx, [rbp-96]
  mov rax, [rdx+8]
  mov qword ptr [rbp-112], rax
  test rbx, rbx
  jg .L318
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  jmp .L319
  .L318:
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-120], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-128], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-136], rax
  mov qword ptr [rbp-144], r12
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-152], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-160], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-168], rax
  test r12, r12
  je .L320
  mov rdi, [rbp-112]
  mov qword ptr [rbp-112], 0
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_rigIsErased
  mov qword ptr [rbp-176], rax
  mov rdi, rax
  call vuna_Base_x46_Data_x46_Bool_x46_not
  jmp .L321
  .L320:
  mov rax, 0
  .L321:
  mov qword ptr [rbp-184], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-192], rax
  mov rax, [rbp-104]
  mov qword ptr [rbp-104], 0
  mov qword ptr [rbp-200], rax
  mov rdi, [rbp-152]
  mov rsi, [rbp-160]
  mov qword ptr [rbp-160], 0
  mov rdx, [rbp-168]
  mov qword ptr [rbp-168], 0
  mov rcx, [rbp-184]
  mov r8, [rbp-192]
  mov r9, rax
  call vuna_Vuna_x46_Compiler_x46_Lowering_x46_Checks_x46_termUseFuel
  mov qword ptr [rbp-48], rax
  mov rax, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov qword ptr [rbp-56], rax
  mov rax, [rbp-120]
  mov qword ptr [rbp-120], 0
  mov rbx, rax
  mov rax, [rbp-128]
  mov qword ptr [rbp-128], 0
  mov qword ptr [rbp-24], rax
  mov rax, [rbp-136]
  mov qword ptr [rbp-136], 0
  mov qword ptr [rbp-32], rax
  mov rax, [rbp-144]
  mov qword ptr [rbp-144], 0
  mov r12, rax
  jmp .L315
  .L319:
  jmp .L317
  .L316:
  cmp qword ptr [rbp-72], 0
  jne .L322
  .L316x:
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  jmp .L323
  .L322:
  call rt_trap_impossible
  .L323:
  .L317:
  mov rsp, rbp
  pop rbp
  pop r12
  pop rbx
  ret
.globl vuna_Vuna_x46_Compiler_x46_Lowering_x46_Checks_x46_termUseAltsFuel
vuna_Vuna_x46_Compiler_x46_Lowering_x46_Checks_x46_termUseAltsFuel:
  push rbx
  push r12
  push rbp
  mov rbp, rsp
  sub rsp, 176
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-176], 0
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-16], 0
  mov rbx, rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  mov r12, rcx
  mov qword ptr [rbp-48], r8
  mov qword ptr [rbp-56], r9
  .L324:
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-64], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-72], rax
  cmp qword ptr [rbp-72], 1
  jne .L325
  mov rdx, [rbp-64]
  mov rax, [rdx+8]
  mov qword ptr [rbp-80], rax
  mov rdx, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-88], rax
  test rbx, rbx
  jg .L327
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  jmp .L328
  .L327:
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-96], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-104], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-112], rax
  mov qword ptr [rbp-120], r12
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-128], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-136], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-144], rax
  mov qword ptr [rbp-152], r12
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-160], rax
  mov rdi, [rbp-80]
  mov qword ptr [rbp-80], 0
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_caseAltBody
  mov qword ptr [rbp-168], rax
  mov rdi, [rbp-128]
  mov rsi, [rbp-136]
  mov rdx, [rbp-144]
  mov rcx, r12
  mov r8, [rbp-160]
  mov r9, rax
  call vuna_Vuna_x46_Compiler_x46_Lowering_x46_Checks_x46_termUseFuel
  mov qword ptr [rbp-48], rax
  mov rax, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov qword ptr [rbp-56], rax
  mov rbx, [rbp-96]
  mov rax, [rbp-104]
  mov qword ptr [rbp-24], rax
  mov rax, [rbp-112]
  mov qword ptr [rbp-32], rax
  mov rax, [rbp-120]
  mov r12, rax
  jmp .L324
  .L328:
  jmp .L326
  .L325:
  cmp qword ptr [rbp-72], 0
  jne .L329
  .L325x:
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  jmp .L330
  .L329:
  call rt_trap_impossible
  .L330:
  .L326:
  mov rsp, rbp
  pop rbp
  pop r12
  pop rbx
  ret
.globl vuna_Vuna_x46_Compiler_x46_Lowering_x46_Checks_x46_termUseInto
vuna_Vuna_x46_Compiler_x46_Lowering_x46_Checks_x46_termUseInto:
  push rbp
  mov rbp, rsp
  sub rsp, 128
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  .L331:
  mov rdi, [rbp-32]
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_termSize
  mov qword ptr [rbp-40], rax
  mov rdi, rax
  call vuna_Vuna_x46_Compiler_x46_Lowering_x46_Checks_x46_useBudgetFor
  mov qword ptr [rbp-48], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-56], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-64], rax
  mov rax, 1
  mov qword ptr [rbp-72], rax
  call rt_alloc16
  mov qword ptr [rbp-80], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov qword ptr [rbp-88], rdx
  mov rax, [rip + rt_caf_Vuna_x46_Compiler_x46_Lowering_x46_Checks_x46_noUseFlags]
  mov qword ptr [rbp-96], rax
  mov rax, 0
  mov qword ptr [rbp-104], rax
  call rt_alloc32
  mov qword ptr [rbp-112], rax
  mov rax, [rbp-88]
  mov rdx, [rbp-112]
  mov qword ptr [rdx], rax
  mov rax, [rbp-96]
  mov rdx, [rbp-112]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-104]
  mov rdx, [rbp-112]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-120], rdx
  mov rax, [rbp-32]
  mov qword ptr [rbp-128], rax
  mov rdi, [rbp-48]
  mov rsi, [rbp-56]
  mov rdx, [rbp-64]
  mov rcx, [rbp-72]
  mov r8, [rbp-120]
  mov r9, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Lowering_x46_Checks_x46_termUseFuel
.globl vuna_Vuna_x46_Compiler_x46_Lowering_x46_Checks_x46_runtimeNamesOf
vuna_Vuna_x46_Compiler_x46_Lowering_x46_Checks_x46_runtimeNamesOf:
  push rbp
  mov rbp, rsp
  sub rsp, 80
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L332:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-32], rax
  cmp qword ptr [rbp-32], 1
  jne .L333
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov qword ptr [rbp-40], rax
  mov rdx, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-48], rax
  mov rdi, [rbp-40]
  mov qword ptr [rbp-40], 0
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_dtDefName
  mov qword ptr [rbp-56], rax
  mov rdi, [rbp-48]
  mov qword ptr [rbp-48], 0
  call vuna_Vuna_x46_Compiler_x46_Lowering_x46_Checks_x46_runtimeNamesOf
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
  mov qword ptr [rbp-72], 0
  jmp .L334
  .L333:
  cmp qword ptr [rbp-32], 0
  jne .L335
  .L333x:
  call rt_alloc16
  mov qword ptr [rbp-80], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  mov qword ptr [rbp-80], 0
  jmp .L336
  .L335:
  call rt_trap_impossible
  .L336:
  .L334:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Lowering_x46_Checks_x46_checkTermScopes_lam340
vuna_Vuna_x46_Compiler_x46_Lowering_x46_Checks_x46_checkTermScopes_lam340:
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-32], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov rax, [rdi+24]
  mov qword ptr [rbp-24], rax
  mov rax, rsi
  mov rdi, [rbp-16]
  mov rsi, [rbp-24]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Lowering_x46_Checks_x46_checkAltScopes
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Lowering_x46_Checks_x46_checkTermScopes_lam343
vuna_Vuna_x46_Compiler_x46_Lowering_x46_Checks_x46_checkTermScopes_lam343:
  push rbp
  mov rbp, rsp
  sub rsp, 80
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-40], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov rax, [rdi+24]
  mov qword ptr [rbp-24], rax
  mov rax, [rdi+32]
  mov qword ptr [rbp-32], rax
  mov rax, rsi
  mov rax, [rbp-16]
  mov qword ptr [rbp-48], rax
  mov rdi, [rbp-24]
  mov qword ptr [rbp-24], 0
  call vuna_Base_x46_Data_x46_List_x46_length
  mov qword ptr [rbp-56], rax
  mov rdi, rax
  mov qword ptr [rbp-56], 0
  call rt_nat_to_int
  mov qword ptr [rbp-64], rax
  mov rdi, [rbp-48]
  mov rsi, rax
  call rt_add
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-80], rax
  mov rdi, [rbp-72]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Lowering_x46_Checks_x46_checkTermScopes
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Lowering_x46_Checks_x46_checkTermScopes_lam349
vuna_Vuna_x46_Compiler_x46_Lowering_x46_Checks_x46_checkTermScopes_lam349:
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-32], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov rax, [rdi+24]
  mov qword ptr [rbp-24], rax
  mov rax, rsi
  mov rdi, [rbp-16]
  mov rsi, [rbp-24]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Lowering_x46_Checks_x46_checkTermScopes
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Lowering_x46_Checks_x46_checkTermScopes_lam348
vuna_Vuna_x46_Compiler_x46_Lowering_x46_Checks_x46_checkTermScopes_lam348:
  push rbp
  mov rbp, rsp
  sub rsp, 64
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-40], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov rax, [rdi+24]
  mov qword ptr [rbp-24], rax
  mov rax, [rdi+32]
  mov qword ptr [rbp-32], rax
  mov rax, rsi
  mov rdi, [rbp-16]
  mov rsi, [rbp-24]
  mov qword ptr [rbp-24], 0
  call vuna_Vuna_x46_Compiler_x46_Lowering_x46_Checks_x46_checkTermScopes
  mov qword ptr [rbp-48], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-56], rax
  lea rax, [rip + vuna_Vuna_x46_Compiler_x46_Lowering_x46_Checks_x46_checkTermScopes_lam349]
  mov rdx, [rbp-56]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-56]
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-16]
  mov rdx, [rbp-56]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rdx, [rbp-56]
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-64], rax
  mov rdi, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Common_x46_bind
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Lowering_x46_Checks_x46_checkTermScopes_lam352
vuna_Vuna_x46_Compiler_x46_Lowering_x46_Checks_x46_checkTermScopes_lam352:
  push rbp
  mov rbp, rsp
  sub rsp, 48
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-32], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov rax, [rdi+24]
  mov qword ptr [rbp-24], rax
  mov rax, rsi
  mov rax, [rbp-16]
  add rax, 1
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-40], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-48], rax
  mov rdi, [rbp-40]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Lowering_x46_Checks_x46_checkTermScopes
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Lowering_x46_Checks_x46_checkTermScopes_lam355
vuna_Vuna_x46_Compiler_x46_Lowering_x46_Checks_x46_checkTermScopes_lam355:
  push rbp
  mov rbp, rsp
  sub rsp, 48
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-32], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov rax, [rdi+24]
  mov qword ptr [rbp-24], rax
  mov rax, rsi
  mov rax, [rbp-16]
  add rax, 1
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-40], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-48], rax
  mov rdi, [rbp-40]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Lowering_x46_Checks_x46_checkTermScopes
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Lowering_x46_Checks_x46_checkTermScopes_lam364
vuna_Vuna_x46_Compiler_x46_Lowering_x46_Checks_x46_checkTermScopes_lam364:
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-32], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov rax, [rdi+24]
  mov qword ptr [rbp-24], rax
  mov rax, rsi
  mov rdi, [rbp-16]
  mov rsi, [rbp-24]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Lowering_x46_Checks_x46_checkTermScopes
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Lowering_x46_Checks_x46_checkTermScopes
vuna_Vuna_x46_Compiler_x46_Lowering_x46_Checks_x46_checkTermScopes:
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 896
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-896], 0
  mov qword ptr [rbp-824], 0
  mov qword ptr [rbp-808], 0
  mov qword ptr [rbp-784], 0
  mov qword ptr [rbp-760], 0
  mov qword ptr [rbp-736], 0
  mov qword ptr [rbp-712], 0
  mov qword ptr [rbp-688], 0
  mov qword ptr [rbp-664], 0
  mov qword ptr [rbp-640], 0
  mov qword ptr [rbp-616], 0
  mov qword ptr [rbp-568], 0
  mov qword ptr [rbp-560], 0
  mov qword ptr [rbp-512], 0
  mov qword ptr [rbp-480], 0
  mov qword ptr [rbp-448], 0
  mov qword ptr [rbp-392], 0
  mov qword ptr [rbp-376], 0
  mov qword ptr [rbp-368], 0
  mov qword ptr [rbp-304], 0
  mov qword ptr [rbp-296], 0
  mov qword ptr [rbp-288], 0
  mov qword ptr [rbp-216], 0
  mov qword ptr [rbp-208], 0
  mov qword ptr [rbp-200], 0
  mov qword ptr [rbp-192], 0
  mov qword ptr [rbp-128], 0
  mov qword ptr [rbp-112], 0
  mov qword ptr [rbp-16], 0
  mov rbx, rdi
  mov qword ptr [rbp-24], rsi
  .L337:
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 9
  jne .L338
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-48], rax
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-56], rax
  mov rax, rbx
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-64], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-72], rax
  mov rdi, [rbp-64]
  mov rsi, rax
  mov qword ptr [rbp-72], 0
  call vuna_Vuna_x46_Compiler_x46_Lowering_x46_Checks_x46_checkTermScopes
  mov qword ptr [rbp-80], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-88], rax
  lea rax, [rip + vuna_Vuna_x46_Compiler_x46_Lowering_x46_Checks_x46_checkTermScopes_lam340]
  mov rdx, [rbp-88]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-88]
  mov qword ptr [rdx+8], 1
  mov rax, rbx
  mov rdx, [rbp-88]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov rdx, [rbp-88]
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  mov qword ptr [rbp-88], 0
  mov qword ptr [rbp-96], rax
  mov rdi, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Common_x46_bind
  .L338:
  cmp qword ptr [rbp-40], 11
  jne .L341
  .L338x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-104], rax
  mov rdx, [rbp-32]
  mov rax, [rdx+16]
  mov rdx, [rbp-32]
  mov rax, [rdx+24]
  mov qword ptr [rbp-120], rax
  mov rdx, [rbp-32]
  mov rax, [rdx+32]
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+40]
  mov qword ptr [rbp-136], rax
  mov rax, rbx
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-144], rax
  mov rax, [rbp-104]
  mov qword ptr [rbp-104], 0
  mov qword ptr [rbp-152], rax
  mov rdi, [rbp-144]
  mov rsi, rax
  mov qword ptr [rbp-152], 0
  call vuna_Vuna_x46_Compiler_x46_Lowering_x46_Checks_x46_checkTermScopes
  mov qword ptr [rbp-160], rax
  mov rdi, 40
  call rt_alloc_fast
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-168], rax
  lea rax, [rip + vuna_Vuna_x46_Compiler_x46_Lowering_x46_Checks_x46_checkTermScopes_lam343]
  mov rdx, [rbp-168]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-168]
  mov qword ptr [rdx+8], 1
  mov rax, rbx
  mov rdx, [rbp-168]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-120]
  mov qword ptr [rbp-120], 0
  mov rdx, [rbp-168]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-136]
  mov qword ptr [rbp-136], 0
  mov rdx, [rbp-168]
  mov qword ptr [rdx+32], rax
  mov rax, rdx
  mov qword ptr [rbp-168], 0
  mov qword ptr [rbp-176], rax
  mov rdi, [rbp-160]
  mov qword ptr [rbp-160], 0
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Common_x46_bind
  .L341:
  cmp qword ptr [rbp-40], 10
  jne .L344
  .L341x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-184], rax
  mov rdx, [rbp-32]
  mov rax, [rdx+16]
  mov rdx, [rbp-32]
  mov rax, [rdx+24]
  mov rdx, [rbp-32]
  mov rax, [rdx+32]
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+40]
  mov rax, [rbp-184]
  mov qword ptr [rbp-24], rax
  jmp .L337
  .L344:
  cmp qword ptr [rbp-40], 15
  jne .L346
  .L344x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-224], rax
  mov rdx, [rbp-32]
  mov rax, [rdx+16]
  mov qword ptr [rbp-232], rax
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+24]
  mov qword ptr [rbp-240], rax
  mov rax, rbx
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-248], rax
  mov rax, [rbp-224]
  mov qword ptr [rbp-224], 0
  mov qword ptr [rbp-256], rax
  mov rdi, [rbp-248]
  mov rsi, rax
  mov qword ptr [rbp-256], 0
  call vuna_Vuna_x46_Compiler_x46_Lowering_x46_Checks_x46_checkTermScopes
  mov qword ptr [rbp-264], rax
  mov rdi, 40
  call rt_alloc_fast
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-272], rax
  lea rax, [rip + vuna_Vuna_x46_Compiler_x46_Lowering_x46_Checks_x46_checkTermScopes_lam348]
  mov rdx, [rbp-272]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-272]
  mov qword ptr [rdx+8], 1
  mov rax, rbx
  mov rdx, [rbp-272]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-232]
  mov qword ptr [rbp-232], 0
  mov rdx, [rbp-272]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-240]
  mov qword ptr [rbp-240], 0
  mov rdx, [rbp-272]
  mov qword ptr [rdx+32], rax
  mov rax, rdx
  mov qword ptr [rbp-272], 0
  mov qword ptr [rbp-280], rax
  mov rdi, [rbp-264]
  mov qword ptr [rbp-264], 0
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Common_x46_bind
  .L346:
  cmp qword ptr [rbp-40], 4
  jne .L350
  .L346x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov rdx, [rbp-32]
  mov rax, [rdx+16]
  mov rdx, [rbp-32]
  mov rax, [rdx+24]
  mov rdx, [rbp-32]
  mov rax, [rdx+32]
  mov qword ptr [rbp-312], rax
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+40]
  mov qword ptr [rbp-320], rax
  mov rax, rbx
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-328], rax
  mov rax, [rbp-312]
  mov qword ptr [rbp-312], 0
  mov qword ptr [rbp-336], rax
  mov rdi, [rbp-328]
  mov rsi, rax
  mov qword ptr [rbp-336], 0
  call vuna_Vuna_x46_Compiler_x46_Lowering_x46_Checks_x46_checkTermScopes
  mov qword ptr [rbp-344], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-352], rax
  lea rax, [rip + vuna_Vuna_x46_Compiler_x46_Lowering_x46_Checks_x46_checkTermScopes_lam352]
  mov rdx, [rbp-352]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-352]
  mov qword ptr [rdx+8], 1
  mov rax, rbx
  mov rdx, [rbp-352]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-320]
  mov qword ptr [rbp-320], 0
  mov rdx, [rbp-352]
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  mov qword ptr [rbp-352], 0
  mov qword ptr [rbp-360], rax
  mov rdi, [rbp-344]
  mov qword ptr [rbp-344], 0
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Common_x46_bind
  .L350:
  cmp qword ptr [rbp-40], 5
  jne .L353
  .L350x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov rdx, [rbp-32]
  mov rax, [rdx+16]
  mov rdx, [rbp-32]
  mov rax, [rdx+24]
  mov qword ptr [rbp-384], rax
  mov rdx, [rbp-32]
  mov rax, [rdx+32]
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+40]
  mov qword ptr [rbp-400], rax
  mov rax, rbx
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-408], rax
  mov rax, [rbp-384]
  mov qword ptr [rbp-384], 0
  mov qword ptr [rbp-416], rax
  mov rdi, [rbp-408]
  mov rsi, rax
  mov qword ptr [rbp-416], 0
  call vuna_Vuna_x46_Compiler_x46_Lowering_x46_Checks_x46_checkTermScopesSlot
  mov qword ptr [rbp-424], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-432], rax
  lea rax, [rip + vuna_Vuna_x46_Compiler_x46_Lowering_x46_Checks_x46_checkTermScopes_lam355]
  mov rdx, [rbp-432]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-432]
  mov qword ptr [rdx+8], 1
  mov rax, rbx
  mov rdx, [rbp-432]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-400]
  mov qword ptr [rbp-400], 0
  mov rdx, [rbp-432]
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  mov qword ptr [rbp-432], 0
  mov qword ptr [rbp-440], rax
  mov rdi, [rbp-424]
  mov qword ptr [rbp-424], 0
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Common_x46_bind
  .L353:
  cmp qword ptr [rbp-40], 17
  jne .L356
  .L353x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-456], rax
  mov rax, rbx
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-464], rax
  mov rax, [rbp-456]
  mov qword ptr [rbp-456], 0
  mov qword ptr [rbp-472], rax
  mov rdi, [rbp-464]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Vuna_x46_Compiler_x46_Lowering_x46_Checks_x46_checkTermScopesArgs
  .L356:
  cmp qword ptr [rbp-40], 8
  jne .L358
  .L356x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-488], rax
  mov rax, rbx
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-496], rax
  mov rax, [rbp-488]
  mov qword ptr [rbp-488], 0
  mov qword ptr [rbp-504], rax
  mov rdi, [rbp-496]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Vuna_x46_Compiler_x46_Lowering_x46_Checks_x46_checkTermScopesArgs
  .L358:
  cmp qword ptr [rbp-40], 7
  jne .L360
  .L358x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-520], rax
  mov rax, rbx
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-528], rax
  mov rax, [rbp-520]
  mov qword ptr [rbp-520], 0
  mov qword ptr [rbp-536], rax
  mov rdi, [rbp-528]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Vuna_x46_Compiler_x46_Lowering_x46_Checks_x46_checkTermScopesArgs
  .L360:
  cmp qword ptr [rbp-40], 6
  jne .L362
  .L360x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-544], rax
  mov rdx, [rbp-32]
  mov rax, [rdx+16]
  mov qword ptr [rbp-552], rax
  mov rdx, [rbp-32]
  mov rax, [rdx+24]
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+32]
  mov rax, rbx
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-576], rax
  mov rax, [rbp-544]
  mov qword ptr [rbp-544], 0
  mov qword ptr [rbp-584], rax
  mov rdi, [rbp-576]
  mov rsi, rax
  mov qword ptr [rbp-584], 0
  call vuna_Vuna_x46_Compiler_x46_Lowering_x46_Checks_x46_checkTermScopes
  mov qword ptr [rbp-592], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-600], rax
  lea rax, [rip + vuna_Vuna_x46_Compiler_x46_Lowering_x46_Checks_x46_checkTermScopes_lam364]
  mov rdx, [rbp-600]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-600]
  mov qword ptr [rdx+8], 1
  mov rax, rbx
  mov rdx, [rbp-600]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-552]
  mov qword ptr [rbp-552], 0
  mov rdx, [rbp-600]
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  mov qword ptr [rbp-600], 0
  mov qword ptr [rbp-608], rax
  mov rdi, [rbp-592]
  mov qword ptr [rbp-592], 0
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Common_x46_bind
  .L362:
  cmp qword ptr [rbp-40], 1
  jne .L365
  .L362x:
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+8]
  mov rax, 0
  mov qword ptr [rbp-624], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-632], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-624]
  mov rdx, [rbp-632]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-632], 0
  jmp .L366
  .L365:
  cmp qword ptr [rbp-40], 3
  jne .L367
  .L365x:
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+8]
  mov rax, 0
  mov qword ptr [rbp-648], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-656], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-648]
  mov rdx, [rbp-656]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-656], 0
  jmp .L368
  .L367:
  cmp qword ptr [rbp-40], 14
  jne .L369
  .L367x:
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+8]
  mov rax, 0
  mov qword ptr [rbp-672], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-680], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-672]
  mov rdx, [rbp-680]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-680], 0
  jmp .L370
  .L369:
  cmp qword ptr [rbp-40], 16
  jne .L371
  .L369x:
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+8]
  mov rax, 0
  mov qword ptr [rbp-696], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-704], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-696]
  mov rdx, [rbp-704]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-704], 0
  jmp .L372
  .L371:
  cmp qword ptr [rbp-40], 13
  jne .L373
  .L371x:
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+8]
  mov rax, 0
  mov qword ptr [rbp-720], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-728], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-720]
  mov rdx, [rbp-728]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-728], 0
  jmp .L374
  .L373:
  cmp qword ptr [rbp-40], 18
  jne .L375
  .L373x:
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+8]
  mov rax, 0
  mov qword ptr [rbp-744], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-752], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-744]
  mov rdx, [rbp-752]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-752], 0
  jmp .L376
  .L375:
  cmp qword ptr [rbp-40], 12
  jne .L377
  .L375x:
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+8]
  mov rax, 0
  mov qword ptr [rbp-768], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-776], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-768]
  mov rdx, [rbp-776]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-776], 0
  jmp .L378
  .L377:
  cmp qword ptr [rbp-40], 2
  jne .L379
  .L377x:
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+8]
  mov rax, 0
  mov qword ptr [rbp-792], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-800], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-792]
  mov rdx, [rbp-800]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-800], 0
  jmp .L380
  .L379:
  cmp qword ptr [rbp-40], 0
  jne .L381
  .L379x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov rdx, [rbp-32]
  mov rax, [rdx+16]
  mov qword ptr [rbp-816], rax
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+24]
  mov rax, [rbp-816]
  test rax, rax
  jl .L383
  mov rax, [rbp-816]
  cmp rax, rbx
  jge .L385
  mov rax, 0
  mov qword ptr [rbp-832], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-840], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-832]
  mov rdx, [rbp-840]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-840], 0
  jmp .L386
  .L385:
  lea rax, [rip + .Llit_6]
  mov qword ptr [rbp-848], rax
  mov rdi, [rbp-816]
  call rt_str_from_int
  mov rsi, rax
  mov rdi, [rbp-848]
  mov qword ptr [rbp-848], 0
  call rt_str_concat
  mov qword ptr [rbp-848], rax
  lea rax, [rip + .Llit_7]
  mov rsi, rax
  mov rdi, [rbp-848]
  mov qword ptr [rbp-848], 0
  call rt_str_concat
  mov qword ptr [rbp-848], rax
  mov rax, rbx
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-856], rax
  mov rdi, rax
  call rt_str_from_int
  mov rsi, rax
  mov rdi, [rbp-848]
  mov qword ptr [rbp-848], 0
  call rt_str_concat
  mov qword ptr [rbp-848], rax
  lea rax, [rip + .Llit_5]
  mov rsi, rax
  mov rdi, [rbp-848]
  mov qword ptr [rbp-848], 0
  call rt_str_concat
  mov qword ptr [rbp-848], rax
  mov qword ptr [rbp-864], rax
  mov rdi, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Diagnostic_x46_icInternal
  .L386:
  jmp .L384
  .L383:
  lea rax, [rip + .Llit_8]
  mov qword ptr [rbp-872], rax
  mov rdi, [rbp-816]
  call rt_str_from_int
  mov qword ptr [rbp-880], rax
  mov rdi, [rbp-872]
  mov qword ptr [rbp-872], 0
  mov rsi, rax
  mov qword ptr [rbp-880], 0
  call rt_str_concat
  mov qword ptr [rbp-888], rax
  mov rdi, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Diagnostic_x46_icInternal
  .L384:
  jmp .L382
  .L381:
  call rt_trap_impossible
  .L382:
  .L380:
  .L378:
  .L376:
  .L374:
  .L372:
  .L370:
  .L368:
  .L366:
  .L363:
  .L361:
  .L359:
  .L357:
  .L354:
  .L351:
  .L347:
  .L345:
  .L342:
  .L339:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Vuna_x46_Compiler_x46_Lowering_x46_Checks_x46_checkTermScopesMaybe
vuna_Vuna_x46_Compiler_x46_Lowering_x46_Checks_x46_checkTermScopesMaybe:
  push rbp
  mov rbp, rsp
  sub rsp, 64
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L387:
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 1
  jne .L388
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-48], rax
  mov rdi, [rbp-16]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Lowering_x46_Checks_x46_checkTermScopes
  .L388:
  cmp qword ptr [rbp-40], 0
  jne .L390
  .L388x:
  mov rax, 0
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
  mov qword ptr [rbp-64], 0
  jmp .L391
  .L390:
  call rt_trap_impossible
  .L391:
  .L389:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Lowering_x46_Checks_x46_checkTermScopesSlot_lam395
vuna_Vuna_x46_Compiler_x46_Lowering_x46_Checks_x46_checkTermScopesSlot_lam395:
  push rbp
  mov rbp, rsp
  sub rsp, 48
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-32], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov rax, [rdi+24]
  mov qword ptr [rbp-24], rax
  mov rax, rsi
  mov rax, [rbp-16]
  add rax, 1
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-40], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-48], rax
  mov rdi, [rbp-40]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Lowering_x46_Checks_x46_checkTermScopesMaybe
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Lowering_x46_Checks_x46_checkTermScopesSlot
vuna_Vuna_x46_Compiler_x46_Lowering_x46_Checks_x46_checkTermScopesSlot:
  push rbp
  mov rbp, rsp
  sub rsp, 128
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-128], 0
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L392:
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 1
  jne .L393
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-56], rax
  mov rdx, rax
  mov rax, [rdx]
  mov rdx, [rbp-56]
  mov rax, [rdx+8]
  mov qword ptr [rbp-72], rax
  mov rdx, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-80], rax
  mov rdi, [rbp-16]
  mov rsi, [rbp-72]
  mov qword ptr [rbp-72], 0
  call vuna_Vuna_x46_Compiler_x46_Lowering_x46_Checks_x46_checkTermScopesMaybe
  mov qword ptr [rbp-88], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-96], rax
  lea rax, [rip + vuna_Vuna_x46_Compiler_x46_Lowering_x46_Checks_x46_checkTermScopesSlot_lam395]
  mov rdx, [rbp-96]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-96]
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-16]
  mov rdx, [rbp-96]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov rdx, [rbp-96]
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  mov qword ptr [rbp-96], 0
  mov qword ptr [rbp-104], rax
  mov rdi, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Common_x46_bind
  .L393:
  cmp qword ptr [rbp-40], 0
  jne .L396
  .L393x:
  mov rax, 0
  mov qword ptr [rbp-112], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-120], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-112]
  mov rdx, [rbp-120]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-120], 0
  jmp .L397
  .L396:
  call rt_trap_impossible
  .L397:
  .L394:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Lowering_x46_Checks_x46_checkTermScopesArgs_lam401
vuna_Vuna_x46_Compiler_x46_Lowering_x46_Checks_x46_checkTermScopesArgs_lam401:
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-32], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov rax, [rdi+24]
  mov qword ptr [rbp-24], rax
  mov rax, rsi
  mov rdi, [rbp-16]
  mov rsi, [rbp-24]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Lowering_x46_Checks_x46_checkTermScopesArgs
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Lowering_x46_Checks_x46_checkTermScopesArgs
vuna_Vuna_x46_Compiler_x46_Lowering_x46_Checks_x46_checkTermScopesArgs:
  push rbp
  mov rbp, rsp
  sub rsp, 128
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-128], 0
  mov qword ptr [rbp-80], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L398:
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 1
  jne .L399
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-48], rax
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-56], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-64], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-72], rax
  mov rdx, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov rax, [rdx+8]
  mov rdi, [rbp-16]
  mov rsi, [rbp-72]
  mov qword ptr [rbp-72], 0
  call vuna_Vuna_x46_Compiler_x46_Lowering_x46_Checks_x46_checkTermScopes
  mov qword ptr [rbp-88], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-96], rax
  lea rax, [rip + vuna_Vuna_x46_Compiler_x46_Lowering_x46_Checks_x46_checkTermScopesArgs_lam401]
  mov rdx, [rbp-96]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-96]
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-16]
  mov rdx, [rbp-96]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov rdx, [rbp-96]
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  mov qword ptr [rbp-96], 0
  mov qword ptr [rbp-104], rax
  mov rdi, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Common_x46_bind
  .L399:
  cmp qword ptr [rbp-40], 0
  jne .L402
  .L399x:
  mov rax, 0
  mov qword ptr [rbp-112], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-120], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-112]
  mov rdx, [rbp-120]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-120], 0
  jmp .L403
  .L402:
  call rt_trap_impossible
  .L403:
  .L400:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Lowering_x46_Checks_x46_checkAltScopes_lam407
vuna_Vuna_x46_Compiler_x46_Lowering_x46_Checks_x46_checkAltScopes_lam407:
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-32], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov rax, [rdi+24]
  mov qword ptr [rbp-24], rax
  mov rax, rsi
  mov rdi, [rbp-16]
  mov rsi, [rbp-24]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Lowering_x46_Checks_x46_checkAltScopes
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Lowering_x46_Checks_x46_checkAltScopes
vuna_Vuna_x46_Compiler_x46_Lowering_x46_Checks_x46_checkAltScopes:
  push rbp
  mov rbp, rsp
  sub rsp, 144
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L404:
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 1
  jne .L405
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-48], rax
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-56], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-64], rax
  mov rdi, [rbp-48]
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_caseAltBinders
  mov qword ptr [rbp-72], rax
  mov rdi, rax
  mov qword ptr [rbp-72], 0
  call vuna_Base_x46_Data_x46_List_x46_length
  mov qword ptr [rbp-80], rax
  mov rdi, rax
  mov qword ptr [rbp-80], 0
  call rt_nat_to_int
  mov qword ptr [rbp-88], rax
  mov rdi, [rbp-64]
  mov rsi, rax
  call rt_add
  mov qword ptr [rbp-96], rax
  mov rdi, [rbp-48]
  mov qword ptr [rbp-48], 0
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_caseAltBody
  mov qword ptr [rbp-104], rax
  mov rdi, [rbp-96]
  mov rsi, rax
  mov qword ptr [rbp-104], 0
  call vuna_Vuna_x46_Compiler_x46_Lowering_x46_Checks_x46_checkTermScopes
  mov qword ptr [rbp-112], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-120], rax
  lea rax, [rip + vuna_Vuna_x46_Compiler_x46_Lowering_x46_Checks_x46_checkAltScopes_lam407]
  mov rdx, [rbp-120]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-120]
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-16]
  mov rdx, [rbp-120]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov rdx, [rbp-120]
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  mov qword ptr [rbp-120], 0
  mov qword ptr [rbp-128], rax
  mov rdi, [rbp-112]
  mov qword ptr [rbp-112], 0
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Common_x46_bind
  .L405:
  cmp qword ptr [rbp-40], 0
  jne .L408
  .L405x:
  mov rax, 0
  mov qword ptr [rbp-136], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-144], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-136]
  mov rdx, [rbp-144]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-144], 0
  jmp .L409
  .L408:
  call rt_trap_impossible
  .L409:
  .L406:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Lowering_x46_Checks_x46_checkAllDefScopes
vuna_Vuna_x46_Compiler_x46_Lowering_x46_Checks_x46_checkAllDefScopes:
  push rbp
  mov rbp, rsp
  sub rsp, 144
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-144], 0
  mov qword ptr [rbp-120], 0
  mov qword ptr [rbp-16], rdi
  .L410:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-32], rax
  cmp qword ptr [rbp-32], 1
  jne .L411
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov qword ptr [rbp-40], rax
  mov rdx, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-48], rax
  mov rdi, [rbp-40]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_dtDefBody
  mov qword ptr [rbp-56], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-64], rax
  cmp qword ptr [rbp-64], 0
  jne .L413
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-16], rax
  jmp .L410
  .L413:
  cmp qword ptr [rbp-64], 1
  jne .L415
  .L413x:
  mov rdx, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-72], rax
  mov rdi, 0
  mov rsi, rax
  call vuna_Vuna_x46_Compiler_x46_Lowering_x46_Checks_x46_checkTermScopes
  mov qword ptr [rbp-80], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-88], rax
  cmp qword ptr [rbp-88], 1
  jne .L417
  mov rdx, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-96], rax
  mov rdi, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rsi, rax
  mov qword ptr [rbp-96], 0
  call vuna_Vuna_x46_Compiler_x46_Lowering_x46_Checks_x46_defLocDiag
  mov qword ptr [rbp-104], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-112], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-104]
  mov qword ptr [rbp-104], 0
  mov rdx, [rbp-112]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-112], 0
  jmp .L418
  .L417:
  cmp qword ptr [rbp-88], 0
  jne .L419
  .L417x:
  mov rdx, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov rax, [rdx+8]
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-16], rax
  jmp .L410
  .L419:
  call rt_trap_impossible
  .L420:
  .L418:
  jmp .L416
  .L415:
  call rt_trap_impossible
  .L416:
  .L414:
  jmp .L412
  .L411:
  cmp qword ptr [rbp-32], 0
  jne .L421
  .L411x:
  mov rax, 0
  mov qword ptr [rbp-128], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-136], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-128]
  mov rdx, [rbp-136]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-136], 0
  jmp .L422
  .L421:
  call rt_trap_impossible
  .L422:
  .L412:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Lowering_x46_Checks_x46_termDepsInto
vuna_Vuna_x46_Compiler_x46_Lowering_x46_Checks_x46_termDepsInto:
  push rbp
  mov rbp, rsp
  sub rsp, 80
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  .L423:
  mov rdi, [rbp-32]
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_termSize
  mov qword ptr [rbp-40], rax
  mov rdi, rax
  call vuna_Vuna_x46_Compiler_x46_Lowering_x46_Checks_x46_useBudgetFor
  mov qword ptr [rbp-48], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-56], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-64], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-72], rax
  mov rdi, [rbp-48]
  mov rsi, [rbp-56]
  mov rdx, [rbp-64]
  mov rcx, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Lowering_x46_Checks_x46_termDepsIntoFuel
.globl vuna_Vuna_x46_Compiler_x46_Lowering_x46_Checks_x46_checkNoAxiomRuntimeGo
vuna_Vuna_x46_Compiler_x46_Lowering_x46_Checks_x46_checkNoAxiomRuntimeGo:
  push rbp
  mov rbp, rsp
  sub rsp, 240
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-240], 0
  mov qword ptr [rbp-144], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L424:
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 1
  jne .L425
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-48], rax
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-56], rax
  mov rdi, [rbp-48]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_dtDefBody
  mov qword ptr [rbp-64], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-72], rax
  cmp qword ptr [rbp-72], 0
  jne .L427
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-24], rax
  jmp .L424
  .L427:
  cmp qword ptr [rbp-72], 1
  jne .L429
  .L427x:
  mov rdx, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-80], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-88], rax
  call rt_alloc16
  mov qword ptr [rbp-96], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov qword ptr [rbp-104], rdx
  mov rax, [rbp-80]
  mov qword ptr [rbp-112], rax
  mov rdi, [rbp-88]
  mov rsi, [rbp-104]
  mov rdx, rax
  call vuna_Vuna_x46_Compiler_x46_Lowering_x46_Checks_x46_termDepsInto
  mov qword ptr [rbp-120], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-128], rax
  cmp qword ptr [rbp-128], 0
  jne .L431
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-24], rax
  jmp .L424
  .L431:
  cmp qword ptr [rbp-128], 1
  jne .L433
  .L431x:
  mov rdx, [rbp-120]
  mov rax, [rdx+8]
  mov qword ptr [rbp-136], rax
  mov rdx, [rbp-120]
  mov qword ptr [rbp-120], 0
  mov rax, [rdx+16]
  mov rdi, [rbp-48]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_dtDefSpan
  mov qword ptr [rbp-152], rax
  mov rdi, [rbp-48]
  mov qword ptr [rbp-48], 0
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_dtDefName
  mov qword ptr [rbp-160], rax
  mov rax, [rbp-136]
  mov qword ptr [rbp-168], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-176], rax
  mov rdx, rax
  mov qword ptr [rdx], 4
  mov rax, [rbp-168]
  mov qword ptr [rbp-168], 0
  mov rdx, [rbp-176]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-176], 0
  mov qword ptr [rbp-184], rax
  call rt_array_empty
  mov qword ptr [rbp-192], rax
  mov rax, 0
  mov qword ptr [rbp-200], rax
  mov rax, [rbp-136]
  mov qword ptr [rbp-136], 0
  mov qword ptr [rbp-208], rax
  mov rdi, [rbp-192]
  mov rsi, [rbp-200]
  mov rdx, rax
  mov qword ptr [rbp-208], 0
  call rt_array_insert_at
  mov qword ptr [rbp-216], rax
  mov rdi, [rbp-152]
  mov qword ptr [rbp-152], 0
  mov rsi, [rbp-160]
  mov qword ptr [rbp-160], 0
  mov rdx, [rbp-184]
  mov qword ptr [rbp-184], 0
  mov rcx, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_ErrorCatalog_x46_Codegen_x46_cgErrDefAt
  .L433:
  call rt_trap_impossible
  .L434:
  .L432:
  jmp .L430
  .L429:
  call rt_trap_impossible
  .L430:
  .L428:
  jmp .L426
  .L425:
  cmp qword ptr [rbp-40], 0
  jne .L435
  .L425x:
  mov rax, 0
  mov qword ptr [rbp-224], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-232], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-224]
  mov rdx, [rbp-232]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-232], 0
  jmp .L436
  .L435:
  call rt_trap_impossible
  .L436:
  .L426:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Lowering_x46_Checks_x46_checkNoAxiomRuntime
vuna_Vuna_x46_Compiler_x46_Lowering_x46_Checks_x46_checkNoAxiomRuntime:
  push rbp
  mov rbp, rsp
  sub rsp, 48
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .p2align 4
  .L437:
  mov rdi, [rbp-16]
  call vuna_Base_x46_Container_x46_HashMap_x46_ofNames
  mov qword ptr [rbp-32], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-40], rax
  mov rdi, [rbp-32]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Lowering_x46_Checks_x46_checkNoAxiomRuntimeGo
.globl vuna_Vuna_x46_Compiler_x46_Lowering_x46_Checks_x46_erasureFuelMax
vuna_Vuna_x46_Compiler_x46_Lowering_x46_Checks_x46_erasureFuelMax:
  mov rax, 1000000
  ret
.globl vuna_Vuna_x46_Compiler_x46_Lowering_x46_Checks_x46_erasureFuelFor
vuna_Vuna_x46_Compiler_x46_Lowering_x46_Checks_x46_erasureFuelFor:
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L438:
  mov rax, 512
  mov r11, 4
  mov r10, [rbp-16]
  imul r11, r10
  add rax, r11
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-24], rax
  mov rdi, rax
  mov rsi, [rip + rt_caf_Vuna_x46_Compiler_x46_Lowering_x46_Checks_x46_erasureFuelMax]
  call rt_gt_int
  test rax, rax
  je .L439
  mov rax, [rip + rt_caf_Vuna_x46_Compiler_x46_Lowering_x46_Checks_x46_erasureFuelMax]
  jmp .L440
  .L439:
  mov rax, [rbp-24]
  .L440:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Lowering_x46_Checks_x46_checkErasure
vuna_Vuna_x46_Compiler_x46_Lowering_x46_Checks_x46_checkErasure:
  push rbp
  mov rbp, rsp
  sub rsp, 80
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  .L441:
  mov rdi, [rbp-32]
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_termSize
  mov qword ptr [rbp-40], rax
  mov rdi, rax
  call vuna_Vuna_x46_Compiler_x46_Lowering_x46_Checks_x46_erasureFuelFor
  mov qword ptr [rbp-48], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-56], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-64], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-72], rax
  mov rdi, [rbp-48]
  mov rsi, [rbp-56]
  mov rdx, [rbp-64]
  mov rcx, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Lowering_x46_Checks_x46_checkErasureFuel
.globl vuna_Vuna_x46_Compiler_x46_Lowering_x46_Checks_x46_checkOneErasure
vuna_Vuna_x46_Compiler_x46_Lowering_x46_Checks_x46_checkOneErasure:
  push rbp
  mov rbp, rsp
  sub rsp, 192
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L442:
  mov rdi, [rbp-24]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_dtDefExtern
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 1
  jne .L443
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov rax, 0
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
  jmp .L444
  .L443:
  cmp qword ptr [rbp-40], 0
  jne .L445
  .L443x:
  mov rdi, [rbp-24]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_dtDefBody
  mov qword ptr [rbp-72], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-80], rax
  cmp qword ptr [rbp-80], 0
  jne .L447
  lea rax, [rip + .Llit_9]
  mov qword ptr [rbp-88], rax
  mov rdi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Diagnostic_x46_icInternal
  .L447:
  cmp qword ptr [rbp-80], 1
  jne .L449
  .L447x:
  mov rdx, [rbp-72]
  mov rax, [rdx+8]
  mov qword ptr [rbp-96], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-104], rax
  call rt_alloc16
  mov qword ptr [rbp-112], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov qword ptr [rbp-120], rdx
  mov rax, [rbp-96]
  mov qword ptr [rbp-128], rax
  mov rdi, [rbp-104]
  mov rsi, [rbp-120]
  mov rdx, rax
  call vuna_Vuna_x46_Compiler_x46_Lowering_x46_Checks_x46_checkErasure
  mov qword ptr [rbp-136], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-144], rax
  cmp qword ptr [rbp-144], 1
  jne .L451
  mov rdx, [rbp-136]
  mov rax, [rdx+8]
  mov qword ptr [rbp-152], rax
  mov rdi, [rbp-24]
  mov rsi, rax
  call vuna_Vuna_x46_Compiler_x46_Lowering_x46_Checks_x46_defLocDiag
  mov qword ptr [rbp-160], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-168], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-160]
  mov rdx, [rbp-168]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L452
  .L451:
  cmp qword ptr [rbp-144], 0
  jne .L453
  .L451x:
  mov rdx, [rbp-136]
  mov rax, [rdx+8]
  mov qword ptr [rbp-184], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-192], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-184]
  mov rdx, [rbp-192]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L454
  .L453:
  call rt_trap_impossible
  .L454:
  .L452:
  jmp .L450
  .L449:
  call rt_trap_impossible
  .L450:
  .L448:
  jmp .L446
  .L445:
  call rt_trap_impossible
  .L446:
  .L444:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Lowering_x46_Checks_x46_checkAllErasure_lam458
vuna_Vuna_x46_Compiler_x46_Lowering_x46_Checks_x46_checkAllErasure_lam458:
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-32], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov rax, [rdi+24]
  mov qword ptr [rbp-24], rax
  mov rax, rsi
  mov rdi, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov rsi, [rbp-24]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Lowering_x46_Checks_x46_checkAllErasure
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Lowering_x46_Checks_x46_checkAllErasure
vuna_Vuna_x46_Compiler_x46_Lowering_x46_Checks_x46_checkAllErasure:
  push rbp
  mov rbp, rsp
  sub rsp, 96
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L455:
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 1
  jne .L456
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-48], rax
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-56], rax
  mov rdi, [rbp-16]
  mov rsi, [rbp-48]
  mov qword ptr [rbp-48], 0
  call vuna_Vuna_x46_Compiler_x46_Lowering_x46_Checks_x46_checkOneErasure
  mov qword ptr [rbp-64], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-72], rax
  lea rax, [rip + vuna_Vuna_x46_Compiler_x46_Lowering_x46_Checks_x46_checkAllErasure_lam458]
  mov rdx, [rbp-72]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-72]
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov rdx, [rbp-72]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov rdx, [rbp-72]
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  mov qword ptr [rbp-72], 0
  mov qword ptr [rbp-80], rax
  mov rdi, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Common_x46_bind
  .L456:
  cmp qword ptr [rbp-40], 0
  jne .L459
  .L456x:
  mov rax, 0
  mov qword ptr [rbp-88], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-96], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-88]
  mov rdx, [rbp-96]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-96], 0
  jmp .L460
  .L459:
  call rt_trap_impossible
  .L460:
  .L457:
  mov rsp, rbp
  pop rbp
  ret
.section .note.GNU-stack,"",@progbits
