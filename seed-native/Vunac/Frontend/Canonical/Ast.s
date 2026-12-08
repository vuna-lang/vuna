.intel_syntax noprefix
.section .rodata
.Llit_0:
  .quad 0
  .ascii ""
.Llit_1:
  .quad 1
  .ascii "1"
.Llit_2:
  .quad 1
  .ascii "0"
.Llit_3:
  .quad 1
  .ascii "["
.Llit_4:
  .quad 1
  .ascii ":"
.section .text
.globl vuna_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_noSpan
vuna_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_noSpan:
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
.globl vuna_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_tagIndexGo
vuna_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_tagIndexGo:
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 80
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-80], 0
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  mov rbx, rcx
  .L0:
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-48], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-56], rax
  cmp qword ptr [rbp-56], 1
  jne .L1
  mov rdx, [rbp-48]
  mov rax, [rdx+8]
  mov qword ptr [rbp-64], rax
  mov rdx, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-72], rax
  mov rdi, [rbp-16]
  mov rsi, [rbp-64]
  mov rdx, [rbp-32]
  call vuna_Core_x46__x61__x61_
  test rax, rax
  je .L3
  mov rax, rbx
  shl rax, 1
  sar rax, 1
  jmp .L4
  .L3:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], rax
  mov rax, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov qword ptr [rbp-24], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], rax
  add rbx, 1
  jmp .L0
  .L4:
  jmp .L2
  .L1:
  cmp qword ptr [rbp-56], 0
  jne .L5
  .L1x:
  mov rax, rbx
  shl rax, 1
  sar rax, 1
  jmp .L6
  .L5:
  call rt_trap_impossible
  .L6:
  .L2:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_tagIndexOf
vuna_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_tagIndexOf:
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  .p2align 4
  .L7:
  mov rdi, [rbp-16]
  mov rsi, [rbp-24]
  mov rdx, [rbp-32]
  mov rcx, 0
  mov rsp, rbp
  pop rbp
  jmp vuna_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_tagIndexGo
.globl vuna_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_tagOfIndex
vuna_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_tagOfIndex:
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 80
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-80], 0
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-16], rdi
  mov rbx, rsi
  .L8:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 1
  jne .L9
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-48], rax
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-56], rax
  test rbx, rbx
  jne .L11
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
  jmp .L12
  .L11:
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-16], rax
  sub rbx, 1
  shl rbx, 1
  sar rbx, 1
  jmp .L8
  .L12:
  jmp .L10
  .L9:
  cmp qword ptr [rbp-40], 0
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
  add rsp, 8
  pop rbx
  ret
.globl vuna_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_encTagAt
vuna_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_encTagAt:
  push rbp
  mov rbp, rsp
  sub rsp, 64
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  mov qword ptr [rbp-40], rcx
  .p2align 4
  .L15:
  mov rdi, [rbp-16]
  mov rsi, [rbp-24]
  mov rdx, [rbp-32]
  call vuna_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_tagIndexOf
  mov qword ptr [rbp-48], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-56], rax
  mov rdi, [rbp-48]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vunac_x46_Base_x46_Encoding_x46_encTag
.globl vuna_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_qtyTags
vuna_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_qtyTags:
  mov rax, [rip + rt_caf_Base_x46_Class_x46_Enumerate_x46_allValues_x36_s9231]
  ret
.globl vuna_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_dataKindTags
vuna_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_dataKindTags:
  mov rax, [rip + rt_caf_Base_x46_Class_x46_Enumerate_x46_allValues_x36_s9232]
  ret
.globl vuna_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_dataStyleTags
vuna_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_dataStyleTags:
  mov rax, [rip + rt_caf_Base_x46_Class_x46_Enumerate_x46_allValues_x36_s9233]
  ret
.globl vuna_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_interpPartTags
vuna_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_interpPartTags:
  mov rax, [rip + rt_caf_Base_x46_Class_x46_Enumerate_x46_allValues_x36_s9234]
  ret
.globl vuna_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_patTags
vuna_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_patTags:
  mov rax, [rip + rt_caf_Base_x46_Class_x46_Enumerate_x46_allValues_x36_s9235]
  ret
.globl vuna_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_doStmtTags
vuna_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_doStmtTags:
  push rbp
  mov rbp, rsp
  sub rsp, 16
  mov qword ptr [rbp-8], 0
  mov rdi, [rip + rt_caf_Enumerate_6f4d383ea39441f9_Vunac_x36_46_x36_Frontend_x36_46_x36_Canonical_x36_46_x36_Ast_x36_46_x36_DoStmtTag]
  mov rsp, rbp
  pop rbp
  jmp vuna_Base_x46_Class_x46_Enumerate_x46_allValues
.globl vuna_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_bindingValueTags
vuna_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_bindingValueTags:
  push rbp
  mov rbp, rsp
  sub rsp, 16
  mov qword ptr [rbp-8], 0
  mov rdi, [rip + rt_caf_Enumerate_6f4d383ea39441f9_Vunac_x36_46_x36_Frontend_x36_46_x36_Canonical_x36_46_x36_Ast_x36_46_x36_BindingValueTag]
  mov rsp, rbp
  pop rbp
  jmp vuna_Base_x46_Class_x46_Enumerate_x46_allValues
.globl vuna_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_bindSigTags
vuna_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_bindSigTags:
  push rbp
  mov rbp, rsp
  sub rsp, 16
  mov qword ptr [rbp-8], 0
  mov rdi, [rip + rt_caf_Enumerate_6f4d383ea39441f9_Vunac_x36_46_x36_Frontend_x36_46_x36_Canonical_x36_46_x36_Ast_x36_46_x36_BindSigTag]
  mov rsp, rbp
  pop rbp
  jmp vuna_Base_x46_Class_x46_Enumerate_x46_allValues
.globl vuna_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_exprTags
vuna_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_exprTags:
  push rbp
  mov rbp, rsp
  sub rsp, 16
  mov qword ptr [rbp-8], 0
  mov rdi, [rip + rt_caf_Enumerate_6f4d383ea39441f9_Vunac_x36_46_x36_Frontend_x36_46_x36_Canonical_x36_46_x36_Ast_x36_46_x36_ExprTag]
  mov rsp, rbp
  pop rbp
  jmp vuna_Base_x46_Class_x46_Enumerate_x46_allValues
.globl vuna_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_declTags
vuna_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_declTags:
  push rbp
  mov rbp, rsp
  sub rsp, 16
  mov qword ptr [rbp-8], 0
  mov rdi, [rip + rt_caf_Enumerate_6f4d383ea39441f9_Vunac_x36_46_x36_Frontend_x36_46_x36_Canonical_x36_46_x36_Ast_x36_46_x36_DeclTag]
  mov rsp, rbp
  pop rbp
  jmp vuna_Base_x46_Class_x46_Enumerate_x46_allValues
.globl vuna_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_encQty
vuna_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_encQty:
  push rbp
  mov rbp, rsp
  sub rsp, 96
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L16:
  mov rdx, [rbp-16]
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 1
  jne .L17
  mov rax, [rip + rt_caf_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_qtyTags]
  mov qword ptr [rbp-48], rax
  call rt_alloc16
  mov qword ptr [rbp-56], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov qword ptr [rbp-64], rdx
  mov rax, [rbp-24]
  mov qword ptr [rbp-72], rax
  mov rdi, [rbp-48]
  mov rsi, [rbp-64]
  mov rdx, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_encTagAt_x36_s9236
  .L17:
  cmp qword ptr [rbp-40], 0
  jne .L19
  .L17x:
  mov rax, [rip + rt_caf_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_qtyTags]
  mov qword ptr [rbp-80], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-88], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-96], rax
  mov rdi, [rbp-80]
  mov rsi, [rbp-88]
  mov rdx, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_encTagAt_x36_s9236
  .L19:
  call rt_trap_impossible
  .L20:
  .L18:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_encDataKind
vuna_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_encDataKind:
  push rbp
  mov rbp, rsp
  sub rsp, 96
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L21:
  mov rdx, [rbp-16]
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 1
  jne .L22
  mov rax, [rip + rt_caf_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_dataKindTags]
  mov qword ptr [rbp-48], rax
  call rt_alloc16
  mov qword ptr [rbp-56], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov qword ptr [rbp-64], rdx
  mov rax, [rbp-24]
  mov qword ptr [rbp-72], rax
  mov rdi, [rbp-48]
  mov rsi, [rbp-64]
  mov rdx, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_encTagAt_x36_s9237
  .L22:
  cmp qword ptr [rbp-40], 0
  jne .L24
  .L22x:
  mov rax, [rip + rt_caf_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_dataKindTags]
  mov qword ptr [rbp-80], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-88], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-96], rax
  mov rdi, [rbp-80]
  mov rsi, [rbp-88]
  mov rdx, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_encTagAt_x36_s9237
  .L24:
  call rt_trap_impossible
  .L25:
  .L23:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_encDataStyle
vuna_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_encDataStyle:
  push rbp
  mov rbp, rsp
  sub rsp, 112
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L26:
  mov rdx, [rbp-16]
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 1
  jne .L27
  mov rax, [rip + rt_caf_Eq_e3b81211eb806eeb_Vunac_x36_46_x36_Frontend_x36_46_x36_Canonical_x36_46_x36_Ast_x36_46_x36_DataStyleTag]
  mov qword ptr [rbp-48], rax
  mov rax, [rip + rt_caf_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_dataStyleTags]
  mov qword ptr [rbp-56], rax
  call rt_alloc16
  mov qword ptr [rbp-64], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov qword ptr [rbp-72], rdx
  mov rax, [rbp-24]
  mov qword ptr [rbp-80], rax
  mov rdi, [rbp-48]
  mov rsi, [rbp-56]
  mov rdx, [rbp-72]
  mov rcx, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_encTagAt
  .L27:
  cmp qword ptr [rbp-40], 0
  jne .L29
  .L27x:
  mov rax, [rip + rt_caf_Eq_e3b81211eb806eeb_Vunac_x36_46_x36_Frontend_x36_46_x36_Canonical_x36_46_x36_Ast_x36_46_x36_DataStyleTag]
  mov qword ptr [rbp-88], rax
  mov rax, [rip + rt_caf_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_dataStyleTags]
  mov qword ptr [rbp-96], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-104], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-112], rax
  mov rdi, [rbp-88]
  mov rsi, [rbp-96]
  mov rdx, [rbp-104]
  mov rcx, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_encTagAt
  .L29:
  call rt_trap_impossible
  .L30:
  .L28:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_encMaybeQty
vuna_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_encMaybeQty:
  push rbp
  mov rbp, rsp
  sub rsp, 96
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L31:
  mov rax, [rbp-16]
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 1
  jne .L32
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-48], rax
  lea rax, [rip + .Llit_1]
  mov qword ptr [rbp-56], rax
  mov rdi, [rbp-48]
  mov rsi, [rbp-24]
  call vuna_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_encQty
  mov qword ptr [rbp-64], rax
  call rt_alloc32
  mov qword ptr [rbp-72], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-56]
  mov rdx, [rbp-72]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-64]
  mov rdx, [rbp-72]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  jmp .L33
  .L32:
  cmp qword ptr [rbp-40], 0
  jne .L34
  .L32x:
  lea rax, [rip + .Llit_2]
  mov qword ptr [rbp-80], rax
  mov rax, [rbp-24]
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
  mov rax, rdx
  jmp .L35
  .L34:
  call rt_trap_impossible
  .L35:
  .L33:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_encStrListGo
vuna_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_encStrListGo:
  push rbp
  mov rbp, rsp
  sub rsp, 80
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-80], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L36:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 1
  jne .L37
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
  mov rdi, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov rsi, [rbp-24]
  mov qword ptr [rbp-24], 0
  call vuna_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_encStrListGo
  mov qword ptr [rbp-72], rax
  mov rdi, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vunac_x46_Base_x46_Encoding_x46_encStr
  .L37:
  cmp qword ptr [rbp-40], 0
  jne .L39
  .L37x:
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  jmp .L40
  .L39:
  call rt_trap_impossible
  .L40:
  .L38:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_encStrList
vuna_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_encStrList:
  push rbp
  mov rbp, rsp
  sub rsp, 64
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L41:
  lea rax, [rip + .Llit_3]
  mov qword ptr [rbp-32], rax
  mov rdi, [rbp-16]
  call vuna_Vunac_x46_Base_x46_Encoding_x46_lenOf
  mov qword ptr [rbp-40], rax
  mov rdi, rax
  call rt_str_from_int
  mov rsi, rax
  mov rdi, [rbp-32]
  call rt_str_concat
  mov qword ptr [rbp-32], rax
  lea rax, [rip + .Llit_4]
  mov rsi, rax
  mov rdi, [rbp-32]
  call rt_str_concat
  mov qword ptr [rbp-32], rax
  mov qword ptr [rbp-48], rax
  mov rdi, [rbp-16]
  mov rsi, [rbp-24]
  call vuna_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_encStrListGo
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
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_encPatList
vuna_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_encPatList:
  push rbp
  mov rbp, rsp
  sub rsp, 64
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L42:
  lea rax, [rip + .Llit_3]
  mov qword ptr [rbp-32], rax
  mov rdi, [rbp-16]
  call vuna_Vunac_x46_Base_x46_Encoding_x46_lenOf
  mov qword ptr [rbp-40], rax
  mov rdi, rax
  mov qword ptr [rbp-40], 0
  call rt_str_from_int
  mov rsi, rax
  mov rdi, [rbp-32]
  mov qword ptr [rbp-32], 0
  call rt_str_concat
  mov qword ptr [rbp-32], rax
  lea rax, [rip + .Llit_4]
  mov rsi, rax
  mov rdi, [rbp-32]
  mov qword ptr [rbp-32], 0
  call rt_str_concat
  mov qword ptr [rbp-32], rax
  mov qword ptr [rbp-48], rax
  mov rdi, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov rsi, [rbp-24]
  mov qword ptr [rbp-24], 0
  call vuna_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_encPatListGo
  mov qword ptr [rbp-56], rax
  call rt_alloc32
  mov qword ptr [rbp-64], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rdx, [rbp-64]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov rdx, [rbp-64]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_encPatListGo
vuna_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_encPatListGo:
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 624
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-624], 0
  mov qword ptr [rbp-568], 0
  mov qword ptr [rbp-480], 0
  mov qword ptr [rbp-416], 0
  mov qword ptr [rbp-336], 0
  mov qword ptr [rbp-256], 0
  mov qword ptr [rbp-184], 0
  mov qword ptr [rbp-96], 0
  mov qword ptr [rbp-72], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L43:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 1
  jne .L44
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
  mov rbx, rax
  cmp rbx, 6
  jne .L46
  mov rdx, [rbp-64]
  mov rax, [rdx+8]
  mov qword ptr [rbp-80], rax
  mov rdx, [rbp-64]
  mov rax, [rdx+16]
  mov qword ptr [rbp-88], rax
  mov rdx, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov rax, [rdx+24]
  mov rax, [rip + rt_caf_Eq_e3b81211eb806eeb_Vunac_x36_46_x36_Frontend_x36_46_x36_Canonical_x36_46_x36_Ast_x36_46_x36_PatTag]
  mov qword ptr [rbp-104], rax
  mov rax, [rip + rt_caf_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_patTags]
  mov qword ptr [rbp-112], rax
  call rt_alloc16
  mov qword ptr [rbp-120], rax
  mov rdx, rax
  mov qword ptr [rdx], 6
  mov rax, rdx
  mov qword ptr [rbp-120], 0
  mov qword ptr [rbp-128], rax
  mov rax, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov qword ptr [rbp-136], rax
  mov rax, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov qword ptr [rbp-144], rax
  mov rdi, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov rsi, [rbp-24]
  mov qword ptr [rbp-24], 0
  call vuna_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_encPatListGo
  mov qword ptr [rbp-152], rax
  mov rdi, [rbp-144]
  mov qword ptr [rbp-144], 0
  mov rsi, rax
  mov qword ptr [rbp-152], 0
  call vuna_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_encStrPatList
  mov qword ptr [rbp-160], rax
  mov rdi, [rbp-136]
  mov qword ptr [rbp-136], 0
  mov rsi, rax
  mov qword ptr [rbp-160], 0
  call vuna_Vunac_x46_Base_x46_Encoding_x46_encStr
  mov qword ptr [rbp-168], rax
  mov rdi, [rbp-104]
  mov qword ptr [rbp-104], 0
  mov rsi, [rbp-112]
  mov qword ptr [rbp-112], 0
  mov rdx, [rbp-128]
  mov qword ptr [rbp-128], 0
  mov rcx, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_encTagAt
  .L46:
  cmp rbx, 5
  jne .L48
  .L46x:
  mov rdx, [rbp-64]
  mov rax, [rdx+8]
  mov qword ptr [rbp-176], rax
  mov rdx, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov rax, [rdx+16]
  mov rax, [rip + rt_caf_Eq_e3b81211eb806eeb_Vunac_x36_46_x36_Frontend_x36_46_x36_Canonical_x36_46_x36_Ast_x36_46_x36_PatTag]
  mov qword ptr [rbp-192], rax
  mov rax, [rip + rt_caf_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_patTags]
  mov qword ptr [rbp-200], rax
  call rt_alloc16
  mov qword ptr [rbp-208], rax
  mov rdx, rax
  mov qword ptr [rdx], 5
  mov rax, rdx
  mov qword ptr [rbp-208], 0
  mov qword ptr [rbp-216], rax
  mov rax, [rbp-176]
  mov qword ptr [rbp-176], 0
  mov qword ptr [rbp-224], rax
  mov rdi, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov rsi, [rbp-24]
  mov qword ptr [rbp-24], 0
  call vuna_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_encPatListGo
  mov qword ptr [rbp-232], rax
  mov rdi, [rbp-224]
  mov qword ptr [rbp-224], 0
  mov rsi, rax
  mov qword ptr [rbp-232], 0
  call vuna_Vunac_x46_Base_x46_Encoding_x46_encStr
  mov qword ptr [rbp-240], rax
  mov rdi, [rbp-192]
  mov qword ptr [rbp-192], 0
  mov rsi, [rbp-200]
  mov qword ptr [rbp-200], 0
  mov rdx, [rbp-216]
  mov qword ptr [rbp-216], 0
  mov rcx, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_encTagAt
  .L48:
  cmp rbx, 4
  jne .L50
  .L48x:
  mov rdx, [rbp-64]
  mov rax, [rdx+8]
  mov qword ptr [rbp-248], rax
  mov rdx, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov rax, [rdx+16]
  mov rax, [rip + rt_caf_Eq_e3b81211eb806eeb_Vunac_x36_46_x36_Frontend_x36_46_x36_Canonical_x36_46_x36_Ast_x36_46_x36_PatTag]
  mov qword ptr [rbp-264], rax
  mov rax, [rip + rt_caf_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_patTags]
  mov qword ptr [rbp-272], rax
  call rt_alloc16
  mov qword ptr [rbp-280], rax
  mov rdx, rax
  mov qword ptr [rdx], 4
  mov rax, rdx
  mov qword ptr [rbp-280], 0
  mov qword ptr [rbp-288], rax
  mov rax, [rbp-248]
  mov qword ptr [rbp-296], rax
  mov rdi, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov rsi, [rbp-24]
  mov qword ptr [rbp-24], 0
  call vuna_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_encPatListGo
  mov qword ptr [rbp-304], rax
  mov rdi, [rbp-296]
  mov rsi, rax
  mov qword ptr [rbp-304], 0
  call vuna_Vunac_x46_Base_x46_Encoding_x46_encInt
  mov qword ptr [rbp-312], rax
  mov rdi, [rbp-264]
  mov qword ptr [rbp-264], 0
  mov rsi, [rbp-272]
  mov qword ptr [rbp-272], 0
  mov rdx, [rbp-288]
  mov qword ptr [rbp-288], 0
  mov rcx, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_encTagAt
  .L50:
  cmp rbx, 3
  jne .L52
  .L50x:
  mov rdx, [rbp-64]
  mov rax, [rdx+8]
  mov qword ptr [rbp-320], rax
  mov rdx, [rbp-64]
  mov rax, [rdx+16]
  mov qword ptr [rbp-328], rax
  mov rdx, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov rax, [rdx+24]
  mov rax, [rip + rt_caf_Eq_e3b81211eb806eeb_Vunac_x36_46_x36_Frontend_x36_46_x36_Canonical_x36_46_x36_Ast_x36_46_x36_PatTag]
  mov qword ptr [rbp-344], rax
  mov rax, [rip + rt_caf_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_patTags]
  mov qword ptr [rbp-352], rax
  call rt_alloc16
  mov qword ptr [rbp-360], rax
  mov rdx, rax
  mov qword ptr [rdx], 3
  mov rax, rdx
  mov qword ptr [rbp-360], 0
  mov qword ptr [rbp-368], rax
  mov rax, [rbp-320]
  mov qword ptr [rbp-320], 0
  mov qword ptr [rbp-376], rax
  mov rax, [rbp-328]
  mov qword ptr [rbp-328], 0
  mov qword ptr [rbp-384], rax
  mov rdi, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov rsi, [rbp-24]
  mov qword ptr [rbp-24], 0
  call vuna_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_encPatListGo
  mov qword ptr [rbp-392], rax
  mov rdi, [rbp-384]
  mov qword ptr [rbp-384], 0
  mov rsi, rax
  mov qword ptr [rbp-392], 0
  call vuna_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_encPatList
  mov qword ptr [rbp-400], rax
  mov rdi, [rbp-376]
  mov qword ptr [rbp-376], 0
  mov rsi, rax
  mov qword ptr [rbp-400], 0
  call vuna_Vunac_x46_Base_x46_Encoding_x46_encStr
  mov qword ptr [rbp-408], rax
  mov rdi, [rbp-344]
  mov qword ptr [rbp-344], 0
  mov rsi, [rbp-352]
  mov qword ptr [rbp-352], 0
  mov rdx, [rbp-368]
  mov qword ptr [rbp-368], 0
  mov rcx, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_encTagAt
  .L52:
  cmp rbx, 2
  jne .L54
  .L52x:
  mov rdx, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov rax, [rdx+8]
  mov rax, [rip + rt_caf_Eq_e3b81211eb806eeb_Vunac_x36_46_x36_Frontend_x36_46_x36_Canonical_x36_46_x36_Ast_x36_46_x36_PatTag]
  mov qword ptr [rbp-424], rax
  mov rax, [rip + rt_caf_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_patTags]
  mov qword ptr [rbp-432], rax
  call rt_alloc16
  mov qword ptr [rbp-440], rax
  mov rdx, rax
  mov qword ptr [rdx], 2
  mov rax, rdx
  mov qword ptr [rbp-440], 0
  mov qword ptr [rbp-448], rax
  mov rdi, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov rsi, [rbp-24]
  mov qword ptr [rbp-24], 0
  call vuna_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_encPatListGo
  mov qword ptr [rbp-456], rax
  mov rdi, [rbp-424]
  mov qword ptr [rbp-424], 0
  mov rsi, [rbp-432]
  mov qword ptr [rbp-432], 0
  mov rdx, [rbp-448]
  mov qword ptr [rbp-448], 0
  mov rcx, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_encTagAt
  .L54:
  cmp rbx, 1
  jne .L56
  .L54x:
  mov rdx, [rbp-64]
  mov rax, [rdx+8]
  mov qword ptr [rbp-464], rax
  mov rdx, [rbp-64]
  mov rax, [rdx+16]
  mov qword ptr [rbp-472], rax
  mov rdx, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov rax, [rdx+24]
  mov rax, [rip + rt_caf_Eq_e3b81211eb806eeb_Vunac_x36_46_x36_Frontend_x36_46_x36_Canonical_x36_46_x36_Ast_x36_46_x36_PatTag]
  mov qword ptr [rbp-488], rax
  mov rax, [rip + rt_caf_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_patTags]
  mov qword ptr [rbp-496], rax
  call rt_alloc16
  mov qword ptr [rbp-504], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, rdx
  mov qword ptr [rbp-504], 0
  mov qword ptr [rbp-512], rax
  mov rax, [rbp-464]
  mov qword ptr [rbp-464], 0
  mov qword ptr [rbp-520], rax
  mov rax, [rbp-472]
  mov qword ptr [rbp-472], 0
  mov qword ptr [rbp-528], rax
  mov rdi, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov rsi, [rbp-24]
  mov qword ptr [rbp-24], 0
  call vuna_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_encPatListGo
  mov qword ptr [rbp-536], rax
  mov rdi, [rbp-528]
  mov qword ptr [rbp-528], 0
  mov rsi, rax
  mov qword ptr [rbp-536], 0
  call vuna_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_encPat
  mov qword ptr [rbp-544], rax
  mov rdi, [rbp-520]
  mov qword ptr [rbp-520], 0
  mov rsi, rax
  mov qword ptr [rbp-544], 0
  call vuna_Vunac_x46_Base_x46_Encoding_x46_encStr
  mov qword ptr [rbp-552], rax
  mov rdi, [rbp-488]
  mov qword ptr [rbp-488], 0
  mov rsi, [rbp-496]
  mov qword ptr [rbp-496], 0
  mov rdx, [rbp-512]
  mov qword ptr [rbp-512], 0
  mov rcx, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_encTagAt
  .L56:
  test rbx, rbx
  jne .L58
  .L56x:
  mov rdx, [rbp-64]
  mov rax, [rdx+8]
  mov qword ptr [rbp-560], rax
  mov rdx, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov rax, [rdx+16]
  mov rax, [rip + rt_caf_Eq_e3b81211eb806eeb_Vunac_x36_46_x36_Frontend_x36_46_x36_Canonical_x36_46_x36_Ast_x36_46_x36_PatTag]
  mov qword ptr [rbp-576], rax
  mov rax, [rip + rt_caf_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_patTags]
  mov qword ptr [rbp-584], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-592], rax
  mov rax, [rbp-560]
  mov qword ptr [rbp-560], 0
  mov qword ptr [rbp-600], rax
  mov rdi, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov rsi, [rbp-24]
  mov qword ptr [rbp-24], 0
  call vuna_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_encPatListGo
  mov qword ptr [rbp-608], rax
  mov rdi, [rbp-600]
  mov qword ptr [rbp-600], 0
  mov rsi, rax
  mov qword ptr [rbp-608], 0
  call vuna_Vunac_x46_Base_x46_Encoding_x46_encStr
  mov qword ptr [rbp-616], rax
  mov rdi, [rbp-576]
  mov qword ptr [rbp-576], 0
  mov rsi, [rbp-584]
  mov qword ptr [rbp-584], 0
  mov rdx, [rbp-592]
  mov qword ptr [rbp-592], 0
  mov rcx, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_encTagAt
  .L58:
  call rt_trap_impossible
  .L59:
  .L57:
  .L55:
  .L53:
  .L51:
  .L49:
  .L47:
  jmp .L45
  .L44:
  cmp qword ptr [rbp-40], 0
  jne .L60
  .L44x:
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  jmp .L61
  .L60:
  call rt_trap_impossible
  .L61:
  .L45:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_encStrPatList
vuna_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_encStrPatList:
  push rbp
  mov rbp, rsp
  sub rsp, 64
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L62:
  lea rax, [rip + .Llit_3]
  mov qword ptr [rbp-32], rax
  mov rdi, [rbp-16]
  call vuna_Vunac_x46_Base_x46_Encoding_x46_lenOf
  mov qword ptr [rbp-40], rax
  mov rdi, rax
  mov qword ptr [rbp-40], 0
  call rt_str_from_int
  mov rsi, rax
  mov rdi, [rbp-32]
  mov qword ptr [rbp-32], 0
  call rt_str_concat
  mov qword ptr [rbp-32], rax
  lea rax, [rip + .Llit_4]
  mov rsi, rax
  mov rdi, [rbp-32]
  mov qword ptr [rbp-32], 0
  call rt_str_concat
  mov qword ptr [rbp-32], rax
  mov qword ptr [rbp-48], rax
  mov rdi, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov rsi, [rbp-24]
  mov qword ptr [rbp-24], 0
  call vuna_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_encStrPatListGo
  mov qword ptr [rbp-56], rax
  call rt_alloc32
  mov qword ptr [rbp-64], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rdx, [rbp-64]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov rdx, [rbp-64]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_encStrPatListGo
vuna_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_encStrPatListGo:
  push rbp
  mov rbp, rsp
  sub rsp, 112
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L63:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 1
  jne .L64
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
  mov qword ptr [rbp-80], rax
  mov rax, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov qword ptr [rbp-88], rax
  mov rax, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov qword ptr [rbp-96], rax
  mov rdi, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov rsi, [rbp-24]
  mov qword ptr [rbp-24], 0
  call vuna_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_encStrPatListGo
  mov qword ptr [rbp-104], rax
  mov rdi, [rbp-96]
  mov qword ptr [rbp-96], 0
  mov rsi, rax
  mov qword ptr [rbp-104], 0
  call vuna_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_encPat
  mov qword ptr [rbp-112], rax
  mov rdi, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vunac_x46_Base_x46_Encoding_x46_encStr
  .L64:
  cmp qword ptr [rbp-40], 0
  jne .L66
  .L64x:
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  jmp .L67
  .L66:
  call rt_trap_impossible
  .L67:
  .L65:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_encPat
vuna_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_encPat:
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 496
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-496], 0
  mov qword ptr [rbp-456], 0
  mov qword ptr [rbp-384], 0
  mov qword ptr [rbp-320], 0
  mov qword ptr [rbp-256], 0
  mov qword ptr [rbp-192], 0
  mov qword ptr [rbp-136], 0
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L68:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov rbx, rax
  cmp rbx, 6
  jne .L69
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-48], rax
  mov rdx, [rbp-32]
  mov rax, [rdx+16]
  mov qword ptr [rbp-56], rax
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+24]
  mov rax, [rip + rt_caf_Eq_e3b81211eb806eeb_Vunac_x36_46_x36_Frontend_x36_46_x36_Canonical_x36_46_x36_Ast_x36_46_x36_PatTag]
  mov qword ptr [rbp-72], rax
  mov rax, [rip + rt_caf_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_patTags]
  mov qword ptr [rbp-80], rax
  call rt_alloc16
  mov qword ptr [rbp-88], rax
  mov rdx, rax
  mov qword ptr [rdx], 6
  mov rax, rdx
  mov qword ptr [rbp-88], 0
  mov qword ptr [rbp-96], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-104], rax
  mov rdi, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov rsi, [rbp-24]
  mov qword ptr [rbp-24], 0
  call vuna_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_encStrPatList
  mov qword ptr [rbp-112], rax
  mov rdi, [rbp-104]
  mov qword ptr [rbp-104], 0
  mov rsi, rax
  mov qword ptr [rbp-112], 0
  call vuna_Vunac_x46_Base_x46_Encoding_x46_encStr
  mov qword ptr [rbp-120], rax
  mov rdi, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov rsi, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov rdx, [rbp-96]
  mov qword ptr [rbp-96], 0
  mov rcx, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_encTagAt
  .L69:
  cmp rbx, 5
  jne .L71
  .L69x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-128], rax
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+16]
  mov rax, [rip + rt_caf_Eq_e3b81211eb806eeb_Vunac_x36_46_x36_Frontend_x36_46_x36_Canonical_x36_46_x36_Ast_x36_46_x36_PatTag]
  mov qword ptr [rbp-144], rax
  mov rax, [rip + rt_caf_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_patTags]
  mov qword ptr [rbp-152], rax
  call rt_alloc16
  mov qword ptr [rbp-160], rax
  mov rdx, rax
  mov qword ptr [rdx], 5
  mov rax, rdx
  mov qword ptr [rbp-160], 0
  mov qword ptr [rbp-168], rax
  mov rdi, [rbp-128]
  mov qword ptr [rbp-128], 0
  mov rsi, [rbp-24]
  mov qword ptr [rbp-24], 0
  call vuna_Vunac_x46_Base_x46_Encoding_x46_encStr
  mov qword ptr [rbp-176], rax
  mov rdi, [rbp-144]
  mov qword ptr [rbp-144], 0
  mov rsi, [rbp-152]
  mov qword ptr [rbp-152], 0
  mov rdx, [rbp-168]
  mov qword ptr [rbp-168], 0
  mov rcx, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_encTagAt
  .L71:
  cmp rbx, 4
  jne .L73
  .L71x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-184], rax
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+16]
  mov rax, [rip + rt_caf_Eq_e3b81211eb806eeb_Vunac_x36_46_x36_Frontend_x36_46_x36_Canonical_x36_46_x36_Ast_x36_46_x36_PatTag]
  mov qword ptr [rbp-200], rax
  mov rax, [rip + rt_caf_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_patTags]
  mov qword ptr [rbp-208], rax
  call rt_alloc16
  mov qword ptr [rbp-216], rax
  mov rdx, rax
  mov qword ptr [rdx], 4
  mov rax, rdx
  mov qword ptr [rbp-216], 0
  mov qword ptr [rbp-224], rax
  mov rdi, [rbp-184]
  mov rsi, [rbp-24]
  mov qword ptr [rbp-24], 0
  call vuna_Vunac_x46_Base_x46_Encoding_x46_encInt
  mov qword ptr [rbp-232], rax
  mov rdi, [rbp-200]
  mov qword ptr [rbp-200], 0
  mov rsi, [rbp-208]
  mov qword ptr [rbp-208], 0
  mov rdx, [rbp-224]
  mov qword ptr [rbp-224], 0
  mov rcx, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_encTagAt
  .L73:
  cmp rbx, 3
  jne .L75
  .L73x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-240], rax
  mov rdx, [rbp-32]
  mov rax, [rdx+16]
  mov qword ptr [rbp-248], rax
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+24]
  mov rax, [rip + rt_caf_Eq_e3b81211eb806eeb_Vunac_x36_46_x36_Frontend_x36_46_x36_Canonical_x36_46_x36_Ast_x36_46_x36_PatTag]
  mov qword ptr [rbp-264], rax
  mov rax, [rip + rt_caf_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_patTags]
  mov qword ptr [rbp-272], rax
  call rt_alloc16
  mov qword ptr [rbp-280], rax
  mov rdx, rax
  mov qword ptr [rdx], 3
  mov rax, rdx
  mov qword ptr [rbp-280], 0
  mov qword ptr [rbp-288], rax
  mov rax, [rbp-240]
  mov qword ptr [rbp-240], 0
  mov qword ptr [rbp-296], rax
  mov rdi, [rbp-248]
  mov qword ptr [rbp-248], 0
  mov rsi, [rbp-24]
  mov qword ptr [rbp-24], 0
  call vuna_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_encPatList
  mov qword ptr [rbp-304], rax
  mov rdi, [rbp-296]
  mov qword ptr [rbp-296], 0
  mov rsi, rax
  mov qword ptr [rbp-304], 0
  call vuna_Vunac_x46_Base_x46_Encoding_x46_encStr
  mov qword ptr [rbp-312], rax
  mov rdi, [rbp-264]
  mov qword ptr [rbp-264], 0
  mov rsi, [rbp-272]
  mov qword ptr [rbp-272], 0
  mov rdx, [rbp-288]
  mov qword ptr [rbp-288], 0
  mov rcx, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_encTagAt
  .L75:
  cmp rbx, 2
  jne .L77
  .L75x:
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+8]
  mov rax, [rip + rt_caf_Eq_e3b81211eb806eeb_Vunac_x36_46_x36_Frontend_x36_46_x36_Canonical_x36_46_x36_Ast_x36_46_x36_PatTag]
  mov qword ptr [rbp-328], rax
  mov rax, [rip + rt_caf_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_patTags]
  mov qword ptr [rbp-336], rax
  call rt_alloc16
  mov qword ptr [rbp-344], rax
  mov rdx, rax
  mov qword ptr [rdx], 2
  mov rax, rdx
  mov qword ptr [rbp-344], 0
  mov qword ptr [rbp-352], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-360], rax
  mov rdi, [rbp-328]
  mov qword ptr [rbp-328], 0
  mov rsi, [rbp-336]
  mov qword ptr [rbp-336], 0
  mov rdx, [rbp-352]
  mov qword ptr [rbp-352], 0
  mov rcx, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_encTagAt
  .L77:
  cmp rbx, 1
  jne .L79
  .L77x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-368], rax
  mov rdx, [rbp-32]
  mov rax, [rdx+16]
  mov qword ptr [rbp-376], rax
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+24]
  mov rax, [rip + rt_caf_Eq_e3b81211eb806eeb_Vunac_x36_46_x36_Frontend_x36_46_x36_Canonical_x36_46_x36_Ast_x36_46_x36_PatTag]
  mov qword ptr [rbp-392], rax
  mov rax, [rip + rt_caf_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_patTags]
  mov qword ptr [rbp-400], rax
  call rt_alloc16
  mov qword ptr [rbp-408], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, rdx
  mov qword ptr [rbp-408], 0
  mov qword ptr [rbp-416], rax
  mov rax, [rbp-368]
  mov qword ptr [rbp-368], 0
  mov qword ptr [rbp-424], rax
  mov rdi, [rbp-376]
  mov qword ptr [rbp-376], 0
  mov rsi, [rbp-24]
  mov qword ptr [rbp-24], 0
  call vuna_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_encPat
  mov qword ptr [rbp-432], rax
  mov rdi, [rbp-424]
  mov qword ptr [rbp-424], 0
  mov rsi, rax
  mov qword ptr [rbp-432], 0
  call vuna_Vunac_x46_Base_x46_Encoding_x46_encStr
  mov qword ptr [rbp-440], rax
  mov rdi, [rbp-392]
  mov qword ptr [rbp-392], 0
  mov rsi, [rbp-400]
  mov qword ptr [rbp-400], 0
  mov rdx, [rbp-416]
  mov qword ptr [rbp-416], 0
  mov rcx, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_encTagAt
  .L79:
  test rbx, rbx
  jne .L81
  .L79x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-448], rax
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+16]
  mov rax, [rip + rt_caf_Eq_e3b81211eb806eeb_Vunac_x36_46_x36_Frontend_x36_46_x36_Canonical_x36_46_x36_Ast_x36_46_x36_PatTag]
  mov qword ptr [rbp-464], rax
  mov rax, [rip + rt_caf_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_patTags]
  mov qword ptr [rbp-472], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-480], rax
  mov rdi, [rbp-448]
  mov qword ptr [rbp-448], 0
  mov rsi, [rbp-24]
  mov qword ptr [rbp-24], 0
  call vuna_Vunac_x46_Base_x46_Encoding_x46_encStr
  mov qword ptr [rbp-488], rax
  mov rdi, [rbp-464]
  mov qword ptr [rbp-464], 0
  mov rsi, [rbp-472]
  mov qword ptr [rbp-472], 0
  mov rdx, [rbp-480]
  mov qword ptr [rbp-480], 0
  mov rcx, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_encTagAt
  .L81:
  call rt_trap_impossible
  .L82:
  .L80:
  .L78:
  .L76:
  .L74:
  .L72:
  .L70:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_encExprList
vuna_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_encExprList:
  push rbp
  mov rbp, rsp
  sub rsp, 64
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L83:
  lea rax, [rip + .Llit_3]
  mov qword ptr [rbp-32], rax
  mov rdi, [rbp-16]
  call vuna_Vunac_x46_Base_x46_Encoding_x46_lenOf
  mov qword ptr [rbp-40], rax
  mov rdi, rax
  mov qword ptr [rbp-40], 0
  call rt_str_from_int
  mov rsi, rax
  mov rdi, [rbp-32]
  mov qword ptr [rbp-32], 0
  call rt_str_concat
  mov qword ptr [rbp-32], rax
  lea rax, [rip + .Llit_4]
  mov rsi, rax
  mov rdi, [rbp-32]
  mov qword ptr [rbp-32], 0
  call rt_str_concat
  mov qword ptr [rbp-32], rax
  mov qword ptr [rbp-48], rax
  mov rdi, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov rsi, [rbp-24]
  mov qword ptr [rbp-24], 0
  call vuna_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_encExprListGo
  mov qword ptr [rbp-56], rax
  call rt_alloc32
  mov qword ptr [rbp-64], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rdx, [rbp-64]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov rdx, [rbp-64]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_encExprListGo
vuna_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_encExprListGo:
  push rbp
  mov rbp, rsp
  sub rsp, 80
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-80], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L84:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 1
  jne .L85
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
  mov rdi, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov rsi, [rbp-24]
  mov qword ptr [rbp-24], 0
  call vuna_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_encExprListGo
  mov qword ptr [rbp-72], rax
  mov rdi, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_encExpr
  .L85:
  cmp qword ptr [rbp-40], 0
  jne .L87
  .L85x:
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  jmp .L88
  .L87:
  call rt_trap_impossible
  .L88:
  .L86:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_encPatExprList
vuna_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_encPatExprList:
  push rbp
  mov rbp, rsp
  sub rsp, 64
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L89:
  lea rax, [rip + .Llit_3]
  mov qword ptr [rbp-32], rax
  mov rdi, [rbp-16]
  call vuna_Vunac_x46_Base_x46_Encoding_x46_lenOf
  mov qword ptr [rbp-40], rax
  mov rdi, rax
  mov qword ptr [rbp-40], 0
  call rt_str_from_int
  mov rsi, rax
  mov rdi, [rbp-32]
  mov qword ptr [rbp-32], 0
  call rt_str_concat
  mov qword ptr [rbp-32], rax
  lea rax, [rip + .Llit_4]
  mov rsi, rax
  mov rdi, [rbp-32]
  mov qword ptr [rbp-32], 0
  call rt_str_concat
  mov qword ptr [rbp-32], rax
  mov qword ptr [rbp-48], rax
  mov rdi, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov rsi, [rbp-24]
  mov qword ptr [rbp-24], 0
  call vuna_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_encPatExprListGo
  mov qword ptr [rbp-56], rax
  call rt_alloc32
  mov qword ptr [rbp-64], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rdx, [rbp-64]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov rdx, [rbp-64]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_encPatExprListGo
vuna_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_encPatExprListGo:
  push rbp
  mov rbp, rsp
  sub rsp, 128
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-128], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L90:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 1
  jne .L91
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
  mov qword ptr [rbp-64], 0
  mov rax, [rdx]
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-80], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-88], rax
  mov rdx, rax
  mov qword ptr [rbp-88], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-96], rax
  mov rdi, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov rsi, [rbp-24]
  mov qword ptr [rbp-24], 0
  call vuna_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_encPatExprListGo
  mov qword ptr [rbp-104], rax
  mov rdi, [rbp-96]
  mov qword ptr [rbp-96], 0
  mov rsi, rax
  mov qword ptr [rbp-104], 0
  call vuna_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_encBindingValue
  mov qword ptr [rbp-112], rax
  mov rdi, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov rsi, rax
  mov qword ptr [rbp-112], 0
  call vuna_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_encBindingSig
  mov qword ptr [rbp-120], rax
  mov rdi, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_encPat
  .L91:
  cmp qword ptr [rbp-40], 0
  jne .L93
  .L91x:
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  jmp .L94
  .L93:
  call rt_trap_impossible
  .L94:
  .L92:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_encBindingSig
vuna_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_encBindingSig:
  push rbp
  mov rbp, rsp
  sub rsp, 176
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L95:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-40], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-48], rax
  cmp qword ptr [rbp-48], 0
  jne .L96
  mov rax, [rip + rt_caf_Eq_e3b81211eb806eeb_Vunac_x36_46_x36_Frontend_x36_46_x36_Canonical_x36_46_x36_Ast_x36_46_x36_BindSigTag]
  mov qword ptr [rbp-56], rax
  mov rax, [rip + rt_caf_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_bindSigTags]
  mov qword ptr [rbp-64], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-80], rax
  mov rdi, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov rsi, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov rdx, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov rcx, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_encTagAt
  .L96:
  cmp qword ptr [rbp-48], 1
  jne .L98
  .L96x:
  mov rdx, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-88], rax
  mov rax, [rip + rt_caf_Eq_e3b81211eb806eeb_Vunac_x36_46_x36_Frontend_x36_46_x36_Canonical_x36_46_x36_Ast_x36_46_x36_BindSigTag]
  mov qword ptr [rbp-96], rax
  mov rax, [rip + rt_caf_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_bindSigTags]
  mov qword ptr [rbp-104], rax
  call rt_alloc16
  mov qword ptr [rbp-112], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, rdx
  mov qword ptr [rbp-112], 0
  mov qword ptr [rbp-120], rax
  mov rax, [rbp-88]
  mov qword ptr [rbp-128], rax
  mov rdx, rax
  mov qword ptr [rbp-128], 0
  mov rax, [rdx]
  mov qword ptr [rbp-136], rax
  mov rax, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov qword ptr [rbp-144], rax
  mov rdx, rax
  mov qword ptr [rbp-144], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-152], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-160], rax
  mov rdi, [rbp-152]
  mov qword ptr [rbp-152], 0
  mov rsi, rax
  mov qword ptr [rbp-160], 0
  call vuna_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_encExpr
  mov qword ptr [rbp-168], rax
  mov rdi, [rbp-136]
  mov qword ptr [rbp-136], 0
  mov rsi, rax
  mov qword ptr [rbp-168], 0
  call vuna_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_encExprList
  mov qword ptr [rbp-176], rax
  mov rdi, [rbp-96]
  mov qword ptr [rbp-96], 0
  mov rsi, [rbp-104]
  mov qword ptr [rbp-104], 0
  mov rdx, [rbp-120]
  mov qword ptr [rbp-120], 0
  mov rcx, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_encTagAt
  .L98:
  call rt_trap_impossible
  .L99:
  .L97:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_encBindingValue
vuna_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_encBindingValue:
  push rbp
  mov rbp, rsp
  sub rsp, 128
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L100:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 1
  jne .L101
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-48], rax
  mov rax, [rip + rt_caf_Eq_e3b81211eb806eeb_Vunac_x36_46_x36_Frontend_x36_46_x36_Canonical_x36_46_x36_Ast_x36_46_x36_BindingValueTag]
  mov qword ptr [rbp-56], rax
  mov rax, [rip + rt_caf_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_bindingValueTags]
  mov qword ptr [rbp-64], rax
  call rt_alloc16
  mov qword ptr [rbp-72], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, rdx
  mov qword ptr [rbp-72], 0
  mov qword ptr [rbp-80], rax
  mov rdi, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rsi, [rbp-24]
  mov qword ptr [rbp-24], 0
  call vuna_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_encClauses
  mov qword ptr [rbp-88], rax
  mov rdi, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov rsi, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov rdx, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov rcx, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_encTagAt
  .L101:
  cmp qword ptr [rbp-40], 0
  jne .L103
  .L101x:
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-96], rax
  mov rax, [rip + rt_caf_Eq_e3b81211eb806eeb_Vunac_x36_46_x36_Frontend_x36_46_x36_Canonical_x36_46_x36_Ast_x36_46_x36_BindingValueTag]
  mov qword ptr [rbp-104], rax
  mov rax, [rip + rt_caf_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_bindingValueTags]
  mov qword ptr [rbp-112], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-120], rax
  mov rdi, [rbp-96]
  mov qword ptr [rbp-96], 0
  mov rsi, [rbp-24]
  mov qword ptr [rbp-24], 0
  call vuna_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_encExpr
  mov qword ptr [rbp-128], rax
  mov rdi, [rbp-104]
  mov qword ptr [rbp-104], 0
  mov rsi, [rbp-112]
  mov qword ptr [rbp-112], 0
  mov rdx, [rbp-120]
  mov qword ptr [rbp-120], 0
  mov rcx, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_encTagAt
  .L103:
  call rt_trap_impossible
  .L104:
  .L102:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_encAltList
vuna_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_encAltList:
  push rbp
  mov rbp, rsp
  sub rsp, 64
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L105:
  lea rax, [rip + .Llit_3]
  mov qword ptr [rbp-32], rax
  mov rdi, [rbp-16]
  call vuna_Vunac_x46_Base_x46_Encoding_x46_lenOf
  mov qword ptr [rbp-40], rax
  mov rdi, rax
  mov qword ptr [rbp-40], 0
  call rt_str_from_int
  mov rsi, rax
  mov rdi, [rbp-32]
  mov qword ptr [rbp-32], 0
  call rt_str_concat
  mov qword ptr [rbp-32], rax
  lea rax, [rip + .Llit_4]
  mov rsi, rax
  mov rdi, [rbp-32]
  mov qword ptr [rbp-32], 0
  call rt_str_concat
  mov qword ptr [rbp-32], rax
  mov qword ptr [rbp-48], rax
  mov rdi, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov rsi, [rbp-24]
  mov qword ptr [rbp-24], 0
  call vuna_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_encAltListGo
  mov qword ptr [rbp-56], rax
  call rt_alloc32
  mov qword ptr [rbp-64], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rdx, [rbp-64]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov rdx, [rbp-64]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_encAltListGo
vuna_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_encAltListGo:
  push rbp
  mov rbp, rsp
  sub rsp, 112
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-112], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L106:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 1
  jne .L107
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
  mov qword ptr [rbp-64], 0
  mov rax, [rdx]
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-80], rax
  mov rdx, rax
  mov qword ptr [rbp-80], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-88], rax
  mov rdi, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov rsi, [rbp-24]
  mov qword ptr [rbp-24], 0
  call vuna_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_encAltListGo
  mov qword ptr [rbp-96], rax
  mov rdi, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov rsi, rax
  mov qword ptr [rbp-96], 0
  call vuna_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_encExpr
  mov qword ptr [rbp-104], rax
  mov rdi, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_encPat
  .L107:
  cmp qword ptr [rbp-40], 0
  jne .L109
  .L107x:
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  jmp .L110
  .L109:
  call rt_trap_impossible
  .L110:
  .L108:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_encClauses
vuna_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_encClauses:
  push rbp
  mov rbp, rsp
  sub rsp, 64
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L111:
  lea rax, [rip + .Llit_3]
  mov qword ptr [rbp-32], rax
  mov rdi, [rbp-16]
  call vuna_Vunac_x46_Base_x46_Encoding_x46_lenOf
  mov qword ptr [rbp-40], rax
  mov rdi, rax
  mov qword ptr [rbp-40], 0
  call rt_str_from_int
  mov rsi, rax
  mov rdi, [rbp-32]
  mov qword ptr [rbp-32], 0
  call rt_str_concat
  mov qword ptr [rbp-32], rax
  lea rax, [rip + .Llit_4]
  mov rsi, rax
  mov rdi, [rbp-32]
  mov qword ptr [rbp-32], 0
  call rt_str_concat
  mov qword ptr [rbp-32], rax
  mov qword ptr [rbp-48], rax
  mov rdi, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov rsi, [rbp-24]
  mov qword ptr [rbp-24], 0
  call vuna_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_encClausesGo
  mov qword ptr [rbp-56], rax
  call rt_alloc32
  mov qword ptr [rbp-64], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rdx, [rbp-64]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov rdx, [rbp-64]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_encClausesGo
vuna_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_encClausesGo:
  push rbp
  mov rbp, rsp
  sub rsp, 112
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-112], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L112:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 1
  jne .L113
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
  mov qword ptr [rbp-64], 0
  mov rax, [rdx]
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-80], rax
  mov rdx, rax
  mov qword ptr [rbp-80], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-88], rax
  mov rdi, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov rsi, [rbp-24]
  mov qword ptr [rbp-24], 0
  call vuna_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_encClausesGo
  mov qword ptr [rbp-96], rax
  mov rdi, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov rsi, rax
  mov qword ptr [rbp-96], 0
  call vuna_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_encExpr
  mov qword ptr [rbp-104], rax
  mov rdi, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_encPatList
  .L113:
  cmp qword ptr [rbp-40], 0
  jne .L115
  .L113x:
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  jmp .L116
  .L115:
  call rt_trap_impossible
  .L116:
  .L114:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_encStmtList
vuna_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_encStmtList:
  push rbp
  mov rbp, rsp
  sub rsp, 64
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L117:
  lea rax, [rip + .Llit_3]
  mov qword ptr [rbp-32], rax
  mov rdi, [rbp-16]
  call vuna_Vunac_x46_Base_x46_Encoding_x46_lenOf
  mov qword ptr [rbp-40], rax
  mov rdi, rax
  mov qword ptr [rbp-40], 0
  call rt_str_from_int
  mov rsi, rax
  mov rdi, [rbp-32]
  mov qword ptr [rbp-32], 0
  call rt_str_concat
  mov qword ptr [rbp-32], rax
  lea rax, [rip + .Llit_4]
  mov rsi, rax
  mov rdi, [rbp-32]
  mov qword ptr [rbp-32], 0
  call rt_str_concat
  mov qword ptr [rbp-32], rax
  mov qword ptr [rbp-48], rax
  mov rdi, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov rsi, [rbp-24]
  mov qword ptr [rbp-24], 0
  call vuna_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_encStmtListGo
  mov qword ptr [rbp-56], rax
  call rt_alloc32
  mov qword ptr [rbp-64], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rdx, [rbp-64]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov rdx, [rbp-64]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_encStmtListGo
vuna_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_encStmtListGo:
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 304
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-240], 0
  mov qword ptr [rbp-160], 0
  mov qword ptr [rbp-88], 0
  mov qword ptr [rbp-72], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L118:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 1
  jne .L119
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
  mov rbx, rax
  cmp rbx, 2
  jne .L121
  mov rdx, [rbp-64]
  mov rax, [rdx+8]
  mov qword ptr [rbp-80], rax
  mov rdx, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov rax, [rdx+16]
  mov rax, [rip + rt_caf_Eq_e3b81211eb806eeb_Vunac_x36_46_x36_Frontend_x36_46_x36_Canonical_x36_46_x36_Ast_x36_46_x36_DoStmtTag]
  mov qword ptr [rbp-96], rax
  mov rax, [rip + rt_caf_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_doStmtTags]
  mov qword ptr [rbp-104], rax
  call rt_alloc16
  mov qword ptr [rbp-112], rax
  mov rdx, rax
  mov qword ptr [rdx], 2
  mov rax, rdx
  mov qword ptr [rbp-112], 0
  mov qword ptr [rbp-120], rax
  mov rax, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov qword ptr [rbp-128], rax
  mov rdi, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov rsi, [rbp-24]
  mov qword ptr [rbp-24], 0
  call vuna_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_encStmtListGo
  mov qword ptr [rbp-136], rax
  mov rdi, [rbp-128]
  mov qword ptr [rbp-128], 0
  mov rsi, rax
  mov qword ptr [rbp-136], 0
  call vuna_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_encPatExprList
  mov qword ptr [rbp-144], rax
  mov rdi, [rbp-96]
  mov qword ptr [rbp-96], 0
  mov rsi, [rbp-104]
  mov qword ptr [rbp-104], 0
  mov rdx, [rbp-120]
  mov qword ptr [rbp-120], 0
  mov rcx, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_encTagAt
  .L121:
  cmp rbx, 1
  jne .L123
  .L121x:
  mov rdx, [rbp-64]
  mov rax, [rdx+8]
  mov qword ptr [rbp-152], rax
  mov rdx, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov rax, [rdx+16]
  mov rax, [rip + rt_caf_Eq_e3b81211eb806eeb_Vunac_x36_46_x36_Frontend_x36_46_x36_Canonical_x36_46_x36_Ast_x36_46_x36_DoStmtTag]
  mov qword ptr [rbp-168], rax
  mov rax, [rip + rt_caf_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_doStmtTags]
  mov qword ptr [rbp-176], rax
  call rt_alloc16
  mov qword ptr [rbp-184], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, rdx
  mov qword ptr [rbp-184], 0
  mov qword ptr [rbp-192], rax
  mov rax, [rbp-152]
  mov qword ptr [rbp-152], 0
  mov qword ptr [rbp-200], rax
  mov rdi, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov rsi, [rbp-24]
  mov qword ptr [rbp-24], 0
  call vuna_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_encStmtListGo
  mov qword ptr [rbp-208], rax
  mov rdi, [rbp-200]
  mov qword ptr [rbp-200], 0
  mov rsi, rax
  mov qword ptr [rbp-208], 0
  call vuna_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_encExpr
  mov qword ptr [rbp-216], rax
  mov rdi, [rbp-168]
  mov qword ptr [rbp-168], 0
  mov rsi, [rbp-176]
  mov qword ptr [rbp-176], 0
  mov rdx, [rbp-192]
  mov qword ptr [rbp-192], 0
  mov rcx, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_encTagAt
  .L123:
  test rbx, rbx
  jne .L125
  .L123x:
  mov rdx, [rbp-64]
  mov rax, [rdx+8]
  mov qword ptr [rbp-224], rax
  mov rdx, [rbp-64]
  mov rax, [rdx+16]
  mov qword ptr [rbp-232], rax
  mov rdx, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov rax, [rdx+24]
  mov rax, [rip + rt_caf_Eq_e3b81211eb806eeb_Vunac_x36_46_x36_Frontend_x36_46_x36_Canonical_x36_46_x36_Ast_x36_46_x36_DoStmtTag]
  mov qword ptr [rbp-248], rax
  mov rax, [rip + rt_caf_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_doStmtTags]
  mov qword ptr [rbp-256], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-264], rax
  mov rax, [rbp-224]
  mov qword ptr [rbp-224], 0
  mov qword ptr [rbp-272], rax
  mov rax, [rbp-232]
  mov qword ptr [rbp-232], 0
  mov qword ptr [rbp-280], rax
  mov rdi, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov rsi, [rbp-24]
  mov qword ptr [rbp-24], 0
  call vuna_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_encStmtListGo
  mov qword ptr [rbp-288], rax
  mov rdi, [rbp-280]
  mov qword ptr [rbp-280], 0
  mov rsi, rax
  mov qword ptr [rbp-288], 0
  call vuna_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_encExpr
  mov qword ptr [rbp-296], rax
  mov rdi, [rbp-272]
  mov qword ptr [rbp-272], 0
  mov rsi, rax
  mov qword ptr [rbp-296], 0
  call vuna_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_encPat
  mov qword ptr [rbp-304], rax
  mov rdi, [rbp-248]
  mov qword ptr [rbp-248], 0
  mov rsi, [rbp-256]
  mov qword ptr [rbp-256], 0
  mov rdx, [rbp-264]
  mov qword ptr [rbp-264], 0
  mov rcx, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_encTagAt
  .L125:
  call rt_trap_impossible
  .L126:
  .L124:
  .L122:
  jmp .L120
  .L119:
  cmp qword ptr [rbp-40], 0
  jne .L127
  .L119x:
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  jmp .L128
  .L127:
  call rt_trap_impossible
  .L128:
  .L120:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_encPartList
vuna_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_encPartList:
  push rbp
  mov rbp, rsp
  sub rsp, 64
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L129:
  lea rax, [rip + .Llit_3]
  mov qword ptr [rbp-32], rax
  mov rdi, [rbp-16]
  call vuna_Vunac_x46_Base_x46_Encoding_x46_lenOf
  mov qword ptr [rbp-40], rax
  mov rdi, rax
  mov qword ptr [rbp-40], 0
  call rt_str_from_int
  mov rsi, rax
  mov rdi, [rbp-32]
  mov qword ptr [rbp-32], 0
  call rt_str_concat
  mov qword ptr [rbp-32], rax
  lea rax, [rip + .Llit_4]
  mov rsi, rax
  mov rdi, [rbp-32]
  mov qword ptr [rbp-32], 0
  call rt_str_concat
  mov qword ptr [rbp-32], rax
  mov qword ptr [rbp-48], rax
  mov rdi, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov rsi, [rbp-24]
  mov qword ptr [rbp-24], 0
  call vuna_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_encPartListGo
  mov qword ptr [rbp-56], rax
  call rt_alloc32
  mov qword ptr [rbp-64], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rdx, [rbp-64]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov rdx, [rbp-64]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_encPartListGo
vuna_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_encPartListGo:
  push rbp
  mov rbp, rsp
  sub rsp, 192
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L130:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 1
  jne .L131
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
  cmp qword ptr [rbp-72], 1
  jne .L133
  mov rdx, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-80], rax
  mov rax, [rip + rt_caf_Eq_e3b81211eb806eeb_Vunac_x36_46_x36_Frontend_x36_46_x36_Canonical_x36_46_x36_Ast_x36_46_x36_InterpPartTag]
  mov qword ptr [rbp-88], rax
  mov rax, [rip + rt_caf_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_interpPartTags]
  mov qword ptr [rbp-96], rax
  call rt_alloc16
  mov qword ptr [rbp-104], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, rdx
  mov qword ptr [rbp-104], 0
  mov qword ptr [rbp-112], rax
  mov rax, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov qword ptr [rbp-120], rax
  mov rdi, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov rsi, [rbp-24]
  mov qword ptr [rbp-24], 0
  call vuna_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_encPartListGo
  mov qword ptr [rbp-128], rax
  mov rdi, [rbp-120]
  mov qword ptr [rbp-120], 0
  mov rsi, rax
  mov qword ptr [rbp-128], 0
  call vuna_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_encExpr
  mov qword ptr [rbp-136], rax
  mov rdi, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov rsi, [rbp-96]
  mov qword ptr [rbp-96], 0
  mov rdx, [rbp-112]
  mov qword ptr [rbp-112], 0
  mov rcx, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_encTagAt
  .L133:
  cmp qword ptr [rbp-72], 0
  jne .L135
  .L133x:
  mov rdx, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-144], rax
  mov rax, [rip + rt_caf_Eq_e3b81211eb806eeb_Vunac_x36_46_x36_Frontend_x36_46_x36_Canonical_x36_46_x36_Ast_x36_46_x36_InterpPartTag]
  mov qword ptr [rbp-152], rax
  mov rax, [rip + rt_caf_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_interpPartTags]
  mov qword ptr [rbp-160], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-168], rax
  mov rax, [rbp-144]
  mov qword ptr [rbp-144], 0
  mov qword ptr [rbp-176], rax
  mov rdi, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov rsi, [rbp-24]
  mov qword ptr [rbp-24], 0
  call vuna_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_encPartListGo
  mov qword ptr [rbp-184], rax
  mov rdi, [rbp-176]
  mov qword ptr [rbp-176], 0
  mov rsi, rax
  mov qword ptr [rbp-184], 0
  call vuna_Vunac_x46_Base_x46_Encoding_x46_encStr
  mov qword ptr [rbp-192], rax
  mov rdi, [rbp-152]
  mov qword ptr [rbp-152], 0
  mov rsi, [rbp-160]
  mov qword ptr [rbp-160], 0
  mov rdx, [rbp-168]
  mov qword ptr [rbp-168], 0
  mov rcx, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_encTagAt
  .L135:
  call rt_trap_impossible
  .L136:
  .L134:
  jmp .L132
  .L131:
  cmp qword ptr [rbp-40], 0
  jne .L137
  .L131x:
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  jmp .L138
  .L137:
  call rt_trap_impossible
  .L138:
  .L132:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_encStrExprList
vuna_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_encStrExprList:
  push rbp
  mov rbp, rsp
  sub rsp, 64
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L139:
  lea rax, [rip + .Llit_3]
  mov qword ptr [rbp-32], rax
  mov rdi, [rbp-16]
  call vuna_Vunac_x46_Base_x46_Encoding_x46_lenOf
  mov qword ptr [rbp-40], rax
  mov rdi, rax
  mov qword ptr [rbp-40], 0
  call rt_str_from_int
  mov rsi, rax
  mov rdi, [rbp-32]
  mov qword ptr [rbp-32], 0
  call rt_str_concat
  mov qword ptr [rbp-32], rax
  lea rax, [rip + .Llit_4]
  mov rsi, rax
  mov rdi, [rbp-32]
  mov qword ptr [rbp-32], 0
  call rt_str_concat
  mov qword ptr [rbp-32], rax
  mov qword ptr [rbp-48], rax
  mov rdi, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov rsi, [rbp-24]
  mov qword ptr [rbp-24], 0
  call vuna_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_encStrExprListGo
  mov qword ptr [rbp-56], rax
  call rt_alloc32
  mov qword ptr [rbp-64], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rdx, [rbp-64]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov rdx, [rbp-64]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_encStrExprListGo
vuna_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_encStrExprListGo:
  push rbp
  mov rbp, rsp
  sub rsp, 112
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L140:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 1
  jne .L141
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
  mov qword ptr [rbp-80], rax
  mov rax, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov qword ptr [rbp-88], rax
  mov rax, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov qword ptr [rbp-96], rax
  mov rdi, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov rsi, [rbp-24]
  mov qword ptr [rbp-24], 0
  call vuna_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_encStrExprListGo
  mov qword ptr [rbp-104], rax
  mov rdi, [rbp-96]
  mov qword ptr [rbp-96], 0
  mov rsi, rax
  mov qword ptr [rbp-104], 0
  call vuna_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_encExpr
  mov qword ptr [rbp-112], rax
  mov rdi, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vunac_x46_Base_x46_Encoding_x46_encStr
  .L141:
  cmp qword ptr [rbp-40], 0
  jne .L143
  .L141x:
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  jmp .L144
  .L143:
  call rt_trap_impossible
  .L144:
  .L142:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_encExpr
vuna_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_encExpr:
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 1232
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-1232], 0
  mov qword ptr [rbp-1192], 0
  mov qword ptr [rbp-1136], 0
  mov qword ptr [rbp-1080], 0
  mov qword ptr [rbp-992], 0
  mov qword ptr [rbp-912], 0
  mov qword ptr [rbp-784], 0
  mov qword ptr [rbp-664], 0
  mov qword ptr [rbp-576], 0
  mov qword ptr [rbp-480], 0
  mov qword ptr [rbp-392], 0
  mov qword ptr [rbp-312], 0
  mov qword ptr [rbp-232], 0
  mov qword ptr [rbp-168], 0
  mov qword ptr [rbp-112], 0
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L145:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov rbx, rax
  cmp rbx, 14
  jne .L146
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-48], rax
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+16]
  mov rax, [rip + rt_caf_Eq_e3b81211eb806eeb_Vunac_x36_46_x36_Frontend_x36_46_x36_Canonical_x36_46_x36_Ast_x36_46_x36_ExprTag]
  mov qword ptr [rbp-64], rax
  mov rax, [rip + rt_caf_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_exprTags]
  mov qword ptr [rbp-72], rax
  call rt_alloc16
  mov qword ptr [rbp-80], rax
  mov rdx, rax
  mov qword ptr [rdx], 14
  mov rax, rdx
  mov qword ptr [rbp-80], 0
  mov qword ptr [rbp-88], rax
  mov rdi, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rsi, [rbp-24]
  mov qword ptr [rbp-24], 0
  call vuna_Vunac_x46_Base_x46_Encoding_x46_encStr
  mov qword ptr [rbp-96], rax
  mov rdi, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov rsi, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov rdx, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov rcx, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_encTagAt
  .L146:
  cmp rbx, 13
  jne .L148
  .L146x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-104], rax
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+16]
  mov rax, [rip + rt_caf_Eq_e3b81211eb806eeb_Vunac_x36_46_x36_Frontend_x36_46_x36_Canonical_x36_46_x36_Ast_x36_46_x36_ExprTag]
  mov qword ptr [rbp-120], rax
  mov rax, [rip + rt_caf_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_exprTags]
  mov qword ptr [rbp-128], rax
  call rt_alloc16
  mov qword ptr [rbp-136], rax
  mov rdx, rax
  mov qword ptr [rdx], 13
  mov rax, rdx
  mov qword ptr [rbp-136], 0
  mov qword ptr [rbp-144], rax
  mov rdi, [rbp-104]
  mov qword ptr [rbp-104], 0
  mov rsi, [rbp-24]
  mov qword ptr [rbp-24], 0
  call vuna_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_encPartList
  mov qword ptr [rbp-152], rax
  mov rdi, [rbp-120]
  mov qword ptr [rbp-120], 0
  mov rsi, [rbp-128]
  mov qword ptr [rbp-128], 0
  mov rdx, [rbp-144]
  mov qword ptr [rbp-144], 0
  mov rcx, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_encTagAt
  .L148:
  cmp rbx, 12
  jne .L150
  .L148x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-160], rax
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+16]
  mov rax, [rip + rt_caf_Eq_e3b81211eb806eeb_Vunac_x36_46_x36_Frontend_x36_46_x36_Canonical_x36_46_x36_Ast_x36_46_x36_ExprTag]
  mov qword ptr [rbp-176], rax
  mov rax, [rip + rt_caf_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_exprTags]
  mov qword ptr [rbp-184], rax
  call rt_alloc16
  mov qword ptr [rbp-192], rax
  mov rdx, rax
  mov qword ptr [rdx], 12
  mov rax, rdx
  mov qword ptr [rbp-192], 0
  mov qword ptr [rbp-200], rax
  mov rdi, [rbp-160]
  mov qword ptr [rbp-160], 0
  mov rsi, [rbp-24]
  mov qword ptr [rbp-24], 0
  call vuna_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_encStmtList
  mov qword ptr [rbp-208], rax
  mov rdi, [rbp-176]
  mov qword ptr [rbp-176], 0
  mov rsi, [rbp-184]
  mov qword ptr [rbp-184], 0
  mov rdx, [rbp-200]
  mov qword ptr [rbp-200], 0
  mov rcx, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_encTagAt
  .L150:
  cmp rbx, 11
  jne .L152
  .L150x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-216], rax
  mov rdx, [rbp-32]
  mov rax, [rdx+16]
  mov qword ptr [rbp-224], rax
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+24]
  mov rax, [rip + rt_caf_Eq_e3b81211eb806eeb_Vunac_x36_46_x36_Frontend_x36_46_x36_Canonical_x36_46_x36_Ast_x36_46_x36_ExprTag]
  mov qword ptr [rbp-240], rax
  mov rax, [rip + rt_caf_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_exprTags]
  mov qword ptr [rbp-248], rax
  call rt_alloc16
  mov qword ptr [rbp-256], rax
  mov rdx, rax
  mov qword ptr [rdx], 11
  mov rax, rdx
  mov qword ptr [rbp-256], 0
  mov qword ptr [rbp-264], rax
  mov rax, [rbp-216]
  mov qword ptr [rbp-216], 0
  mov qword ptr [rbp-272], rax
  mov rdi, [rbp-224]
  mov qword ptr [rbp-224], 0
  mov rsi, [rbp-24]
  mov qword ptr [rbp-24], 0
  call vuna_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_encStrExprList
  mov qword ptr [rbp-280], rax
  mov rdi, [rbp-272]
  mov qword ptr [rbp-272], 0
  mov rsi, rax
  mov qword ptr [rbp-280], 0
  call vuna_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_encExpr
  mov qword ptr [rbp-288], rax
  mov rdi, [rbp-240]
  mov qword ptr [rbp-240], 0
  mov rsi, [rbp-248]
  mov qword ptr [rbp-248], 0
  mov rdx, [rbp-264]
  mov qword ptr [rbp-264], 0
  mov rcx, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_encTagAt
  .L152:
  cmp rbx, 10
  jne .L154
  .L152x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-296], rax
  mov rdx, [rbp-32]
  mov rax, [rdx+16]
  mov qword ptr [rbp-304], rax
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+24]
  mov rax, [rip + rt_caf_Eq_e3b81211eb806eeb_Vunac_x36_46_x36_Frontend_x36_46_x36_Canonical_x36_46_x36_Ast_x36_46_x36_ExprTag]
  mov qword ptr [rbp-320], rax
  mov rax, [rip + rt_caf_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_exprTags]
  mov qword ptr [rbp-328], rax
  call rt_alloc16
  mov qword ptr [rbp-336], rax
  mov rdx, rax
  mov qword ptr [rdx], 10
  mov rax, rdx
  mov qword ptr [rbp-336], 0
  mov qword ptr [rbp-344], rax
  mov rax, [rbp-296]
  mov qword ptr [rbp-296], 0
  mov qword ptr [rbp-352], rax
  mov rdi, [rbp-304]
  mov qword ptr [rbp-304], 0
  mov rsi, [rbp-24]
  mov qword ptr [rbp-24], 0
  call vuna_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_encStrExprList
  mov qword ptr [rbp-360], rax
  mov rdi, [rbp-352]
  mov qword ptr [rbp-352], 0
  mov rsi, rax
  mov qword ptr [rbp-360], 0
  call vuna_Vunac_x46_Base_x46_Encoding_x46_encStr
  mov qword ptr [rbp-368], rax
  mov rdi, [rbp-320]
  mov qword ptr [rbp-320], 0
  mov rsi, [rbp-328]
  mov qword ptr [rbp-328], 0
  mov rdx, [rbp-344]
  mov qword ptr [rbp-344], 0
  mov rcx, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_encTagAt
  .L154:
  cmp rbx, 9
  jne .L156
  .L154x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-376], rax
  mov rdx, [rbp-32]
  mov rax, [rdx+16]
  mov qword ptr [rbp-384], rax
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+24]
  mov rax, [rip + rt_caf_Eq_e3b81211eb806eeb_Vunac_x36_46_x36_Frontend_x36_46_x36_Canonical_x36_46_x36_Ast_x36_46_x36_ExprTag]
  mov qword ptr [rbp-400], rax
  mov rax, [rip + rt_caf_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_exprTags]
  mov qword ptr [rbp-408], rax
  call rt_alloc16
  mov qword ptr [rbp-416], rax
  mov rdx, rax
  mov qword ptr [rdx], 9
  mov rax, rdx
  mov qword ptr [rbp-416], 0
  mov qword ptr [rbp-424], rax
  mov rax, [rbp-376]
  mov qword ptr [rbp-376], 0
  mov qword ptr [rbp-432], rax
  mov rdi, [rbp-384]
  mov qword ptr [rbp-384], 0
  mov rsi, [rbp-24]
  mov qword ptr [rbp-24], 0
  call vuna_Vunac_x46_Base_x46_Encoding_x46_encStr
  mov qword ptr [rbp-440], rax
  mov rdi, [rbp-432]
  mov qword ptr [rbp-432], 0
  mov rsi, rax
  mov qword ptr [rbp-440], 0
  call vuna_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_encExpr
  mov qword ptr [rbp-448], rax
  mov rdi, [rbp-400]
  mov qword ptr [rbp-400], 0
  mov rsi, [rbp-408]
  mov qword ptr [rbp-408], 0
  mov rdx, [rbp-424]
  mov qword ptr [rbp-424], 0
  mov rcx, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_encTagAt
  .L156:
  cmp rbx, 8
  jne .L158
  .L156x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-456], rax
  mov rdx, [rbp-32]
  mov rax, [rdx+16]
  mov qword ptr [rbp-464], rax
  mov rdx, [rbp-32]
  mov rax, [rdx+24]
  mov qword ptr [rbp-472], rax
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+32]
  mov rax, [rip + rt_caf_Eq_e3b81211eb806eeb_Vunac_x36_46_x36_Frontend_x36_46_x36_Canonical_x36_46_x36_Ast_x36_46_x36_ExprTag]
  mov qword ptr [rbp-488], rax
  mov rax, [rip + rt_caf_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_exprTags]
  mov qword ptr [rbp-496], rax
  call rt_alloc16
  mov qword ptr [rbp-504], rax
  mov rdx, rax
  mov qword ptr [rdx], 8
  mov rax, rdx
  mov qword ptr [rbp-504], 0
  mov qword ptr [rbp-512], rax
  mov rax, [rbp-456]
  mov qword ptr [rbp-456], 0
  mov qword ptr [rbp-520], rax
  mov rax, [rbp-464]
  mov qword ptr [rbp-464], 0
  mov qword ptr [rbp-528], rax
  mov rdi, [rbp-472]
  mov qword ptr [rbp-472], 0
  mov rsi, [rbp-24]
  mov qword ptr [rbp-24], 0
  call vuna_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_encExpr
  mov qword ptr [rbp-536], rax
  mov rdi, [rbp-528]
  mov qword ptr [rbp-528], 0
  mov rsi, rax
  mov qword ptr [rbp-536], 0
  call vuna_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_encExpr
  mov qword ptr [rbp-544], rax
  mov rdi, [rbp-520]
  mov qword ptr [rbp-520], 0
  mov rsi, rax
  mov qword ptr [rbp-544], 0
  call vuna_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_encExpr
  mov qword ptr [rbp-552], rax
  mov rdi, [rbp-488]
  mov qword ptr [rbp-488], 0
  mov rsi, [rbp-496]
  mov qword ptr [rbp-496], 0
  mov rdx, [rbp-512]
  mov qword ptr [rbp-512], 0
  mov rcx, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_encTagAt
  .L158:
  cmp rbx, 7
  jne .L160
  .L158x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-560], rax
  mov rdx, [rbp-32]
  mov rax, [rdx+16]
  mov qword ptr [rbp-568], rax
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+24]
  mov rax, [rip + rt_caf_Eq_e3b81211eb806eeb_Vunac_x36_46_x36_Frontend_x36_46_x36_Canonical_x36_46_x36_Ast_x36_46_x36_ExprTag]
  mov qword ptr [rbp-584], rax
  mov rax, [rip + rt_caf_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_exprTags]
  mov qword ptr [rbp-592], rax
  call rt_alloc16
  mov qword ptr [rbp-600], rax
  mov rdx, rax
  mov qword ptr [rdx], 7
  mov rax, rdx
  mov qword ptr [rbp-600], 0
  mov qword ptr [rbp-608], rax
  mov rax, [rbp-560]
  mov qword ptr [rbp-560], 0
  mov qword ptr [rbp-616], rax
  mov rdi, [rbp-568]
  mov qword ptr [rbp-568], 0
  mov rsi, [rbp-24]
  mov qword ptr [rbp-24], 0
  call vuna_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_encAltList
  mov qword ptr [rbp-624], rax
  mov rdi, [rbp-616]
  mov qword ptr [rbp-616], 0
  mov rsi, rax
  mov qword ptr [rbp-624], 0
  call vuna_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_encExpr
  mov qword ptr [rbp-632], rax
  mov rdi, [rbp-584]
  mov qword ptr [rbp-584], 0
  mov rsi, [rbp-592]
  mov qword ptr [rbp-592], 0
  mov rdx, [rbp-608]
  mov qword ptr [rbp-608], 0
  mov rcx, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_encTagAt
  .L160:
  cmp rbx, 6
  jne .L162
  .L160x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-640], rax
  mov rdx, [rbp-32]
  mov rax, [rdx+16]
  mov qword ptr [rbp-648], rax
  mov rdx, [rbp-32]
  mov rax, [rdx+24]
  mov qword ptr [rbp-656], rax
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+32]
  mov rax, [rip + rt_caf_Eq_e3b81211eb806eeb_Vunac_x36_46_x36_Frontend_x36_46_x36_Canonical_x36_46_x36_Ast_x36_46_x36_ExprTag]
  mov qword ptr [rbp-672], rax
  mov rax, [rip + rt_caf_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_exprTags]
  mov qword ptr [rbp-680], rax
  call rt_alloc16
  mov qword ptr [rbp-688], rax
  mov rdx, rax
  mov qword ptr [rdx], 6
  mov rax, rdx
  mov qword ptr [rbp-688], 0
  mov qword ptr [rbp-696], rax
  mov rax, [rbp-640]
  mov qword ptr [rbp-640], 0
  mov qword ptr [rbp-704], rax
  mov rax, [rbp-648]
  mov qword ptr [rbp-648], 0
  mov qword ptr [rbp-712], rax
  mov rdi, [rbp-656]
  mov rsi, [rbp-24]
  mov qword ptr [rbp-24], 0
  call vuna_Vunac_x46_Base_x46_Encoding_x46_encBool
  mov qword ptr [rbp-720], rax
  mov rdi, [rbp-712]
  mov qword ptr [rbp-712], 0
  mov rsi, rax
  mov qword ptr [rbp-720], 0
  call vuna_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_encExpr
  mov qword ptr [rbp-728], rax
  mov rdi, [rbp-704]
  mov qword ptr [rbp-704], 0
  mov rsi, rax
  mov qword ptr [rbp-728], 0
  call vuna_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_encPatExprList
  mov qword ptr [rbp-736], rax
  mov rdi, [rbp-672]
  mov qword ptr [rbp-672], 0
  mov rsi, [rbp-680]
  mov qword ptr [rbp-680], 0
  mov rdx, [rbp-696]
  mov qword ptr [rbp-696], 0
  mov rcx, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_encTagAt
  .L162:
  cmp rbx, 5
  jne .L164
  .L162x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-744], rax
  mov rdx, [rbp-32]
  mov rax, [rdx+16]
  mov qword ptr [rbp-752], rax
  mov rdx, [rbp-32]
  mov rax, [rdx+24]
  mov qword ptr [rbp-760], rax
  mov rdx, [rbp-32]
  mov rax, [rdx+32]
  mov qword ptr [rbp-768], rax
  mov rdx, [rbp-32]
  mov rax, [rdx+40]
  mov qword ptr [rbp-776], rax
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+48]
  mov rax, [rip + rt_caf_Eq_e3b81211eb806eeb_Vunac_x36_46_x36_Frontend_x36_46_x36_Canonical_x36_46_x36_Ast_x36_46_x36_ExprTag]
  mov qword ptr [rbp-792], rax
  mov rax, [rip + rt_caf_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_exprTags]
  mov qword ptr [rbp-800], rax
  call rt_alloc16
  mov qword ptr [rbp-808], rax
  mov rdx, rax
  mov qword ptr [rdx], 5
  mov rax, rdx
  mov qword ptr [rbp-808], 0
  mov qword ptr [rbp-816], rax
  mov rax, [rbp-744]
  mov qword ptr [rbp-744], 0
  mov qword ptr [rbp-824], rax
  mov rax, [rbp-752]
  mov qword ptr [rbp-832], rax
  mov rax, [rbp-760]
  mov qword ptr [rbp-760], 0
  mov qword ptr [rbp-840], rax
  mov rax, [rbp-768]
  mov qword ptr [rbp-768], 0
  mov qword ptr [rbp-848], rax
  mov rdi, [rbp-776]
  mov qword ptr [rbp-776], 0
  mov rsi, [rbp-24]
  mov qword ptr [rbp-24], 0
  call vuna_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_encExpr
  mov qword ptr [rbp-856], rax
  mov rdi, [rbp-848]
  mov qword ptr [rbp-848], 0
  mov rsi, rax
  mov qword ptr [rbp-856], 0
  call vuna_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_encExpr
  mov qword ptr [rbp-864], rax
  mov rdi, [rbp-840]
  mov qword ptr [rbp-840], 0
  mov rsi, rax
  mov qword ptr [rbp-864], 0
  call vuna_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_encMaybeQty
  mov qword ptr [rbp-872], rax
  mov rdi, [rbp-832]
  mov rsi, rax
  mov qword ptr [rbp-872], 0
  call vuna_Vunac_x46_Base_x46_Encoding_x46_encBool
  mov qword ptr [rbp-880], rax
  mov rdi, [rbp-824]
  mov qword ptr [rbp-824], 0
  mov rsi, rax
  mov qword ptr [rbp-880], 0
  call vuna_Vunac_x46_Base_x46_Encoding_x46_encStr
  mov qword ptr [rbp-888], rax
  mov rdi, [rbp-792]
  mov qword ptr [rbp-792], 0
  mov rsi, [rbp-800]
  mov qword ptr [rbp-800], 0
  mov rdx, [rbp-816]
  mov qword ptr [rbp-816], 0
  mov rcx, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_encTagAt
  .L164:
  cmp rbx, 4
  jne .L166
  .L164x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-896], rax
  mov rdx, [rbp-32]
  mov rax, [rdx+16]
  mov qword ptr [rbp-904], rax
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+24]
  mov rax, [rip + rt_caf_Eq_e3b81211eb806eeb_Vunac_x36_46_x36_Frontend_x36_46_x36_Canonical_x36_46_x36_Ast_x36_46_x36_ExprTag]
  mov qword ptr [rbp-920], rax
  mov rax, [rip + rt_caf_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_exprTags]
  mov qword ptr [rbp-928], rax
  call rt_alloc16
  mov qword ptr [rbp-936], rax
  mov rdx, rax
  mov qword ptr [rdx], 4
  mov rax, rdx
  mov qword ptr [rbp-936], 0
  mov qword ptr [rbp-944], rax
  mov rax, [rbp-896]
  mov qword ptr [rbp-896], 0
  mov qword ptr [rbp-952], rax
  mov rdi, [rbp-904]
  mov qword ptr [rbp-904], 0
  mov rsi, [rbp-24]
  mov qword ptr [rbp-24], 0
  call vuna_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_encExprList
  mov qword ptr [rbp-960], rax
  mov rdi, [rbp-952]
  mov qword ptr [rbp-952], 0
  mov rsi, rax
  mov qword ptr [rbp-960], 0
  call vuna_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_encExpr
  mov qword ptr [rbp-968], rax
  mov rdi, [rbp-920]
  mov qword ptr [rbp-920], 0
  mov rsi, [rbp-928]
  mov qword ptr [rbp-928], 0
  mov rdx, [rbp-944]
  mov qword ptr [rbp-944], 0
  mov rcx, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_encTagAt
  .L166:
  cmp rbx, 3
  jne .L168
  .L166x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-976], rax
  mov rdx, [rbp-32]
  mov rax, [rdx+16]
  mov qword ptr [rbp-984], rax
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+24]
  mov rax, [rip + rt_caf_Eq_e3b81211eb806eeb_Vunac_x36_46_x36_Frontend_x36_46_x36_Canonical_x36_46_x36_Ast_x36_46_x36_ExprTag]
  mov qword ptr [rbp-1000], rax
  mov rax, [rip + rt_caf_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_exprTags]
  mov qword ptr [rbp-1008], rax
  call rt_alloc16
  mov qword ptr [rbp-1016], rax
  mov rdx, rax
  mov qword ptr [rdx], 3
  mov rax, rdx
  mov qword ptr [rbp-1016], 0
  mov qword ptr [rbp-1024], rax
  lea rax, [rip + vuna_static_vuna_gv_Base_x46_Data_x46_Tuple_x46_Ops_x46_firstOf_1]
  mov qword ptr [rbp-1032], rax
  mov rax, [rbp-976]
  mov qword ptr [rbp-976], 0
  mov qword ptr [rbp-1040], rax
  mov rdi, [rbp-1032]
  mov qword ptr [rbp-1032], 0
  mov rsi, rax
  mov qword ptr [rbp-1040], 0
  call vuna_Base_x46_Data_x46_List_x46_map
  mov qword ptr [rbp-1048], rax
  mov rdi, [rbp-984]
  mov qword ptr [rbp-984], 0
  mov rsi, [rbp-24]
  mov qword ptr [rbp-24], 0
  call vuna_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_encExpr
  mov qword ptr [rbp-1056], rax
  mov rdi, [rbp-1048]
  mov qword ptr [rbp-1048], 0
  mov rsi, rax
  mov qword ptr [rbp-1056], 0
  call vuna_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_encStrList
  mov qword ptr [rbp-1064], rax
  mov rdi, [rbp-1000]
  mov qword ptr [rbp-1000], 0
  mov rsi, [rbp-1008]
  mov qword ptr [rbp-1008], 0
  mov rdx, [rbp-1024]
  mov qword ptr [rbp-1024], 0
  mov rcx, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_encTagAt
  .L168:
  cmp rbx, 2
  jne .L170
  .L168x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-1072], rax
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+16]
  mov rax, [rip + rt_caf_Eq_e3b81211eb806eeb_Vunac_x36_46_x36_Frontend_x36_46_x36_Canonical_x36_46_x36_Ast_x36_46_x36_ExprTag]
  mov qword ptr [rbp-1088], rax
  mov rax, [rip + rt_caf_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_exprTags]
  mov qword ptr [rbp-1096], rax
  call rt_alloc16
  mov qword ptr [rbp-1104], rax
  mov rdx, rax
  mov qword ptr [rdx], 2
  mov rax, rdx
  mov qword ptr [rbp-1104], 0
  mov qword ptr [rbp-1112], rax
  mov rdi, [rbp-1072]
  mov qword ptr [rbp-1072], 0
  mov rsi, [rbp-24]
  mov qword ptr [rbp-24], 0
  call vuna_Vunac_x46_Base_x46_Encoding_x46_encStr
  mov qword ptr [rbp-1120], rax
  mov rdi, [rbp-1088]
  mov qword ptr [rbp-1088], 0
  mov rsi, [rbp-1096]
  mov qword ptr [rbp-1096], 0
  mov rdx, [rbp-1112]
  mov qword ptr [rbp-1112], 0
  mov rcx, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_encTagAt
  .L170:
  cmp rbx, 1
  jne .L172
  .L170x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-1128], rax
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+16]
  mov rax, [rip + rt_caf_Eq_e3b81211eb806eeb_Vunac_x36_46_x36_Frontend_x36_46_x36_Canonical_x36_46_x36_Ast_x36_46_x36_ExprTag]
  mov qword ptr [rbp-1144], rax
  mov rax, [rip + rt_caf_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_exprTags]
  mov qword ptr [rbp-1152], rax
  call rt_alloc16
  mov qword ptr [rbp-1160], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, rdx
  mov qword ptr [rbp-1160], 0
  mov qword ptr [rbp-1168], rax
  mov rdi, [rbp-1128]
  mov rsi, [rbp-24]
  mov qword ptr [rbp-24], 0
  call vuna_Vunac_x46_Base_x46_Encoding_x46_encInt
  mov qword ptr [rbp-1176], rax
  mov rdi, [rbp-1144]
  mov qword ptr [rbp-1144], 0
  mov rsi, [rbp-1152]
  mov qword ptr [rbp-1152], 0
  mov rdx, [rbp-1168]
  mov qword ptr [rbp-1168], 0
  mov rcx, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_encTagAt
  .L172:
  test rbx, rbx
  jne .L174
  .L172x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-1184], rax
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+16]
  mov rax, [rip + rt_caf_Eq_e3b81211eb806eeb_Vunac_x36_46_x36_Frontend_x36_46_x36_Canonical_x36_46_x36_Ast_x36_46_x36_ExprTag]
  mov qword ptr [rbp-1200], rax
  mov rax, [rip + rt_caf_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_exprTags]
  mov qword ptr [rbp-1208], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-1216], rax
  mov rdi, [rbp-1184]
  mov qword ptr [rbp-1184], 0
  mov rsi, [rbp-24]
  mov qword ptr [rbp-24], 0
  call vuna_Vunac_x46_Base_x46_Encoding_x46_encStr
  mov qword ptr [rbp-1224], rax
  mov rdi, [rbp-1200]
  mov qword ptr [rbp-1200], 0
  mov rsi, [rbp-1208]
  mov qword ptr [rbp-1208], 0
  mov rdx, [rbp-1216]
  mov qword ptr [rbp-1216], 0
  mov rcx, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_encTagAt
  .L174:
  call rt_trap_impossible
  .L175:
  .L173:
  .L171:
  .L169:
  .L167:
  .L165:
  .L163:
  .L161:
  .L159:
  .L157:
  .L155:
  .L153:
  .L151:
  .L149:
  .L147:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_encMaybeExpr
vuna_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_encMaybeExpr:
  push rbp
  mov rbp, rsp
  sub rsp, 96
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L176:
  mov rax, [rbp-16]
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 1
  jne .L177
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-48], rax
  lea rax, [rip + .Llit_1]
  mov qword ptr [rbp-56], rax
  mov rdi, [rbp-48]
  mov rsi, [rbp-24]
  call vuna_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_encExpr
  mov qword ptr [rbp-64], rax
  call rt_alloc32
  mov qword ptr [rbp-72], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-56]
  mov rdx, [rbp-72]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-64]
  mov rdx, [rbp-72]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  jmp .L178
  .L177:
  cmp qword ptr [rbp-40], 0
  jne .L179
  .L177x:
  lea rax, [rip + .Llit_2]
  mov qword ptr [rbp-80], rax
  mov rax, [rbp-24]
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
  mov rax, rdx
  jmp .L180
  .L179:
  call rt_trap_impossible
  .L180:
  .L178:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_encCtor
vuna_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_encCtor:
  push rbp
  mov rbp, rsp
  sub rsp, 112
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L181:
  mov rax, [rbp-16]
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-48], rax
  mov rdx, [rbp-32]
  mov rax, [rdx+16]
  mov qword ptr [rbp-56], rax
  mov rdx, [rbp-32]
  mov rax, [rdx+24]
  mov rax, 0
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-80], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-88], rax
  mov rdi, [rbp-56]
  mov rsi, [rbp-24]
  call vuna_Vunac_x46_Base_x46_Encoding_x46_encInt
  mov qword ptr [rbp-96], rax
  mov rdi, [rbp-88]
  mov rsi, rax
  call vuna_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_encExpr
  mov qword ptr [rbp-104], rax
  mov rdi, [rbp-80]
  mov rsi, rax
  call vuna_Vunac_x46_Base_x46_Encoding_x46_encStr
  mov qword ptr [rbp-112], rax
  mov rdi, [rbp-72]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vunac_x46_Base_x46_Encoding_x46_encTag
.globl vuna_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_encCtorListGo
vuna_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_encCtorListGo:
  push rbp
  mov rbp, rsp
  sub rsp, 80
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-80], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L182:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 1
  jne .L183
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
  mov rdi, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov rsi, [rbp-24]
  mov qword ptr [rbp-24], 0
  call vuna_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_encCtorListGo
  mov qword ptr [rbp-72], rax
  mov rdi, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_encCtor
  .L183:
  cmp qword ptr [rbp-40], 0
  jne .L185
  .L183x:
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  jmp .L186
  .L185:
  call rt_trap_impossible
  .L186:
  .L184:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_encCtorList
vuna_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_encCtorList:
  push rbp
  mov rbp, rsp
  sub rsp, 64
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L187:
  lea rax, [rip + .Llit_3]
  mov qword ptr [rbp-32], rax
  mov rdi, [rbp-16]
  call vuna_Vunac_x46_Base_x46_Encoding_x46_lenOf
  mov qword ptr [rbp-40], rax
  mov rdi, rax
  call rt_str_from_int
  mov rsi, rax
  mov rdi, [rbp-32]
  call rt_str_concat
  mov qword ptr [rbp-32], rax
  lea rax, [rip + .Llit_4]
  mov rsi, rax
  mov rdi, [rbp-32]
  call rt_str_concat
  mov qword ptr [rbp-32], rax
  mov qword ptr [rbp-48], rax
  mov rdi, [rbp-16]
  mov rsi, [rbp-24]
  call vuna_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_encCtorListGo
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
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_encField
vuna_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_encField:
  push rbp
  mov rbp, rsp
  sub rsp, 96
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L188:
  mov rax, [rbp-16]
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-48], rax
  mov rdx, [rbp-32]
  mov rax, [rdx+16]
  mov rax, 0
  mov qword ptr [rbp-64], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-72], rax
  mov rdi, [rbp-48]
  mov rsi, [rbp-24]
  call vuna_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_encExpr
  mov qword ptr [rbp-80], rax
  mov rdi, [rbp-72]
  mov rsi, rax
  call vuna_Vunac_x46_Base_x46_Encoding_x46_encStr
  mov qword ptr [rbp-88], rax
  mov rdi, [rbp-64]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vunac_x46_Base_x46_Encoding_x46_encTag
.globl vuna_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_encFieldListGo
vuna_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_encFieldListGo:
  push rbp
  mov rbp, rsp
  sub rsp, 80
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-80], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L189:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 1
  jne .L190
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
  mov rdi, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov rsi, [rbp-24]
  mov qword ptr [rbp-24], 0
  call vuna_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_encFieldListGo
  mov qword ptr [rbp-72], rax
  mov rdi, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_encField
  .L190:
  cmp qword ptr [rbp-40], 0
  jne .L192
  .L190x:
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  jmp .L193
  .L192:
  call rt_trap_impossible
  .L193:
  .L191:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_encFieldList
vuna_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_encFieldList:
  push rbp
  mov rbp, rsp
  sub rsp, 64
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L194:
  lea rax, [rip + .Llit_3]
  mov qword ptr [rbp-32], rax
  mov rdi, [rbp-16]
  call vuna_Vunac_x46_Base_x46_Encoding_x46_lenOf
  mov qword ptr [rbp-40], rax
  mov rdi, rax
  call rt_str_from_int
  mov rsi, rax
  mov rdi, [rbp-32]
  call rt_str_concat
  mov qword ptr [rbp-32], rax
  lea rax, [rip + .Llit_4]
  mov rsi, rax
  mov rdi, [rbp-32]
  call rt_str_concat
  mov qword ptr [rbp-32], rax
  mov qword ptr [rbp-48], rax
  mov rdi, [rbp-16]
  mov rsi, [rbp-24]
  call vuna_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_encFieldListGo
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
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_encClassParam
vuna_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_encClassParam:
  push rbp
  mov rbp, rsp
  sub rsp, 80
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L195:
  mov rax, [rbp-16]
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-48], rax
  mov rax, 0
  mov qword ptr [rbp-56], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-64], rax
  mov rdi, [rbp-48]
  mov rsi, [rbp-24]
  call vuna_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_encMaybeExpr
  mov qword ptr [rbp-72], rax
  mov rdi, [rbp-64]
  mov rsi, rax
  call vuna_Vunac_x46_Base_x46_Encoding_x46_encStr
  mov qword ptr [rbp-80], rax
  mov rdi, [rbp-56]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vunac_x46_Base_x46_Encoding_x46_encTag
.globl vuna_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_encClassParamListGo
vuna_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_encClassParamListGo:
  push rbp
  mov rbp, rsp
  sub rsp, 80
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-80], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L196:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 1
  jne .L197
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
  mov rdi, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov rsi, [rbp-24]
  mov qword ptr [rbp-24], 0
  call vuna_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_encClassParamListGo
  mov qword ptr [rbp-72], rax
  mov rdi, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_encClassParam
  .L197:
  cmp qword ptr [rbp-40], 0
  jne .L199
  .L197x:
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  jmp .L200
  .L199:
  call rt_trap_impossible
  .L200:
  .L198:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_encClassParamList
vuna_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_encClassParamList:
  push rbp
  mov rbp, rsp
  sub rsp, 64
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L201:
  lea rax, [rip + .Llit_3]
  mov qword ptr [rbp-32], rax
  mov rdi, [rbp-16]
  call vuna_Vunac_x46_Base_x46_Encoding_x46_lenOf
  mov qword ptr [rbp-40], rax
  mov rdi, rax
  call rt_str_from_int
  mov rsi, rax
  mov rdi, [rbp-32]
  call rt_str_concat
  mov qword ptr [rbp-32], rax
  lea rax, [rip + .Llit_4]
  mov rsi, rax
  mov rdi, [rbp-32]
  call rt_str_concat
  mov qword ptr [rbp-32], rax
  mov qword ptr [rbp-48], rax
  mov rdi, [rbp-16]
  mov rsi, [rbp-24]
  call vuna_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_encClassParamListGo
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
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_encClassMethod
vuna_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_encClassMethod:
  push rbp
  mov rbp, rsp
  sub rsp, 112
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L202:
  mov rax, [rbp-16]
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-48], rax
  mov rdx, [rbp-32]
  mov rax, [rdx+16]
  mov qword ptr [rbp-56], rax
  mov rdx, [rbp-32]
  mov rax, [rdx+24]
  mov rax, 0
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-80], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-88], rax
  mov rdi, [rbp-56]
  mov rsi, [rbp-24]
  call vuna_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_encExpr
  mov qword ptr [rbp-96], rax
  mov rdi, [rbp-88]
  mov rsi, rax
  call vuna_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_encExprList
  mov qword ptr [rbp-104], rax
  mov rdi, [rbp-80]
  mov rsi, rax
  call vuna_Vunac_x46_Base_x46_Encoding_x46_encStr
  mov qword ptr [rbp-112], rax
  mov rdi, [rbp-72]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vunac_x46_Base_x46_Encoding_x46_encTag
.globl vuna_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_encClassMethodListGo
vuna_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_encClassMethodListGo:
  push rbp
  mov rbp, rsp
  sub rsp, 80
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-80], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L203:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 1
  jne .L204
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
  mov rdi, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov rsi, [rbp-24]
  mov qword ptr [rbp-24], 0
  call vuna_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_encClassMethodListGo
  mov qword ptr [rbp-72], rax
  mov rdi, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_encClassMethod
  .L204:
  cmp qword ptr [rbp-40], 0
  jne .L206
  .L204x:
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  jmp .L207
  .L206:
  call rt_trap_impossible
  .L207:
  .L205:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_encClassMethodList
vuna_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_encClassMethodList:
  push rbp
  mov rbp, rsp
  sub rsp, 64
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L208:
  lea rax, [rip + .Llit_3]
  mov qword ptr [rbp-32], rax
  mov rdi, [rbp-16]
  call vuna_Vunac_x46_Base_x46_Encoding_x46_lenOf
  mov qword ptr [rbp-40], rax
  mov rdi, rax
  call rt_str_from_int
  mov rsi, rax
  mov rdi, [rbp-32]
  call rt_str_concat
  mov qword ptr [rbp-32], rax
  lea rax, [rip + .Llit_4]
  mov rsi, rax
  mov rdi, [rbp-32]
  call rt_str_concat
  mov qword ptr [rbp-32], rax
  mov qword ptr [rbp-48], rax
  mov rdi, [rbp-16]
  mov rsi, [rbp-24]
  call vuna_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_encClassMethodListGo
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
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_encDecls
vuna_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_encDecls:
  push rbp
  mov rbp, rsp
  sub rsp, 64
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L209:
  lea rax, [rip + .Llit_3]
  mov qword ptr [rbp-32], rax
  mov rdi, [rbp-16]
  call vuna_Vunac_x46_Base_x46_Encoding_x46_lenOf
  mov qword ptr [rbp-40], rax
  mov rdi, rax
  mov qword ptr [rbp-40], 0
  call rt_str_from_int
  mov rsi, rax
  mov rdi, [rbp-32]
  mov qword ptr [rbp-32], 0
  call rt_str_concat
  mov qword ptr [rbp-32], rax
  lea rax, [rip + .Llit_4]
  mov rsi, rax
  mov rdi, [rbp-32]
  mov qword ptr [rbp-32], 0
  call rt_str_concat
  mov qword ptr [rbp-32], rax
  mov qword ptr [rbp-48], rax
  mov rdi, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov rsi, [rbp-24]
  mov qword ptr [rbp-24], 0
  call vuna_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_encDeclsGo
  mov qword ptr [rbp-56], rax
  call rt_alloc32
  mov qword ptr [rbp-64], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rdx, [rbp-64]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov rdx, [rbp-64]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_encDeclsGo
vuna_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_encDeclsGo:
  push rbp
  mov rbp, rsp
  sub rsp, 80
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-80], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L210:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 1
  jne .L211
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
  mov rdi, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov rsi, [rbp-24]
  mov qword ptr [rbp-24], 0
  call vuna_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_encDeclsGo
  mov qword ptr [rbp-72], rax
  mov rdi, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_encDecl
  .L211:
  cmp qword ptr [rbp-40], 0
  jne .L213
  .L211x:
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  jmp .L214
  .L213:
  call rt_trap_impossible
  .L214:
  .L212:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_encDecl
vuna_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_encDecl:
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 976
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-816], 0
  mov qword ptr [rbp-680], 0
  mov qword ptr [rbp-584], 0
  mov qword ptr [rbp-480], 0
  mov qword ptr [rbp-328], 0
  mov qword ptr [rbp-184], 0
  mov qword ptr [rbp-72], 0
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L215:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov rbx, rax
  cmp rbx, 6
  jne .L216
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
  mov rax, [rip + rt_caf_Eq_e3b81211eb806eeb_Vunac_x36_46_x36_Frontend_x36_46_x36_Canonical_x36_46_x36_Ast_x36_46_x36_DeclTag]
  mov qword ptr [rbp-80], rax
  mov rax, [rip + rt_caf_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_declTags]
  mov qword ptr [rbp-88], rax
  call rt_alloc16
  mov qword ptr [rbp-96], rax
  mov rdx, rax
  mov qword ptr [rdx], 7
  mov rax, rdx
  mov qword ptr [rbp-96], 0
  mov qword ptr [rbp-104], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-112], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-120], rax
  mov rdi, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov rsi, [rbp-24]
  mov qword ptr [rbp-24], 0
  call vuna_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_encDecls
  mov qword ptr [rbp-128], rax
  mov rdi, [rbp-120]
  mov qword ptr [rbp-120], 0
  mov rsi, rax
  mov qword ptr [rbp-128], 0
  call vuna_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_encExpr
  mov qword ptr [rbp-136], rax
  mov rdi, [rbp-112]
  mov qword ptr [rbp-112], 0
  mov rsi, rax
  mov qword ptr [rbp-136], 0
  call vuna_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_encExprList
  mov qword ptr [rbp-144], rax
  mov rdi, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov rsi, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov rdx, [rbp-104]
  mov qword ptr [rbp-104], 0
  mov rcx, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_encTagAt
  .L216:
  cmp rbx, 5
  jne .L218
  .L216x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-152], rax
  mov rdx, [rbp-32]
  mov rax, [rdx+16]
  mov qword ptr [rbp-160], rax
  mov rdx, [rbp-32]
  mov rax, [rdx+24]
  mov qword ptr [rbp-168], rax
  mov rdx, [rbp-32]
  mov rax, [rdx+32]
  mov qword ptr [rbp-176], rax
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+40]
  mov rax, [rip + rt_caf_Eq_e3b81211eb806eeb_Vunac_x36_46_x36_Frontend_x36_46_x36_Canonical_x36_46_x36_Ast_x36_46_x36_DeclTag]
  mov qword ptr [rbp-192], rax
  mov rax, [rip + rt_caf_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_declTags]
  mov qword ptr [rbp-200], rax
  call rt_alloc16
  mov qword ptr [rbp-208], rax
  mov rdx, rax
  mov qword ptr [rdx], 6
  mov rax, rdx
  mov qword ptr [rbp-208], 0
  mov qword ptr [rbp-216], rax
  mov rax, [rbp-152]
  mov qword ptr [rbp-152], 0
  mov qword ptr [rbp-224], rax
  mov rax, [rbp-160]
  mov qword ptr [rbp-160], 0
  mov qword ptr [rbp-232], rax
  mov rax, [rbp-168]
  mov qword ptr [rbp-168], 0
  mov qword ptr [rbp-240], rax
  mov rdi, [rbp-176]
  mov qword ptr [rbp-176], 0
  mov rsi, [rbp-24]
  mov qword ptr [rbp-24], 0
  call vuna_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_encClassMethodList
  mov qword ptr [rbp-248], rax
  mov rdi, [rbp-240]
  mov qword ptr [rbp-240], 0
  mov rsi, rax
  mov qword ptr [rbp-248], 0
  call vuna_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_encExprList
  mov qword ptr [rbp-256], rax
  mov rdi, [rbp-232]
  mov qword ptr [rbp-232], 0
  mov rsi, rax
  mov qword ptr [rbp-256], 0
  call vuna_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_encClassParamList
  mov qword ptr [rbp-264], rax
  mov rdi, [rbp-224]
  mov qword ptr [rbp-224], 0
  mov rsi, rax
  mov qword ptr [rbp-264], 0
  call vuna_Vunac_x46_Base_x46_Encoding_x46_encStr
  mov qword ptr [rbp-272], rax
  mov rdi, [rbp-192]
  mov qword ptr [rbp-192], 0
  mov rsi, [rbp-200]
  mov qword ptr [rbp-200], 0
  mov rdx, [rbp-216]
  mov qword ptr [rbp-216], 0
  mov rcx, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_encTagAt
  .L218:
  cmp rbx, 4
  jne .L220
  .L218x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-280], rax
  mov rdx, [rbp-32]
  mov rax, [rdx+16]
  mov qword ptr [rbp-288], rax
  mov rdx, [rbp-32]
  mov rax, [rdx+24]
  mov qword ptr [rbp-296], rax
  mov rdx, [rbp-32]
  mov rax, [rdx+32]
  mov qword ptr [rbp-304], rax
  mov rdx, [rbp-32]
  mov rax, [rdx+40]
  mov qword ptr [rbp-312], rax
  mov rdx, [rbp-32]
  mov rax, [rdx+48]
  mov qword ptr [rbp-320], rax
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+56]
  mov rax, [rip + rt_caf_Eq_e3b81211eb806eeb_Vunac_x36_46_x36_Frontend_x36_46_x36_Canonical_x36_46_x36_Ast_x36_46_x36_DeclTag]
  mov qword ptr [rbp-336], rax
  mov rax, [rip + rt_caf_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_declTags]
  mov qword ptr [rbp-344], rax
  call rt_alloc16
  mov qword ptr [rbp-352], rax
  mov rdx, rax
  mov qword ptr [rdx], 5
  mov rax, rdx
  mov qword ptr [rbp-352], 0
  mov qword ptr [rbp-360], rax
  mov rax, [rbp-280]
  mov qword ptr [rbp-280], 0
  mov qword ptr [rbp-368], rax
  mov rax, [rbp-288]
  mov qword ptr [rbp-288], 0
  mov qword ptr [rbp-376], rax
  mov rax, [rbp-296]
  mov qword ptr [rbp-296], 0
  mov qword ptr [rbp-384], rax
  mov rax, [rbp-304]
  mov qword ptr [rbp-304], 0
  mov qword ptr [rbp-392], rax
  mov rax, [rbp-312]
  mov qword ptr [rbp-400], rax
  mov rdi, [rbp-320]
  mov rsi, [rbp-24]
  mov qword ptr [rbp-24], 0
  call vuna_Vunac_x46_Base_x46_Encoding_x46_encBool
  mov qword ptr [rbp-408], rax
  mov rdi, [rbp-400]
  mov rsi, rax
  mov qword ptr [rbp-408], 0
  call vuna_Vunac_x46_Base_x46_Encoding_x46_encBool
  mov qword ptr [rbp-416], rax
  mov rdi, [rbp-392]
  mov qword ptr [rbp-392], 0
  mov rsi, rax
  mov qword ptr [rbp-416], 0
  call vuna_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_encStrList
  mov qword ptr [rbp-424], rax
  mov rdi, [rbp-384]
  mov qword ptr [rbp-384], 0
  mov rsi, rax
  mov qword ptr [rbp-424], 0
  call vuna_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_encFieldList
  mov qword ptr [rbp-432], rax
  mov rdi, [rbp-376]
  mov qword ptr [rbp-376], 0
  mov rsi, rax
  mov qword ptr [rbp-432], 0
  call vuna_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_encStrList
  mov qword ptr [rbp-440], rax
  mov rdi, [rbp-368]
  mov qword ptr [rbp-368], 0
  mov rsi, rax
  mov qword ptr [rbp-440], 0
  call vuna_Vunac_x46_Base_x46_Encoding_x46_encStr
  mov qword ptr [rbp-448], rax
  mov rdi, [rbp-336]
  mov qword ptr [rbp-336], 0
  mov rsi, [rbp-344]
  mov qword ptr [rbp-344], 0
  mov rdx, [rbp-360]
  mov qword ptr [rbp-360], 0
  mov rcx, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_encTagAt
  .L220:
  cmp rbx, 3
  jne .L222
  .L220x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-456], rax
  mov rdx, [rbp-32]
  mov rax, [rdx+16]
  mov qword ptr [rbp-464], rax
  mov rdx, [rbp-32]
  mov rax, [rdx+24]
  mov qword ptr [rbp-472], rax
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+32]
  mov rax, [rip + rt_caf_Eq_e3b81211eb806eeb_Vunac_x36_46_x36_Frontend_x36_46_x36_Canonical_x36_46_x36_Ast_x36_46_x36_DeclTag]
  mov qword ptr [rbp-488], rax
  mov rax, [rip + rt_caf_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_declTags]
  mov qword ptr [rbp-496], rax
  call rt_alloc16
  mov qword ptr [rbp-504], rax
  mov rdx, rax
  mov qword ptr [rdx], 4
  mov rax, rdx
  mov qword ptr [rbp-504], 0
  mov qword ptr [rbp-512], rax
  mov rax, [rbp-456]
  mov qword ptr [rbp-456], 0
  mov qword ptr [rbp-520], rax
  mov rax, [rbp-464]
  mov qword ptr [rbp-464], 0
  mov qword ptr [rbp-528], rax
  mov rdi, [rbp-472]
  mov qword ptr [rbp-472], 0
  mov rsi, [rbp-24]
  mov qword ptr [rbp-24], 0
  call vuna_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_encExpr
  mov qword ptr [rbp-536], rax
  mov rdi, [rbp-528]
  mov qword ptr [rbp-528], 0
  mov rsi, rax
  mov qword ptr [rbp-536], 0
  call vuna_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_encPatList
  mov qword ptr [rbp-544], rax
  mov rdi, [rbp-520]
  mov qword ptr [rbp-520], 0
  mov rsi, rax
  mov qword ptr [rbp-544], 0
  call vuna_Vunac_x46_Base_x46_Encoding_x46_encStr
  mov qword ptr [rbp-552], rax
  mov rdi, [rbp-488]
  mov qword ptr [rbp-488], 0
  mov rsi, [rbp-496]
  mov qword ptr [rbp-496], 0
  mov rdx, [rbp-512]
  mov qword ptr [rbp-512], 0
  mov rcx, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_encTagAt
  .L222:
  cmp rbx, 2
  jne .L224
  .L222x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-560], rax
  mov rdx, [rbp-32]
  mov rax, [rdx+16]
  mov qword ptr [rbp-568], rax
  mov rdx, [rbp-32]
  mov rax, [rdx+24]
  mov qword ptr [rbp-576], rax
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+32]
  mov rax, [rip + rt_caf_Eq_e3b81211eb806eeb_Vunac_x36_46_x36_Frontend_x36_46_x36_Canonical_x36_46_x36_Ast_x36_46_x36_DeclTag]
  mov qword ptr [rbp-592], rax
  mov rax, [rip + rt_caf_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_declTags]
  mov qword ptr [rbp-600], rax
  call rt_alloc16
  mov qword ptr [rbp-608], rax
  mov rdx, rax
  mov qword ptr [rdx], 3
  mov rax, rdx
  mov qword ptr [rbp-608], 0
  mov qword ptr [rbp-616], rax
  mov rax, [rbp-560]
  mov qword ptr [rbp-560], 0
  mov qword ptr [rbp-624], rax
  mov rax, [rbp-568]
  mov qword ptr [rbp-568], 0
  mov qword ptr [rbp-632], rax
  mov rdi, [rbp-576]
  mov qword ptr [rbp-576], 0
  mov rsi, [rbp-24]
  mov qword ptr [rbp-24], 0
  call vuna_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_encExpr
  mov qword ptr [rbp-640], rax
  mov rdi, [rbp-632]
  mov qword ptr [rbp-632], 0
  mov rsi, rax
  mov qword ptr [rbp-640], 0
  call vuna_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_encExprList
  mov qword ptr [rbp-648], rax
  mov rdi, [rbp-624]
  mov qword ptr [rbp-624], 0
  mov rsi, rax
  mov qword ptr [rbp-648], 0
  call vuna_Vunac_x46_Base_x46_Encoding_x46_encStr
  mov qword ptr [rbp-656], rax
  mov rdi, [rbp-592]
  mov qword ptr [rbp-592], 0
  mov rsi, [rbp-600]
  mov qword ptr [rbp-600], 0
  mov rdx, [rbp-616]
  mov qword ptr [rbp-616], 0
  mov rcx, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_encTagAt
  .L224:
  cmp rbx, 1
  jne .L226
  .L224x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-664], rax
  mov rdx, [rbp-32]
  mov rax, [rdx+16]
  mov qword ptr [rbp-672], rax
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+24]
  mov rax, [rip + rt_caf_Eq_e3b81211eb806eeb_Vunac_x36_46_x36_Frontend_x36_46_x36_Canonical_x36_46_x36_Ast_x36_46_x36_DeclTag]
  mov qword ptr [rbp-688], rax
  mov rax, [rip + rt_caf_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_declTags]
  mov qword ptr [rbp-696], rax
  call rt_alloc16
  mov qword ptr [rbp-704], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, rdx
  mov qword ptr [rbp-704], 0
  mov qword ptr [rbp-712], rax
  mov rax, [rbp-664]
  mov qword ptr [rbp-664], 0
  mov qword ptr [rbp-720], rax
  mov rdi, [rbp-672]
  mov qword ptr [rbp-672], 0
  mov rsi, [rbp-24]
  mov qword ptr [rbp-24], 0
  call vuna_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_encExpr
  mov qword ptr [rbp-728], rax
  mov rdi, [rbp-720]
  mov qword ptr [rbp-720], 0
  mov rsi, rax
  mov qword ptr [rbp-728], 0
  call vuna_Vunac_x46_Base_x46_Encoding_x46_encStr
  mov qword ptr [rbp-736], rax
  mov rdi, [rbp-688]
  mov qword ptr [rbp-688], 0
  mov rsi, [rbp-696]
  mov qword ptr [rbp-696], 0
  mov rdx, [rbp-712]
  mov qword ptr [rbp-712], 0
  mov rcx, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_encTagAt
  .L226:
  test rbx, rbx
  jne .L228
  .L226x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-744], rax
  mov rdx, [rbp-32]
  mov rax, [rdx+16]
  mov qword ptr [rbp-752], rax
  mov rdx, [rbp-32]
  mov rax, [rdx+24]
  mov qword ptr [rbp-760], rax
  mov rdx, [rbp-32]
  mov rax, [rdx+32]
  mov qword ptr [rbp-768], rax
  mov rdx, [rbp-32]
  mov rax, [rdx+40]
  mov qword ptr [rbp-776], rax
  mov rdx, [rbp-32]
  mov rax, [rdx+48]
  mov qword ptr [rbp-784], rax
  mov rdx, [rbp-32]
  mov rax, [rdx+56]
  mov qword ptr [rbp-792], rax
  mov rdx, [rbp-32]
  mov rax, [rdx+64]
  mov qword ptr [rbp-800], rax
  mov rdx, [rbp-32]
  mov rax, [rdx+72]
  mov qword ptr [rbp-808], rax
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+80]
  mov rax, [rip + rt_caf_Eq_e3b81211eb806eeb_Vunac_x36_46_x36_Frontend_x36_46_x36_Canonical_x36_46_x36_Ast_x36_46_x36_DeclTag]
  mov qword ptr [rbp-824], rax
  mov rax, [rip + rt_caf_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_declTags]
  mov qword ptr [rbp-832], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-840], rax
  mov rax, [rbp-744]
  mov qword ptr [rbp-744], 0
  mov qword ptr [rbp-848], rax
  mov rax, [rbp-752]
  mov qword ptr [rbp-752], 0
  mov qword ptr [rbp-856], rax
  mov rax, [rbp-760]
  mov qword ptr [rbp-760], 0
  mov qword ptr [rbp-864], rax
  mov rax, [rbp-768]
  mov qword ptr [rbp-768], 0
  mov qword ptr [rbp-872], rax
  mov rax, [rbp-776]
  mov qword ptr [rbp-776], 0
  mov qword ptr [rbp-880], rax
  mov rax, [rbp-784]
  mov qword ptr [rbp-888], rax
  mov rax, [rbp-792]
  mov qword ptr [rbp-792], 0
  mov qword ptr [rbp-896], rax
  mov rax, [rbp-800]
  mov qword ptr [rbp-800], 0
  mov qword ptr [rbp-904], rax
  mov rdi, [rbp-808]
  mov rsi, [rbp-24]
  mov qword ptr [rbp-24], 0
  call vuna_Vunac_x46_Base_x46_Encoding_x46_encBool
  mov qword ptr [rbp-912], rax
  mov rdi, [rbp-904]
  mov qword ptr [rbp-904], 0
  mov rsi, rax
  mov qword ptr [rbp-912], 0
  call vuna_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_encDataStyle
  mov qword ptr [rbp-920], rax
  mov rdi, [rbp-896]
  mov qword ptr [rbp-896], 0
  mov rsi, rax
  mov qword ptr [rbp-920], 0
  call vuna_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_encDataKind
  mov qword ptr [rbp-928], rax
  mov rdi, [rbp-888]
  mov rsi, rax
  mov qword ptr [rbp-928], 0
  call vuna_Vunac_x46_Base_x46_Encoding_x46_encBool
  mov qword ptr [rbp-936], rax
  mov rdi, [rbp-880]
  mov qword ptr [rbp-880], 0
  mov rsi, rax
  mov qword ptr [rbp-936], 0
  call vuna_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_encStrList
  mov qword ptr [rbp-944], rax
  mov rdi, [rbp-872]
  mov qword ptr [rbp-872], 0
  mov rsi, rax
  mov qword ptr [rbp-944], 0
  call vuna_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_encCtorList
  mov qword ptr [rbp-952], rax
  mov rdi, [rbp-864]
  mov qword ptr [rbp-864], 0
  mov rsi, rax
  mov qword ptr [rbp-952], 0
  call vuna_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_encExpr
  mov qword ptr [rbp-960], rax
  mov rdi, [rbp-856]
  mov qword ptr [rbp-856], 0
  mov rsi, rax
  mov qword ptr [rbp-960], 0
  call vuna_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_encStrList
  mov qword ptr [rbp-968], rax
  mov rdi, [rbp-848]
  mov qword ptr [rbp-848], 0
  mov rsi, rax
  mov qword ptr [rbp-968], 0
  call vuna_Vunac_x46_Base_x46_Encoding_x46_encStr
  mov qword ptr [rbp-976], rax
  mov rdi, [rbp-824]
  mov qword ptr [rbp-824], 0
  mov rsi, [rbp-832]
  mov qword ptr [rbp-832], 0
  mov rdx, [rbp-840]
  mov qword ptr [rbp-840], 0
  mov rcx, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_encTagAt
  .L228:
  call rt_trap_impossible
  .L229:
  .L227:
  .L225:
  .L223:
  .L221:
  .L219:
  .L217:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_decQty_lam233
vuna_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_decQty_lam233:
  push rbp
  mov rbp, rsp
  sub rsp, 160
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-16], rsi
  mov qword ptr [rbp-24], rdx
  mov rdi, [rip + rt_caf_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_qtyTags]
  mov rsi, [rbp-16]
  call vuna_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_tagOfIndex
  mov qword ptr [rbp-40], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-48], rax
  cmp qword ptr [rbp-48], 1
  jne .L234
  mov rdx, [rbp-40]
  mov rdx, [rdx+8]
  mov rax, [rdx]
  mov qword ptr [rbp-72], rax
  cmp qword ptr [rbp-72], 1
  jne .L236
  call rt_alloc16
  mov qword ptr [rbp-80], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, rdx
  mov qword ptr [rbp-88], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-96], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-104], rax
  mov rax, [rbp-88]
  mov rdx, [rbp-104]
  mov qword ptr [rdx], rax
  mov rax, [rbp-96]
  mov rdx, [rbp-104]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-112], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-120], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-112]
  mov rdx, [rbp-120]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L237
  .L236:
  cmp qword ptr [rbp-72], 0
  jne .L238
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-128], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-136], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-144], rax
  mov rax, [rbp-128]
  mov rdx, [rbp-144]
  mov qword ptr [rdx], rax
  mov rax, [rbp-136]
  mov rdx, [rbp-144]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-152], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-160], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-152]
  mov rdx, [rbp-160]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L239
  .L238:
  call rt_trap_impossible
  .L239:
  .L237:
  jmp .L235
  .L234:
  cmp qword ptr [rbp-48], 0
  jne .L240
  lea rax, [rip + rt_zero_ctor]
  jmp .L241
  .L240:
  call rt_trap_impossible
  .L241:
  .L235:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_decQty
vuna_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_decQty:
  push rbp
  mov rbp, rsp
  sub rsp, 48
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L230:
  mov rax, [rbp-16]
  test rax, rax
  jg .L231
  lea rax, [rip + rt_zero_ctor]
  jmp .L232
  .L231:
  mov rdi, [rbp-16]
  mov rsi, [rbp-24]
  call vuna_Vunac_x46_Base_x46_Encoding_x46_decTag
  mov qword ptr [rbp-32], rax
  lea rax, [rip + vuna_static_vuna_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_decQty_lam233_2]
  mov qword ptr [rbp-40], rax
  mov rdi, [rbp-32]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vunac_x46_Base_x46_Encoding_x46_thenPair
  .L232:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_decDataKind_lam245
vuna_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_decDataKind_lam245:
  push rbp
  mov rbp, rsp
  sub rsp, 160
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-16], rsi
  mov qword ptr [rbp-24], rdx
  mov rdi, [rip + rt_caf_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_dataKindTags]
  mov rsi, [rbp-16]
  call vuna_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_tagOfIndex
  mov qword ptr [rbp-40], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-48], rax
  cmp qword ptr [rbp-48], 1
  jne .L246
  mov rdx, [rbp-40]
  mov rdx, [rdx+8]
  mov rax, [rdx]
  mov qword ptr [rbp-72], rax
  cmp qword ptr [rbp-72], 1
  jne .L248
  call rt_alloc16
  mov qword ptr [rbp-80], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, rdx
  mov qword ptr [rbp-88], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-96], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-104], rax
  mov rax, [rbp-88]
  mov rdx, [rbp-104]
  mov qword ptr [rdx], rax
  mov rax, [rbp-96]
  mov rdx, [rbp-104]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-112], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-120], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-112]
  mov rdx, [rbp-120]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L249
  .L248:
  cmp qword ptr [rbp-72], 0
  jne .L250
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-128], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-136], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-144], rax
  mov rax, [rbp-128]
  mov rdx, [rbp-144]
  mov qword ptr [rdx], rax
  mov rax, [rbp-136]
  mov rdx, [rbp-144]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-152], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-160], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-152]
  mov rdx, [rbp-160]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L251
  .L250:
  call rt_trap_impossible
  .L251:
  .L249:
  jmp .L247
  .L246:
  cmp qword ptr [rbp-48], 0
  jne .L252
  lea rax, [rip + rt_zero_ctor]
  jmp .L253
  .L252:
  call rt_trap_impossible
  .L253:
  .L247:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_decDataKind
vuna_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_decDataKind:
  push rbp
  mov rbp, rsp
  sub rsp, 48
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L242:
  mov rax, [rbp-16]
  test rax, rax
  jg .L243
  lea rax, [rip + rt_zero_ctor]
  jmp .L244
  .L243:
  mov rdi, [rbp-16]
  mov rsi, [rbp-24]
  call vuna_Vunac_x46_Base_x46_Encoding_x46_decTag
  mov qword ptr [rbp-32], rax
  lea rax, [rip + vuna_static_vuna_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_decDataKind_lam245_2]
  mov qword ptr [rbp-40], rax
  mov rdi, [rbp-32]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vunac_x46_Base_x46_Encoding_x46_thenPair
  .L244:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_decDataStyle_lam257
vuna_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_decDataStyle_lam257:
  push rbp
  mov rbp, rsp
  sub rsp, 160
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-16], rsi
  mov qword ptr [rbp-24], rdx
  mov rdi, [rip + rt_caf_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_dataStyleTags]
  mov rsi, [rbp-16]
  call vuna_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_tagOfIndex
  mov qword ptr [rbp-40], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-48], rax
  cmp qword ptr [rbp-48], 1
  jne .L258
  mov rdx, [rbp-40]
  mov rdx, [rdx+8]
  mov rax, [rdx]
  mov qword ptr [rbp-72], rax
  cmp qword ptr [rbp-72], 1
  jne .L260
  call rt_alloc16
  mov qword ptr [rbp-80], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, rdx
  mov qword ptr [rbp-88], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-96], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-104], rax
  mov rax, [rbp-88]
  mov rdx, [rbp-104]
  mov qword ptr [rdx], rax
  mov rax, [rbp-96]
  mov rdx, [rbp-104]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-112], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-120], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-112]
  mov rdx, [rbp-120]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L261
  .L260:
  cmp qword ptr [rbp-72], 0
  jne .L262
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-128], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-136], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-144], rax
  mov rax, [rbp-128]
  mov rdx, [rbp-144]
  mov qword ptr [rdx], rax
  mov rax, [rbp-136]
  mov rdx, [rbp-144]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-152], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-160], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-152]
  mov rdx, [rbp-160]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L263
  .L262:
  call rt_trap_impossible
  .L263:
  .L261:
  jmp .L259
  .L258:
  cmp qword ptr [rbp-48], 0
  jne .L264
  lea rax, [rip + rt_zero_ctor]
  jmp .L265
  .L264:
  call rt_trap_impossible
  .L265:
  .L259:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_decDataStyle
vuna_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_decDataStyle:
  push rbp
  mov rbp, rsp
  sub rsp, 48
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L254:
  mov rax, [rbp-16]
  test rax, rax
  jg .L255
  lea rax, [rip + rt_zero_ctor]
  jmp .L256
  .L255:
  mov rdi, [rbp-16]
  mov rsi, [rbp-24]
  call vuna_Vunac_x46_Base_x46_Encoding_x46_decTag
  mov qword ptr [rbp-32], rax
  lea rax, [rip + vuna_static_vuna_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_decDataStyle_lam257_2]
  mov qword ptr [rbp-40], rax
  mov rdi, [rbp-32]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vunac_x46_Base_x46_Encoding_x46_thenPair
  .L256:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_decListDigitsGo
vuna_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_decListDigitsGo:
  push rbx
  push r12
  push r13
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 128
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-16], 0
  mov r13, rdi
  mov r12, rsi
  mov qword ptr [rbp-32], rdx
  mov rbx, rcx
  .L266:
  test r13, r13
  jg .L267
  .L266x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L268
  .L267:
  mov r11, rbx
  mov rax, [rbp-32]
  mov rax, [rax]
  mov qword ptr [rbp-56], rax
  mov rdi, r11
  mov rsi, rax
  call rt_ge_int
  test rax, rax
  je .L269
  lea rax, [rip + rt_zero_ctor]
  jmp .L270
  .L269:
  mov rax, [rbp-32]
  mov r11, rbx
  mov r10, [rax]
  test r11, r11
  jl .L271
  cmp r11, r10
  jge .L271
  movzx rax, byte ptr [rax+r11+8]
  jmp .L272
  .L271:
  mov rax, -1
  .L272:
  mov qword ptr [rbp-64], rax
  cmp rax, 58
  jne .L273
  mov rax, r12
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-80], rax
  mov rax, rbx
  add rax, 1
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-88], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-96], rax
  mov rax, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov rdx, [rbp-96]
  mov qword ptr [rdx], rax
  mov rax, [rbp-88]
  mov rdx, [rbp-96]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-96], 0
  mov qword ptr [rbp-104], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-112], rax
  mov rax, [rbp-72]
  mov rdx, [rbp-112]
  mov qword ptr [rdx], rax
  mov rax, [rbp-104]
  mov qword ptr [rbp-104], 0
  mov rdx, [rbp-112]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-112], 0
  mov qword ptr [rbp-120], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-128], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-120]
  mov qword ptr [rbp-120], 0
  mov rdx, [rbp-128]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-128], 0
  jmp .L274
  .L273:
  mov rax, [rbp-64]
  cmp rax, 48
  jl .L275
  xor rax, rax
  mov r11, [rbp-64]
  cmp r11, 57
  setle al
  jmp .L276
  .L275:
  mov rax, 0
  .L276:
  test rax, rax
  je .L277
  .L276x:
  sub r13, 1
  mov rax, r12
  imul rax, 10
  mov r11, [rbp-64]
  mov qword ptr [rbp-64], 0
  sub r11, 48
  add rax, r11
  mov r12, rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], rax
  add rbx, 1
  shl rbx, 1
  sar rbx, 1
  jmp .L266
  .L277:
  lea rax, [rip + rt_zero_ctor]
  .L278:
  .L274:
  .L270:
  .L268:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop r13
  pop r12
  pop rbx
  ret
.globl vuna_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_decListDigits
vuna_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_decListDigits:
  push rbp
  mov rbp, rsp
  sub rsp, 80
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  .L279:
  mov rax, [rbp-16]
  test rax, rax
  jg .L280
  lea rax, [rip + rt_zero_ctor]
  jmp .L281
  .L280:
  mov rax, [rbp-16]
  mov qword ptr [rbp-40], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-48], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-56], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-64], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-72], rax
  mov rdx, rax
  mov rax, [rdx+8]
  mov qword ptr [rbp-80], rax
  mov rdi, [rbp-40]
  mov rsi, [rbp-48]
  mov rdx, [rbp-64]
  mov rcx, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_decListDigitsGo
  .L281:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_decListHead
vuna_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_decListHead:
  push rbp
  mov rbp, rsp
  sub rsp, 64
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L282:
  mov rax, [rbp-16]
  test rax, rax
  jg .L283
  lea rax, [rip + rt_zero_ctor]
  jmp .L284
  .L283:
  mov rdi, [rbp-24]
  call vuna_Vunac_x46_Base_x46_Encoding_x46_curChar
  mov qword ptr [rbp-32], rax
  mov rax, 91
  mov qword ptr [rbp-40], rax
  mov rdi, [rbp-32]
  mov rsi, rax
  call rt_eq_int
  test rax, rax
  je .L285
  mov rax, [rbp-16]
  sub rax, 1
  mov qword ptr [rbp-48], rax
  mov rax, 0
  mov qword ptr [rbp-56], rax
  mov rdi, [rbp-24]
  call vuna_Vunac_x46_Base_x46_Encoding_x46_curSkip
  mov qword ptr [rbp-64], rax
  mov rdi, [rbp-48]
  mov rsi, [rbp-56]
  mov rdx, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_decListDigits
  .L285:
  lea rax, [rip + rt_zero_ctor]
  .L286:
  .L284:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_gv_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_decStrPat
vuna_gv_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_decStrPat:
  mov rdi, rsi
  mov rsi, rdx
  jmp vuna_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_decStrPat
.globl vuna_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_decPat_lam296
vuna_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_decPat_lam296:
  push rbp
  mov rbp, rsp
  sub rsp, 112
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-112], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-40], rax
  mov rax, rsi
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-48], rax
  mov rdi, [rip + rt_caf_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_noSpan]
  call vuna_Vunac_x46_Frontend_x46_Ast_x46_detachedNodeRef
  mov qword ptr [rbp-56], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-64], rax
  mov rdx, rax
  mov qword ptr [rdx], 6
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rdx, [rbp-64]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rdx, [rbp-64]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov rdx, [rbp-64]
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-80], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-88], rax
  mov rax, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov rdx, [rbp-88]
  mov qword ptr [rdx], rax
  mov rax, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov rdx, [rbp-88]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-88], 0
  mov qword ptr [rbp-96], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-104], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-96]
  mov qword ptr [rbp-96], 0
  mov rdx, [rbp-104]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_decPat_lam295
vuna_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_decPat_lam295:
  push rbp
  mov rbp, rsp
  sub rsp, 80
  mov qword ptr [rbp-8], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  lea rax, [rip + vuna_static_vuna_gv_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_decStrPat_2]
  mov qword ptr [rbp-40], rax
  mov rax, [rbp-16]
  sub rax, 1
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-48], rax
  mov rax, rdx
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-56], rax
  mov rdi, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rsi, [rbp-48]
  mov rdx, rax
  mov qword ptr [rbp-56], 0
  call vuna_Vunac_x46_Base_x46_Encoding_x46_decList
  mov qword ptr [rbp-64], rax
  call rt_alloc32
  mov qword ptr [rbp-72], rax
  lea rax, [rip + vuna_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_decPat_lam296]
  mov rdx, [rbp-72]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-72]
  mov qword ptr [rdx+8], 2
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rdx, [rbp-72]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-72], 0
  mov qword ptr [rbp-80], rax
  mov rdi, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov rsi, rax
  mov qword ptr [rbp-80], 0
  call vuna_Vunac_x46_Base_x46_Encoding_x46_thenPair
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_decPat_lam299
vuna_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_decPat_lam299:
  push rbp
  mov rbp, rsp
  sub rsp, 96
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-96], 0
  mov qword ptr [rbp-16], rsi
  mov qword ptr [rbp-24], rdx
  mov rax, rsi
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-32], rax
  mov rdi, [rip + rt_caf_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_noSpan]
  call vuna_Vunac_x46_Frontend_x46_Ast_x46_detachedNodeRef
  mov qword ptr [rbp-40], rax
  call rt_alloc32
  mov qword ptr [rbp-48], rax
  mov rdx, rax
  mov qword ptr [rdx], 5
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rdx, [rbp-48]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rdx, [rbp-48]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-56], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-64], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov rdx, [rbp-72]
  mov qword ptr [rdx], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov rdx, [rbp-72]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-72], 0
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
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_decPat_lam302
vuna_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_decPat_lam302:
  push rbp
  mov rbp, rsp
  sub rsp, 96
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-96], 0
  mov qword ptr [rbp-16], rsi
  mov qword ptr [rbp-24], rdx
  mov rax, rsi
  mov qword ptr [rbp-32], rax
  mov rdi, [rip + rt_caf_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_noSpan]
  call vuna_Vunac_x46_Frontend_x46_Ast_x46_detachedNodeRef
  mov qword ptr [rbp-40], rax
  call rt_alloc32
  mov qword ptr [rbp-48], rax
  mov rdx, rax
  mov qword ptr [rdx], 4
  mov rax, [rbp-32]
  mov rdx, [rbp-48]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rdx, [rbp-48]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-56], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-64], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov rdx, [rbp-72]
  mov qword ptr [rdx], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov rdx, [rbp-72]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-72], 0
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
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_decPat_lam306
vuna_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_decPat_lam306:
  push rbp
  mov rbp, rsp
  sub rsp, 112
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-112], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-40], rax
  mov rax, rsi
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-48], rax
  mov rdi, [rip + rt_caf_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_noSpan]
  call vuna_Vunac_x46_Frontend_x46_Ast_x46_detachedNodeRef
  mov qword ptr [rbp-56], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-64], rax
  mov rdx, rax
  mov qword ptr [rdx], 3
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rdx, [rbp-64]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rdx, [rbp-64]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov rdx, [rbp-64]
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-80], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-88], rax
  mov rax, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov rdx, [rbp-88]
  mov qword ptr [rdx], rax
  mov rax, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov rdx, [rbp-88]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-88], 0
  mov qword ptr [rbp-96], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-104], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-96]
  mov qword ptr [rbp-96], 0
  mov rdx, [rbp-104]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_decPat_lam305
vuna_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_decPat_lam305:
  push rbp
  mov rbp, rsp
  sub rsp, 80
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-80], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  mov rax, [rbp-16]
  sub rax, 1
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-40], rax
  mov rax, rdx
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-48], rax
  mov rdi, [rbp-40]
  mov rsi, rax
  mov qword ptr [rbp-48], 0
  call vuna_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_decPatList
  mov qword ptr [rbp-56], rax
  call rt_alloc32
  mov qword ptr [rbp-64], rax
  lea rax, [rip + vuna_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_decPat_lam306]
  mov rdx, [rbp-64]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-64]
  mov qword ptr [rdx+8], 2
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rdx, [rbp-64]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-72], rax
  mov rdi, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov rsi, rax
  mov qword ptr [rbp-72], 0
  call vuna_Vunac_x46_Base_x46_Encoding_x46_thenPair
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_decPat_lam312
vuna_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_decPat_lam312:
  push rbp
  mov rbp, rsp
  sub rsp, 112
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-112], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-40], rax
  mov rax, rsi
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-48], rax
  mov rdi, [rip + rt_caf_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_noSpan]
  call vuna_Vunac_x46_Frontend_x46_Ast_x46_detachedNodeRef
  mov qword ptr [rbp-56], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-64], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rdx, [rbp-64]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rdx, [rbp-64]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov rdx, [rbp-64]
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-80], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-88], rax
  mov rax, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov rdx, [rbp-88]
  mov qword ptr [rdx], rax
  mov rax, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov rdx, [rbp-88]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-88], 0
  mov qword ptr [rbp-96], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-104], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-96]
  mov qword ptr [rbp-96], 0
  mov rdx, [rbp-104]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_decPat_lam311
vuna_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_decPat_lam311:
  push rbp
  mov rbp, rsp
  sub rsp, 80
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-80], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  mov rax, [rbp-16]
  sub rax, 1
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-40], rax
  mov rax, rdx
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-48], rax
  mov rdi, [rbp-40]
  mov rsi, rax
  mov qword ptr [rbp-48], 0
  call vuna_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_decPat
  mov qword ptr [rbp-56], rax
  call rt_alloc32
  mov qword ptr [rbp-64], rax
  lea rax, [rip + vuna_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_decPat_lam312]
  mov rdx, [rbp-64]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-64]
  mov qword ptr [rdx+8], 2
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rdx, [rbp-64]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-72], rax
  mov rdi, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov rsi, rax
  mov qword ptr [rbp-72], 0
  call vuna_Vunac_x46_Base_x46_Encoding_x46_thenPair
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_decPat_lam315
vuna_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_decPat_lam315:
  push rbp
  mov rbp, rsp
  sub rsp, 96
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-96], 0
  mov qword ptr [rbp-16], rsi
  mov qword ptr [rbp-24], rdx
  mov rax, rsi
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-32], rax
  mov rdi, [rip + rt_caf_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_noSpan]
  call vuna_Vunac_x46_Frontend_x46_Ast_x46_detachedNodeRef
  mov qword ptr [rbp-40], rax
  call rt_alloc32
  mov qword ptr [rbp-48], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rdx, [rbp-48]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rdx, [rbp-48]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-56], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-64], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov rdx, [rbp-72]
  mov qword ptr [rdx], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov rdx, [rbp-72]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-72], 0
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
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_decPat_lam290
vuna_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_decPat_lam290:
  push rbx
  push r12
  push rbp
  mov rbp, rsp
  sub rsp, 352
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-80], 0
  mov qword ptr [rbp-72], 0
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-16], 0
  mov rbx, [rdi+16]
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  mov rdi, [rip + rt_caf_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_patTags]
  mov rsi, [rbp-24]
  call vuna_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_tagOfIndex
  mov qword ptr [rbp-48], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-56], rax
  cmp qword ptr [rbp-56], 1
  jne .L291
  mov rdx, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rdx, [rdx+8]
  mov r12, [rdx]
  cmp r12, 6
  jne .L293
  mov rax, rbx
  sub rax, 1
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-88], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-96], rax
  mov rdi, [rbp-88]
  mov rsi, rax
  mov qword ptr [rbp-96], 0
  call vuna_Vunac_x46_Base_x46_Encoding_x46_decStr
  mov qword ptr [rbp-104], rax
  call rt_alloc32
  mov qword ptr [rbp-112], rax
  lea rax, [rip + vuna_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_decPat_lam295]
  mov rdx, [rbp-112]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-112]
  mov qword ptr [rdx+8], 2
  mov rax, rbx
  mov rdx, [rbp-112]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-112], 0
  mov qword ptr [rbp-120], rax
  mov rdi, [rbp-104]
  mov qword ptr [rbp-104], 0
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  pop r12
  pop rbx
  jmp vuna_Vunac_x46_Base_x46_Encoding_x46_thenPair
  .L293:
  cmp r12, 5
  jne .L297
  mov rax, rbx
  sub rax, 1
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-128], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-136], rax
  mov rdi, [rbp-128]
  mov rsi, rax
  mov qword ptr [rbp-136], 0
  call vuna_Vunac_x46_Base_x46_Encoding_x46_decStr
  mov qword ptr [rbp-144], rax
  lea rax, [rip + vuna_static_vuna_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_decPat_lam299_2]
  mov qword ptr [rbp-152], rax
  mov rdi, [rbp-144]
  mov qword ptr [rbp-144], 0
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  pop r12
  pop rbx
  jmp vuna_Vunac_x46_Base_x46_Encoding_x46_thenPair
  .L297:
  cmp r12, 4
  jne .L300
  mov rax, rbx
  sub rax, 1
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-160], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-168], rax
  mov rdi, [rbp-160]
  mov rsi, rax
  mov qword ptr [rbp-168], 0
  call vuna_Vunac_x46_Base_x46_Encoding_x46_decInt
  mov qword ptr [rbp-176], rax
  lea rax, [rip + vuna_static_vuna_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_decPat_lam302_2]
  mov qword ptr [rbp-184], rax
  mov rdi, [rbp-176]
  mov qword ptr [rbp-176], 0
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  pop r12
  pop rbx
  jmp vuna_Vunac_x46_Base_x46_Encoding_x46_thenPair
  .L300:
  cmp r12, 3
  jne .L303
  mov rax, rbx
  sub rax, 1
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-192], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-200], rax
  mov rdi, [rbp-192]
  mov rsi, rax
  mov qword ptr [rbp-200], 0
  call vuna_Vunac_x46_Base_x46_Encoding_x46_decStr
  mov qword ptr [rbp-208], rax
  call rt_alloc32
  mov qword ptr [rbp-216], rax
  lea rax, [rip + vuna_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_decPat_lam305]
  mov rdx, [rbp-216]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-216]
  mov qword ptr [rdx+8], 2
  mov rax, rbx
  mov rdx, [rbp-216]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-216], 0
  mov qword ptr [rbp-224], rax
  mov rdi, [rbp-208]
  mov qword ptr [rbp-208], 0
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  pop r12
  pop rbx
  jmp vuna_Vunac_x46_Base_x46_Encoding_x46_thenPair
  .L303:
  cmp r12, 2
  jne .L307
  mov rdi, [rip + rt_caf_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_noSpan]
  call vuna_Vunac_x46_Frontend_x46_Ast_x46_detachedNodeRef
  mov qword ptr [rbp-232], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-240], rax
  mov rdx, rax
  mov qword ptr [rdx], 2
  mov rax, [rbp-232]
  mov qword ptr [rbp-232], 0
  mov rdx, [rbp-240]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-240], 0
  mov qword ptr [rbp-248], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-256], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-264], rax
  mov rax, [rbp-248]
  mov qword ptr [rbp-248], 0
  mov rdx, [rbp-264]
  mov qword ptr [rdx], rax
  mov rax, [rbp-256]
  mov qword ptr [rbp-256], 0
  mov rdx, [rbp-264]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-264], 0
  mov qword ptr [rbp-272], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-280], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-272]
  mov qword ptr [rbp-272], 0
  mov rdx, [rbp-280]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-280], 0
  jmp .L308
  .L307:
  cmp r12, 1
  jne .L309
  mov rax, rbx
  sub rax, 1
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-288], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-296], rax
  mov rdi, [rbp-288]
  mov rsi, rax
  mov qword ptr [rbp-296], 0
  call vuna_Vunac_x46_Base_x46_Encoding_x46_decStr
  mov qword ptr [rbp-304], rax
  call rt_alloc32
  mov qword ptr [rbp-312], rax
  lea rax, [rip + vuna_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_decPat_lam311]
  mov rdx, [rbp-312]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-312]
  mov qword ptr [rdx+8], 2
  mov rax, rbx
  mov rdx, [rbp-312]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-312], 0
  mov qword ptr [rbp-320], rax
  mov rdi, [rbp-304]
  mov qword ptr [rbp-304], 0
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  pop r12
  pop rbx
  jmp vuna_Vunac_x46_Base_x46_Encoding_x46_thenPair
  .L309:
  test r12, r12
  jne .L313
  mov rax, rbx
  sub rax, 1
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-328], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-336], rax
  mov rdi, [rbp-328]
  mov rsi, rax
  mov qword ptr [rbp-336], 0
  call vuna_Vunac_x46_Base_x46_Encoding_x46_decStr
  mov qword ptr [rbp-344], rax
  lea rax, [rip + vuna_static_vuna_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_decPat_lam315_2]
  mov qword ptr [rbp-352], rax
  mov rdi, [rbp-344]
  mov qword ptr [rbp-344], 0
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  pop r12
  pop rbx
  jmp vuna_Vunac_x46_Base_x46_Encoding_x46_thenPair
  .L313:
  call rt_trap_impossible
  .L314:
  .L310:
  .L308:
  .L304:
  .L301:
  .L298:
  .L294:
  jmp .L292
  .L291:
  cmp qword ptr [rbp-56], 0
  jne .L316
  lea rax, [rip + rt_zero_ctor]
  jmp .L317
  .L316:
  call rt_trap_impossible
  .L317:
  .L292:
  mov rsp, rbp
  pop rbp
  pop r12
  pop rbx
  ret
.globl vuna_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_decPat
vuna_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_decPat:
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 48
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], 0
  mov rbx, rdi
  mov qword ptr [rbp-24], rsi
  .L287:
  test rbx, rbx
  jg .L288
  .L287x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L289
  .L288:
  mov rdi, rbx
  mov rsi, [rbp-24]
  mov qword ptr [rbp-24], 0
  call vuna_Vunac_x46_Base_x46_Encoding_x46_decTag
  mov qword ptr [rbp-32], rax
  call rt_alloc32
  mov qword ptr [rbp-40], rax
  lea rax, [rip + vuna_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_decPat_lam290]
  mov rdx, [rbp-40]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-40]
  mov qword ptr [rdx+8], 2
  mov rax, rbx
  mov rdx, [rbp-40]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-48], rax
  mov rdi, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Vunac_x46_Base_x46_Encoding_x46_thenPair
  .L289:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_decStrPat
vuna_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_decStrPat:
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 240
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-240], 0
  mov qword ptr [rbp-144], 0
  mov qword ptr [rbp-120], 0
  mov qword ptr [rbp-72], 0
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-16], 0
  mov rbx, rdi
  mov qword ptr [rbp-24], rsi
  .L318:
  test rbx, rbx
  jg .L319
  .L318x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L320
  .L319:
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-32], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-40], rax
  mov rdi, [rbp-32]
  mov rsi, rax
  mov qword ptr [rbp-40], 0
  call vuna_Vunac_x46_Base_x46_Encoding_x46_decStr
  mov qword ptr [rbp-56], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-64], rax
  cmp qword ptr [rbp-64], 1
  jne .L321
  mov rdx, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-80], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-88], rax
  mov rdx, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-96], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-104], rax
  mov rax, [rbp-96]
  mov qword ptr [rbp-96], 0
  mov qword ptr [rbp-112], rax
  mov rdi, [rbp-104]
  mov rsi, rax
  mov qword ptr [rbp-112], 0
  call vuna_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_decPat
  mov qword ptr [rbp-128], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-136], rax
  cmp qword ptr [rbp-136], 1
  jne .L323
  mov rdx, [rbp-128]
  mov qword ptr [rbp-128], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-152], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-160], rax
  mov rdx, [rbp-152]
  mov qword ptr [rbp-152], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-168], rax
  mov rax, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov qword ptr [rbp-176], rax
  mov rax, [rbp-160]
  mov qword ptr [rbp-160], 0
  mov qword ptr [rbp-184], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-192], rax
  mov rax, [rbp-176]
  mov qword ptr [rbp-176], 0
  mov rdx, [rbp-192]
  mov qword ptr [rdx], rax
  mov rax, [rbp-184]
  mov qword ptr [rbp-184], 0
  mov rdx, [rbp-192]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-192], 0
  mov qword ptr [rbp-200], rax
  mov rax, [rbp-168]
  mov qword ptr [rbp-168], 0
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
  mov rdx, [rbp-216]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-216], 0
  mov qword ptr [rbp-224], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-232], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-224]
  mov qword ptr [rbp-224], 0
  mov rdx, [rbp-232]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-232], 0
  jmp .L324
  .L323:
  cmp qword ptr [rbp-136], 0
  jne .L325
  .L323x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L326
  .L325:
  call rt_trap_impossible
  .L326:
  .L324:
  jmp .L322
  .L321:
  cmp qword ptr [rbp-64], 0
  jne .L327
  .L321x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L328
  .L327:
  call rt_trap_impossible
  .L328:
  .L322:
  .L320:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_decPatList
vuna_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_decPatList:
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 112
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-16], 0
  mov rbx, rdi
  mov qword ptr [rbp-24], rsi
  .L329:
  test rbx, rbx
  jg .L330
  .L329x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L331
  .L330:
  mov rdi, rbx
  mov rsi, [rbp-24]
  mov qword ptr [rbp-24], 0
  call vuna_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_decListHead
  mov qword ptr [rbp-40], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-48], rax
  cmp qword ptr [rbp-48], 1
  jne .L332
  mov rdx, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-64], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-72], rax
  mov rdx, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-80], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-88], rax
  mov rax, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov qword ptr [rbp-96], rax
  mov rax, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov qword ptr [rbp-104], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-112], rax
  mov rdi, [rbp-88]
  mov rsi, [rbp-96]
  mov qword ptr [rbp-96], 0
  mov rdx, [rbp-104]
  mov qword ptr [rbp-104], 0
  mov rcx, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_decPatListItems
  .L332:
  cmp qword ptr [rbp-48], 0
  jne .L334
  .L332x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L335
  .L334:
  call rt_trap_impossible
  .L335:
  .L333:
  .L331:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_decPatListItems
vuna_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_decPatListItems:
  push rbx
  push r12
  push rbp
  mov rbp, rsp
  sub rsp, 176
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-128], 0
  mov qword ptr [rbp-104], 0
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-16], 0
  mov rbx, rdi
  mov r12, rsi
  mov qword ptr [rbp-32], rdx
  mov qword ptr [rbp-40], rcx
  .L336:
  test rbx, rbx
  jg .L337
  .L336x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L338
  .L337:
  test r12, r12
  jg .L339
  .L337x:
  mov rdi, [rbp-40]
  mov qword ptr [rbp-40], 0
  call vuna_Base_x46_Data_x46_List_x46_reverse
  mov qword ptr [rbp-48], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-56], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-64], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rdx, [rbp-64]
  mov qword ptr [rdx], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov rdx, [rbp-64]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-72], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-80], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov rdx, [rbp-80]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-80], 0
  jmp .L340
  .L339:
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-88], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-96], rax
  mov rdi, [rbp-88]
  mov rsi, rax
  call vuna_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_decPat
  mov qword ptr [rbp-112], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-120], rax
  cmp qword ptr [rbp-120], 1
  jne .L341
  mov rdx, [rbp-112]
  mov qword ptr [rbp-112], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-136], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-144], rax
  mov rdx, [rbp-136]
  mov rax, [rdx+8]
  mov qword ptr [rbp-152], rax
  sub rbx, 1
  sub r12, 1
  mov rax, [rbp-152]
  mov qword ptr [rbp-32], rax
  mov rax, [rbp-144]
  mov qword ptr [rbp-160], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-168], rax
  call rt_alloc32
  mov qword ptr [rbp-176], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-160]
  mov rdx, [rbp-176]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-168]
  mov rdx, [rbp-176]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-40], rdx
  jmp .L336
  .L341:
  cmp qword ptr [rbp-120], 0
  jne .L343
  .L341x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L344
  .L343:
  call rt_trap_impossible
  .L344:
  .L342:
  .L340:
  .L338:
  mov rsp, rbp
  pop rbp
  pop r12
  pop rbx
  ret
.globl vuna_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_decInterpPart_lam353
vuna_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_decInterpPart_lam353:
  push rbp
  mov rbp, rsp
  sub rsp, 80
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rsi
  mov qword ptr [rbp-24], rdx
  mov rax, rsi
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-32], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-40], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rdx, [rbp-40]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-48], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-56], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-64], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rdx, [rbp-64]
  mov qword ptr [rdx], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov rdx, [rbp-64]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-72], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-80], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov rdx, [rbp-80]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_decInterpPart_lam356
vuna_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_decInterpPart_lam356:
  push rbp
  mov rbp, rsp
  sub rsp, 80
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rsi
  mov qword ptr [rbp-24], rdx
  mov rax, rsi
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-32], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-40], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rdx, [rbp-40]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-48], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-56], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-64], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rdx, [rbp-64]
  mov qword ptr [rdx], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov rdx, [rbp-64]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-72], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-80], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov rdx, [rbp-80]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_decInterpPart_lam348
vuna_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_decInterpPart_lam348:
  push rbp
  mov rbp, rsp
  sub rsp, 144
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-72], 0
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-40], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  mov rdi, [rip + rt_caf_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_interpPartTags]
  mov rsi, [rbp-24]
  call vuna_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_tagOfIndex
  mov qword ptr [rbp-48], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-56], rax
  cmp qword ptr [rbp-56], 1
  jne .L349
  mov rdx, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rdx, [rdx+8]
  mov rax, [rdx]
  mov qword ptr [rbp-80], rax
  cmp qword ptr [rbp-80], 1
  jne .L351
  mov rax, [rbp-16]
  sub rax, 1
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-88], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-96], rax
  mov rdi, [rbp-88]
  mov rsi, rax
  mov qword ptr [rbp-96], 0
  call vuna_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_decExpr
  mov qword ptr [rbp-104], rax
  lea rax, [rip + vuna_static_vuna_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_decInterpPart_lam353_2]
  mov qword ptr [rbp-112], rax
  mov rdi, [rbp-104]
  mov qword ptr [rbp-104], 0
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vunac_x46_Base_x46_Encoding_x46_thenPair
  .L351:
  cmp qword ptr [rbp-80], 0
  jne .L354
  mov rax, [rbp-16]
  sub rax, 1
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-120], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-128], rax
  mov rdi, [rbp-120]
  mov rsi, rax
  mov qword ptr [rbp-128], 0
  call vuna_Vunac_x46_Base_x46_Encoding_x46_decStr
  mov qword ptr [rbp-136], rax
  lea rax, [rip + vuna_static_vuna_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_decInterpPart_lam356_2]
  mov qword ptr [rbp-144], rax
  mov rdi, [rbp-136]
  mov qword ptr [rbp-136], 0
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vunac_x46_Base_x46_Encoding_x46_thenPair
  .L354:
  call rt_trap_impossible
  .L355:
  .L352:
  jmp .L350
  .L349:
  cmp qword ptr [rbp-56], 0
  jne .L357
  lea rax, [rip + rt_zero_ctor]
  jmp .L358
  .L357:
  call rt_trap_impossible
  .L358:
  .L350:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_decInterpPart
vuna_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_decInterpPart:
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 48
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], 0
  mov rbx, rdi
  mov qword ptr [rbp-24], rsi
  .L345:
  test rbx, rbx
  jg .L346
  .L345x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L347
  .L346:
  mov rdi, rbx
  mov rsi, [rbp-24]
  mov qword ptr [rbp-24], 0
  call vuna_Vunac_x46_Base_x46_Encoding_x46_decTag
  mov qword ptr [rbp-32], rax
  call rt_alloc32
  mov qword ptr [rbp-40], rax
  lea rax, [rip + vuna_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_decInterpPart_lam348]
  mov rdx, [rbp-40]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-40]
  mov qword ptr [rdx+8], 2
  mov rax, rbx
  mov rdx, [rbp-40]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-48], rax
  mov rdi, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Vunac_x46_Base_x46_Encoding_x46_thenPair
  .L347:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_decDoStmt_lam367
vuna_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_decDoStmt_lam367:
  push rbp
  mov rbp, rsp
  sub rsp, 96
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-96], 0
  mov qword ptr [rbp-16], rsi
  mov qword ptr [rbp-24], rdx
  mov rax, rsi
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-32], rax
  mov rax, [rip + rt_caf_Vunac_x46_Frontend_x46_Ast_x46_noNodeRef]
  mov qword ptr [rbp-40], rax
  call rt_alloc32
  mov qword ptr [rbp-48], rax
  mov rdx, rax
  mov qword ptr [rdx], 2
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rdx, [rbp-48]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rdx, [rbp-48]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-56], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-64], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov rdx, [rbp-72]
  mov qword ptr [rdx], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov rdx, [rbp-72]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-72], 0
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
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_decDoStmt_lam370
vuna_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_decDoStmt_lam370:
  push rbp
  mov rbp, rsp
  sub rsp, 96
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-96], 0
  mov qword ptr [rbp-16], rsi
  mov qword ptr [rbp-24], rdx
  mov rax, rsi
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-32], rax
  mov rax, [rip + rt_caf_Vunac_x46_Frontend_x46_Ast_x46_noNodeRef]
  mov qword ptr [rbp-40], rax
  call rt_alloc32
  mov qword ptr [rbp-48], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rdx, [rbp-48]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rdx, [rbp-48]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-56], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-64], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov rdx, [rbp-72]
  mov qword ptr [rdx], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov rdx, [rbp-72]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-72], 0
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
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_decDoStmt_lam374
vuna_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_decDoStmt_lam374:
  push rbp
  mov rbp, rsp
  sub rsp, 112
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-112], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-40], rax
  mov rax, rsi
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-48], rax
  mov rax, [rip + rt_caf_Vunac_x46_Frontend_x46_Ast_x46_noNodeRef]
  mov qword ptr [rbp-56], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-64], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rdx, [rbp-64]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rdx, [rbp-64]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov rdx, [rbp-64]
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-80], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-88], rax
  mov rax, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov rdx, [rbp-88]
  mov qword ptr [rdx], rax
  mov rax, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov rdx, [rbp-88]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-88], 0
  mov qword ptr [rbp-96], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-104], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-96]
  mov qword ptr [rbp-96], 0
  mov rdx, [rbp-104]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_decDoStmt_lam373
vuna_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_decDoStmt_lam373:
  push rbp
  mov rbp, rsp
  sub rsp, 80
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-80], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  mov rax, [rbp-16]
  sub rax, 1
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-40], rax
  mov rax, rdx
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-48], rax
  mov rdi, [rbp-40]
  mov rsi, rax
  mov qword ptr [rbp-48], 0
  call vuna_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_decExpr
  mov qword ptr [rbp-56], rax
  call rt_alloc32
  mov qword ptr [rbp-64], rax
  lea rax, [rip + vuna_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_decDoStmt_lam374]
  mov rdx, [rbp-64]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-64]
  mov qword ptr [rdx+8], 2
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rdx, [rbp-64]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-72], rax
  mov rdi, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov rsi, rax
  mov qword ptr [rbp-72], 0
  call vuna_Vunac_x46_Base_x46_Encoding_x46_thenPair
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_decDoStmt_lam362
vuna_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_decDoStmt_lam362:
  push rbx
  push r12
  push rbp
  mov rbp, rsp
  sub rsp, 192
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-80], 0
  mov qword ptr [rbp-72], 0
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-16], 0
  mov rbx, [rdi+16]
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  mov rdi, [rip + rt_caf_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_doStmtTags]
  mov rsi, [rbp-24]
  call vuna_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_tagOfIndex
  mov qword ptr [rbp-48], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-56], rax
  cmp qword ptr [rbp-56], 1
  jne .L363
  mov rdx, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rdx, [rdx+8]
  mov r12, [rdx]
  cmp r12, 2
  jne .L365
  lea rax, [rip + vuna_static_vuna_gv_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_decBinding_2]
  mov qword ptr [rbp-88], rax
  mov rax, rbx
  sub rax, 1
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-96], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-104], rax
  mov rdi, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov rsi, [rbp-96]
  mov rdx, rax
  mov qword ptr [rbp-104], 0
  call vuna_Vunac_x46_Base_x46_Encoding_x46_decList
  mov qword ptr [rbp-112], rax
  lea rax, [rip + vuna_static_vuna_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_decDoStmt_lam367_2]
  mov qword ptr [rbp-120], rax
  mov rdi, [rbp-112]
  mov qword ptr [rbp-112], 0
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  pop r12
  pop rbx
  jmp vuna_Vunac_x46_Base_x46_Encoding_x46_thenPair
  .L365:
  cmp r12, 1
  jne .L368
  mov rax, rbx
  sub rax, 1
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-128], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-136], rax
  mov rdi, [rbp-128]
  mov rsi, rax
  mov qword ptr [rbp-136], 0
  call vuna_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_decExpr
  mov qword ptr [rbp-144], rax
  lea rax, [rip + vuna_static_vuna_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_decDoStmt_lam370_2]
  mov qword ptr [rbp-152], rax
  mov rdi, [rbp-144]
  mov qword ptr [rbp-144], 0
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  pop r12
  pop rbx
  jmp vuna_Vunac_x46_Base_x46_Encoding_x46_thenPair
  .L368:
  test r12, r12
  jne .L371
  mov rax, rbx
  sub rax, 1
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-160], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-168], rax
  mov rdi, [rbp-160]
  mov rsi, rax
  mov qword ptr [rbp-168], 0
  call vuna_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_decPat
  mov qword ptr [rbp-176], rax
  call rt_alloc32
  mov qword ptr [rbp-184], rax
  lea rax, [rip + vuna_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_decDoStmt_lam373]
  mov rdx, [rbp-184]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-184]
  mov qword ptr [rdx+8], 2
  mov rax, rbx
  mov rdx, [rbp-184]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-184], 0
  mov qword ptr [rbp-192], rax
  mov rdi, [rbp-176]
  mov qword ptr [rbp-176], 0
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  pop r12
  pop rbx
  jmp vuna_Vunac_x46_Base_x46_Encoding_x46_thenPair
  .L371:
  call rt_trap_impossible
  .L372:
  .L369:
  .L366:
  jmp .L364
  .L363:
  cmp qword ptr [rbp-56], 0
  jne .L375
  lea rax, [rip + rt_zero_ctor]
  jmp .L376
  .L375:
  call rt_trap_impossible
  .L376:
  .L364:
  mov rsp, rbp
  pop rbp
  pop r12
  pop rbx
  ret
.globl vuna_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_decDoStmt
vuna_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_decDoStmt:
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 48
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], 0
  mov rbx, rdi
  mov qword ptr [rbp-24], rsi
  .L359:
  test rbx, rbx
  jg .L360
  .L359x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L361
  .L360:
  mov rdi, rbx
  mov rsi, [rbp-24]
  mov qword ptr [rbp-24], 0
  call vuna_Vunac_x46_Base_x46_Encoding_x46_decTag
  mov qword ptr [rbp-32], rax
  call rt_alloc32
  mov qword ptr [rbp-40], rax
  lea rax, [rip + vuna_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_decDoStmt_lam362]
  mov rdx, [rbp-40]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-40]
  mov qword ptr [rdx+8], 2
  mov rax, rbx
  mov rdx, [rbp-40]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-48], rax
  mov rdi, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Vunac_x46_Base_x46_Encoding_x46_thenPair
  .L361:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_decExpr_lam385
vuna_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_decExpr_lam385:
  push rbp
  mov rbp, rsp
  sub rsp, 96
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-96], 0
  mov qword ptr [rbp-16], rsi
  mov qword ptr [rbp-24], rdx
  mov rax, rsi
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-32], rax
  mov rdi, [rip + rt_caf_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_noSpan]
  call vuna_Vunac_x46_Frontend_x46_Ast_x46_detachedNodeRef
  mov qword ptr [rbp-40], rax
  call rt_alloc32
  mov qword ptr [rbp-48], rax
  mov rdx, rax
  mov qword ptr [rdx], 14
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rdx, [rbp-48]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rdx, [rbp-48]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-56], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-64], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov rdx, [rbp-72]
  mov qword ptr [rdx], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov rdx, [rbp-72]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-72], 0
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
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_gv_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_decInterpPart
vuna_gv_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_decInterpPart:
  mov rdi, rsi
  mov rsi, rdx
  jmp vuna_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_decInterpPart
.globl vuna_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_decExpr_lam388
vuna_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_decExpr_lam388:
  push rbp
  mov rbp, rsp
  sub rsp, 96
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-96], 0
  mov qword ptr [rbp-16], rsi
  mov qword ptr [rbp-24], rdx
  mov rax, rsi
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-32], rax
  mov rdi, [rip + rt_caf_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_noSpan]
  call vuna_Vunac_x46_Frontend_x46_Ast_x46_detachedNodeRef
  mov qword ptr [rbp-40], rax
  call rt_alloc32
  mov qword ptr [rbp-48], rax
  mov rdx, rax
  mov qword ptr [rdx], 13
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rdx, [rbp-48]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rdx, [rbp-48]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-56], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-64], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov rdx, [rbp-72]
  mov qword ptr [rdx], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov rdx, [rbp-72]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-72], 0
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
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_gv_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_decDoStmt
vuna_gv_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_decDoStmt:
  mov rdi, rsi
  mov rsi, rdx
  jmp vuna_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_decDoStmt
.globl vuna_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_decExpr_lam391
vuna_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_decExpr_lam391:
  push rbp
  mov rbp, rsp
  sub rsp, 96
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-96], 0
  mov qword ptr [rbp-16], rsi
  mov qword ptr [rbp-24], rdx
  mov rax, rsi
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-32], rax
  mov rdi, [rip + rt_caf_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_noSpan]
  call vuna_Vunac_x46_Frontend_x46_Ast_x46_detachedNodeRef
  mov qword ptr [rbp-40], rax
  call rt_alloc32
  mov qword ptr [rbp-48], rax
  mov rdx, rax
  mov qword ptr [rdx], 12
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rdx, [rbp-48]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rdx, [rbp-48]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-56], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-64], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov rdx, [rbp-72]
  mov qword ptr [rdx], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov rdx, [rbp-72]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-72], 0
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
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_decExpr_lam395
vuna_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_decExpr_lam395:
  push rbp
  mov rbp, rsp
  sub rsp, 112
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-112], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-40], rax
  mov rax, rsi
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-48], rax
  mov rdi, [rip + rt_caf_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_noSpan]
  call vuna_Vunac_x46_Frontend_x46_Ast_x46_detachedNodeRef
  mov qword ptr [rbp-56], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-64], rax
  mov rdx, rax
  mov qword ptr [rdx], 11
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rdx, [rbp-64]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rdx, [rbp-64]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov rdx, [rbp-64]
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-80], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-88], rax
  mov rax, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov rdx, [rbp-88]
  mov qword ptr [rdx], rax
  mov rax, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov rdx, [rbp-88]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-88], 0
  mov qword ptr [rbp-96], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-104], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-96]
  mov qword ptr [rbp-96], 0
  mov rdx, [rbp-104]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_decExpr_lam394
vuna_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_decExpr_lam394:
  push rbp
  mov rbp, rsp
  sub rsp, 80
  mov qword ptr [rbp-8], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  lea rax, [rip + vuna_static_vuna_gv_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_decStrExpr_2]
  mov qword ptr [rbp-40], rax
  mov rax, [rbp-16]
  sub rax, 1
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-48], rax
  mov rax, rdx
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-56], rax
  mov rdi, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rsi, [rbp-48]
  mov rdx, rax
  mov qword ptr [rbp-56], 0
  call vuna_Vunac_x46_Base_x46_Encoding_x46_decList
  mov qword ptr [rbp-64], rax
  call rt_alloc32
  mov qword ptr [rbp-72], rax
  lea rax, [rip + vuna_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_decExpr_lam395]
  mov rdx, [rbp-72]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-72]
  mov qword ptr [rdx+8], 2
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rdx, [rbp-72]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-72], 0
  mov qword ptr [rbp-80], rax
  mov rdi, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov rsi, rax
  mov qword ptr [rbp-80], 0
  call vuna_Vunac_x46_Base_x46_Encoding_x46_thenPair
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_gv_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_decStrExpr
vuna_gv_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_decStrExpr:
  mov rdi, rsi
  mov rsi, rdx
  jmp vuna_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_decStrExpr
.globl vuna_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_decExpr_lam399
vuna_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_decExpr_lam399:
  push rbp
  mov rbp, rsp
  sub rsp, 112
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-112], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-40], rax
  mov rax, rsi
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-48], rax
  mov rdi, [rip + rt_caf_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_noSpan]
  call vuna_Vunac_x46_Frontend_x46_Ast_x46_detachedNodeRef
  mov qword ptr [rbp-56], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-64], rax
  mov rdx, rax
  mov qword ptr [rdx], 10
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rdx, [rbp-64]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rdx, [rbp-64]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov rdx, [rbp-64]
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-80], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-88], rax
  mov rax, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov rdx, [rbp-88]
  mov qword ptr [rdx], rax
  mov rax, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov rdx, [rbp-88]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-88], 0
  mov qword ptr [rbp-96], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-104], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-96]
  mov qword ptr [rbp-96], 0
  mov rdx, [rbp-104]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_decExpr_lam398
vuna_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_decExpr_lam398:
  push rbp
  mov rbp, rsp
  sub rsp, 80
  mov qword ptr [rbp-8], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  lea rax, [rip + vuna_static_vuna_gv_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_decStrExpr_2]
  mov qword ptr [rbp-40], rax
  mov rax, [rbp-16]
  sub rax, 1
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-48], rax
  mov rax, rdx
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-56], rax
  mov rdi, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rsi, [rbp-48]
  mov rdx, rax
  mov qword ptr [rbp-56], 0
  call vuna_Vunac_x46_Base_x46_Encoding_x46_decList
  mov qword ptr [rbp-64], rax
  call rt_alloc32
  mov qword ptr [rbp-72], rax
  lea rax, [rip + vuna_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_decExpr_lam399]
  mov rdx, [rbp-72]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-72]
  mov qword ptr [rdx+8], 2
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rdx, [rbp-72]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-72], 0
  mov qword ptr [rbp-80], rax
  mov rdi, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov rsi, rax
  mov qword ptr [rbp-80], 0
  call vuna_Vunac_x46_Base_x46_Encoding_x46_thenPair
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_decExpr_lam403
vuna_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_decExpr_lam403:
  push rbp
  mov rbp, rsp
  sub rsp, 112
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-112], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-40], rax
  mov rax, rsi
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-48], rax
  mov rdi, [rip + rt_caf_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_noSpan]
  call vuna_Vunac_x46_Frontend_x46_Ast_x46_detachedNodeRef
  mov qword ptr [rbp-56], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-64], rax
  mov rdx, rax
  mov qword ptr [rdx], 9
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rdx, [rbp-64]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rdx, [rbp-64]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov rdx, [rbp-64]
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-80], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-88], rax
  mov rax, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov rdx, [rbp-88]
  mov qword ptr [rdx], rax
  mov rax, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov rdx, [rbp-88]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-88], 0
  mov qword ptr [rbp-96], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-104], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-96]
  mov qword ptr [rbp-96], 0
  mov rdx, [rbp-104]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_decExpr_lam402
vuna_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_decExpr_lam402:
  push rbp
  mov rbp, rsp
  sub rsp, 80
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-80], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  mov rax, [rbp-16]
  sub rax, 1
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-40], rax
  mov rax, rdx
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-48], rax
  mov rdi, [rbp-40]
  mov rsi, rax
  mov qword ptr [rbp-48], 0
  call vuna_Vunac_x46_Base_x46_Encoding_x46_decStr
  mov qword ptr [rbp-56], rax
  call rt_alloc32
  mov qword ptr [rbp-64], rax
  lea rax, [rip + vuna_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_decExpr_lam403]
  mov rdx, [rbp-64]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-64]
  mov qword ptr [rdx+8], 2
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rdx, [rbp-64]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-72], rax
  mov rdi, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov rsi, rax
  mov qword ptr [rbp-72], 0
  call vuna_Vunac_x46_Base_x46_Encoding_x46_thenPair
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_decExpr_lam408
vuna_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_decExpr_lam408:
  push rbp
  mov rbp, rsp
  sub rsp, 128
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-128], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov rax, [rdi+24]
  mov qword ptr [rbp-24], rax
  mov qword ptr [rbp-32], rsi
  mov qword ptr [rbp-40], rdx
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-48], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-56], rax
  mov rax, rsi
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-64], rax
  mov rdi, [rip + rt_caf_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_noSpan]
  call vuna_Vunac_x46_Frontend_x46_Ast_x46_detachedNodeRef
  mov qword ptr [rbp-72], rax
  mov rdi, 40
  call rt_alloc_fast
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-80], rax
  mov rdx, rax
  mov qword ptr [rdx], 8
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rdx, [rbp-80]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov rdx, [rbp-80]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov rdx, [rbp-80]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov rdx, [rbp-80]
  mov qword ptr [rdx+32], rax
  mov rax, rdx
  mov qword ptr [rbp-80], 0
  mov qword ptr [rbp-88], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-96], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-104], rax
  mov rax, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov rdx, [rbp-104]
  mov qword ptr [rdx], rax
  mov rax, [rbp-96]
  mov qword ptr [rbp-96], 0
  mov rdx, [rbp-104]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-104], 0
  mov qword ptr [rbp-112], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-120], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-112]
  mov qword ptr [rbp-112], 0
  mov rdx, [rbp-120]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_decExpr_lam407
vuna_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_decExpr_lam407:
  push rbp
  mov rbp, rsp
  sub rsp, 80
  mov qword ptr [rbp-8], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov rax, [rdi+24]
  mov qword ptr [rbp-24], rax
  mov qword ptr [rbp-32], rsi
  mov qword ptr [rbp-40], rdx
  mov rax, [rbp-16]
  sub rax, 1
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-48], rax
  mov rax, rdx
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-56], rax
  mov rdi, [rbp-48]
  mov rsi, rax
  mov qword ptr [rbp-56], 0
  call vuna_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_decExpr
  mov qword ptr [rbp-64], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-72], rax
  lea rax, [rip + vuna_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_decExpr_lam408]
  mov rdx, [rbp-72]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-72]
  mov qword ptr [rdx+8], 2
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rdx, [rbp-72]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rdx, [rbp-72]
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  mov qword ptr [rbp-72], 0
  mov qword ptr [rbp-80], rax
  mov rdi, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov rsi, rax
  mov qword ptr [rbp-80], 0
  call vuna_Vunac_x46_Base_x46_Encoding_x46_thenPair
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_decExpr_lam406
vuna_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_decExpr_lam406:
  push rbp
  mov rbp, rsp
  sub rsp, 80
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-80], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  mov rax, [rbp-16]
  sub rax, 1
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-40], rax
  mov rax, rdx
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-48], rax
  mov rdi, [rbp-40]
  mov rsi, rax
  mov qword ptr [rbp-48], 0
  call vuna_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_decExpr
  mov qword ptr [rbp-56], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-64], rax
  lea rax, [rip + vuna_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_decExpr_lam407]
  mov rdx, [rbp-64]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-64]
  mov qword ptr [rdx+8], 2
  mov rax, [rbp-16]
  mov rdx, [rbp-64]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rdx, [rbp-64]
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-72], rax
  mov rdi, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov rsi, rax
  mov qword ptr [rbp-72], 0
  call vuna_Vunac_x46_Base_x46_Encoding_x46_thenPair
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_gv_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_decAlt
vuna_gv_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_decAlt:
  mov rdi, rsi
  mov rsi, rdx
  jmp vuna_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_decAlt
.globl vuna_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_decExpr_lam412
vuna_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_decExpr_lam412:
  push rbp
  mov rbp, rsp
  sub rsp, 112
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-112], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-40], rax
  mov rax, rsi
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-48], rax
  mov rdi, [rip + rt_caf_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_noSpan]
  call vuna_Vunac_x46_Frontend_x46_Ast_x46_detachedNodeRef
  mov qword ptr [rbp-56], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-64], rax
  mov rdx, rax
  mov qword ptr [rdx], 7
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rdx, [rbp-64]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rdx, [rbp-64]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov rdx, [rbp-64]
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-80], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-88], rax
  mov rax, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov rdx, [rbp-88]
  mov qword ptr [rdx], rax
  mov rax, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov rdx, [rbp-88]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-88], 0
  mov qword ptr [rbp-96], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-104], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-96]
  mov qword ptr [rbp-96], 0
  mov rdx, [rbp-104]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_decExpr_lam411
vuna_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_decExpr_lam411:
  push rbp
  mov rbp, rsp
  sub rsp, 80
  mov qword ptr [rbp-8], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  lea rax, [rip + vuna_static_vuna_gv_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_decAlt_2]
  mov qword ptr [rbp-40], rax
  mov rax, [rbp-16]
  sub rax, 1
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-48], rax
  mov rax, rdx
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-56], rax
  mov rdi, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rsi, [rbp-48]
  mov rdx, rax
  mov qword ptr [rbp-56], 0
  call vuna_Vunac_x46_Base_x46_Encoding_x46_decList
  mov qword ptr [rbp-64], rax
  call rt_alloc32
  mov qword ptr [rbp-72], rax
  lea rax, [rip + vuna_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_decExpr_lam412]
  mov rdx, [rbp-72]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-72]
  mov qword ptr [rdx+8], 2
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rdx, [rbp-72]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-72], 0
  mov qword ptr [rbp-80], rax
  mov rdi, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov rsi, rax
  mov qword ptr [rbp-80], 0
  call vuna_Vunac_x46_Base_x46_Encoding_x46_thenPair
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_gv_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_decBinding
vuna_gv_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_decBinding:
  mov rdi, rsi
  mov rsi, rdx
  jmp vuna_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_decBinding
.globl vuna_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_decExpr_lam417
vuna_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_decExpr_lam417:
  push rbp
  mov rbp, rsp
  sub rsp, 128
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-128], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov rax, [rdi+24]
  mov qword ptr [rbp-24], rax
  mov qword ptr [rbp-32], rsi
  mov qword ptr [rbp-40], rdx
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-48], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-56], rax
  mov rax, rsi
  mov qword ptr [rbp-64], rax
  mov rdi, [rip + rt_caf_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_noSpan]
  call vuna_Vunac_x46_Frontend_x46_Ast_x46_detachedNodeRef
  mov qword ptr [rbp-72], rax
  mov rdi, 40
  call rt_alloc_fast
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-80], rax
  mov rdx, rax
  mov qword ptr [rdx], 6
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rdx, [rbp-80]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov rdx, [rbp-80]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-64]
  mov rdx, [rbp-80]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov rdx, [rbp-80]
  mov qword ptr [rdx+32], rax
  mov rax, rdx
  mov qword ptr [rbp-80], 0
  mov qword ptr [rbp-88], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-96], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-104], rax
  mov rax, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov rdx, [rbp-104]
  mov qword ptr [rdx], rax
  mov rax, [rbp-96]
  mov qword ptr [rbp-96], 0
  mov rdx, [rbp-104]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-104], 0
  mov qword ptr [rbp-112], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-120], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-112]
  mov qword ptr [rbp-112], 0
  mov rdx, [rbp-120]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_decExpr_lam416
vuna_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_decExpr_lam416:
  push rbp
  mov rbp, rsp
  sub rsp, 80
  mov qword ptr [rbp-8], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov rax, [rdi+24]
  mov qword ptr [rbp-24], rax
  mov qword ptr [rbp-32], rsi
  mov qword ptr [rbp-40], rdx
  mov rax, [rbp-16]
  sub rax, 1
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-48], rax
  mov rax, rdx
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-56], rax
  mov rdi, [rbp-48]
  mov rsi, rax
  mov qword ptr [rbp-56], 0
  call vuna_Vunac_x46_Base_x46_Encoding_x46_decBool
  mov qword ptr [rbp-64], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-72], rax
  lea rax, [rip + vuna_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_decExpr_lam417]
  mov rdx, [rbp-72]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-72]
  mov qword ptr [rdx+8], 2
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rdx, [rbp-72]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rdx, [rbp-72]
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  mov qword ptr [rbp-72], 0
  mov qword ptr [rbp-80], rax
  mov rdi, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov rsi, rax
  mov qword ptr [rbp-80], 0
  call vuna_Vunac_x46_Base_x46_Encoding_x46_thenPair
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_decExpr_lam415
vuna_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_decExpr_lam415:
  push rbp
  mov rbp, rsp
  sub rsp, 80
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-80], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  mov rax, [rbp-16]
  sub rax, 1
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-40], rax
  mov rax, rdx
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-48], rax
  mov rdi, [rbp-40]
  mov rsi, rax
  mov qword ptr [rbp-48], 0
  call vuna_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_decExpr
  mov qword ptr [rbp-56], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-64], rax
  lea rax, [rip + vuna_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_decExpr_lam416]
  mov rdx, [rbp-64]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-64]
  mov qword ptr [rdx+8], 2
  mov rax, [rbp-16]
  mov rdx, [rbp-64]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rdx, [rbp-64]
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-72], rax
  mov rdi, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov rsi, rax
  mov qword ptr [rbp-72], 0
  call vuna_Vunac_x46_Base_x46_Encoding_x46_thenPair
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_gv_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_decQty
vuna_gv_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_decQty:
  mov rdi, rsi
  mov rsi, rdx
  jmp vuna_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_decQty
.globl vuna_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_decExpr_lam424
vuna_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_decExpr_lam424:
  push rbp
  mov rbp, rsp
  sub rsp, 160
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-160], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov rax, [rdi+24]
  mov qword ptr [rbp-24], rax
  mov rax, [rdi+32]
  mov qword ptr [rbp-32], rax
  mov rax, [rdi+40]
  mov qword ptr [rbp-40], rax
  mov qword ptr [rbp-48], rsi
  mov qword ptr [rbp-56], rdx
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-64], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-80], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-88], rax
  mov rax, rsi
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-96], rax
  mov rdi, [rip + rt_caf_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_noSpan]
  call vuna_Vunac_x46_Frontend_x46_Ast_x46_detachedNodeRef
  mov qword ptr [rbp-104], rax
  mov rdi, 56
  call rt_alloc_fast
  mov qword ptr [rbp-112], rax
  mov rdx, rax
  mov qword ptr [rdx], 5
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov rdx, [rbp-112]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-72]
  mov rdx, [rbp-112]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov rdx, [rbp-112]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov rdx, [rbp-112]
  mov qword ptr [rdx+32], rax
  mov rax, [rbp-96]
  mov qword ptr [rbp-96], 0
  mov rdx, [rbp-112]
  mov qword ptr [rdx+40], rax
  mov rax, [rbp-104]
  mov qword ptr [rbp-104], 0
  mov rdx, [rbp-112]
  mov qword ptr [rdx+48], rax
  mov rax, rdx
  mov qword ptr [rbp-112], 0
  mov qword ptr [rbp-120], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-128], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-136], rax
  mov rax, [rbp-120]
  mov qword ptr [rbp-120], 0
  mov rdx, [rbp-136]
  mov qword ptr [rdx], rax
  mov rax, [rbp-128]
  mov qword ptr [rbp-128], 0
  mov rdx, [rbp-136]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-136], 0
  mov qword ptr [rbp-144], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-152], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-144]
  mov qword ptr [rbp-144], 0
  mov rdx, [rbp-152]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_decExpr_lam423
vuna_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_decExpr_lam423:
  push rbp
  mov rbp, rsp
  sub rsp, 96
  mov qword ptr [rbp-8], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov rax, [rdi+24]
  mov qword ptr [rbp-24], rax
  mov rax, [rdi+32]
  mov qword ptr [rbp-32], rax
  mov rax, [rdi+40]
  mov qword ptr [rbp-40], rax
  mov qword ptr [rbp-48], rsi
  mov qword ptr [rbp-56], rdx
  mov rax, [rbp-16]
  sub rax, 1
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-64], rax
  mov rax, rdx
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-72], rax
  mov rdi, [rbp-64]
  mov rsi, rax
  mov qword ptr [rbp-72], 0
  call vuna_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_decExpr
  mov qword ptr [rbp-80], rax
  mov rdi, 48
  call rt_alloc_fast
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-88], rax
  lea rax, [rip + vuna_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_decExpr_lam424]
  mov rdx, [rbp-88]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-88]
  mov qword ptr [rdx+8], 2
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rdx, [rbp-88]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-32]
  mov rdx, [rbp-88]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rdx, [rbp-88]
  mov qword ptr [rdx+32], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rdx, [rbp-88]
  mov qword ptr [rdx+40], rax
  mov rax, rdx
  mov qword ptr [rbp-88], 0
  mov qword ptr [rbp-96], rax
  mov rdi, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov rsi, rax
  mov qword ptr [rbp-96], 0
  call vuna_Vunac_x46_Base_x46_Encoding_x46_thenPair
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_decExpr_lam422
vuna_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_decExpr_lam422:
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
  mov qword ptr [rbp-40], rsi
  mov qword ptr [rbp-48], rdx
  mov rax, [rbp-16]
  sub rax, 1
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-56], rax
  mov rax, rdx
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-64], rax
  mov rdi, [rbp-56]
  mov rsi, rax
  mov qword ptr [rbp-64], 0
  call vuna_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_decExpr
  mov qword ptr [rbp-72], rax
  mov rdi, 48
  call rt_alloc_fast
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-80], rax
  lea rax, [rip + vuna_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_decExpr_lam423]
  mov rdx, [rbp-80]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-80]
  mov qword ptr [rdx+8], 2
  mov rax, [rbp-16]
  mov rdx, [rbp-80]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rdx, [rbp-80]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-32]
  mov rdx, [rbp-80]
  mov qword ptr [rdx+32], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rdx, [rbp-80]
  mov qword ptr [rdx+40], rax
  mov rax, rdx
  mov qword ptr [rbp-80], 0
  mov qword ptr [rbp-88], rax
  mov rdi, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov rsi, rax
  mov qword ptr [rbp-88], 0
  call vuna_Vunac_x46_Base_x46_Encoding_x46_thenPair
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_decExpr_lam421
vuna_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_decExpr_lam421:
  push rbp
  mov rbp, rsp
  sub rsp, 96
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-96], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov rax, [rdi+24]
  mov qword ptr [rbp-24], rax
  mov qword ptr [rbp-32], rsi
  mov qword ptr [rbp-40], rdx
  lea rax, [rip + vuna_static_vuna_gv_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_decQty_2]
  mov qword ptr [rbp-48], rax
  mov rax, [rbp-16]
  sub rax, 1
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-56], rax
  mov rax, rdx
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-64], rax
  mov rdi, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rsi, [rbp-56]
  mov rdx, rax
  mov qword ptr [rbp-64], 0
  call vuna_Vunac_x46_Base_x46_Encoding_x46_decMaybe
  mov qword ptr [rbp-72], rax
  mov rdi, 40
  call rt_alloc_fast
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-80], rax
  lea rax, [rip + vuna_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_decExpr_lam422]
  mov rdx, [rbp-80]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-80]
  mov qword ptr [rdx+8], 2
  mov rax, [rbp-16]
  mov rdx, [rbp-80]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rdx, [rbp-80]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-32]
  mov rdx, [rbp-80]
  mov qword ptr [rdx+32], rax
  mov rax, rdx
  mov qword ptr [rbp-80], 0
  mov qword ptr [rbp-88], rax
  mov rdi, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov rsi, rax
  mov qword ptr [rbp-88], 0
  call vuna_Vunac_x46_Base_x46_Encoding_x46_thenPair
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_decExpr_lam420
vuna_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_decExpr_lam420:
  push rbp
  mov rbp, rsp
  sub rsp, 80
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-80], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  mov rax, [rbp-16]
  sub rax, 1
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-40], rax
  mov rax, rdx
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-48], rax
  mov rdi, [rbp-40]
  mov rsi, rax
  mov qword ptr [rbp-48], 0
  call vuna_Vunac_x46_Base_x46_Encoding_x46_decBool
  mov qword ptr [rbp-56], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-64], rax
  lea rax, [rip + vuna_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_decExpr_lam421]
  mov rdx, [rbp-64]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-64]
  mov qword ptr [rdx+8], 2
  mov rax, [rbp-16]
  mov rdx, [rbp-64]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rdx, [rbp-64]
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-72], rax
  mov rdi, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov rsi, rax
  mov qword ptr [rbp-72], 0
  call vuna_Vunac_x46_Base_x46_Encoding_x46_thenPair
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_decExpr_lam428
vuna_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_decExpr_lam428:
  push rbp
  mov rbp, rsp
  sub rsp, 112
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-112], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-40], rax
  mov rax, rsi
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-48], rax
  mov rdi, [rip + rt_caf_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_noSpan]
  call vuna_Vunac_x46_Frontend_x46_Ast_x46_detachedNodeRef
  mov qword ptr [rbp-56], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-64], rax
  mov rdx, rax
  mov qword ptr [rdx], 4
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rdx, [rbp-64]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rdx, [rbp-64]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov rdx, [rbp-64]
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-80], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-88], rax
  mov rax, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov rdx, [rbp-88]
  mov qword ptr [rdx], rax
  mov rax, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov rdx, [rbp-88]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-88], 0
  mov qword ptr [rbp-96], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-104], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-96]
  mov qword ptr [rbp-96], 0
  mov rdx, [rbp-104]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_decExpr_lam427
vuna_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_decExpr_lam427:
  push rbp
  mov rbp, rsp
  sub rsp, 80
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-80], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  mov rax, [rbp-16]
  sub rax, 1
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-40], rax
  mov rax, rdx
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-48], rax
  mov rdi, [rbp-40]
  mov rsi, rax
  mov qword ptr [rbp-48], 0
  call vuna_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_decExprList
  mov qword ptr [rbp-56], rax
  call rt_alloc32
  mov qword ptr [rbp-64], rax
  lea rax, [rip + vuna_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_decExpr_lam428]
  mov rdx, [rbp-64]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-64]
  mov qword ptr [rdx+8], 2
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rdx, [rbp-64]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-72], rax
  mov rdi, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov rsi, rax
  mov qword ptr [rbp-72], 0
  call vuna_Vunac_x46_Base_x46_Encoding_x46_thenPair
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_decExpr_lam433
vuna_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_decExpr_lam433:
  push rbp
  mov rbp, rsp
  sub rsp, 48
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-24], rsi
  mov rax, [rip + rt_caf_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_noSpan]
  mov qword ptr [rbp-32], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-40], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rdx, [rbp-40]
  mov qword ptr [rdx], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rdx, [rbp-40]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_decExpr_lam432
vuna_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_decExpr_lam432:
  push rbp
  mov rbp, rsp
  sub rsp, 128
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-128], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  lea rax, [rip + vuna_static_vuna_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_decExpr_lam433_1]
  mov qword ptr [rbp-40], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-48], rax
  mov rdi, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rsi, rax
  mov qword ptr [rbp-48], 0
  call vuna_Base_x46_Data_x46_List_x46_map
  mov qword ptr [rbp-56], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-64], rax
  mov rdi, [rip + rt_caf_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_noSpan]
  call vuna_Vunac_x46_Frontend_x46_Ast_x46_detachedNodeRef
  mov qword ptr [rbp-72], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-80], rax
  mov rdx, rax
  mov qword ptr [rdx], 3
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov rdx, [rbp-80]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov rdx, [rbp-80]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov rdx, [rbp-80]
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  mov qword ptr [rbp-80], 0
  mov qword ptr [rbp-88], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-96], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-104], rax
  mov rax, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov rdx, [rbp-104]
  mov qword ptr [rdx], rax
  mov rax, [rbp-96]
  mov qword ptr [rbp-96], 0
  mov rdx, [rbp-104]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-104], 0
  mov qword ptr [rbp-112], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-120], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-112]
  mov qword ptr [rbp-112], 0
  mov rdx, [rbp-120]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_decExpr_lam431
vuna_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_decExpr_lam431:
  push rbp
  mov rbp, rsp
  sub rsp, 80
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-80], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  mov rax, [rbp-16]
  sub rax, 1
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-40], rax
  mov rax, rdx
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-48], rax
  mov rdi, [rbp-40]
  mov rsi, rax
  mov qword ptr [rbp-48], 0
  call vuna_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_decExpr
  mov qword ptr [rbp-56], rax
  call rt_alloc32
  mov qword ptr [rbp-64], rax
  lea rax, [rip + vuna_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_decExpr_lam432]
  mov rdx, [rbp-64]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-64]
  mov qword ptr [rdx+8], 2
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rdx, [rbp-64]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-72], rax
  mov rdi, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov rsi, rax
  mov qword ptr [rbp-72], 0
  call vuna_Vunac_x46_Base_x46_Encoding_x46_thenPair
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_decExpr_lam436
vuna_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_decExpr_lam436:
  push rbp
  mov rbp, rsp
  sub rsp, 96
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-96], 0
  mov qword ptr [rbp-16], rsi
  mov qword ptr [rbp-24], rdx
  mov rax, rsi
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-32], rax
  mov rdi, [rip + rt_caf_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_noSpan]
  call vuna_Vunac_x46_Frontend_x46_Ast_x46_detachedNodeRef
  mov qword ptr [rbp-40], rax
  call rt_alloc32
  mov qword ptr [rbp-48], rax
  mov rdx, rax
  mov qword ptr [rdx], 2
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rdx, [rbp-48]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rdx, [rbp-48]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-56], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-64], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov rdx, [rbp-72]
  mov qword ptr [rdx], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov rdx, [rbp-72]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-72], 0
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
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_decExpr_lam439
vuna_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_decExpr_lam439:
  push rbp
  mov rbp, rsp
  sub rsp, 96
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-96], 0
  mov qword ptr [rbp-16], rsi
  mov qword ptr [rbp-24], rdx
  mov rax, rsi
  mov qword ptr [rbp-32], rax
  mov rdi, [rip + rt_caf_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_noSpan]
  call vuna_Vunac_x46_Frontend_x46_Ast_x46_detachedNodeRef
  mov qword ptr [rbp-40], rax
  call rt_alloc32
  mov qword ptr [rbp-48], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-32]
  mov rdx, [rbp-48]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rdx, [rbp-48]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-56], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-64], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov rdx, [rbp-72]
  mov qword ptr [rdx], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov rdx, [rbp-72]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-72], 0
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
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_decExpr_lam442
vuna_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_decExpr_lam442:
  push rbp
  mov rbp, rsp
  sub rsp, 96
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-96], 0
  mov qword ptr [rbp-16], rsi
  mov qword ptr [rbp-24], rdx
  mov rax, rsi
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-32], rax
  mov rdi, [rip + rt_caf_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_noSpan]
  call vuna_Vunac_x46_Frontend_x46_Ast_x46_detachedNodeRef
  mov qword ptr [rbp-40], rax
  call rt_alloc32
  mov qword ptr [rbp-48], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rdx, [rbp-48]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rdx, [rbp-48]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-56], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-64], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov rdx, [rbp-72]
  mov qword ptr [rdx], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov rdx, [rbp-72]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-72], 0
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
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_decExpr_lam380
vuna_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_decExpr_lam380:
  push rbx
  push r12
  push rbp
  mov rbp, rsp
  sub rsp, 672
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-672], 0
  mov qword ptr [rbp-80], 0
  mov qword ptr [rbp-72], 0
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-16], 0
  mov rbx, [rdi+16]
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  mov rdi, [rip + rt_caf_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_exprTags]
  mov rsi, [rbp-24]
  call vuna_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_tagOfIndex
  mov qword ptr [rbp-48], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-56], rax
  cmp qword ptr [rbp-56], 1
  jne .L381
  mov rdx, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rdx, [rdx+8]
  mov r12, [rdx]
  cmp r12, 14
  jne .L383
  mov rax, rbx
  sub rax, 1
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-88], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-96], rax
  mov rdi, [rbp-88]
  mov rsi, rax
  mov qword ptr [rbp-96], 0
  call vuna_Vunac_x46_Base_x46_Encoding_x46_decStr
  mov qword ptr [rbp-104], rax
  lea rax, [rip + vuna_static_vuna_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_decExpr_lam385_2]
  mov qword ptr [rbp-112], rax
  mov rdi, [rbp-104]
  mov qword ptr [rbp-104], 0
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  pop r12
  pop rbx
  jmp vuna_Vunac_x46_Base_x46_Encoding_x46_thenPair
  .L383:
  cmp r12, 13
  jne .L386
  lea rax, [rip + vuna_static_vuna_gv_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_decInterpPart_2]
  mov qword ptr [rbp-120], rax
  mov rax, rbx
  sub rax, 1
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-128], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-136], rax
  mov rdi, [rbp-120]
  mov qword ptr [rbp-120], 0
  mov rsi, [rbp-128]
  mov rdx, rax
  mov qword ptr [rbp-136], 0
  call vuna_Vunac_x46_Base_x46_Encoding_x46_decList
  mov qword ptr [rbp-144], rax
  lea rax, [rip + vuna_static_vuna_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_decExpr_lam388_2]
  mov qword ptr [rbp-152], rax
  mov rdi, [rbp-144]
  mov qword ptr [rbp-144], 0
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  pop r12
  pop rbx
  jmp vuna_Vunac_x46_Base_x46_Encoding_x46_thenPair
  .L386:
  cmp r12, 12
  jne .L389
  lea rax, [rip + vuna_static_vuna_gv_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_decDoStmt_2]
  mov qword ptr [rbp-160], rax
  mov rax, rbx
  sub rax, 1
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-168], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-176], rax
  mov rdi, [rbp-160]
  mov qword ptr [rbp-160], 0
  mov rsi, [rbp-168]
  mov rdx, rax
  mov qword ptr [rbp-176], 0
  call vuna_Vunac_x46_Base_x46_Encoding_x46_decList
  mov qword ptr [rbp-184], rax
  lea rax, [rip + vuna_static_vuna_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_decExpr_lam391_2]
  mov qword ptr [rbp-192], rax
  mov rdi, [rbp-184]
  mov qword ptr [rbp-184], 0
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  pop r12
  pop rbx
  jmp vuna_Vunac_x46_Base_x46_Encoding_x46_thenPair
  .L389:
  cmp r12, 11
  jne .L392
  mov rax, rbx
  sub rax, 1
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-200], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-208], rax
  mov rdi, [rbp-200]
  mov rsi, rax
  mov qword ptr [rbp-208], 0
  call vuna_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_decExpr
  mov qword ptr [rbp-216], rax
  call rt_alloc32
  mov qword ptr [rbp-224], rax
  lea rax, [rip + vuna_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_decExpr_lam394]
  mov rdx, [rbp-224]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-224]
  mov qword ptr [rdx+8], 2
  mov rax, rbx
  mov rdx, [rbp-224]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-224], 0
  mov qword ptr [rbp-232], rax
  mov rdi, [rbp-216]
  mov qword ptr [rbp-216], 0
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  pop r12
  pop rbx
  jmp vuna_Vunac_x46_Base_x46_Encoding_x46_thenPair
  .L392:
  cmp r12, 10
  jne .L396
  mov rax, rbx
  sub rax, 1
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-240], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-248], rax
  mov rdi, [rbp-240]
  mov rsi, rax
  mov qword ptr [rbp-248], 0
  call vuna_Vunac_x46_Base_x46_Encoding_x46_decStr
  mov qword ptr [rbp-256], rax
  call rt_alloc32
  mov qword ptr [rbp-264], rax
  lea rax, [rip + vuna_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_decExpr_lam398]
  mov rdx, [rbp-264]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-264]
  mov qword ptr [rdx+8], 2
  mov rax, rbx
  mov rdx, [rbp-264]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-264], 0
  mov qword ptr [rbp-272], rax
  mov rdi, [rbp-256]
  mov qword ptr [rbp-256], 0
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  pop r12
  pop rbx
  jmp vuna_Vunac_x46_Base_x46_Encoding_x46_thenPair
  .L396:
  cmp r12, 9
  jne .L400
  mov rax, rbx
  sub rax, 1
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-280], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-288], rax
  mov rdi, [rbp-280]
  mov rsi, rax
  mov qword ptr [rbp-288], 0
  call vuna_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_decExpr
  mov qword ptr [rbp-296], rax
  call rt_alloc32
  mov qword ptr [rbp-304], rax
  lea rax, [rip + vuna_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_decExpr_lam402]
  mov rdx, [rbp-304]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-304]
  mov qword ptr [rdx+8], 2
  mov rax, rbx
  mov rdx, [rbp-304]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-304], 0
  mov qword ptr [rbp-312], rax
  mov rdi, [rbp-296]
  mov qword ptr [rbp-296], 0
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  pop r12
  pop rbx
  jmp vuna_Vunac_x46_Base_x46_Encoding_x46_thenPair
  .L400:
  cmp r12, 8
  jne .L404
  mov rax, rbx
  sub rax, 1
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-320], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-328], rax
  mov rdi, [rbp-320]
  mov rsi, rax
  mov qword ptr [rbp-328], 0
  call vuna_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_decExpr
  mov qword ptr [rbp-336], rax
  call rt_alloc32
  mov qword ptr [rbp-344], rax
  lea rax, [rip + vuna_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_decExpr_lam406]
  mov rdx, [rbp-344]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-344]
  mov qword ptr [rdx+8], 2
  mov rax, rbx
  mov rdx, [rbp-344]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-344], 0
  mov qword ptr [rbp-352], rax
  mov rdi, [rbp-336]
  mov qword ptr [rbp-336], 0
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  pop r12
  pop rbx
  jmp vuna_Vunac_x46_Base_x46_Encoding_x46_thenPair
  .L404:
  cmp r12, 7
  jne .L409
  mov rax, rbx
  sub rax, 1
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-360], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-368], rax
  mov rdi, [rbp-360]
  mov rsi, rax
  mov qword ptr [rbp-368], 0
  call vuna_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_decExpr
  mov qword ptr [rbp-376], rax
  call rt_alloc32
  mov qword ptr [rbp-384], rax
  lea rax, [rip + vuna_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_decExpr_lam411]
  mov rdx, [rbp-384]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-384]
  mov qword ptr [rdx+8], 2
  mov rax, rbx
  mov rdx, [rbp-384]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-384], 0
  mov qword ptr [rbp-392], rax
  mov rdi, [rbp-376]
  mov qword ptr [rbp-376], 0
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  pop r12
  pop rbx
  jmp vuna_Vunac_x46_Base_x46_Encoding_x46_thenPair
  .L409:
  cmp r12, 6
  jne .L413
  lea rax, [rip + vuna_static_vuna_gv_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_decBinding_2]
  mov qword ptr [rbp-400], rax
  mov rax, rbx
  sub rax, 1
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-408], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-416], rax
  mov rdi, [rbp-400]
  mov qword ptr [rbp-400], 0
  mov rsi, [rbp-408]
  mov rdx, rax
  mov qword ptr [rbp-416], 0
  call vuna_Vunac_x46_Base_x46_Encoding_x46_decList
  mov qword ptr [rbp-424], rax
  call rt_alloc32
  mov qword ptr [rbp-432], rax
  lea rax, [rip + vuna_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_decExpr_lam415]
  mov rdx, [rbp-432]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-432]
  mov qword ptr [rdx+8], 2
  mov rax, rbx
  mov rdx, [rbp-432]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-432], 0
  mov qword ptr [rbp-440], rax
  mov rdi, [rbp-424]
  mov qword ptr [rbp-424], 0
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  pop r12
  pop rbx
  jmp vuna_Vunac_x46_Base_x46_Encoding_x46_thenPair
  .L413:
  cmp r12, 5
  jne .L418
  mov rax, rbx
  sub rax, 1
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-448], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-456], rax
  mov rdi, [rbp-448]
  mov rsi, rax
  mov qword ptr [rbp-456], 0
  call vuna_Vunac_x46_Base_x46_Encoding_x46_decStr
  mov qword ptr [rbp-464], rax
  call rt_alloc32
  mov qword ptr [rbp-472], rax
  lea rax, [rip + vuna_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_decExpr_lam420]
  mov rdx, [rbp-472]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-472]
  mov qword ptr [rdx+8], 2
  mov rax, rbx
  mov rdx, [rbp-472]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-472], 0
  mov qword ptr [rbp-480], rax
  mov rdi, [rbp-464]
  mov qword ptr [rbp-464], 0
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  pop r12
  pop rbx
  jmp vuna_Vunac_x46_Base_x46_Encoding_x46_thenPair
  .L418:
  cmp r12, 4
  jne .L425
  mov rax, rbx
  sub rax, 1
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-488], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-496], rax
  mov rdi, [rbp-488]
  mov rsi, rax
  mov qword ptr [rbp-496], 0
  call vuna_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_decExpr
  mov qword ptr [rbp-504], rax
  call rt_alloc32
  mov qword ptr [rbp-512], rax
  lea rax, [rip + vuna_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_decExpr_lam427]
  mov rdx, [rbp-512]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-512]
  mov qword ptr [rdx+8], 2
  mov rax, rbx
  mov rdx, [rbp-512]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-512], 0
  mov qword ptr [rbp-520], rax
  mov rdi, [rbp-504]
  mov qword ptr [rbp-504], 0
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  pop r12
  pop rbx
  jmp vuna_Vunac_x46_Base_x46_Encoding_x46_thenPair
  .L425:
  cmp r12, 3
  jne .L429
  lea rax, [rip + vuna_static_vuna_gv_Vunac_x46_Base_x46_Encoding_x46_decStr_2]
  mov qword ptr [rbp-528], rax
  mov rax, rbx
  sub rax, 1
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-536], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-544], rax
  mov rdi, [rbp-528]
  mov qword ptr [rbp-528], 0
  mov rsi, [rbp-536]
  mov rdx, rax
  mov qword ptr [rbp-544], 0
  call vuna_Vunac_x46_Base_x46_Encoding_x46_decList
  mov qword ptr [rbp-552], rax
  call rt_alloc32
  mov qword ptr [rbp-560], rax
  lea rax, [rip + vuna_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_decExpr_lam431]
  mov rdx, [rbp-560]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-560]
  mov qword ptr [rdx+8], 2
  mov rax, rbx
  mov rdx, [rbp-560]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-560], 0
  mov qword ptr [rbp-568], rax
  mov rdi, [rbp-552]
  mov qword ptr [rbp-552], 0
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  pop r12
  pop rbx
  jmp vuna_Vunac_x46_Base_x46_Encoding_x46_thenPair
  .L429:
  cmp r12, 2
  jne .L434
  mov rax, rbx
  sub rax, 1
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-576], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-584], rax
  mov rdi, [rbp-576]
  mov rsi, rax
  mov qword ptr [rbp-584], 0
  call vuna_Vunac_x46_Base_x46_Encoding_x46_decStr
  mov qword ptr [rbp-592], rax
  lea rax, [rip + vuna_static_vuna_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_decExpr_lam436_2]
  mov qword ptr [rbp-600], rax
  mov rdi, [rbp-592]
  mov qword ptr [rbp-592], 0
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  pop r12
  pop rbx
  jmp vuna_Vunac_x46_Base_x46_Encoding_x46_thenPair
  .L434:
  cmp r12, 1
  jne .L437
  mov rax, rbx
  sub rax, 1
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-608], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-616], rax
  mov rdi, [rbp-608]
  mov rsi, rax
  mov qword ptr [rbp-616], 0
  call vuna_Vunac_x46_Base_x46_Encoding_x46_decInt
  mov qword ptr [rbp-624], rax
  lea rax, [rip + vuna_static_vuna_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_decExpr_lam439_2]
  mov qword ptr [rbp-632], rax
  mov rdi, [rbp-624]
  mov qword ptr [rbp-624], 0
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  pop r12
  pop rbx
  jmp vuna_Vunac_x46_Base_x46_Encoding_x46_thenPair
  .L437:
  test r12, r12
  jne .L440
  mov rax, rbx
  sub rax, 1
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-640], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-648], rax
  mov rdi, [rbp-640]
  mov rsi, rax
  mov qword ptr [rbp-648], 0
  call vuna_Vunac_x46_Base_x46_Encoding_x46_decStr
  mov qword ptr [rbp-656], rax
  lea rax, [rip + vuna_static_vuna_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_decExpr_lam442_2]
  mov qword ptr [rbp-664], rax
  mov rdi, [rbp-656]
  mov qword ptr [rbp-656], 0
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  pop r12
  pop rbx
  jmp vuna_Vunac_x46_Base_x46_Encoding_x46_thenPair
  .L440:
  call rt_trap_impossible
  .L441:
  .L438:
  .L435:
  .L430:
  .L426:
  .L419:
  .L414:
  .L410:
  .L405:
  .L401:
  .L397:
  .L393:
  .L390:
  .L387:
  .L384:
  jmp .L382
  .L381:
  cmp qword ptr [rbp-56], 0
  jne .L443
  lea rax, [rip + rt_zero_ctor]
  jmp .L444
  .L443:
  call rt_trap_impossible
  .L444:
  .L382:
  mov rsp, rbp
  pop rbp
  pop r12
  pop rbx
  ret
.globl vuna_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_decExpr
vuna_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_decExpr:
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 48
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], 0
  mov rbx, rdi
  mov qword ptr [rbp-24], rsi
  .L377:
  test rbx, rbx
  jg .L378
  .L377x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L379
  .L378:
  mov rdi, rbx
  mov rsi, [rbp-24]
  mov qword ptr [rbp-24], 0
  call vuna_Vunac_x46_Base_x46_Encoding_x46_decTag
  mov qword ptr [rbp-32], rax
  call rt_alloc32
  mov qword ptr [rbp-40], rax
  lea rax, [rip + vuna_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_decExpr_lam380]
  mov rdx, [rbp-40]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-40]
  mov qword ptr [rdx+8], 2
  mov rax, rbx
  mov rdx, [rbp-40]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-48], rax
  mov rdi, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Vunac_x46_Base_x46_Encoding_x46_thenPair
  .L379:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_decBinding_lam457
vuna_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_decBinding_lam457:
  push rbp
  mov rbp, rsp
  sub rsp, 176
  mov qword ptr [rbp-8], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov rax, [rdi+24]
  mov qword ptr [rbp-24], rax
  mov rax, [rdi+32]
  mov qword ptr [rbp-32], rax
  mov qword ptr [rbp-40], rsi
  mov qword ptr [rbp-48], rdx
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-56], rax
  mov rax, rsi
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-64], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-80], rax
  mov rax, [rip + rt_caf_Vunac_x46_Frontend_x46_Ast_x46_noNodeRef]
  mov qword ptr [rbp-88], rax
  call rt_alloc32
  mov qword ptr [rbp-96], rax
  mov rax, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov rdx, [rbp-96]
  mov qword ptr [rdx], rax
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
  mov qword ptr [rbp-120], rax
  mov rax, [rip + rt_caf_Vunac_x46_Frontend_x46_Ast_x46_noNodeRef]
  mov qword ptr [rbp-128], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-136], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov rdx, [rbp-136]
  mov qword ptr [rdx], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov rdx, [rbp-136]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-120]
  mov qword ptr [rbp-120], 0
  mov rdx, [rbp-136]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-128]
  mov qword ptr [rbp-128], 0
  mov rdx, [rbp-136]
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  mov qword ptr [rbp-136], 0
  mov qword ptr [rbp-144], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-152], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-160], rax
  mov rax, [rbp-144]
  mov qword ptr [rbp-144], 0
  mov rdx, [rbp-160]
  mov qword ptr [rdx], rax
  mov rax, [rbp-152]
  mov qword ptr [rbp-152], 0
  mov rdx, [rbp-160]
  mov qword ptr [rdx+8], rax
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
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_decBinding_lam456
vuna_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_decBinding_lam456:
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
  mov qword ptr [rbp-40], rsi
  mov qword ptr [rbp-48], rdx
  mov rax, [rbp-16]
  sub rax, 1
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-56], rax
  mov rax, rdx
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-64], rax
  mov rdi, [rbp-56]
  mov rsi, rax
  mov qword ptr [rbp-64], 0
  call vuna_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_decBindingValue
  mov qword ptr [rbp-72], rax
  mov rdi, 40
  call rt_alloc_fast
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-80], rax
  lea rax, [rip + vuna_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_decBinding_lam457]
  mov rdx, [rbp-80]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-80]
  mov qword ptr [rdx+8], 2
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rdx, [rbp-80]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rdx, [rbp-80]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rdx, [rbp-80]
  mov qword ptr [rdx+32], rax
  mov rax, rdx
  mov qword ptr [rbp-80], 0
  mov qword ptr [rbp-88], rax
  mov rdi, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov rsi, rax
  mov qword ptr [rbp-88], 0
  call vuna_Vunac_x46_Base_x46_Encoding_x46_thenPair
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_decBinding_lam455
vuna_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_decBinding_lam455:
  push rbp
  mov rbp, rsp
  sub rsp, 80
  mov qword ptr [rbp-8], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov rax, [rdi+24]
  mov qword ptr [rbp-24], rax
  mov qword ptr [rbp-32], rsi
  mov qword ptr [rbp-40], rdx
  mov rax, [rbp-16]
  sub rax, 1
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-48], rax
  mov rax, rdx
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-56], rax
  mov rdi, [rbp-48]
  mov rsi, rax
  mov qword ptr [rbp-56], 0
  call vuna_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_decExpr
  mov qword ptr [rbp-64], rax
  mov rdi, 40
  call rt_alloc_fast
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-72], rax
  lea rax, [rip + vuna_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_decBinding_lam456]
  mov rdx, [rbp-72]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-72]
  mov qword ptr [rdx+8], 2
  mov rax, [rbp-16]
  mov rdx, [rbp-72]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rdx, [rbp-72]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rdx, [rbp-72]
  mov qword ptr [rdx+32], rax
  mov rax, rdx
  mov qword ptr [rbp-72], 0
  mov qword ptr [rbp-80], rax
  mov rdi, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov rsi, rax
  mov qword ptr [rbp-80], 0
  call vuna_Vunac_x46_Base_x46_Encoding_x46_thenPair
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_decBinding_lam460
vuna_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_decBinding_lam460:
  push rbp
  mov rbp, rsp
  sub rsp, 112
  mov qword ptr [rbp-8], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-40], rax
  mov rax, rsi
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-48], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-56], rax
  mov rax, [rip + rt_caf_Vunac_x46_Frontend_x46_Ast_x46_noNodeRef]
  mov qword ptr [rbp-64], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rdx, [rbp-72]
  mov qword ptr [rdx], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rdx, [rbp-72]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov rdx, [rbp-72]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov rdx, [rbp-72]
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  mov qword ptr [rbp-72], 0
  mov qword ptr [rbp-80], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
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
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_decBinding_lam450
vuna_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_decBinding_lam450:
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 176
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-176], 0
  mov qword ptr [rbp-80], 0
  mov qword ptr [rbp-72], 0
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-16], 0
  mov rbx, [rdi+16]
  mov rax, [rdi+24]
  mov qword ptr [rbp-24], rax
  mov qword ptr [rbp-32], rsi
  mov qword ptr [rbp-40], rdx
  mov rdi, [rip + rt_caf_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_bindSigTags]
  mov rsi, [rbp-32]
  call vuna_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_tagOfIndex
  mov qword ptr [rbp-56], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-64], rax
  cmp qword ptr [rbp-64], 1
  jne .L451
  mov rdx, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov rdx, [rdx+8]
  mov rax, [rdx]
  mov qword ptr [rbp-88], rax
  cmp qword ptr [rbp-88], 1
  jne .L453
  mov rax, rbx
  sub rax, 1
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-96], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-104], rax
  mov rdi, [rbp-96]
  mov rsi, rax
  mov qword ptr [rbp-104], 0
  call vuna_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_decExprList
  mov qword ptr [rbp-112], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-120], rax
  lea rax, [rip + vuna_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_decBinding_lam455]
  mov rdx, [rbp-120]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-120]
  mov qword ptr [rdx+8], 2
  mov rax, rbx
  mov rdx, [rbp-120]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rdx, [rbp-120]
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  mov qword ptr [rbp-120], 0
  mov qword ptr [rbp-128], rax
  mov rdi, [rbp-112]
  mov qword ptr [rbp-112], 0
  mov rsi, rax
  mov qword ptr [rbp-128], 0
  call vuna_Vunac_x46_Base_x46_Encoding_x46_thenPair
  jmp .L454
  .L453:
  cmp qword ptr [rbp-88], 0
  jne .L458
  mov rax, rbx
  sub rax, 1
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-136], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-144], rax
  mov rdi, [rbp-136]
  mov rsi, rax
  mov qword ptr [rbp-144], 0
  call vuna_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_decBindingValue
  mov qword ptr [rbp-152], rax
  call rt_alloc32
  mov qword ptr [rbp-160], rax
  lea rax, [rip + vuna_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_decBinding_lam460]
  mov rdx, [rbp-160]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-160]
  mov qword ptr [rdx+8], 2
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rdx, [rbp-160]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-160], 0
  mov qword ptr [rbp-168], rax
  mov rdi, [rbp-152]
  mov qword ptr [rbp-152], 0
  mov rsi, rax
  mov qword ptr [rbp-168], 0
  call vuna_Vunac_x46_Base_x46_Encoding_x46_thenPair
  jmp .L459
  .L458:
  call rt_trap_impossible
  .L459:
  .L454:
  jmp .L452
  .L451:
  cmp qword ptr [rbp-64], 0
  jne .L461
  lea rax, [rip + rt_zero_ctor]
  jmp .L462
  .L461:
  call rt_trap_impossible
  .L462:
  .L452:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_decBinding
vuna_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_decBinding:
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 128
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-128], 0
  mov qword ptr [rbp-72], 0
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-16], 0
  mov rbx, rdi
  mov qword ptr [rbp-24], rsi
  .L445:
  test rbx, rbx
  jg .L446
  .L445x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L447
  .L446:
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-32], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-40], rax
  mov rdi, [rbp-32]
  mov rsi, rax
  mov qword ptr [rbp-40], 0
  call vuna_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_decPat
  mov qword ptr [rbp-56], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-64], rax
  cmp qword ptr [rbp-64], 1
  jne .L448
  mov rdx, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-80], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-88], rax
  mov rdx, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-96], rax
  mov rdi, rbx
  mov rsi, rax
  mov qword ptr [rbp-96], 0
  call vuna_Vunac_x46_Base_x46_Encoding_x46_decTag
  mov qword ptr [rbp-104], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-112], rax
  lea rax, [rip + vuna_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_decBinding_lam450]
  mov rdx, [rbp-112]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-112]
  mov qword ptr [rdx+8], 2
  mov rax, rbx
  mov rdx, [rbp-112]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov rdx, [rbp-112]
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  mov qword ptr [rbp-112], 0
  mov qword ptr [rbp-120], rax
  mov rdi, [rbp-104]
  mov qword ptr [rbp-104], 0
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Vunac_x46_Base_x46_Encoding_x46_thenPair
  .L448:
  cmp qword ptr [rbp-64], 0
  jne .L463
  .L448x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L464
  .L463:
  call rt_trap_impossible
  .L464:
  .L449:
  .L447:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_gv_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_decClause
vuna_gv_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_decClause:
  mov rdi, rsi
  mov rsi, rdx
  jmp vuna_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_decClause
.globl vuna_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_decBindingValue_lam473
vuna_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_decBindingValue_lam473:
  push rbp
  mov rbp, rsp
  sub rsp, 80
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rsi
  mov qword ptr [rbp-24], rdx
  mov rax, rsi
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-32], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-40], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rdx, [rbp-40]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-48], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-56], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-64], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rdx, [rbp-64]
  mov qword ptr [rdx], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov rdx, [rbp-64]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-72], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-80], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov rdx, [rbp-80]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_decBindingValue_lam476
vuna_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_decBindingValue_lam476:
  push rbp
  mov rbp, rsp
  sub rsp, 80
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rsi
  mov qword ptr [rbp-24], rdx
  mov rax, rsi
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-32], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-40], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rdx, [rbp-40]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-48], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-56], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-64], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rdx, [rbp-64]
  mov qword ptr [rdx], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov rdx, [rbp-64]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-72], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-80], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov rdx, [rbp-80]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_decBindingValue_lam468
vuna_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_decBindingValue_lam468:
  push rbp
  mov rbp, rsp
  sub rsp, 160
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-160], 0
  mov qword ptr [rbp-72], 0
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-40], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  mov rdi, [rip + rt_caf_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_bindingValueTags]
  mov rsi, [rbp-24]
  call vuna_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_tagOfIndex
  mov qword ptr [rbp-48], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-56], rax
  cmp qword ptr [rbp-56], 1
  jne .L469
  mov rdx, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rdx, [rdx+8]
  mov rax, [rdx]
  mov qword ptr [rbp-80], rax
  cmp qword ptr [rbp-80], 1
  jne .L471
  lea rax, [rip + vuna_static_vuna_gv_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_decClause_2]
  mov qword ptr [rbp-88], rax
  mov rax, [rbp-16]
  sub rax, 1
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-96], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-104], rax
  mov rdi, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov rsi, [rbp-96]
  mov rdx, rax
  mov qword ptr [rbp-104], 0
  call vuna_Vunac_x46_Base_x46_Encoding_x46_decList
  mov qword ptr [rbp-112], rax
  lea rax, [rip + vuna_static_vuna_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_decBindingValue_lam473_2]
  mov qword ptr [rbp-120], rax
  mov rdi, [rbp-112]
  mov qword ptr [rbp-112], 0
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vunac_x46_Base_x46_Encoding_x46_thenPair
  .L471:
  cmp qword ptr [rbp-80], 0
  jne .L474
  mov rax, [rbp-16]
  sub rax, 1
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-128], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-136], rax
  mov rdi, [rbp-128]
  mov rsi, rax
  mov qword ptr [rbp-136], 0
  call vuna_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_decExpr
  mov qword ptr [rbp-144], rax
  lea rax, [rip + vuna_static_vuna_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_decBindingValue_lam476_2]
  mov qword ptr [rbp-152], rax
  mov rdi, [rbp-144]
  mov qword ptr [rbp-144], 0
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vunac_x46_Base_x46_Encoding_x46_thenPair
  .L474:
  call rt_trap_impossible
  .L475:
  .L472:
  jmp .L470
  .L469:
  cmp qword ptr [rbp-56], 0
  jne .L477
  lea rax, [rip + rt_zero_ctor]
  jmp .L478
  .L477:
  call rt_trap_impossible
  .L478:
  .L470:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_decBindingValue
vuna_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_decBindingValue:
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 48
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], 0
  mov rbx, rdi
  mov qword ptr [rbp-24], rsi
  .L465:
  test rbx, rbx
  jg .L466
  .L465x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L467
  .L466:
  mov rdi, rbx
  mov rsi, [rbp-24]
  mov qword ptr [rbp-24], 0
  call vuna_Vunac_x46_Base_x46_Encoding_x46_decTag
  mov qword ptr [rbp-32], rax
  call rt_alloc32
  mov qword ptr [rbp-40], rax
  lea rax, [rip + vuna_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_decBindingValue_lam468]
  mov rdx, [rbp-40]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-40]
  mov qword ptr [rdx+8], 2
  mov rax, rbx
  mov rdx, [rbp-40]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-48], rax
  mov rdi, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Vunac_x46_Base_x46_Encoding_x46_thenPair
  .L467:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_decAlt
vuna_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_decAlt:
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 240
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-144], 0
  mov qword ptr [rbp-120], 0
  mov qword ptr [rbp-72], 0
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-16], 0
  mov rbx, rdi
  mov qword ptr [rbp-24], rsi
  .L479:
  test rbx, rbx
  jg .L480
  .L479x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L481
  .L480:
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-32], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-40], rax
  mov rdi, [rbp-32]
  mov rsi, rax
  mov qword ptr [rbp-40], 0
  call vuna_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_decPat
  mov qword ptr [rbp-56], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-64], rax
  cmp qword ptr [rbp-64], 1
  jne .L482
  mov rdx, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-80], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-88], rax
  mov rdx, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-96], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-104], rax
  mov rax, [rbp-96]
  mov qword ptr [rbp-96], 0
  mov qword ptr [rbp-112], rax
  mov rdi, [rbp-104]
  mov rsi, rax
  mov qword ptr [rbp-112], 0
  call vuna_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_decExpr
  mov qword ptr [rbp-128], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-136], rax
  cmp qword ptr [rbp-136], 1
  jne .L484
  mov rdx, [rbp-128]
  mov qword ptr [rbp-128], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-152], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-160], rax
  mov rdx, [rbp-152]
  mov qword ptr [rbp-152], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-168], rax
  mov rax, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov qword ptr [rbp-176], rax
  mov rax, [rbp-160]
  mov qword ptr [rbp-160], 0
  mov qword ptr [rbp-184], rax
  mov rax, [rip + rt_caf_Vunac_x46_Frontend_x46_Ast_x46_noNodeRef]
  mov qword ptr [rbp-192], rax
  call rt_alloc32
  mov qword ptr [rbp-200], rax
  mov rax, [rbp-176]
  mov qword ptr [rbp-176], 0
  mov rdx, [rbp-200]
  mov qword ptr [rdx], rax
  mov rax, [rbp-184]
  mov qword ptr [rbp-184], 0
  mov rdx, [rbp-200]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-192]
  mov qword ptr [rbp-192], 0
  mov rdx, [rbp-200]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-200], 0
  mov qword ptr [rbp-208], rax
  mov rax, [rbp-168]
  mov qword ptr [rbp-168], 0
  mov qword ptr [rbp-216], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-224], rax
  mov rax, [rbp-208]
  mov qword ptr [rbp-208], 0
  mov rdx, [rbp-224]
  mov qword ptr [rdx], rax
  mov rax, [rbp-216]
  mov qword ptr [rbp-216], 0
  mov rdx, [rbp-224]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-224], 0
  mov qword ptr [rbp-232], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-240], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-232]
  mov qword ptr [rbp-232], 0
  mov rdx, [rbp-240]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-240], 0
  jmp .L485
  .L484:
  cmp qword ptr [rbp-136], 0
  jne .L486
  .L484x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L487
  .L486:
  call rt_trap_impossible
  .L487:
  .L485:
  jmp .L483
  .L482:
  cmp qword ptr [rbp-64], 0
  jne .L488
  .L482x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L489
  .L488:
  call rt_trap_impossible
  .L489:
  .L483:
  .L481:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_decClause
vuna_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_decClause:
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 256
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-256], 0
  mov qword ptr [rbp-144], 0
  mov qword ptr [rbp-120], 0
  mov qword ptr [rbp-72], 0
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-16], 0
  mov rbx, rdi
  mov qword ptr [rbp-24], rsi
  .L490:
  test rbx, rbx
  jg .L491
  .L490x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L492
  .L491:
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-32], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-40], rax
  mov rdi, [rbp-32]
  mov rsi, rax
  mov qword ptr [rbp-40], 0
  call vuna_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_decPatList
  mov qword ptr [rbp-56], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-64], rax
  cmp qword ptr [rbp-64], 1
  jne .L493
  mov rdx, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-80], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-88], rax
  mov rdx, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-96], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-104], rax
  mov rax, [rbp-96]
  mov qword ptr [rbp-96], 0
  mov qword ptr [rbp-112], rax
  mov rdi, [rbp-104]
  mov rsi, rax
  mov qword ptr [rbp-112], 0
  call vuna_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_decExpr
  mov qword ptr [rbp-128], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-136], rax
  cmp qword ptr [rbp-136], 1
  jne .L495
  mov rdx, [rbp-128]
  mov qword ptr [rbp-128], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-152], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-160], rax
  mov rdx, [rbp-152]
  mov qword ptr [rbp-152], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-168], rax
  mov rax, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov qword ptr [rbp-176], rax
  mov rax, [rbp-160]
  mov qword ptr [rbp-160], 0
  mov qword ptr [rbp-184], rax
  mov rax, [rip + rt_caf_Vunac_x46_Frontend_x46_Ast_x46_noNodeRef]
  mov qword ptr [rbp-192], rax
  mov rax, [rip + rt_caf_Vunac_x46_Frontend_x46_Ast_x46_noNodeRef]
  mov qword ptr [rbp-200], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-208], rax
  mov rax, [rbp-176]
  mov qword ptr [rbp-176], 0
  mov rdx, [rbp-208]
  mov qword ptr [rdx], rax
  mov rax, [rbp-184]
  mov qword ptr [rbp-184], 0
  mov rdx, [rbp-208]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-192]
  mov qword ptr [rbp-192], 0
  mov rdx, [rbp-208]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-200]
  mov qword ptr [rbp-200], 0
  mov rdx, [rbp-208]
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  mov qword ptr [rbp-208], 0
  mov qword ptr [rbp-216], rax
  mov rax, [rbp-168]
  mov qword ptr [rbp-168], 0
  mov qword ptr [rbp-224], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-232], rax
  mov rax, [rbp-216]
  mov qword ptr [rbp-216], 0
  mov rdx, [rbp-232]
  mov qword ptr [rdx], rax
  mov rax, [rbp-224]
  mov qword ptr [rbp-224], 0
  mov rdx, [rbp-232]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-232], 0
  mov qword ptr [rbp-240], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-248], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-240]
  mov qword ptr [rbp-240], 0
  mov rdx, [rbp-248]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-248], 0
  jmp .L496
  .L495:
  cmp qword ptr [rbp-136], 0
  jne .L497
  .L495x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L498
  .L497:
  call rt_trap_impossible
  .L498:
  .L496:
  jmp .L494
  .L493:
  cmp qword ptr [rbp-64], 0
  jne .L499
  .L493x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L500
  .L499:
  call rt_trap_impossible
  .L500:
  .L494:
  .L492:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_decStrExpr
vuna_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_decStrExpr:
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 240
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-240], 0
  mov qword ptr [rbp-144], 0
  mov qword ptr [rbp-120], 0
  mov qword ptr [rbp-72], 0
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-16], 0
  mov rbx, rdi
  mov qword ptr [rbp-24], rsi
  .L501:
  test rbx, rbx
  jg .L502
  .L501x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L503
  .L502:
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-32], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-40], rax
  mov rdi, [rbp-32]
  mov rsi, rax
  mov qword ptr [rbp-40], 0
  call vuna_Vunac_x46_Base_x46_Encoding_x46_decStr
  mov qword ptr [rbp-56], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-64], rax
  cmp qword ptr [rbp-64], 1
  jne .L504
  mov rdx, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-80], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-88], rax
  mov rdx, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-96], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-104], rax
  mov rax, [rbp-96]
  mov qword ptr [rbp-96], 0
  mov qword ptr [rbp-112], rax
  mov rdi, [rbp-104]
  mov rsi, rax
  mov qword ptr [rbp-112], 0
  call vuna_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_decExpr
  mov qword ptr [rbp-128], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-136], rax
  cmp qword ptr [rbp-136], 1
  jne .L506
  mov rdx, [rbp-128]
  mov qword ptr [rbp-128], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-152], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-160], rax
  mov rdx, [rbp-152]
  mov qword ptr [rbp-152], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-168], rax
  mov rax, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov qword ptr [rbp-176], rax
  mov rax, [rbp-160]
  mov qword ptr [rbp-160], 0
  mov qword ptr [rbp-184], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-192], rax
  mov rax, [rbp-176]
  mov qword ptr [rbp-176], 0
  mov rdx, [rbp-192]
  mov qword ptr [rdx], rax
  mov rax, [rbp-184]
  mov qword ptr [rbp-184], 0
  mov rdx, [rbp-192]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-192], 0
  mov qword ptr [rbp-200], rax
  mov rax, [rbp-168]
  mov qword ptr [rbp-168], 0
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
  mov rdx, [rbp-216]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-216], 0
  mov qword ptr [rbp-224], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-232], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-224]
  mov qword ptr [rbp-224], 0
  mov rdx, [rbp-232]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-232], 0
  jmp .L507
  .L506:
  cmp qword ptr [rbp-136], 0
  jne .L508
  .L506x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L509
  .L508:
  call rt_trap_impossible
  .L509:
  .L507:
  jmp .L505
  .L504:
  cmp qword ptr [rbp-64], 0
  jne .L510
  .L504x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L511
  .L510:
  call rt_trap_impossible
  .L511:
  .L505:
  .L503:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_decExprList
vuna_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_decExprList:
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 112
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-16], 0
  mov rbx, rdi
  mov qword ptr [rbp-24], rsi
  .L512:
  test rbx, rbx
  jg .L513
  .L512x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L514
  .L513:
  mov rdi, rbx
  mov rsi, [rbp-24]
  mov qword ptr [rbp-24], 0
  call vuna_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_decListHead
  mov qword ptr [rbp-40], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-48], rax
  cmp qword ptr [rbp-48], 1
  jne .L515
  mov rdx, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-64], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-72], rax
  mov rdx, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-80], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-88], rax
  mov rax, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov qword ptr [rbp-96], rax
  mov rax, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov qword ptr [rbp-104], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-112], rax
  mov rdi, [rbp-88]
  mov rsi, [rbp-96]
  mov qword ptr [rbp-96], 0
  mov rdx, [rbp-104]
  mov qword ptr [rbp-104], 0
  mov rcx, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_decExprListItems
  .L515:
  cmp qword ptr [rbp-48], 0
  jne .L517
  .L515x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L518
  .L517:
  call rt_trap_impossible
  .L518:
  .L516:
  .L514:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_decExprListItems
vuna_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_decExprListItems:
  push rbx
  push r12
  push rbp
  mov rbp, rsp
  sub rsp, 176
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-128], 0
  mov qword ptr [rbp-104], 0
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-16], 0
  mov rbx, rdi
  mov r12, rsi
  mov qword ptr [rbp-32], rdx
  mov qword ptr [rbp-40], rcx
  .L519:
  test rbx, rbx
  jg .L520
  .L519x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L521
  .L520:
  test r12, r12
  jg .L522
  .L520x:
  mov rdi, [rbp-40]
  mov qword ptr [rbp-40], 0
  call vuna_Base_x46_Data_x46_List_x46_reverse
  mov qword ptr [rbp-48], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-56], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-64], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rdx, [rbp-64]
  mov qword ptr [rdx], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov rdx, [rbp-64]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-72], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-80], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov rdx, [rbp-80]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-80], 0
  jmp .L523
  .L522:
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-88], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-96], rax
  mov rdi, [rbp-88]
  mov rsi, rax
  call vuna_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_decExpr
  mov qword ptr [rbp-112], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-120], rax
  cmp qword ptr [rbp-120], 1
  jne .L524
  mov rdx, [rbp-112]
  mov qword ptr [rbp-112], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-136], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-144], rax
  mov rdx, [rbp-136]
  mov rax, [rdx+8]
  mov qword ptr [rbp-152], rax
  sub rbx, 1
  sub r12, 1
  mov rax, [rbp-152]
  mov qword ptr [rbp-32], rax
  mov rax, [rbp-144]
  mov qword ptr [rbp-160], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-168], rax
  call rt_alloc32
  mov qword ptr [rbp-176], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-160]
  mov rdx, [rbp-176]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-168]
  mov rdx, [rbp-176]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-40], rdx
  jmp .L519
  .L524:
  cmp qword ptr [rbp-120], 0
  jne .L526
  .L524x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L527
  .L526:
  call rt_trap_impossible
  .L527:
  .L525:
  .L523:
  .L521:
  mov rsp, rbp
  pop rbp
  pop r12
  pop rbx
  ret
.globl vuna_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_decCtor
vuna_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_decCtor:
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 384
  mov qword ptr [rbp-8], 0
  mov rbx, rdi
  mov qword ptr [rbp-24], rsi
  .L528:
  test rbx, rbx
  jg .L529
  .L528x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L530
  .L529:
  mov rdi, rbx
  mov rsi, [rbp-24]
  call vuna_Vunac_x46_Base_x46_Encoding_x46_decTag
  mov qword ptr [rbp-40], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-48], rax
  cmp qword ptr [rbp-48], 1
  jne .L531
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov qword ptr [rbp-64], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-72], rax
  mov rdx, [rbp-64]
  mov rax, [rdx+8]
  mov qword ptr [rbp-80], rax
  mov rax, [rbp-72]
  test rax, rax
  jne .L533
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-88], rax
  mov rax, [rbp-80]
  mov qword ptr [rbp-96], rax
  mov rdi, [rbp-88]
  mov rsi, rax
  call vuna_Vunac_x46_Base_x46_Encoding_x46_decStr
  mov qword ptr [rbp-112], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-120], rax
  cmp qword ptr [rbp-120], 1
  jne .L535
  mov rdx, [rbp-112]
  mov rax, [rdx+8]
  mov qword ptr [rbp-136], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-144], rax
  mov rdx, [rbp-136]
  mov rax, [rdx+8]
  mov qword ptr [rbp-152], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-160], rax
  mov rax, [rbp-152]
  mov qword ptr [rbp-168], rax
  mov rdi, [rbp-160]
  mov rsi, rax
  call vuna_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_decExpr
  mov qword ptr [rbp-184], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-192], rax
  cmp qword ptr [rbp-192], 1
  jne .L537
  mov rdx, [rbp-184]
  mov rax, [rdx+8]
  mov qword ptr [rbp-208], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-216], rax
  mov rdx, [rbp-208]
  mov rax, [rdx+8]
  mov qword ptr [rbp-224], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-232], rax
  mov rax, [rbp-224]
  mov qword ptr [rbp-240], rax
  mov rdi, [rbp-232]
  mov rsi, rax
  call vuna_Vunac_x46_Base_x46_Encoding_x46_decInt
  mov qword ptr [rbp-256], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-264], rax
  cmp qword ptr [rbp-264], 1
  jne .L539
  mov rdx, [rbp-256]
  mov rax, [rdx+8]
  mov qword ptr [rbp-280], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-288], rax
  mov rdx, [rbp-280]
  mov rax, [rdx+8]
  mov qword ptr [rbp-296], rax
  mov rax, [rbp-144]
  mov qword ptr [rbp-304], rax
  mov rax, [rbp-216]
  mov qword ptr [rbp-312], rax
  mov rax, [rbp-288]
  mov qword ptr [rbp-320], rax
  mov rax, [rip + rt_caf_Vunac_x46_Frontend_x46_Ast_x46_noNodeRef]
  mov qword ptr [rbp-328], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-336], rax
  mov rax, [rbp-304]
  mov rdx, [rbp-336]
  mov qword ptr [rdx], rax
  mov rax, [rbp-312]
  mov rdx, [rbp-336]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-320]
  mov rdx, [rbp-336]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-328]
  mov rdx, [rbp-336]
  mov qword ptr [rdx+24], rax
  mov qword ptr [rbp-344], rdx
  mov rax, [rbp-296]
  mov qword ptr [rbp-352], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-360], rax
  mov rax, [rbp-344]
  mov rdx, [rbp-360]
  mov qword ptr [rdx], rax
  mov rax, [rbp-352]
  mov rdx, [rbp-360]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-368], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-376], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-368]
  mov rdx, [rbp-376]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L540
  .L539:
  cmp qword ptr [rbp-264], 0
  jne .L541
  .L539x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L542
  .L541:
  call rt_trap_impossible
  .L542:
  .L540:
  jmp .L538
  .L537:
  cmp qword ptr [rbp-192], 0
  jne .L543
  .L537x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L544
  .L543:
  call rt_trap_impossible
  .L544:
  .L538:
  jmp .L536
  .L535:
  cmp qword ptr [rbp-120], 0
  jne .L545
  .L535x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L546
  .L545:
  call rt_trap_impossible
  .L546:
  .L536:
  jmp .L534
  .L533:
  lea rax, [rip + rt_zero_ctor]
  .L534:
  jmp .L532
  .L531:
  cmp qword ptr [rbp-48], 0
  jne .L547
  .L531x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L548
  .L547:
  call rt_trap_impossible
  .L548:
  .L532:
  .L530:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_decField
vuna_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_decField:
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 304
  mov qword ptr [rbp-8], 0
  mov rbx, rdi
  mov qword ptr [rbp-24], rsi
  .L549:
  test rbx, rbx
  jg .L550
  .L549x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L551
  .L550:
  mov rdi, rbx
  mov rsi, [rbp-24]
  call vuna_Vunac_x46_Base_x46_Encoding_x46_decTag
  mov qword ptr [rbp-40], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-48], rax
  cmp qword ptr [rbp-48], 1
  jne .L552
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov qword ptr [rbp-64], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-72], rax
  mov rdx, [rbp-64]
  mov rax, [rdx+8]
  mov qword ptr [rbp-80], rax
  mov rax, [rbp-72]
  test rax, rax
  jne .L554
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-88], rax
  mov rax, [rbp-80]
  mov qword ptr [rbp-96], rax
  mov rdi, [rbp-88]
  mov rsi, rax
  call vuna_Vunac_x46_Base_x46_Encoding_x46_decStr
  mov qword ptr [rbp-112], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-120], rax
  cmp qword ptr [rbp-120], 1
  jne .L556
  mov rdx, [rbp-112]
  mov rax, [rdx+8]
  mov qword ptr [rbp-136], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-144], rax
  mov rdx, [rbp-136]
  mov rax, [rdx+8]
  mov qword ptr [rbp-152], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-160], rax
  mov rax, [rbp-152]
  mov qword ptr [rbp-168], rax
  mov rdi, [rbp-160]
  mov rsi, rax
  call vuna_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_decExpr
  mov qword ptr [rbp-184], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-192], rax
  cmp qword ptr [rbp-192], 1
  jne .L558
  mov rdx, [rbp-184]
  mov rax, [rdx+8]
  mov qword ptr [rbp-208], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-216], rax
  mov rdx, [rbp-208]
  mov rax, [rdx+8]
  mov qword ptr [rbp-224], rax
  mov rax, [rbp-144]
  mov qword ptr [rbp-232], rax
  mov rax, [rbp-216]
  mov qword ptr [rbp-240], rax
  mov rax, [rip + rt_caf_Vunac_x46_Frontend_x46_Ast_x46_noNodeRef]
  mov qword ptr [rbp-248], rax
  call rt_alloc32
  mov qword ptr [rbp-256], rax
  mov rax, [rbp-232]
  mov rdx, [rbp-256]
  mov qword ptr [rdx], rax
  mov rax, [rbp-240]
  mov rdx, [rbp-256]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-248]
  mov rdx, [rbp-256]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-264], rdx
  mov rax, [rbp-224]
  mov qword ptr [rbp-272], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-280], rax
  mov rax, [rbp-264]
  mov rdx, [rbp-280]
  mov qword ptr [rdx], rax
  mov rax, [rbp-272]
  mov rdx, [rbp-280]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-288], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-296], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-288]
  mov rdx, [rbp-296]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L559
  .L558:
  cmp qword ptr [rbp-192], 0
  jne .L560
  .L558x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L561
  .L560:
  call rt_trap_impossible
  .L561:
  .L559:
  jmp .L557
  .L556:
  cmp qword ptr [rbp-120], 0
  jne .L562
  .L556x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L563
  .L562:
  call rt_trap_impossible
  .L563:
  .L557:
  jmp .L555
  .L554:
  lea rax, [rip + rt_zero_ctor]
  .L555:
  jmp .L553
  .L552:
  cmp qword ptr [rbp-48], 0
  jne .L564
  .L552x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L565
  .L564:
  call rt_trap_impossible
  .L565:
  .L553:
  .L551:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_gv_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_decExpr
vuna_gv_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_decExpr:
  mov rdi, rsi
  mov rsi, rdx
  jmp vuna_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_decExpr
.globl vuna_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_decClassParam
vuna_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_decClassParam:
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 304
  mov qword ptr [rbp-8], 0
  mov rbx, rdi
  mov qword ptr [rbp-24], rsi
  .L566:
  test rbx, rbx
  jg .L567
  .L566x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L568
  .L567:
  mov rdi, rbx
  mov rsi, [rbp-24]
  call vuna_Vunac_x46_Base_x46_Encoding_x46_decTag
  mov qword ptr [rbp-40], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-48], rax
  cmp qword ptr [rbp-48], 1
  jne .L569
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov qword ptr [rbp-64], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-72], rax
  mov rdx, [rbp-64]
  mov rax, [rdx+8]
  mov qword ptr [rbp-80], rax
  mov rax, [rbp-72]
  test rax, rax
  jne .L571
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-88], rax
  mov rax, [rbp-80]
  mov qword ptr [rbp-96], rax
  mov rdi, [rbp-88]
  mov rsi, rax
  call vuna_Vunac_x46_Base_x46_Encoding_x46_decStr
  mov qword ptr [rbp-112], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-120], rax
  cmp qword ptr [rbp-120], 1
  jne .L573
  mov rdx, [rbp-112]
  mov rax, [rdx+8]
  mov qword ptr [rbp-136], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-144], rax
  mov rdx, [rbp-136]
  mov rax, [rdx+8]
  mov qword ptr [rbp-152], rax
  lea rax, [rip + vuna_static_vuna_gv_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_decExpr_2]
  mov qword ptr [rbp-160], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-168], rax
  mov rax, [rbp-152]
  mov qword ptr [rbp-176], rax
  mov rdi, [rbp-160]
  mov rsi, [rbp-168]
  mov rdx, rax
  call vuna_Vunac_x46_Base_x46_Encoding_x46_decMaybe
  mov qword ptr [rbp-192], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-200], rax
  cmp qword ptr [rbp-200], 1
  jne .L575
  mov rdx, [rbp-192]
  mov rax, [rdx+8]
  mov qword ptr [rbp-216], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-224], rax
  mov rdx, [rbp-216]
  mov rax, [rdx+8]
  mov qword ptr [rbp-232], rax
  mov rax, [rbp-144]
  mov qword ptr [rbp-240], rax
  mov rax, [rbp-224]
  mov qword ptr [rbp-248], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-256], rax
  mov rax, [rbp-240]
  mov rdx, [rbp-256]
  mov qword ptr [rdx], rax
  mov rax, [rbp-248]
  mov rdx, [rbp-256]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-264], rdx
  mov rax, [rbp-232]
  mov qword ptr [rbp-272], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-280], rax
  mov rax, [rbp-264]
  mov rdx, [rbp-280]
  mov qword ptr [rdx], rax
  mov rax, [rbp-272]
  mov rdx, [rbp-280]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-288], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-296], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-288]
  mov rdx, [rbp-296]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L576
  .L575:
  cmp qword ptr [rbp-200], 0
  jne .L577
  .L575x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L578
  .L577:
  call rt_trap_impossible
  .L578:
  .L576:
  jmp .L574
  .L573:
  cmp qword ptr [rbp-120], 0
  jne .L579
  .L573x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L580
  .L579:
  call rt_trap_impossible
  .L580:
  .L574:
  jmp .L572
  .L571:
  lea rax, [rip + rt_zero_ctor]
  .L572:
  jmp .L570
  .L569:
  cmp qword ptr [rbp-48], 0
  jne .L581
  .L569x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L582
  .L581:
  call rt_trap_impossible
  .L582:
  .L570:
  .L568:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_decClassMethod
vuna_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_decClassMethod:
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 384
  mov qword ptr [rbp-8], 0
  mov rbx, rdi
  mov qword ptr [rbp-24], rsi
  .L583:
  test rbx, rbx
  jg .L584
  .L583x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L585
  .L584:
  mov rdi, rbx
  mov rsi, [rbp-24]
  call vuna_Vunac_x46_Base_x46_Encoding_x46_decTag
  mov qword ptr [rbp-40], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-48], rax
  cmp qword ptr [rbp-48], 1
  jne .L586
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov qword ptr [rbp-64], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-72], rax
  mov rdx, [rbp-64]
  mov rax, [rdx+8]
  mov qword ptr [rbp-80], rax
  mov rax, [rbp-72]
  test rax, rax
  jne .L588
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-88], rax
  mov rax, [rbp-80]
  mov qword ptr [rbp-96], rax
  mov rdi, [rbp-88]
  mov rsi, rax
  call vuna_Vunac_x46_Base_x46_Encoding_x46_decStr
  mov qword ptr [rbp-112], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-120], rax
  cmp qword ptr [rbp-120], 1
  jne .L590
  mov rdx, [rbp-112]
  mov rax, [rdx+8]
  mov qword ptr [rbp-136], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-144], rax
  mov rdx, [rbp-136]
  mov rax, [rdx+8]
  mov qword ptr [rbp-152], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-160], rax
  mov rax, [rbp-152]
  mov qword ptr [rbp-168], rax
  mov rdi, [rbp-160]
  mov rsi, rax
  call vuna_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_decExprList
  mov qword ptr [rbp-184], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-192], rax
  cmp qword ptr [rbp-192], 1
  jne .L592
  mov rdx, [rbp-184]
  mov rax, [rdx+8]
  mov qword ptr [rbp-208], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-216], rax
  mov rdx, [rbp-208]
  mov rax, [rdx+8]
  mov qword ptr [rbp-224], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-232], rax
  mov rax, [rbp-224]
  mov qword ptr [rbp-240], rax
  mov rdi, [rbp-232]
  mov rsi, rax
  call vuna_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_decExpr
  mov qword ptr [rbp-256], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-264], rax
  cmp qword ptr [rbp-264], 1
  jne .L594
  mov rdx, [rbp-256]
  mov rax, [rdx+8]
  mov qword ptr [rbp-280], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-288], rax
  mov rdx, [rbp-280]
  mov rax, [rdx+8]
  mov qword ptr [rbp-296], rax
  mov rax, [rbp-144]
  mov qword ptr [rbp-304], rax
  mov rax, [rbp-216]
  mov qword ptr [rbp-312], rax
  mov rax, [rbp-288]
  mov qword ptr [rbp-320], rax
  mov rax, [rip + rt_caf_Vunac_x46_Frontend_x46_Ast_x46_noNodeRef]
  mov qword ptr [rbp-328], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-336], rax
  mov rax, [rbp-304]
  mov rdx, [rbp-336]
  mov qword ptr [rdx], rax
  mov rax, [rbp-312]
  mov rdx, [rbp-336]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-320]
  mov rdx, [rbp-336]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-328]
  mov rdx, [rbp-336]
  mov qword ptr [rdx+24], rax
  mov qword ptr [rbp-344], rdx
  mov rax, [rbp-296]
  mov qword ptr [rbp-352], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-360], rax
  mov rax, [rbp-344]
  mov rdx, [rbp-360]
  mov qword ptr [rdx], rax
  mov rax, [rbp-352]
  mov rdx, [rbp-360]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-368], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-376], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-368]
  mov rdx, [rbp-376]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L595
  .L594:
  cmp qword ptr [rbp-264], 0
  jne .L596
  .L594x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L597
  .L596:
  call rt_trap_impossible
  .L597:
  .L595:
  jmp .L593
  .L592:
  cmp qword ptr [rbp-192], 0
  jne .L598
  .L592x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L599
  .L598:
  call rt_trap_impossible
  .L599:
  .L593:
  jmp .L591
  .L590:
  cmp qword ptr [rbp-120], 0
  jne .L600
  .L590x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L601
  .L600:
  call rt_trap_impossible
  .L601:
  .L591:
  jmp .L589
  .L588:
  lea rax, [rip + rt_zero_ctor]
  .L589:
  jmp .L587
  .L586:
  cmp qword ptr [rbp-48], 0
  jne .L602
  .L586x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L603
  .L602:
  call rt_trap_impossible
  .L603:
  .L587:
  .L585:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_decDecl_lam614
vuna_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_decDecl_lam614:
  push rbp
  mov rbp, rsp
  sub rsp, 128
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-128], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov rax, [rdi+24]
  mov qword ptr [rbp-24], rax
  mov qword ptr [rbp-32], rsi
  mov qword ptr [rbp-40], rdx
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-48], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-56], rax
  mov rax, rsi
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-64], rax
  mov rax, [rip + rt_caf_Vunac_x46_Frontend_x46_Ast_x46_noNodeRef]
  mov qword ptr [rbp-72], rax
  mov rdi, 40
  call rt_alloc_fast
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-80], rax
  mov rdx, rax
  mov qword ptr [rdx], 6
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rdx, [rbp-80]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov rdx, [rbp-80]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov rdx, [rbp-80]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov rdx, [rbp-80]
  mov qword ptr [rdx+32], rax
  mov rax, rdx
  mov qword ptr [rbp-80], 0
  mov qword ptr [rbp-88], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-96], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-104], rax
  mov rax, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov rdx, [rbp-104]
  mov qword ptr [rdx], rax
  mov rax, [rbp-96]
  mov qword ptr [rbp-96], 0
  mov rdx, [rbp-104]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-104], 0
  mov qword ptr [rbp-112], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-120], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-112]
  mov qword ptr [rbp-112], 0
  mov rdx, [rbp-120]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_decDecl_lam613
vuna_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_decDecl_lam613:
  push rbp
  mov rbp, rsp
  sub rsp, 80
  mov qword ptr [rbp-8], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov rax, [rdi+24]
  mov qword ptr [rbp-24], rax
  mov qword ptr [rbp-32], rsi
  mov qword ptr [rbp-40], rdx
  mov rax, [rbp-16]
  sub rax, 1
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-48], rax
  mov rax, rdx
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-56], rax
  mov rdi, [rbp-48]
  mov rsi, rax
  mov qword ptr [rbp-56], 0
  call vuna_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_decDecls
  mov qword ptr [rbp-64], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-72], rax
  lea rax, [rip + vuna_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_decDecl_lam614]
  mov rdx, [rbp-72]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-72]
  mov qword ptr [rdx+8], 2
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rdx, [rbp-72]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rdx, [rbp-72]
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  mov qword ptr [rbp-72], 0
  mov qword ptr [rbp-80], rax
  mov rdi, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov rsi, rax
  mov qword ptr [rbp-80], 0
  call vuna_Vunac_x46_Base_x46_Encoding_x46_thenPair
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_decDecl_lam612
vuna_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_decDecl_lam612:
  push rbp
  mov rbp, rsp
  sub rsp, 80
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-80], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  mov rax, [rbp-16]
  sub rax, 1
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-40], rax
  mov rax, rdx
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-48], rax
  mov rdi, [rbp-40]
  mov rsi, rax
  mov qword ptr [rbp-48], 0
  call vuna_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_decExpr
  mov qword ptr [rbp-56], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-64], rax
  lea rax, [rip + vuna_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_decDecl_lam613]
  mov rdx, [rbp-64]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-64]
  mov qword ptr [rdx+8], 2
  mov rax, [rbp-16]
  mov rdx, [rbp-64]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rdx, [rbp-64]
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-72], rax
  mov rdi, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov rsi, rax
  mov qword ptr [rbp-72], 0
  call vuna_Vunac_x46_Base_x46_Encoding_x46_thenPair
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_gv_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_decClassParam
vuna_gv_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_decClassParam:
  mov rdi, rsi
  mov rsi, rdx
  jmp vuna_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_decClassParam
.globl vuna_gv_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_decClassMethod
vuna_gv_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_decClassMethod:
  mov rdi, rsi
  mov rsi, rdx
  jmp vuna_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_decClassMethod
.globl vuna_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_decDecl_lam620
vuna_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_decDecl_lam620:
  push rbp
  mov rbp, rsp
  sub rsp, 144
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-144], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov rax, [rdi+24]
  mov qword ptr [rbp-24], rax
  mov rax, [rdi+32]
  mov qword ptr [rbp-32], rax
  mov qword ptr [rbp-40], rsi
  mov qword ptr [rbp-48], rdx
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-56], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-64], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-72], rax
  mov rax, rsi
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-80], rax
  mov rax, [rip + rt_caf_Vunac_x46_Frontend_x46_Ast_x46_noNodeRef]
  mov qword ptr [rbp-88], rax
  mov rdi, 48
  call rt_alloc_fast
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-96], rax
  mov rdx, rax
  mov qword ptr [rdx], 5
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov rdx, [rbp-96]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov rdx, [rbp-96]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov rdx, [rbp-96]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov rdx, [rbp-96]
  mov qword ptr [rdx+32], rax
  mov rax, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov rdx, [rbp-96]
  mov qword ptr [rdx+40], rax
  mov rax, rdx
  mov qword ptr [rbp-96], 0
  mov qword ptr [rbp-104], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-112], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-120], rax
  mov rax, [rbp-104]
  mov qword ptr [rbp-104], 0
  mov rdx, [rbp-120]
  mov qword ptr [rdx], rax
  mov rax, [rbp-112]
  mov qword ptr [rbp-112], 0
  mov rdx, [rbp-120]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-120], 0
  mov qword ptr [rbp-128], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-136], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-128]
  mov qword ptr [rbp-128], 0
  mov rdx, [rbp-136]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_decDecl_lam619
vuna_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_decDecl_lam619:
  push rbp
  mov rbp, rsp
  sub rsp, 96
  mov qword ptr [rbp-8], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov rax, [rdi+24]
  mov qword ptr [rbp-24], rax
  mov rax, [rdi+32]
  mov qword ptr [rbp-32], rax
  mov qword ptr [rbp-40], rsi
  mov qword ptr [rbp-48], rdx
  lea rax, [rip + vuna_static_vuna_gv_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_decClassMethod_2]
  mov qword ptr [rbp-56], rax
  mov rax, [rbp-16]
  sub rax, 1
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-64], rax
  mov rax, rdx
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-72], rax
  mov rdi, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov rsi, [rbp-64]
  mov rdx, rax
  mov qword ptr [rbp-72], 0
  call vuna_Vunac_x46_Base_x46_Encoding_x46_decList
  mov qword ptr [rbp-80], rax
  mov rdi, 40
  call rt_alloc_fast
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-88], rax
  lea rax, [rip + vuna_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_decDecl_lam620]
  mov rdx, [rbp-88]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-88]
  mov qword ptr [rdx+8], 2
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rdx, [rbp-88]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rdx, [rbp-88]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rdx, [rbp-88]
  mov qword ptr [rdx+32], rax
  mov rax, rdx
  mov qword ptr [rbp-88], 0
  mov qword ptr [rbp-96], rax
  mov rdi, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov rsi, rax
  mov qword ptr [rbp-96], 0
  call vuna_Vunac_x46_Base_x46_Encoding_x46_thenPair
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_decDecl_lam618
vuna_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_decDecl_lam618:
  push rbp
  mov rbp, rsp
  sub rsp, 80
  mov qword ptr [rbp-8], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov rax, [rdi+24]
  mov qword ptr [rbp-24], rax
  mov qword ptr [rbp-32], rsi
  mov qword ptr [rbp-40], rdx
  mov rax, [rbp-16]
  sub rax, 1
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-48], rax
  mov rax, rdx
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-56], rax
  mov rdi, [rbp-48]
  mov rsi, rax
  mov qword ptr [rbp-56], 0
  call vuna_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_decExprList
  mov qword ptr [rbp-64], rax
  mov rdi, 40
  call rt_alloc_fast
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-72], rax
  lea rax, [rip + vuna_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_decDecl_lam619]
  mov rdx, [rbp-72]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-72]
  mov qword ptr [rdx+8], 2
  mov rax, [rbp-16]
  mov rdx, [rbp-72]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rdx, [rbp-72]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rdx, [rbp-72]
  mov qword ptr [rdx+32], rax
  mov rax, rdx
  mov qword ptr [rbp-72], 0
  mov qword ptr [rbp-80], rax
  mov rdi, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov rsi, rax
  mov qword ptr [rbp-80], 0
  call vuna_Vunac_x46_Base_x46_Encoding_x46_thenPair
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_decDecl_lam617
vuna_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_decDecl_lam617:
  push rbp
  mov rbp, rsp
  sub rsp, 80
  mov qword ptr [rbp-8], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  lea rax, [rip + vuna_static_vuna_gv_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_decClassParam_2]
  mov qword ptr [rbp-40], rax
  mov rax, [rbp-16]
  sub rax, 1
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-48], rax
  mov rax, rdx
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-56], rax
  mov rdi, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rsi, [rbp-48]
  mov rdx, rax
  mov qword ptr [rbp-56], 0
  call vuna_Vunac_x46_Base_x46_Encoding_x46_decList
  mov qword ptr [rbp-64], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-72], rax
  lea rax, [rip + vuna_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_decDecl_lam618]
  mov rdx, [rbp-72]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-72]
  mov qword ptr [rdx+8], 2
  mov rax, [rbp-16]
  mov rdx, [rbp-72]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rdx, [rbp-72]
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  mov qword ptr [rbp-72], 0
  mov qword ptr [rbp-80], rax
  mov rdi, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov rsi, rax
  mov qword ptr [rbp-80], 0
  call vuna_Vunac_x46_Base_x46_Encoding_x46_thenPair
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_gv_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_decField
vuna_gv_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_decField:
  mov rdi, rsi
  mov rsi, rdx
  jmp vuna_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_decField
.globl vuna_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_decDecl_lam628
vuna_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_decDecl_lam628:
  push rbp
  mov rbp, rsp
  sub rsp, 176
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-176], 0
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
  mov qword ptr [rbp-64], rdx
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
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
  mov rax, [rbp-48]
  mov qword ptr [rbp-104], rax
  mov rax, rsi
  mov qword ptr [rbp-112], rax
  mov rax, [rip + rt_caf_Vunac_x46_Frontend_x46_Ast_x46_noNodeRef]
  mov qword ptr [rbp-120], rax
  mov rdi, 64
  call rt_alloc_fast
  mov qword ptr [rax+64], 0
  mov qword ptr [rax+72], 0
  mov qword ptr [rax+80], 0
  mov qword ptr [rax+88], 0
  mov qword ptr [rax+96], 0
  mov qword ptr [rax+104], 0
  mov qword ptr [rax+112], 0
  mov qword ptr [rbp-128], rax
  mov rdx, rax
  mov qword ptr [rdx], 4
  mov rax, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov rdx, [rbp-128]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov rdx, [rbp-128]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov rdx, [rbp-128]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-96]
  mov qword ptr [rbp-96], 0
  mov rdx, [rbp-128]
  mov qword ptr [rdx+32], rax
  mov rax, [rbp-104]
  mov rdx, [rbp-128]
  mov qword ptr [rdx+40], rax
  mov rax, [rbp-112]
  mov rdx, [rbp-128]
  mov qword ptr [rdx+48], rax
  mov rax, [rbp-120]
  mov qword ptr [rbp-120], 0
  mov rdx, [rbp-128]
  mov qword ptr [rdx+56], rax
  mov rax, rdx
  mov qword ptr [rbp-128], 0
  mov qword ptr [rbp-136], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-144], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-152], rax
  mov rax, [rbp-136]
  mov qword ptr [rbp-136], 0
  mov rdx, [rbp-152]
  mov qword ptr [rdx], rax
  mov rax, [rbp-144]
  mov qword ptr [rbp-144], 0
  mov rdx, [rbp-152]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-152], 0
  mov qword ptr [rbp-160], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-168], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-160]
  mov qword ptr [rbp-160], 0
  mov rdx, [rbp-168]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_decDecl_lam627
vuna_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_decDecl_lam627:
  push rbp
  mov rbp, rsp
  sub rsp, 112
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-112], 0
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
  mov qword ptr [rbp-64], rdx
  mov rax, [rbp-16]
  sub rax, 1
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-72], rax
  mov rax, rdx
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-80], rax
  mov rdi, [rbp-72]
  mov rsi, rax
  mov qword ptr [rbp-80], 0
  call vuna_Vunac_x46_Base_x46_Encoding_x46_decBool
  mov qword ptr [rbp-88], rax
  mov rdi, 56
  call rt_alloc_fast
  mov qword ptr [rbp-96], rax
  lea rax, [rip + vuna_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_decDecl_lam628]
  mov rdx, [rbp-96]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-96]
  mov qword ptr [rdx+8], 2
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rdx, [rbp-96]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rdx, [rbp-96]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rdx, [rbp-96]
  mov qword ptr [rdx+32], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rdx, [rbp-96]
  mov qword ptr [rdx+40], rax
  mov rax, [rbp-56]
  mov rdx, [rbp-96]
  mov qword ptr [rdx+48], rax
  mov rax, rdx
  mov qword ptr [rbp-96], 0
  mov qword ptr [rbp-104], rax
  mov rdi, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov rsi, rax
  mov qword ptr [rbp-104], 0
  call vuna_Vunac_x46_Base_x46_Encoding_x46_thenPair
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_decDecl_lam626
vuna_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_decDecl_lam626:
  push rbp
  mov rbp, rsp
  sub rsp, 96
  mov qword ptr [rbp-8], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov rax, [rdi+24]
  mov qword ptr [rbp-24], rax
  mov rax, [rdi+32]
  mov qword ptr [rbp-32], rax
  mov rax, [rdi+40]
  mov qword ptr [rbp-40], rax
  mov qword ptr [rbp-48], rsi
  mov qword ptr [rbp-56], rdx
  mov rax, [rbp-16]
  sub rax, 1
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-64], rax
  mov rax, rdx
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-72], rax
  mov rdi, [rbp-64]
  mov rsi, rax
  mov qword ptr [rbp-72], 0
  call vuna_Vunac_x46_Base_x46_Encoding_x46_decBool
  mov qword ptr [rbp-80], rax
  mov rdi, 56
  call rt_alloc_fast
  mov qword ptr [rbp-88], rax
  lea rax, [rip + vuna_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_decDecl_lam627]
  mov rdx, [rbp-88]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-88]
  mov qword ptr [rdx+8], 2
  mov rax, [rbp-16]
  mov rdx, [rbp-88]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rdx, [rbp-88]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rdx, [rbp-88]
  mov qword ptr [rdx+32], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rdx, [rbp-88]
  mov qword ptr [rdx+40], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rdx, [rbp-88]
  mov qword ptr [rdx+48], rax
  mov rax, rdx
  mov qword ptr [rbp-88], 0
  mov qword ptr [rbp-96], rax
  mov rdi, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov rsi, rax
  mov qword ptr [rbp-96], 0
  call vuna_Vunac_x46_Base_x46_Encoding_x46_thenPair
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_decDecl_lam625
vuna_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_decDecl_lam625:
  push rbp
  mov rbp, rsp
  sub rsp, 96
  mov qword ptr [rbp-8], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov rax, [rdi+24]
  mov qword ptr [rbp-24], rax
  mov rax, [rdi+32]
  mov qword ptr [rbp-32], rax
  mov qword ptr [rbp-40], rsi
  mov qword ptr [rbp-48], rdx
  lea rax, [rip + vuna_static_vuna_gv_Vunac_x46_Base_x46_Encoding_x46_decStr_2]
  mov qword ptr [rbp-56], rax
  mov rax, [rbp-16]
  sub rax, 1
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-64], rax
  mov rax, rdx
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-72], rax
  mov rdi, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov rsi, [rbp-64]
  mov rdx, rax
  mov qword ptr [rbp-72], 0
  call vuna_Vunac_x46_Base_x46_Encoding_x46_decList
  mov qword ptr [rbp-80], rax
  mov rdi, 48
  call rt_alloc_fast
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-88], rax
  lea rax, [rip + vuna_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_decDecl_lam626]
  mov rdx, [rbp-88]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-88]
  mov qword ptr [rdx+8], 2
  mov rax, [rbp-16]
  mov rdx, [rbp-88]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rdx, [rbp-88]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rdx, [rbp-88]
  mov qword ptr [rdx+32], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rdx, [rbp-88]
  mov qword ptr [rdx+40], rax
  mov rax, rdx
  mov qword ptr [rbp-88], 0
  mov qword ptr [rbp-96], rax
  mov rdi, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov rsi, rax
  mov qword ptr [rbp-96], 0
  call vuna_Vunac_x46_Base_x46_Encoding_x46_thenPair
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_decDecl_lam624
vuna_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_decDecl_lam624:
  push rbp
  mov rbp, rsp
  sub rsp, 96
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-96], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov rax, [rdi+24]
  mov qword ptr [rbp-24], rax
  mov qword ptr [rbp-32], rsi
  mov qword ptr [rbp-40], rdx
  lea rax, [rip + vuna_static_vuna_gv_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_decField_2]
  mov qword ptr [rbp-48], rax
  mov rax, [rbp-16]
  sub rax, 1
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-56], rax
  mov rax, rdx
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-64], rax
  mov rdi, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rsi, [rbp-56]
  mov rdx, rax
  mov qword ptr [rbp-64], 0
  call vuna_Vunac_x46_Base_x46_Encoding_x46_decList
  mov qword ptr [rbp-72], rax
  mov rdi, 40
  call rt_alloc_fast
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-80], rax
  lea rax, [rip + vuna_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_decDecl_lam625]
  mov rdx, [rbp-80]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-80]
  mov qword ptr [rdx+8], 2
  mov rax, [rbp-16]
  mov rdx, [rbp-80]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rdx, [rbp-80]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rdx, [rbp-80]
  mov qword ptr [rdx+32], rax
  mov rax, rdx
  mov qword ptr [rbp-80], 0
  mov qword ptr [rbp-88], rax
  mov rdi, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov rsi, rax
  mov qword ptr [rbp-88], 0
  call vuna_Vunac_x46_Base_x46_Encoding_x46_thenPair
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_decDecl_lam623
vuna_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_decDecl_lam623:
  push rbp
  mov rbp, rsp
  sub rsp, 80
  mov qword ptr [rbp-8], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  lea rax, [rip + vuna_static_vuna_gv_Vunac_x46_Base_x46_Encoding_x46_decStr_2]
  mov qword ptr [rbp-40], rax
  mov rax, [rbp-16]
  sub rax, 1
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-48], rax
  mov rax, rdx
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-56], rax
  mov rdi, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rsi, [rbp-48]
  mov rdx, rax
  mov qword ptr [rbp-56], 0
  call vuna_Vunac_x46_Base_x46_Encoding_x46_decList
  mov qword ptr [rbp-64], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-72], rax
  lea rax, [rip + vuna_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_decDecl_lam624]
  mov rdx, [rbp-72]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-72]
  mov qword ptr [rdx+8], 2
  mov rax, [rbp-16]
  mov rdx, [rbp-72]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rdx, [rbp-72]
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  mov qword ptr [rbp-72], 0
  mov qword ptr [rbp-80], rax
  mov rdi, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov rsi, rax
  mov qword ptr [rbp-80], 0
  call vuna_Vunac_x46_Base_x46_Encoding_x46_thenPair
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_decDecl_lam633
vuna_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_decDecl_lam633:
  push rbp
  mov rbp, rsp
  sub rsp, 128
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-128], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov rax, [rdi+24]
  mov qword ptr [rbp-24], rax
  mov qword ptr [rbp-32], rsi
  mov qword ptr [rbp-40], rdx
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-48], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-56], rax
  mov rax, rsi
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-64], rax
  mov rax, [rip + rt_caf_Vunac_x46_Frontend_x46_Ast_x46_noNodeRef]
  mov qword ptr [rbp-72], rax
  mov rdi, 40
  call rt_alloc_fast
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-80], rax
  mov rdx, rax
  mov qword ptr [rdx], 3
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rdx, [rbp-80]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov rdx, [rbp-80]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov rdx, [rbp-80]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov rdx, [rbp-80]
  mov qword ptr [rdx+32], rax
  mov rax, rdx
  mov qword ptr [rbp-80], 0
  mov qword ptr [rbp-88], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-96], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-104], rax
  mov rax, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov rdx, [rbp-104]
  mov qword ptr [rdx], rax
  mov rax, [rbp-96]
  mov qword ptr [rbp-96], 0
  mov rdx, [rbp-104]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-104], 0
  mov qword ptr [rbp-112], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-120], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-112]
  mov qword ptr [rbp-112], 0
  mov rdx, [rbp-120]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_decDecl_lam632
vuna_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_decDecl_lam632:
  push rbp
  mov rbp, rsp
  sub rsp, 80
  mov qword ptr [rbp-8], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov rax, [rdi+24]
  mov qword ptr [rbp-24], rax
  mov qword ptr [rbp-32], rsi
  mov qword ptr [rbp-40], rdx
  mov rax, [rbp-16]
  sub rax, 1
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-48], rax
  mov rax, rdx
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-56], rax
  mov rdi, [rbp-48]
  mov rsi, rax
  mov qword ptr [rbp-56], 0
  call vuna_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_decExpr
  mov qword ptr [rbp-64], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-72], rax
  lea rax, [rip + vuna_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_decDecl_lam633]
  mov rdx, [rbp-72]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-72]
  mov qword ptr [rdx+8], 2
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rdx, [rbp-72]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rdx, [rbp-72]
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  mov qword ptr [rbp-72], 0
  mov qword ptr [rbp-80], rax
  mov rdi, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov rsi, rax
  mov qword ptr [rbp-80], 0
  call vuna_Vunac_x46_Base_x46_Encoding_x46_thenPair
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_decDecl_lam631
vuna_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_decDecl_lam631:
  push rbp
  mov rbp, rsp
  sub rsp, 80
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-80], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  mov rax, [rbp-16]
  sub rax, 1
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-40], rax
  mov rax, rdx
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-48], rax
  mov rdi, [rbp-40]
  mov rsi, rax
  mov qword ptr [rbp-48], 0
  call vuna_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_decPatList
  mov qword ptr [rbp-56], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-64], rax
  lea rax, [rip + vuna_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_decDecl_lam632]
  mov rdx, [rbp-64]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-64]
  mov qword ptr [rdx+8], 2
  mov rax, [rbp-16]
  mov rdx, [rbp-64]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rdx, [rbp-64]
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-72], rax
  mov rdi, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov rsi, rax
  mov qword ptr [rbp-72], 0
  call vuna_Vunac_x46_Base_x46_Encoding_x46_thenPair
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_decDecl_lam638
vuna_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_decDecl_lam638:
  push rbp
  mov rbp, rsp
  sub rsp, 128
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-128], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov rax, [rdi+24]
  mov qword ptr [rbp-24], rax
  mov qword ptr [rbp-32], rsi
  mov qword ptr [rbp-40], rdx
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-48], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-56], rax
  mov rax, rsi
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-64], rax
  mov rax, [rip + rt_caf_Vunac_x46_Frontend_x46_Ast_x46_noNodeRef]
  mov qword ptr [rbp-72], rax
  mov rdi, 40
  call rt_alloc_fast
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-80], rax
  mov rdx, rax
  mov qword ptr [rdx], 2
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rdx, [rbp-80]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov rdx, [rbp-80]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov rdx, [rbp-80]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov rdx, [rbp-80]
  mov qword ptr [rdx+32], rax
  mov rax, rdx
  mov qword ptr [rbp-80], 0
  mov qword ptr [rbp-88], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-96], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-104], rax
  mov rax, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov rdx, [rbp-104]
  mov qword ptr [rdx], rax
  mov rax, [rbp-96]
  mov qword ptr [rbp-96], 0
  mov rdx, [rbp-104]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-104], 0
  mov qword ptr [rbp-112], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-120], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-112]
  mov qword ptr [rbp-112], 0
  mov rdx, [rbp-120]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_decDecl_lam637
vuna_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_decDecl_lam637:
  push rbp
  mov rbp, rsp
  sub rsp, 80
  mov qword ptr [rbp-8], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov rax, [rdi+24]
  mov qword ptr [rbp-24], rax
  mov qword ptr [rbp-32], rsi
  mov qword ptr [rbp-40], rdx
  mov rax, [rbp-16]
  sub rax, 1
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-48], rax
  mov rax, rdx
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-56], rax
  mov rdi, [rbp-48]
  mov rsi, rax
  mov qword ptr [rbp-56], 0
  call vuna_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_decExpr
  mov qword ptr [rbp-64], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-72], rax
  lea rax, [rip + vuna_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_decDecl_lam638]
  mov rdx, [rbp-72]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-72]
  mov qword ptr [rdx+8], 2
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rdx, [rbp-72]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rdx, [rbp-72]
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  mov qword ptr [rbp-72], 0
  mov qword ptr [rbp-80], rax
  mov rdi, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov rsi, rax
  mov qword ptr [rbp-80], 0
  call vuna_Vunac_x46_Base_x46_Encoding_x46_thenPair
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_decDecl_lam636
vuna_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_decDecl_lam636:
  push rbp
  mov rbp, rsp
  sub rsp, 80
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-80], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  mov rax, [rbp-16]
  sub rax, 1
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-40], rax
  mov rax, rdx
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-48], rax
  mov rdi, [rbp-40]
  mov rsi, rax
  mov qword ptr [rbp-48], 0
  call vuna_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_decExprList
  mov qword ptr [rbp-56], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-64], rax
  lea rax, [rip + vuna_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_decDecl_lam637]
  mov rdx, [rbp-64]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-64]
  mov qword ptr [rdx+8], 2
  mov rax, [rbp-16]
  mov rdx, [rbp-64]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rdx, [rbp-64]
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-72], rax
  mov rdi, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov rsi, rax
  mov qword ptr [rbp-72], 0
  call vuna_Vunac_x46_Base_x46_Encoding_x46_thenPair
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_decDecl_lam644
vuna_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_decDecl_lam644:
  push rbp
  mov rbp, rsp
  sub rsp, 112
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-112], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-40], rax
  mov rax, rsi
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-48], rax
  mov rax, [rip + rt_caf_Vunac_x46_Frontend_x46_Ast_x46_noNodeRef]
  mov qword ptr [rbp-56], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-64], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rdx, [rbp-64]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rdx, [rbp-64]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov rdx, [rbp-64]
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-80], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-88], rax
  mov rax, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov rdx, [rbp-88]
  mov qword ptr [rdx], rax
  mov rax, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov rdx, [rbp-88]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-88], 0
  mov qword ptr [rbp-96], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-104], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-96]
  mov qword ptr [rbp-96], 0
  mov rdx, [rbp-104]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_decDecl_lam643
vuna_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_decDecl_lam643:
  push rbp
  mov rbp, rsp
  sub rsp, 80
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-80], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  mov rax, [rbp-16]
  sub rax, 1
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-40], rax
  mov rax, rdx
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-48], rax
  mov rdi, [rbp-40]
  mov rsi, rax
  mov qword ptr [rbp-48], 0
  call vuna_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_decExpr
  mov qword ptr [rbp-56], rax
  call rt_alloc32
  mov qword ptr [rbp-64], rax
  lea rax, [rip + vuna_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_decDecl_lam644]
  mov rdx, [rbp-64]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-64]
  mov qword ptr [rdx+8], 2
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rdx, [rbp-64]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-72], rax
  mov rdi, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov rsi, rax
  mov qword ptr [rbp-72], 0
  call vuna_Vunac_x46_Base_x46_Encoding_x46_thenPair
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_gv_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_decCtor
vuna_gv_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_decCtor:
  mov rdi, rsi
  mov rsi, rdx
  jmp vuna_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_decCtor
.globl vuna_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_decDecl_lam655
vuna_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_decDecl_lam655:
  push rbp
  mov rbp, rsp
  sub rsp, 224
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-224], 0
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
  mov qword ptr [rbp-88], rdx
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-96], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-104], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-112], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-120], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-128], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-136], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-144], rax
  mov rax, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov qword ptr [rbp-152], rax
  mov rax, rsi
  mov qword ptr [rbp-160], rax
  mov rax, [rip + rt_caf_Vunac_x46_Frontend_x46_Ast_x46_noNodeRef]
  mov qword ptr [rbp-168], rax
  mov rdi, 88
  call rt_alloc_fast
  mov qword ptr [rax+88], 0
  mov qword ptr [rax+96], 0
  mov qword ptr [rax+104], 0
  mov qword ptr [rax+112], 0
  mov qword ptr [rbp-176], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-96]
  mov qword ptr [rbp-96], 0
  mov rdx, [rbp-176]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-104]
  mov qword ptr [rbp-104], 0
  mov rdx, [rbp-176]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-112]
  mov qword ptr [rbp-112], 0
  mov rdx, [rbp-176]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-120]
  mov qword ptr [rbp-120], 0
  mov rdx, [rbp-176]
  mov qword ptr [rdx+32], rax
  mov rax, [rbp-128]
  mov qword ptr [rbp-128], 0
  mov rdx, [rbp-176]
  mov qword ptr [rdx+40], rax
  mov rax, [rbp-136]
  mov rdx, [rbp-176]
  mov qword ptr [rdx+48], rax
  mov rax, [rbp-144]
  mov qword ptr [rbp-144], 0
  mov rdx, [rbp-176]
  mov qword ptr [rdx+56], rax
  mov rax, [rbp-152]
  mov qword ptr [rbp-152], 0
  mov rdx, [rbp-176]
  mov qword ptr [rdx+64], rax
  mov rax, [rbp-160]
  mov rdx, [rbp-176]
  mov qword ptr [rdx+72], rax
  mov rax, [rbp-168]
  mov qword ptr [rbp-168], 0
  mov rdx, [rbp-176]
  mov qword ptr [rdx+80], rax
  mov rax, rdx
  mov qword ptr [rbp-176], 0
  mov qword ptr [rbp-184], rax
  mov rax, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov qword ptr [rbp-192], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-200], rax
  mov rax, [rbp-184]
  mov qword ptr [rbp-184], 0
  mov rdx, [rbp-200]
  mov qword ptr [rdx], rax
  mov rax, [rbp-192]
  mov qword ptr [rbp-192], 0
  mov rdx, [rbp-200]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-200], 0
  mov qword ptr [rbp-208], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-216], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-208]
  mov qword ptr [rbp-208], 0
  mov rdx, [rbp-216]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_decDecl_lam654
vuna_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_decDecl_lam654:
  push rbp
  mov rbp, rsp
  sub rsp, 128
  mov qword ptr [rbp-8], 0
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
  mov qword ptr [rbp-88], rdx
  mov rax, [rbp-16]
  sub rax, 1
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-96], rax
  mov rax, rdx
  mov qword ptr [rbp-88], 0
  mov qword ptr [rbp-104], rax
  mov rdi, [rbp-96]
  mov rsi, rax
  mov qword ptr [rbp-104], 0
  call vuna_Vunac_x46_Base_x46_Encoding_x46_decBool
  mov qword ptr [rbp-112], rax
  mov rdi, 80
  call rt_alloc_fast
  mov qword ptr [rax+80], 0
  mov qword ptr [rax+88], 0
  mov qword ptr [rax+96], 0
  mov qword ptr [rax+104], 0
  mov qword ptr [rax+112], 0
  mov qword ptr [rbp-120], rax
  lea rax, [rip + vuna_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_decDecl_lam655]
  mov rdx, [rbp-120]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-120]
  mov qword ptr [rdx+8], 2
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rdx, [rbp-120]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rdx, [rbp-120]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rdx, [rbp-120]
  mov qword ptr [rdx+32], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rdx, [rbp-120]
  mov qword ptr [rdx+40], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov rdx, [rbp-120]
  mov qword ptr [rdx+48], rax
  mov rax, [rbp-64]
  mov rdx, [rbp-120]
  mov qword ptr [rdx+56], rax
  mov rax, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov rdx, [rbp-120]
  mov qword ptr [rdx+64], rax
  mov rax, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov rdx, [rbp-120]
  mov qword ptr [rdx+72], rax
  mov rax, rdx
  mov qword ptr [rbp-120], 0
  mov qword ptr [rbp-128], rax
  mov rdi, [rbp-112]
  mov qword ptr [rbp-112], 0
  mov rsi, rax
  mov qword ptr [rbp-128], 0
  call vuna_Vunac_x46_Base_x46_Encoding_x46_thenPair
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_decDecl_lam653
vuna_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_decDecl_lam653:
  push rbp
  mov rbp, rsp
  sub rsp, 128
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-128], 0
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
  mov qword ptr [rbp-72], rsi
  mov qword ptr [rbp-80], rdx
  mov rax, [rbp-16]
  sub rax, 1
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-88], rax
  mov rax, rdx
  mov qword ptr [rbp-80], 0
  mov qword ptr [rbp-96], rax
  mov rdi, [rbp-88]
  mov rsi, rax
  mov qword ptr [rbp-96], 0
  call vuna_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_decDataStyle
  mov qword ptr [rbp-104], rax
  mov rdi, 80
  call rt_alloc_fast
  mov qword ptr [rax+80], 0
  mov qword ptr [rax+88], 0
  mov qword ptr [rax+96], 0
  mov qword ptr [rax+104], 0
  mov qword ptr [rax+112], 0
  mov qword ptr [rbp-112], rax
  lea rax, [rip + vuna_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_decDecl_lam654]
  mov rdx, [rbp-112]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-112]
  mov qword ptr [rdx+8], 2
  mov rax, [rbp-16]
  mov rdx, [rbp-112]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rdx, [rbp-112]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rdx, [rbp-112]
  mov qword ptr [rdx+32], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rdx, [rbp-112]
  mov qword ptr [rdx+40], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rdx, [rbp-112]
  mov qword ptr [rdx+48], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov rdx, [rbp-112]
  mov qword ptr [rdx+56], rax
  mov rax, [rbp-64]
  mov rdx, [rbp-112]
  mov qword ptr [rdx+64], rax
  mov rax, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov rdx, [rbp-112]
  mov qword ptr [rdx+72], rax
  mov rax, rdx
  mov qword ptr [rbp-112], 0
  mov qword ptr [rbp-120], rax
  mov rdi, [rbp-104]
  mov qword ptr [rbp-104], 0
  mov rsi, rax
  mov qword ptr [rbp-120], 0
  call vuna_Vunac_x46_Base_x46_Encoding_x46_thenPair
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_decDecl_lam652
vuna_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_decDecl_lam652:
  push rbp
  mov rbp, rsp
  sub rsp, 112
  mov qword ptr [rbp-8], 0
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
  mov qword ptr [rbp-64], rsi
  mov qword ptr [rbp-72], rdx
  mov rax, [rbp-16]
  sub rax, 1
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-80], rax
  mov rax, rdx
  mov qword ptr [rbp-72], 0
  mov qword ptr [rbp-88], rax
  mov rdi, [rbp-80]
  mov rsi, rax
  mov qword ptr [rbp-88], 0
  call vuna_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_decDataKind
  mov qword ptr [rbp-96], rax
  mov rdi, 72
  call rt_alloc_fast
  mov qword ptr [rax+72], 0
  mov qword ptr [rax+80], 0
  mov qword ptr [rax+88], 0
  mov qword ptr [rax+96], 0
  mov qword ptr [rax+104], 0
  mov qword ptr [rax+112], 0
  mov qword ptr [rbp-104], rax
  lea rax, [rip + vuna_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_decDecl_lam653]
  mov rdx, [rbp-104]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-104]
  mov qword ptr [rdx+8], 2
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
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rdx, [rbp-104]
  mov qword ptr [rdx+40], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rdx, [rbp-104]
  mov qword ptr [rdx+48], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov rdx, [rbp-104]
  mov qword ptr [rdx+56], rax
  mov rax, [rbp-64]
  mov rdx, [rbp-104]
  mov qword ptr [rdx+64], rax
  mov rax, rdx
  mov qword ptr [rbp-104], 0
  mov qword ptr [rbp-112], rax
  mov rdi, [rbp-96]
  mov qword ptr [rbp-96], 0
  mov rsi, rax
  mov qword ptr [rbp-112], 0
  call vuna_Vunac_x46_Base_x46_Encoding_x46_thenPair
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_decDecl_lam651
vuna_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_decDecl_lam651:
  push rbp
  mov rbp, rsp
  sub rsp, 112
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-112], 0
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
  mov qword ptr [rbp-64], rdx
  mov rax, [rbp-16]
  sub rax, 1
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-72], rax
  mov rax, rdx
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-80], rax
  mov rdi, [rbp-72]
  mov rsi, rax
  mov qword ptr [rbp-80], 0
  call vuna_Vunac_x46_Base_x46_Encoding_x46_decBool
  mov qword ptr [rbp-88], rax
  mov rdi, 64
  call rt_alloc_fast
  mov qword ptr [rax+64], 0
  mov qword ptr [rax+72], 0
  mov qword ptr [rax+80], 0
  mov qword ptr [rax+88], 0
  mov qword ptr [rax+96], 0
  mov qword ptr [rax+104], 0
  mov qword ptr [rax+112], 0
  mov qword ptr [rbp-96], rax
  lea rax, [rip + vuna_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_decDecl_lam652]
  mov rdx, [rbp-96]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-96]
  mov qword ptr [rdx+8], 2
  mov rax, [rbp-16]
  mov rdx, [rbp-96]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rdx, [rbp-96]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rdx, [rbp-96]
  mov qword ptr [rdx+32], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rdx, [rbp-96]
  mov qword ptr [rdx+40], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rdx, [rbp-96]
  mov qword ptr [rdx+48], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov rdx, [rbp-96]
  mov qword ptr [rdx+56], rax
  mov rax, rdx
  mov qword ptr [rbp-96], 0
  mov qword ptr [rbp-104], rax
  mov rdi, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov rsi, rax
  mov qword ptr [rbp-104], 0
  call vuna_Vunac_x46_Base_x46_Encoding_x46_thenPair
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_decDecl_lam650
vuna_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_decDecl_lam650:
  push rbp
  mov rbp, rsp
  sub rsp, 112
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-112], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov rax, [rdi+24]
  mov qword ptr [rbp-24], rax
  mov rax, [rdi+32]
  mov qword ptr [rbp-32], rax
  mov rax, [rdi+40]
  mov qword ptr [rbp-40], rax
  mov qword ptr [rbp-48], rsi
  mov qword ptr [rbp-56], rdx
  lea rax, [rip + vuna_static_vuna_gv_Vunac_x46_Base_x46_Encoding_x46_decStr_2]
  mov qword ptr [rbp-64], rax
  mov rax, [rbp-16]
  sub rax, 1
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-72], rax
  mov rax, rdx
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-80], rax
  mov rdi, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov rsi, [rbp-72]
  mov rdx, rax
  mov qword ptr [rbp-80], 0
  call vuna_Vunac_x46_Base_x46_Encoding_x46_decList
  mov qword ptr [rbp-88], rax
  mov rdi, 56
  call rt_alloc_fast
  mov qword ptr [rbp-96], rax
  lea rax, [rip + vuna_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_decDecl_lam651]
  mov rdx, [rbp-96]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-96]
  mov qword ptr [rdx+8], 2
  mov rax, [rbp-16]
  mov rdx, [rbp-96]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rdx, [rbp-96]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rdx, [rbp-96]
  mov qword ptr [rdx+32], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rdx, [rbp-96]
  mov qword ptr [rdx+40], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rdx, [rbp-96]
  mov qword ptr [rdx+48], rax
  mov rax, rdx
  mov qword ptr [rbp-96], 0
  mov qword ptr [rbp-104], rax
  mov rdi, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov rsi, rax
  mov qword ptr [rbp-104], 0
  call vuna_Vunac_x46_Base_x46_Encoding_x46_thenPair
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_decDecl_lam649
vuna_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_decDecl_lam649:
  push rbp
  mov rbp, rsp
  sub rsp, 96
  mov qword ptr [rbp-8], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov rax, [rdi+24]
  mov qword ptr [rbp-24], rax
  mov rax, [rdi+32]
  mov qword ptr [rbp-32], rax
  mov qword ptr [rbp-40], rsi
  mov qword ptr [rbp-48], rdx
  lea rax, [rip + vuna_static_vuna_gv_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_decCtor_2]
  mov qword ptr [rbp-56], rax
  mov rax, [rbp-16]
  sub rax, 1
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-64], rax
  mov rax, rdx
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-72], rax
  mov rdi, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov rsi, [rbp-64]
  mov rdx, rax
  mov qword ptr [rbp-72], 0
  call vuna_Vunac_x46_Base_x46_Encoding_x46_decList
  mov qword ptr [rbp-80], rax
  mov rdi, 48
  call rt_alloc_fast
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-88], rax
  lea rax, [rip + vuna_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_decDecl_lam650]
  mov rdx, [rbp-88]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-88]
  mov qword ptr [rdx+8], 2
  mov rax, [rbp-16]
  mov rdx, [rbp-88]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rdx, [rbp-88]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rdx, [rbp-88]
  mov qword ptr [rdx+32], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rdx, [rbp-88]
  mov qword ptr [rdx+40], rax
  mov rax, rdx
  mov qword ptr [rbp-88], 0
  mov qword ptr [rbp-96], rax
  mov rdi, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov rsi, rax
  mov qword ptr [rbp-96], 0
  call vuna_Vunac_x46_Base_x46_Encoding_x46_thenPair
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_decDecl_lam648
vuna_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_decDecl_lam648:
  push rbp
  mov rbp, rsp
  sub rsp, 80
  mov qword ptr [rbp-8], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov rax, [rdi+24]
  mov qword ptr [rbp-24], rax
  mov qword ptr [rbp-32], rsi
  mov qword ptr [rbp-40], rdx
  mov rax, [rbp-16]
  sub rax, 1
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-48], rax
  mov rax, rdx
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-56], rax
  mov rdi, [rbp-48]
  mov rsi, rax
  mov qword ptr [rbp-56], 0
  call vuna_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_decExpr
  mov qword ptr [rbp-64], rax
  mov rdi, 40
  call rt_alloc_fast
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-72], rax
  lea rax, [rip + vuna_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_decDecl_lam649]
  mov rdx, [rbp-72]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-72]
  mov qword ptr [rdx+8], 2
  mov rax, [rbp-16]
  mov rdx, [rbp-72]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rdx, [rbp-72]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rdx, [rbp-72]
  mov qword ptr [rdx+32], rax
  mov rax, rdx
  mov qword ptr [rbp-72], 0
  mov qword ptr [rbp-80], rax
  mov rdi, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov rsi, rax
  mov qword ptr [rbp-80], 0
  call vuna_Vunac_x46_Base_x46_Encoding_x46_thenPair
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_decDecl_lam647
vuna_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_decDecl_lam647:
  push rbp
  mov rbp, rsp
  sub rsp, 80
  mov qword ptr [rbp-8], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  lea rax, [rip + vuna_static_vuna_gv_Vunac_x46_Base_x46_Encoding_x46_decStr_2]
  mov qword ptr [rbp-40], rax
  mov rax, [rbp-16]
  sub rax, 1
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-48], rax
  mov rax, rdx
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-56], rax
  mov rdi, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rsi, [rbp-48]
  mov rdx, rax
  mov qword ptr [rbp-56], 0
  call vuna_Vunac_x46_Base_x46_Encoding_x46_decList
  mov qword ptr [rbp-64], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-72], rax
  lea rax, [rip + vuna_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_decDecl_lam648]
  mov rdx, [rbp-72]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-72]
  mov qword ptr [rdx+8], 2
  mov rax, [rbp-16]
  mov rdx, [rbp-72]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rdx, [rbp-72]
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  mov qword ptr [rbp-72], 0
  mov qword ptr [rbp-80], rax
  mov rdi, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov rsi, rax
  mov qword ptr [rbp-80], 0
  call vuna_Vunac_x46_Base_x46_Encoding_x46_thenPair
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_decDecl_lam607
vuna_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_decDecl_lam607:
  push rbx
  push r12
  push rbp
  mov rbp, rsp
  sub rsp, 368
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-368], 0
  mov qword ptr [rbp-80], 0
  mov qword ptr [rbp-72], 0
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-16], 0
  mov rbx, [rdi+16]
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  mov rdi, [rip + rt_caf_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_declTags]
  mov rsi, [rbp-24]
  call vuna_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_tagOfIndex
  mov qword ptr [rbp-48], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-56], rax
  cmp qword ptr [rbp-56], 1
  jne .L608
  mov rdx, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rdx, [rdx+8]
  mov r12, [rdx]
  cmp r12, 7
  jne .L610
  mov rax, rbx
  sub rax, 1
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-88], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-96], rax
  mov rdi, [rbp-88]
  mov rsi, rax
  mov qword ptr [rbp-96], 0
  call vuna_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_decExprList
  mov qword ptr [rbp-104], rax
  call rt_alloc32
  mov qword ptr [rbp-112], rax
  lea rax, [rip + vuna_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_decDecl_lam612]
  mov rdx, [rbp-112]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-112]
  mov qword ptr [rdx+8], 2
  mov rax, rbx
  mov rdx, [rbp-112]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-112], 0
  mov qword ptr [rbp-120], rax
  mov rdi, [rbp-104]
  mov qword ptr [rbp-104], 0
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  pop r12
  pop rbx
  jmp vuna_Vunac_x46_Base_x46_Encoding_x46_thenPair
  .L610:
  cmp r12, 6
  jne .L615
  mov rax, rbx
  sub rax, 1
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-128], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-136], rax
  mov rdi, [rbp-128]
  mov rsi, rax
  mov qword ptr [rbp-136], 0
  call vuna_Vunac_x46_Base_x46_Encoding_x46_decStr
  mov qword ptr [rbp-144], rax
  call rt_alloc32
  mov qword ptr [rbp-152], rax
  lea rax, [rip + vuna_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_decDecl_lam617]
  mov rdx, [rbp-152]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-152]
  mov qword ptr [rdx+8], 2
  mov rax, rbx
  mov rdx, [rbp-152]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-152], 0
  mov qword ptr [rbp-160], rax
  mov rdi, [rbp-144]
  mov qword ptr [rbp-144], 0
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  pop r12
  pop rbx
  jmp vuna_Vunac_x46_Base_x46_Encoding_x46_thenPair
  .L615:
  cmp r12, 5
  jne .L621
  mov rax, rbx
  sub rax, 1
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-168], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-176], rax
  mov rdi, [rbp-168]
  mov rsi, rax
  mov qword ptr [rbp-176], 0
  call vuna_Vunac_x46_Base_x46_Encoding_x46_decStr
  mov qword ptr [rbp-184], rax
  call rt_alloc32
  mov qword ptr [rbp-192], rax
  lea rax, [rip + vuna_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_decDecl_lam623]
  mov rdx, [rbp-192]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-192]
  mov qword ptr [rdx+8], 2
  mov rax, rbx
  mov rdx, [rbp-192]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-192], 0
  mov qword ptr [rbp-200], rax
  mov rdi, [rbp-184]
  mov qword ptr [rbp-184], 0
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  pop r12
  pop rbx
  jmp vuna_Vunac_x46_Base_x46_Encoding_x46_thenPair
  .L621:
  cmp r12, 4
  jne .L629
  mov rax, rbx
  sub rax, 1
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-208], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-216], rax
  mov rdi, [rbp-208]
  mov rsi, rax
  mov qword ptr [rbp-216], 0
  call vuna_Vunac_x46_Base_x46_Encoding_x46_decStr
  mov qword ptr [rbp-224], rax
  call rt_alloc32
  mov qword ptr [rbp-232], rax
  lea rax, [rip + vuna_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_decDecl_lam631]
  mov rdx, [rbp-232]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-232]
  mov qword ptr [rdx+8], 2
  mov rax, rbx
  mov rdx, [rbp-232]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-232], 0
  mov qword ptr [rbp-240], rax
  mov rdi, [rbp-224]
  mov qword ptr [rbp-224], 0
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  pop r12
  pop rbx
  jmp vuna_Vunac_x46_Base_x46_Encoding_x46_thenPair
  .L629:
  cmp r12, 3
  jne .L634
  mov rax, rbx
  sub rax, 1
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-248], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-256], rax
  mov rdi, [rbp-248]
  mov rsi, rax
  mov qword ptr [rbp-256], 0
  call vuna_Vunac_x46_Base_x46_Encoding_x46_decStr
  mov qword ptr [rbp-264], rax
  call rt_alloc32
  mov qword ptr [rbp-272], rax
  lea rax, [rip + vuna_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_decDecl_lam636]
  mov rdx, [rbp-272]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-272]
  mov qword ptr [rdx+8], 2
  mov rax, rbx
  mov rdx, [rbp-272]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-272], 0
  mov qword ptr [rbp-280], rax
  mov rdi, [rbp-264]
  mov qword ptr [rbp-264], 0
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  pop r12
  pop rbx
  jmp vuna_Vunac_x46_Base_x46_Encoding_x46_thenPair
  .L634:
  cmp r12, 2
  jne .L639
  lea rax, [rip + rt_zero_ctor]
  jmp .L640
  .L639:
  cmp r12, 1
  jne .L641
  mov rax, rbx
  sub rax, 1
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-288], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-296], rax
  mov rdi, [rbp-288]
  mov rsi, rax
  mov qword ptr [rbp-296], 0
  call vuna_Vunac_x46_Base_x46_Encoding_x46_decStr
  mov qword ptr [rbp-304], rax
  call rt_alloc32
  mov qword ptr [rbp-312], rax
  lea rax, [rip + vuna_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_decDecl_lam643]
  mov rdx, [rbp-312]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-312]
  mov qword ptr [rdx+8], 2
  mov rax, rbx
  mov rdx, [rbp-312]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-312], 0
  mov qword ptr [rbp-320], rax
  mov rdi, [rbp-304]
  mov qword ptr [rbp-304], 0
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  pop r12
  pop rbx
  jmp vuna_Vunac_x46_Base_x46_Encoding_x46_thenPair
  .L641:
  test r12, r12
  jne .L645
  mov rax, rbx
  sub rax, 1
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-328], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-336], rax
  mov rdi, [rbp-328]
  mov rsi, rax
  mov qword ptr [rbp-336], 0
  call vuna_Vunac_x46_Base_x46_Encoding_x46_decStr
  mov qword ptr [rbp-344], rax
  call rt_alloc32
  mov qword ptr [rbp-352], rax
  lea rax, [rip + vuna_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_decDecl_lam647]
  mov rdx, [rbp-352]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-352]
  mov qword ptr [rdx+8], 2
  mov rax, rbx
  mov rdx, [rbp-352]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-352], 0
  mov qword ptr [rbp-360], rax
  mov rdi, [rbp-344]
  mov qword ptr [rbp-344], 0
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  pop r12
  pop rbx
  jmp vuna_Vunac_x46_Base_x46_Encoding_x46_thenPair
  .L645:
  call rt_trap_impossible
  .L646:
  .L642:
  .L640:
  .L635:
  .L630:
  .L622:
  .L616:
  .L611:
  jmp .L609
  .L608:
  cmp qword ptr [rbp-56], 0
  jne .L656
  lea rax, [rip + rt_zero_ctor]
  jmp .L657
  .L656:
  call rt_trap_impossible
  .L657:
  .L609:
  mov rsp, rbp
  pop rbp
  pop r12
  pop rbx
  ret
.globl vuna_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_decDecl
vuna_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_decDecl:
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 48
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], 0
  mov rbx, rdi
  mov qword ptr [rbp-24], rsi
  .L604:
  test rbx, rbx
  jg .L605
  .L604x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L606
  .L605:
  mov rdi, rbx
  mov rsi, [rbp-24]
  mov qword ptr [rbp-24], 0
  call vuna_Vunac_x46_Base_x46_Encoding_x46_decTag
  mov qword ptr [rbp-32], rax
  call rt_alloc32
  mov qword ptr [rbp-40], rax
  lea rax, [rip + vuna_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_decDecl_lam607]
  mov rdx, [rbp-40]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-40]
  mov qword ptr [rdx+8], 2
  mov rax, rbx
  mov rdx, [rbp-40]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-48], rax
  mov rdi, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Vunac_x46_Base_x46_Encoding_x46_thenPair
  .L606:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_decDecls
vuna_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_decDecls:
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 112
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-16], 0
  mov rbx, rdi
  mov qword ptr [rbp-24], rsi
  .L658:
  test rbx, rbx
  jg .L659
  .L658x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L660
  .L659:
  mov rdi, rbx
  mov rsi, [rbp-24]
  mov qword ptr [rbp-24], 0
  call vuna_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_decListHead
  mov qword ptr [rbp-40], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-48], rax
  cmp qword ptr [rbp-48], 1
  jne .L661
  mov rdx, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-64], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-72], rax
  mov rdx, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-80], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-88], rax
  mov rax, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov qword ptr [rbp-96], rax
  mov rax, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov qword ptr [rbp-104], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-112], rax
  mov rdi, [rbp-88]
  mov rsi, [rbp-96]
  mov qword ptr [rbp-96], 0
  mov rdx, [rbp-104]
  mov qword ptr [rbp-104], 0
  mov rcx, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_decDeclsItems
  .L661:
  cmp qword ptr [rbp-48], 0
  jne .L663
  .L661x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L664
  .L663:
  call rt_trap_impossible
  .L664:
  .L662:
  .L660:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_decDeclsItems
vuna_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_decDeclsItems:
  push rbx
  push r12
  push rbp
  mov rbp, rsp
  sub rsp, 176
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-128], 0
  mov qword ptr [rbp-104], 0
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-16], 0
  mov rbx, rdi
  mov r12, rsi
  mov qword ptr [rbp-32], rdx
  mov qword ptr [rbp-40], rcx
  .L665:
  test rbx, rbx
  jg .L666
  .L665x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L667
  .L666:
  test r12, r12
  jg .L668
  .L666x:
  mov rdi, [rbp-40]
  mov qword ptr [rbp-40], 0
  call vuna_Base_x46_Data_x46_List_x46_reverse
  mov qword ptr [rbp-48], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-56], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-64], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rdx, [rbp-64]
  mov qword ptr [rdx], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov rdx, [rbp-64]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-72], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-80], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov rdx, [rbp-80]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-80], 0
  jmp .L669
  .L668:
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-88], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-96], rax
  mov rdi, [rbp-88]
  mov rsi, rax
  call vuna_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_decDecl
  mov qword ptr [rbp-112], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-120], rax
  cmp qword ptr [rbp-120], 1
  jne .L670
  mov rdx, [rbp-112]
  mov qword ptr [rbp-112], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-136], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-144], rax
  mov rdx, [rbp-136]
  mov rax, [rdx+8]
  mov qword ptr [rbp-152], rax
  sub rbx, 1
  sub r12, 1
  mov rax, [rbp-152]
  mov qword ptr [rbp-32], rax
  mov rax, [rbp-144]
  mov qword ptr [rbp-160], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-168], rax
  call rt_alloc32
  mov qword ptr [rbp-176], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-160]
  mov rdx, [rbp-176]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-168]
  mov rdx, [rbp-176]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-40], rdx
  jmp .L665
  .L670:
  cmp qword ptr [rbp-120], 0
  jne .L672
  .L670x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L673
  .L672:
  call rt_trap_impossible
  .L673:
  .L671:
  .L669:
  .L667:
  mov rsp, rbp
  pop rbp
  pop r12
  pop rbx
  ret
.globl vuna_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_encImport
vuna_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_encImport:
  push rbp
  mov rbp, rsp
  sub rsp, 112
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L674:
  mov rax, [rbp-16]
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-48], rax
  mov rdx, rax
  mov rax, [rdx+8]
  mov qword ptr [rbp-56], rax
  lea rax, [rip + vuna_static_vuna_gv_Vunac_x46_Base_x46_Encoding_x46_encStr_2]
  mov qword ptr [rbp-64], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-72], rax
  mov rdx, rax
  mov rax, [rdx+16]
  mov qword ptr [rbp-80], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-88], rax
  mov rdi, [rbp-64]
  mov rsi, [rbp-80]
  mov rdx, rax
  call vuna_Vunac_x46_Base_x46_Encoding_x46_encMaybe
  mov qword ptr [rbp-96], rax
  mov rdi, [rbp-56]
  mov rsi, rax
  call vuna_Vunac_x46_Base_x46_Encoding_x46_encBool
  mov qword ptr [rbp-104], rax
  mov rdi, [rbp-40]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vunac_x46_Base_x46_Encoding_x46_encStr
.globl vuna_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_encFixity
vuna_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_encFixity:
  push rbp
  mov rbp, rsp
  sub rsp, 96
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L675:
  mov rax, [rbp-16]
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-48], rax
  mov rdx, rax
  mov rax, [rdx+8]
  mov qword ptr [rbp-56], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-64], rax
  mov rdx, rax
  mov rax, [rdx+16]
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-80], rax
  mov rdi, [rbp-72]
  mov rsi, rax
  call vuna_Vunac_x46_Base_x46_Encoding_x46_encInt
  mov qword ptr [rbp-88], rax
  mov rdi, [rbp-56]
  mov rsi, rax
  call vuna_Vunac_x46_Base_x46_Encoding_x46_encInt
  mov qword ptr [rbp-96], rax
  mov rdi, [rbp-40]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vunac_x46_Base_x46_Encoding_x46_encStr
.globl vuna_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_encMacroDecl
vuna_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_encMacroDecl:
  push rbp
  mov rbp, rsp
  sub rsp, 112
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L676:
  mov rax, [rbp-16]
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  lea rax, [rip + vuna_static_vuna_gv_Vunac_x46_Base_x46_Encoding_x46_encStr_2]
  mov qword ptr [rbp-48], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-56], rax
  mov rdx, rax
  mov rax, [rdx+8]
  mov qword ptr [rbp-64], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-72], rax
  mov rdx, rax
  mov rax, [rdx+16]
  mov qword ptr [rbp-80], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-88], rax
  mov rdi, [rbp-80]
  mov rsi, rax
  call vuna_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_encExpr
  mov qword ptr [rbp-96], rax
  mov rdi, [rbp-48]
  mov rsi, [rbp-64]
  mov rdx, rax
  call vuna_Vunac_x46_Base_x46_Encoding_x46_encList
  mov qword ptr [rbp-104], rax
  mov rdi, [rbp-40]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vunac_x46_Base_x46_Encoding_x46_encStr
.globl vuna_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_decImport_lam680
vuna_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_decImport_lam680:
  push rbp
  mov rbp, rsp
  sub rsp, 128
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-128], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov rax, [rdi+24]
  mov qword ptr [rbp-24], rax
  mov qword ptr [rbp-32], rsi
  mov qword ptr [rbp-40], rdx
  mov rax, [rbp-16]
  mov qword ptr [rbp-48], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-56], rax
  mov rax, rsi
  mov qword ptr [rbp-64], rax
  mov rax, [rip + rt_caf_Vunac_x46_Frontend_x46_Ast_x46_noNodeRef]
  mov qword ptr [rbp-72], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-80], rax
  mov rax, [rbp-48]
  mov rdx, [rbp-80]
  mov qword ptr [rdx], rax
  mov rax, [rbp-56]
  mov rdx, [rbp-80]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-64]
  mov rdx, [rbp-80]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-72]
  mov rdx, [rbp-80]
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  mov qword ptr [rbp-88], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-96], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-104], rax
  mov rax, [rbp-88]
  mov rdx, [rbp-104]
  mov qword ptr [rdx], rax
  mov rax, [rbp-96]
  mov rdx, [rbp-104]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-112], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-120], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-112]
  mov rdx, [rbp-120]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_decImport_lam679
vuna_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_decImport_lam679:
  push rbp
  mov rbp, rsp
  sub rsp, 96
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-96], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov rax, [rdi+24]
  mov qword ptr [rbp-24], rax
  mov qword ptr [rbp-32], rsi
  mov qword ptr [rbp-40], rdx
  lea rax, [rip + vuna_static_vuna_gv_Vunac_x46_Base_x46_Encoding_x46_decStr_2]
  mov qword ptr [rbp-48], rax
  mov rax, [rbp-16]
  sub rax, 1
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-56], rax
  mov rax, rdx
  mov qword ptr [rbp-64], rax
  mov rdi, [rbp-48]
  mov rsi, [rbp-56]
  mov rdx, rax
  call vuna_Vunac_x46_Base_x46_Encoding_x46_decMaybe
  mov qword ptr [rbp-72], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-80], rax
  lea rax, [rip + vuna_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_decImport_lam680]
  mov rdx, [rbp-80]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-80]
  mov qword ptr [rdx+8], 2
  mov rax, [rbp-24]
  mov rdx, [rbp-80]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-32]
  mov rdx, [rbp-80]
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  mov qword ptr [rbp-88], rax
  mov rdi, [rbp-72]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vunac_x46_Base_x46_Encoding_x46_thenPair
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_decImport_lam678
vuna_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_decImport_lam678:
  push rbp
  mov rbp, rsp
  sub rsp, 80
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-80], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  mov rax, [rbp-16]
  sub rax, 1
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-40], rax
  mov rax, rdx
  mov qword ptr [rbp-48], rax
  mov rdi, [rbp-40]
  mov rsi, rax
  call vuna_Vunac_x46_Base_x46_Encoding_x46_decBool
  mov qword ptr [rbp-56], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-64], rax
  lea rax, [rip + vuna_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_decImport_lam679]
  mov rdx, [rbp-64]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-64]
  mov qword ptr [rdx+8], 2
  mov rax, [rbp-16]
  mov rdx, [rbp-64]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-24]
  mov rdx, [rbp-64]
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  mov qword ptr [rbp-72], rax
  mov rdi, [rbp-56]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vunac_x46_Base_x46_Encoding_x46_thenPair
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_decImport
vuna_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_decImport:
  push rbp
  mov rbp, rsp
  sub rsp, 64
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L677:
  mov rax, [rbp-16]
  sub rax, 1
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-32], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-40], rax
  mov rdi, [rbp-32]
  mov rsi, rax
  call vuna_Vunac_x46_Base_x46_Encoding_x46_decStr
  mov qword ptr [rbp-48], rax
  call rt_alloc32
  mov qword ptr [rbp-56], rax
  lea rax, [rip + vuna_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_decImport_lam678]
  mov rdx, [rbp-56]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-56]
  mov qword ptr [rdx+8], 2
  mov rax, [rbp-16]
  mov rdx, [rbp-56]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-64], rax
  mov rdi, [rbp-48]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vunac_x46_Base_x46_Encoding_x46_thenPair
.globl vuna_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_decFixity_lam684
vuna_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_decFixity_lam684:
  push rbp
  mov rbp, rsp
  sub rsp, 128
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-128], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov rax, [rdi+24]
  mov qword ptr [rbp-24], rax
  mov qword ptr [rbp-32], rsi
  mov qword ptr [rbp-40], rdx
  mov rax, [rbp-16]
  mov qword ptr [rbp-48], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-56], rax
  mov rax, rsi
  mov qword ptr [rbp-64], rax
  mov rax, [rip + rt_caf_Vunac_x46_Frontend_x46_Ast_x46_noNodeRef]
  mov qword ptr [rbp-72], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-80], rax
  mov rax, [rbp-48]
  mov rdx, [rbp-80]
  mov qword ptr [rdx], rax
  mov rax, [rbp-56]
  mov rdx, [rbp-80]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-64]
  mov rdx, [rbp-80]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-72]
  mov rdx, [rbp-80]
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  mov qword ptr [rbp-88], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-96], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-104], rax
  mov rax, [rbp-88]
  mov rdx, [rbp-104]
  mov qword ptr [rdx], rax
  mov rax, [rbp-96]
  mov rdx, [rbp-104]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-112], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-120], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-112]
  mov rdx, [rbp-120]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_decFixity_lam683
vuna_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_decFixity_lam683:
  push rbp
  mov rbp, rsp
  sub rsp, 80
  mov qword ptr [rbp-8], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov rax, [rdi+24]
  mov qword ptr [rbp-24], rax
  mov qword ptr [rbp-32], rsi
  mov qword ptr [rbp-40], rdx
  mov rax, [rbp-16]
  sub rax, 1
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-48], rax
  mov rax, rdx
  mov qword ptr [rbp-56], rax
  mov rdi, [rbp-48]
  mov rsi, rax
  call vuna_Vunac_x46_Base_x46_Encoding_x46_decInt
  mov qword ptr [rbp-64], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-72], rax
  lea rax, [rip + vuna_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_decFixity_lam684]
  mov rdx, [rbp-72]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-72]
  mov qword ptr [rdx+8], 2
  mov rax, [rbp-24]
  mov rdx, [rbp-72]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-32]
  mov rdx, [rbp-72]
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  mov qword ptr [rbp-80], rax
  mov rdi, [rbp-64]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vunac_x46_Base_x46_Encoding_x46_thenPair
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_decFixity_lam682
vuna_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_decFixity_lam682:
  push rbp
  mov rbp, rsp
  sub rsp, 80
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-80], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  mov rax, [rbp-16]
  sub rax, 1
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-40], rax
  mov rax, rdx
  mov qword ptr [rbp-48], rax
  mov rdi, [rbp-40]
  mov rsi, rax
  call vuna_Vunac_x46_Base_x46_Encoding_x46_decInt
  mov qword ptr [rbp-56], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-64], rax
  lea rax, [rip + vuna_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_decFixity_lam683]
  mov rdx, [rbp-64]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-64]
  mov qword ptr [rdx+8], 2
  mov rax, [rbp-16]
  mov rdx, [rbp-64]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-24]
  mov rdx, [rbp-64]
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  mov qword ptr [rbp-72], rax
  mov rdi, [rbp-56]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vunac_x46_Base_x46_Encoding_x46_thenPair
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_decFixity
vuna_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_decFixity:
  push rbp
  mov rbp, rsp
  sub rsp, 64
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L681:
  mov rax, [rbp-16]
  sub rax, 1
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-32], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-40], rax
  mov rdi, [rbp-32]
  mov rsi, rax
  call vuna_Vunac_x46_Base_x46_Encoding_x46_decStr
  mov qword ptr [rbp-48], rax
  call rt_alloc32
  mov qword ptr [rbp-56], rax
  lea rax, [rip + vuna_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_decFixity_lam682]
  mov rdx, [rbp-56]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-56]
  mov qword ptr [rdx+8], 2
  mov rax, [rbp-16]
  mov rdx, [rbp-56]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-64], rax
  mov rdi, [rbp-48]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vunac_x46_Base_x46_Encoding_x46_thenPair
.globl vuna_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_decMacroDecl_lam688
vuna_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_decMacroDecl_lam688:
  push rbp
  mov rbp, rsp
  sub rsp, 128
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-128], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov rax, [rdi+24]
  mov qword ptr [rbp-24], rax
  mov qword ptr [rbp-32], rsi
  mov qword ptr [rbp-40], rdx
  mov rax, [rbp-16]
  mov qword ptr [rbp-48], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-56], rax
  mov rax, rsi
  mov qword ptr [rbp-64], rax
  mov rax, [rip + rt_caf_Vunac_x46_Frontend_x46_Ast_x46_noNodeRef]
  mov qword ptr [rbp-72], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-80], rax
  mov rax, [rbp-48]
  mov rdx, [rbp-80]
  mov qword ptr [rdx], rax
  mov rax, [rbp-56]
  mov rdx, [rbp-80]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-64]
  mov rdx, [rbp-80]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-72]
  mov rdx, [rbp-80]
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  mov qword ptr [rbp-88], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-96], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-104], rax
  mov rax, [rbp-88]
  mov rdx, [rbp-104]
  mov qword ptr [rdx], rax
  mov rax, [rbp-96]
  mov rdx, [rbp-104]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-112], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-120], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-112]
  mov rdx, [rbp-120]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_decMacroDecl_lam687
vuna_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_decMacroDecl_lam687:
  push rbp
  mov rbp, rsp
  sub rsp, 80
  mov qword ptr [rbp-8], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov rax, [rdi+24]
  mov qword ptr [rbp-24], rax
  mov qword ptr [rbp-32], rsi
  mov qword ptr [rbp-40], rdx
  mov rax, [rbp-16]
  sub rax, 1
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-48], rax
  mov rax, rdx
  mov qword ptr [rbp-56], rax
  mov rdi, [rbp-48]
  mov rsi, rax
  call vuna_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_decExpr
  mov qword ptr [rbp-64], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-72], rax
  lea rax, [rip + vuna_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_decMacroDecl_lam688]
  mov rdx, [rbp-72]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-72]
  mov qword ptr [rdx+8], 2
  mov rax, [rbp-24]
  mov rdx, [rbp-72]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-32]
  mov rdx, [rbp-72]
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  mov qword ptr [rbp-80], rax
  mov rdi, [rbp-64]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vunac_x46_Base_x46_Encoding_x46_thenPair
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_decMacroDecl_lam686
vuna_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_decMacroDecl_lam686:
  push rbp
  mov rbp, rsp
  sub rsp, 80
  mov qword ptr [rbp-8], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  lea rax, [rip + vuna_static_vuna_gv_Vunac_x46_Base_x46_Encoding_x46_decStr_2]
  mov qword ptr [rbp-40], rax
  mov rax, [rbp-16]
  sub rax, 1
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-48], rax
  mov rax, rdx
  mov qword ptr [rbp-56], rax
  mov rdi, [rbp-40]
  mov rsi, [rbp-48]
  mov rdx, rax
  call vuna_Vunac_x46_Base_x46_Encoding_x46_decList
  mov qword ptr [rbp-64], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-72], rax
  lea rax, [rip + vuna_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_decMacroDecl_lam687]
  mov rdx, [rbp-72]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-72]
  mov qword ptr [rdx+8], 2
  mov rax, [rbp-16]
  mov rdx, [rbp-72]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-24]
  mov rdx, [rbp-72]
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  mov qword ptr [rbp-80], rax
  mov rdi, [rbp-64]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vunac_x46_Base_x46_Encoding_x46_thenPair
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_decMacroDecl
vuna_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_decMacroDecl:
  push rbp
  mov rbp, rsp
  sub rsp, 64
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L685:
  mov rax, [rbp-16]
  sub rax, 1
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-32], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-40], rax
  mov rdi, [rbp-32]
  mov rsi, rax
  call vuna_Vunac_x46_Base_x46_Encoding_x46_decStr
  mov qword ptr [rbp-48], rax
  call rt_alloc32
  mov qword ptr [rbp-56], rax
  lea rax, [rip + vuna_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_decMacroDecl_lam686]
  mov rdx, [rbp-56]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-56]
  mov qword ptr [rdx+8], 2
  mov rax, [rbp-16]
  mov rdx, [rbp-56]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-64], rax
  mov rdi, [rbp-48]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vunac_x46_Base_x46_Encoding_x46_thenPair
.globl vuna_gv_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_encExpr
vuna_gv_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_encExpr:
  mov rdi, rsi
  mov rsi, rdx
  jmp vuna_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_encExpr
.globl vuna_gv_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_encImport
vuna_gv_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_encImport:
  mov rdi, rsi
  mov rsi, rdx
  jmp vuna_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_encImport
.globl vuna_gv_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_encFixity
vuna_gv_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_encFixity:
  mov rdi, rsi
  mov rsi, rdx
  jmp vuna_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_encFixity
.globl vuna_gv_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_encMacroDecl
vuna_gv_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_encMacroDecl:
  mov rdi, rsi
  mov rsi, rdx
  jmp vuna_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_encMacroDecl
.globl vuna_gv_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_encDecl
vuna_gv_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_encDecl:
  mov rdi, rsi
  mov rsi, rdx
  jmp vuna_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_encDecl
.globl vuna_gv_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_decImport
vuna_gv_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_decImport:
  mov rdi, rsi
  mov rsi, rdx
  jmp vuna_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_decImport
.globl vuna_gv_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_decFixity
vuna_gv_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_decFixity:
  mov rdi, rsi
  mov rsi, rdx
  jmp vuna_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_decFixity
.globl vuna_gv_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_decMacroDecl
vuna_gv_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_decMacroDecl:
  mov rdi, rsi
  mov rsi, rdx
  jmp vuna_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_decMacroDecl
.globl vuna_gv_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_decDecl
vuna_gv_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_decDecl:
  mov rdi, rsi
  mov rsi, rdx
  jmp vuna_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_decDecl
.globl vuna_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_encTagAt_x36_s9236
vuna_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_encTagAt_x36_s9236:
  push rbp
  mov rbp, rsp
  sub rsp, 48
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  .p2align 4
  .L689:
  mov rdi, [rip + rt_caf_Eq_e3b81211eb806eeb_Vunac_x36_46_x36_Frontend_x36_46_x36_Canonical_x36_46_x36_Ast_x36_46_x36_QtyTag]
  mov rsi, [rbp-16]
  mov rdx, [rbp-24]
  call vuna_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_tagIndexOf
  mov qword ptr [rbp-40], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-48], rax
  mov rdi, [rbp-40]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vunac_x46_Base_x46_Encoding_x46_encTag
.globl vuna_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_encTagAt_x36_s9237
vuna_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_encTagAt_x36_s9237:
  push rbp
  mov rbp, rsp
  sub rsp, 48
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  .p2align 4
  .L690:
  mov rdi, [rip + rt_caf_Eq_e3b81211eb806eeb_Vunac_x36_46_x36_Frontend_x36_46_x36_Canonical_x36_46_x36_Ast_x36_46_x36_DataKindTag]
  mov rsi, [rbp-16]
  mov rdx, [rbp-24]
  call vuna_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_tagIndexOf
  mov qword ptr [rbp-40], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-48], rax
  mov rdi, [rbp-40]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vunac_x46_Base_x46_Encoding_x46_encTag
.section .note.GNU-stack,"",@progbits
