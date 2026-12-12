.intel_syntax noprefix
.section .rodata
.p2align 3
.Lnat_max:
.quad 0x7fffffffffffffff
.Llit_0:
  .quad 26
  .ascii "Base.Effect.Core.frameKey\000"
.Llit_1:
  .quad 27
  .ascii "Base.Effect.Core.frameName\000"
.Llit_2:
  .quad 26
  .ascii "Base.Effect.Core.frameRet\000"
.Llit_3:
  .quad 26
  .ascii "Base.Effect.Core.frameOpH\000"
.Llit_4:
  .quad 29
  .ascii "Base.Effect.Core.frameKOuter\000"
.Llit_5:
  .quad 33
  .ascii "Base.Effect.Core.frameCleanDepth\000"
.Llit_6:
  .quad 32
  .ascii "Base.Effect.Core.usedEpochSmall\000"
.Llit_7:
  .quad 27
  .ascii "Base.Effect.Core.usedEpoch\000"
.Llit_8:
  .quad 31
  .ascii "Base.Effect.Core.markUsedSmall\000"
.Llit_9:
  .quad 25
  .ascii "Base.Effect.Core.usedLen\000"
.Llit_10:
  .quad 26
  .ascii "Base.Effect.Core.markUsed\000"
.Llit_11:
  .quad 28
  .ascii "Base.Effect.Core.samePrompt\000"
.Llit_12:
  .quad 25
  .ascii "Base.Effect.Core.inChain\000"
.Llit_13:
  .quad 36
  .ascii "Base.Effect.Core.reinstallIfMissing\000"
.Llit_14:
  .quad 27
  .ascii "Base.Effect.Core.findFrame\000"
.Llit_15:
  .quad 29
  .ascii "Base.Effect.Core.removeFrame\000"
.Llit_16:
  .quad 30
  .ascii "Base.Effect.Core.dropCleanups\000"
.Llit_17:
  .quad 24
  .ascii "Base.Effect.Core.finish\000"
.Llit_18:
  .quad 24
  .ascii "Base.Effect.Core.unwind\000"
.Llit_19:
  .quad 31
  .ascii "Base.Effect.Core.machineScoped\000"
.Llit_20:
  .quad 23
  .ascii "Base.Effect.Core.runGo\000"
.Llit_21:
  .quad 30
  .ascii "effect machine: fuel exhausted"
.Llit_22:
  .quad 22
  .ascii "Base.Effect.Core.step\000"
.Llit_23:
  .quad 28
  .ascii "handleScoped outside handler"
.Llit_24:
  .quad 16
  .ascii "unhandled effect"
.Llit_25:
  .quad 28
  .ascii "continuation already resumed"
.Llit_26:
  .quad 29
  .ascii "Base.Effect.Core.runDetached\000"
.section .text
.globl vuna_Base_x46_Effect_x46_Core_x46_pushCleanup_lam1
vuna_Base_x46_Effect_x46_Core_x46_pushCleanup_lam1:
  push rbp
  mov rbp, rsp
  sub rsp, 80
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-80], 0
  mov qword ptr [rbp-24], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov rax, rsi
  mov qword ptr [rbp-32], rdx
  mov rax, [rbp-16]
  mov qword ptr [rbp-40], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-48], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-40]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-56], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-64], rax
  call rt_alloc32
  mov qword ptr [rbp-72], rax
  mov rdx, rax
  mov qword ptr [rdx], 5
  mov rax, [rbp-56]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-64]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Base_x46_Effect_x46_Core_x46_pushCleanup
vuna_Base_x46_Effect_x46_Core_x46_pushCleanup:
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .p2align 4
  .L0:
  call rt_alloc32
  mov qword ptr [rbp-24], rax
  lea rax, [rip + vuna_Base_x46_Effect_x46_Core_x46_pushCleanup_lam1]
  mov rdx, [rbp-24]
  mov qword ptr [rdx], rax
  mov qword ptr [rdx+8], 2
  mov rax, [rbp-16]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Base_x46_Effect_x46_Core_x46_popCleanup_lam2
vuna_Base_x46_Effect_x46_Core_x46_popCleanup_lam2:
  push rbp
  mov rbp, rsp
  sub rsp, 48
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-16], 0
  mov rax, rsi
  mov qword ptr [rbp-32], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-40], rax
  mov rdx, rax
  mov qword ptr [rdx], 6
  mov rax, [rbp-32]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Base_x46_Effect_x46_Core_x46_popCleanup
vuna_Base_x46_Effect_x46_Core_x46_popCleanup:
  lea rax, [rip + vuna_static_vuna_Base_x46_Effect_x46_Core_x46_popCleanup_lam2_2]
  ret
.globl vuna_Base_x46_Effect_x46_Core_x46_bracket_lam5
vuna_Base_x46_Effect_x46_Core_x46_bracket_lam5:
  push rbp
  mov rbp, rsp
  sub rsp, 64
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-32], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov rax, [rdi+24]
  mov qword ptr [rbp-24], rax
  mov rax, rsi
  mov rax, [rbp-16]
  mov qword ptr [rbp-40], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-48], rax
  mov rax, [rbp-40]
  mov rax, [rax+8]
  cmp rax, 1
  jne .L6
  mov rsi, [rbp-48]
  mov rdi, [rbp-40]
  mov r11, [rdi]
  call r11
  jmp .L7
  .L6:
  sub rsp, 8
  mov rax, [rbp-48]
  push rax
  mov rdx, rsp
  mov rsi, 1
  mov rdi, [rbp-40]
  call rt_apply
  add rsp, 16
  .L7:
  mov qword ptr [rbp-56], rax
  mov rdi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Core_x46_runEff
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Base_x46_Effect_x46_Core_x46_bracket_lam16
vuna_Base_x46_Effect_x46_Core_x46_bracket_lam16:
  push rbp
  mov rbp, rsp
  sub rsp, 64
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-24], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov rax, rsi
  mov qword ptr [rbp-40], rdx
  mov rax, [rbp-16]
  mov qword ptr [rbp-48], rax
  call rt_alloc32
  mov qword ptr [rbp-56], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-40]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-48]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Base_x46_Effect_x46_Core_x46_bracket_lam15
vuna_Base_x46_Effect_x46_Core_x46_bracket_lam15:
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-24], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov rax, rsi
  call rt_alloc32
  mov qword ptr [rbp-32], rax
  lea rax, [rip + vuna_Base_x46_Effect_x46_Core_x46_bracket_lam16]
  mov rdx, [rbp-32]
  mov qword ptr [rdx], rax
  mov qword ptr [rdx+8], 2
  mov rax, [rbp-16]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Base_x46_Effect_x46_Core_x46_bracket_lam18
vuna_Base_x46_Effect_x46_Core_x46_bracket_lam18:
  push rbp
  mov rbp, rsp
  sub rsp, 96
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-96], 0
  mov qword ptr [rbp-64], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov rax, [rdi+24]
  mov qword ptr [rbp-24], rax
  mov rax, [rdi+32]
  mov qword ptr [rbp-32], rax
  mov qword ptr [rbp-40], rsi
  mov rax, [rbp-16]
  mov qword ptr [rbp-48], rax
  mov rax, rsi
  mov qword ptr [rbp-56], rax
  mov rsi, rax
  mov rdi, [rbp-48]
  mov r11, [rdi]
  call r11
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-80], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-88], rax
  mov rax, [rbp-72]
  mov rax, [rax+8]
  cmp rax, 2
  jne .L19
  mov rsi, [rbp-80]
  mov rdx, [rbp-88]
  mov rdi, [rbp-72]
  mov r11, [rdi]
  call r11
  jmp .L20
  .L19:
  mov rax, [rbp-88]
  push rax
  mov rax, [rbp-80]
  push rax
  mov rdx, rsp
  mov rsi, 2
  mov rdi, [rbp-72]
  call rt_apply
  add rsp, 16
  .L20:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Base_x46_Effect_x46_Core_x46_bracket_lam17
vuna_Base_x46_Effect_x46_Core_x46_bracket_lam17:
  push rbp
  mov rbp, rsp
  sub rsp, 80
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-80], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov rax, [rdi+24]
  mov qword ptr [rbp-24], rax
  mov qword ptr [rbp-32], rsi
  mov qword ptr [rbp-40], rdx
  mov rax, [rbp-16]
  mov qword ptr [rbp-48], rax
  mov rax, rsi
  mov qword ptr [rbp-56], rax
  mov rdi, 40
  call rt_alloc_fast
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-64], rax
  lea rax, [rip + vuna_Base_x46_Effect_x46_Core_x46_bracket_lam18]
  mov rdx, [rbp-64]
  mov qword ptr [rdx], rax
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-24]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-32]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-40]
  mov qword ptr [rdx+32], rax
  mov rax, rdx
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-48]
  mov rax, [rax+8]
  cmp rax, 2
  jne .L21
  mov rsi, [rbp-56]
  mov rdx, [rbp-72]
  mov rdi, [rbp-48]
  mov r11, [rdi]
  call r11
  jmp .L22
  .L21:
  mov rax, [rbp-72]
  push rax
  mov rax, [rbp-56]
  push rax
  mov rdx, rsp
  mov rsi, 2
  mov rdi, [rbp-48]
  call rt_apply
  add rsp, 16
  .L22:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Base_x46_Effect_x46_Core_x46_bracket_lam12
vuna_Base_x46_Effect_x46_Core_x46_bracket_lam12:
  push rbp
  mov rbp, rsp
  sub rsp, 96
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-96], 0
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
  mov rax, [rbp-24]
  mov qword ptr [rbp-56], rax
  mov rax, [rbp-48]
  mov rax, [rax+8]
  cmp rax, 1
  jne .L13
  mov rsi, [rbp-56]
  mov rdi, [rbp-48]
  mov r11, [rdi]
  call r11
  jmp .L14
  .L13:
  sub rsp, 8
  mov rax, [rbp-56]
  push rax
  mov rdx, rsp
  mov rsi, 1
  mov rdi, [rbp-48]
  call rt_apply
  add rsp, 16
  .L14:
  mov qword ptr [rbp-64], rax
  call rt_alloc32
  mov qword ptr [rbp-72], rax
  lea rax, [rip + vuna_Base_x46_Effect_x46_Core_x46_bracket_lam15]
  mov rdx, [rbp-72]
  mov qword ptr [rdx], rax
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-32]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-80], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-88], rax
  lea rax, [rip + vuna_Base_x46_Effect_x46_Core_x46_bracket_lam17]
  mov rdx, [rbp-88]
  mov qword ptr [rdx], rax
  mov qword ptr [rdx+8], 2
  mov rax, [rbp-64]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-80]
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Base_x46_Effect_x46_Core_x46_bracket_lam24
vuna_Base_x46_Effect_x46_Core_x46_bracket_lam24:
  push rbp
  mov rbp, rsp
  sub rsp, 96
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-96], 0
  mov qword ptr [rbp-64], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov rax, [rdi+24]
  mov qword ptr [rbp-24], rax
  mov rax, [rdi+32]
  mov qword ptr [rbp-32], rax
  mov qword ptr [rbp-40], rsi
  mov rax, [rbp-16]
  mov qword ptr [rbp-48], rax
  mov rax, rsi
  mov qword ptr [rbp-56], rax
  mov rsi, rax
  mov rdi, [rbp-48]
  mov r11, [rdi]
  call r11
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-80], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-88], rax
  mov rax, [rbp-72]
  mov rax, [rax+8]
  cmp rax, 2
  jne .L25
  mov rsi, [rbp-80]
  mov rdx, [rbp-88]
  mov rdi, [rbp-72]
  mov r11, [rdi]
  call r11
  jmp .L26
  .L25:
  mov rax, [rbp-88]
  push rax
  mov rax, [rbp-80]
  push rax
  mov rdx, rsp
  mov rsi, 2
  mov rdi, [rbp-72]
  call rt_apply
  add rsp, 16
  .L26:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Base_x46_Effect_x46_Core_x46_bracket_lam23
vuna_Base_x46_Effect_x46_Core_x46_bracket_lam23:
  push rbp
  mov rbp, rsp
  sub rsp, 80
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-80], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov rax, [rdi+24]
  mov qword ptr [rbp-24], rax
  mov qword ptr [rbp-32], rsi
  mov qword ptr [rbp-40], rdx
  mov rax, [rbp-16]
  mov qword ptr [rbp-48], rax
  mov rax, rsi
  mov qword ptr [rbp-56], rax
  mov rdi, 40
  call rt_alloc_fast
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-64], rax
  lea rax, [rip + vuna_Base_x46_Effect_x46_Core_x46_bracket_lam24]
  mov rdx, [rbp-64]
  mov qword ptr [rdx], rax
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-24]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-32]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-40]
  mov qword ptr [rdx+32], rax
  mov rax, rdx
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-48]
  mov rax, [rax+8]
  cmp rax, 2
  jne .L27
  mov rsi, [rbp-56]
  mov rdx, [rbp-72]
  mov rdi, [rbp-48]
  mov r11, [rdi]
  call r11
  jmp .L28
  .L27:
  mov rax, [rbp-72]
  push rax
  mov rax, [rbp-56]
  push rax
  mov rdx, rsp
  mov rsi, 2
  mov rdi, [rbp-48]
  call rt_apply
  add rsp, 16
  .L28:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Base_x46_Effect_x46_Core_x46_bracket_lam11
vuna_Base_x46_Effect_x46_Core_x46_bracket_lam11:
  push rbp
  mov rbp, rsp
  sub rsp, 64
  mov qword ptr [rbp-8], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov rax, [rdi+24]
  mov qword ptr [rbp-24], rax
  mov qword ptr [rbp-32], rsi
  mov rax, [rip + rt_caf_Base_x46_Effect_x46_Core_x46_popCleanup]
  mov qword ptr [rbp-40], rax
  mov rdi, 40
  call rt_alloc_fast
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-48], rax
  lea rax, [rip + vuna_Base_x46_Effect_x46_Core_x46_bracket_lam12]
  mov rdx, [rbp-48]
  mov qword ptr [rdx], rax
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-16]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-24]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-32]
  mov qword ptr [rdx+32], rax
  mov rax, rdx
  mov qword ptr [rbp-56], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-64], rax
  lea rax, [rip + vuna_Base_x46_Effect_x46_Core_x46_bracket_lam23]
  mov rdx, [rbp-64]
  mov qword ptr [rdx], rax
  mov qword ptr [rdx+8], 2
  mov rax, [rbp-40]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-56]
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Base_x46_Effect_x46_Core_x46_bracket_lam30
vuna_Base_x46_Effect_x46_Core_x46_bracket_lam30:
  push rbp
  mov rbp, rsp
  sub rsp, 96
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-96], 0
  mov qword ptr [rbp-64], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov rax, [rdi+24]
  mov qword ptr [rbp-24], rax
  mov rax, [rdi+32]
  mov qword ptr [rbp-32], rax
  mov qword ptr [rbp-40], rsi
  mov rax, [rbp-16]
  mov qword ptr [rbp-48], rax
  mov rax, rsi
  mov qword ptr [rbp-56], rax
  mov rsi, rax
  mov rdi, [rbp-48]
  mov r11, [rdi]
  call r11
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-80], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-88], rax
  mov rax, [rbp-72]
  mov rax, [rax+8]
  cmp rax, 2
  jne .L31
  mov rsi, [rbp-80]
  mov rdx, [rbp-88]
  mov rdi, [rbp-72]
  mov r11, [rdi]
  call r11
  jmp .L32
  .L31:
  mov rax, [rbp-88]
  push rax
  mov rax, [rbp-80]
  push rax
  mov rdx, rsp
  mov rsi, 2
  mov rdi, [rbp-72]
  call rt_apply
  add rsp, 16
  .L32:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Base_x46_Effect_x46_Core_x46_bracket_lam29
vuna_Base_x46_Effect_x46_Core_x46_bracket_lam29:
  push rbp
  mov rbp, rsp
  sub rsp, 80
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-80], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov rax, [rdi+24]
  mov qword ptr [rbp-24], rax
  mov qword ptr [rbp-32], rsi
  mov qword ptr [rbp-40], rdx
  mov rax, [rbp-16]
  mov qword ptr [rbp-48], rax
  mov rax, rsi
  mov qword ptr [rbp-56], rax
  mov rdi, 40
  call rt_alloc_fast
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-64], rax
  lea rax, [rip + vuna_Base_x46_Effect_x46_Core_x46_bracket_lam30]
  mov rdx, [rbp-64]
  mov qword ptr [rdx], rax
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-24]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-32]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-40]
  mov qword ptr [rdx+32], rax
  mov rax, rdx
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-48]
  mov rax, [rax+8]
  cmp rax, 2
  jne .L33
  mov rsi, [rbp-56]
  mov rdx, [rbp-72]
  mov rdi, [rbp-48]
  mov r11, [rdi]
  call r11
  jmp .L34
  .L33:
  mov rax, [rbp-72]
  push rax
  mov rax, [rbp-56]
  push rax
  mov rdx, rsp
  mov rsi, 2
  mov rdi, [rbp-48]
  call rt_apply
  add rsp, 16
  .L34:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Base_x46_Effect_x46_Core_x46_bracket_lam8
vuna_Base_x46_Effect_x46_Core_x46_bracket_lam8:
  push rbp
  mov rbp, rsp
  sub rsp, 96
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-96], 0
  mov qword ptr [rbp-40], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov rax, [rdi+24]
  mov qword ptr [rbp-24], rax
  mov rax, [rdi+32]
  mov qword ptr [rbp-32], rax
  mov rax, rsi
  mov rax, [rbp-24]
  mov qword ptr [rbp-48], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-56], rax
  mov rax, [rbp-48]
  mov rax, [rax+8]
  cmp rax, 1
  jne .L9
  mov rsi, [rbp-56]
  mov rdi, [rbp-48]
  mov r11, [rdi]
  call r11
  jmp .L10
  .L9:
  sub rsp, 8
  mov rax, [rbp-56]
  push rax
  mov rdx, rsp
  mov rsi, 1
  mov rdi, [rbp-48]
  call rt_apply
  add rsp, 16
  .L10:
  mov qword ptr [rbp-64], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-72], rax
  lea rax, [rip + vuna_Base_x46_Effect_x46_Core_x46_bracket_lam11]
  mov rdx, [rbp-72]
  mov qword ptr [rdx], rax
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-16]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-32]
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  mov qword ptr [rbp-80], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-88], rax
  lea rax, [rip + vuna_Base_x46_Effect_x46_Core_x46_bracket_lam29]
  mov rdx, [rbp-88]
  mov qword ptr [rdx], rax
  mov qword ptr [rdx+8], 2
  mov rax, [rbp-64]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-80]
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Base_x46_Effect_x46_Core_x46_bracket_lam36
vuna_Base_x46_Effect_x46_Core_x46_bracket_lam36:
  push rbp
  mov rbp, rsp
  sub rsp, 96
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-96], 0
  mov qword ptr [rbp-64], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov rax, [rdi+24]
  mov qword ptr [rbp-24], rax
  mov rax, [rdi+32]
  mov qword ptr [rbp-32], rax
  mov qword ptr [rbp-40], rsi
  mov rax, [rbp-16]
  mov qword ptr [rbp-48], rax
  mov rax, rsi
  mov qword ptr [rbp-56], rax
  mov rsi, rax
  mov rdi, [rbp-48]
  mov r11, [rdi]
  call r11
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-80], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-88], rax
  mov rax, [rbp-72]
  mov rax, [rax+8]
  cmp rax, 2
  jne .L37
  mov rsi, [rbp-80]
  mov rdx, [rbp-88]
  mov rdi, [rbp-72]
  mov r11, [rdi]
  call r11
  jmp .L38
  .L37:
  mov rax, [rbp-88]
  push rax
  mov rax, [rbp-80]
  push rax
  mov rdx, rsp
  mov rsi, 2
  mov rdi, [rbp-72]
  call rt_apply
  add rsp, 16
  .L38:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Base_x46_Effect_x46_Core_x46_bracket_lam35
vuna_Base_x46_Effect_x46_Core_x46_bracket_lam35:
  push rbp
  mov rbp, rsp
  sub rsp, 80
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-80], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov rax, [rdi+24]
  mov qword ptr [rbp-24], rax
  mov qword ptr [rbp-32], rsi
  mov qword ptr [rbp-40], rdx
  mov rax, [rbp-16]
  mov qword ptr [rbp-48], rax
  mov rax, rsi
  mov qword ptr [rbp-56], rax
  mov rdi, 40
  call rt_alloc_fast
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-64], rax
  lea rax, [rip + vuna_Base_x46_Effect_x46_Core_x46_bracket_lam36]
  mov rdx, [rbp-64]
  mov qword ptr [rdx], rax
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-24]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-32]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-40]
  mov qword ptr [rdx+32], rax
  mov rax, rdx
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-48]
  mov rax, [rax+8]
  cmp rax, 2
  jne .L39
  mov rsi, [rbp-56]
  mov rdx, [rbp-72]
  mov rdi, [rbp-48]
  mov r11, [rdi]
  call r11
  jmp .L40
  .L39:
  mov rax, [rbp-72]
  push rax
  mov rax, [rbp-56]
  push rax
  mov rdx, rsp
  mov rsi, 2
  mov rdi, [rbp-48]
  call rt_apply
  add rsp, 16
  .L40:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Base_x46_Effect_x46_Core_x46_bracket_lam4
vuna_Base_x46_Effect_x46_Core_x46_bracket_lam4:
  push rbp
  mov rbp, rsp
  sub rsp, 80
  mov qword ptr [rbp-8], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov rax, [rdi+24]
  mov qword ptr [rbp-24], rax
  mov qword ptr [rbp-32], rsi
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-40], rax
  lea rax, [rip + vuna_Base_x46_Effect_x46_Core_x46_bracket_lam5]
  mov rdx, [rbp-40]
  mov qword ptr [rdx], rax
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-16]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-32]
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  mov qword ptr [rbp-48], rax
  mov rdi, rax
  call vuna_Base_x46_Effect_x46_Core_x46_pushCleanup
  mov qword ptr [rbp-56], rax
  mov rdi, 40
  call rt_alloc_fast
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-64], rax
  lea rax, [rip + vuna_Base_x46_Effect_x46_Core_x46_bracket_lam8]
  mov rdx, [rbp-64]
  mov qword ptr [rdx], rax
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-16]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-24]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-32]
  mov qword ptr [rdx+32], rax
  mov rax, rdx
  mov qword ptr [rbp-72], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-80], rax
  lea rax, [rip + vuna_Base_x46_Effect_x46_Core_x46_bracket_lam35]
  mov rdx, [rbp-80]
  mov qword ptr [rdx], rax
  mov qword ptr [rdx+8], 2
  mov rax, [rbp-56]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-72]
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Base_x46_Effect_x46_Core_x46_bracket_lam42
vuna_Base_x46_Effect_x46_Core_x46_bracket_lam42:
  push rbp
  mov rbp, rsp
  sub rsp, 96
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-96], 0
  mov qword ptr [rbp-64], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov rax, [rdi+24]
  mov qword ptr [rbp-24], rax
  mov rax, [rdi+32]
  mov qword ptr [rbp-32], rax
  mov qword ptr [rbp-40], rsi
  mov rax, [rbp-16]
  mov qword ptr [rbp-48], rax
  mov rax, rsi
  mov qword ptr [rbp-56], rax
  mov rsi, rax
  mov rdi, [rbp-48]
  mov r11, [rdi]
  call r11
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-80], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-88], rax
  mov rax, [rbp-72]
  mov rax, [rax+8]
  cmp rax, 2
  jne .L43
  mov rsi, [rbp-80]
  mov rdx, [rbp-88]
  mov rdi, [rbp-72]
  mov r11, [rdi]
  call r11
  jmp .L44
  .L43:
  mov rax, [rbp-88]
  push rax
  mov rax, [rbp-80]
  push rax
  mov rdx, rsp
  mov rsi, 2
  mov rdi, [rbp-72]
  call rt_apply
  add rsp, 16
  .L44:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Base_x46_Effect_x46_Core_x46_bracket_lam41
vuna_Base_x46_Effect_x46_Core_x46_bracket_lam41:
  push rbp
  mov rbp, rsp
  sub rsp, 80
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-80], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov rax, [rdi+24]
  mov qword ptr [rbp-24], rax
  mov qword ptr [rbp-32], rsi
  mov qword ptr [rbp-40], rdx
  mov rax, [rbp-16]
  mov qword ptr [rbp-48], rax
  mov rax, rsi
  mov qword ptr [rbp-56], rax
  mov rdi, 40
  call rt_alloc_fast
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-64], rax
  lea rax, [rip + vuna_Base_x46_Effect_x46_Core_x46_bracket_lam42]
  mov rdx, [rbp-64]
  mov qword ptr [rdx], rax
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-24]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-32]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-40]
  mov qword ptr [rdx+32], rax
  mov rax, rdx
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-48]
  mov rax, [rax+8]
  cmp rax, 2
  jne .L45
  mov rsi, [rbp-56]
  mov rdx, [rbp-72]
  mov rdi, [rbp-48]
  mov r11, [rdi]
  call r11
  jmp .L46
  .L45:
  mov rax, [rbp-72]
  push rax
  mov rax, [rbp-56]
  push rax
  mov rdx, rsp
  mov rsi, 2
  mov rdi, [rbp-48]
  call rt_apply
  add rsp, 16
  .L46:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Base_x46_Effect_x46_Core_x46_bracket
vuna_Base_x46_Effect_x46_Core_x46_bracket:
  push rbp
  mov rbp, rsp
  sub rsp, 64
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  .L3:
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-40], rax
  lea rax, [rip + vuna_Base_x46_Effect_x46_Core_x46_bracket_lam4]
  mov rdx, [rbp-40]
  mov qword ptr [rdx], rax
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-24]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-32]
  mov qword ptr [rdx+24], rax
  mov qword ptr [rbp-48], rdx
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-56], rax
  lea rax, [rip + vuna_Base_x46_Effect_x46_Core_x46_bracket_lam41]
  mov rdx, [rbp-56]
  mov qword ptr [rdx], rax
  mov qword ptr [rdx+8], 2
  mov rax, [rbp-16]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-48]
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_gv_Base_x46_Effect_x46_Core_x46_bracket
vuna_gv_Base_x46_Effect_x46_Core_x46_bracket:
  mov rdi, rsi
  mov rsi, rdx
  mov rdx, rcx
  jmp vuna_Base_x46_Effect_x46_Core_x46_bracket
.globl vuna_Base_x46_Effect_x46_Core_x46_finally_lam50
vuna_Base_x46_Effect_x46_Core_x46_finally_lam50:
  push rbp
  mov rbp, rsp
  sub rsp, 64
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-24], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov rax, rsi
  mov qword ptr [rbp-40], rdx
  mov rax, [rbp-16]
  mov qword ptr [rbp-48], rax
  call rt_alloc32
  mov qword ptr [rbp-56], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-40]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-48]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Base_x46_Effect_x46_Core_x46_finally_lam49
vuna_Base_x46_Effect_x46_Core_x46_finally_lam49:
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-16], rsi
  call rt_alloc32
  mov qword ptr [rbp-24], rax
  lea rax, [rip + vuna_Base_x46_Effect_x46_Core_x46_finally_lam50]
  mov rdx, [rbp-24]
  mov qword ptr [rdx], rax
  mov qword ptr [rdx+8], 2
  mov rax, [rbp-16]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Base_x46_Effect_x46_Core_x46_finally_lam52
vuna_Base_x46_Effect_x46_Core_x46_finally_lam52:
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-24], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov rax, rsi
  mov qword ptr [rbp-32], rdx
  mov rdi, [rbp-16]
  mov rsi, rdx
  call rt_m_run_eff
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Base_x46_Effect_x46_Core_x46_finally_lam51
vuna_Base_x46_Effect_x46_Core_x46_finally_lam51:
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-24], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov rax, rsi
  call rt_alloc32
  mov qword ptr [rbp-32], rax
  lea rax, [rip + vuna_Base_x46_Effect_x46_Core_x46_finally_lam52]
  mov rdx, [rbp-32]
  mov qword ptr [rdx], rax
  mov qword ptr [rdx+8], 2
  mov rax, [rbp-16]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Base_x46_Effect_x46_Core_x46_finally_lam54
vuna_Base_x46_Effect_x46_Core_x46_finally_lam54:
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-24], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov rax, rsi
  mov qword ptr [rbp-32], rdx
  mov rdi, [rbp-16]
  mov rsi, rdx
  call rt_m_run_eff
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Base_x46_Effect_x46_Core_x46_finally_lam53
vuna_Base_x46_Effect_x46_Core_x46_finally_lam53:
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-24], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov rax, rsi
  call rt_alloc32
  mov qword ptr [rbp-32], rax
  lea rax, [rip + vuna_Base_x46_Effect_x46_Core_x46_finally_lam54]
  mov rdx, [rbp-32]
  mov qword ptr [rdx], rax
  mov qword ptr [rdx+8], 2
  mov rax, [rbp-16]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Base_x46_Effect_x46_Core_x46_finally_lam48
vuna_Base_x46_Effect_x46_Core_x46_finally_lam48:
  push rbp
  mov rbp, rsp
  sub rsp, 128
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-128], 0
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-32], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov rax, [rdi+24]
  mov qword ptr [rbp-24], rax
  mov rax, rsi
  mov qword ptr [rbp-40], rdx
  lea rax, [rip + vuna_static_vuna_gv_Base_x46_Effect_x46_Core_x46_bracket_3]
  lea rax, [rip + vuna_static_vuna_Base_x46_Effect_x46_Core_x46_finally_lam49_1]
  mov qword ptr [rbp-64], rax
  mov rax, 0
  mov qword ptr [rbp-72], rax
  mov rsi, rax
  mov rdi, [rbp-64]
  mov r11, [rdi]
  call r11
  mov qword ptr [rbp-80], rax
  call rt_alloc32
  mov qword ptr [rbp-88], rax
  lea rax, [rip + vuna_Base_x46_Effect_x46_Core_x46_finally_lam51]
  mov rdx, [rbp-88]
  mov qword ptr [rdx], rax
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-24]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-96], rax
  call rt_alloc32
  mov qword ptr [rbp-104], rax
  lea rax, [rip + vuna_Base_x46_Effect_x46_Core_x46_finally_lam53]
  mov rdx, [rbp-104]
  mov qword ptr [rdx], rax
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-16]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-112], rax
  mov rdi, [rbp-80]
  mov rsi, [rbp-96]
  mov rdx, rax
  call vuna_Base_x46_Effect_x46_Core_x46_bracket
  mov qword ptr [rbp-120], rax
  mov rdi, rax
  mov rsi, [rbp-40]
  mov rsp, rbp
  pop rbp
  jmp rt_m_run_eff
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Base_x46_Effect_x46_Core_x46_finally
vuna_Base_x46_Effect_x46_Core_x46_finally:
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L47:
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-32], rax
  lea rax, [rip + vuna_Base_x46_Effect_x46_Core_x46_finally_lam48]
  mov rdx, [rbp-32]
  mov qword ptr [rdx], rax
  mov qword ptr [rdx+8], 2
  mov rax, [rbp-16]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-24]
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Base_x46_Effect_x46_Core_x46_usedSmallLimit
vuna_Base_x46_Effect_x46_Core_x46_usedSmallLimit:
  mov rax, 8
  ret
.globl vuna_Base_x46_Effect_x46_Core_x46_emptySt
vuna_Base_x46_Effect_x46_Core_x46_emptySt:
  push rbp
  mov rbp, rsp
  sub rsp, 96
  mov qword ptr [rbp-8], 0
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-16], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-24], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-32], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-40], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-32]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-48], rdx
  mov rax, 0
  mov qword ptr [rbp-56], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-64], rax
  mov rax, 0
  mov qword ptr [rbp-72], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-80], rax
  mov rax, 0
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
  mov rax, [rbp-16]
  mov rdx, [rbp-96]
  mov qword ptr [rdx], rax
  mov rax, [rbp-24]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-48]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-56]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-64]
  mov qword ptr [rdx+32], rax
  mov rax, [rbp-72]
  mov qword ptr [rdx+40], rax
  mov rax, [rbp-80]
  mov qword ptr [rdx+48], rax
  mov rax, [rbp-88]
  mov qword ptr [rdx+56], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Base_x46_Effect_x46_Core_x46_frameKey
vuna_Base_x46_Effect_x46_Core_x46_frameKey:
  push rbp
  mov rbp, rsp
  sub rsp, 112
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L55:
  mov rax, [rbp-16]
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-32], rax
  cmp qword ptr [rbp-32], 0
  jne .L56
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov qword ptr [rbp-40], rax
  mov rax, [rdx+16]
  mov rax, [rdx+24]
  mov rax, [rdx+32]
  mov rax, [rdx+40]
  mov rax, [rdx+48]
  mov rax, [rdx+56]
  mov rax, [rdx+64]
  mov rax, [rdx+72]
  mov rax, [rbp-40]
  jmp .L57
  .L56:
  lea rdi, [rip + .Llit_0]
  add rdi, 8
  mov rsi, [rbp-32]
  mov rdx, [rbp-24]
  call rt_trap_case
  .L57:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Base_x46_Effect_x46_Core_x46_frameName
vuna_Base_x46_Effect_x46_Core_x46_frameName:
  push rbp
  mov rbp, rsp
  sub rsp, 112
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L58:
  mov rax, [rbp-16]
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-32], rax
  cmp qword ptr [rbp-32], 0
  jne .L59
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov rax, [rdx+16]
  mov qword ptr [rbp-48], rax
  mov rax, [rdx+24]
  mov rax, [rdx+32]
  mov rax, [rdx+40]
  mov rax, [rdx+48]
  mov rax, [rdx+56]
  mov rax, [rdx+64]
  mov rax, [rdx+72]
  mov rax, [rbp-48]
  jmp .L60
  .L59:
  lea rdi, [rip + .Llit_1]
  add rdi, 8
  mov rsi, [rbp-32]
  mov rdx, [rbp-24]
  call rt_trap_case
  .L60:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Base_x46_Effect_x46_Core_x46_frameRet
vuna_Base_x46_Effect_x46_Core_x46_frameRet:
  push rbp
  mov rbp, rsp
  sub rsp, 112
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L61:
  mov rax, [rbp-16]
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-32], rax
  cmp qword ptr [rbp-32], 0
  jne .L62
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov rax, [rdx+16]
  mov rax, [rdx+24]
  mov qword ptr [rbp-56], rax
  mov rax, [rdx+32]
  mov rax, [rdx+40]
  mov rax, [rdx+48]
  mov rax, [rdx+56]
  mov rax, [rdx+64]
  mov rax, [rdx+72]
  mov rax, [rbp-56]
  jmp .L63
  .L62:
  lea rdi, [rip + .Llit_2]
  add rdi, 8
  mov rsi, [rbp-32]
  mov rdx, [rbp-24]
  call rt_trap_case
  .L63:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Base_x46_Effect_x46_Core_x46_frameOpH
vuna_Base_x46_Effect_x46_Core_x46_frameOpH:
  push rbp
  mov rbp, rsp
  sub rsp, 112
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L64:
  mov rax, [rbp-16]
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-32], rax
  cmp qword ptr [rbp-32], 0
  jne .L65
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov rax, [rdx+16]
  mov rax, [rdx+24]
  mov rax, [rdx+32]
  mov qword ptr [rbp-64], rax
  mov rax, [rdx+40]
  mov rax, [rdx+48]
  mov rax, [rdx+56]
  mov rax, [rdx+64]
  mov rax, [rdx+72]
  mov rax, [rbp-64]
  jmp .L66
  .L65:
  lea rdi, [rip + .Llit_3]
  add rdi, 8
  mov rsi, [rbp-32]
  mov rdx, [rbp-24]
  call rt_trap_case
  .L66:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Base_x46_Effect_x46_Core_x46_frameKOuter
vuna_Base_x46_Effect_x46_Core_x46_frameKOuter:
  push rbp
  mov rbp, rsp
  sub rsp, 112
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L67:
  mov rax, [rbp-16]
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-32], rax
  cmp qword ptr [rbp-32], 0
  jne .L68
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov rax, [rdx+16]
  mov rax, [rdx+24]
  mov rax, [rdx+32]
  mov rax, [rdx+40]
  mov rax, [rdx+48]
  mov qword ptr [rbp-80], rax
  mov rax, [rdx+56]
  mov rax, [rdx+64]
  mov rax, [rdx+72]
  mov rax, [rbp-80]
  jmp .L69
  .L68:
  lea rdi, [rip + .Llit_4]
  add rdi, 8
  mov rsi, [rbp-32]
  mov rdx, [rbp-24]
  call rt_trap_case
  .L69:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Base_x46_Effect_x46_Core_x46_frameCleanDepth
vuna_Base_x46_Effect_x46_Core_x46_frameCleanDepth:
  push rbp
  mov rbp, rsp
  sub rsp, 112
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L70:
  mov rax, [rbp-16]
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-32], rax
  cmp qword ptr [rbp-32], 0
  jne .L71
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov rax, [rdx+16]
  mov rax, [rdx+24]
  mov rax, [rdx+32]
  mov rax, [rdx+40]
  mov rax, [rdx+48]
  mov rax, [rdx+56]
  mov rax, [rdx+64]
  mov qword ptr [rbp-96], rax
  mov rax, [rdx+72]
  mov rax, [rbp-96]
  jmp .L72
  .L71:
  lea rdi, [rip + .Llit_5]
  add rdi, 8
  mov rsi, [rbp-32]
  mov rdx, [rbp-24]
  call rt_trap_case
  .L72:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Base_x46_Effect_x46_Core_x46_usedEpochSmall
vuna_Base_x46_Effect_x46_Core_x46_usedEpochSmall:
  push rbx
  push r12
  push r13
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 96
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-16], 0
  mov r13, rdi
  mov r12, rsi
  mov rbx, rdx
  mov qword ptr [rbp-40], rcx
  .L73:
  test r13, r13
  jg .L74
  .L73x:
  mov rax, 0
  jmp .L75
  .L74:
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-48], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-56], rax
  cmp qword ptr [rbp-56], 1
  jne .L76
  mov rdx, [rbp-48]
  mov rax, [rdx+8]
  mov qword ptr [rbp-64], rax
  mov qword ptr [rbp-48], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-80], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-88], rax
  mov rax, [rdx+8]
  mov qword ptr [rbp-96], rax
  mov rax, [rbp-88]
  cmp rax, r12
  jne .L78
  mov r11, rbx
  mov r10, [rbp-96]
  xor rax, rax
  cmp r11, r10
  setle al
  jmp .L79
  .L78:
  sub r13, 1
  mov rax, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov qword ptr [rbp-40], rax
  jmp .L73
  .L79:
  jmp .L77
  .L76:
  cmp qword ptr [rbp-56], 0
  jne .L80
  .L76x:
  mov rax, 0
  jmp .L81
  .L80:
  lea rdi, [rip + .Llit_6]
  add rdi, 8
  mov rsi, [rbp-56]
  mov rdx, [rbp-48]
  mov qword ptr [rbp-48], 0
  call rt_trap_case
  .L81:
  .L77:
  .L75:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop r13
  pop r12
  pop rbx
  ret
.globl vuna_Base_x46_Effect_x46_Core_x46_usedEpoch
vuna_Base_x46_Effect_x46_Core_x46_usedEpoch:
  push rbx
  push r12
  push rbp
  mov rbp, rsp
  sub rsp, 128
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  mov qword ptr [rbp-40], rcx
  .L82:
  mov rax, [rbp-16]
  test rax, rax
  jg .L83
  mov rax, 0
  jmp .L84
  .L83:
  mov rax, [rbp-40]
  mov qword ptr [rbp-48], rax
  mov rdx, rax
  mov rax, [rdx]
  mov r12, rax
  test r12, r12
  jne .L85
  mov rdx, [rbp-48]
  mov rax, [rdx+8]
  mov qword ptr [rbp-64], rax
  mov rax, [rbp-16]
  sub rax, 1
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-80], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-88], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-96], rax
  mov rdi, [rbp-72]
  mov rsi, [rbp-80]
  mov rdx, [rbp-88]
  mov rcx, rax
  mov rsp, rbp
  pop rbp
  pop r12
  pop rbx
  jmp vuna_Base_x46_Effect_x46_Core_x46_usedEpochSmall
  .L85:
  cmp r12, 1
  jne .L87
  .L85x:
  mov rdx, [rbp-48]
  mov rax, [rdx+8]
  mov qword ptr [rbp-104], rax
  mov rdi, [rip + rt_caf_Eq_e3b81211eb806eeb_Core_x36_46_x36_Int]
  mov rsi, [rbp-24]
  mov rdx, rax
  call vuna_Base_x46_Container_x46_HashMap_x46_lookup_x36_s9416
  mov qword ptr [rbp-112], rax
  mov rdx, rax
  mov rax, [rdx]
  mov rbx, rax
  cmp rbx, 1
  jne .L89
  mov rdx, [rbp-112]
  mov rax, [rdx+8]
  mov qword ptr [rbp-128], rax
  mov r11, [rbp-32]
  mov r10, rax
  xor rax, rax
  cmp r11, r10
  setle al
  jmp .L90
  .L89:
  test rbx, rbx
  jne .L91
  .L89x:
  mov rax, 0
  jmp .L92
  .L91:
  lea rdi, [rip + .Llit_7]
  add rdi, 8
  mov rsi, rbx
  mov rdx, [rbp-112]
  call rt_trap_case
  .L92:
  .L90:
  jmp .L88
  .L87:
  lea rdi, [rip + .Llit_7]
  add rdi, 8
  mov rsi, r12
  mov rdx, [rbp-48]
  call rt_trap_case
  .L88:
  .L86:
  .L84:
  mov rsp, rbp
  pop rbp
  pop r12
  pop rbx
  ret
.globl vuna_Base_x46_Effect_x46_Core_x46_tailSlot
vuna_Base_x46_Effect_x46_Core_x46_tailSlot:
  mov rax, -1
  ret
.globl vuna_Base_x46_Effect_x46_Core_x46_markUsedSmall
vuna_Base_x46_Effect_x46_Core_x46_markUsedSmall:
  push rbx
  push r12
  push r13
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 320
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-248], 0
  mov qword ptr [rbp-240], 0
  mov qword ptr [rbp-104], 0
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-16], rdi
  mov rbx, rsi
  mov r12, rdx
  mov qword ptr [rbp-40], rcx
  .L93:
  mov rax, [rbp-16]
  test rax, rax
  jg .L94
  mov qword ptr [rbp-48], rbx
  mov qword ptr [rbp-56], r12
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-64], rax
  mov rax, rbx
  mov rdx, [rbp-64]
  mov qword ptr [rdx], rax
  mov qword ptr [rdx+8], r12
  mov rax, rdx
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-72], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-80], rax
  call rt_alloc32
  mov qword ptr [rbp-88], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-88], 0
  jmp .L95
  .L94:
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-96], rax
  mov rdx, rax
  mov rax, [rdx]
  mov r13, rax
  cmp r13, 1
  jne .L96
  mov rdx, [rbp-96]
  mov rax, [rdx+8]
  mov qword ptr [rbp-112], rax
  mov qword ptr [rbp-96], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-120], rax
  mov rax, [rbp-112]
  mov qword ptr [rbp-112], 0
  mov qword ptr [rbp-128], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-136], rax
  mov qword ptr [rbp-128], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-144], rax
  mov rax, [rbp-136]
  cmp rax, rbx
  jne .L98
  mov qword ptr [rbp-152], rbx
  mov qword ptr [rbp-160], r12
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-168], rax
  mov rax, rbx
  mov rdx, [rbp-168]
  mov qword ptr [rdx], rax
  mov qword ptr [rdx+8], r12
  mov rax, rdx
  mov qword ptr [rbp-168], 0
  mov qword ptr [rbp-176], rax
  mov rax, [rbp-120]
  mov qword ptr [rbp-120], 0
  mov qword ptr [rbp-184], rax
  call rt_alloc32
  mov qword ptr [rbp-192], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-176]
  mov qword ptr [rbp-176], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-184]
  mov qword ptr [rbp-184], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-192], 0
  jmp .L99
  .L98:
  mov rax, [rbp-136]
  mov qword ptr [rbp-200], rax
  mov rax, [rbp-144]
  mov qword ptr [rbp-144], 0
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
  mov rax, [rbp-16]
  sub rax, 1
  mov qword ptr [rbp-232], rax
  mov r11, rbx
  mov r10, r12
  mov rax, [rbp-120]
  mov qword ptr [rbp-120], 0
  mov qword ptr [rbp-256], rax
  mov rdi, [rbp-232]
  mov rsi, r11
  mov rdx, r10
  mov rcx, rax
  mov qword ptr [rbp-256], 0
  call vuna_Base_x46_Effect_x46_Core_x46_markUsedSmall
  mov qword ptr [rbp-264], rax
  call rt_alloc32
  mov qword ptr [rbp-272], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-224]
  mov qword ptr [rbp-224], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-264]
  mov qword ptr [rbp-264], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  .L99:
  jmp .L97
  .L96:
  test r13, r13
  jne .L100
  .L96x:
  mov qword ptr [rbp-280], rbx
  mov qword ptr [rbp-288], r12
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-296], rax
  mov rax, rbx
  mov rdx, [rbp-296]
  mov qword ptr [rdx], rax
  mov qword ptr [rdx+8], r12
  mov rax, rdx
  mov qword ptr [rbp-296], 0
  mov qword ptr [rbp-304], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-312], rax
  call rt_alloc32
  mov qword ptr [rbp-320], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-304]
  mov qword ptr [rbp-304], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-312]
  mov qword ptr [rbp-312], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-320], 0
  jmp .L101
  .L100:
  lea rdi, [rip + .Llit_8]
  add rdi, 8
  mov rsi, r13
  mov rdx, [rbp-96]
  mov qword ptr [rbp-96], 0
  call rt_trap_case
  .L101:
  .L97:
  .L95:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop r13
  pop r12
  pop rbx
  ret
.globl vuna_Base_x46_Effect_x46_Core_x46_usedLen
vuna_Base_x46_Effect_x46_Core_x46_usedLen:
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 96
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-96], 0
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L102:
  mov rax, [rbp-16]
  test rax, rax
  jg .L103
  mov rax, 0
  jmp .L104
  .L103:
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rbx, [rdx]
  test rbx, rbx
  jne .L105
  mov rax, 0
  jmp .L106
  .L105:
  cmp rbx, 1
  jne .L107
  .L105x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-56], rax
  mov rax, 1
  mov qword ptr [rbp-64], rax
  mov rax, [rbp-16]
  sub rax, 1
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-80], rax
  mov rdi, [rbp-72]
  mov rsi, rax
  mov qword ptr [rbp-80], 0
  call vuna_Base_x46_Effect_x46_Core_x46_usedLen
  mov qword ptr [rbp-88], rax
  mov rdi, [rbp-64]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp rt_add
  .L107:
  lea rdi, [rip + .Llit_9]
  add rdi, 8
  mov rsi, rbx
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  call rt_trap_case
  .L108:
  .L106:
  .L104:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Base_x46_Effect_x46_Core_x46_markUsed
vuna_Base_x46_Effect_x46_Core_x46_markUsed:
  push rbx
  push r12
  push r13
  push r14
  push rbp
  mov rbp, rsp
  sub rsp, 256
  mov qword ptr [rbp-8], 0
  mov r14, rdi
  mov r13, rsi
  mov r12, rdx
  mov qword ptr [rbp-40], rcx
  .L109:
  test r14, r14
  jg .L110
  .L109x:
  mov qword ptr [rbp-48], r13
  mov qword ptr [rbp-56], r12
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-64], rax
  mov rax, r13
  mov rdx, [rbp-64]
  mov qword ptr [rdx], rax
  mov qword ptr [rdx+8], r12
  mov qword ptr [rbp-72], rdx
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-80], rax
  call rt_alloc32
  mov qword ptr [rbp-88], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-72]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-80]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-96], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-104], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-96]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L111
  .L110:
  mov rax, [rbp-40]
  mov qword ptr [rbp-112], rax
  mov rdx, rax
  mov rax, [rdx]
  mov rbx, rax
  test rbx, rbx
  jne .L112
  mov rdx, [rbp-112]
  mov rax, [rdx+8]
  mov qword ptr [rbp-128], rax
  mov rax, r14
  sub rax, 1
  mov qword ptr [rbp-136], rax
  mov r11, r13
  mov r10, r12
  mov rax, [rbp-128]
  mov qword ptr [rbp-160], rax
  mov rdi, [rbp-136]
  mov rsi, r11
  mov rdx, r10
  mov rcx, rax
  call vuna_Base_x46_Effect_x46_Core_x46_markUsedSmall
  mov qword ptr [rbp-168], rax
  mov rax, r14
  sub rax, 1
  mov qword ptr [rbp-176], rax
  mov rax, [rbp-168]
  mov qword ptr [rbp-184], rax
  mov rdi, [rbp-176]
  mov rsi, rax
  call vuna_Base_x46_Effect_x46_Core_x46_usedLen
  mov qword ptr [rbp-192], rax
  mov rax, [rip + rt_caf_Base_x46_Effect_x46_Core_x46_usedSmallLimit]
  mov qword ptr [rbp-200], rax
  mov rdi, [rbp-192]
  mov rsi, rax
  call rt_gt_int
  test rax, rax
  je .L114
  mov rdi, [rip + rt_caf_Eq_e3b81211eb806eeb_Core_x36_46_x36_Int]
  mov rsi, [rbp-168]
  call vuna_Base_x46_Container_x46_HashMap_x46_fromList_x36_s9417
  mov qword ptr [rbp-208], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-216], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-208]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L115
  .L114:
  mov rax, [rbp-168]
  mov qword ptr [rbp-224], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-232], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-224]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  .L115:
  jmp .L113
  .L112:
  cmp rbx, 1
  jne .L116
  .L112x:
  mov rdx, [rbp-112]
  mov rax, [rdx+8]
  mov qword ptr [rbp-240], rax
  mov rdi, [rip + rt_caf_Eq_e3b81211eb806eeb_Core_x36_46_x36_Int]
  mov rsi, r13
  mov rdx, r12
  mov rcx, rax
  call vuna_Base_x46_Container_x46_HashMap_x46_insert_x36_s9418
  mov qword ptr [rbp-248], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-256], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-248]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L117
  .L116:
  lea rdi, [rip + .Llit_10]
  add rdi, 8
  mov rsi, rbx
  mov rdx, [rbp-112]
  call rt_trap_case
  .L117:
  .L113:
  .L111:
  mov rsp, rbp
  pop rbp
  pop r14
  pop r13
  pop r12
  pop rbx
  ret
.globl vuna_Base_x46_Effect_x46_Core_x46_prependFree
vuna_Base_x46_Effect_x46_Core_x46_prependFree:
  push rbp
  mov rbp, rsp
  sub rsp, 48
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .p2align 4
  .L118:
  mov rax, [rbp-16]
  mov qword ptr [rbp-32], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-40], rax
  call rt_alloc32
  mov qword ptr [rbp-48], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-32]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-40]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Base_x46_Effect_x46_Core_x46_samePrompt
vuna_Base_x46_Effect_x46_Core_x46_samePrompt:
  push rbp
  mov rbp, rsp
  sub rsp, 224
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L119:
  mov rax, [rbp-16]
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 0
  jne .L120
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov rax, [rdx+16]
  mov rax, [rdx+24]
  mov rax, [rdx+32]
  mov rax, [rdx+40]
  mov rax, [rdx+48]
  mov rax, [rdx+56]
  mov rax, [rdx+64]
  mov rax, [rdx+72]
  jmp .L121
  .L120:
  lea rdi, [rip + .Llit_11]
  add rdi, 8
  mov rsi, [rbp-40]
  mov rdx, [rbp-32]
  call rt_trap_case
  .L121:
  mov qword ptr [rbp-120], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-128], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-136], rax
  cmp qword ptr [rbp-136], 0
  jne .L122
  mov rdx, [rbp-128]
  mov rax, [rdx+8]
  mov rax, [rdx+16]
  mov rax, [rdx+24]
  mov rax, [rdx+32]
  mov rax, [rdx+40]
  mov rax, [rdx+48]
  mov rax, [rdx+56]
  mov rax, [rdx+64]
  mov rax, [rdx+72]
  jmp .L123
  .L122:
  lea rdi, [rip + .Llit_11]
  add rdi, 8
  mov rsi, [rbp-136]
  mov rdx, [rbp-128]
  call rt_trap_case
  .L123:
  mov qword ptr [rbp-216], rax
  mov rdi, [rbp-120]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp rt_eq_int
.globl vuna_Base_x46_Effect_x46_Core_x46_inChain
vuna_Base_x46_Effect_x46_Core_x46_inChain:
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 336
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-336], 0
  mov qword ptr [rbp-328], 0
  mov qword ptr [rbp-312], 0
  mov qword ptr [rbp-304], 0
  mov qword ptr [rbp-296], 0
  mov qword ptr [rbp-288], 0
  mov qword ptr [rbp-280], 0
  mov qword ptr [rbp-272], 0
  mov qword ptr [rbp-240], 0
  mov qword ptr [rbp-232], 0
  mov qword ptr [rbp-224], 0
  mov qword ptr [rbp-216], 0
  mov qword ptr [rbp-208], 0
  mov qword ptr [rbp-200], 0
  mov qword ptr [rbp-192], 0
  mov qword ptr [rbp-184], 0
  mov qword ptr [rbp-176], 0
  mov qword ptr [rbp-144], 0
  mov qword ptr [rbp-136], 0
  mov qword ptr [rbp-128], 0
  mov qword ptr [rbp-120], 0
  mov qword ptr [rbp-112], 0
  mov qword ptr [rbp-104], 0
  mov qword ptr [rbp-96], 0
  mov qword ptr [rbp-88], 0
  mov qword ptr [rbp-80], 0
  mov qword ptr [rbp-16], 0
  mov rbx, rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  .L124:
  test rbx, rbx
  jg .L125
  .L124x:
  mov rax, 0
  jmp .L126
  .L125:
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-40], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-48], rax
  cmp qword ptr [rbp-48], 0
  jne .L127
  mov rax, 0
  jmp .L128
  .L127:
  cmp qword ptr [rbp-48], 1
  jne .L129
  .L127x:
  mov rdx, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-56], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-64], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-72], rax
  cmp qword ptr [rbp-72], 0
  jne .L131
  mov rdx, [rbp-64]
  mov rax, [rdx+8]
  mov rax, [rdx+16]
  mov rax, [rdx+24]
  mov rax, [rdx+32]
  mov rax, [rdx+40]
  mov rax, [rdx+48]
  mov rax, [rdx+56]
  mov rax, [rdx+64]
  mov qword ptr [rbp-64], 0
  mov rax, [rdx+72]
  jmp .L132
  .L131:
  lea rdi, [rip + .Llit_12]
  add rdi, 8
  mov rsi, [rbp-72]
  mov rdx, [rbp-64]
  mov qword ptr [rbp-64], 0
  call rt_trap_case
  .L132:
  mov qword ptr [rbp-152], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-160], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-168], rax
  cmp qword ptr [rbp-168], 0
  jne .L133
  mov rdx, [rbp-160]
  mov rax, [rdx+8]
  mov rax, [rdx+16]
  mov rax, [rdx+24]
  mov rax, [rdx+32]
  mov rax, [rdx+40]
  mov rax, [rdx+48]
  mov rax, [rdx+56]
  mov rax, [rdx+64]
  mov qword ptr [rbp-160], 0
  mov rax, [rdx+72]
  jmp .L134
  .L133:
  lea rdi, [rip + .Llit_12]
  add rdi, 8
  mov rsi, [rbp-168]
  mov rdx, [rbp-160]
  mov qword ptr [rbp-160], 0
  call rt_trap_case
  .L134:
  mov qword ptr [rbp-248], rax
  mov rdi, [rbp-152]
  mov rsi, rax
  call rt_eq_int
  test rax, rax
  je .L135
  mov rax, 1
  jmp .L136
  .L135:
  sub rbx, 1
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-256], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-264], rax
  cmp qword ptr [rbp-264], 0
  jne .L137
  mov rdx, [rbp-256]
  mov rax, [rdx+8]
  mov rax, [rdx+16]
  mov rax, [rdx+24]
  mov rax, [rdx+32]
  mov rax, [rdx+40]
  mov rax, [rdx+48]
  mov rax, [rdx+56]
  mov qword ptr [rbp-320], rax
  mov rax, [rdx+64]
  mov qword ptr [rbp-256], 0
  mov rax, [rdx+72]
  mov rax, [rbp-320]
  jmp .L138
  .L137:
  lea rdi, [rip + .Llit_12]
  add rdi, 8
  mov rsi, [rbp-264]
  mov rdx, [rbp-256]
  mov qword ptr [rbp-256], 0
  call rt_trap_case
  .L138:
  mov qword ptr [rbp-32], rax
  jmp .L124
  .L136:
  jmp .L130
  .L129:
  lea rdi, [rip + .Llit_12]
  add rdi, 8
  mov rsi, [rbp-48]
  mov rdx, [rbp-40]
  mov qword ptr [rbp-40], 0
  call rt_trap_case
  .L130:
  .L128:
  .L126:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Base_x46_Effect_x46_Core_x46_reinstallIfMissing
vuna_Base_x46_Effect_x46_Core_x46_reinstallIfMissing:
  push rbp
  mov rbp, rsp
  sub rsp, 224
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  .L139:
  mov rdi, [rbp-16]
  mov rsi, [rbp-24]
  mov rdx, [rbp-32]
  call vuna_Base_x46_Effect_x46_Core_x46_inChain
  test rax, rax
  je .L140
  mov rax, [rbp-32]
  jmp .L141
  .L140:
  mov rax, [rbp-24]
  mov qword ptr [rbp-40], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-48], rax
  cmp qword ptr [rbp-48], 0
  jne .L142
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov qword ptr [rbp-56], rax
  mov rax, [rdx+16]
  mov qword ptr [rbp-64], rax
  mov rax, [rdx+24]
  mov qword ptr [rbp-72], rax
  mov rax, [rdx+32]
  mov qword ptr [rbp-80], rax
  mov rax, [rdx+40]
  mov qword ptr [rbp-88], rax
  mov rax, [rdx+48]
  mov qword ptr [rbp-96], rax
  mov rax, [rdx+56]
  mov rax, [rdx+64]
  mov qword ptr [rbp-112], rax
  mov rax, [rdx+72]
  mov qword ptr [rbp-120], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-128], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-136], rax
  mov rax, [rbp-72]
  mov qword ptr [rbp-144], rax
  mov rax, [rbp-80]
  mov qword ptr [rbp-152], rax
  mov rax, [rbp-88]
  mov qword ptr [rbp-160], rax
  mov rax, [rbp-96]
  mov qword ptr [rbp-168], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-176], rax
  mov rax, [rbp-112]
  mov qword ptr [rbp-184], rax
  mov rax, [rbp-120]
  mov qword ptr [rbp-192], rax
  mov rdi, 80
  call rt_alloc_fast
  mov qword ptr [rax+80], 0
  mov qword ptr [rax+88], 0
  mov qword ptr [rax+96], 0
  mov qword ptr [rax+104], 0
  mov qword ptr [rax+112], 0
  mov qword ptr [rbp-200], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-128]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-136]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-144]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-152]
  mov qword ptr [rdx+32], rax
  mov rax, [rbp-160]
  mov qword ptr [rdx+40], rax
  mov rax, [rbp-168]
  mov qword ptr [rdx+48], rax
  mov rax, [rbp-176]
  mov qword ptr [rdx+56], rax
  mov rax, [rbp-184]
  mov qword ptr [rdx+64], rax
  mov rax, [rbp-192]
  mov qword ptr [rdx+72], rax
  mov rax, rdx
  jmp .L143
  .L142:
  lea rdi, [rip + .Llit_13]
  add rdi, 8
  mov rsi, [rbp-48]
  mov rdx, [rbp-40]
  call rt_trap_case
  .L143:
  mov qword ptr [rbp-208], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-216], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-208]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  .L141:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Base_x46_Effect_x46_Core_x46_findFrame
vuna_Base_x46_Effect_x46_Core_x46_findFrame:
  push rbx
  push r12
  push r13
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 384
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-384], 0
  mov qword ptr [rbp-376], 0
  mov qword ptr [rbp-368], 0
  mov qword ptr [rbp-352], 0
  mov qword ptr [rbp-344], 0
  mov qword ptr [rbp-336], 0
  mov qword ptr [rbp-328], 0
  mov qword ptr [rbp-320], 0
  mov qword ptr [rbp-312], 0
  mov qword ptr [rbp-272], 0
  mov qword ptr [rbp-256], 0
  mov qword ptr [rbp-248], 0
  mov qword ptr [rbp-240], 0
  mov qword ptr [rbp-232], 0
  mov qword ptr [rbp-224], 0
  mov qword ptr [rbp-216], 0
  mov qword ptr [rbp-208], 0
  mov qword ptr [rbp-192], 0
  mov qword ptr [rbp-168], 0
  mov qword ptr [rbp-152], 0
  mov qword ptr [rbp-144], 0
  mov qword ptr [rbp-136], 0
  mov qword ptr [rbp-128], 0
  mov qword ptr [rbp-120], 0
  mov qword ptr [rbp-112], 0
  mov qword ptr [rbp-104], 0
  mov qword ptr [rbp-96], 0
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-16], 0
  mov r13, rdi
  mov r12, rsi
  mov rbx, rdx
  mov qword ptr [rbp-40], rcx
  .L144:
  test r13, r13
  jg .L145
  .L144x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L146
  .L145:
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-48], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-56], rax
  cmp qword ptr [rbp-56], 0
  jne .L147
  lea rax, [rip + rt_zero_ctor]
  jmp .L148
  .L147:
  cmp qword ptr [rbp-56], 1
  jne .L149
  .L147x:
  mov rdx, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-64], rax
  mov qword ptr [rbp-72], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-80], rax
  cmp qword ptr [rbp-80], 0
  jne .L151
  mov rdx, [rbp-72]
  mov rax, [rdx+8]
  mov qword ptr [rbp-88], rax
  mov rax, [rdx+16]
  mov rax, [rdx+24]
  mov rax, [rdx+32]
  mov rax, [rdx+40]
  mov rax, [rdx+48]
  mov rax, [rdx+56]
  mov rax, [rdx+64]
  mov qword ptr [rbp-72], 0
  mov rax, [rdx+72]
  mov rax, [rbp-88]
  jmp .L152
  .L151:
  lea rdi, [rip + .Llit_14]
  add rdi, 8
  mov rsi, [rbp-80]
  mov rdx, [rbp-72]
  mov qword ptr [rbp-72], 0
  call rt_trap_case
  .L152:
  mov qword ptr [rbp-160], rax
  mov r11, r12
  mov rdi, rax
  mov rsi, r11
  call rt_eq_int
  test rax, rax
  je .L153
  mov rax, [rbp-64]
  mov qword ptr [rbp-176], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-184], rax
  cmp qword ptr [rbp-184], 0
  jne .L155
  mov rdx, [rbp-176]
  mov rax, [rdx+8]
  mov rax, [rdx+16]
  mov qword ptr [rbp-200], rax
  mov rax, [rdx+24]
  mov rax, [rdx+32]
  mov rax, [rdx+40]
  mov rax, [rdx+48]
  mov rax, [rdx+56]
  mov rax, [rdx+64]
  mov qword ptr [rbp-176], 0
  mov rax, [rdx+72]
  mov rax, [rbp-200]
  jmp .L156
  .L155:
  lea rdi, [rip + .Llit_14]
  add rdi, 8
  mov rsi, [rbp-184]
  mov rdx, [rbp-176]
  mov qword ptr [rbp-176], 0
  call rt_trap_case
  .L156:
  mov qword ptr [rbp-264], rax
  mov r11, rbx
  mov rdi, rax
  mov rsi, r11
  call rt_eq_int
  jmp .L154
  .L153:
  mov rax, 0
  .L154:
  test rax, rax
  je .L157
  .L154x:
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-280], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-288], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-280]
  mov qword ptr [rbp-280], 0
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-288], 0
  jmp .L158
  .L157:
  sub r13, 1
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-296], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-304], rax
  cmp qword ptr [rbp-304], 0
  jne .L159
  mov rdx, [rbp-296]
  mov rax, [rdx+8]
  mov rax, [rdx+16]
  mov rax, [rdx+24]
  mov rax, [rdx+32]
  mov rax, [rdx+40]
  mov rax, [rdx+48]
  mov rax, [rdx+56]
  mov qword ptr [rbp-360], rax
  mov rax, [rdx+64]
  mov qword ptr [rbp-296], 0
  mov rax, [rdx+72]
  mov rax, [rbp-360]
  jmp .L160
  .L159:
  lea rdi, [rip + .Llit_14]
  add rdi, 8
  mov rsi, [rbp-304]
  mov rdx, [rbp-296]
  mov qword ptr [rbp-296], 0
  call rt_trap_case
  .L160:
  mov qword ptr [rbp-40], rax
  jmp .L144
  .L158:
  jmp .L150
  .L149:
  lea rdi, [rip + .Llit_14]
  add rdi, 8
  mov rsi, [rbp-56]
  mov rdx, [rbp-48]
  mov qword ptr [rbp-48], 0
  call rt_trap_case
  .L150:
  .L148:
  .L146:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop r13
  pop r12
  pop rbx
  ret
.globl vuna_Base_x46_Effect_x46_Core_x46_removeFrame
vuna_Base_x46_Effect_x46_Core_x46_removeFrame:
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 640
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-640], 0
  mov qword ptr [rbp-576], 0
  mov qword ptr [rbp-568], 0
  mov qword ptr [rbp-552], 0
  mov qword ptr [rbp-544], 0
  mov qword ptr [rbp-536], 0
  mov qword ptr [rbp-528], 0
  mov qword ptr [rbp-520], 0
  mov qword ptr [rbp-512], 0
  mov qword ptr [rbp-408], 0
  mov qword ptr [rbp-336], 0
  mov qword ptr [rbp-328], 0
  mov qword ptr [rbp-312], 0
  mov qword ptr [rbp-304], 0
  mov qword ptr [rbp-296], 0
  mov qword ptr [rbp-288], 0
  mov qword ptr [rbp-280], 0
  mov qword ptr [rbp-272], 0
  mov qword ptr [rbp-240], 0
  mov qword ptr [rbp-232], 0
  mov qword ptr [rbp-224], 0
  mov qword ptr [rbp-216], 0
  mov qword ptr [rbp-208], 0
  mov qword ptr [rbp-200], 0
  mov qword ptr [rbp-192], 0
  mov qword ptr [rbp-184], 0
  mov qword ptr [rbp-176], 0
  mov qword ptr [rbp-144], 0
  mov qword ptr [rbp-136], 0
  mov qword ptr [rbp-128], 0
  mov qword ptr [rbp-120], 0
  mov qword ptr [rbp-112], 0
  mov qword ptr [rbp-104], 0
  mov qword ptr [rbp-96], 0
  mov qword ptr [rbp-88], 0
  mov qword ptr [rbp-80], 0
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  .L161:
  mov rax, [rbp-16]
  test rax, rax
  jg .L162
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  jmp .L163
  .L162:
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-40], rax
  mov rdx, rax
  mov rbx, [rdx]
  test rbx, rbx
  jne .L164
  lea rax, [rip + rt_zero_ctor]
  jmp .L165
  .L164:
  cmp rbx, 1
  jne .L166
  .L164x:
  mov rdx, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-56], rax
  mov qword ptr [rbp-64], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-72], rax
  cmp qword ptr [rbp-72], 0
  jne .L168
  mov rdx, [rbp-64]
  mov rax, [rdx+8]
  mov rax, [rdx+16]
  mov rax, [rdx+24]
  mov rax, [rdx+32]
  mov rax, [rdx+40]
  mov rax, [rdx+48]
  mov rax, [rdx+56]
  mov rax, [rdx+64]
  mov qword ptr [rbp-64], 0
  mov rax, [rdx+72]
  jmp .L169
  .L168:
  lea rdi, [rip + .Llit_15]
  add rdi, 8
  mov rsi, [rbp-72]
  mov rdx, [rbp-64]
  mov qword ptr [rbp-64], 0
  call rt_trap_case
  .L169:
  mov qword ptr [rbp-152], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-160], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-168], rax
  cmp qword ptr [rbp-168], 0
  jne .L170
  mov rdx, [rbp-160]
  mov rax, [rdx+8]
  mov rax, [rdx+16]
  mov rax, [rdx+24]
  mov rax, [rdx+32]
  mov rax, [rdx+40]
  mov rax, [rdx+48]
  mov rax, [rdx+56]
  mov rax, [rdx+64]
  mov qword ptr [rbp-160], 0
  mov rax, [rdx+72]
  jmp .L171
  .L170:
  lea rdi, [rip + .Llit_15]
  add rdi, 8
  mov rsi, [rbp-168]
  mov rdx, [rbp-160]
  mov qword ptr [rbp-160], 0
  call rt_trap_case
  .L171:
  mov qword ptr [rbp-248], rax
  mov rdi, [rbp-152]
  mov rsi, rax
  call rt_eq_int
  test rax, rax
  je .L172
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-256], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-264], rax
  cmp qword ptr [rbp-264], 0
  jne .L174
  mov rdx, [rbp-256]
  mov rax, [rdx+8]
  mov rax, [rdx+16]
  mov rax, [rdx+24]
  mov rax, [rdx+32]
  mov rax, [rdx+40]
  mov rax, [rdx+48]
  mov rax, [rdx+56]
  mov qword ptr [rbp-320], rax
  mov rax, [rdx+64]
  mov qword ptr [rbp-256], 0
  mov rax, [rdx+72]
  mov rax, [rbp-320]
  mov qword ptr [rbp-320], 0
  jmp .L175
  .L174:
  lea rdi, [rip + .Llit_15]
  add rdi, 8
  mov rsi, [rbp-264]
  mov rdx, [rbp-256]
  mov qword ptr [rbp-256], 0
  call rt_trap_case
  .L175:
  jmp .L173
  .L172:
  mov rax, [rbp-56]
  mov qword ptr [rbp-344], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-352], rax
  cmp qword ptr [rbp-352], 0
  jne .L176
  mov rdx, [rbp-344]
  mov rax, [rdx+8]
  mov qword ptr [rbp-360], rax
  mov rax, [rdx+16]
  mov qword ptr [rbp-368], rax
  mov rax, [rdx+24]
  mov qword ptr [rbp-376], rax
  mov rax, [rdx+32]
  mov qword ptr [rbp-384], rax
  mov rax, [rdx+40]
  mov qword ptr [rbp-392], rax
  mov rax, [rdx+48]
  mov qword ptr [rbp-400], rax
  mov rax, [rdx+56]
  mov rax, [rdx+64]
  mov qword ptr [rbp-416], rax
  mov qword ptr [rbp-344], 0
  mov rax, [rdx+72]
  mov qword ptr [rbp-424], rax
  mov rax, [rbp-360]
  mov qword ptr [rbp-432], rax
  mov rax, [rbp-368]
  mov qword ptr [rbp-440], rax
  mov rax, [rbp-376]
  mov qword ptr [rbp-376], 0
  mov qword ptr [rbp-448], rax
  mov rax, [rbp-384]
  mov qword ptr [rbp-384], 0
  mov qword ptr [rbp-456], rax
  mov rax, [rbp-392]
  mov qword ptr [rbp-392], 0
  mov qword ptr [rbp-464], rax
  mov rax, [rbp-400]
  mov qword ptr [rbp-400], 0
  mov qword ptr [rbp-472], rax
  mov rax, [rbp-16]
  sub rax, 1
  mov qword ptr [rbp-480], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-488], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-496], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-504], rax
  cmp qword ptr [rbp-504], 0
  jne .L178
  mov rdx, [rbp-496]
  mov rax, [rdx+8]
  mov rax, [rdx+16]
  mov rax, [rdx+24]
  mov rax, [rdx+32]
  mov rax, [rdx+40]
  mov rax, [rdx+48]
  mov rax, [rdx+56]
  mov qword ptr [rbp-560], rax
  mov rax, [rdx+64]
  mov qword ptr [rbp-496], 0
  mov rax, [rdx+72]
  mov rax, [rbp-560]
  mov qword ptr [rbp-560], 0
  jmp .L179
  .L178:
  lea rdi, [rip + .Llit_15]
  add rdi, 8
  mov rsi, [rbp-504]
  mov rdx, [rbp-496]
  mov qword ptr [rbp-496], 0
  call rt_trap_case
  .L179:
  mov qword ptr [rbp-584], rax
  mov rdi, [rbp-480]
  mov rsi, [rbp-488]
  mov qword ptr [rbp-488], 0
  mov rdx, rax
  mov qword ptr [rbp-584], 0
  call vuna_Base_x46_Effect_x46_Core_x46_removeFrame
  mov qword ptr [rbp-592], rax
  mov rax, [rbp-416]
  mov qword ptr [rbp-600], rax
  mov rax, [rbp-424]
  mov qword ptr [rbp-608], rax
  mov rdi, 80
  call rt_alloc_fast
  mov qword ptr [rax+80], 0
  mov qword ptr [rax+88], 0
  mov qword ptr [rax+96], 0
  mov qword ptr [rax+104], 0
  mov qword ptr [rax+112], 0
  mov qword ptr [rbp-616], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-432]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-440]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-448]
  mov qword ptr [rbp-448], 0
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-456]
  mov qword ptr [rbp-456], 0
  mov qword ptr [rdx+32], rax
  mov rax, [rbp-464]
  mov qword ptr [rbp-464], 0
  mov qword ptr [rdx+40], rax
  mov rax, [rbp-472]
  mov qword ptr [rbp-472], 0
  mov qword ptr [rdx+48], rax
  mov rax, [rbp-592]
  mov qword ptr [rbp-592], 0
  mov qword ptr [rdx+56], rax
  mov rax, [rbp-600]
  mov qword ptr [rdx+64], rax
  mov rax, [rbp-608]
  mov qword ptr [rdx+72], rax
  mov rax, rdx
  mov qword ptr [rbp-616], 0
  mov qword ptr [rbp-624], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-632], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-624]
  mov qword ptr [rbp-624], 0
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-632], 0
  jmp .L177
  .L176:
  lea rdi, [rip + .Llit_15]
  add rdi, 8
  mov rsi, [rbp-352]
  mov rdx, [rbp-344]
  mov qword ptr [rbp-344], 0
  call rt_trap_case
  .L177:
  .L173:
  jmp .L167
  .L166:
  lea rdi, [rip + .Llit_15]
  add rdi, 8
  mov rsi, rbx
  mov rdx, [rbp-40]
  mov qword ptr [rbp-40], 0
  call rt_trap_case
  .L167:
  .L165:
  .L163:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Base_x46_Effect_x46_Core_x46_dropCleanups
vuna_Base_x46_Effect_x46_Core_x46_dropCleanups:
  push rbx
  push r12
  push r13
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 192
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-192], 0
  mov qword ptr [rbp-168], 0
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-16], 0
  mov r13, rdi
  mov r12, rsi
  mov qword ptr [rbp-32], rdx
  mov rbx, rcx
  .L180:
  test r13, r13
  jg .L181
  .L180x:
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-48], rax
  mov qword ptr [rbp-56], rbx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-64], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rdx, [rbp-64]
  mov qword ptr [rdx], rax
  mov qword ptr [rdx+8], rbx
  mov rax, rdx
  mov qword ptr [rbp-64], 0
  jmp .L182
  .L181:
  cmp rbx, r12
  jg .L183
  .L181x:
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-72], rax
  mov qword ptr [rbp-80], rbx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-88], rax
  mov rax, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov rdx, [rbp-88]
  mov qword ptr [rdx], rax
  mov qword ptr [rdx+8], rbx
  mov rax, rdx
  mov qword ptr [rbp-88], 0
  jmp .L184
  .L183:
  mov rax, [rbp-32]
  mov qword ptr [rbp-96], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-104], rax
  cmp qword ptr [rbp-104], 0
  jne .L185
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-112], rax
  mov qword ptr [rbp-120], rbx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-128], rax
  mov rax, [rbp-112]
  mov qword ptr [rbp-112], 0
  mov rdx, [rbp-128]
  mov qword ptr [rdx], rax
  mov qword ptr [rdx+8], rbx
  mov rax, rdx
  mov qword ptr [rbp-128], 0
  jmp .L186
  .L185:
  cmp qword ptr [rbp-104], 1
  jne .L187
  .L185x:
  mov rdx, [rbp-96]
  mov rax, [rdx+8]
  mov qword ptr [rbp-136], rax
  mov qword ptr [rbp-96], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-144], rax
  mov rax, [rbp-136]
  mov qword ptr [rbp-152], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-160], rax
  cmp qword ptr [rbp-160], 0
  jne .L189
  mov rdx, [rbp-152]
  mov qword ptr [rbp-152], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-176], rax
  mov rax, 0
  mov qword ptr [rbp-184], rax
  mov rax, [rbp-176]
  mov rax, [rax+8]
  cmp rax, 1
  jne .L191
  mov rsi, [rbp-184]
  mov rdi, [rbp-176]
  mov r11, [rdi]
  call r11
  jmp .L192
  .L191:
  sub rsp, 8
  mov rax, [rbp-184]
  push rax
  mov rdx, rsp
  mov rsi, 1
  mov rdi, [rbp-176]
  call rt_apply
  add rsp, 16
  .L192:
  jmp .L190
  .L189:
  lea rdi, [rip + .Llit_16]
  add rdi, 8
  mov rsi, [rbp-160]
  mov rdx, [rbp-152]
  mov qword ptr [rbp-152], 0
  call rt_trap_case
  .L190:
  sub r13, 1
  mov rax, [rbp-144]
  mov qword ptr [rbp-144], 0
  mov qword ptr [rbp-32], rax
  sub rbx, 1
  jmp .L180
  .L187:
  lea rdi, [rip + .Llit_16]
  add rdi, 8
  mov rsi, [rbp-104]
  mov rdx, [rbp-96]
  mov qword ptr [rbp-96], 0
  call rt_trap_case
  .L188:
  .L186:
  .L184:
  .L182:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop r13
  pop r12
  pop rbx
  ret
.globl vuna_gv_Base_x46_Effect_x46_Core_x46_frameKOuter
vuna_gv_Base_x46_Effect_x46_Core_x46_frameKOuter:
  mov rdi, rsi
  jmp vuna_Base_x46_Effect_x46_Core_x46_frameKOuter
.globl vuna_Base_x46_Effect_x46_Core_x46_finish
vuna_Base_x46_Effect_x46_Core_x46_finish:
  push rbp
  mov rbp, rsp
  sub rsp, 320
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  mov qword ptr [rbp-40], rcx
  .L193:
  mov rax, [rbp-16]
  mov qword ptr [rbp-48], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-56], rax
  mov rdi, rax
  call vuna_Base_x46_Effect_x46_Core_x46_frameCleanDepth
  mov qword ptr [rbp-64], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-72], rax
  mov rdx, rax
  mov rax, [rdx+48]
  mov qword ptr [rbp-80], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-88], rax
  mov rdx, rax
  mov rax, [rdx+56]
  mov qword ptr [rbp-96], rax
  mov rdi, [rbp-48]
  mov rsi, [rbp-64]
  mov rdx, [rbp-80]
  mov rcx, rax
  call vuna_Base_x46_Effect_x46_Core_x46_dropCleanups
  mov qword ptr [rbp-104], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-112], rax
  mov rax, [rdx+8]
  mov qword ptr [rbp-120], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-128], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-136], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-144], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-152], rax
  mov rdi, [rbp-128]
  mov rsi, [rbp-136]
  mov rdx, rax
  call vuna_Base_x46_Effect_x46_Core_x46_removeFrame
  mov qword ptr [rbp-160], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-168], rax
  mov rdx, rax
  mov rax, [rdx+8]
  mov qword ptr [rbp-176], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-184], rax
  mov rdx, rax
  mov rax, [rdx+16]
  mov qword ptr [rbp-192], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-200], rax
  mov rdx, rax
  mov rax, [rdx+24]
  mov qword ptr [rbp-208], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-216], rax
  mov rdx, rax
  mov rax, [rdx+32]
  mov qword ptr [rbp-224], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-232], rax
  mov rdx, rax
  mov rax, [rdx+40]
  mov qword ptr [rbp-240], rax
  mov rax, [rbp-112]
  mov qword ptr [rbp-248], rax
  mov rax, [rbp-120]
  mov qword ptr [rbp-256], rax
  mov rdi, 64
  call rt_alloc_fast
  mov qword ptr [rax+64], 0
  mov qword ptr [rax+72], 0
  mov qword ptr [rax+80], 0
  mov qword ptr [rax+88], 0
  mov qword ptr [rax+96], 0
  mov qword ptr [rax+104], 0
  mov qword ptr [rax+112], 0
  mov qword ptr [rbp-264], rax
  mov rax, [rbp-160]
  mov rdx, [rbp-264]
  mov qword ptr [rdx], rax
  mov rax, [rbp-176]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-192]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-208]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-224]
  mov qword ptr [rdx+32], rax
  mov rax, [rbp-240]
  mov qword ptr [rdx+40], rax
  mov rax, [rbp-248]
  mov qword ptr [rdx+48], rax
  mov rax, [rbp-256]
  mov qword ptr [rdx+56], rax
  mov qword ptr [rbp-272], rdx
  lea rax, [rip + vuna_static_vuna_gv_Base_x46_Effect_x46_Core_x46_frameKOuter_1]
  mov qword ptr [rbp-280], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-288], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-296], rax
  mov rax, [rbp-280]
  mov rax, [rax+8]
  cmp rax, 2
  jne .L194
  mov rsi, [rbp-288]
  mov rdx, [rbp-296]
  mov rdi, [rbp-280]
  mov r11, [rdi]
  call r11
  jmp .L195
  .L194:
  mov rax, [rbp-296]
  push rax
  mov rax, [rbp-288]
  push rax
  mov rdx, rsp
  mov rsi, 2
  mov rdi, [rbp-280]
  call rt_apply
  add rsp, 16
  .L195:
  mov qword ptr [rbp-304], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-312], rax
  mov rax, [rbp-272]
  mov rdx, [rbp-312]
  mov qword ptr [rdx], rax
  mov rax, [rbp-304]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Base_x46_Effect_x46_Core_x46_unwind
vuna_Base_x46_Effect_x46_Core_x46_unwind:
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 528
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  mov qword ptr [rbp-40], rcx
  .L196:
  mov rax, [rbp-24]
  mov qword ptr [rbp-48], rax
  mov rdx, rax
  mov rax, [rdx+8]
  mov qword ptr [rbp-56], rax
  mov rdx, rax
  mov rax, [rdx]
  mov rbx, rax
  cmp rbx, 1
  jne .L197
  mov rdx, [rbp-56]
  mov rax, [rdx+8]
  mov qword ptr [rbp-72], rax
  mov qword ptr [rbp-80], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-88], rax
  cmp qword ptr [rbp-88], 0
  jne .L199
  mov rdx, [rbp-80]
  mov rax, [rdx+8]
  mov qword ptr [rbp-96], rax
  mov rax, [rdx+16]
  mov rax, [rdx+24]
  mov rax, [rdx+32]
  mov rax, [rbp-96]
  jmp .L200
  .L199:
  lea rdi, [rip + .Llit_18]
  add rdi, 8
  mov rsi, [rbp-88]
  mov rdx, [rbp-80]
  call rt_trap_case
  .L200:
  mov qword ptr [rbp-128], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-136], rax
  mov rdi, [rbp-128]
  mov rsi, rax
  call vuna_Base_x46_Effect_x46_Core_x46_samePrompt
  test rax, rax
  je .L201
  mov rax, [rbp-24]
  mov qword ptr [rbp-144], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-152], rax
  mov rax, [rbp-72]
  mov qword ptr [rbp-160], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-168], rax
  cmp qword ptr [rbp-168], 0
  jne .L203
  mov rdx, [rbp-160]
  mov rax, [rdx+8]
  mov rax, [rdx+16]
  mov rax, [rdx+24]
  mov qword ptr [rbp-192], rax
  mov rax, [rdx+32]
  mov rax, [rbp-192]
  jmp .L204
  .L203:
  lea rdi, [rip + .Llit_18]
  add rdi, 8
  mov rsi, [rbp-168]
  mov rdx, [rbp-160]
  call rt_trap_case
  .L204:
  mov qword ptr [rbp-208], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-216], rax
  mov rdx, rax
  mov rax, [rdx+16]
  mov qword ptr [rbp-224], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-232], rax
  mov rdx, rax
  mov rax, [rdx+24]
  mov qword ptr [rbp-240], rax
  mov rax, [rbp-72]
  mov qword ptr [rbp-248], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-256], rax
  cmp qword ptr [rbp-256], 0
  jne .L205
  mov rdx, [rbp-248]
  mov rax, [rdx+8]
  mov rax, [rdx+16]
  mov rax, [rdx+24]
  mov rax, [rdx+32]
  jmp .L206
  .L205:
  lea rdi, [rip + .Llit_18]
  add rdi, 8
  mov rsi, [rbp-256]
  mov rdx, [rbp-248]
  call rt_trap_case
  .L206:
  mov qword ptr [rbp-296], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-304], rax
  mov rdx, rax
  mov rax, [rdx+32]
  mov qword ptr [rbp-312], rax
  mov rdi, [rbp-296]
  mov rsi, rax
  call vuna_Base_x46_Effect_x46_Core_x46_prependFree
  mov qword ptr [rbp-320], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-328], rax
  mov rdx, rax
  mov rax, [rdx+40]
  mov qword ptr [rbp-336], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-344], rax
  mov rdx, rax
  mov rax, [rdx+48]
  mov qword ptr [rbp-352], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-360], rax
  mov rdx, rax
  mov rax, [rdx+56]
  mov qword ptr [rbp-368], rax
  mov rdi, 64
  call rt_alloc_fast
  mov qword ptr [rax+64], 0
  mov qword ptr [rax+72], 0
  mov qword ptr [rax+80], 0
  mov qword ptr [rax+88], 0
  mov qword ptr [rax+96], 0
  mov qword ptr [rax+104], 0
  mov qword ptr [rax+112], 0
  mov qword ptr [rbp-376], rax
  mov rax, [rbp-152]
  mov rdx, [rbp-376]
  mov qword ptr [rdx], rax
  mov rax, [rbp-208]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-224]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-240]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-320]
  mov qword ptr [rdx+32], rax
  mov rax, [rbp-336]
  mov qword ptr [rdx+40], rax
  mov rax, [rbp-352]
  mov qword ptr [rdx+48], rax
  mov rax, [rbp-368]
  mov qword ptr [rdx+56], rax
  mov qword ptr [rbp-384], rdx
  mov rax, [rbp-72]
  mov qword ptr [rbp-392], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-400], rax
  cmp qword ptr [rbp-400], 0
  jne .L207
  mov rdx, [rbp-392]
  mov rax, [rdx+8]
  mov rax, [rdx+16]
  mov qword ptr [rbp-416], rax
  mov rax, [rdx+24]
  mov rax, [rdx+32]
  mov rax, [rbp-416]
  jmp .L208
  .L207:
  lea rdi, [rip + .Llit_18]
  add rdi, 8
  mov rsi, [rbp-400]
  mov rdx, [rbp-392]
  call rt_trap_case
  .L208:
  mov qword ptr [rbp-440], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-448], rax
  mov rax, [rbp-440]
  mov rax, [rax+8]
  cmp rax, 1
  jne .L209
  mov rsi, [rbp-448]
  mov rdi, [rbp-440]
  mov r11, [rdi]
  call r11
  jmp .L210
  .L209:
  sub rsp, 8
  mov rax, [rbp-448]
  push rax
  mov rdx, rsp
  mov rsi, 1
  mov rdi, [rbp-440]
  call rt_apply
  add rsp, 16
  .L210:
  mov qword ptr [rbp-456], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-464], rax
  mov rax, [rbp-384]
  mov rdx, [rbp-464]
  mov qword ptr [rdx], rax
  mov rax, [rbp-456]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L202
  .L201:
  mov rax, [rbp-16]
  mov qword ptr [rbp-472], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-480], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-488], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-496], rax
  mov rdi, [rbp-472]
  mov rsi, [rbp-480]
  mov rdx, [rbp-488]
  mov rcx, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Base_x46_Effect_x46_Core_x46_finish
  .L202:
  jmp .L198
  .L197:
  test rbx, rbx
  jne .L211
  .L197x:
  mov rax, [rbp-16]
  mov qword ptr [rbp-504], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-512], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-520], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-528], rax
  mov rdi, [rbp-504]
  mov rsi, [rbp-512]
  mov rdx, [rbp-520]
  mov rcx, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Base_x46_Effect_x46_Core_x46_finish
  .L211:
  lea rdi, [rip + .Llit_18]
  add rdi, 8
  mov rsi, rbx
  mov rdx, [rbp-56]
  call rt_trap_case
  .L212:
  .L198:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Base_x46_Effect_x46_Core_x46_machineScoped_lam216
vuna_Base_x46_Effect_x46_Core_x46_machineScoped_lam216:
  push rbp
  mov rbp, rsp
  sub rsp, 48
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-24], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov rax, rsi
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-32], rax
  mov rax, 0
  mov qword ptr [rbp-40], rax
  mov rax, [rbp-32]
  mov rax, [rax+8]
  cmp rax, 1
  jne .L217
  mov rsi, [rbp-40]
  mov rdi, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov r11, [rdi]
  mov rsp, rbp
  pop rbp
  jmp r11
  .L217:
  sub rsp, 8
  mov rax, [rbp-40]
  push rax
  mov rdx, rsp
  mov rsi, 1
  mov rdi, [rbp-32]
  call rt_apply
  add rsp, 16
  .L218:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Base_x46_Effect_x46_Core_x46_machineScoped_lam219
vuna_Base_x46_Effect_x46_Core_x46_machineScoped_lam219:
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-24], rsi
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Base_x46_Effect_x46_Core_x46_machineScoped_lam220
vuna_Base_x46_Effect_x46_Core_x46_machineScoped_lam220:
  push rbp
  mov rbp, rsp
  sub rsp, 48
  mov qword ptr [rbp-8], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-32], rax
  mov rax, rsi
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-40], rax
  call rt_alloc32
  mov qword ptr [rbp-48], rax
  mov rdx, rax
  mov qword ptr [rdx], 8
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Base_x46_Effect_x46_Core_x46_machineScoped
vuna_Base_x46_Effect_x46_Core_x46_machineScoped:
  push rbp
  mov rbp, rsp
  sub rsp, 432
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-432], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  mov qword ptr [rbp-40], rcx
  .L213:
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-48], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-56], rax
  cmp qword ptr [rbp-56], 0
  jne .L214
  mov rdx, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-64], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-72], rax
  mov rdi, rax
  mov qword ptr [rbp-72], 0
  call vuna_Base_x46_Effect_x46_Core_x46_frameKey
  mov qword ptr [rbp-80], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-88], rax
  mov rdi, rax
  mov qword ptr [rbp-88], 0
  call vuna_Base_x46_Effect_x46_Core_x46_frameName
  mov qword ptr [rbp-96], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-104], rax
  mov rdi, rax
  mov qword ptr [rbp-104], 0
  call vuna_Base_x46_Effect_x46_Core_x46_frameRet
  mov qword ptr [rbp-112], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-120], rax
  mov rdi, rax
  mov qword ptr [rbp-120], 0
  call vuna_Base_x46_Effect_x46_Core_x46_frameOpH
  mov qword ptr [rbp-128], rax
  call rt_alloc32
  mov qword ptr [rbp-136], rax
  lea rax, [rip + vuna_Base_x46_Effect_x46_Core_x46_machineScoped_lam216]
  mov rdx, [rbp-136]
  mov qword ptr [rdx], rax
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-64]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-136], 0
  mov qword ptr [rbp-144], rax
  lea rax, [rip + vuna_static_vuna_Base_x46_Effect_x46_Core_x46_machineScoped_lam219_1]
  mov qword ptr [rbp-152], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-160], rax
  mov rdx, rax
  mov qword ptr [rbp-160], 0
  mov rax, [rdx]
  mov qword ptr [rbp-168], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-176], rax
  mov rdx, rax
  mov qword ptr [rbp-176], 0
  mov rax, [rdx+56]
  mov qword ptr [rbp-184], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-192], rax
  mov rdx, rax
  mov qword ptr [rbp-192], 0
  mov rax, [rdx+24]
  mov qword ptr [rbp-200], rax
  mov rdi, 80
  call rt_alloc_fast
  mov qword ptr [rax+80], 0
  mov qword ptr [rax+88], 0
  mov qword ptr [rax+96], 0
  mov qword ptr [rax+104], 0
  mov qword ptr [rax+112], 0
  mov qword ptr [rbp-208], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-96]
  mov qword ptr [rbp-96], 0
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-112]
  mov qword ptr [rbp-112], 0
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-128]
  mov qword ptr [rbp-128], 0
  mov qword ptr [rdx+32], rax
  mov rax, [rbp-144]
  mov qword ptr [rbp-144], 0
  mov qword ptr [rdx+40], rax
  mov rax, [rbp-152]
  mov qword ptr [rbp-152], 0
  mov qword ptr [rdx+48], rax
  mov rax, [rbp-168]
  mov qword ptr [rbp-168], 0
  mov qword ptr [rdx+56], rax
  mov rax, [rbp-184]
  mov qword ptr [rdx+64], rax
  mov rax, [rbp-200]
  mov qword ptr [rdx+72], rax
  mov rax, rdx
  mov qword ptr [rbp-208], 0
  mov qword ptr [rbp-216], rax
  mov rax, [rbp-16]
  sub rax, 1
  mov qword ptr [rbp-224], rax
  mov rax, [rbp-216]
  mov qword ptr [rbp-232], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-240], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-232]
  mov qword ptr [rbp-232], 0
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-240], 0
  mov qword ptr [rbp-248], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-256], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-264], rax
  mov rdx, rax
  mov qword ptr [rbp-264], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-272], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-280], rax
  mov rdx, rax
  mov qword ptr [rbp-280], 0
  mov rax, [rdx+24]
  mov qword ptr [rbp-288], rax
  mov rax, 1
  mov qword ptr [rbp-296], rax
  mov rdi, [rbp-288]
  mov rsi, rax
  call rt_add
  mov qword ptr [rbp-304], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-312], rax
  mov rdx, rax
  mov qword ptr [rbp-312], 0
  mov rax, [rdx+32]
  mov qword ptr [rbp-320], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-328], rax
  mov rdx, rax
  mov qword ptr [rbp-328], 0
  mov rax, [rdx+40]
  mov qword ptr [rbp-336], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-344], rax
  mov rdx, rax
  mov qword ptr [rbp-344], 0
  mov rax, [rdx+48]
  mov qword ptr [rbp-352], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-360], rax
  mov rdx, rax
  mov qword ptr [rbp-360], 0
  mov rax, [rdx+56]
  mov qword ptr [rbp-368], rax
  mov rdi, 64
  call rt_alloc_fast
  mov qword ptr [rax+64], 0
  mov qword ptr [rax+72], 0
  mov qword ptr [rax+80], 0
  mov qword ptr [rax+88], 0
  mov qword ptr [rax+96], 0
  mov qword ptr [rax+104], 0
  mov qword ptr [rax+112], 0
  mov qword ptr [rbp-376], rax
  mov rax, [rbp-248]
  mov qword ptr [rbp-248], 0
  mov rdx, [rbp-376]
  mov qword ptr [rdx], rax
  mov rax, [rbp-256]
  mov qword ptr [rbp-256], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-272]
  mov qword ptr [rbp-272], 0
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-304]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-320]
  mov qword ptr [rbp-320], 0
  mov qword ptr [rdx+32], rax
  mov rax, [rbp-336]
  mov qword ptr [rdx+40], rax
  mov rax, [rbp-352]
  mov qword ptr [rbp-352], 0
  mov qword ptr [rdx+48], rax
  mov rax, [rbp-368]
  mov qword ptr [rdx+56], rax
  mov rax, rdx
  mov qword ptr [rbp-376], 0
  mov qword ptr [rbp-384], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-392], rax
  mov rax, 0
  mov qword ptr [rbp-400], rax
  call rt_alloc32
  mov qword ptr [rbp-408], rax
  lea rax, [rip + vuna_Base_x46_Effect_x46_Core_x46_machineScoped_lam220]
  mov rdx, [rbp-408]
  mov qword ptr [rdx], rax
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-216]
  mov qword ptr [rbp-216], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-408], 0
  mov qword ptr [rbp-416], rax
  mov rax, [rbp-392]
  mov rax, [rax+8]
  cmp rax, 2
  jne .L221
  mov rsi, [rbp-400]
  mov rdx, [rbp-416]
  mov qword ptr [rbp-416], 0
  mov rdi, [rbp-392]
  mov qword ptr [rbp-392], 0
  mov r11, [rdi]
  call r11
  jmp .L222
  .L221:
  mov rax, [rbp-416]
  push rax
  mov rax, [rbp-400]
  push rax
  mov rdx, rsp
  mov rsi, 2
  mov rdi, [rbp-392]
  call rt_apply
  add rsp, 16
  .L222:
  mov qword ptr [rbp-424], rax
  mov rdi, [rbp-224]
  mov rsi, [rbp-384]
  mov qword ptr [rbp-384], 0
  mov rdx, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Base_x46_Effect_x46_Core_x46_runGo
  .L214:
  lea rdi, [rip + .Llit_19]
  add rdi, 8
  mov rsi, [rbp-56]
  mov rdx, [rbp-48]
  mov qword ptr [rbp-48], 0
  call rt_trap_case
  .L215:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Base_x46_Effect_x46_Core_x46_runGo
vuna_Base_x46_Effect_x46_Core_x46_runGo:
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 736
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-736], 0
  mov qword ptr [rbp-688], 0
  mov qword ptr [rbp-680], 0
  mov qword ptr [rbp-672], 0
  mov qword ptr [rbp-664], 0
  mov qword ptr [rbp-656], 0
  mov qword ptr [rbp-648], 0
  mov qword ptr [rbp-640], 0
  mov qword ptr [rbp-592], 0
  mov qword ptr [rbp-584], 0
  mov qword ptr [rbp-576], 0
  mov qword ptr [rbp-528], 0
  mov qword ptr [rbp-520], 0
  mov qword ptr [rbp-512], 0
  mov qword ptr [rbp-464], 0
  mov qword ptr [rbp-456], 0
  mov qword ptr [rbp-408], 0
  mov qword ptr [rbp-400], 0
  mov qword ptr [rbp-392], 0
  mov qword ptr [rbp-344], 0
  mov qword ptr [rbp-336], 0
  mov qword ptr [rbp-328], 0
  mov qword ptr [rbp-280], 0
  mov qword ptr [rbp-272], 0
  mov qword ptr [rbp-264], 0
  mov qword ptr [rbp-256], 0
  mov qword ptr [rbp-248], 0
  mov qword ptr [rbp-240], 0
  mov qword ptr [rbp-232], 0
  mov qword ptr [rbp-184], 0
  mov qword ptr [rbp-176], 0
  mov qword ptr [rbp-168], 0
  mov qword ptr [rbp-160], 0
  mov qword ptr [rbp-152], 0
  mov qword ptr [rbp-104], 0
  mov qword ptr [rbp-96], 0
  mov qword ptr [rbp-88], 0
  mov qword ptr [rbp-72], 0
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-16], 0
  mov rbx, rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  .L223:
  test rbx, rbx
  jg .L224
  .L223x:
  lea rax, [rip + .Llit_21]
  mov qword ptr [rbp-40], rax
  mov rdi, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp rt_prim_fail
  .L224:
  mov rax, [rbp-32]
  mov qword ptr [rbp-48], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-56], rax
  cmp qword ptr [rbp-56], 0
  jne .L226
  mov rdx, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rax, [rdx+8]
  jmp .L227
  .L226:
  cmp qword ptr [rbp-56], 7
  jne .L228
  .L226x:
  mov rdx, [rbp-48]
  mov rax, [rdx+8]
  mov qword ptr [rbp-48], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-80], rax
  sub rbx, 1
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], rax
  mov rax, [rbp-80]
  mov qword ptr [rbp-32], rax
  jmp .L223
  .L228:
  cmp qword ptr [rbp-56], 1
  jne .L230
  .L228x:
  mov rdx, [rbp-48]
  mov rax, [rdx+8]
  mov qword ptr [rbp-48], 0
  mov rax, [rdx+16]
  mov r11, rbx
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-112], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-120], rax
  mov rdi, r11
  mov rsi, [rbp-112]
  mov rdx, rax
  call vuna_Base_x46_Effect_x46_Core_x46_step
  mov qword ptr [rbp-128], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-136], rax
  mov rax, [rdx+8]
  mov qword ptr [rbp-144], rax
  sub rbx, 1
  mov rax, [rbp-136]
  mov qword ptr [rbp-24], rax
  mov rax, [rbp-144]
  mov qword ptr [rbp-32], rax
  jmp .L223
  .L230:
  cmp qword ptr [rbp-56], 2
  jne .L232
  .L230x:
  mov rdx, [rbp-48]
  mov rax, [rdx+8]
  mov rax, [rdx+16]
  mov rax, [rdx+24]
  mov qword ptr [rbp-48], 0
  mov rax, [rdx+32]
  mov r11, rbx
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-192], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-200], rax
  mov rdi, r11
  mov rsi, [rbp-192]
  mov rdx, rax
  call vuna_Base_x46_Effect_x46_Core_x46_step
  mov qword ptr [rbp-208], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-216], rax
  mov rax, [rdx+8]
  mov qword ptr [rbp-224], rax
  sub rbx, 1
  mov rax, [rbp-216]
  mov qword ptr [rbp-24], rax
  mov rax, [rbp-224]
  mov qword ptr [rbp-32], rax
  jmp .L223
  .L232:
  cmp qword ptr [rbp-56], 3
  jne .L234
  .L232x:
  mov rdx, [rbp-48]
  mov rax, [rdx+8]
  mov rax, [rdx+16]
  mov rax, [rdx+24]
  mov rax, [rdx+32]
  mov rax, [rdx+40]
  mov qword ptr [rbp-48], 0
  mov rax, [rdx+48]
  mov r11, rbx
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-288], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-296], rax
  mov rdi, r11
  mov rsi, [rbp-288]
  mov rdx, rax
  call vuna_Base_x46_Effect_x46_Core_x46_step
  mov qword ptr [rbp-304], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-312], rax
  mov rax, [rdx+8]
  mov qword ptr [rbp-320], rax
  sub rbx, 1
  mov rax, [rbp-312]
  mov qword ptr [rbp-24], rax
  mov rax, [rbp-320]
  mov qword ptr [rbp-32], rax
  jmp .L223
  .L234:
  cmp qword ptr [rbp-56], 4
  jne .L236
  .L234x:
  mov rdx, [rbp-48]
  mov rax, [rdx+8]
  mov qword ptr [rbp-48], 0
  mov rax, [rdx+16]
  mov r11, rbx
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-352], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-360], rax
  mov rdi, r11
  mov rsi, [rbp-352]
  mov rdx, rax
  call vuna_Base_x46_Effect_x46_Core_x46_step
  mov qword ptr [rbp-368], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-376], rax
  mov rax, [rdx+8]
  mov qword ptr [rbp-384], rax
  sub rbx, 1
  mov rax, [rbp-376]
  mov qword ptr [rbp-24], rax
  mov rax, [rbp-384]
  mov qword ptr [rbp-32], rax
  jmp .L223
  .L236:
  cmp qword ptr [rbp-56], 5
  jne .L238
  .L236x:
  mov rdx, [rbp-48]
  mov rax, [rdx+8]
  mov qword ptr [rbp-48], 0
  mov rax, [rdx+16]
  mov r11, rbx
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-416], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-424], rax
  mov rdi, r11
  mov rsi, [rbp-416]
  mov rdx, rax
  call vuna_Base_x46_Effect_x46_Core_x46_step
  mov qword ptr [rbp-432], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-440], rax
  mov rax, [rdx+8]
  mov qword ptr [rbp-448], rax
  sub rbx, 1
  mov rax, [rbp-440]
  mov qword ptr [rbp-24], rax
  mov rax, [rbp-448]
  mov qword ptr [rbp-32], rax
  jmp .L223
  .L238:
  cmp qword ptr [rbp-56], 6
  jne .L240
  .L238x:
  mov rdx, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rax, [rdx+8]
  mov r11, rbx
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-472], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-480], rax
  mov rdi, r11
  mov rsi, [rbp-472]
  mov rdx, rax
  call vuna_Base_x46_Effect_x46_Core_x46_step
  mov qword ptr [rbp-488], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-496], rax
  mov rax, [rdx+8]
  mov qword ptr [rbp-504], rax
  sub rbx, 1
  mov rax, [rbp-496]
  mov qword ptr [rbp-24], rax
  mov rax, [rbp-504]
  mov qword ptr [rbp-32], rax
  jmp .L223
  .L240:
  cmp qword ptr [rbp-56], 8
  jne .L242
  .L240x:
  mov rdx, [rbp-48]
  mov rax, [rdx+8]
  mov qword ptr [rbp-48], 0
  mov rax, [rdx+16]
  mov r11, rbx
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-536], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-544], rax
  mov rdi, r11
  mov rsi, [rbp-536]
  mov rdx, rax
  call vuna_Base_x46_Effect_x46_Core_x46_step
  mov qword ptr [rbp-552], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-560], rax
  mov rax, [rdx+8]
  mov qword ptr [rbp-568], rax
  sub rbx, 1
  mov rax, [rbp-560]
  mov qword ptr [rbp-24], rax
  mov rax, [rbp-568]
  mov qword ptr [rbp-32], rax
  jmp .L223
  .L242:
  cmp qword ptr [rbp-56], 9
  jne .L244
  .L242x:
  mov rdx, [rbp-48]
  mov rax, [rdx+8]
  mov qword ptr [rbp-48], 0
  mov rax, [rdx+16]
  mov r11, rbx
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-600], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-608], rax
  mov rdi, r11
  mov rsi, [rbp-600]
  mov rdx, rax
  call vuna_Base_x46_Effect_x46_Core_x46_step
  mov qword ptr [rbp-616], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-624], rax
  mov rax, [rdx+8]
  mov qword ptr [rbp-632], rax
  sub rbx, 1
  mov rax, [rbp-624]
  mov qword ptr [rbp-24], rax
  mov rax, [rbp-632]
  mov qword ptr [rbp-32], rax
  jmp .L223
  .L244:
  cmp qword ptr [rbp-56], 10
  jne .L246
  .L244x:
  mov rdx, [rbp-48]
  mov rax, [rdx+8]
  mov rax, [rdx+16]
  mov rax, [rdx+24]
  mov rax, [rdx+32]
  mov rax, [rdx+40]
  mov qword ptr [rbp-48], 0
  mov rax, [rdx+48]
  mov r11, rbx
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-696], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-704], rax
  mov rdi, r11
  mov rsi, [rbp-696]
  mov rdx, rax
  call vuna_Base_x46_Effect_x46_Core_x46_step
  mov qword ptr [rbp-712], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-720], rax
  mov rax, [rdx+8]
  mov qword ptr [rbp-728], rax
  sub rbx, 1
  mov rax, [rbp-720]
  mov qword ptr [rbp-24], rax
  mov rax, [rbp-728]
  mov qword ptr [rbp-32], rax
  jmp .L223
  .L246:
  lea rdi, [rip + .Llit_20]
  add rdi, 8
  mov rsi, [rbp-56]
  mov rdx, [rbp-48]
  mov qword ptr [rbp-48], 0
  call rt_trap_case
  .L247:
  .L245:
  .L243:
  .L241:
  .L239:
  .L237:
  .L235:
  .L233:
  .L231:
  .L229:
  .L227:
  .L225:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Base_x46_Effect_x46_Core_x46_step_lam251
vuna_Base_x46_Effect_x46_Core_x46_step_lam251:
  push rbp
  mov rbp, rsp
  sub rsp, 48
  mov qword ptr [rbp-8], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-32], rax
  mov rax, rsi
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-40], rax
  call rt_alloc32
  mov qword ptr [rbp-48], rax
  mov rdx, rax
  mov qword ptr [rdx], 8
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Base_x46_Effect_x46_Core_x46_step_lam268
vuna_Base_x46_Effect_x46_Core_x46_step_lam268:
  push rbp
  mov rbp, rsp
  sub rsp, 48
  mov qword ptr [rbp-8], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-32], rax
  mov rax, rsi
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-40], rax
  call rt_alloc32
  mov qword ptr [rbp-48], rax
  mov rdx, rax
  mov qword ptr [rdx], 8
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Base_x46_Effect_x46_Core_x46_step_lam291
vuna_Base_x46_Effect_x46_Core_x46_step_lam291:
  push rbp
  mov rbp, rsp
  sub rsp, 144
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
  mov qword ptr [rbp-56], rsi
  mov qword ptr [rbp-64], rdx
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-80], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-88], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-96], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-104], rax
  mov rax, rsi
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-112], rax
  mov rax, rdx
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-120], rax
  mov rdi, 56
  call rt_alloc_fast
  mov qword ptr [rbp-128], rax
  mov rdx, rax
  mov qword ptr [rdx], 10
  mov rax, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-96]
  mov qword ptr [rbp-96], 0
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-104]
  mov qword ptr [rbp-104], 0
  mov qword ptr [rdx+32], rax
  mov rax, [rbp-112]
  mov qword ptr [rbp-112], 0
  mov qword ptr [rdx+40], rax
  mov rax, [rbp-120]
  mov qword ptr [rbp-120], 0
  mov qword ptr [rdx+48], rax
  mov rax, rdx
  mov qword ptr [rbp-128], 0
  mov qword ptr [rbp-136], rax
  call rt_alloc32
  mov qword ptr [rbp-144], rax
  mov rdx, rax
  mov qword ptr [rdx], 7
  mov rax, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-136]
  mov qword ptr [rbp-136], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Base_x46_Effect_x46_Core_x46_step_lam292
vuna_Base_x46_Effect_x46_Core_x46_step_lam292:
  push rbp
  mov rbp, rsp
  sub rsp, 48
  mov qword ptr [rbp-8], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-32], rax
  mov rax, rsi
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-40], rax
  call rt_alloc32
  mov qword ptr [rbp-48], rax
  mov rdx, rax
  mov qword ptr [rdx], 9
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Base_x46_Effect_x46_Core_x46_step_lam293
vuna_Base_x46_Effect_x46_Core_x46_step_lam293:
  push rbp
  mov rbp, rsp
  sub rsp, 80
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-80], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov rax, [rdi+24]
  mov qword ptr [rbp-24], rax
  mov rax, [rdi+32]
  mov qword ptr [rbp-32], rax
  mov qword ptr [rbp-40], rsi
  mov rax, [rbp-16]
  sub rax, 1
  mov qword ptr [rbp-48], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-56], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-64], rax
  mov rax, rsi
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-72], rax
  mov rdi, [rbp-48]
  mov rsi, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov rdx, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov rcx, rax
  mov qword ptr [rbp-72], 0
  call vuna_Base_x46_Effect_x46_Core_x46_machineScoped
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Base_x46_Effect_x46_Core_x46_step
vuna_Base_x46_Effect_x46_Core_x46_step:
  push rbx
  push r12
  push r13
  push r14
  push r15
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 3328
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-3328], 0
  mov qword ptr [rbp-3240], 0
  mov qword ptr [rbp-2752], 0
  mov qword ptr [rbp-2704], 0
  mov qword ptr [rbp-2648], 0
  mov qword ptr [rbp-2600], 0
  mov qword ptr [rbp-2592], 0
  mov qword ptr [rbp-2584], 0
  mov qword ptr [rbp-2576], 0
  mov qword ptr [rbp-2568], 0
  mov qword ptr [rbp-2560], 0
  mov qword ptr [rbp-2544], 0
  mov qword ptr [rbp-2536], 0
  mov qword ptr [rbp-2320], 0
  mov qword ptr [rbp-2160], 0
  mov qword ptr [rbp-1976], 0
  mov qword ptr [rbp-1872], 0
  mov qword ptr [rbp-1848], 0
  mov qword ptr [rbp-1832], 0
  mov qword ptr [rbp-1816], 0
  mov qword ptr [rbp-1704], 0
  mov qword ptr [rbp-1696], 0
  mov qword ptr [rbp-1688], 0
  mov qword ptr [rbp-1680], 0
  mov qword ptr [rbp-1672], 0
  mov qword ptr [rbp-1656], 0
  mov qword ptr [rbp-1648], 0
  mov qword ptr [rbp-1640], 0
  mov qword ptr [rbp-1416], 0
  mov qword ptr [rbp-1408], 0
  mov qword ptr [rbp-1360], 0
  mov qword ptr [rbp-1352], 0
  mov qword ptr [rbp-1304], 0
  mov qword ptr [rbp-856], 0
  mov qword ptr [rbp-848], 0
  mov qword ptr [rbp-840], 0
  mov qword ptr [rbp-832], 0
  mov qword ptr [rbp-824], 0
  mov qword ptr [rbp-808], 0
  mov qword ptr [rbp-800], 0
  mov qword ptr [rbp-792], 0
  mov qword ptr [rbp-760], 0
  mov qword ptr [rbp-752], 0
  mov qword ptr [rbp-744], 0
  mov qword ptr [rbp-736], 0
  mov qword ptr [rbp-728], 0
  mov qword ptr [rbp-720], 0
  mov qword ptr [rbp-704], 0
  mov qword ptr [rbp-696], 0
  mov qword ptr [rbp-664], 0
  mov qword ptr [rbp-656], 0
  mov qword ptr [rbp-648], 0
  mov qword ptr [rbp-640], 0
  mov qword ptr [rbp-632], 0
  mov qword ptr [rbp-624], 0
  mov qword ptr [rbp-616], 0
  mov qword ptr [rbp-600], 0
  mov qword ptr [rbp-568], 0
  mov qword ptr [rbp-560], 0
  mov qword ptr [rbp-552], 0
  mov qword ptr [rbp-544], 0
  mov qword ptr [rbp-536], 0
  mov qword ptr [rbp-528], 0
  mov qword ptr [rbp-520], 0
  mov qword ptr [rbp-512], 0
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-16], 0
  mov r12, rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  .L248:
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-40], rax
  mov rdx, rax
  mov rax, [rdx]
  mov rbx, rax
  cmp rbx, 3
  jne .L249
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov qword ptr [rbp-56], rax
  mov rax, [rdx+16]
  mov qword ptr [rbp-64], rax
  mov rax, [rdx+24]
  mov qword ptr [rbp-72], rax
  mov rax, [rdx+32]
  mov qword ptr [rbp-80], rax
  mov rax, [rdx+40]
  mov qword ptr [rbp-88], rax
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+48]
  mov qword ptr [rbp-96], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-104], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-112], rax
  mov rax, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov qword ptr [rbp-120], rax
  mov rax, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov qword ptr [rbp-128], rax
  mov rax, [rbp-88]
  mov qword ptr [rbp-136], rax
  mov rax, [rbp-96]
  mov qword ptr [rbp-96], 0
  mov qword ptr [rbp-144], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-152], rax
  mov rdx, rax
  mov qword ptr [rbp-152], 0
  mov rax, [rdx]
  mov qword ptr [rbp-160], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-168], rax
  mov rdx, rax
  mov qword ptr [rbp-168], 0
  mov rax, [rdx+56]
  mov qword ptr [rbp-176], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-184], rax
  mov rdx, rax
  mov qword ptr [rbp-184], 0
  mov rax, [rdx+24]
  mov qword ptr [rbp-192], rax
  mov rdi, 80
  call rt_alloc_fast
  mov qword ptr [rax+80], 0
  mov qword ptr [rax+88], 0
  mov qword ptr [rax+96], 0
  mov qword ptr [rax+104], 0
  mov qword ptr [rax+112], 0
  mov qword ptr [rbp-200], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-104]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-112]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-120]
  mov qword ptr [rbp-120], 0
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-128]
  mov qword ptr [rbp-128], 0
  mov qword ptr [rdx+32], rax
  mov rax, [rbp-136]
  mov qword ptr [rbp-136], 0
  mov qword ptr [rdx+40], rax
  mov rax, [rbp-144]
  mov qword ptr [rbp-144], 0
  mov qword ptr [rdx+48], rax
  mov rax, [rbp-160]
  mov qword ptr [rbp-160], 0
  mov qword ptr [rdx+56], rax
  mov rax, [rbp-176]
  mov qword ptr [rdx+64], rax
  mov rax, [rbp-192]
  mov qword ptr [rdx+72], rax
  mov rax, rdx
  mov qword ptr [rbp-200], 0
  mov qword ptr [rbp-208], rax
  mov qword ptr [rbp-216], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-224], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-216]
  mov qword ptr [rbp-216], 0
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-224], 0
  mov qword ptr [rbp-232], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-240], rax
  mov rdx, rax
  mov qword ptr [rbp-240], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-248], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-256], rax
  mov rdx, rax
  mov qword ptr [rbp-256], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-264], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-272], rax
  mov rdx, rax
  mov qword ptr [rbp-272], 0
  mov rax, [rdx+24]
  mov qword ptr [rbp-280], rax
  mov rax, 1
  mov qword ptr [rbp-288], rax
  mov rdi, [rbp-280]
  mov rsi, rax
  call rt_add
  mov qword ptr [rbp-296], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-304], rax
  mov rdx, rax
  mov qword ptr [rbp-304], 0
  mov rax, [rdx+32]
  mov qword ptr [rbp-312], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-320], rax
  mov rdx, rax
  mov qword ptr [rbp-320], 0
  mov rax, [rdx+40]
  mov qword ptr [rbp-328], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-336], rax
  mov rdx, rax
  mov qword ptr [rbp-336], 0
  mov rax, [rdx+48]
  mov qword ptr [rbp-344], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-352], rax
  mov rdx, rax
  mov qword ptr [rbp-352], 0
  mov rax, [rdx+56]
  mov qword ptr [rbp-360], rax
  mov rdi, 64
  call rt_alloc_fast
  mov qword ptr [rax+64], 0
  mov qword ptr [rax+72], 0
  mov qword ptr [rax+80], 0
  mov qword ptr [rax+88], 0
  mov qword ptr [rax+96], 0
  mov qword ptr [rax+104], 0
  mov qword ptr [rax+112], 0
  mov qword ptr [rbp-368], rax
  mov rax, [rbp-232]
  mov qword ptr [rbp-232], 0
  mov rdx, [rbp-368]
  mov qword ptr [rdx], rax
  mov rax, [rbp-248]
  mov qword ptr [rbp-248], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-264]
  mov qword ptr [rbp-264], 0
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-296]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-312]
  mov qword ptr [rbp-312], 0
  mov qword ptr [rdx+32], rax
  mov rax, [rbp-328]
  mov qword ptr [rdx+40], rax
  mov rax, [rbp-344]
  mov qword ptr [rbp-344], 0
  mov qword ptr [rdx+48], rax
  mov rax, [rbp-360]
  mov qword ptr [rdx+56], rax
  mov rax, rdx
  mov qword ptr [rbp-368], 0
  mov qword ptr [rbp-376], rax
  mov rax, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov qword ptr [rbp-384], rax
  mov rax, 0
  mov qword ptr [rbp-392], rax
  call rt_alloc32
  mov qword ptr [rbp-400], rax
  lea rax, [rip + vuna_Base_x46_Effect_x46_Core_x46_step_lam251]
  mov rdx, [rbp-400]
  mov qword ptr [rdx], rax
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-208]
  mov qword ptr [rbp-208], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-400], 0
  mov qword ptr [rbp-408], rax
  mov rax, [rbp-384]
  mov rax, [rax+8]
  cmp rax, 2
  jne .L252
  mov rsi, [rbp-392]
  mov qword ptr [rbp-392], 0
  mov rdx, [rbp-408]
  mov qword ptr [rbp-408], 0
  mov rdi, [rbp-384]
  mov qword ptr [rbp-384], 0
  mov r11, [rdi]
  call r11
  jmp .L253
  .L252:
  mov rax, [rbp-408]
  push rax
  mov rax, [rbp-392]
  push rax
  mov rdx, rsp
  mov rsi, 2
  mov rdi, [rbp-384]
  call rt_apply
  add rsp, 16
  .L253:
  mov qword ptr [rbp-416], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-424], rax
  mov rax, [rbp-376]
  mov qword ptr [rbp-376], 0
  mov rdx, [rbp-424]
  mov qword ptr [rdx], rax
  mov rax, [rbp-416]
  mov qword ptr [rbp-416], 0
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-424], 0
  jmp .L250
  .L249:
  cmp rbx, 4
  jne .L254
  .L249x:
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov qword ptr [rbp-432], rax
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-440], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-448], rax
  mov rdx, rax
  mov qword ptr [rbp-448], 0
  mov rax, [rdx]
  mov qword ptr [rbp-456], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-464], rax
  cmp qword ptr [rbp-464], 0
  jne .L256
  lea rax, [rip + .Llit_23]
  mov qword ptr [rbp-472], rax
  mov rdi, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop r15
  pop r14
  pop r13
  pop r12
  pop rbx
  jmp rt_prim_fail
  .L256:
  cmp qword ptr [rbp-464], 1
  jne .L258
  .L256x:
  mov rdx, [rbp-456]
  mov qword ptr [rbp-456], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-480], rax
  mov qword ptr [rbp-488], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-496], rax
  cmp qword ptr [rbp-496], 0
  jne .L260
  mov rdx, [rbp-488]
  mov rax, [rdx+8]
  mov qword ptr [rbp-504], rax
  mov rax, [rdx+16]
  mov rax, [rdx+24]
  mov rax, [rdx+32]
  mov rax, [rdx+40]
  mov rax, [rdx+48]
  mov rax, [rdx+56]
  mov rax, [rdx+64]
  mov qword ptr [rbp-488], 0
  mov rax, [rdx+72]
  mov rax, [rbp-504]
  jmp .L261
  .L260:
  lea rdi, [rip + .Llit_22]
  add rdi, 8
  mov rsi, [rbp-496]
  mov rdx, [rbp-488]
  mov qword ptr [rbp-488], 0
  call rt_trap_case
  .L261:
  mov qword ptr [rbp-576], rax
  mov rax, [rbp-480]
  mov qword ptr [rbp-584], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-592], rax
  cmp qword ptr [rbp-592], 0
  jne .L262
  mov rdx, [rbp-584]
  mov rax, [rdx+8]
  mov rax, [rdx+16]
  mov qword ptr [rbp-608], rax
  mov rax, [rdx+24]
  mov rax, [rdx+32]
  mov rax, [rdx+40]
  mov rax, [rdx+48]
  mov rax, [rdx+56]
  mov rax, [rdx+64]
  mov qword ptr [rbp-584], 0
  mov rax, [rdx+72]
  mov rax, [rbp-608]
  jmp .L263
  .L262:
  lea rdi, [rip + .Llit_22]
  add rdi, 8
  mov rsi, [rbp-592]
  mov rdx, [rbp-584]
  mov qword ptr [rbp-584], 0
  call rt_trap_case
  .L263:
  mov qword ptr [rbp-672], rax
  mov rax, [rbp-480]
  mov qword ptr [rbp-680], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-688], rax
  cmp qword ptr [rbp-688], 0
  jne .L264
  mov rdx, [rbp-680]
  mov rax, [rdx+8]
  mov rax, [rdx+16]
  mov rax, [rdx+24]
  mov qword ptr [rbp-712], rax
  mov rax, [rdx+32]
  mov rax, [rdx+40]
  mov rax, [rdx+48]
  mov rax, [rdx+56]
  mov rax, [rdx+64]
  mov qword ptr [rbp-680], 0
  mov rax, [rdx+72]
  mov rax, [rbp-712]
  mov qword ptr [rbp-712], 0
  jmp .L265
  .L264:
  lea rdi, [rip + .Llit_22]
  add rdi, 8
  mov rsi, [rbp-688]
  mov rdx, [rbp-680]
  mov qword ptr [rbp-680], 0
  call rt_trap_case
  .L265:
  mov qword ptr [rbp-768], rax
  mov rax, [rbp-480]
  mov qword ptr [rbp-480], 0
  mov qword ptr [rbp-776], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-784], rax
  cmp qword ptr [rbp-784], 0
  jne .L266
  mov rdx, [rbp-776]
  mov rax, [rdx+8]
  mov rax, [rdx+16]
  mov rax, [rdx+24]
  mov rax, [rdx+32]
  mov qword ptr [rbp-816], rax
  mov rax, [rdx+40]
  mov rax, [rdx+48]
  mov rax, [rdx+56]
  mov rax, [rdx+64]
  mov qword ptr [rbp-776], 0
  mov rax, [rdx+72]
  mov rax, [rbp-816]
  mov qword ptr [rbp-816], 0
  jmp .L267
  .L266:
  lea rdi, [rip + .Llit_22]
  add rdi, 8
  mov rsi, [rbp-784]
  mov rdx, [rbp-776]
  mov qword ptr [rbp-776], 0
  call rt_trap_case
  .L267:
  mov qword ptr [rbp-864], rax
  mov rax, [rbp-432]
  mov qword ptr [rbp-872], rax
  mov rax, [rbp-440]
  mov qword ptr [rbp-440], 0
  mov qword ptr [rbp-880], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-888], rax
  mov rdx, rax
  mov qword ptr [rbp-888], 0
  mov rax, [rdx]
  mov qword ptr [rbp-896], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-904], rax
  mov rdx, rax
  mov qword ptr [rbp-904], 0
  mov rax, [rdx+56]
  mov qword ptr [rbp-912], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-920], rax
  mov rdx, rax
  mov qword ptr [rbp-920], 0
  mov rax, [rdx+24]
  mov qword ptr [rbp-928], rax
  mov rdi, 80
  call rt_alloc_fast
  mov qword ptr [rax+80], 0
  mov qword ptr [rax+88], 0
  mov qword ptr [rax+96], 0
  mov qword ptr [rax+104], 0
  mov qword ptr [rax+112], 0
  mov qword ptr [rbp-936], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-576]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-672]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-768]
  mov qword ptr [rbp-768], 0
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-864]
  mov qword ptr [rbp-864], 0
  mov qword ptr [rdx+32], rax
  mov rax, [rbp-872]
  mov qword ptr [rbp-872], 0
  mov qword ptr [rdx+40], rax
  mov rax, [rbp-880]
  mov qword ptr [rbp-880], 0
  mov qword ptr [rdx+48], rax
  mov rax, [rbp-896]
  mov qword ptr [rbp-896], 0
  mov qword ptr [rdx+56], rax
  mov rax, [rbp-912]
  mov qword ptr [rdx+64], rax
  mov rax, [rbp-928]
  mov qword ptr [rdx+72], rax
  mov rax, rdx
  mov qword ptr [rbp-936], 0
  mov qword ptr [rbp-944], rax
  mov qword ptr [rbp-952], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-960], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-952]
  mov qword ptr [rbp-952], 0
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-960], 0
  mov qword ptr [rbp-968], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-976], rax
  mov rdx, rax
  mov qword ptr [rbp-976], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-984], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-992], rax
  mov rdx, rax
  mov qword ptr [rbp-992], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-1000], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-1008], rax
  mov rdx, rax
  mov qword ptr [rbp-1008], 0
  mov rax, [rdx+24]
  mov qword ptr [rbp-1016], rax
  mov rax, 1
  mov qword ptr [rbp-1024], rax
  mov rdi, [rbp-1016]
  mov rsi, rax
  call rt_add
  mov qword ptr [rbp-1032], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-1040], rax
  mov rdx, rax
  mov qword ptr [rbp-1040], 0
  mov rax, [rdx+32]
  mov qword ptr [rbp-1048], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-1056], rax
  mov rdx, rax
  mov qword ptr [rbp-1056], 0
  mov rax, [rdx+40]
  mov qword ptr [rbp-1064], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-1072], rax
  mov rdx, rax
  mov qword ptr [rbp-1072], 0
  mov rax, [rdx+48]
  mov qword ptr [rbp-1080], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-1088], rax
  mov rdx, rax
  mov qword ptr [rbp-1088], 0
  mov rax, [rdx+56]
  mov qword ptr [rbp-1096], rax
  mov rdi, 64
  call rt_alloc_fast
  mov qword ptr [rax+64], 0
  mov qword ptr [rax+72], 0
  mov qword ptr [rax+80], 0
  mov qword ptr [rax+88], 0
  mov qword ptr [rax+96], 0
  mov qword ptr [rax+104], 0
  mov qword ptr [rax+112], 0
  mov qword ptr [rbp-1104], rax
  mov rax, [rbp-968]
  mov qword ptr [rbp-968], 0
  mov rdx, [rbp-1104]
  mov qword ptr [rdx], rax
  mov rax, [rbp-984]
  mov qword ptr [rbp-984], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1000]
  mov qword ptr [rbp-1000], 0
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-1032]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-1048]
  mov qword ptr [rbp-1048], 0
  mov qword ptr [rdx+32], rax
  mov rax, [rbp-1064]
  mov qword ptr [rdx+40], rax
  mov rax, [rbp-1080]
  mov qword ptr [rbp-1080], 0
  mov qword ptr [rdx+48], rax
  mov rax, [rbp-1096]
  mov qword ptr [rdx+56], rax
  mov rax, rdx
  mov qword ptr [rbp-1104], 0
  mov qword ptr [rbp-1112], rax
  mov rax, [rbp-432]
  mov qword ptr [rbp-432], 0
  mov qword ptr [rbp-1120], rax
  mov rax, 0
  mov qword ptr [rbp-1128], rax
  call rt_alloc32
  mov qword ptr [rbp-1136], rax
  lea rax, [rip + vuna_Base_x46_Effect_x46_Core_x46_step_lam268]
  mov rdx, [rbp-1136]
  mov qword ptr [rdx], rax
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-944]
  mov qword ptr [rbp-944], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-1136], 0
  mov qword ptr [rbp-1144], rax
  mov rax, [rbp-1120]
  mov rax, [rax+8]
  cmp rax, 2
  jne .L269
  mov rsi, [rbp-1128]
  mov qword ptr [rbp-1128], 0
  mov rdx, [rbp-1144]
  mov qword ptr [rbp-1144], 0
  mov rdi, [rbp-1120]
  mov qword ptr [rbp-1120], 0
  mov r11, [rdi]
  call r11
  jmp .L270
  .L269:
  mov rax, [rbp-1144]
  push rax
  mov rax, [rbp-1128]
  push rax
  mov rdx, rsp
  mov rsi, 2
  mov rdi, [rbp-1120]
  call rt_apply
  add rsp, 16
  .L270:
  mov qword ptr [rbp-1152], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1160], rax
  mov rax, [rbp-1112]
  mov qword ptr [rbp-1112], 0
  mov rdx, [rbp-1160]
  mov qword ptr [rdx], rax
  mov rax, [rbp-1152]
  mov qword ptr [rbp-1152], 0
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-1160], 0
  jmp .L259
  .L258:
  lea rdi, [rip + .Llit_22]
  add rdi, 8
  mov rsi, [rbp-464]
  mov rdx, [rbp-456]
  mov qword ptr [rbp-456], 0
  call rt_trap_case
  .L259:
  .L257:
  jmp .L255
  .L254:
  cmp rbx, 2
  jne .L271
  .L254x:
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov qword ptr [rbp-1168], rax
  mov rax, [rdx+16]
  mov qword ptr [rbp-1176], rax
  mov rax, [rdx+24]
  mov qword ptr [rbp-1184], rax
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+32]
  mov qword ptr [rbp-1192], rax
  mov rax, r12
  sub rax, 1
  mov qword ptr [rbp-1200], rax
  mov rax, [rbp-1168]
  mov qword ptr [rbp-1208], rax
  mov rax, [rbp-1176]
  mov qword ptr [rbp-1216], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-1224], rax
  mov rdx, rax
  mov qword ptr [rbp-1224], 0
  mov rax, [rdx]
  mov qword ptr [rbp-1232], rax
  mov rdi, [rbp-1200]
  mov rsi, [rbp-1208]
  mov rdx, [rbp-1216]
  mov rcx, rax
  mov qword ptr [rbp-1232], 0
  call vuna_Base_x46_Effect_x46_Core_x46_findFrame
  mov qword ptr [rbp-1240], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-1248], rax
  cmp qword ptr [rbp-1248], 0
  jne .L273
  lea rax, [rip + .Llit_24]
  mov qword ptr [rbp-1256], rax
  mov rdi, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop r15
  pop r14
  pop r13
  pop r12
  pop rbx
  jmp rt_prim_fail
  .L273:
  cmp qword ptr [rbp-1248], 1
  jne .L275
  .L273x:
  mov rdx, [rbp-1240]
  mov qword ptr [rbp-1240], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-1264], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-1272], rax
  mov rdx, rax
  mov qword ptr [rbp-1272], 0
  mov rax, [rdx+32]
  mov qword ptr [rbp-1280], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-1288], rax
  cmp qword ptr [rbp-1288], 1
  jne .L277
  mov rdx, [rbp-1280]
  mov rax, [rdx+8]
  mov qword ptr [rbp-1296], rax
  mov qword ptr [rbp-1280], 0
  mov rax, [rdx+16]
  mov rax, [rbp-1296]
  mov qword ptr [rbp-1296], 0
  jmp .L278
  .L277:
  cmp qword ptr [rbp-1288], 0
  jne .L279
  .L277x:
  mov rax, [rbp-24]
  mov qword ptr [rbp-1312], rax
  mov rdx, rax
  mov qword ptr [rbp-1312], 0
  mov rax, [rdx+24]
  jmp .L280
  .L279:
  lea rdi, [rip + .Llit_22]
  add rdi, 8
  mov rsi, [rbp-1288]
  mov rdx, [rbp-1280]
  mov qword ptr [rbp-1280], 0
  call rt_trap_case
  .L280:
  .L278:
  mov qword ptr [rbp-1320], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-1328], rax
  mov rdx, rax
  mov qword ptr [rbp-1328], 0
  mov rax, [rdx+32]
  mov qword ptr [rbp-1336], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-1344], rax
  cmp qword ptr [rbp-1344], 1
  jne .L281
  mov rdx, [rbp-1336]
  mov rax, [rdx+8]
  mov qword ptr [rbp-1336], 0
  mov rax, [rdx+16]
  jmp .L282
  .L281:
  cmp qword ptr [rbp-1344], 0
  jne .L283
  .L281x:
  mov rax, [rbp-24]
  mov qword ptr [rbp-1368], rax
  mov rdx, rax
  mov qword ptr [rbp-1368], 0
  mov rax, [rdx+32]
  jmp .L284
  .L283:
  lea rdi, [rip + .Llit_22]
  add rdi, 8
  mov rsi, [rbp-1344]
  mov rdx, [rbp-1336]
  mov qword ptr [rbp-1336], 0
  call rt_trap_case
  .L284:
  .L282:
  mov qword ptr [rbp-1376], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-1384], rax
  mov rdx, rax
  mov qword ptr [rbp-1384], 0
  mov rax, [rdx+32]
  mov qword ptr [rbp-1392], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-1400], rax
  cmp qword ptr [rbp-1400], 1
  jne .L285
  mov rdx, [rbp-1392]
  mov rax, [rdx+8]
  mov qword ptr [rbp-1392], 0
  mov rax, [rdx+16]
  mov rax, [rbp-24]
  mov qword ptr [rbp-1424], rax
  mov rdx, rax
  mov qword ptr [rbp-1424], 0
  mov rax, [rdx+24]
  jmp .L286
  .L285:
  cmp qword ptr [rbp-1400], 0
  jne .L287
  .L285x:
  mov rax, [rbp-24]
  mov qword ptr [rbp-1432], rax
  mov rdx, rax
  mov qword ptr [rbp-1432], 0
  mov rax, [rdx+24]
  mov qword ptr [rbp-1440], rax
  mov rax, 1
  mov qword ptr [rbp-1448], rax
  mov rdi, [rbp-1440]
  mov rsi, rax
  call rt_add
  jmp .L288
  .L287:
  lea rdi, [rip + .Llit_22]
  add rdi, 8
  mov rsi, [rbp-1400]
  mov rdx, [rbp-1392]
  mov qword ptr [rbp-1392], 0
  call rt_trap_case
  .L288:
  .L286:
  mov qword ptr [rbp-1456], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-1464], rax
  mov rdx, rax
  mov qword ptr [rbp-1464], 0
  mov rax, [rdx+40]
  mov qword ptr [rbp-1472], rax
  mov rax, 1
  mov qword ptr [rbp-1480], rax
  mov rdi, [rbp-1472]
  mov rsi, rax
  call rt_add
  mov qword ptr [rbp-1488], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-1496], rax
  mov rdx, rax
  mov qword ptr [rbp-1496], 0
  mov rax, [rdx]
  mov qword ptr [rbp-1504], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-1512], rax
  mov rdx, rax
  mov qword ptr [rbp-1512], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-1520], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-1528], rax
  mov rdx, rax
  mov qword ptr [rbp-1528], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-1536], rax
  mov rax, [rbp-1456]
  mov qword ptr [rbp-1544], rax
  mov rax, [rbp-1376]
  mov qword ptr [rbp-1376], 0
  mov qword ptr [rbp-1552], rax
  mov rax, [rbp-1488]
  mov qword ptr [rbp-1560], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-1568], rax
  mov rdx, rax
  mov qword ptr [rbp-1568], 0
  mov rax, [rdx+48]
  mov qword ptr [rbp-1576], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-1584], rax
  mov rdx, rax
  mov qword ptr [rbp-1584], 0
  mov rax, [rdx+56]
  mov qword ptr [rbp-1592], rax
  mov rdi, 64
  call rt_alloc_fast
  mov qword ptr [rax+64], 0
  mov qword ptr [rax+72], 0
  mov qword ptr [rax+80], 0
  mov qword ptr [rax+88], 0
  mov qword ptr [rax+96], 0
  mov qword ptr [rax+104], 0
  mov qword ptr [rax+112], 0
  mov qword ptr [rbp-1600], rax
  mov rax, [rbp-1504]
  mov qword ptr [rbp-1504], 0
  mov rdx, [rbp-1600]
  mov qword ptr [rdx], rax
  mov rax, [rbp-1520]
  mov qword ptr [rbp-1520], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1536]
  mov qword ptr [rbp-1536], 0
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-1544]
  mov qword ptr [rbp-1544], 0
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-1552]
  mov qword ptr [rbp-1552], 0
  mov qword ptr [rdx+32], rax
  mov rax, [rbp-1560]
  mov qword ptr [rbp-1560], 0
  mov qword ptr [rdx+40], rax
  mov rax, [rbp-1576]
  mov qword ptr [rbp-1576], 0
  mov qword ptr [rdx+48], rax
  mov rax, [rbp-1592]
  mov qword ptr [rdx+56], rax
  mov rax, rdx
  mov qword ptr [rbp-1600], 0
  mov qword ptr [rbp-1608], rax
  mov qword ptr [rbp-1616], rax
  mov rax, [rbp-1264]
  mov qword ptr [rbp-1624], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-1632], rax
  cmp qword ptr [rbp-1632], 0
  jne .L289
  mov rdx, [rbp-1624]
  mov rax, [rdx+8]
  mov rax, [rdx+16]
  mov rax, [rdx+24]
  mov rax, [rdx+32]
  mov qword ptr [rbp-1664], rax
  mov rax, [rdx+40]
  mov rax, [rdx+48]
  mov rax, [rdx+56]
  mov rax, [rdx+64]
  mov qword ptr [rbp-1624], 0
  mov rax, [rdx+72]
  mov rax, [rbp-1664]
  mov qword ptr [rbp-1664], 0
  jmp .L290
  .L289:
  lea rdi, [rip + .Llit_22]
  add rdi, 8
  mov rsi, [rbp-1632]
  mov rdx, [rbp-1624]
  mov qword ptr [rbp-1624], 0
  call rt_trap_case
  .L290:
  mov qword ptr [rbp-1712], rax
  mov rax, [rbp-1184]
  mov qword ptr [rbp-1184], 0
  mov qword ptr [rbp-1720], rax
  mov rdi, 56
  call rt_alloc_fast
  mov qword ptr [rbp-1728], rax
  lea rax, [rip + vuna_Base_x46_Effect_x46_Core_x46_step_lam291]
  mov rdx, [rbp-1728]
  mov qword ptr [rdx], rax
  mov qword ptr [rdx+8], 2
  mov rax, [rbp-1192]
  mov qword ptr [rbp-1192], 0
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-1264]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-1320]
  mov qword ptr [rbp-1320], 0
  mov qword ptr [rdx+32], rax
  mov rax, [rbp-1488]
  mov qword ptr [rdx+40], rax
  mov rax, [rbp-1608]
  mov qword ptr [rbp-1608], 0
  mov qword ptr [rdx+48], rax
  mov rax, rdx
  mov qword ptr [rbp-1728], 0
  mov qword ptr [rbp-1736], rax
  call rt_alloc32
  mov qword ptr [rbp-1744], rax
  lea rax, [rip + vuna_Base_x46_Effect_x46_Core_x46_step_lam292]
  mov rdx, [rbp-1744]
  mov qword ptr [rdx], rax
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-1264]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-1744], 0
  mov qword ptr [rbp-1752], rax
  mov rdi, 40
  call rt_alloc_fast
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-1760], rax
  lea rax, [rip + vuna_Base_x46_Effect_x46_Core_x46_step_lam293]
  mov rdx, [rbp-1760]
  mov qword ptr [rdx], rax
  mov qword ptr [rdx+8], 1
  mov qword ptr [rdx+16], r12
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-1264]
  mov qword ptr [rbp-1264], 0
  mov qword ptr [rdx+32], rax
  mov rax, rdx
  mov qword ptr [rbp-1760], 0
  mov qword ptr [rbp-1768], rax
  mov rax, [rbp-1712]
  mov rax, [rax+8]
  cmp rax, 4
  jne .L294
  mov rsi, [rbp-1720]
  mov qword ptr [rbp-1720], 0
  mov rdx, [rbp-1736]
  mov qword ptr [rbp-1736], 0
  mov rcx, [rbp-1752]
  mov qword ptr [rbp-1752], 0
  mov r8, [rbp-1768]
  mov qword ptr [rbp-1768], 0
  mov rdi, [rbp-1712]
  mov qword ptr [rbp-1712], 0
  mov r11, [rdi]
  call r11
  jmp .L295
  .L294:
  mov rax, [rbp-1768]
  push rax
  mov rax, [rbp-1752]
  push rax
  mov rax, [rbp-1736]
  push rax
  mov rax, [rbp-1720]
  push rax
  mov rdx, rsp
  mov rsi, 4
  mov rdi, [rbp-1712]
  call rt_apply
  add rsp, 32
  .L295:
  mov qword ptr [rbp-1776], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1784], rax
  mov rax, [rbp-1616]
  mov qword ptr [rbp-1616], 0
  mov rdx, [rbp-1784]
  mov qword ptr [rdx], rax
  mov rax, [rbp-1776]
  mov qword ptr [rbp-1776], 0
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-1784], 0
  jmp .L276
  .L275:
  lea rdi, [rip + .Llit_22]
  add rdi, 8
  mov rsi, [rbp-1248]
  mov rdx, [rbp-1240]
  mov qword ptr [rbp-1240], 0
  call rt_trap_case
  .L276:
  .L274:
  jmp .L272
  .L271:
  cmp rbx, 10
  jne .L296
  .L271x:
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov qword ptr [rbp-1792], rax
  mov rax, [rdx+16]
  mov qword ptr [rbp-1800], rax
  mov rax, [rdx+24]
  mov qword ptr [rbp-1808], rax
  mov r13, [rdx+32]
  mov rax, [rdx+40]
  mov qword ptr [rbp-1824], rax
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+48]
  mov qword ptr [rbp-1840], rax
  mov rdx, rax
  mov r15, [rdx]
  test r15, r15
  jne .L298
  mov rax, r12
  sub rax, 1
  mov qword ptr [rbp-1856], rax
  mov rax, [rip + rt_caf_Base_x46_Effect_x46_Core_x46_tailSlot]
  mov qword ptr [rbp-1864], rax
  mov r11, r13
  mov rax, [rbp-24]
  mov qword ptr [rbp-1880], rax
  mov rdx, rax
  mov qword ptr [rbp-1880], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-1888], rax
  mov rdi, [rbp-1856]
  mov rsi, [rbp-1864]
  mov rdx, r11
  mov rcx, rax
  mov qword ptr [rbp-1888], 0
  call vuna_Base_x46_Effect_x46_Core_x46_usedEpoch
  test rax, rax
  je .L300
  lea rax, [rip + .Llit_25]
  mov qword ptr [rbp-1896], rax
  mov rdi, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop r15
  pop r14
  pop r13
  pop r12
  pop rbx
  jmp rt_prim_fail
  .L300:
  mov rax, r12
  sub rax, 1
  mov qword ptr [rbp-1904], rax
  mov rax, [rbp-1792]
  mov qword ptr [rbp-1792], 0
  mov qword ptr [rbp-1912], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-1920], rax
  mov rdx, rax
  mov qword ptr [rbp-1920], 0
  mov rax, [rdx]
  mov qword ptr [rbp-1928], rax
  mov rdi, [rbp-1904]
  mov rsi, [rbp-1912]
  mov qword ptr [rbp-1912], 0
  mov rdx, rax
  mov qword ptr [rbp-1928], 0
  call vuna_Base_x46_Effect_x46_Core_x46_reinstallIfMissing
  mov qword ptr [rbp-1936], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-1944], rax
  mov rdx, rax
  mov qword ptr [rbp-1944], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-1952], rax
  mov rax, r12
  sub rax, 1
  mov qword ptr [rbp-1960], rax
  mov rax, [rip + rt_caf_Base_x46_Effect_x46_Core_x46_tailSlot]
  mov qword ptr [rbp-1968], rax
  mov r11, r13
  mov rax, [rbp-24]
  mov qword ptr [rbp-1984], rax
  mov rdx, rax
  mov qword ptr [rbp-1984], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-1992], rax
  mov rdi, [rbp-1960]
  mov rsi, [rbp-1968]
  mov rdx, r11
  mov rcx, rax
  mov qword ptr [rbp-1992], 0
  call vuna_Base_x46_Effect_x46_Core_x46_markUsed
  mov qword ptr [rbp-2000], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-2008], rax
  mov rdx, rax
  mov qword ptr [rbp-2008], 0
  mov rax, [rdx+24]
  mov qword ptr [rbp-2016], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-2024], rax
  mov rdx, rax
  mov qword ptr [rbp-2024], 0
  mov rax, [rdx+32]
  mov qword ptr [rbp-2032], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-2040], rax
  mov rdx, rax
  mov qword ptr [rbp-2040], 0
  mov rax, [rdx+40]
  mov qword ptr [rbp-2048], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-2056], rax
  mov rdx, rax
  mov qword ptr [rbp-2056], 0
  mov rax, [rdx+48]
  mov qword ptr [rbp-2064], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-2072], rax
  mov rdx, rax
  mov qword ptr [rbp-2072], 0
  mov rax, [rdx+56]
  mov qword ptr [rbp-2080], rax
  mov rdi, 64
  call rt_alloc_fast
  mov qword ptr [rax+64], 0
  mov qword ptr [rax+72], 0
  mov qword ptr [rax+80], 0
  mov qword ptr [rax+88], 0
  mov qword ptr [rax+96], 0
  mov qword ptr [rax+104], 0
  mov qword ptr [rax+112], 0
  mov qword ptr [rbp-2088], rax
  mov rax, [rbp-1936]
  mov qword ptr [rbp-1936], 0
  mov rdx, [rbp-2088]
  mov qword ptr [rdx], rax
  mov rax, [rbp-1952]
  mov qword ptr [rbp-1952], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-2000]
  mov qword ptr [rbp-2000], 0
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-2016]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-2032]
  mov qword ptr [rbp-2032], 0
  mov qword ptr [rdx+32], rax
  mov rax, [rbp-2048]
  mov qword ptr [rdx+40], rax
  mov rax, [rbp-2064]
  mov qword ptr [rbp-2064], 0
  mov qword ptr [rdx+48], rax
  mov rax, [rbp-2080]
  mov qword ptr [rdx+56], rax
  mov rax, rdx
  mov qword ptr [rbp-2088], 0
  mov qword ptr [rbp-2096], rax
  mov rax, [rbp-1800]
  mov qword ptr [rbp-1800], 0
  mov qword ptr [rbp-2104], rax
  mov rax, [rbp-1824]
  mov qword ptr [rbp-1824], 0
  mov qword ptr [rbp-2112], rax
  mov rax, [rbp-2104]
  mov rax, [rax+8]
  cmp rax, 1
  jne .L302
  mov rsi, [rbp-2112]
  mov qword ptr [rbp-2112], 0
  mov rdi, [rbp-2104]
  mov qword ptr [rbp-2104], 0
  mov r11, [rdi]
  call r11
  jmp .L303
  .L302:
  sub rsp, 8
  mov rax, [rbp-2112]
  push rax
  mov rdx, rsp
  mov rsi, 1
  mov rdi, [rbp-2104]
  call rt_apply
  add rsp, 16
  .L303:
  mov qword ptr [rbp-2120], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-2128], rax
  mov rax, [rbp-2096]
  mov qword ptr [rbp-2096], 0
  mov rdx, [rbp-2128]
  mov qword ptr [rdx], rax
  mov rax, [rbp-2120]
  mov qword ptr [rbp-2120], 0
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  .L301:
  jmp .L299
  .L298:
  cmp r15, 1
  jne .L304
  .L298x:
  mov rdx, [rbp-1840]
  mov qword ptr [rbp-1840], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-2136], rax
  mov rax, r12
  sub rax, 1
  mov qword ptr [rbp-2144], rax
  mov rax, [rbp-1808]
  mov qword ptr [rbp-2152], rax
  mov r11, r13
  mov rax, [rbp-24]
  mov qword ptr [rbp-2168], rax
  mov rdx, rax
  mov qword ptr [rbp-2168], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-2176], rax
  mov rdi, [rbp-2144]
  mov rsi, [rbp-2152]
  mov rdx, r11
  mov rcx, rax
  mov qword ptr [rbp-2176], 0
  call vuna_Base_x46_Effect_x46_Core_x46_usedEpoch
  test rax, rax
  je .L306
  lea rax, [rip + .Llit_25]
  mov qword ptr [rbp-2184], rax
  mov rdi, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop r15
  pop r14
  pop r13
  pop r12
  pop rbx
  jmp rt_prim_fail
  .L306:
  mov rax, r12
  sub rax, 1
  mov qword ptr [rbp-2192], rax
  mov rax, [rbp-1792]
  mov qword ptr [rbp-2200], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-2208], rax
  mov rdx, rax
  mov qword ptr [rbp-2208], 0
  mov rax, [rdx]
  mov qword ptr [rbp-2216], rax
  mov rdi, [rbp-2192]
  mov rsi, [rbp-2200]
  mov qword ptr [rbp-2200], 0
  mov rdx, rax
  mov qword ptr [rbp-2216], 0
  call vuna_Base_x46_Effect_x46_Core_x46_reinstallIfMissing
  mov qword ptr [rbp-2224], rax
  mov rax, [rbp-1792]
  mov qword ptr [rbp-1792], 0
  mov qword ptr [rbp-2232], rax
  mov rax, [rbp-2136]
  mov qword ptr [rbp-2136], 0
  mov qword ptr [rbp-2240], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-2248], rax
  mov rdx, rax
  mov qword ptr [rbp-2248], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-2256], rax
  mov rax, [rbp-1808]
  mov qword ptr [rbp-2264], rax
  mov rdi, 40
  call rt_alloc_fast
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-2272], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-2232]
  mov qword ptr [rbp-2232], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-2240]
  mov qword ptr [rbp-2240], 0
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-2256]
  mov qword ptr [rbp-2256], 0
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-2264]
  mov qword ptr [rdx+32], rax
  mov rax, rdx
  mov qword ptr [rbp-2272], 0
  mov qword ptr [rbp-2280], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-2288], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-2280]
  mov qword ptr [rbp-2280], 0
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-2288], 0
  mov qword ptr [rbp-2296], rax
  mov rax, r12
  sub rax, 1
  mov qword ptr [rbp-2304], rax
  mov rax, [rbp-1808]
  mov qword ptr [rbp-2312], rax
  mov r11, r13
  mov rax, [rbp-24]
  mov qword ptr [rbp-2328], rax
  mov rdx, rax
  mov qword ptr [rbp-2328], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-2336], rax
  mov rdi, [rbp-2304]
  mov rsi, [rbp-2312]
  mov rdx, r11
  mov rcx, rax
  mov qword ptr [rbp-2336], 0
  call vuna_Base_x46_Effect_x46_Core_x46_markUsed
  mov qword ptr [rbp-2344], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-2352], rax
  mov rdx, rax
  mov qword ptr [rbp-2352], 0
  mov rax, [rdx+24]
  mov qword ptr [rbp-2360], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-2368], rax
  mov rdx, rax
  mov qword ptr [rbp-2368], 0
  mov rax, [rdx+32]
  mov qword ptr [rbp-2376], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-2384], rax
  mov rdx, rax
  mov qword ptr [rbp-2384], 0
  mov rax, [rdx+40]
  mov qword ptr [rbp-2392], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-2400], rax
  mov rdx, rax
  mov qword ptr [rbp-2400], 0
  mov rax, [rdx+48]
  mov qword ptr [rbp-2408], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-2416], rax
  mov rdx, rax
  mov qword ptr [rbp-2416], 0
  mov rax, [rdx+56]
  mov qword ptr [rbp-2424], rax
  mov rdi, 64
  call rt_alloc_fast
  mov qword ptr [rax+64], 0
  mov qword ptr [rax+72], 0
  mov qword ptr [rax+80], 0
  mov qword ptr [rax+88], 0
  mov qword ptr [rax+96], 0
  mov qword ptr [rax+104], 0
  mov qword ptr [rax+112], 0
  mov qword ptr [rbp-2432], rax
  mov rax, [rbp-2224]
  mov qword ptr [rbp-2224], 0
  mov rdx, [rbp-2432]
  mov qword ptr [rdx], rax
  mov rax, [rbp-2296]
  mov qword ptr [rbp-2296], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-2344]
  mov qword ptr [rbp-2344], 0
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-2360]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-2376]
  mov qword ptr [rbp-2376], 0
  mov qword ptr [rdx+32], rax
  mov rax, [rbp-2392]
  mov qword ptr [rdx+40], rax
  mov rax, [rbp-2408]
  mov qword ptr [rbp-2408], 0
  mov qword ptr [rdx+48], rax
  mov rax, [rbp-2424]
  mov qword ptr [rdx+56], rax
  mov rax, rdx
  mov qword ptr [rbp-2432], 0
  mov qword ptr [rbp-2440], rax
  mov rax, [rbp-1800]
  mov qword ptr [rbp-1800], 0
  mov qword ptr [rbp-2448], rax
  mov rax, [rbp-1824]
  mov qword ptr [rbp-1824], 0
  mov qword ptr [rbp-2456], rax
  mov rax, [rbp-2448]
  mov rax, [rax+8]
  cmp rax, 1
  jne .L308
  mov rsi, [rbp-2456]
  mov qword ptr [rbp-2456], 0
  mov rdi, [rbp-2448]
  mov qword ptr [rbp-2448], 0
  mov r11, [rdi]
  call r11
  jmp .L309
  .L308:
  sub rsp, 8
  mov rax, [rbp-2456]
  push rax
  mov rdx, rsp
  mov rsi, 1
  mov rdi, [rbp-2448]
  call rt_apply
  add rsp, 16
  .L309:
  mov qword ptr [rbp-2464], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-2472], rax
  mov rax, [rbp-2440]
  mov qword ptr [rbp-2440], 0
  mov rdx, [rbp-2472]
  mov qword ptr [rdx], rax
  mov rax, [rbp-2464]
  mov qword ptr [rbp-2464], 0
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  .L307:
  jmp .L305
  .L304:
  lea rdi, [rip + .Llit_22]
  add rdi, 8
  mov rsi, r15
  mov rdx, [rbp-1840]
  mov qword ptr [rbp-1840], 0
  call rt_trap_case
  .L305:
  .L299:
  jmp .L297
  .L296:
  cmp rbx, 8
  jne .L310
  .L296x:
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov qword ptr [rbp-2480], rax
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-2488], rax
  mov qword ptr [rbp-2496], r12
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-2504], rax
  mov rax, [rbp-2480]
  mov qword ptr [rbp-2512], rax
  mov qword ptr [rbp-2480], 0
  mov qword ptr [rbp-2520], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-2528], rax
  cmp qword ptr [rbp-2528], 0
  jne .L312
  mov rdx, [rbp-2520]
  mov rax, [rdx+8]
  mov rax, [rdx+16]
  mov rax, [rdx+24]
  mov qword ptr [rbp-2552], rax
  mov rax, [rdx+32]
  mov rax, [rdx+40]
  mov rax, [rdx+48]
  mov rax, [rdx+56]
  mov rax, [rdx+64]
  mov qword ptr [rbp-2520], 0
  mov rax, [rdx+72]
  mov rax, [rbp-2552]
  mov qword ptr [rbp-2552], 0
  jmp .L313
  .L312:
  lea rdi, [rip + .Llit_22]
  add rdi, 8
  mov rsi, [rbp-2528]
  mov rdx, [rbp-2520]
  mov qword ptr [rbp-2520], 0
  call rt_trap_case
  .L313:
  mov qword ptr [rbp-2608], rax
  mov rax, [rbp-2488]
  mov qword ptr [rbp-2488], 0
  mov qword ptr [rbp-2616], rax
  mov rax, [rbp-2608]
  mov rax, [rax+8]
  cmp rax, 1
  jne .L314
  mov rsi, [rbp-2616]
  mov qword ptr [rbp-2616], 0
  mov rdi, [rbp-2608]
  mov qword ptr [rbp-2608], 0
  mov r11, [rdi]
  call r11
  jmp .L315
  .L314:
  sub rsp, 8
  mov rax, [rbp-2616]
  push rax
  mov rdx, rsp
  mov rsi, 1
  mov rdi, [rbp-2608]
  call rt_apply
  add rsp, 16
  .L315:
  mov qword ptr [rbp-2624], rax
  mov rdi, [rbp-2496]
  mov rsi, [rbp-2504]
  mov qword ptr [rbp-2504], 0
  mov rdx, [rbp-2512]
  mov qword ptr [rbp-2512], 0
  mov rcx, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop r15
  pop r14
  pop r13
  pop r12
  pop rbx
  jmp vuna_Base_x46_Effect_x46_Core_x46_unwind
  .L310:
  cmp rbx, 9
  jne .L316
  .L310x:
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov qword ptr [rbp-2632], rax
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-2640], rax
  mov r11, r12
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-2656], rax
  mov rax, [rbp-2632]
  mov qword ptr [rbp-2632], 0
  mov qword ptr [rbp-2664], rax
  mov rax, [rbp-2640]
  mov qword ptr [rbp-2640], 0
  mov qword ptr [rbp-2672], rax
  mov rdi, r11
  mov rsi, [rbp-2656]
  mov qword ptr [rbp-2656], 0
  mov rdx, [rbp-2664]
  mov qword ptr [rbp-2664], 0
  mov rcx, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop r15
  pop r14
  pop r13
  pop r12
  pop rbx
  jmp vuna_Base_x46_Effect_x46_Core_x46_unwind
  .L316:
  cmp rbx, 6
  jne .L318
  .L316x:
  mov rdx, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-2680], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-2688], rax
  mov rdx, rax
  mov qword ptr [rbp-2688], 0
  mov rax, [rdx+48]
  mov qword ptr [rbp-2696], rax
  mov rdx, rax
  mov r14, [rdx]
  test r14, r14
  jne .L320
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-2712], rax
  mov rax, [rbp-2680]
  mov qword ptr [rbp-2680], 0
  mov qword ptr [rbp-2720], rax
  mov rax, 0
  mov qword ptr [rbp-2728], rax
  mov rax, [rbp-2720]
  mov rax, [rax+8]
  cmp rax, 1
  jne .L322
  mov rsi, [rbp-2728]
  mov qword ptr [rbp-2728], 0
  mov rdi, [rbp-2720]
  mov qword ptr [rbp-2720], 0
  mov r11, [rdi]
  call r11
  jmp .L323
  .L322:
  sub rsp, 8
  mov rax, [rbp-2728]
  push rax
  mov rdx, rsp
  mov rsi, 1
  mov rdi, [rbp-2720]
  call rt_apply
  add rsp, 16
  .L323:
  mov qword ptr [rbp-2736], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-2744], rax
  mov rax, [rbp-2712]
  mov qword ptr [rbp-2712], 0
  mov rdx, [rbp-2744]
  mov qword ptr [rdx], rax
  mov rax, [rbp-2736]
  mov qword ptr [rbp-2736], 0
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-2744], 0
  jmp .L321
  .L320:
  cmp r14, 1
  jne .L324
  .L320x:
  mov rdx, [rbp-2696]
  mov rax, [rdx+8]
  mov qword ptr [rbp-2696], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-2760], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-2768], rax
  mov rdx, rax
  mov qword ptr [rbp-2768], 0
  mov rax, [rdx]
  mov qword ptr [rbp-2776], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-2784], rax
  mov rdx, rax
  mov qword ptr [rbp-2784], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-2792], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-2800], rax
  mov rdx, rax
  mov qword ptr [rbp-2800], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-2808], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-2816], rax
  mov rdx, rax
  mov qword ptr [rbp-2816], 0
  mov rax, [rdx+24]
  mov qword ptr [rbp-2824], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-2832], rax
  mov rdx, rax
  mov qword ptr [rbp-2832], 0
  mov rax, [rdx+32]
  mov qword ptr [rbp-2840], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-2848], rax
  mov rdx, rax
  mov qword ptr [rbp-2848], 0
  mov rax, [rdx+40]
  mov qword ptr [rbp-2856], rax
  mov rax, [rbp-2760]
  mov qword ptr [rbp-2760], 0
  mov qword ptr [rbp-2864], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-2872], rax
  mov rdx, rax
  mov qword ptr [rbp-2872], 0
  mov rax, [rdx+56]
  mov qword ptr [rbp-2880], rax
  mov rax, 1
  mov qword ptr [rbp-2888], rax
  mov rdi, [rbp-2880]
  mov rsi, rax
  call rt_sub
  mov qword ptr [rbp-2896], rax
  mov rdi, 64
  call rt_alloc_fast
  mov qword ptr [rax+64], 0
  mov qword ptr [rax+72], 0
  mov qword ptr [rax+80], 0
  mov qword ptr [rax+88], 0
  mov qword ptr [rax+96], 0
  mov qword ptr [rax+104], 0
  mov qword ptr [rax+112], 0
  mov qword ptr [rbp-2904], rax
  mov rax, [rbp-2776]
  mov qword ptr [rbp-2776], 0
  mov rdx, [rbp-2904]
  mov qword ptr [rdx], rax
  mov rax, [rbp-2792]
  mov qword ptr [rbp-2792], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-2808]
  mov qword ptr [rbp-2808], 0
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-2824]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-2840]
  mov qword ptr [rbp-2840], 0
  mov qword ptr [rdx+32], rax
  mov rax, [rbp-2856]
  mov qword ptr [rdx+40], rax
  mov rax, [rbp-2864]
  mov qword ptr [rbp-2864], 0
  mov qword ptr [rdx+48], rax
  mov rax, [rbp-2896]
  mov qword ptr [rdx+56], rax
  mov rax, rdx
  mov qword ptr [rbp-2904], 0
  mov qword ptr [rbp-2912], rax
  mov rax, [rbp-2680]
  mov qword ptr [rbp-2680], 0
  mov qword ptr [rbp-2920], rax
  mov rax, 0
  mov qword ptr [rbp-2928], rax
  mov rax, [rbp-2920]
  mov rax, [rax+8]
  cmp rax, 1
  jne .L326
  mov rsi, [rbp-2928]
  mov qword ptr [rbp-2928], 0
  mov rdi, [rbp-2920]
  mov qword ptr [rbp-2920], 0
  mov r11, [rdi]
  call r11
  jmp .L327
  .L326:
  sub rsp, 8
  mov rax, [rbp-2928]
  push rax
  mov rdx, rsp
  mov rsi, 1
  mov rdi, [rbp-2920]
  call rt_apply
  add rsp, 16
  .L327:
  mov qword ptr [rbp-2936], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-2944], rax
  mov rax, [rbp-2912]
  mov qword ptr [rbp-2912], 0
  mov rdx, [rbp-2944]
  mov qword ptr [rdx], rax
  mov rax, [rbp-2936]
  mov qword ptr [rbp-2936], 0
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-2944], 0
  jmp .L325
  .L324:
  lea rdi, [rip + .Llit_22]
  add rdi, 8
  mov rsi, r14
  mov rdx, [rbp-2696]
  mov qword ptr [rbp-2696], 0
  call rt_trap_case
  .L325:
  .L321:
  jmp .L319
  .L318:
  cmp rbx, 5
  jne .L328
  .L318x:
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov qword ptr [rbp-2952], rax
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-2960], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-2968], rax
  mov rdx, rax
  mov qword ptr [rbp-2968], 0
  mov rax, [rdx]
  mov qword ptr [rbp-2976], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-2984], rax
  mov rdx, rax
  mov qword ptr [rbp-2984], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-2992], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-3000], rax
  mov rdx, rax
  mov qword ptr [rbp-3000], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-3008], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-3016], rax
  mov rdx, rax
  mov qword ptr [rbp-3016], 0
  mov rax, [rdx+24]
  mov qword ptr [rbp-3024], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-3032], rax
  mov rdx, rax
  mov qword ptr [rbp-3032], 0
  mov rax, [rdx+32]
  mov qword ptr [rbp-3040], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-3048], rax
  mov rdx, rax
  mov qword ptr [rbp-3048], 0
  mov rax, [rdx+40]
  mov qword ptr [rbp-3056], rax
  mov rax, [rbp-2952]
  mov qword ptr [rbp-2952], 0
  mov qword ptr [rbp-3064], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-3072], rax
  mov rdx, rax
  mov qword ptr [rbp-3072], 0
  mov rax, [rdx+48]
  mov qword ptr [rbp-3080], rax
  call rt_alloc32
  mov qword ptr [rbp-3088], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-3064]
  mov qword ptr [rbp-3064], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-3080]
  mov qword ptr [rbp-3080], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-3088], 0
  mov qword ptr [rbp-3096], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-3104], rax
  mov rdx, rax
  mov qword ptr [rbp-3104], 0
  mov rax, [rdx+56]
  mov qword ptr [rbp-3112], rax
  mov rax, 1
  mov qword ptr [rbp-3120], rax
  mov rdi, [rbp-3112]
  mov rsi, rax
  call rt_add
  mov qword ptr [rbp-3128], rax
  mov rdi, 64
  call rt_alloc_fast
  mov qword ptr [rax+64], 0
  mov qword ptr [rax+72], 0
  mov qword ptr [rax+80], 0
  mov qword ptr [rax+88], 0
  mov qword ptr [rax+96], 0
  mov qword ptr [rax+104], 0
  mov qword ptr [rax+112], 0
  mov qword ptr [rbp-3136], rax
  mov rax, [rbp-2976]
  mov qword ptr [rbp-2976], 0
  mov rdx, [rbp-3136]
  mov qword ptr [rdx], rax
  mov rax, [rbp-2992]
  mov qword ptr [rbp-2992], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-3008]
  mov qword ptr [rbp-3008], 0
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-3024]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-3040]
  mov qword ptr [rbp-3040], 0
  mov qword ptr [rdx+32], rax
  mov rax, [rbp-3056]
  mov qword ptr [rdx+40], rax
  mov rax, [rbp-3096]
  mov qword ptr [rbp-3096], 0
  mov qword ptr [rdx+48], rax
  mov rax, [rbp-3128]
  mov qword ptr [rdx+56], rax
  mov rax, rdx
  mov qword ptr [rbp-3136], 0
  mov qword ptr [rbp-3144], rax
  mov rax, [rbp-2960]
  mov qword ptr [rbp-2960], 0
  mov qword ptr [rbp-3152], rax
  mov rax, 0
  mov qword ptr [rbp-3160], rax
  mov rax, [rbp-3152]
  mov rax, [rax+8]
  cmp rax, 1
  jne .L330
  mov rsi, [rbp-3160]
  mov qword ptr [rbp-3160], 0
  mov rdi, [rbp-3152]
  mov qword ptr [rbp-3152], 0
  mov r11, [rdi]
  call r11
  jmp .L331
  .L330:
  sub rsp, 8
  mov rax, [rbp-3160]
  push rax
  mov rdx, rsp
  mov rsi, 1
  mov rdi, [rbp-3152]
  call rt_apply
  add rsp, 16
  .L331:
  mov qword ptr [rbp-3168], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-3176], rax
  mov rax, [rbp-3144]
  mov qword ptr [rbp-3144], 0
  mov rdx, [rbp-3176]
  mov qword ptr [rdx], rax
  mov rax, [rbp-3168]
  mov qword ptr [rbp-3168], 0
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-3176], 0
  jmp .L329
  .L328:
  cmp rbx, 1
  jne .L332
  .L328x:
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov qword ptr [rbp-3184], rax
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-3192], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-3200], rax
  mov rax, [rbp-3184]
  mov qword ptr [rbp-3184], 0
  mov qword ptr [rbp-3208], rax
  mov rax, [rbp-3192]
  mov qword ptr [rbp-3192], 0
  mov qword ptr [rbp-3216], rax
  mov rax, [rbp-3208]
  mov rax, [rax+8]
  cmp rax, 1
  jne .L334
  mov rsi, [rbp-3216]
  mov qword ptr [rbp-3216], 0
  mov rdi, [rbp-3208]
  mov qword ptr [rbp-3208], 0
  mov r11, [rdi]
  call r11
  jmp .L335
  .L334:
  sub rsp, 8
  mov rax, [rbp-3216]
  push rax
  mov rdx, rsp
  mov rsi, 1
  mov rdi, [rbp-3208]
  call rt_apply
  add rsp, 16
  .L335:
  mov qword ptr [rbp-3224], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-3232], rax
  mov rax, [rbp-3200]
  mov qword ptr [rbp-3200], 0
  mov rdx, [rbp-3232]
  mov qword ptr [rdx], rax
  mov rax, [rbp-3224]
  mov qword ptr [rbp-3224], 0
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-3232], 0
  jmp .L333
  .L332:
  cmp rbx, 7
  jne .L336
  .L332x:
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-3248], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-3256], rax
  mov rax, [rbp-3248]
  mov qword ptr [rbp-3248], 0
  mov qword ptr [rbp-3264], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-3272], rax
  mov rax, [rbp-3256]
  mov qword ptr [rbp-3256], 0
  mov rdx, [rbp-3272]
  mov qword ptr [rdx], rax
  mov rax, [rbp-3264]
  mov qword ptr [rbp-3264], 0
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-3272], 0
  jmp .L337
  .L336:
  test rbx, rbx
  jne .L338
  .L336x:
  mov rdx, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-3280], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-3288], rax
  mov rax, [rbp-3280]
  mov qword ptr [rbp-3280], 0
  mov qword ptr [rbp-3296], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-3304], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-3296]
  mov qword ptr [rbp-3296], 0
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-3304], 0
  mov qword ptr [rbp-3312], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-3320], rax
  mov rax, [rbp-3288]
  mov qword ptr [rbp-3288], 0
  mov rdx, [rbp-3320]
  mov qword ptr [rdx], rax
  mov rax, [rbp-3312]
  mov qword ptr [rbp-3312], 0
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-3320], 0
  jmp .L339
  .L338:
  lea rdi, [rip + .Llit_22]
  add rdi, 8
  mov rsi, rbx
  mov rdx, [rbp-40]
  mov qword ptr [rbp-40], 0
  call rt_trap_case
  .L339:
  .L337:
  .L333:
  .L329:
  .L319:
  .L317:
  .L311:
  .L297:
  .L272:
  .L255:
  .L250:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop r15
  pop r14
  pop r13
  pop r12
  pop rbx
  ret
.globl vuna_Base_x46_Effect_x46_Core_x46_machineRun
vuna_Base_x46_Effect_x46_Core_x46_machineRun:
  push rbp
  mov rbp, rsp
  sub rsp, 48
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .p2align 4
  .L340:
  mov rax, 1000000000
  mov qword ptr [rbp-24], rax
  mov rax, [rip + rt_caf_Base_x46_Effect_x46_Core_x46_emptySt]
  mov qword ptr [rbp-32], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-40], rax
  mov rdi, [rbp-24]
  mov rsi, [rbp-32]
  mov rdx, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Base_x46_Effect_x46_Core_x46_runGo
.globl vuna_Base_x46_Effect_x46_Core_x46_runDetached
vuna_Base_x46_Effect_x46_Core_x46_runDetached:
  push rbp
  mov rbp, rsp
  sub rsp, 208
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L341:
  mov rax, [rbp-16]
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-32], rax
  cmp qword ptr [rbp-32], 7
  jne .L342
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov qword ptr [rbp-40], rax
  mov rax, [rdx+16]
  mov qword ptr [rbp-48], rax
  mov rax, 1000000000
  mov qword ptr [rbp-56], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-64], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-72], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-80], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-88], rax
  mov rdx, rax
  mov rax, [rdx+16]
  mov qword ptr [rbp-96], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-104], rax
  mov rdx, rax
  mov rax, [rdx+24]
  mov qword ptr [rbp-112], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-120], rax
  mov rdx, rax
  mov rax, [rdx+32]
  mov qword ptr [rbp-128], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-136], rax
  mov rdx, rax
  mov rax, [rdx+40]
  mov qword ptr [rbp-144], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-152], rax
  mov rdx, rax
  mov rax, [rdx+48]
  mov qword ptr [rbp-160], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-168], rax
  mov rdx, rax
  mov rax, [rdx+56]
  mov qword ptr [rbp-176], rax
  mov rdi, 64
  call rt_alloc_fast
  mov qword ptr [rax+64], 0
  mov qword ptr [rax+72], 0
  mov qword ptr [rax+80], 0
  mov qword ptr [rax+88], 0
  mov qword ptr [rax+96], 0
  mov qword ptr [rax+104], 0
  mov qword ptr [rax+112], 0
  mov qword ptr [rbp-184], rax
  mov rax, [rbp-72]
  mov rdx, [rbp-184]
  mov qword ptr [rdx], rax
  mov rax, [rbp-80]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-96]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-112]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-128]
  mov qword ptr [rdx+32], rax
  mov rax, [rbp-144]
  mov qword ptr [rdx+40], rax
  mov rax, [rbp-160]
  mov qword ptr [rdx+48], rax
  mov rax, [rbp-176]
  mov qword ptr [rdx+56], rax
  mov qword ptr [rbp-192], rdx
  mov rax, [rbp-48]
  mov qword ptr [rbp-200], rax
  mov rdi, [rbp-56]
  mov rsi, [rbp-192]
  mov rdx, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Base_x46_Effect_x46_Core_x46_runGo
  .L342:
  mov rax, [rbp-16]
  mov qword ptr [rbp-208], rax
  mov rdi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Base_x46_Effect_x46_Core_x46_machineRun
.globl vuna_gv_Base_x46_Effect_x46_Core_x46_finally
vuna_gv_Base_x46_Effect_x46_Core_x46_finally:
  mov rdi, rsi
  mov rsi, rdx
  jmp vuna_Base_x46_Effect_x46_Core_x46_finally
.section .note.GNU-stack,"",@progbits
