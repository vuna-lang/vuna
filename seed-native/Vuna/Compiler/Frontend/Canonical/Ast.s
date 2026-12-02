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
.globl vuna_Vuna_x46_Compiler_x46_Frontend_x46_Canonical_x46_Ast_x46_noSpan
vuna_Vuna_x46_Compiler_x46_Frontend_x46_Canonical_x46_Ast_x46_noSpan:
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
.globl vuna_Vuna_x46_Compiler_x46_Frontend_x46_Canonical_x46_Ast_x46_encQty
vuna_Vuna_x46_Compiler_x46_Frontend_x46_Canonical_x46_Ast_x46_encQty:
  push rbp
  mov rbp, rsp
  sub rsp, 48
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L0:
  mov rdx, [rbp-16]
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 1
  jne .L1
  mov rdi, 1
  mov rsi, [rbp-24]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Bytes_x46_encTag
  .L1:
  cmp qword ptr [rbp-40], 0
  jne .L3
  .L1x:
  mov rdi, 0
  mov rsi, [rbp-24]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Bytes_x46_encTag
  .L3:
  call rt_trap_impossible
  .L4:
  .L2:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Frontend_x46_Canonical_x46_Ast_x46_encDataKind
vuna_Vuna_x46_Compiler_x46_Frontend_x46_Canonical_x46_Ast_x46_encDataKind:
  push rbp
  mov rbp, rsp
  sub rsp, 48
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L5:
  mov rdx, [rbp-16]
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 1
  jne .L6
  mov rdi, 1
  mov rsi, [rbp-24]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Bytes_x46_encTag
  .L6:
  cmp qword ptr [rbp-40], 0
  jne .L8
  .L6x:
  mov rdi, 0
  mov rsi, [rbp-24]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Bytes_x46_encTag
  .L8:
  call rt_trap_impossible
  .L9:
  .L7:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Frontend_x46_Canonical_x46_Ast_x46_encDataStyle
vuna_Vuna_x46_Compiler_x46_Frontend_x46_Canonical_x46_Ast_x46_encDataStyle:
  push rbp
  mov rbp, rsp
  sub rsp, 48
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L10:
  mov rdx, [rbp-16]
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 1
  jne .L11
  mov rdi, 1
  mov rsi, [rbp-24]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Bytes_x46_encTag
  .L11:
  cmp qword ptr [rbp-40], 0
  jne .L13
  .L11x:
  mov rdi, 0
  mov rsi, [rbp-24]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Bytes_x46_encTag
  .L13:
  call rt_trap_impossible
  .L14:
  .L12:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Frontend_x46_Canonical_x46_Ast_x46_encMaybeQty
vuna_Vuna_x46_Compiler_x46_Frontend_x46_Canonical_x46_Ast_x46_encMaybeQty:
  push rbp
  mov rbp, rsp
  sub rsp, 96
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L15:
  mov rax, [rbp-16]
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 1
  jne .L16
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-48], rax
  lea rax, [rip + .Llit_1]
  mov qword ptr [rbp-56], rax
  mov rdi, [rbp-48]
  mov rsi, [rbp-24]
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Canonical_x46_Ast_x46_encQty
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
  jmp .L17
  .L16:
  cmp qword ptr [rbp-40], 0
  jne .L18
  .L16x:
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
  jmp .L19
  .L18:
  call rt_trap_impossible
  .L19:
  .L17:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Frontend_x46_Canonical_x46_Ast_x46_encStrListGo
vuna_Vuna_x46_Compiler_x46_Frontend_x46_Canonical_x46_Ast_x46_encStrListGo:
  push rbp
  mov rbp, rsp
  sub rsp, 80
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-80], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L20:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 1
  jne .L21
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
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Canonical_x46_Ast_x46_encStrListGo
  mov qword ptr [rbp-72], rax
  mov rdi, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Bytes_x46_encStr
  .L21:
  cmp qword ptr [rbp-40], 0
  jne .L23
  .L21x:
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  jmp .L24
  .L23:
  call rt_trap_impossible
  .L24:
  .L22:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Frontend_x46_Canonical_x46_Ast_x46_encStrList
vuna_Vuna_x46_Compiler_x46_Frontend_x46_Canonical_x46_Ast_x46_encStrList:
  push rbp
  mov rbp, rsp
  sub rsp, 64
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L25:
  lea rax, [rip + .Llit_3]
  mov qword ptr [rbp-32], rax
  mov rdi, [rbp-16]
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Bytes_x46_lenOf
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
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Canonical_x46_Ast_x46_encStrListGo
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
.globl vuna_Vuna_x46_Compiler_x46_Frontend_x46_Canonical_x46_Ast_x46_encPatList
vuna_Vuna_x46_Compiler_x46_Frontend_x46_Canonical_x46_Ast_x46_encPatList:
  push rbp
  mov rbp, rsp
  sub rsp, 64
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L26:
  lea rax, [rip + .Llit_3]
  mov qword ptr [rbp-32], rax
  mov rdi, [rbp-16]
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Bytes_x46_lenOf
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
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Canonical_x46_Ast_x46_encPatListGo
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
.globl vuna_Vuna_x46_Compiler_x46_Frontend_x46_Canonical_x46_Ast_x46_encPatListGo
vuna_Vuna_x46_Compiler_x46_Frontend_x46_Canonical_x46_Ast_x46_encPatListGo:
  push rbp
  mov rbp, rsp
  sub rsp, 80
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-80], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L27:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 1
  jne .L28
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
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Canonical_x46_Ast_x46_encPatListGo
  mov qword ptr [rbp-72], rax
  mov rdi, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Frontend_x46_Canonical_x46_Ast_x46_encPat
  .L28:
  cmp qword ptr [rbp-40], 0
  jne .L30
  .L28x:
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  jmp .L31
  .L30:
  call rt_trap_impossible
  .L31:
  .L29:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Frontend_x46_Canonical_x46_Ast_x46_encStrPatList
vuna_Vuna_x46_Compiler_x46_Frontend_x46_Canonical_x46_Ast_x46_encStrPatList:
  push rbp
  mov rbp, rsp
  sub rsp, 64
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L32:
  lea rax, [rip + .Llit_3]
  mov qword ptr [rbp-32], rax
  mov rdi, [rbp-16]
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Bytes_x46_lenOf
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
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Canonical_x46_Ast_x46_encStrPatListGo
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
.globl vuna_Vuna_x46_Compiler_x46_Frontend_x46_Canonical_x46_Ast_x46_encStrPatListGo
vuna_Vuna_x46_Compiler_x46_Frontend_x46_Canonical_x46_Ast_x46_encStrPatListGo:
  push rbp
  mov rbp, rsp
  sub rsp, 112
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L33:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 1
  jne .L34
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
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Canonical_x46_Ast_x46_encStrPatListGo
  mov qword ptr [rbp-104], rax
  mov rdi, [rbp-96]
  mov qword ptr [rbp-96], 0
  mov rsi, rax
  mov qword ptr [rbp-104], 0
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Canonical_x46_Ast_x46_encPat
  mov qword ptr [rbp-112], rax
  mov rdi, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Bytes_x46_encStr
  .L34:
  cmp qword ptr [rbp-40], 0
  jne .L36
  .L34x:
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  jmp .L37
  .L36:
  call rt_trap_impossible
  .L37:
  .L35:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Frontend_x46_Canonical_x46_Ast_x46_encPat
vuna_Vuna_x46_Compiler_x46_Frontend_x46_Canonical_x46_Ast_x46_encPat:
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 320
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-320], 0
  mov qword ptr [rbp-296], 0
  mov qword ptr [rbp-248], 0
  mov qword ptr [rbp-224], 0
  mov qword ptr [rbp-184], 0
  mov qword ptr [rbp-144], 0
  mov qword ptr [rbp-112], 0
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L38:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov rbx, rax
  cmp rbx, 6
  jne .L39
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-48], rax
  mov rdx, [rbp-32]
  mov rax, [rdx+16]
  mov qword ptr [rbp-56], rax
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+24]
  mov rax, 6
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-80], rax
  mov rdi, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov rsi, [rbp-24]
  mov qword ptr [rbp-24], 0
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Canonical_x46_Ast_x46_encStrPatList
  mov qword ptr [rbp-88], rax
  mov rdi, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov rsi, rax
  mov qword ptr [rbp-88], 0
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Bytes_x46_encStr
  mov qword ptr [rbp-96], rax
  mov rdi, [rbp-72]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Bytes_x46_encTag
  .L39:
  cmp rbx, 5
  jne .L41
  .L39x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-104], rax
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+16]
  mov rax, 5
  mov qword ptr [rbp-120], rax
  mov rdi, [rbp-104]
  mov qword ptr [rbp-104], 0
  mov rsi, [rbp-24]
  mov qword ptr [rbp-24], 0
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Bytes_x46_encStr
  mov qword ptr [rbp-128], rax
  mov rdi, [rbp-120]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Bytes_x46_encTag
  .L41:
  cmp rbx, 4
  jne .L43
  .L41x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-136], rax
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+16]
  mov rax, 4
  mov qword ptr [rbp-152], rax
  mov rdi, [rbp-136]
  mov rsi, [rbp-24]
  mov qword ptr [rbp-24], 0
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Bytes_x46_encInt
  mov qword ptr [rbp-160], rax
  mov rdi, [rbp-152]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Bytes_x46_encTag
  .L43:
  cmp rbx, 3
  jne .L45
  .L43x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-168], rax
  mov rdx, [rbp-32]
  mov rax, [rdx+16]
  mov qword ptr [rbp-176], rax
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+24]
  mov rax, 3
  mov qword ptr [rbp-192], rax
  mov rax, [rbp-168]
  mov qword ptr [rbp-168], 0
  mov qword ptr [rbp-200], rax
  mov rdi, [rbp-176]
  mov qword ptr [rbp-176], 0
  mov rsi, [rbp-24]
  mov qword ptr [rbp-24], 0
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Canonical_x46_Ast_x46_encPatList
  mov qword ptr [rbp-208], rax
  mov rdi, [rbp-200]
  mov qword ptr [rbp-200], 0
  mov rsi, rax
  mov qword ptr [rbp-208], 0
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Bytes_x46_encStr
  mov qword ptr [rbp-216], rax
  mov rdi, [rbp-192]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Bytes_x46_encTag
  .L45:
  cmp rbx, 2
  jne .L47
  .L45x:
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+8]
  mov rdi, 2
  mov rsi, [rbp-24]
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Bytes_x46_encTag
  .L47:
  cmp rbx, 1
  jne .L49
  .L47x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-232], rax
  mov rdx, [rbp-32]
  mov rax, [rdx+16]
  mov qword ptr [rbp-240], rax
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+24]
  mov rax, 1
  mov qword ptr [rbp-256], rax
  mov rax, [rbp-232]
  mov qword ptr [rbp-232], 0
  mov qword ptr [rbp-264], rax
  mov rdi, [rbp-240]
  mov qword ptr [rbp-240], 0
  mov rsi, [rbp-24]
  mov qword ptr [rbp-24], 0
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Canonical_x46_Ast_x46_encPat
  mov qword ptr [rbp-272], rax
  mov rdi, [rbp-264]
  mov qword ptr [rbp-264], 0
  mov rsi, rax
  mov qword ptr [rbp-272], 0
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Bytes_x46_encStr
  mov qword ptr [rbp-280], rax
  mov rdi, [rbp-256]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Bytes_x46_encTag
  .L49:
  test rbx, rbx
  jne .L51
  .L49x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-288], rax
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+16]
  mov rax, 0
  mov qword ptr [rbp-304], rax
  mov rdi, [rbp-288]
  mov qword ptr [rbp-288], 0
  mov rsi, [rbp-24]
  mov qword ptr [rbp-24], 0
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Bytes_x46_encStr
  mov qword ptr [rbp-312], rax
  mov rdi, [rbp-304]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Bytes_x46_encTag
  .L51:
  call rt_trap_impossible
  .L52:
  .L50:
  .L48:
  .L46:
  .L44:
  .L42:
  .L40:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Vuna_x46_Compiler_x46_Frontend_x46_Canonical_x46_Ast_x46_encExprList
vuna_Vuna_x46_Compiler_x46_Frontend_x46_Canonical_x46_Ast_x46_encExprList:
  push rbp
  mov rbp, rsp
  sub rsp, 64
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L53:
  lea rax, [rip + .Llit_3]
  mov qword ptr [rbp-32], rax
  mov rdi, [rbp-16]
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Bytes_x46_lenOf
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
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Canonical_x46_Ast_x46_encExprListGo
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
.globl vuna_Vuna_x46_Compiler_x46_Frontend_x46_Canonical_x46_Ast_x46_encExprListGo
vuna_Vuna_x46_Compiler_x46_Frontend_x46_Canonical_x46_Ast_x46_encExprListGo:
  push rbp
  mov rbp, rsp
  sub rsp, 80
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-80], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L54:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 1
  jne .L55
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
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Canonical_x46_Ast_x46_encExprListGo
  mov qword ptr [rbp-72], rax
  mov rdi, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Frontend_x46_Canonical_x46_Ast_x46_encExpr
  .L55:
  cmp qword ptr [rbp-40], 0
  jne .L57
  .L55x:
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  jmp .L58
  .L57:
  call rt_trap_impossible
  .L58:
  .L56:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Frontend_x46_Canonical_x46_Ast_x46_encPatExprList
vuna_Vuna_x46_Compiler_x46_Frontend_x46_Canonical_x46_Ast_x46_encPatExprList:
  push rbp
  mov rbp, rsp
  sub rsp, 64
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L59:
  lea rax, [rip + .Llit_3]
  mov qword ptr [rbp-32], rax
  mov rdi, [rbp-16]
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Bytes_x46_lenOf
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
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Canonical_x46_Ast_x46_encPatExprListGo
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
.globl vuna_Vuna_x46_Compiler_x46_Frontend_x46_Canonical_x46_Ast_x46_encPatExprListGo
vuna_Vuna_x46_Compiler_x46_Frontend_x46_Canonical_x46_Ast_x46_encPatExprListGo:
  push rbp
  mov rbp, rsp
  sub rsp, 128
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-128], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L60:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 1
  jne .L61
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
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Canonical_x46_Ast_x46_encPatExprListGo
  mov qword ptr [rbp-104], rax
  mov rdi, [rbp-96]
  mov qword ptr [rbp-96], 0
  mov rsi, rax
  mov qword ptr [rbp-104], 0
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Canonical_x46_Ast_x46_encBindingValue
  mov qword ptr [rbp-112], rax
  mov rdi, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov rsi, rax
  mov qword ptr [rbp-112], 0
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Canonical_x46_Ast_x46_encBindingSig
  mov qword ptr [rbp-120], rax
  mov rdi, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Frontend_x46_Canonical_x46_Ast_x46_encPat
  .L61:
  cmp qword ptr [rbp-40], 0
  jne .L63
  .L61x:
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  jmp .L64
  .L63:
  call rt_trap_impossible
  .L64:
  .L62:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Frontend_x46_Canonical_x46_Ast_x46_encBindingSig
vuna_Vuna_x46_Compiler_x46_Frontend_x46_Canonical_x46_Ast_x46_encBindingSig:
  push rbp
  mov rbp, rsp
  sub rsp, 96
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L65:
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
  jne .L66
  mov rdi, 0
  mov rsi, [rbp-24]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Bytes_x46_encTag
  .L66:
  cmp qword ptr [rbp-48], 1
  jne .L68
  .L66x:
  mov rdx, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-56], rax
  mov rax, 1
  mov qword ptr [rbp-64], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-72], rax
  mov rdx, rax
  mov qword ptr [rbp-72], 0
  mov rax, [rdx]
  mov qword ptr [rbp-80], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-88], rax
  mov rdi, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov rsi, rax
  mov qword ptr [rbp-88], 0
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Canonical_x46_Ast_x46_encExpr
  mov qword ptr [rbp-96], rax
  mov rdi, [rbp-64]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Bytes_x46_encTag
  .L68:
  call rt_trap_impossible
  .L69:
  .L67:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Frontend_x46_Canonical_x46_Ast_x46_encBindingValue
vuna_Vuna_x46_Compiler_x46_Frontend_x46_Canonical_x46_Ast_x46_encBindingValue:
  push rbp
  mov rbp, rsp
  sub rsp, 96
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-96], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L70:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 1
  jne .L71
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-48], rax
  mov rax, 1
  mov qword ptr [rbp-56], rax
  mov rdi, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rsi, [rbp-24]
  mov qword ptr [rbp-24], 0
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Canonical_x46_Ast_x46_encClauses
  mov qword ptr [rbp-64], rax
  mov rdi, [rbp-56]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Bytes_x46_encTag
  .L71:
  cmp qword ptr [rbp-40], 0
  jne .L73
  .L71x:
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-72], rax
  mov rax, 0
  mov qword ptr [rbp-80], rax
  mov rdi, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov rsi, [rbp-24]
  mov qword ptr [rbp-24], 0
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Canonical_x46_Ast_x46_encExpr
  mov qword ptr [rbp-88], rax
  mov rdi, [rbp-80]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Bytes_x46_encTag
  .L73:
  call rt_trap_impossible
  .L74:
  .L72:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Frontend_x46_Canonical_x46_Ast_x46_encAltList
vuna_Vuna_x46_Compiler_x46_Frontend_x46_Canonical_x46_Ast_x46_encAltList:
  push rbp
  mov rbp, rsp
  sub rsp, 64
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L75:
  lea rax, [rip + .Llit_3]
  mov qword ptr [rbp-32], rax
  mov rdi, [rbp-16]
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Bytes_x46_lenOf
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
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Canonical_x46_Ast_x46_encAltListGo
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
.globl vuna_Vuna_x46_Compiler_x46_Frontend_x46_Canonical_x46_Ast_x46_encAltListGo
vuna_Vuna_x46_Compiler_x46_Frontend_x46_Canonical_x46_Ast_x46_encAltListGo:
  push rbp
  mov rbp, rsp
  sub rsp, 112
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-112], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L76:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 1
  jne .L77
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
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Canonical_x46_Ast_x46_encAltListGo
  mov qword ptr [rbp-96], rax
  mov rdi, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov rsi, rax
  mov qword ptr [rbp-96], 0
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Canonical_x46_Ast_x46_encExpr
  mov qword ptr [rbp-104], rax
  mov rdi, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Frontend_x46_Canonical_x46_Ast_x46_encPat
  .L77:
  cmp qword ptr [rbp-40], 0
  jne .L79
  .L77x:
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  jmp .L80
  .L79:
  call rt_trap_impossible
  .L80:
  .L78:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Frontend_x46_Canonical_x46_Ast_x46_encClauses
vuna_Vuna_x46_Compiler_x46_Frontend_x46_Canonical_x46_Ast_x46_encClauses:
  push rbp
  mov rbp, rsp
  sub rsp, 64
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L81:
  lea rax, [rip + .Llit_3]
  mov qword ptr [rbp-32], rax
  mov rdi, [rbp-16]
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Bytes_x46_lenOf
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
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Canonical_x46_Ast_x46_encClausesGo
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
.globl vuna_Vuna_x46_Compiler_x46_Frontend_x46_Canonical_x46_Ast_x46_encClausesGo
vuna_Vuna_x46_Compiler_x46_Frontend_x46_Canonical_x46_Ast_x46_encClausesGo:
  push rbp
  mov rbp, rsp
  sub rsp, 112
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-112], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L82:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 1
  jne .L83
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
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Canonical_x46_Ast_x46_encClausesGo
  mov qword ptr [rbp-96], rax
  mov rdi, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov rsi, rax
  mov qword ptr [rbp-96], 0
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Canonical_x46_Ast_x46_encExpr
  mov qword ptr [rbp-104], rax
  mov rdi, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Frontend_x46_Canonical_x46_Ast_x46_encPatList
  .L83:
  cmp qword ptr [rbp-40], 0
  jne .L85
  .L83x:
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  jmp .L86
  .L85:
  call rt_trap_impossible
  .L86:
  .L84:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Frontend_x46_Canonical_x46_Ast_x46_encStmtList
vuna_Vuna_x46_Compiler_x46_Frontend_x46_Canonical_x46_Ast_x46_encStmtList:
  push rbp
  mov rbp, rsp
  sub rsp, 64
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L87:
  lea rax, [rip + .Llit_3]
  mov qword ptr [rbp-32], rax
  mov rdi, [rbp-16]
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Bytes_x46_lenOf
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
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Canonical_x46_Ast_x46_encStmtListGo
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
.globl vuna_Vuna_x46_Compiler_x46_Frontend_x46_Canonical_x46_Ast_x46_encStmtListGo
vuna_Vuna_x46_Compiler_x46_Frontend_x46_Canonical_x46_Ast_x46_encStmtListGo:
  push rbp
  mov rbp, rsp
  sub rsp, 80
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-80], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L88:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 1
  jne .L89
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
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Canonical_x46_Ast_x46_encStmtListGo
  mov qword ptr [rbp-72], rax
  mov rdi, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Frontend_x46_Canonical_x46_Ast_x46_encDoStmt
  .L89:
  cmp qword ptr [rbp-40], 0
  jne .L91
  .L89x:
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  jmp .L92
  .L91:
  call rt_trap_impossible
  .L92:
  .L90:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Frontend_x46_Canonical_x46_Ast_x46_encPartList
vuna_Vuna_x46_Compiler_x46_Frontend_x46_Canonical_x46_Ast_x46_encPartList:
  push rbp
  mov rbp, rsp
  sub rsp, 64
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L93:
  lea rax, [rip + .Llit_3]
  mov qword ptr [rbp-32], rax
  mov rdi, [rbp-16]
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Bytes_x46_lenOf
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
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Canonical_x46_Ast_x46_encPartListGo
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
.globl vuna_Vuna_x46_Compiler_x46_Frontend_x46_Canonical_x46_Ast_x46_encPartListGo
vuna_Vuna_x46_Compiler_x46_Frontend_x46_Canonical_x46_Ast_x46_encPartListGo:
  push rbp
  mov rbp, rsp
  sub rsp, 80
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-80], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L94:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 1
  jne .L95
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
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Canonical_x46_Ast_x46_encPartListGo
  mov qword ptr [rbp-72], rax
  mov rdi, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Frontend_x46_Canonical_x46_Ast_x46_encInterpPart
  .L95:
  cmp qword ptr [rbp-40], 0
  jne .L97
  .L95x:
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  jmp .L98
  .L97:
  call rt_trap_impossible
  .L98:
  .L96:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Frontend_x46_Canonical_x46_Ast_x46_encStrExprList
vuna_Vuna_x46_Compiler_x46_Frontend_x46_Canonical_x46_Ast_x46_encStrExprList:
  push rbp
  mov rbp, rsp
  sub rsp, 64
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L99:
  lea rax, [rip + .Llit_3]
  mov qword ptr [rbp-32], rax
  mov rdi, [rbp-16]
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Bytes_x46_lenOf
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
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Canonical_x46_Ast_x46_encStrExprListGo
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
.globl vuna_Vuna_x46_Compiler_x46_Frontend_x46_Canonical_x46_Ast_x46_encStrExprListGo
vuna_Vuna_x46_Compiler_x46_Frontend_x46_Canonical_x46_Ast_x46_encStrExprListGo:
  push rbp
  mov rbp, rsp
  sub rsp, 112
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
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Canonical_x46_Ast_x46_encStrExprListGo
  mov qword ptr [rbp-104], rax
  mov rdi, [rbp-96]
  mov qword ptr [rbp-96], 0
  mov rsi, rax
  mov qword ptr [rbp-104], 0
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Canonical_x46_Ast_x46_encExpr
  mov qword ptr [rbp-112], rax
  mov rdi, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Bytes_x46_encStr
  .L101:
  cmp qword ptr [rbp-40], 0
  jne .L103
  .L101x:
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  jmp .L104
  .L103:
  call rt_trap_impossible
  .L104:
  .L102:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Frontend_x46_Canonical_x46_Ast_x46_encInterpPart
vuna_Vuna_x46_Compiler_x46_Frontend_x46_Canonical_x46_Ast_x46_encInterpPart:
  push rbp
  mov rbp, rsp
  sub rsp, 96
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-96], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L105:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 1
  jne .L106
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-48], rax
  mov rax, 1
  mov qword ptr [rbp-56], rax
  mov rdi, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rsi, [rbp-24]
  mov qword ptr [rbp-24], 0
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Canonical_x46_Ast_x46_encExpr
  mov qword ptr [rbp-64], rax
  mov rdi, [rbp-56]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Bytes_x46_encTag
  .L106:
  cmp qword ptr [rbp-40], 0
  jne .L108
  .L106x:
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-72], rax
  mov rax, 0
  mov qword ptr [rbp-80], rax
  mov rdi, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov rsi, [rbp-24]
  mov qword ptr [rbp-24], 0
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Bytes_x46_encStr
  mov qword ptr [rbp-88], rax
  mov rdi, [rbp-80]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Bytes_x46_encTag
  .L108:
  call rt_trap_impossible
  .L109:
  .L107:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Frontend_x46_Canonical_x46_Ast_x46_encDoStmt
vuna_Vuna_x46_Compiler_x46_Frontend_x46_Canonical_x46_Ast_x46_encDoStmt:
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 160
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-128], 0
  mov qword ptr [rbp-88], 0
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L110:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov rbx, rax
  cmp rbx, 2
  jne .L111
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-48], rax
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+16]
  mov rax, 2
  mov qword ptr [rbp-64], rax
  mov rdi, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rsi, [rbp-24]
  mov qword ptr [rbp-24], 0
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Canonical_x46_Ast_x46_encPatExprList
  mov qword ptr [rbp-72], rax
  mov rdi, [rbp-64]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Bytes_x46_encTag
  .L111:
  cmp rbx, 1
  jne .L113
  .L111x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-80], rax
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+16]
  mov rax, 1
  mov qword ptr [rbp-96], rax
  mov rdi, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov rsi, [rbp-24]
  mov qword ptr [rbp-24], 0
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Canonical_x46_Ast_x46_encExpr
  mov qword ptr [rbp-104], rax
  mov rdi, [rbp-96]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Bytes_x46_encTag
  .L113:
  test rbx, rbx
  jne .L115
  .L113x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-112], rax
  mov rdx, [rbp-32]
  mov rax, [rdx+16]
  mov qword ptr [rbp-120], rax
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+24]
  mov rax, 0
  mov qword ptr [rbp-136], rax
  mov rax, [rbp-112]
  mov qword ptr [rbp-112], 0
  mov qword ptr [rbp-144], rax
  mov rdi, [rbp-120]
  mov qword ptr [rbp-120], 0
  mov rsi, [rbp-24]
  mov qword ptr [rbp-24], 0
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Canonical_x46_Ast_x46_encExpr
  mov qword ptr [rbp-152], rax
  mov rdi, [rbp-144]
  mov qword ptr [rbp-144], 0
  mov rsi, rax
  mov qword ptr [rbp-152], 0
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Canonical_x46_Ast_x46_encPat
  mov qword ptr [rbp-160], rax
  mov rdi, [rbp-136]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Bytes_x46_encTag
  .L115:
  call rt_trap_impossible
  .L116:
  .L114:
  .L112:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Vuna_x46_Compiler_x46_Frontend_x46_Canonical_x46_Ast_x46_encExpr
vuna_Vuna_x46_Compiler_x46_Frontend_x46_Canonical_x46_Ast_x46_encExpr:
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 880
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-880], 0
  mov qword ptr [rbp-856], 0
  mov qword ptr [rbp-824], 0
  mov qword ptr [rbp-792], 0
  mov qword ptr [rbp-728], 0
  mov qword ptr [rbp-672], 0
  mov qword ptr [rbp-568], 0
  mov qword ptr [rbp-472], 0
  mov qword ptr [rbp-408], 0
  mov qword ptr [rbp-336], 0
  mov qword ptr [rbp-272], 0
  mov qword ptr [rbp-216], 0
  mov qword ptr [rbp-160], 0
  mov qword ptr [rbp-120], 0
  mov qword ptr [rbp-88], 0
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L117:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov rbx, rax
  cmp rbx, 14
  jne .L118
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-48], rax
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+16]
  mov rax, 14
  mov qword ptr [rbp-64], rax
  mov rdi, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rsi, [rbp-24]
  mov qword ptr [rbp-24], 0
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Bytes_x46_encStr
  mov qword ptr [rbp-72], rax
  mov rdi, [rbp-64]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Bytes_x46_encTag
  .L118:
  cmp rbx, 13
  jne .L120
  .L118x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-80], rax
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+16]
  mov rax, 13
  mov qword ptr [rbp-96], rax
  mov rdi, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov rsi, [rbp-24]
  mov qword ptr [rbp-24], 0
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Canonical_x46_Ast_x46_encPartList
  mov qword ptr [rbp-104], rax
  mov rdi, [rbp-96]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Bytes_x46_encTag
  .L120:
  cmp rbx, 12
  jne .L122
  .L120x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-112], rax
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+16]
  mov rax, 12
  mov qword ptr [rbp-128], rax
  mov rdi, [rbp-112]
  mov qword ptr [rbp-112], 0
  mov rsi, [rbp-24]
  mov qword ptr [rbp-24], 0
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Canonical_x46_Ast_x46_encStmtList
  mov qword ptr [rbp-136], rax
  mov rdi, [rbp-128]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Bytes_x46_encTag
  .L122:
  cmp rbx, 11
  jne .L124
  .L122x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-144], rax
  mov rdx, [rbp-32]
  mov rax, [rdx+16]
  mov qword ptr [rbp-152], rax
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+24]
  mov rax, 11
  mov qword ptr [rbp-168], rax
  mov rax, [rbp-144]
  mov qword ptr [rbp-144], 0
  mov qword ptr [rbp-176], rax
  mov rdi, [rbp-152]
  mov qword ptr [rbp-152], 0
  mov rsi, [rbp-24]
  mov qword ptr [rbp-24], 0
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Canonical_x46_Ast_x46_encStrExprList
  mov qword ptr [rbp-184], rax
  mov rdi, [rbp-176]
  mov qword ptr [rbp-176], 0
  mov rsi, rax
  mov qword ptr [rbp-184], 0
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Canonical_x46_Ast_x46_encExpr
  mov qword ptr [rbp-192], rax
  mov rdi, [rbp-168]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Bytes_x46_encTag
  .L124:
  cmp rbx, 10
  jne .L126
  .L124x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-200], rax
  mov rdx, [rbp-32]
  mov rax, [rdx+16]
  mov qword ptr [rbp-208], rax
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+24]
  mov rax, 10
  mov qword ptr [rbp-224], rax
  mov rax, [rbp-200]
  mov qword ptr [rbp-200], 0
  mov qword ptr [rbp-232], rax
  mov rdi, [rbp-208]
  mov qword ptr [rbp-208], 0
  mov rsi, [rbp-24]
  mov qword ptr [rbp-24], 0
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Canonical_x46_Ast_x46_encStrExprList
  mov qword ptr [rbp-240], rax
  mov rdi, [rbp-232]
  mov qword ptr [rbp-232], 0
  mov rsi, rax
  mov qword ptr [rbp-240], 0
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Bytes_x46_encStr
  mov qword ptr [rbp-248], rax
  mov rdi, [rbp-224]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Bytes_x46_encTag
  .L126:
  cmp rbx, 9
  jne .L128
  .L126x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-256], rax
  mov rdx, [rbp-32]
  mov rax, [rdx+16]
  mov qword ptr [rbp-264], rax
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+24]
  mov rax, 9
  mov qword ptr [rbp-280], rax
  mov rax, [rbp-256]
  mov qword ptr [rbp-256], 0
  mov qword ptr [rbp-288], rax
  mov rdi, [rbp-264]
  mov qword ptr [rbp-264], 0
  mov rsi, [rbp-24]
  mov qword ptr [rbp-24], 0
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Bytes_x46_encStr
  mov qword ptr [rbp-296], rax
  mov rdi, [rbp-288]
  mov qword ptr [rbp-288], 0
  mov rsi, rax
  mov qword ptr [rbp-296], 0
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Canonical_x46_Ast_x46_encExpr
  mov qword ptr [rbp-304], rax
  mov rdi, [rbp-280]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Bytes_x46_encTag
  .L128:
  cmp rbx, 8
  jne .L130
  .L128x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-312], rax
  mov rdx, [rbp-32]
  mov rax, [rdx+16]
  mov qword ptr [rbp-320], rax
  mov rdx, [rbp-32]
  mov rax, [rdx+24]
  mov qword ptr [rbp-328], rax
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+32]
  mov rax, 8
  mov qword ptr [rbp-344], rax
  mov rax, [rbp-312]
  mov qword ptr [rbp-312], 0
  mov qword ptr [rbp-352], rax
  mov rax, [rbp-320]
  mov qword ptr [rbp-320], 0
  mov qword ptr [rbp-360], rax
  mov rdi, [rbp-328]
  mov qword ptr [rbp-328], 0
  mov rsi, [rbp-24]
  mov qword ptr [rbp-24], 0
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Canonical_x46_Ast_x46_encExpr
  mov qword ptr [rbp-368], rax
  mov rdi, [rbp-360]
  mov qword ptr [rbp-360], 0
  mov rsi, rax
  mov qword ptr [rbp-368], 0
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Canonical_x46_Ast_x46_encExpr
  mov qword ptr [rbp-376], rax
  mov rdi, [rbp-352]
  mov qword ptr [rbp-352], 0
  mov rsi, rax
  mov qword ptr [rbp-376], 0
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Canonical_x46_Ast_x46_encExpr
  mov qword ptr [rbp-384], rax
  mov rdi, [rbp-344]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Bytes_x46_encTag
  .L130:
  cmp rbx, 7
  jne .L132
  .L130x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-392], rax
  mov rdx, [rbp-32]
  mov rax, [rdx+16]
  mov qword ptr [rbp-400], rax
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+24]
  mov rax, 7
  mov qword ptr [rbp-416], rax
  mov rax, [rbp-392]
  mov qword ptr [rbp-392], 0
  mov qword ptr [rbp-424], rax
  mov rdi, [rbp-400]
  mov qword ptr [rbp-400], 0
  mov rsi, [rbp-24]
  mov qword ptr [rbp-24], 0
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Canonical_x46_Ast_x46_encAltList
  mov qword ptr [rbp-432], rax
  mov rdi, [rbp-424]
  mov qword ptr [rbp-424], 0
  mov rsi, rax
  mov qword ptr [rbp-432], 0
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Canonical_x46_Ast_x46_encExpr
  mov qword ptr [rbp-440], rax
  mov rdi, [rbp-416]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Bytes_x46_encTag
  .L132:
  cmp rbx, 6
  jne .L134
  .L132x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-448], rax
  mov rdx, [rbp-32]
  mov rax, [rdx+16]
  mov qword ptr [rbp-456], rax
  mov rdx, [rbp-32]
  mov rax, [rdx+24]
  mov qword ptr [rbp-464], rax
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+32]
  mov rax, 6
  mov qword ptr [rbp-480], rax
  mov rax, [rbp-448]
  mov qword ptr [rbp-448], 0
  mov qword ptr [rbp-488], rax
  mov rax, [rbp-456]
  mov qword ptr [rbp-456], 0
  mov qword ptr [rbp-496], rax
  mov rdi, [rbp-464]
  mov rsi, [rbp-24]
  mov qword ptr [rbp-24], 0
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Bytes_x46_encBool
  mov qword ptr [rbp-504], rax
  mov rdi, [rbp-496]
  mov qword ptr [rbp-496], 0
  mov rsi, rax
  mov qword ptr [rbp-504], 0
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Canonical_x46_Ast_x46_encExpr
  mov qword ptr [rbp-512], rax
  mov rdi, [rbp-488]
  mov qword ptr [rbp-488], 0
  mov rsi, rax
  mov qword ptr [rbp-512], 0
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Canonical_x46_Ast_x46_encPatExprList
  mov qword ptr [rbp-520], rax
  mov rdi, [rbp-480]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Bytes_x46_encTag
  .L134:
  cmp rbx, 5
  jne .L136
  .L134x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-528], rax
  mov rdx, [rbp-32]
  mov rax, [rdx+16]
  mov qword ptr [rbp-536], rax
  mov rdx, [rbp-32]
  mov rax, [rdx+24]
  mov qword ptr [rbp-544], rax
  mov rdx, [rbp-32]
  mov rax, [rdx+32]
  mov qword ptr [rbp-552], rax
  mov rdx, [rbp-32]
  mov rax, [rdx+40]
  mov qword ptr [rbp-560], rax
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+48]
  mov rax, 5
  mov qword ptr [rbp-576], rax
  mov rax, [rbp-528]
  mov qword ptr [rbp-528], 0
  mov qword ptr [rbp-584], rax
  mov rax, [rbp-536]
  mov qword ptr [rbp-592], rax
  mov rax, [rbp-544]
  mov qword ptr [rbp-544], 0
  mov qword ptr [rbp-600], rax
  mov rax, [rbp-552]
  mov qword ptr [rbp-552], 0
  mov qword ptr [rbp-608], rax
  mov rdi, [rbp-560]
  mov qword ptr [rbp-560], 0
  mov rsi, [rbp-24]
  mov qword ptr [rbp-24], 0
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Canonical_x46_Ast_x46_encExpr
  mov qword ptr [rbp-616], rax
  mov rdi, [rbp-608]
  mov qword ptr [rbp-608], 0
  mov rsi, rax
  mov qword ptr [rbp-616], 0
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Canonical_x46_Ast_x46_encExpr
  mov qword ptr [rbp-624], rax
  mov rdi, [rbp-600]
  mov qword ptr [rbp-600], 0
  mov rsi, rax
  mov qword ptr [rbp-624], 0
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Canonical_x46_Ast_x46_encMaybeQty
  mov qword ptr [rbp-632], rax
  mov rdi, [rbp-592]
  mov rsi, rax
  mov qword ptr [rbp-632], 0
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Bytes_x46_encBool
  mov qword ptr [rbp-640], rax
  mov rdi, [rbp-584]
  mov qword ptr [rbp-584], 0
  mov rsi, rax
  mov qword ptr [rbp-640], 0
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Bytes_x46_encStr
  mov qword ptr [rbp-648], rax
  mov rdi, [rbp-576]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Bytes_x46_encTag
  .L136:
  cmp rbx, 4
  jne .L138
  .L136x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-656], rax
  mov rdx, [rbp-32]
  mov rax, [rdx+16]
  mov qword ptr [rbp-664], rax
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+24]
  mov rax, 4
  mov qword ptr [rbp-680], rax
  mov rax, [rbp-656]
  mov qword ptr [rbp-656], 0
  mov qword ptr [rbp-688], rax
  mov rdi, [rbp-664]
  mov qword ptr [rbp-664], 0
  mov rsi, [rbp-24]
  mov qword ptr [rbp-24], 0
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Canonical_x46_Ast_x46_encExprList
  mov qword ptr [rbp-696], rax
  mov rdi, [rbp-688]
  mov qword ptr [rbp-688], 0
  mov rsi, rax
  mov qword ptr [rbp-696], 0
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Canonical_x46_Ast_x46_encExpr
  mov qword ptr [rbp-704], rax
  mov rdi, [rbp-680]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Bytes_x46_encTag
  .L138:
  cmp rbx, 3
  jne .L140
  .L138x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-712], rax
  mov rdx, [rbp-32]
  mov rax, [rdx+16]
  mov qword ptr [rbp-720], rax
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+24]
  mov rax, 3
  mov qword ptr [rbp-736], rax
  lea rax, [rip + vuna_static_vuna_gv_Base_x46_Data_x46_Pair_x46_firstOf_1]
  mov qword ptr [rbp-744], rax
  mov rax, [rbp-712]
  mov qword ptr [rbp-712], 0
  mov qword ptr [rbp-752], rax
  mov rdi, [rbp-744]
  mov qword ptr [rbp-744], 0
  mov rsi, rax
  mov qword ptr [rbp-752], 0
  call vuna_Base_x46_Data_x46_List_x46_map
  mov qword ptr [rbp-760], rax
  mov rdi, [rbp-720]
  mov qword ptr [rbp-720], 0
  mov rsi, [rbp-24]
  mov qword ptr [rbp-24], 0
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Canonical_x46_Ast_x46_encExpr
  mov qword ptr [rbp-768], rax
  mov rdi, [rbp-760]
  mov qword ptr [rbp-760], 0
  mov rsi, rax
  mov qword ptr [rbp-768], 0
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Canonical_x46_Ast_x46_encStrList
  mov qword ptr [rbp-776], rax
  mov rdi, [rbp-736]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Bytes_x46_encTag
  .L140:
  cmp rbx, 2
  jne .L142
  .L140x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-784], rax
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+16]
  mov rax, 2
  mov qword ptr [rbp-800], rax
  mov rdi, [rbp-784]
  mov qword ptr [rbp-784], 0
  mov rsi, [rbp-24]
  mov qword ptr [rbp-24], 0
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Bytes_x46_encStr
  mov qword ptr [rbp-808], rax
  mov rdi, [rbp-800]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Bytes_x46_encTag
  .L142:
  cmp rbx, 1
  jne .L144
  .L142x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-816], rax
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+16]
  mov rax, 1
  mov qword ptr [rbp-832], rax
  mov rdi, [rbp-816]
  mov rsi, [rbp-24]
  mov qword ptr [rbp-24], 0
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Bytes_x46_encInt
  mov qword ptr [rbp-840], rax
  mov rdi, [rbp-832]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Bytes_x46_encTag
  .L144:
  test rbx, rbx
  jne .L146
  .L144x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-848], rax
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+16]
  mov rax, 0
  mov qword ptr [rbp-864], rax
  mov rdi, [rbp-848]
  mov qword ptr [rbp-848], 0
  mov rsi, [rbp-24]
  mov qword ptr [rbp-24], 0
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Bytes_x46_encStr
  mov qword ptr [rbp-872], rax
  mov rdi, [rbp-864]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Bytes_x46_encTag
  .L146:
  call rt_trap_impossible
  .L147:
  .L145:
  .L143:
  .L141:
  .L139:
  .L137:
  .L135:
  .L133:
  .L131:
  .L129:
  .L127:
  .L125:
  .L123:
  .L121:
  .L119:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Vuna_x46_Compiler_x46_Frontend_x46_Canonical_x46_Ast_x46_encMaybeExpr
vuna_Vuna_x46_Compiler_x46_Frontend_x46_Canonical_x46_Ast_x46_encMaybeExpr:
  push rbp
  mov rbp, rsp
  sub rsp, 96
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L148:
  mov rax, [rbp-16]
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 1
  jne .L149
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-48], rax
  lea rax, [rip + .Llit_1]
  mov qword ptr [rbp-56], rax
  mov rdi, [rbp-48]
  mov rsi, [rbp-24]
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Canonical_x46_Ast_x46_encExpr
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
  jmp .L150
  .L149:
  cmp qword ptr [rbp-40], 0
  jne .L151
  .L149x:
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
  jmp .L152
  .L151:
  call rt_trap_impossible
  .L152:
  .L150:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Frontend_x46_Canonical_x46_Ast_x46_encCtor
vuna_Vuna_x46_Compiler_x46_Frontend_x46_Canonical_x46_Ast_x46_encCtor:
  push rbp
  mov rbp, rsp
  sub rsp, 112
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L153:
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
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Bytes_x46_encInt
  mov qword ptr [rbp-96], rax
  mov rdi, [rbp-88]
  mov rsi, rax
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Canonical_x46_Ast_x46_encExpr
  mov qword ptr [rbp-104], rax
  mov rdi, [rbp-80]
  mov rsi, rax
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Bytes_x46_encStr
  mov qword ptr [rbp-112], rax
  mov rdi, [rbp-72]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Bytes_x46_encTag
.globl vuna_Vuna_x46_Compiler_x46_Frontend_x46_Canonical_x46_Ast_x46_encCtorListGo
vuna_Vuna_x46_Compiler_x46_Frontend_x46_Canonical_x46_Ast_x46_encCtorListGo:
  push rbp
  mov rbp, rsp
  sub rsp, 80
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-80], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L154:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 1
  jne .L155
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
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Canonical_x46_Ast_x46_encCtorListGo
  mov qword ptr [rbp-72], rax
  mov rdi, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Frontend_x46_Canonical_x46_Ast_x46_encCtor
  .L155:
  cmp qword ptr [rbp-40], 0
  jne .L157
  .L155x:
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  jmp .L158
  .L157:
  call rt_trap_impossible
  .L158:
  .L156:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Frontend_x46_Canonical_x46_Ast_x46_encCtorList
vuna_Vuna_x46_Compiler_x46_Frontend_x46_Canonical_x46_Ast_x46_encCtorList:
  push rbp
  mov rbp, rsp
  sub rsp, 64
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L159:
  lea rax, [rip + .Llit_3]
  mov qword ptr [rbp-32], rax
  mov rdi, [rbp-16]
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Bytes_x46_lenOf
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
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Canonical_x46_Ast_x46_encCtorListGo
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
.globl vuna_Vuna_x46_Compiler_x46_Frontend_x46_Canonical_x46_Ast_x46_encField
vuna_Vuna_x46_Compiler_x46_Frontend_x46_Canonical_x46_Ast_x46_encField:
  push rbp
  mov rbp, rsp
  sub rsp, 96
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L160:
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
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Canonical_x46_Ast_x46_encExpr
  mov qword ptr [rbp-80], rax
  mov rdi, [rbp-72]
  mov rsi, rax
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Bytes_x46_encStr
  mov qword ptr [rbp-88], rax
  mov rdi, [rbp-64]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Bytes_x46_encTag
.globl vuna_Vuna_x46_Compiler_x46_Frontend_x46_Canonical_x46_Ast_x46_encFieldListGo
vuna_Vuna_x46_Compiler_x46_Frontend_x46_Canonical_x46_Ast_x46_encFieldListGo:
  push rbp
  mov rbp, rsp
  sub rsp, 80
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-80], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L161:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 1
  jne .L162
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
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Canonical_x46_Ast_x46_encFieldListGo
  mov qword ptr [rbp-72], rax
  mov rdi, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Frontend_x46_Canonical_x46_Ast_x46_encField
  .L162:
  cmp qword ptr [rbp-40], 0
  jne .L164
  .L162x:
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  jmp .L165
  .L164:
  call rt_trap_impossible
  .L165:
  .L163:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Frontend_x46_Canonical_x46_Ast_x46_encFieldList
vuna_Vuna_x46_Compiler_x46_Frontend_x46_Canonical_x46_Ast_x46_encFieldList:
  push rbp
  mov rbp, rsp
  sub rsp, 64
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L166:
  lea rax, [rip + .Llit_3]
  mov qword ptr [rbp-32], rax
  mov rdi, [rbp-16]
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Bytes_x46_lenOf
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
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Canonical_x46_Ast_x46_encFieldListGo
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
.globl vuna_Vuna_x46_Compiler_x46_Frontend_x46_Canonical_x46_Ast_x46_encClassParam
vuna_Vuna_x46_Compiler_x46_Frontend_x46_Canonical_x46_Ast_x46_encClassParam:
  push rbp
  mov rbp, rsp
  sub rsp, 80
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L167:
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
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Canonical_x46_Ast_x46_encMaybeExpr
  mov qword ptr [rbp-72], rax
  mov rdi, [rbp-64]
  mov rsi, rax
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Bytes_x46_encStr
  mov qword ptr [rbp-80], rax
  mov rdi, [rbp-56]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Bytes_x46_encTag
.globl vuna_Vuna_x46_Compiler_x46_Frontend_x46_Canonical_x46_Ast_x46_encClassParamListGo
vuna_Vuna_x46_Compiler_x46_Frontend_x46_Canonical_x46_Ast_x46_encClassParamListGo:
  push rbp
  mov rbp, rsp
  sub rsp, 80
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-80], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L168:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 1
  jne .L169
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
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Canonical_x46_Ast_x46_encClassParamListGo
  mov qword ptr [rbp-72], rax
  mov rdi, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Frontend_x46_Canonical_x46_Ast_x46_encClassParam
  .L169:
  cmp qword ptr [rbp-40], 0
  jne .L171
  .L169x:
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  jmp .L172
  .L171:
  call rt_trap_impossible
  .L172:
  .L170:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Frontend_x46_Canonical_x46_Ast_x46_encClassParamList
vuna_Vuna_x46_Compiler_x46_Frontend_x46_Canonical_x46_Ast_x46_encClassParamList:
  push rbp
  mov rbp, rsp
  sub rsp, 64
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L173:
  lea rax, [rip + .Llit_3]
  mov qword ptr [rbp-32], rax
  mov rdi, [rbp-16]
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Bytes_x46_lenOf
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
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Canonical_x46_Ast_x46_encClassParamListGo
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
.globl vuna_Vuna_x46_Compiler_x46_Frontend_x46_Canonical_x46_Ast_x46_encClassMethod
vuna_Vuna_x46_Compiler_x46_Frontend_x46_Canonical_x46_Ast_x46_encClassMethod:
  push rbp
  mov rbp, rsp
  sub rsp, 96
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L174:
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
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Canonical_x46_Ast_x46_encExpr
  mov qword ptr [rbp-80], rax
  mov rdi, [rbp-72]
  mov rsi, rax
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Bytes_x46_encStr
  mov qword ptr [rbp-88], rax
  mov rdi, [rbp-64]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Bytes_x46_encTag
.globl vuna_Vuna_x46_Compiler_x46_Frontend_x46_Canonical_x46_Ast_x46_encClassMethodListGo
vuna_Vuna_x46_Compiler_x46_Frontend_x46_Canonical_x46_Ast_x46_encClassMethodListGo:
  push rbp
  mov rbp, rsp
  sub rsp, 80
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-80], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L175:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 1
  jne .L176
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
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Canonical_x46_Ast_x46_encClassMethodListGo
  mov qword ptr [rbp-72], rax
  mov rdi, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Frontend_x46_Canonical_x46_Ast_x46_encClassMethod
  .L176:
  cmp qword ptr [rbp-40], 0
  jne .L178
  .L176x:
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  jmp .L179
  .L178:
  call rt_trap_impossible
  .L179:
  .L177:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Frontend_x46_Canonical_x46_Ast_x46_encClassMethodList
vuna_Vuna_x46_Compiler_x46_Frontend_x46_Canonical_x46_Ast_x46_encClassMethodList:
  push rbp
  mov rbp, rsp
  sub rsp, 64
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L180:
  lea rax, [rip + .Llit_3]
  mov qword ptr [rbp-32], rax
  mov rdi, [rbp-16]
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Bytes_x46_lenOf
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
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Canonical_x46_Ast_x46_encClassMethodListGo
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
.globl vuna_Vuna_x46_Compiler_x46_Frontend_x46_Canonical_x46_Ast_x46_encDecls
vuna_Vuna_x46_Compiler_x46_Frontend_x46_Canonical_x46_Ast_x46_encDecls:
  push rbp
  mov rbp, rsp
  sub rsp, 64
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L181:
  lea rax, [rip + .Llit_3]
  mov qword ptr [rbp-32], rax
  mov rdi, [rbp-16]
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Bytes_x46_lenOf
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
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Canonical_x46_Ast_x46_encDeclsGo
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
.globl vuna_Vuna_x46_Compiler_x46_Frontend_x46_Canonical_x46_Ast_x46_encDeclsGo
vuna_Vuna_x46_Compiler_x46_Frontend_x46_Canonical_x46_Ast_x46_encDeclsGo:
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
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Canonical_x46_Ast_x46_encDeclsGo
  mov qword ptr [rbp-72], rax
  mov rdi, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Frontend_x46_Canonical_x46_Ast_x46_encDecl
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
.globl vuna_Vuna_x46_Compiler_x46_Frontend_x46_Canonical_x46_Ast_x46_encDecl
vuna_Vuna_x46_Compiler_x46_Frontend_x46_Canonical_x46_Ast_x46_encDecl:
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 896
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-752], 0
  mov qword ptr [rbp-640], 0
  mov qword ptr [rbp-568], 0
  mov qword ptr [rbp-488], 0
  mov qword ptr [rbp-408], 0
  mov qword ptr [rbp-280], 0
  mov qword ptr [rbp-160], 0
  mov qword ptr [rbp-72], 0
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L187:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov rbx, rax
  cmp rbx, 7
  jne .L188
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
  mov rax, 7
  mov qword ptr [rbp-80], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-88], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-96], rax
  mov rdi, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov rsi, [rbp-24]
  mov qword ptr [rbp-24], 0
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Canonical_x46_Ast_x46_encDecls
  mov qword ptr [rbp-104], rax
  mov rdi, [rbp-96]
  mov qword ptr [rbp-96], 0
  mov rsi, rax
  mov qword ptr [rbp-104], 0
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Canonical_x46_Ast_x46_encExpr
  mov qword ptr [rbp-112], rax
  mov rdi, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov rsi, rax
  mov qword ptr [rbp-112], 0
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Canonical_x46_Ast_x46_encExprList
  mov qword ptr [rbp-120], rax
  mov rdi, [rbp-80]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Bytes_x46_encTag
  .L188:
  cmp rbx, 6
  jne .L190
  .L188x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-128], rax
  mov rdx, [rbp-32]
  mov rax, [rdx+16]
  mov qword ptr [rbp-136], rax
  mov rdx, [rbp-32]
  mov rax, [rdx+24]
  mov qword ptr [rbp-144], rax
  mov rdx, [rbp-32]
  mov rax, [rdx+32]
  mov qword ptr [rbp-152], rax
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+40]
  mov rax, 6
  mov qword ptr [rbp-168], rax
  mov rax, [rbp-128]
  mov qword ptr [rbp-128], 0
  mov qword ptr [rbp-176], rax
  mov rax, [rbp-136]
  mov qword ptr [rbp-136], 0
  mov qword ptr [rbp-184], rax
  mov rax, [rbp-144]
  mov qword ptr [rbp-144], 0
  mov qword ptr [rbp-192], rax
  mov rdi, [rbp-152]
  mov qword ptr [rbp-152], 0
  mov rsi, [rbp-24]
  mov qword ptr [rbp-24], 0
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Canonical_x46_Ast_x46_encClassMethodList
  mov qword ptr [rbp-200], rax
  mov rdi, [rbp-192]
  mov qword ptr [rbp-192], 0
  mov rsi, rax
  mov qword ptr [rbp-200], 0
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Canonical_x46_Ast_x46_encExprList
  mov qword ptr [rbp-208], rax
  mov rdi, [rbp-184]
  mov qword ptr [rbp-184], 0
  mov rsi, rax
  mov qword ptr [rbp-208], 0
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Canonical_x46_Ast_x46_encClassParamList
  mov qword ptr [rbp-216], rax
  mov rdi, [rbp-176]
  mov qword ptr [rbp-176], 0
  mov rsi, rax
  mov qword ptr [rbp-216], 0
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Bytes_x46_encStr
  mov qword ptr [rbp-224], rax
  mov rdi, [rbp-168]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Bytes_x46_encTag
  .L190:
  cmp rbx, 5
  jne .L192
  .L190x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-232], rax
  mov rdx, [rbp-32]
  mov rax, [rdx+16]
  mov qword ptr [rbp-240], rax
  mov rdx, [rbp-32]
  mov rax, [rdx+24]
  mov qword ptr [rbp-248], rax
  mov rdx, [rbp-32]
  mov rax, [rdx+32]
  mov qword ptr [rbp-256], rax
  mov rdx, [rbp-32]
  mov rax, [rdx+40]
  mov qword ptr [rbp-264], rax
  mov rdx, [rbp-32]
  mov rax, [rdx+48]
  mov qword ptr [rbp-272], rax
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+56]
  mov rax, 5
  mov qword ptr [rbp-288], rax
  mov rax, [rbp-232]
  mov qword ptr [rbp-232], 0
  mov qword ptr [rbp-296], rax
  mov rax, [rbp-240]
  mov qword ptr [rbp-240], 0
  mov qword ptr [rbp-304], rax
  mov rax, [rbp-248]
  mov qword ptr [rbp-248], 0
  mov qword ptr [rbp-312], rax
  mov rax, [rbp-256]
  mov qword ptr [rbp-256], 0
  mov qword ptr [rbp-320], rax
  mov rax, [rbp-264]
  mov qword ptr [rbp-328], rax
  mov rdi, [rbp-272]
  mov rsi, [rbp-24]
  mov qword ptr [rbp-24], 0
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Bytes_x46_encBool
  mov qword ptr [rbp-336], rax
  mov rdi, [rbp-328]
  mov rsi, rax
  mov qword ptr [rbp-336], 0
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Bytes_x46_encBool
  mov qword ptr [rbp-344], rax
  mov rdi, [rbp-320]
  mov qword ptr [rbp-320], 0
  mov rsi, rax
  mov qword ptr [rbp-344], 0
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Canonical_x46_Ast_x46_encStrList
  mov qword ptr [rbp-352], rax
  mov rdi, [rbp-312]
  mov qword ptr [rbp-312], 0
  mov rsi, rax
  mov qword ptr [rbp-352], 0
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Canonical_x46_Ast_x46_encFieldList
  mov qword ptr [rbp-360], rax
  mov rdi, [rbp-304]
  mov qword ptr [rbp-304], 0
  mov rsi, rax
  mov qword ptr [rbp-360], 0
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Canonical_x46_Ast_x46_encStrList
  mov qword ptr [rbp-368], rax
  mov rdi, [rbp-296]
  mov qword ptr [rbp-296], 0
  mov rsi, rax
  mov qword ptr [rbp-368], 0
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Bytes_x46_encStr
  mov qword ptr [rbp-376], rax
  mov rdi, [rbp-288]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Bytes_x46_encTag
  .L192:
  cmp rbx, 4
  jne .L194
  .L192x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-384], rax
  mov rdx, [rbp-32]
  mov rax, [rdx+16]
  mov qword ptr [rbp-392], rax
  mov rdx, [rbp-32]
  mov rax, [rdx+24]
  mov qword ptr [rbp-400], rax
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+32]
  mov rax, 4
  mov qword ptr [rbp-416], rax
  mov rax, [rbp-384]
  mov qword ptr [rbp-384], 0
  mov qword ptr [rbp-424], rax
  mov rax, [rbp-392]
  mov qword ptr [rbp-392], 0
  mov qword ptr [rbp-432], rax
  mov rdi, [rbp-400]
  mov qword ptr [rbp-400], 0
  mov rsi, [rbp-24]
  mov qword ptr [rbp-24], 0
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Canonical_x46_Ast_x46_encExpr
  mov qword ptr [rbp-440], rax
  mov rdi, [rbp-432]
  mov qword ptr [rbp-432], 0
  mov rsi, rax
  mov qword ptr [rbp-440], 0
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Canonical_x46_Ast_x46_encPatList
  mov qword ptr [rbp-448], rax
  mov rdi, [rbp-424]
  mov qword ptr [rbp-424], 0
  mov rsi, rax
  mov qword ptr [rbp-448], 0
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Bytes_x46_encStr
  mov qword ptr [rbp-456], rax
  mov rdi, [rbp-416]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Bytes_x46_encTag
  .L194:
  cmp rbx, 3
  jne .L196
  .L194x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-464], rax
  mov rdx, [rbp-32]
  mov rax, [rdx+16]
  mov qword ptr [rbp-472], rax
  mov rdx, [rbp-32]
  mov rax, [rdx+24]
  mov qword ptr [rbp-480], rax
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+32]
  mov rax, 3
  mov qword ptr [rbp-496], rax
  mov rax, [rbp-464]
  mov qword ptr [rbp-464], 0
  mov qword ptr [rbp-504], rax
  mov rax, [rbp-472]
  mov qword ptr [rbp-472], 0
  mov qword ptr [rbp-512], rax
  mov rdi, [rbp-480]
  mov qword ptr [rbp-480], 0
  mov rsi, [rbp-24]
  mov qword ptr [rbp-24], 0
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Canonical_x46_Ast_x46_encExpr
  mov qword ptr [rbp-520], rax
  mov rdi, [rbp-512]
  mov qword ptr [rbp-512], 0
  mov rsi, rax
  mov qword ptr [rbp-520], 0
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Canonical_x46_Ast_x46_encExprList
  mov qword ptr [rbp-528], rax
  mov rdi, [rbp-504]
  mov qword ptr [rbp-504], 0
  mov rsi, rax
  mov qword ptr [rbp-528], 0
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Bytes_x46_encStr
  mov qword ptr [rbp-536], rax
  mov rdi, [rbp-496]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Bytes_x46_encTag
  .L196:
  cmp rbx, 2
  jne .L198
  .L196x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-544], rax
  mov rdx, [rbp-32]
  mov rax, [rdx+16]
  mov qword ptr [rbp-552], rax
  mov rdx, [rbp-32]
  mov rax, [rdx+24]
  mov qword ptr [rbp-560], rax
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+32]
  mov rax, 2
  mov qword ptr [rbp-576], rax
  mov rax, [rbp-544]
  mov qword ptr [rbp-544], 0
  mov qword ptr [rbp-584], rax
  mov rax, [rbp-552]
  mov qword ptr [rbp-552], 0
  mov qword ptr [rbp-592], rax
  mov rdi, [rbp-560]
  mov qword ptr [rbp-560], 0
  mov rsi, [rbp-24]
  mov qword ptr [rbp-24], 0
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Canonical_x46_Ast_x46_encExpr
  mov qword ptr [rbp-600], rax
  mov rdi, [rbp-592]
  mov qword ptr [rbp-592], 0
  mov rsi, rax
  mov qword ptr [rbp-600], 0
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Bytes_x46_encStr
  mov qword ptr [rbp-608], rax
  mov rdi, [rbp-584]
  mov qword ptr [rbp-584], 0
  mov rsi, rax
  mov qword ptr [rbp-608], 0
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Bytes_x46_encStr
  mov qword ptr [rbp-616], rax
  mov rdi, [rbp-576]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Bytes_x46_encTag
  .L198:
  cmp rbx, 1
  jne .L200
  .L198x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-624], rax
  mov rdx, [rbp-32]
  mov rax, [rdx+16]
  mov qword ptr [rbp-632], rax
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+24]
  mov rax, 1
  mov qword ptr [rbp-648], rax
  mov rax, [rbp-624]
  mov qword ptr [rbp-624], 0
  mov qword ptr [rbp-656], rax
  mov rdi, [rbp-632]
  mov qword ptr [rbp-632], 0
  mov rsi, [rbp-24]
  mov qword ptr [rbp-24], 0
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Canonical_x46_Ast_x46_encExpr
  mov qword ptr [rbp-664], rax
  mov rdi, [rbp-656]
  mov qword ptr [rbp-656], 0
  mov rsi, rax
  mov qword ptr [rbp-664], 0
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Bytes_x46_encStr
  mov qword ptr [rbp-672], rax
  mov rdi, [rbp-648]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Bytes_x46_encTag
  .L200:
  test rbx, rbx
  jne .L202
  .L200x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-680], rax
  mov rdx, [rbp-32]
  mov rax, [rdx+16]
  mov qword ptr [rbp-688], rax
  mov rdx, [rbp-32]
  mov rax, [rdx+24]
  mov qword ptr [rbp-696], rax
  mov rdx, [rbp-32]
  mov rax, [rdx+32]
  mov qword ptr [rbp-704], rax
  mov rdx, [rbp-32]
  mov rax, [rdx+40]
  mov qword ptr [rbp-712], rax
  mov rdx, [rbp-32]
  mov rax, [rdx+48]
  mov qword ptr [rbp-720], rax
  mov rdx, [rbp-32]
  mov rax, [rdx+56]
  mov qword ptr [rbp-728], rax
  mov rdx, [rbp-32]
  mov rax, [rdx+64]
  mov qword ptr [rbp-736], rax
  mov rdx, [rbp-32]
  mov rax, [rdx+72]
  mov qword ptr [rbp-744], rax
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+80]
  mov rax, 0
  mov qword ptr [rbp-760], rax
  mov rax, [rbp-680]
  mov qword ptr [rbp-680], 0
  mov qword ptr [rbp-768], rax
  mov rax, [rbp-688]
  mov qword ptr [rbp-688], 0
  mov qword ptr [rbp-776], rax
  mov rax, [rbp-696]
  mov qword ptr [rbp-696], 0
  mov qword ptr [rbp-784], rax
  mov rax, [rbp-704]
  mov qword ptr [rbp-704], 0
  mov qword ptr [rbp-792], rax
  mov rax, [rbp-712]
  mov qword ptr [rbp-712], 0
  mov qword ptr [rbp-800], rax
  mov rax, [rbp-720]
  mov qword ptr [rbp-808], rax
  mov rax, [rbp-728]
  mov qword ptr [rbp-728], 0
  mov qword ptr [rbp-816], rax
  mov rax, [rbp-736]
  mov qword ptr [rbp-736], 0
  mov qword ptr [rbp-824], rax
  mov rdi, [rbp-744]
  mov rsi, [rbp-24]
  mov qword ptr [rbp-24], 0
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Bytes_x46_encBool
  mov qword ptr [rbp-832], rax
  mov rdi, [rbp-824]
  mov qword ptr [rbp-824], 0
  mov rsi, rax
  mov qword ptr [rbp-832], 0
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Canonical_x46_Ast_x46_encDataStyle
  mov qword ptr [rbp-840], rax
  mov rdi, [rbp-816]
  mov qword ptr [rbp-816], 0
  mov rsi, rax
  mov qword ptr [rbp-840], 0
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Canonical_x46_Ast_x46_encDataKind
  mov qword ptr [rbp-848], rax
  mov rdi, [rbp-808]
  mov rsi, rax
  mov qword ptr [rbp-848], 0
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Bytes_x46_encBool
  mov qword ptr [rbp-856], rax
  mov rdi, [rbp-800]
  mov qword ptr [rbp-800], 0
  mov rsi, rax
  mov qword ptr [rbp-856], 0
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Canonical_x46_Ast_x46_encStrList
  mov qword ptr [rbp-864], rax
  mov rdi, [rbp-792]
  mov qword ptr [rbp-792], 0
  mov rsi, rax
  mov qword ptr [rbp-864], 0
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Canonical_x46_Ast_x46_encCtorList
  mov qword ptr [rbp-872], rax
  mov rdi, [rbp-784]
  mov qword ptr [rbp-784], 0
  mov rsi, rax
  mov qword ptr [rbp-872], 0
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Canonical_x46_Ast_x46_encExpr
  mov qword ptr [rbp-880], rax
  mov rdi, [rbp-776]
  mov qword ptr [rbp-776], 0
  mov rsi, rax
  mov qword ptr [rbp-880], 0
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Canonical_x46_Ast_x46_encStrList
  mov qword ptr [rbp-888], rax
  mov rdi, [rbp-768]
  mov qword ptr [rbp-768], 0
  mov rsi, rax
  mov qword ptr [rbp-888], 0
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Bytes_x46_encStr
  mov qword ptr [rbp-896], rax
  mov rdi, [rbp-760]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Bytes_x46_encTag
  .L202:
  call rt_trap_impossible
  .L203:
  .L201:
  .L199:
  .L197:
  .L195:
  .L193:
  .L191:
  .L189:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Vuna_x46_Compiler_x46_Frontend_x46_Canonical_x46_Ast_x46_decQty
vuna_Vuna_x46_Compiler_x46_Frontend_x46_Canonical_x46_Ast_x46_decQty:
  push rbp
  mov rbp, rsp
  sub rsp, 208
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L204:
  mov rax, [rbp-16]
  test rax, rax
  jg .L205
  call rt_alloc16
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  jmp .L206
  .L205:
  mov rdi, [rbp-16]
  mov rsi, [rbp-24]
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Bytes_x46_decTag
  mov qword ptr [rbp-48], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-56], rax
  cmp qword ptr [rbp-56], 1
  jne .L207
  mov rdx, [rbp-48]
  mov rax, [rdx+8]
  mov qword ptr [rbp-72], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-80], rax
  mov rdx, [rbp-72]
  mov rax, [rdx+8]
  mov qword ptr [rbp-88], rax
  mov rax, [rbp-80]
  test rax, rax
  jne .L209
  call rt_alloc16
  mov qword ptr [rbp-96], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov qword ptr [rbp-104], rdx
  mov rax, [rbp-88]
  mov qword ptr [rbp-112], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-120], rax
  mov rax, [rbp-104]
  mov rdx, [rbp-120]
  mov qword ptr [rdx], rax
  mov rax, [rbp-112]
  mov rdx, [rbp-120]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-128], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-136], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-128]
  mov rdx, [rbp-136]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L210
  .L209:
  mov rax, [rbp-80]
  cmp rax, 1
  jne .L211
  call rt_alloc16
  mov qword ptr [rbp-144], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov qword ptr [rbp-152], rdx
  mov rax, [rbp-88]
  mov qword ptr [rbp-160], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-168], rax
  mov rax, [rbp-152]
  mov rdx, [rbp-168]
  mov qword ptr [rdx], rax
  mov rax, [rbp-160]
  mov rdx, [rbp-168]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-176], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-184], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-176]
  mov rdx, [rbp-184]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L212
  .L211:
  call rt_alloc16
  mov qword ptr [rbp-192], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  .L212:
  .L210:
  jmp .L208
  .L207:
  cmp qword ptr [rbp-56], 0
  jne .L213
  .L207x:
  call rt_alloc16
  mov qword ptr [rbp-200], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  jmp .L214
  .L213:
  call rt_trap_impossible
  .L214:
  .L208:
  .L206:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Frontend_x46_Canonical_x46_Ast_x46_decDataKind
vuna_Vuna_x46_Compiler_x46_Frontend_x46_Canonical_x46_Ast_x46_decDataKind:
  push rbp
  mov rbp, rsp
  sub rsp, 208
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L215:
  mov rax, [rbp-16]
  test rax, rax
  jg .L216
  call rt_alloc16
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  jmp .L217
  .L216:
  mov rdi, [rbp-16]
  mov rsi, [rbp-24]
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Bytes_x46_decTag
  mov qword ptr [rbp-48], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-56], rax
  cmp qword ptr [rbp-56], 1
  jne .L218
  mov rdx, [rbp-48]
  mov rax, [rdx+8]
  mov qword ptr [rbp-72], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-80], rax
  mov rdx, [rbp-72]
  mov rax, [rdx+8]
  mov qword ptr [rbp-88], rax
  mov rax, [rbp-80]
  test rax, rax
  jne .L220
  call rt_alloc16
  mov qword ptr [rbp-96], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov qword ptr [rbp-104], rdx
  mov rax, [rbp-88]
  mov qword ptr [rbp-112], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-120], rax
  mov rax, [rbp-104]
  mov rdx, [rbp-120]
  mov qword ptr [rdx], rax
  mov rax, [rbp-112]
  mov rdx, [rbp-120]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-128], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-136], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-128]
  mov rdx, [rbp-136]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L221
  .L220:
  mov rax, [rbp-80]
  cmp rax, 1
  jne .L222
  call rt_alloc16
  mov qword ptr [rbp-144], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov qword ptr [rbp-152], rdx
  mov rax, [rbp-88]
  mov qword ptr [rbp-160], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-168], rax
  mov rax, [rbp-152]
  mov rdx, [rbp-168]
  mov qword ptr [rdx], rax
  mov rax, [rbp-160]
  mov rdx, [rbp-168]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-176], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-184], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-176]
  mov rdx, [rbp-184]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L223
  .L222:
  call rt_alloc16
  mov qword ptr [rbp-192], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  .L223:
  .L221:
  jmp .L219
  .L218:
  cmp qword ptr [rbp-56], 0
  jne .L224
  .L218x:
  call rt_alloc16
  mov qword ptr [rbp-200], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  jmp .L225
  .L224:
  call rt_trap_impossible
  .L225:
  .L219:
  .L217:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Frontend_x46_Canonical_x46_Ast_x46_decDataStyle
vuna_Vuna_x46_Compiler_x46_Frontend_x46_Canonical_x46_Ast_x46_decDataStyle:
  push rbp
  mov rbp, rsp
  sub rsp, 208
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L226:
  mov rax, [rbp-16]
  test rax, rax
  jg .L227
  call rt_alloc16
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  jmp .L228
  .L227:
  mov rdi, [rbp-16]
  mov rsi, [rbp-24]
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Bytes_x46_decTag
  mov qword ptr [rbp-48], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-56], rax
  cmp qword ptr [rbp-56], 1
  jne .L229
  mov rdx, [rbp-48]
  mov rax, [rdx+8]
  mov qword ptr [rbp-72], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-80], rax
  mov rdx, [rbp-72]
  mov rax, [rdx+8]
  mov qword ptr [rbp-88], rax
  mov rax, [rbp-80]
  test rax, rax
  jne .L231
  call rt_alloc16
  mov qword ptr [rbp-96], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov qword ptr [rbp-104], rdx
  mov rax, [rbp-88]
  mov qword ptr [rbp-112], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-120], rax
  mov rax, [rbp-104]
  mov rdx, [rbp-120]
  mov qword ptr [rdx], rax
  mov rax, [rbp-112]
  mov rdx, [rbp-120]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-128], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-136], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-128]
  mov rdx, [rbp-136]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L232
  .L231:
  mov rax, [rbp-80]
  cmp rax, 1
  jne .L233
  call rt_alloc16
  mov qword ptr [rbp-144], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov qword ptr [rbp-152], rdx
  mov rax, [rbp-88]
  mov qword ptr [rbp-160], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-168], rax
  mov rax, [rbp-152]
  mov rdx, [rbp-168]
  mov qword ptr [rdx], rax
  mov rax, [rbp-160]
  mov rdx, [rbp-168]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-176], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-184], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-176]
  mov rdx, [rbp-184]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L234
  .L233:
  call rt_alloc16
  mov qword ptr [rbp-192], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  .L234:
  .L232:
  jmp .L230
  .L229:
  cmp qword ptr [rbp-56], 0
  jne .L235
  .L229x:
  call rt_alloc16
  mov qword ptr [rbp-200], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  jmp .L236
  .L235:
  call rt_trap_impossible
  .L236:
  .L230:
  .L228:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Frontend_x46_Canonical_x46_Ast_x46_decListDigits
vuna_Vuna_x46_Compiler_x46_Frontend_x46_Canonical_x46_Ast_x46_decListDigits:
  push rbx
  push r12
  push rbp
  mov rbp, rsp
  sub rsp, 128
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-128], 0
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-16], 0
  mov r12, rdi
  mov rbx, rsi
  mov qword ptr [rbp-32], rdx
  .L237:
  test r12, r12
  jg .L238
  .L237x:
  call rt_alloc16
  mov qword ptr [rbp-40], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  mov qword ptr [rbp-40], 0
  jmp .L239
  .L238:
  mov rdi, [rbp-32]
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Bytes_x46_curChar
  mov qword ptr [rbp-48], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-56], rax
  cmp qword ptr [rbp-56], 0
  jne .L240
  call rt_alloc16
  mov qword ptr [rbp-64], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  mov qword ptr [rbp-64], 0
  jmp .L241
  .L240:
  cmp qword ptr [rbp-56], 1
  jne .L242
  .L240x:
  mov rdx, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-72], rax
  cmp rax, 58
  jne .L244
  mov rax, rbx
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-80], rax
  mov rdi, [rbp-32]
  mov qword ptr [rbp-32], 0
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Bytes_x46_curSkip
  mov qword ptr [rbp-88], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-96], rax
  mov rax, [rbp-80]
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
  mov qword ptr [rbp-112], 0
  jmp .L245
  .L244:
  mov rax, [rbp-72]
  cmp rax, 48
  jl .L246
  xor rax, rax
  mov r11, [rbp-72]
  cmp r11, 57
  setle al
  jmp .L247
  .L246:
  mov rax, 0
  .L247:
  test rax, rax
  je .L248
  .L247x:
  sub r12, 1
  mov rax, rbx
  imul rax, 10
  mov r11, [rbp-72]
  mov qword ptr [rbp-72], 0
  sub r11, 48
  add rax, r11
  mov rbx, rax
  mov rdi, [rbp-32]
  mov qword ptr [rbp-32], 0
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Bytes_x46_curSkip
  mov qword ptr [rbp-32], rax
  jmp .L237
  .L248:
  call rt_alloc16
  mov qword ptr [rbp-120], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  .L249:
  .L245:
  jmp .L243
  .L242:
  call rt_trap_impossible
  .L243:
  .L241:
  .L239:
  mov rsp, rbp
  pop rbp
  pop r12
  pop rbx
  ret
.globl vuna_Vuna_x46_Compiler_x46_Frontend_x46_Canonical_x46_Ast_x46_decListHead
vuna_Vuna_x46_Compiler_x46_Frontend_x46_Canonical_x46_Ast_x46_decListHead:
  push rbp
  mov rbp, rsp
  sub rsp, 112
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L250:
  mov rax, [rbp-16]
  test rax, rax
  jg .L251
  call rt_alloc16
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  jmp .L252
  .L251:
  mov rdi, [rbp-24]
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Bytes_x46_curChar
  mov qword ptr [rbp-48], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-56], rax
  cmp qword ptr [rbp-56], 1
  jne .L253
  mov rdx, [rbp-48]
  mov rax, [rdx+8]
  cmp rax, 91
  jne .L255
  mov rax, [rbp-16]
  sub rax, 1
  mov qword ptr [rbp-72], rax
  mov rax, 0
  mov qword ptr [rbp-80], rax
  mov rdi, [rbp-24]
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Bytes_x46_curSkip
  mov qword ptr [rbp-88], rax
  mov rdi, [rbp-72]
  mov rsi, [rbp-80]
  mov rdx, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Frontend_x46_Canonical_x46_Ast_x46_decListDigits
  .L255:
  call rt_alloc16
  mov qword ptr [rbp-96], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  .L256:
  jmp .L254
  .L253:
  call rt_alloc16
  mov qword ptr [rbp-104], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  .L254:
  .L252:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_gv_Vuna_x46_Compiler_x46_Frontend_x46_Canonical_x46_Ast_x46_decStrPat
vuna_gv_Vuna_x46_Compiler_x46_Frontend_x46_Canonical_x46_Ast_x46_decStrPat:
  mov rdi, rsi
  mov rsi, rdx
  jmp vuna_Vuna_x46_Compiler_x46_Frontend_x46_Canonical_x46_Ast_x46_decStrPat
.globl vuna_Vuna_x46_Compiler_x46_Frontend_x46_Canonical_x46_Ast_x46_decPat
vuna_Vuna_x46_Compiler_x46_Frontend_x46_Canonical_x46_Ast_x46_decPat:
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 1296
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-1168], 0
  mov qword ptr [rbp-1144], 0
  mov qword ptr [rbp-1088], 0
  mov qword ptr [rbp-1064], 0
  mov qword ptr [rbp-944], 0
  mov qword ptr [rbp-920], 0
  mov qword ptr [rbp-800], 0
  mov qword ptr [rbp-776], 0
  mov qword ptr [rbp-640], 0
  mov qword ptr [rbp-616], 0
  mov qword ptr [rbp-568], 0
  mov qword ptr [rbp-544], 0
  mov qword ptr [rbp-352], 0
  mov qword ptr [rbp-328], 0
  mov qword ptr [rbp-280], 0
  mov qword ptr [rbp-256], 0
  mov qword ptr [rbp-136], 0
  mov qword ptr [rbp-112], 0
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-16], 0
  mov rbx, rdi
  mov qword ptr [rbp-24], rsi
  .L257:
  test rbx, rbx
  jg .L258
  .L257x:
  call rt_alloc16
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  mov qword ptr [rbp-32], 0
  jmp .L259
  .L258:
  mov rdi, rbx
  mov rsi, [rbp-24]
  mov qword ptr [rbp-24], 0
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Bytes_x46_decTag
  mov qword ptr [rbp-48], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-56], rax
  cmp qword ptr [rbp-56], 1
  jne .L260
  mov rdx, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-72], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-80], rax
  mov rdx, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-88], rax
  mov rax, [rbp-80]
  mov qword ptr [rbp-80], 0
  cmp rax, 6
  ja .L270
  lea r11, [rip + .L269]
  jmp qword ptr [r11+rax*8]
  .p2align 3
  .L269:
  .quad .L262
  .quad .L263
  .quad .L264
  .quad .L265
  .quad .L266
  .quad .L267
  .quad .L268
  .L262:
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-96], rax
  mov rax, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov qword ptr [rbp-104], rax
  mov rdi, [rbp-96]
  mov rsi, rax
  mov qword ptr [rbp-104], 0
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Bytes_x46_decStr
  mov qword ptr [rbp-120], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-128], rax
  cmp qword ptr [rbp-128], 1
  jne .L272
  mov rdx, [rbp-120]
  mov qword ptr [rbp-120], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-144], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-152], rax
  mov rdx, [rbp-144]
  mov qword ptr [rbp-144], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-160], rax
  mov rax, [rbp-152]
  mov qword ptr [rbp-152], 0
  mov qword ptr [rbp-168], rax
  mov rdi, [rip + rt_caf_Vuna_x46_Compiler_x46_Frontend_x46_Canonical_x46_Ast_x46_noSpan]
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Ast_x46_detachedNodeRef
  mov qword ptr [rbp-176], rax
  call rt_alloc32
  mov qword ptr [rbp-184], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-168]
  mov qword ptr [rbp-168], 0
  mov rdx, [rbp-184]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-176]
  mov qword ptr [rbp-176], 0
  mov rdx, [rbp-184]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-184], 0
  mov qword ptr [rbp-192], rax
  mov rax, [rbp-160]
  mov qword ptr [rbp-160], 0
  mov qword ptr [rbp-200], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-208], rax
  mov rax, [rbp-192]
  mov qword ptr [rbp-192], 0
  mov rdx, [rbp-208]
  mov qword ptr [rdx], rax
  mov rax, [rbp-200]
  mov qword ptr [rbp-200], 0
  mov rdx, [rbp-208]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-208], 0
  mov qword ptr [rbp-216], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-224], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-216]
  mov qword ptr [rbp-216], 0
  mov rdx, [rbp-224]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-224], 0
  jmp .L273
  .L272:
  cmp qword ptr [rbp-128], 0
  jne .L274
  .L272x:
  call rt_alloc16
  mov qword ptr [rbp-232], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  mov qword ptr [rbp-232], 0
  jmp .L275
  .L274:
  call rt_trap_impossible
  .L275:
  .L273:
  jmp .L271
  .L263:
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-240], rax
  mov rax, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov qword ptr [rbp-248], rax
  mov rdi, [rbp-240]
  mov rsi, rax
  mov qword ptr [rbp-248], 0
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Bytes_x46_decStr
  mov qword ptr [rbp-264], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-272], rax
  cmp qword ptr [rbp-272], 1
  jne .L276
  mov rdx, [rbp-264]
  mov qword ptr [rbp-264], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-288], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-296], rax
  mov rdx, [rbp-288]
  mov qword ptr [rbp-288], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-304], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-312], rax
  mov rax, [rbp-304]
  mov qword ptr [rbp-304], 0
  mov qword ptr [rbp-320], rax
  mov rdi, [rbp-312]
  mov rsi, rax
  mov qword ptr [rbp-320], 0
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Canonical_x46_Ast_x46_decPat
  mov qword ptr [rbp-336], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-344], rax
  cmp qword ptr [rbp-344], 1
  jne .L278
  mov rdx, [rbp-336]
  mov qword ptr [rbp-336], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-360], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-368], rax
  mov rdx, [rbp-360]
  mov qword ptr [rbp-360], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-376], rax
  mov rax, [rbp-296]
  mov qword ptr [rbp-296], 0
  mov qword ptr [rbp-384], rax
  mov rax, [rbp-368]
  mov qword ptr [rbp-368], 0
  mov qword ptr [rbp-392], rax
  mov rdi, [rip + rt_caf_Vuna_x46_Compiler_x46_Frontend_x46_Canonical_x46_Ast_x46_noSpan]
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Ast_x46_detachedNodeRef
  mov qword ptr [rbp-400], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-408], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-384]
  mov qword ptr [rbp-384], 0
  mov rdx, [rbp-408]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-392]
  mov qword ptr [rbp-392], 0
  mov rdx, [rbp-408]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-400]
  mov qword ptr [rbp-400], 0
  mov rdx, [rbp-408]
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  mov qword ptr [rbp-408], 0
  mov qword ptr [rbp-416], rax
  mov rax, [rbp-376]
  mov qword ptr [rbp-376], 0
  mov qword ptr [rbp-424], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-432], rax
  mov rax, [rbp-416]
  mov qword ptr [rbp-416], 0
  mov rdx, [rbp-432]
  mov qword ptr [rdx], rax
  mov rax, [rbp-424]
  mov qword ptr [rbp-424], 0
  mov rdx, [rbp-432]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-432], 0
  mov qword ptr [rbp-440], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-448], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-440]
  mov qword ptr [rbp-440], 0
  mov rdx, [rbp-448]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-448], 0
  jmp .L279
  .L278:
  cmp qword ptr [rbp-344], 0
  jne .L280
  .L278x:
  call rt_alloc16
  mov qword ptr [rbp-456], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  mov qword ptr [rbp-456], 0
  jmp .L281
  .L280:
  call rt_trap_impossible
  .L281:
  .L279:
  jmp .L277
  .L276:
  cmp qword ptr [rbp-272], 0
  jne .L282
  .L276x:
  call rt_alloc16
  mov qword ptr [rbp-464], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  mov qword ptr [rbp-464], 0
  jmp .L283
  .L282:
  call rt_trap_impossible
  .L283:
  .L277:
  jmp .L271
  .L264:
  mov rdi, [rip + rt_caf_Vuna_x46_Compiler_x46_Frontend_x46_Canonical_x46_Ast_x46_noSpan]
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Ast_x46_detachedNodeRef
  mov qword ptr [rbp-472], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-480], rax
  mov rdx, rax
  mov qword ptr [rdx], 2
  mov rax, [rbp-472]
  mov qword ptr [rbp-472], 0
  mov rdx, [rbp-480]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-480], 0
  mov qword ptr [rbp-488], rax
  mov rax, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov qword ptr [rbp-496], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-504], rax
  mov rax, [rbp-488]
  mov qword ptr [rbp-488], 0
  mov rdx, [rbp-504]
  mov qword ptr [rdx], rax
  mov rax, [rbp-496]
  mov qword ptr [rbp-496], 0
  mov rdx, [rbp-504]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-504], 0
  mov qword ptr [rbp-512], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-520], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-512]
  mov qword ptr [rbp-512], 0
  mov rdx, [rbp-520]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-520], 0
  jmp .L271
  .L265:
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-528], rax
  mov rax, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov qword ptr [rbp-536], rax
  mov rdi, [rbp-528]
  mov rsi, rax
  mov qword ptr [rbp-536], 0
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Bytes_x46_decStr
  mov qword ptr [rbp-552], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-560], rax
  cmp qword ptr [rbp-560], 1
  jne .L284
  mov rdx, [rbp-552]
  mov qword ptr [rbp-552], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-576], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-584], rax
  mov rdx, [rbp-576]
  mov qword ptr [rbp-576], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-592], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-600], rax
  mov rax, [rbp-592]
  mov qword ptr [rbp-592], 0
  mov qword ptr [rbp-608], rax
  mov rdi, [rbp-600]
  mov rsi, rax
  mov qword ptr [rbp-608], 0
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Canonical_x46_Ast_x46_decPatList
  mov qword ptr [rbp-624], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-632], rax
  cmp qword ptr [rbp-632], 1
  jne .L286
  mov rdx, [rbp-624]
  mov qword ptr [rbp-624], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-648], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-656], rax
  mov rdx, [rbp-648]
  mov qword ptr [rbp-648], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-664], rax
  mov rax, [rbp-584]
  mov qword ptr [rbp-584], 0
  mov qword ptr [rbp-672], rax
  mov rax, [rbp-656]
  mov qword ptr [rbp-656], 0
  mov qword ptr [rbp-680], rax
  mov rdi, [rip + rt_caf_Vuna_x46_Compiler_x46_Frontend_x46_Canonical_x46_Ast_x46_noSpan]
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Ast_x46_detachedNodeRef
  mov qword ptr [rbp-688], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-696], rax
  mov rdx, rax
  mov qword ptr [rdx], 3
  mov rax, [rbp-672]
  mov qword ptr [rbp-672], 0
  mov rdx, [rbp-696]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-680]
  mov qword ptr [rbp-680], 0
  mov rdx, [rbp-696]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-688]
  mov qword ptr [rbp-688], 0
  mov rdx, [rbp-696]
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  mov qword ptr [rbp-696], 0
  mov qword ptr [rbp-704], rax
  mov rax, [rbp-664]
  mov qword ptr [rbp-664], 0
  mov qword ptr [rbp-712], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-720], rax
  mov rax, [rbp-704]
  mov qword ptr [rbp-704], 0
  mov rdx, [rbp-720]
  mov qword ptr [rdx], rax
  mov rax, [rbp-712]
  mov qword ptr [rbp-712], 0
  mov rdx, [rbp-720]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-720], 0
  mov qword ptr [rbp-728], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-736], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-728]
  mov qword ptr [rbp-728], 0
  mov rdx, [rbp-736]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-736], 0
  jmp .L287
  .L286:
  cmp qword ptr [rbp-632], 0
  jne .L288
  .L286x:
  call rt_alloc16
  mov qword ptr [rbp-744], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  mov qword ptr [rbp-744], 0
  jmp .L289
  .L288:
  call rt_trap_impossible
  .L289:
  .L287:
  jmp .L285
  .L284:
  cmp qword ptr [rbp-560], 0
  jne .L290
  .L284x:
  call rt_alloc16
  mov qword ptr [rbp-752], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  mov qword ptr [rbp-752], 0
  jmp .L291
  .L290:
  call rt_trap_impossible
  .L291:
  .L285:
  jmp .L271
  .L266:
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-760], rax
  mov rax, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov qword ptr [rbp-768], rax
  mov rdi, [rbp-760]
  mov rsi, rax
  mov qword ptr [rbp-768], 0
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Bytes_x46_decInt
  mov qword ptr [rbp-784], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-792], rax
  cmp qword ptr [rbp-792], 1
  jne .L292
  mov rdx, [rbp-784]
  mov qword ptr [rbp-784], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-808], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-816], rax
  mov rdx, [rbp-808]
  mov qword ptr [rbp-808], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-824], rax
  mov rax, [rbp-816]
  mov qword ptr [rbp-816], 0
  mov qword ptr [rbp-832], rax
  mov rdi, [rip + rt_caf_Vuna_x46_Compiler_x46_Frontend_x46_Canonical_x46_Ast_x46_noSpan]
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Ast_x46_detachedNodeRef
  mov qword ptr [rbp-840], rax
  call rt_alloc32
  mov qword ptr [rbp-848], rax
  mov rdx, rax
  mov qword ptr [rdx], 4
  mov rax, [rbp-832]
  mov qword ptr [rbp-832], 0
  mov rdx, [rbp-848]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-840]
  mov qword ptr [rbp-840], 0
  mov rdx, [rbp-848]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-848], 0
  mov qword ptr [rbp-856], rax
  mov rax, [rbp-824]
  mov qword ptr [rbp-824], 0
  mov qword ptr [rbp-864], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-872], rax
  mov rax, [rbp-856]
  mov qword ptr [rbp-856], 0
  mov rdx, [rbp-872]
  mov qword ptr [rdx], rax
  mov rax, [rbp-864]
  mov qword ptr [rbp-864], 0
  mov rdx, [rbp-872]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-872], 0
  mov qword ptr [rbp-880], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-888], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-880]
  mov qword ptr [rbp-880], 0
  mov rdx, [rbp-888]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-888], 0
  jmp .L293
  .L292:
  cmp qword ptr [rbp-792], 0
  jne .L294
  .L292x:
  call rt_alloc16
  mov qword ptr [rbp-896], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  mov qword ptr [rbp-896], 0
  jmp .L295
  .L294:
  call rt_trap_impossible
  .L295:
  .L293:
  jmp .L271
  .L267:
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-904], rax
  mov rax, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov qword ptr [rbp-912], rax
  mov rdi, [rbp-904]
  mov rsi, rax
  mov qword ptr [rbp-912], 0
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Bytes_x46_decStr
  mov qword ptr [rbp-928], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-936], rax
  cmp qword ptr [rbp-936], 1
  jne .L296
  mov rdx, [rbp-928]
  mov qword ptr [rbp-928], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-952], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-960], rax
  mov rdx, [rbp-952]
  mov qword ptr [rbp-952], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-968], rax
  mov rax, [rbp-960]
  mov qword ptr [rbp-960], 0
  mov qword ptr [rbp-976], rax
  mov rdi, [rip + rt_caf_Vuna_x46_Compiler_x46_Frontend_x46_Canonical_x46_Ast_x46_noSpan]
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Ast_x46_detachedNodeRef
  mov qword ptr [rbp-984], rax
  call rt_alloc32
  mov qword ptr [rbp-992], rax
  mov rdx, rax
  mov qword ptr [rdx], 5
  mov rax, [rbp-976]
  mov qword ptr [rbp-976], 0
  mov rdx, [rbp-992]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-984]
  mov qword ptr [rbp-984], 0
  mov rdx, [rbp-992]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-992], 0
  mov qword ptr [rbp-1000], rax
  mov rax, [rbp-968]
  mov qword ptr [rbp-968], 0
  mov qword ptr [rbp-1008], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1016], rax
  mov rax, [rbp-1000]
  mov qword ptr [rbp-1000], 0
  mov rdx, [rbp-1016]
  mov qword ptr [rdx], rax
  mov rax, [rbp-1008]
  mov qword ptr [rbp-1008], 0
  mov rdx, [rbp-1016]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-1016], 0
  mov qword ptr [rbp-1024], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1032], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1024]
  mov qword ptr [rbp-1024], 0
  mov rdx, [rbp-1032]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-1032], 0
  jmp .L297
  .L296:
  cmp qword ptr [rbp-936], 0
  jne .L298
  .L296x:
  call rt_alloc16
  mov qword ptr [rbp-1040], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  mov qword ptr [rbp-1040], 0
  jmp .L299
  .L298:
  call rt_trap_impossible
  .L299:
  .L297:
  jmp .L271
  .L268:
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-1048], rax
  mov rax, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov qword ptr [rbp-1056], rax
  mov rdi, [rbp-1048]
  mov rsi, rax
  mov qword ptr [rbp-1056], 0
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Bytes_x46_decStr
  mov qword ptr [rbp-1072], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-1080], rax
  cmp qword ptr [rbp-1080], 1
  jne .L300
  mov rdx, [rbp-1072]
  mov qword ptr [rbp-1072], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-1096], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-1104], rax
  mov rdx, [rbp-1096]
  mov qword ptr [rbp-1096], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-1112], rax
  lea rax, [rip + vuna_static_vuna_gv_Vuna_x46_Compiler_x46_Frontend_x46_Canonical_x46_Ast_x46_decStrPat_2]
  mov qword ptr [rbp-1120], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-1128], rax
  mov rax, [rbp-1112]
  mov qword ptr [rbp-1112], 0
  mov qword ptr [rbp-1136], rax
  mov rdi, [rbp-1120]
  mov qword ptr [rbp-1120], 0
  mov rsi, [rbp-1128]
  mov rdx, rax
  mov qword ptr [rbp-1136], 0
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Bytes_x46_decList
  mov qword ptr [rbp-1152], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-1160], rax
  cmp qword ptr [rbp-1160], 1
  jne .L302
  mov rdx, [rbp-1152]
  mov qword ptr [rbp-1152], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-1176], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-1184], rax
  mov rdx, [rbp-1176]
  mov qword ptr [rbp-1176], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-1192], rax
  mov rax, [rbp-1104]
  mov qword ptr [rbp-1104], 0
  mov qword ptr [rbp-1200], rax
  mov rax, [rbp-1184]
  mov qword ptr [rbp-1184], 0
  mov qword ptr [rbp-1208], rax
  mov rdi, [rip + rt_caf_Vuna_x46_Compiler_x46_Frontend_x46_Canonical_x46_Ast_x46_noSpan]
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Ast_x46_detachedNodeRef
  mov qword ptr [rbp-1216], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-1224], rax
  mov rdx, rax
  mov qword ptr [rdx], 6
  mov rax, [rbp-1200]
  mov qword ptr [rbp-1200], 0
  mov rdx, [rbp-1224]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1208]
  mov qword ptr [rbp-1208], 0
  mov rdx, [rbp-1224]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-1216]
  mov qword ptr [rbp-1216], 0
  mov rdx, [rbp-1224]
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  mov qword ptr [rbp-1224], 0
  mov qword ptr [rbp-1232], rax
  mov rax, [rbp-1192]
  mov qword ptr [rbp-1192], 0
  mov qword ptr [rbp-1240], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1248], rax
  mov rax, [rbp-1232]
  mov qword ptr [rbp-1232], 0
  mov rdx, [rbp-1248]
  mov qword ptr [rdx], rax
  mov rax, [rbp-1240]
  mov qword ptr [rbp-1240], 0
  mov rdx, [rbp-1248]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-1248], 0
  mov qword ptr [rbp-1256], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1264], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1256]
  mov qword ptr [rbp-1256], 0
  mov rdx, [rbp-1264]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-1264], 0
  jmp .L303
  .L302:
  cmp qword ptr [rbp-1160], 0
  jne .L304
  .L302x:
  call rt_alloc16
  mov qword ptr [rbp-1272], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  mov qword ptr [rbp-1272], 0
  jmp .L305
  .L304:
  call rt_trap_impossible
  .L305:
  .L303:
  jmp .L301
  .L300:
  cmp qword ptr [rbp-1080], 0
  jne .L306
  .L300x:
  call rt_alloc16
  mov qword ptr [rbp-1280], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  mov qword ptr [rbp-1280], 0
  jmp .L307
  .L306:
  call rt_trap_impossible
  .L307:
  .L301:
  jmp .L271
  .L270:
  call rt_alloc16
  mov qword ptr [rbp-1288], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  .L271:
  jmp .L261
  .L260:
  cmp qword ptr [rbp-56], 0
  jne .L308
  .L260x:
  call rt_alloc16
  mov qword ptr [rbp-1296], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  mov qword ptr [rbp-1296], 0
  jmp .L309
  .L308:
  call rt_trap_impossible
  .L309:
  .L261:
  .L259:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Vuna_x46_Compiler_x46_Frontend_x46_Canonical_x46_Ast_x46_decStrPat
vuna_Vuna_x46_Compiler_x46_Frontend_x46_Canonical_x46_Ast_x46_decStrPat:
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 256
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-152], 0
  mov qword ptr [rbp-128], 0
  mov qword ptr [rbp-80], 0
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-16], 0
  mov rbx, rdi
  mov qword ptr [rbp-24], rsi
  .L310:
  test rbx, rbx
  jg .L311
  .L310x:
  call rt_alloc16
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  mov qword ptr [rbp-32], 0
  jmp .L312
  .L311:
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-40], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-48], rax
  mov rdi, [rbp-40]
  mov rsi, rax
  mov qword ptr [rbp-48], 0
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Bytes_x46_decStr
  mov qword ptr [rbp-64], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-72], rax
  cmp qword ptr [rbp-72], 1
  jne .L313
  mov rdx, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-88], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-96], rax
  mov rdx, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-104], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-112], rax
  mov rax, [rbp-104]
  mov qword ptr [rbp-104], 0
  mov qword ptr [rbp-120], rax
  mov rdi, [rbp-112]
  mov rsi, rax
  mov qword ptr [rbp-120], 0
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Canonical_x46_Ast_x46_decPat
  mov qword ptr [rbp-136], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-144], rax
  cmp qword ptr [rbp-144], 1
  jne .L315
  mov rdx, [rbp-136]
  mov qword ptr [rbp-136], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-160], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-168], rax
  mov rdx, [rbp-160]
  mov qword ptr [rbp-160], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-176], rax
  mov rax, [rbp-96]
  mov qword ptr [rbp-96], 0
  mov qword ptr [rbp-184], rax
  mov rax, [rbp-168]
  mov qword ptr [rbp-168], 0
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
  mov rax, [rbp-176]
  mov qword ptr [rbp-176], 0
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
  jmp .L316
  .L315:
  cmp qword ptr [rbp-144], 0
  jne .L317
  .L315x:
  call rt_alloc16
  mov qword ptr [rbp-248], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  mov qword ptr [rbp-248], 0
  jmp .L318
  .L317:
  call rt_trap_impossible
  .L318:
  .L316:
  jmp .L314
  .L313:
  cmp qword ptr [rbp-72], 0
  jne .L319
  .L313x:
  call rt_alloc16
  mov qword ptr [rbp-256], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  mov qword ptr [rbp-256], 0
  jmp .L320
  .L319:
  call rt_trap_impossible
  .L320:
  .L314:
  .L312:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Vuna_x46_Compiler_x46_Frontend_x46_Canonical_x46_Ast_x46_decPatList
vuna_Vuna_x46_Compiler_x46_Frontend_x46_Canonical_x46_Ast_x46_decPatList:
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 144
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-144], 0
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-16], 0
  mov rbx, rdi
  mov qword ptr [rbp-24], rsi
  .L321:
  test rbx, rbx
  jg .L322
  .L321x:
  call rt_alloc16
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  mov qword ptr [rbp-32], 0
  jmp .L323
  .L322:
  mov rdi, rbx
  mov rsi, [rbp-24]
  mov qword ptr [rbp-24], 0
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Canonical_x46_Ast_x46_decListHead
  mov qword ptr [rbp-48], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-56], rax
  cmp qword ptr [rbp-56], 1
  jne .L324
  mov rdx, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-72], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-80], rax
  mov rdx, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-88], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-96], rax
  mov rax, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov qword ptr [rbp-104], rax
  mov rax, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov qword ptr [rbp-112], rax
  call rt_alloc16
  mov qword ptr [rbp-120], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  mov qword ptr [rbp-120], 0
  mov qword ptr [rbp-128], rax
  mov rdi, [rbp-96]
  mov rsi, [rbp-104]
  mov qword ptr [rbp-104], 0
  mov rdx, [rbp-112]
  mov qword ptr [rbp-112], 0
  mov rcx, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Vuna_x46_Compiler_x46_Frontend_x46_Canonical_x46_Ast_x46_decPatListItems
  .L324:
  cmp qword ptr [rbp-56], 0
  jne .L326
  .L324x:
  call rt_alloc16
  mov qword ptr [rbp-136], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  mov qword ptr [rbp-136], 0
  jmp .L327
  .L326:
  call rt_trap_impossible
  .L327:
  .L325:
  .L323:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Vuna_x46_Compiler_x46_Frontend_x46_Canonical_x46_Ast_x46_decPatListItems
vuna_Vuna_x46_Compiler_x46_Frontend_x46_Canonical_x46_Ast_x46_decPatListItems:
  push rbx
  push r12
  push rbp
  mov rbp, rsp
  sub rsp, 192
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-136], 0
  mov qword ptr [rbp-112], 0
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-16], 0
  mov rbx, rdi
  mov r12, rsi
  mov qword ptr [rbp-32], rdx
  mov qword ptr [rbp-40], rcx
  .L328:
  test rbx, rbx
  jg .L329
  .L328x:
  call rt_alloc16
  mov qword ptr [rbp-48], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  mov qword ptr [rbp-48], 0
  jmp .L330
  .L329:
  test r12, r12
  jg .L331
  .L329x:
  mov rdi, [rbp-40]
  mov qword ptr [rbp-40], 0
  call vuna_Base_x46_Data_x46_List_x46_reverse
  mov qword ptr [rbp-56], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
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
  mov qword ptr [rbp-88], 0
  jmp .L332
  .L331:
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-96], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-104], rax
  mov rdi, [rbp-96]
  mov rsi, rax
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Canonical_x46_Ast_x46_decPat
  mov qword ptr [rbp-120], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-128], rax
  cmp qword ptr [rbp-128], 1
  jne .L333
  mov rdx, [rbp-120]
  mov qword ptr [rbp-120], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-144], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-152], rax
  mov rdx, [rbp-144]
  mov rax, [rdx+8]
  mov qword ptr [rbp-160], rax
  sub rbx, 1
  sub r12, 1
  mov rax, [rbp-160]
  mov qword ptr [rbp-32], rax
  mov rax, [rbp-152]
  mov qword ptr [rbp-168], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-176], rax
  call rt_alloc32
  mov qword ptr [rbp-184], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-168]
  mov rdx, [rbp-184]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-176]
  mov rdx, [rbp-184]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-40], rdx
  jmp .L328
  .L333:
  cmp qword ptr [rbp-128], 0
  jne .L335
  .L333x:
  call rt_alloc16
  mov qword ptr [rbp-192], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  mov qword ptr [rbp-192], 0
  jmp .L336
  .L335:
  call rt_trap_impossible
  .L336:
  .L334:
  .L332:
  .L330:
  mov rsp, rbp
  pop rbp
  pop r12
  pop rbx
  ret
.globl vuna_Vuna_x46_Compiler_x46_Frontend_x46_Canonical_x46_Ast_x46_decInterpPart
vuna_Vuna_x46_Compiler_x46_Frontend_x46_Canonical_x46_Ast_x46_decInterpPart:
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 384
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-384], 0
  mov qword ptr [rbp-272], 0
  mov qword ptr [rbp-248], 0
  mov qword ptr [rbp-136], 0
  mov qword ptr [rbp-112], 0
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-16], 0
  mov rbx, rdi
  mov qword ptr [rbp-24], rsi
  .L337:
  test rbx, rbx
  jg .L338
  .L337x:
  call rt_alloc16
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  mov qword ptr [rbp-32], 0
  jmp .L339
  .L338:
  mov rdi, rbx
  mov rsi, [rbp-24]
  mov qword ptr [rbp-24], 0
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Bytes_x46_decTag
  mov qword ptr [rbp-48], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-56], rax
  cmp qword ptr [rbp-56], 1
  jne .L340
  mov rdx, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-72], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-80], rax
  mov rdx, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-88], rax
  mov rax, [rbp-80]
  test rax, rax
  jne .L342
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-96], rax
  mov rax, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov qword ptr [rbp-104], rax
  mov rdi, [rbp-96]
  mov rsi, rax
  mov qword ptr [rbp-104], 0
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Bytes_x46_decStr
  mov qword ptr [rbp-120], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-128], rax
  cmp qword ptr [rbp-128], 1
  jne .L344
  mov rdx, [rbp-120]
  mov qword ptr [rbp-120], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-144], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-152], rax
  mov rdx, [rbp-144]
  mov qword ptr [rbp-144], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-160], rax
  mov rax, [rbp-152]
  mov qword ptr [rbp-152], 0
  mov qword ptr [rbp-168], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-176], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-168]
  mov qword ptr [rbp-168], 0
  mov rdx, [rbp-176]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-176], 0
  mov qword ptr [rbp-184], rax
  mov rax, [rbp-160]
  mov qword ptr [rbp-160], 0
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
  mov qword ptr [rbp-216], 0
  jmp .L345
  .L344:
  cmp qword ptr [rbp-128], 0
  jne .L346
  .L344x:
  call rt_alloc16
  mov qword ptr [rbp-224], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  mov qword ptr [rbp-224], 0
  jmp .L347
  .L346:
  call rt_trap_impossible
  .L347:
  .L345:
  jmp .L343
  .L342:
  mov rax, [rbp-80]
  mov qword ptr [rbp-80], 0
  cmp rax, 1
  jne .L348
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-232], rax
  mov rax, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov qword ptr [rbp-240], rax
  mov rdi, [rbp-232]
  mov rsi, rax
  mov qword ptr [rbp-240], 0
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Canonical_x46_Ast_x46_decExpr
  mov qword ptr [rbp-256], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-264], rax
  cmp qword ptr [rbp-264], 1
  jne .L350
  mov rdx, [rbp-256]
  mov qword ptr [rbp-256], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-280], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-288], rax
  mov rdx, [rbp-280]
  mov qword ptr [rbp-280], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-296], rax
  mov rax, [rbp-288]
  mov qword ptr [rbp-288], 0
  mov qword ptr [rbp-304], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-312], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-304]
  mov qword ptr [rbp-304], 0
  mov rdx, [rbp-312]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-312], 0
  mov qword ptr [rbp-320], rax
  mov rax, [rbp-296]
  mov qword ptr [rbp-296], 0
  mov qword ptr [rbp-328], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-336], rax
  mov rax, [rbp-320]
  mov qword ptr [rbp-320], 0
  mov rdx, [rbp-336]
  mov qword ptr [rdx], rax
  mov rax, [rbp-328]
  mov qword ptr [rbp-328], 0
  mov rdx, [rbp-336]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-336], 0
  mov qword ptr [rbp-344], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-352], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-344]
  mov qword ptr [rbp-344], 0
  mov rdx, [rbp-352]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-352], 0
  jmp .L351
  .L350:
  cmp qword ptr [rbp-264], 0
  jne .L352
  .L350x:
  call rt_alloc16
  mov qword ptr [rbp-360], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  mov qword ptr [rbp-360], 0
  jmp .L353
  .L352:
  call rt_trap_impossible
  .L353:
  .L351:
  jmp .L349
  .L348:
  call rt_alloc16
  mov qword ptr [rbp-368], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  .L349:
  .L343:
  jmp .L341
  .L340:
  cmp qword ptr [rbp-56], 0
  jne .L354
  .L340x:
  call rt_alloc16
  mov qword ptr [rbp-376], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  mov qword ptr [rbp-376], 0
  jmp .L355
  .L354:
  call rt_trap_impossible
  .L355:
  .L341:
  .L339:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Vuna_x46_Compiler_x46_Frontend_x46_Canonical_x46_Ast_x46_decDoStmt
vuna_Vuna_x46_Compiler_x46_Frontend_x46_Canonical_x46_Ast_x46_decDoStmt:
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 640
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-640], 0
  mov qword ptr [rbp-520], 0
  mov qword ptr [rbp-496], 0
  mov qword ptr [rbp-368], 0
  mov qword ptr [rbp-344], 0
  mov qword ptr [rbp-208], 0
  mov qword ptr [rbp-184], 0
  mov qword ptr [rbp-136], 0
  mov qword ptr [rbp-112], 0
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-16], 0
  mov rbx, rdi
  mov qword ptr [rbp-24], rsi
  .L356:
  test rbx, rbx
  jg .L357
  .L356x:
  call rt_alloc16
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  mov qword ptr [rbp-32], 0
  jmp .L358
  .L357:
  mov rdi, rbx
  mov rsi, [rbp-24]
  mov qword ptr [rbp-24], 0
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Bytes_x46_decTag
  mov qword ptr [rbp-48], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-56], rax
  cmp qword ptr [rbp-56], 1
  jne .L359
  mov rdx, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-72], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-80], rax
  mov rdx, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-88], rax
  mov rax, [rbp-80]
  test rax, rax
  jne .L361
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-96], rax
  mov rax, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov qword ptr [rbp-104], rax
  mov rdi, [rbp-96]
  mov rsi, rax
  mov qword ptr [rbp-104], 0
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Canonical_x46_Ast_x46_decPat
  mov qword ptr [rbp-120], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-128], rax
  cmp qword ptr [rbp-128], 1
  jne .L363
  mov rdx, [rbp-120]
  mov qword ptr [rbp-120], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-144], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-152], rax
  mov rdx, [rbp-144]
  mov qword ptr [rbp-144], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-160], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-168], rax
  mov rax, [rbp-160]
  mov qword ptr [rbp-160], 0
  mov qword ptr [rbp-176], rax
  mov rdi, [rbp-168]
  mov rsi, rax
  mov qword ptr [rbp-176], 0
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Canonical_x46_Ast_x46_decExpr
  mov qword ptr [rbp-192], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-200], rax
  cmp qword ptr [rbp-200], 1
  jne .L365
  mov rdx, [rbp-192]
  mov qword ptr [rbp-192], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-216], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-224], rax
  mov rdx, [rbp-216]
  mov qword ptr [rbp-216], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-232], rax
  mov rax, [rbp-152]
  mov qword ptr [rbp-152], 0
  mov qword ptr [rbp-240], rax
  mov rax, [rbp-224]
  mov qword ptr [rbp-224], 0
  mov qword ptr [rbp-248], rax
  mov rax, [rip + rt_caf_Vuna_x46_Compiler_x46_Frontend_x46_Ast_x46_noNodeRef]
  mov qword ptr [rbp-256], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-264], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-240]
  mov qword ptr [rbp-240], 0
  mov rdx, [rbp-264]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-248]
  mov qword ptr [rbp-248], 0
  mov rdx, [rbp-264]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-256]
  mov qword ptr [rbp-256], 0
  mov rdx, [rbp-264]
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  mov qword ptr [rbp-264], 0
  mov qword ptr [rbp-272], rax
  mov rax, [rbp-232]
  mov qword ptr [rbp-232], 0
  mov qword ptr [rbp-280], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-288], rax
  mov rax, [rbp-272]
  mov qword ptr [rbp-272], 0
  mov rdx, [rbp-288]
  mov qword ptr [rdx], rax
  mov rax, [rbp-280]
  mov qword ptr [rbp-280], 0
  mov rdx, [rbp-288]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-288], 0
  mov qword ptr [rbp-296], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-304], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-296]
  mov qword ptr [rbp-296], 0
  mov rdx, [rbp-304]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-304], 0
  jmp .L366
  .L365:
  cmp qword ptr [rbp-200], 0
  jne .L367
  .L365x:
  call rt_alloc16
  mov qword ptr [rbp-312], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  mov qword ptr [rbp-312], 0
  jmp .L368
  .L367:
  call rt_trap_impossible
  .L368:
  .L366:
  jmp .L364
  .L363:
  cmp qword ptr [rbp-128], 0
  jne .L369
  .L363x:
  call rt_alloc16
  mov qword ptr [rbp-320], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  mov qword ptr [rbp-320], 0
  jmp .L370
  .L369:
  call rt_trap_impossible
  .L370:
  .L364:
  jmp .L362
  .L361:
  mov rax, [rbp-80]
  cmp rax, 1
  jne .L371
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-328], rax
  mov rax, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov qword ptr [rbp-336], rax
  mov rdi, [rbp-328]
  mov rsi, rax
  mov qword ptr [rbp-336], 0
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Canonical_x46_Ast_x46_decExpr
  mov qword ptr [rbp-352], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-360], rax
  cmp qword ptr [rbp-360], 1
  jne .L373
  mov rdx, [rbp-352]
  mov qword ptr [rbp-352], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-376], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-384], rax
  mov rdx, [rbp-376]
  mov qword ptr [rbp-376], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-392], rax
  mov rax, [rbp-384]
  mov qword ptr [rbp-384], 0
  mov qword ptr [rbp-400], rax
  mov rax, [rip + rt_caf_Vuna_x46_Compiler_x46_Frontend_x46_Ast_x46_noNodeRef]
  mov qword ptr [rbp-408], rax
  call rt_alloc32
  mov qword ptr [rbp-416], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-400]
  mov qword ptr [rbp-400], 0
  mov rdx, [rbp-416]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-408]
  mov qword ptr [rbp-408], 0
  mov rdx, [rbp-416]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-416], 0
  mov qword ptr [rbp-424], rax
  mov rax, [rbp-392]
  mov qword ptr [rbp-392], 0
  mov qword ptr [rbp-432], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-440], rax
  mov rax, [rbp-424]
  mov qword ptr [rbp-424], 0
  mov rdx, [rbp-440]
  mov qword ptr [rdx], rax
  mov rax, [rbp-432]
  mov qword ptr [rbp-432], 0
  mov rdx, [rbp-440]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-440], 0
  mov qword ptr [rbp-448], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-456], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-448]
  mov qword ptr [rbp-448], 0
  mov rdx, [rbp-456]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-456], 0
  jmp .L374
  .L373:
  cmp qword ptr [rbp-360], 0
  jne .L375
  .L373x:
  call rt_alloc16
  mov qword ptr [rbp-464], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  mov qword ptr [rbp-464], 0
  jmp .L376
  .L375:
  call rt_trap_impossible
  .L376:
  .L374:
  jmp .L372
  .L371:
  mov rax, [rbp-80]
  mov qword ptr [rbp-80], 0
  cmp rax, 2
  jne .L377
  lea rax, [rip + vuna_static_vuna_gv_Vuna_x46_Compiler_x46_Frontend_x46_Canonical_x46_Ast_x46_decBinding_2]
  mov qword ptr [rbp-472], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-480], rax
  mov rax, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov qword ptr [rbp-488], rax
  mov rdi, [rbp-472]
  mov qword ptr [rbp-472], 0
  mov rsi, [rbp-480]
  mov rdx, rax
  mov qword ptr [rbp-488], 0
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Bytes_x46_decList
  mov qword ptr [rbp-504], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-512], rax
  cmp qword ptr [rbp-512], 1
  jne .L379
  mov rdx, [rbp-504]
  mov qword ptr [rbp-504], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-528], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-536], rax
  mov rdx, [rbp-528]
  mov qword ptr [rbp-528], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-544], rax
  mov rax, [rbp-536]
  mov qword ptr [rbp-536], 0
  mov qword ptr [rbp-552], rax
  mov rax, [rip + rt_caf_Vuna_x46_Compiler_x46_Frontend_x46_Ast_x46_noNodeRef]
  mov qword ptr [rbp-560], rax
  call rt_alloc32
  mov qword ptr [rbp-568], rax
  mov rdx, rax
  mov qword ptr [rdx], 2
  mov rax, [rbp-552]
  mov qword ptr [rbp-552], 0
  mov rdx, [rbp-568]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-560]
  mov qword ptr [rbp-560], 0
  mov rdx, [rbp-568]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-568], 0
  mov qword ptr [rbp-576], rax
  mov rax, [rbp-544]
  mov qword ptr [rbp-544], 0
  mov qword ptr [rbp-584], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-592], rax
  mov rax, [rbp-576]
  mov qword ptr [rbp-576], 0
  mov rdx, [rbp-592]
  mov qword ptr [rdx], rax
  mov rax, [rbp-584]
  mov qword ptr [rbp-584], 0
  mov rdx, [rbp-592]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-592], 0
  mov qword ptr [rbp-600], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-608], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-600]
  mov qword ptr [rbp-600], 0
  mov rdx, [rbp-608]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-608], 0
  jmp .L380
  .L379:
  cmp qword ptr [rbp-512], 0
  jne .L381
  .L379x:
  call rt_alloc16
  mov qword ptr [rbp-616], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  mov qword ptr [rbp-616], 0
  jmp .L382
  .L381:
  call rt_trap_impossible
  .L382:
  .L380:
  jmp .L378
  .L377:
  call rt_alloc16
  mov qword ptr [rbp-624], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  .L378:
  .L372:
  .L362:
  jmp .L360
  .L359:
  cmp qword ptr [rbp-56], 0
  jne .L383
  .L359x:
  call rt_alloc16
  mov qword ptr [rbp-632], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  mov qword ptr [rbp-632], 0
  jmp .L384
  .L383:
  call rt_trap_impossible
  .L384:
  .L360:
  .L358:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Vuna_x46_Compiler_x46_Frontend_x46_Canonical_x46_Ast_x46_decExpr_lam424
vuna_Vuna_x46_Compiler_x46_Frontend_x46_Canonical_x46_Ast_x46_decExpr_lam424:
  push rbp
  mov rbp, rsp
  sub rsp, 48
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-24], rsi
  mov rax, [rip + rt_caf_Vuna_x46_Compiler_x46_Frontend_x46_Canonical_x46_Ast_x46_noSpan]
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
.globl vuna_gv_Vuna_x46_Compiler_x46_Frontend_x46_Canonical_x46_Ast_x46_decQty
vuna_gv_Vuna_x46_Compiler_x46_Frontend_x46_Canonical_x46_Ast_x46_decQty:
  mov rdi, rsi
  mov rsi, rdx
  jmp vuna_Vuna_x46_Compiler_x46_Frontend_x46_Canonical_x46_Ast_x46_decQty
.globl vuna_gv_Vuna_x46_Compiler_x46_Frontend_x46_Canonical_x46_Ast_x46_decBinding
vuna_gv_Vuna_x46_Compiler_x46_Frontend_x46_Canonical_x46_Ast_x46_decBinding:
  mov rdi, rsi
  mov rsi, rdx
  jmp vuna_Vuna_x46_Compiler_x46_Frontend_x46_Canonical_x46_Ast_x46_decBinding
.globl vuna_gv_Vuna_x46_Compiler_x46_Frontend_x46_Canonical_x46_Ast_x46_decAlt
vuna_gv_Vuna_x46_Compiler_x46_Frontend_x46_Canonical_x46_Ast_x46_decAlt:
  mov rdi, rsi
  mov rsi, rdx
  jmp vuna_Vuna_x46_Compiler_x46_Frontend_x46_Canonical_x46_Ast_x46_decAlt
.globl vuna_gv_Vuna_x46_Compiler_x46_Frontend_x46_Canonical_x46_Ast_x46_decStrExpr
vuna_gv_Vuna_x46_Compiler_x46_Frontend_x46_Canonical_x46_Ast_x46_decStrExpr:
  mov rdi, rsi
  mov rsi, rdx
  jmp vuna_Vuna_x46_Compiler_x46_Frontend_x46_Canonical_x46_Ast_x46_decStrExpr
.globl vuna_gv_Vuna_x46_Compiler_x46_Frontend_x46_Canonical_x46_Ast_x46_decDoStmt
vuna_gv_Vuna_x46_Compiler_x46_Frontend_x46_Canonical_x46_Ast_x46_decDoStmt:
  mov rdi, rsi
  mov rsi, rdx
  jmp vuna_Vuna_x46_Compiler_x46_Frontend_x46_Canonical_x46_Ast_x46_decDoStmt
.globl vuna_gv_Vuna_x46_Compiler_x46_Frontend_x46_Canonical_x46_Ast_x46_decInterpPart
vuna_gv_Vuna_x46_Compiler_x46_Frontend_x46_Canonical_x46_Ast_x46_decInterpPart:
  mov rdi, rsi
  mov rsi, rdx
  jmp vuna_Vuna_x46_Compiler_x46_Frontend_x46_Canonical_x46_Ast_x46_decInterpPart
.globl vuna_Vuna_x46_Compiler_x46_Frontend_x46_Canonical_x46_Ast_x46_decExpr
vuna_Vuna_x46_Compiler_x46_Frontend_x46_Canonical_x46_Ast_x46_decExpr:
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 3584
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-3584], 0
  mov qword ptr [rbp-3464], 0
  mov qword ptr [rbp-3440], 0
  mov qword ptr [rbp-3320], 0
  mov qword ptr [rbp-3296], 0
  mov qword ptr [rbp-3168], 0
  mov qword ptr [rbp-3144], 0
  mov qword ptr [rbp-3000], 0
  mov qword ptr [rbp-2976], 0
  mov qword ptr [rbp-2920], 0
  mov qword ptr [rbp-2896], 0
  mov qword ptr [rbp-2760], 0
  mov qword ptr [rbp-2736], 0
  mov qword ptr [rbp-2680], 0
  mov qword ptr [rbp-2656], 0
  mov qword ptr [rbp-2520], 0
  mov qword ptr [rbp-2496], 0
  mov qword ptr [rbp-2448], 0
  mov qword ptr [rbp-2424], 0
  mov qword ptr [rbp-2272], 0
  mov qword ptr [rbp-2248], 0
  mov qword ptr [rbp-2200], 0
  mov qword ptr [rbp-2176], 0
  mov qword ptr [rbp-2128], 0
  mov qword ptr [rbp-2104], 0
  mov qword ptr [rbp-1968], 0
  mov qword ptr [rbp-1944], 0
  mov qword ptr [rbp-1888], 0
  mov qword ptr [rbp-1864], 0
  mov qword ptr [rbp-1712], 0
  mov qword ptr [rbp-1688], 0
  mov qword ptr [rbp-1640], 0
  mov qword ptr [rbp-1616], 0
  mov qword ptr [rbp-1568], 0
  mov qword ptr [rbp-1544], 0
  mov qword ptr [rbp-1352], 0
  mov qword ptr [rbp-1328], 0
  mov qword ptr [rbp-1280], 0
  mov qword ptr [rbp-1256], 0
  mov qword ptr [rbp-1208], 0
  mov qword ptr [rbp-1184], 0
  mov qword ptr [rbp-1128], 0
  mov qword ptr [rbp-1104], 0
  mov qword ptr [rbp-1056], 0
  mov qword ptr [rbp-1032], 0
  mov qword ptr [rbp-896], 0
  mov qword ptr [rbp-872], 0
  mov qword ptr [rbp-824], 0
  mov qword ptr [rbp-800], 0
  mov qword ptr [rbp-648], 0
  mov qword ptr [rbp-624], 0
  mov qword ptr [rbp-576], 0
  mov qword ptr [rbp-552], 0
  mov qword ptr [rbp-424], 0
  mov qword ptr [rbp-400], 0
  mov qword ptr [rbp-280], 0
  mov qword ptr [rbp-256], 0
  mov qword ptr [rbp-136], 0
  mov qword ptr [rbp-112], 0
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-16], 0
  mov rbx, rdi
  mov qword ptr [rbp-24], rsi
  .L385:
  test rbx, rbx
  jg .L386
  .L385x:
  call rt_alloc16
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  mov qword ptr [rbp-32], 0
  jmp .L387
  .L386:
  mov rdi, rbx
  mov rsi, [rbp-24]
  mov qword ptr [rbp-24], 0
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Bytes_x46_decTag
  mov qword ptr [rbp-48], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-56], rax
  cmp qword ptr [rbp-56], 1
  jne .L388
  mov rdx, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-72], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-80], rax
  mov rdx, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-88], rax
  mov rax, [rbp-80]
  mov qword ptr [rbp-80], 0
  cmp rax, 14
  ja .L406
  lea r11, [rip + .L405]
  jmp qword ptr [r11+rax*8]
  .p2align 3
  .L405:
  .quad .L390
  .quad .L391
  .quad .L392
  .quad .L393
  .quad .L394
  .quad .L395
  .quad .L396
  .quad .L397
  .quad .L398
  .quad .L399
  .quad .L400
  .quad .L401
  .quad .L402
  .quad .L403
  .quad .L404
  .L390:
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-96], rax
  mov rax, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov qword ptr [rbp-104], rax
  mov rdi, [rbp-96]
  mov rsi, rax
  mov qword ptr [rbp-104], 0
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Bytes_x46_decStr
  mov qword ptr [rbp-120], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-128], rax
  cmp qword ptr [rbp-128], 1
  jne .L408
  mov rdx, [rbp-120]
  mov qword ptr [rbp-120], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-144], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-152], rax
  mov rdx, [rbp-144]
  mov qword ptr [rbp-144], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-160], rax
  mov rax, [rbp-152]
  mov qword ptr [rbp-152], 0
  mov qword ptr [rbp-168], rax
  mov rdi, [rip + rt_caf_Vuna_x46_Compiler_x46_Frontend_x46_Canonical_x46_Ast_x46_noSpan]
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Ast_x46_detachedNodeRef
  mov qword ptr [rbp-176], rax
  call rt_alloc32
  mov qword ptr [rbp-184], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-168]
  mov qword ptr [rbp-168], 0
  mov rdx, [rbp-184]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-176]
  mov qword ptr [rbp-176], 0
  mov rdx, [rbp-184]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-184], 0
  mov qword ptr [rbp-192], rax
  mov rax, [rbp-160]
  mov qword ptr [rbp-160], 0
  mov qword ptr [rbp-200], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-208], rax
  mov rax, [rbp-192]
  mov qword ptr [rbp-192], 0
  mov rdx, [rbp-208]
  mov qword ptr [rdx], rax
  mov rax, [rbp-200]
  mov qword ptr [rbp-200], 0
  mov rdx, [rbp-208]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-208], 0
  mov qword ptr [rbp-216], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-224], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-216]
  mov qword ptr [rbp-216], 0
  mov rdx, [rbp-224]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-224], 0
  jmp .L409
  .L408:
  cmp qword ptr [rbp-128], 0
  jne .L410
  .L408x:
  call rt_alloc16
  mov qword ptr [rbp-232], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  mov qword ptr [rbp-232], 0
  jmp .L411
  .L410:
  call rt_trap_impossible
  .L411:
  .L409:
  jmp .L407
  .L391:
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-240], rax
  mov rax, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov qword ptr [rbp-248], rax
  mov rdi, [rbp-240]
  mov rsi, rax
  mov qword ptr [rbp-248], 0
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Bytes_x46_decInt
  mov qword ptr [rbp-264], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-272], rax
  cmp qword ptr [rbp-272], 1
  jne .L412
  mov rdx, [rbp-264]
  mov qword ptr [rbp-264], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-288], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-296], rax
  mov rdx, [rbp-288]
  mov qword ptr [rbp-288], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-304], rax
  mov rax, [rbp-296]
  mov qword ptr [rbp-296], 0
  mov qword ptr [rbp-312], rax
  mov rdi, [rip + rt_caf_Vuna_x46_Compiler_x46_Frontend_x46_Canonical_x46_Ast_x46_noSpan]
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Ast_x46_detachedNodeRef
  mov qword ptr [rbp-320], rax
  call rt_alloc32
  mov qword ptr [rbp-328], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-312]
  mov qword ptr [rbp-312], 0
  mov rdx, [rbp-328]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-320]
  mov qword ptr [rbp-320], 0
  mov rdx, [rbp-328]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-328], 0
  mov qword ptr [rbp-336], rax
  mov rax, [rbp-304]
  mov qword ptr [rbp-304], 0
  mov qword ptr [rbp-344], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-352], rax
  mov rax, [rbp-336]
  mov qword ptr [rbp-336], 0
  mov rdx, [rbp-352]
  mov qword ptr [rdx], rax
  mov rax, [rbp-344]
  mov qword ptr [rbp-344], 0
  mov rdx, [rbp-352]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-352], 0
  mov qword ptr [rbp-360], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-368], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-360]
  mov qword ptr [rbp-360], 0
  mov rdx, [rbp-368]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-368], 0
  jmp .L413
  .L412:
  cmp qword ptr [rbp-272], 0
  jne .L414
  .L412x:
  call rt_alloc16
  mov qword ptr [rbp-376], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  mov qword ptr [rbp-376], 0
  jmp .L415
  .L414:
  call rt_trap_impossible
  .L415:
  .L413:
  jmp .L407
  .L392:
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-384], rax
  mov rax, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov qword ptr [rbp-392], rax
  mov rdi, [rbp-384]
  mov rsi, rax
  mov qword ptr [rbp-392], 0
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Bytes_x46_decStr
  mov qword ptr [rbp-408], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-416], rax
  cmp qword ptr [rbp-416], 1
  jne .L416
  mov rdx, [rbp-408]
  mov qword ptr [rbp-408], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-432], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-440], rax
  mov rdx, [rbp-432]
  mov qword ptr [rbp-432], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-448], rax
  mov rax, [rbp-440]
  mov qword ptr [rbp-440], 0
  mov qword ptr [rbp-456], rax
  mov rdi, [rip + rt_caf_Vuna_x46_Compiler_x46_Frontend_x46_Canonical_x46_Ast_x46_noSpan]
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Ast_x46_detachedNodeRef
  mov qword ptr [rbp-464], rax
  call rt_alloc32
  mov qword ptr [rbp-472], rax
  mov rdx, rax
  mov qword ptr [rdx], 2
  mov rax, [rbp-456]
  mov qword ptr [rbp-456], 0
  mov rdx, [rbp-472]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-464]
  mov qword ptr [rbp-464], 0
  mov rdx, [rbp-472]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-472], 0
  mov qword ptr [rbp-480], rax
  mov rax, [rbp-448]
  mov qword ptr [rbp-448], 0
  mov qword ptr [rbp-488], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-496], rax
  mov rax, [rbp-480]
  mov qword ptr [rbp-480], 0
  mov rdx, [rbp-496]
  mov qword ptr [rdx], rax
  mov rax, [rbp-488]
  mov qword ptr [rbp-488], 0
  mov rdx, [rbp-496]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-496], 0
  mov qword ptr [rbp-504], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-512], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-504]
  mov qword ptr [rbp-504], 0
  mov rdx, [rbp-512]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-512], 0
  jmp .L417
  .L416:
  cmp qword ptr [rbp-416], 0
  jne .L418
  .L416x:
  call rt_alloc16
  mov qword ptr [rbp-520], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  mov qword ptr [rbp-520], 0
  jmp .L419
  .L418:
  call rt_trap_impossible
  .L419:
  .L417:
  jmp .L407
  .L393:
  lea rax, [rip + vuna_static_vuna_gv_Vuna_x46_Compiler_x46_Base_x46_Bytes_x46_decStr_2]
  mov qword ptr [rbp-528], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-536], rax
  mov rax, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov qword ptr [rbp-544], rax
  mov rdi, [rbp-528]
  mov qword ptr [rbp-528], 0
  mov rsi, [rbp-536]
  mov rdx, rax
  mov qword ptr [rbp-544], 0
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Bytes_x46_decList
  mov qword ptr [rbp-560], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-568], rax
  cmp qword ptr [rbp-568], 1
  jne .L420
  mov rdx, [rbp-560]
  mov qword ptr [rbp-560], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-584], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-592], rax
  mov rdx, [rbp-584]
  mov qword ptr [rbp-584], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-600], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-608], rax
  mov rax, [rbp-600]
  mov qword ptr [rbp-600], 0
  mov qword ptr [rbp-616], rax
  mov rdi, [rbp-608]
  mov rsi, rax
  mov qword ptr [rbp-616], 0
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Canonical_x46_Ast_x46_decExpr
  mov qword ptr [rbp-632], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-640], rax
  cmp qword ptr [rbp-640], 1
  jne .L422
  mov rdx, [rbp-632]
  mov qword ptr [rbp-632], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-656], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-664], rax
  mov rdx, [rbp-656]
  mov qword ptr [rbp-656], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-672], rax
  lea rax, [rip + vuna_static_vuna_Vuna_x46_Compiler_x46_Frontend_x46_Canonical_x46_Ast_x46_decExpr_lam424_1]
  mov qword ptr [rbp-680], rax
  mov rax, [rbp-592]
  mov qword ptr [rbp-592], 0
  mov qword ptr [rbp-688], rax
  mov rdi, [rbp-680]
  mov qword ptr [rbp-680], 0
  mov rsi, rax
  mov qword ptr [rbp-688], 0
  call vuna_Base_x46_Data_x46_List_x46_map
  mov qword ptr [rbp-696], rax
  mov rax, [rbp-664]
  mov qword ptr [rbp-664], 0
  mov qword ptr [rbp-704], rax
  mov rdi, [rip + rt_caf_Vuna_x46_Compiler_x46_Frontend_x46_Canonical_x46_Ast_x46_noSpan]
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Ast_x46_detachedNodeRef
  mov qword ptr [rbp-712], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-720], rax
  mov rdx, rax
  mov qword ptr [rdx], 3
  mov rax, [rbp-696]
  mov qword ptr [rbp-696], 0
  mov rdx, [rbp-720]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-704]
  mov qword ptr [rbp-704], 0
  mov rdx, [rbp-720]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-712]
  mov qword ptr [rbp-712], 0
  mov rdx, [rbp-720]
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  mov qword ptr [rbp-720], 0
  mov qword ptr [rbp-728], rax
  mov rax, [rbp-672]
  mov qword ptr [rbp-672], 0
  mov qword ptr [rbp-736], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-744], rax
  mov rax, [rbp-728]
  mov qword ptr [rbp-728], 0
  mov rdx, [rbp-744]
  mov qword ptr [rdx], rax
  mov rax, [rbp-736]
  mov qword ptr [rbp-736], 0
  mov rdx, [rbp-744]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-744], 0
  mov qword ptr [rbp-752], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-760], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-752]
  mov qword ptr [rbp-752], 0
  mov rdx, [rbp-760]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-760], 0
  jmp .L423
  .L422:
  cmp qword ptr [rbp-640], 0
  jne .L425
  .L422x:
  call rt_alloc16
  mov qword ptr [rbp-768], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  mov qword ptr [rbp-768], 0
  jmp .L426
  .L425:
  call rt_trap_impossible
  .L426:
  .L423:
  jmp .L421
  .L420:
  cmp qword ptr [rbp-568], 0
  jne .L427
  .L420x:
  call rt_alloc16
  mov qword ptr [rbp-776], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  mov qword ptr [rbp-776], 0
  jmp .L428
  .L427:
  call rt_trap_impossible
  .L428:
  .L421:
  jmp .L407
  .L394:
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-784], rax
  mov rax, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov qword ptr [rbp-792], rax
  mov rdi, [rbp-784]
  mov rsi, rax
  mov qword ptr [rbp-792], 0
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Canonical_x46_Ast_x46_decExpr
  mov qword ptr [rbp-808], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-816], rax
  cmp qword ptr [rbp-816], 1
  jne .L429
  mov rdx, [rbp-808]
  mov qword ptr [rbp-808], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-832], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-840], rax
  mov rdx, [rbp-832]
  mov qword ptr [rbp-832], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-848], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-856], rax
  mov rax, [rbp-848]
  mov qword ptr [rbp-848], 0
  mov qword ptr [rbp-864], rax
  mov rdi, [rbp-856]
  mov rsi, rax
  mov qword ptr [rbp-864], 0
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Canonical_x46_Ast_x46_decExprList
  mov qword ptr [rbp-880], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-888], rax
  cmp qword ptr [rbp-888], 1
  jne .L431
  mov rdx, [rbp-880]
  mov qword ptr [rbp-880], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-904], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-912], rax
  mov rdx, [rbp-904]
  mov qword ptr [rbp-904], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-920], rax
  mov rax, [rbp-840]
  mov qword ptr [rbp-840], 0
  mov qword ptr [rbp-928], rax
  mov rax, [rbp-912]
  mov qword ptr [rbp-912], 0
  mov qword ptr [rbp-936], rax
  mov rdi, [rip + rt_caf_Vuna_x46_Compiler_x46_Frontend_x46_Canonical_x46_Ast_x46_noSpan]
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Ast_x46_detachedNodeRef
  mov qword ptr [rbp-944], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-952], rax
  mov rdx, rax
  mov qword ptr [rdx], 4
  mov rax, [rbp-928]
  mov qword ptr [rbp-928], 0
  mov rdx, [rbp-952]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-936]
  mov qword ptr [rbp-936], 0
  mov rdx, [rbp-952]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-944]
  mov qword ptr [rbp-944], 0
  mov rdx, [rbp-952]
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  mov qword ptr [rbp-952], 0
  mov qword ptr [rbp-960], rax
  mov rax, [rbp-920]
  mov qword ptr [rbp-920], 0
  mov qword ptr [rbp-968], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-976], rax
  mov rax, [rbp-960]
  mov qword ptr [rbp-960], 0
  mov rdx, [rbp-976]
  mov qword ptr [rdx], rax
  mov rax, [rbp-968]
  mov qword ptr [rbp-968], 0
  mov rdx, [rbp-976]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-976], 0
  mov qword ptr [rbp-984], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-992], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-984]
  mov qword ptr [rbp-984], 0
  mov rdx, [rbp-992]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-992], 0
  jmp .L432
  .L431:
  cmp qword ptr [rbp-888], 0
  jne .L433
  .L431x:
  call rt_alloc16
  mov qword ptr [rbp-1000], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  mov qword ptr [rbp-1000], 0
  jmp .L434
  .L433:
  call rt_trap_impossible
  .L434:
  .L432:
  jmp .L430
  .L429:
  cmp qword ptr [rbp-816], 0
  jne .L435
  .L429x:
  call rt_alloc16
  mov qword ptr [rbp-1008], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  mov qword ptr [rbp-1008], 0
  jmp .L436
  .L435:
  call rt_trap_impossible
  .L436:
  .L430:
  jmp .L407
  .L395:
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-1016], rax
  mov rax, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov qword ptr [rbp-1024], rax
  mov rdi, [rbp-1016]
  mov rsi, rax
  mov qword ptr [rbp-1024], 0
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Bytes_x46_decStr
  mov qword ptr [rbp-1040], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-1048], rax
  cmp qword ptr [rbp-1048], 1
  jne .L437
  mov rdx, [rbp-1040]
  mov qword ptr [rbp-1040], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-1064], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-1072], rax
  mov rdx, [rbp-1064]
  mov qword ptr [rbp-1064], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-1080], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-1088], rax
  mov rax, [rbp-1080]
  mov qword ptr [rbp-1080], 0
  mov qword ptr [rbp-1096], rax
  mov rdi, [rbp-1088]
  mov rsi, rax
  mov qword ptr [rbp-1096], 0
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Bytes_x46_decBool
  mov qword ptr [rbp-1112], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-1120], rax
  cmp qword ptr [rbp-1120], 1
  jne .L439
  mov rdx, [rbp-1112]
  mov qword ptr [rbp-1112], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-1136], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-1144], rax
  mov rdx, [rbp-1136]
  mov qword ptr [rbp-1136], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-1152], rax
  lea rax, [rip + vuna_static_vuna_gv_Vuna_x46_Compiler_x46_Frontend_x46_Canonical_x46_Ast_x46_decQty_2]
  mov qword ptr [rbp-1160], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-1168], rax
  mov rax, [rbp-1152]
  mov qword ptr [rbp-1152], 0
  mov qword ptr [rbp-1176], rax
  mov rdi, [rbp-1160]
  mov qword ptr [rbp-1160], 0
  mov rsi, [rbp-1168]
  mov rdx, rax
  mov qword ptr [rbp-1176], 0
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Bytes_x46_decMaybe
  mov qword ptr [rbp-1192], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-1200], rax
  cmp qword ptr [rbp-1200], 1
  jne .L441
  mov rdx, [rbp-1192]
  mov qword ptr [rbp-1192], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-1216], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-1224], rax
  mov rdx, [rbp-1216]
  mov qword ptr [rbp-1216], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-1232], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-1240], rax
  mov rax, [rbp-1232]
  mov qword ptr [rbp-1232], 0
  mov qword ptr [rbp-1248], rax
  mov rdi, [rbp-1240]
  mov rsi, rax
  mov qword ptr [rbp-1248], 0
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Canonical_x46_Ast_x46_decExpr
  mov qword ptr [rbp-1264], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-1272], rax
  cmp qword ptr [rbp-1272], 1
  jne .L443
  mov rdx, [rbp-1264]
  mov qword ptr [rbp-1264], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-1288], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-1296], rax
  mov rdx, [rbp-1288]
  mov qword ptr [rbp-1288], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-1304], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-1312], rax
  mov rax, [rbp-1304]
  mov qword ptr [rbp-1304], 0
  mov qword ptr [rbp-1320], rax
  mov rdi, [rbp-1312]
  mov rsi, rax
  mov qword ptr [rbp-1320], 0
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Canonical_x46_Ast_x46_decExpr
  mov qword ptr [rbp-1336], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-1344], rax
  cmp qword ptr [rbp-1344], 1
  jne .L445
  mov rdx, [rbp-1336]
  mov qword ptr [rbp-1336], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-1360], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-1368], rax
  mov rdx, [rbp-1360]
  mov qword ptr [rbp-1360], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-1376], rax
  mov rax, [rbp-1072]
  mov qword ptr [rbp-1072], 0
  mov qword ptr [rbp-1384], rax
  mov rax, [rbp-1144]
  mov qword ptr [rbp-1144], 0
  mov qword ptr [rbp-1392], rax
  mov rax, [rbp-1224]
  mov qword ptr [rbp-1224], 0
  mov qword ptr [rbp-1400], rax
  mov rax, [rbp-1296]
  mov qword ptr [rbp-1296], 0
  mov qword ptr [rbp-1408], rax
  mov rax, [rbp-1368]
  mov qword ptr [rbp-1368], 0
  mov qword ptr [rbp-1416], rax
  mov rdi, [rip + rt_caf_Vuna_x46_Compiler_x46_Frontend_x46_Canonical_x46_Ast_x46_noSpan]
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Ast_x46_detachedNodeRef
  mov qword ptr [rbp-1424], rax
  mov rdi, 56
  call rt_alloc_fast
  mov qword ptr [rbp-1432], rax
  mov rdx, rax
  mov qword ptr [rdx], 5
  mov rax, [rbp-1384]
  mov qword ptr [rbp-1384], 0
  mov rdx, [rbp-1432]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1392]
  mov qword ptr [rbp-1392], 0
  mov rdx, [rbp-1432]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-1400]
  mov qword ptr [rbp-1400], 0
  mov rdx, [rbp-1432]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-1408]
  mov qword ptr [rbp-1408], 0
  mov rdx, [rbp-1432]
  mov qword ptr [rdx+32], rax
  mov rax, [rbp-1416]
  mov qword ptr [rbp-1416], 0
  mov rdx, [rbp-1432]
  mov qword ptr [rdx+40], rax
  mov rax, [rbp-1424]
  mov qword ptr [rbp-1424], 0
  mov rdx, [rbp-1432]
  mov qword ptr [rdx+48], rax
  mov rax, rdx
  mov qword ptr [rbp-1432], 0
  mov qword ptr [rbp-1440], rax
  mov rax, [rbp-1376]
  mov qword ptr [rbp-1376], 0
  mov qword ptr [rbp-1448], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1456], rax
  mov rax, [rbp-1440]
  mov qword ptr [rbp-1440], 0
  mov rdx, [rbp-1456]
  mov qword ptr [rdx], rax
  mov rax, [rbp-1448]
  mov qword ptr [rbp-1448], 0
  mov rdx, [rbp-1456]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-1456], 0
  mov qword ptr [rbp-1464], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1472], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1464]
  mov qword ptr [rbp-1464], 0
  mov rdx, [rbp-1472]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-1472], 0
  jmp .L446
  .L445:
  cmp qword ptr [rbp-1344], 0
  jne .L447
  .L445x:
  call rt_alloc16
  mov qword ptr [rbp-1480], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  mov qword ptr [rbp-1480], 0
  jmp .L448
  .L447:
  call rt_trap_impossible
  .L448:
  .L446:
  jmp .L444
  .L443:
  cmp qword ptr [rbp-1272], 0
  jne .L449
  .L443x:
  call rt_alloc16
  mov qword ptr [rbp-1488], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  mov qword ptr [rbp-1488], 0
  jmp .L450
  .L449:
  call rt_trap_impossible
  .L450:
  .L444:
  jmp .L442
  .L441:
  cmp qword ptr [rbp-1200], 0
  jne .L451
  .L441x:
  call rt_alloc16
  mov qword ptr [rbp-1496], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  mov qword ptr [rbp-1496], 0
  jmp .L452
  .L451:
  call rt_trap_impossible
  .L452:
  .L442:
  jmp .L440
  .L439:
  cmp qword ptr [rbp-1120], 0
  jne .L453
  .L439x:
  call rt_alloc16
  mov qword ptr [rbp-1504], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  mov qword ptr [rbp-1504], 0
  jmp .L454
  .L453:
  call rt_trap_impossible
  .L454:
  .L440:
  jmp .L438
  .L437:
  cmp qword ptr [rbp-1048], 0
  jne .L455
  .L437x:
  call rt_alloc16
  mov qword ptr [rbp-1512], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  mov qword ptr [rbp-1512], 0
  jmp .L456
  .L455:
  call rt_trap_impossible
  .L456:
  .L438:
  jmp .L407
  .L396:
  lea rax, [rip + vuna_static_vuna_gv_Vuna_x46_Compiler_x46_Frontend_x46_Canonical_x46_Ast_x46_decBinding_2]
  mov qword ptr [rbp-1520], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-1528], rax
  mov rax, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov qword ptr [rbp-1536], rax
  mov rdi, [rbp-1520]
  mov qword ptr [rbp-1520], 0
  mov rsi, [rbp-1528]
  mov rdx, rax
  mov qword ptr [rbp-1536], 0
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Bytes_x46_decList
  mov qword ptr [rbp-1552], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-1560], rax
  cmp qword ptr [rbp-1560], 1
  jne .L457
  mov rdx, [rbp-1552]
  mov qword ptr [rbp-1552], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-1576], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-1584], rax
  mov rdx, [rbp-1576]
  mov qword ptr [rbp-1576], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-1592], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-1600], rax
  mov rax, [rbp-1592]
  mov qword ptr [rbp-1592], 0
  mov qword ptr [rbp-1608], rax
  mov rdi, [rbp-1600]
  mov rsi, rax
  mov qword ptr [rbp-1608], 0
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Canonical_x46_Ast_x46_decExpr
  mov qword ptr [rbp-1624], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-1632], rax
  cmp qword ptr [rbp-1632], 1
  jne .L459
  mov rdx, [rbp-1624]
  mov qword ptr [rbp-1624], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-1648], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-1656], rax
  mov rdx, [rbp-1648]
  mov qword ptr [rbp-1648], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-1664], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-1672], rax
  mov rax, [rbp-1664]
  mov qword ptr [rbp-1664], 0
  mov qword ptr [rbp-1680], rax
  mov rdi, [rbp-1672]
  mov rsi, rax
  mov qword ptr [rbp-1680], 0
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Bytes_x46_decBool
  mov qword ptr [rbp-1696], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-1704], rax
  cmp qword ptr [rbp-1704], 1
  jne .L461
  mov rdx, [rbp-1696]
  mov qword ptr [rbp-1696], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-1720], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-1728], rax
  mov rdx, [rbp-1720]
  mov qword ptr [rbp-1720], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-1736], rax
  mov rax, [rbp-1584]
  mov qword ptr [rbp-1584], 0
  mov qword ptr [rbp-1744], rax
  mov rax, [rbp-1656]
  mov qword ptr [rbp-1656], 0
  mov qword ptr [rbp-1752], rax
  mov rax, [rbp-1728]
  mov qword ptr [rbp-1728], 0
  mov qword ptr [rbp-1760], rax
  mov rdi, [rip + rt_caf_Vuna_x46_Compiler_x46_Frontend_x46_Canonical_x46_Ast_x46_noSpan]
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Ast_x46_detachedNodeRef
  mov qword ptr [rbp-1768], rax
  mov rdi, 40
  call rt_alloc_fast
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-1776], rax
  mov rdx, rax
  mov qword ptr [rdx], 6
  mov rax, [rbp-1744]
  mov qword ptr [rbp-1744], 0
  mov rdx, [rbp-1776]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1752]
  mov qword ptr [rbp-1752], 0
  mov rdx, [rbp-1776]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-1760]
  mov qword ptr [rbp-1760], 0
  mov rdx, [rbp-1776]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-1768]
  mov qword ptr [rbp-1768], 0
  mov rdx, [rbp-1776]
  mov qword ptr [rdx+32], rax
  mov rax, rdx
  mov qword ptr [rbp-1776], 0
  mov qword ptr [rbp-1784], rax
  mov rax, [rbp-1736]
  mov qword ptr [rbp-1736], 0
  mov qword ptr [rbp-1792], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1800], rax
  mov rax, [rbp-1784]
  mov qword ptr [rbp-1784], 0
  mov rdx, [rbp-1800]
  mov qword ptr [rdx], rax
  mov rax, [rbp-1792]
  mov qword ptr [rbp-1792], 0
  mov rdx, [rbp-1800]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-1800], 0
  mov qword ptr [rbp-1808], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1816], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1808]
  mov qword ptr [rbp-1808], 0
  mov rdx, [rbp-1816]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-1816], 0
  jmp .L462
  .L461:
  cmp qword ptr [rbp-1704], 0
  jne .L463
  .L461x:
  call rt_alloc16
  mov qword ptr [rbp-1824], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  mov qword ptr [rbp-1824], 0
  jmp .L464
  .L463:
  call rt_trap_impossible
  .L464:
  .L462:
  jmp .L460
  .L459:
  cmp qword ptr [rbp-1632], 0
  jne .L465
  .L459x:
  call rt_alloc16
  mov qword ptr [rbp-1832], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  mov qword ptr [rbp-1832], 0
  jmp .L466
  .L465:
  call rt_trap_impossible
  .L466:
  .L460:
  jmp .L458
  .L457:
  cmp qword ptr [rbp-1560], 0
  jne .L467
  .L457x:
  call rt_alloc16
  mov qword ptr [rbp-1840], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  mov qword ptr [rbp-1840], 0
  jmp .L468
  .L467:
  call rt_trap_impossible
  .L468:
  .L458:
  jmp .L407
  .L397:
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-1848], rax
  mov rax, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov qword ptr [rbp-1856], rax
  mov rdi, [rbp-1848]
  mov rsi, rax
  mov qword ptr [rbp-1856], 0
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Canonical_x46_Ast_x46_decExpr
  mov qword ptr [rbp-1872], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-1880], rax
  cmp qword ptr [rbp-1880], 1
  jne .L469
  mov rdx, [rbp-1872]
  mov qword ptr [rbp-1872], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-1896], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-1904], rax
  mov rdx, [rbp-1896]
  mov qword ptr [rbp-1896], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-1912], rax
  lea rax, [rip + vuna_static_vuna_gv_Vuna_x46_Compiler_x46_Frontend_x46_Canonical_x46_Ast_x46_decAlt_2]
  mov qword ptr [rbp-1920], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-1928], rax
  mov rax, [rbp-1912]
  mov qword ptr [rbp-1912], 0
  mov qword ptr [rbp-1936], rax
  mov rdi, [rbp-1920]
  mov qword ptr [rbp-1920], 0
  mov rsi, [rbp-1928]
  mov rdx, rax
  mov qword ptr [rbp-1936], 0
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Bytes_x46_decList
  mov qword ptr [rbp-1952], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-1960], rax
  cmp qword ptr [rbp-1960], 1
  jne .L471
  mov rdx, [rbp-1952]
  mov qword ptr [rbp-1952], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-1976], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-1984], rax
  mov rdx, [rbp-1976]
  mov qword ptr [rbp-1976], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-1992], rax
  mov rax, [rbp-1904]
  mov qword ptr [rbp-1904], 0
  mov qword ptr [rbp-2000], rax
  mov rax, [rbp-1984]
  mov qword ptr [rbp-1984], 0
  mov qword ptr [rbp-2008], rax
  mov rdi, [rip + rt_caf_Vuna_x46_Compiler_x46_Frontend_x46_Canonical_x46_Ast_x46_noSpan]
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Ast_x46_detachedNodeRef
  mov qword ptr [rbp-2016], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-2024], rax
  mov rdx, rax
  mov qword ptr [rdx], 7
  mov rax, [rbp-2000]
  mov qword ptr [rbp-2000], 0
  mov rdx, [rbp-2024]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-2008]
  mov qword ptr [rbp-2008], 0
  mov rdx, [rbp-2024]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-2016]
  mov qword ptr [rbp-2016], 0
  mov rdx, [rbp-2024]
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  mov qword ptr [rbp-2024], 0
  mov qword ptr [rbp-2032], rax
  mov rax, [rbp-1992]
  mov qword ptr [rbp-1992], 0
  mov qword ptr [rbp-2040], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-2048], rax
  mov rax, [rbp-2032]
  mov qword ptr [rbp-2032], 0
  mov rdx, [rbp-2048]
  mov qword ptr [rdx], rax
  mov rax, [rbp-2040]
  mov qword ptr [rbp-2040], 0
  mov rdx, [rbp-2048]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-2048], 0
  mov qword ptr [rbp-2056], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-2064], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-2056]
  mov qword ptr [rbp-2056], 0
  mov rdx, [rbp-2064]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-2064], 0
  jmp .L472
  .L471:
  cmp qword ptr [rbp-1960], 0
  jne .L473
  .L471x:
  call rt_alloc16
  mov qword ptr [rbp-2072], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  mov qword ptr [rbp-2072], 0
  jmp .L474
  .L473:
  call rt_trap_impossible
  .L474:
  .L472:
  jmp .L470
  .L469:
  cmp qword ptr [rbp-1880], 0
  jne .L475
  .L469x:
  call rt_alloc16
  mov qword ptr [rbp-2080], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  mov qword ptr [rbp-2080], 0
  jmp .L476
  .L475:
  call rt_trap_impossible
  .L476:
  .L470:
  jmp .L407
  .L398:
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-2088], rax
  mov rax, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov qword ptr [rbp-2096], rax
  mov rdi, [rbp-2088]
  mov rsi, rax
  mov qword ptr [rbp-2096], 0
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Canonical_x46_Ast_x46_decExpr
  mov qword ptr [rbp-2112], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-2120], rax
  cmp qword ptr [rbp-2120], 1
  jne .L477
  mov rdx, [rbp-2112]
  mov qword ptr [rbp-2112], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-2136], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-2144], rax
  mov rdx, [rbp-2136]
  mov qword ptr [rbp-2136], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-2152], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-2160], rax
  mov rax, [rbp-2152]
  mov qword ptr [rbp-2152], 0
  mov qword ptr [rbp-2168], rax
  mov rdi, [rbp-2160]
  mov rsi, rax
  mov qword ptr [rbp-2168], 0
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Canonical_x46_Ast_x46_decExpr
  mov qword ptr [rbp-2184], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-2192], rax
  cmp qword ptr [rbp-2192], 1
  jne .L479
  mov rdx, [rbp-2184]
  mov qword ptr [rbp-2184], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-2208], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-2216], rax
  mov rdx, [rbp-2208]
  mov qword ptr [rbp-2208], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-2224], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-2232], rax
  mov rax, [rbp-2224]
  mov qword ptr [rbp-2224], 0
  mov qword ptr [rbp-2240], rax
  mov rdi, [rbp-2232]
  mov rsi, rax
  mov qword ptr [rbp-2240], 0
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Canonical_x46_Ast_x46_decExpr
  mov qword ptr [rbp-2256], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-2264], rax
  cmp qword ptr [rbp-2264], 1
  jne .L481
  mov rdx, [rbp-2256]
  mov qword ptr [rbp-2256], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-2280], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-2288], rax
  mov rdx, [rbp-2280]
  mov qword ptr [rbp-2280], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-2296], rax
  mov rax, [rbp-2144]
  mov qword ptr [rbp-2144], 0
  mov qword ptr [rbp-2304], rax
  mov rax, [rbp-2216]
  mov qword ptr [rbp-2216], 0
  mov qword ptr [rbp-2312], rax
  mov rax, [rbp-2288]
  mov qword ptr [rbp-2288], 0
  mov qword ptr [rbp-2320], rax
  mov rdi, [rip + rt_caf_Vuna_x46_Compiler_x46_Frontend_x46_Canonical_x46_Ast_x46_noSpan]
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Ast_x46_detachedNodeRef
  mov qword ptr [rbp-2328], rax
  mov rdi, 40
  call rt_alloc_fast
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-2336], rax
  mov rdx, rax
  mov qword ptr [rdx], 8
  mov rax, [rbp-2304]
  mov qword ptr [rbp-2304], 0
  mov rdx, [rbp-2336]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-2312]
  mov qword ptr [rbp-2312], 0
  mov rdx, [rbp-2336]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-2320]
  mov qword ptr [rbp-2320], 0
  mov rdx, [rbp-2336]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-2328]
  mov qword ptr [rbp-2328], 0
  mov rdx, [rbp-2336]
  mov qword ptr [rdx+32], rax
  mov rax, rdx
  mov qword ptr [rbp-2336], 0
  mov qword ptr [rbp-2344], rax
  mov rax, [rbp-2296]
  mov qword ptr [rbp-2296], 0
  mov qword ptr [rbp-2352], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-2360], rax
  mov rax, [rbp-2344]
  mov qword ptr [rbp-2344], 0
  mov rdx, [rbp-2360]
  mov qword ptr [rdx], rax
  mov rax, [rbp-2352]
  mov qword ptr [rbp-2352], 0
  mov rdx, [rbp-2360]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-2360], 0
  mov qword ptr [rbp-2368], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-2376], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-2368]
  mov qword ptr [rbp-2368], 0
  mov rdx, [rbp-2376]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-2376], 0
  jmp .L482
  .L481:
  cmp qword ptr [rbp-2264], 0
  jne .L483
  .L481x:
  call rt_alloc16
  mov qword ptr [rbp-2384], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  mov qword ptr [rbp-2384], 0
  jmp .L484
  .L483:
  call rt_trap_impossible
  .L484:
  .L482:
  jmp .L480
  .L479:
  cmp qword ptr [rbp-2192], 0
  jne .L485
  .L479x:
  call rt_alloc16
  mov qword ptr [rbp-2392], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  mov qword ptr [rbp-2392], 0
  jmp .L486
  .L485:
  call rt_trap_impossible
  .L486:
  .L480:
  jmp .L478
  .L477:
  cmp qword ptr [rbp-2120], 0
  jne .L487
  .L477x:
  call rt_alloc16
  mov qword ptr [rbp-2400], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  mov qword ptr [rbp-2400], 0
  jmp .L488
  .L487:
  call rt_trap_impossible
  .L488:
  .L478:
  jmp .L407
  .L399:
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-2408], rax
  mov rax, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov qword ptr [rbp-2416], rax
  mov rdi, [rbp-2408]
  mov rsi, rax
  mov qword ptr [rbp-2416], 0
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Canonical_x46_Ast_x46_decExpr
  mov qword ptr [rbp-2432], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-2440], rax
  cmp qword ptr [rbp-2440], 1
  jne .L489
  mov rdx, [rbp-2432]
  mov qword ptr [rbp-2432], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-2456], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-2464], rax
  mov rdx, [rbp-2456]
  mov qword ptr [rbp-2456], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-2472], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-2480], rax
  mov rax, [rbp-2472]
  mov qword ptr [rbp-2472], 0
  mov qword ptr [rbp-2488], rax
  mov rdi, [rbp-2480]
  mov rsi, rax
  mov qword ptr [rbp-2488], 0
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Bytes_x46_decStr
  mov qword ptr [rbp-2504], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-2512], rax
  cmp qword ptr [rbp-2512], 1
  jne .L491
  mov rdx, [rbp-2504]
  mov qword ptr [rbp-2504], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-2528], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-2536], rax
  mov rdx, [rbp-2528]
  mov qword ptr [rbp-2528], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-2544], rax
  mov rax, [rbp-2464]
  mov qword ptr [rbp-2464], 0
  mov qword ptr [rbp-2552], rax
  mov rax, [rbp-2536]
  mov qword ptr [rbp-2536], 0
  mov qword ptr [rbp-2560], rax
  mov rdi, [rip + rt_caf_Vuna_x46_Compiler_x46_Frontend_x46_Canonical_x46_Ast_x46_noSpan]
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Ast_x46_detachedNodeRef
  mov qword ptr [rbp-2568], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-2576], rax
  mov rdx, rax
  mov qword ptr [rdx], 9
  mov rax, [rbp-2552]
  mov qword ptr [rbp-2552], 0
  mov rdx, [rbp-2576]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-2560]
  mov qword ptr [rbp-2560], 0
  mov rdx, [rbp-2576]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-2568]
  mov qword ptr [rbp-2568], 0
  mov rdx, [rbp-2576]
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  mov qword ptr [rbp-2576], 0
  mov qword ptr [rbp-2584], rax
  mov rax, [rbp-2544]
  mov qword ptr [rbp-2544], 0
  mov qword ptr [rbp-2592], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-2600], rax
  mov rax, [rbp-2584]
  mov qword ptr [rbp-2584], 0
  mov rdx, [rbp-2600]
  mov qword ptr [rdx], rax
  mov rax, [rbp-2592]
  mov qword ptr [rbp-2592], 0
  mov rdx, [rbp-2600]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-2600], 0
  mov qword ptr [rbp-2608], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-2616], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-2608]
  mov qword ptr [rbp-2608], 0
  mov rdx, [rbp-2616]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-2616], 0
  jmp .L492
  .L491:
  cmp qword ptr [rbp-2512], 0
  jne .L493
  .L491x:
  call rt_alloc16
  mov qword ptr [rbp-2624], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  mov qword ptr [rbp-2624], 0
  jmp .L494
  .L493:
  call rt_trap_impossible
  .L494:
  .L492:
  jmp .L490
  .L489:
  cmp qword ptr [rbp-2440], 0
  jne .L495
  .L489x:
  call rt_alloc16
  mov qword ptr [rbp-2632], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  mov qword ptr [rbp-2632], 0
  jmp .L496
  .L495:
  call rt_trap_impossible
  .L496:
  .L490:
  jmp .L407
  .L400:
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-2640], rax
  mov rax, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov qword ptr [rbp-2648], rax
  mov rdi, [rbp-2640]
  mov rsi, rax
  mov qword ptr [rbp-2648], 0
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Bytes_x46_decStr
  mov qword ptr [rbp-2664], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-2672], rax
  cmp qword ptr [rbp-2672], 1
  jne .L497
  mov rdx, [rbp-2664]
  mov qword ptr [rbp-2664], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-2688], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-2696], rax
  mov rdx, [rbp-2688]
  mov qword ptr [rbp-2688], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-2704], rax
  lea rax, [rip + vuna_static_vuna_gv_Vuna_x46_Compiler_x46_Frontend_x46_Canonical_x46_Ast_x46_decStrExpr_2]
  mov qword ptr [rbp-2712], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-2720], rax
  mov rax, [rbp-2704]
  mov qword ptr [rbp-2704], 0
  mov qword ptr [rbp-2728], rax
  mov rdi, [rbp-2712]
  mov qword ptr [rbp-2712], 0
  mov rsi, [rbp-2720]
  mov rdx, rax
  mov qword ptr [rbp-2728], 0
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Bytes_x46_decList
  mov qword ptr [rbp-2744], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-2752], rax
  cmp qword ptr [rbp-2752], 1
  jne .L499
  mov rdx, [rbp-2744]
  mov qword ptr [rbp-2744], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-2768], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-2776], rax
  mov rdx, [rbp-2768]
  mov qword ptr [rbp-2768], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-2784], rax
  mov rax, [rbp-2696]
  mov qword ptr [rbp-2696], 0
  mov qword ptr [rbp-2792], rax
  mov rax, [rbp-2776]
  mov qword ptr [rbp-2776], 0
  mov qword ptr [rbp-2800], rax
  mov rdi, [rip + rt_caf_Vuna_x46_Compiler_x46_Frontend_x46_Canonical_x46_Ast_x46_noSpan]
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Ast_x46_detachedNodeRef
  mov qword ptr [rbp-2808], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-2816], rax
  mov rdx, rax
  mov qword ptr [rdx], 10
  mov rax, [rbp-2792]
  mov qword ptr [rbp-2792], 0
  mov rdx, [rbp-2816]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-2800]
  mov qword ptr [rbp-2800], 0
  mov rdx, [rbp-2816]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-2808]
  mov qword ptr [rbp-2808], 0
  mov rdx, [rbp-2816]
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  mov qword ptr [rbp-2816], 0
  mov qword ptr [rbp-2824], rax
  mov rax, [rbp-2784]
  mov qword ptr [rbp-2784], 0
  mov qword ptr [rbp-2832], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-2840], rax
  mov rax, [rbp-2824]
  mov qword ptr [rbp-2824], 0
  mov rdx, [rbp-2840]
  mov qword ptr [rdx], rax
  mov rax, [rbp-2832]
  mov qword ptr [rbp-2832], 0
  mov rdx, [rbp-2840]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-2840], 0
  mov qword ptr [rbp-2848], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-2856], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-2848]
  mov qword ptr [rbp-2848], 0
  mov rdx, [rbp-2856]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-2856], 0
  jmp .L500
  .L499:
  cmp qword ptr [rbp-2752], 0
  jne .L501
  .L499x:
  call rt_alloc16
  mov qword ptr [rbp-2864], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  mov qword ptr [rbp-2864], 0
  jmp .L502
  .L501:
  call rt_trap_impossible
  .L502:
  .L500:
  jmp .L498
  .L497:
  cmp qword ptr [rbp-2672], 0
  jne .L503
  .L497x:
  call rt_alloc16
  mov qword ptr [rbp-2872], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  mov qword ptr [rbp-2872], 0
  jmp .L504
  .L503:
  call rt_trap_impossible
  .L504:
  .L498:
  jmp .L407
  .L401:
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-2880], rax
  mov rax, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov qword ptr [rbp-2888], rax
  mov rdi, [rbp-2880]
  mov rsi, rax
  mov qword ptr [rbp-2888], 0
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Canonical_x46_Ast_x46_decExpr
  mov qword ptr [rbp-2904], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-2912], rax
  cmp qword ptr [rbp-2912], 1
  jne .L505
  mov rdx, [rbp-2904]
  mov qword ptr [rbp-2904], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-2928], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-2936], rax
  mov rdx, [rbp-2928]
  mov qword ptr [rbp-2928], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-2944], rax
  lea rax, [rip + vuna_static_vuna_gv_Vuna_x46_Compiler_x46_Frontend_x46_Canonical_x46_Ast_x46_decStrExpr_2]
  mov qword ptr [rbp-2952], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-2960], rax
  mov rax, [rbp-2944]
  mov qword ptr [rbp-2944], 0
  mov qword ptr [rbp-2968], rax
  mov rdi, [rbp-2952]
  mov qword ptr [rbp-2952], 0
  mov rsi, [rbp-2960]
  mov rdx, rax
  mov qword ptr [rbp-2968], 0
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Bytes_x46_decList
  mov qword ptr [rbp-2984], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-2992], rax
  cmp qword ptr [rbp-2992], 1
  jne .L507
  mov rdx, [rbp-2984]
  mov qword ptr [rbp-2984], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-3008], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-3016], rax
  mov rdx, [rbp-3008]
  mov qword ptr [rbp-3008], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-3024], rax
  mov rax, [rbp-2936]
  mov qword ptr [rbp-2936], 0
  mov qword ptr [rbp-3032], rax
  mov rax, [rbp-3016]
  mov qword ptr [rbp-3016], 0
  mov qword ptr [rbp-3040], rax
  mov rdi, [rip + rt_caf_Vuna_x46_Compiler_x46_Frontend_x46_Canonical_x46_Ast_x46_noSpan]
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Ast_x46_detachedNodeRef
  mov qword ptr [rbp-3048], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-3056], rax
  mov rdx, rax
  mov qword ptr [rdx], 11
  mov rax, [rbp-3032]
  mov qword ptr [rbp-3032], 0
  mov rdx, [rbp-3056]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-3040]
  mov qword ptr [rbp-3040], 0
  mov rdx, [rbp-3056]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-3048]
  mov qword ptr [rbp-3048], 0
  mov rdx, [rbp-3056]
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  mov qword ptr [rbp-3056], 0
  mov qword ptr [rbp-3064], rax
  mov rax, [rbp-3024]
  mov qword ptr [rbp-3024], 0
  mov qword ptr [rbp-3072], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-3080], rax
  mov rax, [rbp-3064]
  mov qword ptr [rbp-3064], 0
  mov rdx, [rbp-3080]
  mov qword ptr [rdx], rax
  mov rax, [rbp-3072]
  mov qword ptr [rbp-3072], 0
  mov rdx, [rbp-3080]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-3080], 0
  mov qword ptr [rbp-3088], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-3096], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-3088]
  mov qword ptr [rbp-3088], 0
  mov rdx, [rbp-3096]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-3096], 0
  jmp .L508
  .L507:
  cmp qword ptr [rbp-2992], 0
  jne .L509
  .L507x:
  call rt_alloc16
  mov qword ptr [rbp-3104], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  mov qword ptr [rbp-3104], 0
  jmp .L510
  .L509:
  call rt_trap_impossible
  .L510:
  .L508:
  jmp .L506
  .L505:
  cmp qword ptr [rbp-2912], 0
  jne .L511
  .L505x:
  call rt_alloc16
  mov qword ptr [rbp-3112], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  mov qword ptr [rbp-3112], 0
  jmp .L512
  .L511:
  call rt_trap_impossible
  .L512:
  .L506:
  jmp .L407
  .L402:
  lea rax, [rip + vuna_static_vuna_gv_Vuna_x46_Compiler_x46_Frontend_x46_Canonical_x46_Ast_x46_decDoStmt_2]
  mov qword ptr [rbp-3120], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-3128], rax
  mov rax, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov qword ptr [rbp-3136], rax
  mov rdi, [rbp-3120]
  mov qword ptr [rbp-3120], 0
  mov rsi, [rbp-3128]
  mov rdx, rax
  mov qword ptr [rbp-3136], 0
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Bytes_x46_decList
  mov qword ptr [rbp-3152], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-3160], rax
  cmp qword ptr [rbp-3160], 1
  jne .L513
  mov rdx, [rbp-3152]
  mov qword ptr [rbp-3152], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-3176], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-3184], rax
  mov rdx, [rbp-3176]
  mov qword ptr [rbp-3176], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-3192], rax
  mov rax, [rbp-3184]
  mov qword ptr [rbp-3184], 0
  mov qword ptr [rbp-3200], rax
  mov rdi, [rip + rt_caf_Vuna_x46_Compiler_x46_Frontend_x46_Canonical_x46_Ast_x46_noSpan]
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Ast_x46_detachedNodeRef
  mov qword ptr [rbp-3208], rax
  call rt_alloc32
  mov qword ptr [rbp-3216], rax
  mov rdx, rax
  mov qword ptr [rdx], 12
  mov rax, [rbp-3200]
  mov qword ptr [rbp-3200], 0
  mov rdx, [rbp-3216]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-3208]
  mov qword ptr [rbp-3208], 0
  mov rdx, [rbp-3216]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-3216], 0
  mov qword ptr [rbp-3224], rax
  mov rax, [rbp-3192]
  mov qword ptr [rbp-3192], 0
  mov qword ptr [rbp-3232], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-3240], rax
  mov rax, [rbp-3224]
  mov qword ptr [rbp-3224], 0
  mov rdx, [rbp-3240]
  mov qword ptr [rdx], rax
  mov rax, [rbp-3232]
  mov qword ptr [rbp-3232], 0
  mov rdx, [rbp-3240]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-3240], 0
  mov qword ptr [rbp-3248], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-3256], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-3248]
  mov qword ptr [rbp-3248], 0
  mov rdx, [rbp-3256]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-3256], 0
  jmp .L514
  .L513:
  cmp qword ptr [rbp-3160], 0
  jne .L515
  .L513x:
  call rt_alloc16
  mov qword ptr [rbp-3264], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  mov qword ptr [rbp-3264], 0
  jmp .L516
  .L515:
  call rt_trap_impossible
  .L516:
  .L514:
  jmp .L407
  .L403:
  lea rax, [rip + vuna_static_vuna_gv_Vuna_x46_Compiler_x46_Frontend_x46_Canonical_x46_Ast_x46_decInterpPart_2]
  mov qword ptr [rbp-3272], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-3280], rax
  mov rax, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov qword ptr [rbp-3288], rax
  mov rdi, [rbp-3272]
  mov qword ptr [rbp-3272], 0
  mov rsi, [rbp-3280]
  mov rdx, rax
  mov qword ptr [rbp-3288], 0
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Bytes_x46_decList
  mov qword ptr [rbp-3304], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-3312], rax
  cmp qword ptr [rbp-3312], 1
  jne .L517
  mov rdx, [rbp-3304]
  mov qword ptr [rbp-3304], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-3328], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-3336], rax
  mov rdx, [rbp-3328]
  mov qword ptr [rbp-3328], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-3344], rax
  mov rax, [rbp-3336]
  mov qword ptr [rbp-3336], 0
  mov qword ptr [rbp-3352], rax
  mov rdi, [rip + rt_caf_Vuna_x46_Compiler_x46_Frontend_x46_Canonical_x46_Ast_x46_noSpan]
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Ast_x46_detachedNodeRef
  mov qword ptr [rbp-3360], rax
  call rt_alloc32
  mov qword ptr [rbp-3368], rax
  mov rdx, rax
  mov qword ptr [rdx], 13
  mov rax, [rbp-3352]
  mov qword ptr [rbp-3352], 0
  mov rdx, [rbp-3368]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-3360]
  mov qword ptr [rbp-3360], 0
  mov rdx, [rbp-3368]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-3368], 0
  mov qword ptr [rbp-3376], rax
  mov rax, [rbp-3344]
  mov qword ptr [rbp-3344], 0
  mov qword ptr [rbp-3384], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-3392], rax
  mov rax, [rbp-3376]
  mov qword ptr [rbp-3376], 0
  mov rdx, [rbp-3392]
  mov qword ptr [rdx], rax
  mov rax, [rbp-3384]
  mov qword ptr [rbp-3384], 0
  mov rdx, [rbp-3392]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-3392], 0
  mov qword ptr [rbp-3400], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-3408], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-3400]
  mov qword ptr [rbp-3400], 0
  mov rdx, [rbp-3408]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-3408], 0
  jmp .L518
  .L517:
  cmp qword ptr [rbp-3312], 0
  jne .L519
  .L517x:
  call rt_alloc16
  mov qword ptr [rbp-3416], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  mov qword ptr [rbp-3416], 0
  jmp .L520
  .L519:
  call rt_trap_impossible
  .L520:
  .L518:
  jmp .L407
  .L404:
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-3424], rax
  mov rax, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov qword ptr [rbp-3432], rax
  mov rdi, [rbp-3424]
  mov rsi, rax
  mov qword ptr [rbp-3432], 0
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Bytes_x46_decStr
  mov qword ptr [rbp-3448], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-3456], rax
  cmp qword ptr [rbp-3456], 1
  jne .L521
  mov rdx, [rbp-3448]
  mov qword ptr [rbp-3448], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-3472], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-3480], rax
  mov rdx, [rbp-3472]
  mov qword ptr [rbp-3472], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-3488], rax
  mov rax, [rbp-3480]
  mov qword ptr [rbp-3480], 0
  mov qword ptr [rbp-3496], rax
  mov rdi, [rip + rt_caf_Vuna_x46_Compiler_x46_Frontend_x46_Canonical_x46_Ast_x46_noSpan]
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Ast_x46_detachedNodeRef
  mov qword ptr [rbp-3504], rax
  call rt_alloc32
  mov qword ptr [rbp-3512], rax
  mov rdx, rax
  mov qword ptr [rdx], 14
  mov rax, [rbp-3496]
  mov qword ptr [rbp-3496], 0
  mov rdx, [rbp-3512]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-3504]
  mov qword ptr [rbp-3504], 0
  mov rdx, [rbp-3512]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-3512], 0
  mov qword ptr [rbp-3520], rax
  mov rax, [rbp-3488]
  mov qword ptr [rbp-3488], 0
  mov qword ptr [rbp-3528], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-3536], rax
  mov rax, [rbp-3520]
  mov qword ptr [rbp-3520], 0
  mov rdx, [rbp-3536]
  mov qword ptr [rdx], rax
  mov rax, [rbp-3528]
  mov qword ptr [rbp-3528], 0
  mov rdx, [rbp-3536]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-3536], 0
  mov qword ptr [rbp-3544], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-3552], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-3544]
  mov qword ptr [rbp-3544], 0
  mov rdx, [rbp-3552]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-3552], 0
  jmp .L522
  .L521:
  cmp qword ptr [rbp-3456], 0
  jne .L523
  .L521x:
  call rt_alloc16
  mov qword ptr [rbp-3560], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  mov qword ptr [rbp-3560], 0
  jmp .L524
  .L523:
  call rt_trap_impossible
  .L524:
  .L522:
  jmp .L407
  .L406:
  call rt_alloc16
  mov qword ptr [rbp-3568], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  .L407:
  jmp .L389
  .L388:
  cmp qword ptr [rbp-56], 0
  jne .L525
  .L388x:
  call rt_alloc16
  mov qword ptr [rbp-3576], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  mov qword ptr [rbp-3576], 0
  jmp .L526
  .L525:
  call rt_trap_impossible
  .L526:
  .L389:
  .L387:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Vuna_x46_Compiler_x46_Frontend_x46_Canonical_x46_Ast_x46_decBinding
vuna_Vuna_x46_Compiler_x46_Frontend_x46_Canonical_x46_Ast_x46_decBinding:
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 640
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-640], 0
  mov qword ptr [rbp-448], 0
  mov qword ptr [rbp-424], 0
  mov qword ptr [rbp-376], 0
  mov qword ptr [rbp-352], 0
  mov qword ptr [rbp-208], 0
  mov qword ptr [rbp-184], 0
  mov qword ptr [rbp-136], 0
  mov qword ptr [rbp-112], 0
  mov qword ptr [rbp-80], 0
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-16], 0
  mov rbx, rdi
  mov qword ptr [rbp-24], rsi
  .L527:
  test rbx, rbx
  jg .L528
  .L527x:
  call rt_alloc16
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  mov qword ptr [rbp-32], 0
  jmp .L529
  .L528:
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-40], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-48], rax
  mov rdi, [rbp-40]
  mov rsi, rax
  mov qword ptr [rbp-48], 0
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Canonical_x46_Ast_x46_decPat
  mov qword ptr [rbp-64], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-72], rax
  cmp qword ptr [rbp-72], 1
  jne .L530
  mov rdx, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-88], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-96], rax
  mov rdx, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-104], rax
  mov rdi, rbx
  mov rsi, rax
  mov qword ptr [rbp-104], 0
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Bytes_x46_decTag
  mov qword ptr [rbp-120], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-128], rax
  cmp qword ptr [rbp-128], 1
  jne .L532
  mov rdx, [rbp-120]
  mov qword ptr [rbp-120], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-144], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-152], rax
  mov rdx, [rbp-144]
  mov qword ptr [rbp-144], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-160], rax
  mov rax, [rbp-152]
  test rax, rax
  jne .L534
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-168], rax
  mov rax, [rbp-160]
  mov qword ptr [rbp-160], 0
  mov qword ptr [rbp-176], rax
  mov rdi, [rbp-168]
  mov rsi, rax
  mov qword ptr [rbp-176], 0
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Canonical_x46_Ast_x46_decBindingValue
  mov qword ptr [rbp-192], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-200], rax
  cmp qword ptr [rbp-200], 1
  jne .L536
  mov rdx, [rbp-192]
  mov qword ptr [rbp-192], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-216], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-224], rax
  mov rdx, [rbp-216]
  mov qword ptr [rbp-216], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-232], rax
  mov rax, [rbp-96]
  mov qword ptr [rbp-96], 0
  mov qword ptr [rbp-240], rax
  mov rax, [rbp-224]
  mov qword ptr [rbp-224], 0
  mov qword ptr [rbp-248], rax
  call rt_alloc16
  mov qword ptr [rbp-256], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  mov qword ptr [rbp-256], 0
  mov qword ptr [rbp-264], rax
  mov rax, [rip + rt_caf_Vuna_x46_Compiler_x46_Frontend_x46_Ast_x46_noNodeRef]
  mov qword ptr [rbp-272], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-280], rax
  mov rax, [rbp-240]
  mov qword ptr [rbp-240], 0
  mov rdx, [rbp-280]
  mov qword ptr [rdx], rax
  mov rax, [rbp-248]
  mov qword ptr [rbp-248], 0
  mov rdx, [rbp-280]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-264]
  mov qword ptr [rbp-264], 0
  mov rdx, [rbp-280]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-272]
  mov qword ptr [rbp-272], 0
  mov rdx, [rbp-280]
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  mov qword ptr [rbp-280], 0
  mov qword ptr [rbp-288], rax
  mov rax, [rbp-232]
  mov qword ptr [rbp-232], 0
  mov qword ptr [rbp-296], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-304], rax
  mov rax, [rbp-288]
  mov qword ptr [rbp-288], 0
  mov rdx, [rbp-304]
  mov qword ptr [rdx], rax
  mov rax, [rbp-296]
  mov qword ptr [rbp-296], 0
  mov rdx, [rbp-304]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-304], 0
  mov qword ptr [rbp-312], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-320], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-312]
  mov qword ptr [rbp-312], 0
  mov rdx, [rbp-320]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-320], 0
  jmp .L537
  .L536:
  cmp qword ptr [rbp-200], 0
  jne .L538
  .L536x:
  call rt_alloc16
  mov qword ptr [rbp-328], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  mov qword ptr [rbp-328], 0
  jmp .L539
  .L538:
  call rt_trap_impossible
  .L539:
  .L537:
  jmp .L535
  .L534:
  mov rax, [rbp-152]
  mov qword ptr [rbp-152], 0
  cmp rax, 1
  jne .L540
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-336], rax
  mov rax, [rbp-160]
  mov qword ptr [rbp-160], 0
  mov qword ptr [rbp-344], rax
  mov rdi, [rbp-336]
  mov rsi, rax
  mov qword ptr [rbp-344], 0
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Canonical_x46_Ast_x46_decExpr
  mov qword ptr [rbp-360], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-368], rax
  cmp qword ptr [rbp-368], 1
  jne .L542
  mov rdx, [rbp-360]
  mov qword ptr [rbp-360], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-384], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-392], rax
  mov rdx, [rbp-384]
  mov qword ptr [rbp-384], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-400], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-408], rax
  mov rax, [rbp-400]
  mov qword ptr [rbp-400], 0
  mov qword ptr [rbp-416], rax
  mov rdi, [rbp-408]
  mov rsi, rax
  mov qword ptr [rbp-416], 0
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Canonical_x46_Ast_x46_decBindingValue
  mov qword ptr [rbp-432], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-440], rax
  cmp qword ptr [rbp-440], 1
  jne .L544
  mov rdx, [rbp-432]
  mov qword ptr [rbp-432], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-456], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-464], rax
  mov rdx, [rbp-456]
  mov qword ptr [rbp-456], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-472], rax
  mov rax, [rbp-96]
  mov qword ptr [rbp-96], 0
  mov qword ptr [rbp-480], rax
  mov rax, [rbp-464]
  mov qword ptr [rbp-464], 0
  mov qword ptr [rbp-488], rax
  mov rax, [rbp-392]
  mov qword ptr [rbp-392], 0
  mov qword ptr [rbp-496], rax
  mov rax, [rip + rt_caf_Vuna_x46_Compiler_x46_Frontend_x46_Ast_x46_noNodeRef]
  mov qword ptr [rbp-504], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-512], rax
  mov rax, [rbp-496]
  mov qword ptr [rbp-496], 0
  mov rdx, [rbp-512]
  mov qword ptr [rdx], rax
  mov rax, [rbp-504]
  mov qword ptr [rbp-504], 0
  mov rdx, [rbp-512]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-512], 0
  mov qword ptr [rbp-520], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-528], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-520]
  mov qword ptr [rbp-520], 0
  mov rdx, [rbp-528]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-528], 0
  mov qword ptr [rbp-536], rax
  mov rax, [rip + rt_caf_Vuna_x46_Compiler_x46_Frontend_x46_Ast_x46_noNodeRef]
  mov qword ptr [rbp-544], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-552], rax
  mov rax, [rbp-480]
  mov qword ptr [rbp-480], 0
  mov rdx, [rbp-552]
  mov qword ptr [rdx], rax
  mov rax, [rbp-488]
  mov qword ptr [rbp-488], 0
  mov rdx, [rbp-552]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-536]
  mov qword ptr [rbp-536], 0
  mov rdx, [rbp-552]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-544]
  mov qword ptr [rbp-544], 0
  mov rdx, [rbp-552]
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  mov qword ptr [rbp-552], 0
  mov qword ptr [rbp-560], rax
  mov rax, [rbp-472]
  mov qword ptr [rbp-472], 0
  mov qword ptr [rbp-568], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-576], rax
  mov rax, [rbp-560]
  mov qword ptr [rbp-560], 0
  mov rdx, [rbp-576]
  mov qword ptr [rdx], rax
  mov rax, [rbp-568]
  mov qword ptr [rbp-568], 0
  mov rdx, [rbp-576]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-576], 0
  mov qword ptr [rbp-584], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-592], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-584]
  mov qword ptr [rbp-584], 0
  mov rdx, [rbp-592]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-592], 0
  jmp .L545
  .L544:
  cmp qword ptr [rbp-440], 0
  jne .L546
  .L544x:
  call rt_alloc16
  mov qword ptr [rbp-600], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  mov qword ptr [rbp-600], 0
  jmp .L547
  .L546:
  call rt_trap_impossible
  .L547:
  .L545:
  jmp .L543
  .L542:
  cmp qword ptr [rbp-368], 0
  jne .L548
  .L542x:
  call rt_alloc16
  mov qword ptr [rbp-608], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  mov qword ptr [rbp-608], 0
  jmp .L549
  .L548:
  call rt_trap_impossible
  .L549:
  .L543:
  jmp .L541
  .L540:
  call rt_alloc16
  mov qword ptr [rbp-616], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  .L541:
  .L535:
  jmp .L533
  .L532:
  cmp qword ptr [rbp-128], 0
  jne .L550
  .L532x:
  call rt_alloc16
  mov qword ptr [rbp-624], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  mov qword ptr [rbp-624], 0
  jmp .L551
  .L550:
  call rt_trap_impossible
  .L551:
  .L533:
  jmp .L531
  .L530:
  cmp qword ptr [rbp-72], 0
  jne .L552
  .L530x:
  call rt_alloc16
  mov qword ptr [rbp-632], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  mov qword ptr [rbp-632], 0
  jmp .L553
  .L552:
  call rt_trap_impossible
  .L553:
  .L531:
  .L529:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_gv_Vuna_x46_Compiler_x46_Frontend_x46_Canonical_x46_Ast_x46_decClause
vuna_gv_Vuna_x46_Compiler_x46_Frontend_x46_Canonical_x46_Ast_x46_decClause:
  mov rdi, rsi
  mov rsi, rdx
  jmp vuna_Vuna_x46_Compiler_x46_Frontend_x46_Canonical_x46_Ast_x46_decClause
.globl vuna_Vuna_x46_Compiler_x46_Frontend_x46_Canonical_x46_Ast_x46_decBindingValue
vuna_Vuna_x46_Compiler_x46_Frontend_x46_Canonical_x46_Ast_x46_decBindingValue:
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 384
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-280], 0
  mov qword ptr [rbp-256], 0
  mov qword ptr [rbp-136], 0
  mov qword ptr [rbp-112], 0
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-16], 0
  mov rbx, rdi
  mov qword ptr [rbp-24], rsi
  .L554:
  test rbx, rbx
  jg .L555
  .L554x:
  call rt_alloc16
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  mov qword ptr [rbp-32], 0
  jmp .L556
  .L555:
  mov rdi, rbx
  mov rsi, [rbp-24]
  mov qword ptr [rbp-24], 0
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Bytes_x46_decTag
  mov qword ptr [rbp-48], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-56], rax
  cmp qword ptr [rbp-56], 1
  jne .L557
  mov rdx, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-72], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-80], rax
  mov rdx, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-88], rax
  mov rax, [rbp-80]
  test rax, rax
  jne .L559
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-96], rax
  mov rax, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov qword ptr [rbp-104], rax
  mov rdi, [rbp-96]
  mov rsi, rax
  mov qword ptr [rbp-104], 0
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Canonical_x46_Ast_x46_decExpr
  mov qword ptr [rbp-120], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-128], rax
  cmp qword ptr [rbp-128], 1
  jne .L561
  mov rdx, [rbp-120]
  mov qword ptr [rbp-120], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-144], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-152], rax
  mov rdx, [rbp-144]
  mov qword ptr [rbp-144], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-160], rax
  mov rax, [rbp-152]
  mov qword ptr [rbp-152], 0
  mov qword ptr [rbp-168], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-176], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-168]
  mov qword ptr [rbp-168], 0
  mov rdx, [rbp-176]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-176], 0
  mov qword ptr [rbp-184], rax
  mov rax, [rbp-160]
  mov qword ptr [rbp-160], 0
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
  mov qword ptr [rbp-216], 0
  jmp .L562
  .L561:
  cmp qword ptr [rbp-128], 0
  jne .L563
  .L561x:
  call rt_alloc16
  mov qword ptr [rbp-224], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  mov qword ptr [rbp-224], 0
  jmp .L564
  .L563:
  call rt_trap_impossible
  .L564:
  .L562:
  jmp .L560
  .L559:
  mov rax, [rbp-80]
  mov qword ptr [rbp-80], 0
  cmp rax, 1
  jne .L565
  lea rax, [rip + vuna_static_vuna_gv_Vuna_x46_Compiler_x46_Frontend_x46_Canonical_x46_Ast_x46_decClause_2]
  mov qword ptr [rbp-232], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-240], rax
  mov rax, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov qword ptr [rbp-248], rax
  mov rdi, [rbp-232]
  mov qword ptr [rbp-232], 0
  mov rsi, [rbp-240]
  mov rdx, rax
  mov qword ptr [rbp-248], 0
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Bytes_x46_decList
  mov qword ptr [rbp-264], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-272], rax
  cmp qword ptr [rbp-272], 1
  jne .L567
  mov rdx, [rbp-264]
  mov qword ptr [rbp-264], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-288], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-296], rax
  mov rdx, [rbp-288]
  mov qword ptr [rbp-288], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-304], rax
  mov rax, [rbp-296]
  mov qword ptr [rbp-296], 0
  mov qword ptr [rbp-312], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-320], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-312]
  mov qword ptr [rbp-312], 0
  mov rdx, [rbp-320]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-320], 0
  mov qword ptr [rbp-328], rax
  mov rax, [rbp-304]
  mov qword ptr [rbp-304], 0
  mov qword ptr [rbp-336], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-344], rax
  mov rax, [rbp-328]
  mov qword ptr [rbp-328], 0
  mov rdx, [rbp-344]
  mov qword ptr [rdx], rax
  mov rax, [rbp-336]
  mov qword ptr [rbp-336], 0
  mov rdx, [rbp-344]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-344], 0
  mov qword ptr [rbp-352], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-360], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-352]
  mov qword ptr [rbp-352], 0
  mov rdx, [rbp-360]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-360], 0
  jmp .L568
  .L567:
  cmp qword ptr [rbp-272], 0
  jne .L569
  .L567x:
  call rt_alloc16
  mov qword ptr [rbp-368], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  mov qword ptr [rbp-368], 0
  jmp .L570
  .L569:
  call rt_trap_impossible
  .L570:
  .L568:
  jmp .L566
  .L565:
  call rt_alloc16
  mov qword ptr [rbp-376], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  .L566:
  .L560:
  jmp .L558
  .L557:
  cmp qword ptr [rbp-56], 0
  jne .L571
  .L557x:
  call rt_alloc16
  mov qword ptr [rbp-384], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  mov qword ptr [rbp-384], 0
  jmp .L572
  .L571:
  call rt_trap_impossible
  .L572:
  .L558:
  .L556:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Vuna_x46_Compiler_x46_Frontend_x46_Canonical_x46_Ast_x46_decAlt
vuna_Vuna_x46_Compiler_x46_Frontend_x46_Canonical_x46_Ast_x46_decAlt:
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 272
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-272], 0
  mov qword ptr [rbp-152], 0
  mov qword ptr [rbp-128], 0
  mov qword ptr [rbp-80], 0
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-16], 0
  mov rbx, rdi
  mov qword ptr [rbp-24], rsi
  .L573:
  test rbx, rbx
  jg .L574
  .L573x:
  call rt_alloc16
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  mov qword ptr [rbp-32], 0
  jmp .L575
  .L574:
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-40], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-48], rax
  mov rdi, [rbp-40]
  mov rsi, rax
  mov qword ptr [rbp-48], 0
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Canonical_x46_Ast_x46_decPat
  mov qword ptr [rbp-64], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-72], rax
  cmp qword ptr [rbp-72], 1
  jne .L576
  mov rdx, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-88], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-96], rax
  mov rdx, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-104], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-112], rax
  mov rax, [rbp-104]
  mov qword ptr [rbp-104], 0
  mov qword ptr [rbp-120], rax
  mov rdi, [rbp-112]
  mov rsi, rax
  mov qword ptr [rbp-120], 0
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Canonical_x46_Ast_x46_decExpr
  mov qword ptr [rbp-136], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-144], rax
  cmp qword ptr [rbp-144], 1
  jne .L578
  mov rdx, [rbp-136]
  mov qword ptr [rbp-136], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-160], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-168], rax
  mov rdx, [rbp-160]
  mov qword ptr [rbp-160], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-176], rax
  mov rax, [rbp-96]
  mov qword ptr [rbp-96], 0
  mov qword ptr [rbp-184], rax
  mov rax, [rbp-168]
  mov qword ptr [rbp-168], 0
  mov qword ptr [rbp-192], rax
  mov rax, [rip + rt_caf_Vuna_x46_Compiler_x46_Frontend_x46_Ast_x46_noNodeRef]
  mov qword ptr [rbp-200], rax
  call rt_alloc32
  mov qword ptr [rbp-208], rax
  mov rax, [rbp-184]
  mov qword ptr [rbp-184], 0
  mov rdx, [rbp-208]
  mov qword ptr [rdx], rax
  mov rax, [rbp-192]
  mov qword ptr [rbp-192], 0
  mov rdx, [rbp-208]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-200]
  mov qword ptr [rbp-200], 0
  mov rdx, [rbp-208]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-208], 0
  mov qword ptr [rbp-216], rax
  mov rax, [rbp-176]
  mov qword ptr [rbp-176], 0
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
  jmp .L579
  .L578:
  cmp qword ptr [rbp-144], 0
  jne .L580
  .L578x:
  call rt_alloc16
  mov qword ptr [rbp-256], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  mov qword ptr [rbp-256], 0
  jmp .L581
  .L580:
  call rt_trap_impossible
  .L581:
  .L579:
  jmp .L577
  .L576:
  cmp qword ptr [rbp-72], 0
  jne .L582
  .L576x:
  call rt_alloc16
  mov qword ptr [rbp-264], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  mov qword ptr [rbp-264], 0
  jmp .L583
  .L582:
  call rt_trap_impossible
  .L583:
  .L577:
  .L575:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Vuna_x46_Compiler_x46_Frontend_x46_Canonical_x46_Ast_x46_decClause
vuna_Vuna_x46_Compiler_x46_Frontend_x46_Canonical_x46_Ast_x46_decClause:
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 272
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-152], 0
  mov qword ptr [rbp-128], 0
  mov qword ptr [rbp-80], 0
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-16], 0
  mov rbx, rdi
  mov qword ptr [rbp-24], rsi
  .L584:
  test rbx, rbx
  jg .L585
  .L584x:
  call rt_alloc16
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  mov qword ptr [rbp-32], 0
  jmp .L586
  .L585:
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-40], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-48], rax
  mov rdi, [rbp-40]
  mov rsi, rax
  mov qword ptr [rbp-48], 0
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Canonical_x46_Ast_x46_decPatList
  mov qword ptr [rbp-64], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-72], rax
  cmp qword ptr [rbp-72], 1
  jne .L587
  mov rdx, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-88], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-96], rax
  mov rdx, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-104], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-112], rax
  mov rax, [rbp-104]
  mov qword ptr [rbp-104], 0
  mov qword ptr [rbp-120], rax
  mov rdi, [rbp-112]
  mov rsi, rax
  mov qword ptr [rbp-120], 0
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Canonical_x46_Ast_x46_decExpr
  mov qword ptr [rbp-136], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-144], rax
  cmp qword ptr [rbp-144], 1
  jne .L589
  mov rdx, [rbp-136]
  mov qword ptr [rbp-136], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-160], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-168], rax
  mov rdx, [rbp-160]
  mov qword ptr [rbp-160], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-176], rax
  mov rax, [rbp-96]
  mov qword ptr [rbp-96], 0
  mov qword ptr [rbp-184], rax
  mov rax, [rbp-168]
  mov qword ptr [rbp-168], 0
  mov qword ptr [rbp-192], rax
  mov rax, [rip + rt_caf_Vuna_x46_Compiler_x46_Frontend_x46_Ast_x46_noNodeRef]
  mov qword ptr [rbp-200], rax
  mov rax, [rip + rt_caf_Vuna_x46_Compiler_x46_Frontend_x46_Ast_x46_noNodeRef]
  mov qword ptr [rbp-208], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-216], rax
  mov rax, [rbp-184]
  mov qword ptr [rbp-184], 0
  mov rdx, [rbp-216]
  mov qword ptr [rdx], rax
  mov rax, [rbp-192]
  mov qword ptr [rbp-192], 0
  mov rdx, [rbp-216]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-200]
  mov qword ptr [rbp-200], 0
  mov rdx, [rbp-216]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-208]
  mov qword ptr [rbp-208], 0
  mov rdx, [rbp-216]
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  mov qword ptr [rbp-216], 0
  mov qword ptr [rbp-224], rax
  mov rax, [rbp-176]
  mov qword ptr [rbp-176], 0
  mov qword ptr [rbp-232], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-240], rax
  mov rax, [rbp-224]
  mov qword ptr [rbp-224], 0
  mov rdx, [rbp-240]
  mov qword ptr [rdx], rax
  mov rax, [rbp-232]
  mov qword ptr [rbp-232], 0
  mov rdx, [rbp-240]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-240], 0
  mov qword ptr [rbp-248], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-256], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-248]
  mov qword ptr [rbp-248], 0
  mov rdx, [rbp-256]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-256], 0
  jmp .L590
  .L589:
  cmp qword ptr [rbp-144], 0
  jne .L591
  .L589x:
  call rt_alloc16
  mov qword ptr [rbp-264], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  mov qword ptr [rbp-264], 0
  jmp .L592
  .L591:
  call rt_trap_impossible
  .L592:
  .L590:
  jmp .L588
  .L587:
  cmp qword ptr [rbp-72], 0
  jne .L593
  .L587x:
  call rt_alloc16
  mov qword ptr [rbp-272], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  mov qword ptr [rbp-272], 0
  jmp .L594
  .L593:
  call rt_trap_impossible
  .L594:
  .L588:
  .L586:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Vuna_x46_Compiler_x46_Frontend_x46_Canonical_x46_Ast_x46_decStrExpr
vuna_Vuna_x46_Compiler_x46_Frontend_x46_Canonical_x46_Ast_x46_decStrExpr:
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 256
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-152], 0
  mov qword ptr [rbp-128], 0
  mov qword ptr [rbp-80], 0
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-16], 0
  mov rbx, rdi
  mov qword ptr [rbp-24], rsi
  .L595:
  test rbx, rbx
  jg .L596
  .L595x:
  call rt_alloc16
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  mov qword ptr [rbp-32], 0
  jmp .L597
  .L596:
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-40], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-48], rax
  mov rdi, [rbp-40]
  mov rsi, rax
  mov qword ptr [rbp-48], 0
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Bytes_x46_decStr
  mov qword ptr [rbp-64], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-72], rax
  cmp qword ptr [rbp-72], 1
  jne .L598
  mov rdx, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-88], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-96], rax
  mov rdx, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-104], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-112], rax
  mov rax, [rbp-104]
  mov qword ptr [rbp-104], 0
  mov qword ptr [rbp-120], rax
  mov rdi, [rbp-112]
  mov rsi, rax
  mov qword ptr [rbp-120], 0
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Canonical_x46_Ast_x46_decExpr
  mov qword ptr [rbp-136], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-144], rax
  cmp qword ptr [rbp-144], 1
  jne .L600
  mov rdx, [rbp-136]
  mov qword ptr [rbp-136], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-160], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-168], rax
  mov rdx, [rbp-160]
  mov qword ptr [rbp-160], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-176], rax
  mov rax, [rbp-96]
  mov qword ptr [rbp-96], 0
  mov qword ptr [rbp-184], rax
  mov rax, [rbp-168]
  mov qword ptr [rbp-168], 0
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
  mov rax, [rbp-176]
  mov qword ptr [rbp-176], 0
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
  jmp .L601
  .L600:
  cmp qword ptr [rbp-144], 0
  jne .L602
  .L600x:
  call rt_alloc16
  mov qword ptr [rbp-248], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  mov qword ptr [rbp-248], 0
  jmp .L603
  .L602:
  call rt_trap_impossible
  .L603:
  .L601:
  jmp .L599
  .L598:
  cmp qword ptr [rbp-72], 0
  jne .L604
  .L598x:
  call rt_alloc16
  mov qword ptr [rbp-256], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  mov qword ptr [rbp-256], 0
  jmp .L605
  .L604:
  call rt_trap_impossible
  .L605:
  .L599:
  .L597:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Vuna_x46_Compiler_x46_Frontend_x46_Canonical_x46_Ast_x46_decExprList
vuna_Vuna_x46_Compiler_x46_Frontend_x46_Canonical_x46_Ast_x46_decExprList:
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 144
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-144], 0
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-16], 0
  mov rbx, rdi
  mov qword ptr [rbp-24], rsi
  .L606:
  test rbx, rbx
  jg .L607
  .L606x:
  call rt_alloc16
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  mov qword ptr [rbp-32], 0
  jmp .L608
  .L607:
  mov rdi, rbx
  mov rsi, [rbp-24]
  mov qword ptr [rbp-24], 0
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Canonical_x46_Ast_x46_decListHead
  mov qword ptr [rbp-48], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-56], rax
  cmp qword ptr [rbp-56], 1
  jne .L609
  mov rdx, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-72], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-80], rax
  mov rdx, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-88], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-96], rax
  mov rax, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov qword ptr [rbp-104], rax
  mov rax, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov qword ptr [rbp-112], rax
  call rt_alloc16
  mov qword ptr [rbp-120], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  mov qword ptr [rbp-120], 0
  mov qword ptr [rbp-128], rax
  mov rdi, [rbp-96]
  mov rsi, [rbp-104]
  mov qword ptr [rbp-104], 0
  mov rdx, [rbp-112]
  mov qword ptr [rbp-112], 0
  mov rcx, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Vuna_x46_Compiler_x46_Frontend_x46_Canonical_x46_Ast_x46_decExprListItems
  .L609:
  cmp qword ptr [rbp-56], 0
  jne .L611
  .L609x:
  call rt_alloc16
  mov qword ptr [rbp-136], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  mov qword ptr [rbp-136], 0
  jmp .L612
  .L611:
  call rt_trap_impossible
  .L612:
  .L610:
  .L608:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Vuna_x46_Compiler_x46_Frontend_x46_Canonical_x46_Ast_x46_decExprListItems
vuna_Vuna_x46_Compiler_x46_Frontend_x46_Canonical_x46_Ast_x46_decExprListItems:
  push rbx
  push r12
  push rbp
  mov rbp, rsp
  sub rsp, 192
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-136], 0
  mov qword ptr [rbp-112], 0
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-16], 0
  mov rbx, rdi
  mov r12, rsi
  mov qword ptr [rbp-32], rdx
  mov qword ptr [rbp-40], rcx
  .L613:
  test rbx, rbx
  jg .L614
  .L613x:
  call rt_alloc16
  mov qword ptr [rbp-48], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  mov qword ptr [rbp-48], 0
  jmp .L615
  .L614:
  test r12, r12
  jg .L616
  .L614x:
  mov rdi, [rbp-40]
  mov qword ptr [rbp-40], 0
  call vuna_Base_x46_Data_x46_List_x46_reverse
  mov qword ptr [rbp-56], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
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
  mov qword ptr [rbp-88], 0
  jmp .L617
  .L616:
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-96], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-104], rax
  mov rdi, [rbp-96]
  mov rsi, rax
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Canonical_x46_Ast_x46_decExpr
  mov qword ptr [rbp-120], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-128], rax
  cmp qword ptr [rbp-128], 1
  jne .L618
  mov rdx, [rbp-120]
  mov qword ptr [rbp-120], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-144], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-152], rax
  mov rdx, [rbp-144]
  mov rax, [rdx+8]
  mov qword ptr [rbp-160], rax
  sub rbx, 1
  sub r12, 1
  mov rax, [rbp-160]
  mov qword ptr [rbp-32], rax
  mov rax, [rbp-152]
  mov qword ptr [rbp-168], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-176], rax
  call rt_alloc32
  mov qword ptr [rbp-184], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-168]
  mov rdx, [rbp-184]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-176]
  mov rdx, [rbp-184]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-40], rdx
  jmp .L613
  .L618:
  cmp qword ptr [rbp-128], 0
  jne .L620
  .L618x:
  call rt_alloc16
  mov qword ptr [rbp-192], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  mov qword ptr [rbp-192], 0
  jmp .L621
  .L620:
  call rt_trap_impossible
  .L621:
  .L619:
  .L617:
  .L615:
  mov rsp, rbp
  pop rbp
  pop r12
  pop rbx
  ret
.globl vuna_Vuna_x46_Compiler_x46_Frontend_x46_Canonical_x46_Ast_x46_decCtor
vuna_Vuna_x46_Compiler_x46_Frontend_x46_Canonical_x46_Ast_x46_decCtor:
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 432
  mov qword ptr [rbp-8], 0
  mov rbx, rdi
  mov qword ptr [rbp-24], rsi
  .L622:
  test rbx, rbx
  jg .L623
  .L622x:
  call rt_alloc16
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  jmp .L624
  .L623:
  mov rdi, rbx
  mov rsi, [rbp-24]
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Bytes_x46_decTag
  mov qword ptr [rbp-48], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-56], rax
  cmp qword ptr [rbp-56], 1
  jne .L625
  mov rdx, [rbp-48]
  mov rax, [rdx+8]
  mov qword ptr [rbp-72], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-80], rax
  mov rdx, [rbp-72]
  mov rax, [rdx+8]
  mov qword ptr [rbp-88], rax
  mov rax, [rbp-80]
  test rax, rax
  jne .L627
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-96], rax
  mov rax, [rbp-88]
  mov qword ptr [rbp-104], rax
  mov rdi, [rbp-96]
  mov rsi, rax
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Bytes_x46_decStr
  mov qword ptr [rbp-120], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-128], rax
  cmp qword ptr [rbp-128], 1
  jne .L629
  mov rdx, [rbp-120]
  mov rax, [rdx+8]
  mov qword ptr [rbp-144], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-152], rax
  mov rdx, [rbp-144]
  mov rax, [rdx+8]
  mov qword ptr [rbp-160], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-168], rax
  mov rax, [rbp-160]
  mov qword ptr [rbp-176], rax
  mov rdi, [rbp-168]
  mov rsi, rax
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Canonical_x46_Ast_x46_decExpr
  mov qword ptr [rbp-192], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-200], rax
  cmp qword ptr [rbp-200], 1
  jne .L631
  mov rdx, [rbp-192]
  mov rax, [rdx+8]
  mov qword ptr [rbp-216], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-224], rax
  mov rdx, [rbp-216]
  mov rax, [rdx+8]
  mov qword ptr [rbp-232], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-240], rax
  mov rax, [rbp-232]
  mov qword ptr [rbp-248], rax
  mov rdi, [rbp-240]
  mov rsi, rax
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Bytes_x46_decInt
  mov qword ptr [rbp-264], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-272], rax
  cmp qword ptr [rbp-272], 1
  jne .L633
  mov rdx, [rbp-264]
  mov rax, [rdx+8]
  mov qword ptr [rbp-288], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-296], rax
  mov rdx, [rbp-288]
  mov rax, [rdx+8]
  mov qword ptr [rbp-304], rax
  mov rax, [rbp-152]
  mov qword ptr [rbp-312], rax
  mov rax, [rbp-224]
  mov qword ptr [rbp-320], rax
  mov rax, [rbp-296]
  mov qword ptr [rbp-328], rax
  mov rax, [rip + rt_caf_Vuna_x46_Compiler_x46_Frontend_x46_Ast_x46_noNodeRef]
  mov qword ptr [rbp-336], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-344], rax
  mov rax, [rbp-312]
  mov rdx, [rbp-344]
  mov qword ptr [rdx], rax
  mov rax, [rbp-320]
  mov rdx, [rbp-344]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-328]
  mov rdx, [rbp-344]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-336]
  mov rdx, [rbp-344]
  mov qword ptr [rdx+24], rax
  mov qword ptr [rbp-352], rdx
  mov rax, [rbp-304]
  mov qword ptr [rbp-360], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-368], rax
  mov rax, [rbp-352]
  mov rdx, [rbp-368]
  mov qword ptr [rdx], rax
  mov rax, [rbp-360]
  mov rdx, [rbp-368]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-376], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-384], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-376]
  mov rdx, [rbp-384]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L634
  .L633:
  cmp qword ptr [rbp-272], 0
  jne .L635
  .L633x:
  call rt_alloc16
  mov qword ptr [rbp-392], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  jmp .L636
  .L635:
  call rt_trap_impossible
  .L636:
  .L634:
  jmp .L632
  .L631:
  cmp qword ptr [rbp-200], 0
  jne .L637
  .L631x:
  call rt_alloc16
  mov qword ptr [rbp-400], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  jmp .L638
  .L637:
  call rt_trap_impossible
  .L638:
  .L632:
  jmp .L630
  .L629:
  cmp qword ptr [rbp-128], 0
  jne .L639
  .L629x:
  call rt_alloc16
  mov qword ptr [rbp-408], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  jmp .L640
  .L639:
  call rt_trap_impossible
  .L640:
  .L630:
  jmp .L628
  .L627:
  call rt_alloc16
  mov qword ptr [rbp-416], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  .L628:
  jmp .L626
  .L625:
  cmp qword ptr [rbp-56], 0
  jne .L641
  .L625x:
  call rt_alloc16
  mov qword ptr [rbp-424], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  jmp .L642
  .L641:
  call rt_trap_impossible
  .L642:
  .L626:
  .L624:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Vuna_x46_Compiler_x46_Frontend_x46_Canonical_x46_Ast_x46_decField
vuna_Vuna_x46_Compiler_x46_Frontend_x46_Canonical_x46_Ast_x46_decField:
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 336
  mov qword ptr [rbp-8], 0
  mov rbx, rdi
  mov qword ptr [rbp-24], rsi
  .L643:
  test rbx, rbx
  jg .L644
  .L643x:
  call rt_alloc16
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  jmp .L645
  .L644:
  mov rdi, rbx
  mov rsi, [rbp-24]
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Bytes_x46_decTag
  mov qword ptr [rbp-48], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-56], rax
  cmp qword ptr [rbp-56], 1
  jne .L646
  mov rdx, [rbp-48]
  mov rax, [rdx+8]
  mov qword ptr [rbp-72], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-80], rax
  mov rdx, [rbp-72]
  mov rax, [rdx+8]
  mov qword ptr [rbp-88], rax
  mov rax, [rbp-80]
  test rax, rax
  jne .L648
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-96], rax
  mov rax, [rbp-88]
  mov qword ptr [rbp-104], rax
  mov rdi, [rbp-96]
  mov rsi, rax
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Bytes_x46_decStr
  mov qword ptr [rbp-120], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-128], rax
  cmp qword ptr [rbp-128], 1
  jne .L650
  mov rdx, [rbp-120]
  mov rax, [rdx+8]
  mov qword ptr [rbp-144], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-152], rax
  mov rdx, [rbp-144]
  mov rax, [rdx+8]
  mov qword ptr [rbp-160], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-168], rax
  mov rax, [rbp-160]
  mov qword ptr [rbp-176], rax
  mov rdi, [rbp-168]
  mov rsi, rax
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Canonical_x46_Ast_x46_decExpr
  mov qword ptr [rbp-192], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-200], rax
  cmp qword ptr [rbp-200], 1
  jne .L652
  mov rdx, [rbp-192]
  mov rax, [rdx+8]
  mov qword ptr [rbp-216], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-224], rax
  mov rdx, [rbp-216]
  mov rax, [rdx+8]
  mov qword ptr [rbp-232], rax
  mov rax, [rbp-152]
  mov qword ptr [rbp-240], rax
  mov rax, [rbp-224]
  mov qword ptr [rbp-248], rax
  mov rax, [rip + rt_caf_Vuna_x46_Compiler_x46_Frontend_x46_Ast_x46_noNodeRef]
  mov qword ptr [rbp-256], rax
  call rt_alloc32
  mov qword ptr [rbp-264], rax
  mov rax, [rbp-240]
  mov rdx, [rbp-264]
  mov qword ptr [rdx], rax
  mov rax, [rbp-248]
  mov rdx, [rbp-264]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-256]
  mov rdx, [rbp-264]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-272], rdx
  mov rax, [rbp-232]
  mov qword ptr [rbp-280], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-288], rax
  mov rax, [rbp-272]
  mov rdx, [rbp-288]
  mov qword ptr [rdx], rax
  mov rax, [rbp-280]
  mov rdx, [rbp-288]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-296], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-304], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-296]
  mov rdx, [rbp-304]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L653
  .L652:
  cmp qword ptr [rbp-200], 0
  jne .L654
  .L652x:
  call rt_alloc16
  mov qword ptr [rbp-312], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  jmp .L655
  .L654:
  call rt_trap_impossible
  .L655:
  .L653:
  jmp .L651
  .L650:
  cmp qword ptr [rbp-128], 0
  jne .L656
  .L650x:
  call rt_alloc16
  mov qword ptr [rbp-320], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  jmp .L657
  .L656:
  call rt_trap_impossible
  .L657:
  .L651:
  jmp .L649
  .L648:
  call rt_alloc16
  mov qword ptr [rbp-328], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  .L649:
  jmp .L647
  .L646:
  cmp qword ptr [rbp-56], 0
  jne .L658
  .L646x:
  call rt_alloc16
  mov qword ptr [rbp-336], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  jmp .L659
  .L658:
  call rt_trap_impossible
  .L659:
  .L647:
  .L645:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_gv_Vuna_x46_Compiler_x46_Frontend_x46_Canonical_x46_Ast_x46_decExpr
vuna_gv_Vuna_x46_Compiler_x46_Frontend_x46_Canonical_x46_Ast_x46_decExpr:
  mov rdi, rsi
  mov rsi, rdx
  jmp vuna_Vuna_x46_Compiler_x46_Frontend_x46_Canonical_x46_Ast_x46_decExpr
.globl vuna_Vuna_x46_Compiler_x46_Frontend_x46_Canonical_x46_Ast_x46_decClassParam
vuna_Vuna_x46_Compiler_x46_Frontend_x46_Canonical_x46_Ast_x46_decClassParam:
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 336
  mov qword ptr [rbp-8], 0
  mov rbx, rdi
  mov qword ptr [rbp-24], rsi
  .L660:
  test rbx, rbx
  jg .L661
  .L660x:
  call rt_alloc16
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  jmp .L662
  .L661:
  mov rdi, rbx
  mov rsi, [rbp-24]
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Bytes_x46_decTag
  mov qword ptr [rbp-48], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-56], rax
  cmp qword ptr [rbp-56], 1
  jne .L663
  mov rdx, [rbp-48]
  mov rax, [rdx+8]
  mov qword ptr [rbp-72], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-80], rax
  mov rdx, [rbp-72]
  mov rax, [rdx+8]
  mov qword ptr [rbp-88], rax
  mov rax, [rbp-80]
  test rax, rax
  jne .L665
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-96], rax
  mov rax, [rbp-88]
  mov qword ptr [rbp-104], rax
  mov rdi, [rbp-96]
  mov rsi, rax
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Bytes_x46_decStr
  mov qword ptr [rbp-120], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-128], rax
  cmp qword ptr [rbp-128], 1
  jne .L667
  mov rdx, [rbp-120]
  mov rax, [rdx+8]
  mov qword ptr [rbp-144], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-152], rax
  mov rdx, [rbp-144]
  mov rax, [rdx+8]
  mov qword ptr [rbp-160], rax
  lea rax, [rip + vuna_static_vuna_gv_Vuna_x46_Compiler_x46_Frontend_x46_Canonical_x46_Ast_x46_decExpr_2]
  mov qword ptr [rbp-168], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-176], rax
  mov rax, [rbp-160]
  mov qword ptr [rbp-184], rax
  mov rdi, [rbp-168]
  mov rsi, [rbp-176]
  mov rdx, rax
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Bytes_x46_decMaybe
  mov qword ptr [rbp-200], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-208], rax
  cmp qword ptr [rbp-208], 1
  jne .L669
  mov rdx, [rbp-200]
  mov rax, [rdx+8]
  mov qword ptr [rbp-224], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-232], rax
  mov rdx, [rbp-224]
  mov rax, [rdx+8]
  mov qword ptr [rbp-240], rax
  mov rax, [rbp-152]
  mov qword ptr [rbp-248], rax
  mov rax, [rbp-232]
  mov qword ptr [rbp-256], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-264], rax
  mov rax, [rbp-248]
  mov rdx, [rbp-264]
  mov qword ptr [rdx], rax
  mov rax, [rbp-256]
  mov rdx, [rbp-264]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-272], rdx
  mov rax, [rbp-240]
  mov qword ptr [rbp-280], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-288], rax
  mov rax, [rbp-272]
  mov rdx, [rbp-288]
  mov qword ptr [rdx], rax
  mov rax, [rbp-280]
  mov rdx, [rbp-288]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-296], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-304], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-296]
  mov rdx, [rbp-304]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L670
  .L669:
  cmp qword ptr [rbp-208], 0
  jne .L671
  .L669x:
  call rt_alloc16
  mov qword ptr [rbp-312], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  jmp .L672
  .L671:
  call rt_trap_impossible
  .L672:
  .L670:
  jmp .L668
  .L667:
  cmp qword ptr [rbp-128], 0
  jne .L673
  .L667x:
  call rt_alloc16
  mov qword ptr [rbp-320], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  jmp .L674
  .L673:
  call rt_trap_impossible
  .L674:
  .L668:
  jmp .L666
  .L665:
  call rt_alloc16
  mov qword ptr [rbp-328], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  .L666:
  jmp .L664
  .L663:
  cmp qword ptr [rbp-56], 0
  jne .L675
  .L663x:
  call rt_alloc16
  mov qword ptr [rbp-336], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  jmp .L676
  .L675:
  call rt_trap_impossible
  .L676:
  .L664:
  .L662:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Vuna_x46_Compiler_x46_Frontend_x46_Canonical_x46_Ast_x46_decClassMethod
vuna_Vuna_x46_Compiler_x46_Frontend_x46_Canonical_x46_Ast_x46_decClassMethod:
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 336
  mov qword ptr [rbp-8], 0
  mov rbx, rdi
  mov qword ptr [rbp-24], rsi
  .L677:
  test rbx, rbx
  jg .L678
  .L677x:
  call rt_alloc16
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  jmp .L679
  .L678:
  mov rdi, rbx
  mov rsi, [rbp-24]
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Bytes_x46_decTag
  mov qword ptr [rbp-48], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-56], rax
  cmp qword ptr [rbp-56], 1
  jne .L680
  mov rdx, [rbp-48]
  mov rax, [rdx+8]
  mov qword ptr [rbp-72], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-80], rax
  mov rdx, [rbp-72]
  mov rax, [rdx+8]
  mov qword ptr [rbp-88], rax
  mov rax, [rbp-80]
  test rax, rax
  jne .L682
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-96], rax
  mov rax, [rbp-88]
  mov qword ptr [rbp-104], rax
  mov rdi, [rbp-96]
  mov rsi, rax
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Bytes_x46_decStr
  mov qword ptr [rbp-120], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-128], rax
  cmp qword ptr [rbp-128], 1
  jne .L684
  mov rdx, [rbp-120]
  mov rax, [rdx+8]
  mov qword ptr [rbp-144], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-152], rax
  mov rdx, [rbp-144]
  mov rax, [rdx+8]
  mov qword ptr [rbp-160], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-168], rax
  mov rax, [rbp-160]
  mov qword ptr [rbp-176], rax
  mov rdi, [rbp-168]
  mov rsi, rax
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Canonical_x46_Ast_x46_decExpr
  mov qword ptr [rbp-192], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-200], rax
  cmp qword ptr [rbp-200], 1
  jne .L686
  mov rdx, [rbp-192]
  mov rax, [rdx+8]
  mov qword ptr [rbp-216], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-224], rax
  mov rdx, [rbp-216]
  mov rax, [rdx+8]
  mov qword ptr [rbp-232], rax
  mov rax, [rbp-152]
  mov qword ptr [rbp-240], rax
  mov rax, [rbp-224]
  mov qword ptr [rbp-248], rax
  mov rax, [rip + rt_caf_Vuna_x46_Compiler_x46_Frontend_x46_Ast_x46_noNodeRef]
  mov qword ptr [rbp-256], rax
  call rt_alloc32
  mov qword ptr [rbp-264], rax
  mov rax, [rbp-240]
  mov rdx, [rbp-264]
  mov qword ptr [rdx], rax
  mov rax, [rbp-248]
  mov rdx, [rbp-264]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-256]
  mov rdx, [rbp-264]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-272], rdx
  mov rax, [rbp-232]
  mov qword ptr [rbp-280], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-288], rax
  mov rax, [rbp-272]
  mov rdx, [rbp-288]
  mov qword ptr [rdx], rax
  mov rax, [rbp-280]
  mov rdx, [rbp-288]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-296], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-304], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-296]
  mov rdx, [rbp-304]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L687
  .L686:
  cmp qword ptr [rbp-200], 0
  jne .L688
  .L686x:
  call rt_alloc16
  mov qword ptr [rbp-312], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  jmp .L689
  .L688:
  call rt_trap_impossible
  .L689:
  .L687:
  jmp .L685
  .L684:
  cmp qword ptr [rbp-128], 0
  jne .L690
  .L684x:
  call rt_alloc16
  mov qword ptr [rbp-320], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  jmp .L691
  .L690:
  call rt_trap_impossible
  .L691:
  .L685:
  jmp .L683
  .L682:
  call rt_alloc16
  mov qword ptr [rbp-328], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  .L683:
  jmp .L681
  .L680:
  cmp qword ptr [rbp-56], 0
  jne .L692
  .L680x:
  call rt_alloc16
  mov qword ptr [rbp-336], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  jmp .L693
  .L692:
  call rt_trap_impossible
  .L693:
  .L681:
  .L679:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_gv_Vuna_x46_Compiler_x46_Frontend_x46_Canonical_x46_Ast_x46_decCtor
vuna_gv_Vuna_x46_Compiler_x46_Frontend_x46_Canonical_x46_Ast_x46_decCtor:
  mov rdi, rsi
  mov rsi, rdx
  jmp vuna_Vuna_x46_Compiler_x46_Frontend_x46_Canonical_x46_Ast_x46_decCtor
.globl vuna_gv_Vuna_x46_Compiler_x46_Frontend_x46_Canonical_x46_Ast_x46_decField
vuna_gv_Vuna_x46_Compiler_x46_Frontend_x46_Canonical_x46_Ast_x46_decField:
  mov rdi, rsi
  mov rsi, rdx
  jmp vuna_Vuna_x46_Compiler_x46_Frontend_x46_Canonical_x46_Ast_x46_decField
.globl vuna_gv_Vuna_x46_Compiler_x46_Frontend_x46_Canonical_x46_Ast_x46_decClassParam
vuna_gv_Vuna_x46_Compiler_x46_Frontend_x46_Canonical_x46_Ast_x46_decClassParam:
  mov rdi, rsi
  mov rsi, rdx
  jmp vuna_Vuna_x46_Compiler_x46_Frontend_x46_Canonical_x46_Ast_x46_decClassParam
.globl vuna_gv_Vuna_x46_Compiler_x46_Frontend_x46_Canonical_x46_Ast_x46_decClassMethod
vuna_gv_Vuna_x46_Compiler_x46_Frontend_x46_Canonical_x46_Ast_x46_decClassMethod:
  mov rdi, rsi
  mov rsi, rdx
  jmp vuna_Vuna_x46_Compiler_x46_Frontend_x46_Canonical_x46_Ast_x46_decClassMethod
.globl vuna_Vuna_x46_Compiler_x46_Frontend_x46_Canonical_x46_Ast_x46_decDecl
vuna_Vuna_x46_Compiler_x46_Frontend_x46_Canonical_x46_Ast_x46_decDecl:
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 3520
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-3376], 0
  mov qword ptr [rbp-3352], 0
  mov qword ptr [rbp-3304], 0
  mov qword ptr [rbp-3280], 0
  mov qword ptr [rbp-3232], 0
  mov qword ptr [rbp-3208], 0
  mov qword ptr [rbp-3040], 0
  mov qword ptr [rbp-3016], 0
  mov qword ptr [rbp-2960], 0
  mov qword ptr [rbp-2936], 0
  mov qword ptr [rbp-2888], 0
  mov qword ptr [rbp-2864], 0
  mov qword ptr [rbp-2808], 0
  mov qword ptr [rbp-2784], 0
  mov qword ptr [rbp-2584], 0
  mov qword ptr [rbp-2560], 0
  mov qword ptr [rbp-2512], 0
  mov qword ptr [rbp-2488], 0
  mov qword ptr [rbp-2440], 0
  mov qword ptr [rbp-2416], 0
  mov qword ptr [rbp-2360], 0
  mov qword ptr [rbp-2336], 0
  mov qword ptr [rbp-2280], 0
  mov qword ptr [rbp-2256], 0
  mov qword ptr [rbp-2200], 0
  mov qword ptr [rbp-2176], 0
  mov qword ptr [rbp-2024], 0
  mov qword ptr [rbp-2000], 0
  mov qword ptr [rbp-1952], 0
  mov qword ptr [rbp-1928], 0
  mov qword ptr [rbp-1880], 0
  mov qword ptr [rbp-1856], 0
  mov qword ptr [rbp-1704], 0
  mov qword ptr [rbp-1680], 0
  mov qword ptr [rbp-1632], 0
  mov qword ptr [rbp-1608], 0
  mov qword ptr [rbp-1560], 0
  mov qword ptr [rbp-1536], 0
  mov qword ptr [rbp-1384], 0
  mov qword ptr [rbp-1360], 0
  mov qword ptr [rbp-1312], 0
  mov qword ptr [rbp-1288], 0
  mov qword ptr [rbp-1240], 0
  mov qword ptr [rbp-1216], 0
  mov qword ptr [rbp-1080], 0
  mov qword ptr [rbp-1056], 0
  mov qword ptr [rbp-1008], 0
  mov qword ptr [rbp-984], 0
  mov qword ptr [rbp-736], 0
  mov qword ptr [rbp-712], 0
  mov qword ptr [rbp-664], 0
  mov qword ptr [rbp-640], 0
  mov qword ptr [rbp-592], 0
  mov qword ptr [rbp-568], 0
  mov qword ptr [rbp-520], 0
  mov qword ptr [rbp-496], 0
  mov qword ptr [rbp-448], 0
  mov qword ptr [rbp-424], 0
  mov qword ptr [rbp-368], 0
  mov qword ptr [rbp-344], 0
  mov qword ptr [rbp-288], 0
  mov qword ptr [rbp-264], 0
  mov qword ptr [rbp-216], 0
  mov qword ptr [rbp-192], 0
  mov qword ptr [rbp-136], 0
  mov qword ptr [rbp-112], 0
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-16], 0
  mov rbx, rdi
  mov qword ptr [rbp-24], rsi
  .L694:
  test rbx, rbx
  jg .L695
  .L694x:
  call rt_alloc16
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  mov qword ptr [rbp-32], 0
  jmp .L696
  .L695:
  mov rdi, rbx
  mov rsi, [rbp-24]
  mov qword ptr [rbp-24], 0
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Bytes_x46_decTag
  mov qword ptr [rbp-48], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-56], rax
  cmp qword ptr [rbp-56], 1
  jne .L697
  mov rdx, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-72], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-80], rax
  mov rdx, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-88], rax
  mov rax, [rbp-80]
  mov qword ptr [rbp-80], 0
  cmp rax, 7
  ja .L708
  lea r11, [rip + .L707]
  jmp qword ptr [r11+rax*8]
  .p2align 3
  .L707:
  .quad .L699
  .quad .L700
  .quad .L701
  .quad .L702
  .quad .L703
  .quad .L704
  .quad .L705
  .quad .L706
  .L699:
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-96], rax
  mov rax, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov qword ptr [rbp-104], rax
  mov rdi, [rbp-96]
  mov rsi, rax
  mov qword ptr [rbp-104], 0
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Bytes_x46_decStr
  mov qword ptr [rbp-120], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-128], rax
  cmp qword ptr [rbp-128], 1
  jne .L710
  mov rdx, [rbp-120]
  mov qword ptr [rbp-120], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-144], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-152], rax
  mov rdx, [rbp-144]
  mov qword ptr [rbp-144], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-160], rax
  lea rax, [rip + vuna_static_vuna_gv_Vuna_x46_Compiler_x46_Base_x46_Bytes_x46_decStr_2]
  mov qword ptr [rbp-168], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-176], rax
  mov rax, [rbp-160]
  mov qword ptr [rbp-160], 0
  mov qword ptr [rbp-184], rax
  mov rdi, [rbp-168]
  mov qword ptr [rbp-168], 0
  mov rsi, [rbp-176]
  mov rdx, rax
  mov qword ptr [rbp-184], 0
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Bytes_x46_decList
  mov qword ptr [rbp-200], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-208], rax
  cmp qword ptr [rbp-208], 1
  jne .L712
  mov rdx, [rbp-200]
  mov qword ptr [rbp-200], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-224], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-232], rax
  mov rdx, [rbp-224]
  mov qword ptr [rbp-224], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-240], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-248], rax
  mov rax, [rbp-240]
  mov qword ptr [rbp-240], 0
  mov qword ptr [rbp-256], rax
  mov rdi, [rbp-248]
  mov rsi, rax
  mov qword ptr [rbp-256], 0
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Canonical_x46_Ast_x46_decExpr
  mov qword ptr [rbp-272], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-280], rax
  cmp qword ptr [rbp-280], 1
  jne .L714
  mov rdx, [rbp-272]
  mov qword ptr [rbp-272], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-296], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-304], rax
  mov rdx, [rbp-296]
  mov qword ptr [rbp-296], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-312], rax
  lea rax, [rip + vuna_static_vuna_gv_Vuna_x46_Compiler_x46_Frontend_x46_Canonical_x46_Ast_x46_decCtor_2]
  mov qword ptr [rbp-320], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-328], rax
  mov rax, [rbp-312]
  mov qword ptr [rbp-312], 0
  mov qword ptr [rbp-336], rax
  mov rdi, [rbp-320]
  mov qword ptr [rbp-320], 0
  mov rsi, [rbp-328]
  mov rdx, rax
  mov qword ptr [rbp-336], 0
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Bytes_x46_decList
  mov qword ptr [rbp-352], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-360], rax
  cmp qword ptr [rbp-360], 1
  jne .L716
  mov rdx, [rbp-352]
  mov qword ptr [rbp-352], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-376], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-384], rax
  mov rdx, [rbp-376]
  mov qword ptr [rbp-376], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-392], rax
  lea rax, [rip + vuna_static_vuna_gv_Vuna_x46_Compiler_x46_Base_x46_Bytes_x46_decStr_2]
  mov qword ptr [rbp-400], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-408], rax
  mov rax, [rbp-392]
  mov qword ptr [rbp-392], 0
  mov qword ptr [rbp-416], rax
  mov rdi, [rbp-400]
  mov qword ptr [rbp-400], 0
  mov rsi, [rbp-408]
  mov rdx, rax
  mov qword ptr [rbp-416], 0
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Bytes_x46_decList
  mov qword ptr [rbp-432], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-440], rax
  cmp qword ptr [rbp-440], 1
  jne .L718
  mov rdx, [rbp-432]
  mov qword ptr [rbp-432], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-456], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-464], rax
  mov rdx, [rbp-456]
  mov qword ptr [rbp-456], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-472], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-480], rax
  mov rax, [rbp-472]
  mov qword ptr [rbp-472], 0
  mov qword ptr [rbp-488], rax
  mov rdi, [rbp-480]
  mov rsi, rax
  mov qword ptr [rbp-488], 0
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Bytes_x46_decBool
  mov qword ptr [rbp-504], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-512], rax
  cmp qword ptr [rbp-512], 1
  jne .L720
  mov rdx, [rbp-504]
  mov qword ptr [rbp-504], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-528], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-536], rax
  mov rdx, [rbp-528]
  mov qword ptr [rbp-528], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-544], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-552], rax
  mov rax, [rbp-544]
  mov qword ptr [rbp-544], 0
  mov qword ptr [rbp-560], rax
  mov rdi, [rbp-552]
  mov rsi, rax
  mov qword ptr [rbp-560], 0
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Canonical_x46_Ast_x46_decDataKind
  mov qword ptr [rbp-576], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-584], rax
  cmp qword ptr [rbp-584], 1
  jne .L722
  mov rdx, [rbp-576]
  mov qword ptr [rbp-576], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-600], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-608], rax
  mov rdx, [rbp-600]
  mov qword ptr [rbp-600], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-616], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-624], rax
  mov rax, [rbp-616]
  mov qword ptr [rbp-616], 0
  mov qword ptr [rbp-632], rax
  mov rdi, [rbp-624]
  mov rsi, rax
  mov qword ptr [rbp-632], 0
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Canonical_x46_Ast_x46_decDataStyle
  mov qword ptr [rbp-648], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-656], rax
  cmp qword ptr [rbp-656], 1
  jne .L724
  mov rdx, [rbp-648]
  mov qword ptr [rbp-648], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-672], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-680], rax
  mov rdx, [rbp-672]
  mov qword ptr [rbp-672], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-688], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-696], rax
  mov rax, [rbp-688]
  mov qword ptr [rbp-688], 0
  mov qword ptr [rbp-704], rax
  mov rdi, [rbp-696]
  mov rsi, rax
  mov qword ptr [rbp-704], 0
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Bytes_x46_decBool
  mov qword ptr [rbp-720], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-728], rax
  cmp qword ptr [rbp-728], 1
  jne .L726
  mov rdx, [rbp-720]
  mov qword ptr [rbp-720], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-744], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-752], rax
  mov rdx, [rbp-744]
  mov qword ptr [rbp-744], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-760], rax
  mov rax, [rbp-152]
  mov qword ptr [rbp-152], 0
  mov qword ptr [rbp-768], rax
  mov rax, [rbp-232]
  mov qword ptr [rbp-232], 0
  mov qword ptr [rbp-776], rax
  mov rax, [rbp-304]
  mov qword ptr [rbp-304], 0
  mov qword ptr [rbp-784], rax
  mov rax, [rbp-384]
  mov qword ptr [rbp-384], 0
  mov qword ptr [rbp-792], rax
  mov rax, [rbp-464]
  mov qword ptr [rbp-464], 0
  mov qword ptr [rbp-800], rax
  mov rax, [rbp-536]
  mov qword ptr [rbp-536], 0
  mov qword ptr [rbp-808], rax
  mov rax, [rbp-608]
  mov qword ptr [rbp-608], 0
  mov qword ptr [rbp-816], rax
  mov rax, [rbp-680]
  mov qword ptr [rbp-680], 0
  mov qword ptr [rbp-824], rax
  mov rax, [rbp-752]
  mov qword ptr [rbp-752], 0
  mov qword ptr [rbp-832], rax
  mov rax, [rip + rt_caf_Vuna_x46_Compiler_x46_Frontend_x46_Ast_x46_noNodeRef]
  mov qword ptr [rbp-840], rax
  mov rdi, 88
  call rt_alloc_fast
  mov qword ptr [rax+88], 0
  mov qword ptr [rax+96], 0
  mov qword ptr [rax+104], 0
  mov qword ptr [rax+112], 0
  mov qword ptr [rbp-848], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-768]
  mov qword ptr [rbp-768], 0
  mov rdx, [rbp-848]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-776]
  mov qword ptr [rbp-776], 0
  mov rdx, [rbp-848]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-784]
  mov qword ptr [rbp-784], 0
  mov rdx, [rbp-848]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-792]
  mov qword ptr [rbp-792], 0
  mov rdx, [rbp-848]
  mov qword ptr [rdx+32], rax
  mov rax, [rbp-800]
  mov qword ptr [rbp-800], 0
  mov rdx, [rbp-848]
  mov qword ptr [rdx+40], rax
  mov rax, [rbp-808]
  mov qword ptr [rbp-808], 0
  mov rdx, [rbp-848]
  mov qword ptr [rdx+48], rax
  mov rax, [rbp-816]
  mov qword ptr [rbp-816], 0
  mov rdx, [rbp-848]
  mov qword ptr [rdx+56], rax
  mov rax, [rbp-824]
  mov qword ptr [rbp-824], 0
  mov rdx, [rbp-848]
  mov qword ptr [rdx+64], rax
  mov rax, [rbp-832]
  mov qword ptr [rbp-832], 0
  mov rdx, [rbp-848]
  mov qword ptr [rdx+72], rax
  mov rax, [rbp-840]
  mov qword ptr [rbp-840], 0
  mov rdx, [rbp-848]
  mov qword ptr [rdx+80], rax
  mov rax, rdx
  mov qword ptr [rbp-848], 0
  mov qword ptr [rbp-856], rax
  mov rax, [rbp-760]
  mov qword ptr [rbp-760], 0
  mov qword ptr [rbp-864], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-872], rax
  mov rax, [rbp-856]
  mov qword ptr [rbp-856], 0
  mov rdx, [rbp-872]
  mov qword ptr [rdx], rax
  mov rax, [rbp-864]
  mov qword ptr [rbp-864], 0
  mov rdx, [rbp-872]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-872], 0
  mov qword ptr [rbp-880], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-888], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-880]
  mov qword ptr [rbp-880], 0
  mov rdx, [rbp-888]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-888], 0
  jmp .L727
  .L726:
  cmp qword ptr [rbp-728], 0
  jne .L728
  .L726x:
  call rt_alloc16
  mov qword ptr [rbp-896], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  mov qword ptr [rbp-896], 0
  jmp .L729
  .L728:
  call rt_trap_impossible
  .L729:
  .L727:
  jmp .L725
  .L724:
  cmp qword ptr [rbp-656], 0
  jne .L730
  .L724x:
  call rt_alloc16
  mov qword ptr [rbp-904], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  mov qword ptr [rbp-904], 0
  jmp .L731
  .L730:
  call rt_trap_impossible
  .L731:
  .L725:
  jmp .L723
  .L722:
  cmp qword ptr [rbp-584], 0
  jne .L732
  .L722x:
  call rt_alloc16
  mov qword ptr [rbp-912], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  mov qword ptr [rbp-912], 0
  jmp .L733
  .L732:
  call rt_trap_impossible
  .L733:
  .L723:
  jmp .L721
  .L720:
  cmp qword ptr [rbp-512], 0
  jne .L734
  .L720x:
  call rt_alloc16
  mov qword ptr [rbp-920], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  mov qword ptr [rbp-920], 0
  jmp .L735
  .L734:
  call rt_trap_impossible
  .L735:
  .L721:
  jmp .L719
  .L718:
  cmp qword ptr [rbp-440], 0
  jne .L736
  .L718x:
  call rt_alloc16
  mov qword ptr [rbp-928], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  mov qword ptr [rbp-928], 0
  jmp .L737
  .L736:
  call rt_trap_impossible
  .L737:
  .L719:
  jmp .L717
  .L716:
  cmp qword ptr [rbp-360], 0
  jne .L738
  .L716x:
  call rt_alloc16
  mov qword ptr [rbp-936], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  mov qword ptr [rbp-936], 0
  jmp .L739
  .L738:
  call rt_trap_impossible
  .L739:
  .L717:
  jmp .L715
  .L714:
  cmp qword ptr [rbp-280], 0
  jne .L740
  .L714x:
  call rt_alloc16
  mov qword ptr [rbp-944], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  mov qword ptr [rbp-944], 0
  jmp .L741
  .L740:
  call rt_trap_impossible
  .L741:
  .L715:
  jmp .L713
  .L712:
  cmp qword ptr [rbp-208], 0
  jne .L742
  .L712x:
  call rt_alloc16
  mov qword ptr [rbp-952], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  mov qword ptr [rbp-952], 0
  jmp .L743
  .L742:
  call rt_trap_impossible
  .L743:
  .L713:
  jmp .L711
  .L710:
  cmp qword ptr [rbp-128], 0
  jne .L744
  .L710x:
  call rt_alloc16
  mov qword ptr [rbp-960], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  mov qword ptr [rbp-960], 0
  jmp .L745
  .L744:
  call rt_trap_impossible
  .L745:
  .L711:
  jmp .L709
  .L700:
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-968], rax
  mov rax, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov qword ptr [rbp-976], rax
  mov rdi, [rbp-968]
  mov rsi, rax
  mov qword ptr [rbp-976], 0
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Bytes_x46_decStr
  mov qword ptr [rbp-992], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-1000], rax
  cmp qword ptr [rbp-1000], 1
  jne .L746
  mov rdx, [rbp-992]
  mov qword ptr [rbp-992], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-1016], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-1024], rax
  mov rdx, [rbp-1016]
  mov qword ptr [rbp-1016], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-1032], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-1040], rax
  mov rax, [rbp-1032]
  mov qword ptr [rbp-1032], 0
  mov qword ptr [rbp-1048], rax
  mov rdi, [rbp-1040]
  mov rsi, rax
  mov qword ptr [rbp-1048], 0
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Canonical_x46_Ast_x46_decExpr
  mov qword ptr [rbp-1064], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-1072], rax
  cmp qword ptr [rbp-1072], 1
  jne .L748
  mov rdx, [rbp-1064]
  mov qword ptr [rbp-1064], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-1088], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-1096], rax
  mov rdx, [rbp-1088]
  mov qword ptr [rbp-1088], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-1104], rax
  mov rax, [rbp-1024]
  mov qword ptr [rbp-1024], 0
  mov qword ptr [rbp-1112], rax
  mov rax, [rbp-1096]
  mov qword ptr [rbp-1096], 0
  mov qword ptr [rbp-1120], rax
  mov rax, [rip + rt_caf_Vuna_x46_Compiler_x46_Frontend_x46_Ast_x46_noNodeRef]
  mov qword ptr [rbp-1128], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-1136], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1112]
  mov qword ptr [rbp-1112], 0
  mov rdx, [rbp-1136]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1120]
  mov qword ptr [rbp-1120], 0
  mov rdx, [rbp-1136]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-1128]
  mov qword ptr [rbp-1128], 0
  mov rdx, [rbp-1136]
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  mov qword ptr [rbp-1136], 0
  mov qword ptr [rbp-1144], rax
  mov rax, [rbp-1104]
  mov qword ptr [rbp-1104], 0
  mov qword ptr [rbp-1152], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1160], rax
  mov rax, [rbp-1144]
  mov qword ptr [rbp-1144], 0
  mov rdx, [rbp-1160]
  mov qword ptr [rdx], rax
  mov rax, [rbp-1152]
  mov qword ptr [rbp-1152], 0
  mov rdx, [rbp-1160]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-1160], 0
  mov qword ptr [rbp-1168], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1176], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1168]
  mov qword ptr [rbp-1168], 0
  mov rdx, [rbp-1176]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-1176], 0
  jmp .L749
  .L748:
  cmp qword ptr [rbp-1072], 0
  jne .L750
  .L748x:
  call rt_alloc16
  mov qword ptr [rbp-1184], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  mov qword ptr [rbp-1184], 0
  jmp .L751
  .L750:
  call rt_trap_impossible
  .L751:
  .L749:
  jmp .L747
  .L746:
  cmp qword ptr [rbp-1000], 0
  jne .L752
  .L746x:
  call rt_alloc16
  mov qword ptr [rbp-1192], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  mov qword ptr [rbp-1192], 0
  jmp .L753
  .L752:
  call rt_trap_impossible
  .L753:
  .L747:
  jmp .L709
  .L701:
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-1200], rax
  mov rax, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov qword ptr [rbp-1208], rax
  mov rdi, [rbp-1200]
  mov rsi, rax
  mov qword ptr [rbp-1208], 0
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Bytes_x46_decStr
  mov qword ptr [rbp-1224], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-1232], rax
  cmp qword ptr [rbp-1232], 1
  jne .L754
  mov rdx, [rbp-1224]
  mov qword ptr [rbp-1224], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-1248], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-1256], rax
  mov rdx, [rbp-1248]
  mov qword ptr [rbp-1248], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-1264], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-1272], rax
  mov rax, [rbp-1264]
  mov qword ptr [rbp-1264], 0
  mov qword ptr [rbp-1280], rax
  mov rdi, [rbp-1272]
  mov rsi, rax
  mov qword ptr [rbp-1280], 0
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Bytes_x46_decStr
  mov qword ptr [rbp-1296], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-1304], rax
  cmp qword ptr [rbp-1304], 1
  jne .L756
  mov rdx, [rbp-1296]
  mov qword ptr [rbp-1296], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-1320], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-1328], rax
  mov rdx, [rbp-1320]
  mov qword ptr [rbp-1320], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-1336], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-1344], rax
  mov rax, [rbp-1336]
  mov qword ptr [rbp-1336], 0
  mov qword ptr [rbp-1352], rax
  mov rdi, [rbp-1344]
  mov rsi, rax
  mov qword ptr [rbp-1352], 0
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Canonical_x46_Ast_x46_decExpr
  mov qword ptr [rbp-1368], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-1376], rax
  cmp qword ptr [rbp-1376], 1
  jne .L758
  mov rdx, [rbp-1368]
  mov qword ptr [rbp-1368], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-1392], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-1400], rax
  mov rdx, [rbp-1392]
  mov qword ptr [rbp-1392], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-1408], rax
  mov rax, [rbp-1256]
  mov qword ptr [rbp-1256], 0
  mov qword ptr [rbp-1416], rax
  mov rax, [rbp-1328]
  mov qword ptr [rbp-1328], 0
  mov qword ptr [rbp-1424], rax
  mov rax, [rbp-1400]
  mov qword ptr [rbp-1400], 0
  mov qword ptr [rbp-1432], rax
  mov rax, [rip + rt_caf_Vuna_x46_Compiler_x46_Frontend_x46_Ast_x46_noNodeRef]
  mov qword ptr [rbp-1440], rax
  mov rdi, 40
  call rt_alloc_fast
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-1448], rax
  mov rdx, rax
  mov qword ptr [rdx], 2
  mov rax, [rbp-1416]
  mov qword ptr [rbp-1416], 0
  mov rdx, [rbp-1448]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1424]
  mov qword ptr [rbp-1424], 0
  mov rdx, [rbp-1448]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-1432]
  mov qword ptr [rbp-1432], 0
  mov rdx, [rbp-1448]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-1440]
  mov qword ptr [rbp-1440], 0
  mov rdx, [rbp-1448]
  mov qword ptr [rdx+32], rax
  mov rax, rdx
  mov qword ptr [rbp-1448], 0
  mov qword ptr [rbp-1456], rax
  mov rax, [rbp-1408]
  mov qword ptr [rbp-1408], 0
  mov qword ptr [rbp-1464], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1472], rax
  mov rax, [rbp-1456]
  mov qword ptr [rbp-1456], 0
  mov rdx, [rbp-1472]
  mov qword ptr [rdx], rax
  mov rax, [rbp-1464]
  mov qword ptr [rbp-1464], 0
  mov rdx, [rbp-1472]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-1472], 0
  mov qword ptr [rbp-1480], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1488], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1480]
  mov qword ptr [rbp-1480], 0
  mov rdx, [rbp-1488]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-1488], 0
  jmp .L759
  .L758:
  cmp qword ptr [rbp-1376], 0
  jne .L760
  .L758x:
  call rt_alloc16
  mov qword ptr [rbp-1496], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  mov qword ptr [rbp-1496], 0
  jmp .L761
  .L760:
  call rt_trap_impossible
  .L761:
  .L759:
  jmp .L757
  .L756:
  cmp qword ptr [rbp-1304], 0
  jne .L762
  .L756x:
  call rt_alloc16
  mov qword ptr [rbp-1504], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  mov qword ptr [rbp-1504], 0
  jmp .L763
  .L762:
  call rt_trap_impossible
  .L763:
  .L757:
  jmp .L755
  .L754:
  cmp qword ptr [rbp-1232], 0
  jne .L764
  .L754x:
  call rt_alloc16
  mov qword ptr [rbp-1512], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  mov qword ptr [rbp-1512], 0
  jmp .L765
  .L764:
  call rt_trap_impossible
  .L765:
  .L755:
  jmp .L709
  .L702:
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-1520], rax
  mov rax, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov qword ptr [rbp-1528], rax
  mov rdi, [rbp-1520]
  mov rsi, rax
  mov qword ptr [rbp-1528], 0
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Bytes_x46_decStr
  mov qword ptr [rbp-1544], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-1552], rax
  cmp qword ptr [rbp-1552], 1
  jne .L766
  mov rdx, [rbp-1544]
  mov qword ptr [rbp-1544], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-1568], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-1576], rax
  mov rdx, [rbp-1568]
  mov qword ptr [rbp-1568], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-1584], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-1592], rax
  mov rax, [rbp-1584]
  mov qword ptr [rbp-1584], 0
  mov qword ptr [rbp-1600], rax
  mov rdi, [rbp-1592]
  mov rsi, rax
  mov qword ptr [rbp-1600], 0
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Canonical_x46_Ast_x46_decExprList
  mov qword ptr [rbp-1616], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-1624], rax
  cmp qword ptr [rbp-1624], 1
  jne .L768
  mov rdx, [rbp-1616]
  mov qword ptr [rbp-1616], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-1640], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-1648], rax
  mov rdx, [rbp-1640]
  mov qword ptr [rbp-1640], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-1656], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-1664], rax
  mov rax, [rbp-1656]
  mov qword ptr [rbp-1656], 0
  mov qword ptr [rbp-1672], rax
  mov rdi, [rbp-1664]
  mov rsi, rax
  mov qword ptr [rbp-1672], 0
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Canonical_x46_Ast_x46_decExpr
  mov qword ptr [rbp-1688], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-1696], rax
  cmp qword ptr [rbp-1696], 1
  jne .L770
  mov rdx, [rbp-1688]
  mov qword ptr [rbp-1688], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-1712], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-1720], rax
  mov rdx, [rbp-1712]
  mov qword ptr [rbp-1712], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-1728], rax
  mov rax, [rbp-1576]
  mov qword ptr [rbp-1576], 0
  mov qword ptr [rbp-1736], rax
  mov rax, [rbp-1648]
  mov qword ptr [rbp-1648], 0
  mov qword ptr [rbp-1744], rax
  mov rax, [rbp-1720]
  mov qword ptr [rbp-1720], 0
  mov qword ptr [rbp-1752], rax
  mov rax, [rip + rt_caf_Vuna_x46_Compiler_x46_Frontend_x46_Ast_x46_noNodeRef]
  mov qword ptr [rbp-1760], rax
  mov rdi, 40
  call rt_alloc_fast
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-1768], rax
  mov rdx, rax
  mov qword ptr [rdx], 3
  mov rax, [rbp-1736]
  mov qword ptr [rbp-1736], 0
  mov rdx, [rbp-1768]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1744]
  mov qword ptr [rbp-1744], 0
  mov rdx, [rbp-1768]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-1752]
  mov qword ptr [rbp-1752], 0
  mov rdx, [rbp-1768]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-1760]
  mov qword ptr [rbp-1760], 0
  mov rdx, [rbp-1768]
  mov qword ptr [rdx+32], rax
  mov rax, rdx
  mov qword ptr [rbp-1768], 0
  mov qword ptr [rbp-1776], rax
  mov rax, [rbp-1728]
  mov qword ptr [rbp-1728], 0
  mov qword ptr [rbp-1784], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1792], rax
  mov rax, [rbp-1776]
  mov qword ptr [rbp-1776], 0
  mov rdx, [rbp-1792]
  mov qword ptr [rdx], rax
  mov rax, [rbp-1784]
  mov qword ptr [rbp-1784], 0
  mov rdx, [rbp-1792]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-1792], 0
  mov qword ptr [rbp-1800], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1808], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1800]
  mov qword ptr [rbp-1800], 0
  mov rdx, [rbp-1808]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-1808], 0
  jmp .L771
  .L770:
  cmp qword ptr [rbp-1696], 0
  jne .L772
  .L770x:
  call rt_alloc16
  mov qword ptr [rbp-1816], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  mov qword ptr [rbp-1816], 0
  jmp .L773
  .L772:
  call rt_trap_impossible
  .L773:
  .L771:
  jmp .L769
  .L768:
  cmp qword ptr [rbp-1624], 0
  jne .L774
  .L768x:
  call rt_alloc16
  mov qword ptr [rbp-1824], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  mov qword ptr [rbp-1824], 0
  jmp .L775
  .L774:
  call rt_trap_impossible
  .L775:
  .L769:
  jmp .L767
  .L766:
  cmp qword ptr [rbp-1552], 0
  jne .L776
  .L766x:
  call rt_alloc16
  mov qword ptr [rbp-1832], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  mov qword ptr [rbp-1832], 0
  jmp .L777
  .L776:
  call rt_trap_impossible
  .L777:
  .L767:
  jmp .L709
  .L703:
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-1840], rax
  mov rax, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov qword ptr [rbp-1848], rax
  mov rdi, [rbp-1840]
  mov rsi, rax
  mov qword ptr [rbp-1848], 0
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Bytes_x46_decStr
  mov qword ptr [rbp-1864], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-1872], rax
  cmp qword ptr [rbp-1872], 1
  jne .L778
  mov rdx, [rbp-1864]
  mov qword ptr [rbp-1864], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-1888], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-1896], rax
  mov rdx, [rbp-1888]
  mov qword ptr [rbp-1888], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-1904], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-1912], rax
  mov rax, [rbp-1904]
  mov qword ptr [rbp-1904], 0
  mov qword ptr [rbp-1920], rax
  mov rdi, [rbp-1912]
  mov rsi, rax
  mov qword ptr [rbp-1920], 0
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Canonical_x46_Ast_x46_decPatList
  mov qword ptr [rbp-1936], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-1944], rax
  cmp qword ptr [rbp-1944], 1
  jne .L780
  mov rdx, [rbp-1936]
  mov qword ptr [rbp-1936], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-1960], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-1968], rax
  mov rdx, [rbp-1960]
  mov qword ptr [rbp-1960], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-1976], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-1984], rax
  mov rax, [rbp-1976]
  mov qword ptr [rbp-1976], 0
  mov qword ptr [rbp-1992], rax
  mov rdi, [rbp-1984]
  mov rsi, rax
  mov qword ptr [rbp-1992], 0
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Canonical_x46_Ast_x46_decExpr
  mov qword ptr [rbp-2008], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-2016], rax
  cmp qword ptr [rbp-2016], 1
  jne .L782
  mov rdx, [rbp-2008]
  mov qword ptr [rbp-2008], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-2032], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-2040], rax
  mov rdx, [rbp-2032]
  mov qword ptr [rbp-2032], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-2048], rax
  mov rax, [rbp-1896]
  mov qword ptr [rbp-1896], 0
  mov qword ptr [rbp-2056], rax
  mov rax, [rbp-1968]
  mov qword ptr [rbp-1968], 0
  mov qword ptr [rbp-2064], rax
  mov rax, [rbp-2040]
  mov qword ptr [rbp-2040], 0
  mov qword ptr [rbp-2072], rax
  mov rax, [rip + rt_caf_Vuna_x46_Compiler_x46_Frontend_x46_Ast_x46_noNodeRef]
  mov qword ptr [rbp-2080], rax
  mov rdi, 40
  call rt_alloc_fast
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-2088], rax
  mov rdx, rax
  mov qword ptr [rdx], 4
  mov rax, [rbp-2056]
  mov qword ptr [rbp-2056], 0
  mov rdx, [rbp-2088]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-2064]
  mov qword ptr [rbp-2064], 0
  mov rdx, [rbp-2088]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-2072]
  mov qword ptr [rbp-2072], 0
  mov rdx, [rbp-2088]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-2080]
  mov qword ptr [rbp-2080], 0
  mov rdx, [rbp-2088]
  mov qword ptr [rdx+32], rax
  mov rax, rdx
  mov qword ptr [rbp-2088], 0
  mov qword ptr [rbp-2096], rax
  mov rax, [rbp-2048]
  mov qword ptr [rbp-2048], 0
  mov qword ptr [rbp-2104], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-2112], rax
  mov rax, [rbp-2096]
  mov qword ptr [rbp-2096], 0
  mov rdx, [rbp-2112]
  mov qword ptr [rdx], rax
  mov rax, [rbp-2104]
  mov qword ptr [rbp-2104], 0
  mov rdx, [rbp-2112]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-2112], 0
  mov qword ptr [rbp-2120], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-2128], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-2120]
  mov qword ptr [rbp-2120], 0
  mov rdx, [rbp-2128]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-2128], 0
  jmp .L783
  .L782:
  cmp qword ptr [rbp-2016], 0
  jne .L784
  .L782x:
  call rt_alloc16
  mov qword ptr [rbp-2136], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  mov qword ptr [rbp-2136], 0
  jmp .L785
  .L784:
  call rt_trap_impossible
  .L785:
  .L783:
  jmp .L781
  .L780:
  cmp qword ptr [rbp-1944], 0
  jne .L786
  .L780x:
  call rt_alloc16
  mov qword ptr [rbp-2144], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  mov qword ptr [rbp-2144], 0
  jmp .L787
  .L786:
  call rt_trap_impossible
  .L787:
  .L781:
  jmp .L779
  .L778:
  cmp qword ptr [rbp-1872], 0
  jne .L788
  .L778x:
  call rt_alloc16
  mov qword ptr [rbp-2152], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  mov qword ptr [rbp-2152], 0
  jmp .L789
  .L788:
  call rt_trap_impossible
  .L789:
  .L779:
  jmp .L709
  .L704:
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-2160], rax
  mov rax, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov qword ptr [rbp-2168], rax
  mov rdi, [rbp-2160]
  mov rsi, rax
  mov qword ptr [rbp-2168], 0
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Bytes_x46_decStr
  mov qword ptr [rbp-2184], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-2192], rax
  cmp qword ptr [rbp-2192], 1
  jne .L790
  mov rdx, [rbp-2184]
  mov qword ptr [rbp-2184], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-2208], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-2216], rax
  mov rdx, [rbp-2208]
  mov qword ptr [rbp-2208], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-2224], rax
  lea rax, [rip + vuna_static_vuna_gv_Vuna_x46_Compiler_x46_Base_x46_Bytes_x46_decStr_2]
  mov qword ptr [rbp-2232], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-2240], rax
  mov rax, [rbp-2224]
  mov qword ptr [rbp-2224], 0
  mov qword ptr [rbp-2248], rax
  mov rdi, [rbp-2232]
  mov qword ptr [rbp-2232], 0
  mov rsi, [rbp-2240]
  mov rdx, rax
  mov qword ptr [rbp-2248], 0
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Bytes_x46_decList
  mov qword ptr [rbp-2264], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-2272], rax
  cmp qword ptr [rbp-2272], 1
  jne .L792
  mov rdx, [rbp-2264]
  mov qword ptr [rbp-2264], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-2288], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-2296], rax
  mov rdx, [rbp-2288]
  mov qword ptr [rbp-2288], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-2304], rax
  lea rax, [rip + vuna_static_vuna_gv_Vuna_x46_Compiler_x46_Frontend_x46_Canonical_x46_Ast_x46_decField_2]
  mov qword ptr [rbp-2312], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-2320], rax
  mov rax, [rbp-2304]
  mov qword ptr [rbp-2304], 0
  mov qword ptr [rbp-2328], rax
  mov rdi, [rbp-2312]
  mov qword ptr [rbp-2312], 0
  mov rsi, [rbp-2320]
  mov rdx, rax
  mov qword ptr [rbp-2328], 0
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Bytes_x46_decList
  mov qword ptr [rbp-2344], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-2352], rax
  cmp qword ptr [rbp-2352], 1
  jne .L794
  mov rdx, [rbp-2344]
  mov qword ptr [rbp-2344], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-2368], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-2376], rax
  mov rdx, [rbp-2368]
  mov qword ptr [rbp-2368], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-2384], rax
  lea rax, [rip + vuna_static_vuna_gv_Vuna_x46_Compiler_x46_Base_x46_Bytes_x46_decStr_2]
  mov qword ptr [rbp-2392], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-2400], rax
  mov rax, [rbp-2384]
  mov qword ptr [rbp-2384], 0
  mov qword ptr [rbp-2408], rax
  mov rdi, [rbp-2392]
  mov qword ptr [rbp-2392], 0
  mov rsi, [rbp-2400]
  mov rdx, rax
  mov qword ptr [rbp-2408], 0
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Bytes_x46_decList
  mov qword ptr [rbp-2424], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-2432], rax
  cmp qword ptr [rbp-2432], 1
  jne .L796
  mov rdx, [rbp-2424]
  mov qword ptr [rbp-2424], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-2448], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-2456], rax
  mov rdx, [rbp-2448]
  mov qword ptr [rbp-2448], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-2464], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-2472], rax
  mov rax, [rbp-2464]
  mov qword ptr [rbp-2464], 0
  mov qword ptr [rbp-2480], rax
  mov rdi, [rbp-2472]
  mov rsi, rax
  mov qword ptr [rbp-2480], 0
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Bytes_x46_decBool
  mov qword ptr [rbp-2496], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-2504], rax
  cmp qword ptr [rbp-2504], 1
  jne .L798
  mov rdx, [rbp-2496]
  mov qword ptr [rbp-2496], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-2520], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-2528], rax
  mov rdx, [rbp-2520]
  mov qword ptr [rbp-2520], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-2536], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-2544], rax
  mov rax, [rbp-2536]
  mov qword ptr [rbp-2536], 0
  mov qword ptr [rbp-2552], rax
  mov rdi, [rbp-2544]
  mov rsi, rax
  mov qword ptr [rbp-2552], 0
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Bytes_x46_decBool
  mov qword ptr [rbp-2568], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-2576], rax
  cmp qword ptr [rbp-2576], 1
  jne .L800
  mov rdx, [rbp-2568]
  mov qword ptr [rbp-2568], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-2592], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-2600], rax
  mov rdx, [rbp-2592]
  mov qword ptr [rbp-2592], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-2608], rax
  mov rax, [rbp-2216]
  mov qword ptr [rbp-2216], 0
  mov qword ptr [rbp-2616], rax
  mov rax, [rbp-2296]
  mov qword ptr [rbp-2296], 0
  mov qword ptr [rbp-2624], rax
  mov rax, [rbp-2376]
  mov qword ptr [rbp-2376], 0
  mov qword ptr [rbp-2632], rax
  mov rax, [rbp-2456]
  mov qword ptr [rbp-2456], 0
  mov qword ptr [rbp-2640], rax
  mov rax, [rbp-2528]
  mov qword ptr [rbp-2528], 0
  mov qword ptr [rbp-2648], rax
  mov rax, [rbp-2600]
  mov qword ptr [rbp-2600], 0
  mov qword ptr [rbp-2656], rax
  mov rax, [rip + rt_caf_Vuna_x46_Compiler_x46_Frontend_x46_Ast_x46_noNodeRef]
  mov qword ptr [rbp-2664], rax
  mov rdi, 64
  call rt_alloc_fast
  mov qword ptr [rax+64], 0
  mov qword ptr [rax+72], 0
  mov qword ptr [rax+80], 0
  mov qword ptr [rax+88], 0
  mov qword ptr [rax+96], 0
  mov qword ptr [rax+104], 0
  mov qword ptr [rax+112], 0
  mov qword ptr [rbp-2672], rax
  mov rdx, rax
  mov qword ptr [rdx], 5
  mov rax, [rbp-2616]
  mov qword ptr [rbp-2616], 0
  mov rdx, [rbp-2672]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-2624]
  mov qword ptr [rbp-2624], 0
  mov rdx, [rbp-2672]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-2632]
  mov qword ptr [rbp-2632], 0
  mov rdx, [rbp-2672]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-2640]
  mov qword ptr [rbp-2640], 0
  mov rdx, [rbp-2672]
  mov qword ptr [rdx+32], rax
  mov rax, [rbp-2648]
  mov qword ptr [rbp-2648], 0
  mov rdx, [rbp-2672]
  mov qword ptr [rdx+40], rax
  mov rax, [rbp-2656]
  mov qword ptr [rbp-2656], 0
  mov rdx, [rbp-2672]
  mov qword ptr [rdx+48], rax
  mov rax, [rbp-2664]
  mov qword ptr [rbp-2664], 0
  mov rdx, [rbp-2672]
  mov qword ptr [rdx+56], rax
  mov rax, rdx
  mov qword ptr [rbp-2672], 0
  mov qword ptr [rbp-2680], rax
  mov rax, [rbp-2608]
  mov qword ptr [rbp-2608], 0
  mov qword ptr [rbp-2688], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-2696], rax
  mov rax, [rbp-2680]
  mov qword ptr [rbp-2680], 0
  mov rdx, [rbp-2696]
  mov qword ptr [rdx], rax
  mov rax, [rbp-2688]
  mov qword ptr [rbp-2688], 0
  mov rdx, [rbp-2696]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-2696], 0
  mov qword ptr [rbp-2704], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-2712], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-2704]
  mov qword ptr [rbp-2704], 0
  mov rdx, [rbp-2712]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-2712], 0
  jmp .L801
  .L800:
  cmp qword ptr [rbp-2576], 0
  jne .L802
  .L800x:
  call rt_alloc16
  mov qword ptr [rbp-2720], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  mov qword ptr [rbp-2720], 0
  jmp .L803
  .L802:
  call rt_trap_impossible
  .L803:
  .L801:
  jmp .L799
  .L798:
  cmp qword ptr [rbp-2504], 0
  jne .L804
  .L798x:
  call rt_alloc16
  mov qword ptr [rbp-2728], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  mov qword ptr [rbp-2728], 0
  jmp .L805
  .L804:
  call rt_trap_impossible
  .L805:
  .L799:
  jmp .L797
  .L796:
  cmp qword ptr [rbp-2432], 0
  jne .L806
  .L796x:
  call rt_alloc16
  mov qword ptr [rbp-2736], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  mov qword ptr [rbp-2736], 0
  jmp .L807
  .L806:
  call rt_trap_impossible
  .L807:
  .L797:
  jmp .L795
  .L794:
  cmp qword ptr [rbp-2352], 0
  jne .L808
  .L794x:
  call rt_alloc16
  mov qword ptr [rbp-2744], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  mov qword ptr [rbp-2744], 0
  jmp .L809
  .L808:
  call rt_trap_impossible
  .L809:
  .L795:
  jmp .L793
  .L792:
  cmp qword ptr [rbp-2272], 0
  jne .L810
  .L792x:
  call rt_alloc16
  mov qword ptr [rbp-2752], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  mov qword ptr [rbp-2752], 0
  jmp .L811
  .L810:
  call rt_trap_impossible
  .L811:
  .L793:
  jmp .L791
  .L790:
  cmp qword ptr [rbp-2192], 0
  jne .L812
  .L790x:
  call rt_alloc16
  mov qword ptr [rbp-2760], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  mov qword ptr [rbp-2760], 0
  jmp .L813
  .L812:
  call rt_trap_impossible
  .L813:
  .L791:
  jmp .L709
  .L705:
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-2768], rax
  mov rax, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov qword ptr [rbp-2776], rax
  mov rdi, [rbp-2768]
  mov rsi, rax
  mov qword ptr [rbp-2776], 0
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Bytes_x46_decStr
  mov qword ptr [rbp-2792], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-2800], rax
  cmp qword ptr [rbp-2800], 1
  jne .L814
  mov rdx, [rbp-2792]
  mov qword ptr [rbp-2792], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-2816], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-2824], rax
  mov rdx, [rbp-2816]
  mov qword ptr [rbp-2816], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-2832], rax
  lea rax, [rip + vuna_static_vuna_gv_Vuna_x46_Compiler_x46_Frontend_x46_Canonical_x46_Ast_x46_decClassParam_2]
  mov qword ptr [rbp-2840], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-2848], rax
  mov rax, [rbp-2832]
  mov qword ptr [rbp-2832], 0
  mov qword ptr [rbp-2856], rax
  mov rdi, [rbp-2840]
  mov qword ptr [rbp-2840], 0
  mov rsi, [rbp-2848]
  mov rdx, rax
  mov qword ptr [rbp-2856], 0
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Bytes_x46_decList
  mov qword ptr [rbp-2872], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-2880], rax
  cmp qword ptr [rbp-2880], 1
  jne .L816
  mov rdx, [rbp-2872]
  mov qword ptr [rbp-2872], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-2896], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-2904], rax
  mov rdx, [rbp-2896]
  mov qword ptr [rbp-2896], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-2912], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-2920], rax
  mov rax, [rbp-2912]
  mov qword ptr [rbp-2912], 0
  mov qword ptr [rbp-2928], rax
  mov rdi, [rbp-2920]
  mov rsi, rax
  mov qword ptr [rbp-2928], 0
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Canonical_x46_Ast_x46_decExprList
  mov qword ptr [rbp-2944], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-2952], rax
  cmp qword ptr [rbp-2952], 1
  jne .L818
  mov rdx, [rbp-2944]
  mov qword ptr [rbp-2944], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-2968], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-2976], rax
  mov rdx, [rbp-2968]
  mov qword ptr [rbp-2968], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-2984], rax
  lea rax, [rip + vuna_static_vuna_gv_Vuna_x46_Compiler_x46_Frontend_x46_Canonical_x46_Ast_x46_decClassMethod_2]
  mov qword ptr [rbp-2992], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-3000], rax
  mov rax, [rbp-2984]
  mov qword ptr [rbp-2984], 0
  mov qword ptr [rbp-3008], rax
  mov rdi, [rbp-2992]
  mov qword ptr [rbp-2992], 0
  mov rsi, [rbp-3000]
  mov rdx, rax
  mov qword ptr [rbp-3008], 0
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Bytes_x46_decList
  mov qword ptr [rbp-3024], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-3032], rax
  cmp qword ptr [rbp-3032], 1
  jne .L820
  mov rdx, [rbp-3024]
  mov qword ptr [rbp-3024], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-3048], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-3056], rax
  mov rdx, [rbp-3048]
  mov qword ptr [rbp-3048], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-3064], rax
  mov rax, [rbp-2824]
  mov qword ptr [rbp-2824], 0
  mov qword ptr [rbp-3072], rax
  mov rax, [rbp-2904]
  mov qword ptr [rbp-2904], 0
  mov qword ptr [rbp-3080], rax
  mov rax, [rbp-2976]
  mov qword ptr [rbp-2976], 0
  mov qword ptr [rbp-3088], rax
  mov rax, [rbp-3056]
  mov qword ptr [rbp-3056], 0
  mov qword ptr [rbp-3096], rax
  mov rax, [rip + rt_caf_Vuna_x46_Compiler_x46_Frontend_x46_Ast_x46_noNodeRef]
  mov qword ptr [rbp-3104], rax
  mov rdi, 48
  call rt_alloc_fast
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-3112], rax
  mov rdx, rax
  mov qword ptr [rdx], 6
  mov rax, [rbp-3072]
  mov qword ptr [rbp-3072], 0
  mov rdx, [rbp-3112]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-3080]
  mov qword ptr [rbp-3080], 0
  mov rdx, [rbp-3112]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-3088]
  mov qword ptr [rbp-3088], 0
  mov rdx, [rbp-3112]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-3096]
  mov qword ptr [rbp-3096], 0
  mov rdx, [rbp-3112]
  mov qword ptr [rdx+32], rax
  mov rax, [rbp-3104]
  mov qword ptr [rbp-3104], 0
  mov rdx, [rbp-3112]
  mov qword ptr [rdx+40], rax
  mov rax, rdx
  mov qword ptr [rbp-3112], 0
  mov qword ptr [rbp-3120], rax
  mov rax, [rbp-3064]
  mov qword ptr [rbp-3064], 0
  mov qword ptr [rbp-3128], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-3136], rax
  mov rax, [rbp-3120]
  mov qword ptr [rbp-3120], 0
  mov rdx, [rbp-3136]
  mov qword ptr [rdx], rax
  mov rax, [rbp-3128]
  mov qword ptr [rbp-3128], 0
  mov rdx, [rbp-3136]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-3136], 0
  mov qword ptr [rbp-3144], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-3152], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-3144]
  mov qword ptr [rbp-3144], 0
  mov rdx, [rbp-3152]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-3152], 0
  jmp .L821
  .L820:
  cmp qword ptr [rbp-3032], 0
  jne .L822
  .L820x:
  call rt_alloc16
  mov qword ptr [rbp-3160], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  mov qword ptr [rbp-3160], 0
  jmp .L823
  .L822:
  call rt_trap_impossible
  .L823:
  .L821:
  jmp .L819
  .L818:
  cmp qword ptr [rbp-2952], 0
  jne .L824
  .L818x:
  call rt_alloc16
  mov qword ptr [rbp-3168], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  mov qword ptr [rbp-3168], 0
  jmp .L825
  .L824:
  call rt_trap_impossible
  .L825:
  .L819:
  jmp .L817
  .L816:
  cmp qword ptr [rbp-2880], 0
  jne .L826
  .L816x:
  call rt_alloc16
  mov qword ptr [rbp-3176], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  mov qword ptr [rbp-3176], 0
  jmp .L827
  .L826:
  call rt_trap_impossible
  .L827:
  .L817:
  jmp .L815
  .L814:
  cmp qword ptr [rbp-2800], 0
  jne .L828
  .L814x:
  call rt_alloc16
  mov qword ptr [rbp-3184], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  mov qword ptr [rbp-3184], 0
  jmp .L829
  .L828:
  call rt_trap_impossible
  .L829:
  .L815:
  jmp .L709
  .L706:
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-3192], rax
  mov rax, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov qword ptr [rbp-3200], rax
  mov rdi, [rbp-3192]
  mov rsi, rax
  mov qword ptr [rbp-3200], 0
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Canonical_x46_Ast_x46_decExprList
  mov qword ptr [rbp-3216], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-3224], rax
  cmp qword ptr [rbp-3224], 1
  jne .L830
  mov rdx, [rbp-3216]
  mov qword ptr [rbp-3216], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-3240], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-3248], rax
  mov rdx, [rbp-3240]
  mov qword ptr [rbp-3240], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-3256], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-3264], rax
  mov rax, [rbp-3256]
  mov qword ptr [rbp-3256], 0
  mov qword ptr [rbp-3272], rax
  mov rdi, [rbp-3264]
  mov rsi, rax
  mov qword ptr [rbp-3272], 0
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Canonical_x46_Ast_x46_decExpr
  mov qword ptr [rbp-3288], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-3296], rax
  cmp qword ptr [rbp-3296], 1
  jne .L832
  mov rdx, [rbp-3288]
  mov qword ptr [rbp-3288], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-3312], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-3320], rax
  mov rdx, [rbp-3312]
  mov qword ptr [rbp-3312], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-3328], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-3336], rax
  mov rax, [rbp-3328]
  mov qword ptr [rbp-3328], 0
  mov qword ptr [rbp-3344], rax
  mov rdi, [rbp-3336]
  mov rsi, rax
  mov qword ptr [rbp-3344], 0
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Canonical_x46_Ast_x46_decDecls
  mov qword ptr [rbp-3360], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-3368], rax
  cmp qword ptr [rbp-3368], 1
  jne .L834
  mov rdx, [rbp-3360]
  mov qword ptr [rbp-3360], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-3384], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-3392], rax
  mov rdx, [rbp-3384]
  mov qword ptr [rbp-3384], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-3400], rax
  mov rax, [rbp-3248]
  mov qword ptr [rbp-3248], 0
  mov qword ptr [rbp-3408], rax
  mov rax, [rbp-3320]
  mov qword ptr [rbp-3320], 0
  mov qword ptr [rbp-3416], rax
  mov rax, [rbp-3392]
  mov qword ptr [rbp-3392], 0
  mov qword ptr [rbp-3424], rax
  mov rax, [rip + rt_caf_Vuna_x46_Compiler_x46_Frontend_x46_Ast_x46_noNodeRef]
  mov qword ptr [rbp-3432], rax
  mov rdi, 40
  call rt_alloc_fast
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-3440], rax
  mov rdx, rax
  mov qword ptr [rdx], 7
  mov rax, [rbp-3408]
  mov qword ptr [rbp-3408], 0
  mov rdx, [rbp-3440]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-3416]
  mov qword ptr [rbp-3416], 0
  mov rdx, [rbp-3440]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-3424]
  mov qword ptr [rbp-3424], 0
  mov rdx, [rbp-3440]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-3432]
  mov qword ptr [rbp-3432], 0
  mov rdx, [rbp-3440]
  mov qword ptr [rdx+32], rax
  mov rax, rdx
  mov qword ptr [rbp-3440], 0
  mov qword ptr [rbp-3448], rax
  mov rax, [rbp-3400]
  mov qword ptr [rbp-3400], 0
  mov qword ptr [rbp-3456], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-3464], rax
  mov rax, [rbp-3448]
  mov qword ptr [rbp-3448], 0
  mov rdx, [rbp-3464]
  mov qword ptr [rdx], rax
  mov rax, [rbp-3456]
  mov qword ptr [rbp-3456], 0
  mov rdx, [rbp-3464]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-3464], 0
  mov qword ptr [rbp-3472], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-3480], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-3472]
  mov qword ptr [rbp-3472], 0
  mov rdx, [rbp-3480]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-3480], 0
  jmp .L835
  .L834:
  cmp qword ptr [rbp-3368], 0
  jne .L836
  .L834x:
  call rt_alloc16
  mov qword ptr [rbp-3488], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  mov qword ptr [rbp-3488], 0
  jmp .L837
  .L836:
  call rt_trap_impossible
  .L837:
  .L835:
  jmp .L833
  .L832:
  cmp qword ptr [rbp-3296], 0
  jne .L838
  .L832x:
  call rt_alloc16
  mov qword ptr [rbp-3496], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  mov qword ptr [rbp-3496], 0
  jmp .L839
  .L838:
  call rt_trap_impossible
  .L839:
  .L833:
  jmp .L831
  .L830:
  cmp qword ptr [rbp-3224], 0
  jne .L840
  .L830x:
  call rt_alloc16
  mov qword ptr [rbp-3504], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  mov qword ptr [rbp-3504], 0
  jmp .L841
  .L840:
  call rt_trap_impossible
  .L841:
  .L831:
  jmp .L709
  .L708:
  call rt_alloc16
  mov qword ptr [rbp-3512], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  .L709:
  jmp .L698
  .L697:
  cmp qword ptr [rbp-56], 0
  jne .L842
  .L697x:
  call rt_alloc16
  mov qword ptr [rbp-3520], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  mov qword ptr [rbp-3520], 0
  jmp .L843
  .L842:
  call rt_trap_impossible
  .L843:
  .L698:
  .L696:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Vuna_x46_Compiler_x46_Frontend_x46_Canonical_x46_Ast_x46_decDecls
vuna_Vuna_x46_Compiler_x46_Frontend_x46_Canonical_x46_Ast_x46_decDecls:
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 144
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-144], 0
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-16], 0
  mov rbx, rdi
  mov qword ptr [rbp-24], rsi
  .L844:
  test rbx, rbx
  jg .L845
  .L844x:
  call rt_alloc16
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  mov qword ptr [rbp-32], 0
  jmp .L846
  .L845:
  mov rdi, rbx
  mov rsi, [rbp-24]
  mov qword ptr [rbp-24], 0
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Canonical_x46_Ast_x46_decListHead
  mov qword ptr [rbp-48], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-56], rax
  cmp qword ptr [rbp-56], 1
  jne .L847
  mov rdx, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-72], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-80], rax
  mov rdx, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-88], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-96], rax
  mov rax, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov qword ptr [rbp-104], rax
  mov rax, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov qword ptr [rbp-112], rax
  call rt_alloc16
  mov qword ptr [rbp-120], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  mov qword ptr [rbp-120], 0
  mov qword ptr [rbp-128], rax
  mov rdi, [rbp-96]
  mov rsi, [rbp-104]
  mov qword ptr [rbp-104], 0
  mov rdx, [rbp-112]
  mov qword ptr [rbp-112], 0
  mov rcx, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Vuna_x46_Compiler_x46_Frontend_x46_Canonical_x46_Ast_x46_decDeclsItems
  .L847:
  cmp qword ptr [rbp-56], 0
  jne .L849
  .L847x:
  call rt_alloc16
  mov qword ptr [rbp-136], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  mov qword ptr [rbp-136], 0
  jmp .L850
  .L849:
  call rt_trap_impossible
  .L850:
  .L848:
  .L846:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Vuna_x46_Compiler_x46_Frontend_x46_Canonical_x46_Ast_x46_decDeclsItems
vuna_Vuna_x46_Compiler_x46_Frontend_x46_Canonical_x46_Ast_x46_decDeclsItems:
  push rbx
  push r12
  push rbp
  mov rbp, rsp
  sub rsp, 192
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-136], 0
  mov qword ptr [rbp-112], 0
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-16], 0
  mov rbx, rdi
  mov r12, rsi
  mov qword ptr [rbp-32], rdx
  mov qword ptr [rbp-40], rcx
  .L851:
  test rbx, rbx
  jg .L852
  .L851x:
  call rt_alloc16
  mov qword ptr [rbp-48], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  mov qword ptr [rbp-48], 0
  jmp .L853
  .L852:
  test r12, r12
  jg .L854
  .L852x:
  mov rdi, [rbp-40]
  mov qword ptr [rbp-40], 0
  call vuna_Base_x46_Data_x46_List_x46_reverse
  mov qword ptr [rbp-56], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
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
  mov qword ptr [rbp-88], 0
  jmp .L855
  .L854:
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-96], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-104], rax
  mov rdi, [rbp-96]
  mov rsi, rax
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Canonical_x46_Ast_x46_decDecl
  mov qword ptr [rbp-120], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-128], rax
  cmp qword ptr [rbp-128], 1
  jne .L856
  mov rdx, [rbp-120]
  mov qword ptr [rbp-120], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-144], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-152], rax
  mov rdx, [rbp-144]
  mov rax, [rdx+8]
  mov qword ptr [rbp-160], rax
  sub rbx, 1
  sub r12, 1
  mov rax, [rbp-160]
  mov qword ptr [rbp-32], rax
  mov rax, [rbp-152]
  mov qword ptr [rbp-168], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-176], rax
  call rt_alloc32
  mov qword ptr [rbp-184], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-168]
  mov rdx, [rbp-184]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-176]
  mov rdx, [rbp-184]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-40], rdx
  jmp .L851
  .L856:
  cmp qword ptr [rbp-128], 0
  jne .L858
  .L856x:
  call rt_alloc16
  mov qword ptr [rbp-192], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  mov qword ptr [rbp-192], 0
  jmp .L859
  .L858:
  call rt_trap_impossible
  .L859:
  .L857:
  .L855:
  .L853:
  mov rsp, rbp
  pop rbp
  pop r12
  pop rbx
  ret
.globl vuna_Vuna_x46_Compiler_x46_Frontend_x46_Canonical_x46_Ast_x46_encImport
vuna_Vuna_x46_Compiler_x46_Frontend_x46_Canonical_x46_Ast_x46_encImport:
  push rbp
  mov rbp, rsp
  sub rsp, 112
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L860:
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
  lea rax, [rip + vuna_static_vuna_gv_Vuna_x46_Compiler_x46_Base_x46_Bytes_x46_encStr_2]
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
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Bytes_x46_encMaybe
  mov qword ptr [rbp-96], rax
  mov rdi, [rbp-56]
  mov rsi, rax
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Bytes_x46_encBool
  mov qword ptr [rbp-104], rax
  mov rdi, [rbp-40]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Bytes_x46_encStr
.globl vuna_Vuna_x46_Compiler_x46_Frontend_x46_Canonical_x46_Ast_x46_encFixity
vuna_Vuna_x46_Compiler_x46_Frontend_x46_Canonical_x46_Ast_x46_encFixity:
  push rbp
  mov rbp, rsp
  sub rsp, 96
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L861:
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
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Bytes_x46_encInt
  mov qword ptr [rbp-88], rax
  mov rdi, [rbp-56]
  mov rsi, rax
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Bytes_x46_encInt
  mov qword ptr [rbp-96], rax
  mov rdi, [rbp-40]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Bytes_x46_encStr
.globl vuna_Vuna_x46_Compiler_x46_Frontend_x46_Canonical_x46_Ast_x46_decImport_lam865
vuna_Vuna_x46_Compiler_x46_Frontend_x46_Canonical_x46_Ast_x46_decImport_lam865:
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
  mov rax, [rip + rt_caf_Vuna_x46_Compiler_x46_Frontend_x46_Ast_x46_noNodeRef]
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
.globl vuna_Vuna_x46_Compiler_x46_Frontend_x46_Canonical_x46_Ast_x46_decImport_lam864
vuna_Vuna_x46_Compiler_x46_Frontend_x46_Canonical_x46_Ast_x46_decImport_lam864:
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
  mov rax, rdx
  mov qword ptr [rbp-40], rax
  lea rax, [rip + vuna_static_vuna_gv_Vuna_x46_Compiler_x46_Base_x46_Bytes_x46_decStr_2]
  mov qword ptr [rbp-48], rax
  mov rax, [rbp-16]
  sub rax, 1
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-56], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-64], rax
  mov rdi, [rbp-48]
  mov rsi, [rbp-56]
  mov rdx, rax
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Bytes_x46_decMaybe
  mov qword ptr [rbp-72], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-80], rax
  lea rax, [rip + vuna_Vuna_x46_Compiler_x46_Frontend_x46_Canonical_x46_Ast_x46_decImport_lam865]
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
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Bytes_x46_thenPair
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Frontend_x46_Canonical_x46_Ast_x46_decImport_lam863
vuna_Vuna_x46_Compiler_x46_Frontend_x46_Canonical_x46_Ast_x46_decImport_lam863:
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
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Bytes_x46_decBool
  mov qword ptr [rbp-56], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-64], rax
  lea rax, [rip + vuna_Vuna_x46_Compiler_x46_Frontend_x46_Canonical_x46_Ast_x46_decImport_lam864]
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
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Bytes_x46_thenPair
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Frontend_x46_Canonical_x46_Ast_x46_decImport
vuna_Vuna_x46_Compiler_x46_Frontend_x46_Canonical_x46_Ast_x46_decImport:
  push rbp
  mov rbp, rsp
  sub rsp, 64
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L862:
  mov rax, [rbp-16]
  sub rax, 1
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-32], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-40], rax
  mov rdi, [rbp-32]
  mov rsi, rax
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Bytes_x46_decStr
  mov qword ptr [rbp-48], rax
  call rt_alloc32
  mov qword ptr [rbp-56], rax
  lea rax, [rip + vuna_Vuna_x46_Compiler_x46_Frontend_x46_Canonical_x46_Ast_x46_decImport_lam863]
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
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Bytes_x46_thenPair
.globl vuna_Vuna_x46_Compiler_x46_Frontend_x46_Canonical_x46_Ast_x46_decFixity_lam869
vuna_Vuna_x46_Compiler_x46_Frontend_x46_Canonical_x46_Ast_x46_decFixity_lam869:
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
  mov rax, [rip + rt_caf_Vuna_x46_Compiler_x46_Frontend_x46_Ast_x46_noNodeRef]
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
.globl vuna_Vuna_x46_Compiler_x46_Frontend_x46_Canonical_x46_Ast_x46_decFixity_lam868
vuna_Vuna_x46_Compiler_x46_Frontend_x46_Canonical_x46_Ast_x46_decFixity_lam868:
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
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Bytes_x46_decInt
  mov qword ptr [rbp-64], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-72], rax
  lea rax, [rip + vuna_Vuna_x46_Compiler_x46_Frontend_x46_Canonical_x46_Ast_x46_decFixity_lam869]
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
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Bytes_x46_thenPair
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Frontend_x46_Canonical_x46_Ast_x46_decFixity_lam867
vuna_Vuna_x46_Compiler_x46_Frontend_x46_Canonical_x46_Ast_x46_decFixity_lam867:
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
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Bytes_x46_decInt
  mov qword ptr [rbp-56], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-64], rax
  lea rax, [rip + vuna_Vuna_x46_Compiler_x46_Frontend_x46_Canonical_x46_Ast_x46_decFixity_lam868]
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
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Bytes_x46_thenPair
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Frontend_x46_Canonical_x46_Ast_x46_decFixity
vuna_Vuna_x46_Compiler_x46_Frontend_x46_Canonical_x46_Ast_x46_decFixity:
  push rbp
  mov rbp, rsp
  sub rsp, 64
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L866:
  mov rax, [rbp-16]
  sub rax, 1
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-32], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-40], rax
  mov rdi, [rbp-32]
  mov rsi, rax
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Bytes_x46_decStr
  mov qword ptr [rbp-48], rax
  call rt_alloc32
  mov qword ptr [rbp-56], rax
  lea rax, [rip + vuna_Vuna_x46_Compiler_x46_Frontend_x46_Canonical_x46_Ast_x46_decFixity_lam867]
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
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Bytes_x46_thenPair
.globl vuna_gv_Vuna_x46_Compiler_x46_Frontend_x46_Canonical_x46_Ast_x46_encExpr
vuna_gv_Vuna_x46_Compiler_x46_Frontend_x46_Canonical_x46_Ast_x46_encExpr:
  mov rdi, rsi
  mov rsi, rdx
  jmp vuna_Vuna_x46_Compiler_x46_Frontend_x46_Canonical_x46_Ast_x46_encExpr
.globl vuna_gv_Vuna_x46_Compiler_x46_Frontend_x46_Canonical_x46_Ast_x46_encImport
vuna_gv_Vuna_x46_Compiler_x46_Frontend_x46_Canonical_x46_Ast_x46_encImport:
  mov rdi, rsi
  mov rsi, rdx
  jmp vuna_Vuna_x46_Compiler_x46_Frontend_x46_Canonical_x46_Ast_x46_encImport
.globl vuna_gv_Vuna_x46_Compiler_x46_Frontend_x46_Canonical_x46_Ast_x46_encFixity
vuna_gv_Vuna_x46_Compiler_x46_Frontend_x46_Canonical_x46_Ast_x46_encFixity:
  mov rdi, rsi
  mov rsi, rdx
  jmp vuna_Vuna_x46_Compiler_x46_Frontend_x46_Canonical_x46_Ast_x46_encFixity
.globl vuna_gv_Vuna_x46_Compiler_x46_Frontend_x46_Canonical_x46_Ast_x46_encDecl
vuna_gv_Vuna_x46_Compiler_x46_Frontend_x46_Canonical_x46_Ast_x46_encDecl:
  mov rdi, rsi
  mov rsi, rdx
  jmp vuna_Vuna_x46_Compiler_x46_Frontend_x46_Canonical_x46_Ast_x46_encDecl
.globl vuna_gv_Vuna_x46_Compiler_x46_Frontend_x46_Canonical_x46_Ast_x46_decImport
vuna_gv_Vuna_x46_Compiler_x46_Frontend_x46_Canonical_x46_Ast_x46_decImport:
  mov rdi, rsi
  mov rsi, rdx
  jmp vuna_Vuna_x46_Compiler_x46_Frontend_x46_Canonical_x46_Ast_x46_decImport
.globl vuna_gv_Vuna_x46_Compiler_x46_Frontend_x46_Canonical_x46_Ast_x46_decFixity
vuna_gv_Vuna_x46_Compiler_x46_Frontend_x46_Canonical_x46_Ast_x46_decFixity:
  mov rdi, rsi
  mov rsi, rdx
  jmp vuna_Vuna_x46_Compiler_x46_Frontend_x46_Canonical_x46_Ast_x46_decFixity
.globl vuna_gv_Vuna_x46_Compiler_x46_Frontend_x46_Canonical_x46_Ast_x46_decDecl
vuna_gv_Vuna_x46_Compiler_x46_Frontend_x46_Canonical_x46_Ast_x46_decDecl:
  mov rdi, rsi
  mov rsi, rdx
  jmp vuna_Vuna_x46_Compiler_x46_Frontend_x46_Canonical_x46_Ast_x46_decDecl
.section .note.GNU-stack,"",@progbits
