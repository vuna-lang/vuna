.intel_syntax noprefix
.section .rodata
.p2align 3
.Lnat_max:
.quad 0x7fffffffffffffff
.Llit_0:
  .quad 0
  .ascii ""
.Llit_1:
  .quad 28
  .ascii "Vunac.Core.Canonical.encRig\000"
.Llit_2:
  .quad 31
  .ascii "Vunac.Core.Canonical.encBinder\000"
.Llit_3:
  .quad 28
  .ascii "Vunac.Core.Canonical.encArg\000"
.Llit_4:
  .quad 1
  .ascii "["
.Llit_5:
  .quad 1
  .ascii ":"
.Llit_6:
  .quad 31
  .ascii "Vunac.Core.Canonical.encArgsGo\000"
.Llit_7:
  .quad 28
  .ascii "Vunac.Core.Canonical.encAlt\000"
.Llit_8:
  .quad 31
  .ascii "Vunac.Core.Canonical.encAltsGo\000"
.Llit_9:
  .quad 29
  .ascii "Vunac.Core.Canonical.encTerm\000"
.Llit_10:
  .quad 28
  .ascii "Vunac.Core.Canonical.decRig\000"
.Llit_11:
  .quad 31
  .ascii "Vunac.Core.Canonical.decBinder\000"
.Llit_12:
  .quad 28
  .ascii "Vunac.Core.Canonical.decArg\000"
.Llit_13:
  .quad 28
  .ascii "Vunac.Core.Canonical.decAlt\000"
.Llit_14:
  .quad 29
  .ascii "Vunac.Core.Canonical.decTerm\000"
.section .text
.globl vuna_Vunac_x46_Core_x46_Canonical_x46_noSpan
vuna_Vunac_x46_Core_x46_Canonical_x46_noSpan:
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
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-32]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-40]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-48]
  mov qword ptr [rdx+32], rax
  mov rax, [rbp-56]
  mov qword ptr [rdx+40], rax
  mov rax, [rbp-64]
  mov qword ptr [rdx+48], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Core_x46_Canonical_x46_encRig
vuna_Vunac_x46_Core_x46_Canonical_x46_encRig:
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 48
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L0:
  mov rax, [rbp-16]
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov rbx, rax
  cmp rbx, 3
  jne .L1
  mov rdi, 2
  mov rsi, [rbp-24]
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Vunac_x46_Base_x46_Encoding_x46_encTag
  .L1:
  cmp rbx, 2
  jne .L3
  .L1x:
  mov rdi, 3
  mov rsi, [rbp-24]
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Vunac_x46_Base_x46_Encoding_x46_encTag
  .L3:
  cmp rbx, 1
  jne .L5
  .L3x:
  mov rdi, 1
  mov rsi, [rbp-24]
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Vunac_x46_Base_x46_Encoding_x46_encTag
  .L5:
  test rbx, rbx
  jne .L7
  .L5x:
  mov rdi, 0
  mov rsi, [rbp-24]
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Vunac_x46_Base_x46_Encoding_x46_encTag
  .L7:
  lea rdi, [rip + .Llit_1]
  add rdi, 8
  mov rsi, rbx
  mov rdx, [rbp-32]
  call rt_trap_case
  .L8:
  .L6:
  .L4:
  .L2:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Vunac_x46_Core_x46_Canonical_x46_encBinder
vuna_Vunac_x46_Core_x46_Canonical_x46_encBinder:
  push rbp
  mov rbp, rsp
  sub rsp, 64
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L9:
  mov rax, [rbp-16]
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  mov rax, [rdx+8]
  mov qword ptr [rbp-48], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-56], rax
  mov rdi, [rbp-48]
  mov rsi, [rbp-24]
  call vuna_Vunac_x46_Core_x46_Canonical_x46_encRig
  mov qword ptr [rbp-64], rax
  mov rdi, [rbp-56]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vunac_x46_Base_x46_Encoding_x46_encStr
.globl vuna_gv_Vunac_x46_Core_x46_Canonical_x46_encBinder
vuna_gv_Vunac_x46_Core_x46_Canonical_x46_encBinder:
  mov rdi, rsi
  mov rsi, rdx
  jmp vuna_Vunac_x46_Core_x46_Canonical_x46_encBinder
.globl vuna_Vunac_x46_Core_x46_Canonical_x46_encBinders
vuna_Vunac_x46_Core_x46_Canonical_x46_encBinders:
  push rbp
  mov rbp, rsp
  sub rsp, 48
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .p2align 4
  .L10:
  lea rax, [rip + vuna_static_vuna_gv_Vunac_x46_Core_x46_Canonical_x46_encBinder_2]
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
  jmp vuna_Vunac_x46_Base_x46_Encoding_x46_encList
.globl vuna_Vunac_x46_Core_x46_Canonical_x46_encInts
vuna_Vunac_x46_Core_x46_Canonical_x46_encInts:
  push rbp
  mov rbp, rsp
  sub rsp, 48
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .p2align 4
  .L11:
  lea rax, [rip + vuna_static_vuna_gv_Vunac_x46_Base_x46_Encoding_x46_encInt_2]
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
  jmp vuna_Vunac_x46_Base_x46_Encoding_x46_encList
.globl vuna_Vunac_x46_Core_x46_Canonical_x46_encArg
vuna_Vunac_x46_Core_x46_Canonical_x46_encArg:
  push rbp
  mov rbp, rsp
  sub rsp, 64
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L12:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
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
  call vuna_Vunac_x46_Core_x46_Canonical_x46_encRig
  mov qword ptr [rbp-64], rax
  mov rdi, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vunac_x46_Core_x46_Canonical_x46_encTerm
.globl vuna_Vunac_x46_Core_x46_Canonical_x46_encArgs
vuna_Vunac_x46_Core_x46_Canonical_x46_encArgs:
  push rbp
  mov rbp, rsp
  sub rsp, 112
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-112], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L13:
  lea rax, [rip + .Llit_4]
  mov qword ptr [rbp-32], rax
  mov rdi, [rbp-16]
  call vuna_Vunac_x46_Base_x46_Encoding_x46_lenOf
  mov qword ptr [rbp-40], rax
  mov rdi, rax
  mov qword ptr [rbp-40], 0
  call rt_str_from_int
  mov qword ptr [rbp-48], rax
  lea rax, [rip + .Llit_5]
  mov qword ptr [rbp-56], rax
  mov rdi, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov rsi, [rbp-24]
  mov qword ptr [rbp-24], 0
  call vuna_Vunac_x46_Core_x46_Canonical_x46_encArgsGo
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
  mov qword ptr [rbp-72], 0
  mov qword ptr [rbp-80], rax
  call rt_alloc32
  mov qword ptr [rbp-88], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-80]
  mov qword ptr [rbp-80], 0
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
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-96]
  mov qword ptr [rbp-96], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Core_x46_Canonical_x46_encArgsGo
vuna_Vunac_x46_Core_x46_Canonical_x46_encArgsGo:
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
  .L14:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov rbx, rax
  cmp rbx, 1
  jne .L15
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-48], rax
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
  call vuna_Vunac_x46_Core_x46_Canonical_x46_encArgsGo
  mov qword ptr [rbp-72], rax
  mov rdi, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Vunac_x46_Core_x46_Canonical_x46_encArg
  .L15:
  test rbx, rbx
  jne .L17
  .L15x:
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  jmp .L18
  .L17:
  lea rdi, [rip + .Llit_6]
  add rdi, 8
  mov rsi, rbx
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  call rt_trap_case
  .L18:
  .L16:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Vunac_x46_Core_x46_Canonical_x46_encAlt
vuna_Vunac_x46_Core_x46_Canonical_x46_encAlt:
  push rbp
  mov rbp, rsp
  sub rsp, 96
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-96], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L19:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  mov rax, [rdx+8]
  mov qword ptr [rbp-48], rax
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-56], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-64], rax
  mov rdi, [rbp-48]
  mov qword ptr [rbp-48], 0
  call vuna_Vunac_x46_Core_x46_Term_x46_binderPairs
  mov qword ptr [rbp-72], rax
  mov rdi, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov rsi, [rbp-24]
  mov qword ptr [rbp-24], 0
  call vuna_Vunac_x46_Core_x46_Canonical_x46_encTerm
  mov qword ptr [rbp-80], rax
  mov rdi, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov rsi, rax
  mov qword ptr [rbp-80], 0
  call vuna_Vunac_x46_Core_x46_Canonical_x46_encBinders
  mov qword ptr [rbp-88], rax
  mov rdi, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vunac_x46_Base_x46_Encoding_x46_encStr
.globl vuna_Vunac_x46_Core_x46_Canonical_x46_encAlts
vuna_Vunac_x46_Core_x46_Canonical_x46_encAlts:
  push rbp
  mov rbp, rsp
  sub rsp, 112
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-112], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L20:
  lea rax, [rip + .Llit_4]
  mov qword ptr [rbp-32], rax
  mov rdi, [rbp-16]
  call vuna_Vunac_x46_Base_x46_Encoding_x46_lenOf
  mov qword ptr [rbp-40], rax
  mov rdi, rax
  mov qword ptr [rbp-40], 0
  call rt_str_from_int
  mov qword ptr [rbp-48], rax
  lea rax, [rip + .Llit_5]
  mov qword ptr [rbp-56], rax
  mov rdi, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov rsi, [rbp-24]
  mov qword ptr [rbp-24], 0
  call vuna_Vunac_x46_Core_x46_Canonical_x46_encAltsGo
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
  mov qword ptr [rbp-72], 0
  mov qword ptr [rbp-80], rax
  call rt_alloc32
  mov qword ptr [rbp-88], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-80]
  mov qword ptr [rbp-80], 0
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
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-96]
  mov qword ptr [rbp-96], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Core_x46_Canonical_x46_encAltsGo
vuna_Vunac_x46_Core_x46_Canonical_x46_encAltsGo:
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
  .L21:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov rbx, rax
  cmp rbx, 1
  jne .L22
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-48], rax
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
  call vuna_Vunac_x46_Core_x46_Canonical_x46_encAltsGo
  mov qword ptr [rbp-72], rax
  mov rdi, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Vunac_x46_Core_x46_Canonical_x46_encAlt
  .L22:
  test rbx, rbx
  jne .L24
  .L22x:
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  jmp .L25
  .L24:
  lea rdi, [rip + .Llit_8]
  add rdi, 8
  mov rsi, rbx
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  call rt_trap_case
  .L25:
  .L23:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Vunac_x46_Core_x46_Canonical_x46_encTerm
vuna_Vunac_x46_Core_x46_Canonical_x46_encTerm:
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
  .L26:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov rbx, rax
  cmp rbx, 18
  jne .L27
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-48], rax
  mov rax, 18
  mov qword ptr [rbp-56], rax
  mov rdi, [rbp-48]
  mov rsi, [rbp-24]
  mov qword ptr [rbp-24], 0
  call vuna_Vunac_x46_Base_x46_Encoding_x46_encInt
  mov qword ptr [rbp-64], rax
  mov rdi, [rbp-56]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Vunac_x46_Base_x46_Encoding_x46_encTag
  .L27:
  cmp rbx, 17
  jne .L29
  .L27x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-72], rax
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
  call vuna_Vunac_x46_Core_x46_Canonical_x46_encArgs
  mov qword ptr [rbp-104], rax
  mov rdi, [rbp-96]
  mov qword ptr [rbp-96], 0
  mov rsi, rax
  mov qword ptr [rbp-104], 0
  call vuna_Vunac_x46_Base_x46_Encoding_x46_encStr
  mov qword ptr [rbp-112], rax
  mov rdi, [rbp-88]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Vunac_x46_Base_x46_Encoding_x46_encTag
  .L29:
  cmp rbx, 16
  jne .L31
  .L29x:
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
  call vuna_Vunac_x46_Base_x46_Encoding_x46_encStr
  mov qword ptr [rbp-136], rax
  mov rdi, [rbp-128]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Vunac_x46_Base_x46_Encoding_x46_encTag
  .L31:
  cmp rbx, 15
  jne .L33
  .L31x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-144], rax
  mov rax, [rdx+16]
  mov qword ptr [rbp-152], rax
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
  call vuna_Vunac_x46_Core_x46_Canonical_x46_encTerm
  mov qword ptr [rbp-192], rax
  mov rdi, [rbp-184]
  mov qword ptr [rbp-184], 0
  mov rsi, rax
  mov qword ptr [rbp-192], 0
  call vuna_Vunac_x46_Core_x46_Canonical_x46_encTerm
  mov qword ptr [rbp-200], rax
  mov rdi, [rbp-176]
  mov qword ptr [rbp-176], 0
  mov rsi, rax
  mov qword ptr [rbp-200], 0
  call vuna_Vunac_x46_Core_x46_Canonical_x46_encTerm
  mov qword ptr [rbp-208], rax
  mov rdi, [rbp-168]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Vunac_x46_Base_x46_Encoding_x46_encTag
  .L33:
  cmp rbx, 14
  jne .L35
  .L33x:
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-216], rax
  mov rax, 14
  mov qword ptr [rbp-224], rax
  mov rdi, [rbp-216]
  mov rsi, [rbp-24]
  mov qword ptr [rbp-24], 0
  call vuna_Vunac_x46_Base_x46_Encoding_x46_encBool
  mov qword ptr [rbp-232], rax
  mov rdi, [rbp-224]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Vunac_x46_Base_x46_Encoding_x46_encTag
  .L35:
  cmp rbx, 13
  jne .L37
  .L35x:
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
  call vuna_Vunac_x46_Base_x46_Encoding_x46_encStr
  mov qword ptr [rbp-256], rax
  mov rdi, [rbp-248]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Vunac_x46_Base_x46_Encoding_x46_encTag
  .L37:
  cmp rbx, 12
  jne .L39
  .L37x:
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-264], rax
  mov rax, 12
  mov qword ptr [rbp-272], rax
  mov rdi, [rbp-264]
  mov rsi, [rbp-24]
  mov qword ptr [rbp-24], 0
  call vuna_Vunac_x46_Base_x46_Encoding_x46_encInt
  mov qword ptr [rbp-280], rax
  mov rdi, [rbp-272]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Vunac_x46_Base_x46_Encoding_x46_encTag
  .L39:
  cmp rbx, 11
  jne .L41
  .L39x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-288], rax
  mov rax, [rdx+16]
  mov qword ptr [rbp-296], rax
  mov rax, [rdx+24]
  mov qword ptr [rbp-304], rax
  mov rax, [rdx+32]
  mov qword ptr [rbp-312], rax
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
  call vuna_Vunac_x46_Core_x46_Canonical_x46_encTerm
  mov qword ptr [rbp-368], rax
  mov rdi, [rbp-360]
  mov qword ptr [rbp-360], 0
  mov rsi, rax
  mov qword ptr [rbp-368], 0
  call vuna_Vunac_x46_Core_x46_Canonical_x46_encInts
  mov qword ptr [rbp-376], rax
  mov rdi, [rbp-352]
  mov qword ptr [rbp-352], 0
  mov rsi, rax
  mov qword ptr [rbp-376], 0
  call vuna_Vunac_x46_Core_x46_Canonical_x46_encBinders
  mov qword ptr [rbp-384], rax
  mov rdi, [rbp-344]
  mov qword ptr [rbp-344], 0
  mov rsi, rax
  mov qword ptr [rbp-384], 0
  call vuna_Vunac_x46_Base_x46_Encoding_x46_encStr
  mov qword ptr [rbp-392], rax
  mov rdi, [rbp-336]
  mov qword ptr [rbp-336], 0
  mov rsi, rax
  mov qword ptr [rbp-392], 0
  call vuna_Vunac_x46_Core_x46_Canonical_x46_encTerm
  mov qword ptr [rbp-400], rax
  mov rdi, [rbp-328]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Vunac_x46_Base_x46_Encoding_x46_encTag
  .L41:
  cmp rbx, 10
  jne .L43
  .L41x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-408], rax
  mov rax, [rdx+16]
  mov qword ptr [rbp-416], rax
  mov rax, [rdx+24]
  mov qword ptr [rbp-424], rax
  mov rax, [rdx+32]
  mov qword ptr [rbp-432], rax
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
  call vuna_Vunac_x46_Base_x46_Encoding_x46_encInt
  mov qword ptr [rbp-488], rax
  mov rdi, [rbp-480]
  mov rsi, rax
  mov qword ptr [rbp-488], 0
  call vuna_Vunac_x46_Base_x46_Encoding_x46_encInt
  mov qword ptr [rbp-496], rax
  mov rdi, [rbp-472]
  mov qword ptr [rbp-472], 0
  mov rsi, rax
  mov qword ptr [rbp-496], 0
  call vuna_Vunac_x46_Core_x46_Canonical_x46_encBinders
  mov qword ptr [rbp-504], rax
  mov rdi, [rbp-464]
  mov qword ptr [rbp-464], 0
  mov rsi, rax
  mov qword ptr [rbp-504], 0
  call vuna_Vunac_x46_Base_x46_Encoding_x46_encStr
  mov qword ptr [rbp-512], rax
  mov rdi, [rbp-456]
  mov qword ptr [rbp-456], 0
  mov rsi, rax
  mov qword ptr [rbp-512], 0
  call vuna_Vunac_x46_Core_x46_Canonical_x46_encTerm
  mov qword ptr [rbp-520], rax
  mov rdi, [rbp-448]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Vunac_x46_Base_x46_Encoding_x46_encTag
  .L43:
  cmp rbx, 9
  jne .L45
  .L43x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-528], rax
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
  call vuna_Vunac_x46_Core_x46_Canonical_x46_encAlts
  mov qword ptr [rbp-560], rax
  mov rdi, [rbp-552]
  mov qword ptr [rbp-552], 0
  mov rsi, rax
  mov qword ptr [rbp-560], 0
  call vuna_Vunac_x46_Core_x46_Canonical_x46_encTerm
  mov qword ptr [rbp-568], rax
  mov rdi, [rbp-544]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Vunac_x46_Base_x46_Encoding_x46_encTag
  .L45:
  cmp rbx, 8
  jne .L47
  .L45x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-576], rax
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
  call vuna_Vunac_x46_Core_x46_Canonical_x46_encArgs
  mov qword ptr [rbp-608], rax
  mov rdi, [rbp-600]
  mov qword ptr [rbp-600], 0
  mov rsi, rax
  mov qword ptr [rbp-608], 0
  call vuna_Vunac_x46_Base_x46_Encoding_x46_encStr
  mov qword ptr [rbp-616], rax
  mov rdi, [rbp-592]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Vunac_x46_Base_x46_Encoding_x46_encTag
  .L47:
  cmp rbx, 7
  jne .L49
  .L47x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-624], rax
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
  call vuna_Vunac_x46_Core_x46_Canonical_x46_encArgs
  mov qword ptr [rbp-656], rax
  mov rdi, [rbp-648]
  mov qword ptr [rbp-648], 0
  mov rsi, rax
  mov qword ptr [rbp-656], 0
  call vuna_Vunac_x46_Base_x46_Encoding_x46_encStr
  mov qword ptr [rbp-664], rax
  mov rdi, [rbp-640]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Vunac_x46_Base_x46_Encoding_x46_encTag
  .L49:
  cmp rbx, 6
  jne .L51
  .L49x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-672], rax
  mov rax, [rdx+16]
  mov qword ptr [rbp-680], rax
  mov rax, [rdx+24]
  mov qword ptr [rbp-688], rax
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
  call vuna_Vunac_x46_Core_x46_Canonical_x46_encRig
  mov qword ptr [rbp-728], rax
  mov rdi, [rbp-720]
  mov qword ptr [rbp-720], 0
  mov rsi, rax
  mov qword ptr [rbp-728], 0
  call vuna_Vunac_x46_Core_x46_Canonical_x46_encTerm
  mov qword ptr [rbp-736], rax
  mov rdi, [rbp-712]
  mov qword ptr [rbp-712], 0
  mov rsi, rax
  mov qword ptr [rbp-736], 0
  call vuna_Vunac_x46_Core_x46_Canonical_x46_encTerm
  mov qword ptr [rbp-744], rax
  mov rdi, [rbp-704]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Vunac_x46_Base_x46_Encoding_x46_encTag
  .L51:
  cmp rbx, 5
  jne .L53
  .L51x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-752], rax
  mov rax, [rdx+16]
  mov qword ptr [rbp-760], rax
  mov rax, [rdx+24]
  mov rax, [rdx+32]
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
  call vuna_Vunac_x46_Core_x46_Canonical_x46_encTerm
  mov qword ptr [rbp-816], rax
  mov rdi, [rbp-808]
  mov qword ptr [rbp-808], 0
  mov rsi, rax
  mov qword ptr [rbp-816], 0
  call vuna_Vunac_x46_Core_x46_Canonical_x46_encRig
  mov qword ptr [rbp-824], rax
  mov rdi, [rbp-800]
  mov qword ptr [rbp-800], 0
  mov rsi, rax
  mov qword ptr [rbp-824], 0
  call vuna_Vunac_x46_Base_x46_Encoding_x46_encStr
  mov qword ptr [rbp-832], rax
  mov rdi, [rbp-792]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Vunac_x46_Base_x46_Encoding_x46_encTag
  .L53:
  cmp rbx, 4
  jne .L55
  .L53x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-840], rax
  mov rax, [rdx+16]
  mov qword ptr [rbp-848], rax
  mov rax, [rdx+24]
  mov qword ptr [rbp-856], rax
  mov rax, [rdx+32]
  mov qword ptr [rbp-864], rax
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
  call vuna_Vunac_x46_Core_x46_Canonical_x46_encTerm
  mov qword ptr [rbp-920], rax
  mov rdi, [rbp-912]
  mov qword ptr [rbp-912], 0
  mov rsi, rax
  mov qword ptr [rbp-920], 0
  call vuna_Vunac_x46_Core_x46_Canonical_x46_encTerm
  mov qword ptr [rbp-928], rax
  mov rdi, [rbp-904]
  mov qword ptr [rbp-904], 0
  mov rsi, rax
  mov qword ptr [rbp-928], 0
  call vuna_Vunac_x46_Core_x46_Canonical_x46_encRig
  mov qword ptr [rbp-936], rax
  mov rdi, [rbp-896]
  mov rsi, rax
  mov qword ptr [rbp-936], 0
  call vuna_Vunac_x46_Base_x46_Encoding_x46_encBool
  mov qword ptr [rbp-944], rax
  mov rdi, [rbp-888]
  mov qword ptr [rbp-888], 0
  mov rsi, rax
  mov qword ptr [rbp-944], 0
  call vuna_Vunac_x46_Base_x46_Encoding_x46_encStr
  mov qword ptr [rbp-952], rax
  mov rdi, [rbp-880]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Vunac_x46_Base_x46_Encoding_x46_encTag
  .L55:
  cmp rbx, 3
  jne .L57
  .L55x:
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-960], rax
  mov rax, 3
  mov qword ptr [rbp-968], rax
  mov rdi, [rbp-960]
  call vuna_Vunac_x46_Core_x46_Term_x46_levelToInt
  mov qword ptr [rbp-976], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-984], rax
  mov rdi, [rbp-976]
  mov qword ptr [rbp-976], 0
  mov rsi, rax
  mov qword ptr [rbp-984], 0
  call vuna_Vunac_x46_Base_x46_Encoding_x46_encInt
  mov qword ptr [rbp-992], rax
  mov rdi, [rbp-968]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Vunac_x46_Base_x46_Encoding_x46_encTag
  .L57:
  cmp rbx, 2
  jne .L59
  .L57x:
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
  call vuna_Vunac_x46_Base_x46_Encoding_x46_encStr
  mov qword ptr [rbp-1016], rax
  mov rdi, [rbp-1008]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Vunac_x46_Base_x46_Encoding_x46_encTag
  .L59:
  cmp rbx, 1
  jne .L61
  .L59x:
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-1024], rax
  mov rax, 1
  mov qword ptr [rbp-1032], rax
  mov rdi, [rbp-1024]
  mov rsi, [rbp-24]
  mov qword ptr [rbp-24], 0
  call vuna_Vunac_x46_Base_x46_Encoding_x46_encInt
  mov qword ptr [rbp-1040], rax
  mov rdi, [rbp-1032]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Vunac_x46_Base_x46_Encoding_x46_encTag
  .L61:
  test rbx, rbx
  jne .L63
  .L61x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-1048], rax
  mov rax, [rdx+16]
  mov qword ptr [rbp-1056], rax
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
  call vuna_Vunac_x46_Base_x46_Encoding_x46_encInt
  mov qword ptr [rbp-1088], rax
  mov rdi, [rbp-1080]
  mov qword ptr [rbp-1080], 0
  mov rsi, rax
  mov qword ptr [rbp-1088], 0
  call vuna_Vunac_x46_Base_x46_Encoding_x46_encStr
  mov qword ptr [rbp-1096], rax
  mov rdi, [rbp-1072]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Vunac_x46_Base_x46_Encoding_x46_encTag
  .L63:
  lea rdi, [rip + .Llit_9]
  add rdi, 8
  mov rsi, rbx
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  call rt_trap_case
  .L64:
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
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Vunac_x46_Core_x46_Canonical_x46_encTermBytes
vuna_Vunac_x46_Core_x46_Canonical_x46_encTermBytes:
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .p2align 4
  .L65:
  lea rax, [rip + vuna_static_vuna_gv_Vunac_x46_Core_x46_Canonical_x46_encTerm_2]
  mov qword ptr [rbp-24], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-32], rax
  mov rdi, [rbp-24]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vunac_x46_Base_x46_Encoding_x46_encTop
.globl vuna_Vunac_x46_Core_x46_Canonical_x46_decRig
vuna_Vunac_x46_Core_x46_Canonical_x46_decRig:
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 272
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L66:
  mov rax, [rbp-16]
  test rax, rax
  jg .L67
  lea rax, [rip + rt_zero_ctor]
  jmp .L68
  .L67:
  mov rdi, [rbp-16]
  mov rsi, [rbp-24]
  call vuna_Vunac_x46_Base_x46_Encoding_x46_decTag
  mov qword ptr [rbp-40], rax
  mov rdx, rax
  mov rax, [rdx]
  mov rbx, rax
  cmp rbx, 1
  jne .L69
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov qword ptr [rbp-64], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-72], rax
  mov rax, [rdx+8]
  mov qword ptr [rbp-80], rax
  mov rax, [rbp-72]
  cmp rax, 3
  ja .L76
  lea r11, [rip + .L75]
  jmp qword ptr [r11+rax*8]
  .p2align 3
  .L75:
  .quad .L71
  .quad .L72
  .quad .L73
  .quad .L74
  .L71:
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-88], rax
  mov rax, [rbp-80]
  mov qword ptr [rbp-96], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-104], rax
  mov rax, [rbp-88]
  mov rdx, [rbp-104]
  mov qword ptr [rdx], rax
  mov rax, [rbp-96]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-112], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-120], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-112]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L77
  .L72:
  call rt_alloc16
  mov qword ptr [rbp-128], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov qword ptr [rbp-136], rdx
  mov rax, [rbp-80]
  mov qword ptr [rbp-144], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-152], rax
  mov rax, [rbp-136]
  mov rdx, [rbp-152]
  mov qword ptr [rdx], rax
  mov rax, [rbp-144]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-160], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-168], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-160]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L77
  .L73:
  call rt_alloc16
  mov qword ptr [rbp-176], rax
  mov rdx, rax
  mov qword ptr [rdx], 3
  mov qword ptr [rbp-184], rdx
  mov rax, [rbp-80]
  mov qword ptr [rbp-192], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-200], rax
  mov rax, [rbp-184]
  mov rdx, [rbp-200]
  mov qword ptr [rdx], rax
  mov rax, [rbp-192]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-208], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-216], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-208]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L77
  .L74:
  call rt_alloc16
  mov qword ptr [rbp-224], rax
  mov rdx, rax
  mov qword ptr [rdx], 2
  mov qword ptr [rbp-232], rdx
  mov rax, [rbp-80]
  mov qword ptr [rbp-240], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-248], rax
  mov rax, [rbp-232]
  mov rdx, [rbp-248]
  mov qword ptr [rdx], rax
  mov rax, [rbp-240]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-256], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-264], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-256]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L77
  .L76:
  lea rax, [rip + rt_zero_ctor]
  .L77:
  jmp .L70
  .L69:
  test rbx, rbx
  jne .L78
  .L69x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L79
  .L78:
  lea rdi, [rip + .Llit_10]
  add rdi, 8
  mov rsi, rbx
  mov rdx, [rbp-40]
  call rt_trap_case
  .L79:
  .L70:
  .L68:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Vunac_x46_Core_x46_Canonical_x46_decBinder
vuna_Vunac_x46_Core_x46_Canonical_x46_decBinder:
  push rbx
  push r12
  push r13
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 240
  mov qword ptr [rbp-8], 0
  mov r13, rdi
  mov qword ptr [rbp-24], rsi
  .L80:
  test r13, r13
  jg .L81
  .L80x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L82
  .L81:
  mov rax, r13
  sub rax, 1
  mov qword ptr [rbp-32], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-40], rax
  mov rdi, [rbp-32]
  mov rsi, rax
  call vuna_Vunac_x46_Base_x46_Encoding_x46_decStr
  mov qword ptr [rbp-56], rax
  mov rdx, rax
  mov rax, [rdx]
  mov r12, rax
  cmp r12, 1
  jne .L83
  mov rdx, [rbp-56]
  mov rax, [rdx+8]
  mov qword ptr [rbp-80], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-88], rax
  mov rax, [rdx+8]
  mov qword ptr [rbp-96], rax
  mov rax, r13
  sub rax, 1
  mov qword ptr [rbp-104], rax
  mov rax, [rbp-96]
  mov qword ptr [rbp-112], rax
  mov rdi, [rbp-104]
  mov rsi, rax
  call vuna_Vunac_x46_Core_x46_Canonical_x46_decRig
  mov qword ptr [rbp-128], rax
  mov rdx, rax
  mov rax, [rdx]
  mov rbx, rax
  cmp rbx, 1
  jne .L85
  mov rdx, [rbp-128]
  mov rax, [rdx+8]
  mov qword ptr [rbp-152], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-160], rax
  mov rax, [rdx+8]
  mov qword ptr [rbp-168], rax
  mov rax, [rbp-88]
  mov qword ptr [rbp-176], rax
  mov rax, [rbp-160]
  mov qword ptr [rbp-184], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-192], rax
  mov rax, [rbp-176]
  mov rdx, [rbp-192]
  mov qword ptr [rdx], rax
  mov rax, [rbp-184]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-200], rdx
  mov rax, [rbp-168]
  mov qword ptr [rbp-208], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-216], rax
  mov rax, [rbp-200]
  mov rdx, [rbp-216]
  mov qword ptr [rdx], rax
  mov rax, [rbp-208]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-224], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-232], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-224]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L86
  .L85:
  test rbx, rbx
  jne .L87
  .L85x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L88
  .L87:
  lea rdi, [rip + .Llit_11]
  add rdi, 8
  mov rsi, rbx
  mov rdx, [rbp-128]
  call rt_trap_case
  .L88:
  .L86:
  jmp .L84
  .L83:
  test r12, r12
  jne .L89
  .L83x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L90
  .L89:
  lea rdi, [rip + .Llit_11]
  add rdi, 8
  mov rsi, r12
  mov rdx, [rbp-56]
  call rt_trap_case
  .L90:
  .L84:
  .L82:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop r13
  pop r12
  pop rbx
  ret
.globl vuna_Vunac_x46_Core_x46_Canonical_x46_decArg
vuna_Vunac_x46_Core_x46_Canonical_x46_decArg:
  push rbx
  push r12
  push r13
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 240
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-240], 0
  mov qword ptr [rbp-144], 0
  mov qword ptr [rbp-136], 0
  mov qword ptr [rbp-120], 0
  mov qword ptr [rbp-72], 0
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-16], 0
  mov r13, rdi
  mov qword ptr [rbp-24], rsi
  .L91:
  test r13, r13
  jg .L92
  .L91x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L93
  .L92:
  mov rax, r13
  sub rax, 1
  mov qword ptr [rbp-32], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-40], rax
  mov rdi, [rbp-32]
  mov rsi, rax
  mov qword ptr [rbp-40], 0
  call vuna_Vunac_x46_Core_x46_Canonical_x46_decTerm
  mov qword ptr [rbp-56], rax
  mov rdx, rax
  mov rax, [rdx]
  mov r12, rax
  cmp r12, 1
  jne .L94
  mov rdx, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-80], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-88], rax
  mov qword ptr [rbp-80], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-96], rax
  mov rax, r13
  sub rax, 1
  mov qword ptr [rbp-104], rax
  mov rax, [rbp-96]
  mov qword ptr [rbp-96], 0
  mov qword ptr [rbp-112], rax
  mov rdi, [rbp-104]
  mov rsi, rax
  mov qword ptr [rbp-112], 0
  call vuna_Vunac_x46_Core_x46_Canonical_x46_decRig
  mov qword ptr [rbp-128], rax
  mov rdx, rax
  mov rax, [rdx]
  mov rbx, rax
  cmp rbx, 1
  jne .L96
  mov rdx, [rbp-128]
  mov qword ptr [rbp-128], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-152], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-160], rax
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
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-232], 0
  jmp .L97
  .L96:
  test rbx, rbx
  jne .L98
  .L96x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L99
  .L98:
  lea rdi, [rip + .Llit_12]
  add rdi, 8
  mov rsi, rbx
  mov rdx, [rbp-128]
  mov qword ptr [rbp-128], 0
  call rt_trap_case
  .L99:
  .L97:
  jmp .L95
  .L94:
  test r12, r12
  jne .L100
  .L94x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L101
  .L100:
  lea rdi, [rip + .Llit_12]
  add rdi, 8
  mov rsi, r12
  mov rdx, [rbp-56]
  mov qword ptr [rbp-56], 0
  call rt_trap_case
  .L101:
  .L95:
  .L93:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop r13
  pop r12
  pop rbx
  ret
.globl vuna_Vunac_x46_Core_x46_Canonical_x46_decAlt
vuna_Vunac_x46_Core_x46_Canonical_x46_decAlt:
  push rbx
  push r12
  push r13
  push r14
  push rbp
  mov rbp, rsp
  sub rsp, 320
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-224], 0
  mov qword ptr [rbp-216], 0
  mov qword ptr [rbp-200], 0
  mov qword ptr [rbp-152], 0
  mov qword ptr [rbp-144], 0
  mov qword ptr [rbp-128], 0
  mov qword ptr [rbp-72], 0
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-16], 0
  mov rbx, rdi
  mov qword ptr [rbp-24], rsi
  .L102:
  test rbx, rbx
  jg .L103
  .L102x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L104
  .L103:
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
  mov r14, rax
  cmp r14, 1
  jne .L105
  mov rdx, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-80], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-88], rax
  mov qword ptr [rbp-80], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-96], rax
  lea rax, [rip + vuna_static_vuna_gv_Vunac_x46_Core_x46_Canonical_x46_decBinder_2]
  mov qword ptr [rbp-104], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-112], rax
  mov rax, [rbp-96]
  mov qword ptr [rbp-96], 0
  mov qword ptr [rbp-120], rax
  mov rdi, [rbp-104]
  mov qword ptr [rbp-104], 0
  mov rsi, [rbp-112]
  mov rdx, rax
  mov qword ptr [rbp-120], 0
  call vuna_Vunac_x46_Base_x46_Encoding_x46_decList
  mov qword ptr [rbp-136], rax
  mov rdx, rax
  mov rax, [rdx]
  mov r13, rax
  cmp r13, 1
  jne .L107
  mov rdx, [rbp-136]
  mov qword ptr [rbp-136], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-160], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-168], rax
  mov qword ptr [rbp-160], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-176], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-184], rax
  mov rax, [rbp-176]
  mov qword ptr [rbp-176], 0
  mov qword ptr [rbp-192], rax
  mov rdi, [rbp-184]
  mov rsi, rax
  mov qword ptr [rbp-192], 0
  call vuna_Vunac_x46_Core_x46_Canonical_x46_decTerm
  mov qword ptr [rbp-208], rax
  mov rdx, rax
  mov rax, [rdx]
  mov r12, rax
  cmp r12, 1
  jne .L109
  mov rdx, [rbp-208]
  mov qword ptr [rbp-208], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-232], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-240], rax
  mov qword ptr [rbp-232], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-248], rax
  mov rax, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov qword ptr [rbp-256], rax
  mov rdi, [rbp-168]
  mov qword ptr [rbp-168], 0
  call vuna_Vunac_x46_Core_x46_Term_x46_bindersOfPairs
  mov qword ptr [rbp-264], rax
  mov rax, [rbp-240]
  mov qword ptr [rbp-240], 0
  mov qword ptr [rbp-272], rax
  call rt_alloc32
  mov qword ptr [rbp-280], rax
  mov rax, [rbp-256]
  mov qword ptr [rbp-256], 0
  mov rdx, [rbp-280]
  mov qword ptr [rdx], rax
  mov rax, [rbp-264]
  mov qword ptr [rbp-264], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-272]
  mov qword ptr [rbp-272], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-280], 0
  mov qword ptr [rbp-288], rax
  mov rax, [rbp-248]
  mov qword ptr [rbp-248], 0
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
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-320], 0
  jmp .L110
  .L109:
  test r12, r12
  jne .L111
  .L109x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L112
  .L111:
  lea rdi, [rip + .Llit_13]
  add rdi, 8
  mov rsi, r12
  mov rdx, [rbp-208]
  mov qword ptr [rbp-208], 0
  call rt_trap_case
  .L112:
  .L110:
  jmp .L108
  .L107:
  test r13, r13
  jne .L113
  .L107x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L114
  .L113:
  lea rdi, [rip + .Llit_13]
  add rdi, 8
  mov rsi, r13
  mov rdx, [rbp-136]
  mov qword ptr [rbp-136], 0
  call rt_trap_case
  .L114:
  .L108:
  jmp .L106
  .L105:
  test r14, r14
  jne .L115
  .L105x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L116
  .L115:
  lea rdi, [rip + .Llit_13]
  add rdi, 8
  mov rsi, r14
  mov rdx, [rbp-56]
  mov qword ptr [rbp-56], 0
  call rt_trap_case
  .L116:
  .L106:
  .L104:
  mov rsp, rbp
  pop rbp
  pop r14
  pop r13
  pop r12
  pop rbx
  ret
.globl vuna_gv_Vunac_x46_Core_x46_Canonical_x46_decArg
vuna_gv_Vunac_x46_Core_x46_Canonical_x46_decArg:
  mov rdi, rsi
  mov rsi, rdx
  jmp vuna_Vunac_x46_Core_x46_Canonical_x46_decArg
.globl vuna_gv_Vunac_x46_Core_x46_Canonical_x46_decAlt
vuna_gv_Vunac_x46_Core_x46_Canonical_x46_decAlt:
  mov rdi, rsi
  mov rsi, rdx
  jmp vuna_Vunac_x46_Core_x46_Canonical_x46_decAlt
.globl vuna_gv_Vunac_x46_Core_x46_Canonical_x46_decBinder
vuna_gv_Vunac_x46_Core_x46_Canonical_x46_decBinder:
  mov rdi, rsi
  mov rsi, rdx
  jmp vuna_Vunac_x46_Core_x46_Canonical_x46_decBinder
.globl vuna_Vunac_x46_Core_x46_Canonical_x46_decTerm
vuna_Vunac_x46_Core_x46_Canonical_x46_decTerm:
  push rbx
  push r12
  push r13
  push r14
  push r15
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 4448
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-4448], 0
  mov qword ptr [rbp-4360], 0
  mov qword ptr [rbp-4352], 0
  mov qword ptr [rbp-4336], 0
  mov qword ptr [rbp-4224], 0
  mov qword ptr [rbp-4216], 0
  mov qword ptr [rbp-4200], 0
  mov qword ptr [rbp-4144], 0
  mov qword ptr [rbp-4136], 0
  mov qword ptr [rbp-4120], 0
  mov qword ptr [rbp-4016], 0
  mov qword ptr [rbp-4008], 0
  mov qword ptr [rbp-3992], 0
  mov qword ptr [rbp-3872], 0
  mov qword ptr [rbp-3848], 0
  mov qword ptr [rbp-3800], 0
  mov qword ptr [rbp-3776], 0
  mov qword ptr [rbp-3728], 0
  mov qword ptr [rbp-3704], 0
  mov qword ptr [rbp-3600], 0
  mov qword ptr [rbp-3576], 0
  mov qword ptr [rbp-3472], 0
  mov qword ptr [rbp-3448], 0
  mov qword ptr [rbp-3344], 0
  mov qword ptr [rbp-3320], 0
  mov qword ptr [rbp-3184], 0
  mov qword ptr [rbp-3160], 0
  mov qword ptr [rbp-3112], 0
  mov qword ptr [rbp-3088], 0
  mov qword ptr [rbp-3032], 0
  mov qword ptr [rbp-3008], 0
  mov qword ptr [rbp-2952], 0
  mov qword ptr [rbp-2928], 0
  mov qword ptr [rbp-2880], 0
  mov qword ptr [rbp-2856], 0
  mov qword ptr [rbp-2720], 0
  mov qword ptr [rbp-2696], 0
  mov qword ptr [rbp-2648], 0
  mov qword ptr [rbp-2624], 0
  mov qword ptr [rbp-2576], 0
  mov qword ptr [rbp-2552], 0
  mov qword ptr [rbp-2496], 0
  mov qword ptr [rbp-2472], 0
  mov qword ptr [rbp-2424], 0
  mov qword ptr [rbp-2400], 0
  mov qword ptr [rbp-2288], 0
  mov qword ptr [rbp-2264], 0
  mov qword ptr [rbp-2208], 0
  mov qword ptr [rbp-2184], 0
  mov qword ptr [rbp-2072], 0
  mov qword ptr [rbp-2048], 0
  mov qword ptr [rbp-1992], 0
  mov qword ptr [rbp-1968], 0
  mov qword ptr [rbp-1856], 0
  mov qword ptr [rbp-1832], 0
  mov qword ptr [rbp-1776], 0
  mov qword ptr [rbp-1752], 0
  mov qword ptr [rbp-1624], 0
  mov qword ptr [rbp-1600], 0
  mov qword ptr [rbp-1552], 0
  mov qword ptr [rbp-1528], 0
  mov qword ptr [rbp-1480], 0
  mov qword ptr [rbp-1456], 0
  mov qword ptr [rbp-1320], 0
  mov qword ptr [rbp-1296], 0
  mov qword ptr [rbp-1248], 0
  mov qword ptr [rbp-1224], 0
  mov qword ptr [rbp-1176], 0
  mov qword ptr [rbp-1152], 0
  mov qword ptr [rbp-1016], 0
  mov qword ptr [rbp-992], 0
  mov qword ptr [rbp-944], 0
  mov qword ptr [rbp-920], 0
  mov qword ptr [rbp-872], 0
  mov qword ptr [rbp-848], 0
  mov qword ptr [rbp-800], 0
  mov qword ptr [rbp-776], 0
  mov qword ptr [rbp-728], 0
  mov qword ptr [rbp-704], 0
  mov qword ptr [rbp-600], 0
  mov qword ptr [rbp-576], 0
  mov qword ptr [rbp-472], 0
  mov qword ptr [rbp-448], 0
  mov qword ptr [rbp-344], 0
  mov qword ptr [rbp-320], 0
  mov qword ptr [rbp-200], 0
  mov qword ptr [rbp-176], 0
  mov qword ptr [rbp-128], 0
  mov qword ptr [rbp-104], 0
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-16], 0
  mov rbx, rdi
  mov qword ptr [rbp-24], rsi
  .L117:
  test rbx, rbx
  jg .L118
  .L117x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L119
  .L118:
  mov rdi, rbx
  mov rsi, [rbp-24]
  mov qword ptr [rbp-24], 0
  call vuna_Vunac_x46_Base_x46_Encoding_x46_decTag
  mov qword ptr [rbp-40], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-48], rax
  cmp qword ptr [rbp-48], 1
  jne .L120
  mov rdx, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-64], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-72], rax
  mov qword ptr [rbp-64], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-80], rax
  mov rax, [rbp-72]
  cmp rax, 18
  ja .L142
  lea r11, [rip + .L141]
  jmp qword ptr [r11+rax*8]
  .p2align 3
  .L141:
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
  .quad .L137
  .quad .L138
  .quad .L139
  .quad .L140
  .L122:
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-88], rax
  mov rax, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov qword ptr [rbp-96], rax
  mov rdi, [rbp-88]
  mov rsi, rax
  mov qword ptr [rbp-96], 0
  call vuna_Vunac_x46_Base_x46_Encoding_x46_decStr
  mov qword ptr [rbp-112], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-120], rax
  cmp qword ptr [rbp-120], 1
  jne .L144
  mov rdx, [rbp-112]
  mov qword ptr [rbp-112], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-136], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-144], rax
  mov qword ptr [rbp-136], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-152], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-160], rax
  mov rax, [rbp-152]
  mov qword ptr [rbp-152], 0
  mov qword ptr [rbp-168], rax
  mov rdi, [rbp-160]
  mov rsi, rax
  mov qword ptr [rbp-168], 0
  call vuna_Vunac_x46_Base_x46_Encoding_x46_decInt
  mov qword ptr [rbp-184], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-192], rax
  cmp qword ptr [rbp-192], 1
  jne .L146
  mov rdx, [rbp-184]
  mov qword ptr [rbp-184], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-208], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-216], rax
  mov qword ptr [rbp-208], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-224], rax
  mov rax, [rbp-144]
  mov qword ptr [rbp-144], 0
  mov qword ptr [rbp-232], rax
  mov rax, [rbp-216]
  mov qword ptr [rbp-216], 0
  mov qword ptr [rbp-240], rax
  mov rax, [rip + rt_caf_Vunac_x46_Core_x46_Canonical_x46_noSpan]
  mov qword ptr [rbp-248], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-256], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-232]
  mov qword ptr [rbp-232], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-240]
  mov qword ptr [rbp-240], 0
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-248]
  mov qword ptr [rbp-248], 0
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  mov qword ptr [rbp-256], 0
  mov qword ptr [rbp-264], rax
  mov rax, [rbp-224]
  mov qword ptr [rbp-224], 0
  mov qword ptr [rbp-272], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-280], rax
  mov rax, [rbp-264]
  mov qword ptr [rbp-264], 0
  mov rdx, [rbp-280]
  mov qword ptr [rdx], rax
  mov rax, [rbp-272]
  mov qword ptr [rbp-272], 0
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-280], 0
  mov qword ptr [rbp-288], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-296], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-288]
  mov qword ptr [rbp-288], 0
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-296], 0
  jmp .L147
  .L146:
  cmp qword ptr [rbp-192], 0
  jne .L148
  .L146x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L149
  .L148:
  lea rdi, [rip + .Llit_14]
  add rdi, 8
  mov rsi, [rbp-192]
  mov rdx, [rbp-184]
  mov qword ptr [rbp-184], 0
  call rt_trap_case
  .L149:
  .L147:
  jmp .L145
  .L144:
  cmp qword ptr [rbp-120], 0
  jne .L150
  .L144x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L151
  .L150:
  lea rdi, [rip + .Llit_14]
  add rdi, 8
  mov rsi, [rbp-120]
  mov rdx, [rbp-112]
  mov qword ptr [rbp-112], 0
  call rt_trap_case
  .L151:
  .L145:
  jmp .L143
  .L123:
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-304], rax
  mov rax, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov qword ptr [rbp-312], rax
  mov rdi, [rbp-304]
  mov rsi, rax
  mov qword ptr [rbp-312], 0
  call vuna_Vunac_x46_Base_x46_Encoding_x46_decInt
  mov qword ptr [rbp-328], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-336], rax
  cmp qword ptr [rbp-336], 1
  jne .L152
  mov rdx, [rbp-328]
  mov qword ptr [rbp-328], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-352], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-360], rax
  mov qword ptr [rbp-352], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-368], rax
  mov rax, [rbp-360]
  mov qword ptr [rbp-360], 0
  mov qword ptr [rbp-376], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-384], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-376]
  mov qword ptr [rbp-376], 0
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-384], 0
  mov qword ptr [rbp-392], rax
  mov rax, [rbp-368]
  mov qword ptr [rbp-368], 0
  mov qword ptr [rbp-400], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-408], rax
  mov rax, [rbp-392]
  mov qword ptr [rbp-392], 0
  mov rdx, [rbp-408]
  mov qword ptr [rdx], rax
  mov rax, [rbp-400]
  mov qword ptr [rbp-400], 0
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-408], 0
  mov qword ptr [rbp-416], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-424], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-416]
  mov qword ptr [rbp-416], 0
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-424], 0
  jmp .L153
  .L152:
  cmp qword ptr [rbp-336], 0
  jne .L154
  .L152x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L155
  .L154:
  lea rdi, [rip + .Llit_14]
  add rdi, 8
  mov rsi, [rbp-336]
  mov rdx, [rbp-328]
  mov qword ptr [rbp-328], 0
  call rt_trap_case
  .L155:
  .L153:
  jmp .L143
  .L124:
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-432], rax
  mov rax, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov qword ptr [rbp-440], rax
  mov rdi, [rbp-432]
  mov rsi, rax
  mov qword ptr [rbp-440], 0
  call vuna_Vunac_x46_Base_x46_Encoding_x46_decStr
  mov qword ptr [rbp-456], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-464], rax
  cmp qword ptr [rbp-464], 1
  jne .L156
  mov rdx, [rbp-456]
  mov qword ptr [rbp-456], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-480], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-488], rax
  mov qword ptr [rbp-480], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-496], rax
  mov rax, [rbp-488]
  mov qword ptr [rbp-488], 0
  mov qword ptr [rbp-504], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-512], rax
  mov rdx, rax
  mov qword ptr [rdx], 2
  mov rax, [rbp-504]
  mov qword ptr [rbp-504], 0
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-512], 0
  mov qword ptr [rbp-520], rax
  mov rax, [rbp-496]
  mov qword ptr [rbp-496], 0
  mov qword ptr [rbp-528], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-536], rax
  mov rax, [rbp-520]
  mov qword ptr [rbp-520], 0
  mov rdx, [rbp-536]
  mov qword ptr [rdx], rax
  mov rax, [rbp-528]
  mov qword ptr [rbp-528], 0
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-536], 0
  mov qword ptr [rbp-544], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-552], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-544]
  mov qword ptr [rbp-544], 0
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-552], 0
  jmp .L157
  .L156:
  cmp qword ptr [rbp-464], 0
  jne .L158
  .L156x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L159
  .L158:
  lea rdi, [rip + .Llit_14]
  add rdi, 8
  mov rsi, [rbp-464]
  mov rdx, [rbp-456]
  mov qword ptr [rbp-456], 0
  call rt_trap_case
  .L159:
  .L157:
  jmp .L143
  .L125:
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-560], rax
  mov rax, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov qword ptr [rbp-568], rax
  mov rdi, [rbp-560]
  mov rsi, rax
  mov qword ptr [rbp-568], 0
  call vuna_Vunac_x46_Base_x46_Encoding_x46_decInt
  mov qword ptr [rbp-584], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-592], rax
  cmp qword ptr [rbp-592], 1
  jne .L160
  mov rdx, [rbp-584]
  mov qword ptr [rbp-584], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-608], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-616], rax
  mov qword ptr [rbp-608], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-624], rax
  mov rdi, [rbp-616]
  mov qword ptr [rbp-616], 0
  call vuna_Vunac_x46_Core_x46_Term_x46_levelOfInt
  mov qword ptr [rbp-632], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-640], rax
  mov rdx, rax
  mov qword ptr [rdx], 3
  mov rax, [rbp-632]
  mov qword ptr [rbp-632], 0
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-640], 0
  mov qword ptr [rbp-648], rax
  mov rax, [rbp-624]
  mov qword ptr [rbp-624], 0
  mov qword ptr [rbp-656], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-664], rax
  mov rax, [rbp-648]
  mov qword ptr [rbp-648], 0
  mov rdx, [rbp-664]
  mov qword ptr [rdx], rax
  mov rax, [rbp-656]
  mov qword ptr [rbp-656], 0
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-664], 0
  mov qword ptr [rbp-672], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-680], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-672]
  mov qword ptr [rbp-672], 0
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-680], 0
  jmp .L161
  .L160:
  cmp qword ptr [rbp-592], 0
  jne .L162
  .L160x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L163
  .L162:
  lea rdi, [rip + .Llit_14]
  add rdi, 8
  mov rsi, [rbp-592]
  mov rdx, [rbp-584]
  mov qword ptr [rbp-584], 0
  call rt_trap_case
  .L163:
  .L161:
  jmp .L143
  .L126:
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-688], rax
  mov rax, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov qword ptr [rbp-696], rax
  mov rdi, [rbp-688]
  mov rsi, rax
  mov qword ptr [rbp-696], 0
  call vuna_Vunac_x46_Base_x46_Encoding_x46_decStr
  mov qword ptr [rbp-712], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-720], rax
  cmp qword ptr [rbp-720], 1
  jne .L164
  mov rdx, [rbp-712]
  mov qword ptr [rbp-712], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-736], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-744], rax
  mov qword ptr [rbp-736], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-752], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-760], rax
  mov rax, [rbp-752]
  mov qword ptr [rbp-752], 0
  mov qword ptr [rbp-768], rax
  mov rdi, [rbp-760]
  mov rsi, rax
  mov qword ptr [rbp-768], 0
  call vuna_Vunac_x46_Base_x46_Encoding_x46_decBool
  mov qword ptr [rbp-784], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-792], rax
  cmp qword ptr [rbp-792], 1
  jne .L166
  mov rdx, [rbp-784]
  mov qword ptr [rbp-784], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-808], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-816], rax
  mov qword ptr [rbp-808], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-824], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-832], rax
  mov rax, [rbp-824]
  mov qword ptr [rbp-824], 0
  mov qword ptr [rbp-840], rax
  mov rdi, [rbp-832]
  mov rsi, rax
  mov qword ptr [rbp-840], 0
  call vuna_Vunac_x46_Core_x46_Canonical_x46_decRig
  mov qword ptr [rbp-856], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-864], rax
  cmp qword ptr [rbp-864], 1
  jne .L168
  mov rdx, [rbp-856]
  mov qword ptr [rbp-856], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-880], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-888], rax
  mov qword ptr [rbp-880], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-896], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-904], rax
  mov rax, [rbp-896]
  mov qword ptr [rbp-896], 0
  mov qword ptr [rbp-912], rax
  mov rdi, [rbp-904]
  mov rsi, rax
  mov qword ptr [rbp-912], 0
  call vuna_Vunac_x46_Core_x46_Canonical_x46_decTerm
  mov qword ptr [rbp-928], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-936], rax
  cmp qword ptr [rbp-936], 1
  jne .L170
  mov rdx, [rbp-928]
  mov qword ptr [rbp-928], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-952], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-960], rax
  mov qword ptr [rbp-952], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-968], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-976], rax
  mov rax, [rbp-968]
  mov qword ptr [rbp-968], 0
  mov qword ptr [rbp-984], rax
  mov rdi, [rbp-976]
  mov rsi, rax
  mov qword ptr [rbp-984], 0
  call vuna_Vunac_x46_Core_x46_Canonical_x46_decTerm
  mov qword ptr [rbp-1000], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-1008], rax
  cmp qword ptr [rbp-1008], 1
  jne .L172
  mov rdx, [rbp-1000]
  mov qword ptr [rbp-1000], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-1024], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-1032], rax
  mov qword ptr [rbp-1024], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-1040], rax
  mov rax, [rbp-744]
  mov qword ptr [rbp-744], 0
  mov qword ptr [rbp-1048], rax
  mov rax, [rbp-816]
  mov qword ptr [rbp-816], 0
  mov qword ptr [rbp-1056], rax
  mov rax, [rbp-888]
  mov qword ptr [rbp-888], 0
  mov qword ptr [rbp-1064], rax
  mov rax, [rbp-960]
  mov qword ptr [rbp-960], 0
  mov qword ptr [rbp-1072], rax
  mov rax, [rbp-1032]
  mov qword ptr [rbp-1032], 0
  mov qword ptr [rbp-1080], rax
  mov rdi, 48
  call rt_alloc_fast
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-1088], rax
  mov rdx, rax
  mov qword ptr [rdx], 4
  mov rax, [rbp-1048]
  mov qword ptr [rbp-1048], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1056]
  mov qword ptr [rbp-1056], 0
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-1064]
  mov qword ptr [rbp-1064], 0
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-1072]
  mov qword ptr [rbp-1072], 0
  mov qword ptr [rdx+32], rax
  mov rax, [rbp-1080]
  mov qword ptr [rbp-1080], 0
  mov qword ptr [rdx+40], rax
  mov rax, rdx
  mov qword ptr [rbp-1088], 0
  mov qword ptr [rbp-1096], rax
  mov rax, [rbp-1040]
  mov qword ptr [rbp-1040], 0
  mov qword ptr [rbp-1104], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1112], rax
  mov rax, [rbp-1096]
  mov qword ptr [rbp-1096], 0
  mov rdx, [rbp-1112]
  mov qword ptr [rdx], rax
  mov rax, [rbp-1104]
  mov qword ptr [rbp-1104], 0
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-1112], 0
  mov qword ptr [rbp-1120], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1128], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1120]
  mov qword ptr [rbp-1120], 0
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-1128], 0
  jmp .L173
  .L172:
  cmp qword ptr [rbp-1008], 0
  jne .L174
  .L172x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L175
  .L174:
  lea rdi, [rip + .Llit_14]
  add rdi, 8
  mov rsi, [rbp-1008]
  mov rdx, [rbp-1000]
  mov qword ptr [rbp-1000], 0
  call rt_trap_case
  .L175:
  .L173:
  jmp .L171
  .L170:
  cmp qword ptr [rbp-936], 0
  jne .L176
  .L170x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L177
  .L176:
  lea rdi, [rip + .Llit_14]
  add rdi, 8
  mov rsi, [rbp-936]
  mov rdx, [rbp-928]
  mov qword ptr [rbp-928], 0
  call rt_trap_case
  .L177:
  .L171:
  jmp .L169
  .L168:
  cmp qword ptr [rbp-864], 0
  jne .L178
  .L168x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L179
  .L178:
  lea rdi, [rip + .Llit_14]
  add rdi, 8
  mov rsi, [rbp-864]
  mov rdx, [rbp-856]
  mov qword ptr [rbp-856], 0
  call rt_trap_case
  .L179:
  .L169:
  jmp .L167
  .L166:
  cmp qword ptr [rbp-792], 0
  jne .L180
  .L166x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L181
  .L180:
  lea rdi, [rip + .Llit_14]
  add rdi, 8
  mov rsi, [rbp-792]
  mov rdx, [rbp-784]
  mov qword ptr [rbp-784], 0
  call rt_trap_case
  .L181:
  .L167:
  jmp .L165
  .L164:
  cmp qword ptr [rbp-720], 0
  jne .L182
  .L164x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L183
  .L182:
  lea rdi, [rip + .Llit_14]
  add rdi, 8
  mov rsi, [rbp-720]
  mov rdx, [rbp-712]
  mov qword ptr [rbp-712], 0
  call rt_trap_case
  .L183:
  .L165:
  jmp .L143
  .L127:
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-1136], rax
  mov rax, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov qword ptr [rbp-1144], rax
  mov rdi, [rbp-1136]
  mov rsi, rax
  mov qword ptr [rbp-1144], 0
  call vuna_Vunac_x46_Base_x46_Encoding_x46_decStr
  mov qword ptr [rbp-1160], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-1168], rax
  cmp qword ptr [rbp-1168], 1
  jne .L184
  mov rdx, [rbp-1160]
  mov qword ptr [rbp-1160], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-1184], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-1192], rax
  mov qword ptr [rbp-1184], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-1200], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-1208], rax
  mov rax, [rbp-1200]
  mov qword ptr [rbp-1200], 0
  mov qword ptr [rbp-1216], rax
  mov rdi, [rbp-1208]
  mov rsi, rax
  mov qword ptr [rbp-1216], 0
  call vuna_Vunac_x46_Core_x46_Canonical_x46_decRig
  mov qword ptr [rbp-1232], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-1240], rax
  cmp qword ptr [rbp-1240], 1
  jne .L186
  mov rdx, [rbp-1232]
  mov qword ptr [rbp-1232], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-1256], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-1264], rax
  mov qword ptr [rbp-1256], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-1272], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-1280], rax
  mov rax, [rbp-1272]
  mov qword ptr [rbp-1272], 0
  mov qword ptr [rbp-1288], rax
  mov rdi, [rbp-1280]
  mov rsi, rax
  mov qword ptr [rbp-1288], 0
  call vuna_Vunac_x46_Core_x46_Canonical_x46_decTerm
  mov qword ptr [rbp-1304], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-1312], rax
  cmp qword ptr [rbp-1312], 1
  jne .L188
  mov rdx, [rbp-1304]
  mov qword ptr [rbp-1304], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-1328], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-1336], rax
  mov qword ptr [rbp-1328], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-1344], rax
  mov rax, [rbp-1192]
  mov qword ptr [rbp-1192], 0
  mov qword ptr [rbp-1352], rax
  mov rax, [rbp-1264]
  mov qword ptr [rbp-1264], 0
  mov qword ptr [rbp-1360], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-1368], rax
  mov rax, [rip + rt_caf_Vunac_x46_Core_x46_Canonical_x46_noSpan]
  mov qword ptr [rbp-1376], rax
  mov rax, [rbp-1336]
  mov qword ptr [rbp-1336], 0
  mov qword ptr [rbp-1384], rax
  mov rdi, 48
  call rt_alloc_fast
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-1392], rax
  mov rdx, rax
  mov qword ptr [rdx], 5
  mov rax, [rbp-1352]
  mov qword ptr [rbp-1352], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1360]
  mov qword ptr [rbp-1360], 0
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-1368]
  mov qword ptr [rbp-1368], 0
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-1376]
  mov qword ptr [rbp-1376], 0
  mov qword ptr [rdx+32], rax
  mov rax, [rbp-1384]
  mov qword ptr [rbp-1384], 0
  mov qword ptr [rdx+40], rax
  mov rax, rdx
  mov qword ptr [rbp-1392], 0
  mov qword ptr [rbp-1400], rax
  mov rax, [rbp-1344]
  mov qword ptr [rbp-1344], 0
  mov qword ptr [rbp-1408], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1416], rax
  mov rax, [rbp-1400]
  mov qword ptr [rbp-1400], 0
  mov rdx, [rbp-1416]
  mov qword ptr [rdx], rax
  mov rax, [rbp-1408]
  mov qword ptr [rbp-1408], 0
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-1416], 0
  mov qword ptr [rbp-1424], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1432], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1424]
  mov qword ptr [rbp-1424], 0
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-1432], 0
  jmp .L189
  .L188:
  cmp qword ptr [rbp-1312], 0
  jne .L190
  .L188x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L191
  .L190:
  lea rdi, [rip + .Llit_14]
  add rdi, 8
  mov rsi, [rbp-1312]
  mov rdx, [rbp-1304]
  mov qword ptr [rbp-1304], 0
  call rt_trap_case
  .L191:
  .L189:
  jmp .L187
  .L186:
  cmp qword ptr [rbp-1240], 0
  jne .L192
  .L186x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L193
  .L192:
  lea rdi, [rip + .Llit_14]
  add rdi, 8
  mov rsi, [rbp-1240]
  mov rdx, [rbp-1232]
  mov qword ptr [rbp-1232], 0
  call rt_trap_case
  .L193:
  .L187:
  jmp .L185
  .L184:
  cmp qword ptr [rbp-1168], 0
  jne .L194
  .L184x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L195
  .L194:
  lea rdi, [rip + .Llit_14]
  add rdi, 8
  mov rsi, [rbp-1168]
  mov rdx, [rbp-1160]
  mov qword ptr [rbp-1160], 0
  call rt_trap_case
  .L195:
  .L185:
  jmp .L143
  .L128:
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-1440], rax
  mov rax, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov qword ptr [rbp-1448], rax
  mov rdi, [rbp-1440]
  mov rsi, rax
  mov qword ptr [rbp-1448], 0
  call vuna_Vunac_x46_Core_x46_Canonical_x46_decTerm
  mov qword ptr [rbp-1464], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-1472], rax
  cmp qword ptr [rbp-1472], 1
  jne .L196
  mov rdx, [rbp-1464]
  mov qword ptr [rbp-1464], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-1488], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-1496], rax
  mov qword ptr [rbp-1488], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-1504], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-1512], rax
  mov rax, [rbp-1504]
  mov qword ptr [rbp-1504], 0
  mov qword ptr [rbp-1520], rax
  mov rdi, [rbp-1512]
  mov rsi, rax
  mov qword ptr [rbp-1520], 0
  call vuna_Vunac_x46_Core_x46_Canonical_x46_decTerm
  mov qword ptr [rbp-1536], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-1544], rax
  cmp qword ptr [rbp-1544], 1
  jne .L198
  mov rdx, [rbp-1536]
  mov qword ptr [rbp-1536], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-1560], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-1568], rax
  mov qword ptr [rbp-1560], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-1576], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-1584], rax
  mov rax, [rbp-1576]
  mov qword ptr [rbp-1576], 0
  mov qword ptr [rbp-1592], rax
  mov rdi, [rbp-1584]
  mov rsi, rax
  mov qword ptr [rbp-1592], 0
  call vuna_Vunac_x46_Core_x46_Canonical_x46_decRig
  mov qword ptr [rbp-1608], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-1616], rax
  cmp qword ptr [rbp-1616], 1
  jne .L200
  mov rdx, [rbp-1608]
  mov qword ptr [rbp-1608], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-1632], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-1640], rax
  mov qword ptr [rbp-1632], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-1648], rax
  mov rax, [rbp-1496]
  mov qword ptr [rbp-1496], 0
  mov qword ptr [rbp-1656], rax
  mov rax, [rbp-1568]
  mov qword ptr [rbp-1568], 0
  mov qword ptr [rbp-1664], rax
  mov rax, [rbp-1640]
  mov qword ptr [rbp-1640], 0
  mov qword ptr [rbp-1672], rax
  mov rax, [rip + rt_caf_Vunac_x46_Core_x46_Canonical_x46_noSpan]
  mov qword ptr [rbp-1680], rax
  mov rdi, 40
  call rt_alloc_fast
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-1688], rax
  mov rdx, rax
  mov qword ptr [rdx], 6
  mov rax, [rbp-1656]
  mov qword ptr [rbp-1656], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1664]
  mov qword ptr [rbp-1664], 0
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-1672]
  mov qword ptr [rbp-1672], 0
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-1680]
  mov qword ptr [rbp-1680], 0
  mov qword ptr [rdx+32], rax
  mov rax, rdx
  mov qword ptr [rbp-1688], 0
  mov qword ptr [rbp-1696], rax
  mov rax, [rbp-1648]
  mov qword ptr [rbp-1648], 0
  mov qword ptr [rbp-1704], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1712], rax
  mov rax, [rbp-1696]
  mov qword ptr [rbp-1696], 0
  mov rdx, [rbp-1712]
  mov qword ptr [rdx], rax
  mov rax, [rbp-1704]
  mov qword ptr [rbp-1704], 0
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-1712], 0
  mov qword ptr [rbp-1720], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1728], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1720]
  mov qword ptr [rbp-1720], 0
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-1728], 0
  jmp .L201
  .L200:
  cmp qword ptr [rbp-1616], 0
  jne .L202
  .L200x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L203
  .L202:
  lea rdi, [rip + .Llit_14]
  add rdi, 8
  mov rsi, [rbp-1616]
  mov rdx, [rbp-1608]
  mov qword ptr [rbp-1608], 0
  call rt_trap_case
  .L203:
  .L201:
  jmp .L199
  .L198:
  cmp qword ptr [rbp-1544], 0
  jne .L204
  .L198x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L205
  .L204:
  lea rdi, [rip + .Llit_14]
  add rdi, 8
  mov rsi, [rbp-1544]
  mov rdx, [rbp-1536]
  mov qword ptr [rbp-1536], 0
  call rt_trap_case
  .L205:
  .L199:
  jmp .L197
  .L196:
  cmp qword ptr [rbp-1472], 0
  jne .L206
  .L196x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L207
  .L206:
  lea rdi, [rip + .Llit_14]
  add rdi, 8
  mov rsi, [rbp-1472]
  mov rdx, [rbp-1464]
  mov qword ptr [rbp-1464], 0
  call rt_trap_case
  .L207:
  .L197:
  jmp .L143
  .L129:
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-1736], rax
  mov rax, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov qword ptr [rbp-1744], rax
  mov rdi, [rbp-1736]
  mov rsi, rax
  mov qword ptr [rbp-1744], 0
  call vuna_Vunac_x46_Base_x46_Encoding_x46_decStr
  mov qword ptr [rbp-1760], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-1768], rax
  cmp qword ptr [rbp-1768], 1
  jne .L208
  mov rdx, [rbp-1760]
  mov qword ptr [rbp-1760], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-1784], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-1792], rax
  mov qword ptr [rbp-1784], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-1800], rax
  lea rax, [rip + vuna_static_vuna_gv_Vunac_x46_Core_x46_Canonical_x46_decArg_2]
  mov qword ptr [rbp-1808], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-1816], rax
  mov rax, [rbp-1800]
  mov qword ptr [rbp-1800], 0
  mov qword ptr [rbp-1824], rax
  mov rdi, [rbp-1808]
  mov qword ptr [rbp-1808], 0
  mov rsi, [rbp-1816]
  mov rdx, rax
  mov qword ptr [rbp-1824], 0
  call vuna_Vunac_x46_Base_x46_Encoding_x46_decList
  mov qword ptr [rbp-1840], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-1848], rax
  cmp qword ptr [rbp-1848], 1
  jne .L210
  mov rdx, [rbp-1840]
  mov qword ptr [rbp-1840], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-1864], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-1872], rax
  mov qword ptr [rbp-1864], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-1880], rax
  mov rax, [rbp-1792]
  mov qword ptr [rbp-1792], 0
  mov qword ptr [rbp-1888], rax
  mov rax, [rbp-1872]
  mov qword ptr [rbp-1872], 0
  mov qword ptr [rbp-1896], rax
  call rt_alloc32
  mov qword ptr [rbp-1904], rax
  mov rdx, rax
  mov qword ptr [rdx], 7
  mov rax, [rbp-1888]
  mov qword ptr [rbp-1888], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1896]
  mov qword ptr [rbp-1896], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-1904], 0
  mov qword ptr [rbp-1912], rax
  mov rax, [rbp-1880]
  mov qword ptr [rbp-1880], 0
  mov qword ptr [rbp-1920], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1928], rax
  mov rax, [rbp-1912]
  mov qword ptr [rbp-1912], 0
  mov rdx, [rbp-1928]
  mov qword ptr [rdx], rax
  mov rax, [rbp-1920]
  mov qword ptr [rbp-1920], 0
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-1928], 0
  mov qword ptr [rbp-1936], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1944], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1936]
  mov qword ptr [rbp-1936], 0
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-1944], 0
  jmp .L211
  .L210:
  cmp qword ptr [rbp-1848], 0
  jne .L212
  .L210x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L213
  .L212:
  lea rdi, [rip + .Llit_14]
  add rdi, 8
  mov rsi, [rbp-1848]
  mov rdx, [rbp-1840]
  mov qword ptr [rbp-1840], 0
  call rt_trap_case
  .L213:
  .L211:
  jmp .L209
  .L208:
  cmp qword ptr [rbp-1768], 0
  jne .L214
  .L208x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L215
  .L214:
  lea rdi, [rip + .Llit_14]
  add rdi, 8
  mov rsi, [rbp-1768]
  mov rdx, [rbp-1760]
  mov qword ptr [rbp-1760], 0
  call rt_trap_case
  .L215:
  .L209:
  jmp .L143
  .L130:
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-1952], rax
  mov rax, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov qword ptr [rbp-1960], rax
  mov rdi, [rbp-1952]
  mov rsi, rax
  mov qword ptr [rbp-1960], 0
  call vuna_Vunac_x46_Base_x46_Encoding_x46_decStr
  mov qword ptr [rbp-1976], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-1984], rax
  cmp qword ptr [rbp-1984], 1
  jne .L216
  mov rdx, [rbp-1976]
  mov qword ptr [rbp-1976], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-2000], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-2008], rax
  mov qword ptr [rbp-2000], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-2016], rax
  lea rax, [rip + vuna_static_vuna_gv_Vunac_x46_Core_x46_Canonical_x46_decArg_2]
  mov qword ptr [rbp-2024], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-2032], rax
  mov rax, [rbp-2016]
  mov qword ptr [rbp-2016], 0
  mov qword ptr [rbp-2040], rax
  mov rdi, [rbp-2024]
  mov qword ptr [rbp-2024], 0
  mov rsi, [rbp-2032]
  mov rdx, rax
  mov qword ptr [rbp-2040], 0
  call vuna_Vunac_x46_Base_x46_Encoding_x46_decList
  mov qword ptr [rbp-2056], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-2064], rax
  cmp qword ptr [rbp-2064], 1
  jne .L218
  mov rdx, [rbp-2056]
  mov qword ptr [rbp-2056], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-2080], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-2088], rax
  mov qword ptr [rbp-2080], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-2096], rax
  mov rax, [rbp-2008]
  mov qword ptr [rbp-2008], 0
  mov qword ptr [rbp-2104], rax
  mov rax, [rbp-2088]
  mov qword ptr [rbp-2088], 0
  mov qword ptr [rbp-2112], rax
  call rt_alloc32
  mov qword ptr [rbp-2120], rax
  mov rdx, rax
  mov qword ptr [rdx], 8
  mov rax, [rbp-2104]
  mov qword ptr [rbp-2104], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-2112]
  mov qword ptr [rbp-2112], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-2120], 0
  mov qword ptr [rbp-2128], rax
  mov rax, [rbp-2096]
  mov qword ptr [rbp-2096], 0
  mov qword ptr [rbp-2136], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-2144], rax
  mov rax, [rbp-2128]
  mov qword ptr [rbp-2128], 0
  mov rdx, [rbp-2144]
  mov qword ptr [rdx], rax
  mov rax, [rbp-2136]
  mov qword ptr [rbp-2136], 0
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-2144], 0
  mov qword ptr [rbp-2152], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-2160], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-2152]
  mov qword ptr [rbp-2152], 0
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-2160], 0
  jmp .L219
  .L218:
  cmp qword ptr [rbp-2064], 0
  jne .L220
  .L218x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L221
  .L220:
  lea rdi, [rip + .Llit_14]
  add rdi, 8
  mov rsi, [rbp-2064]
  mov rdx, [rbp-2056]
  mov qword ptr [rbp-2056], 0
  call rt_trap_case
  .L221:
  .L219:
  jmp .L217
  .L216:
  cmp qword ptr [rbp-1984], 0
  jne .L222
  .L216x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L223
  .L222:
  lea rdi, [rip + .Llit_14]
  add rdi, 8
  mov rsi, [rbp-1984]
  mov rdx, [rbp-1976]
  mov qword ptr [rbp-1976], 0
  call rt_trap_case
  .L223:
  .L217:
  jmp .L143
  .L131:
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-2168], rax
  mov rax, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov qword ptr [rbp-2176], rax
  mov rdi, [rbp-2168]
  mov rsi, rax
  mov qword ptr [rbp-2176], 0
  call vuna_Vunac_x46_Core_x46_Canonical_x46_decTerm
  mov qword ptr [rbp-2192], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-2200], rax
  cmp qword ptr [rbp-2200], 1
  jne .L224
  mov rdx, [rbp-2192]
  mov qword ptr [rbp-2192], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-2216], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-2224], rax
  mov qword ptr [rbp-2216], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-2232], rax
  lea rax, [rip + vuna_static_vuna_gv_Vunac_x46_Core_x46_Canonical_x46_decAlt_2]
  mov qword ptr [rbp-2240], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-2248], rax
  mov rax, [rbp-2232]
  mov qword ptr [rbp-2232], 0
  mov qword ptr [rbp-2256], rax
  mov rdi, [rbp-2240]
  mov qword ptr [rbp-2240], 0
  mov rsi, [rbp-2248]
  mov rdx, rax
  mov qword ptr [rbp-2256], 0
  call vuna_Vunac_x46_Base_x46_Encoding_x46_decList
  mov qword ptr [rbp-2272], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-2280], rax
  cmp qword ptr [rbp-2280], 1
  jne .L226
  mov rdx, [rbp-2272]
  mov qword ptr [rbp-2272], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-2296], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-2304], rax
  mov qword ptr [rbp-2296], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-2312], rax
  mov rax, [rbp-2224]
  mov qword ptr [rbp-2224], 0
  mov qword ptr [rbp-2320], rax
  mov rax, [rbp-2304]
  mov qword ptr [rbp-2304], 0
  mov qword ptr [rbp-2328], rax
  call rt_alloc32
  mov qword ptr [rbp-2336], rax
  mov rdx, rax
  mov qword ptr [rdx], 9
  mov rax, [rbp-2320]
  mov qword ptr [rbp-2320], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-2328]
  mov qword ptr [rbp-2328], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-2336], 0
  mov qword ptr [rbp-2344], rax
  mov rax, [rbp-2312]
  mov qword ptr [rbp-2312], 0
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
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-2376], 0
  jmp .L227
  .L226:
  cmp qword ptr [rbp-2280], 0
  jne .L228
  .L226x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L229
  .L228:
  lea rdi, [rip + .Llit_14]
  add rdi, 8
  mov rsi, [rbp-2280]
  mov rdx, [rbp-2272]
  mov qword ptr [rbp-2272], 0
  call rt_trap_case
  .L229:
  .L227:
  jmp .L225
  .L224:
  cmp qword ptr [rbp-2200], 0
  jne .L230
  .L224x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L231
  .L230:
  lea rdi, [rip + .Llit_14]
  add rdi, 8
  mov rsi, [rbp-2200]
  mov rdx, [rbp-2192]
  mov qword ptr [rbp-2192], 0
  call rt_trap_case
  .L231:
  .L225:
  jmp .L143
  .L132:
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-2384], rax
  mov rax, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov qword ptr [rbp-2392], rax
  mov rdi, [rbp-2384]
  mov rsi, rax
  mov qword ptr [rbp-2392], 0
  call vuna_Vunac_x46_Core_x46_Canonical_x46_decTerm
  mov qword ptr [rbp-2408], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-2416], rax
  cmp qword ptr [rbp-2416], 1
  jne .L232
  mov rdx, [rbp-2408]
  mov qword ptr [rbp-2408], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-2432], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-2440], rax
  mov qword ptr [rbp-2432], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-2448], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-2456], rax
  mov rax, [rbp-2448]
  mov qword ptr [rbp-2448], 0
  mov qword ptr [rbp-2464], rax
  mov rdi, [rbp-2456]
  mov rsi, rax
  mov qword ptr [rbp-2464], 0
  call vuna_Vunac_x46_Base_x46_Encoding_x46_decStr
  mov qword ptr [rbp-2480], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-2488], rax
  cmp qword ptr [rbp-2488], 1
  jne .L234
  mov rdx, [rbp-2480]
  mov qword ptr [rbp-2480], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-2504], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-2512], rax
  mov qword ptr [rbp-2504], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-2520], rax
  lea rax, [rip + vuna_static_vuna_gv_Vunac_x46_Core_x46_Canonical_x46_decBinder_2]
  mov qword ptr [rbp-2528], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-2536], rax
  mov rax, [rbp-2520]
  mov qword ptr [rbp-2520], 0
  mov qword ptr [rbp-2544], rax
  mov rdi, [rbp-2528]
  mov qword ptr [rbp-2528], 0
  mov rsi, [rbp-2536]
  mov rdx, rax
  mov qword ptr [rbp-2544], 0
  call vuna_Vunac_x46_Base_x46_Encoding_x46_decList
  mov qword ptr [rbp-2560], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-2568], rax
  cmp qword ptr [rbp-2568], 1
  jne .L236
  mov rdx, [rbp-2560]
  mov qword ptr [rbp-2560], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-2584], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-2592], rax
  mov qword ptr [rbp-2584], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-2600], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-2608], rax
  mov rax, [rbp-2600]
  mov qword ptr [rbp-2600], 0
  mov qword ptr [rbp-2616], rax
  mov rdi, [rbp-2608]
  mov rsi, rax
  mov qword ptr [rbp-2616], 0
  call vuna_Vunac_x46_Base_x46_Encoding_x46_decInt
  mov qword ptr [rbp-2632], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-2640], rax
  cmp qword ptr [rbp-2640], 1
  jne .L238
  mov rdx, [rbp-2632]
  mov qword ptr [rbp-2632], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-2656], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-2664], rax
  mov qword ptr [rbp-2656], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-2672], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-2680], rax
  mov rax, [rbp-2672]
  mov qword ptr [rbp-2672], 0
  mov qword ptr [rbp-2688], rax
  mov rdi, [rbp-2680]
  mov rsi, rax
  mov qword ptr [rbp-2688], 0
  call vuna_Vunac_x46_Base_x46_Encoding_x46_decInt
  mov qword ptr [rbp-2704], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-2712], rax
  cmp qword ptr [rbp-2712], 1
  jne .L240
  mov rdx, [rbp-2704]
  mov qword ptr [rbp-2704], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-2728], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-2736], rax
  mov qword ptr [rbp-2728], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-2744], rax
  mov rax, [rbp-2440]
  mov qword ptr [rbp-2440], 0
  mov qword ptr [rbp-2752], rax
  mov rax, [rbp-2512]
  mov qword ptr [rbp-2512], 0
  mov qword ptr [rbp-2760], rax
  mov rax, [rbp-2592]
  mov qword ptr [rbp-2592], 0
  mov qword ptr [rbp-2768], rax
  mov rax, [rbp-2664]
  mov qword ptr [rbp-2664], 0
  mov qword ptr [rbp-2776], rax
  mov rax, [rbp-2736]
  mov qword ptr [rbp-2736], 0
  mov qword ptr [rbp-2784], rax
  mov rdi, 48
  call rt_alloc_fast
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-2792], rax
  mov rdx, rax
  mov qword ptr [rdx], 10
  mov rax, [rbp-2752]
  mov qword ptr [rbp-2752], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-2760]
  mov qword ptr [rbp-2760], 0
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-2768]
  mov qword ptr [rbp-2768], 0
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-2776]
  mov qword ptr [rbp-2776], 0
  mov qword ptr [rdx+32], rax
  mov rax, [rbp-2784]
  mov qword ptr [rbp-2784], 0
  mov qword ptr [rdx+40], rax
  mov rax, rdx
  mov qword ptr [rbp-2792], 0
  mov qword ptr [rbp-2800], rax
  mov rax, [rbp-2744]
  mov qword ptr [rbp-2744], 0
  mov qword ptr [rbp-2808], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-2816], rax
  mov rax, [rbp-2800]
  mov qword ptr [rbp-2800], 0
  mov rdx, [rbp-2816]
  mov qword ptr [rdx], rax
  mov rax, [rbp-2808]
  mov qword ptr [rbp-2808], 0
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-2816], 0
  mov qword ptr [rbp-2824], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-2832], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-2824]
  mov qword ptr [rbp-2824], 0
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-2832], 0
  jmp .L241
  .L240:
  cmp qword ptr [rbp-2712], 0
  jne .L242
  .L240x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L243
  .L242:
  lea rdi, [rip + .Llit_14]
  add rdi, 8
  mov rsi, [rbp-2712]
  mov rdx, [rbp-2704]
  mov qword ptr [rbp-2704], 0
  call rt_trap_case
  .L243:
  .L241:
  jmp .L239
  .L238:
  cmp qword ptr [rbp-2640], 0
  jne .L244
  .L238x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L245
  .L244:
  lea rdi, [rip + .Llit_14]
  add rdi, 8
  mov rsi, [rbp-2640]
  mov rdx, [rbp-2632]
  mov qword ptr [rbp-2632], 0
  call rt_trap_case
  .L245:
  .L239:
  jmp .L237
  .L236:
  cmp qword ptr [rbp-2568], 0
  jne .L246
  .L236x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L247
  .L246:
  lea rdi, [rip + .Llit_14]
  add rdi, 8
  mov rsi, [rbp-2568]
  mov rdx, [rbp-2560]
  mov qword ptr [rbp-2560], 0
  call rt_trap_case
  .L247:
  .L237:
  jmp .L235
  .L234:
  cmp qword ptr [rbp-2488], 0
  jne .L248
  .L234x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L249
  .L248:
  lea rdi, [rip + .Llit_14]
  add rdi, 8
  mov rsi, [rbp-2488]
  mov rdx, [rbp-2480]
  mov qword ptr [rbp-2480], 0
  call rt_trap_case
  .L249:
  .L235:
  jmp .L233
  .L232:
  cmp qword ptr [rbp-2416], 0
  jne .L250
  .L232x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L251
  .L250:
  lea rdi, [rip + .Llit_14]
  add rdi, 8
  mov rsi, [rbp-2416]
  mov rdx, [rbp-2408]
  mov qword ptr [rbp-2408], 0
  call rt_trap_case
  .L251:
  .L233:
  jmp .L143
  .L133:
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-2840], rax
  mov rax, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov qword ptr [rbp-2848], rax
  mov rdi, [rbp-2840]
  mov rsi, rax
  mov qword ptr [rbp-2848], 0
  call vuna_Vunac_x46_Core_x46_Canonical_x46_decTerm
  mov qword ptr [rbp-2864], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-2872], rax
  cmp qword ptr [rbp-2872], 1
  jne .L252
  mov rdx, [rbp-2864]
  mov qword ptr [rbp-2864], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-2888], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-2896], rax
  mov qword ptr [rbp-2888], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-2904], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-2912], rax
  mov rax, [rbp-2904]
  mov qword ptr [rbp-2904], 0
  mov qword ptr [rbp-2920], rax
  mov rdi, [rbp-2912]
  mov rsi, rax
  mov qword ptr [rbp-2920], 0
  call vuna_Vunac_x46_Base_x46_Encoding_x46_decStr
  mov qword ptr [rbp-2936], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-2944], rax
  cmp qword ptr [rbp-2944], 1
  jne .L254
  mov rdx, [rbp-2936]
  mov qword ptr [rbp-2936], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-2960], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-2968], rax
  mov qword ptr [rbp-2960], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-2976], rax
  lea rax, [rip + vuna_static_vuna_gv_Vunac_x46_Core_x46_Canonical_x46_decBinder_2]
  mov qword ptr [rbp-2984], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-2992], rax
  mov rax, [rbp-2976]
  mov qword ptr [rbp-2976], 0
  mov qword ptr [rbp-3000], rax
  mov rdi, [rbp-2984]
  mov qword ptr [rbp-2984], 0
  mov rsi, [rbp-2992]
  mov rdx, rax
  mov qword ptr [rbp-3000], 0
  call vuna_Vunac_x46_Base_x46_Encoding_x46_decList
  mov qword ptr [rbp-3016], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-3024], rax
  cmp qword ptr [rbp-3024], 1
  jne .L256
  mov rdx, [rbp-3016]
  mov qword ptr [rbp-3016], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-3040], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-3048], rax
  mov qword ptr [rbp-3040], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-3056], rax
  lea rax, [rip + vuna_static_vuna_gv_Vunac_x46_Base_x46_Encoding_x46_decInt_2]
  mov qword ptr [rbp-3064], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-3072], rax
  mov rax, [rbp-3056]
  mov qword ptr [rbp-3056], 0
  mov qword ptr [rbp-3080], rax
  mov rdi, [rbp-3064]
  mov qword ptr [rbp-3064], 0
  mov rsi, [rbp-3072]
  mov rdx, rax
  mov qword ptr [rbp-3080], 0
  call vuna_Vunac_x46_Base_x46_Encoding_x46_decList
  mov qword ptr [rbp-3096], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-3104], rax
  cmp qword ptr [rbp-3104], 1
  jne .L258
  mov rdx, [rbp-3096]
  mov qword ptr [rbp-3096], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-3120], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-3128], rax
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
  call vuna_Vunac_x46_Core_x46_Canonical_x46_decTerm
  mov qword ptr [rbp-3168], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-3176], rax
  cmp qword ptr [rbp-3176], 1
  jne .L260
  mov rdx, [rbp-3168]
  mov qword ptr [rbp-3168], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-3192], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-3200], rax
  mov qword ptr [rbp-3192], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-3208], rax
  mov rax, [rbp-2896]
  mov qword ptr [rbp-2896], 0
  mov qword ptr [rbp-3216], rax
  mov rax, [rbp-2968]
  mov qword ptr [rbp-2968], 0
  mov qword ptr [rbp-3224], rax
  mov rax, [rbp-3048]
  mov qword ptr [rbp-3048], 0
  mov qword ptr [rbp-3232], rax
  mov rax, [rbp-3128]
  mov qword ptr [rbp-3128], 0
  mov qword ptr [rbp-3240], rax
  mov rax, [rbp-3200]
  mov qword ptr [rbp-3200], 0
  mov qword ptr [rbp-3248], rax
  mov rdi, 48
  call rt_alloc_fast
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-3256], rax
  mov rdx, rax
  mov qword ptr [rdx], 11
  mov rax, [rbp-3216]
  mov qword ptr [rbp-3216], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-3224]
  mov qword ptr [rbp-3224], 0
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-3232]
  mov qword ptr [rbp-3232], 0
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-3240]
  mov qword ptr [rbp-3240], 0
  mov qword ptr [rdx+32], rax
  mov rax, [rbp-3248]
  mov qword ptr [rbp-3248], 0
  mov qword ptr [rdx+40], rax
  mov rax, rdx
  mov qword ptr [rbp-3256], 0
  mov qword ptr [rbp-3264], rax
  mov rax, [rbp-3208]
  mov qword ptr [rbp-3208], 0
  mov qword ptr [rbp-3272], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-3280], rax
  mov rax, [rbp-3264]
  mov qword ptr [rbp-3264], 0
  mov rdx, [rbp-3280]
  mov qword ptr [rdx], rax
  mov rax, [rbp-3272]
  mov qword ptr [rbp-3272], 0
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-3280], 0
  mov qword ptr [rbp-3288], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-3296], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-3288]
  mov qword ptr [rbp-3288], 0
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-3296], 0
  jmp .L261
  .L260:
  cmp qword ptr [rbp-3176], 0
  jne .L262
  .L260x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L263
  .L262:
  lea rdi, [rip + .Llit_14]
  add rdi, 8
  mov rsi, [rbp-3176]
  mov rdx, [rbp-3168]
  mov qword ptr [rbp-3168], 0
  call rt_trap_case
  .L263:
  .L261:
  jmp .L259
  .L258:
  cmp qword ptr [rbp-3104], 0
  jne .L264
  .L258x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L265
  .L264:
  lea rdi, [rip + .Llit_14]
  add rdi, 8
  mov rsi, [rbp-3104]
  mov rdx, [rbp-3096]
  mov qword ptr [rbp-3096], 0
  call rt_trap_case
  .L265:
  .L259:
  jmp .L257
  .L256:
  cmp qword ptr [rbp-3024], 0
  jne .L266
  .L256x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L267
  .L266:
  lea rdi, [rip + .Llit_14]
  add rdi, 8
  mov rsi, [rbp-3024]
  mov rdx, [rbp-3016]
  mov qword ptr [rbp-3016], 0
  call rt_trap_case
  .L267:
  .L257:
  jmp .L255
  .L254:
  cmp qword ptr [rbp-2944], 0
  jne .L268
  .L254x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L269
  .L268:
  lea rdi, [rip + .Llit_14]
  add rdi, 8
  mov rsi, [rbp-2944]
  mov rdx, [rbp-2936]
  mov qword ptr [rbp-2936], 0
  call rt_trap_case
  .L269:
  .L255:
  jmp .L253
  .L252:
  cmp qword ptr [rbp-2872], 0
  jne .L270
  .L252x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L271
  .L270:
  lea rdi, [rip + .Llit_14]
  add rdi, 8
  mov rsi, [rbp-2872]
  mov rdx, [rbp-2864]
  mov qword ptr [rbp-2864], 0
  call rt_trap_case
  .L271:
  .L253:
  jmp .L143
  .L134:
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-3304], rax
  mov rax, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov qword ptr [rbp-3312], rax
  mov rdi, [rbp-3304]
  mov rsi, rax
  mov qword ptr [rbp-3312], 0
  call vuna_Vunac_x46_Base_x46_Encoding_x46_decInt
  mov qword ptr [rbp-3328], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-3336], rax
  cmp qword ptr [rbp-3336], 1
  jne .L272
  mov rdx, [rbp-3328]
  mov qword ptr [rbp-3328], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-3352], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-3360], rax
  mov qword ptr [rbp-3352], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-3368], rax
  mov rax, [rbp-3360]
  mov qword ptr [rbp-3360], 0
  mov qword ptr [rbp-3376], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-3384], rax
  mov rdx, rax
  mov qword ptr [rdx], 12
  mov rax, [rbp-3376]
  mov qword ptr [rbp-3376], 0
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-3384], 0
  mov qword ptr [rbp-3392], rax
  mov rax, [rbp-3368]
  mov qword ptr [rbp-3368], 0
  mov qword ptr [rbp-3400], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-3408], rax
  mov rax, [rbp-3392]
  mov qword ptr [rbp-3392], 0
  mov rdx, [rbp-3408]
  mov qword ptr [rdx], rax
  mov rax, [rbp-3400]
  mov qword ptr [rbp-3400], 0
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-3408], 0
  mov qword ptr [rbp-3416], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-3424], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-3416]
  mov qword ptr [rbp-3416], 0
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-3424], 0
  jmp .L273
  .L272:
  cmp qword ptr [rbp-3336], 0
  jne .L274
  .L272x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L275
  .L274:
  lea rdi, [rip + .Llit_14]
  add rdi, 8
  mov rsi, [rbp-3336]
  mov rdx, [rbp-3328]
  mov qword ptr [rbp-3328], 0
  call rt_trap_case
  .L275:
  .L273:
  jmp .L143
  .L135:
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-3432], rax
  mov rax, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov qword ptr [rbp-3440], rax
  mov rdi, [rbp-3432]
  mov rsi, rax
  mov qword ptr [rbp-3440], 0
  call vuna_Vunac_x46_Base_x46_Encoding_x46_decStr
  mov qword ptr [rbp-3456], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-3464], rax
  cmp qword ptr [rbp-3464], 1
  jne .L276
  mov rdx, [rbp-3456]
  mov qword ptr [rbp-3456], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-3480], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-3488], rax
  mov qword ptr [rbp-3480], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-3496], rax
  mov rax, [rbp-3488]
  mov qword ptr [rbp-3488], 0
  mov qword ptr [rbp-3504], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-3512], rax
  mov rdx, rax
  mov qword ptr [rdx], 13
  mov rax, [rbp-3504]
  mov qword ptr [rbp-3504], 0
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-3512], 0
  mov qword ptr [rbp-3520], rax
  mov rax, [rbp-3496]
  mov qword ptr [rbp-3496], 0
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
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-3552], 0
  jmp .L277
  .L276:
  cmp qword ptr [rbp-3464], 0
  jne .L278
  .L276x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L279
  .L278:
  lea rdi, [rip + .Llit_14]
  add rdi, 8
  mov rsi, [rbp-3464]
  mov rdx, [rbp-3456]
  mov qword ptr [rbp-3456], 0
  call rt_trap_case
  .L279:
  .L277:
  jmp .L143
  .L136:
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-3560], rax
  mov rax, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov qword ptr [rbp-3568], rax
  mov rdi, [rbp-3560]
  mov rsi, rax
  mov qword ptr [rbp-3568], 0
  call vuna_Vunac_x46_Base_x46_Encoding_x46_decBool
  mov qword ptr [rbp-3584], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-3592], rax
  cmp qword ptr [rbp-3592], 1
  jne .L280
  mov rdx, [rbp-3584]
  mov qword ptr [rbp-3584], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-3608], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-3616], rax
  mov qword ptr [rbp-3608], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-3624], rax
  mov rax, [rbp-3616]
  mov qword ptr [rbp-3616], 0
  mov qword ptr [rbp-3632], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-3640], rax
  mov rdx, rax
  mov qword ptr [rdx], 14
  mov rax, [rbp-3632]
  mov qword ptr [rbp-3632], 0
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-3640], 0
  mov qword ptr [rbp-3648], rax
  mov rax, [rbp-3624]
  mov qword ptr [rbp-3624], 0
  mov qword ptr [rbp-3656], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-3664], rax
  mov rax, [rbp-3648]
  mov qword ptr [rbp-3648], 0
  mov rdx, [rbp-3664]
  mov qword ptr [rdx], rax
  mov rax, [rbp-3656]
  mov qword ptr [rbp-3656], 0
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-3664], 0
  mov qword ptr [rbp-3672], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-3680], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-3672]
  mov qword ptr [rbp-3672], 0
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-3680], 0
  jmp .L281
  .L280:
  cmp qword ptr [rbp-3592], 0
  jne .L282
  .L280x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L283
  .L282:
  lea rdi, [rip + .Llit_14]
  add rdi, 8
  mov rsi, [rbp-3592]
  mov rdx, [rbp-3584]
  mov qword ptr [rbp-3584], 0
  call rt_trap_case
  .L283:
  .L281:
  jmp .L143
  .L137:
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-3688], rax
  mov rax, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov qword ptr [rbp-3696], rax
  mov rdi, [rbp-3688]
  mov rsi, rax
  mov qword ptr [rbp-3696], 0
  call vuna_Vunac_x46_Core_x46_Canonical_x46_decTerm
  mov qword ptr [rbp-3712], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-3720], rax
  cmp qword ptr [rbp-3720], 1
  jne .L284
  mov rdx, [rbp-3712]
  mov qword ptr [rbp-3712], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-3736], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-3744], rax
  mov qword ptr [rbp-3736], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-3752], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-3760], rax
  mov rax, [rbp-3752]
  mov qword ptr [rbp-3752], 0
  mov qword ptr [rbp-3768], rax
  mov rdi, [rbp-3760]
  mov rsi, rax
  mov qword ptr [rbp-3768], 0
  call vuna_Vunac_x46_Core_x46_Canonical_x46_decTerm
  mov qword ptr [rbp-3784], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-3792], rax
  cmp qword ptr [rbp-3792], 1
  jne .L286
  mov rdx, [rbp-3784]
  mov qword ptr [rbp-3784], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-3808], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-3816], rax
  mov qword ptr [rbp-3808], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-3824], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-3832], rax
  mov rax, [rbp-3824]
  mov qword ptr [rbp-3824], 0
  mov qword ptr [rbp-3840], rax
  mov rdi, [rbp-3832]
  mov rsi, rax
  mov qword ptr [rbp-3840], 0
  call vuna_Vunac_x46_Core_x46_Canonical_x46_decTerm
  mov qword ptr [rbp-3856], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-3864], rax
  cmp qword ptr [rbp-3864], 1
  jne .L288
  mov rdx, [rbp-3856]
  mov qword ptr [rbp-3856], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-3880], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-3888], rax
  mov qword ptr [rbp-3880], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-3896], rax
  mov rax, [rbp-3744]
  mov qword ptr [rbp-3744], 0
  mov qword ptr [rbp-3904], rax
  mov rax, [rbp-3816]
  mov qword ptr [rbp-3816], 0
  mov qword ptr [rbp-3912], rax
  mov rax, [rbp-3888]
  mov qword ptr [rbp-3888], 0
  mov qword ptr [rbp-3920], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-3928], rax
  mov rdx, rax
  mov qword ptr [rdx], 15
  mov rax, [rbp-3904]
  mov qword ptr [rbp-3904], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-3912]
  mov qword ptr [rbp-3912], 0
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-3920]
  mov qword ptr [rbp-3920], 0
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  mov qword ptr [rbp-3928], 0
  mov qword ptr [rbp-3936], rax
  mov rax, [rbp-3896]
  mov qword ptr [rbp-3896], 0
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
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-3968], 0
  jmp .L289
  .L288:
  cmp qword ptr [rbp-3864], 0
  jne .L290
  .L288x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L291
  .L290:
  lea rdi, [rip + .Llit_14]
  add rdi, 8
  mov rsi, [rbp-3864]
  mov rdx, [rbp-3856]
  mov qword ptr [rbp-3856], 0
  call rt_trap_case
  .L291:
  .L289:
  jmp .L287
  .L286:
  cmp qword ptr [rbp-3792], 0
  jne .L292
  .L286x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L293
  .L292:
  lea rdi, [rip + .Llit_14]
  add rdi, 8
  mov rsi, [rbp-3792]
  mov rdx, [rbp-3784]
  mov qword ptr [rbp-3784], 0
  call rt_trap_case
  .L293:
  .L287:
  jmp .L285
  .L284:
  cmp qword ptr [rbp-3720], 0
  jne .L294
  .L284x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L295
  .L294:
  lea rdi, [rip + .Llit_14]
  add rdi, 8
  mov rsi, [rbp-3720]
  mov rdx, [rbp-3712]
  mov qword ptr [rbp-3712], 0
  call rt_trap_case
  .L295:
  .L285:
  jmp .L143
  .L138:
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-3976], rax
  mov rax, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov qword ptr [rbp-3984], rax
  mov rdi, [rbp-3976]
  mov rsi, rax
  mov qword ptr [rbp-3984], 0
  call vuna_Vunac_x46_Base_x46_Encoding_x46_decStr
  mov qword ptr [rbp-4000], rax
  mov rdx, rax
  mov rax, [rdx]
  mov r15, rax
  cmp r15, 1
  jne .L296
  mov rdx, [rbp-4000]
  mov qword ptr [rbp-4000], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-4024], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-4032], rax
  mov qword ptr [rbp-4024], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-4040], rax
  mov rax, [rbp-4032]
  mov qword ptr [rbp-4032], 0
  mov qword ptr [rbp-4048], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-4056], rax
  mov rdx, rax
  mov qword ptr [rdx], 16
  mov rax, [rbp-4048]
  mov qword ptr [rbp-4048], 0
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-4056], 0
  mov qword ptr [rbp-4064], rax
  mov rax, [rbp-4040]
  mov qword ptr [rbp-4040], 0
  mov qword ptr [rbp-4072], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-4080], rax
  mov rax, [rbp-4064]
  mov qword ptr [rbp-4064], 0
  mov rdx, [rbp-4080]
  mov qword ptr [rdx], rax
  mov rax, [rbp-4072]
  mov qword ptr [rbp-4072], 0
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-4080], 0
  mov qword ptr [rbp-4088], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-4096], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-4088]
  mov qword ptr [rbp-4088], 0
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-4096], 0
  jmp .L297
  .L296:
  test r15, r15
  jne .L298
  .L296x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L299
  .L298:
  lea rdi, [rip + .Llit_14]
  add rdi, 8
  mov rsi, r15
  mov rdx, [rbp-4000]
  mov qword ptr [rbp-4000], 0
  call rt_trap_case
  .L299:
  .L297:
  jmp .L143
  .L139:
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-4104], rax
  mov rax, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov qword ptr [rbp-4112], rax
  mov rdi, [rbp-4104]
  mov rsi, rax
  mov qword ptr [rbp-4112], 0
  call vuna_Vunac_x46_Base_x46_Encoding_x46_decStr
  mov qword ptr [rbp-4128], rax
  mov rdx, rax
  mov rax, [rdx]
  mov r14, rax
  cmp r14, 1
  jne .L300
  mov rdx, [rbp-4128]
  mov qword ptr [rbp-4128], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-4152], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-4160], rax
  mov qword ptr [rbp-4152], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-4168], rax
  lea rax, [rip + vuna_static_vuna_gv_Vunac_x46_Core_x46_Canonical_x46_decArg_2]
  mov qword ptr [rbp-4176], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-4184], rax
  mov rax, [rbp-4168]
  mov qword ptr [rbp-4168], 0
  mov qword ptr [rbp-4192], rax
  mov rdi, [rbp-4176]
  mov qword ptr [rbp-4176], 0
  mov rsi, [rbp-4184]
  mov rdx, rax
  mov qword ptr [rbp-4192], 0
  call vuna_Vunac_x46_Base_x46_Encoding_x46_decList
  mov qword ptr [rbp-4208], rax
  mov rdx, rax
  mov rax, [rdx]
  mov r13, rax
  cmp r13, 1
  jne .L302
  mov rdx, [rbp-4208]
  mov qword ptr [rbp-4208], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-4232], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-4240], rax
  mov qword ptr [rbp-4232], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-4248], rax
  mov rax, [rbp-4160]
  mov qword ptr [rbp-4160], 0
  mov qword ptr [rbp-4256], rax
  mov rax, [rbp-4240]
  mov qword ptr [rbp-4240], 0
  mov qword ptr [rbp-4264], rax
  call rt_alloc32
  mov qword ptr [rbp-4272], rax
  mov rdx, rax
  mov qword ptr [rdx], 17
  mov rax, [rbp-4256]
  mov qword ptr [rbp-4256], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-4264]
  mov qword ptr [rbp-4264], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-4272], 0
  mov qword ptr [rbp-4280], rax
  mov rax, [rbp-4248]
  mov qword ptr [rbp-4248], 0
  mov qword ptr [rbp-4288], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-4296], rax
  mov rax, [rbp-4280]
  mov qword ptr [rbp-4280], 0
  mov rdx, [rbp-4296]
  mov qword ptr [rdx], rax
  mov rax, [rbp-4288]
  mov qword ptr [rbp-4288], 0
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-4296], 0
  mov qword ptr [rbp-4304], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-4312], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-4304]
  mov qword ptr [rbp-4304], 0
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-4312], 0
  jmp .L303
  .L302:
  test r13, r13
  jne .L304
  .L302x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L305
  .L304:
  lea rdi, [rip + .Llit_14]
  add rdi, 8
  mov rsi, r13
  mov rdx, [rbp-4208]
  mov qword ptr [rbp-4208], 0
  call rt_trap_case
  .L305:
  .L303:
  jmp .L301
  .L300:
  test r14, r14
  jne .L306
  .L300x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L307
  .L306:
  lea rdi, [rip + .Llit_14]
  add rdi, 8
  mov rsi, r14
  mov rdx, [rbp-4128]
  mov qword ptr [rbp-4128], 0
  call rt_trap_case
  .L307:
  .L301:
  jmp .L143
  .L140:
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-4320], rax
  mov rax, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov qword ptr [rbp-4328], rax
  mov rdi, [rbp-4320]
  mov rsi, rax
  mov qword ptr [rbp-4328], 0
  call vuna_Vunac_x46_Base_x46_Encoding_x46_decInt
  mov qword ptr [rbp-4344], rax
  mov rdx, rax
  mov rax, [rdx]
  mov r12, rax
  cmp r12, 1
  jne .L308
  mov rdx, [rbp-4344]
  mov qword ptr [rbp-4344], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-4368], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-4376], rax
  mov qword ptr [rbp-4368], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-4384], rax
  mov rax, [rbp-4376]
  mov qword ptr [rbp-4376], 0
  mov qword ptr [rbp-4392], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-4400], rax
  mov rdx, rax
  mov qword ptr [rdx], 18
  mov rax, [rbp-4392]
  mov qword ptr [rbp-4392], 0
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-4400], 0
  mov qword ptr [rbp-4408], rax
  mov rax, [rbp-4384]
  mov qword ptr [rbp-4384], 0
  mov qword ptr [rbp-4416], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-4424], rax
  mov rax, [rbp-4408]
  mov qword ptr [rbp-4408], 0
  mov rdx, [rbp-4424]
  mov qword ptr [rdx], rax
  mov rax, [rbp-4416]
  mov qword ptr [rbp-4416], 0
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-4424], 0
  mov qword ptr [rbp-4432], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-4440], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-4432]
  mov qword ptr [rbp-4432], 0
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-4440], 0
  jmp .L309
  .L308:
  test r12, r12
  jne .L310
  .L308x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L311
  .L310:
  lea rdi, [rip + .Llit_14]
  add rdi, 8
  mov rsi, r12
  mov rdx, [rbp-4344]
  mov qword ptr [rbp-4344], 0
  call rt_trap_case
  .L311:
  .L309:
  jmp .L143
  .L142:
  lea rax, [rip + rt_zero_ctor]
  .L143:
  jmp .L121
  .L120:
  cmp qword ptr [rbp-48], 0
  jne .L312
  .L120x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L313
  .L312:
  lea rdi, [rip + .Llit_14]
  add rdi, 8
  mov rsi, [rbp-48]
  mov rdx, [rbp-40]
  mov qword ptr [rbp-40], 0
  call rt_trap_case
  .L313:
  .L121:
  .L119:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop r15
  pop r14
  pop r13
  pop r12
  pop rbx
  ret
.globl vuna_gv_Vunac_x46_Core_x46_Canonical_x46_decTerm
vuna_gv_Vunac_x46_Core_x46_Canonical_x46_decTerm:
  mov rdi, rsi
  mov rsi, rdx
  jmp vuna_Vunac_x46_Core_x46_Canonical_x46_decTerm
.globl vuna_gv_Vunac_x46_Core_x46_Canonical_x46_encTerm
vuna_gv_Vunac_x46_Core_x46_Canonical_x46_encTerm:
  mov rdi, rsi
  mov rsi, rdx
  jmp vuna_Vunac_x46_Core_x46_Canonical_x46_encTerm
.section .note.GNU-stack,"",@progbits
