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
  mov rax, [rbp-72]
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
  mov rdx, [rbp-72]
  mov qword ptr [rdx], 1
  mov rax, [rbp-56]
  mov rdx, [rbp-72]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-64]
  mov rdx, [rbp-72]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-72]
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
  mov rdx, [rbp-96]
  mov qword ptr [rdx], 1
  mov rax, [rbp-80]
  mov rdx, [rbp-96]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-88]
  mov rdx, [rbp-96]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-96]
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
  mov rsi, [rbp-72]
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
  mov rdi, [rbp-40]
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
  mov rdx, [rbp-64]
  mov qword ptr [rdx], 1
  mov rax, [rbp-48]
  mov rdx, [rbp-64]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-56]
  mov rdx, [rbp-64]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-64]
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
  mov rdi, [rbp-40]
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
  mov rdx, [rbp-64]
  mov qword ptr [rdx], 1
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rdx, [rbp-64]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov rdx, [rbp-64]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-64]
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Frontend_x46_Canonical_x46_Ast_x46_encPatListGo
vuna_Vuna_x46_Compiler_x46_Frontend_x46_Canonical_x46_Ast_x46_encPatListGo:
  push rbp
  mov rbp, rsp
  sub rsp, 464
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-464], 0
  mov qword ptr [rbp-424], 0
  mov qword ptr [rbp-360], 0
  mov qword ptr [rbp-320], 0
  mov qword ptr [rbp-264], 0
  mov qword ptr [rbp-208], 0
  mov qword ptr [rbp-160], 0
  mov qword ptr [rbp-96], 0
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
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-72], rax
  cmp qword ptr [rbp-72], 6
  jne .L30
  mov rdx, [rbp-64]
  mov rax, [rdx+8]
  mov qword ptr [rbp-80], rax
  mov rdx, [rbp-64]
  mov rax, [rdx+16]
  mov qword ptr [rbp-88], rax
  mov rdx, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov rax, [rdx+24]
  mov rax, 6
  mov qword ptr [rbp-104], rax
  mov rax, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov qword ptr [rbp-112], rax
  mov rax, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov qword ptr [rbp-120], rax
  mov rdi, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov rsi, [rbp-24]
  mov qword ptr [rbp-24], 0
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Canonical_x46_Ast_x46_encPatListGo
  mov qword ptr [rbp-128], rax
  mov rdi, [rbp-120]
  mov qword ptr [rbp-120], 0
  mov rsi, [rbp-128]
  mov qword ptr [rbp-128], 0
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Canonical_x46_Ast_x46_encStrPatList
  mov qword ptr [rbp-136], rax
  mov rdi, [rbp-112]
  mov qword ptr [rbp-112], 0
  mov rsi, [rbp-136]
  mov qword ptr [rbp-136], 0
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Bytes_x46_encStr
  mov qword ptr [rbp-144], rax
  mov rdi, [rbp-104]
  mov rsi, [rbp-144]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Bytes_x46_encTag
  .L30:
  cmp qword ptr [rbp-72], 5
  jne .L32
  .L30x:
  mov rdx, [rbp-64]
  mov rax, [rdx+8]
  mov qword ptr [rbp-152], rax
  mov rdx, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov rax, [rdx+16]
  mov rax, 5
  mov qword ptr [rbp-168], rax
  mov rax, [rbp-152]
  mov qword ptr [rbp-152], 0
  mov qword ptr [rbp-176], rax
  mov rdi, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov rsi, [rbp-24]
  mov qword ptr [rbp-24], 0
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Canonical_x46_Ast_x46_encPatListGo
  mov qword ptr [rbp-184], rax
  mov rdi, [rbp-176]
  mov qword ptr [rbp-176], 0
  mov rsi, [rbp-184]
  mov qword ptr [rbp-184], 0
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Bytes_x46_encStr
  mov qword ptr [rbp-192], rax
  mov rdi, [rbp-168]
  mov rsi, [rbp-192]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Bytes_x46_encTag
  .L32:
  cmp qword ptr [rbp-72], 4
  jne .L34
  .L32x:
  mov rdx, [rbp-64]
  mov rax, [rdx+8]
  mov qword ptr [rbp-200], rax
  mov rdx, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov rax, [rdx+16]
  mov rax, 4
  mov qword ptr [rbp-216], rax
  mov rax, [rbp-200]
  mov qword ptr [rbp-224], rax
  mov rdi, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov rsi, [rbp-24]
  mov qword ptr [rbp-24], 0
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Canonical_x46_Ast_x46_encPatListGo
  mov qword ptr [rbp-232], rax
  mov rdi, [rbp-224]
  mov rsi, [rbp-232]
  mov qword ptr [rbp-232], 0
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Bytes_x46_encInt
  mov qword ptr [rbp-240], rax
  mov rdi, [rbp-216]
  mov rsi, [rbp-240]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Bytes_x46_encTag
  .L34:
  cmp qword ptr [rbp-72], 3
  jne .L36
  .L34x:
  mov rdx, [rbp-64]
  mov rax, [rdx+8]
  mov qword ptr [rbp-248], rax
  mov rdx, [rbp-64]
  mov rax, [rdx+16]
  mov qword ptr [rbp-256], rax
  mov rdx, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov rax, [rdx+24]
  mov rax, 3
  mov qword ptr [rbp-272], rax
  mov rax, [rbp-248]
  mov qword ptr [rbp-248], 0
  mov qword ptr [rbp-280], rax
  mov rax, [rbp-256]
  mov qword ptr [rbp-256], 0
  mov qword ptr [rbp-288], rax
  mov rdi, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov rsi, [rbp-24]
  mov qword ptr [rbp-24], 0
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Canonical_x46_Ast_x46_encPatListGo
  mov qword ptr [rbp-296], rax
  mov rdi, [rbp-288]
  mov qword ptr [rbp-288], 0
  mov rsi, [rbp-296]
  mov qword ptr [rbp-296], 0
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Canonical_x46_Ast_x46_encPatList
  mov qword ptr [rbp-304], rax
  mov rdi, [rbp-280]
  mov qword ptr [rbp-280], 0
  mov rsi, [rbp-304]
  mov qword ptr [rbp-304], 0
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Bytes_x46_encStr
  mov qword ptr [rbp-312], rax
  mov rdi, [rbp-272]
  mov rsi, [rbp-312]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Bytes_x46_encTag
  .L36:
  cmp qword ptr [rbp-72], 2
  jne .L38
  .L36x:
  mov rdx, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov rax, [rdx+8]
  mov rax, 2
  mov qword ptr [rbp-328], rax
  mov rdi, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov rsi, [rbp-24]
  mov qword ptr [rbp-24], 0
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Canonical_x46_Ast_x46_encPatListGo
  mov qword ptr [rbp-336], rax
  mov rdi, [rbp-328]
  mov rsi, [rbp-336]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Bytes_x46_encTag
  .L38:
  cmp qword ptr [rbp-72], 1
  jne .L40
  .L38x:
  mov rdx, [rbp-64]
  mov rax, [rdx+8]
  mov qword ptr [rbp-344], rax
  mov rdx, [rbp-64]
  mov rax, [rdx+16]
  mov qword ptr [rbp-352], rax
  mov rdx, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov rax, [rdx+24]
  mov rax, 1
  mov qword ptr [rbp-368], rax
  mov rax, [rbp-344]
  mov qword ptr [rbp-344], 0
  mov qword ptr [rbp-376], rax
  mov rax, [rbp-352]
  mov qword ptr [rbp-352], 0
  mov qword ptr [rbp-384], rax
  mov rdi, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov rsi, [rbp-24]
  mov qword ptr [rbp-24], 0
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Canonical_x46_Ast_x46_encPatListGo
  mov qword ptr [rbp-392], rax
  mov rdi, [rbp-384]
  mov qword ptr [rbp-384], 0
  mov rsi, [rbp-392]
  mov qword ptr [rbp-392], 0
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Canonical_x46_Ast_x46_encPat
  mov qword ptr [rbp-400], rax
  mov rdi, [rbp-376]
  mov qword ptr [rbp-376], 0
  mov rsi, [rbp-400]
  mov qword ptr [rbp-400], 0
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Bytes_x46_encStr
  mov qword ptr [rbp-408], rax
  mov rdi, [rbp-368]
  mov rsi, [rbp-408]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Bytes_x46_encTag
  .L40:
  cmp qword ptr [rbp-72], 0
  jne .L42
  .L40x:
  mov rdx, [rbp-64]
  mov rax, [rdx+8]
  mov qword ptr [rbp-416], rax
  mov rdx, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov rax, [rdx+16]
  mov rax, 0
  mov qword ptr [rbp-432], rax
  mov rax, [rbp-416]
  mov qword ptr [rbp-416], 0
  mov qword ptr [rbp-440], rax
  mov rdi, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov rsi, [rbp-24]
  mov qword ptr [rbp-24], 0
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Canonical_x46_Ast_x46_encPatListGo
  mov qword ptr [rbp-448], rax
  mov rdi, [rbp-440]
  mov qword ptr [rbp-440], 0
  mov rsi, [rbp-448]
  mov qword ptr [rbp-448], 0
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Bytes_x46_encStr
  mov qword ptr [rbp-456], rax
  mov rdi, [rbp-432]
  mov rsi, [rbp-456]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Bytes_x46_encTag
  .L42:
  call rt_trap_impossible
  .L43:
  .L41:
  .L39:
  .L37:
  .L35:
  .L33:
  .L31:
  jmp .L29
  .L28:
  cmp qword ptr [rbp-40], 0
  jne .L44
  .L28x:
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  jmp .L45
  .L44:
  call rt_trap_impossible
  .L45:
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
  .L46:
  lea rax, [rip + .Llit_3]
  mov qword ptr [rbp-32], rax
  mov rdi, [rbp-16]
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Bytes_x46_lenOf
  mov qword ptr [rbp-40], rax
  mov rdi, [rbp-40]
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
  mov rdx, [rbp-64]
  mov qword ptr [rdx], 1
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rdx, [rbp-64]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov rdx, [rbp-64]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-64]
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
  .L47:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 1
  jne .L48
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
  mov rdx, [rbp-64]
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
  mov rsi, [rbp-104]
  mov qword ptr [rbp-104], 0
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Canonical_x46_Ast_x46_encPat
  mov qword ptr [rbp-112], rax
  mov rdi, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov rsi, [rbp-112]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Bytes_x46_encStr
  .L48:
  cmp qword ptr [rbp-40], 0
  jne .L50
  .L48x:
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  jmp .L51
  .L50:
  call rt_trap_impossible
  .L51:
  .L49:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Frontend_x46_Canonical_x46_Ast_x46_encPat
vuna_Vuna_x46_Compiler_x46_Frontend_x46_Canonical_x46_Ast_x46_encPat:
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
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L52:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 6
  jne .L53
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
  mov rsi, [rbp-88]
  mov qword ptr [rbp-88], 0
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Bytes_x46_encStr
  mov qword ptr [rbp-96], rax
  mov rdi, [rbp-72]
  mov rsi, [rbp-96]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Bytes_x46_encTag
  .L53:
  cmp qword ptr [rbp-40], 5
  jne .L55
  .L53x:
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
  mov rsi, [rbp-128]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Bytes_x46_encTag
  .L55:
  cmp qword ptr [rbp-40], 4
  jne .L57
  .L55x:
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
  mov rsi, [rbp-160]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Bytes_x46_encTag
  .L57:
  cmp qword ptr [rbp-40], 3
  jne .L59
  .L57x:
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
  mov rsi, [rbp-208]
  mov qword ptr [rbp-208], 0
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Bytes_x46_encStr
  mov qword ptr [rbp-216], rax
  mov rdi, [rbp-192]
  mov rsi, [rbp-216]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Bytes_x46_encTag
  .L59:
  cmp qword ptr [rbp-40], 2
  jne .L61
  .L59x:
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+8]
  mov rdi, 2
  mov rsi, [rbp-24]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Bytes_x46_encTag
  .L61:
  cmp qword ptr [rbp-40], 1
  jne .L63
  .L61x:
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
  mov rsi, [rbp-272]
  mov qword ptr [rbp-272], 0
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Bytes_x46_encStr
  mov qword ptr [rbp-280], rax
  mov rdi, [rbp-256]
  mov rsi, [rbp-280]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Bytes_x46_encTag
  .L63:
  cmp qword ptr [rbp-40], 0
  jne .L65
  .L63x:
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
  mov rsi, [rbp-312]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Bytes_x46_encTag
  .L65:
  call rt_trap_impossible
  .L66:
  .L64:
  .L62:
  .L60:
  .L58:
  .L56:
  .L54:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Frontend_x46_Canonical_x46_Ast_x46_encExprList
vuna_Vuna_x46_Compiler_x46_Frontend_x46_Canonical_x46_Ast_x46_encExprList:
  push rbp
  mov rbp, rsp
  sub rsp, 64
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L67:
  lea rax, [rip + .Llit_3]
  mov qword ptr [rbp-32], rax
  mov rdi, [rbp-16]
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Bytes_x46_lenOf
  mov qword ptr [rbp-40], rax
  mov rdi, [rbp-40]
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
  mov rdx, [rbp-64]
  mov qword ptr [rdx], 1
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rdx, [rbp-64]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov rdx, [rbp-64]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-64]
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
  .L68:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 1
  jne .L69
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
  mov rsi, [rbp-72]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Frontend_x46_Canonical_x46_Ast_x46_encExpr
  .L69:
  cmp qword ptr [rbp-40], 0
  jne .L71
  .L69x:
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  jmp .L72
  .L71:
  call rt_trap_impossible
  .L72:
  .L70:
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
  .L73:
  lea rax, [rip + .Llit_3]
  mov qword ptr [rbp-32], rax
  mov rdi, [rbp-16]
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Bytes_x46_lenOf
  mov qword ptr [rbp-40], rax
  mov rdi, [rbp-40]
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
  mov rdx, [rbp-64]
  mov qword ptr [rdx], 1
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rdx, [rbp-64]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov rdx, [rbp-64]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-64]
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
  .L74:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 1
  jne .L75
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-48], rax
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-56], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-64], rax
  mov rdx, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov rax, [rdx]
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-80], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-88], rax
  mov rdx, [rbp-88]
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
  mov rsi, [rbp-104]
  mov qword ptr [rbp-104], 0
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Canonical_x46_Ast_x46_encBindingValue
  mov qword ptr [rbp-112], rax
  mov rdi, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov rsi, [rbp-112]
  mov qword ptr [rbp-112], 0
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Canonical_x46_Ast_x46_encBindingSig
  mov qword ptr [rbp-120], rax
  mov rdi, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov rsi, [rbp-120]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Frontend_x46_Canonical_x46_Ast_x46_encPat
  .L75:
  cmp qword ptr [rbp-40], 0
  jne .L77
  .L75x:
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  jmp .L78
  .L77:
  call rt_trap_impossible
  .L78:
  .L76:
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
  .L79:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-32], rax
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-40], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-48], rax
  cmp qword ptr [rbp-48], 0
  jne .L80
  mov rdi, 0
  mov rsi, [rbp-24]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Bytes_x46_encTag
  .L80:
  cmp qword ptr [rbp-48], 1
  jne .L82
  .L80x:
  mov rdx, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-56], rax
  mov rax, 1
  mov qword ptr [rbp-64], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-72], rax
  mov rdx, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov rax, [rdx]
  mov qword ptr [rbp-80], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-88], rax
  mov rdi, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov rsi, [rbp-88]
  mov qword ptr [rbp-88], 0
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Canonical_x46_Ast_x46_encExpr
  mov qword ptr [rbp-96], rax
  mov rdi, [rbp-64]
  mov rsi, [rbp-96]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Bytes_x46_encTag
  .L82:
  call rt_trap_impossible
  .L83:
  .L81:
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
  mov rsi, [rbp-64]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Bytes_x46_encTag
  .L85:
  cmp qword ptr [rbp-40], 0
  jne .L87
  .L85x:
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
  mov rsi, [rbp-88]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Bytes_x46_encTag
  .L87:
  call rt_trap_impossible
  .L88:
  .L86:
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
  .L89:
  lea rax, [rip + .Llit_3]
  mov qword ptr [rbp-32], rax
  mov rdi, [rbp-16]
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Bytes_x46_lenOf
  mov qword ptr [rbp-40], rax
  mov rdi, [rbp-40]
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
  mov rdx, [rbp-64]
  mov qword ptr [rdx], 1
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rdx, [rbp-64]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov rdx, [rbp-64]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-64]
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
  mov rdx, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov rax, [rdx]
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-80], rax
  mov rdx, [rbp-80]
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
  mov rsi, [rbp-96]
  mov qword ptr [rbp-96], 0
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Canonical_x46_Ast_x46_encExpr
  mov qword ptr [rbp-104], rax
  mov rdi, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov rsi, [rbp-104]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Frontend_x46_Canonical_x46_Ast_x46_encPat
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
.globl vuna_Vuna_x46_Compiler_x46_Frontend_x46_Canonical_x46_Ast_x46_encClauses
vuna_Vuna_x46_Compiler_x46_Frontend_x46_Canonical_x46_Ast_x46_encClauses:
  push rbp
  mov rbp, rsp
  sub rsp, 64
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L95:
  lea rax, [rip + .Llit_3]
  mov qword ptr [rbp-32], rax
  mov rdi, [rbp-16]
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Bytes_x46_lenOf
  mov qword ptr [rbp-40], rax
  mov rdi, [rbp-40]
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
  mov rdx, [rbp-64]
  mov qword ptr [rdx], 1
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rdx, [rbp-64]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov rdx, [rbp-64]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-64]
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
  .L96:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 1
  jne .L97
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-48], rax
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-56], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-64], rax
  mov rdx, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov rax, [rdx]
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-80], rax
  mov rdx, [rbp-80]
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
  mov rsi, [rbp-96]
  mov qword ptr [rbp-96], 0
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Canonical_x46_Ast_x46_encExpr
  mov qword ptr [rbp-104], rax
  mov rdi, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov rsi, [rbp-104]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Frontend_x46_Canonical_x46_Ast_x46_encPatList
  .L97:
  cmp qword ptr [rbp-40], 0
  jne .L99
  .L97x:
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  jmp .L100
  .L99:
  call rt_trap_impossible
  .L100:
  .L98:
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
  .L101:
  lea rax, [rip + .Llit_3]
  mov qword ptr [rbp-32], rax
  mov rdi, [rbp-16]
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Bytes_x46_lenOf
  mov qword ptr [rbp-40], rax
  mov rdi, [rbp-40]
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
  mov rdx, [rbp-64]
  mov qword ptr [rdx], 1
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rdx, [rbp-64]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov rdx, [rbp-64]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-64]
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Frontend_x46_Canonical_x46_Ast_x46_encStmtListGo
vuna_Vuna_x46_Compiler_x46_Frontend_x46_Canonical_x46_Ast_x46_encStmtListGo:
  push rbp
  mov rbp, rsp
  sub rsp, 240
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-192], 0
  mov qword ptr [rbp-136], 0
  mov qword ptr [rbp-88], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L102:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 1
  jne .L103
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
  cmp qword ptr [rbp-72], 2
  jne .L105
  mov rdx, [rbp-64]
  mov rax, [rdx+8]
  mov qword ptr [rbp-80], rax
  mov rdx, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov rax, [rdx+16]
  mov rax, 2
  mov qword ptr [rbp-96], rax
  mov rax, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov qword ptr [rbp-104], rax
  mov rdi, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov rsi, [rbp-24]
  mov qword ptr [rbp-24], 0
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Canonical_x46_Ast_x46_encStmtListGo
  mov qword ptr [rbp-112], rax
  mov rdi, [rbp-104]
  mov qword ptr [rbp-104], 0
  mov rsi, [rbp-112]
  mov qword ptr [rbp-112], 0
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Canonical_x46_Ast_x46_encPatExprList
  mov qword ptr [rbp-120], rax
  mov rdi, [rbp-96]
  mov rsi, [rbp-120]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Bytes_x46_encTag
  .L105:
  cmp qword ptr [rbp-72], 1
  jne .L107
  .L105x:
  mov rdx, [rbp-64]
  mov rax, [rdx+8]
  mov qword ptr [rbp-128], rax
  mov rdx, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov rax, [rdx+16]
  mov rax, 1
  mov qword ptr [rbp-144], rax
  mov rax, [rbp-128]
  mov qword ptr [rbp-128], 0
  mov qword ptr [rbp-152], rax
  mov rdi, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov rsi, [rbp-24]
  mov qword ptr [rbp-24], 0
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Canonical_x46_Ast_x46_encStmtListGo
  mov qword ptr [rbp-160], rax
  mov rdi, [rbp-152]
  mov qword ptr [rbp-152], 0
  mov rsi, [rbp-160]
  mov qword ptr [rbp-160], 0
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Canonical_x46_Ast_x46_encExpr
  mov qword ptr [rbp-168], rax
  mov rdi, [rbp-144]
  mov rsi, [rbp-168]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Bytes_x46_encTag
  .L107:
  cmp qword ptr [rbp-72], 0
  jne .L109
  .L107x:
  mov rdx, [rbp-64]
  mov rax, [rdx+8]
  mov qword ptr [rbp-176], rax
  mov rdx, [rbp-64]
  mov rax, [rdx+16]
  mov qword ptr [rbp-184], rax
  mov rdx, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov rax, [rdx+24]
  mov rax, 0
  mov qword ptr [rbp-200], rax
  mov rax, [rbp-176]
  mov qword ptr [rbp-176], 0
  mov qword ptr [rbp-208], rax
  mov rax, [rbp-184]
  mov qword ptr [rbp-184], 0
  mov qword ptr [rbp-216], rax
  mov rdi, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov rsi, [rbp-24]
  mov qword ptr [rbp-24], 0
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Canonical_x46_Ast_x46_encStmtListGo
  mov qword ptr [rbp-224], rax
  mov rdi, [rbp-216]
  mov qword ptr [rbp-216], 0
  mov rsi, [rbp-224]
  mov qword ptr [rbp-224], 0
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Canonical_x46_Ast_x46_encExpr
  mov qword ptr [rbp-232], rax
  mov rdi, [rbp-208]
  mov qword ptr [rbp-208], 0
  mov rsi, [rbp-232]
  mov qword ptr [rbp-232], 0
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Canonical_x46_Ast_x46_encPat
  mov qword ptr [rbp-240], rax
  mov rdi, [rbp-200]
  mov rsi, [rbp-240]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Bytes_x46_encTag
  .L109:
  call rt_trap_impossible
  .L110:
  .L108:
  .L106:
  jmp .L104
  .L103:
  cmp qword ptr [rbp-40], 0
  jne .L111
  .L103x:
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  jmp .L112
  .L111:
  call rt_trap_impossible
  .L112:
  .L104:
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
  .L113:
  lea rax, [rip + .Llit_3]
  mov qword ptr [rbp-32], rax
  mov rdi, [rbp-16]
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Bytes_x46_lenOf
  mov qword ptr [rbp-40], rax
  mov rdi, [rbp-40]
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
  mov rdx, [rbp-64]
  mov qword ptr [rdx], 1
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rdx, [rbp-64]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov rdx, [rbp-64]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-64]
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Frontend_x46_Canonical_x46_Ast_x46_encPartListGo
vuna_Vuna_x46_Compiler_x46_Frontend_x46_Canonical_x46_Ast_x46_encPartListGo:
  push rbp
  mov rbp, rsp
  sub rsp, 160
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-160], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L114:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 1
  jne .L115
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
  jne .L117
  mov rdx, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-80], rax
  mov rax, 1
  mov qword ptr [rbp-88], rax
  mov rax, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov qword ptr [rbp-96], rax
  mov rdi, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov rsi, [rbp-24]
  mov qword ptr [rbp-24], 0
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Canonical_x46_Ast_x46_encPartListGo
  mov qword ptr [rbp-104], rax
  mov rdi, [rbp-96]
  mov qword ptr [rbp-96], 0
  mov rsi, [rbp-104]
  mov qword ptr [rbp-104], 0
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Canonical_x46_Ast_x46_encExpr
  mov qword ptr [rbp-112], rax
  mov rdi, [rbp-88]
  mov rsi, [rbp-112]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Bytes_x46_encTag
  .L117:
  cmp qword ptr [rbp-72], 0
  jne .L119
  .L117x:
  mov rdx, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-120], rax
  mov rax, 0
  mov qword ptr [rbp-128], rax
  mov rax, [rbp-120]
  mov qword ptr [rbp-120], 0
  mov qword ptr [rbp-136], rax
  mov rdi, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov rsi, [rbp-24]
  mov qword ptr [rbp-24], 0
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Canonical_x46_Ast_x46_encPartListGo
  mov qword ptr [rbp-144], rax
  mov rdi, [rbp-136]
  mov qword ptr [rbp-136], 0
  mov rsi, [rbp-144]
  mov qword ptr [rbp-144], 0
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Bytes_x46_encStr
  mov qword ptr [rbp-152], rax
  mov rdi, [rbp-128]
  mov rsi, [rbp-152]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Bytes_x46_encTag
  .L119:
  call rt_trap_impossible
  .L120:
  .L118:
  jmp .L116
  .L115:
  cmp qword ptr [rbp-40], 0
  jne .L121
  .L115x:
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  jmp .L122
  .L121:
  call rt_trap_impossible
  .L122:
  .L116:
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
  .L123:
  lea rax, [rip + .Llit_3]
  mov qword ptr [rbp-32], rax
  mov rdi, [rbp-16]
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Bytes_x46_lenOf
  mov qword ptr [rbp-40], rax
  mov rdi, [rbp-40]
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
  mov rdx, [rbp-64]
  mov qword ptr [rdx], 1
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rdx, [rbp-64]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov rdx, [rbp-64]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-64]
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
  .L124:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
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
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-64], rax
  mov rdx, [rbp-64]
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
  mov rsi, [rbp-104]
  mov qword ptr [rbp-104], 0
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Canonical_x46_Ast_x46_encExpr
  mov qword ptr [rbp-112], rax
  mov rdi, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov rsi, [rbp-112]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Bytes_x46_encStr
  .L125:
  cmp qword ptr [rbp-40], 0
  jne .L127
  .L125x:
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  jmp .L128
  .L127:
  call rt_trap_impossible
  .L128:
  .L126:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Frontend_x46_Canonical_x46_Ast_x46_encExpr
vuna_Vuna_x46_Compiler_x46_Frontend_x46_Canonical_x46_Ast_x46_encExpr:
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
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L129:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 14
  jne .L130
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
  mov rsi, [rbp-72]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Bytes_x46_encTag
  .L130:
  cmp qword ptr [rbp-40], 13
  jne .L132
  .L130x:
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
  mov rsi, [rbp-104]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Bytes_x46_encTag
  .L132:
  cmp qword ptr [rbp-40], 12
  jne .L134
  .L132x:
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
  mov rsi, [rbp-136]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Bytes_x46_encTag
  .L134:
  cmp qword ptr [rbp-40], 11
  jne .L136
  .L134x:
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
  mov rsi, [rbp-184]
  mov qword ptr [rbp-184], 0
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Canonical_x46_Ast_x46_encExpr
  mov qword ptr [rbp-192], rax
  mov rdi, [rbp-168]
  mov rsi, [rbp-192]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Bytes_x46_encTag
  .L136:
  cmp qword ptr [rbp-40], 10
  jne .L138
  .L136x:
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
  mov rsi, [rbp-240]
  mov qword ptr [rbp-240], 0
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Bytes_x46_encStr
  mov qword ptr [rbp-248], rax
  mov rdi, [rbp-224]
  mov rsi, [rbp-248]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Bytes_x46_encTag
  .L138:
  cmp qword ptr [rbp-40], 9
  jne .L140
  .L138x:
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
  mov rsi, [rbp-296]
  mov qword ptr [rbp-296], 0
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Canonical_x46_Ast_x46_encExpr
  mov qword ptr [rbp-304], rax
  mov rdi, [rbp-280]
  mov rsi, [rbp-304]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Bytes_x46_encTag
  .L140:
  cmp qword ptr [rbp-40], 8
  jne .L142
  .L140x:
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
  mov rsi, [rbp-368]
  mov qword ptr [rbp-368], 0
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Canonical_x46_Ast_x46_encExpr
  mov qword ptr [rbp-376], rax
  mov rdi, [rbp-352]
  mov qword ptr [rbp-352], 0
  mov rsi, [rbp-376]
  mov qword ptr [rbp-376], 0
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Canonical_x46_Ast_x46_encExpr
  mov qword ptr [rbp-384], rax
  mov rdi, [rbp-344]
  mov rsi, [rbp-384]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Bytes_x46_encTag
  .L142:
  cmp qword ptr [rbp-40], 7
  jne .L144
  .L142x:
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
  mov rsi, [rbp-432]
  mov qword ptr [rbp-432], 0
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Canonical_x46_Ast_x46_encExpr
  mov qword ptr [rbp-440], rax
  mov rdi, [rbp-416]
  mov rsi, [rbp-440]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Bytes_x46_encTag
  .L144:
  cmp qword ptr [rbp-40], 6
  jne .L146
  .L144x:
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
  mov rsi, [rbp-504]
  mov qword ptr [rbp-504], 0
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Canonical_x46_Ast_x46_encExpr
  mov qword ptr [rbp-512], rax
  mov rdi, [rbp-488]
  mov qword ptr [rbp-488], 0
  mov rsi, [rbp-512]
  mov qword ptr [rbp-512], 0
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Canonical_x46_Ast_x46_encPatExprList
  mov qword ptr [rbp-520], rax
  mov rdi, [rbp-480]
  mov rsi, [rbp-520]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Bytes_x46_encTag
  .L146:
  cmp qword ptr [rbp-40], 5
  jne .L148
  .L146x:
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
  mov rsi, [rbp-616]
  mov qword ptr [rbp-616], 0
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Canonical_x46_Ast_x46_encExpr
  mov qword ptr [rbp-624], rax
  mov rdi, [rbp-600]
  mov qword ptr [rbp-600], 0
  mov rsi, [rbp-624]
  mov qword ptr [rbp-624], 0
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Canonical_x46_Ast_x46_encMaybeQty
  mov qword ptr [rbp-632], rax
  mov rdi, [rbp-592]
  mov rsi, [rbp-632]
  mov qword ptr [rbp-632], 0
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Bytes_x46_encBool
  mov qword ptr [rbp-640], rax
  mov rdi, [rbp-584]
  mov qword ptr [rbp-584], 0
  mov rsi, [rbp-640]
  mov qword ptr [rbp-640], 0
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Bytes_x46_encStr
  mov qword ptr [rbp-648], rax
  mov rdi, [rbp-576]
  mov rsi, [rbp-648]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Bytes_x46_encTag
  .L148:
  cmp qword ptr [rbp-40], 4
  jne .L150
  .L148x:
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
  mov rsi, [rbp-696]
  mov qword ptr [rbp-696], 0
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Canonical_x46_Ast_x46_encExpr
  mov qword ptr [rbp-704], rax
  mov rdi, [rbp-680]
  mov rsi, [rbp-704]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Bytes_x46_encTag
  .L150:
  cmp qword ptr [rbp-40], 3
  jne .L152
  .L150x:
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
  mov rsi, [rbp-752]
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
  mov rsi, [rbp-768]
  mov qword ptr [rbp-768], 0
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Canonical_x46_Ast_x46_encStrList
  mov qword ptr [rbp-776], rax
  mov rdi, [rbp-736]
  mov rsi, [rbp-776]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Bytes_x46_encTag
  .L152:
  cmp qword ptr [rbp-40], 2
  jne .L154
  .L152x:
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
  mov rsi, [rbp-808]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Bytes_x46_encTag
  .L154:
  cmp qword ptr [rbp-40], 1
  jne .L156
  .L154x:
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
  mov rsi, [rbp-840]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Bytes_x46_encTag
  .L156:
  cmp qword ptr [rbp-40], 0
  jne .L158
  .L156x:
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
  mov rsi, [rbp-872]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Bytes_x46_encTag
  .L158:
  call rt_trap_impossible
  .L159:
  .L157:
  .L155:
  .L153:
  .L151:
  .L149:
  .L147:
  .L145:
  .L143:
  .L141:
  .L139:
  .L137:
  .L135:
  .L133:
  .L131:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Frontend_x46_Canonical_x46_Ast_x46_encMaybeExpr
vuna_Vuna_x46_Compiler_x46_Frontend_x46_Canonical_x46_Ast_x46_encMaybeExpr:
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
  cmp qword ptr [rbp-40], 1
  jne .L161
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
  mov rdx, [rbp-72]
  mov qword ptr [rdx], 1
  mov rax, [rbp-56]
  mov rdx, [rbp-72]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-64]
  mov rdx, [rbp-72]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-72]
  jmp .L162
  .L161:
  cmp qword ptr [rbp-40], 0
  jne .L163
  .L161x:
  lea rax, [rip + .Llit_2]
  mov qword ptr [rbp-80], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-88], rax
  call rt_alloc32
  mov qword ptr [rbp-96], rax
  mov rdx, [rbp-96]
  mov qword ptr [rdx], 1
  mov rax, [rbp-80]
  mov rdx, [rbp-96]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-88]
  mov rdx, [rbp-96]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-96]
  jmp .L164
  .L163:
  call rt_trap_impossible
  .L164:
  .L162:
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
  .L165:
  mov rax, [rbp-16]
  mov qword ptr [rbp-32], rax
  mov rdx, [rbp-32]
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
  mov rsi, [rbp-96]
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Canonical_x46_Ast_x46_encExpr
  mov qword ptr [rbp-104], rax
  mov rdi, [rbp-80]
  mov rsi, [rbp-104]
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Bytes_x46_encStr
  mov qword ptr [rbp-112], rax
  mov rdi, [rbp-72]
  mov rsi, [rbp-112]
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
  .L166:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 1
  jne .L167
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
  mov rsi, [rbp-72]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Frontend_x46_Canonical_x46_Ast_x46_encCtor
  .L167:
  cmp qword ptr [rbp-40], 0
  jne .L169
  .L167x:
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  jmp .L170
  .L169:
  call rt_trap_impossible
  .L170:
  .L168:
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
  .L171:
  lea rax, [rip + .Llit_3]
  mov qword ptr [rbp-32], rax
  mov rdi, [rbp-16]
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Bytes_x46_lenOf
  mov qword ptr [rbp-40], rax
  mov rdi, [rbp-40]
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
  mov rdx, [rbp-64]
  mov qword ptr [rdx], 1
  mov rax, [rbp-48]
  mov rdx, [rbp-64]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-56]
  mov rdx, [rbp-64]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-64]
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
  .L172:
  mov rax, [rbp-16]
  mov qword ptr [rbp-32], rax
  mov rdx, [rbp-32]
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
  mov rsi, [rbp-80]
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Bytes_x46_encStr
  mov qword ptr [rbp-88], rax
  mov rdi, [rbp-64]
  mov rsi, [rbp-88]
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
  .L173:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 1
  jne .L174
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
  mov rsi, [rbp-72]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Frontend_x46_Canonical_x46_Ast_x46_encField
  .L174:
  cmp qword ptr [rbp-40], 0
  jne .L176
  .L174x:
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  jmp .L177
  .L176:
  call rt_trap_impossible
  .L177:
  .L175:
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
  .L178:
  lea rax, [rip + .Llit_3]
  mov qword ptr [rbp-32], rax
  mov rdi, [rbp-16]
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Bytes_x46_lenOf
  mov qword ptr [rbp-40], rax
  mov rdi, [rbp-40]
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
  mov rdx, [rbp-64]
  mov qword ptr [rdx], 1
  mov rax, [rbp-48]
  mov rdx, [rbp-64]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-56]
  mov rdx, [rbp-64]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-64]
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
  .L179:
  mov rax, [rbp-16]
  mov qword ptr [rbp-32], rax
  mov rdx, [rbp-32]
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
  mov rsi, [rbp-72]
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Bytes_x46_encStr
  mov qword ptr [rbp-80], rax
  mov rdi, [rbp-56]
  mov rsi, [rbp-80]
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
  .L180:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 1
  jne .L181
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
  mov rsi, [rbp-72]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Frontend_x46_Canonical_x46_Ast_x46_encClassParam
  .L181:
  cmp qword ptr [rbp-40], 0
  jne .L183
  .L181x:
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  jmp .L184
  .L183:
  call rt_trap_impossible
  .L184:
  .L182:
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
  .L185:
  lea rax, [rip + .Llit_3]
  mov qword ptr [rbp-32], rax
  mov rdi, [rbp-16]
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Bytes_x46_lenOf
  mov qword ptr [rbp-40], rax
  mov rdi, [rbp-40]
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
  mov rdx, [rbp-64]
  mov qword ptr [rdx], 1
  mov rax, [rbp-48]
  mov rdx, [rbp-64]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-56]
  mov rdx, [rbp-64]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-64]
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
  .L186:
  mov rax, [rbp-16]
  mov qword ptr [rbp-32], rax
  mov rdx, [rbp-32]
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
  mov rsi, [rbp-80]
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Bytes_x46_encStr
  mov qword ptr [rbp-88], rax
  mov rdi, [rbp-64]
  mov rsi, [rbp-88]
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
  .L187:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 1
  jne .L188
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
  mov rsi, [rbp-72]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Frontend_x46_Canonical_x46_Ast_x46_encClassMethod
  .L188:
  cmp qword ptr [rbp-40], 0
  jne .L190
  .L188x:
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  jmp .L191
  .L190:
  call rt_trap_impossible
  .L191:
  .L189:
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
  .L192:
  lea rax, [rip + .Llit_3]
  mov qword ptr [rbp-32], rax
  mov rdi, [rbp-16]
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Bytes_x46_lenOf
  mov qword ptr [rbp-40], rax
  mov rdi, [rbp-40]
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
  mov rdx, [rbp-64]
  mov qword ptr [rdx], 1
  mov rax, [rbp-48]
  mov rdx, [rbp-64]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-56]
  mov rdx, [rbp-64]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-64]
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
  .L193:
  lea rax, [rip + .Llit_3]
  mov qword ptr [rbp-32], rax
  mov rdi, [rbp-16]
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Bytes_x46_lenOf
  mov qword ptr [rbp-40], rax
  mov rdi, [rbp-40]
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
  mov rdx, [rbp-64]
  mov qword ptr [rdx], 1
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rdx, [rbp-64]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov rdx, [rbp-64]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-64]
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
  .L194:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 1
  jne .L195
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
  mov rsi, [rbp-72]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Frontend_x46_Canonical_x46_Ast_x46_encDecl
  .L195:
  cmp qword ptr [rbp-40], 0
  jne .L197
  .L195x:
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  jmp .L198
  .L197:
  call rt_trap_impossible
  .L198:
  .L196:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Frontend_x46_Canonical_x46_Ast_x46_encDecl
vuna_Vuna_x46_Compiler_x46_Frontend_x46_Canonical_x46_Ast_x46_encDecl:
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
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L199:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 7
  jne .L200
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
  mov rsi, [rbp-104]
  mov qword ptr [rbp-104], 0
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Canonical_x46_Ast_x46_encExpr
  mov qword ptr [rbp-112], rax
  mov rdi, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov rsi, [rbp-112]
  mov qword ptr [rbp-112], 0
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Canonical_x46_Ast_x46_encExprList
  mov qword ptr [rbp-120], rax
  mov rdi, [rbp-80]
  mov rsi, [rbp-120]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Bytes_x46_encTag
  .L200:
  cmp qword ptr [rbp-40], 6
  jne .L202
  .L200x:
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
  mov rsi, [rbp-200]
  mov qword ptr [rbp-200], 0
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Canonical_x46_Ast_x46_encExprList
  mov qword ptr [rbp-208], rax
  mov rdi, [rbp-184]
  mov qword ptr [rbp-184], 0
  mov rsi, [rbp-208]
  mov qword ptr [rbp-208], 0
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Canonical_x46_Ast_x46_encClassParamList
  mov qword ptr [rbp-216], rax
  mov rdi, [rbp-176]
  mov qword ptr [rbp-176], 0
  mov rsi, [rbp-216]
  mov qword ptr [rbp-216], 0
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Bytes_x46_encStr
  mov qword ptr [rbp-224], rax
  mov rdi, [rbp-168]
  mov rsi, [rbp-224]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Bytes_x46_encTag
  .L202:
  cmp qword ptr [rbp-40], 5
  jne .L204
  .L202x:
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
  mov rsi, [rbp-336]
  mov qword ptr [rbp-336], 0
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Bytes_x46_encBool
  mov qword ptr [rbp-344], rax
  mov rdi, [rbp-320]
  mov qword ptr [rbp-320], 0
  mov rsi, [rbp-344]
  mov qword ptr [rbp-344], 0
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Canonical_x46_Ast_x46_encStrList
  mov qword ptr [rbp-352], rax
  mov rdi, [rbp-312]
  mov qword ptr [rbp-312], 0
  mov rsi, [rbp-352]
  mov qword ptr [rbp-352], 0
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Canonical_x46_Ast_x46_encFieldList
  mov qword ptr [rbp-360], rax
  mov rdi, [rbp-304]
  mov qword ptr [rbp-304], 0
  mov rsi, [rbp-360]
  mov qword ptr [rbp-360], 0
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Canonical_x46_Ast_x46_encStrList
  mov qword ptr [rbp-368], rax
  mov rdi, [rbp-296]
  mov qword ptr [rbp-296], 0
  mov rsi, [rbp-368]
  mov qword ptr [rbp-368], 0
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Bytes_x46_encStr
  mov qword ptr [rbp-376], rax
  mov rdi, [rbp-288]
  mov rsi, [rbp-376]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Bytes_x46_encTag
  .L204:
  cmp qword ptr [rbp-40], 4
  jne .L206
  .L204x:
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
  mov rsi, [rbp-440]
  mov qword ptr [rbp-440], 0
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Canonical_x46_Ast_x46_encPatList
  mov qword ptr [rbp-448], rax
  mov rdi, [rbp-424]
  mov qword ptr [rbp-424], 0
  mov rsi, [rbp-448]
  mov qword ptr [rbp-448], 0
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Bytes_x46_encStr
  mov qword ptr [rbp-456], rax
  mov rdi, [rbp-416]
  mov rsi, [rbp-456]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Bytes_x46_encTag
  .L206:
  cmp qword ptr [rbp-40], 3
  jne .L208
  .L206x:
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
  mov rsi, [rbp-520]
  mov qword ptr [rbp-520], 0
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Canonical_x46_Ast_x46_encExprList
  mov qword ptr [rbp-528], rax
  mov rdi, [rbp-504]
  mov qword ptr [rbp-504], 0
  mov rsi, [rbp-528]
  mov qword ptr [rbp-528], 0
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Bytes_x46_encStr
  mov qword ptr [rbp-536], rax
  mov rdi, [rbp-496]
  mov rsi, [rbp-536]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Bytes_x46_encTag
  .L208:
  cmp qword ptr [rbp-40], 2
  jne .L210
  .L208x:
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
  mov rsi, [rbp-600]
  mov qword ptr [rbp-600], 0
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Bytes_x46_encStr
  mov qword ptr [rbp-608], rax
  mov rdi, [rbp-584]
  mov qword ptr [rbp-584], 0
  mov rsi, [rbp-608]
  mov qword ptr [rbp-608], 0
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Bytes_x46_encStr
  mov qword ptr [rbp-616], rax
  mov rdi, [rbp-576]
  mov rsi, [rbp-616]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Bytes_x46_encTag
  .L210:
  cmp qword ptr [rbp-40], 1
  jne .L212
  .L210x:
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
  mov rsi, [rbp-664]
  mov qword ptr [rbp-664], 0
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Bytes_x46_encStr
  mov qword ptr [rbp-672], rax
  mov rdi, [rbp-648]
  mov rsi, [rbp-672]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Bytes_x46_encTag
  .L212:
  cmp qword ptr [rbp-40], 0
  jne .L214
  .L212x:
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
  mov rsi, [rbp-832]
  mov qword ptr [rbp-832], 0
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Canonical_x46_Ast_x46_encDataStyle
  mov qword ptr [rbp-840], rax
  mov rdi, [rbp-816]
  mov qword ptr [rbp-816], 0
  mov rsi, [rbp-840]
  mov qword ptr [rbp-840], 0
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Canonical_x46_Ast_x46_encDataKind
  mov qword ptr [rbp-848], rax
  mov rdi, [rbp-808]
  mov rsi, [rbp-848]
  mov qword ptr [rbp-848], 0
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Bytes_x46_encBool
  mov qword ptr [rbp-856], rax
  mov rdi, [rbp-800]
  mov qword ptr [rbp-800], 0
  mov rsi, [rbp-856]
  mov qword ptr [rbp-856], 0
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Canonical_x46_Ast_x46_encStrList
  mov qword ptr [rbp-864], rax
  mov rdi, [rbp-792]
  mov qword ptr [rbp-792], 0
  mov rsi, [rbp-864]
  mov qword ptr [rbp-864], 0
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Canonical_x46_Ast_x46_encCtorList
  mov qword ptr [rbp-872], rax
  mov rdi, [rbp-784]
  mov qword ptr [rbp-784], 0
  mov rsi, [rbp-872]
  mov qword ptr [rbp-872], 0
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Canonical_x46_Ast_x46_encExpr
  mov qword ptr [rbp-880], rax
  mov rdi, [rbp-776]
  mov qword ptr [rbp-776], 0
  mov rsi, [rbp-880]
  mov qword ptr [rbp-880], 0
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Canonical_x46_Ast_x46_encStrList
  mov qword ptr [rbp-888], rax
  mov rdi, [rbp-768]
  mov qword ptr [rbp-768], 0
  mov rsi, [rbp-888]
  mov qword ptr [rbp-888], 0
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Bytes_x46_encStr
  mov qword ptr [rbp-896], rax
  mov rdi, [rbp-760]
  mov rsi, [rbp-896]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Bytes_x46_encTag
  .L214:
  call rt_trap_impossible
  .L215:
  .L213:
  .L211:
  .L209:
  .L207:
  .L205:
  .L203:
  .L201:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Frontend_x46_Canonical_x46_Ast_x46_decQty
vuna_Vuna_x46_Compiler_x46_Frontend_x46_Canonical_x46_Ast_x46_decQty:
  push rbp
  mov rbp, rsp
  sub rsp, 208
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L216:
  mov rax, [rbp-16]
  test rax, rax
  jg .L217
  call rt_alloc16
  mov qword ptr [rbp-32], rax
  mov rdx, [rbp-32]
  mov qword ptr [rdx], 0
  mov rax, [rbp-32]
  jmp .L218
  .L217:
  mov rdi, [rbp-16]
  mov rsi, [rbp-24]
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Bytes_x46_decTag
  mov qword ptr [rbp-48], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-56], rax
  cmp qword ptr [rbp-56], 1
  jne .L219
  mov rdx, [rbp-48]
  mov rax, [rdx+8]
  mov qword ptr [rbp-72], rax
  mov rdx, [rbp-72]
  mov rax, [rdx]
  mov qword ptr [rbp-80], rax
  mov rdx, [rbp-72]
  mov rax, [rdx+8]
  mov qword ptr [rbp-88], rax
  mov rax, [rbp-80]
  test rax, rax
  jne .L221
  call rt_alloc16
  mov qword ptr [rbp-96], rax
  mov rdx, [rbp-96]
  mov qword ptr [rdx], 0
  mov rax, [rbp-96]
  mov qword ptr [rbp-104], rax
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
  mov rax, [rbp-120]
  mov qword ptr [rbp-128], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-136], rax
  mov rdx, [rbp-136]
  mov qword ptr [rdx], 1
  mov rax, [rbp-128]
  mov rdx, [rbp-136]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-136]
  jmp .L222
  .L221:
  mov rax, [rbp-80]
  cmp rax, 1
  jne .L223
  call rt_alloc16
  mov qword ptr [rbp-144], rax
  mov rdx, [rbp-144]
  mov qword ptr [rdx], 1
  mov rax, [rbp-144]
  mov qword ptr [rbp-152], rax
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
  mov rax, [rbp-168]
  mov qword ptr [rbp-176], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-184], rax
  mov rdx, [rbp-184]
  mov qword ptr [rdx], 1
  mov rax, [rbp-176]
  mov rdx, [rbp-184]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-184]
  jmp .L224
  .L223:
  call rt_alloc16
  mov qword ptr [rbp-192], rax
  mov rdx, [rbp-192]
  mov qword ptr [rdx], 0
  mov rax, [rbp-192]
  .L224:
  .L222:
  jmp .L220
  .L219:
  cmp qword ptr [rbp-56], 0
  jne .L225
  .L219x:
  call rt_alloc16
  mov qword ptr [rbp-200], rax
  mov rdx, [rbp-200]
  mov qword ptr [rdx], 0
  mov rax, [rbp-200]
  jmp .L226
  .L225:
  call rt_trap_impossible
  .L226:
  .L220:
  .L218:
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
  .L227:
  mov rax, [rbp-16]
  test rax, rax
  jg .L228
  call rt_alloc16
  mov qword ptr [rbp-32], rax
  mov rdx, [rbp-32]
  mov qword ptr [rdx], 0
  mov rax, [rbp-32]
  jmp .L229
  .L228:
  mov rdi, [rbp-16]
  mov rsi, [rbp-24]
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Bytes_x46_decTag
  mov qword ptr [rbp-48], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-56], rax
  cmp qword ptr [rbp-56], 1
  jne .L230
  mov rdx, [rbp-48]
  mov rax, [rdx+8]
  mov qword ptr [rbp-72], rax
  mov rdx, [rbp-72]
  mov rax, [rdx]
  mov qword ptr [rbp-80], rax
  mov rdx, [rbp-72]
  mov rax, [rdx+8]
  mov qword ptr [rbp-88], rax
  mov rax, [rbp-80]
  test rax, rax
  jne .L232
  call rt_alloc16
  mov qword ptr [rbp-96], rax
  mov rdx, [rbp-96]
  mov qword ptr [rdx], 0
  mov rax, [rbp-96]
  mov qword ptr [rbp-104], rax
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
  mov rax, [rbp-120]
  mov qword ptr [rbp-128], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-136], rax
  mov rdx, [rbp-136]
  mov qword ptr [rdx], 1
  mov rax, [rbp-128]
  mov rdx, [rbp-136]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-136]
  jmp .L233
  .L232:
  mov rax, [rbp-80]
  cmp rax, 1
  jne .L234
  call rt_alloc16
  mov qword ptr [rbp-144], rax
  mov rdx, [rbp-144]
  mov qword ptr [rdx], 1
  mov rax, [rbp-144]
  mov qword ptr [rbp-152], rax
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
  mov rax, [rbp-168]
  mov qword ptr [rbp-176], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-184], rax
  mov rdx, [rbp-184]
  mov qword ptr [rdx], 1
  mov rax, [rbp-176]
  mov rdx, [rbp-184]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-184]
  jmp .L235
  .L234:
  call rt_alloc16
  mov qword ptr [rbp-192], rax
  mov rdx, [rbp-192]
  mov qword ptr [rdx], 0
  mov rax, [rbp-192]
  .L235:
  .L233:
  jmp .L231
  .L230:
  cmp qword ptr [rbp-56], 0
  jne .L236
  .L230x:
  call rt_alloc16
  mov qword ptr [rbp-200], rax
  mov rdx, [rbp-200]
  mov qword ptr [rdx], 0
  mov rax, [rbp-200]
  jmp .L237
  .L236:
  call rt_trap_impossible
  .L237:
  .L231:
  .L229:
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
  .L238:
  mov rax, [rbp-16]
  test rax, rax
  jg .L239
  call rt_alloc16
  mov qword ptr [rbp-32], rax
  mov rdx, [rbp-32]
  mov qword ptr [rdx], 0
  mov rax, [rbp-32]
  jmp .L240
  .L239:
  mov rdi, [rbp-16]
  mov rsi, [rbp-24]
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Bytes_x46_decTag
  mov qword ptr [rbp-48], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-56], rax
  cmp qword ptr [rbp-56], 1
  jne .L241
  mov rdx, [rbp-48]
  mov rax, [rdx+8]
  mov qword ptr [rbp-72], rax
  mov rdx, [rbp-72]
  mov rax, [rdx]
  mov qword ptr [rbp-80], rax
  mov rdx, [rbp-72]
  mov rax, [rdx+8]
  mov qword ptr [rbp-88], rax
  mov rax, [rbp-80]
  test rax, rax
  jne .L243
  call rt_alloc16
  mov qword ptr [rbp-96], rax
  mov rdx, [rbp-96]
  mov qword ptr [rdx], 0
  mov rax, [rbp-96]
  mov qword ptr [rbp-104], rax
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
  mov rax, [rbp-120]
  mov qword ptr [rbp-128], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-136], rax
  mov rdx, [rbp-136]
  mov qword ptr [rdx], 1
  mov rax, [rbp-128]
  mov rdx, [rbp-136]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-136]
  jmp .L244
  .L243:
  mov rax, [rbp-80]
  cmp rax, 1
  jne .L245
  call rt_alloc16
  mov qword ptr [rbp-144], rax
  mov rdx, [rbp-144]
  mov qword ptr [rdx], 1
  mov rax, [rbp-144]
  mov qword ptr [rbp-152], rax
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
  mov rax, [rbp-168]
  mov qword ptr [rbp-176], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-184], rax
  mov rdx, [rbp-184]
  mov qword ptr [rdx], 1
  mov rax, [rbp-176]
  mov rdx, [rbp-184]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-184]
  jmp .L246
  .L245:
  call rt_alloc16
  mov qword ptr [rbp-192], rax
  mov rdx, [rbp-192]
  mov qword ptr [rdx], 0
  mov rax, [rbp-192]
  .L246:
  .L244:
  jmp .L242
  .L241:
  cmp qword ptr [rbp-56], 0
  jne .L247
  .L241x:
  call rt_alloc16
  mov qword ptr [rbp-200], rax
  mov rdx, [rbp-200]
  mov qword ptr [rdx], 0
  mov rax, [rbp-200]
  jmp .L248
  .L247:
  call rt_trap_impossible
  .L248:
  .L242:
  .L240:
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
  .L249:
  test r12, r12
  jg .L250
  .L249x:
  call rt_alloc16
  mov qword ptr [rbp-40], rax
  mov rdx, [rbp-40]
  mov qword ptr [rdx], 0
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  jmp .L251
  .L250:
  mov rdi, [rbp-32]
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Bytes_x46_curChar
  mov qword ptr [rbp-48], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-56], rax
  cmp qword ptr [rbp-56], 0
  jne .L252
  call rt_alloc16
  mov qword ptr [rbp-64], rax
  mov rdx, [rbp-64]
  mov qword ptr [rdx], 0
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], 0
  jmp .L253
  .L252:
  cmp qword ptr [rbp-56], 1
  jne .L254
  .L252x:
  mov rdx, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-72], rax
  cmp rax, 58
  jne .L256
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
  mov rax, [rbp-96]
  mov qword ptr [rbp-96], 0
  mov qword ptr [rbp-104], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-112], rax
  mov rdx, [rbp-112]
  mov qword ptr [rdx], 1
  mov rax, [rbp-104]
  mov qword ptr [rbp-104], 0
  mov rdx, [rbp-112]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-112]
  mov qword ptr [rbp-112], 0
  jmp .L257
  .L256:
  mov rax, [rbp-72]
  cmp rax, 48
  jl .L258
  xor rax, rax
  mov r11, [rbp-72]
  cmp r11, 57
  setle al
  jmp .L259
  .L258:
  mov rax, 0
  .L259:
  test rax, rax
  je .L260
  .L259x:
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
  jmp .L249
  .L260:
  call rt_alloc16
  mov qword ptr [rbp-120], rax
  mov rdx, [rbp-120]
  mov qword ptr [rdx], 0
  mov rax, [rbp-120]
  .L261:
  .L257:
  jmp .L255
  .L254:
  call rt_trap_impossible
  .L255:
  .L253:
  .L251:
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
  .L262:
  mov rax, [rbp-16]
  test rax, rax
  jg .L263
  call rt_alloc16
  mov qword ptr [rbp-32], rax
  mov rdx, [rbp-32]
  mov qword ptr [rdx], 0
  mov rax, [rbp-32]
  jmp .L264
  .L263:
  mov rdi, [rbp-24]
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Bytes_x46_curChar
  mov qword ptr [rbp-48], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-56], rax
  cmp qword ptr [rbp-56], 1
  jne .L265
  mov rdx, [rbp-48]
  mov rax, [rdx+8]
  cmp rax, 91
  jne .L267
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
  mov rdx, [rbp-88]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Frontend_x46_Canonical_x46_Ast_x46_decListDigits
  .L267:
  call rt_alloc16
  mov qword ptr [rbp-96], rax
  mov rdx, [rbp-96]
  mov qword ptr [rdx], 0
  mov rax, [rbp-96]
  .L268:
  jmp .L266
  .L265:
  call rt_alloc16
  mov qword ptr [rbp-104], rax
  mov rdx, [rbp-104]
  mov qword ptr [rdx], 0
  mov rax, [rbp-104]
  .L266:
  .L264:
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
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L269:
  mov rax, [rbp-16]
  test rax, rax
  jg .L270
  call rt_alloc16
  mov qword ptr [rbp-32], rax
  mov rdx, [rbp-32]
  mov qword ptr [rdx], 0
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  jmp .L271
  .L270:
  mov rdi, [rbp-16]
  mov rsi, [rbp-24]
  mov qword ptr [rbp-24], 0
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Bytes_x46_decTag
  mov qword ptr [rbp-48], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-56], rax
  cmp qword ptr [rbp-56], 1
  jne .L272
  mov rdx, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-72], rax
  mov rdx, [rbp-72]
  mov rax, [rdx]
  mov qword ptr [rbp-80], rax
  mov rdx, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-88], rax
  mov rax, [rbp-80]
  mov qword ptr [rbp-80], 0
  cmp rax, 6
  ja .L282
  lea r11, [rip + .L281]
  jmp qword ptr [r11+rax*8]
  .p2align 3
  .L281:
  .quad .L274
  .quad .L275
  .quad .L276
  .quad .L277
  .quad .L278
  .quad .L279
  .quad .L280
  .L274:
  mov rax, [rbp-16]
  sub rax, 1
  mov qword ptr [rbp-96], rax
  mov rax, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov qword ptr [rbp-104], rax
  mov rdi, [rbp-96]
  mov rsi, [rbp-104]
  mov qword ptr [rbp-104], 0
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Bytes_x46_decStr
  mov qword ptr [rbp-120], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-128], rax
  cmp qword ptr [rbp-128], 1
  jne .L284
  mov rdx, [rbp-120]
  mov qword ptr [rbp-120], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-144], rax
  mov rdx, [rbp-144]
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
  mov rdx, [rbp-184]
  mov qword ptr [rdx], 0
  mov rax, [rbp-168]
  mov qword ptr [rbp-168], 0
  mov rdx, [rbp-184]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-176]
  mov qword ptr [rbp-176], 0
  mov rdx, [rbp-184]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-184]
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
  mov rax, [rbp-208]
  mov qword ptr [rbp-208], 0
  mov qword ptr [rbp-216], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-224], rax
  mov rdx, [rbp-224]
  mov qword ptr [rdx], 1
  mov rax, [rbp-216]
  mov qword ptr [rbp-216], 0
  mov rdx, [rbp-224]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-224]
  mov qword ptr [rbp-224], 0
  jmp .L285
  .L284:
  cmp qword ptr [rbp-128], 0
  jne .L286
  .L284x:
  call rt_alloc16
  mov qword ptr [rbp-232], rax
  mov rdx, [rbp-232]
  mov qword ptr [rdx], 0
  mov rax, [rbp-232]
  mov qword ptr [rbp-232], 0
  jmp .L287
  .L286:
  call rt_trap_impossible
  .L287:
  .L285:
  jmp .L283
  .L275:
  mov rax, [rbp-16]
  sub rax, 1
  mov qword ptr [rbp-240], rax
  mov rax, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov qword ptr [rbp-248], rax
  mov rdi, [rbp-240]
  mov rsi, [rbp-248]
  mov qword ptr [rbp-248], 0
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Bytes_x46_decStr
  mov qword ptr [rbp-264], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-272], rax
  cmp qword ptr [rbp-272], 1
  jne .L288
  mov rdx, [rbp-264]
  mov qword ptr [rbp-264], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-288], rax
  mov rdx, [rbp-288]
  mov rax, [rdx]
  mov qword ptr [rbp-296], rax
  mov rdx, [rbp-288]
  mov qword ptr [rbp-288], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-304], rax
  mov rax, [rbp-16]
  sub rax, 1
  mov qword ptr [rbp-312], rax
  mov rax, [rbp-304]
  mov qword ptr [rbp-304], 0
  mov qword ptr [rbp-320], rax
  mov rdi, [rbp-312]
  mov rsi, [rbp-320]
  mov qword ptr [rbp-320], 0
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Canonical_x46_Ast_x46_decPat
  mov qword ptr [rbp-336], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-344], rax
  cmp qword ptr [rbp-344], 1
  jne .L290
  mov rdx, [rbp-336]
  mov qword ptr [rbp-336], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-360], rax
  mov rdx, [rbp-360]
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
  mov rdx, [rbp-408]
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
  mov rax, [rbp-408]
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
  mov rax, [rbp-432]
  mov qword ptr [rbp-432], 0
  mov qword ptr [rbp-440], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-448], rax
  mov rdx, [rbp-448]
  mov qword ptr [rdx], 1
  mov rax, [rbp-440]
  mov qword ptr [rbp-440], 0
  mov rdx, [rbp-448]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-448]
  mov qword ptr [rbp-448], 0
  jmp .L291
  .L290:
  cmp qword ptr [rbp-344], 0
  jne .L292
  .L290x:
  call rt_alloc16
  mov qword ptr [rbp-456], rax
  mov rdx, [rbp-456]
  mov qword ptr [rdx], 0
  mov rax, [rbp-456]
  mov qword ptr [rbp-456], 0
  jmp .L293
  .L292:
  call rt_trap_impossible
  .L293:
  .L291:
  jmp .L289
  .L288:
  cmp qword ptr [rbp-272], 0
  jne .L294
  .L288x:
  call rt_alloc16
  mov qword ptr [rbp-464], rax
  mov rdx, [rbp-464]
  mov qword ptr [rdx], 0
  mov rax, [rbp-464]
  mov qword ptr [rbp-464], 0
  jmp .L295
  .L294:
  call rt_trap_impossible
  .L295:
  .L289:
  jmp .L283
  .L276:
  mov rdi, [rip + rt_caf_Vuna_x46_Compiler_x46_Frontend_x46_Canonical_x46_Ast_x46_noSpan]
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Ast_x46_detachedNodeRef
  mov qword ptr [rbp-472], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-480], rax
  mov rdx, [rbp-480]
  mov qword ptr [rdx], 2
  mov rax, [rbp-472]
  mov qword ptr [rbp-472], 0
  mov rdx, [rbp-480]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-480]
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
  mov rax, [rbp-504]
  mov qword ptr [rbp-504], 0
  mov qword ptr [rbp-512], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-520], rax
  mov rdx, [rbp-520]
  mov qword ptr [rdx], 1
  mov rax, [rbp-512]
  mov qword ptr [rbp-512], 0
  mov rdx, [rbp-520]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-520]
  mov qword ptr [rbp-520], 0
  jmp .L283
  .L277:
  mov rax, [rbp-16]
  sub rax, 1
  mov qword ptr [rbp-528], rax
  mov rax, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov qword ptr [rbp-536], rax
  mov rdi, [rbp-528]
  mov rsi, [rbp-536]
  mov qword ptr [rbp-536], 0
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Bytes_x46_decStr
  mov qword ptr [rbp-552], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-560], rax
  cmp qword ptr [rbp-560], 1
  jne .L296
  mov rdx, [rbp-552]
  mov qword ptr [rbp-552], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-576], rax
  mov rdx, [rbp-576]
  mov rax, [rdx]
  mov qword ptr [rbp-584], rax
  mov rdx, [rbp-576]
  mov qword ptr [rbp-576], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-592], rax
  mov rax, [rbp-16]
  sub rax, 1
  mov qword ptr [rbp-600], rax
  mov rax, [rbp-592]
  mov qword ptr [rbp-592], 0
  mov qword ptr [rbp-608], rax
  mov rdi, [rbp-600]
  mov rsi, [rbp-608]
  mov qword ptr [rbp-608], 0
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Canonical_x46_Ast_x46_decPatList
  mov qword ptr [rbp-624], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-632], rax
  cmp qword ptr [rbp-632], 1
  jne .L298
  mov rdx, [rbp-624]
  mov qword ptr [rbp-624], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-648], rax
  mov rdx, [rbp-648]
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
  mov rdx, [rbp-696]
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
  mov rax, [rbp-696]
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
  mov rax, [rbp-720]
  mov qword ptr [rbp-720], 0
  mov qword ptr [rbp-728], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-736], rax
  mov rdx, [rbp-736]
  mov qword ptr [rdx], 1
  mov rax, [rbp-728]
  mov qword ptr [rbp-728], 0
  mov rdx, [rbp-736]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-736]
  mov qword ptr [rbp-736], 0
  jmp .L299
  .L298:
  cmp qword ptr [rbp-632], 0
  jne .L300
  .L298x:
  call rt_alloc16
  mov qword ptr [rbp-744], rax
  mov rdx, [rbp-744]
  mov qword ptr [rdx], 0
  mov rax, [rbp-744]
  mov qword ptr [rbp-744], 0
  jmp .L301
  .L300:
  call rt_trap_impossible
  .L301:
  .L299:
  jmp .L297
  .L296:
  cmp qword ptr [rbp-560], 0
  jne .L302
  .L296x:
  call rt_alloc16
  mov qword ptr [rbp-752], rax
  mov rdx, [rbp-752]
  mov qword ptr [rdx], 0
  mov rax, [rbp-752]
  mov qword ptr [rbp-752], 0
  jmp .L303
  .L302:
  call rt_trap_impossible
  .L303:
  .L297:
  jmp .L283
  .L278:
  mov rax, [rbp-16]
  sub rax, 1
  mov qword ptr [rbp-760], rax
  mov rax, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov qword ptr [rbp-768], rax
  mov rdi, [rbp-760]
  mov rsi, [rbp-768]
  mov qword ptr [rbp-768], 0
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Bytes_x46_decInt
  mov qword ptr [rbp-784], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-792], rax
  cmp qword ptr [rbp-792], 1
  jne .L304
  mov rdx, [rbp-784]
  mov qword ptr [rbp-784], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-808], rax
  mov rdx, [rbp-808]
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
  mov rdx, [rbp-848]
  mov qword ptr [rdx], 4
  mov rax, [rbp-832]
  mov qword ptr [rbp-832], 0
  mov rdx, [rbp-848]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-840]
  mov qword ptr [rbp-840], 0
  mov rdx, [rbp-848]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-848]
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
  mov rax, [rbp-872]
  mov qword ptr [rbp-872], 0
  mov qword ptr [rbp-880], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-888], rax
  mov rdx, [rbp-888]
  mov qword ptr [rdx], 1
  mov rax, [rbp-880]
  mov qword ptr [rbp-880], 0
  mov rdx, [rbp-888]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-888]
  mov qword ptr [rbp-888], 0
  jmp .L305
  .L304:
  cmp qword ptr [rbp-792], 0
  jne .L306
  .L304x:
  call rt_alloc16
  mov qword ptr [rbp-896], rax
  mov rdx, [rbp-896]
  mov qword ptr [rdx], 0
  mov rax, [rbp-896]
  mov qword ptr [rbp-896], 0
  jmp .L307
  .L306:
  call rt_trap_impossible
  .L307:
  .L305:
  jmp .L283
  .L279:
  mov rax, [rbp-16]
  sub rax, 1
  mov qword ptr [rbp-904], rax
  mov rax, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov qword ptr [rbp-912], rax
  mov rdi, [rbp-904]
  mov rsi, [rbp-912]
  mov qword ptr [rbp-912], 0
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Bytes_x46_decStr
  mov qword ptr [rbp-928], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-936], rax
  cmp qword ptr [rbp-936], 1
  jne .L308
  mov rdx, [rbp-928]
  mov qword ptr [rbp-928], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-952], rax
  mov rdx, [rbp-952]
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
  mov rdx, [rbp-992]
  mov qword ptr [rdx], 5
  mov rax, [rbp-976]
  mov qword ptr [rbp-976], 0
  mov rdx, [rbp-992]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-984]
  mov qword ptr [rbp-984], 0
  mov rdx, [rbp-992]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-992]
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
  mov rax, [rbp-1016]
  mov qword ptr [rbp-1016], 0
  mov qword ptr [rbp-1024], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1032], rax
  mov rdx, [rbp-1032]
  mov qword ptr [rdx], 1
  mov rax, [rbp-1024]
  mov qword ptr [rbp-1024], 0
  mov rdx, [rbp-1032]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1032]
  mov qword ptr [rbp-1032], 0
  jmp .L309
  .L308:
  cmp qword ptr [rbp-936], 0
  jne .L310
  .L308x:
  call rt_alloc16
  mov qword ptr [rbp-1040], rax
  mov rdx, [rbp-1040]
  mov qword ptr [rdx], 0
  mov rax, [rbp-1040]
  mov qword ptr [rbp-1040], 0
  jmp .L311
  .L310:
  call rt_trap_impossible
  .L311:
  .L309:
  jmp .L283
  .L280:
  mov rax, [rbp-16]
  sub rax, 1
  mov qword ptr [rbp-1048], rax
  mov rax, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov qword ptr [rbp-1056], rax
  mov rdi, [rbp-1048]
  mov rsi, [rbp-1056]
  mov qword ptr [rbp-1056], 0
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Bytes_x46_decStr
  mov qword ptr [rbp-1072], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-1080], rax
  cmp qword ptr [rbp-1080], 1
  jne .L312
  mov rdx, [rbp-1072]
  mov qword ptr [rbp-1072], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-1096], rax
  mov rdx, [rbp-1096]
  mov rax, [rdx]
  mov qword ptr [rbp-1104], rax
  mov rdx, [rbp-1096]
  mov qword ptr [rbp-1096], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-1112], rax
  lea rax, [rip + vuna_static_vuna_gv_Vuna_x46_Compiler_x46_Frontend_x46_Canonical_x46_Ast_x46_decStrPat_2]
  mov qword ptr [rbp-1120], rax
  mov rax, [rbp-16]
  sub rax, 1
  mov qword ptr [rbp-1128], rax
  mov rax, [rbp-1112]
  mov qword ptr [rbp-1112], 0
  mov qword ptr [rbp-1136], rax
  mov rdi, [rbp-1120]
  mov qword ptr [rbp-1120], 0
  mov rsi, [rbp-1128]
  mov rdx, [rbp-1136]
  mov qword ptr [rbp-1136], 0
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Bytes_x46_decList
  mov qword ptr [rbp-1152], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-1160], rax
  cmp qword ptr [rbp-1160], 1
  jne .L314
  mov rdx, [rbp-1152]
  mov qword ptr [rbp-1152], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-1176], rax
  mov rdx, [rbp-1176]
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
  mov rdx, [rbp-1224]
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
  mov rax, [rbp-1224]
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
  mov rax, [rbp-1248]
  mov qword ptr [rbp-1248], 0
  mov qword ptr [rbp-1256], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1264], rax
  mov rdx, [rbp-1264]
  mov qword ptr [rdx], 1
  mov rax, [rbp-1256]
  mov qword ptr [rbp-1256], 0
  mov rdx, [rbp-1264]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1264]
  mov qword ptr [rbp-1264], 0
  jmp .L315
  .L314:
  cmp qword ptr [rbp-1160], 0
  jne .L316
  .L314x:
  call rt_alloc16
  mov qword ptr [rbp-1272], rax
  mov rdx, [rbp-1272]
  mov qword ptr [rdx], 0
  mov rax, [rbp-1272]
  mov qword ptr [rbp-1272], 0
  jmp .L317
  .L316:
  call rt_trap_impossible
  .L317:
  .L315:
  jmp .L313
  .L312:
  cmp qword ptr [rbp-1080], 0
  jne .L318
  .L312x:
  call rt_alloc16
  mov qword ptr [rbp-1280], rax
  mov rdx, [rbp-1280]
  mov qword ptr [rdx], 0
  mov rax, [rbp-1280]
  mov qword ptr [rbp-1280], 0
  jmp .L319
  .L318:
  call rt_trap_impossible
  .L319:
  .L313:
  jmp .L283
  .L282:
  call rt_alloc16
  mov qword ptr [rbp-1288], rax
  mov rdx, [rbp-1288]
  mov qword ptr [rdx], 0
  mov rax, [rbp-1288]
  .L283:
  jmp .L273
  .L272:
  cmp qword ptr [rbp-56], 0
  jne .L320
  .L272x:
  call rt_alloc16
  mov qword ptr [rbp-1296], rax
  mov rdx, [rbp-1296]
  mov qword ptr [rdx], 0
  mov rax, [rbp-1296]
  mov qword ptr [rbp-1296], 0
  jmp .L321
  .L320:
  call rt_trap_impossible
  .L321:
  .L273:
  .L271:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Frontend_x46_Canonical_x46_Ast_x46_decStrPat
vuna_Vuna_x46_Compiler_x46_Frontend_x46_Canonical_x46_Ast_x46_decStrPat:
  push rbp
  mov rbp, rsp
  sub rsp, 256
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-152], 0
  mov qword ptr [rbp-128], 0
  mov qword ptr [rbp-80], 0
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L322:
  mov rax, [rbp-16]
  test rax, rax
  jg .L323
  call rt_alloc16
  mov qword ptr [rbp-32], rax
  mov rdx, [rbp-32]
  mov qword ptr [rdx], 0
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  jmp .L324
  .L323:
  mov rax, [rbp-16]
  sub rax, 1
  mov qword ptr [rbp-40], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-48], rax
  mov rdi, [rbp-40]
  mov rsi, [rbp-48]
  mov qword ptr [rbp-48], 0
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Bytes_x46_decStr
  mov qword ptr [rbp-64], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-72], rax
  cmp qword ptr [rbp-72], 1
  jne .L325
  mov rdx, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-88], rax
  mov rdx, [rbp-88]
  mov rax, [rdx]
  mov qword ptr [rbp-96], rax
  mov rdx, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-104], rax
  mov rax, [rbp-16]
  sub rax, 1
  mov qword ptr [rbp-112], rax
  mov rax, [rbp-104]
  mov qword ptr [rbp-104], 0
  mov qword ptr [rbp-120], rax
  mov rdi, [rbp-112]
  mov rsi, [rbp-120]
  mov qword ptr [rbp-120], 0
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Canonical_x46_Ast_x46_decPat
  mov qword ptr [rbp-136], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-144], rax
  cmp qword ptr [rbp-144], 1
  jne .L327
  mov rdx, [rbp-136]
  mov qword ptr [rbp-136], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-160], rax
  mov rdx, [rbp-160]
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
  mov rax, [rbp-200]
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
  mov rax, [rbp-224]
  mov qword ptr [rbp-224], 0
  mov qword ptr [rbp-232], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-240], rax
  mov rdx, [rbp-240]
  mov qword ptr [rdx], 1
  mov rax, [rbp-232]
  mov qword ptr [rbp-232], 0
  mov rdx, [rbp-240]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-240]
  mov qword ptr [rbp-240], 0
  jmp .L328
  .L327:
  cmp qword ptr [rbp-144], 0
  jne .L329
  .L327x:
  call rt_alloc16
  mov qword ptr [rbp-248], rax
  mov rdx, [rbp-248]
  mov qword ptr [rdx], 0
  mov rax, [rbp-248]
  mov qword ptr [rbp-248], 0
  jmp .L330
  .L329:
  call rt_trap_impossible
  .L330:
  .L328:
  jmp .L326
  .L325:
  cmp qword ptr [rbp-72], 0
  jne .L331
  .L325x:
  call rt_alloc16
  mov qword ptr [rbp-256], rax
  mov rdx, [rbp-256]
  mov qword ptr [rdx], 0
  mov rax, [rbp-256]
  mov qword ptr [rbp-256], 0
  jmp .L332
  .L331:
  call rt_trap_impossible
  .L332:
  .L326:
  .L324:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Frontend_x46_Canonical_x46_Ast_x46_decPatList
vuna_Vuna_x46_Compiler_x46_Frontend_x46_Canonical_x46_Ast_x46_decPatList:
  push rbp
  mov rbp, rsp
  sub rsp, 144
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-144], 0
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L333:
  mov rax, [rbp-16]
  test rax, rax
  jg .L334
  call rt_alloc16
  mov qword ptr [rbp-32], rax
  mov rdx, [rbp-32]
  mov qword ptr [rdx], 0
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  jmp .L335
  .L334:
  mov rdi, [rbp-16]
  mov rsi, [rbp-24]
  mov qword ptr [rbp-24], 0
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Canonical_x46_Ast_x46_decListHead
  mov qword ptr [rbp-48], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-56], rax
  cmp qword ptr [rbp-56], 1
  jne .L336
  mov rdx, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-72], rax
  mov rdx, [rbp-72]
  mov rax, [rdx]
  mov qword ptr [rbp-80], rax
  mov rdx, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-88], rax
  mov rax, [rbp-16]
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
  mov rdx, [rbp-120]
  mov qword ptr [rdx], 0
  mov rax, [rbp-120]
  mov qword ptr [rbp-120], 0
  mov qword ptr [rbp-128], rax
  mov rdi, [rbp-96]
  mov rsi, [rbp-104]
  mov qword ptr [rbp-104], 0
  mov rdx, [rbp-112]
  mov qword ptr [rbp-112], 0
  mov rcx, [rbp-128]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Frontend_x46_Canonical_x46_Ast_x46_decPatListItems
  .L336:
  cmp qword ptr [rbp-56], 0
  jne .L338
  .L336x:
  call rt_alloc16
  mov qword ptr [rbp-136], rax
  mov rdx, [rbp-136]
  mov qword ptr [rdx], 0
  mov rax, [rbp-136]
  mov qword ptr [rbp-136], 0
  jmp .L339
  .L338:
  call rt_trap_impossible
  .L339:
  .L337:
  .L335:
  mov rsp, rbp
  pop rbp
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
  .L340:
  test rbx, rbx
  jg .L341
  .L340x:
  call rt_alloc16
  mov qword ptr [rbp-48], rax
  mov rdx, [rbp-48]
  mov qword ptr [rdx], 0
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  jmp .L342
  .L341:
  test r12, r12
  jg .L343
  .L341x:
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
  mov rax, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov qword ptr [rbp-80], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-88], rax
  mov rdx, [rbp-88]
  mov qword ptr [rdx], 1
  mov rax, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov rdx, [rbp-88]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-88]
  mov qword ptr [rbp-88], 0
  jmp .L344
  .L343:
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-96], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-104], rax
  mov rdi, [rbp-96]
  mov rsi, [rbp-104]
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Canonical_x46_Ast_x46_decPat
  mov qword ptr [rbp-120], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-128], rax
  cmp qword ptr [rbp-128], 1
  jne .L345
  mov rdx, [rbp-120]
  mov qword ptr [rbp-120], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-144], rax
  mov rdx, [rbp-144]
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
  mov rdx, [rbp-184]
  mov qword ptr [rdx], 1
  mov rax, [rbp-168]
  mov rdx, [rbp-184]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-176]
  mov rdx, [rbp-184]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-184]
  mov qword ptr [rbp-40], rax
  jmp .L340
  .L345:
  cmp qword ptr [rbp-128], 0
  jne .L347
  .L345x:
  call rt_alloc16
  mov qword ptr [rbp-192], rax
  mov rdx, [rbp-192]
  mov qword ptr [rdx], 0
  mov rax, [rbp-192]
  mov qword ptr [rbp-192], 0
  jmp .L348
  .L347:
  call rt_trap_impossible
  .L348:
  .L346:
  .L344:
  .L342:
  mov rsp, rbp
  pop rbp
  pop r12
  pop rbx
  ret
.globl vuna_Vuna_x46_Compiler_x46_Frontend_x46_Canonical_x46_Ast_x46_decInterpPart
vuna_Vuna_x46_Compiler_x46_Frontend_x46_Canonical_x46_Ast_x46_decInterpPart:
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
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L349:
  mov rax, [rbp-16]
  test rax, rax
  jg .L350
  call rt_alloc16
  mov qword ptr [rbp-32], rax
  mov rdx, [rbp-32]
  mov qword ptr [rdx], 0
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  jmp .L351
  .L350:
  mov rdi, [rbp-16]
  mov rsi, [rbp-24]
  mov qword ptr [rbp-24], 0
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Bytes_x46_decTag
  mov qword ptr [rbp-48], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-56], rax
  cmp qword ptr [rbp-56], 1
  jne .L352
  mov rdx, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-72], rax
  mov rdx, [rbp-72]
  mov rax, [rdx]
  mov qword ptr [rbp-80], rax
  mov rdx, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-88], rax
  mov rax, [rbp-80]
  test rax, rax
  jne .L354
  mov rax, [rbp-16]
  sub rax, 1
  mov qword ptr [rbp-96], rax
  mov rax, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov qword ptr [rbp-104], rax
  mov rdi, [rbp-96]
  mov rsi, [rbp-104]
  mov qword ptr [rbp-104], 0
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Bytes_x46_decStr
  mov qword ptr [rbp-120], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-128], rax
  cmp qword ptr [rbp-128], 1
  jne .L356
  mov rdx, [rbp-120]
  mov qword ptr [rbp-120], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-144], rax
  mov rdx, [rbp-144]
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
  mov rdx, [rbp-176]
  mov qword ptr [rdx], 0
  mov rax, [rbp-168]
  mov qword ptr [rbp-168], 0
  mov rdx, [rbp-176]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-176]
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
  mov rax, [rbp-200]
  mov qword ptr [rbp-200], 0
  mov qword ptr [rbp-208], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-216], rax
  mov rdx, [rbp-216]
  mov qword ptr [rdx], 1
  mov rax, [rbp-208]
  mov qword ptr [rbp-208], 0
  mov rdx, [rbp-216]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-216]
  mov qword ptr [rbp-216], 0
  jmp .L357
  .L356:
  cmp qword ptr [rbp-128], 0
  jne .L358
  .L356x:
  call rt_alloc16
  mov qword ptr [rbp-224], rax
  mov rdx, [rbp-224]
  mov qword ptr [rdx], 0
  mov rax, [rbp-224]
  mov qword ptr [rbp-224], 0
  jmp .L359
  .L358:
  call rt_trap_impossible
  .L359:
  .L357:
  jmp .L355
  .L354:
  mov rax, [rbp-80]
  mov qword ptr [rbp-80], 0
  cmp rax, 1
  jne .L360
  mov rax, [rbp-16]
  sub rax, 1
  mov qword ptr [rbp-232], rax
  mov rax, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov qword ptr [rbp-240], rax
  mov rdi, [rbp-232]
  mov rsi, [rbp-240]
  mov qword ptr [rbp-240], 0
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Canonical_x46_Ast_x46_decExpr
  mov qword ptr [rbp-256], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-264], rax
  cmp qword ptr [rbp-264], 1
  jne .L362
  mov rdx, [rbp-256]
  mov qword ptr [rbp-256], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-280], rax
  mov rdx, [rbp-280]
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
  mov rdx, [rbp-312]
  mov qword ptr [rdx], 1
  mov rax, [rbp-304]
  mov qword ptr [rbp-304], 0
  mov rdx, [rbp-312]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-312]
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
  mov rax, [rbp-336]
  mov qword ptr [rbp-336], 0
  mov qword ptr [rbp-344], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-352], rax
  mov rdx, [rbp-352]
  mov qword ptr [rdx], 1
  mov rax, [rbp-344]
  mov qword ptr [rbp-344], 0
  mov rdx, [rbp-352]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-352]
  mov qword ptr [rbp-352], 0
  jmp .L363
  .L362:
  cmp qword ptr [rbp-264], 0
  jne .L364
  .L362x:
  call rt_alloc16
  mov qword ptr [rbp-360], rax
  mov rdx, [rbp-360]
  mov qword ptr [rdx], 0
  mov rax, [rbp-360]
  mov qword ptr [rbp-360], 0
  jmp .L365
  .L364:
  call rt_trap_impossible
  .L365:
  .L363:
  jmp .L361
  .L360:
  call rt_alloc16
  mov qword ptr [rbp-368], rax
  mov rdx, [rbp-368]
  mov qword ptr [rdx], 0
  mov rax, [rbp-368]
  .L361:
  .L355:
  jmp .L353
  .L352:
  cmp qword ptr [rbp-56], 0
  jne .L366
  .L352x:
  call rt_alloc16
  mov qword ptr [rbp-376], rax
  mov rdx, [rbp-376]
  mov qword ptr [rdx], 0
  mov rax, [rbp-376]
  mov qword ptr [rbp-376], 0
  jmp .L367
  .L366:
  call rt_trap_impossible
  .L367:
  .L353:
  .L351:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Frontend_x46_Canonical_x46_Ast_x46_decDoStmt
vuna_Vuna_x46_Compiler_x46_Frontend_x46_Canonical_x46_Ast_x46_decDoStmt:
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
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L368:
  mov rax, [rbp-16]
  test rax, rax
  jg .L369
  call rt_alloc16
  mov qword ptr [rbp-32], rax
  mov rdx, [rbp-32]
  mov qword ptr [rdx], 0
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  jmp .L370
  .L369:
  mov rdi, [rbp-16]
  mov rsi, [rbp-24]
  mov qword ptr [rbp-24], 0
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Bytes_x46_decTag
  mov qword ptr [rbp-48], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-56], rax
  cmp qword ptr [rbp-56], 1
  jne .L371
  mov rdx, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-72], rax
  mov rdx, [rbp-72]
  mov rax, [rdx]
  mov qword ptr [rbp-80], rax
  mov rdx, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-88], rax
  mov rax, [rbp-80]
  test rax, rax
  jne .L373
  mov rax, [rbp-16]
  sub rax, 1
  mov qword ptr [rbp-96], rax
  mov rax, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov qword ptr [rbp-104], rax
  mov rdi, [rbp-96]
  mov rsi, [rbp-104]
  mov qword ptr [rbp-104], 0
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Canonical_x46_Ast_x46_decPat
  mov qword ptr [rbp-120], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-128], rax
  cmp qword ptr [rbp-128], 1
  jne .L375
  mov rdx, [rbp-120]
  mov qword ptr [rbp-120], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-144], rax
  mov rdx, [rbp-144]
  mov rax, [rdx]
  mov qword ptr [rbp-152], rax
  mov rdx, [rbp-144]
  mov qword ptr [rbp-144], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-160], rax
  mov rax, [rbp-16]
  sub rax, 1
  mov qword ptr [rbp-168], rax
  mov rax, [rbp-160]
  mov qword ptr [rbp-160], 0
  mov qword ptr [rbp-176], rax
  mov rdi, [rbp-168]
  mov rsi, [rbp-176]
  mov qword ptr [rbp-176], 0
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Canonical_x46_Ast_x46_decExpr
  mov qword ptr [rbp-192], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-200], rax
  cmp qword ptr [rbp-200], 1
  jne .L377
  mov rdx, [rbp-192]
  mov qword ptr [rbp-192], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-216], rax
  mov rdx, [rbp-216]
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
  mov rdx, [rbp-264]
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
  mov rax, [rbp-264]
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
  mov rax, [rbp-288]
  mov qword ptr [rbp-288], 0
  mov qword ptr [rbp-296], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-304], rax
  mov rdx, [rbp-304]
  mov qword ptr [rdx], 1
  mov rax, [rbp-296]
  mov qword ptr [rbp-296], 0
  mov rdx, [rbp-304]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-304]
  mov qword ptr [rbp-304], 0
  jmp .L378
  .L377:
  cmp qword ptr [rbp-200], 0
  jne .L379
  .L377x:
  call rt_alloc16
  mov qword ptr [rbp-312], rax
  mov rdx, [rbp-312]
  mov qword ptr [rdx], 0
  mov rax, [rbp-312]
  mov qword ptr [rbp-312], 0
  jmp .L380
  .L379:
  call rt_trap_impossible
  .L380:
  .L378:
  jmp .L376
  .L375:
  cmp qword ptr [rbp-128], 0
  jne .L381
  .L375x:
  call rt_alloc16
  mov qword ptr [rbp-320], rax
  mov rdx, [rbp-320]
  mov qword ptr [rdx], 0
  mov rax, [rbp-320]
  mov qword ptr [rbp-320], 0
  jmp .L382
  .L381:
  call rt_trap_impossible
  .L382:
  .L376:
  jmp .L374
  .L373:
  mov rax, [rbp-80]
  cmp rax, 1
  jne .L383
  mov rax, [rbp-16]
  sub rax, 1
  mov qword ptr [rbp-328], rax
  mov rax, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov qword ptr [rbp-336], rax
  mov rdi, [rbp-328]
  mov rsi, [rbp-336]
  mov qword ptr [rbp-336], 0
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Canonical_x46_Ast_x46_decExpr
  mov qword ptr [rbp-352], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-360], rax
  cmp qword ptr [rbp-360], 1
  jne .L385
  mov rdx, [rbp-352]
  mov qword ptr [rbp-352], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-376], rax
  mov rdx, [rbp-376]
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
  mov rdx, [rbp-416]
  mov qword ptr [rdx], 1
  mov rax, [rbp-400]
  mov qword ptr [rbp-400], 0
  mov rdx, [rbp-416]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-408]
  mov qword ptr [rbp-408], 0
  mov rdx, [rbp-416]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-416]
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
  mov rax, [rbp-440]
  mov qword ptr [rbp-440], 0
  mov qword ptr [rbp-448], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-456], rax
  mov rdx, [rbp-456]
  mov qword ptr [rdx], 1
  mov rax, [rbp-448]
  mov qword ptr [rbp-448], 0
  mov rdx, [rbp-456]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-456]
  mov qword ptr [rbp-456], 0
  jmp .L386
  .L385:
  cmp qword ptr [rbp-360], 0
  jne .L387
  .L385x:
  call rt_alloc16
  mov qword ptr [rbp-464], rax
  mov rdx, [rbp-464]
  mov qword ptr [rdx], 0
  mov rax, [rbp-464]
  mov qword ptr [rbp-464], 0
  jmp .L388
  .L387:
  call rt_trap_impossible
  .L388:
  .L386:
  jmp .L384
  .L383:
  mov rax, [rbp-80]
  mov qword ptr [rbp-80], 0
  cmp rax, 2
  jne .L389
  lea rax, [rip + vuna_static_vuna_gv_Vuna_x46_Compiler_x46_Frontend_x46_Canonical_x46_Ast_x46_decBinding_2]
  mov qword ptr [rbp-472], rax
  mov rax, [rbp-16]
  sub rax, 1
  mov qword ptr [rbp-480], rax
  mov rax, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov qword ptr [rbp-488], rax
  mov rdi, [rbp-472]
  mov qword ptr [rbp-472], 0
  mov rsi, [rbp-480]
  mov rdx, [rbp-488]
  mov qword ptr [rbp-488], 0
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Bytes_x46_decList
  mov qword ptr [rbp-504], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-512], rax
  cmp qword ptr [rbp-512], 1
  jne .L391
  mov rdx, [rbp-504]
  mov qword ptr [rbp-504], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-528], rax
  mov rdx, [rbp-528]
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
  mov rdx, [rbp-568]
  mov qword ptr [rdx], 2
  mov rax, [rbp-552]
  mov qword ptr [rbp-552], 0
  mov rdx, [rbp-568]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-560]
  mov qword ptr [rbp-560], 0
  mov rdx, [rbp-568]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-568]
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
  mov rax, [rbp-592]
  mov qword ptr [rbp-592], 0
  mov qword ptr [rbp-600], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-608], rax
  mov rdx, [rbp-608]
  mov qword ptr [rdx], 1
  mov rax, [rbp-600]
  mov qword ptr [rbp-600], 0
  mov rdx, [rbp-608]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-608]
  mov qword ptr [rbp-608], 0
  jmp .L392
  .L391:
  cmp qword ptr [rbp-512], 0
  jne .L393
  .L391x:
  call rt_alloc16
  mov qword ptr [rbp-616], rax
  mov rdx, [rbp-616]
  mov qword ptr [rdx], 0
  mov rax, [rbp-616]
  mov qword ptr [rbp-616], 0
  jmp .L394
  .L393:
  call rt_trap_impossible
  .L394:
  .L392:
  jmp .L390
  .L389:
  call rt_alloc16
  mov qword ptr [rbp-624], rax
  mov rdx, [rbp-624]
  mov qword ptr [rdx], 0
  mov rax, [rbp-624]
  .L390:
  .L384:
  .L374:
  jmp .L372
  .L371:
  cmp qword ptr [rbp-56], 0
  jne .L395
  .L371x:
  call rt_alloc16
  mov qword ptr [rbp-632], rax
  mov rdx, [rbp-632]
  mov qword ptr [rdx], 0
  mov rax, [rbp-632]
  mov qword ptr [rbp-632], 0
  jmp .L396
  .L395:
  call rt_trap_impossible
  .L396:
  .L372:
  .L370:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Frontend_x46_Canonical_x46_Ast_x46_decExpr_lam436
vuna_Vuna_x46_Compiler_x46_Frontend_x46_Canonical_x46_Ast_x46_decExpr_lam436:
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
  mov rax, [rbp-40]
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
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L397:
  mov rax, [rbp-16]
  test rax, rax
  jg .L398
  call rt_alloc16
  mov qword ptr [rbp-32], rax
  mov rdx, [rbp-32]
  mov qword ptr [rdx], 0
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  jmp .L399
  .L398:
  mov rdi, [rbp-16]
  mov rsi, [rbp-24]
  mov qword ptr [rbp-24], 0
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Bytes_x46_decTag
  mov qword ptr [rbp-48], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-56], rax
  cmp qword ptr [rbp-56], 1
  jne .L400
  mov rdx, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-72], rax
  mov rdx, [rbp-72]
  mov rax, [rdx]
  mov qword ptr [rbp-80], rax
  mov rdx, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-88], rax
  mov rax, [rbp-80]
  mov qword ptr [rbp-80], 0
  cmp rax, 14
  ja .L418
  lea r11, [rip + .L417]
  jmp qword ptr [r11+rax*8]
  .p2align 3
  .L417:
  .quad .L402
  .quad .L403
  .quad .L404
  .quad .L405
  .quad .L406
  .quad .L407
  .quad .L408
  .quad .L409
  .quad .L410
  .quad .L411
  .quad .L412
  .quad .L413
  .quad .L414
  .quad .L415
  .quad .L416
  .L402:
  mov rax, [rbp-16]
  sub rax, 1
  mov qword ptr [rbp-96], rax
  mov rax, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov qword ptr [rbp-104], rax
  mov rdi, [rbp-96]
  mov rsi, [rbp-104]
  mov qword ptr [rbp-104], 0
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Bytes_x46_decStr
  mov qword ptr [rbp-120], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-128], rax
  cmp qword ptr [rbp-128], 1
  jne .L420
  mov rdx, [rbp-120]
  mov qword ptr [rbp-120], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-144], rax
  mov rdx, [rbp-144]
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
  mov rdx, [rbp-184]
  mov qword ptr [rdx], 0
  mov rax, [rbp-168]
  mov qword ptr [rbp-168], 0
  mov rdx, [rbp-184]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-176]
  mov qword ptr [rbp-176], 0
  mov rdx, [rbp-184]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-184]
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
  mov rax, [rbp-208]
  mov qword ptr [rbp-208], 0
  mov qword ptr [rbp-216], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-224], rax
  mov rdx, [rbp-224]
  mov qword ptr [rdx], 1
  mov rax, [rbp-216]
  mov qword ptr [rbp-216], 0
  mov rdx, [rbp-224]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-224]
  mov qword ptr [rbp-224], 0
  jmp .L421
  .L420:
  cmp qword ptr [rbp-128], 0
  jne .L422
  .L420x:
  call rt_alloc16
  mov qword ptr [rbp-232], rax
  mov rdx, [rbp-232]
  mov qword ptr [rdx], 0
  mov rax, [rbp-232]
  mov qword ptr [rbp-232], 0
  jmp .L423
  .L422:
  call rt_trap_impossible
  .L423:
  .L421:
  jmp .L419
  .L403:
  mov rax, [rbp-16]
  sub rax, 1
  mov qword ptr [rbp-240], rax
  mov rax, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov qword ptr [rbp-248], rax
  mov rdi, [rbp-240]
  mov rsi, [rbp-248]
  mov qword ptr [rbp-248], 0
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Bytes_x46_decInt
  mov qword ptr [rbp-264], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-272], rax
  cmp qword ptr [rbp-272], 1
  jne .L424
  mov rdx, [rbp-264]
  mov qword ptr [rbp-264], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-288], rax
  mov rdx, [rbp-288]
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
  mov rdx, [rbp-328]
  mov qword ptr [rdx], 1
  mov rax, [rbp-312]
  mov qword ptr [rbp-312], 0
  mov rdx, [rbp-328]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-320]
  mov qword ptr [rbp-320], 0
  mov rdx, [rbp-328]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-328]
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
  mov rax, [rbp-352]
  mov qword ptr [rbp-352], 0
  mov qword ptr [rbp-360], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-368], rax
  mov rdx, [rbp-368]
  mov qword ptr [rdx], 1
  mov rax, [rbp-360]
  mov qword ptr [rbp-360], 0
  mov rdx, [rbp-368]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-368]
  mov qword ptr [rbp-368], 0
  jmp .L425
  .L424:
  cmp qword ptr [rbp-272], 0
  jne .L426
  .L424x:
  call rt_alloc16
  mov qword ptr [rbp-376], rax
  mov rdx, [rbp-376]
  mov qword ptr [rdx], 0
  mov rax, [rbp-376]
  mov qword ptr [rbp-376], 0
  jmp .L427
  .L426:
  call rt_trap_impossible
  .L427:
  .L425:
  jmp .L419
  .L404:
  mov rax, [rbp-16]
  sub rax, 1
  mov qword ptr [rbp-384], rax
  mov rax, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov qword ptr [rbp-392], rax
  mov rdi, [rbp-384]
  mov rsi, [rbp-392]
  mov qword ptr [rbp-392], 0
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Bytes_x46_decStr
  mov qword ptr [rbp-408], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-416], rax
  cmp qword ptr [rbp-416], 1
  jne .L428
  mov rdx, [rbp-408]
  mov qword ptr [rbp-408], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-432], rax
  mov rdx, [rbp-432]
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
  mov rdx, [rbp-472]
  mov qword ptr [rdx], 2
  mov rax, [rbp-456]
  mov qword ptr [rbp-456], 0
  mov rdx, [rbp-472]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-464]
  mov qword ptr [rbp-464], 0
  mov rdx, [rbp-472]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-472]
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
  mov rax, [rbp-496]
  mov qword ptr [rbp-496], 0
  mov qword ptr [rbp-504], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-512], rax
  mov rdx, [rbp-512]
  mov qword ptr [rdx], 1
  mov rax, [rbp-504]
  mov qword ptr [rbp-504], 0
  mov rdx, [rbp-512]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-512]
  mov qword ptr [rbp-512], 0
  jmp .L429
  .L428:
  cmp qword ptr [rbp-416], 0
  jne .L430
  .L428x:
  call rt_alloc16
  mov qword ptr [rbp-520], rax
  mov rdx, [rbp-520]
  mov qword ptr [rdx], 0
  mov rax, [rbp-520]
  mov qword ptr [rbp-520], 0
  jmp .L431
  .L430:
  call rt_trap_impossible
  .L431:
  .L429:
  jmp .L419
  .L405:
  lea rax, [rip + vuna_static_vuna_gv_Vuna_x46_Compiler_x46_Base_x46_Bytes_x46_decStr_2]
  mov qword ptr [rbp-528], rax
  mov rax, [rbp-16]
  sub rax, 1
  mov qword ptr [rbp-536], rax
  mov rax, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov qword ptr [rbp-544], rax
  mov rdi, [rbp-528]
  mov qword ptr [rbp-528], 0
  mov rsi, [rbp-536]
  mov rdx, [rbp-544]
  mov qword ptr [rbp-544], 0
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Bytes_x46_decList
  mov qword ptr [rbp-560], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-568], rax
  cmp qword ptr [rbp-568], 1
  jne .L432
  mov rdx, [rbp-560]
  mov qword ptr [rbp-560], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-584], rax
  mov rdx, [rbp-584]
  mov rax, [rdx]
  mov qword ptr [rbp-592], rax
  mov rdx, [rbp-584]
  mov qword ptr [rbp-584], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-600], rax
  mov rax, [rbp-16]
  sub rax, 1
  mov qword ptr [rbp-608], rax
  mov rax, [rbp-600]
  mov qword ptr [rbp-600], 0
  mov qword ptr [rbp-616], rax
  mov rdi, [rbp-608]
  mov rsi, [rbp-616]
  mov qword ptr [rbp-616], 0
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Canonical_x46_Ast_x46_decExpr
  mov qword ptr [rbp-632], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-640], rax
  cmp qword ptr [rbp-640], 1
  jne .L434
  mov rdx, [rbp-632]
  mov qword ptr [rbp-632], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-656], rax
  mov rdx, [rbp-656]
  mov rax, [rdx]
  mov qword ptr [rbp-664], rax
  mov rdx, [rbp-656]
  mov qword ptr [rbp-656], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-672], rax
  lea rax, [rip + vuna_static_vuna_Vuna_x46_Compiler_x46_Frontend_x46_Canonical_x46_Ast_x46_decExpr_lam436_1]
  mov qword ptr [rbp-680], rax
  mov rax, [rbp-592]
  mov qword ptr [rbp-592], 0
  mov qword ptr [rbp-688], rax
  mov rdi, [rbp-680]
  mov qword ptr [rbp-680], 0
  mov rsi, [rbp-688]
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
  mov rdx, [rbp-720]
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
  mov rax, [rbp-720]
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
  mov rax, [rbp-744]
  mov qword ptr [rbp-744], 0
  mov qword ptr [rbp-752], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-760], rax
  mov rdx, [rbp-760]
  mov qword ptr [rdx], 1
  mov rax, [rbp-752]
  mov qword ptr [rbp-752], 0
  mov rdx, [rbp-760]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-760]
  mov qword ptr [rbp-760], 0
  jmp .L435
  .L434:
  cmp qword ptr [rbp-640], 0
  jne .L437
  .L434x:
  call rt_alloc16
  mov qword ptr [rbp-768], rax
  mov rdx, [rbp-768]
  mov qword ptr [rdx], 0
  mov rax, [rbp-768]
  mov qword ptr [rbp-768], 0
  jmp .L438
  .L437:
  call rt_trap_impossible
  .L438:
  .L435:
  jmp .L433
  .L432:
  cmp qword ptr [rbp-568], 0
  jne .L439
  .L432x:
  call rt_alloc16
  mov qword ptr [rbp-776], rax
  mov rdx, [rbp-776]
  mov qword ptr [rdx], 0
  mov rax, [rbp-776]
  mov qword ptr [rbp-776], 0
  jmp .L440
  .L439:
  call rt_trap_impossible
  .L440:
  .L433:
  jmp .L419
  .L406:
  mov rax, [rbp-16]
  sub rax, 1
  mov qword ptr [rbp-784], rax
  mov rax, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov qword ptr [rbp-792], rax
  mov rdi, [rbp-784]
  mov rsi, [rbp-792]
  mov qword ptr [rbp-792], 0
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Canonical_x46_Ast_x46_decExpr
  mov qword ptr [rbp-808], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-816], rax
  cmp qword ptr [rbp-816], 1
  jne .L441
  mov rdx, [rbp-808]
  mov qword ptr [rbp-808], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-832], rax
  mov rdx, [rbp-832]
  mov rax, [rdx]
  mov qword ptr [rbp-840], rax
  mov rdx, [rbp-832]
  mov qword ptr [rbp-832], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-848], rax
  mov rax, [rbp-16]
  sub rax, 1
  mov qword ptr [rbp-856], rax
  mov rax, [rbp-848]
  mov qword ptr [rbp-848], 0
  mov qword ptr [rbp-864], rax
  mov rdi, [rbp-856]
  mov rsi, [rbp-864]
  mov qword ptr [rbp-864], 0
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Canonical_x46_Ast_x46_decExprList
  mov qword ptr [rbp-880], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-888], rax
  cmp qword ptr [rbp-888], 1
  jne .L443
  mov rdx, [rbp-880]
  mov qword ptr [rbp-880], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-904], rax
  mov rdx, [rbp-904]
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
  mov rdx, [rbp-952]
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
  mov rax, [rbp-952]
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
  mov rax, [rbp-976]
  mov qword ptr [rbp-976], 0
  mov qword ptr [rbp-984], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-992], rax
  mov rdx, [rbp-992]
  mov qword ptr [rdx], 1
  mov rax, [rbp-984]
  mov qword ptr [rbp-984], 0
  mov rdx, [rbp-992]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-992]
  mov qword ptr [rbp-992], 0
  jmp .L444
  .L443:
  cmp qword ptr [rbp-888], 0
  jne .L445
  .L443x:
  call rt_alloc16
  mov qword ptr [rbp-1000], rax
  mov rdx, [rbp-1000]
  mov qword ptr [rdx], 0
  mov rax, [rbp-1000]
  mov qword ptr [rbp-1000], 0
  jmp .L446
  .L445:
  call rt_trap_impossible
  .L446:
  .L444:
  jmp .L442
  .L441:
  cmp qword ptr [rbp-816], 0
  jne .L447
  .L441x:
  call rt_alloc16
  mov qword ptr [rbp-1008], rax
  mov rdx, [rbp-1008]
  mov qword ptr [rdx], 0
  mov rax, [rbp-1008]
  mov qword ptr [rbp-1008], 0
  jmp .L448
  .L447:
  call rt_trap_impossible
  .L448:
  .L442:
  jmp .L419
  .L407:
  mov rax, [rbp-16]
  sub rax, 1
  mov qword ptr [rbp-1016], rax
  mov rax, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov qword ptr [rbp-1024], rax
  mov rdi, [rbp-1016]
  mov rsi, [rbp-1024]
  mov qword ptr [rbp-1024], 0
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Bytes_x46_decStr
  mov qword ptr [rbp-1040], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-1048], rax
  cmp qword ptr [rbp-1048], 1
  jne .L449
  mov rdx, [rbp-1040]
  mov qword ptr [rbp-1040], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-1064], rax
  mov rdx, [rbp-1064]
  mov rax, [rdx]
  mov qword ptr [rbp-1072], rax
  mov rdx, [rbp-1064]
  mov qword ptr [rbp-1064], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-1080], rax
  mov rax, [rbp-16]
  sub rax, 1
  mov qword ptr [rbp-1088], rax
  mov rax, [rbp-1080]
  mov qword ptr [rbp-1080], 0
  mov qword ptr [rbp-1096], rax
  mov rdi, [rbp-1088]
  mov rsi, [rbp-1096]
  mov qword ptr [rbp-1096], 0
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Bytes_x46_decBool
  mov qword ptr [rbp-1112], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-1120], rax
  cmp qword ptr [rbp-1120], 1
  jne .L451
  mov rdx, [rbp-1112]
  mov qword ptr [rbp-1112], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-1136], rax
  mov rdx, [rbp-1136]
  mov rax, [rdx]
  mov qword ptr [rbp-1144], rax
  mov rdx, [rbp-1136]
  mov qword ptr [rbp-1136], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-1152], rax
  lea rax, [rip + vuna_static_vuna_gv_Vuna_x46_Compiler_x46_Frontend_x46_Canonical_x46_Ast_x46_decQty_2]
  mov qword ptr [rbp-1160], rax
  mov rax, [rbp-16]
  sub rax, 1
  mov qword ptr [rbp-1168], rax
  mov rax, [rbp-1152]
  mov qword ptr [rbp-1152], 0
  mov qword ptr [rbp-1176], rax
  mov rdi, [rbp-1160]
  mov qword ptr [rbp-1160], 0
  mov rsi, [rbp-1168]
  mov rdx, [rbp-1176]
  mov qword ptr [rbp-1176], 0
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Bytes_x46_decMaybe
  mov qword ptr [rbp-1192], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-1200], rax
  cmp qword ptr [rbp-1200], 1
  jne .L453
  mov rdx, [rbp-1192]
  mov qword ptr [rbp-1192], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-1216], rax
  mov rdx, [rbp-1216]
  mov rax, [rdx]
  mov qword ptr [rbp-1224], rax
  mov rdx, [rbp-1216]
  mov qword ptr [rbp-1216], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-1232], rax
  mov rax, [rbp-16]
  sub rax, 1
  mov qword ptr [rbp-1240], rax
  mov rax, [rbp-1232]
  mov qword ptr [rbp-1232], 0
  mov qword ptr [rbp-1248], rax
  mov rdi, [rbp-1240]
  mov rsi, [rbp-1248]
  mov qword ptr [rbp-1248], 0
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Canonical_x46_Ast_x46_decExpr
  mov qword ptr [rbp-1264], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-1272], rax
  cmp qword ptr [rbp-1272], 1
  jne .L455
  mov rdx, [rbp-1264]
  mov qword ptr [rbp-1264], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-1288], rax
  mov rdx, [rbp-1288]
  mov rax, [rdx]
  mov qword ptr [rbp-1296], rax
  mov rdx, [rbp-1288]
  mov qword ptr [rbp-1288], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-1304], rax
  mov rax, [rbp-16]
  sub rax, 1
  mov qword ptr [rbp-1312], rax
  mov rax, [rbp-1304]
  mov qword ptr [rbp-1304], 0
  mov qword ptr [rbp-1320], rax
  mov rdi, [rbp-1312]
  mov rsi, [rbp-1320]
  mov qword ptr [rbp-1320], 0
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Canonical_x46_Ast_x46_decExpr
  mov qword ptr [rbp-1336], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-1344], rax
  cmp qword ptr [rbp-1344], 1
  jne .L457
  mov rdx, [rbp-1336]
  mov qword ptr [rbp-1336], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-1360], rax
  mov rdx, [rbp-1360]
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
  mov rdx, [rbp-1432]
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
  mov rax, [rbp-1432]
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
  mov rax, [rbp-1456]
  mov qword ptr [rbp-1456], 0
  mov qword ptr [rbp-1464], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1472], rax
  mov rdx, [rbp-1472]
  mov qword ptr [rdx], 1
  mov rax, [rbp-1464]
  mov qword ptr [rbp-1464], 0
  mov rdx, [rbp-1472]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1472]
  mov qword ptr [rbp-1472], 0
  jmp .L458
  .L457:
  cmp qword ptr [rbp-1344], 0
  jne .L459
  .L457x:
  call rt_alloc16
  mov qword ptr [rbp-1480], rax
  mov rdx, [rbp-1480]
  mov qword ptr [rdx], 0
  mov rax, [rbp-1480]
  mov qword ptr [rbp-1480], 0
  jmp .L460
  .L459:
  call rt_trap_impossible
  .L460:
  .L458:
  jmp .L456
  .L455:
  cmp qword ptr [rbp-1272], 0
  jne .L461
  .L455x:
  call rt_alloc16
  mov qword ptr [rbp-1488], rax
  mov rdx, [rbp-1488]
  mov qword ptr [rdx], 0
  mov rax, [rbp-1488]
  mov qword ptr [rbp-1488], 0
  jmp .L462
  .L461:
  call rt_trap_impossible
  .L462:
  .L456:
  jmp .L454
  .L453:
  cmp qword ptr [rbp-1200], 0
  jne .L463
  .L453x:
  call rt_alloc16
  mov qword ptr [rbp-1496], rax
  mov rdx, [rbp-1496]
  mov qword ptr [rdx], 0
  mov rax, [rbp-1496]
  mov qword ptr [rbp-1496], 0
  jmp .L464
  .L463:
  call rt_trap_impossible
  .L464:
  .L454:
  jmp .L452
  .L451:
  cmp qword ptr [rbp-1120], 0
  jne .L465
  .L451x:
  call rt_alloc16
  mov qword ptr [rbp-1504], rax
  mov rdx, [rbp-1504]
  mov qword ptr [rdx], 0
  mov rax, [rbp-1504]
  mov qword ptr [rbp-1504], 0
  jmp .L466
  .L465:
  call rt_trap_impossible
  .L466:
  .L452:
  jmp .L450
  .L449:
  cmp qword ptr [rbp-1048], 0
  jne .L467
  .L449x:
  call rt_alloc16
  mov qword ptr [rbp-1512], rax
  mov rdx, [rbp-1512]
  mov qword ptr [rdx], 0
  mov rax, [rbp-1512]
  mov qword ptr [rbp-1512], 0
  jmp .L468
  .L467:
  call rt_trap_impossible
  .L468:
  .L450:
  jmp .L419
  .L408:
  lea rax, [rip + vuna_static_vuna_gv_Vuna_x46_Compiler_x46_Frontend_x46_Canonical_x46_Ast_x46_decBinding_2]
  mov qword ptr [rbp-1520], rax
  mov rax, [rbp-16]
  sub rax, 1
  mov qword ptr [rbp-1528], rax
  mov rax, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov qword ptr [rbp-1536], rax
  mov rdi, [rbp-1520]
  mov qword ptr [rbp-1520], 0
  mov rsi, [rbp-1528]
  mov rdx, [rbp-1536]
  mov qword ptr [rbp-1536], 0
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Bytes_x46_decList
  mov qword ptr [rbp-1552], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-1560], rax
  cmp qword ptr [rbp-1560], 1
  jne .L469
  mov rdx, [rbp-1552]
  mov qword ptr [rbp-1552], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-1576], rax
  mov rdx, [rbp-1576]
  mov rax, [rdx]
  mov qword ptr [rbp-1584], rax
  mov rdx, [rbp-1576]
  mov qword ptr [rbp-1576], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-1592], rax
  mov rax, [rbp-16]
  sub rax, 1
  mov qword ptr [rbp-1600], rax
  mov rax, [rbp-1592]
  mov qword ptr [rbp-1592], 0
  mov qword ptr [rbp-1608], rax
  mov rdi, [rbp-1600]
  mov rsi, [rbp-1608]
  mov qword ptr [rbp-1608], 0
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Canonical_x46_Ast_x46_decExpr
  mov qword ptr [rbp-1624], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-1632], rax
  cmp qword ptr [rbp-1632], 1
  jne .L471
  mov rdx, [rbp-1624]
  mov qword ptr [rbp-1624], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-1648], rax
  mov rdx, [rbp-1648]
  mov rax, [rdx]
  mov qword ptr [rbp-1656], rax
  mov rdx, [rbp-1648]
  mov qword ptr [rbp-1648], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-1664], rax
  mov rax, [rbp-16]
  sub rax, 1
  mov qword ptr [rbp-1672], rax
  mov rax, [rbp-1664]
  mov qword ptr [rbp-1664], 0
  mov qword ptr [rbp-1680], rax
  mov rdi, [rbp-1672]
  mov rsi, [rbp-1680]
  mov qword ptr [rbp-1680], 0
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Bytes_x46_decBool
  mov qword ptr [rbp-1696], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-1704], rax
  cmp qword ptr [rbp-1704], 1
  jne .L473
  mov rdx, [rbp-1696]
  mov qword ptr [rbp-1696], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-1720], rax
  mov rdx, [rbp-1720]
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
  mov rdx, [rbp-1776]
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
  mov rax, [rbp-1776]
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
  mov rax, [rbp-1800]
  mov qword ptr [rbp-1800], 0
  mov qword ptr [rbp-1808], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1816], rax
  mov rdx, [rbp-1816]
  mov qword ptr [rdx], 1
  mov rax, [rbp-1808]
  mov qword ptr [rbp-1808], 0
  mov rdx, [rbp-1816]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1816]
  mov qword ptr [rbp-1816], 0
  jmp .L474
  .L473:
  cmp qword ptr [rbp-1704], 0
  jne .L475
  .L473x:
  call rt_alloc16
  mov qword ptr [rbp-1824], rax
  mov rdx, [rbp-1824]
  mov qword ptr [rdx], 0
  mov rax, [rbp-1824]
  mov qword ptr [rbp-1824], 0
  jmp .L476
  .L475:
  call rt_trap_impossible
  .L476:
  .L474:
  jmp .L472
  .L471:
  cmp qword ptr [rbp-1632], 0
  jne .L477
  .L471x:
  call rt_alloc16
  mov qword ptr [rbp-1832], rax
  mov rdx, [rbp-1832]
  mov qword ptr [rdx], 0
  mov rax, [rbp-1832]
  mov qword ptr [rbp-1832], 0
  jmp .L478
  .L477:
  call rt_trap_impossible
  .L478:
  .L472:
  jmp .L470
  .L469:
  cmp qword ptr [rbp-1560], 0
  jne .L479
  .L469x:
  call rt_alloc16
  mov qword ptr [rbp-1840], rax
  mov rdx, [rbp-1840]
  mov qword ptr [rdx], 0
  mov rax, [rbp-1840]
  mov qword ptr [rbp-1840], 0
  jmp .L480
  .L479:
  call rt_trap_impossible
  .L480:
  .L470:
  jmp .L419
  .L409:
  mov rax, [rbp-16]
  sub rax, 1
  mov qword ptr [rbp-1848], rax
  mov rax, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov qword ptr [rbp-1856], rax
  mov rdi, [rbp-1848]
  mov rsi, [rbp-1856]
  mov qword ptr [rbp-1856], 0
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Canonical_x46_Ast_x46_decExpr
  mov qword ptr [rbp-1872], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-1880], rax
  cmp qword ptr [rbp-1880], 1
  jne .L481
  mov rdx, [rbp-1872]
  mov qword ptr [rbp-1872], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-1896], rax
  mov rdx, [rbp-1896]
  mov rax, [rdx]
  mov qword ptr [rbp-1904], rax
  mov rdx, [rbp-1896]
  mov qword ptr [rbp-1896], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-1912], rax
  lea rax, [rip + vuna_static_vuna_gv_Vuna_x46_Compiler_x46_Frontend_x46_Canonical_x46_Ast_x46_decAlt_2]
  mov qword ptr [rbp-1920], rax
  mov rax, [rbp-16]
  sub rax, 1
  mov qword ptr [rbp-1928], rax
  mov rax, [rbp-1912]
  mov qword ptr [rbp-1912], 0
  mov qword ptr [rbp-1936], rax
  mov rdi, [rbp-1920]
  mov qword ptr [rbp-1920], 0
  mov rsi, [rbp-1928]
  mov rdx, [rbp-1936]
  mov qword ptr [rbp-1936], 0
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Bytes_x46_decList
  mov qword ptr [rbp-1952], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-1960], rax
  cmp qword ptr [rbp-1960], 1
  jne .L483
  mov rdx, [rbp-1952]
  mov qword ptr [rbp-1952], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-1976], rax
  mov rdx, [rbp-1976]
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
  mov rdx, [rbp-2024]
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
  mov rax, [rbp-2024]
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
  mov rax, [rbp-2048]
  mov qword ptr [rbp-2048], 0
  mov qword ptr [rbp-2056], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-2064], rax
  mov rdx, [rbp-2064]
  mov qword ptr [rdx], 1
  mov rax, [rbp-2056]
  mov qword ptr [rbp-2056], 0
  mov rdx, [rbp-2064]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-2064]
  mov qword ptr [rbp-2064], 0
  jmp .L484
  .L483:
  cmp qword ptr [rbp-1960], 0
  jne .L485
  .L483x:
  call rt_alloc16
  mov qword ptr [rbp-2072], rax
  mov rdx, [rbp-2072]
  mov qword ptr [rdx], 0
  mov rax, [rbp-2072]
  mov qword ptr [rbp-2072], 0
  jmp .L486
  .L485:
  call rt_trap_impossible
  .L486:
  .L484:
  jmp .L482
  .L481:
  cmp qword ptr [rbp-1880], 0
  jne .L487
  .L481x:
  call rt_alloc16
  mov qword ptr [rbp-2080], rax
  mov rdx, [rbp-2080]
  mov qword ptr [rdx], 0
  mov rax, [rbp-2080]
  mov qword ptr [rbp-2080], 0
  jmp .L488
  .L487:
  call rt_trap_impossible
  .L488:
  .L482:
  jmp .L419
  .L410:
  mov rax, [rbp-16]
  sub rax, 1
  mov qword ptr [rbp-2088], rax
  mov rax, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov qword ptr [rbp-2096], rax
  mov rdi, [rbp-2088]
  mov rsi, [rbp-2096]
  mov qword ptr [rbp-2096], 0
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Canonical_x46_Ast_x46_decExpr
  mov qword ptr [rbp-2112], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-2120], rax
  cmp qword ptr [rbp-2120], 1
  jne .L489
  mov rdx, [rbp-2112]
  mov qword ptr [rbp-2112], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-2136], rax
  mov rdx, [rbp-2136]
  mov rax, [rdx]
  mov qword ptr [rbp-2144], rax
  mov rdx, [rbp-2136]
  mov qword ptr [rbp-2136], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-2152], rax
  mov rax, [rbp-16]
  sub rax, 1
  mov qword ptr [rbp-2160], rax
  mov rax, [rbp-2152]
  mov qword ptr [rbp-2152], 0
  mov qword ptr [rbp-2168], rax
  mov rdi, [rbp-2160]
  mov rsi, [rbp-2168]
  mov qword ptr [rbp-2168], 0
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Canonical_x46_Ast_x46_decExpr
  mov qword ptr [rbp-2184], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-2192], rax
  cmp qword ptr [rbp-2192], 1
  jne .L491
  mov rdx, [rbp-2184]
  mov qword ptr [rbp-2184], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-2208], rax
  mov rdx, [rbp-2208]
  mov rax, [rdx]
  mov qword ptr [rbp-2216], rax
  mov rdx, [rbp-2208]
  mov qword ptr [rbp-2208], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-2224], rax
  mov rax, [rbp-16]
  sub rax, 1
  mov qword ptr [rbp-2232], rax
  mov rax, [rbp-2224]
  mov qword ptr [rbp-2224], 0
  mov qword ptr [rbp-2240], rax
  mov rdi, [rbp-2232]
  mov rsi, [rbp-2240]
  mov qword ptr [rbp-2240], 0
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Canonical_x46_Ast_x46_decExpr
  mov qword ptr [rbp-2256], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-2264], rax
  cmp qword ptr [rbp-2264], 1
  jne .L493
  mov rdx, [rbp-2256]
  mov qword ptr [rbp-2256], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-2280], rax
  mov rdx, [rbp-2280]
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
  mov rdx, [rbp-2336]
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
  mov rax, [rbp-2336]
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
  mov rax, [rbp-2360]
  mov qword ptr [rbp-2360], 0
  mov qword ptr [rbp-2368], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-2376], rax
  mov rdx, [rbp-2376]
  mov qword ptr [rdx], 1
  mov rax, [rbp-2368]
  mov qword ptr [rbp-2368], 0
  mov rdx, [rbp-2376]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-2376]
  mov qword ptr [rbp-2376], 0
  jmp .L494
  .L493:
  cmp qword ptr [rbp-2264], 0
  jne .L495
  .L493x:
  call rt_alloc16
  mov qword ptr [rbp-2384], rax
  mov rdx, [rbp-2384]
  mov qword ptr [rdx], 0
  mov rax, [rbp-2384]
  mov qword ptr [rbp-2384], 0
  jmp .L496
  .L495:
  call rt_trap_impossible
  .L496:
  .L494:
  jmp .L492
  .L491:
  cmp qword ptr [rbp-2192], 0
  jne .L497
  .L491x:
  call rt_alloc16
  mov qword ptr [rbp-2392], rax
  mov rdx, [rbp-2392]
  mov qword ptr [rdx], 0
  mov rax, [rbp-2392]
  mov qword ptr [rbp-2392], 0
  jmp .L498
  .L497:
  call rt_trap_impossible
  .L498:
  .L492:
  jmp .L490
  .L489:
  cmp qword ptr [rbp-2120], 0
  jne .L499
  .L489x:
  call rt_alloc16
  mov qword ptr [rbp-2400], rax
  mov rdx, [rbp-2400]
  mov qword ptr [rdx], 0
  mov rax, [rbp-2400]
  mov qword ptr [rbp-2400], 0
  jmp .L500
  .L499:
  call rt_trap_impossible
  .L500:
  .L490:
  jmp .L419
  .L411:
  mov rax, [rbp-16]
  sub rax, 1
  mov qword ptr [rbp-2408], rax
  mov rax, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov qword ptr [rbp-2416], rax
  mov rdi, [rbp-2408]
  mov rsi, [rbp-2416]
  mov qword ptr [rbp-2416], 0
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Canonical_x46_Ast_x46_decExpr
  mov qword ptr [rbp-2432], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-2440], rax
  cmp qword ptr [rbp-2440], 1
  jne .L501
  mov rdx, [rbp-2432]
  mov qword ptr [rbp-2432], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-2456], rax
  mov rdx, [rbp-2456]
  mov rax, [rdx]
  mov qword ptr [rbp-2464], rax
  mov rdx, [rbp-2456]
  mov qword ptr [rbp-2456], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-2472], rax
  mov rax, [rbp-16]
  sub rax, 1
  mov qword ptr [rbp-2480], rax
  mov rax, [rbp-2472]
  mov qword ptr [rbp-2472], 0
  mov qword ptr [rbp-2488], rax
  mov rdi, [rbp-2480]
  mov rsi, [rbp-2488]
  mov qword ptr [rbp-2488], 0
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Bytes_x46_decStr
  mov qword ptr [rbp-2504], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-2512], rax
  cmp qword ptr [rbp-2512], 1
  jne .L503
  mov rdx, [rbp-2504]
  mov qword ptr [rbp-2504], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-2528], rax
  mov rdx, [rbp-2528]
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
  mov rdx, [rbp-2576]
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
  mov rax, [rbp-2576]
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
  mov rax, [rbp-2600]
  mov qword ptr [rbp-2600], 0
  mov qword ptr [rbp-2608], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-2616], rax
  mov rdx, [rbp-2616]
  mov qword ptr [rdx], 1
  mov rax, [rbp-2608]
  mov qword ptr [rbp-2608], 0
  mov rdx, [rbp-2616]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-2616]
  mov qword ptr [rbp-2616], 0
  jmp .L504
  .L503:
  cmp qword ptr [rbp-2512], 0
  jne .L505
  .L503x:
  call rt_alloc16
  mov qword ptr [rbp-2624], rax
  mov rdx, [rbp-2624]
  mov qword ptr [rdx], 0
  mov rax, [rbp-2624]
  mov qword ptr [rbp-2624], 0
  jmp .L506
  .L505:
  call rt_trap_impossible
  .L506:
  .L504:
  jmp .L502
  .L501:
  cmp qword ptr [rbp-2440], 0
  jne .L507
  .L501x:
  call rt_alloc16
  mov qword ptr [rbp-2632], rax
  mov rdx, [rbp-2632]
  mov qword ptr [rdx], 0
  mov rax, [rbp-2632]
  mov qword ptr [rbp-2632], 0
  jmp .L508
  .L507:
  call rt_trap_impossible
  .L508:
  .L502:
  jmp .L419
  .L412:
  mov rax, [rbp-16]
  sub rax, 1
  mov qword ptr [rbp-2640], rax
  mov rax, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov qword ptr [rbp-2648], rax
  mov rdi, [rbp-2640]
  mov rsi, [rbp-2648]
  mov qword ptr [rbp-2648], 0
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Bytes_x46_decStr
  mov qword ptr [rbp-2664], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-2672], rax
  cmp qword ptr [rbp-2672], 1
  jne .L509
  mov rdx, [rbp-2664]
  mov qword ptr [rbp-2664], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-2688], rax
  mov rdx, [rbp-2688]
  mov rax, [rdx]
  mov qword ptr [rbp-2696], rax
  mov rdx, [rbp-2688]
  mov qword ptr [rbp-2688], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-2704], rax
  lea rax, [rip + vuna_static_vuna_gv_Vuna_x46_Compiler_x46_Frontend_x46_Canonical_x46_Ast_x46_decStrExpr_2]
  mov qword ptr [rbp-2712], rax
  mov rax, [rbp-16]
  sub rax, 1
  mov qword ptr [rbp-2720], rax
  mov rax, [rbp-2704]
  mov qword ptr [rbp-2704], 0
  mov qword ptr [rbp-2728], rax
  mov rdi, [rbp-2712]
  mov qword ptr [rbp-2712], 0
  mov rsi, [rbp-2720]
  mov rdx, [rbp-2728]
  mov qword ptr [rbp-2728], 0
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Bytes_x46_decList
  mov qword ptr [rbp-2744], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-2752], rax
  cmp qword ptr [rbp-2752], 1
  jne .L511
  mov rdx, [rbp-2744]
  mov qword ptr [rbp-2744], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-2768], rax
  mov rdx, [rbp-2768]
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
  mov rdx, [rbp-2816]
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
  mov rax, [rbp-2816]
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
  mov rax, [rbp-2840]
  mov qword ptr [rbp-2840], 0
  mov qword ptr [rbp-2848], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-2856], rax
  mov rdx, [rbp-2856]
  mov qword ptr [rdx], 1
  mov rax, [rbp-2848]
  mov qword ptr [rbp-2848], 0
  mov rdx, [rbp-2856]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-2856]
  mov qword ptr [rbp-2856], 0
  jmp .L512
  .L511:
  cmp qword ptr [rbp-2752], 0
  jne .L513
  .L511x:
  call rt_alloc16
  mov qword ptr [rbp-2864], rax
  mov rdx, [rbp-2864]
  mov qword ptr [rdx], 0
  mov rax, [rbp-2864]
  mov qword ptr [rbp-2864], 0
  jmp .L514
  .L513:
  call rt_trap_impossible
  .L514:
  .L512:
  jmp .L510
  .L509:
  cmp qword ptr [rbp-2672], 0
  jne .L515
  .L509x:
  call rt_alloc16
  mov qword ptr [rbp-2872], rax
  mov rdx, [rbp-2872]
  mov qword ptr [rdx], 0
  mov rax, [rbp-2872]
  mov qword ptr [rbp-2872], 0
  jmp .L516
  .L515:
  call rt_trap_impossible
  .L516:
  .L510:
  jmp .L419
  .L413:
  mov rax, [rbp-16]
  sub rax, 1
  mov qword ptr [rbp-2880], rax
  mov rax, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov qword ptr [rbp-2888], rax
  mov rdi, [rbp-2880]
  mov rsi, [rbp-2888]
  mov qword ptr [rbp-2888], 0
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Canonical_x46_Ast_x46_decExpr
  mov qword ptr [rbp-2904], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-2912], rax
  cmp qword ptr [rbp-2912], 1
  jne .L517
  mov rdx, [rbp-2904]
  mov qword ptr [rbp-2904], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-2928], rax
  mov rdx, [rbp-2928]
  mov rax, [rdx]
  mov qword ptr [rbp-2936], rax
  mov rdx, [rbp-2928]
  mov qword ptr [rbp-2928], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-2944], rax
  lea rax, [rip + vuna_static_vuna_gv_Vuna_x46_Compiler_x46_Frontend_x46_Canonical_x46_Ast_x46_decStrExpr_2]
  mov qword ptr [rbp-2952], rax
  mov rax, [rbp-16]
  sub rax, 1
  mov qword ptr [rbp-2960], rax
  mov rax, [rbp-2944]
  mov qword ptr [rbp-2944], 0
  mov qword ptr [rbp-2968], rax
  mov rdi, [rbp-2952]
  mov qword ptr [rbp-2952], 0
  mov rsi, [rbp-2960]
  mov rdx, [rbp-2968]
  mov qword ptr [rbp-2968], 0
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Bytes_x46_decList
  mov qword ptr [rbp-2984], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-2992], rax
  cmp qword ptr [rbp-2992], 1
  jne .L519
  mov rdx, [rbp-2984]
  mov qword ptr [rbp-2984], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-3008], rax
  mov rdx, [rbp-3008]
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
  mov rdx, [rbp-3056]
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
  mov rax, [rbp-3056]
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
  mov rax, [rbp-3080]
  mov qword ptr [rbp-3080], 0
  mov qword ptr [rbp-3088], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-3096], rax
  mov rdx, [rbp-3096]
  mov qword ptr [rdx], 1
  mov rax, [rbp-3088]
  mov qword ptr [rbp-3088], 0
  mov rdx, [rbp-3096]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-3096]
  mov qword ptr [rbp-3096], 0
  jmp .L520
  .L519:
  cmp qword ptr [rbp-2992], 0
  jne .L521
  .L519x:
  call rt_alloc16
  mov qword ptr [rbp-3104], rax
  mov rdx, [rbp-3104]
  mov qword ptr [rdx], 0
  mov rax, [rbp-3104]
  mov qword ptr [rbp-3104], 0
  jmp .L522
  .L521:
  call rt_trap_impossible
  .L522:
  .L520:
  jmp .L518
  .L517:
  cmp qword ptr [rbp-2912], 0
  jne .L523
  .L517x:
  call rt_alloc16
  mov qword ptr [rbp-3112], rax
  mov rdx, [rbp-3112]
  mov qword ptr [rdx], 0
  mov rax, [rbp-3112]
  mov qword ptr [rbp-3112], 0
  jmp .L524
  .L523:
  call rt_trap_impossible
  .L524:
  .L518:
  jmp .L419
  .L414:
  lea rax, [rip + vuna_static_vuna_gv_Vuna_x46_Compiler_x46_Frontend_x46_Canonical_x46_Ast_x46_decDoStmt_2]
  mov qword ptr [rbp-3120], rax
  mov rax, [rbp-16]
  sub rax, 1
  mov qword ptr [rbp-3128], rax
  mov rax, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov qword ptr [rbp-3136], rax
  mov rdi, [rbp-3120]
  mov qword ptr [rbp-3120], 0
  mov rsi, [rbp-3128]
  mov rdx, [rbp-3136]
  mov qword ptr [rbp-3136], 0
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Bytes_x46_decList
  mov qword ptr [rbp-3152], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-3160], rax
  cmp qword ptr [rbp-3160], 1
  jne .L525
  mov rdx, [rbp-3152]
  mov qword ptr [rbp-3152], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-3176], rax
  mov rdx, [rbp-3176]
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
  mov rdx, [rbp-3216]
  mov qword ptr [rdx], 12
  mov rax, [rbp-3200]
  mov qword ptr [rbp-3200], 0
  mov rdx, [rbp-3216]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-3208]
  mov qword ptr [rbp-3208], 0
  mov rdx, [rbp-3216]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-3216]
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
  mov rax, [rbp-3240]
  mov qword ptr [rbp-3240], 0
  mov qword ptr [rbp-3248], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-3256], rax
  mov rdx, [rbp-3256]
  mov qword ptr [rdx], 1
  mov rax, [rbp-3248]
  mov qword ptr [rbp-3248], 0
  mov rdx, [rbp-3256]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-3256]
  mov qword ptr [rbp-3256], 0
  jmp .L526
  .L525:
  cmp qword ptr [rbp-3160], 0
  jne .L527
  .L525x:
  call rt_alloc16
  mov qword ptr [rbp-3264], rax
  mov rdx, [rbp-3264]
  mov qword ptr [rdx], 0
  mov rax, [rbp-3264]
  mov qword ptr [rbp-3264], 0
  jmp .L528
  .L527:
  call rt_trap_impossible
  .L528:
  .L526:
  jmp .L419
  .L415:
  lea rax, [rip + vuna_static_vuna_gv_Vuna_x46_Compiler_x46_Frontend_x46_Canonical_x46_Ast_x46_decInterpPart_2]
  mov qword ptr [rbp-3272], rax
  mov rax, [rbp-16]
  sub rax, 1
  mov qword ptr [rbp-3280], rax
  mov rax, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov qword ptr [rbp-3288], rax
  mov rdi, [rbp-3272]
  mov qword ptr [rbp-3272], 0
  mov rsi, [rbp-3280]
  mov rdx, [rbp-3288]
  mov qword ptr [rbp-3288], 0
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Bytes_x46_decList
  mov qword ptr [rbp-3304], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-3312], rax
  cmp qword ptr [rbp-3312], 1
  jne .L529
  mov rdx, [rbp-3304]
  mov qword ptr [rbp-3304], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-3328], rax
  mov rdx, [rbp-3328]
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
  mov rdx, [rbp-3368]
  mov qword ptr [rdx], 13
  mov rax, [rbp-3352]
  mov qword ptr [rbp-3352], 0
  mov rdx, [rbp-3368]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-3360]
  mov qword ptr [rbp-3360], 0
  mov rdx, [rbp-3368]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-3368]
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
  mov rax, [rbp-3392]
  mov qword ptr [rbp-3392], 0
  mov qword ptr [rbp-3400], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-3408], rax
  mov rdx, [rbp-3408]
  mov qword ptr [rdx], 1
  mov rax, [rbp-3400]
  mov qword ptr [rbp-3400], 0
  mov rdx, [rbp-3408]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-3408]
  mov qword ptr [rbp-3408], 0
  jmp .L530
  .L529:
  cmp qword ptr [rbp-3312], 0
  jne .L531
  .L529x:
  call rt_alloc16
  mov qword ptr [rbp-3416], rax
  mov rdx, [rbp-3416]
  mov qword ptr [rdx], 0
  mov rax, [rbp-3416]
  mov qword ptr [rbp-3416], 0
  jmp .L532
  .L531:
  call rt_trap_impossible
  .L532:
  .L530:
  jmp .L419
  .L416:
  mov rax, [rbp-16]
  sub rax, 1
  mov qword ptr [rbp-3424], rax
  mov rax, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov qword ptr [rbp-3432], rax
  mov rdi, [rbp-3424]
  mov rsi, [rbp-3432]
  mov qword ptr [rbp-3432], 0
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Bytes_x46_decStr
  mov qword ptr [rbp-3448], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-3456], rax
  cmp qword ptr [rbp-3456], 1
  jne .L533
  mov rdx, [rbp-3448]
  mov qword ptr [rbp-3448], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-3472], rax
  mov rdx, [rbp-3472]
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
  mov rdx, [rbp-3512]
  mov qword ptr [rdx], 14
  mov rax, [rbp-3496]
  mov qword ptr [rbp-3496], 0
  mov rdx, [rbp-3512]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-3504]
  mov qword ptr [rbp-3504], 0
  mov rdx, [rbp-3512]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-3512]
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
  mov rax, [rbp-3536]
  mov qword ptr [rbp-3536], 0
  mov qword ptr [rbp-3544], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-3552], rax
  mov rdx, [rbp-3552]
  mov qword ptr [rdx], 1
  mov rax, [rbp-3544]
  mov qword ptr [rbp-3544], 0
  mov rdx, [rbp-3552]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-3552]
  mov qword ptr [rbp-3552], 0
  jmp .L534
  .L533:
  cmp qword ptr [rbp-3456], 0
  jne .L535
  .L533x:
  call rt_alloc16
  mov qword ptr [rbp-3560], rax
  mov rdx, [rbp-3560]
  mov qword ptr [rdx], 0
  mov rax, [rbp-3560]
  mov qword ptr [rbp-3560], 0
  jmp .L536
  .L535:
  call rt_trap_impossible
  .L536:
  .L534:
  jmp .L419
  .L418:
  call rt_alloc16
  mov qword ptr [rbp-3568], rax
  mov rdx, [rbp-3568]
  mov qword ptr [rdx], 0
  mov rax, [rbp-3568]
  .L419:
  jmp .L401
  .L400:
  cmp qword ptr [rbp-56], 0
  jne .L537
  .L400x:
  call rt_alloc16
  mov qword ptr [rbp-3576], rax
  mov rdx, [rbp-3576]
  mov qword ptr [rdx], 0
  mov rax, [rbp-3576]
  mov qword ptr [rbp-3576], 0
  jmp .L538
  .L537:
  call rt_trap_impossible
  .L538:
  .L401:
  .L399:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Frontend_x46_Canonical_x46_Ast_x46_decBinding
vuna_Vuna_x46_Compiler_x46_Frontend_x46_Canonical_x46_Ast_x46_decBinding:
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
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L539:
  mov rax, [rbp-16]
  test rax, rax
  jg .L540
  call rt_alloc16
  mov qword ptr [rbp-32], rax
  mov rdx, [rbp-32]
  mov qword ptr [rdx], 0
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  jmp .L541
  .L540:
  mov rax, [rbp-16]
  sub rax, 1
  mov qword ptr [rbp-40], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-48], rax
  mov rdi, [rbp-40]
  mov rsi, [rbp-48]
  mov qword ptr [rbp-48], 0
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Canonical_x46_Ast_x46_decPat
  mov qword ptr [rbp-64], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-72], rax
  cmp qword ptr [rbp-72], 1
  jne .L542
  mov rdx, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-88], rax
  mov rdx, [rbp-88]
  mov rax, [rdx]
  mov qword ptr [rbp-96], rax
  mov rdx, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-104], rax
  mov rdi, [rbp-16]
  mov rsi, [rbp-104]
  mov qword ptr [rbp-104], 0
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Bytes_x46_decTag
  mov qword ptr [rbp-120], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-128], rax
  cmp qword ptr [rbp-128], 1
  jne .L544
  mov rdx, [rbp-120]
  mov qword ptr [rbp-120], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-144], rax
  mov rdx, [rbp-144]
  mov rax, [rdx]
  mov qword ptr [rbp-152], rax
  mov rdx, [rbp-144]
  mov qword ptr [rbp-144], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-160], rax
  mov rax, [rbp-152]
  test rax, rax
  jne .L546
  mov rax, [rbp-16]
  sub rax, 1
  mov qword ptr [rbp-168], rax
  mov rax, [rbp-160]
  mov qword ptr [rbp-160], 0
  mov qword ptr [rbp-176], rax
  mov rdi, [rbp-168]
  mov rsi, [rbp-176]
  mov qword ptr [rbp-176], 0
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Canonical_x46_Ast_x46_decBindingValue
  mov qword ptr [rbp-192], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-200], rax
  cmp qword ptr [rbp-200], 1
  jne .L548
  mov rdx, [rbp-192]
  mov qword ptr [rbp-192], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-216], rax
  mov rdx, [rbp-216]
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
  mov rdx, [rbp-256]
  mov qword ptr [rdx], 0
  mov rax, [rbp-256]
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
  mov rax, [rbp-280]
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
  mov rax, [rbp-304]
  mov qword ptr [rbp-304], 0
  mov qword ptr [rbp-312], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-320], rax
  mov rdx, [rbp-320]
  mov qword ptr [rdx], 1
  mov rax, [rbp-312]
  mov qword ptr [rbp-312], 0
  mov rdx, [rbp-320]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-320]
  mov qword ptr [rbp-320], 0
  jmp .L549
  .L548:
  cmp qword ptr [rbp-200], 0
  jne .L550
  .L548x:
  call rt_alloc16
  mov qword ptr [rbp-328], rax
  mov rdx, [rbp-328]
  mov qword ptr [rdx], 0
  mov rax, [rbp-328]
  mov qword ptr [rbp-328], 0
  jmp .L551
  .L550:
  call rt_trap_impossible
  .L551:
  .L549:
  jmp .L547
  .L546:
  mov rax, [rbp-152]
  mov qword ptr [rbp-152], 0
  cmp rax, 1
  jne .L552
  mov rax, [rbp-16]
  sub rax, 1
  mov qword ptr [rbp-336], rax
  mov rax, [rbp-160]
  mov qword ptr [rbp-160], 0
  mov qword ptr [rbp-344], rax
  mov rdi, [rbp-336]
  mov rsi, [rbp-344]
  mov qword ptr [rbp-344], 0
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Canonical_x46_Ast_x46_decExpr
  mov qword ptr [rbp-360], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-368], rax
  cmp qword ptr [rbp-368], 1
  jne .L554
  mov rdx, [rbp-360]
  mov qword ptr [rbp-360], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-384], rax
  mov rdx, [rbp-384]
  mov rax, [rdx]
  mov qword ptr [rbp-392], rax
  mov rdx, [rbp-384]
  mov qword ptr [rbp-384], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-400], rax
  mov rax, [rbp-16]
  sub rax, 1
  mov qword ptr [rbp-408], rax
  mov rax, [rbp-400]
  mov qword ptr [rbp-400], 0
  mov qword ptr [rbp-416], rax
  mov rdi, [rbp-408]
  mov rsi, [rbp-416]
  mov qword ptr [rbp-416], 0
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Canonical_x46_Ast_x46_decBindingValue
  mov qword ptr [rbp-432], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-440], rax
  cmp qword ptr [rbp-440], 1
  jne .L556
  mov rdx, [rbp-432]
  mov qword ptr [rbp-432], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-456], rax
  mov rdx, [rbp-456]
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
  mov rax, [rbp-512]
  mov qword ptr [rbp-512], 0
  mov qword ptr [rbp-520], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-528], rax
  mov rdx, [rbp-528]
  mov qword ptr [rdx], 1
  mov rax, [rbp-520]
  mov qword ptr [rbp-520], 0
  mov rdx, [rbp-528]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-528]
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
  mov rax, [rbp-552]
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
  mov rax, [rbp-576]
  mov qword ptr [rbp-576], 0
  mov qword ptr [rbp-584], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-592], rax
  mov rdx, [rbp-592]
  mov qword ptr [rdx], 1
  mov rax, [rbp-584]
  mov qword ptr [rbp-584], 0
  mov rdx, [rbp-592]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-592]
  mov qword ptr [rbp-592], 0
  jmp .L557
  .L556:
  cmp qword ptr [rbp-440], 0
  jne .L558
  .L556x:
  call rt_alloc16
  mov qword ptr [rbp-600], rax
  mov rdx, [rbp-600]
  mov qword ptr [rdx], 0
  mov rax, [rbp-600]
  mov qword ptr [rbp-600], 0
  jmp .L559
  .L558:
  call rt_trap_impossible
  .L559:
  .L557:
  jmp .L555
  .L554:
  cmp qword ptr [rbp-368], 0
  jne .L560
  .L554x:
  call rt_alloc16
  mov qword ptr [rbp-608], rax
  mov rdx, [rbp-608]
  mov qword ptr [rdx], 0
  mov rax, [rbp-608]
  mov qword ptr [rbp-608], 0
  jmp .L561
  .L560:
  call rt_trap_impossible
  .L561:
  .L555:
  jmp .L553
  .L552:
  call rt_alloc16
  mov qword ptr [rbp-616], rax
  mov rdx, [rbp-616]
  mov qword ptr [rdx], 0
  mov rax, [rbp-616]
  .L553:
  .L547:
  jmp .L545
  .L544:
  cmp qword ptr [rbp-128], 0
  jne .L562
  .L544x:
  call rt_alloc16
  mov qword ptr [rbp-624], rax
  mov rdx, [rbp-624]
  mov qword ptr [rdx], 0
  mov rax, [rbp-624]
  mov qword ptr [rbp-624], 0
  jmp .L563
  .L562:
  call rt_trap_impossible
  .L563:
  .L545:
  jmp .L543
  .L542:
  cmp qword ptr [rbp-72], 0
  jne .L564
  .L542x:
  call rt_alloc16
  mov qword ptr [rbp-632], rax
  mov rdx, [rbp-632]
  mov qword ptr [rdx], 0
  mov rax, [rbp-632]
  mov qword ptr [rbp-632], 0
  jmp .L565
  .L564:
  call rt_trap_impossible
  .L565:
  .L543:
  .L541:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_gv_Vuna_x46_Compiler_x46_Frontend_x46_Canonical_x46_Ast_x46_decClause
vuna_gv_Vuna_x46_Compiler_x46_Frontend_x46_Canonical_x46_Ast_x46_decClause:
  mov rdi, rsi
  mov rsi, rdx
  jmp vuna_Vuna_x46_Compiler_x46_Frontend_x46_Canonical_x46_Ast_x46_decClause
.globl vuna_Vuna_x46_Compiler_x46_Frontend_x46_Canonical_x46_Ast_x46_decBindingValue
vuna_Vuna_x46_Compiler_x46_Frontend_x46_Canonical_x46_Ast_x46_decBindingValue:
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
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L566:
  mov rax, [rbp-16]
  test rax, rax
  jg .L567
  call rt_alloc16
  mov qword ptr [rbp-32], rax
  mov rdx, [rbp-32]
  mov qword ptr [rdx], 0
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  jmp .L568
  .L567:
  mov rdi, [rbp-16]
  mov rsi, [rbp-24]
  mov qword ptr [rbp-24], 0
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Bytes_x46_decTag
  mov qword ptr [rbp-48], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-56], rax
  cmp qword ptr [rbp-56], 1
  jne .L569
  mov rdx, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-72], rax
  mov rdx, [rbp-72]
  mov rax, [rdx]
  mov qword ptr [rbp-80], rax
  mov rdx, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-88], rax
  mov rax, [rbp-80]
  test rax, rax
  jne .L571
  mov rax, [rbp-16]
  sub rax, 1
  mov qword ptr [rbp-96], rax
  mov rax, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov qword ptr [rbp-104], rax
  mov rdi, [rbp-96]
  mov rsi, [rbp-104]
  mov qword ptr [rbp-104], 0
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Canonical_x46_Ast_x46_decExpr
  mov qword ptr [rbp-120], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-128], rax
  cmp qword ptr [rbp-128], 1
  jne .L573
  mov rdx, [rbp-120]
  mov qword ptr [rbp-120], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-144], rax
  mov rdx, [rbp-144]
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
  mov rdx, [rbp-176]
  mov qword ptr [rdx], 0
  mov rax, [rbp-168]
  mov qword ptr [rbp-168], 0
  mov rdx, [rbp-176]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-176]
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
  mov rax, [rbp-200]
  mov qword ptr [rbp-200], 0
  mov qword ptr [rbp-208], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-216], rax
  mov rdx, [rbp-216]
  mov qword ptr [rdx], 1
  mov rax, [rbp-208]
  mov qword ptr [rbp-208], 0
  mov rdx, [rbp-216]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-216]
  mov qword ptr [rbp-216], 0
  jmp .L574
  .L573:
  cmp qword ptr [rbp-128], 0
  jne .L575
  .L573x:
  call rt_alloc16
  mov qword ptr [rbp-224], rax
  mov rdx, [rbp-224]
  mov qword ptr [rdx], 0
  mov rax, [rbp-224]
  mov qword ptr [rbp-224], 0
  jmp .L576
  .L575:
  call rt_trap_impossible
  .L576:
  .L574:
  jmp .L572
  .L571:
  mov rax, [rbp-80]
  mov qword ptr [rbp-80], 0
  cmp rax, 1
  jne .L577
  lea rax, [rip + vuna_static_vuna_gv_Vuna_x46_Compiler_x46_Frontend_x46_Canonical_x46_Ast_x46_decClause_2]
  mov qword ptr [rbp-232], rax
  mov rax, [rbp-16]
  sub rax, 1
  mov qword ptr [rbp-240], rax
  mov rax, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov qword ptr [rbp-248], rax
  mov rdi, [rbp-232]
  mov qword ptr [rbp-232], 0
  mov rsi, [rbp-240]
  mov rdx, [rbp-248]
  mov qword ptr [rbp-248], 0
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Bytes_x46_decList
  mov qword ptr [rbp-264], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-272], rax
  cmp qword ptr [rbp-272], 1
  jne .L579
  mov rdx, [rbp-264]
  mov qword ptr [rbp-264], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-288], rax
  mov rdx, [rbp-288]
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
  mov rdx, [rbp-320]
  mov qword ptr [rdx], 1
  mov rax, [rbp-312]
  mov qword ptr [rbp-312], 0
  mov rdx, [rbp-320]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-320]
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
  mov rax, [rbp-344]
  mov qword ptr [rbp-344], 0
  mov qword ptr [rbp-352], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-360], rax
  mov rdx, [rbp-360]
  mov qword ptr [rdx], 1
  mov rax, [rbp-352]
  mov qword ptr [rbp-352], 0
  mov rdx, [rbp-360]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-360]
  mov qword ptr [rbp-360], 0
  jmp .L580
  .L579:
  cmp qword ptr [rbp-272], 0
  jne .L581
  .L579x:
  call rt_alloc16
  mov qword ptr [rbp-368], rax
  mov rdx, [rbp-368]
  mov qword ptr [rdx], 0
  mov rax, [rbp-368]
  mov qword ptr [rbp-368], 0
  jmp .L582
  .L581:
  call rt_trap_impossible
  .L582:
  .L580:
  jmp .L578
  .L577:
  call rt_alloc16
  mov qword ptr [rbp-376], rax
  mov rdx, [rbp-376]
  mov qword ptr [rdx], 0
  mov rax, [rbp-376]
  .L578:
  .L572:
  jmp .L570
  .L569:
  cmp qword ptr [rbp-56], 0
  jne .L583
  .L569x:
  call rt_alloc16
  mov qword ptr [rbp-384], rax
  mov rdx, [rbp-384]
  mov qword ptr [rdx], 0
  mov rax, [rbp-384]
  mov qword ptr [rbp-384], 0
  jmp .L584
  .L583:
  call rt_trap_impossible
  .L584:
  .L570:
  .L568:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Frontend_x46_Canonical_x46_Ast_x46_decAlt
vuna_Vuna_x46_Compiler_x46_Frontend_x46_Canonical_x46_Ast_x46_decAlt:
  push rbp
  mov rbp, rsp
  sub rsp, 272
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-272], 0
  mov qword ptr [rbp-152], 0
  mov qword ptr [rbp-128], 0
  mov qword ptr [rbp-80], 0
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L585:
  mov rax, [rbp-16]
  test rax, rax
  jg .L586
  call rt_alloc16
  mov qword ptr [rbp-32], rax
  mov rdx, [rbp-32]
  mov qword ptr [rdx], 0
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  jmp .L587
  .L586:
  mov rax, [rbp-16]
  sub rax, 1
  mov qword ptr [rbp-40], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-48], rax
  mov rdi, [rbp-40]
  mov rsi, [rbp-48]
  mov qword ptr [rbp-48], 0
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Canonical_x46_Ast_x46_decPat
  mov qword ptr [rbp-64], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-72], rax
  cmp qword ptr [rbp-72], 1
  jne .L588
  mov rdx, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-88], rax
  mov rdx, [rbp-88]
  mov rax, [rdx]
  mov qword ptr [rbp-96], rax
  mov rdx, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-104], rax
  mov rax, [rbp-16]
  sub rax, 1
  mov qword ptr [rbp-112], rax
  mov rax, [rbp-104]
  mov qword ptr [rbp-104], 0
  mov qword ptr [rbp-120], rax
  mov rdi, [rbp-112]
  mov rsi, [rbp-120]
  mov qword ptr [rbp-120], 0
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Canonical_x46_Ast_x46_decExpr
  mov qword ptr [rbp-136], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-144], rax
  cmp qword ptr [rbp-144], 1
  jne .L590
  mov rdx, [rbp-136]
  mov qword ptr [rbp-136], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-160], rax
  mov rdx, [rbp-160]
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
  mov rax, [rbp-208]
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
  mov rax, [rbp-232]
  mov qword ptr [rbp-232], 0
  mov qword ptr [rbp-240], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-248], rax
  mov rdx, [rbp-248]
  mov qword ptr [rdx], 1
  mov rax, [rbp-240]
  mov qword ptr [rbp-240], 0
  mov rdx, [rbp-248]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-248]
  mov qword ptr [rbp-248], 0
  jmp .L591
  .L590:
  cmp qword ptr [rbp-144], 0
  jne .L592
  .L590x:
  call rt_alloc16
  mov qword ptr [rbp-256], rax
  mov rdx, [rbp-256]
  mov qword ptr [rdx], 0
  mov rax, [rbp-256]
  mov qword ptr [rbp-256], 0
  jmp .L593
  .L592:
  call rt_trap_impossible
  .L593:
  .L591:
  jmp .L589
  .L588:
  cmp qword ptr [rbp-72], 0
  jne .L594
  .L588x:
  call rt_alloc16
  mov qword ptr [rbp-264], rax
  mov rdx, [rbp-264]
  mov qword ptr [rdx], 0
  mov rax, [rbp-264]
  mov qword ptr [rbp-264], 0
  jmp .L595
  .L594:
  call rt_trap_impossible
  .L595:
  .L589:
  .L587:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Frontend_x46_Canonical_x46_Ast_x46_decClause
vuna_Vuna_x46_Compiler_x46_Frontend_x46_Canonical_x46_Ast_x46_decClause:
  push rbp
  mov rbp, rsp
  sub rsp, 272
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-152], 0
  mov qword ptr [rbp-128], 0
  mov qword ptr [rbp-80], 0
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L596:
  mov rax, [rbp-16]
  test rax, rax
  jg .L597
  call rt_alloc16
  mov qword ptr [rbp-32], rax
  mov rdx, [rbp-32]
  mov qword ptr [rdx], 0
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  jmp .L598
  .L597:
  mov rax, [rbp-16]
  sub rax, 1
  mov qword ptr [rbp-40], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-48], rax
  mov rdi, [rbp-40]
  mov rsi, [rbp-48]
  mov qword ptr [rbp-48], 0
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Canonical_x46_Ast_x46_decPatList
  mov qword ptr [rbp-64], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-72], rax
  cmp qword ptr [rbp-72], 1
  jne .L599
  mov rdx, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-88], rax
  mov rdx, [rbp-88]
  mov rax, [rdx]
  mov qword ptr [rbp-96], rax
  mov rdx, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-104], rax
  mov rax, [rbp-16]
  sub rax, 1
  mov qword ptr [rbp-112], rax
  mov rax, [rbp-104]
  mov qword ptr [rbp-104], 0
  mov qword ptr [rbp-120], rax
  mov rdi, [rbp-112]
  mov rsi, [rbp-120]
  mov qword ptr [rbp-120], 0
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Canonical_x46_Ast_x46_decExpr
  mov qword ptr [rbp-136], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-144], rax
  cmp qword ptr [rbp-144], 1
  jne .L601
  mov rdx, [rbp-136]
  mov qword ptr [rbp-136], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-160], rax
  mov rdx, [rbp-160]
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
  mov rax, [rbp-216]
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
  mov rax, [rbp-240]
  mov qword ptr [rbp-240], 0
  mov qword ptr [rbp-248], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-256], rax
  mov rdx, [rbp-256]
  mov qword ptr [rdx], 1
  mov rax, [rbp-248]
  mov qword ptr [rbp-248], 0
  mov rdx, [rbp-256]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-256]
  mov qword ptr [rbp-256], 0
  jmp .L602
  .L601:
  cmp qword ptr [rbp-144], 0
  jne .L603
  .L601x:
  call rt_alloc16
  mov qword ptr [rbp-264], rax
  mov rdx, [rbp-264]
  mov qword ptr [rdx], 0
  mov rax, [rbp-264]
  mov qword ptr [rbp-264], 0
  jmp .L604
  .L603:
  call rt_trap_impossible
  .L604:
  .L602:
  jmp .L600
  .L599:
  cmp qword ptr [rbp-72], 0
  jne .L605
  .L599x:
  call rt_alloc16
  mov qword ptr [rbp-272], rax
  mov rdx, [rbp-272]
  mov qword ptr [rdx], 0
  mov rax, [rbp-272]
  mov qword ptr [rbp-272], 0
  jmp .L606
  .L605:
  call rt_trap_impossible
  .L606:
  .L600:
  .L598:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Frontend_x46_Canonical_x46_Ast_x46_decStrExpr
vuna_Vuna_x46_Compiler_x46_Frontend_x46_Canonical_x46_Ast_x46_decStrExpr:
  push rbp
  mov rbp, rsp
  sub rsp, 256
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-152], 0
  mov qword ptr [rbp-128], 0
  mov qword ptr [rbp-80], 0
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L607:
  mov rax, [rbp-16]
  test rax, rax
  jg .L608
  call rt_alloc16
  mov qword ptr [rbp-32], rax
  mov rdx, [rbp-32]
  mov qword ptr [rdx], 0
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  jmp .L609
  .L608:
  mov rax, [rbp-16]
  sub rax, 1
  mov qword ptr [rbp-40], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-48], rax
  mov rdi, [rbp-40]
  mov rsi, [rbp-48]
  mov qword ptr [rbp-48], 0
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Bytes_x46_decStr
  mov qword ptr [rbp-64], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-72], rax
  cmp qword ptr [rbp-72], 1
  jne .L610
  mov rdx, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-88], rax
  mov rdx, [rbp-88]
  mov rax, [rdx]
  mov qword ptr [rbp-96], rax
  mov rdx, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-104], rax
  mov rax, [rbp-16]
  sub rax, 1
  mov qword ptr [rbp-112], rax
  mov rax, [rbp-104]
  mov qword ptr [rbp-104], 0
  mov qword ptr [rbp-120], rax
  mov rdi, [rbp-112]
  mov rsi, [rbp-120]
  mov qword ptr [rbp-120], 0
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Canonical_x46_Ast_x46_decExpr
  mov qword ptr [rbp-136], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-144], rax
  cmp qword ptr [rbp-144], 1
  jne .L612
  mov rdx, [rbp-136]
  mov qword ptr [rbp-136], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-160], rax
  mov rdx, [rbp-160]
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
  mov rax, [rbp-200]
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
  mov rax, [rbp-224]
  mov qword ptr [rbp-224], 0
  mov qword ptr [rbp-232], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-240], rax
  mov rdx, [rbp-240]
  mov qword ptr [rdx], 1
  mov rax, [rbp-232]
  mov qword ptr [rbp-232], 0
  mov rdx, [rbp-240]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-240]
  mov qword ptr [rbp-240], 0
  jmp .L613
  .L612:
  cmp qword ptr [rbp-144], 0
  jne .L614
  .L612x:
  call rt_alloc16
  mov qword ptr [rbp-248], rax
  mov rdx, [rbp-248]
  mov qword ptr [rdx], 0
  mov rax, [rbp-248]
  mov qword ptr [rbp-248], 0
  jmp .L615
  .L614:
  call rt_trap_impossible
  .L615:
  .L613:
  jmp .L611
  .L610:
  cmp qword ptr [rbp-72], 0
  jne .L616
  .L610x:
  call rt_alloc16
  mov qword ptr [rbp-256], rax
  mov rdx, [rbp-256]
  mov qword ptr [rdx], 0
  mov rax, [rbp-256]
  mov qword ptr [rbp-256], 0
  jmp .L617
  .L616:
  call rt_trap_impossible
  .L617:
  .L611:
  .L609:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Frontend_x46_Canonical_x46_Ast_x46_decExprList
vuna_Vuna_x46_Compiler_x46_Frontend_x46_Canonical_x46_Ast_x46_decExprList:
  push rbp
  mov rbp, rsp
  sub rsp, 144
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-144], 0
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L618:
  mov rax, [rbp-16]
  test rax, rax
  jg .L619
  call rt_alloc16
  mov qword ptr [rbp-32], rax
  mov rdx, [rbp-32]
  mov qword ptr [rdx], 0
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  jmp .L620
  .L619:
  mov rdi, [rbp-16]
  mov rsi, [rbp-24]
  mov qword ptr [rbp-24], 0
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Canonical_x46_Ast_x46_decListHead
  mov qword ptr [rbp-48], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-56], rax
  cmp qword ptr [rbp-56], 1
  jne .L621
  mov rdx, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-72], rax
  mov rdx, [rbp-72]
  mov rax, [rdx]
  mov qword ptr [rbp-80], rax
  mov rdx, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-88], rax
  mov rax, [rbp-16]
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
  mov rdx, [rbp-120]
  mov qword ptr [rdx], 0
  mov rax, [rbp-120]
  mov qword ptr [rbp-120], 0
  mov qword ptr [rbp-128], rax
  mov rdi, [rbp-96]
  mov rsi, [rbp-104]
  mov qword ptr [rbp-104], 0
  mov rdx, [rbp-112]
  mov qword ptr [rbp-112], 0
  mov rcx, [rbp-128]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Frontend_x46_Canonical_x46_Ast_x46_decExprListItems
  .L621:
  cmp qword ptr [rbp-56], 0
  jne .L623
  .L621x:
  call rt_alloc16
  mov qword ptr [rbp-136], rax
  mov rdx, [rbp-136]
  mov qword ptr [rdx], 0
  mov rax, [rbp-136]
  mov qword ptr [rbp-136], 0
  jmp .L624
  .L623:
  call rt_trap_impossible
  .L624:
  .L622:
  .L620:
  mov rsp, rbp
  pop rbp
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
  .L625:
  test rbx, rbx
  jg .L626
  .L625x:
  call rt_alloc16
  mov qword ptr [rbp-48], rax
  mov rdx, [rbp-48]
  mov qword ptr [rdx], 0
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  jmp .L627
  .L626:
  test r12, r12
  jg .L628
  .L626x:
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
  mov rax, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov qword ptr [rbp-80], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-88], rax
  mov rdx, [rbp-88]
  mov qword ptr [rdx], 1
  mov rax, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov rdx, [rbp-88]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-88]
  mov qword ptr [rbp-88], 0
  jmp .L629
  .L628:
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-96], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-104], rax
  mov rdi, [rbp-96]
  mov rsi, [rbp-104]
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Canonical_x46_Ast_x46_decExpr
  mov qword ptr [rbp-120], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-128], rax
  cmp qword ptr [rbp-128], 1
  jne .L630
  mov rdx, [rbp-120]
  mov qword ptr [rbp-120], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-144], rax
  mov rdx, [rbp-144]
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
  mov rdx, [rbp-184]
  mov qword ptr [rdx], 1
  mov rax, [rbp-168]
  mov rdx, [rbp-184]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-176]
  mov rdx, [rbp-184]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-184]
  mov qword ptr [rbp-40], rax
  jmp .L625
  .L630:
  cmp qword ptr [rbp-128], 0
  jne .L632
  .L630x:
  call rt_alloc16
  mov qword ptr [rbp-192], rax
  mov rdx, [rbp-192]
  mov qword ptr [rdx], 0
  mov rax, [rbp-192]
  mov qword ptr [rbp-192], 0
  jmp .L633
  .L632:
  call rt_trap_impossible
  .L633:
  .L631:
  .L629:
  .L627:
  mov rsp, rbp
  pop rbp
  pop r12
  pop rbx
  ret
.globl vuna_Vuna_x46_Compiler_x46_Frontend_x46_Canonical_x46_Ast_x46_decCtor
vuna_Vuna_x46_Compiler_x46_Frontend_x46_Canonical_x46_Ast_x46_decCtor:
  push rbp
  mov rbp, rsp
  sub rsp, 432
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L634:
  mov rax, [rbp-16]
  test rax, rax
  jg .L635
  call rt_alloc16
  mov qword ptr [rbp-32], rax
  mov rdx, [rbp-32]
  mov qword ptr [rdx], 0
  mov rax, [rbp-32]
  jmp .L636
  .L635:
  mov rdi, [rbp-16]
  mov rsi, [rbp-24]
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Bytes_x46_decTag
  mov qword ptr [rbp-48], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-56], rax
  cmp qword ptr [rbp-56], 1
  jne .L637
  mov rdx, [rbp-48]
  mov rax, [rdx+8]
  mov qword ptr [rbp-72], rax
  mov rdx, [rbp-72]
  mov rax, [rdx]
  mov qword ptr [rbp-80], rax
  mov rdx, [rbp-72]
  mov rax, [rdx+8]
  mov qword ptr [rbp-88], rax
  mov rax, [rbp-80]
  test rax, rax
  jne .L639
  mov rax, [rbp-16]
  sub rax, 1
  mov qword ptr [rbp-96], rax
  mov rax, [rbp-88]
  mov qword ptr [rbp-104], rax
  mov rdi, [rbp-96]
  mov rsi, [rbp-104]
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Bytes_x46_decStr
  mov qword ptr [rbp-120], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-128], rax
  cmp qword ptr [rbp-128], 1
  jne .L641
  mov rdx, [rbp-120]
  mov rax, [rdx+8]
  mov qword ptr [rbp-144], rax
  mov rdx, [rbp-144]
  mov rax, [rdx]
  mov qword ptr [rbp-152], rax
  mov rdx, [rbp-144]
  mov rax, [rdx+8]
  mov qword ptr [rbp-160], rax
  mov rax, [rbp-16]
  sub rax, 1
  mov qword ptr [rbp-168], rax
  mov rax, [rbp-160]
  mov qword ptr [rbp-176], rax
  mov rdi, [rbp-168]
  mov rsi, [rbp-176]
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Canonical_x46_Ast_x46_decExpr
  mov qword ptr [rbp-192], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-200], rax
  cmp qword ptr [rbp-200], 1
  jne .L643
  mov rdx, [rbp-192]
  mov rax, [rdx+8]
  mov qword ptr [rbp-216], rax
  mov rdx, [rbp-216]
  mov rax, [rdx]
  mov qword ptr [rbp-224], rax
  mov rdx, [rbp-216]
  mov rax, [rdx+8]
  mov qword ptr [rbp-232], rax
  mov rax, [rbp-16]
  sub rax, 1
  mov qword ptr [rbp-240], rax
  mov rax, [rbp-232]
  mov qword ptr [rbp-248], rax
  mov rdi, [rbp-240]
  mov rsi, [rbp-248]
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Bytes_x46_decInt
  mov qword ptr [rbp-264], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-272], rax
  cmp qword ptr [rbp-272], 1
  jne .L645
  mov rdx, [rbp-264]
  mov rax, [rdx+8]
  mov qword ptr [rbp-288], rax
  mov rdx, [rbp-288]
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
  mov rax, [rbp-344]
  mov qword ptr [rbp-352], rax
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
  mov rax, [rbp-368]
  mov qword ptr [rbp-376], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-384], rax
  mov rdx, [rbp-384]
  mov qword ptr [rdx], 1
  mov rax, [rbp-376]
  mov rdx, [rbp-384]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-384]
  jmp .L646
  .L645:
  cmp qword ptr [rbp-272], 0
  jne .L647
  .L645x:
  call rt_alloc16
  mov qword ptr [rbp-392], rax
  mov rdx, [rbp-392]
  mov qword ptr [rdx], 0
  mov rax, [rbp-392]
  jmp .L648
  .L647:
  call rt_trap_impossible
  .L648:
  .L646:
  jmp .L644
  .L643:
  cmp qword ptr [rbp-200], 0
  jne .L649
  .L643x:
  call rt_alloc16
  mov qword ptr [rbp-400], rax
  mov rdx, [rbp-400]
  mov qword ptr [rdx], 0
  mov rax, [rbp-400]
  jmp .L650
  .L649:
  call rt_trap_impossible
  .L650:
  .L644:
  jmp .L642
  .L641:
  cmp qword ptr [rbp-128], 0
  jne .L651
  .L641x:
  call rt_alloc16
  mov qword ptr [rbp-408], rax
  mov rdx, [rbp-408]
  mov qword ptr [rdx], 0
  mov rax, [rbp-408]
  jmp .L652
  .L651:
  call rt_trap_impossible
  .L652:
  .L642:
  jmp .L640
  .L639:
  call rt_alloc16
  mov qword ptr [rbp-416], rax
  mov rdx, [rbp-416]
  mov qword ptr [rdx], 0
  mov rax, [rbp-416]
  .L640:
  jmp .L638
  .L637:
  cmp qword ptr [rbp-56], 0
  jne .L653
  .L637x:
  call rt_alloc16
  mov qword ptr [rbp-424], rax
  mov rdx, [rbp-424]
  mov qword ptr [rdx], 0
  mov rax, [rbp-424]
  jmp .L654
  .L653:
  call rt_trap_impossible
  .L654:
  .L638:
  .L636:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Frontend_x46_Canonical_x46_Ast_x46_decField
vuna_Vuna_x46_Compiler_x46_Frontend_x46_Canonical_x46_Ast_x46_decField:
  push rbp
  mov rbp, rsp
  sub rsp, 336
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L655:
  mov rax, [rbp-16]
  test rax, rax
  jg .L656
  call rt_alloc16
  mov qword ptr [rbp-32], rax
  mov rdx, [rbp-32]
  mov qword ptr [rdx], 0
  mov rax, [rbp-32]
  jmp .L657
  .L656:
  mov rdi, [rbp-16]
  mov rsi, [rbp-24]
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Bytes_x46_decTag
  mov qword ptr [rbp-48], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-56], rax
  cmp qword ptr [rbp-56], 1
  jne .L658
  mov rdx, [rbp-48]
  mov rax, [rdx+8]
  mov qword ptr [rbp-72], rax
  mov rdx, [rbp-72]
  mov rax, [rdx]
  mov qword ptr [rbp-80], rax
  mov rdx, [rbp-72]
  mov rax, [rdx+8]
  mov qword ptr [rbp-88], rax
  mov rax, [rbp-80]
  test rax, rax
  jne .L660
  mov rax, [rbp-16]
  sub rax, 1
  mov qword ptr [rbp-96], rax
  mov rax, [rbp-88]
  mov qword ptr [rbp-104], rax
  mov rdi, [rbp-96]
  mov rsi, [rbp-104]
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Bytes_x46_decStr
  mov qword ptr [rbp-120], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-128], rax
  cmp qword ptr [rbp-128], 1
  jne .L662
  mov rdx, [rbp-120]
  mov rax, [rdx+8]
  mov qword ptr [rbp-144], rax
  mov rdx, [rbp-144]
  mov rax, [rdx]
  mov qword ptr [rbp-152], rax
  mov rdx, [rbp-144]
  mov rax, [rdx+8]
  mov qword ptr [rbp-160], rax
  mov rax, [rbp-16]
  sub rax, 1
  mov qword ptr [rbp-168], rax
  mov rax, [rbp-160]
  mov qword ptr [rbp-176], rax
  mov rdi, [rbp-168]
  mov rsi, [rbp-176]
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Canonical_x46_Ast_x46_decExpr
  mov qword ptr [rbp-192], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-200], rax
  cmp qword ptr [rbp-200], 1
  jne .L664
  mov rdx, [rbp-192]
  mov rax, [rdx+8]
  mov qword ptr [rbp-216], rax
  mov rdx, [rbp-216]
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
  mov rax, [rbp-264]
  mov qword ptr [rbp-272], rax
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
  mov rax, [rbp-288]
  mov qword ptr [rbp-296], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-304], rax
  mov rdx, [rbp-304]
  mov qword ptr [rdx], 1
  mov rax, [rbp-296]
  mov rdx, [rbp-304]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-304]
  jmp .L665
  .L664:
  cmp qword ptr [rbp-200], 0
  jne .L666
  .L664x:
  call rt_alloc16
  mov qword ptr [rbp-312], rax
  mov rdx, [rbp-312]
  mov qword ptr [rdx], 0
  mov rax, [rbp-312]
  jmp .L667
  .L666:
  call rt_trap_impossible
  .L667:
  .L665:
  jmp .L663
  .L662:
  cmp qword ptr [rbp-128], 0
  jne .L668
  .L662x:
  call rt_alloc16
  mov qword ptr [rbp-320], rax
  mov rdx, [rbp-320]
  mov qword ptr [rdx], 0
  mov rax, [rbp-320]
  jmp .L669
  .L668:
  call rt_trap_impossible
  .L669:
  .L663:
  jmp .L661
  .L660:
  call rt_alloc16
  mov qword ptr [rbp-328], rax
  mov rdx, [rbp-328]
  mov qword ptr [rdx], 0
  mov rax, [rbp-328]
  .L661:
  jmp .L659
  .L658:
  cmp qword ptr [rbp-56], 0
  jne .L670
  .L658x:
  call rt_alloc16
  mov qword ptr [rbp-336], rax
  mov rdx, [rbp-336]
  mov qword ptr [rdx], 0
  mov rax, [rbp-336]
  jmp .L671
  .L670:
  call rt_trap_impossible
  .L671:
  .L659:
  .L657:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_gv_Vuna_x46_Compiler_x46_Frontend_x46_Canonical_x46_Ast_x46_decExpr
vuna_gv_Vuna_x46_Compiler_x46_Frontend_x46_Canonical_x46_Ast_x46_decExpr:
  mov rdi, rsi
  mov rsi, rdx
  jmp vuna_Vuna_x46_Compiler_x46_Frontend_x46_Canonical_x46_Ast_x46_decExpr
.globl vuna_Vuna_x46_Compiler_x46_Frontend_x46_Canonical_x46_Ast_x46_decClassParam
vuna_Vuna_x46_Compiler_x46_Frontend_x46_Canonical_x46_Ast_x46_decClassParam:
  push rbp
  mov rbp, rsp
  sub rsp, 336
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L672:
  mov rax, [rbp-16]
  test rax, rax
  jg .L673
  call rt_alloc16
  mov qword ptr [rbp-32], rax
  mov rdx, [rbp-32]
  mov qword ptr [rdx], 0
  mov rax, [rbp-32]
  jmp .L674
  .L673:
  mov rdi, [rbp-16]
  mov rsi, [rbp-24]
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Bytes_x46_decTag
  mov qword ptr [rbp-48], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-56], rax
  cmp qword ptr [rbp-56], 1
  jne .L675
  mov rdx, [rbp-48]
  mov rax, [rdx+8]
  mov qword ptr [rbp-72], rax
  mov rdx, [rbp-72]
  mov rax, [rdx]
  mov qword ptr [rbp-80], rax
  mov rdx, [rbp-72]
  mov rax, [rdx+8]
  mov qword ptr [rbp-88], rax
  mov rax, [rbp-80]
  test rax, rax
  jne .L677
  mov rax, [rbp-16]
  sub rax, 1
  mov qword ptr [rbp-96], rax
  mov rax, [rbp-88]
  mov qword ptr [rbp-104], rax
  mov rdi, [rbp-96]
  mov rsi, [rbp-104]
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Bytes_x46_decStr
  mov qword ptr [rbp-120], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-128], rax
  cmp qword ptr [rbp-128], 1
  jne .L679
  mov rdx, [rbp-120]
  mov rax, [rdx+8]
  mov qword ptr [rbp-144], rax
  mov rdx, [rbp-144]
  mov rax, [rdx]
  mov qword ptr [rbp-152], rax
  mov rdx, [rbp-144]
  mov rax, [rdx+8]
  mov qword ptr [rbp-160], rax
  lea rax, [rip + vuna_static_vuna_gv_Vuna_x46_Compiler_x46_Frontend_x46_Canonical_x46_Ast_x46_decExpr_2]
  mov qword ptr [rbp-168], rax
  mov rax, [rbp-16]
  sub rax, 1
  mov qword ptr [rbp-176], rax
  mov rax, [rbp-160]
  mov qword ptr [rbp-184], rax
  mov rdi, [rbp-168]
  mov rsi, [rbp-176]
  mov rdx, [rbp-184]
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Bytes_x46_decMaybe
  mov qword ptr [rbp-200], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-208], rax
  cmp qword ptr [rbp-208], 1
  jne .L681
  mov rdx, [rbp-200]
  mov rax, [rdx+8]
  mov qword ptr [rbp-224], rax
  mov rdx, [rbp-224]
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
  mov rax, [rbp-264]
  mov qword ptr [rbp-272], rax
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
  mov rax, [rbp-288]
  mov qword ptr [rbp-296], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-304], rax
  mov rdx, [rbp-304]
  mov qword ptr [rdx], 1
  mov rax, [rbp-296]
  mov rdx, [rbp-304]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-304]
  jmp .L682
  .L681:
  cmp qword ptr [rbp-208], 0
  jne .L683
  .L681x:
  call rt_alloc16
  mov qword ptr [rbp-312], rax
  mov rdx, [rbp-312]
  mov qword ptr [rdx], 0
  mov rax, [rbp-312]
  jmp .L684
  .L683:
  call rt_trap_impossible
  .L684:
  .L682:
  jmp .L680
  .L679:
  cmp qword ptr [rbp-128], 0
  jne .L685
  .L679x:
  call rt_alloc16
  mov qword ptr [rbp-320], rax
  mov rdx, [rbp-320]
  mov qword ptr [rdx], 0
  mov rax, [rbp-320]
  jmp .L686
  .L685:
  call rt_trap_impossible
  .L686:
  .L680:
  jmp .L678
  .L677:
  call rt_alloc16
  mov qword ptr [rbp-328], rax
  mov rdx, [rbp-328]
  mov qword ptr [rdx], 0
  mov rax, [rbp-328]
  .L678:
  jmp .L676
  .L675:
  cmp qword ptr [rbp-56], 0
  jne .L687
  .L675x:
  call rt_alloc16
  mov qword ptr [rbp-336], rax
  mov rdx, [rbp-336]
  mov qword ptr [rdx], 0
  mov rax, [rbp-336]
  jmp .L688
  .L687:
  call rt_trap_impossible
  .L688:
  .L676:
  .L674:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Frontend_x46_Canonical_x46_Ast_x46_decClassMethod
vuna_Vuna_x46_Compiler_x46_Frontend_x46_Canonical_x46_Ast_x46_decClassMethod:
  push rbp
  mov rbp, rsp
  sub rsp, 336
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L689:
  mov rax, [rbp-16]
  test rax, rax
  jg .L690
  call rt_alloc16
  mov qword ptr [rbp-32], rax
  mov rdx, [rbp-32]
  mov qword ptr [rdx], 0
  mov rax, [rbp-32]
  jmp .L691
  .L690:
  mov rdi, [rbp-16]
  mov rsi, [rbp-24]
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Bytes_x46_decTag
  mov qword ptr [rbp-48], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-56], rax
  cmp qword ptr [rbp-56], 1
  jne .L692
  mov rdx, [rbp-48]
  mov rax, [rdx+8]
  mov qword ptr [rbp-72], rax
  mov rdx, [rbp-72]
  mov rax, [rdx]
  mov qword ptr [rbp-80], rax
  mov rdx, [rbp-72]
  mov rax, [rdx+8]
  mov qword ptr [rbp-88], rax
  mov rax, [rbp-80]
  test rax, rax
  jne .L694
  mov rax, [rbp-16]
  sub rax, 1
  mov qword ptr [rbp-96], rax
  mov rax, [rbp-88]
  mov qword ptr [rbp-104], rax
  mov rdi, [rbp-96]
  mov rsi, [rbp-104]
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Bytes_x46_decStr
  mov qword ptr [rbp-120], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-128], rax
  cmp qword ptr [rbp-128], 1
  jne .L696
  mov rdx, [rbp-120]
  mov rax, [rdx+8]
  mov qword ptr [rbp-144], rax
  mov rdx, [rbp-144]
  mov rax, [rdx]
  mov qword ptr [rbp-152], rax
  mov rdx, [rbp-144]
  mov rax, [rdx+8]
  mov qword ptr [rbp-160], rax
  mov rax, [rbp-16]
  sub rax, 1
  mov qword ptr [rbp-168], rax
  mov rax, [rbp-160]
  mov qword ptr [rbp-176], rax
  mov rdi, [rbp-168]
  mov rsi, [rbp-176]
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Canonical_x46_Ast_x46_decExpr
  mov qword ptr [rbp-192], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-200], rax
  cmp qword ptr [rbp-200], 1
  jne .L698
  mov rdx, [rbp-192]
  mov rax, [rdx+8]
  mov qword ptr [rbp-216], rax
  mov rdx, [rbp-216]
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
  mov rax, [rbp-264]
  mov qword ptr [rbp-272], rax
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
  mov rax, [rbp-288]
  mov qword ptr [rbp-296], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-304], rax
  mov rdx, [rbp-304]
  mov qword ptr [rdx], 1
  mov rax, [rbp-296]
  mov rdx, [rbp-304]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-304]
  jmp .L699
  .L698:
  cmp qword ptr [rbp-200], 0
  jne .L700
  .L698x:
  call rt_alloc16
  mov qword ptr [rbp-312], rax
  mov rdx, [rbp-312]
  mov qword ptr [rdx], 0
  mov rax, [rbp-312]
  jmp .L701
  .L700:
  call rt_trap_impossible
  .L701:
  .L699:
  jmp .L697
  .L696:
  cmp qword ptr [rbp-128], 0
  jne .L702
  .L696x:
  call rt_alloc16
  mov qword ptr [rbp-320], rax
  mov rdx, [rbp-320]
  mov qword ptr [rdx], 0
  mov rax, [rbp-320]
  jmp .L703
  .L702:
  call rt_trap_impossible
  .L703:
  .L697:
  jmp .L695
  .L694:
  call rt_alloc16
  mov qword ptr [rbp-328], rax
  mov rdx, [rbp-328]
  mov qword ptr [rdx], 0
  mov rax, [rbp-328]
  .L695:
  jmp .L693
  .L692:
  cmp qword ptr [rbp-56], 0
  jne .L704
  .L692x:
  call rt_alloc16
  mov qword ptr [rbp-336], rax
  mov rdx, [rbp-336]
  mov qword ptr [rdx], 0
  mov rax, [rbp-336]
  jmp .L705
  .L704:
  call rt_trap_impossible
  .L705:
  .L693:
  .L691:
  mov rsp, rbp
  pop rbp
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
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L706:
  mov rax, [rbp-16]
  test rax, rax
  jg .L707
  call rt_alloc16
  mov qword ptr [rbp-32], rax
  mov rdx, [rbp-32]
  mov qword ptr [rdx], 0
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  jmp .L708
  .L707:
  mov rdi, [rbp-16]
  mov rsi, [rbp-24]
  mov qword ptr [rbp-24], 0
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Bytes_x46_decTag
  mov qword ptr [rbp-48], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-56], rax
  cmp qword ptr [rbp-56], 1
  jne .L709
  mov rdx, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-72], rax
  mov rdx, [rbp-72]
  mov rax, [rdx]
  mov qword ptr [rbp-80], rax
  mov rdx, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-88], rax
  mov rax, [rbp-80]
  mov qword ptr [rbp-80], 0
  cmp rax, 7
  ja .L720
  lea r11, [rip + .L719]
  jmp qword ptr [r11+rax*8]
  .p2align 3
  .L719:
  .quad .L711
  .quad .L712
  .quad .L713
  .quad .L714
  .quad .L715
  .quad .L716
  .quad .L717
  .quad .L718
  .L711:
  mov rax, [rbp-16]
  sub rax, 1
  mov qword ptr [rbp-96], rax
  mov rax, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov qword ptr [rbp-104], rax
  mov rdi, [rbp-96]
  mov rsi, [rbp-104]
  mov qword ptr [rbp-104], 0
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Bytes_x46_decStr
  mov qword ptr [rbp-120], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-128], rax
  cmp qword ptr [rbp-128], 1
  jne .L722
  mov rdx, [rbp-120]
  mov qword ptr [rbp-120], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-144], rax
  mov rdx, [rbp-144]
  mov rax, [rdx]
  mov qword ptr [rbp-152], rax
  mov rdx, [rbp-144]
  mov qword ptr [rbp-144], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-160], rax
  lea rax, [rip + vuna_static_vuna_gv_Vuna_x46_Compiler_x46_Base_x46_Bytes_x46_decStr_2]
  mov qword ptr [rbp-168], rax
  mov rax, [rbp-16]
  sub rax, 1
  mov qword ptr [rbp-176], rax
  mov rax, [rbp-160]
  mov qword ptr [rbp-160], 0
  mov qword ptr [rbp-184], rax
  mov rdi, [rbp-168]
  mov qword ptr [rbp-168], 0
  mov rsi, [rbp-176]
  mov rdx, [rbp-184]
  mov qword ptr [rbp-184], 0
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Bytes_x46_decList
  mov qword ptr [rbp-200], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-208], rax
  cmp qword ptr [rbp-208], 1
  jne .L724
  mov rdx, [rbp-200]
  mov qword ptr [rbp-200], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-224], rax
  mov rdx, [rbp-224]
  mov rax, [rdx]
  mov qword ptr [rbp-232], rax
  mov rdx, [rbp-224]
  mov qword ptr [rbp-224], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-240], rax
  mov rax, [rbp-16]
  sub rax, 1
  mov qword ptr [rbp-248], rax
  mov rax, [rbp-240]
  mov qword ptr [rbp-240], 0
  mov qword ptr [rbp-256], rax
  mov rdi, [rbp-248]
  mov rsi, [rbp-256]
  mov qword ptr [rbp-256], 0
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Canonical_x46_Ast_x46_decExpr
  mov qword ptr [rbp-272], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-280], rax
  cmp qword ptr [rbp-280], 1
  jne .L726
  mov rdx, [rbp-272]
  mov qword ptr [rbp-272], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-296], rax
  mov rdx, [rbp-296]
  mov rax, [rdx]
  mov qword ptr [rbp-304], rax
  mov rdx, [rbp-296]
  mov qword ptr [rbp-296], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-312], rax
  lea rax, [rip + vuna_static_vuna_gv_Vuna_x46_Compiler_x46_Frontend_x46_Canonical_x46_Ast_x46_decCtor_2]
  mov qword ptr [rbp-320], rax
  mov rax, [rbp-16]
  sub rax, 1
  mov qword ptr [rbp-328], rax
  mov rax, [rbp-312]
  mov qword ptr [rbp-312], 0
  mov qword ptr [rbp-336], rax
  mov rdi, [rbp-320]
  mov qword ptr [rbp-320], 0
  mov rsi, [rbp-328]
  mov rdx, [rbp-336]
  mov qword ptr [rbp-336], 0
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Bytes_x46_decList
  mov qword ptr [rbp-352], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-360], rax
  cmp qword ptr [rbp-360], 1
  jne .L728
  mov rdx, [rbp-352]
  mov qword ptr [rbp-352], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-376], rax
  mov rdx, [rbp-376]
  mov rax, [rdx]
  mov qword ptr [rbp-384], rax
  mov rdx, [rbp-376]
  mov qword ptr [rbp-376], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-392], rax
  lea rax, [rip + vuna_static_vuna_gv_Vuna_x46_Compiler_x46_Base_x46_Bytes_x46_decStr_2]
  mov qword ptr [rbp-400], rax
  mov rax, [rbp-16]
  sub rax, 1
  mov qword ptr [rbp-408], rax
  mov rax, [rbp-392]
  mov qword ptr [rbp-392], 0
  mov qword ptr [rbp-416], rax
  mov rdi, [rbp-400]
  mov qword ptr [rbp-400], 0
  mov rsi, [rbp-408]
  mov rdx, [rbp-416]
  mov qword ptr [rbp-416], 0
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Bytes_x46_decList
  mov qword ptr [rbp-432], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-440], rax
  cmp qword ptr [rbp-440], 1
  jne .L730
  mov rdx, [rbp-432]
  mov qword ptr [rbp-432], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-456], rax
  mov rdx, [rbp-456]
  mov rax, [rdx]
  mov qword ptr [rbp-464], rax
  mov rdx, [rbp-456]
  mov qword ptr [rbp-456], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-472], rax
  mov rax, [rbp-16]
  sub rax, 1
  mov qword ptr [rbp-480], rax
  mov rax, [rbp-472]
  mov qword ptr [rbp-472], 0
  mov qword ptr [rbp-488], rax
  mov rdi, [rbp-480]
  mov rsi, [rbp-488]
  mov qword ptr [rbp-488], 0
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Bytes_x46_decBool
  mov qword ptr [rbp-504], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-512], rax
  cmp qword ptr [rbp-512], 1
  jne .L732
  mov rdx, [rbp-504]
  mov qword ptr [rbp-504], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-528], rax
  mov rdx, [rbp-528]
  mov rax, [rdx]
  mov qword ptr [rbp-536], rax
  mov rdx, [rbp-528]
  mov qword ptr [rbp-528], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-544], rax
  mov rax, [rbp-16]
  sub rax, 1
  mov qword ptr [rbp-552], rax
  mov rax, [rbp-544]
  mov qword ptr [rbp-544], 0
  mov qword ptr [rbp-560], rax
  mov rdi, [rbp-552]
  mov rsi, [rbp-560]
  mov qword ptr [rbp-560], 0
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Canonical_x46_Ast_x46_decDataKind
  mov qword ptr [rbp-576], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-584], rax
  cmp qword ptr [rbp-584], 1
  jne .L734
  mov rdx, [rbp-576]
  mov qword ptr [rbp-576], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-600], rax
  mov rdx, [rbp-600]
  mov rax, [rdx]
  mov qword ptr [rbp-608], rax
  mov rdx, [rbp-600]
  mov qword ptr [rbp-600], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-616], rax
  mov rax, [rbp-16]
  sub rax, 1
  mov qword ptr [rbp-624], rax
  mov rax, [rbp-616]
  mov qword ptr [rbp-616], 0
  mov qword ptr [rbp-632], rax
  mov rdi, [rbp-624]
  mov rsi, [rbp-632]
  mov qword ptr [rbp-632], 0
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Canonical_x46_Ast_x46_decDataStyle
  mov qword ptr [rbp-648], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-656], rax
  cmp qword ptr [rbp-656], 1
  jne .L736
  mov rdx, [rbp-648]
  mov qword ptr [rbp-648], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-672], rax
  mov rdx, [rbp-672]
  mov rax, [rdx]
  mov qword ptr [rbp-680], rax
  mov rdx, [rbp-672]
  mov qword ptr [rbp-672], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-688], rax
  mov rax, [rbp-16]
  sub rax, 1
  mov qword ptr [rbp-696], rax
  mov rax, [rbp-688]
  mov qword ptr [rbp-688], 0
  mov qword ptr [rbp-704], rax
  mov rdi, [rbp-696]
  mov rsi, [rbp-704]
  mov qword ptr [rbp-704], 0
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Bytes_x46_decBool
  mov qword ptr [rbp-720], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-728], rax
  cmp qword ptr [rbp-728], 1
  jne .L738
  mov rdx, [rbp-720]
  mov qword ptr [rbp-720], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-744], rax
  mov rdx, [rbp-744]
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
  mov rdx, [rbp-848]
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
  mov rax, [rbp-848]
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
  mov rax, [rbp-872]
  mov qword ptr [rbp-872], 0
  mov qword ptr [rbp-880], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-888], rax
  mov rdx, [rbp-888]
  mov qword ptr [rdx], 1
  mov rax, [rbp-880]
  mov qword ptr [rbp-880], 0
  mov rdx, [rbp-888]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-888]
  mov qword ptr [rbp-888], 0
  jmp .L739
  .L738:
  cmp qword ptr [rbp-728], 0
  jne .L740
  .L738x:
  call rt_alloc16
  mov qword ptr [rbp-896], rax
  mov rdx, [rbp-896]
  mov qword ptr [rdx], 0
  mov rax, [rbp-896]
  mov qword ptr [rbp-896], 0
  jmp .L741
  .L740:
  call rt_trap_impossible
  .L741:
  .L739:
  jmp .L737
  .L736:
  cmp qword ptr [rbp-656], 0
  jne .L742
  .L736x:
  call rt_alloc16
  mov qword ptr [rbp-904], rax
  mov rdx, [rbp-904]
  mov qword ptr [rdx], 0
  mov rax, [rbp-904]
  mov qword ptr [rbp-904], 0
  jmp .L743
  .L742:
  call rt_trap_impossible
  .L743:
  .L737:
  jmp .L735
  .L734:
  cmp qword ptr [rbp-584], 0
  jne .L744
  .L734x:
  call rt_alloc16
  mov qword ptr [rbp-912], rax
  mov rdx, [rbp-912]
  mov qword ptr [rdx], 0
  mov rax, [rbp-912]
  mov qword ptr [rbp-912], 0
  jmp .L745
  .L744:
  call rt_trap_impossible
  .L745:
  .L735:
  jmp .L733
  .L732:
  cmp qword ptr [rbp-512], 0
  jne .L746
  .L732x:
  call rt_alloc16
  mov qword ptr [rbp-920], rax
  mov rdx, [rbp-920]
  mov qword ptr [rdx], 0
  mov rax, [rbp-920]
  mov qword ptr [rbp-920], 0
  jmp .L747
  .L746:
  call rt_trap_impossible
  .L747:
  .L733:
  jmp .L731
  .L730:
  cmp qword ptr [rbp-440], 0
  jne .L748
  .L730x:
  call rt_alloc16
  mov qword ptr [rbp-928], rax
  mov rdx, [rbp-928]
  mov qword ptr [rdx], 0
  mov rax, [rbp-928]
  mov qword ptr [rbp-928], 0
  jmp .L749
  .L748:
  call rt_trap_impossible
  .L749:
  .L731:
  jmp .L729
  .L728:
  cmp qword ptr [rbp-360], 0
  jne .L750
  .L728x:
  call rt_alloc16
  mov qword ptr [rbp-936], rax
  mov rdx, [rbp-936]
  mov qword ptr [rdx], 0
  mov rax, [rbp-936]
  mov qword ptr [rbp-936], 0
  jmp .L751
  .L750:
  call rt_trap_impossible
  .L751:
  .L729:
  jmp .L727
  .L726:
  cmp qword ptr [rbp-280], 0
  jne .L752
  .L726x:
  call rt_alloc16
  mov qword ptr [rbp-944], rax
  mov rdx, [rbp-944]
  mov qword ptr [rdx], 0
  mov rax, [rbp-944]
  mov qword ptr [rbp-944], 0
  jmp .L753
  .L752:
  call rt_trap_impossible
  .L753:
  .L727:
  jmp .L725
  .L724:
  cmp qword ptr [rbp-208], 0
  jne .L754
  .L724x:
  call rt_alloc16
  mov qword ptr [rbp-952], rax
  mov rdx, [rbp-952]
  mov qword ptr [rdx], 0
  mov rax, [rbp-952]
  mov qword ptr [rbp-952], 0
  jmp .L755
  .L754:
  call rt_trap_impossible
  .L755:
  .L725:
  jmp .L723
  .L722:
  cmp qword ptr [rbp-128], 0
  jne .L756
  .L722x:
  call rt_alloc16
  mov qword ptr [rbp-960], rax
  mov rdx, [rbp-960]
  mov qword ptr [rdx], 0
  mov rax, [rbp-960]
  mov qword ptr [rbp-960], 0
  jmp .L757
  .L756:
  call rt_trap_impossible
  .L757:
  .L723:
  jmp .L721
  .L712:
  mov rax, [rbp-16]
  sub rax, 1
  mov qword ptr [rbp-968], rax
  mov rax, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov qword ptr [rbp-976], rax
  mov rdi, [rbp-968]
  mov rsi, [rbp-976]
  mov qword ptr [rbp-976], 0
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Bytes_x46_decStr
  mov qword ptr [rbp-992], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-1000], rax
  cmp qword ptr [rbp-1000], 1
  jne .L758
  mov rdx, [rbp-992]
  mov qword ptr [rbp-992], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-1016], rax
  mov rdx, [rbp-1016]
  mov rax, [rdx]
  mov qword ptr [rbp-1024], rax
  mov rdx, [rbp-1016]
  mov qword ptr [rbp-1016], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-1032], rax
  mov rax, [rbp-16]
  sub rax, 1
  mov qword ptr [rbp-1040], rax
  mov rax, [rbp-1032]
  mov qword ptr [rbp-1032], 0
  mov qword ptr [rbp-1048], rax
  mov rdi, [rbp-1040]
  mov rsi, [rbp-1048]
  mov qword ptr [rbp-1048], 0
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Canonical_x46_Ast_x46_decExpr
  mov qword ptr [rbp-1064], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-1072], rax
  cmp qword ptr [rbp-1072], 1
  jne .L760
  mov rdx, [rbp-1064]
  mov qword ptr [rbp-1064], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-1088], rax
  mov rdx, [rbp-1088]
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
  mov rdx, [rbp-1136]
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
  mov rax, [rbp-1136]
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
  mov rax, [rbp-1160]
  mov qword ptr [rbp-1160], 0
  mov qword ptr [rbp-1168], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1176], rax
  mov rdx, [rbp-1176]
  mov qword ptr [rdx], 1
  mov rax, [rbp-1168]
  mov qword ptr [rbp-1168], 0
  mov rdx, [rbp-1176]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1176]
  mov qword ptr [rbp-1176], 0
  jmp .L761
  .L760:
  cmp qword ptr [rbp-1072], 0
  jne .L762
  .L760x:
  call rt_alloc16
  mov qword ptr [rbp-1184], rax
  mov rdx, [rbp-1184]
  mov qword ptr [rdx], 0
  mov rax, [rbp-1184]
  mov qword ptr [rbp-1184], 0
  jmp .L763
  .L762:
  call rt_trap_impossible
  .L763:
  .L761:
  jmp .L759
  .L758:
  cmp qword ptr [rbp-1000], 0
  jne .L764
  .L758x:
  call rt_alloc16
  mov qword ptr [rbp-1192], rax
  mov rdx, [rbp-1192]
  mov qword ptr [rdx], 0
  mov rax, [rbp-1192]
  mov qword ptr [rbp-1192], 0
  jmp .L765
  .L764:
  call rt_trap_impossible
  .L765:
  .L759:
  jmp .L721
  .L713:
  mov rax, [rbp-16]
  sub rax, 1
  mov qword ptr [rbp-1200], rax
  mov rax, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov qword ptr [rbp-1208], rax
  mov rdi, [rbp-1200]
  mov rsi, [rbp-1208]
  mov qword ptr [rbp-1208], 0
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Bytes_x46_decStr
  mov qword ptr [rbp-1224], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-1232], rax
  cmp qword ptr [rbp-1232], 1
  jne .L766
  mov rdx, [rbp-1224]
  mov qword ptr [rbp-1224], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-1248], rax
  mov rdx, [rbp-1248]
  mov rax, [rdx]
  mov qword ptr [rbp-1256], rax
  mov rdx, [rbp-1248]
  mov qword ptr [rbp-1248], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-1264], rax
  mov rax, [rbp-16]
  sub rax, 1
  mov qword ptr [rbp-1272], rax
  mov rax, [rbp-1264]
  mov qword ptr [rbp-1264], 0
  mov qword ptr [rbp-1280], rax
  mov rdi, [rbp-1272]
  mov rsi, [rbp-1280]
  mov qword ptr [rbp-1280], 0
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Bytes_x46_decStr
  mov qword ptr [rbp-1296], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-1304], rax
  cmp qword ptr [rbp-1304], 1
  jne .L768
  mov rdx, [rbp-1296]
  mov qword ptr [rbp-1296], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-1320], rax
  mov rdx, [rbp-1320]
  mov rax, [rdx]
  mov qword ptr [rbp-1328], rax
  mov rdx, [rbp-1320]
  mov qword ptr [rbp-1320], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-1336], rax
  mov rax, [rbp-16]
  sub rax, 1
  mov qword ptr [rbp-1344], rax
  mov rax, [rbp-1336]
  mov qword ptr [rbp-1336], 0
  mov qword ptr [rbp-1352], rax
  mov rdi, [rbp-1344]
  mov rsi, [rbp-1352]
  mov qword ptr [rbp-1352], 0
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Canonical_x46_Ast_x46_decExpr
  mov qword ptr [rbp-1368], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-1376], rax
  cmp qword ptr [rbp-1376], 1
  jne .L770
  mov rdx, [rbp-1368]
  mov qword ptr [rbp-1368], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-1392], rax
  mov rdx, [rbp-1392]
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
  mov rdx, [rbp-1448]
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
  mov rax, [rbp-1448]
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
  mov rax, [rbp-1472]
  mov qword ptr [rbp-1472], 0
  mov qword ptr [rbp-1480], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1488], rax
  mov rdx, [rbp-1488]
  mov qword ptr [rdx], 1
  mov rax, [rbp-1480]
  mov qword ptr [rbp-1480], 0
  mov rdx, [rbp-1488]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1488]
  mov qword ptr [rbp-1488], 0
  jmp .L771
  .L770:
  cmp qword ptr [rbp-1376], 0
  jne .L772
  .L770x:
  call rt_alloc16
  mov qword ptr [rbp-1496], rax
  mov rdx, [rbp-1496]
  mov qword ptr [rdx], 0
  mov rax, [rbp-1496]
  mov qword ptr [rbp-1496], 0
  jmp .L773
  .L772:
  call rt_trap_impossible
  .L773:
  .L771:
  jmp .L769
  .L768:
  cmp qword ptr [rbp-1304], 0
  jne .L774
  .L768x:
  call rt_alloc16
  mov qword ptr [rbp-1504], rax
  mov rdx, [rbp-1504]
  mov qword ptr [rdx], 0
  mov rax, [rbp-1504]
  mov qword ptr [rbp-1504], 0
  jmp .L775
  .L774:
  call rt_trap_impossible
  .L775:
  .L769:
  jmp .L767
  .L766:
  cmp qword ptr [rbp-1232], 0
  jne .L776
  .L766x:
  call rt_alloc16
  mov qword ptr [rbp-1512], rax
  mov rdx, [rbp-1512]
  mov qword ptr [rdx], 0
  mov rax, [rbp-1512]
  mov qword ptr [rbp-1512], 0
  jmp .L777
  .L776:
  call rt_trap_impossible
  .L777:
  .L767:
  jmp .L721
  .L714:
  mov rax, [rbp-16]
  sub rax, 1
  mov qword ptr [rbp-1520], rax
  mov rax, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov qword ptr [rbp-1528], rax
  mov rdi, [rbp-1520]
  mov rsi, [rbp-1528]
  mov qword ptr [rbp-1528], 0
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Bytes_x46_decStr
  mov qword ptr [rbp-1544], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-1552], rax
  cmp qword ptr [rbp-1552], 1
  jne .L778
  mov rdx, [rbp-1544]
  mov qword ptr [rbp-1544], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-1568], rax
  mov rdx, [rbp-1568]
  mov rax, [rdx]
  mov qword ptr [rbp-1576], rax
  mov rdx, [rbp-1568]
  mov qword ptr [rbp-1568], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-1584], rax
  mov rax, [rbp-16]
  sub rax, 1
  mov qword ptr [rbp-1592], rax
  mov rax, [rbp-1584]
  mov qword ptr [rbp-1584], 0
  mov qword ptr [rbp-1600], rax
  mov rdi, [rbp-1592]
  mov rsi, [rbp-1600]
  mov qword ptr [rbp-1600], 0
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Canonical_x46_Ast_x46_decExprList
  mov qword ptr [rbp-1616], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-1624], rax
  cmp qword ptr [rbp-1624], 1
  jne .L780
  mov rdx, [rbp-1616]
  mov qword ptr [rbp-1616], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-1640], rax
  mov rdx, [rbp-1640]
  mov rax, [rdx]
  mov qword ptr [rbp-1648], rax
  mov rdx, [rbp-1640]
  mov qword ptr [rbp-1640], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-1656], rax
  mov rax, [rbp-16]
  sub rax, 1
  mov qword ptr [rbp-1664], rax
  mov rax, [rbp-1656]
  mov qword ptr [rbp-1656], 0
  mov qword ptr [rbp-1672], rax
  mov rdi, [rbp-1664]
  mov rsi, [rbp-1672]
  mov qword ptr [rbp-1672], 0
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Canonical_x46_Ast_x46_decExpr
  mov qword ptr [rbp-1688], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-1696], rax
  cmp qword ptr [rbp-1696], 1
  jne .L782
  mov rdx, [rbp-1688]
  mov qword ptr [rbp-1688], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-1712], rax
  mov rdx, [rbp-1712]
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
  mov rdx, [rbp-1768]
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
  mov rax, [rbp-1768]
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
  mov rax, [rbp-1792]
  mov qword ptr [rbp-1792], 0
  mov qword ptr [rbp-1800], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1808], rax
  mov rdx, [rbp-1808]
  mov qword ptr [rdx], 1
  mov rax, [rbp-1800]
  mov qword ptr [rbp-1800], 0
  mov rdx, [rbp-1808]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1808]
  mov qword ptr [rbp-1808], 0
  jmp .L783
  .L782:
  cmp qword ptr [rbp-1696], 0
  jne .L784
  .L782x:
  call rt_alloc16
  mov qword ptr [rbp-1816], rax
  mov rdx, [rbp-1816]
  mov qword ptr [rdx], 0
  mov rax, [rbp-1816]
  mov qword ptr [rbp-1816], 0
  jmp .L785
  .L784:
  call rt_trap_impossible
  .L785:
  .L783:
  jmp .L781
  .L780:
  cmp qword ptr [rbp-1624], 0
  jne .L786
  .L780x:
  call rt_alloc16
  mov qword ptr [rbp-1824], rax
  mov rdx, [rbp-1824]
  mov qword ptr [rdx], 0
  mov rax, [rbp-1824]
  mov qword ptr [rbp-1824], 0
  jmp .L787
  .L786:
  call rt_trap_impossible
  .L787:
  .L781:
  jmp .L779
  .L778:
  cmp qword ptr [rbp-1552], 0
  jne .L788
  .L778x:
  call rt_alloc16
  mov qword ptr [rbp-1832], rax
  mov rdx, [rbp-1832]
  mov qword ptr [rdx], 0
  mov rax, [rbp-1832]
  mov qword ptr [rbp-1832], 0
  jmp .L789
  .L788:
  call rt_trap_impossible
  .L789:
  .L779:
  jmp .L721
  .L715:
  mov rax, [rbp-16]
  sub rax, 1
  mov qword ptr [rbp-1840], rax
  mov rax, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov qword ptr [rbp-1848], rax
  mov rdi, [rbp-1840]
  mov rsi, [rbp-1848]
  mov qword ptr [rbp-1848], 0
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Bytes_x46_decStr
  mov qword ptr [rbp-1864], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-1872], rax
  cmp qword ptr [rbp-1872], 1
  jne .L790
  mov rdx, [rbp-1864]
  mov qword ptr [rbp-1864], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-1888], rax
  mov rdx, [rbp-1888]
  mov rax, [rdx]
  mov qword ptr [rbp-1896], rax
  mov rdx, [rbp-1888]
  mov qword ptr [rbp-1888], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-1904], rax
  mov rax, [rbp-16]
  sub rax, 1
  mov qword ptr [rbp-1912], rax
  mov rax, [rbp-1904]
  mov qword ptr [rbp-1904], 0
  mov qword ptr [rbp-1920], rax
  mov rdi, [rbp-1912]
  mov rsi, [rbp-1920]
  mov qword ptr [rbp-1920], 0
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Canonical_x46_Ast_x46_decPatList
  mov qword ptr [rbp-1936], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-1944], rax
  cmp qword ptr [rbp-1944], 1
  jne .L792
  mov rdx, [rbp-1936]
  mov qword ptr [rbp-1936], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-1960], rax
  mov rdx, [rbp-1960]
  mov rax, [rdx]
  mov qword ptr [rbp-1968], rax
  mov rdx, [rbp-1960]
  mov qword ptr [rbp-1960], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-1976], rax
  mov rax, [rbp-16]
  sub rax, 1
  mov qword ptr [rbp-1984], rax
  mov rax, [rbp-1976]
  mov qword ptr [rbp-1976], 0
  mov qword ptr [rbp-1992], rax
  mov rdi, [rbp-1984]
  mov rsi, [rbp-1992]
  mov qword ptr [rbp-1992], 0
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Canonical_x46_Ast_x46_decExpr
  mov qword ptr [rbp-2008], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-2016], rax
  cmp qword ptr [rbp-2016], 1
  jne .L794
  mov rdx, [rbp-2008]
  mov qword ptr [rbp-2008], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-2032], rax
  mov rdx, [rbp-2032]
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
  mov rdx, [rbp-2088]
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
  mov rax, [rbp-2088]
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
  mov rax, [rbp-2112]
  mov qword ptr [rbp-2112], 0
  mov qword ptr [rbp-2120], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-2128], rax
  mov rdx, [rbp-2128]
  mov qword ptr [rdx], 1
  mov rax, [rbp-2120]
  mov qword ptr [rbp-2120], 0
  mov rdx, [rbp-2128]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-2128]
  mov qword ptr [rbp-2128], 0
  jmp .L795
  .L794:
  cmp qword ptr [rbp-2016], 0
  jne .L796
  .L794x:
  call rt_alloc16
  mov qword ptr [rbp-2136], rax
  mov rdx, [rbp-2136]
  mov qword ptr [rdx], 0
  mov rax, [rbp-2136]
  mov qword ptr [rbp-2136], 0
  jmp .L797
  .L796:
  call rt_trap_impossible
  .L797:
  .L795:
  jmp .L793
  .L792:
  cmp qword ptr [rbp-1944], 0
  jne .L798
  .L792x:
  call rt_alloc16
  mov qword ptr [rbp-2144], rax
  mov rdx, [rbp-2144]
  mov qword ptr [rdx], 0
  mov rax, [rbp-2144]
  mov qword ptr [rbp-2144], 0
  jmp .L799
  .L798:
  call rt_trap_impossible
  .L799:
  .L793:
  jmp .L791
  .L790:
  cmp qword ptr [rbp-1872], 0
  jne .L800
  .L790x:
  call rt_alloc16
  mov qword ptr [rbp-2152], rax
  mov rdx, [rbp-2152]
  mov qword ptr [rdx], 0
  mov rax, [rbp-2152]
  mov qword ptr [rbp-2152], 0
  jmp .L801
  .L800:
  call rt_trap_impossible
  .L801:
  .L791:
  jmp .L721
  .L716:
  mov rax, [rbp-16]
  sub rax, 1
  mov qword ptr [rbp-2160], rax
  mov rax, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov qword ptr [rbp-2168], rax
  mov rdi, [rbp-2160]
  mov rsi, [rbp-2168]
  mov qword ptr [rbp-2168], 0
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Bytes_x46_decStr
  mov qword ptr [rbp-2184], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-2192], rax
  cmp qword ptr [rbp-2192], 1
  jne .L802
  mov rdx, [rbp-2184]
  mov qword ptr [rbp-2184], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-2208], rax
  mov rdx, [rbp-2208]
  mov rax, [rdx]
  mov qword ptr [rbp-2216], rax
  mov rdx, [rbp-2208]
  mov qword ptr [rbp-2208], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-2224], rax
  lea rax, [rip + vuna_static_vuna_gv_Vuna_x46_Compiler_x46_Base_x46_Bytes_x46_decStr_2]
  mov qword ptr [rbp-2232], rax
  mov rax, [rbp-16]
  sub rax, 1
  mov qword ptr [rbp-2240], rax
  mov rax, [rbp-2224]
  mov qword ptr [rbp-2224], 0
  mov qword ptr [rbp-2248], rax
  mov rdi, [rbp-2232]
  mov qword ptr [rbp-2232], 0
  mov rsi, [rbp-2240]
  mov rdx, [rbp-2248]
  mov qword ptr [rbp-2248], 0
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Bytes_x46_decList
  mov qword ptr [rbp-2264], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-2272], rax
  cmp qword ptr [rbp-2272], 1
  jne .L804
  mov rdx, [rbp-2264]
  mov qword ptr [rbp-2264], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-2288], rax
  mov rdx, [rbp-2288]
  mov rax, [rdx]
  mov qword ptr [rbp-2296], rax
  mov rdx, [rbp-2288]
  mov qword ptr [rbp-2288], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-2304], rax
  lea rax, [rip + vuna_static_vuna_gv_Vuna_x46_Compiler_x46_Frontend_x46_Canonical_x46_Ast_x46_decField_2]
  mov qword ptr [rbp-2312], rax
  mov rax, [rbp-16]
  sub rax, 1
  mov qword ptr [rbp-2320], rax
  mov rax, [rbp-2304]
  mov qword ptr [rbp-2304], 0
  mov qword ptr [rbp-2328], rax
  mov rdi, [rbp-2312]
  mov qword ptr [rbp-2312], 0
  mov rsi, [rbp-2320]
  mov rdx, [rbp-2328]
  mov qword ptr [rbp-2328], 0
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Bytes_x46_decList
  mov qword ptr [rbp-2344], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-2352], rax
  cmp qword ptr [rbp-2352], 1
  jne .L806
  mov rdx, [rbp-2344]
  mov qword ptr [rbp-2344], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-2368], rax
  mov rdx, [rbp-2368]
  mov rax, [rdx]
  mov qword ptr [rbp-2376], rax
  mov rdx, [rbp-2368]
  mov qword ptr [rbp-2368], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-2384], rax
  lea rax, [rip + vuna_static_vuna_gv_Vuna_x46_Compiler_x46_Base_x46_Bytes_x46_decStr_2]
  mov qword ptr [rbp-2392], rax
  mov rax, [rbp-16]
  sub rax, 1
  mov qword ptr [rbp-2400], rax
  mov rax, [rbp-2384]
  mov qword ptr [rbp-2384], 0
  mov qword ptr [rbp-2408], rax
  mov rdi, [rbp-2392]
  mov qword ptr [rbp-2392], 0
  mov rsi, [rbp-2400]
  mov rdx, [rbp-2408]
  mov qword ptr [rbp-2408], 0
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Bytes_x46_decList
  mov qword ptr [rbp-2424], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-2432], rax
  cmp qword ptr [rbp-2432], 1
  jne .L808
  mov rdx, [rbp-2424]
  mov qword ptr [rbp-2424], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-2448], rax
  mov rdx, [rbp-2448]
  mov rax, [rdx]
  mov qword ptr [rbp-2456], rax
  mov rdx, [rbp-2448]
  mov qword ptr [rbp-2448], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-2464], rax
  mov rax, [rbp-16]
  sub rax, 1
  mov qword ptr [rbp-2472], rax
  mov rax, [rbp-2464]
  mov qword ptr [rbp-2464], 0
  mov qword ptr [rbp-2480], rax
  mov rdi, [rbp-2472]
  mov rsi, [rbp-2480]
  mov qword ptr [rbp-2480], 0
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Bytes_x46_decBool
  mov qword ptr [rbp-2496], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-2504], rax
  cmp qword ptr [rbp-2504], 1
  jne .L810
  mov rdx, [rbp-2496]
  mov qword ptr [rbp-2496], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-2520], rax
  mov rdx, [rbp-2520]
  mov rax, [rdx]
  mov qword ptr [rbp-2528], rax
  mov rdx, [rbp-2520]
  mov qword ptr [rbp-2520], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-2536], rax
  mov rax, [rbp-16]
  sub rax, 1
  mov qword ptr [rbp-2544], rax
  mov rax, [rbp-2536]
  mov qword ptr [rbp-2536], 0
  mov qword ptr [rbp-2552], rax
  mov rdi, [rbp-2544]
  mov rsi, [rbp-2552]
  mov qword ptr [rbp-2552], 0
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Bytes_x46_decBool
  mov qword ptr [rbp-2568], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-2576], rax
  cmp qword ptr [rbp-2576], 1
  jne .L812
  mov rdx, [rbp-2568]
  mov qword ptr [rbp-2568], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-2592], rax
  mov rdx, [rbp-2592]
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
  mov rdx, [rbp-2672]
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
  mov rax, [rbp-2672]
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
  mov rax, [rbp-2696]
  mov qword ptr [rbp-2696], 0
  mov qword ptr [rbp-2704], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-2712], rax
  mov rdx, [rbp-2712]
  mov qword ptr [rdx], 1
  mov rax, [rbp-2704]
  mov qword ptr [rbp-2704], 0
  mov rdx, [rbp-2712]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-2712]
  mov qword ptr [rbp-2712], 0
  jmp .L813
  .L812:
  cmp qword ptr [rbp-2576], 0
  jne .L814
  .L812x:
  call rt_alloc16
  mov qword ptr [rbp-2720], rax
  mov rdx, [rbp-2720]
  mov qword ptr [rdx], 0
  mov rax, [rbp-2720]
  mov qword ptr [rbp-2720], 0
  jmp .L815
  .L814:
  call rt_trap_impossible
  .L815:
  .L813:
  jmp .L811
  .L810:
  cmp qword ptr [rbp-2504], 0
  jne .L816
  .L810x:
  call rt_alloc16
  mov qword ptr [rbp-2728], rax
  mov rdx, [rbp-2728]
  mov qword ptr [rdx], 0
  mov rax, [rbp-2728]
  mov qword ptr [rbp-2728], 0
  jmp .L817
  .L816:
  call rt_trap_impossible
  .L817:
  .L811:
  jmp .L809
  .L808:
  cmp qword ptr [rbp-2432], 0
  jne .L818
  .L808x:
  call rt_alloc16
  mov qword ptr [rbp-2736], rax
  mov rdx, [rbp-2736]
  mov qword ptr [rdx], 0
  mov rax, [rbp-2736]
  mov qword ptr [rbp-2736], 0
  jmp .L819
  .L818:
  call rt_trap_impossible
  .L819:
  .L809:
  jmp .L807
  .L806:
  cmp qword ptr [rbp-2352], 0
  jne .L820
  .L806x:
  call rt_alloc16
  mov qword ptr [rbp-2744], rax
  mov rdx, [rbp-2744]
  mov qword ptr [rdx], 0
  mov rax, [rbp-2744]
  mov qword ptr [rbp-2744], 0
  jmp .L821
  .L820:
  call rt_trap_impossible
  .L821:
  .L807:
  jmp .L805
  .L804:
  cmp qword ptr [rbp-2272], 0
  jne .L822
  .L804x:
  call rt_alloc16
  mov qword ptr [rbp-2752], rax
  mov rdx, [rbp-2752]
  mov qword ptr [rdx], 0
  mov rax, [rbp-2752]
  mov qword ptr [rbp-2752], 0
  jmp .L823
  .L822:
  call rt_trap_impossible
  .L823:
  .L805:
  jmp .L803
  .L802:
  cmp qword ptr [rbp-2192], 0
  jne .L824
  .L802x:
  call rt_alloc16
  mov qword ptr [rbp-2760], rax
  mov rdx, [rbp-2760]
  mov qword ptr [rdx], 0
  mov rax, [rbp-2760]
  mov qword ptr [rbp-2760], 0
  jmp .L825
  .L824:
  call rt_trap_impossible
  .L825:
  .L803:
  jmp .L721
  .L717:
  mov rax, [rbp-16]
  sub rax, 1
  mov qword ptr [rbp-2768], rax
  mov rax, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov qword ptr [rbp-2776], rax
  mov rdi, [rbp-2768]
  mov rsi, [rbp-2776]
  mov qword ptr [rbp-2776], 0
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Bytes_x46_decStr
  mov qword ptr [rbp-2792], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-2800], rax
  cmp qword ptr [rbp-2800], 1
  jne .L826
  mov rdx, [rbp-2792]
  mov qword ptr [rbp-2792], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-2816], rax
  mov rdx, [rbp-2816]
  mov rax, [rdx]
  mov qword ptr [rbp-2824], rax
  mov rdx, [rbp-2816]
  mov qword ptr [rbp-2816], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-2832], rax
  lea rax, [rip + vuna_static_vuna_gv_Vuna_x46_Compiler_x46_Frontend_x46_Canonical_x46_Ast_x46_decClassParam_2]
  mov qword ptr [rbp-2840], rax
  mov rax, [rbp-16]
  sub rax, 1
  mov qword ptr [rbp-2848], rax
  mov rax, [rbp-2832]
  mov qword ptr [rbp-2832], 0
  mov qword ptr [rbp-2856], rax
  mov rdi, [rbp-2840]
  mov qword ptr [rbp-2840], 0
  mov rsi, [rbp-2848]
  mov rdx, [rbp-2856]
  mov qword ptr [rbp-2856], 0
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Bytes_x46_decList
  mov qword ptr [rbp-2872], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-2880], rax
  cmp qword ptr [rbp-2880], 1
  jne .L828
  mov rdx, [rbp-2872]
  mov qword ptr [rbp-2872], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-2896], rax
  mov rdx, [rbp-2896]
  mov rax, [rdx]
  mov qword ptr [rbp-2904], rax
  mov rdx, [rbp-2896]
  mov qword ptr [rbp-2896], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-2912], rax
  mov rax, [rbp-16]
  sub rax, 1
  mov qword ptr [rbp-2920], rax
  mov rax, [rbp-2912]
  mov qword ptr [rbp-2912], 0
  mov qword ptr [rbp-2928], rax
  mov rdi, [rbp-2920]
  mov rsi, [rbp-2928]
  mov qword ptr [rbp-2928], 0
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Canonical_x46_Ast_x46_decExprList
  mov qword ptr [rbp-2944], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-2952], rax
  cmp qword ptr [rbp-2952], 1
  jne .L830
  mov rdx, [rbp-2944]
  mov qword ptr [rbp-2944], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-2968], rax
  mov rdx, [rbp-2968]
  mov rax, [rdx]
  mov qword ptr [rbp-2976], rax
  mov rdx, [rbp-2968]
  mov qword ptr [rbp-2968], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-2984], rax
  lea rax, [rip + vuna_static_vuna_gv_Vuna_x46_Compiler_x46_Frontend_x46_Canonical_x46_Ast_x46_decClassMethod_2]
  mov qword ptr [rbp-2992], rax
  mov rax, [rbp-16]
  sub rax, 1
  mov qword ptr [rbp-3000], rax
  mov rax, [rbp-2984]
  mov qword ptr [rbp-2984], 0
  mov qword ptr [rbp-3008], rax
  mov rdi, [rbp-2992]
  mov qword ptr [rbp-2992], 0
  mov rsi, [rbp-3000]
  mov rdx, [rbp-3008]
  mov qword ptr [rbp-3008], 0
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Bytes_x46_decList
  mov qword ptr [rbp-3024], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-3032], rax
  cmp qword ptr [rbp-3032], 1
  jne .L832
  mov rdx, [rbp-3024]
  mov qword ptr [rbp-3024], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-3048], rax
  mov rdx, [rbp-3048]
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
  mov rdx, [rbp-3112]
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
  mov rax, [rbp-3112]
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
  mov rax, [rbp-3136]
  mov qword ptr [rbp-3136], 0
  mov qword ptr [rbp-3144], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-3152], rax
  mov rdx, [rbp-3152]
  mov qword ptr [rdx], 1
  mov rax, [rbp-3144]
  mov qword ptr [rbp-3144], 0
  mov rdx, [rbp-3152]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-3152]
  mov qword ptr [rbp-3152], 0
  jmp .L833
  .L832:
  cmp qword ptr [rbp-3032], 0
  jne .L834
  .L832x:
  call rt_alloc16
  mov qword ptr [rbp-3160], rax
  mov rdx, [rbp-3160]
  mov qword ptr [rdx], 0
  mov rax, [rbp-3160]
  mov qword ptr [rbp-3160], 0
  jmp .L835
  .L834:
  call rt_trap_impossible
  .L835:
  .L833:
  jmp .L831
  .L830:
  cmp qword ptr [rbp-2952], 0
  jne .L836
  .L830x:
  call rt_alloc16
  mov qword ptr [rbp-3168], rax
  mov rdx, [rbp-3168]
  mov qword ptr [rdx], 0
  mov rax, [rbp-3168]
  mov qword ptr [rbp-3168], 0
  jmp .L837
  .L836:
  call rt_trap_impossible
  .L837:
  .L831:
  jmp .L829
  .L828:
  cmp qword ptr [rbp-2880], 0
  jne .L838
  .L828x:
  call rt_alloc16
  mov qword ptr [rbp-3176], rax
  mov rdx, [rbp-3176]
  mov qword ptr [rdx], 0
  mov rax, [rbp-3176]
  mov qword ptr [rbp-3176], 0
  jmp .L839
  .L838:
  call rt_trap_impossible
  .L839:
  .L829:
  jmp .L827
  .L826:
  cmp qword ptr [rbp-2800], 0
  jne .L840
  .L826x:
  call rt_alloc16
  mov qword ptr [rbp-3184], rax
  mov rdx, [rbp-3184]
  mov qword ptr [rdx], 0
  mov rax, [rbp-3184]
  mov qword ptr [rbp-3184], 0
  jmp .L841
  .L840:
  call rt_trap_impossible
  .L841:
  .L827:
  jmp .L721
  .L718:
  mov rax, [rbp-16]
  sub rax, 1
  mov qword ptr [rbp-3192], rax
  mov rax, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov qword ptr [rbp-3200], rax
  mov rdi, [rbp-3192]
  mov rsi, [rbp-3200]
  mov qword ptr [rbp-3200], 0
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Canonical_x46_Ast_x46_decExprList
  mov qword ptr [rbp-3216], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-3224], rax
  cmp qword ptr [rbp-3224], 1
  jne .L842
  mov rdx, [rbp-3216]
  mov qword ptr [rbp-3216], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-3240], rax
  mov rdx, [rbp-3240]
  mov rax, [rdx]
  mov qword ptr [rbp-3248], rax
  mov rdx, [rbp-3240]
  mov qword ptr [rbp-3240], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-3256], rax
  mov rax, [rbp-16]
  sub rax, 1
  mov qword ptr [rbp-3264], rax
  mov rax, [rbp-3256]
  mov qword ptr [rbp-3256], 0
  mov qword ptr [rbp-3272], rax
  mov rdi, [rbp-3264]
  mov rsi, [rbp-3272]
  mov qword ptr [rbp-3272], 0
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Canonical_x46_Ast_x46_decExpr
  mov qword ptr [rbp-3288], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-3296], rax
  cmp qword ptr [rbp-3296], 1
  jne .L844
  mov rdx, [rbp-3288]
  mov qword ptr [rbp-3288], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-3312], rax
  mov rdx, [rbp-3312]
  mov rax, [rdx]
  mov qword ptr [rbp-3320], rax
  mov rdx, [rbp-3312]
  mov qword ptr [rbp-3312], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-3328], rax
  mov rax, [rbp-16]
  sub rax, 1
  mov qword ptr [rbp-3336], rax
  mov rax, [rbp-3328]
  mov qword ptr [rbp-3328], 0
  mov qword ptr [rbp-3344], rax
  mov rdi, [rbp-3336]
  mov rsi, [rbp-3344]
  mov qword ptr [rbp-3344], 0
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Canonical_x46_Ast_x46_decDecls
  mov qword ptr [rbp-3360], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-3368], rax
  cmp qword ptr [rbp-3368], 1
  jne .L846
  mov rdx, [rbp-3360]
  mov qword ptr [rbp-3360], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-3384], rax
  mov rdx, [rbp-3384]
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
  mov rdx, [rbp-3440]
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
  mov rax, [rbp-3440]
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
  mov rax, [rbp-3464]
  mov qword ptr [rbp-3464], 0
  mov qword ptr [rbp-3472], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-3480], rax
  mov rdx, [rbp-3480]
  mov qword ptr [rdx], 1
  mov rax, [rbp-3472]
  mov qword ptr [rbp-3472], 0
  mov rdx, [rbp-3480]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-3480]
  mov qword ptr [rbp-3480], 0
  jmp .L847
  .L846:
  cmp qword ptr [rbp-3368], 0
  jne .L848
  .L846x:
  call rt_alloc16
  mov qword ptr [rbp-3488], rax
  mov rdx, [rbp-3488]
  mov qword ptr [rdx], 0
  mov rax, [rbp-3488]
  mov qword ptr [rbp-3488], 0
  jmp .L849
  .L848:
  call rt_trap_impossible
  .L849:
  .L847:
  jmp .L845
  .L844:
  cmp qword ptr [rbp-3296], 0
  jne .L850
  .L844x:
  call rt_alloc16
  mov qword ptr [rbp-3496], rax
  mov rdx, [rbp-3496]
  mov qword ptr [rdx], 0
  mov rax, [rbp-3496]
  mov qword ptr [rbp-3496], 0
  jmp .L851
  .L850:
  call rt_trap_impossible
  .L851:
  .L845:
  jmp .L843
  .L842:
  cmp qword ptr [rbp-3224], 0
  jne .L852
  .L842x:
  call rt_alloc16
  mov qword ptr [rbp-3504], rax
  mov rdx, [rbp-3504]
  mov qword ptr [rdx], 0
  mov rax, [rbp-3504]
  mov qword ptr [rbp-3504], 0
  jmp .L853
  .L852:
  call rt_trap_impossible
  .L853:
  .L843:
  jmp .L721
  .L720:
  call rt_alloc16
  mov qword ptr [rbp-3512], rax
  mov rdx, [rbp-3512]
  mov qword ptr [rdx], 0
  mov rax, [rbp-3512]
  .L721:
  jmp .L710
  .L709:
  cmp qword ptr [rbp-56], 0
  jne .L854
  .L709x:
  call rt_alloc16
  mov qword ptr [rbp-3520], rax
  mov rdx, [rbp-3520]
  mov qword ptr [rdx], 0
  mov rax, [rbp-3520]
  mov qword ptr [rbp-3520], 0
  jmp .L855
  .L854:
  call rt_trap_impossible
  .L855:
  .L710:
  .L708:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Frontend_x46_Canonical_x46_Ast_x46_decDecls
vuna_Vuna_x46_Compiler_x46_Frontend_x46_Canonical_x46_Ast_x46_decDecls:
  push rbp
  mov rbp, rsp
  sub rsp, 144
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-144], 0
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L856:
  mov rax, [rbp-16]
  test rax, rax
  jg .L857
  call rt_alloc16
  mov qword ptr [rbp-32], rax
  mov rdx, [rbp-32]
  mov qword ptr [rdx], 0
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  jmp .L858
  .L857:
  mov rdi, [rbp-16]
  mov rsi, [rbp-24]
  mov qword ptr [rbp-24], 0
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Canonical_x46_Ast_x46_decListHead
  mov qword ptr [rbp-48], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-56], rax
  cmp qword ptr [rbp-56], 1
  jne .L859
  mov rdx, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-72], rax
  mov rdx, [rbp-72]
  mov rax, [rdx]
  mov qword ptr [rbp-80], rax
  mov rdx, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-88], rax
  mov rax, [rbp-16]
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
  mov rdx, [rbp-120]
  mov qword ptr [rdx], 0
  mov rax, [rbp-120]
  mov qword ptr [rbp-120], 0
  mov qword ptr [rbp-128], rax
  mov rdi, [rbp-96]
  mov rsi, [rbp-104]
  mov qword ptr [rbp-104], 0
  mov rdx, [rbp-112]
  mov qword ptr [rbp-112], 0
  mov rcx, [rbp-128]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Frontend_x46_Canonical_x46_Ast_x46_decDeclsItems
  .L859:
  cmp qword ptr [rbp-56], 0
  jne .L861
  .L859x:
  call rt_alloc16
  mov qword ptr [rbp-136], rax
  mov rdx, [rbp-136]
  mov qword ptr [rdx], 0
  mov rax, [rbp-136]
  mov qword ptr [rbp-136], 0
  jmp .L862
  .L861:
  call rt_trap_impossible
  .L862:
  .L860:
  .L858:
  mov rsp, rbp
  pop rbp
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
  .L863:
  test rbx, rbx
  jg .L864
  .L863x:
  call rt_alloc16
  mov qword ptr [rbp-48], rax
  mov rdx, [rbp-48]
  mov qword ptr [rdx], 0
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  jmp .L865
  .L864:
  test r12, r12
  jg .L866
  .L864x:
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
  mov rax, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov qword ptr [rbp-80], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-88], rax
  mov rdx, [rbp-88]
  mov qword ptr [rdx], 1
  mov rax, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov rdx, [rbp-88]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-88]
  mov qword ptr [rbp-88], 0
  jmp .L867
  .L866:
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-96], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-104], rax
  mov rdi, [rbp-96]
  mov rsi, [rbp-104]
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Canonical_x46_Ast_x46_decDecl
  mov qword ptr [rbp-120], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-128], rax
  cmp qword ptr [rbp-128], 1
  jne .L868
  mov rdx, [rbp-120]
  mov qword ptr [rbp-120], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-144], rax
  mov rdx, [rbp-144]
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
  mov rdx, [rbp-184]
  mov qword ptr [rdx], 1
  mov rax, [rbp-168]
  mov rdx, [rbp-184]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-176]
  mov rdx, [rbp-184]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-184]
  mov qword ptr [rbp-40], rax
  jmp .L863
  .L868:
  cmp qword ptr [rbp-128], 0
  jne .L870
  .L868x:
  call rt_alloc16
  mov qword ptr [rbp-192], rax
  mov rdx, [rbp-192]
  mov qword ptr [rdx], 0
  mov rax, [rbp-192]
  mov qword ptr [rbp-192], 0
  jmp .L871
  .L870:
  call rt_trap_impossible
  .L871:
  .L869:
  .L867:
  .L865:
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
  .L872:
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
  lea rax, [rip + vuna_static_vuna_gv_Vuna_x46_Compiler_x46_Base_x46_Bytes_x46_encStr_2]
  mov qword ptr [rbp-64], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-72], rax
  mov rdx, [rbp-72]
  mov rax, [rdx+16]
  mov qword ptr [rbp-80], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-88], rax
  mov rdi, [rbp-64]
  mov rsi, [rbp-80]
  mov rdx, [rbp-88]
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Bytes_x46_encMaybe
  mov qword ptr [rbp-96], rax
  mov rdi, [rbp-56]
  mov rsi, [rbp-96]
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Bytes_x46_encBool
  mov qword ptr [rbp-104], rax
  mov rdi, [rbp-40]
  mov rsi, [rbp-104]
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
  .L873:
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
  mov rax, [rbp-16]
  mov qword ptr [rbp-64], rax
  mov rdx, [rbp-64]
  mov rax, [rdx+16]
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-80], rax
  mov rdi, [rbp-72]
  mov rsi, [rbp-80]
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Bytes_x46_encInt
  mov qword ptr [rbp-88], rax
  mov rdi, [rbp-56]
  mov rsi, [rbp-88]
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Bytes_x46_encInt
  mov qword ptr [rbp-96], rax
  mov rdi, [rbp-40]
  mov rsi, [rbp-96]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Bytes_x46_encStr
.globl vuna_Vuna_x46_Compiler_x46_Frontend_x46_Canonical_x46_Ast_x46_decImport_lam877
vuna_Vuna_x46_Compiler_x46_Frontend_x46_Canonical_x46_Ast_x46_decImport_lam877:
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
  mov rax, [rbp-32]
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
  mov rax, [rbp-80]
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
  mov rax, [rbp-104]
  mov qword ptr [rbp-112], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-120], rax
  mov rdx, [rbp-120]
  mov qword ptr [rdx], 1
  mov rax, [rbp-112]
  mov rdx, [rbp-120]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-120]
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Frontend_x46_Canonical_x46_Ast_x46_decImport_lam876
vuna_Vuna_x46_Compiler_x46_Frontend_x46_Canonical_x46_Ast_x46_decImport_lam876:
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
  mov rdx, [rbp-64]
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Bytes_x46_decMaybe
  mov qword ptr [rbp-72], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-80], rax
  lea rax, [rip + vuna_Vuna_x46_Compiler_x46_Frontend_x46_Canonical_x46_Ast_x46_decImport_lam877]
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
  mov rax, [rbp-80]
  mov qword ptr [rbp-88], rax
  mov rdi, [rbp-72]
  mov rsi, [rbp-88]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Bytes_x46_thenPair
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Frontend_x46_Canonical_x46_Ast_x46_decImport_lam875
vuna_Vuna_x46_Compiler_x46_Frontend_x46_Canonical_x46_Ast_x46_decImport_lam875:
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
  mov rax, [rbp-32]
  mov qword ptr [rbp-48], rax
  mov rdi, [rbp-40]
  mov rsi, [rbp-48]
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Bytes_x46_decBool
  mov qword ptr [rbp-56], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-64], rax
  lea rax, [rip + vuna_Vuna_x46_Compiler_x46_Frontend_x46_Canonical_x46_Ast_x46_decImport_lam876]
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
  mov rax, [rbp-64]
  mov qword ptr [rbp-72], rax
  mov rdi, [rbp-56]
  mov rsi, [rbp-72]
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
  .L874:
  mov rax, [rbp-16]
  sub rax, 1
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-32], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-40], rax
  mov rdi, [rbp-32]
  mov rsi, [rbp-40]
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Bytes_x46_decStr
  mov qword ptr [rbp-48], rax
  call rt_alloc32
  mov qword ptr [rbp-56], rax
  lea rax, [rip + vuna_Vuna_x46_Compiler_x46_Frontend_x46_Canonical_x46_Ast_x46_decImport_lam875]
  mov rdx, [rbp-56]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-56]
  mov qword ptr [rdx+8], 2
  mov rax, [rbp-16]
  mov rdx, [rbp-56]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-64], rax
  mov rdi, [rbp-48]
  mov rsi, [rbp-64]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Bytes_x46_thenPair
.globl vuna_Vuna_x46_Compiler_x46_Frontend_x46_Canonical_x46_Ast_x46_decFixity_lam881
vuna_Vuna_x46_Compiler_x46_Frontend_x46_Canonical_x46_Ast_x46_decFixity_lam881:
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
  mov rax, [rbp-32]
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
  mov rax, [rbp-80]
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
  mov rax, [rbp-104]
  mov qword ptr [rbp-112], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-120], rax
  mov rdx, [rbp-120]
  mov qword ptr [rdx], 1
  mov rax, [rbp-112]
  mov rdx, [rbp-120]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-120]
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Frontend_x46_Canonical_x46_Ast_x46_decFixity_lam880
vuna_Vuna_x46_Compiler_x46_Frontend_x46_Canonical_x46_Ast_x46_decFixity_lam880:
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
  mov rax, [rbp-40]
  mov qword ptr [rbp-56], rax
  mov rdi, [rbp-48]
  mov rsi, [rbp-56]
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Bytes_x46_decInt
  mov qword ptr [rbp-64], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-72], rax
  lea rax, [rip + vuna_Vuna_x46_Compiler_x46_Frontend_x46_Canonical_x46_Ast_x46_decFixity_lam881]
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
  mov rax, [rbp-72]
  mov qword ptr [rbp-80], rax
  mov rdi, [rbp-64]
  mov rsi, [rbp-80]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Bytes_x46_thenPair
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Frontend_x46_Canonical_x46_Ast_x46_decFixity_lam879
vuna_Vuna_x46_Compiler_x46_Frontend_x46_Canonical_x46_Ast_x46_decFixity_lam879:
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
  mov rax, [rbp-32]
  mov qword ptr [rbp-48], rax
  mov rdi, [rbp-40]
  mov rsi, [rbp-48]
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Bytes_x46_decInt
  mov qword ptr [rbp-56], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-64], rax
  lea rax, [rip + vuna_Vuna_x46_Compiler_x46_Frontend_x46_Canonical_x46_Ast_x46_decFixity_lam880]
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
  mov rax, [rbp-64]
  mov qword ptr [rbp-72], rax
  mov rdi, [rbp-56]
  mov rsi, [rbp-72]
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
  .L878:
  mov rax, [rbp-16]
  sub rax, 1
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-32], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-40], rax
  mov rdi, [rbp-32]
  mov rsi, [rbp-40]
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Bytes_x46_decStr
  mov qword ptr [rbp-48], rax
  call rt_alloc32
  mov qword ptr [rbp-56], rax
  lea rax, [rip + vuna_Vuna_x46_Compiler_x46_Frontend_x46_Canonical_x46_Ast_x46_decFixity_lam879]
  mov rdx, [rbp-56]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-56]
  mov qword ptr [rdx+8], 2
  mov rax, [rbp-16]
  mov rdx, [rbp-56]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-64], rax
  mov rdi, [rbp-48]
  mov rsi, [rbp-64]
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
