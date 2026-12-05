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
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Core_x46_Canonical_x46_encRig
vuna_Vuna_x46_Compiler_x46_Core_x46_Canonical_x46_encRig:
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 48
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L0:
  mov rdx, [rbp-16]
  mov rax, [rdx]
  mov rbx, rax
  cmp rbx, 2
  jne .L1
  mov rdi, 2
  mov rsi, [rbp-24]
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Encoding_x46_encTag
  .L1:
  cmp rbx, 1
  jne .L3
  .L1x:
  mov rdi, 1
  mov rsi, [rbp-24]
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Encoding_x46_encTag
  .L3:
  test rbx, rbx
  jne .L5
  .L3x:
  mov rdi, 0
  mov rsi, [rbp-24]
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Encoding_x46_encTag
  .L5:
  call rt_trap_impossible
  .L6:
  .L4:
  .L2:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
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
  mov rdx, rax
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
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Encoding_x46_encStr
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
  mov rdx, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Encoding_x46_encList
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
  lea rax, [rip + vuna_static_vuna_gv_Vuna_x46_Compiler_x46_Base_x46_Encoding_x46_encInt_2]
  mov qword ptr [rbp-32], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-40], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-48], rax
  mov rdi, [rbp-32]
  mov rsi, [rbp-40]
  mov rdx, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Encoding_x46_encList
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
  mov rdx, rax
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
  mov rsi, rax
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
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Encoding_x46_lenOf
  mov qword ptr [rbp-40], rax
  mov rdi, rax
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
  mov qword ptr [rbp-80], rax
  call rt_alloc32
  mov qword ptr [rbp-88], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rdx, [rbp-88]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov rdx, [rbp-88]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-88], 0
  mov qword ptr [rbp-96], rax
  call rt_alloc32
  mov qword ptr [rbp-104], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rdx, [rbp-104]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-96]
  mov qword ptr [rbp-96], 0
  mov rdx, [rbp-104]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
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
  mov rsi, rax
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
  mov rdx, rax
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
  mov rsi, rax
  mov qword ptr [rbp-80], 0
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Canonical_x46_encBinders
  mov qword ptr [rbp-88], rax
  mov rdi, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Encoding_x46_encStr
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
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Encoding_x46_lenOf
  mov qword ptr [rbp-40], rax
  mov rdi, rax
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
  mov qword ptr [rbp-80], rax
  call rt_alloc32
  mov qword ptr [rbp-88], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rdx, [rbp-88]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov rdx, [rbp-88]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-88], 0
  mov qword ptr [rbp-96], rax
  call rt_alloc32
  mov qword ptr [rbp-104], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rdx, [rbp-104]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-96]
  mov qword ptr [rbp-96], 0
  mov rdx, [rbp-104]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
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
  mov rsi, rax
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
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 1104
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-1104], 0
  mov qword ptr [rbp-1064], 0
  mov qword ptr [rbp-776], 0
  mov qword ptr [rbp-768], 0
  mov qword ptr [rbp-696], 0
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L24:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov rbx, rax
  cmp rbx, 18
  jne .L25
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-48], rax
  mov rax, 18
  mov qword ptr [rbp-56], rax
  mov rdi, [rbp-48]
  mov rsi, [rbp-24]
  mov qword ptr [rbp-24], 0
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Encoding_x46_encInt
  mov qword ptr [rbp-64], rax
  mov rdi, [rbp-56]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Encoding_x46_encTag
  .L25:
  cmp rbx, 17
  jne .L27
  .L25x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-72], rax
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-80], rax
  mov rax, 17
  mov qword ptr [rbp-88], rax
  mov rax, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov qword ptr [rbp-96], rax
  mov rdi, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov rsi, [rbp-24]
  mov qword ptr [rbp-24], 0
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Canonical_x46_encArgs
  mov qword ptr [rbp-104], rax
  mov rdi, [rbp-96]
  mov qword ptr [rbp-96], 0
  mov rsi, rax
  mov qword ptr [rbp-104], 0
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Encoding_x46_encStr
  mov qword ptr [rbp-112], rax
  mov rdi, [rbp-88]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Encoding_x46_encTag
  .L27:
  cmp rbx, 16
  jne .L29
  .L27x:
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-120], rax
  mov rax, 16
  mov qword ptr [rbp-128], rax
  mov rdi, [rbp-120]
  mov qword ptr [rbp-120], 0
  mov rsi, [rbp-24]
  mov qword ptr [rbp-24], 0
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Encoding_x46_encStr
  mov qword ptr [rbp-136], rax
  mov rdi, [rbp-128]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Encoding_x46_encTag
  .L29:
  cmp rbx, 15
  jne .L31
  .L29x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-144], rax
  mov rdx, [rbp-32]
  mov rax, [rdx+16]
  mov qword ptr [rbp-152], rax
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+24]
  mov qword ptr [rbp-160], rax
  mov rax, 15
  mov qword ptr [rbp-168], rax
  mov rax, [rbp-144]
  mov qword ptr [rbp-144], 0
  mov qword ptr [rbp-176], rax
  mov rax, [rbp-152]
  mov qword ptr [rbp-152], 0
  mov qword ptr [rbp-184], rax
  mov rdi, [rbp-160]
  mov qword ptr [rbp-160], 0
  mov rsi, [rbp-24]
  mov qword ptr [rbp-24], 0
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Canonical_x46_encTerm
  mov qword ptr [rbp-192], rax
  mov rdi, [rbp-184]
  mov qword ptr [rbp-184], 0
  mov rsi, rax
  mov qword ptr [rbp-192], 0
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Canonical_x46_encTerm
  mov qword ptr [rbp-200], rax
  mov rdi, [rbp-176]
  mov qword ptr [rbp-176], 0
  mov rsi, rax
  mov qword ptr [rbp-200], 0
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Canonical_x46_encTerm
  mov qword ptr [rbp-208], rax
  mov rdi, [rbp-168]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Encoding_x46_encTag
  .L31:
  cmp rbx, 14
  jne .L33
  .L31x:
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-216], rax
  mov rax, 14
  mov qword ptr [rbp-224], rax
  mov rdi, [rbp-216]
  mov rsi, [rbp-24]
  mov qword ptr [rbp-24], 0
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Encoding_x46_encBool
  mov qword ptr [rbp-232], rax
  mov rdi, [rbp-224]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Encoding_x46_encTag
  .L33:
  cmp rbx, 13
  jne .L35
  .L33x:
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-240], rax
  mov rax, 13
  mov qword ptr [rbp-248], rax
  mov rdi, [rbp-240]
  mov qword ptr [rbp-240], 0
  mov rsi, [rbp-24]
  mov qword ptr [rbp-24], 0
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Encoding_x46_encStr
  mov qword ptr [rbp-256], rax
  mov rdi, [rbp-248]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Encoding_x46_encTag
  .L35:
  cmp rbx, 12
  jne .L37
  .L35x:
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-264], rax
  mov rax, 12
  mov qword ptr [rbp-272], rax
  mov rdi, [rbp-264]
  mov rsi, [rbp-24]
  mov qword ptr [rbp-24], 0
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Encoding_x46_encInt
  mov qword ptr [rbp-280], rax
  mov rdi, [rbp-272]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Encoding_x46_encTag
  .L37:
  cmp rbx, 11
  jne .L39
  .L37x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-288], rax
  mov rdx, [rbp-32]
  mov rax, [rdx+16]
  mov qword ptr [rbp-296], rax
  mov rdx, [rbp-32]
  mov rax, [rdx+24]
  mov qword ptr [rbp-304], rax
  mov rdx, [rbp-32]
  mov rax, [rdx+32]
  mov qword ptr [rbp-312], rax
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+40]
  mov qword ptr [rbp-320], rax
  mov rax, 11
  mov qword ptr [rbp-328], rax
  mov rax, [rbp-288]
  mov qword ptr [rbp-288], 0
  mov qword ptr [rbp-336], rax
  mov rax, [rbp-296]
  mov qword ptr [rbp-296], 0
  mov qword ptr [rbp-344], rax
  mov rax, [rbp-304]
  mov qword ptr [rbp-304], 0
  mov qword ptr [rbp-352], rax
  mov rax, [rbp-312]
  mov qword ptr [rbp-312], 0
  mov qword ptr [rbp-360], rax
  mov rdi, [rbp-320]
  mov qword ptr [rbp-320], 0
  mov rsi, [rbp-24]
  mov qword ptr [rbp-24], 0
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Canonical_x46_encTerm
  mov qword ptr [rbp-368], rax
  mov rdi, [rbp-360]
  mov qword ptr [rbp-360], 0
  mov rsi, rax
  mov qword ptr [rbp-368], 0
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Canonical_x46_encInts
  mov qword ptr [rbp-376], rax
  mov rdi, [rbp-352]
  mov qword ptr [rbp-352], 0
  mov rsi, rax
  mov qword ptr [rbp-376], 0
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Canonical_x46_encBinders
  mov qword ptr [rbp-384], rax
  mov rdi, [rbp-344]
  mov qword ptr [rbp-344], 0
  mov rsi, rax
  mov qword ptr [rbp-384], 0
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Encoding_x46_encStr
  mov qword ptr [rbp-392], rax
  mov rdi, [rbp-336]
  mov qword ptr [rbp-336], 0
  mov rsi, rax
  mov qword ptr [rbp-392], 0
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Canonical_x46_encTerm
  mov qword ptr [rbp-400], rax
  mov rdi, [rbp-328]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Encoding_x46_encTag
  .L39:
  cmp rbx, 10
  jne .L41
  .L39x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-408], rax
  mov rdx, [rbp-32]
  mov rax, [rdx+16]
  mov qword ptr [rbp-416], rax
  mov rdx, [rbp-32]
  mov rax, [rdx+24]
  mov qword ptr [rbp-424], rax
  mov rdx, [rbp-32]
  mov rax, [rdx+32]
  mov qword ptr [rbp-432], rax
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+40]
  mov qword ptr [rbp-440], rax
  mov rax, 10
  mov qword ptr [rbp-448], rax
  mov rax, [rbp-408]
  mov qword ptr [rbp-408], 0
  mov qword ptr [rbp-456], rax
  mov rax, [rbp-416]
  mov qword ptr [rbp-416], 0
  mov qword ptr [rbp-464], rax
  mov rax, [rbp-424]
  mov qword ptr [rbp-424], 0
  mov qword ptr [rbp-472], rax
  mov rax, [rbp-432]
  mov qword ptr [rbp-480], rax
  mov rdi, [rbp-440]
  mov rsi, [rbp-24]
  mov qword ptr [rbp-24], 0
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Encoding_x46_encInt
  mov qword ptr [rbp-488], rax
  mov rdi, [rbp-480]
  mov rsi, rax
  mov qword ptr [rbp-488], 0
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Encoding_x46_encInt
  mov qword ptr [rbp-496], rax
  mov rdi, [rbp-472]
  mov qword ptr [rbp-472], 0
  mov rsi, rax
  mov qword ptr [rbp-496], 0
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Canonical_x46_encBinders
  mov qword ptr [rbp-504], rax
  mov rdi, [rbp-464]
  mov qword ptr [rbp-464], 0
  mov rsi, rax
  mov qword ptr [rbp-504], 0
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Encoding_x46_encStr
  mov qword ptr [rbp-512], rax
  mov rdi, [rbp-456]
  mov qword ptr [rbp-456], 0
  mov rsi, rax
  mov qword ptr [rbp-512], 0
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Canonical_x46_encTerm
  mov qword ptr [rbp-520], rax
  mov rdi, [rbp-448]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Encoding_x46_encTag
  .L41:
  cmp rbx, 9
  jne .L43
  .L41x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-528], rax
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-536], rax
  mov rax, 9
  mov qword ptr [rbp-544], rax
  mov rax, [rbp-528]
  mov qword ptr [rbp-528], 0
  mov qword ptr [rbp-552], rax
  mov rdi, [rbp-536]
  mov qword ptr [rbp-536], 0
  mov rsi, [rbp-24]
  mov qword ptr [rbp-24], 0
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Canonical_x46_encAlts
  mov qword ptr [rbp-560], rax
  mov rdi, [rbp-552]
  mov qword ptr [rbp-552], 0
  mov rsi, rax
  mov qword ptr [rbp-560], 0
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Canonical_x46_encTerm
  mov qword ptr [rbp-568], rax
  mov rdi, [rbp-544]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Encoding_x46_encTag
  .L43:
  cmp rbx, 8
  jne .L45
  .L43x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-576], rax
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-584], rax
  mov rax, 8
  mov qword ptr [rbp-592], rax
  mov rax, [rbp-576]
  mov qword ptr [rbp-576], 0
  mov qword ptr [rbp-600], rax
  mov rdi, [rbp-584]
  mov qword ptr [rbp-584], 0
  mov rsi, [rbp-24]
  mov qword ptr [rbp-24], 0
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Canonical_x46_encArgs
  mov qword ptr [rbp-608], rax
  mov rdi, [rbp-600]
  mov qword ptr [rbp-600], 0
  mov rsi, rax
  mov qword ptr [rbp-608], 0
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Encoding_x46_encStr
  mov qword ptr [rbp-616], rax
  mov rdi, [rbp-592]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Encoding_x46_encTag
  .L45:
  cmp rbx, 7
  jne .L47
  .L45x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-624], rax
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-632], rax
  mov rax, 7
  mov qword ptr [rbp-640], rax
  mov rax, [rbp-624]
  mov qword ptr [rbp-624], 0
  mov qword ptr [rbp-648], rax
  mov rdi, [rbp-632]
  mov qword ptr [rbp-632], 0
  mov rsi, [rbp-24]
  mov qword ptr [rbp-24], 0
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Canonical_x46_encArgs
  mov qword ptr [rbp-656], rax
  mov rdi, [rbp-648]
  mov qword ptr [rbp-648], 0
  mov rsi, rax
  mov qword ptr [rbp-656], 0
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Encoding_x46_encStr
  mov qword ptr [rbp-664], rax
  mov rdi, [rbp-640]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Encoding_x46_encTag
  .L47:
  cmp rbx, 6
  jne .L49
  .L47x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-672], rax
  mov rdx, [rbp-32]
  mov rax, [rdx+16]
  mov qword ptr [rbp-680], rax
  mov rdx, [rbp-32]
  mov rax, [rdx+24]
  mov qword ptr [rbp-688], rax
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+32]
  mov rax, 6
  mov qword ptr [rbp-704], rax
  mov rax, [rbp-672]
  mov qword ptr [rbp-672], 0
  mov qword ptr [rbp-712], rax
  mov rax, [rbp-680]
  mov qword ptr [rbp-680], 0
  mov qword ptr [rbp-720], rax
  mov rdi, [rbp-688]
  mov qword ptr [rbp-688], 0
  mov rsi, [rbp-24]
  mov qword ptr [rbp-24], 0
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Canonical_x46_encRig
  mov qword ptr [rbp-728], rax
  mov rdi, [rbp-720]
  mov qword ptr [rbp-720], 0
  mov rsi, rax
  mov qword ptr [rbp-728], 0
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Canonical_x46_encTerm
  mov qword ptr [rbp-736], rax
  mov rdi, [rbp-712]
  mov qword ptr [rbp-712], 0
  mov rsi, rax
  mov qword ptr [rbp-736], 0
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Canonical_x46_encTerm
  mov qword ptr [rbp-744], rax
  mov rdi, [rbp-704]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Encoding_x46_encTag
  .L49:
  cmp rbx, 5
  jne .L51
  .L49x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-752], rax
  mov rdx, [rbp-32]
  mov rax, [rdx+16]
  mov qword ptr [rbp-760], rax
  mov rdx, [rbp-32]
  mov rax, [rdx+24]
  mov rdx, [rbp-32]
  mov rax, [rdx+32]
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+40]
  mov qword ptr [rbp-784], rax
  mov rax, 5
  mov qword ptr [rbp-792], rax
  mov rax, [rbp-752]
  mov qword ptr [rbp-752], 0
  mov qword ptr [rbp-800], rax
  mov rax, [rbp-760]
  mov qword ptr [rbp-760], 0
  mov qword ptr [rbp-808], rax
  mov rdi, [rbp-784]
  mov qword ptr [rbp-784], 0
  mov rsi, [rbp-24]
  mov qword ptr [rbp-24], 0
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Canonical_x46_encTerm
  mov qword ptr [rbp-816], rax
  mov rdi, [rbp-808]
  mov qword ptr [rbp-808], 0
  mov rsi, rax
  mov qword ptr [rbp-816], 0
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Canonical_x46_encRig
  mov qword ptr [rbp-824], rax
  mov rdi, [rbp-800]
  mov qword ptr [rbp-800], 0
  mov rsi, rax
  mov qword ptr [rbp-824], 0
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Encoding_x46_encStr
  mov qword ptr [rbp-832], rax
  mov rdi, [rbp-792]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Encoding_x46_encTag
  .L51:
  cmp rbx, 4
  jne .L53
  .L51x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-840], rax
  mov rdx, [rbp-32]
  mov rax, [rdx+16]
  mov qword ptr [rbp-848], rax
  mov rdx, [rbp-32]
  mov rax, [rdx+24]
  mov qword ptr [rbp-856], rax
  mov rdx, [rbp-32]
  mov rax, [rdx+32]
  mov qword ptr [rbp-864], rax
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+40]
  mov qword ptr [rbp-872], rax
  mov rax, 4
  mov qword ptr [rbp-880], rax
  mov rax, [rbp-840]
  mov qword ptr [rbp-840], 0
  mov qword ptr [rbp-888], rax
  mov rax, [rbp-848]
  mov qword ptr [rbp-896], rax
  mov rax, [rbp-856]
  mov qword ptr [rbp-856], 0
  mov qword ptr [rbp-904], rax
  mov rax, [rbp-864]
  mov qword ptr [rbp-864], 0
  mov qword ptr [rbp-912], rax
  mov rdi, [rbp-872]
  mov qword ptr [rbp-872], 0
  mov rsi, [rbp-24]
  mov qword ptr [rbp-24], 0
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Canonical_x46_encTerm
  mov qword ptr [rbp-920], rax
  mov rdi, [rbp-912]
  mov qword ptr [rbp-912], 0
  mov rsi, rax
  mov qword ptr [rbp-920], 0
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Canonical_x46_encTerm
  mov qword ptr [rbp-928], rax
  mov rdi, [rbp-904]
  mov qword ptr [rbp-904], 0
  mov rsi, rax
  mov qword ptr [rbp-928], 0
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Canonical_x46_encRig
  mov qword ptr [rbp-936], rax
  mov rdi, [rbp-896]
  mov rsi, rax
  mov qword ptr [rbp-936], 0
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Encoding_x46_encBool
  mov qword ptr [rbp-944], rax
  mov rdi, [rbp-888]
  mov qword ptr [rbp-888], 0
  mov rsi, rax
  mov qword ptr [rbp-944], 0
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Encoding_x46_encStr
  mov qword ptr [rbp-952], rax
  mov rdi, [rbp-880]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Encoding_x46_encTag
  .L53:
  cmp rbx, 3
  jne .L55
  .L53x:
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-960], rax
  mov rax, 3
  mov qword ptr [rbp-968], rax
  mov rdi, [rbp-960]
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_levelToInt
  mov qword ptr [rbp-976], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-984], rax
  mov rdi, [rbp-976]
  mov qword ptr [rbp-976], 0
  mov rsi, rax
  mov qword ptr [rbp-984], 0
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Encoding_x46_encInt
  mov qword ptr [rbp-992], rax
  mov rdi, [rbp-968]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Encoding_x46_encTag
  .L55:
  cmp rbx, 2
  jne .L57
  .L55x:
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-1000], rax
  mov rax, 2
  mov qword ptr [rbp-1008], rax
  mov rdi, [rbp-1000]
  mov qword ptr [rbp-1000], 0
  mov rsi, [rbp-24]
  mov qword ptr [rbp-24], 0
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Encoding_x46_encStr
  mov qword ptr [rbp-1016], rax
  mov rdi, [rbp-1008]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Encoding_x46_encTag
  .L57:
  cmp rbx, 1
  jne .L59
  .L57x:
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-1024], rax
  mov rax, 1
  mov qword ptr [rbp-1032], rax
  mov rdi, [rbp-1024]
  mov rsi, [rbp-24]
  mov qword ptr [rbp-24], 0
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Encoding_x46_encInt
  mov qword ptr [rbp-1040], rax
  mov rdi, [rbp-1032]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Encoding_x46_encTag
  .L59:
  test rbx, rbx
  jne .L61
  .L59x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-1048], rax
  mov rdx, [rbp-32]
  mov rax, [rdx+16]
  mov qword ptr [rbp-1056], rax
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+24]
  mov rax, 0
  mov qword ptr [rbp-1072], rax
  mov rax, [rbp-1048]
  mov qword ptr [rbp-1048], 0
  mov qword ptr [rbp-1080], rax
  mov rdi, [rbp-1056]
  mov rsi, [rbp-24]
  mov qword ptr [rbp-24], 0
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Encoding_x46_encInt
  mov qword ptr [rbp-1088], rax
  mov rdi, [rbp-1080]
  mov qword ptr [rbp-1080], 0
  mov rsi, rax
  mov qword ptr [rbp-1088], 0
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Encoding_x46_encStr
  mov qword ptr [rbp-1096], rax
  mov rdi, [rbp-1072]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Encoding_x46_encTag
  .L61:
  call rt_trap_impossible
  .L62:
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
  add rsp, 8
  pop rbx
  ret
.globl vuna_Vuna_x46_Compiler_x46_Core_x46_Canonical_x46_decRig
vuna_Vuna_x46_Compiler_x46_Core_x46_Canonical_x46_decRig:
  push rbp
  mov rbp, rsp
  sub rsp, 256
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L63:
  mov rax, [rbp-16]
  test rax, rax
  jg .L64
  call rt_alloc16
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  jmp .L65
  .L64:
  mov rdi, [rbp-16]
  mov rsi, [rbp-24]
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Encoding_x46_decTag
  mov qword ptr [rbp-48], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-56], rax
  cmp qword ptr [rbp-56], 1
  jne .L66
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
  jne .L68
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
  jmp .L69
  .L68:
  mov rax, [rbp-80]
  cmp rax, 1
  jne .L70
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
  jmp .L71
  .L70:
  mov rax, [rbp-80]
  cmp rax, 2
  jne .L72
  call rt_alloc16
  mov qword ptr [rbp-192], rax
  mov rdx, rax
  mov qword ptr [rdx], 2
  mov qword ptr [rbp-200], rdx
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
  mov qword ptr [rbp-224], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-232], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-224]
  mov rdx, [rbp-232]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L73
  .L72:
  call rt_alloc16
  mov qword ptr [rbp-240], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  .L73:
  .L71:
  .L69:
  jmp .L67
  .L66:
  cmp qword ptr [rbp-56], 0
  jne .L74
  .L66x:
  call rt_alloc16
  mov qword ptr [rbp-248], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  jmp .L75
  .L74:
  call rt_trap_impossible
  .L75:
  .L67:
  .L65:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Core_x46_Canonical_x46_decBinder
vuna_Vuna_x46_Compiler_x46_Core_x46_Canonical_x46_decBinder:
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 256
  mov qword ptr [rbp-8], 0
  mov rbx, rdi
  mov qword ptr [rbp-24], rsi
  .L76:
  test rbx, rbx
  jg .L77
  .L76x:
  call rt_alloc16
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  jmp .L78
  .L77:
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-40], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-48], rax
  mov rdi, [rbp-40]
  mov rsi, rax
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Encoding_x46_decStr
  mov qword ptr [rbp-64], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-72], rax
  cmp qword ptr [rbp-72], 1
  jne .L79
  mov rdx, [rbp-64]
  mov rax, [rdx+8]
  mov qword ptr [rbp-88], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-96], rax
  mov rdx, [rbp-88]
  mov rax, [rdx+8]
  mov qword ptr [rbp-104], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-112], rax
  mov rax, [rbp-104]
  mov qword ptr [rbp-120], rax
  mov rdi, [rbp-112]
  mov rsi, rax
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Canonical_x46_decRig
  mov qword ptr [rbp-136], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-144], rax
  cmp qword ptr [rbp-144], 1
  jne .L81
  mov rdx, [rbp-136]
  mov rax, [rdx+8]
  mov qword ptr [rbp-160], rax
  mov rdx, rax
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
  mov qword ptr [rbp-208], rdx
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
  mov qword ptr [rbp-232], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-240], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-232]
  mov rdx, [rbp-240]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L82
  .L81:
  cmp qword ptr [rbp-144], 0
  jne .L83
  .L81x:
  call rt_alloc16
  mov qword ptr [rbp-248], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  jmp .L84
  .L83:
  call rt_trap_impossible
  .L84:
  .L82:
  jmp .L80
  .L79:
  cmp qword ptr [rbp-72], 0
  jne .L85
  .L79x:
  call rt_alloc16
  mov qword ptr [rbp-256], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  jmp .L86
  .L85:
  call rt_trap_impossible
  .L86:
  .L80:
  .L78:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Vuna_x46_Compiler_x46_Core_x46_Canonical_x46_decArg
vuna_Vuna_x46_Compiler_x46_Core_x46_Canonical_x46_decArg:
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
  .L87:
  test rbx, rbx
  jg .L88
  .L87x:
  call rt_alloc16
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  mov qword ptr [rbp-32], 0
  jmp .L89
  .L88:
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-40], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-48], rax
  mov rdi, [rbp-40]
  mov rsi, rax
  mov qword ptr [rbp-48], 0
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Canonical_x46_decTerm
  mov qword ptr [rbp-64], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-72], rax
  cmp qword ptr [rbp-72], 1
  jne .L90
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
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Canonical_x46_decRig
  mov qword ptr [rbp-136], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-144], rax
  cmp qword ptr [rbp-144], 1
  jne .L92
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
  jmp .L93
  .L92:
  cmp qword ptr [rbp-144], 0
  jne .L94
  .L92x:
  call rt_alloc16
  mov qword ptr [rbp-248], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  mov qword ptr [rbp-248], 0
  jmp .L95
  .L94:
  call rt_trap_impossible
  .L95:
  .L93:
  jmp .L91
  .L90:
  cmp qword ptr [rbp-72], 0
  jne .L96
  .L90x:
  call rt_alloc16
  mov qword ptr [rbp-256], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  mov qword ptr [rbp-256], 0
  jmp .L97
  .L96:
  call rt_trap_impossible
  .L97:
  .L91:
  .L89:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Vuna_x46_Compiler_x46_Core_x46_Canonical_x46_decAlt
vuna_Vuna_x46_Compiler_x46_Core_x46_Canonical_x46_decAlt:
  push rbx
  sub rsp, 8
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
  mov qword ptr [rbp-16], 0
  mov rbx, rdi
  mov qword ptr [rbp-24], rsi
  .L98:
  test rbx, rbx
  jg .L99
  .L98x:
  call rt_alloc16
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  mov qword ptr [rbp-32], 0
  jmp .L100
  .L99:
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-40], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-48], rax
  mov rdi, [rbp-40]
  mov rsi, rax
  mov qword ptr [rbp-48], 0
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Encoding_x46_decStr
  mov qword ptr [rbp-64], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-72], rax
  cmp qword ptr [rbp-72], 1
  jne .L101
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
  lea rax, [rip + vuna_static_vuna_gv_Vuna_x46_Compiler_x46_Core_x46_Canonical_x46_decBinder_2]
  mov qword ptr [rbp-112], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-120], rax
  mov rax, [rbp-104]
  mov qword ptr [rbp-104], 0
  mov qword ptr [rbp-128], rax
  mov rdi, [rbp-112]
  mov qword ptr [rbp-112], 0
  mov rsi, [rbp-120]
  mov rdx, rax
  mov qword ptr [rbp-128], 0
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Encoding_x46_decList
  mov qword ptr [rbp-144], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-152], rax
  cmp qword ptr [rbp-152], 1
  jne .L103
  mov rdx, [rbp-144]
  mov qword ptr [rbp-144], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-168], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-176], rax
  mov rdx, [rbp-168]
  mov qword ptr [rbp-168], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-184], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-192], rax
  mov rax, [rbp-184]
  mov qword ptr [rbp-184], 0
  mov qword ptr [rbp-200], rax
  mov rdi, [rbp-192]
  mov rsi, rax
  mov qword ptr [rbp-200], 0
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Canonical_x46_decTerm
  mov qword ptr [rbp-216], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-224], rax
  cmp qword ptr [rbp-224], 1
  jne .L105
  mov rdx, [rbp-216]
  mov qword ptr [rbp-216], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-240], rax
  mov rdx, rax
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
  mov rax, rdx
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
  mov rax, rdx
  mov qword ptr [rbp-312], 0
  mov qword ptr [rbp-320], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-328], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-320]
  mov qword ptr [rbp-320], 0
  mov rdx, [rbp-328]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-328], 0
  jmp .L106
  .L105:
  cmp qword ptr [rbp-224], 0
  jne .L107
  .L105x:
  call rt_alloc16
  mov qword ptr [rbp-336], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  mov qword ptr [rbp-336], 0
  jmp .L108
  .L107:
  call rt_trap_impossible
  .L108:
  .L106:
  jmp .L104
  .L103:
  cmp qword ptr [rbp-152], 0
  jne .L109
  .L103x:
  call rt_alloc16
  mov qword ptr [rbp-344], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  mov qword ptr [rbp-344], 0
  jmp .L110
  .L109:
  call rt_trap_impossible
  .L110:
  .L104:
  jmp .L102
  .L101:
  cmp qword ptr [rbp-72], 0
  jne .L111
  .L101x:
  call rt_alloc16
  mov qword ptr [rbp-352], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  mov qword ptr [rbp-352], 0
  jmp .L112
  .L111:
  call rt_trap_impossible
  .L112:
  .L102:
  .L100:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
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
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 4816
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-4816], 0
  mov qword ptr [rbp-4704], 0
  mov qword ptr [rbp-4680], 0
  mov qword ptr [rbp-4552], 0
  mov qword ptr [rbp-4528], 0
  mov qword ptr [rbp-4472], 0
  mov qword ptr [rbp-4448], 0
  mov qword ptr [rbp-4336], 0
  mov qword ptr [rbp-4312], 0
  mov qword ptr [rbp-4168], 0
  mov qword ptr [rbp-4144], 0
  mov qword ptr [rbp-4096], 0
  mov qword ptr [rbp-4072], 0
  mov qword ptr [rbp-4024], 0
  mov qword ptr [rbp-4000], 0
  mov qword ptr [rbp-3888], 0
  mov qword ptr [rbp-3864], 0
  mov qword ptr [rbp-3752], 0
  mov qword ptr [rbp-3728], 0
  mov qword ptr [rbp-3616], 0
  mov qword ptr [rbp-3592], 0
  mov qword ptr [rbp-3416], 0
  mov qword ptr [rbp-3392], 0
  mov qword ptr [rbp-3344], 0
  mov qword ptr [rbp-3320], 0
  mov qword ptr [rbp-3264], 0
  mov qword ptr [rbp-3240], 0
  mov qword ptr [rbp-3184], 0
  mov qword ptr [rbp-3160], 0
  mov qword ptr [rbp-3112], 0
  mov qword ptr [rbp-3088], 0
  mov qword ptr [rbp-2912], 0
  mov qword ptr [rbp-2888], 0
  mov qword ptr [rbp-2840], 0
  mov qword ptr [rbp-2816], 0
  mov qword ptr [rbp-2768], 0
  mov qword ptr [rbp-2744], 0
  mov qword ptr [rbp-2688], 0
  mov qword ptr [rbp-2664], 0
  mov qword ptr [rbp-2616], 0
  mov qword ptr [rbp-2592], 0
  mov qword ptr [rbp-2464], 0
  mov qword ptr [rbp-2440], 0
  mov qword ptr [rbp-2384], 0
  mov qword ptr [rbp-2360], 0
  mov qword ptr [rbp-2232], 0
  mov qword ptr [rbp-2208], 0
  mov qword ptr [rbp-2152], 0
  mov qword ptr [rbp-2128], 0
  mov qword ptr [rbp-2000], 0
  mov qword ptr [rbp-1976], 0
  mov qword ptr [rbp-1920], 0
  mov qword ptr [rbp-1896], 0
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
  mov qword ptr [rbp-16], 0
  mov rbx, rdi
  mov qword ptr [rbp-24], rsi
  .L113:
  test rbx, rbx
  jg .L114
  .L113x:
  call rt_alloc16
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  mov qword ptr [rbp-32], 0
  jmp .L115
  .L114:
  mov rdi, rbx
  mov rsi, [rbp-24]
  mov qword ptr [rbp-24], 0
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Encoding_x46_decTag
  mov qword ptr [rbp-48], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-56], rax
  cmp qword ptr [rbp-56], 1
  jne .L116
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
  cmp rax, 18
  ja .L138
  lea r11, [rip + .L137]
  jmp qword ptr [r11+rax*8]
  .p2align 3
  .L137:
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
  .quad .L134
  .quad .L135
  .quad .L136
  .L118:
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-96], rax
  mov rax, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov qword ptr [rbp-104], rax
  mov rdi, [rbp-96]
  mov rsi, rax
  mov qword ptr [rbp-104], 0
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Encoding_x46_decStr
  mov qword ptr [rbp-120], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-128], rax
  cmp qword ptr [rbp-128], 1
  jne .L140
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
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Encoding_x46_decInt
  mov qword ptr [rbp-192], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-200], rax
  cmp qword ptr [rbp-200], 1
  jne .L142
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
  mov rax, [rip + rt_caf_Vuna_x46_Compiler_x46_Core_x46_Canonical_x46_noSpan]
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
  jmp .L143
  .L142:
  cmp qword ptr [rbp-200], 0
  jne .L144
  .L142x:
  call rt_alloc16
  mov qword ptr [rbp-312], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  mov qword ptr [rbp-312], 0
  jmp .L145
  .L144:
  call rt_trap_impossible
  .L145:
  .L143:
  jmp .L141
  .L140:
  cmp qword ptr [rbp-128], 0
  jne .L146
  .L140x:
  call rt_alloc16
  mov qword ptr [rbp-320], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  mov qword ptr [rbp-320], 0
  jmp .L147
  .L146:
  call rt_trap_impossible
  .L147:
  .L141:
  jmp .L139
  .L119:
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-328], rax
  mov rax, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov qword ptr [rbp-336], rax
  mov rdi, [rbp-328]
  mov rsi, rax
  mov qword ptr [rbp-336], 0
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Encoding_x46_decInt
  mov qword ptr [rbp-352], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-360], rax
  cmp qword ptr [rbp-360], 1
  jne .L148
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
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-408], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-400]
  mov qword ptr [rbp-400], 0
  mov rdx, [rbp-408]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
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
  jmp .L149
  .L148:
  cmp qword ptr [rbp-360], 0
  jne .L150
  .L148x:
  call rt_alloc16
  mov qword ptr [rbp-456], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  mov qword ptr [rbp-456], 0
  jmp .L151
  .L150:
  call rt_trap_impossible
  .L151:
  .L149:
  jmp .L139
  .L120:
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-464], rax
  mov rax, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov qword ptr [rbp-472], rax
  mov rdi, [rbp-464]
  mov rsi, rax
  mov qword ptr [rbp-472], 0
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Encoding_x46_decStr
  mov qword ptr [rbp-488], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-496], rax
  cmp qword ptr [rbp-496], 1
  jne .L152
  mov rdx, [rbp-488]
  mov qword ptr [rbp-488], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-512], rax
  mov rdx, rax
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
  mov rdx, rax
  mov qword ptr [rdx], 2
  mov rax, [rbp-536]
  mov qword ptr [rbp-536], 0
  mov rdx, [rbp-544]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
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
  mov rax, rdx
  mov qword ptr [rbp-568], 0
  mov qword ptr [rbp-576], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-584], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-576]
  mov qword ptr [rbp-576], 0
  mov rdx, [rbp-584]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-584], 0
  jmp .L153
  .L152:
  cmp qword ptr [rbp-496], 0
  jne .L154
  .L152x:
  call rt_alloc16
  mov qword ptr [rbp-592], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  mov qword ptr [rbp-592], 0
  jmp .L155
  .L154:
  call rt_trap_impossible
  .L155:
  .L153:
  jmp .L139
  .L121:
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-600], rax
  mov rax, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov qword ptr [rbp-608], rax
  mov rdi, [rbp-600]
  mov rsi, rax
  mov qword ptr [rbp-608], 0
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Encoding_x46_decInt
  mov qword ptr [rbp-624], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-632], rax
  cmp qword ptr [rbp-632], 1
  jne .L156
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
  mov rdi, [rbp-656]
  mov qword ptr [rbp-656], 0
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_levelOfInt
  mov qword ptr [rbp-672], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-680], rax
  mov rdx, rax
  mov qword ptr [rdx], 3
  mov rax, [rbp-672]
  mov qword ptr [rbp-672], 0
  mov rdx, [rbp-680]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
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
  mov rax, rdx
  mov qword ptr [rbp-704], 0
  mov qword ptr [rbp-712], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-720], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-712]
  mov qword ptr [rbp-712], 0
  mov rdx, [rbp-720]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-720], 0
  jmp .L157
  .L156:
  cmp qword ptr [rbp-632], 0
  jne .L158
  .L156x:
  call rt_alloc16
  mov qword ptr [rbp-728], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  mov qword ptr [rbp-728], 0
  jmp .L159
  .L158:
  call rt_trap_impossible
  .L159:
  .L157:
  jmp .L139
  .L122:
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-736], rax
  mov rax, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov qword ptr [rbp-744], rax
  mov rdi, [rbp-736]
  mov rsi, rax
  mov qword ptr [rbp-744], 0
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Encoding_x46_decStr
  mov qword ptr [rbp-760], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-768], rax
  cmp qword ptr [rbp-768], 1
  jne .L160
  mov rdx, [rbp-760]
  mov qword ptr [rbp-760], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-784], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-792], rax
  mov rdx, [rbp-784]
  mov qword ptr [rbp-784], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-800], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-808], rax
  mov rax, [rbp-800]
  mov qword ptr [rbp-800], 0
  mov qword ptr [rbp-816], rax
  mov rdi, [rbp-808]
  mov rsi, rax
  mov qword ptr [rbp-816], 0
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Encoding_x46_decBool
  mov qword ptr [rbp-832], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-840], rax
  cmp qword ptr [rbp-840], 1
  jne .L162
  mov rdx, [rbp-832]
  mov qword ptr [rbp-832], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-856], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-864], rax
  mov rdx, [rbp-856]
  mov qword ptr [rbp-856], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-872], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-880], rax
  mov rax, [rbp-872]
  mov qword ptr [rbp-872], 0
  mov qword ptr [rbp-888], rax
  mov rdi, [rbp-880]
  mov rsi, rax
  mov qword ptr [rbp-888], 0
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Canonical_x46_decRig
  mov qword ptr [rbp-904], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-912], rax
  cmp qword ptr [rbp-912], 1
  jne .L164
  mov rdx, [rbp-904]
  mov qword ptr [rbp-904], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-928], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-936], rax
  mov rdx, [rbp-928]
  mov qword ptr [rbp-928], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-944], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-952], rax
  mov rax, [rbp-944]
  mov qword ptr [rbp-944], 0
  mov qword ptr [rbp-960], rax
  mov rdi, [rbp-952]
  mov rsi, rax
  mov qword ptr [rbp-960], 0
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Canonical_x46_decTerm
  mov qword ptr [rbp-976], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-984], rax
  cmp qword ptr [rbp-984], 1
  jne .L166
  mov rdx, [rbp-976]
  mov qword ptr [rbp-976], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-1000], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-1008], rax
  mov rdx, [rbp-1000]
  mov qword ptr [rbp-1000], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-1016], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-1024], rax
  mov rax, [rbp-1016]
  mov qword ptr [rbp-1016], 0
  mov qword ptr [rbp-1032], rax
  mov rdi, [rbp-1024]
  mov rsi, rax
  mov qword ptr [rbp-1032], 0
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Canonical_x46_decTerm
  mov qword ptr [rbp-1048], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-1056], rax
  cmp qword ptr [rbp-1056], 1
  jne .L168
  mov rdx, [rbp-1048]
  mov qword ptr [rbp-1048], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-1072], rax
  mov rdx, rax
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
  mov rdx, rax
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
  mov rax, rdx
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
  jmp .L169
  .L168:
  cmp qword ptr [rbp-1056], 0
  jne .L170
  .L168x:
  call rt_alloc16
  mov qword ptr [rbp-1184], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  mov qword ptr [rbp-1184], 0
  jmp .L171
  .L170:
  call rt_trap_impossible
  .L171:
  .L169:
  jmp .L167
  .L166:
  cmp qword ptr [rbp-984], 0
  jne .L172
  .L166x:
  call rt_alloc16
  mov qword ptr [rbp-1192], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  mov qword ptr [rbp-1192], 0
  jmp .L173
  .L172:
  call rt_trap_impossible
  .L173:
  .L167:
  jmp .L165
  .L164:
  cmp qword ptr [rbp-912], 0
  jne .L174
  .L164x:
  call rt_alloc16
  mov qword ptr [rbp-1200], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  mov qword ptr [rbp-1200], 0
  jmp .L175
  .L174:
  call rt_trap_impossible
  .L175:
  .L165:
  jmp .L163
  .L162:
  cmp qword ptr [rbp-840], 0
  jne .L176
  .L162x:
  call rt_alloc16
  mov qword ptr [rbp-1208], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  mov qword ptr [rbp-1208], 0
  jmp .L177
  .L176:
  call rt_trap_impossible
  .L177:
  .L163:
  jmp .L161
  .L160:
  cmp qword ptr [rbp-768], 0
  jne .L178
  .L160x:
  call rt_alloc16
  mov qword ptr [rbp-1216], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  mov qword ptr [rbp-1216], 0
  jmp .L179
  .L178:
  call rt_trap_impossible
  .L179:
  .L161:
  jmp .L139
  .L123:
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-1224], rax
  mov rax, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov qword ptr [rbp-1232], rax
  mov rdi, [rbp-1224]
  mov rsi, rax
  mov qword ptr [rbp-1232], 0
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Encoding_x46_decStr
  mov qword ptr [rbp-1248], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-1256], rax
  cmp qword ptr [rbp-1256], 1
  jne .L180
  mov rdx, [rbp-1248]
  mov qword ptr [rbp-1248], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-1272], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-1280], rax
  mov rdx, [rbp-1272]
  mov qword ptr [rbp-1272], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-1288], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-1296], rax
  mov rax, [rbp-1288]
  mov qword ptr [rbp-1288], 0
  mov qword ptr [rbp-1304], rax
  mov rdi, [rbp-1296]
  mov rsi, rax
  mov qword ptr [rbp-1304], 0
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Canonical_x46_decRig
  mov qword ptr [rbp-1320], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-1328], rax
  cmp qword ptr [rbp-1328], 1
  jne .L182
  mov rdx, [rbp-1320]
  mov qword ptr [rbp-1320], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-1344], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-1352], rax
  mov rdx, [rbp-1344]
  mov qword ptr [rbp-1344], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-1360], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-1368], rax
  mov rax, [rbp-1360]
  mov qword ptr [rbp-1360], 0
  mov qword ptr [rbp-1376], rax
  mov rdi, [rbp-1368]
  mov rsi, rax
  mov qword ptr [rbp-1376], 0
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Canonical_x46_decTerm
  mov qword ptr [rbp-1392], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-1400], rax
  cmp qword ptr [rbp-1400], 1
  jne .L184
  mov rdx, [rbp-1392]
  mov qword ptr [rbp-1392], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-1416], rax
  mov rdx, rax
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
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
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
  mov rdx, rax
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
  mov rax, rdx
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
  mov rax, rdx
  mov qword ptr [rbp-1512], 0
  mov qword ptr [rbp-1520], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1528], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1520]
  mov qword ptr [rbp-1520], 0
  mov rdx, [rbp-1528]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-1528], 0
  jmp .L185
  .L184:
  cmp qword ptr [rbp-1400], 0
  jne .L186
  .L184x:
  call rt_alloc16
  mov qword ptr [rbp-1536], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  mov qword ptr [rbp-1536], 0
  jmp .L187
  .L186:
  call rt_trap_impossible
  .L187:
  .L185:
  jmp .L183
  .L182:
  cmp qword ptr [rbp-1328], 0
  jne .L188
  .L182x:
  call rt_alloc16
  mov qword ptr [rbp-1544], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  mov qword ptr [rbp-1544], 0
  jmp .L189
  .L188:
  call rt_trap_impossible
  .L189:
  .L183:
  jmp .L181
  .L180:
  cmp qword ptr [rbp-1256], 0
  jne .L190
  .L180x:
  call rt_alloc16
  mov qword ptr [rbp-1552], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  mov qword ptr [rbp-1552], 0
  jmp .L191
  .L190:
  call rt_trap_impossible
  .L191:
  .L181:
  jmp .L139
  .L124:
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-1560], rax
  mov rax, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov qword ptr [rbp-1568], rax
  mov rdi, [rbp-1560]
  mov rsi, rax
  mov qword ptr [rbp-1568], 0
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Canonical_x46_decTerm
  mov qword ptr [rbp-1584], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-1592], rax
  cmp qword ptr [rbp-1592], 1
  jne .L192
  mov rdx, [rbp-1584]
  mov qword ptr [rbp-1584], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-1608], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-1616], rax
  mov rdx, [rbp-1608]
  mov qword ptr [rbp-1608], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-1624], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-1632], rax
  mov rax, [rbp-1624]
  mov qword ptr [rbp-1624], 0
  mov qword ptr [rbp-1640], rax
  mov rdi, [rbp-1632]
  mov rsi, rax
  mov qword ptr [rbp-1640], 0
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Canonical_x46_decTerm
  mov qword ptr [rbp-1656], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-1664], rax
  cmp qword ptr [rbp-1664], 1
  jne .L194
  mov rdx, [rbp-1656]
  mov qword ptr [rbp-1656], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-1680], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-1688], rax
  mov rdx, [rbp-1680]
  mov qword ptr [rbp-1680], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-1696], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-1704], rax
  mov rax, [rbp-1696]
  mov qword ptr [rbp-1696], 0
  mov qword ptr [rbp-1712], rax
  mov rdi, [rbp-1704]
  mov rsi, rax
  mov qword ptr [rbp-1712], 0
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Canonical_x46_decRig
  mov qword ptr [rbp-1728], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-1736], rax
  cmp qword ptr [rbp-1736], 1
  jne .L196
  mov rdx, [rbp-1728]
  mov qword ptr [rbp-1728], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-1752], rax
  mov rdx, rax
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
  mov rax, [rip + rt_caf_Vuna_x46_Compiler_x46_Core_x46_Canonical_x46_noSpan]
  mov qword ptr [rbp-1800], rax
  mov rdi, 40
  call rt_alloc_fast
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-1808], rax
  mov rdx, rax
  mov qword ptr [rdx], 6
  mov rax, [rbp-1776]
  mov qword ptr [rbp-1776], 0
  mov rdx, [rbp-1808]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1784]
  mov qword ptr [rbp-1784], 0
  mov rdx, [rbp-1808]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-1792]
  mov qword ptr [rbp-1792], 0
  mov rdx, [rbp-1808]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-1800]
  mov qword ptr [rbp-1800], 0
  mov rdx, [rbp-1808]
  mov qword ptr [rdx+32], rax
  mov rax, rdx
  mov qword ptr [rbp-1808], 0
  mov qword ptr [rbp-1816], rax
  mov rax, [rbp-1768]
  mov qword ptr [rbp-1768], 0
  mov qword ptr [rbp-1824], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1832], rax
  mov rax, [rbp-1816]
  mov qword ptr [rbp-1816], 0
  mov rdx, [rbp-1832]
  mov qword ptr [rdx], rax
  mov rax, [rbp-1824]
  mov qword ptr [rbp-1824], 0
  mov rdx, [rbp-1832]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-1832], 0
  mov qword ptr [rbp-1840], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1848], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1840]
  mov qword ptr [rbp-1840], 0
  mov rdx, [rbp-1848]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-1848], 0
  jmp .L197
  .L196:
  cmp qword ptr [rbp-1736], 0
  jne .L198
  .L196x:
  call rt_alloc16
  mov qword ptr [rbp-1856], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  mov qword ptr [rbp-1856], 0
  jmp .L199
  .L198:
  call rt_trap_impossible
  .L199:
  .L197:
  jmp .L195
  .L194:
  cmp qword ptr [rbp-1664], 0
  jne .L200
  .L194x:
  call rt_alloc16
  mov qword ptr [rbp-1864], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  mov qword ptr [rbp-1864], 0
  jmp .L201
  .L200:
  call rt_trap_impossible
  .L201:
  .L195:
  jmp .L193
  .L192:
  cmp qword ptr [rbp-1592], 0
  jne .L202
  .L192x:
  call rt_alloc16
  mov qword ptr [rbp-1872], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  mov qword ptr [rbp-1872], 0
  jmp .L203
  .L202:
  call rt_trap_impossible
  .L203:
  .L193:
  jmp .L139
  .L125:
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-1880], rax
  mov rax, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov qword ptr [rbp-1888], rax
  mov rdi, [rbp-1880]
  mov rsi, rax
  mov qword ptr [rbp-1888], 0
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Encoding_x46_decStr
  mov qword ptr [rbp-1904], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-1912], rax
  cmp qword ptr [rbp-1912], 1
  jne .L204
  mov rdx, [rbp-1904]
  mov qword ptr [rbp-1904], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-1928], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-1936], rax
  mov rdx, [rbp-1928]
  mov qword ptr [rbp-1928], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-1944], rax
  lea rax, [rip + vuna_static_vuna_gv_Vuna_x46_Compiler_x46_Core_x46_Canonical_x46_decArg_2]
  mov qword ptr [rbp-1952], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-1960], rax
  mov rax, [rbp-1944]
  mov qword ptr [rbp-1944], 0
  mov qword ptr [rbp-1968], rax
  mov rdi, [rbp-1952]
  mov qword ptr [rbp-1952], 0
  mov rsi, [rbp-1960]
  mov rdx, rax
  mov qword ptr [rbp-1968], 0
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Encoding_x46_decList
  mov qword ptr [rbp-1984], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-1992], rax
  cmp qword ptr [rbp-1992], 1
  jne .L206
  mov rdx, [rbp-1984]
  mov qword ptr [rbp-1984], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-2008], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-2016], rax
  mov rdx, [rbp-2008]
  mov qword ptr [rbp-2008], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-2024], rax
  mov rax, [rbp-1936]
  mov qword ptr [rbp-1936], 0
  mov qword ptr [rbp-2032], rax
  mov rax, [rbp-2016]
  mov qword ptr [rbp-2016], 0
  mov qword ptr [rbp-2040], rax
  call rt_alloc32
  mov qword ptr [rbp-2048], rax
  mov rdx, rax
  mov qword ptr [rdx], 7
  mov rax, [rbp-2032]
  mov qword ptr [rbp-2032], 0
  mov rdx, [rbp-2048]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-2040]
  mov qword ptr [rbp-2040], 0
  mov rdx, [rbp-2048]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-2048], 0
  mov qword ptr [rbp-2056], rax
  mov rax, [rbp-2024]
  mov qword ptr [rbp-2024], 0
  mov qword ptr [rbp-2064], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-2072], rax
  mov rax, [rbp-2056]
  mov qword ptr [rbp-2056], 0
  mov rdx, [rbp-2072]
  mov qword ptr [rdx], rax
  mov rax, [rbp-2064]
  mov qword ptr [rbp-2064], 0
  mov rdx, [rbp-2072]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-2072], 0
  mov qword ptr [rbp-2080], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-2088], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-2080]
  mov qword ptr [rbp-2080], 0
  mov rdx, [rbp-2088]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-2088], 0
  jmp .L207
  .L206:
  cmp qword ptr [rbp-1992], 0
  jne .L208
  .L206x:
  call rt_alloc16
  mov qword ptr [rbp-2096], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  mov qword ptr [rbp-2096], 0
  jmp .L209
  .L208:
  call rt_trap_impossible
  .L209:
  .L207:
  jmp .L205
  .L204:
  cmp qword ptr [rbp-1912], 0
  jne .L210
  .L204x:
  call rt_alloc16
  mov qword ptr [rbp-2104], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  mov qword ptr [rbp-2104], 0
  jmp .L211
  .L210:
  call rt_trap_impossible
  .L211:
  .L205:
  jmp .L139
  .L126:
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-2112], rax
  mov rax, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov qword ptr [rbp-2120], rax
  mov rdi, [rbp-2112]
  mov rsi, rax
  mov qword ptr [rbp-2120], 0
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Encoding_x46_decStr
  mov qword ptr [rbp-2136], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-2144], rax
  cmp qword ptr [rbp-2144], 1
  jne .L212
  mov rdx, [rbp-2136]
  mov qword ptr [rbp-2136], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-2160], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-2168], rax
  mov rdx, [rbp-2160]
  mov qword ptr [rbp-2160], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-2176], rax
  lea rax, [rip + vuna_static_vuna_gv_Vuna_x46_Compiler_x46_Core_x46_Canonical_x46_decArg_2]
  mov qword ptr [rbp-2184], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-2192], rax
  mov rax, [rbp-2176]
  mov qword ptr [rbp-2176], 0
  mov qword ptr [rbp-2200], rax
  mov rdi, [rbp-2184]
  mov qword ptr [rbp-2184], 0
  mov rsi, [rbp-2192]
  mov rdx, rax
  mov qword ptr [rbp-2200], 0
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Encoding_x46_decList
  mov qword ptr [rbp-2216], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-2224], rax
  cmp qword ptr [rbp-2224], 1
  jne .L214
  mov rdx, [rbp-2216]
  mov qword ptr [rbp-2216], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-2240], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-2248], rax
  mov rdx, [rbp-2240]
  mov qword ptr [rbp-2240], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-2256], rax
  mov rax, [rbp-2168]
  mov qword ptr [rbp-2168], 0
  mov qword ptr [rbp-2264], rax
  mov rax, [rbp-2248]
  mov qword ptr [rbp-2248], 0
  mov qword ptr [rbp-2272], rax
  call rt_alloc32
  mov qword ptr [rbp-2280], rax
  mov rdx, rax
  mov qword ptr [rdx], 8
  mov rax, [rbp-2264]
  mov qword ptr [rbp-2264], 0
  mov rdx, [rbp-2280]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-2272]
  mov qword ptr [rbp-2272], 0
  mov rdx, [rbp-2280]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-2280], 0
  mov qword ptr [rbp-2288], rax
  mov rax, [rbp-2256]
  mov qword ptr [rbp-2256], 0
  mov qword ptr [rbp-2296], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-2304], rax
  mov rax, [rbp-2288]
  mov qword ptr [rbp-2288], 0
  mov rdx, [rbp-2304]
  mov qword ptr [rdx], rax
  mov rax, [rbp-2296]
  mov qword ptr [rbp-2296], 0
  mov rdx, [rbp-2304]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-2304], 0
  mov qword ptr [rbp-2312], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-2320], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-2312]
  mov qword ptr [rbp-2312], 0
  mov rdx, [rbp-2320]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-2320], 0
  jmp .L215
  .L214:
  cmp qword ptr [rbp-2224], 0
  jne .L216
  .L214x:
  call rt_alloc16
  mov qword ptr [rbp-2328], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  mov qword ptr [rbp-2328], 0
  jmp .L217
  .L216:
  call rt_trap_impossible
  .L217:
  .L215:
  jmp .L213
  .L212:
  cmp qword ptr [rbp-2144], 0
  jne .L218
  .L212x:
  call rt_alloc16
  mov qword ptr [rbp-2336], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  mov qword ptr [rbp-2336], 0
  jmp .L219
  .L218:
  call rt_trap_impossible
  .L219:
  .L213:
  jmp .L139
  .L127:
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-2344], rax
  mov rax, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov qword ptr [rbp-2352], rax
  mov rdi, [rbp-2344]
  mov rsi, rax
  mov qword ptr [rbp-2352], 0
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Canonical_x46_decTerm
  mov qword ptr [rbp-2368], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-2376], rax
  cmp qword ptr [rbp-2376], 1
  jne .L220
  mov rdx, [rbp-2368]
  mov qword ptr [rbp-2368], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-2392], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-2400], rax
  mov rdx, [rbp-2392]
  mov qword ptr [rbp-2392], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-2408], rax
  lea rax, [rip + vuna_static_vuna_gv_Vuna_x46_Compiler_x46_Core_x46_Canonical_x46_decAlt_2]
  mov qword ptr [rbp-2416], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-2424], rax
  mov rax, [rbp-2408]
  mov qword ptr [rbp-2408], 0
  mov qword ptr [rbp-2432], rax
  mov rdi, [rbp-2416]
  mov qword ptr [rbp-2416], 0
  mov rsi, [rbp-2424]
  mov rdx, rax
  mov qword ptr [rbp-2432], 0
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Encoding_x46_decList
  mov qword ptr [rbp-2448], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-2456], rax
  cmp qword ptr [rbp-2456], 1
  jne .L222
  mov rdx, [rbp-2448]
  mov qword ptr [rbp-2448], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-2472], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-2480], rax
  mov rdx, [rbp-2472]
  mov qword ptr [rbp-2472], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-2488], rax
  mov rax, [rbp-2400]
  mov qword ptr [rbp-2400], 0
  mov qword ptr [rbp-2496], rax
  mov rax, [rbp-2480]
  mov qword ptr [rbp-2480], 0
  mov qword ptr [rbp-2504], rax
  call rt_alloc32
  mov qword ptr [rbp-2512], rax
  mov rdx, rax
  mov qword ptr [rdx], 9
  mov rax, [rbp-2496]
  mov qword ptr [rbp-2496], 0
  mov rdx, [rbp-2512]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-2504]
  mov qword ptr [rbp-2504], 0
  mov rdx, [rbp-2512]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-2512], 0
  mov qword ptr [rbp-2520], rax
  mov rax, [rbp-2488]
  mov qword ptr [rbp-2488], 0
  mov qword ptr [rbp-2528], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-2536], rax
  mov rax, [rbp-2520]
  mov qword ptr [rbp-2520], 0
  mov rdx, [rbp-2536]
  mov qword ptr [rdx], rax
  mov rax, [rbp-2528]
  mov qword ptr [rbp-2528], 0
  mov rdx, [rbp-2536]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-2536], 0
  mov qword ptr [rbp-2544], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-2552], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-2544]
  mov qword ptr [rbp-2544], 0
  mov rdx, [rbp-2552]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-2552], 0
  jmp .L223
  .L222:
  cmp qword ptr [rbp-2456], 0
  jne .L224
  .L222x:
  call rt_alloc16
  mov qword ptr [rbp-2560], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  mov qword ptr [rbp-2560], 0
  jmp .L225
  .L224:
  call rt_trap_impossible
  .L225:
  .L223:
  jmp .L221
  .L220:
  cmp qword ptr [rbp-2376], 0
  jne .L226
  .L220x:
  call rt_alloc16
  mov qword ptr [rbp-2568], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  mov qword ptr [rbp-2568], 0
  jmp .L227
  .L226:
  call rt_trap_impossible
  .L227:
  .L221:
  jmp .L139
  .L128:
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-2576], rax
  mov rax, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov qword ptr [rbp-2584], rax
  mov rdi, [rbp-2576]
  mov rsi, rax
  mov qword ptr [rbp-2584], 0
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Canonical_x46_decTerm
  mov qword ptr [rbp-2600], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-2608], rax
  cmp qword ptr [rbp-2608], 1
  jne .L228
  mov rdx, [rbp-2600]
  mov qword ptr [rbp-2600], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-2624], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-2632], rax
  mov rdx, [rbp-2624]
  mov qword ptr [rbp-2624], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-2640], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-2648], rax
  mov rax, [rbp-2640]
  mov qword ptr [rbp-2640], 0
  mov qword ptr [rbp-2656], rax
  mov rdi, [rbp-2648]
  mov rsi, rax
  mov qword ptr [rbp-2656], 0
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Encoding_x46_decStr
  mov qword ptr [rbp-2672], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-2680], rax
  cmp qword ptr [rbp-2680], 1
  jne .L230
  mov rdx, [rbp-2672]
  mov qword ptr [rbp-2672], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-2696], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-2704], rax
  mov rdx, [rbp-2696]
  mov qword ptr [rbp-2696], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-2712], rax
  lea rax, [rip + vuna_static_vuna_gv_Vuna_x46_Compiler_x46_Core_x46_Canonical_x46_decBinder_2]
  mov qword ptr [rbp-2720], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-2728], rax
  mov rax, [rbp-2712]
  mov qword ptr [rbp-2712], 0
  mov qword ptr [rbp-2736], rax
  mov rdi, [rbp-2720]
  mov qword ptr [rbp-2720], 0
  mov rsi, [rbp-2728]
  mov rdx, rax
  mov qword ptr [rbp-2736], 0
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Encoding_x46_decList
  mov qword ptr [rbp-2752], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-2760], rax
  cmp qword ptr [rbp-2760], 1
  jne .L232
  mov rdx, [rbp-2752]
  mov qword ptr [rbp-2752], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-2776], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-2784], rax
  mov rdx, [rbp-2776]
  mov qword ptr [rbp-2776], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-2792], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-2800], rax
  mov rax, [rbp-2792]
  mov qword ptr [rbp-2792], 0
  mov qword ptr [rbp-2808], rax
  mov rdi, [rbp-2800]
  mov rsi, rax
  mov qword ptr [rbp-2808], 0
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Encoding_x46_decInt
  mov qword ptr [rbp-2824], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-2832], rax
  cmp qword ptr [rbp-2832], 1
  jne .L234
  mov rdx, [rbp-2824]
  mov qword ptr [rbp-2824], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-2848], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-2856], rax
  mov rdx, [rbp-2848]
  mov qword ptr [rbp-2848], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-2864], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-2872], rax
  mov rax, [rbp-2864]
  mov qword ptr [rbp-2864], 0
  mov qword ptr [rbp-2880], rax
  mov rdi, [rbp-2872]
  mov rsi, rax
  mov qword ptr [rbp-2880], 0
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Encoding_x46_decInt
  mov qword ptr [rbp-2896], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-2904], rax
  cmp qword ptr [rbp-2904], 1
  jne .L236
  mov rdx, [rbp-2896]
  mov qword ptr [rbp-2896], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-2920], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-2928], rax
  mov rdx, [rbp-2920]
  mov qword ptr [rbp-2920], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-2936], rax
  mov rax, [rbp-2632]
  mov qword ptr [rbp-2632], 0
  mov qword ptr [rbp-2944], rax
  mov rax, [rbp-2704]
  mov qword ptr [rbp-2704], 0
  mov qword ptr [rbp-2952], rax
  mov rax, [rbp-2784]
  mov qword ptr [rbp-2784], 0
  mov qword ptr [rbp-2960], rax
  mov rax, [rbp-2856]
  mov qword ptr [rbp-2856], 0
  mov qword ptr [rbp-2968], rax
  mov rax, [rbp-2928]
  mov qword ptr [rbp-2928], 0
  mov qword ptr [rbp-2976], rax
  mov rdi, 48
  call rt_alloc_fast
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-2984], rax
  mov rdx, rax
  mov qword ptr [rdx], 10
  mov rax, [rbp-2944]
  mov qword ptr [rbp-2944], 0
  mov rdx, [rbp-2984]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-2952]
  mov qword ptr [rbp-2952], 0
  mov rdx, [rbp-2984]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-2960]
  mov qword ptr [rbp-2960], 0
  mov rdx, [rbp-2984]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-2968]
  mov qword ptr [rbp-2968], 0
  mov rdx, [rbp-2984]
  mov qword ptr [rdx+32], rax
  mov rax, [rbp-2976]
  mov qword ptr [rbp-2976], 0
  mov rdx, [rbp-2984]
  mov qword ptr [rdx+40], rax
  mov rax, rdx
  mov qword ptr [rbp-2984], 0
  mov qword ptr [rbp-2992], rax
  mov rax, [rbp-2936]
  mov qword ptr [rbp-2936], 0
  mov qword ptr [rbp-3000], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-3008], rax
  mov rax, [rbp-2992]
  mov qword ptr [rbp-2992], 0
  mov rdx, [rbp-3008]
  mov qword ptr [rdx], rax
  mov rax, [rbp-3000]
  mov qword ptr [rbp-3000], 0
  mov rdx, [rbp-3008]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-3008], 0
  mov qword ptr [rbp-3016], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-3024], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-3016]
  mov qword ptr [rbp-3016], 0
  mov rdx, [rbp-3024]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-3024], 0
  jmp .L237
  .L236:
  cmp qword ptr [rbp-2904], 0
  jne .L238
  .L236x:
  call rt_alloc16
  mov qword ptr [rbp-3032], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  mov qword ptr [rbp-3032], 0
  jmp .L239
  .L238:
  call rt_trap_impossible
  .L239:
  .L237:
  jmp .L235
  .L234:
  cmp qword ptr [rbp-2832], 0
  jne .L240
  .L234x:
  call rt_alloc16
  mov qword ptr [rbp-3040], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  mov qword ptr [rbp-3040], 0
  jmp .L241
  .L240:
  call rt_trap_impossible
  .L241:
  .L235:
  jmp .L233
  .L232:
  cmp qword ptr [rbp-2760], 0
  jne .L242
  .L232x:
  call rt_alloc16
  mov qword ptr [rbp-3048], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  mov qword ptr [rbp-3048], 0
  jmp .L243
  .L242:
  call rt_trap_impossible
  .L243:
  .L233:
  jmp .L231
  .L230:
  cmp qword ptr [rbp-2680], 0
  jne .L244
  .L230x:
  call rt_alloc16
  mov qword ptr [rbp-3056], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  mov qword ptr [rbp-3056], 0
  jmp .L245
  .L244:
  call rt_trap_impossible
  .L245:
  .L231:
  jmp .L229
  .L228:
  cmp qword ptr [rbp-2608], 0
  jne .L246
  .L228x:
  call rt_alloc16
  mov qword ptr [rbp-3064], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  mov qword ptr [rbp-3064], 0
  jmp .L247
  .L246:
  call rt_trap_impossible
  .L247:
  .L229:
  jmp .L139
  .L129:
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-3072], rax
  mov rax, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov qword ptr [rbp-3080], rax
  mov rdi, [rbp-3072]
  mov rsi, rax
  mov qword ptr [rbp-3080], 0
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Canonical_x46_decTerm
  mov qword ptr [rbp-3096], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-3104], rax
  cmp qword ptr [rbp-3104], 1
  jne .L248
  mov rdx, [rbp-3096]
  mov qword ptr [rbp-3096], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-3120], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-3128], rax
  mov rdx, [rbp-3120]
  mov qword ptr [rbp-3120], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-3136], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-3144], rax
  mov rax, [rbp-3136]
  mov qword ptr [rbp-3136], 0
  mov qword ptr [rbp-3152], rax
  mov rdi, [rbp-3144]
  mov rsi, rax
  mov qword ptr [rbp-3152], 0
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Encoding_x46_decStr
  mov qword ptr [rbp-3168], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-3176], rax
  cmp qword ptr [rbp-3176], 1
  jne .L250
  mov rdx, [rbp-3168]
  mov qword ptr [rbp-3168], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-3192], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-3200], rax
  mov rdx, [rbp-3192]
  mov qword ptr [rbp-3192], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-3208], rax
  lea rax, [rip + vuna_static_vuna_gv_Vuna_x46_Compiler_x46_Core_x46_Canonical_x46_decBinder_2]
  mov qword ptr [rbp-3216], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-3224], rax
  mov rax, [rbp-3208]
  mov qword ptr [rbp-3208], 0
  mov qword ptr [rbp-3232], rax
  mov rdi, [rbp-3216]
  mov qword ptr [rbp-3216], 0
  mov rsi, [rbp-3224]
  mov rdx, rax
  mov qword ptr [rbp-3232], 0
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Encoding_x46_decList
  mov qword ptr [rbp-3248], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-3256], rax
  cmp qword ptr [rbp-3256], 1
  jne .L252
  mov rdx, [rbp-3248]
  mov qword ptr [rbp-3248], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-3272], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-3280], rax
  mov rdx, [rbp-3272]
  mov qword ptr [rbp-3272], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-3288], rax
  lea rax, [rip + vuna_static_vuna_gv_Vuna_x46_Compiler_x46_Base_x46_Encoding_x46_decInt_2]
  mov qword ptr [rbp-3296], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-3304], rax
  mov rax, [rbp-3288]
  mov qword ptr [rbp-3288], 0
  mov qword ptr [rbp-3312], rax
  mov rdi, [rbp-3296]
  mov qword ptr [rbp-3296], 0
  mov rsi, [rbp-3304]
  mov rdx, rax
  mov qword ptr [rbp-3312], 0
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Encoding_x46_decList
  mov qword ptr [rbp-3328], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-3336], rax
  cmp qword ptr [rbp-3336], 1
  jne .L254
  mov rdx, [rbp-3328]
  mov qword ptr [rbp-3328], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-3352], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-3360], rax
  mov rdx, [rbp-3352]
  mov qword ptr [rbp-3352], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-3368], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-3376], rax
  mov rax, [rbp-3368]
  mov qword ptr [rbp-3368], 0
  mov qword ptr [rbp-3384], rax
  mov rdi, [rbp-3376]
  mov rsi, rax
  mov qword ptr [rbp-3384], 0
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Canonical_x46_decTerm
  mov qword ptr [rbp-3400], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-3408], rax
  cmp qword ptr [rbp-3408], 1
  jne .L256
  mov rdx, [rbp-3400]
  mov qword ptr [rbp-3400], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-3424], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-3432], rax
  mov rdx, [rbp-3424]
  mov qword ptr [rbp-3424], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-3440], rax
  mov rax, [rbp-3128]
  mov qword ptr [rbp-3128], 0
  mov qword ptr [rbp-3448], rax
  mov rax, [rbp-3200]
  mov qword ptr [rbp-3200], 0
  mov qword ptr [rbp-3456], rax
  mov rax, [rbp-3280]
  mov qword ptr [rbp-3280], 0
  mov qword ptr [rbp-3464], rax
  mov rax, [rbp-3360]
  mov qword ptr [rbp-3360], 0
  mov qword ptr [rbp-3472], rax
  mov rax, [rbp-3432]
  mov qword ptr [rbp-3432], 0
  mov qword ptr [rbp-3480], rax
  mov rdi, 48
  call rt_alloc_fast
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-3488], rax
  mov rdx, rax
  mov qword ptr [rdx], 11
  mov rax, [rbp-3448]
  mov qword ptr [rbp-3448], 0
  mov rdx, [rbp-3488]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-3456]
  mov qword ptr [rbp-3456], 0
  mov rdx, [rbp-3488]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-3464]
  mov qword ptr [rbp-3464], 0
  mov rdx, [rbp-3488]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-3472]
  mov qword ptr [rbp-3472], 0
  mov rdx, [rbp-3488]
  mov qword ptr [rdx+32], rax
  mov rax, [rbp-3480]
  mov qword ptr [rbp-3480], 0
  mov rdx, [rbp-3488]
  mov qword ptr [rdx+40], rax
  mov rax, rdx
  mov qword ptr [rbp-3488], 0
  mov qword ptr [rbp-3496], rax
  mov rax, [rbp-3440]
  mov qword ptr [rbp-3440], 0
  mov qword ptr [rbp-3504], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-3512], rax
  mov rax, [rbp-3496]
  mov qword ptr [rbp-3496], 0
  mov rdx, [rbp-3512]
  mov qword ptr [rdx], rax
  mov rax, [rbp-3504]
  mov qword ptr [rbp-3504], 0
  mov rdx, [rbp-3512]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-3512], 0
  mov qword ptr [rbp-3520], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-3528], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-3520]
  mov qword ptr [rbp-3520], 0
  mov rdx, [rbp-3528]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-3528], 0
  jmp .L257
  .L256:
  cmp qword ptr [rbp-3408], 0
  jne .L258
  .L256x:
  call rt_alloc16
  mov qword ptr [rbp-3536], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  mov qword ptr [rbp-3536], 0
  jmp .L259
  .L258:
  call rt_trap_impossible
  .L259:
  .L257:
  jmp .L255
  .L254:
  cmp qword ptr [rbp-3336], 0
  jne .L260
  .L254x:
  call rt_alloc16
  mov qword ptr [rbp-3544], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  mov qword ptr [rbp-3544], 0
  jmp .L261
  .L260:
  call rt_trap_impossible
  .L261:
  .L255:
  jmp .L253
  .L252:
  cmp qword ptr [rbp-3256], 0
  jne .L262
  .L252x:
  call rt_alloc16
  mov qword ptr [rbp-3552], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  mov qword ptr [rbp-3552], 0
  jmp .L263
  .L262:
  call rt_trap_impossible
  .L263:
  .L253:
  jmp .L251
  .L250:
  cmp qword ptr [rbp-3176], 0
  jne .L264
  .L250x:
  call rt_alloc16
  mov qword ptr [rbp-3560], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  mov qword ptr [rbp-3560], 0
  jmp .L265
  .L264:
  call rt_trap_impossible
  .L265:
  .L251:
  jmp .L249
  .L248:
  cmp qword ptr [rbp-3104], 0
  jne .L266
  .L248x:
  call rt_alloc16
  mov qword ptr [rbp-3568], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  mov qword ptr [rbp-3568], 0
  jmp .L267
  .L266:
  call rt_trap_impossible
  .L267:
  .L249:
  jmp .L139
  .L130:
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-3576], rax
  mov rax, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov qword ptr [rbp-3584], rax
  mov rdi, [rbp-3576]
  mov rsi, rax
  mov qword ptr [rbp-3584], 0
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Encoding_x46_decInt
  mov qword ptr [rbp-3600], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-3608], rax
  cmp qword ptr [rbp-3608], 1
  jne .L268
  mov rdx, [rbp-3600]
  mov qword ptr [rbp-3600], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-3624], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-3632], rax
  mov rdx, [rbp-3624]
  mov qword ptr [rbp-3624], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-3640], rax
  mov rax, [rbp-3632]
  mov qword ptr [rbp-3632], 0
  mov qword ptr [rbp-3648], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-3656], rax
  mov rdx, rax
  mov qword ptr [rdx], 12
  mov rax, [rbp-3648]
  mov qword ptr [rbp-3648], 0
  mov rdx, [rbp-3656]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-3656], 0
  mov qword ptr [rbp-3664], rax
  mov rax, [rbp-3640]
  mov qword ptr [rbp-3640], 0
  mov qword ptr [rbp-3672], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-3680], rax
  mov rax, [rbp-3664]
  mov qword ptr [rbp-3664], 0
  mov rdx, [rbp-3680]
  mov qword ptr [rdx], rax
  mov rax, [rbp-3672]
  mov qword ptr [rbp-3672], 0
  mov rdx, [rbp-3680]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-3680], 0
  mov qword ptr [rbp-3688], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-3696], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-3688]
  mov qword ptr [rbp-3688], 0
  mov rdx, [rbp-3696]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-3696], 0
  jmp .L269
  .L268:
  cmp qword ptr [rbp-3608], 0
  jne .L270
  .L268x:
  call rt_alloc16
  mov qword ptr [rbp-3704], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  mov qword ptr [rbp-3704], 0
  jmp .L271
  .L270:
  call rt_trap_impossible
  .L271:
  .L269:
  jmp .L139
  .L131:
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-3712], rax
  mov rax, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov qword ptr [rbp-3720], rax
  mov rdi, [rbp-3712]
  mov rsi, rax
  mov qword ptr [rbp-3720], 0
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Encoding_x46_decStr
  mov qword ptr [rbp-3736], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-3744], rax
  cmp qword ptr [rbp-3744], 1
  jne .L272
  mov rdx, [rbp-3736]
  mov qword ptr [rbp-3736], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-3760], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-3768], rax
  mov rdx, [rbp-3760]
  mov qword ptr [rbp-3760], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-3776], rax
  mov rax, [rbp-3768]
  mov qword ptr [rbp-3768], 0
  mov qword ptr [rbp-3784], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-3792], rax
  mov rdx, rax
  mov qword ptr [rdx], 13
  mov rax, [rbp-3784]
  mov qword ptr [rbp-3784], 0
  mov rdx, [rbp-3792]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-3792], 0
  mov qword ptr [rbp-3800], rax
  mov rax, [rbp-3776]
  mov qword ptr [rbp-3776], 0
  mov qword ptr [rbp-3808], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-3816], rax
  mov rax, [rbp-3800]
  mov qword ptr [rbp-3800], 0
  mov rdx, [rbp-3816]
  mov qword ptr [rdx], rax
  mov rax, [rbp-3808]
  mov qword ptr [rbp-3808], 0
  mov rdx, [rbp-3816]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-3816], 0
  mov qword ptr [rbp-3824], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-3832], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-3824]
  mov qword ptr [rbp-3824], 0
  mov rdx, [rbp-3832]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-3832], 0
  jmp .L273
  .L272:
  cmp qword ptr [rbp-3744], 0
  jne .L274
  .L272x:
  call rt_alloc16
  mov qword ptr [rbp-3840], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  mov qword ptr [rbp-3840], 0
  jmp .L275
  .L274:
  call rt_trap_impossible
  .L275:
  .L273:
  jmp .L139
  .L132:
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-3848], rax
  mov rax, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov qword ptr [rbp-3856], rax
  mov rdi, [rbp-3848]
  mov rsi, rax
  mov qword ptr [rbp-3856], 0
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Encoding_x46_decBool
  mov qword ptr [rbp-3872], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-3880], rax
  cmp qword ptr [rbp-3880], 1
  jne .L276
  mov rdx, [rbp-3872]
  mov qword ptr [rbp-3872], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-3896], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-3904], rax
  mov rdx, [rbp-3896]
  mov qword ptr [rbp-3896], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-3912], rax
  mov rax, [rbp-3904]
  mov qword ptr [rbp-3904], 0
  mov qword ptr [rbp-3920], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-3928], rax
  mov rdx, rax
  mov qword ptr [rdx], 14
  mov rax, [rbp-3920]
  mov qword ptr [rbp-3920], 0
  mov rdx, [rbp-3928]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-3928], 0
  mov qword ptr [rbp-3936], rax
  mov rax, [rbp-3912]
  mov qword ptr [rbp-3912], 0
  mov qword ptr [rbp-3944], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-3952], rax
  mov rax, [rbp-3936]
  mov qword ptr [rbp-3936], 0
  mov rdx, [rbp-3952]
  mov qword ptr [rdx], rax
  mov rax, [rbp-3944]
  mov qword ptr [rbp-3944], 0
  mov rdx, [rbp-3952]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-3952], 0
  mov qword ptr [rbp-3960], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-3968], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-3960]
  mov qword ptr [rbp-3960], 0
  mov rdx, [rbp-3968]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-3968], 0
  jmp .L277
  .L276:
  cmp qword ptr [rbp-3880], 0
  jne .L278
  .L276x:
  call rt_alloc16
  mov qword ptr [rbp-3976], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  mov qword ptr [rbp-3976], 0
  jmp .L279
  .L278:
  call rt_trap_impossible
  .L279:
  .L277:
  jmp .L139
  .L133:
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-3984], rax
  mov rax, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov qword ptr [rbp-3992], rax
  mov rdi, [rbp-3984]
  mov rsi, rax
  mov qword ptr [rbp-3992], 0
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Canonical_x46_decTerm
  mov qword ptr [rbp-4008], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-4016], rax
  cmp qword ptr [rbp-4016], 1
  jne .L280
  mov rdx, [rbp-4008]
  mov qword ptr [rbp-4008], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-4032], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-4040], rax
  mov rdx, [rbp-4032]
  mov qword ptr [rbp-4032], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-4048], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-4056], rax
  mov rax, [rbp-4048]
  mov qword ptr [rbp-4048], 0
  mov qword ptr [rbp-4064], rax
  mov rdi, [rbp-4056]
  mov rsi, rax
  mov qword ptr [rbp-4064], 0
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Canonical_x46_decTerm
  mov qword ptr [rbp-4080], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-4088], rax
  cmp qword ptr [rbp-4088], 1
  jne .L282
  mov rdx, [rbp-4080]
  mov qword ptr [rbp-4080], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-4104], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-4112], rax
  mov rdx, [rbp-4104]
  mov qword ptr [rbp-4104], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-4120], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-4128], rax
  mov rax, [rbp-4120]
  mov qword ptr [rbp-4120], 0
  mov qword ptr [rbp-4136], rax
  mov rdi, [rbp-4128]
  mov rsi, rax
  mov qword ptr [rbp-4136], 0
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Canonical_x46_decTerm
  mov qword ptr [rbp-4152], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-4160], rax
  cmp qword ptr [rbp-4160], 1
  jne .L284
  mov rdx, [rbp-4152]
  mov qword ptr [rbp-4152], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-4176], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-4184], rax
  mov rdx, [rbp-4176]
  mov qword ptr [rbp-4176], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-4192], rax
  mov rax, [rbp-4040]
  mov qword ptr [rbp-4040], 0
  mov qword ptr [rbp-4200], rax
  mov rax, [rbp-4112]
  mov qword ptr [rbp-4112], 0
  mov qword ptr [rbp-4208], rax
  mov rax, [rbp-4184]
  mov qword ptr [rbp-4184], 0
  mov qword ptr [rbp-4216], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-4224], rax
  mov rdx, rax
  mov qword ptr [rdx], 15
  mov rax, [rbp-4200]
  mov qword ptr [rbp-4200], 0
  mov rdx, [rbp-4224]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-4208]
  mov qword ptr [rbp-4208], 0
  mov rdx, [rbp-4224]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-4216]
  mov qword ptr [rbp-4216], 0
  mov rdx, [rbp-4224]
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  mov qword ptr [rbp-4224], 0
  mov qword ptr [rbp-4232], rax
  mov rax, [rbp-4192]
  mov qword ptr [rbp-4192], 0
  mov qword ptr [rbp-4240], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-4248], rax
  mov rax, [rbp-4232]
  mov qword ptr [rbp-4232], 0
  mov rdx, [rbp-4248]
  mov qword ptr [rdx], rax
  mov rax, [rbp-4240]
  mov qword ptr [rbp-4240], 0
  mov rdx, [rbp-4248]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-4248], 0
  mov qword ptr [rbp-4256], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-4264], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-4256]
  mov qword ptr [rbp-4256], 0
  mov rdx, [rbp-4264]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-4264], 0
  jmp .L285
  .L284:
  cmp qword ptr [rbp-4160], 0
  jne .L286
  .L284x:
  call rt_alloc16
  mov qword ptr [rbp-4272], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  mov qword ptr [rbp-4272], 0
  jmp .L287
  .L286:
  call rt_trap_impossible
  .L287:
  .L285:
  jmp .L283
  .L282:
  cmp qword ptr [rbp-4088], 0
  jne .L288
  .L282x:
  call rt_alloc16
  mov qword ptr [rbp-4280], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  mov qword ptr [rbp-4280], 0
  jmp .L289
  .L288:
  call rt_trap_impossible
  .L289:
  .L283:
  jmp .L281
  .L280:
  cmp qword ptr [rbp-4016], 0
  jne .L290
  .L280x:
  call rt_alloc16
  mov qword ptr [rbp-4288], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  mov qword ptr [rbp-4288], 0
  jmp .L291
  .L290:
  call rt_trap_impossible
  .L291:
  .L281:
  jmp .L139
  .L134:
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-4296], rax
  mov rax, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov qword ptr [rbp-4304], rax
  mov rdi, [rbp-4296]
  mov rsi, rax
  mov qword ptr [rbp-4304], 0
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Encoding_x46_decStr
  mov qword ptr [rbp-4320], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-4328], rax
  cmp qword ptr [rbp-4328], 1
  jne .L292
  mov rdx, [rbp-4320]
  mov qword ptr [rbp-4320], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-4344], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-4352], rax
  mov rdx, [rbp-4344]
  mov qword ptr [rbp-4344], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-4360], rax
  mov rax, [rbp-4352]
  mov qword ptr [rbp-4352], 0
  mov qword ptr [rbp-4368], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-4376], rax
  mov rdx, rax
  mov qword ptr [rdx], 16
  mov rax, [rbp-4368]
  mov qword ptr [rbp-4368], 0
  mov rdx, [rbp-4376]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-4376], 0
  mov qword ptr [rbp-4384], rax
  mov rax, [rbp-4360]
  mov qword ptr [rbp-4360], 0
  mov qword ptr [rbp-4392], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-4400], rax
  mov rax, [rbp-4384]
  mov qword ptr [rbp-4384], 0
  mov rdx, [rbp-4400]
  mov qword ptr [rdx], rax
  mov rax, [rbp-4392]
  mov qword ptr [rbp-4392], 0
  mov rdx, [rbp-4400]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-4400], 0
  mov qword ptr [rbp-4408], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-4416], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-4408]
  mov qword ptr [rbp-4408], 0
  mov rdx, [rbp-4416]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-4416], 0
  jmp .L293
  .L292:
  cmp qword ptr [rbp-4328], 0
  jne .L294
  .L292x:
  call rt_alloc16
  mov qword ptr [rbp-4424], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  mov qword ptr [rbp-4424], 0
  jmp .L295
  .L294:
  call rt_trap_impossible
  .L295:
  .L293:
  jmp .L139
  .L135:
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-4432], rax
  mov rax, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov qword ptr [rbp-4440], rax
  mov rdi, [rbp-4432]
  mov rsi, rax
  mov qword ptr [rbp-4440], 0
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Encoding_x46_decStr
  mov qword ptr [rbp-4456], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-4464], rax
  cmp qword ptr [rbp-4464], 1
  jne .L296
  mov rdx, [rbp-4456]
  mov qword ptr [rbp-4456], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-4480], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-4488], rax
  mov rdx, [rbp-4480]
  mov qword ptr [rbp-4480], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-4496], rax
  lea rax, [rip + vuna_static_vuna_gv_Vuna_x46_Compiler_x46_Core_x46_Canonical_x46_decArg_2]
  mov qword ptr [rbp-4504], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-4512], rax
  mov rax, [rbp-4496]
  mov qword ptr [rbp-4496], 0
  mov qword ptr [rbp-4520], rax
  mov rdi, [rbp-4504]
  mov qword ptr [rbp-4504], 0
  mov rsi, [rbp-4512]
  mov rdx, rax
  mov qword ptr [rbp-4520], 0
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Encoding_x46_decList
  mov qword ptr [rbp-4536], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-4544], rax
  cmp qword ptr [rbp-4544], 1
  jne .L298
  mov rdx, [rbp-4536]
  mov qword ptr [rbp-4536], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-4560], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-4568], rax
  mov rdx, [rbp-4560]
  mov qword ptr [rbp-4560], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-4576], rax
  mov rax, [rbp-4488]
  mov qword ptr [rbp-4488], 0
  mov qword ptr [rbp-4584], rax
  mov rax, [rbp-4568]
  mov qword ptr [rbp-4568], 0
  mov qword ptr [rbp-4592], rax
  call rt_alloc32
  mov qword ptr [rbp-4600], rax
  mov rdx, rax
  mov qword ptr [rdx], 17
  mov rax, [rbp-4584]
  mov qword ptr [rbp-4584], 0
  mov rdx, [rbp-4600]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-4592]
  mov qword ptr [rbp-4592], 0
  mov rdx, [rbp-4600]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-4600], 0
  mov qword ptr [rbp-4608], rax
  mov rax, [rbp-4576]
  mov qword ptr [rbp-4576], 0
  mov qword ptr [rbp-4616], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-4624], rax
  mov rax, [rbp-4608]
  mov qword ptr [rbp-4608], 0
  mov rdx, [rbp-4624]
  mov qword ptr [rdx], rax
  mov rax, [rbp-4616]
  mov qword ptr [rbp-4616], 0
  mov rdx, [rbp-4624]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-4624], 0
  mov qword ptr [rbp-4632], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-4640], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-4632]
  mov qword ptr [rbp-4632], 0
  mov rdx, [rbp-4640]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-4640], 0
  jmp .L299
  .L298:
  cmp qword ptr [rbp-4544], 0
  jne .L300
  .L298x:
  call rt_alloc16
  mov qword ptr [rbp-4648], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  mov qword ptr [rbp-4648], 0
  jmp .L301
  .L300:
  call rt_trap_impossible
  .L301:
  .L299:
  jmp .L297
  .L296:
  cmp qword ptr [rbp-4464], 0
  jne .L302
  .L296x:
  call rt_alloc16
  mov qword ptr [rbp-4656], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  mov qword ptr [rbp-4656], 0
  jmp .L303
  .L302:
  call rt_trap_impossible
  .L303:
  .L297:
  jmp .L139
  .L136:
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-4664], rax
  mov rax, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov qword ptr [rbp-4672], rax
  mov rdi, [rbp-4664]
  mov rsi, rax
  mov qword ptr [rbp-4672], 0
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Encoding_x46_decInt
  mov qword ptr [rbp-4688], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-4696], rax
  cmp qword ptr [rbp-4696], 1
  jne .L304
  mov rdx, [rbp-4688]
  mov qword ptr [rbp-4688], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-4712], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-4720], rax
  mov rdx, [rbp-4712]
  mov qword ptr [rbp-4712], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-4728], rax
  mov rax, [rbp-4720]
  mov qword ptr [rbp-4720], 0
  mov qword ptr [rbp-4736], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-4744], rax
  mov rdx, rax
  mov qword ptr [rdx], 18
  mov rax, [rbp-4736]
  mov qword ptr [rbp-4736], 0
  mov rdx, [rbp-4744]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-4744], 0
  mov qword ptr [rbp-4752], rax
  mov rax, [rbp-4728]
  mov qword ptr [rbp-4728], 0
  mov qword ptr [rbp-4760], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-4768], rax
  mov rax, [rbp-4752]
  mov qword ptr [rbp-4752], 0
  mov rdx, [rbp-4768]
  mov qword ptr [rdx], rax
  mov rax, [rbp-4760]
  mov qword ptr [rbp-4760], 0
  mov rdx, [rbp-4768]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-4768], 0
  mov qword ptr [rbp-4776], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-4784], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-4776]
  mov qword ptr [rbp-4776], 0
  mov rdx, [rbp-4784]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-4784], 0
  jmp .L305
  .L304:
  cmp qword ptr [rbp-4696], 0
  jne .L306
  .L304x:
  call rt_alloc16
  mov qword ptr [rbp-4792], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  mov qword ptr [rbp-4792], 0
  jmp .L307
  .L306:
  call rt_trap_impossible
  .L307:
  .L305:
  jmp .L139
  .L138:
  call rt_alloc16
  mov qword ptr [rbp-4800], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  .L139:
  jmp .L117
  .L116:
  cmp qword ptr [rbp-56], 0
  jne .L308
  .L116x:
  call rt_alloc16
  mov qword ptr [rbp-4808], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  mov qword ptr [rbp-4808], 0
  jmp .L309
  .L308:
  call rt_trap_impossible
  .L309:
  .L117:
  .L115:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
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
