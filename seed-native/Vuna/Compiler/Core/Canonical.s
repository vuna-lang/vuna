.intel_syntax noprefix
.section .rodata
.Llit_0:
  .quad 0
  .ascii ""
.Llit_1:
  .quad 1
  .ascii "["
.Llit_2:
  .quad 1
  .ascii ":"
.section .text
.globl vuna_Vuna_x46_Compiler_x46_Core_x46_Canonical_x46_noSpan
vuna_Vuna_x46_Compiler_x46_Core_x46_Canonical_x46_noSpan:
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
.globl vuna_Vuna_x46_Compiler_x46_Core_x46_Canonical_x46_encRig
vuna_Vuna_x46_Compiler_x46_Core_x46_Canonical_x46_encRig:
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
  cmp qword ptr [rbp-40], 2
  jne .L1
  mov rdi, 2
  mov rsi, [rbp-24]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Bytes_x46_encTag
  .L1:
  cmp qword ptr [rbp-40], 1
  jne .L3
  .L1x:
  mov rdi, 1
  mov rsi, [rbp-24]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Bytes_x46_encTag
  .L3:
  cmp qword ptr [rbp-40], 0
  jne .L5
  .L3x:
  mov rdi, 0
  mov rsi, [rbp-24]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Bytes_x46_encTag
  .L5:
  call rt_trap_impossible
  .L6:
  .L4:
  .L2:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Core_x46_Canonical_x46_encBinder
vuna_Vuna_x46_Compiler_x46_Core_x46_Canonical_x46_encBinder:
  push rbp
  mov rbp, rsp
  sub rsp, 64
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L7:
  mov rax, [rbp-16]
  mov qword ptr [rbp-32], rax
  mov rdx, [rbp-32]
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-48], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-56], rax
  mov rdi, [rbp-48]
  mov rsi, [rbp-24]
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Canonical_x46_encRig
  mov qword ptr [rbp-64], rax
  mov rdi, [rbp-56]
  mov rsi, [rbp-64]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Bytes_x46_encStr
.globl vuna_gv_Vuna_x46_Compiler_x46_Core_x46_Canonical_x46_encBinder
vuna_gv_Vuna_x46_Compiler_x46_Core_x46_Canonical_x46_encBinder:
  mov rdi, rsi
  mov rsi, rdx
  jmp vuna_Vuna_x46_Compiler_x46_Core_x46_Canonical_x46_encBinder
.globl vuna_Vuna_x46_Compiler_x46_Core_x46_Canonical_x46_encBinders
vuna_Vuna_x46_Compiler_x46_Core_x46_Canonical_x46_encBinders:
  push rbp
  mov rbp, rsp
  sub rsp, 48
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .p2align 4
  .L8:
  lea rax, [rip + vuna_static_vuna_gv_Vuna_x46_Compiler_x46_Core_x46_Canonical_x46_encBinder_2]
  mov qword ptr [rbp-32], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-40], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-48], rax
  mov rdi, [rbp-32]
  mov rsi, [rbp-40]
  mov rdx, [rbp-48]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Bytes_x46_encList
.globl vuna_Vuna_x46_Compiler_x46_Core_x46_Canonical_x46_encInts
vuna_Vuna_x46_Compiler_x46_Core_x46_Canonical_x46_encInts:
  push rbp
  mov rbp, rsp
  sub rsp, 48
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .p2align 4
  .L9:
  lea rax, [rip + vuna_static_vuna_gv_Vuna_x46_Compiler_x46_Base_x46_Bytes_x46_encInt_2]
  mov qword ptr [rbp-32], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-40], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-48], rax
  mov rdi, [rbp-32]
  mov rsi, [rbp-40]
  mov rdx, [rbp-48]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Bytes_x46_encList
.globl vuna_Vuna_x46_Compiler_x46_Core_x46_Canonical_x46_encArg
vuna_Vuna_x46_Compiler_x46_Core_x46_Canonical_x46_encArg:
  push rbp
  mov rbp, rsp
  sub rsp, 64
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L10:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-32], rax
  mov rdx, [rbp-32]
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-48], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-56], rax
  mov rdi, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rsi, [rbp-24]
  mov qword ptr [rbp-24], 0
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Canonical_x46_encRig
  mov qword ptr [rbp-64], rax
  mov rdi, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov rsi, [rbp-64]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Core_x46_Canonical_x46_encTerm
.globl vuna_Vuna_x46_Compiler_x46_Core_x46_Canonical_x46_encArgs
vuna_Vuna_x46_Compiler_x46_Core_x46_Canonical_x46_encArgs:
  push rbp
  mov rbp, rsp
  sub rsp, 112
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-112], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L11:
  lea rax, [rip + .Llit_1]
  mov qword ptr [rbp-32], rax
  mov rdi, [rbp-16]
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Bytes_x46_lenOf
  mov qword ptr [rbp-40], rax
  mov rdi, [rbp-40]
  mov qword ptr [rbp-40], 0
  call rt_str_from_int
  mov qword ptr [rbp-48], rax
  lea rax, [rip + .Llit_2]
  mov qword ptr [rbp-56], rax
  mov rdi, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov rsi, [rbp-24]
  mov qword ptr [rbp-24], 0
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Canonical_x46_encArgsGo
  mov qword ptr [rbp-64], rax
  call rt_alloc32
  mov qword ptr [rbp-72], rax
  mov rdx, [rbp-72]
  mov qword ptr [rdx], 1
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov rdx, [rbp-72]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov rdx, [rbp-72]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov qword ptr [rbp-80], rax
  call rt_alloc32
  mov qword ptr [rbp-88], rax
  mov rdx, [rbp-88]
  mov qword ptr [rdx], 1
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rdx, [rbp-88]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov rdx, [rbp-88]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov qword ptr [rbp-96], rax
  call rt_alloc32
  mov qword ptr [rbp-104], rax
  mov rdx, [rbp-104]
  mov qword ptr [rdx], 1
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rdx, [rbp-104]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-96]
  mov qword ptr [rbp-96], 0
  mov rdx, [rbp-104]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-104]
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Core_x46_Canonical_x46_encArgsGo
vuna_Vuna_x46_Compiler_x46_Core_x46_Canonical_x46_encArgsGo:
  push rbp
  mov rbp, rsp
  sub rsp, 80
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-80], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L12:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 1
  jne .L13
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
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Canonical_x46_encArgsGo
  mov qword ptr [rbp-72], rax
  mov rdi, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov rsi, [rbp-72]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Core_x46_Canonical_x46_encArg
  .L13:
  cmp qword ptr [rbp-40], 0
  jne .L15
  .L13x:
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  jmp .L16
  .L15:
  call rt_trap_impossible
  .L16:
  .L14:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Core_x46_Canonical_x46_encAlt
vuna_Vuna_x46_Compiler_x46_Core_x46_Canonical_x46_encAlt:
  push rbp
  mov rbp, rsp
  sub rsp, 96
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-96], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L17:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-32], rax
  mov rdx, [rbp-32]
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-48], rax
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-56], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-64], rax
  mov rdi, [rbp-48]
  mov qword ptr [rbp-48], 0
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_binderPairs
  mov qword ptr [rbp-72], rax
  mov rdi, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov rsi, [rbp-24]
  mov qword ptr [rbp-24], 0
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Canonical_x46_encTerm
  mov qword ptr [rbp-80], rax
  mov rdi, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov rsi, [rbp-80]
  mov qword ptr [rbp-80], 0
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Canonical_x46_encBinders
  mov qword ptr [rbp-88], rax
  mov rdi, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov rsi, [rbp-88]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Bytes_x46_encStr
.globl vuna_Vuna_x46_Compiler_x46_Core_x46_Canonical_x46_encAlts
vuna_Vuna_x46_Compiler_x46_Core_x46_Canonical_x46_encAlts:
  push rbp
  mov rbp, rsp
  sub rsp, 112
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-112], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L18:
  lea rax, [rip + .Llit_1]
  mov qword ptr [rbp-32], rax
  mov rdi, [rbp-16]
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Bytes_x46_lenOf
  mov qword ptr [rbp-40], rax
  mov rdi, [rbp-40]
  mov qword ptr [rbp-40], 0
  call rt_str_from_int
  mov qword ptr [rbp-48], rax
  lea rax, [rip + .Llit_2]
  mov qword ptr [rbp-56], rax
  mov rdi, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov rsi, [rbp-24]
  mov qword ptr [rbp-24], 0
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Canonical_x46_encAltsGo
  mov qword ptr [rbp-64], rax
  call rt_alloc32
  mov qword ptr [rbp-72], rax
  mov rdx, [rbp-72]
  mov qword ptr [rdx], 1
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov rdx, [rbp-72]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov rdx, [rbp-72]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov qword ptr [rbp-80], rax
  call rt_alloc32
  mov qword ptr [rbp-88], rax
  mov rdx, [rbp-88]
  mov qword ptr [rdx], 1
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rdx, [rbp-88]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov rdx, [rbp-88]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov qword ptr [rbp-96], rax
  call rt_alloc32
  mov qword ptr [rbp-104], rax
  mov rdx, [rbp-104]
  mov qword ptr [rdx], 1
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rdx, [rbp-104]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-96]
  mov qword ptr [rbp-96], 0
  mov rdx, [rbp-104]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-104]
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Core_x46_Canonical_x46_encAltsGo
vuna_Vuna_x46_Compiler_x46_Core_x46_Canonical_x46_encAltsGo:
  push rbp
  mov rbp, rsp
  sub rsp, 80
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-80], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L19:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 1
  jne .L20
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
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Canonical_x46_encAltsGo
  mov qword ptr [rbp-72], rax
  mov rdi, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov rsi, [rbp-72]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Core_x46_Canonical_x46_encAlt
  .L20:
  cmp qword ptr [rbp-40], 0
  jne .L22
  .L20x:
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  jmp .L23
  .L22:
  call rt_trap_impossible
  .L23:
  .L21:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Core_x46_Canonical_x46_encTerm
vuna_Vuna_x46_Compiler_x46_Core_x46_Canonical_x46_encTerm:
  push rbp
  mov rbp, rsp
  sub rsp, 1072
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-1072], 0
  mov qword ptr [rbp-1032], 0
  mov qword ptr [rbp-744], 0
  mov qword ptr [rbp-736], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L24:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 17
  jne .L25
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-48], rax
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-56], rax
  mov rax, 17
  mov qword ptr [rbp-64], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-72], rax
  mov rdi, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov rsi, [rbp-24]
  mov qword ptr [rbp-24], 0
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Canonical_x46_encArgs
  mov qword ptr [rbp-80], rax
  mov rdi, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov rsi, [rbp-80]
  mov qword ptr [rbp-80], 0
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Bytes_x46_encStr
  mov qword ptr [rbp-88], rax
  mov rdi, [rbp-64]
  mov rsi, [rbp-88]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Bytes_x46_encTag
  .L25:
  cmp qword ptr [rbp-40], 16
  jne .L27
  .L25x:
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-96], rax
  mov rax, 16
  mov qword ptr [rbp-104], rax
  mov rdi, [rbp-96]
  mov qword ptr [rbp-96], 0
  mov rsi, [rbp-24]
  mov qword ptr [rbp-24], 0
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Bytes_x46_encStr
  mov qword ptr [rbp-112], rax
  mov rdi, [rbp-104]
  mov rsi, [rbp-112]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Bytes_x46_encTag
  .L27:
  cmp qword ptr [rbp-40], 15
  jne .L29
  .L27x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-120], rax
  mov rdx, [rbp-32]
  mov rax, [rdx+16]
  mov qword ptr [rbp-128], rax
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+24]
  mov qword ptr [rbp-136], rax
  mov rax, 15
  mov qword ptr [rbp-144], rax
  mov rax, [rbp-120]
  mov qword ptr [rbp-120], 0
  mov qword ptr [rbp-152], rax
  mov rax, [rbp-128]
  mov qword ptr [rbp-128], 0
  mov qword ptr [rbp-160], rax
  mov rdi, [rbp-136]
  mov qword ptr [rbp-136], 0
  mov rsi, [rbp-24]
  mov qword ptr [rbp-24], 0
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Canonical_x46_encTerm
  mov qword ptr [rbp-168], rax
  mov rdi, [rbp-160]
  mov qword ptr [rbp-160], 0
  mov rsi, [rbp-168]
  mov qword ptr [rbp-168], 0
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Canonical_x46_encTerm
  mov qword ptr [rbp-176], rax
  mov rdi, [rbp-152]
  mov qword ptr [rbp-152], 0
  mov rsi, [rbp-176]
  mov qword ptr [rbp-176], 0
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Canonical_x46_encTerm
  mov qword ptr [rbp-184], rax
  mov rdi, [rbp-144]
  mov rsi, [rbp-184]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Bytes_x46_encTag
  .L29:
  cmp qword ptr [rbp-40], 14
  jne .L31
  .L29x:
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-192], rax
  mov rax, 14
  mov qword ptr [rbp-200], rax
  mov rdi, [rbp-192]
  mov rsi, [rbp-24]
  mov qword ptr [rbp-24], 0
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Bytes_x46_encBool
  mov qword ptr [rbp-208], rax
  mov rdi, [rbp-200]
  mov rsi, [rbp-208]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Bytes_x46_encTag
  .L31:
  cmp qword ptr [rbp-40], 13
  jne .L33
  .L31x:
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-216], rax
  mov rax, 13
  mov qword ptr [rbp-224], rax
  mov rdi, [rbp-216]
  mov qword ptr [rbp-216], 0
  mov rsi, [rbp-24]
  mov qword ptr [rbp-24], 0
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Bytes_x46_encStr
  mov qword ptr [rbp-232], rax
  mov rdi, [rbp-224]
  mov rsi, [rbp-232]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Bytes_x46_encTag
  .L33:
  cmp qword ptr [rbp-40], 12
  jne .L35
  .L33x:
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-240], rax
  mov rax, 12
  mov qword ptr [rbp-248], rax
  mov rdi, [rbp-240]
  mov rsi, [rbp-24]
  mov qword ptr [rbp-24], 0
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Bytes_x46_encInt
  mov qword ptr [rbp-256], rax
  mov rdi, [rbp-248]
  mov rsi, [rbp-256]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Bytes_x46_encTag
  .L35:
  cmp qword ptr [rbp-40], 11
  jne .L37
  .L35x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-264], rax
  mov rdx, [rbp-32]
  mov rax, [rdx+16]
  mov qword ptr [rbp-272], rax
  mov rdx, [rbp-32]
  mov rax, [rdx+24]
  mov qword ptr [rbp-280], rax
  mov rdx, [rbp-32]
  mov rax, [rdx+32]
  mov qword ptr [rbp-288], rax
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+40]
  mov qword ptr [rbp-296], rax
  mov rax, 11
  mov qword ptr [rbp-304], rax
  mov rax, [rbp-264]
  mov qword ptr [rbp-264], 0
  mov qword ptr [rbp-312], rax
  mov rax, [rbp-272]
  mov qword ptr [rbp-272], 0
  mov qword ptr [rbp-320], rax
  mov rax, [rbp-280]
  mov qword ptr [rbp-280], 0
  mov qword ptr [rbp-328], rax
  mov rax, [rbp-288]
  mov qword ptr [rbp-288], 0
  mov qword ptr [rbp-336], rax
  mov rdi, [rbp-296]
  mov qword ptr [rbp-296], 0
  mov rsi, [rbp-24]
  mov qword ptr [rbp-24], 0
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Canonical_x46_encTerm
  mov qword ptr [rbp-344], rax
  mov rdi, [rbp-336]
  mov qword ptr [rbp-336], 0
  mov rsi, [rbp-344]
  mov qword ptr [rbp-344], 0
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Canonical_x46_encInts
  mov qword ptr [rbp-352], rax
  mov rdi, [rbp-328]
  mov qword ptr [rbp-328], 0
  mov rsi, [rbp-352]
  mov qword ptr [rbp-352], 0
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Canonical_x46_encBinders
  mov qword ptr [rbp-360], rax
  mov rdi, [rbp-320]
  mov qword ptr [rbp-320], 0
  mov rsi, [rbp-360]
  mov qword ptr [rbp-360], 0
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Bytes_x46_encStr
  mov qword ptr [rbp-368], rax
  mov rdi, [rbp-312]
  mov qword ptr [rbp-312], 0
  mov rsi, [rbp-368]
  mov qword ptr [rbp-368], 0
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Canonical_x46_encTerm
  mov qword ptr [rbp-376], rax
  mov rdi, [rbp-304]
  mov rsi, [rbp-376]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Bytes_x46_encTag
  .L37:
  cmp qword ptr [rbp-40], 10
  jne .L39
  .L37x:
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
  mov rax, [rdx+32]
  mov qword ptr [rbp-408], rax
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+40]
  mov qword ptr [rbp-416], rax
  mov rax, 10
  mov qword ptr [rbp-424], rax
  mov rax, [rbp-384]
  mov qword ptr [rbp-384], 0
  mov qword ptr [rbp-432], rax
  mov rax, [rbp-392]
  mov qword ptr [rbp-392], 0
  mov qword ptr [rbp-440], rax
  mov rax, [rbp-400]
  mov qword ptr [rbp-400], 0
  mov qword ptr [rbp-448], rax
  mov rax, [rbp-408]
  mov qword ptr [rbp-456], rax
  mov rdi, [rbp-416]
  mov rsi, [rbp-24]
  mov qword ptr [rbp-24], 0
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Bytes_x46_encInt
  mov qword ptr [rbp-464], rax
  mov rdi, [rbp-456]
  mov rsi, [rbp-464]
  mov qword ptr [rbp-464], 0
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Bytes_x46_encInt
  mov qword ptr [rbp-472], rax
  mov rdi, [rbp-448]
  mov qword ptr [rbp-448], 0
  mov rsi, [rbp-472]
  mov qword ptr [rbp-472], 0
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Canonical_x46_encBinders
  mov qword ptr [rbp-480], rax
  mov rdi, [rbp-440]
  mov qword ptr [rbp-440], 0
  mov rsi, [rbp-480]
  mov qword ptr [rbp-480], 0
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Bytes_x46_encStr
  mov qword ptr [rbp-488], rax
  mov rdi, [rbp-432]
  mov qword ptr [rbp-432], 0
  mov rsi, [rbp-488]
  mov qword ptr [rbp-488], 0
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Canonical_x46_encTerm
  mov qword ptr [rbp-496], rax
  mov rdi, [rbp-424]
  mov rsi, [rbp-496]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Bytes_x46_encTag
  .L39:
  cmp qword ptr [rbp-40], 9
  jne .L41
  .L39x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-504], rax
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-512], rax
  mov rax, 9
  mov qword ptr [rbp-520], rax
  mov rax, [rbp-504]
  mov qword ptr [rbp-504], 0
  mov qword ptr [rbp-528], rax
  mov rdi, [rbp-512]
  mov qword ptr [rbp-512], 0
  mov rsi, [rbp-24]
  mov qword ptr [rbp-24], 0
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Canonical_x46_encAlts
  mov qword ptr [rbp-536], rax
  mov rdi, [rbp-528]
  mov qword ptr [rbp-528], 0
  mov rsi, [rbp-536]
  mov qword ptr [rbp-536], 0
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Canonical_x46_encTerm
  mov qword ptr [rbp-544], rax
  mov rdi, [rbp-520]
  mov rsi, [rbp-544]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Bytes_x46_encTag
  .L41:
  cmp qword ptr [rbp-40], 8
  jne .L43
  .L41x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-552], rax
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-560], rax
  mov rax, 8
  mov qword ptr [rbp-568], rax
  mov rax, [rbp-552]
  mov qword ptr [rbp-552], 0
  mov qword ptr [rbp-576], rax
  mov rdi, [rbp-560]
  mov qword ptr [rbp-560], 0
  mov rsi, [rbp-24]
  mov qword ptr [rbp-24], 0
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Canonical_x46_encArgs
  mov qword ptr [rbp-584], rax
  mov rdi, [rbp-576]
  mov qword ptr [rbp-576], 0
  mov rsi, [rbp-584]
  mov qword ptr [rbp-584], 0
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Bytes_x46_encStr
  mov qword ptr [rbp-592], rax
  mov rdi, [rbp-568]
  mov rsi, [rbp-592]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Bytes_x46_encTag
  .L43:
  cmp qword ptr [rbp-40], 7
  jne .L45
  .L43x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-600], rax
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-608], rax
  mov rax, 7
  mov qword ptr [rbp-616], rax
  mov rax, [rbp-600]
  mov qword ptr [rbp-600], 0
  mov qword ptr [rbp-624], rax
  mov rdi, [rbp-608]
  mov qword ptr [rbp-608], 0
  mov rsi, [rbp-24]
  mov qword ptr [rbp-24], 0
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Canonical_x46_encArgs
  mov qword ptr [rbp-632], rax
  mov rdi, [rbp-624]
  mov qword ptr [rbp-624], 0
  mov rsi, [rbp-632]
  mov qword ptr [rbp-632], 0
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Bytes_x46_encStr
  mov qword ptr [rbp-640], rax
  mov rdi, [rbp-616]
  mov rsi, [rbp-640]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Bytes_x46_encTag
  .L45:
  cmp qword ptr [rbp-40], 6
  jne .L47
  .L45x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-648], rax
  mov rdx, [rbp-32]
  mov rax, [rdx+16]
  mov qword ptr [rbp-656], rax
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+24]
  mov qword ptr [rbp-664], rax
  mov rax, 6
  mov qword ptr [rbp-672], rax
  mov rax, [rbp-648]
  mov qword ptr [rbp-648], 0
  mov qword ptr [rbp-680], rax
  mov rax, [rbp-656]
  mov qword ptr [rbp-656], 0
  mov qword ptr [rbp-688], rax
  mov rdi, [rbp-664]
  mov qword ptr [rbp-664], 0
  mov rsi, [rbp-24]
  mov qword ptr [rbp-24], 0
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Canonical_x46_encRig
  mov qword ptr [rbp-696], rax
  mov rdi, [rbp-688]
  mov qword ptr [rbp-688], 0
  mov rsi, [rbp-696]
  mov qword ptr [rbp-696], 0
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Canonical_x46_encTerm
  mov qword ptr [rbp-704], rax
  mov rdi, [rbp-680]
  mov qword ptr [rbp-680], 0
  mov rsi, [rbp-704]
  mov qword ptr [rbp-704], 0
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Canonical_x46_encTerm
  mov qword ptr [rbp-712], rax
  mov rdi, [rbp-672]
  mov rsi, [rbp-712]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Bytes_x46_encTag
  .L47:
  cmp qword ptr [rbp-40], 5
  jne .L49
  .L47x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-720], rax
  mov rdx, [rbp-32]
  mov rax, [rdx+16]
  mov qword ptr [rbp-728], rax
  mov rdx, [rbp-32]
  mov rax, [rdx+24]
  mov rdx, [rbp-32]
  mov rax, [rdx+32]
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+40]
  mov qword ptr [rbp-752], rax
  mov rax, 5
  mov qword ptr [rbp-760], rax
  mov rax, [rbp-720]
  mov qword ptr [rbp-720], 0
  mov qword ptr [rbp-768], rax
  mov rax, [rbp-728]
  mov qword ptr [rbp-728], 0
  mov qword ptr [rbp-776], rax
  mov rdi, [rbp-752]
  mov qword ptr [rbp-752], 0
  mov rsi, [rbp-24]
  mov qword ptr [rbp-24], 0
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Canonical_x46_encTerm
  mov qword ptr [rbp-784], rax
  mov rdi, [rbp-776]
  mov qword ptr [rbp-776], 0
  mov rsi, [rbp-784]
  mov qword ptr [rbp-784], 0
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Canonical_x46_encRig
  mov qword ptr [rbp-792], rax
  mov rdi, [rbp-768]
  mov qword ptr [rbp-768], 0
  mov rsi, [rbp-792]
  mov qword ptr [rbp-792], 0
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Bytes_x46_encStr
  mov qword ptr [rbp-800], rax
  mov rdi, [rbp-760]
  mov rsi, [rbp-800]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Bytes_x46_encTag
  .L49:
  cmp qword ptr [rbp-40], 4
  jne .L51
  .L49x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-808], rax
  mov rdx, [rbp-32]
  mov rax, [rdx+16]
  mov qword ptr [rbp-816], rax
  mov rdx, [rbp-32]
  mov rax, [rdx+24]
  mov qword ptr [rbp-824], rax
  mov rdx, [rbp-32]
  mov rax, [rdx+32]
  mov qword ptr [rbp-832], rax
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+40]
  mov qword ptr [rbp-840], rax
  mov rax, 4
  mov qword ptr [rbp-848], rax
  mov rax, [rbp-808]
  mov qword ptr [rbp-808], 0
  mov qword ptr [rbp-856], rax
  mov rax, [rbp-816]
  mov qword ptr [rbp-864], rax
  mov rax, [rbp-824]
  mov qword ptr [rbp-824], 0
  mov qword ptr [rbp-872], rax
  mov rax, [rbp-832]
  mov qword ptr [rbp-832], 0
  mov qword ptr [rbp-880], rax
  mov rdi, [rbp-840]
  mov qword ptr [rbp-840], 0
  mov rsi, [rbp-24]
  mov qword ptr [rbp-24], 0
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Canonical_x46_encTerm
  mov qword ptr [rbp-888], rax
  mov rdi, [rbp-880]
  mov qword ptr [rbp-880], 0
  mov rsi, [rbp-888]
  mov qword ptr [rbp-888], 0
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Canonical_x46_encTerm
  mov qword ptr [rbp-896], rax
  mov rdi, [rbp-872]
  mov qword ptr [rbp-872], 0
  mov rsi, [rbp-896]
  mov qword ptr [rbp-896], 0
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Canonical_x46_encRig
  mov qword ptr [rbp-904], rax
  mov rdi, [rbp-864]
  mov rsi, [rbp-904]
  mov qword ptr [rbp-904], 0
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Bytes_x46_encBool
  mov qword ptr [rbp-912], rax
  mov rdi, [rbp-856]
  mov qword ptr [rbp-856], 0
  mov rsi, [rbp-912]
  mov qword ptr [rbp-912], 0
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Bytes_x46_encStr
  mov qword ptr [rbp-920], rax
  mov rdi, [rbp-848]
  mov rsi, [rbp-920]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Bytes_x46_encTag
  .L51:
  cmp qword ptr [rbp-40], 3
  jne .L53
  .L51x:
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-928], rax
  mov rax, 3
  mov qword ptr [rbp-936], rax
  mov rdi, [rbp-928]
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_levelToInt
  mov qword ptr [rbp-944], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-952], rax
  mov rdi, [rbp-944]
  mov qword ptr [rbp-944], 0
  mov rsi, [rbp-952]
  mov qword ptr [rbp-952], 0
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Bytes_x46_encInt
  mov qword ptr [rbp-960], rax
  mov rdi, [rbp-936]
  mov rsi, [rbp-960]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Bytes_x46_encTag
  .L53:
  cmp qword ptr [rbp-40], 2
  jne .L55
  .L53x:
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-968], rax
  mov rax, 2
  mov qword ptr [rbp-976], rax
  mov rdi, [rbp-968]
  mov qword ptr [rbp-968], 0
  mov rsi, [rbp-24]
  mov qword ptr [rbp-24], 0
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Bytes_x46_encStr
  mov qword ptr [rbp-984], rax
  mov rdi, [rbp-976]
  mov rsi, [rbp-984]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Bytes_x46_encTag
  .L55:
  cmp qword ptr [rbp-40], 1
  jne .L57
  .L55x:
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-992], rax
  mov rax, 1
  mov qword ptr [rbp-1000], rax
  mov rdi, [rbp-992]
  mov rsi, [rbp-24]
  mov qword ptr [rbp-24], 0
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Bytes_x46_encInt
  mov qword ptr [rbp-1008], rax
  mov rdi, [rbp-1000]
  mov rsi, [rbp-1008]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Bytes_x46_encTag
  .L57:
  cmp qword ptr [rbp-40], 0
  jne .L59
  .L57x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-1016], rax
  mov rdx, [rbp-32]
  mov rax, [rdx+16]
  mov qword ptr [rbp-1024], rax
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+24]
  mov rax, 0
  mov qword ptr [rbp-1040], rax
  mov rax, [rbp-1016]
  mov qword ptr [rbp-1016], 0
  mov qword ptr [rbp-1048], rax
  mov rdi, [rbp-1024]
  mov rsi, [rbp-24]
  mov qword ptr [rbp-24], 0
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Bytes_x46_encInt
  mov qword ptr [rbp-1056], rax
  mov rdi, [rbp-1048]
  mov qword ptr [rbp-1048], 0
  mov rsi, [rbp-1056]
  mov qword ptr [rbp-1056], 0
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Bytes_x46_encStr
  mov qword ptr [rbp-1064], rax
  mov rdi, [rbp-1040]
  mov rsi, [rbp-1064]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Bytes_x46_encTag
  .L59:
  call rt_trap_impossible
  .L60:
  .L58:
  .L56:
  .L54:
  .L52:
  .L50:
  .L48:
  .L46:
  .L44:
  .L42:
  .L40:
  .L38:
  .L36:
  .L34:
  .L32:
  .L30:
  .L28:
  .L26:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Core_x46_Canonical_x46_decRig
vuna_Vuna_x46_Compiler_x46_Core_x46_Canonical_x46_decRig:
  push rbp
  mov rbp, rsp
  sub rsp, 256
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L61:
  mov rax, [rbp-16]
  test rax, rax
  jg .L62
  call rt_alloc16
  mov qword ptr [rbp-32], rax
  mov rdx, [rbp-32]
  mov qword ptr [rdx], 0
  mov rax, [rbp-32]
  jmp .L63
  .L62:
  mov rdi, [rbp-16]
  mov rsi, [rbp-24]
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Bytes_x46_decTag
  mov qword ptr [rbp-48], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-56], rax
  cmp qword ptr [rbp-56], 1
  jne .L64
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
  jne .L66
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
  jmp .L67
  .L66:
  mov rax, [rbp-80]
  cmp rax, 1
  jne .L68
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
  jmp .L69
  .L68:
  mov rax, [rbp-80]
  cmp rax, 2
  jne .L70
  call rt_alloc16
  mov qword ptr [rbp-192], rax
  mov rdx, [rbp-192]
  mov qword ptr [rdx], 2
  mov rax, [rbp-192]
  mov qword ptr [rbp-200], rax
  mov rax, [rbp-88]
  mov qword ptr [rbp-208], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-216], rax
  mov rax, [rbp-200]
  mov rdx, [rbp-216]
  mov qword ptr [rdx], rax
  mov rax, [rbp-208]
  mov rdx, [rbp-216]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-216]
  mov qword ptr [rbp-224], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-232], rax
  mov rdx, [rbp-232]
  mov qword ptr [rdx], 1
  mov rax, [rbp-224]
  mov rdx, [rbp-232]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-232]
  jmp .L71
  .L70:
  call rt_alloc16
  mov qword ptr [rbp-240], rax
  mov rdx, [rbp-240]
  mov qword ptr [rdx], 0
  mov rax, [rbp-240]
  .L71:
  .L69:
  .L67:
  jmp .L65
  .L64:
  cmp qword ptr [rbp-56], 0
  jne .L72
  .L64x:
  call rt_alloc16
  mov qword ptr [rbp-248], rax
  mov rdx, [rbp-248]
  mov qword ptr [rdx], 0
  mov rax, [rbp-248]
  jmp .L73
  .L72:
  call rt_trap_impossible
  .L73:
  .L65:
  .L63:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Core_x46_Canonical_x46_decBinder
vuna_Vuna_x46_Compiler_x46_Core_x46_Canonical_x46_decBinder:
  push rbp
  mov rbp, rsp
  sub rsp, 256
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L74:
  mov rax, [rbp-16]
  test rax, rax
  jg .L75
  call rt_alloc16
  mov qword ptr [rbp-32], rax
  mov rdx, [rbp-32]
  mov qword ptr [rdx], 0
  mov rax, [rbp-32]
  jmp .L76
  .L75:
  mov rax, [rbp-16]
  sub rax, 1
  mov qword ptr [rbp-40], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-48], rax
  mov rdi, [rbp-40]
  mov rsi, [rbp-48]
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Bytes_x46_decStr
  mov qword ptr [rbp-64], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-72], rax
  cmp qword ptr [rbp-72], 1
  jne .L77
  mov rdx, [rbp-64]
  mov rax, [rdx+8]
  mov qword ptr [rbp-88], rax
  mov rdx, [rbp-88]
  mov rax, [rdx]
  mov qword ptr [rbp-96], rax
  mov rdx, [rbp-88]
  mov rax, [rdx+8]
  mov qword ptr [rbp-104], rax
  mov rax, [rbp-16]
  sub rax, 1
  mov qword ptr [rbp-112], rax
  mov rax, [rbp-104]
  mov qword ptr [rbp-120], rax
  mov rdi, [rbp-112]
  mov rsi, [rbp-120]
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Canonical_x46_decRig
  mov qword ptr [rbp-136], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-144], rax
  cmp qword ptr [rbp-144], 1
  jne .L79
  mov rdx, [rbp-136]
  mov rax, [rdx+8]
  mov qword ptr [rbp-160], rax
  mov rdx, [rbp-160]
  mov rax, [rdx]
  mov qword ptr [rbp-168], rax
  mov rdx, [rbp-160]
  mov rax, [rdx+8]
  mov qword ptr [rbp-176], rax
  mov rax, [rbp-96]
  mov qword ptr [rbp-184], rax
  mov rax, [rbp-168]
  mov qword ptr [rbp-192], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-200], rax
  mov rax, [rbp-184]
  mov rdx, [rbp-200]
  mov qword ptr [rdx], rax
  mov rax, [rbp-192]
  mov rdx, [rbp-200]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-200]
  mov qword ptr [rbp-208], rax
  mov rax, [rbp-176]
  mov qword ptr [rbp-216], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-224], rax
  mov rax, [rbp-208]
  mov rdx, [rbp-224]
  mov qword ptr [rdx], rax
  mov rax, [rbp-216]
  mov rdx, [rbp-224]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-224]
  mov qword ptr [rbp-232], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-240], rax
  mov rdx, [rbp-240]
  mov qword ptr [rdx], 1
  mov rax, [rbp-232]
  mov rdx, [rbp-240]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-240]
  jmp .L80
  .L79:
  cmp qword ptr [rbp-144], 0
  jne .L81
  .L79x:
  call rt_alloc16
  mov qword ptr [rbp-248], rax
  mov rdx, [rbp-248]
  mov qword ptr [rdx], 0
  mov rax, [rbp-248]
  jmp .L82
  .L81:
  call rt_trap_impossible
  .L82:
  .L80:
  jmp .L78
  .L77:
  cmp qword ptr [rbp-72], 0
  jne .L83
  .L77x:
  call rt_alloc16
  mov qword ptr [rbp-256], rax
  mov rdx, [rbp-256]
  mov qword ptr [rdx], 0
  mov rax, [rbp-256]
  jmp .L84
  .L83:
  call rt_trap_impossible
  .L84:
  .L78:
  .L76:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Core_x46_Canonical_x46_decArg
vuna_Vuna_x46_Compiler_x46_Core_x46_Canonical_x46_decArg:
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
  .L85:
  mov rax, [rbp-16]
  test rax, rax
  jg .L86
  call rt_alloc16
  mov qword ptr [rbp-32], rax
  mov rdx, [rbp-32]
  mov qword ptr [rdx], 0
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  jmp .L87
  .L86:
  mov rax, [rbp-16]
  sub rax, 1
  mov qword ptr [rbp-40], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-48], rax
  mov rdi, [rbp-40]
  mov rsi, [rbp-48]
  mov qword ptr [rbp-48], 0
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Canonical_x46_decTerm
  mov qword ptr [rbp-64], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-72], rax
  cmp qword ptr [rbp-72], 1
  jne .L88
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
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Canonical_x46_decRig
  mov qword ptr [rbp-136], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-144], rax
  cmp qword ptr [rbp-144], 1
  jne .L90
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
  jmp .L91
  .L90:
  cmp qword ptr [rbp-144], 0
  jne .L92
  .L90x:
  call rt_alloc16
  mov qword ptr [rbp-248], rax
  mov rdx, [rbp-248]
  mov qword ptr [rdx], 0
  mov rax, [rbp-248]
  mov qword ptr [rbp-248], 0
  jmp .L93
  .L92:
  call rt_trap_impossible
  .L93:
  .L91:
  jmp .L89
  .L88:
  cmp qword ptr [rbp-72], 0
  jne .L94
  .L88x:
  call rt_alloc16
  mov qword ptr [rbp-256], rax
  mov rdx, [rbp-256]
  mov qword ptr [rdx], 0
  mov rax, [rbp-256]
  mov qword ptr [rbp-256], 0
  jmp .L95
  .L94:
  call rt_trap_impossible
  .L95:
  .L89:
  .L87:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Core_x46_Canonical_x46_decAlt
vuna_Vuna_x46_Compiler_x46_Core_x46_Canonical_x46_decAlt:
  push rbp
  mov rbp, rsp
  sub rsp, 352
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-232], 0
  mov qword ptr [rbp-208], 0
  mov qword ptr [rbp-160], 0
  mov qword ptr [rbp-136], 0
  mov qword ptr [rbp-80], 0
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L96:
  mov rax, [rbp-16]
  test rax, rax
  jg .L97
  call rt_alloc16
  mov qword ptr [rbp-32], rax
  mov rdx, [rbp-32]
  mov qword ptr [rdx], 0
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  jmp .L98
  .L97:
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
  jne .L99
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
  lea rax, [rip + vuna_static_vuna_gv_Vuna_x46_Compiler_x46_Core_x46_Canonical_x46_decBinder_2]
  mov qword ptr [rbp-112], rax
  mov rax, [rbp-16]
  sub rax, 1
  mov qword ptr [rbp-120], rax
  mov rax, [rbp-104]
  mov qword ptr [rbp-104], 0
  mov qword ptr [rbp-128], rax
  mov rdi, [rbp-112]
  mov qword ptr [rbp-112], 0
  mov rsi, [rbp-120]
  mov rdx, [rbp-128]
  mov qword ptr [rbp-128], 0
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Bytes_x46_decList
  mov qword ptr [rbp-144], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-152], rax
  cmp qword ptr [rbp-152], 1
  jne .L101
  mov rdx, [rbp-144]
  mov qword ptr [rbp-144], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-168], rax
  mov rdx, [rbp-168]
  mov rax, [rdx]
  mov qword ptr [rbp-176], rax
  mov rdx, [rbp-168]
  mov qword ptr [rbp-168], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-184], rax
  mov rax, [rbp-16]
  sub rax, 1
  mov qword ptr [rbp-192], rax
  mov rax, [rbp-184]
  mov qword ptr [rbp-184], 0
  mov qword ptr [rbp-200], rax
  mov rdi, [rbp-192]
  mov rsi, [rbp-200]
  mov qword ptr [rbp-200], 0
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Canonical_x46_decTerm
  mov qword ptr [rbp-216], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-224], rax
  cmp qword ptr [rbp-224], 1
  jne .L103
  mov rdx, [rbp-216]
  mov qword ptr [rbp-216], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-240], rax
  mov rdx, [rbp-240]
  mov rax, [rdx]
  mov qword ptr [rbp-248], rax
  mov rdx, [rbp-240]
  mov qword ptr [rbp-240], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-256], rax
  mov rax, [rbp-96]
  mov qword ptr [rbp-96], 0
  mov qword ptr [rbp-264], rax
  mov rdi, [rbp-176]
  mov qword ptr [rbp-176], 0
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_bindersOfPairs
  mov qword ptr [rbp-272], rax
  mov rax, [rbp-248]
  mov qword ptr [rbp-248], 0
  mov qword ptr [rbp-280], rax
  call rt_alloc32
  mov qword ptr [rbp-288], rax
  mov rax, [rbp-264]
  mov qword ptr [rbp-264], 0
  mov rdx, [rbp-288]
  mov qword ptr [rdx], rax
  mov rax, [rbp-272]
  mov qword ptr [rbp-272], 0
  mov rdx, [rbp-288]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-280]
  mov qword ptr [rbp-280], 0
  mov rdx, [rbp-288]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-288]
  mov qword ptr [rbp-288], 0
  mov qword ptr [rbp-296], rax
  mov rax, [rbp-256]
  mov qword ptr [rbp-256], 0
  mov qword ptr [rbp-304], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-312], rax
  mov rax, [rbp-296]
  mov qword ptr [rbp-296], 0
  mov rdx, [rbp-312]
  mov qword ptr [rdx], rax
  mov rax, [rbp-304]
  mov qword ptr [rbp-304], 0
  mov rdx, [rbp-312]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-312]
  mov qword ptr [rbp-312], 0
  mov qword ptr [rbp-320], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-328], rax
  mov rdx, [rbp-328]
  mov qword ptr [rdx], 1
  mov rax, [rbp-320]
  mov qword ptr [rbp-320], 0
  mov rdx, [rbp-328]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-328]
  mov qword ptr [rbp-328], 0
  jmp .L104
  .L103:
  cmp qword ptr [rbp-224], 0
  jne .L105
  .L103x:
  call rt_alloc16
  mov qword ptr [rbp-336], rax
  mov rdx, [rbp-336]
  mov qword ptr [rdx], 0
  mov rax, [rbp-336]
  mov qword ptr [rbp-336], 0
  jmp .L106
  .L105:
  call rt_trap_impossible
  .L106:
  .L104:
  jmp .L102
  .L101:
  cmp qword ptr [rbp-152], 0
  jne .L107
  .L101x:
  call rt_alloc16
  mov qword ptr [rbp-344], rax
  mov rdx, [rbp-344]
  mov qword ptr [rdx], 0
  mov rax, [rbp-344]
  mov qword ptr [rbp-344], 0
  jmp .L108
  .L107:
  call rt_trap_impossible
  .L108:
  .L102:
  jmp .L100
  .L99:
  cmp qword ptr [rbp-72], 0
  jne .L109
  .L99x:
  call rt_alloc16
  mov qword ptr [rbp-352], rax
  mov rdx, [rbp-352]
  mov qword ptr [rdx], 0
  mov rax, [rbp-352]
  mov qword ptr [rbp-352], 0
  jmp .L110
  .L109:
  call rt_trap_impossible
  .L110:
  .L100:
  .L98:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_gv_Vuna_x46_Compiler_x46_Core_x46_Canonical_x46_decArg
vuna_gv_Vuna_x46_Compiler_x46_Core_x46_Canonical_x46_decArg:
  mov rdi, rsi
  mov rsi, rdx
  jmp vuna_Vuna_x46_Compiler_x46_Core_x46_Canonical_x46_decArg
.globl vuna_gv_Vuna_x46_Compiler_x46_Core_x46_Canonical_x46_decAlt
vuna_gv_Vuna_x46_Compiler_x46_Core_x46_Canonical_x46_decAlt:
  mov rdi, rsi
  mov rsi, rdx
  jmp vuna_Vuna_x46_Compiler_x46_Core_x46_Canonical_x46_decAlt
.globl vuna_gv_Vuna_x46_Compiler_x46_Core_x46_Canonical_x46_decBinder
vuna_gv_Vuna_x46_Compiler_x46_Core_x46_Canonical_x46_decBinder:
  mov rdi, rsi
  mov rsi, rdx
  jmp vuna_Vuna_x46_Compiler_x46_Core_x46_Canonical_x46_decBinder
.globl vuna_Vuna_x46_Compiler_x46_Core_x46_Canonical_x46_decTerm
vuna_Vuna_x46_Compiler_x46_Core_x46_Canonical_x46_decTerm:
  push rbp
  mov rbp, rsp
  sub rsp, 4672
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-4672], 0
  mov qword ptr [rbp-4544], 0
  mov qword ptr [rbp-4520], 0
  mov qword ptr [rbp-4464], 0
  mov qword ptr [rbp-4440], 0
  mov qword ptr [rbp-4328], 0
  mov qword ptr [rbp-4304], 0
  mov qword ptr [rbp-4160], 0
  mov qword ptr [rbp-4136], 0
  mov qword ptr [rbp-4088], 0
  mov qword ptr [rbp-4064], 0
  mov qword ptr [rbp-4016], 0
  mov qword ptr [rbp-3992], 0
  mov qword ptr [rbp-3880], 0
  mov qword ptr [rbp-3856], 0
  mov qword ptr [rbp-3744], 0
  mov qword ptr [rbp-3720], 0
  mov qword ptr [rbp-3608], 0
  mov qword ptr [rbp-3584], 0
  mov qword ptr [rbp-3408], 0
  mov qword ptr [rbp-3384], 0
  mov qword ptr [rbp-3336], 0
  mov qword ptr [rbp-3312], 0
  mov qword ptr [rbp-3256], 0
  mov qword ptr [rbp-3232], 0
  mov qword ptr [rbp-3176], 0
  mov qword ptr [rbp-3152], 0
  mov qword ptr [rbp-3104], 0
  mov qword ptr [rbp-3080], 0
  mov qword ptr [rbp-2904], 0
  mov qword ptr [rbp-2880], 0
  mov qword ptr [rbp-2832], 0
  mov qword ptr [rbp-2808], 0
  mov qword ptr [rbp-2760], 0
  mov qword ptr [rbp-2736], 0
  mov qword ptr [rbp-2680], 0
  mov qword ptr [rbp-2656], 0
  mov qword ptr [rbp-2608], 0
  mov qword ptr [rbp-2584], 0
  mov qword ptr [rbp-2456], 0
  mov qword ptr [rbp-2432], 0
  mov qword ptr [rbp-2376], 0
  mov qword ptr [rbp-2352], 0
  mov qword ptr [rbp-2224], 0
  mov qword ptr [rbp-2200], 0
  mov qword ptr [rbp-2144], 0
  mov qword ptr [rbp-2120], 0
  mov qword ptr [rbp-1992], 0
  mov qword ptr [rbp-1968], 0
  mov qword ptr [rbp-1912], 0
  mov qword ptr [rbp-1888], 0
  mov qword ptr [rbp-1744], 0
  mov qword ptr [rbp-1720], 0
  mov qword ptr [rbp-1672], 0
  mov qword ptr [rbp-1648], 0
  mov qword ptr [rbp-1600], 0
  mov qword ptr [rbp-1576], 0
  mov qword ptr [rbp-1408], 0
  mov qword ptr [rbp-1384], 0
  mov qword ptr [rbp-1336], 0
  mov qword ptr [rbp-1312], 0
  mov qword ptr [rbp-1264], 0
  mov qword ptr [rbp-1240], 0
  mov qword ptr [rbp-1064], 0
  mov qword ptr [rbp-1040], 0
  mov qword ptr [rbp-992], 0
  mov qword ptr [rbp-968], 0
  mov qword ptr [rbp-920], 0
  mov qword ptr [rbp-896], 0
  mov qword ptr [rbp-848], 0
  mov qword ptr [rbp-824], 0
  mov qword ptr [rbp-776], 0
  mov qword ptr [rbp-752], 0
  mov qword ptr [rbp-640], 0
  mov qword ptr [rbp-616], 0
  mov qword ptr [rbp-504], 0
  mov qword ptr [rbp-480], 0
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
  .L111:
  mov rax, [rbp-16]
  test rax, rax
  jg .L112
  call rt_alloc16
  mov qword ptr [rbp-32], rax
  mov rdx, [rbp-32]
  mov qword ptr [rdx], 0
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  jmp .L113
  .L112:
  mov rdi, [rbp-16]
  mov rsi, [rbp-24]
  mov qword ptr [rbp-24], 0
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Bytes_x46_decTag
  mov qword ptr [rbp-48], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-56], rax
  cmp qword ptr [rbp-56], 1
  jne .L114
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
  cmp rax, 17
  ja .L135
  lea r11, [rip + .L134]
  jmp qword ptr [r11+rax*8]
  .p2align 3
  .L134:
  .quad .L116
  .quad .L117
  .quad .L118
  .quad .L119
  .quad .L120
  .quad .L121
  .quad .L122
  .quad .L123
  .quad .L124
  .quad .L125
  .quad .L126
  .quad .L127
  .quad .L128
  .quad .L129
  .quad .L130
  .quad .L131
  .quad .L132
  .quad .L133
  .L116:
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
  jne .L137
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
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Bytes_x46_decInt
  mov qword ptr [rbp-192], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-200], rax
  cmp qword ptr [rbp-200], 1
  jne .L139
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
  mov rax, [rip + rt_caf_Vuna_x46_Compiler_x46_Core_x46_Canonical_x46_noSpan]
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
  jmp .L140
  .L139:
  cmp qword ptr [rbp-200], 0
  jne .L141
  .L139x:
  call rt_alloc16
  mov qword ptr [rbp-312], rax
  mov rdx, [rbp-312]
  mov qword ptr [rdx], 0
  mov rax, [rbp-312]
  mov qword ptr [rbp-312], 0
  jmp .L142
  .L141:
  call rt_trap_impossible
  .L142:
  .L140:
  jmp .L138
  .L137:
  cmp qword ptr [rbp-128], 0
  jne .L143
  .L137x:
  call rt_alloc16
  mov qword ptr [rbp-320], rax
  mov rdx, [rbp-320]
  mov qword ptr [rdx], 0
  mov rax, [rbp-320]
  mov qword ptr [rbp-320], 0
  jmp .L144
  .L143:
  call rt_trap_impossible
  .L144:
  .L138:
  jmp .L136
  .L117:
  mov rax, [rbp-16]
  sub rax, 1
  mov qword ptr [rbp-328], rax
  mov rax, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov qword ptr [rbp-336], rax
  mov rdi, [rbp-328]
  mov rsi, [rbp-336]
  mov qword ptr [rbp-336], 0
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Bytes_x46_decInt
  mov qword ptr [rbp-352], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-360], rax
  cmp qword ptr [rbp-360], 1
  jne .L145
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
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-408], rax
  mov rdx, [rbp-408]
  mov qword ptr [rdx], 1
  mov rax, [rbp-400]
  mov qword ptr [rbp-400], 0
  mov rdx, [rbp-408]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-408]
  mov qword ptr [rbp-408], 0
  mov qword ptr [rbp-416], rax
  mov rax, [rbp-392]
  mov qword ptr [rbp-392], 0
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
  jmp .L146
  .L145:
  cmp qword ptr [rbp-360], 0
  jne .L147
  .L145x:
  call rt_alloc16
  mov qword ptr [rbp-456], rax
  mov rdx, [rbp-456]
  mov qword ptr [rdx], 0
  mov rax, [rbp-456]
  mov qword ptr [rbp-456], 0
  jmp .L148
  .L147:
  call rt_trap_impossible
  .L148:
  .L146:
  jmp .L136
  .L118:
  mov rax, [rbp-16]
  sub rax, 1
  mov qword ptr [rbp-464], rax
  mov rax, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov qword ptr [rbp-472], rax
  mov rdi, [rbp-464]
  mov rsi, [rbp-472]
  mov qword ptr [rbp-472], 0
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Bytes_x46_decStr
  mov qword ptr [rbp-488], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-496], rax
  cmp qword ptr [rbp-496], 1
  jne .L149
  mov rdx, [rbp-488]
  mov qword ptr [rbp-488], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-512], rax
  mov rdx, [rbp-512]
  mov rax, [rdx]
  mov qword ptr [rbp-520], rax
  mov rdx, [rbp-512]
  mov qword ptr [rbp-512], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-528], rax
  mov rax, [rbp-520]
  mov qword ptr [rbp-520], 0
  mov qword ptr [rbp-536], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-544], rax
  mov rdx, [rbp-544]
  mov qword ptr [rdx], 2
  mov rax, [rbp-536]
  mov qword ptr [rbp-536], 0
  mov rdx, [rbp-544]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-544]
  mov qword ptr [rbp-544], 0
  mov qword ptr [rbp-552], rax
  mov rax, [rbp-528]
  mov qword ptr [rbp-528], 0
  mov qword ptr [rbp-560], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-568], rax
  mov rax, [rbp-552]
  mov qword ptr [rbp-552], 0
  mov rdx, [rbp-568]
  mov qword ptr [rdx], rax
  mov rax, [rbp-560]
  mov qword ptr [rbp-560], 0
  mov rdx, [rbp-568]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-568]
  mov qword ptr [rbp-568], 0
  mov qword ptr [rbp-576], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-584], rax
  mov rdx, [rbp-584]
  mov qword ptr [rdx], 1
  mov rax, [rbp-576]
  mov qword ptr [rbp-576], 0
  mov rdx, [rbp-584]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-584]
  mov qword ptr [rbp-584], 0
  jmp .L150
  .L149:
  cmp qword ptr [rbp-496], 0
  jne .L151
  .L149x:
  call rt_alloc16
  mov qword ptr [rbp-592], rax
  mov rdx, [rbp-592]
  mov qword ptr [rdx], 0
  mov rax, [rbp-592]
  mov qword ptr [rbp-592], 0
  jmp .L152
  .L151:
  call rt_trap_impossible
  .L152:
  .L150:
  jmp .L136
  .L119:
  mov rax, [rbp-16]
  sub rax, 1
  mov qword ptr [rbp-600], rax
  mov rax, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov qword ptr [rbp-608], rax
  mov rdi, [rbp-600]
  mov rsi, [rbp-608]
  mov qword ptr [rbp-608], 0
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Bytes_x46_decInt
  mov qword ptr [rbp-624], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-632], rax
  cmp qword ptr [rbp-632], 1
  jne .L153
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
  mov rdi, [rbp-656]
  mov qword ptr [rbp-656], 0
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_levelOfInt
  mov qword ptr [rbp-672], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-680], rax
  mov rdx, [rbp-680]
  mov qword ptr [rdx], 3
  mov rax, [rbp-672]
  mov qword ptr [rbp-672], 0
  mov rdx, [rbp-680]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-680]
  mov qword ptr [rbp-680], 0
  mov qword ptr [rbp-688], rax
  mov rax, [rbp-664]
  mov qword ptr [rbp-664], 0
  mov qword ptr [rbp-696], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-704], rax
  mov rax, [rbp-688]
  mov qword ptr [rbp-688], 0
  mov rdx, [rbp-704]
  mov qword ptr [rdx], rax
  mov rax, [rbp-696]
  mov qword ptr [rbp-696], 0
  mov rdx, [rbp-704]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-704]
  mov qword ptr [rbp-704], 0
  mov qword ptr [rbp-712], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-720], rax
  mov rdx, [rbp-720]
  mov qword ptr [rdx], 1
  mov rax, [rbp-712]
  mov qword ptr [rbp-712], 0
  mov rdx, [rbp-720]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-720]
  mov qword ptr [rbp-720], 0
  jmp .L154
  .L153:
  cmp qword ptr [rbp-632], 0
  jne .L155
  .L153x:
  call rt_alloc16
  mov qword ptr [rbp-728], rax
  mov rdx, [rbp-728]
  mov qword ptr [rdx], 0
  mov rax, [rbp-728]
  mov qword ptr [rbp-728], 0
  jmp .L156
  .L155:
  call rt_trap_impossible
  .L156:
  .L154:
  jmp .L136
  .L120:
  mov rax, [rbp-16]
  sub rax, 1
  mov qword ptr [rbp-736], rax
  mov rax, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov qword ptr [rbp-744], rax
  mov rdi, [rbp-736]
  mov rsi, [rbp-744]
  mov qword ptr [rbp-744], 0
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Bytes_x46_decStr
  mov qword ptr [rbp-760], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-768], rax
  cmp qword ptr [rbp-768], 1
  jne .L157
  mov rdx, [rbp-760]
  mov qword ptr [rbp-760], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-784], rax
  mov rdx, [rbp-784]
  mov rax, [rdx]
  mov qword ptr [rbp-792], rax
  mov rdx, [rbp-784]
  mov qword ptr [rbp-784], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-800], rax
  mov rax, [rbp-16]
  sub rax, 1
  mov qword ptr [rbp-808], rax
  mov rax, [rbp-800]
  mov qword ptr [rbp-800], 0
  mov qword ptr [rbp-816], rax
  mov rdi, [rbp-808]
  mov rsi, [rbp-816]
  mov qword ptr [rbp-816], 0
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Bytes_x46_decBool
  mov qword ptr [rbp-832], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-840], rax
  cmp qword ptr [rbp-840], 1
  jne .L159
  mov rdx, [rbp-832]
  mov qword ptr [rbp-832], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-856], rax
  mov rdx, [rbp-856]
  mov rax, [rdx]
  mov qword ptr [rbp-864], rax
  mov rdx, [rbp-856]
  mov qword ptr [rbp-856], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-872], rax
  mov rax, [rbp-16]
  sub rax, 1
  mov qword ptr [rbp-880], rax
  mov rax, [rbp-872]
  mov qword ptr [rbp-872], 0
  mov qword ptr [rbp-888], rax
  mov rdi, [rbp-880]
  mov rsi, [rbp-888]
  mov qword ptr [rbp-888], 0
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Canonical_x46_decRig
  mov qword ptr [rbp-904], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-912], rax
  cmp qword ptr [rbp-912], 1
  jne .L161
  mov rdx, [rbp-904]
  mov qword ptr [rbp-904], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-928], rax
  mov rdx, [rbp-928]
  mov rax, [rdx]
  mov qword ptr [rbp-936], rax
  mov rdx, [rbp-928]
  mov qword ptr [rbp-928], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-944], rax
  mov rax, [rbp-16]
  sub rax, 1
  mov qword ptr [rbp-952], rax
  mov rax, [rbp-944]
  mov qword ptr [rbp-944], 0
  mov qword ptr [rbp-960], rax
  mov rdi, [rbp-952]
  mov rsi, [rbp-960]
  mov qword ptr [rbp-960], 0
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Canonical_x46_decTerm
  mov qword ptr [rbp-976], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-984], rax
  cmp qword ptr [rbp-984], 1
  jne .L163
  mov rdx, [rbp-976]
  mov qword ptr [rbp-976], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-1000], rax
  mov rdx, [rbp-1000]
  mov rax, [rdx]
  mov qword ptr [rbp-1008], rax
  mov rdx, [rbp-1000]
  mov qword ptr [rbp-1000], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-1016], rax
  mov rax, [rbp-16]
  sub rax, 1
  mov qword ptr [rbp-1024], rax
  mov rax, [rbp-1016]
  mov qword ptr [rbp-1016], 0
  mov qword ptr [rbp-1032], rax
  mov rdi, [rbp-1024]
  mov rsi, [rbp-1032]
  mov qword ptr [rbp-1032], 0
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Canonical_x46_decTerm
  mov qword ptr [rbp-1048], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-1056], rax
  cmp qword ptr [rbp-1056], 1
  jne .L165
  mov rdx, [rbp-1048]
  mov qword ptr [rbp-1048], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-1072], rax
  mov rdx, [rbp-1072]
  mov rax, [rdx]
  mov qword ptr [rbp-1080], rax
  mov rdx, [rbp-1072]
  mov qword ptr [rbp-1072], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-1088], rax
  mov rax, [rbp-792]
  mov qword ptr [rbp-792], 0
  mov qword ptr [rbp-1096], rax
  mov rax, [rbp-864]
  mov qword ptr [rbp-864], 0
  mov qword ptr [rbp-1104], rax
  mov rax, [rbp-936]
  mov qword ptr [rbp-936], 0
  mov qword ptr [rbp-1112], rax
  mov rax, [rbp-1008]
  mov qword ptr [rbp-1008], 0
  mov qword ptr [rbp-1120], rax
  mov rax, [rbp-1080]
  mov qword ptr [rbp-1080], 0
  mov qword ptr [rbp-1128], rax
  mov rdi, 48
  call rt_alloc_fast
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-1136], rax
  mov rdx, [rbp-1136]
  mov qword ptr [rdx], 4
  mov rax, [rbp-1096]
  mov qword ptr [rbp-1096], 0
  mov rdx, [rbp-1136]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1104]
  mov qword ptr [rbp-1104], 0
  mov rdx, [rbp-1136]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-1112]
  mov qword ptr [rbp-1112], 0
  mov rdx, [rbp-1136]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-1120]
  mov qword ptr [rbp-1120], 0
  mov rdx, [rbp-1136]
  mov qword ptr [rdx+32], rax
  mov rax, [rbp-1128]
  mov qword ptr [rbp-1128], 0
  mov rdx, [rbp-1136]
  mov qword ptr [rdx+40], rax
  mov rax, [rbp-1136]
  mov qword ptr [rbp-1136], 0
  mov qword ptr [rbp-1144], rax
  mov rax, [rbp-1088]
  mov qword ptr [rbp-1088], 0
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
  jmp .L166
  .L165:
  cmp qword ptr [rbp-1056], 0
  jne .L167
  .L165x:
  call rt_alloc16
  mov qword ptr [rbp-1184], rax
  mov rdx, [rbp-1184]
  mov qword ptr [rdx], 0
  mov rax, [rbp-1184]
  mov qword ptr [rbp-1184], 0
  jmp .L168
  .L167:
  call rt_trap_impossible
  .L168:
  .L166:
  jmp .L164
  .L163:
  cmp qword ptr [rbp-984], 0
  jne .L169
  .L163x:
  call rt_alloc16
  mov qword ptr [rbp-1192], rax
  mov rdx, [rbp-1192]
  mov qword ptr [rdx], 0
  mov rax, [rbp-1192]
  mov qword ptr [rbp-1192], 0
  jmp .L170
  .L169:
  call rt_trap_impossible
  .L170:
  .L164:
  jmp .L162
  .L161:
  cmp qword ptr [rbp-912], 0
  jne .L171
  .L161x:
  call rt_alloc16
  mov qword ptr [rbp-1200], rax
  mov rdx, [rbp-1200]
  mov qword ptr [rdx], 0
  mov rax, [rbp-1200]
  mov qword ptr [rbp-1200], 0
  jmp .L172
  .L171:
  call rt_trap_impossible
  .L172:
  .L162:
  jmp .L160
  .L159:
  cmp qword ptr [rbp-840], 0
  jne .L173
  .L159x:
  call rt_alloc16
  mov qword ptr [rbp-1208], rax
  mov rdx, [rbp-1208]
  mov qword ptr [rdx], 0
  mov rax, [rbp-1208]
  mov qword ptr [rbp-1208], 0
  jmp .L174
  .L173:
  call rt_trap_impossible
  .L174:
  .L160:
  jmp .L158
  .L157:
  cmp qword ptr [rbp-768], 0
  jne .L175
  .L157x:
  call rt_alloc16
  mov qword ptr [rbp-1216], rax
  mov rdx, [rbp-1216]
  mov qword ptr [rdx], 0
  mov rax, [rbp-1216]
  mov qword ptr [rbp-1216], 0
  jmp .L176
  .L175:
  call rt_trap_impossible
  .L176:
  .L158:
  jmp .L136
  .L121:
  mov rax, [rbp-16]
  sub rax, 1
  mov qword ptr [rbp-1224], rax
  mov rax, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov qword ptr [rbp-1232], rax
  mov rdi, [rbp-1224]
  mov rsi, [rbp-1232]
  mov qword ptr [rbp-1232], 0
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Bytes_x46_decStr
  mov qword ptr [rbp-1248], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-1256], rax
  cmp qword ptr [rbp-1256], 1
  jne .L177
  mov rdx, [rbp-1248]
  mov qword ptr [rbp-1248], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-1272], rax
  mov rdx, [rbp-1272]
  mov rax, [rdx]
  mov qword ptr [rbp-1280], rax
  mov rdx, [rbp-1272]
  mov qword ptr [rbp-1272], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-1288], rax
  mov rax, [rbp-16]
  sub rax, 1
  mov qword ptr [rbp-1296], rax
  mov rax, [rbp-1288]
  mov qword ptr [rbp-1288], 0
  mov qword ptr [rbp-1304], rax
  mov rdi, [rbp-1296]
  mov rsi, [rbp-1304]
  mov qword ptr [rbp-1304], 0
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Canonical_x46_decRig
  mov qword ptr [rbp-1320], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-1328], rax
  cmp qword ptr [rbp-1328], 1
  jne .L179
  mov rdx, [rbp-1320]
  mov qword ptr [rbp-1320], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-1344], rax
  mov rdx, [rbp-1344]
  mov rax, [rdx]
  mov qword ptr [rbp-1352], rax
  mov rdx, [rbp-1344]
  mov qword ptr [rbp-1344], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-1360], rax
  mov rax, [rbp-16]
  sub rax, 1
  mov qword ptr [rbp-1368], rax
  mov rax, [rbp-1360]
  mov qword ptr [rbp-1360], 0
  mov qword ptr [rbp-1376], rax
  mov rdi, [rbp-1368]
  mov rsi, [rbp-1376]
  mov qword ptr [rbp-1376], 0
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Canonical_x46_decTerm
  mov qword ptr [rbp-1392], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-1400], rax
  cmp qword ptr [rbp-1400], 1
  jne .L181
  mov rdx, [rbp-1392]
  mov qword ptr [rbp-1392], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-1416], rax
  mov rdx, [rbp-1416]
  mov rax, [rdx]
  mov qword ptr [rbp-1424], rax
  mov rdx, [rbp-1416]
  mov qword ptr [rbp-1416], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-1432], rax
  mov rax, [rbp-1280]
  mov qword ptr [rbp-1280], 0
  mov qword ptr [rbp-1440], rax
  mov rax, [rbp-1352]
  mov qword ptr [rbp-1352], 0
  mov qword ptr [rbp-1448], rax
  call rt_alloc16
  mov qword ptr [rbp-1456], rax
  mov rdx, [rbp-1456]
  mov qword ptr [rdx], 0
  mov rax, [rbp-1456]
  mov qword ptr [rbp-1456], 0
  mov qword ptr [rbp-1464], rax
  mov rax, [rip + rt_caf_Vuna_x46_Compiler_x46_Core_x46_Canonical_x46_noSpan]
  mov qword ptr [rbp-1472], rax
  mov rax, [rbp-1424]
  mov qword ptr [rbp-1424], 0
  mov qword ptr [rbp-1480], rax
  mov rdi, 48
  call rt_alloc_fast
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-1488], rax
  mov rdx, [rbp-1488]
  mov qword ptr [rdx], 5
  mov rax, [rbp-1440]
  mov qword ptr [rbp-1440], 0
  mov rdx, [rbp-1488]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1448]
  mov qword ptr [rbp-1448], 0
  mov rdx, [rbp-1488]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-1464]
  mov qword ptr [rbp-1464], 0
  mov rdx, [rbp-1488]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-1472]
  mov qword ptr [rbp-1472], 0
  mov rdx, [rbp-1488]
  mov qword ptr [rdx+32], rax
  mov rax, [rbp-1480]
  mov qword ptr [rbp-1480], 0
  mov rdx, [rbp-1488]
  mov qword ptr [rdx+40], rax
  mov rax, [rbp-1488]
  mov qword ptr [rbp-1488], 0
  mov qword ptr [rbp-1496], rax
  mov rax, [rbp-1432]
  mov qword ptr [rbp-1432], 0
  mov qword ptr [rbp-1504], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1512], rax
  mov rax, [rbp-1496]
  mov qword ptr [rbp-1496], 0
  mov rdx, [rbp-1512]
  mov qword ptr [rdx], rax
  mov rax, [rbp-1504]
  mov qword ptr [rbp-1504], 0
  mov rdx, [rbp-1512]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1512]
  mov qword ptr [rbp-1512], 0
  mov qword ptr [rbp-1520], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1528], rax
  mov rdx, [rbp-1528]
  mov qword ptr [rdx], 1
  mov rax, [rbp-1520]
  mov qword ptr [rbp-1520], 0
  mov rdx, [rbp-1528]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1528]
  mov qword ptr [rbp-1528], 0
  jmp .L182
  .L181:
  cmp qword ptr [rbp-1400], 0
  jne .L183
  .L181x:
  call rt_alloc16
  mov qword ptr [rbp-1536], rax
  mov rdx, [rbp-1536]
  mov qword ptr [rdx], 0
  mov rax, [rbp-1536]
  mov qword ptr [rbp-1536], 0
  jmp .L184
  .L183:
  call rt_trap_impossible
  .L184:
  .L182:
  jmp .L180
  .L179:
  cmp qword ptr [rbp-1328], 0
  jne .L185
  .L179x:
  call rt_alloc16
  mov qword ptr [rbp-1544], rax
  mov rdx, [rbp-1544]
  mov qword ptr [rdx], 0
  mov rax, [rbp-1544]
  mov qword ptr [rbp-1544], 0
  jmp .L186
  .L185:
  call rt_trap_impossible
  .L186:
  .L180:
  jmp .L178
  .L177:
  cmp qword ptr [rbp-1256], 0
  jne .L187
  .L177x:
  call rt_alloc16
  mov qword ptr [rbp-1552], rax
  mov rdx, [rbp-1552]
  mov qword ptr [rdx], 0
  mov rax, [rbp-1552]
  mov qword ptr [rbp-1552], 0
  jmp .L188
  .L187:
  call rt_trap_impossible
  .L188:
  .L178:
  jmp .L136
  .L122:
  mov rax, [rbp-16]
  sub rax, 1
  mov qword ptr [rbp-1560], rax
  mov rax, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov qword ptr [rbp-1568], rax
  mov rdi, [rbp-1560]
  mov rsi, [rbp-1568]
  mov qword ptr [rbp-1568], 0
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Canonical_x46_decTerm
  mov qword ptr [rbp-1584], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-1592], rax
  cmp qword ptr [rbp-1592], 1
  jne .L189
  mov rdx, [rbp-1584]
  mov qword ptr [rbp-1584], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-1608], rax
  mov rdx, [rbp-1608]
  mov rax, [rdx]
  mov qword ptr [rbp-1616], rax
  mov rdx, [rbp-1608]
  mov qword ptr [rbp-1608], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-1624], rax
  mov rax, [rbp-16]
  sub rax, 1
  mov qword ptr [rbp-1632], rax
  mov rax, [rbp-1624]
  mov qword ptr [rbp-1624], 0
  mov qword ptr [rbp-1640], rax
  mov rdi, [rbp-1632]
  mov rsi, [rbp-1640]
  mov qword ptr [rbp-1640], 0
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Canonical_x46_decTerm
  mov qword ptr [rbp-1656], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-1664], rax
  cmp qword ptr [rbp-1664], 1
  jne .L191
  mov rdx, [rbp-1656]
  mov qword ptr [rbp-1656], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-1680], rax
  mov rdx, [rbp-1680]
  mov rax, [rdx]
  mov qword ptr [rbp-1688], rax
  mov rdx, [rbp-1680]
  mov qword ptr [rbp-1680], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-1696], rax
  mov rax, [rbp-16]
  sub rax, 1
  mov qword ptr [rbp-1704], rax
  mov rax, [rbp-1696]
  mov qword ptr [rbp-1696], 0
  mov qword ptr [rbp-1712], rax
  mov rdi, [rbp-1704]
  mov rsi, [rbp-1712]
  mov qword ptr [rbp-1712], 0
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Canonical_x46_decRig
  mov qword ptr [rbp-1728], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-1736], rax
  cmp qword ptr [rbp-1736], 1
  jne .L193
  mov rdx, [rbp-1728]
  mov qword ptr [rbp-1728], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-1752], rax
  mov rdx, [rbp-1752]
  mov rax, [rdx]
  mov qword ptr [rbp-1760], rax
  mov rdx, [rbp-1752]
  mov qword ptr [rbp-1752], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-1768], rax
  mov rax, [rbp-1616]
  mov qword ptr [rbp-1616], 0
  mov qword ptr [rbp-1776], rax
  mov rax, [rbp-1688]
  mov qword ptr [rbp-1688], 0
  mov qword ptr [rbp-1784], rax
  mov rax, [rbp-1760]
  mov qword ptr [rbp-1760], 0
  mov qword ptr [rbp-1792], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-1800], rax
  mov rdx, [rbp-1800]
  mov qword ptr [rdx], 6
  mov rax, [rbp-1776]
  mov qword ptr [rbp-1776], 0
  mov rdx, [rbp-1800]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1784]
  mov qword ptr [rbp-1784], 0
  mov rdx, [rbp-1800]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-1792]
  mov qword ptr [rbp-1792], 0
  mov rdx, [rbp-1800]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-1800]
  mov qword ptr [rbp-1800], 0
  mov qword ptr [rbp-1808], rax
  mov rax, [rbp-1768]
  mov qword ptr [rbp-1768], 0
  mov qword ptr [rbp-1816], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1824], rax
  mov rax, [rbp-1808]
  mov qword ptr [rbp-1808], 0
  mov rdx, [rbp-1824]
  mov qword ptr [rdx], rax
  mov rax, [rbp-1816]
  mov qword ptr [rbp-1816], 0
  mov rdx, [rbp-1824]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1824]
  mov qword ptr [rbp-1824], 0
  mov qword ptr [rbp-1832], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1840], rax
  mov rdx, [rbp-1840]
  mov qword ptr [rdx], 1
  mov rax, [rbp-1832]
  mov qword ptr [rbp-1832], 0
  mov rdx, [rbp-1840]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1840]
  mov qword ptr [rbp-1840], 0
  jmp .L194
  .L193:
  cmp qword ptr [rbp-1736], 0
  jne .L195
  .L193x:
  call rt_alloc16
  mov qword ptr [rbp-1848], rax
  mov rdx, [rbp-1848]
  mov qword ptr [rdx], 0
  mov rax, [rbp-1848]
  mov qword ptr [rbp-1848], 0
  jmp .L196
  .L195:
  call rt_trap_impossible
  .L196:
  .L194:
  jmp .L192
  .L191:
  cmp qword ptr [rbp-1664], 0
  jne .L197
  .L191x:
  call rt_alloc16
  mov qword ptr [rbp-1856], rax
  mov rdx, [rbp-1856]
  mov qword ptr [rdx], 0
  mov rax, [rbp-1856]
  mov qword ptr [rbp-1856], 0
  jmp .L198
  .L197:
  call rt_trap_impossible
  .L198:
  .L192:
  jmp .L190
  .L189:
  cmp qword ptr [rbp-1592], 0
  jne .L199
  .L189x:
  call rt_alloc16
  mov qword ptr [rbp-1864], rax
  mov rdx, [rbp-1864]
  mov qword ptr [rdx], 0
  mov rax, [rbp-1864]
  mov qword ptr [rbp-1864], 0
  jmp .L200
  .L199:
  call rt_trap_impossible
  .L200:
  .L190:
  jmp .L136
  .L123:
  mov rax, [rbp-16]
  sub rax, 1
  mov qword ptr [rbp-1872], rax
  mov rax, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov qword ptr [rbp-1880], rax
  mov rdi, [rbp-1872]
  mov rsi, [rbp-1880]
  mov qword ptr [rbp-1880], 0
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Bytes_x46_decStr
  mov qword ptr [rbp-1896], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-1904], rax
  cmp qword ptr [rbp-1904], 1
  jne .L201
  mov rdx, [rbp-1896]
  mov qword ptr [rbp-1896], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-1920], rax
  mov rdx, [rbp-1920]
  mov rax, [rdx]
  mov qword ptr [rbp-1928], rax
  mov rdx, [rbp-1920]
  mov qword ptr [rbp-1920], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-1936], rax
  lea rax, [rip + vuna_static_vuna_gv_Vuna_x46_Compiler_x46_Core_x46_Canonical_x46_decArg_2]
  mov qword ptr [rbp-1944], rax
  mov rax, [rbp-16]
  sub rax, 1
  mov qword ptr [rbp-1952], rax
  mov rax, [rbp-1936]
  mov qword ptr [rbp-1936], 0
  mov qword ptr [rbp-1960], rax
  mov rdi, [rbp-1944]
  mov qword ptr [rbp-1944], 0
  mov rsi, [rbp-1952]
  mov rdx, [rbp-1960]
  mov qword ptr [rbp-1960], 0
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Bytes_x46_decList
  mov qword ptr [rbp-1976], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-1984], rax
  cmp qword ptr [rbp-1984], 1
  jne .L203
  mov rdx, [rbp-1976]
  mov qword ptr [rbp-1976], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-2000], rax
  mov rdx, [rbp-2000]
  mov rax, [rdx]
  mov qword ptr [rbp-2008], rax
  mov rdx, [rbp-2000]
  mov qword ptr [rbp-2000], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-2016], rax
  mov rax, [rbp-1928]
  mov qword ptr [rbp-1928], 0
  mov qword ptr [rbp-2024], rax
  mov rax, [rbp-2008]
  mov qword ptr [rbp-2008], 0
  mov qword ptr [rbp-2032], rax
  call rt_alloc32
  mov qword ptr [rbp-2040], rax
  mov rdx, [rbp-2040]
  mov qword ptr [rdx], 7
  mov rax, [rbp-2024]
  mov qword ptr [rbp-2024], 0
  mov rdx, [rbp-2040]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-2032]
  mov qword ptr [rbp-2032], 0
  mov rdx, [rbp-2040]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-2040]
  mov qword ptr [rbp-2040], 0
  mov qword ptr [rbp-2048], rax
  mov rax, [rbp-2016]
  mov qword ptr [rbp-2016], 0
  mov qword ptr [rbp-2056], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-2064], rax
  mov rax, [rbp-2048]
  mov qword ptr [rbp-2048], 0
  mov rdx, [rbp-2064]
  mov qword ptr [rdx], rax
  mov rax, [rbp-2056]
  mov qword ptr [rbp-2056], 0
  mov rdx, [rbp-2064]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-2064]
  mov qword ptr [rbp-2064], 0
  mov qword ptr [rbp-2072], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-2080], rax
  mov rdx, [rbp-2080]
  mov qword ptr [rdx], 1
  mov rax, [rbp-2072]
  mov qword ptr [rbp-2072], 0
  mov rdx, [rbp-2080]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-2080]
  mov qword ptr [rbp-2080], 0
  jmp .L204
  .L203:
  cmp qword ptr [rbp-1984], 0
  jne .L205
  .L203x:
  call rt_alloc16
  mov qword ptr [rbp-2088], rax
  mov rdx, [rbp-2088]
  mov qword ptr [rdx], 0
  mov rax, [rbp-2088]
  mov qword ptr [rbp-2088], 0
  jmp .L206
  .L205:
  call rt_trap_impossible
  .L206:
  .L204:
  jmp .L202
  .L201:
  cmp qword ptr [rbp-1904], 0
  jne .L207
  .L201x:
  call rt_alloc16
  mov qword ptr [rbp-2096], rax
  mov rdx, [rbp-2096]
  mov qword ptr [rdx], 0
  mov rax, [rbp-2096]
  mov qword ptr [rbp-2096], 0
  jmp .L208
  .L207:
  call rt_trap_impossible
  .L208:
  .L202:
  jmp .L136
  .L124:
  mov rax, [rbp-16]
  sub rax, 1
  mov qword ptr [rbp-2104], rax
  mov rax, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov qword ptr [rbp-2112], rax
  mov rdi, [rbp-2104]
  mov rsi, [rbp-2112]
  mov qword ptr [rbp-2112], 0
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Bytes_x46_decStr
  mov qword ptr [rbp-2128], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-2136], rax
  cmp qword ptr [rbp-2136], 1
  jne .L209
  mov rdx, [rbp-2128]
  mov qword ptr [rbp-2128], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-2152], rax
  mov rdx, [rbp-2152]
  mov rax, [rdx]
  mov qword ptr [rbp-2160], rax
  mov rdx, [rbp-2152]
  mov qword ptr [rbp-2152], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-2168], rax
  lea rax, [rip + vuna_static_vuna_gv_Vuna_x46_Compiler_x46_Core_x46_Canonical_x46_decArg_2]
  mov qword ptr [rbp-2176], rax
  mov rax, [rbp-16]
  sub rax, 1
  mov qword ptr [rbp-2184], rax
  mov rax, [rbp-2168]
  mov qword ptr [rbp-2168], 0
  mov qword ptr [rbp-2192], rax
  mov rdi, [rbp-2176]
  mov qword ptr [rbp-2176], 0
  mov rsi, [rbp-2184]
  mov rdx, [rbp-2192]
  mov qword ptr [rbp-2192], 0
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Bytes_x46_decList
  mov qword ptr [rbp-2208], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-2216], rax
  cmp qword ptr [rbp-2216], 1
  jne .L211
  mov rdx, [rbp-2208]
  mov qword ptr [rbp-2208], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-2232], rax
  mov rdx, [rbp-2232]
  mov rax, [rdx]
  mov qword ptr [rbp-2240], rax
  mov rdx, [rbp-2232]
  mov qword ptr [rbp-2232], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-2248], rax
  mov rax, [rbp-2160]
  mov qword ptr [rbp-2160], 0
  mov qword ptr [rbp-2256], rax
  mov rax, [rbp-2240]
  mov qword ptr [rbp-2240], 0
  mov qword ptr [rbp-2264], rax
  call rt_alloc32
  mov qword ptr [rbp-2272], rax
  mov rdx, [rbp-2272]
  mov qword ptr [rdx], 8
  mov rax, [rbp-2256]
  mov qword ptr [rbp-2256], 0
  mov rdx, [rbp-2272]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-2264]
  mov qword ptr [rbp-2264], 0
  mov rdx, [rbp-2272]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-2272]
  mov qword ptr [rbp-2272], 0
  mov qword ptr [rbp-2280], rax
  mov rax, [rbp-2248]
  mov qword ptr [rbp-2248], 0
  mov qword ptr [rbp-2288], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-2296], rax
  mov rax, [rbp-2280]
  mov qword ptr [rbp-2280], 0
  mov rdx, [rbp-2296]
  mov qword ptr [rdx], rax
  mov rax, [rbp-2288]
  mov qword ptr [rbp-2288], 0
  mov rdx, [rbp-2296]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-2296]
  mov qword ptr [rbp-2296], 0
  mov qword ptr [rbp-2304], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-2312], rax
  mov rdx, [rbp-2312]
  mov qword ptr [rdx], 1
  mov rax, [rbp-2304]
  mov qword ptr [rbp-2304], 0
  mov rdx, [rbp-2312]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-2312]
  mov qword ptr [rbp-2312], 0
  jmp .L212
  .L211:
  cmp qword ptr [rbp-2216], 0
  jne .L213
  .L211x:
  call rt_alloc16
  mov qword ptr [rbp-2320], rax
  mov rdx, [rbp-2320]
  mov qword ptr [rdx], 0
  mov rax, [rbp-2320]
  mov qword ptr [rbp-2320], 0
  jmp .L214
  .L213:
  call rt_trap_impossible
  .L214:
  .L212:
  jmp .L210
  .L209:
  cmp qword ptr [rbp-2136], 0
  jne .L215
  .L209x:
  call rt_alloc16
  mov qword ptr [rbp-2328], rax
  mov rdx, [rbp-2328]
  mov qword ptr [rdx], 0
  mov rax, [rbp-2328]
  mov qword ptr [rbp-2328], 0
  jmp .L216
  .L215:
  call rt_trap_impossible
  .L216:
  .L210:
  jmp .L136
  .L125:
  mov rax, [rbp-16]
  sub rax, 1
  mov qword ptr [rbp-2336], rax
  mov rax, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov qword ptr [rbp-2344], rax
  mov rdi, [rbp-2336]
  mov rsi, [rbp-2344]
  mov qword ptr [rbp-2344], 0
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Canonical_x46_decTerm
  mov qword ptr [rbp-2360], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-2368], rax
  cmp qword ptr [rbp-2368], 1
  jne .L217
  mov rdx, [rbp-2360]
  mov qword ptr [rbp-2360], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-2384], rax
  mov rdx, [rbp-2384]
  mov rax, [rdx]
  mov qword ptr [rbp-2392], rax
  mov rdx, [rbp-2384]
  mov qword ptr [rbp-2384], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-2400], rax
  lea rax, [rip + vuna_static_vuna_gv_Vuna_x46_Compiler_x46_Core_x46_Canonical_x46_decAlt_2]
  mov qword ptr [rbp-2408], rax
  mov rax, [rbp-16]
  sub rax, 1
  mov qword ptr [rbp-2416], rax
  mov rax, [rbp-2400]
  mov qword ptr [rbp-2400], 0
  mov qword ptr [rbp-2424], rax
  mov rdi, [rbp-2408]
  mov qword ptr [rbp-2408], 0
  mov rsi, [rbp-2416]
  mov rdx, [rbp-2424]
  mov qword ptr [rbp-2424], 0
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Bytes_x46_decList
  mov qword ptr [rbp-2440], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-2448], rax
  cmp qword ptr [rbp-2448], 1
  jne .L219
  mov rdx, [rbp-2440]
  mov qword ptr [rbp-2440], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-2464], rax
  mov rdx, [rbp-2464]
  mov rax, [rdx]
  mov qword ptr [rbp-2472], rax
  mov rdx, [rbp-2464]
  mov qword ptr [rbp-2464], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-2480], rax
  mov rax, [rbp-2392]
  mov qword ptr [rbp-2392], 0
  mov qword ptr [rbp-2488], rax
  mov rax, [rbp-2472]
  mov qword ptr [rbp-2472], 0
  mov qword ptr [rbp-2496], rax
  call rt_alloc32
  mov qword ptr [rbp-2504], rax
  mov rdx, [rbp-2504]
  mov qword ptr [rdx], 9
  mov rax, [rbp-2488]
  mov qword ptr [rbp-2488], 0
  mov rdx, [rbp-2504]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-2496]
  mov qword ptr [rbp-2496], 0
  mov rdx, [rbp-2504]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-2504]
  mov qword ptr [rbp-2504], 0
  mov qword ptr [rbp-2512], rax
  mov rax, [rbp-2480]
  mov qword ptr [rbp-2480], 0
  mov qword ptr [rbp-2520], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-2528], rax
  mov rax, [rbp-2512]
  mov qword ptr [rbp-2512], 0
  mov rdx, [rbp-2528]
  mov qword ptr [rdx], rax
  mov rax, [rbp-2520]
  mov qword ptr [rbp-2520], 0
  mov rdx, [rbp-2528]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-2528]
  mov qword ptr [rbp-2528], 0
  mov qword ptr [rbp-2536], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-2544], rax
  mov rdx, [rbp-2544]
  mov qword ptr [rdx], 1
  mov rax, [rbp-2536]
  mov qword ptr [rbp-2536], 0
  mov rdx, [rbp-2544]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-2544]
  mov qword ptr [rbp-2544], 0
  jmp .L220
  .L219:
  cmp qword ptr [rbp-2448], 0
  jne .L221
  .L219x:
  call rt_alloc16
  mov qword ptr [rbp-2552], rax
  mov rdx, [rbp-2552]
  mov qword ptr [rdx], 0
  mov rax, [rbp-2552]
  mov qword ptr [rbp-2552], 0
  jmp .L222
  .L221:
  call rt_trap_impossible
  .L222:
  .L220:
  jmp .L218
  .L217:
  cmp qword ptr [rbp-2368], 0
  jne .L223
  .L217x:
  call rt_alloc16
  mov qword ptr [rbp-2560], rax
  mov rdx, [rbp-2560]
  mov qword ptr [rdx], 0
  mov rax, [rbp-2560]
  mov qword ptr [rbp-2560], 0
  jmp .L224
  .L223:
  call rt_trap_impossible
  .L224:
  .L218:
  jmp .L136
  .L126:
  mov rax, [rbp-16]
  sub rax, 1
  mov qword ptr [rbp-2568], rax
  mov rax, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov qword ptr [rbp-2576], rax
  mov rdi, [rbp-2568]
  mov rsi, [rbp-2576]
  mov qword ptr [rbp-2576], 0
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Canonical_x46_decTerm
  mov qword ptr [rbp-2592], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-2600], rax
  cmp qword ptr [rbp-2600], 1
  jne .L225
  mov rdx, [rbp-2592]
  mov qword ptr [rbp-2592], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-2616], rax
  mov rdx, [rbp-2616]
  mov rax, [rdx]
  mov qword ptr [rbp-2624], rax
  mov rdx, [rbp-2616]
  mov qword ptr [rbp-2616], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-2632], rax
  mov rax, [rbp-16]
  sub rax, 1
  mov qword ptr [rbp-2640], rax
  mov rax, [rbp-2632]
  mov qword ptr [rbp-2632], 0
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
  jne .L227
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
  lea rax, [rip + vuna_static_vuna_gv_Vuna_x46_Compiler_x46_Core_x46_Canonical_x46_decBinder_2]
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
  jne .L229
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
  mov rax, [rbp-16]
  sub rax, 1
  mov qword ptr [rbp-2792], rax
  mov rax, [rbp-2784]
  mov qword ptr [rbp-2784], 0
  mov qword ptr [rbp-2800], rax
  mov rdi, [rbp-2792]
  mov rsi, [rbp-2800]
  mov qword ptr [rbp-2800], 0
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Bytes_x46_decInt
  mov qword ptr [rbp-2816], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-2824], rax
  cmp qword ptr [rbp-2824], 1
  jne .L231
  mov rdx, [rbp-2816]
  mov qword ptr [rbp-2816], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-2840], rax
  mov rdx, [rbp-2840]
  mov rax, [rdx]
  mov qword ptr [rbp-2848], rax
  mov rdx, [rbp-2840]
  mov qword ptr [rbp-2840], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-2856], rax
  mov rax, [rbp-16]
  sub rax, 1
  mov qword ptr [rbp-2864], rax
  mov rax, [rbp-2856]
  mov qword ptr [rbp-2856], 0
  mov qword ptr [rbp-2872], rax
  mov rdi, [rbp-2864]
  mov rsi, [rbp-2872]
  mov qword ptr [rbp-2872], 0
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Bytes_x46_decInt
  mov qword ptr [rbp-2888], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-2896], rax
  cmp qword ptr [rbp-2896], 1
  jne .L233
  mov rdx, [rbp-2888]
  mov qword ptr [rbp-2888], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-2912], rax
  mov rdx, [rbp-2912]
  mov rax, [rdx]
  mov qword ptr [rbp-2920], rax
  mov rdx, [rbp-2912]
  mov qword ptr [rbp-2912], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-2928], rax
  mov rax, [rbp-2624]
  mov qword ptr [rbp-2624], 0
  mov qword ptr [rbp-2936], rax
  mov rax, [rbp-2696]
  mov qword ptr [rbp-2696], 0
  mov qword ptr [rbp-2944], rax
  mov rax, [rbp-2776]
  mov qword ptr [rbp-2776], 0
  mov qword ptr [rbp-2952], rax
  mov rax, [rbp-2848]
  mov qword ptr [rbp-2848], 0
  mov qword ptr [rbp-2960], rax
  mov rax, [rbp-2920]
  mov qword ptr [rbp-2920], 0
  mov qword ptr [rbp-2968], rax
  mov rdi, 48
  call rt_alloc_fast
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-2976], rax
  mov rdx, [rbp-2976]
  mov qword ptr [rdx], 10
  mov rax, [rbp-2936]
  mov qword ptr [rbp-2936], 0
  mov rdx, [rbp-2976]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-2944]
  mov qword ptr [rbp-2944], 0
  mov rdx, [rbp-2976]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-2952]
  mov qword ptr [rbp-2952], 0
  mov rdx, [rbp-2976]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-2960]
  mov qword ptr [rbp-2960], 0
  mov rdx, [rbp-2976]
  mov qword ptr [rdx+32], rax
  mov rax, [rbp-2968]
  mov qword ptr [rbp-2968], 0
  mov rdx, [rbp-2976]
  mov qword ptr [rdx+40], rax
  mov rax, [rbp-2976]
  mov qword ptr [rbp-2976], 0
  mov qword ptr [rbp-2984], rax
  mov rax, [rbp-2928]
  mov qword ptr [rbp-2928], 0
  mov qword ptr [rbp-2992], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-3000], rax
  mov rax, [rbp-2984]
  mov qword ptr [rbp-2984], 0
  mov rdx, [rbp-3000]
  mov qword ptr [rdx], rax
  mov rax, [rbp-2992]
  mov qword ptr [rbp-2992], 0
  mov rdx, [rbp-3000]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-3000]
  mov qword ptr [rbp-3000], 0
  mov qword ptr [rbp-3008], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-3016], rax
  mov rdx, [rbp-3016]
  mov qword ptr [rdx], 1
  mov rax, [rbp-3008]
  mov qword ptr [rbp-3008], 0
  mov rdx, [rbp-3016]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-3016]
  mov qword ptr [rbp-3016], 0
  jmp .L234
  .L233:
  cmp qword ptr [rbp-2896], 0
  jne .L235
  .L233x:
  call rt_alloc16
  mov qword ptr [rbp-3024], rax
  mov rdx, [rbp-3024]
  mov qword ptr [rdx], 0
  mov rax, [rbp-3024]
  mov qword ptr [rbp-3024], 0
  jmp .L236
  .L235:
  call rt_trap_impossible
  .L236:
  .L234:
  jmp .L232
  .L231:
  cmp qword ptr [rbp-2824], 0
  jne .L237
  .L231x:
  call rt_alloc16
  mov qword ptr [rbp-3032], rax
  mov rdx, [rbp-3032]
  mov qword ptr [rdx], 0
  mov rax, [rbp-3032]
  mov qword ptr [rbp-3032], 0
  jmp .L238
  .L237:
  call rt_trap_impossible
  .L238:
  .L232:
  jmp .L230
  .L229:
  cmp qword ptr [rbp-2752], 0
  jne .L239
  .L229x:
  call rt_alloc16
  mov qword ptr [rbp-3040], rax
  mov rdx, [rbp-3040]
  mov qword ptr [rdx], 0
  mov rax, [rbp-3040]
  mov qword ptr [rbp-3040], 0
  jmp .L240
  .L239:
  call rt_trap_impossible
  .L240:
  .L230:
  jmp .L228
  .L227:
  cmp qword ptr [rbp-2672], 0
  jne .L241
  .L227x:
  call rt_alloc16
  mov qword ptr [rbp-3048], rax
  mov rdx, [rbp-3048]
  mov qword ptr [rdx], 0
  mov rax, [rbp-3048]
  mov qword ptr [rbp-3048], 0
  jmp .L242
  .L241:
  call rt_trap_impossible
  .L242:
  .L228:
  jmp .L226
  .L225:
  cmp qword ptr [rbp-2600], 0
  jne .L243
  .L225x:
  call rt_alloc16
  mov qword ptr [rbp-3056], rax
  mov rdx, [rbp-3056]
  mov qword ptr [rdx], 0
  mov rax, [rbp-3056]
  mov qword ptr [rbp-3056], 0
  jmp .L244
  .L243:
  call rt_trap_impossible
  .L244:
  .L226:
  jmp .L136
  .L127:
  mov rax, [rbp-16]
  sub rax, 1
  mov qword ptr [rbp-3064], rax
  mov rax, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov qword ptr [rbp-3072], rax
  mov rdi, [rbp-3064]
  mov rsi, [rbp-3072]
  mov qword ptr [rbp-3072], 0
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Canonical_x46_decTerm
  mov qword ptr [rbp-3088], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-3096], rax
  cmp qword ptr [rbp-3096], 1
  jne .L245
  mov rdx, [rbp-3088]
  mov qword ptr [rbp-3088], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-3112], rax
  mov rdx, [rbp-3112]
  mov rax, [rdx]
  mov qword ptr [rbp-3120], rax
  mov rdx, [rbp-3112]
  mov qword ptr [rbp-3112], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-3128], rax
  mov rax, [rbp-16]
  sub rax, 1
  mov qword ptr [rbp-3136], rax
  mov rax, [rbp-3128]
  mov qword ptr [rbp-3128], 0
  mov qword ptr [rbp-3144], rax
  mov rdi, [rbp-3136]
  mov rsi, [rbp-3144]
  mov qword ptr [rbp-3144], 0
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Bytes_x46_decStr
  mov qword ptr [rbp-3160], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-3168], rax
  cmp qword ptr [rbp-3168], 1
  jne .L247
  mov rdx, [rbp-3160]
  mov qword ptr [rbp-3160], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-3184], rax
  mov rdx, [rbp-3184]
  mov rax, [rdx]
  mov qword ptr [rbp-3192], rax
  mov rdx, [rbp-3184]
  mov qword ptr [rbp-3184], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-3200], rax
  lea rax, [rip + vuna_static_vuna_gv_Vuna_x46_Compiler_x46_Core_x46_Canonical_x46_decBinder_2]
  mov qword ptr [rbp-3208], rax
  mov rax, [rbp-16]
  sub rax, 1
  mov qword ptr [rbp-3216], rax
  mov rax, [rbp-3200]
  mov qword ptr [rbp-3200], 0
  mov qword ptr [rbp-3224], rax
  mov rdi, [rbp-3208]
  mov qword ptr [rbp-3208], 0
  mov rsi, [rbp-3216]
  mov rdx, [rbp-3224]
  mov qword ptr [rbp-3224], 0
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Bytes_x46_decList
  mov qword ptr [rbp-3240], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-3248], rax
  cmp qword ptr [rbp-3248], 1
  jne .L249
  mov rdx, [rbp-3240]
  mov qword ptr [rbp-3240], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-3264], rax
  mov rdx, [rbp-3264]
  mov rax, [rdx]
  mov qword ptr [rbp-3272], rax
  mov rdx, [rbp-3264]
  mov qword ptr [rbp-3264], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-3280], rax
  lea rax, [rip + vuna_static_vuna_gv_Vuna_x46_Compiler_x46_Base_x46_Bytes_x46_decInt_2]
  mov qword ptr [rbp-3288], rax
  mov rax, [rbp-16]
  sub rax, 1
  mov qword ptr [rbp-3296], rax
  mov rax, [rbp-3280]
  mov qword ptr [rbp-3280], 0
  mov qword ptr [rbp-3304], rax
  mov rdi, [rbp-3288]
  mov qword ptr [rbp-3288], 0
  mov rsi, [rbp-3296]
  mov rdx, [rbp-3304]
  mov qword ptr [rbp-3304], 0
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Bytes_x46_decList
  mov qword ptr [rbp-3320], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-3328], rax
  cmp qword ptr [rbp-3328], 1
  jne .L251
  mov rdx, [rbp-3320]
  mov qword ptr [rbp-3320], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-3344], rax
  mov rdx, [rbp-3344]
  mov rax, [rdx]
  mov qword ptr [rbp-3352], rax
  mov rdx, [rbp-3344]
  mov qword ptr [rbp-3344], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-3360], rax
  mov rax, [rbp-16]
  sub rax, 1
  mov qword ptr [rbp-3368], rax
  mov rax, [rbp-3360]
  mov qword ptr [rbp-3360], 0
  mov qword ptr [rbp-3376], rax
  mov rdi, [rbp-3368]
  mov rsi, [rbp-3376]
  mov qword ptr [rbp-3376], 0
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Canonical_x46_decTerm
  mov qword ptr [rbp-3392], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-3400], rax
  cmp qword ptr [rbp-3400], 1
  jne .L253
  mov rdx, [rbp-3392]
  mov qword ptr [rbp-3392], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-3416], rax
  mov rdx, [rbp-3416]
  mov rax, [rdx]
  mov qword ptr [rbp-3424], rax
  mov rdx, [rbp-3416]
  mov qword ptr [rbp-3416], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-3432], rax
  mov rax, [rbp-3120]
  mov qword ptr [rbp-3120], 0
  mov qword ptr [rbp-3440], rax
  mov rax, [rbp-3192]
  mov qword ptr [rbp-3192], 0
  mov qword ptr [rbp-3448], rax
  mov rax, [rbp-3272]
  mov qword ptr [rbp-3272], 0
  mov qword ptr [rbp-3456], rax
  mov rax, [rbp-3352]
  mov qword ptr [rbp-3352], 0
  mov qword ptr [rbp-3464], rax
  mov rax, [rbp-3424]
  mov qword ptr [rbp-3424], 0
  mov qword ptr [rbp-3472], rax
  mov rdi, 48
  call rt_alloc_fast
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-3480], rax
  mov rdx, [rbp-3480]
  mov qword ptr [rdx], 11
  mov rax, [rbp-3440]
  mov qword ptr [rbp-3440], 0
  mov rdx, [rbp-3480]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-3448]
  mov qword ptr [rbp-3448], 0
  mov rdx, [rbp-3480]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-3456]
  mov qword ptr [rbp-3456], 0
  mov rdx, [rbp-3480]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-3464]
  mov qword ptr [rbp-3464], 0
  mov rdx, [rbp-3480]
  mov qword ptr [rdx+32], rax
  mov rax, [rbp-3472]
  mov qword ptr [rbp-3472], 0
  mov rdx, [rbp-3480]
  mov qword ptr [rdx+40], rax
  mov rax, [rbp-3480]
  mov qword ptr [rbp-3480], 0
  mov qword ptr [rbp-3488], rax
  mov rax, [rbp-3432]
  mov qword ptr [rbp-3432], 0
  mov qword ptr [rbp-3496], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-3504], rax
  mov rax, [rbp-3488]
  mov qword ptr [rbp-3488], 0
  mov rdx, [rbp-3504]
  mov qword ptr [rdx], rax
  mov rax, [rbp-3496]
  mov qword ptr [rbp-3496], 0
  mov rdx, [rbp-3504]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-3504]
  mov qword ptr [rbp-3504], 0
  mov qword ptr [rbp-3512], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-3520], rax
  mov rdx, [rbp-3520]
  mov qword ptr [rdx], 1
  mov rax, [rbp-3512]
  mov qword ptr [rbp-3512], 0
  mov rdx, [rbp-3520]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-3520]
  mov qword ptr [rbp-3520], 0
  jmp .L254
  .L253:
  cmp qword ptr [rbp-3400], 0
  jne .L255
  .L253x:
  call rt_alloc16
  mov qword ptr [rbp-3528], rax
  mov rdx, [rbp-3528]
  mov qword ptr [rdx], 0
  mov rax, [rbp-3528]
  mov qword ptr [rbp-3528], 0
  jmp .L256
  .L255:
  call rt_trap_impossible
  .L256:
  .L254:
  jmp .L252
  .L251:
  cmp qword ptr [rbp-3328], 0
  jne .L257
  .L251x:
  call rt_alloc16
  mov qword ptr [rbp-3536], rax
  mov rdx, [rbp-3536]
  mov qword ptr [rdx], 0
  mov rax, [rbp-3536]
  mov qword ptr [rbp-3536], 0
  jmp .L258
  .L257:
  call rt_trap_impossible
  .L258:
  .L252:
  jmp .L250
  .L249:
  cmp qword ptr [rbp-3248], 0
  jne .L259
  .L249x:
  call rt_alloc16
  mov qword ptr [rbp-3544], rax
  mov rdx, [rbp-3544]
  mov qword ptr [rdx], 0
  mov rax, [rbp-3544]
  mov qword ptr [rbp-3544], 0
  jmp .L260
  .L259:
  call rt_trap_impossible
  .L260:
  .L250:
  jmp .L248
  .L247:
  cmp qword ptr [rbp-3168], 0
  jne .L261
  .L247x:
  call rt_alloc16
  mov qword ptr [rbp-3552], rax
  mov rdx, [rbp-3552]
  mov qword ptr [rdx], 0
  mov rax, [rbp-3552]
  mov qword ptr [rbp-3552], 0
  jmp .L262
  .L261:
  call rt_trap_impossible
  .L262:
  .L248:
  jmp .L246
  .L245:
  cmp qword ptr [rbp-3096], 0
  jne .L263
  .L245x:
  call rt_alloc16
  mov qword ptr [rbp-3560], rax
  mov rdx, [rbp-3560]
  mov qword ptr [rdx], 0
  mov rax, [rbp-3560]
  mov qword ptr [rbp-3560], 0
  jmp .L264
  .L263:
  call rt_trap_impossible
  .L264:
  .L246:
  jmp .L136
  .L128:
  mov rax, [rbp-16]
  sub rax, 1
  mov qword ptr [rbp-3568], rax
  mov rax, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov qword ptr [rbp-3576], rax
  mov rdi, [rbp-3568]
  mov rsi, [rbp-3576]
  mov qword ptr [rbp-3576], 0
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Bytes_x46_decInt
  mov qword ptr [rbp-3592], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-3600], rax
  cmp qword ptr [rbp-3600], 1
  jne .L265
  mov rdx, [rbp-3592]
  mov qword ptr [rbp-3592], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-3616], rax
  mov rdx, [rbp-3616]
  mov rax, [rdx]
  mov qword ptr [rbp-3624], rax
  mov rdx, [rbp-3616]
  mov qword ptr [rbp-3616], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-3632], rax
  mov rax, [rbp-3624]
  mov qword ptr [rbp-3624], 0
  mov qword ptr [rbp-3640], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-3648], rax
  mov rdx, [rbp-3648]
  mov qword ptr [rdx], 12
  mov rax, [rbp-3640]
  mov qword ptr [rbp-3640], 0
  mov rdx, [rbp-3648]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-3648]
  mov qword ptr [rbp-3648], 0
  mov qword ptr [rbp-3656], rax
  mov rax, [rbp-3632]
  mov qword ptr [rbp-3632], 0
  mov qword ptr [rbp-3664], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-3672], rax
  mov rax, [rbp-3656]
  mov qword ptr [rbp-3656], 0
  mov rdx, [rbp-3672]
  mov qword ptr [rdx], rax
  mov rax, [rbp-3664]
  mov qword ptr [rbp-3664], 0
  mov rdx, [rbp-3672]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-3672]
  mov qword ptr [rbp-3672], 0
  mov qword ptr [rbp-3680], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-3688], rax
  mov rdx, [rbp-3688]
  mov qword ptr [rdx], 1
  mov rax, [rbp-3680]
  mov qword ptr [rbp-3680], 0
  mov rdx, [rbp-3688]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-3688]
  mov qword ptr [rbp-3688], 0
  jmp .L266
  .L265:
  cmp qword ptr [rbp-3600], 0
  jne .L267
  .L265x:
  call rt_alloc16
  mov qword ptr [rbp-3696], rax
  mov rdx, [rbp-3696]
  mov qword ptr [rdx], 0
  mov rax, [rbp-3696]
  mov qword ptr [rbp-3696], 0
  jmp .L268
  .L267:
  call rt_trap_impossible
  .L268:
  .L266:
  jmp .L136
  .L129:
  mov rax, [rbp-16]
  sub rax, 1
  mov qword ptr [rbp-3704], rax
  mov rax, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov qword ptr [rbp-3712], rax
  mov rdi, [rbp-3704]
  mov rsi, [rbp-3712]
  mov qword ptr [rbp-3712], 0
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Bytes_x46_decStr
  mov qword ptr [rbp-3728], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-3736], rax
  cmp qword ptr [rbp-3736], 1
  jne .L269
  mov rdx, [rbp-3728]
  mov qword ptr [rbp-3728], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-3752], rax
  mov rdx, [rbp-3752]
  mov rax, [rdx]
  mov qword ptr [rbp-3760], rax
  mov rdx, [rbp-3752]
  mov qword ptr [rbp-3752], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-3768], rax
  mov rax, [rbp-3760]
  mov qword ptr [rbp-3760], 0
  mov qword ptr [rbp-3776], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-3784], rax
  mov rdx, [rbp-3784]
  mov qword ptr [rdx], 13
  mov rax, [rbp-3776]
  mov qword ptr [rbp-3776], 0
  mov rdx, [rbp-3784]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-3784]
  mov qword ptr [rbp-3784], 0
  mov qword ptr [rbp-3792], rax
  mov rax, [rbp-3768]
  mov qword ptr [rbp-3768], 0
  mov qword ptr [rbp-3800], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-3808], rax
  mov rax, [rbp-3792]
  mov qword ptr [rbp-3792], 0
  mov rdx, [rbp-3808]
  mov qword ptr [rdx], rax
  mov rax, [rbp-3800]
  mov qword ptr [rbp-3800], 0
  mov rdx, [rbp-3808]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-3808]
  mov qword ptr [rbp-3808], 0
  mov qword ptr [rbp-3816], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-3824], rax
  mov rdx, [rbp-3824]
  mov qword ptr [rdx], 1
  mov rax, [rbp-3816]
  mov qword ptr [rbp-3816], 0
  mov rdx, [rbp-3824]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-3824]
  mov qword ptr [rbp-3824], 0
  jmp .L270
  .L269:
  cmp qword ptr [rbp-3736], 0
  jne .L271
  .L269x:
  call rt_alloc16
  mov qword ptr [rbp-3832], rax
  mov rdx, [rbp-3832]
  mov qword ptr [rdx], 0
  mov rax, [rbp-3832]
  mov qword ptr [rbp-3832], 0
  jmp .L272
  .L271:
  call rt_trap_impossible
  .L272:
  .L270:
  jmp .L136
  .L130:
  mov rax, [rbp-16]
  sub rax, 1
  mov qword ptr [rbp-3840], rax
  mov rax, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov qword ptr [rbp-3848], rax
  mov rdi, [rbp-3840]
  mov rsi, [rbp-3848]
  mov qword ptr [rbp-3848], 0
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Bytes_x46_decBool
  mov qword ptr [rbp-3864], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-3872], rax
  cmp qword ptr [rbp-3872], 1
  jne .L273
  mov rdx, [rbp-3864]
  mov qword ptr [rbp-3864], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-3888], rax
  mov rdx, [rbp-3888]
  mov rax, [rdx]
  mov qword ptr [rbp-3896], rax
  mov rdx, [rbp-3888]
  mov qword ptr [rbp-3888], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-3904], rax
  mov rax, [rbp-3896]
  mov qword ptr [rbp-3896], 0
  mov qword ptr [rbp-3912], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-3920], rax
  mov rdx, [rbp-3920]
  mov qword ptr [rdx], 14
  mov rax, [rbp-3912]
  mov qword ptr [rbp-3912], 0
  mov rdx, [rbp-3920]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-3920]
  mov qword ptr [rbp-3920], 0
  mov qword ptr [rbp-3928], rax
  mov rax, [rbp-3904]
  mov qword ptr [rbp-3904], 0
  mov qword ptr [rbp-3936], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-3944], rax
  mov rax, [rbp-3928]
  mov qword ptr [rbp-3928], 0
  mov rdx, [rbp-3944]
  mov qword ptr [rdx], rax
  mov rax, [rbp-3936]
  mov qword ptr [rbp-3936], 0
  mov rdx, [rbp-3944]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-3944]
  mov qword ptr [rbp-3944], 0
  mov qword ptr [rbp-3952], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-3960], rax
  mov rdx, [rbp-3960]
  mov qword ptr [rdx], 1
  mov rax, [rbp-3952]
  mov qword ptr [rbp-3952], 0
  mov rdx, [rbp-3960]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-3960]
  mov qword ptr [rbp-3960], 0
  jmp .L274
  .L273:
  cmp qword ptr [rbp-3872], 0
  jne .L275
  .L273x:
  call rt_alloc16
  mov qword ptr [rbp-3968], rax
  mov rdx, [rbp-3968]
  mov qword ptr [rdx], 0
  mov rax, [rbp-3968]
  mov qword ptr [rbp-3968], 0
  jmp .L276
  .L275:
  call rt_trap_impossible
  .L276:
  .L274:
  jmp .L136
  .L131:
  mov rax, [rbp-16]
  sub rax, 1
  mov qword ptr [rbp-3976], rax
  mov rax, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov qword ptr [rbp-3984], rax
  mov rdi, [rbp-3976]
  mov rsi, [rbp-3984]
  mov qword ptr [rbp-3984], 0
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Canonical_x46_decTerm
  mov qword ptr [rbp-4000], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-4008], rax
  cmp qword ptr [rbp-4008], 1
  jne .L277
  mov rdx, [rbp-4000]
  mov qword ptr [rbp-4000], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-4024], rax
  mov rdx, [rbp-4024]
  mov rax, [rdx]
  mov qword ptr [rbp-4032], rax
  mov rdx, [rbp-4024]
  mov qword ptr [rbp-4024], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-4040], rax
  mov rax, [rbp-16]
  sub rax, 1
  mov qword ptr [rbp-4048], rax
  mov rax, [rbp-4040]
  mov qword ptr [rbp-4040], 0
  mov qword ptr [rbp-4056], rax
  mov rdi, [rbp-4048]
  mov rsi, [rbp-4056]
  mov qword ptr [rbp-4056], 0
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Canonical_x46_decTerm
  mov qword ptr [rbp-4072], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-4080], rax
  cmp qword ptr [rbp-4080], 1
  jne .L279
  mov rdx, [rbp-4072]
  mov qword ptr [rbp-4072], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-4096], rax
  mov rdx, [rbp-4096]
  mov rax, [rdx]
  mov qword ptr [rbp-4104], rax
  mov rdx, [rbp-4096]
  mov qword ptr [rbp-4096], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-4112], rax
  mov rax, [rbp-16]
  sub rax, 1
  mov qword ptr [rbp-4120], rax
  mov rax, [rbp-4112]
  mov qword ptr [rbp-4112], 0
  mov qword ptr [rbp-4128], rax
  mov rdi, [rbp-4120]
  mov rsi, [rbp-4128]
  mov qword ptr [rbp-4128], 0
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Canonical_x46_decTerm
  mov qword ptr [rbp-4144], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-4152], rax
  cmp qword ptr [rbp-4152], 1
  jne .L281
  mov rdx, [rbp-4144]
  mov qword ptr [rbp-4144], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-4168], rax
  mov rdx, [rbp-4168]
  mov rax, [rdx]
  mov qword ptr [rbp-4176], rax
  mov rdx, [rbp-4168]
  mov qword ptr [rbp-4168], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-4184], rax
  mov rax, [rbp-4032]
  mov qword ptr [rbp-4032], 0
  mov qword ptr [rbp-4192], rax
  mov rax, [rbp-4104]
  mov qword ptr [rbp-4104], 0
  mov qword ptr [rbp-4200], rax
  mov rax, [rbp-4176]
  mov qword ptr [rbp-4176], 0
  mov qword ptr [rbp-4208], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-4216], rax
  mov rdx, [rbp-4216]
  mov qword ptr [rdx], 15
  mov rax, [rbp-4192]
  mov qword ptr [rbp-4192], 0
  mov rdx, [rbp-4216]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-4200]
  mov qword ptr [rbp-4200], 0
  mov rdx, [rbp-4216]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-4208]
  mov qword ptr [rbp-4208], 0
  mov rdx, [rbp-4216]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-4216]
  mov qword ptr [rbp-4216], 0
  mov qword ptr [rbp-4224], rax
  mov rax, [rbp-4184]
  mov qword ptr [rbp-4184], 0
  mov qword ptr [rbp-4232], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-4240], rax
  mov rax, [rbp-4224]
  mov qword ptr [rbp-4224], 0
  mov rdx, [rbp-4240]
  mov qword ptr [rdx], rax
  mov rax, [rbp-4232]
  mov qword ptr [rbp-4232], 0
  mov rdx, [rbp-4240]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-4240]
  mov qword ptr [rbp-4240], 0
  mov qword ptr [rbp-4248], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-4256], rax
  mov rdx, [rbp-4256]
  mov qword ptr [rdx], 1
  mov rax, [rbp-4248]
  mov qword ptr [rbp-4248], 0
  mov rdx, [rbp-4256]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-4256]
  mov qword ptr [rbp-4256], 0
  jmp .L282
  .L281:
  cmp qword ptr [rbp-4152], 0
  jne .L283
  .L281x:
  call rt_alloc16
  mov qword ptr [rbp-4264], rax
  mov rdx, [rbp-4264]
  mov qword ptr [rdx], 0
  mov rax, [rbp-4264]
  mov qword ptr [rbp-4264], 0
  jmp .L284
  .L283:
  call rt_trap_impossible
  .L284:
  .L282:
  jmp .L280
  .L279:
  cmp qword ptr [rbp-4080], 0
  jne .L285
  .L279x:
  call rt_alloc16
  mov qword ptr [rbp-4272], rax
  mov rdx, [rbp-4272]
  mov qword ptr [rdx], 0
  mov rax, [rbp-4272]
  mov qword ptr [rbp-4272], 0
  jmp .L286
  .L285:
  call rt_trap_impossible
  .L286:
  .L280:
  jmp .L278
  .L277:
  cmp qword ptr [rbp-4008], 0
  jne .L287
  .L277x:
  call rt_alloc16
  mov qword ptr [rbp-4280], rax
  mov rdx, [rbp-4280]
  mov qword ptr [rdx], 0
  mov rax, [rbp-4280]
  mov qword ptr [rbp-4280], 0
  jmp .L288
  .L287:
  call rt_trap_impossible
  .L288:
  .L278:
  jmp .L136
  .L132:
  mov rax, [rbp-16]
  sub rax, 1
  mov qword ptr [rbp-4288], rax
  mov rax, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov qword ptr [rbp-4296], rax
  mov rdi, [rbp-4288]
  mov rsi, [rbp-4296]
  mov qword ptr [rbp-4296], 0
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Bytes_x46_decStr
  mov qword ptr [rbp-4312], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-4320], rax
  cmp qword ptr [rbp-4320], 1
  jne .L289
  mov rdx, [rbp-4312]
  mov qword ptr [rbp-4312], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-4336], rax
  mov rdx, [rbp-4336]
  mov rax, [rdx]
  mov qword ptr [rbp-4344], rax
  mov rdx, [rbp-4336]
  mov qword ptr [rbp-4336], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-4352], rax
  mov rax, [rbp-4344]
  mov qword ptr [rbp-4344], 0
  mov qword ptr [rbp-4360], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-4368], rax
  mov rdx, [rbp-4368]
  mov qword ptr [rdx], 16
  mov rax, [rbp-4360]
  mov qword ptr [rbp-4360], 0
  mov rdx, [rbp-4368]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-4368]
  mov qword ptr [rbp-4368], 0
  mov qword ptr [rbp-4376], rax
  mov rax, [rbp-4352]
  mov qword ptr [rbp-4352], 0
  mov qword ptr [rbp-4384], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-4392], rax
  mov rax, [rbp-4376]
  mov qword ptr [rbp-4376], 0
  mov rdx, [rbp-4392]
  mov qword ptr [rdx], rax
  mov rax, [rbp-4384]
  mov qword ptr [rbp-4384], 0
  mov rdx, [rbp-4392]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-4392]
  mov qword ptr [rbp-4392], 0
  mov qword ptr [rbp-4400], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-4408], rax
  mov rdx, [rbp-4408]
  mov qword ptr [rdx], 1
  mov rax, [rbp-4400]
  mov qword ptr [rbp-4400], 0
  mov rdx, [rbp-4408]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-4408]
  mov qword ptr [rbp-4408], 0
  jmp .L290
  .L289:
  cmp qword ptr [rbp-4320], 0
  jne .L291
  .L289x:
  call rt_alloc16
  mov qword ptr [rbp-4416], rax
  mov rdx, [rbp-4416]
  mov qword ptr [rdx], 0
  mov rax, [rbp-4416]
  mov qword ptr [rbp-4416], 0
  jmp .L292
  .L291:
  call rt_trap_impossible
  .L292:
  .L290:
  jmp .L136
  .L133:
  mov rax, [rbp-16]
  sub rax, 1
  mov qword ptr [rbp-4424], rax
  mov rax, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov qword ptr [rbp-4432], rax
  mov rdi, [rbp-4424]
  mov rsi, [rbp-4432]
  mov qword ptr [rbp-4432], 0
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Bytes_x46_decStr
  mov qword ptr [rbp-4448], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-4456], rax
  cmp qword ptr [rbp-4456], 1
  jne .L293
  mov rdx, [rbp-4448]
  mov qword ptr [rbp-4448], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-4472], rax
  mov rdx, [rbp-4472]
  mov rax, [rdx]
  mov qword ptr [rbp-4480], rax
  mov rdx, [rbp-4472]
  mov qword ptr [rbp-4472], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-4488], rax
  lea rax, [rip + vuna_static_vuna_gv_Vuna_x46_Compiler_x46_Core_x46_Canonical_x46_decArg_2]
  mov qword ptr [rbp-4496], rax
  mov rax, [rbp-16]
  sub rax, 1
  mov qword ptr [rbp-4504], rax
  mov rax, [rbp-4488]
  mov qword ptr [rbp-4488], 0
  mov qword ptr [rbp-4512], rax
  mov rdi, [rbp-4496]
  mov qword ptr [rbp-4496], 0
  mov rsi, [rbp-4504]
  mov rdx, [rbp-4512]
  mov qword ptr [rbp-4512], 0
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Bytes_x46_decList
  mov qword ptr [rbp-4528], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-4536], rax
  cmp qword ptr [rbp-4536], 1
  jne .L295
  mov rdx, [rbp-4528]
  mov qword ptr [rbp-4528], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-4552], rax
  mov rdx, [rbp-4552]
  mov rax, [rdx]
  mov qword ptr [rbp-4560], rax
  mov rdx, [rbp-4552]
  mov qword ptr [rbp-4552], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-4568], rax
  mov rax, [rbp-4480]
  mov qword ptr [rbp-4480], 0
  mov qword ptr [rbp-4576], rax
  mov rax, [rbp-4560]
  mov qword ptr [rbp-4560], 0
  mov qword ptr [rbp-4584], rax
  call rt_alloc32
  mov qword ptr [rbp-4592], rax
  mov rdx, [rbp-4592]
  mov qword ptr [rdx], 17
  mov rax, [rbp-4576]
  mov qword ptr [rbp-4576], 0
  mov rdx, [rbp-4592]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-4584]
  mov qword ptr [rbp-4584], 0
  mov rdx, [rbp-4592]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-4592]
  mov qword ptr [rbp-4592], 0
  mov qword ptr [rbp-4600], rax
  mov rax, [rbp-4568]
  mov qword ptr [rbp-4568], 0
  mov qword ptr [rbp-4608], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-4616], rax
  mov rax, [rbp-4600]
  mov qword ptr [rbp-4600], 0
  mov rdx, [rbp-4616]
  mov qword ptr [rdx], rax
  mov rax, [rbp-4608]
  mov qword ptr [rbp-4608], 0
  mov rdx, [rbp-4616]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-4616]
  mov qword ptr [rbp-4616], 0
  mov qword ptr [rbp-4624], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-4632], rax
  mov rdx, [rbp-4632]
  mov qword ptr [rdx], 1
  mov rax, [rbp-4624]
  mov qword ptr [rbp-4624], 0
  mov rdx, [rbp-4632]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-4632]
  mov qword ptr [rbp-4632], 0
  jmp .L296
  .L295:
  cmp qword ptr [rbp-4536], 0
  jne .L297
  .L295x:
  call rt_alloc16
  mov qword ptr [rbp-4640], rax
  mov rdx, [rbp-4640]
  mov qword ptr [rdx], 0
  mov rax, [rbp-4640]
  mov qword ptr [rbp-4640], 0
  jmp .L298
  .L297:
  call rt_trap_impossible
  .L298:
  .L296:
  jmp .L294
  .L293:
  cmp qword ptr [rbp-4456], 0
  jne .L299
  .L293x:
  call rt_alloc16
  mov qword ptr [rbp-4648], rax
  mov rdx, [rbp-4648]
  mov qword ptr [rdx], 0
  mov rax, [rbp-4648]
  mov qword ptr [rbp-4648], 0
  jmp .L300
  .L299:
  call rt_trap_impossible
  .L300:
  .L294:
  jmp .L136
  .L135:
  call rt_alloc16
  mov qword ptr [rbp-4656], rax
  mov rdx, [rbp-4656]
  mov qword ptr [rdx], 0
  mov rax, [rbp-4656]
  .L136:
  jmp .L115
  .L114:
  cmp qword ptr [rbp-56], 0
  jne .L301
  .L114x:
  call rt_alloc16
  mov qword ptr [rbp-4664], rax
  mov rdx, [rbp-4664]
  mov qword ptr [rdx], 0
  mov rax, [rbp-4664]
  mov qword ptr [rbp-4664], 0
  jmp .L302
  .L301:
  call rt_trap_impossible
  .L302:
  .L115:
  .L113:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_gv_Vuna_x46_Compiler_x46_Core_x46_Canonical_x46_decTerm
vuna_gv_Vuna_x46_Compiler_x46_Core_x46_Canonical_x46_decTerm:
  mov rdi, rsi
  mov rsi, rdx
  jmp vuna_Vuna_x46_Compiler_x46_Core_x46_Canonical_x46_decTerm
.globl vuna_gv_Vuna_x46_Compiler_x46_Core_x46_Canonical_x46_encTerm
vuna_gv_Vuna_x46_Compiler_x46_Core_x46_Canonical_x46_encTerm:
  mov rdi, rsi
  mov rsi, rdx
  jmp vuna_Vuna_x46_Compiler_x46_Core_x46_Canonical_x46_encTerm
.section .note.GNU-stack,"",@progbits
