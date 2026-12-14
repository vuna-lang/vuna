.intel_syntax noprefix
.section .rodata
.p2align 3
.Lnat_max:
.quad 0x7fffffffffffffff
.Llit_0:
  .quad 7
  .ascii "default"
.Llit_1:
  .quad 26
  .ascii "Base.Effect.Core.frameKey\000"
.Llit_2:
  .quad 27
  .ascii "Base.Effect.Core.frameName\000"
.Llit_3:
  .quad 26
  .ascii "Base.Effect.Core.frameRet\000"
.Llit_4:
  .quad 26
  .ascii "Base.Effect.Core.frameOpH\000"
.Llit_5:
  .quad 29
  .ascii "Base.Effect.Core.frameKOuter\000"
.Llit_6:
  .quad 33
  .ascii "Base.Effect.Core.frameCleanDepth\000"
.Llit_7:
  .quad 27
  .ascii "Base.Effect.Core.frameIdOf\000"
.Llit_8:
  .quad 32
  .ascii "Base.Effect.Core.usedEpochSmall\000"
.Llit_9:
  .quad 27
  .ascii "Base.Effect.Core.usedEpoch\000"
.Llit_10:
  .quad 31
  .ascii "Base.Effect.Core.markUsedSmall\000"
.Llit_11:
  .quad 25
  .ascii "Base.Effect.Core.usedLen\000"
.Llit_12:
  .quad 26
  .ascii "Base.Effect.Core.markUsed\000"
.Llit_13:
  .quad 28
  .ascii "Base.Effect.Core.samePrompt\000"
.Llit_14:
  .quad 25
  .ascii "Base.Effect.Core.inChain\000"
.Llit_15:
  .quad 36
  .ascii "Base.Effect.Core.reinstallIfMissing\000"
.Llit_16:
  .quad 24
  .ascii "Base.Effect.Core.idMemo\000"
.Llit_17:
  .quad 27
  .ascii "Base.Effect.Core.findFrame\000"
.Llit_18:
  .quad 29
  .ascii "Base.Effect.Core.removeFrame\000"
.Llit_19:
  .quad 30
  .ascii "Base.Effect.Core.dropCleanups\000"
.Llit_20:
  .quad 24
  .ascii "Base.Effect.Core.finish\000"
.Llit_21:
  .quad 24
  .ascii "Base.Effect.Core.unwind\000"
.Llit_22:
  .quad 31
  .ascii "Base.Effect.Core.machineScoped\000"
.Llit_23:
  .quad 23
  .ascii "Base.Effect.Core.runGo\000"
.Llit_24:
  .quad 30
  .ascii "effect machine: fuel exhausted"
.Llit_25:
  .quad 22
  .ascii "Base.Effect.Core.step\000"
.Llit_26:
  .quad 28
  .ascii "handleScoped outside handler"
.Llit_27:
  .quad 16
  .ascii "unhandled effect"
.Llit_28:
  .quad 28
  .ascii "continuation already resumed"
.Llit_29:
  .quad 29
  .ascii "Base.Effect.Core.runDetached\000"
.section .text
.globl vuna_Base_x46_Effect_x46_Core_x46_defaultInstance
vuna_Base_x46_Effect_x46_Core_x46_defaultInstance:
  lea rax, [rip + .Llit_0]
  ret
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
  sub rsp, 112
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
  lea rax, [rip + rt_zero_ctor]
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
  mov rax, [rbp-16]
  mov rdx, [rbp-104]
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
  mov rax, [rbp-96]
  mov qword ptr [rdx+64], rax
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
  lea rdi, [rip + .Llit_1]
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
  lea rdi, [rip + .Llit_2]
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
  lea rdi, [rip + .Llit_3]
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
  lea rdi, [rip + .Llit_4]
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
  lea rdi, [rip + .Llit_5]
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
  lea rdi, [rip + .Llit_6]
  add rdi, 8
  mov rsi, [rbp-32]
  mov rdx, [rbp-24]
  call rt_trap_case
  .L72:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Base_x46_Effect_x46_Core_x46_frameIdOf
vuna_Base_x46_Effect_x46_Core_x46_frameIdOf:
  push rbp
  mov rbp, rsp
  sub rsp, 112
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L73:
  mov rax, [rbp-16]
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-32], rax
  cmp qword ptr [rbp-32], 0
  jne .L74
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov rax, [rdx+16]
  mov rax, [rdx+24]
  mov rax, [rdx+32]
  mov rax, [rdx+40]
  mov rax, [rdx+48]
  mov rax, [rdx+56]
  mov rax, [rdx+64]
  mov rax, [rdx+72]
  jmp .L75
  .L74:
  lea rdi, [rip + .Llit_7]
  add rdi, 8
  mov rsi, [rbp-32]
  mov rdx, [rbp-24]
  call rt_trap_case
  .L75:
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
  .L76:
  test r13, r13
  jg .L77
  .L76x:
  mov rax, 0
  jmp .L78
  .L77:
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-48], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-56], rax
  cmp qword ptr [rbp-56], 1
  jne .L79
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
  jne .L81
  mov r11, rbx
  mov r10, [rbp-96]
  xor rax, rax
  cmp r11, r10
  setle al
  jmp .L82
  .L81:
  sub r13, 1
  mov rax, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov qword ptr [rbp-40], rax
  jmp .L76
  .L82:
  jmp .L80
  .L79:
  cmp qword ptr [rbp-56], 0
  jne .L83
  .L79x:
  mov rax, 0
  jmp .L84
  .L83:
  lea rdi, [rip + .Llit_8]
  add rdi, 8
  mov rsi, [rbp-56]
  mov rdx, [rbp-48]
  mov qword ptr [rbp-48], 0
  call rt_trap_case
  .L84:
  .L80:
  .L78:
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
  .L85:
  mov rax, [rbp-16]
  test rax, rax
  jg .L86
  mov rax, 0
  jmp .L87
  .L86:
  mov rax, [rbp-40]
  mov qword ptr [rbp-48], rax
  mov rdx, rax
  mov rax, [rdx]
  mov r12, rax
  test r12, r12
  jne .L88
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
  .L88:
  cmp r12, 1
  jne .L90
  .L88x:
  mov rdx, [rbp-48]
  mov rax, [rdx+8]
  mov qword ptr [rbp-104], rax
  mov rdi, [rip + rt_caf_Eq_e3b81211eb806eeb_Core_x36_46_x36_Int]
  mov rsi, [rbp-24]
  mov rdx, rax
  call vuna_Base_x46_Container_x46_HashMap_x46_lookup_x36_s9572
  mov qword ptr [rbp-112], rax
  mov rdx, rax
  mov rax, [rdx]
  mov rbx, rax
  cmp rbx, 1
  jne .L92
  mov rdx, [rbp-112]
  mov rax, [rdx+8]
  mov qword ptr [rbp-128], rax
  mov r11, [rbp-32]
  mov r10, rax
  xor rax, rax
  cmp r11, r10
  setle al
  jmp .L93
  .L92:
  test rbx, rbx
  jne .L94
  .L92x:
  mov rax, 0
  jmp .L95
  .L94:
  lea rdi, [rip + .Llit_9]
  add rdi, 8
  mov rsi, rbx
  mov rdx, [rbp-112]
  call rt_trap_case
  .L95:
  .L93:
  jmp .L91
  .L90:
  lea rdi, [rip + .Llit_9]
  add rdi, 8
  mov rsi, r12
  mov rdx, [rbp-48]
  call rt_trap_case
  .L91:
  .L89:
  .L87:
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
  .L96:
  mov rax, [rbp-16]
  test rax, rax
  jg .L97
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
  jmp .L98
  .L97:
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-96], rax
  mov rdx, rax
  mov rax, [rdx]
  mov r13, rax
  cmp r13, 1
  jne .L99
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
  jne .L101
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
  jmp .L102
  .L101:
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
  .L102:
  jmp .L100
  .L99:
  test r13, r13
  jne .L103
  .L99x:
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
  jmp .L104
  .L103:
  lea rdi, [rip + .Llit_10]
  add rdi, 8
  mov rsi, r13
  mov rdx, [rbp-96]
  mov qword ptr [rbp-96], 0
  call rt_trap_case
  .L104:
  .L100:
  .L98:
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
  .L105:
  mov rax, [rbp-16]
  test rax, rax
  jg .L106
  mov rax, 0
  jmp .L107
  .L106:
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rbx, [rdx]
  test rbx, rbx
  jne .L108
  mov rax, 0
  jmp .L109
  .L108:
  cmp rbx, 1
  jne .L110
  .L108x:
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
  .L110:
  lea rdi, [rip + .Llit_11]
  add rdi, 8
  mov rsi, rbx
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  call rt_trap_case
  .L111:
  .L109:
  .L107:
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
  .L112:
  test r14, r14
  jg .L113
  .L112x:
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
  jmp .L114
  .L113:
  mov rax, [rbp-40]
  mov qword ptr [rbp-112], rax
  mov rdx, rax
  mov rax, [rdx]
  mov rbx, rax
  test rbx, rbx
  jne .L115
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
  je .L117
  mov rdi, [rip + rt_caf_Eq_e3b81211eb806eeb_Core_x36_46_x36_Int]
  mov rsi, [rbp-168]
  call vuna_Base_x46_Container_x46_HashMap_x46_fromList_x36_s9573
  mov qword ptr [rbp-208], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-216], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-208]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L118
  .L117:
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
  .L118:
  jmp .L116
  .L115:
  cmp rbx, 1
  jne .L119
  .L115x:
  mov rdx, [rbp-112]
  mov rax, [rdx+8]
  mov qword ptr [rbp-240], rax
  mov rdi, [rip + rt_caf_Eq_e3b81211eb806eeb_Core_x36_46_x36_Int]
  mov rsi, r13
  mov rdx, r12
  mov rcx, rax
  call vuna_Base_x46_Container_x46_HashMap_x46_insert_x36_s9574
  mov qword ptr [rbp-248], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-256], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-248]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L120
  .L119:
  lea rdi, [rip + .Llit_12]
  add rdi, 8
  mov rsi, rbx
  mov rdx, [rbp-112]
  call rt_trap_case
  .L120:
  .L116:
  .L114:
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
  .L121:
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
  .L122:
  mov rax, [rbp-16]
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 0
  jne .L123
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
  jmp .L124
  .L123:
  lea rdi, [rip + .Llit_13]
  add rdi, 8
  mov rsi, [rbp-40]
  mov rdx, [rbp-32]
  call rt_trap_case
  .L124:
  mov qword ptr [rbp-120], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-128], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-136], rax
  cmp qword ptr [rbp-136], 0
  jne .L125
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
  jmp .L126
  .L125:
  lea rdi, [rip + .Llit_13]
  add rdi, 8
  mov rsi, [rbp-136]
  mov rdx, [rbp-128]
  call rt_trap_case
  .L126:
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
  .L127:
  test rbx, rbx
  jg .L128
  .L127x:
  mov rax, 0
  jmp .L129
  .L128:
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-40], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-48], rax
  cmp qword ptr [rbp-48], 0
  jne .L130
  mov rax, 0
  jmp .L131
  .L130:
  cmp qword ptr [rbp-48], 1
  jne .L132
  .L130x:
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
  jne .L134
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
  jmp .L135
  .L134:
  lea rdi, [rip + .Llit_14]
  add rdi, 8
  mov rsi, [rbp-72]
  mov rdx, [rbp-64]
  mov qword ptr [rbp-64], 0
  call rt_trap_case
  .L135:
  mov qword ptr [rbp-152], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-160], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-168], rax
  cmp qword ptr [rbp-168], 0
  jne .L136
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
  jmp .L137
  .L136:
  lea rdi, [rip + .Llit_14]
  add rdi, 8
  mov rsi, [rbp-168]
  mov rdx, [rbp-160]
  mov qword ptr [rbp-160], 0
  call rt_trap_case
  .L137:
  mov qword ptr [rbp-248], rax
  mov rdi, [rbp-152]
  mov rsi, rax
  call rt_eq_int
  test rax, rax
  je .L138
  mov rax, 1
  jmp .L139
  .L138:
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
  jne .L140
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
  jmp .L141
  .L140:
  lea rdi, [rip + .Llit_14]
  add rdi, 8
  mov rsi, [rbp-264]
  mov rdx, [rbp-256]
  mov qword ptr [rbp-256], 0
  call rt_trap_case
  .L141:
  mov qword ptr [rbp-32], rax
  jmp .L127
  .L139:
  jmp .L133
  .L132:
  lea rdi, [rip + .Llit_14]
  add rdi, 8
  mov rsi, [rbp-48]
  mov rdx, [rbp-40]
  mov qword ptr [rbp-40], 0
  call rt_trap_case
  .L133:
  .L131:
  .L129:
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
  .L142:
  mov rdi, [rbp-16]
  mov rsi, [rbp-24]
  mov rdx, [rbp-32]
  call vuna_Base_x46_Effect_x46_Core_x46_inChain
  test rax, rax
  je .L143
  mov rax, [rbp-32]
  jmp .L144
  .L143:
  mov rax, [rbp-24]
  mov qword ptr [rbp-40], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-48], rax
  cmp qword ptr [rbp-48], 0
  jne .L145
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
  jmp .L146
  .L145:
  lea rdi, [rip + .Llit_15]
  add rdi, 8
  mov rsi, [rbp-48]
  mov rdx, [rbp-40]
  call rt_trap_case
  .L146:
  mov qword ptr [rbp-208], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-216], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-208]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  .L144:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Base_x46_Effect_x46_Core_x46_idMemo
vuna_Base_x46_Effect_x46_Core_x46_idMemo:
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 64
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-16], 0
  mov rbx, rdi
  mov qword ptr [rbp-24], rsi
  .L147:
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 1
  jne .L148
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-48], rax
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-56], rax
  mov rax, [rbp-48]
  cmp rax, rbx
  jne .L150
  mov rax, 1
  jmp .L151
  .L150:
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-24], rax
  jmp .L147
  .L151:
  jmp .L149
  .L148:
  cmp qword ptr [rbp-40], 0
  jne .L152
  .L148x:
  mov rax, 0
  jmp .L153
  .L152:
  lea rdi, [rip + .Llit_16]
  add rdi, 8
  mov rsi, [rbp-40]
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  call rt_trap_case
  .L153:
  .L149:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Base_x46_Effect_x46_Core_x46_maskPush
vuna_Base_x46_Effect_x46_Core_x46_maskPush:
  push rbp
  mov rbp, rsp
  sub rsp, 48
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .p2align 4
  .L154:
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
.globl vuna_Base_x46_Effect_x46_Core_x46_maskPop_lam156
vuna_Base_x46_Effect_x46_Core_x46_maskPop_lam156:
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-24], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov rax, rsi
  mov rsi, rax
  mov r11, rsi
  mov r10, [rbp-16]
  xor rax, rax
  cmp r11, r10
  sete al
  xor rax, 1
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Base_x46_Effect_x46_Core_x46_maskPop
vuna_Base_x46_Effect_x46_Core_x46_maskPop:
  push rbp
  mov rbp, rsp
  sub rsp, 48
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L155:
  call rt_alloc32
  mov qword ptr [rbp-32], rax
  lea rax, [rip + vuna_Base_x46_Effect_x46_Core_x46_maskPop_lam156]
  mov rdx, [rbp-32]
  mov qword ptr [rdx], rax
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-16]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-40], rdx
  mov rax, [rbp-24]
  mov qword ptr [rbp-48], rax
  mov rdi, [rbp-40]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Base_x46_Data_x46_List_x46_filter
.globl vuna_Base_x46_Effect_x46_Core_x46_findFrame
vuna_Base_x46_Effect_x46_Core_x46_findFrame:
  push rbx
  push r12
  push r13
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 496
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-496], 0
  mov qword ptr [rbp-488], 0
  mov qword ptr [rbp-480], 0
  mov qword ptr [rbp-464], 0
  mov qword ptr [rbp-456], 0
  mov qword ptr [rbp-448], 0
  mov qword ptr [rbp-440], 0
  mov qword ptr [rbp-432], 0
  mov qword ptr [rbp-424], 0
  mov qword ptr [rbp-368], 0
  mov qword ptr [rbp-360], 0
  mov qword ptr [rbp-352], 0
  mov qword ptr [rbp-344], 0
  mov qword ptr [rbp-336], 0
  mov qword ptr [rbp-328], 0
  mov qword ptr [rbp-320], 0
  mov qword ptr [rbp-312], 0
  mov qword ptr [rbp-304], 0
  mov qword ptr [rbp-280], 0
  mov qword ptr [rbp-264], 0
  mov qword ptr [rbp-256], 0
  mov qword ptr [rbp-248], 0
  mov qword ptr [rbp-240], 0
  mov qword ptr [rbp-232], 0
  mov qword ptr [rbp-224], 0
  mov qword ptr [rbp-216], 0
  mov qword ptr [rbp-200], 0
  mov qword ptr [rbp-176], 0
  mov qword ptr [rbp-160], 0
  mov qword ptr [rbp-152], 0
  mov qword ptr [rbp-144], 0
  mov qword ptr [rbp-136], 0
  mov qword ptr [rbp-128], 0
  mov qword ptr [rbp-120], 0
  mov qword ptr [rbp-112], 0
  mov qword ptr [rbp-104], 0
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-16], 0
  mov r13, rdi
  mov r12, rsi
  mov rbx, rdx
  mov qword ptr [rbp-40], rcx
  mov qword ptr [rbp-48], r8
  .L157:
  test r13, r13
  jg .L158
  .L157x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L159
  .L158:
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-56], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-64], rax
  cmp qword ptr [rbp-64], 0
  jne .L160
  lea rax, [rip + rt_zero_ctor]
  jmp .L161
  .L160:
  cmp qword ptr [rbp-64], 1
  jne .L162
  .L160x:
  mov rdx, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-72], rax
  mov qword ptr [rbp-80], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-88], rax
  cmp qword ptr [rbp-88], 0
  jne .L164
  mov rdx, [rbp-80]
  mov rax, [rdx+8]
  mov qword ptr [rbp-96], rax
  mov rax, [rdx+16]
  mov rax, [rdx+24]
  mov rax, [rdx+32]
  mov rax, [rdx+40]
  mov rax, [rdx+48]
  mov rax, [rdx+56]
  mov rax, [rdx+64]
  mov qword ptr [rbp-80], 0
  mov rax, [rdx+72]
  mov rax, [rbp-96]
  jmp .L165
  .L164:
  lea rdi, [rip + .Llit_17]
  add rdi, 8
  mov rsi, [rbp-88]
  mov rdx, [rbp-80]
  mov qword ptr [rbp-80], 0
  call rt_trap_case
  .L165:
  mov qword ptr [rbp-168], rax
  mov r11, r12
  mov rdi, rax
  mov rsi, r11
  call rt_eq_int
  test rax, rax
  je .L166
  mov rax, [rbp-72]
  mov qword ptr [rbp-184], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-192], rax
  cmp qword ptr [rbp-192], 0
  jne .L168
  mov rdx, [rbp-184]
  mov rax, [rdx+8]
  mov rax, [rdx+16]
  mov qword ptr [rbp-208], rax
  mov rax, [rdx+24]
  mov rax, [rdx+32]
  mov rax, [rdx+40]
  mov rax, [rdx+48]
  mov rax, [rdx+56]
  mov rax, [rdx+64]
  mov qword ptr [rbp-184], 0
  mov rax, [rdx+72]
  mov rax, [rbp-208]
  jmp .L169
  .L168:
  lea rdi, [rip + .Llit_17]
  add rdi, 8
  mov rsi, [rbp-192]
  mov rdx, [rbp-184]
  mov qword ptr [rbp-184], 0
  call rt_trap_case
  .L169:
  mov qword ptr [rbp-272], rax
  mov r11, rbx
  mov rdi, rax
  mov rsi, r11
  call rt_eq_int
  jmp .L167
  .L166:
  mov rax, 0
  .L167:
  test rax, rax
  je .L170
  .L167x:
  mov rax, [rbp-72]
  mov qword ptr [rbp-288], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-296], rax
  cmp qword ptr [rbp-296], 0
  jne .L172
  mov rdx, [rbp-288]
  mov rax, [rdx+8]
  mov rax, [rdx+16]
  mov rax, [rdx+24]
  mov rax, [rdx+32]
  mov rax, [rdx+40]
  mov rax, [rdx+48]
  mov rax, [rdx+56]
  mov rax, [rdx+64]
  mov qword ptr [rbp-288], 0
  mov rax, [rdx+72]
  jmp .L173
  .L172:
  lea rdi, [rip + .Llit_17]
  add rdi, 8
  mov rsi, [rbp-296]
  mov rdx, [rbp-288]
  mov qword ptr [rbp-288], 0
  call rt_trap_case
  .L173:
  mov qword ptr [rbp-376], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-384], rax
  mov rdi, [rbp-376]
  mov rsi, rax
  call vuna_Base_x46_Effect_x46_Core_x46_idMemo
  xor rax, 1
  jmp .L171
  .L170:
  mov rax, 0
  .L171:
  test rax, rax
  je .L174
  .L171x:
  mov rax, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov qword ptr [rbp-392], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-400], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-392]
  mov qword ptr [rbp-392], 0
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-400], 0
  jmp .L175
  .L174:
  sub r13, 1
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], rax
  mov rax, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov qword ptr [rbp-408], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-416], rax
  cmp qword ptr [rbp-416], 0
  jne .L176
  mov rdx, [rbp-408]
  mov rax, [rdx+8]
  mov rax, [rdx+16]
  mov rax, [rdx+24]
  mov rax, [rdx+32]
  mov rax, [rdx+40]
  mov rax, [rdx+48]
  mov rax, [rdx+56]
  mov qword ptr [rbp-472], rax
  mov rax, [rdx+64]
  mov qword ptr [rbp-408], 0
  mov rax, [rdx+72]
  mov rax, [rbp-472]
  jmp .L177
  .L176:
  lea rdi, [rip + .Llit_17]
  add rdi, 8
  mov rsi, [rbp-416]
  mov rdx, [rbp-408]
  mov qword ptr [rbp-408], 0
  call rt_trap_case
  .L177:
  mov qword ptr [rbp-48], rax
  jmp .L157
  .L175:
  jmp .L163
  .L162:
  lea rdi, [rip + .Llit_17]
  add rdi, 8
  mov rsi, [rbp-64]
  mov rdx, [rbp-56]
  mov qword ptr [rbp-56], 0
  call rt_trap_case
  .L163:
  .L161:
  .L159:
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
  .L178:
  mov rax, [rbp-16]
  test rax, rax
  jg .L179
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  jmp .L180
  .L179:
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-40], rax
  mov rdx, rax
  mov rbx, [rdx]
  test rbx, rbx
  jne .L181
  lea rax, [rip + rt_zero_ctor]
  jmp .L182
  .L181:
  cmp rbx, 1
  jne .L183
  .L181x:
  mov rdx, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-56], rax
  mov qword ptr [rbp-64], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-72], rax
  cmp qword ptr [rbp-72], 0
  jne .L185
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
  jmp .L186
  .L185:
  lea rdi, [rip + .Llit_18]
  add rdi, 8
  mov rsi, [rbp-72]
  mov rdx, [rbp-64]
  mov qword ptr [rbp-64], 0
  call rt_trap_case
  .L186:
  mov qword ptr [rbp-152], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-160], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-168], rax
  cmp qword ptr [rbp-168], 0
  jne .L187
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
  jmp .L188
  .L187:
  lea rdi, [rip + .Llit_18]
  add rdi, 8
  mov rsi, [rbp-168]
  mov rdx, [rbp-160]
  mov qword ptr [rbp-160], 0
  call rt_trap_case
  .L188:
  mov qword ptr [rbp-248], rax
  mov rdi, [rbp-152]
  mov rsi, rax
  call rt_eq_int
  test rax, rax
  je .L189
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-256], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-264], rax
  cmp qword ptr [rbp-264], 0
  jne .L191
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
  jmp .L192
  .L191:
  lea rdi, [rip + .Llit_18]
  add rdi, 8
  mov rsi, [rbp-264]
  mov rdx, [rbp-256]
  mov qword ptr [rbp-256], 0
  call rt_trap_case
  .L192:
  jmp .L190
  .L189:
  mov rax, [rbp-56]
  mov qword ptr [rbp-344], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-352], rax
  cmp qword ptr [rbp-352], 0
  jne .L193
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
  jne .L195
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
  jmp .L196
  .L195:
  lea rdi, [rip + .Llit_18]
  add rdi, 8
  mov rsi, [rbp-504]
  mov rdx, [rbp-496]
  mov qword ptr [rbp-496], 0
  call rt_trap_case
  .L196:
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
  jmp .L194
  .L193:
  lea rdi, [rip + .Llit_18]
  add rdi, 8
  mov rsi, [rbp-352]
  mov rdx, [rbp-344]
  mov qword ptr [rbp-344], 0
  call rt_trap_case
  .L194:
  .L190:
  jmp .L184
  .L183:
  lea rdi, [rip + .Llit_18]
  add rdi, 8
  mov rsi, rbx
  mov rdx, [rbp-40]
  mov qword ptr [rbp-40], 0
  call rt_trap_case
  .L184:
  .L182:
  .L180:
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
  .L197:
  test r13, r13
  jg .L198
  .L197x:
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
  jmp .L199
  .L198:
  cmp rbx, r12
  jg .L200
  .L198x:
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
  jmp .L201
  .L200:
  mov rax, [rbp-32]
  mov qword ptr [rbp-96], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-104], rax
  cmp qword ptr [rbp-104], 0
  jne .L202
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
  jmp .L203
  .L202:
  cmp qword ptr [rbp-104], 1
  jne .L204
  .L202x:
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
  jne .L206
  mov rdx, [rbp-152]
  mov qword ptr [rbp-152], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-176], rax
  mov rax, 0
  mov qword ptr [rbp-184], rax
  mov rax, [rbp-176]
  mov rax, [rax+8]
  cmp rax, 1
  jne .L208
  mov rsi, [rbp-184]
  mov rdi, [rbp-176]
  mov r11, [rdi]
  call r11
  jmp .L209
  .L208:
  sub rsp, 8
  mov rax, [rbp-184]
  push rax
  mov rdx, rsp
  mov rsi, 1
  mov rdi, [rbp-176]
  call rt_apply
  add rsp, 16
  .L209:
  jmp .L207
  .L206:
  lea rdi, [rip + .Llit_19]
  add rdi, 8
  mov rsi, [rbp-160]
  mov rdx, [rbp-152]
  mov qword ptr [rbp-152], 0
  call rt_trap_case
  .L207:
  sub r13, 1
  mov rax, [rbp-144]
  mov qword ptr [rbp-144], 0
  mov qword ptr [rbp-32], rax
  sub rbx, 1
  jmp .L197
  .L204:
  lea rdi, [rip + .Llit_19]
  add rdi, 8
  mov rsi, [rbp-104]
  mov rdx, [rbp-96]
  mov qword ptr [rbp-96], 0
  call rt_trap_case
  .L205:
  .L203:
  .L201:
  .L199:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop r13
  pop r12
  pop rbx
  ret
.globl vuna_Base_x46_Effect_x46_Core_x46_finish
vuna_Base_x46_Effect_x46_Core_x46_finish:
  push rbp
  mov rbp, rsp
  sub rsp, 352
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  mov qword ptr [rbp-40], rcx
  .L210:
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
  mov rax, [rbp-32]
  mov qword ptr [rbp-264], rax
  mov rdi, rax
  call vuna_Base_x46_Effect_x46_Core_x46_frameIdOf
  mov qword ptr [rbp-272], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-280], rax
  mov rdx, rax
  mov rax, [rdx+64]
  mov qword ptr [rbp-288], rax
  mov rdi, [rbp-272]
  mov rsi, rax
  call vuna_Base_x46_Effect_x46_Core_x46_maskPop
  mov qword ptr [rbp-296], rax
  mov rdi, 72
  call rt_alloc_fast
  mov qword ptr [rax+72], 0
  mov qword ptr [rax+80], 0
  mov qword ptr [rax+88], 0
  mov qword ptr [rax+96], 0
  mov qword ptr [rax+104], 0
  mov qword ptr [rax+112], 0
  mov qword ptr [rbp-304], rax
  mov rax, [rbp-160]
  mov rdx, [rbp-304]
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
  mov rax, [rbp-296]
  mov qword ptr [rdx+64], rax
  mov qword ptr [rbp-312], rdx
  lea rax, [rip + vuna_static_vuna_gv_Base_x46_Effect_x46_Core_x46_frameKOuter_1]
  mov qword ptr [rbp-320], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-328], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-336], rax
  mov rax, [rbp-320]
  mov rax, [rax+8]
  cmp rax, 2
  jne .L211
  mov rsi, [rbp-328]
  mov rdx, [rbp-336]
  mov rdi, [rbp-320]
  mov r11, [rdi]
  call r11
  jmp .L212
  .L211:
  mov rax, [rbp-336]
  push rax
  mov rax, [rbp-328]
  push rax
  mov rdx, rsp
  mov rsi, 2
  mov rdi, [rbp-320]
  call rt_apply
  add rsp, 16
  .L212:
  mov qword ptr [rbp-344], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-352], rax
  mov rax, [rbp-312]
  mov rdx, [rbp-352]
  mov qword ptr [rdx], rax
  mov rax, [rbp-344]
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
  sub rsp, 576
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  mov qword ptr [rbp-40], rcx
  .L213:
  mov rax, [rbp-24]
  mov qword ptr [rbp-48], rax
  mov rdx, rax
  mov rax, [rdx+8]
  mov qword ptr [rbp-56], rax
  mov rdx, rax
  mov rax, [rdx]
  mov rbx, rax
  cmp rbx, 1
  jne .L214
  mov rdx, [rbp-56]
  mov rax, [rdx+8]
  mov qword ptr [rbp-72], rax
  mov qword ptr [rbp-80], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-88], rax
  cmp qword ptr [rbp-88], 0
  jne .L216
  mov rdx, [rbp-80]
  mov rax, [rdx+8]
  mov qword ptr [rbp-96], rax
  mov rax, [rdx+16]
  mov rax, [rdx+24]
  mov rax, [rdx+32]
  mov rax, [rbp-96]
  jmp .L217
  .L216:
  lea rdi, [rip + .Llit_21]
  add rdi, 8
  mov rsi, [rbp-88]
  mov rdx, [rbp-80]
  call rt_trap_case
  .L217:
  mov qword ptr [rbp-128], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-136], rax
  mov rdi, [rbp-128]
  mov rsi, rax
  call vuna_Base_x46_Effect_x46_Core_x46_samePrompt
  test rax, rax
  je .L218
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
  jne .L220
  mov rdx, [rbp-160]
  mov rax, [rdx+8]
  mov rax, [rdx+16]
  mov rax, [rdx+24]
  mov qword ptr [rbp-192], rax
  mov rax, [rdx+32]
  mov rax, [rbp-192]
  jmp .L221
  .L220:
  lea rdi, [rip + .Llit_21]
  add rdi, 8
  mov rsi, [rbp-168]
  mov rdx, [rbp-160]
  call rt_trap_case
  .L221:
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
  jne .L222
  mov rdx, [rbp-248]
  mov rax, [rdx+8]
  mov rax, [rdx+16]
  mov rax, [rdx+24]
  mov rax, [rdx+32]
  jmp .L223
  .L222:
  lea rdi, [rip + .Llit_21]
  add rdi, 8
  mov rsi, [rbp-256]
  mov rdx, [rbp-248]
  call rt_trap_case
  .L223:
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
  mov rax, [rbp-32]
  mov qword ptr [rbp-376], rax
  mov rdi, rax
  call vuna_Base_x46_Effect_x46_Core_x46_frameIdOf
  mov qword ptr [rbp-384], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-392], rax
  mov rdx, rax
  mov rax, [rdx+64]
  mov qword ptr [rbp-400], rax
  mov rdi, [rbp-384]
  mov rsi, rax
  call vuna_Base_x46_Effect_x46_Core_x46_maskPush
  mov qword ptr [rbp-408], rax
  mov rdi, 72
  call rt_alloc_fast
  mov qword ptr [rax+72], 0
  mov qword ptr [rax+80], 0
  mov qword ptr [rax+88], 0
  mov qword ptr [rax+96], 0
  mov qword ptr [rax+104], 0
  mov qword ptr [rax+112], 0
  mov qword ptr [rbp-416], rax
  mov rax, [rbp-152]
  mov rdx, [rbp-416]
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
  mov rax, [rbp-408]
  mov qword ptr [rdx+64], rax
  mov qword ptr [rbp-424], rdx
  mov rax, [rbp-72]
  mov qword ptr [rbp-432], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-440], rax
  cmp qword ptr [rbp-440], 0
  jne .L224
  mov rdx, [rbp-432]
  mov rax, [rdx+8]
  mov rax, [rdx+16]
  mov qword ptr [rbp-456], rax
  mov rax, [rdx+24]
  mov rax, [rdx+32]
  mov rax, [rbp-456]
  jmp .L225
  .L224:
  lea rdi, [rip + .Llit_21]
  add rdi, 8
  mov rsi, [rbp-440]
  mov rdx, [rbp-432]
  call rt_trap_case
  .L225:
  mov qword ptr [rbp-480], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-488], rax
  mov rax, [rbp-480]
  mov rax, [rax+8]
  cmp rax, 1
  jne .L226
  mov rsi, [rbp-488]
  mov rdi, [rbp-480]
  mov r11, [rdi]
  call r11
  jmp .L227
  .L226:
  sub rsp, 8
  mov rax, [rbp-488]
  push rax
  mov rdx, rsp
  mov rsi, 1
  mov rdi, [rbp-480]
  call rt_apply
  add rsp, 16
  .L227:
  mov qword ptr [rbp-496], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-504], rax
  mov rax, [rbp-424]
  mov rdx, [rbp-504]
  mov qword ptr [rdx], rax
  mov rax, [rbp-496]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L219
  .L218:
  mov rax, [rbp-16]
  mov qword ptr [rbp-512], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-520], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-528], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-536], rax
  mov rdi, [rbp-512]
  mov rsi, [rbp-520]
  mov rdx, [rbp-528]
  mov rcx, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Base_x46_Effect_x46_Core_x46_finish
  .L219:
  jmp .L215
  .L214:
  test rbx, rbx
  jne .L228
  .L214x:
  mov rax, [rbp-16]
  mov qword ptr [rbp-544], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-552], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-560], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-568], rax
  mov rdi, [rbp-544]
  mov rsi, [rbp-552]
  mov rdx, [rbp-560]
  mov rcx, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Base_x46_Effect_x46_Core_x46_finish
  .L228:
  lea rdi, [rip + .Llit_21]
  add rdi, 8
  mov rsi, rbx
  mov rdx, [rbp-56]
  call rt_trap_case
  .L229:
  .L215:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Base_x46_Effect_x46_Core_x46_machineScoped_lam233
vuna_Base_x46_Effect_x46_Core_x46_machineScoped_lam233:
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
  jne .L234
  mov rsi, [rbp-40]
  mov rdi, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov r11, [rdi]
  mov rsp, rbp
  pop rbp
  jmp r11
  .L234:
  sub rsp, 8
  mov rax, [rbp-40]
  push rax
  mov rdx, rsp
  mov rsi, 1
  mov rdi, [rbp-32]
  call rt_apply
  add rsp, 16
  .L235:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Base_x46_Effect_x46_Core_x46_machineScoped_lam236
vuna_Base_x46_Effect_x46_Core_x46_machineScoped_lam236:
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
.globl vuna_Base_x46_Effect_x46_Core_x46_machineScoped_lam237
vuna_Base_x46_Effect_x46_Core_x46_machineScoped_lam237:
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
  sub rsp, 464
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  mov qword ptr [rbp-40], rcx
  .L230:
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-48], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-56], rax
  cmp qword ptr [rbp-56], 0
  jne .L231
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
  mov qword ptr [rbp-120], rax
  mov rdi, rax
  mov qword ptr [rbp-120], 0
  call vuna_Base_x46_Effect_x46_Core_x46_frameOpH
  mov qword ptr [rbp-128], rax
  call rt_alloc32
  mov qword ptr [rbp-136], rax
  lea rax, [rip + vuna_Base_x46_Effect_x46_Core_x46_machineScoped_lam233]
  mov rdx, [rbp-136]
  mov qword ptr [rdx], rax
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-64]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-136], 0
  mov qword ptr [rbp-144], rax
  lea rax, [rip + vuna_static_vuna_Base_x46_Effect_x46_Core_x46_machineScoped_lam236_1]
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
  mov qword ptr [rbp-360], rax
  mov rdx, rax
  mov qword ptr [rbp-360], 0
  mov rax, [rdx+56]
  mov qword ptr [rbp-368], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-376], rax
  mov rdi, rax
  mov qword ptr [rbp-376], 0
  call vuna_Base_x46_Effect_x46_Core_x46_frameIdOf
  mov qword ptr [rbp-384], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-392], rax
  mov rdx, rax
  mov qword ptr [rbp-392], 0
  mov rax, [rdx+64]
  mov qword ptr [rbp-400], rax
  mov rdi, [rbp-384]
  mov qword ptr [rbp-384], 0
  mov rsi, rax
  mov qword ptr [rbp-400], 0
  call vuna_Base_x46_Effect_x46_Core_x46_maskPop
  mov qword ptr [rbp-408], rax
  mov rdi, 72
  call rt_alloc_fast
  mov qword ptr [rax+72], 0
  mov qword ptr [rax+80], 0
  mov qword ptr [rax+88], 0
  mov qword ptr [rax+96], 0
  mov qword ptr [rax+104], 0
  mov qword ptr [rax+112], 0
  mov qword ptr [rbp-416], rax
  mov rax, [rbp-248]
  mov qword ptr [rbp-248], 0
  mov rdx, [rbp-416]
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
  mov rax, [rbp-408]
  mov qword ptr [rbp-408], 0
  mov qword ptr [rdx+64], rax
  mov rax, rdx
  mov qword ptr [rbp-416], 0
  mov qword ptr [rbp-424], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-432], rax
  mov rax, 0
  mov qword ptr [rbp-440], rax
  call rt_alloc32
  mov qword ptr [rbp-448], rax
  lea rax, [rip + vuna_Base_x46_Effect_x46_Core_x46_machineScoped_lam237]
  mov rdx, [rbp-448]
  mov qword ptr [rdx], rax
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-216]
  mov qword ptr [rbp-216], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-448], 0
  mov qword ptr [rbp-456], rax
  mov rax, [rbp-432]
  mov rax, [rax+8]
  cmp rax, 2
  jne .L238
  mov rsi, [rbp-440]
  mov rdx, [rbp-456]
  mov qword ptr [rbp-456], 0
  mov rdi, [rbp-432]
  mov qword ptr [rbp-432], 0
  mov r11, [rdi]
  call r11
  jmp .L239
  .L238:
  mov rax, [rbp-456]
  push rax
  mov rax, [rbp-440]
  push rax
  mov rdx, rsp
  mov rsi, 2
  mov rdi, [rbp-432]
  call rt_apply
  add rsp, 16
  .L239:
  mov qword ptr [rbp-464], rax
  mov rdi, [rbp-224]
  mov rsi, [rbp-424]
  mov qword ptr [rbp-424], 0
  mov rdx, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Base_x46_Effect_x46_Core_x46_runGo
  .L231:
  lea rdi, [rip + .Llit_22]
  add rdi, 8
  mov rsi, [rbp-56]
  mov rdx, [rbp-48]
  mov qword ptr [rbp-48], 0
  call rt_trap_case
  .L232:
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
  .L240:
  test rbx, rbx
  jg .L241
  .L240x:
  lea rax, [rip + .Llit_24]
  mov qword ptr [rbp-40], rax
  mov rdi, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp rt_prim_fail
  .L241:
  mov rax, [rbp-32]
  mov qword ptr [rbp-48], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-56], rax
  cmp qword ptr [rbp-56], 0
  jne .L243
  mov rdx, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rax, [rdx+8]
  jmp .L244
  .L243:
  cmp qword ptr [rbp-56], 7
  jne .L245
  .L243x:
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
  jmp .L240
  .L245:
  cmp qword ptr [rbp-56], 1
  jne .L247
  .L245x:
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
  jmp .L240
  .L247:
  cmp qword ptr [rbp-56], 2
  jne .L249
  .L247x:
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
  jmp .L240
  .L249:
  cmp qword ptr [rbp-56], 3
  jne .L251
  .L249x:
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
  jmp .L240
  .L251:
  cmp qword ptr [rbp-56], 4
  jne .L253
  .L251x:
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
  jmp .L240
  .L253:
  cmp qword ptr [rbp-56], 5
  jne .L255
  .L253x:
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
  jmp .L240
  .L255:
  cmp qword ptr [rbp-56], 6
  jne .L257
  .L255x:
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
  jmp .L240
  .L257:
  cmp qword ptr [rbp-56], 8
  jne .L259
  .L257x:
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
  jmp .L240
  .L259:
  cmp qword ptr [rbp-56], 9
  jne .L261
  .L259x:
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
  jmp .L240
  .L261:
  cmp qword ptr [rbp-56], 10
  jne .L263
  .L261x:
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
  jmp .L240
  .L263:
  lea rdi, [rip + .Llit_23]
  add rdi, 8
  mov rsi, [rbp-56]
  mov rdx, [rbp-48]
  mov qword ptr [rbp-48], 0
  call rt_trap_case
  .L264:
  .L262:
  .L260:
  .L258:
  .L256:
  .L254:
  .L252:
  .L250:
  .L248:
  .L246:
  .L244:
  .L242:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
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
.globl vuna_Base_x46_Effect_x46_Core_x46_step_lam287
vuna_Base_x46_Effect_x46_Core_x46_step_lam287:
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
.globl vuna_Base_x46_Effect_x46_Core_x46_step_lam312
vuna_Base_x46_Effect_x46_Core_x46_step_lam312:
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
.globl vuna_Base_x46_Effect_x46_Core_x46_step_lam313
vuna_Base_x46_Effect_x46_Core_x46_step_lam313:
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
.globl vuna_Base_x46_Effect_x46_Core_x46_step_lam314
vuna_Base_x46_Effect_x46_Core_x46_step_lam314:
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
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-56], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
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
  sub rsp, 3872
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-3872], 0
  mov qword ptr [rbp-3784], 0
  mov qword ptr [rbp-3264], 0
  mov qword ptr [rbp-3216], 0
  mov qword ptr [rbp-3160], 0
  mov qword ptr [rbp-3112], 0
  mov qword ptr [rbp-3104], 0
  mov qword ptr [rbp-3096], 0
  mov qword ptr [rbp-3088], 0
  mov qword ptr [rbp-3080], 0
  mov qword ptr [rbp-3072], 0
  mov qword ptr [rbp-3056], 0
  mov qword ptr [rbp-3048], 0
  mov qword ptr [rbp-2904], 0
  mov qword ptr [rbp-2896], 0
  mov qword ptr [rbp-2888], 0
  mov qword ptr [rbp-2880], 0
  mov qword ptr [rbp-2872], 0
  mov qword ptr [rbp-2864], 0
  mov qword ptr [rbp-2856], 0
  mov qword ptr [rbp-2848], 0
  mov qword ptr [rbp-2840], 0
  mov qword ptr [rbp-2712], 0
  mov qword ptr [rbp-2552], 0
  mov qword ptr [rbp-2440], 0
  mov qword ptr [rbp-2432], 0
  mov qword ptr [rbp-2424], 0
  mov qword ptr [rbp-2416], 0
  mov qword ptr [rbp-2408], 0
  mov qword ptr [rbp-2400], 0
  mov qword ptr [rbp-2392], 0
  mov qword ptr [rbp-2384], 0
  mov qword ptr [rbp-2376], 0
  mov qword ptr [rbp-2248], 0
  mov qword ptr [rbp-2144], 0
  mov qword ptr [rbp-2120], 0
  mov qword ptr [rbp-2104], 0
  mov qword ptr [rbp-2088], 0
  mov qword ptr [rbp-1976], 0
  mov qword ptr [rbp-1968], 0
  mov qword ptr [rbp-1960], 0
  mov qword ptr [rbp-1952], 0
  mov qword ptr [rbp-1944], 0
  mov qword ptr [rbp-1928], 0
  mov qword ptr [rbp-1920], 0
  mov qword ptr [rbp-1912], 0
  mov qword ptr [rbp-1832], 0
  mov qword ptr [rbp-1824], 0
  mov qword ptr [rbp-1816], 0
  mov qword ptr [rbp-1808], 0
  mov qword ptr [rbp-1800], 0
  mov qword ptr [rbp-1792], 0
  mov qword ptr [rbp-1784], 0
  mov qword ptr [rbp-1776], 0
  mov qword ptr [rbp-1768], 0
  mov qword ptr [rbp-1568], 0
  mov qword ptr [rbp-1560], 0
  mov qword ptr [rbp-1512], 0
  mov qword ptr [rbp-1504], 0
  mov qword ptr [rbp-1456], 0
  mov qword ptr [rbp-1200], 0
  mov qword ptr [rbp-1192], 0
  mov qword ptr [rbp-1184], 0
  mov qword ptr [rbp-1176], 0
  mov qword ptr [rbp-1168], 0
  mov qword ptr [rbp-1160], 0
  mov qword ptr [rbp-1152], 0
  mov qword ptr [rbp-1144], 0
  mov qword ptr [rbp-1136], 0
  mov qword ptr [rbp-872], 0
  mov qword ptr [rbp-864], 0
  mov qword ptr [rbp-856], 0
  mov qword ptr [rbp-848], 0
  mov qword ptr [rbp-840], 0
  mov qword ptr [rbp-824], 0
  mov qword ptr [rbp-816], 0
  mov qword ptr [rbp-808], 0
  mov qword ptr [rbp-776], 0
  mov qword ptr [rbp-768], 0
  mov qword ptr [rbp-760], 0
  mov qword ptr [rbp-752], 0
  mov qword ptr [rbp-744], 0
  mov qword ptr [rbp-736], 0
  mov qword ptr [rbp-720], 0
  mov qword ptr [rbp-712], 0
  mov qword ptr [rbp-680], 0
  mov qword ptr [rbp-672], 0
  mov qword ptr [rbp-664], 0
  mov qword ptr [rbp-656], 0
  mov qword ptr [rbp-648], 0
  mov qword ptr [rbp-640], 0
  mov qword ptr [rbp-632], 0
  mov qword ptr [rbp-616], 0
  mov qword ptr [rbp-584], 0
  mov qword ptr [rbp-576], 0
  mov qword ptr [rbp-568], 0
  mov qword ptr [rbp-560], 0
  mov qword ptr [rbp-552], 0
  mov qword ptr [rbp-544], 0
  mov qword ptr [rbp-536], 0
  mov qword ptr [rbp-528], 0
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-16], 0
  mov r12, rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  .L265:
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-40], rax
  mov rdx, rax
  mov rax, [rdx]
  mov rbx, rax
  cmp rbx, 3
  jne .L266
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
  mov qword ptr [rbp-352], rax
  mov rdx, rax
  mov qword ptr [rbp-352], 0
  mov rax, [rdx+56]
  mov qword ptr [rbp-360], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-368], rax
  mov rdx, rax
  mov qword ptr [rbp-368], 0
  mov rax, [rdx+64]
  mov qword ptr [rbp-376], rax
  mov rdi, 72
  call rt_alloc_fast
  mov qword ptr [rax+72], 0
  mov qword ptr [rax+80], 0
  mov qword ptr [rax+88], 0
  mov qword ptr [rax+96], 0
  mov qword ptr [rax+104], 0
  mov qword ptr [rax+112], 0
  mov qword ptr [rbp-384], rax
  mov rax, [rbp-232]
  mov qword ptr [rbp-232], 0
  mov rdx, [rbp-384]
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
  mov rax, [rbp-376]
  mov qword ptr [rbp-376], 0
  mov qword ptr [rdx+64], rax
  mov rax, rdx
  mov qword ptr [rbp-384], 0
  mov qword ptr [rbp-392], rax
  mov rax, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov qword ptr [rbp-400], rax
  mov rax, 0
  mov qword ptr [rbp-408], rax
  call rt_alloc32
  mov qword ptr [rbp-416], rax
  lea rax, [rip + vuna_Base_x46_Effect_x46_Core_x46_step_lam268]
  mov rdx, [rbp-416]
  mov qword ptr [rdx], rax
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-208]
  mov qword ptr [rbp-208], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-416], 0
  mov qword ptr [rbp-424], rax
  mov rax, [rbp-400]
  mov rax, [rax+8]
  cmp rax, 2
  jne .L269
  mov rsi, [rbp-408]
  mov qword ptr [rbp-408], 0
  mov rdx, [rbp-424]
  mov qword ptr [rbp-424], 0
  mov rdi, [rbp-400]
  mov qword ptr [rbp-400], 0
  mov r11, [rdi]
  call r11
  jmp .L270
  .L269:
  mov rax, [rbp-424]
  push rax
  mov rax, [rbp-408]
  push rax
  mov rdx, rsp
  mov rsi, 2
  mov rdi, [rbp-400]
  call rt_apply
  add rsp, 16
  .L270:
  mov qword ptr [rbp-432], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-440], rax
  mov rax, [rbp-392]
  mov qword ptr [rbp-392], 0
  mov rdx, [rbp-440]
  mov qword ptr [rdx], rax
  mov rax, [rbp-432]
  mov qword ptr [rbp-432], 0
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-440], 0
  jmp .L267
  .L266:
  cmp rbx, 4
  jne .L271
  .L266x:
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov qword ptr [rbp-448], rax
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-456], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-464], rax
  mov rdx, rax
  mov qword ptr [rbp-464], 0
  mov rax, [rdx]
  mov qword ptr [rbp-472], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-480], rax
  cmp qword ptr [rbp-480], 0
  jne .L273
  lea rax, [rip + .Llit_26]
  mov qword ptr [rbp-488], rax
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
  cmp qword ptr [rbp-480], 1
  jne .L275
  .L273x:
  mov rdx, [rbp-472]
  mov qword ptr [rbp-472], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-496], rax
  mov qword ptr [rbp-504], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-512], rax
  cmp qword ptr [rbp-512], 0
  jne .L277
  mov rdx, [rbp-504]
  mov rax, [rdx+8]
  mov qword ptr [rbp-520], rax
  mov rax, [rdx+16]
  mov rax, [rdx+24]
  mov rax, [rdx+32]
  mov rax, [rdx+40]
  mov rax, [rdx+48]
  mov rax, [rdx+56]
  mov rax, [rdx+64]
  mov qword ptr [rbp-504], 0
  mov rax, [rdx+72]
  mov rax, [rbp-520]
  jmp .L278
  .L277:
  lea rdi, [rip + .Llit_25]
  add rdi, 8
  mov rsi, [rbp-512]
  mov rdx, [rbp-504]
  mov qword ptr [rbp-504], 0
  call rt_trap_case
  .L278:
  mov qword ptr [rbp-592], rax
  mov rax, [rbp-496]
  mov qword ptr [rbp-600], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-608], rax
  cmp qword ptr [rbp-608], 0
  jne .L279
  mov rdx, [rbp-600]
  mov rax, [rdx+8]
  mov rax, [rdx+16]
  mov qword ptr [rbp-624], rax
  mov rax, [rdx+24]
  mov rax, [rdx+32]
  mov rax, [rdx+40]
  mov rax, [rdx+48]
  mov rax, [rdx+56]
  mov rax, [rdx+64]
  mov qword ptr [rbp-600], 0
  mov rax, [rdx+72]
  mov rax, [rbp-624]
  jmp .L280
  .L279:
  lea rdi, [rip + .Llit_25]
  add rdi, 8
  mov rsi, [rbp-608]
  mov rdx, [rbp-600]
  mov qword ptr [rbp-600], 0
  call rt_trap_case
  .L280:
  mov qword ptr [rbp-688], rax
  mov rax, [rbp-496]
  mov qword ptr [rbp-696], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-704], rax
  cmp qword ptr [rbp-704], 0
  jne .L281
  mov rdx, [rbp-696]
  mov rax, [rdx+8]
  mov rax, [rdx+16]
  mov rax, [rdx+24]
  mov qword ptr [rbp-728], rax
  mov rax, [rdx+32]
  mov rax, [rdx+40]
  mov rax, [rdx+48]
  mov rax, [rdx+56]
  mov rax, [rdx+64]
  mov qword ptr [rbp-696], 0
  mov rax, [rdx+72]
  mov rax, [rbp-728]
  mov qword ptr [rbp-728], 0
  jmp .L282
  .L281:
  lea rdi, [rip + .Llit_25]
  add rdi, 8
  mov rsi, [rbp-704]
  mov rdx, [rbp-696]
  mov qword ptr [rbp-696], 0
  call rt_trap_case
  .L282:
  mov qword ptr [rbp-784], rax
  mov rax, [rbp-496]
  mov qword ptr [rbp-792], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-800], rax
  cmp qword ptr [rbp-800], 0
  jne .L283
  mov rdx, [rbp-792]
  mov rax, [rdx+8]
  mov rax, [rdx+16]
  mov rax, [rdx+24]
  mov rax, [rdx+32]
  mov qword ptr [rbp-832], rax
  mov rax, [rdx+40]
  mov rax, [rdx+48]
  mov rax, [rdx+56]
  mov rax, [rdx+64]
  mov qword ptr [rbp-792], 0
  mov rax, [rdx+72]
  mov rax, [rbp-832]
  mov qword ptr [rbp-832], 0
  jmp .L284
  .L283:
  lea rdi, [rip + .Llit_25]
  add rdi, 8
  mov rsi, [rbp-800]
  mov rdx, [rbp-792]
  mov qword ptr [rbp-792], 0
  call rt_trap_case
  .L284:
  mov qword ptr [rbp-880], rax
  mov rax, [rbp-448]
  mov qword ptr [rbp-888], rax
  mov rax, [rbp-456]
  mov qword ptr [rbp-456], 0
  mov qword ptr [rbp-896], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-904], rax
  mov rdx, rax
  mov qword ptr [rbp-904], 0
  mov rax, [rdx]
  mov qword ptr [rbp-912], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-920], rax
  mov rdx, rax
  mov qword ptr [rbp-920], 0
  mov rax, [rdx+56]
  mov qword ptr [rbp-928], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-936], rax
  mov rdx, rax
  mov qword ptr [rbp-936], 0
  mov rax, [rdx+24]
  mov qword ptr [rbp-944], rax
  mov rdi, 80
  call rt_alloc_fast
  mov qword ptr [rax+80], 0
  mov qword ptr [rax+88], 0
  mov qword ptr [rax+96], 0
  mov qword ptr [rax+104], 0
  mov qword ptr [rax+112], 0
  mov qword ptr [rbp-952], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-592]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-688]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-784]
  mov qword ptr [rbp-784], 0
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-880]
  mov qword ptr [rbp-880], 0
  mov qword ptr [rdx+32], rax
  mov rax, [rbp-888]
  mov qword ptr [rbp-888], 0
  mov qword ptr [rdx+40], rax
  mov rax, [rbp-896]
  mov qword ptr [rbp-896], 0
  mov qword ptr [rdx+48], rax
  mov rax, [rbp-912]
  mov qword ptr [rbp-912], 0
  mov qword ptr [rdx+56], rax
  mov rax, [rbp-928]
  mov qword ptr [rdx+64], rax
  mov rax, [rbp-944]
  mov qword ptr [rdx+72], rax
  mov rax, rdx
  mov qword ptr [rbp-952], 0
  mov qword ptr [rbp-960], rax
  mov qword ptr [rbp-968], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-976], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-968]
  mov qword ptr [rbp-968], 0
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-976], 0
  mov qword ptr [rbp-984], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-992], rax
  mov rdx, rax
  mov qword ptr [rbp-992], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-1000], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-1008], rax
  mov rdx, rax
  mov qword ptr [rbp-1008], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-1016], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-1024], rax
  mov rdx, rax
  mov qword ptr [rbp-1024], 0
  mov rax, [rdx+24]
  mov qword ptr [rbp-1032], rax
  mov rax, 1
  mov qword ptr [rbp-1040], rax
  mov rdi, [rbp-1032]
  mov rsi, rax
  call rt_add
  mov qword ptr [rbp-1048], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-1056], rax
  mov rdx, rax
  mov qword ptr [rbp-1056], 0
  mov rax, [rdx+32]
  mov qword ptr [rbp-1064], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-1072], rax
  mov rdx, rax
  mov qword ptr [rbp-1072], 0
  mov rax, [rdx+40]
  mov qword ptr [rbp-1080], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-1088], rax
  mov rdx, rax
  mov qword ptr [rbp-1088], 0
  mov rax, [rdx+48]
  mov qword ptr [rbp-1096], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-1104], rax
  mov rdx, rax
  mov qword ptr [rbp-1104], 0
  mov rax, [rdx+56]
  mov qword ptr [rbp-1112], rax
  mov rax, [rbp-496]
  mov qword ptr [rbp-496], 0
  mov qword ptr [rbp-1120], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-1128], rax
  cmp qword ptr [rbp-1128], 0
  jne .L285
  mov rdx, [rbp-1120]
  mov rax, [rdx+8]
  mov rax, [rdx+16]
  mov rax, [rdx+24]
  mov rax, [rdx+32]
  mov rax, [rdx+40]
  mov rax, [rdx+48]
  mov rax, [rdx+56]
  mov rax, [rdx+64]
  mov qword ptr [rbp-1120], 0
  mov rax, [rdx+72]
  jmp .L286
  .L285:
  lea rdi, [rip + .Llit_25]
  add rdi, 8
  mov rsi, [rbp-1128]
  mov rdx, [rbp-1120]
  mov qword ptr [rbp-1120], 0
  call rt_trap_case
  .L286:
  mov qword ptr [rbp-1208], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-1216], rax
  mov rdx, rax
  mov qword ptr [rbp-1216], 0
  mov rax, [rdx+64]
  mov qword ptr [rbp-1224], rax
  mov rdi, [rbp-1208]
  mov rsi, rax
  mov qword ptr [rbp-1224], 0
  call vuna_Base_x46_Effect_x46_Core_x46_maskPop
  mov qword ptr [rbp-1232], rax
  mov rdi, 72
  call rt_alloc_fast
  mov qword ptr [rax+72], 0
  mov qword ptr [rax+80], 0
  mov qword ptr [rax+88], 0
  mov qword ptr [rax+96], 0
  mov qword ptr [rax+104], 0
  mov qword ptr [rax+112], 0
  mov qword ptr [rbp-1240], rax
  mov rax, [rbp-984]
  mov qword ptr [rbp-984], 0
  mov rdx, [rbp-1240]
  mov qword ptr [rdx], rax
  mov rax, [rbp-1000]
  mov qword ptr [rbp-1000], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1016]
  mov qword ptr [rbp-1016], 0
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-1048]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-1064]
  mov qword ptr [rbp-1064], 0
  mov qword ptr [rdx+32], rax
  mov rax, [rbp-1080]
  mov qword ptr [rdx+40], rax
  mov rax, [rbp-1096]
  mov qword ptr [rbp-1096], 0
  mov qword ptr [rdx+48], rax
  mov rax, [rbp-1112]
  mov qword ptr [rdx+56], rax
  mov rax, [rbp-1232]
  mov qword ptr [rbp-1232], 0
  mov qword ptr [rdx+64], rax
  mov rax, rdx
  mov qword ptr [rbp-1240], 0
  mov qword ptr [rbp-1248], rax
  mov rax, [rbp-448]
  mov qword ptr [rbp-448], 0
  mov qword ptr [rbp-1256], rax
  mov rax, 0
  mov qword ptr [rbp-1264], rax
  call rt_alloc32
  mov qword ptr [rbp-1272], rax
  lea rax, [rip + vuna_Base_x46_Effect_x46_Core_x46_step_lam287]
  mov rdx, [rbp-1272]
  mov qword ptr [rdx], rax
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-960]
  mov qword ptr [rbp-960], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-1272], 0
  mov qword ptr [rbp-1280], rax
  mov rax, [rbp-1256]
  mov rax, [rax+8]
  cmp rax, 2
  jne .L288
  mov rsi, [rbp-1264]
  mov qword ptr [rbp-1264], 0
  mov rdx, [rbp-1280]
  mov qword ptr [rbp-1280], 0
  mov rdi, [rbp-1256]
  mov qword ptr [rbp-1256], 0
  mov r11, [rdi]
  call r11
  jmp .L289
  .L288:
  mov rax, [rbp-1280]
  push rax
  mov rax, [rbp-1264]
  push rax
  mov rdx, rsp
  mov rsi, 2
  mov rdi, [rbp-1256]
  call rt_apply
  add rsp, 16
  .L289:
  mov qword ptr [rbp-1288], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1296], rax
  mov rax, [rbp-1248]
  mov qword ptr [rbp-1248], 0
  mov rdx, [rbp-1296]
  mov qword ptr [rdx], rax
  mov rax, [rbp-1288]
  mov qword ptr [rbp-1288], 0
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-1296], 0
  jmp .L276
  .L275:
  lea rdi, [rip + .Llit_25]
  add rdi, 8
  mov rsi, [rbp-480]
  mov rdx, [rbp-472]
  mov qword ptr [rbp-472], 0
  call rt_trap_case
  .L276:
  .L274:
  jmp .L272
  .L271:
  cmp rbx, 2
  jne .L290
  .L271x:
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov qword ptr [rbp-1304], rax
  mov rax, [rdx+16]
  mov qword ptr [rbp-1312], rax
  mov rax, [rdx+24]
  mov qword ptr [rbp-1320], rax
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+32]
  mov qword ptr [rbp-1328], rax
  mov rax, r12
  sub rax, 1
  mov qword ptr [rbp-1336], rax
  mov rax, [rbp-1304]
  mov qword ptr [rbp-1344], rax
  mov rax, [rbp-1312]
  mov qword ptr [rbp-1352], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-1360], rax
  mov rdx, rax
  mov qword ptr [rbp-1360], 0
  mov rax, [rdx+64]
  mov qword ptr [rbp-1368], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-1376], rax
  mov rdx, rax
  mov qword ptr [rbp-1376], 0
  mov rax, [rdx]
  mov qword ptr [rbp-1384], rax
  mov rdi, [rbp-1336]
  mov rsi, [rbp-1344]
  mov rdx, [rbp-1352]
  mov rcx, [rbp-1368]
  mov qword ptr [rbp-1368], 0
  mov r8, rax
  mov qword ptr [rbp-1384], 0
  call vuna_Base_x46_Effect_x46_Core_x46_findFrame
  mov qword ptr [rbp-1392], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-1400], rax
  cmp qword ptr [rbp-1400], 0
  jne .L292
  lea rax, [rip + .Llit_27]
  mov qword ptr [rbp-1408], rax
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
  .L292:
  cmp qword ptr [rbp-1400], 1
  jne .L294
  .L292x:
  mov rdx, [rbp-1392]
  mov qword ptr [rbp-1392], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-1416], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-1424], rax
  mov rdx, rax
  mov qword ptr [rbp-1424], 0
  mov rax, [rdx+32]
  mov qword ptr [rbp-1432], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-1440], rax
  cmp qword ptr [rbp-1440], 1
  jne .L296
  mov rdx, [rbp-1432]
  mov rax, [rdx+8]
  mov qword ptr [rbp-1448], rax
  mov qword ptr [rbp-1432], 0
  mov rax, [rdx+16]
  mov rax, [rbp-1448]
  mov qword ptr [rbp-1448], 0
  jmp .L297
  .L296:
  cmp qword ptr [rbp-1440], 0
  jne .L298
  .L296x:
  mov rax, [rbp-24]
  mov qword ptr [rbp-1464], rax
  mov rdx, rax
  mov qword ptr [rbp-1464], 0
  mov rax, [rdx+24]
  jmp .L299
  .L298:
  lea rdi, [rip + .Llit_25]
  add rdi, 8
  mov rsi, [rbp-1440]
  mov rdx, [rbp-1432]
  mov qword ptr [rbp-1432], 0
  call rt_trap_case
  .L299:
  .L297:
  mov qword ptr [rbp-1472], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-1480], rax
  mov rdx, rax
  mov qword ptr [rbp-1480], 0
  mov rax, [rdx+32]
  mov qword ptr [rbp-1488], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-1496], rax
  cmp qword ptr [rbp-1496], 1
  jne .L300
  mov rdx, [rbp-1488]
  mov rax, [rdx+8]
  mov qword ptr [rbp-1488], 0
  mov rax, [rdx+16]
  jmp .L301
  .L300:
  cmp qword ptr [rbp-1496], 0
  jne .L302
  .L300x:
  mov rax, [rbp-24]
  mov qword ptr [rbp-1520], rax
  mov rdx, rax
  mov qword ptr [rbp-1520], 0
  mov rax, [rdx+32]
  jmp .L303
  .L302:
  lea rdi, [rip + .Llit_25]
  add rdi, 8
  mov rsi, [rbp-1496]
  mov rdx, [rbp-1488]
  mov qword ptr [rbp-1488], 0
  call rt_trap_case
  .L303:
  .L301:
  mov qword ptr [rbp-1528], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-1536], rax
  mov rdx, rax
  mov qword ptr [rbp-1536], 0
  mov rax, [rdx+32]
  mov qword ptr [rbp-1544], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-1552], rax
  cmp qword ptr [rbp-1552], 1
  jne .L304
  mov rdx, [rbp-1544]
  mov rax, [rdx+8]
  mov qword ptr [rbp-1544], 0
  mov rax, [rdx+16]
  mov rax, [rbp-24]
  mov qword ptr [rbp-1576], rax
  mov rdx, rax
  mov qword ptr [rbp-1576], 0
  mov rax, [rdx+24]
  jmp .L305
  .L304:
  cmp qword ptr [rbp-1552], 0
  jne .L306
  .L304x:
  mov rax, [rbp-24]
  mov qword ptr [rbp-1584], rax
  mov rdx, rax
  mov qword ptr [rbp-1584], 0
  mov rax, [rdx+24]
  mov qword ptr [rbp-1592], rax
  mov rax, 1
  mov qword ptr [rbp-1600], rax
  mov rdi, [rbp-1592]
  mov rsi, rax
  call rt_add
  jmp .L307
  .L306:
  lea rdi, [rip + .Llit_25]
  add rdi, 8
  mov rsi, [rbp-1552]
  mov rdx, [rbp-1544]
  mov qword ptr [rbp-1544], 0
  call rt_trap_case
  .L307:
  .L305:
  mov qword ptr [rbp-1608], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-1616], rax
  mov rdx, rax
  mov qword ptr [rbp-1616], 0
  mov rax, [rdx+40]
  mov qword ptr [rbp-1624], rax
  mov rax, 1
  mov qword ptr [rbp-1632], rax
  mov rdi, [rbp-1624]
  mov rsi, rax
  call rt_add
  mov qword ptr [rbp-1640], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-1648], rax
  mov rdx, rax
  mov qword ptr [rbp-1648], 0
  mov rax, [rdx]
  mov qword ptr [rbp-1656], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-1664], rax
  mov rdx, rax
  mov qword ptr [rbp-1664], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-1672], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-1680], rax
  mov rdx, rax
  mov qword ptr [rbp-1680], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-1688], rax
  mov rax, [rbp-1608]
  mov qword ptr [rbp-1696], rax
  mov rax, [rbp-1528]
  mov qword ptr [rbp-1528], 0
  mov qword ptr [rbp-1704], rax
  mov rax, [rbp-1640]
  mov qword ptr [rbp-1712], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-1720], rax
  mov rdx, rax
  mov qword ptr [rbp-1720], 0
  mov rax, [rdx+48]
  mov qword ptr [rbp-1728], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-1736], rax
  mov rdx, rax
  mov qword ptr [rbp-1736], 0
  mov rax, [rdx+56]
  mov qword ptr [rbp-1744], rax
  mov rax, [rbp-1416]
  mov qword ptr [rbp-1752], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-1760], rax
  cmp qword ptr [rbp-1760], 0
  jne .L308
  mov rdx, [rbp-1752]
  mov rax, [rdx+8]
  mov rax, [rdx+16]
  mov rax, [rdx+24]
  mov rax, [rdx+32]
  mov rax, [rdx+40]
  mov rax, [rdx+48]
  mov rax, [rdx+56]
  mov rax, [rdx+64]
  mov qword ptr [rbp-1752], 0
  mov rax, [rdx+72]
  jmp .L309
  .L308:
  lea rdi, [rip + .Llit_25]
  add rdi, 8
  mov rsi, [rbp-1760]
  mov rdx, [rbp-1752]
  mov qword ptr [rbp-1752], 0
  call rt_trap_case
  .L309:
  mov qword ptr [rbp-1840], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-1848], rax
  mov rdx, rax
  mov qword ptr [rbp-1848], 0
  mov rax, [rdx+64]
  mov qword ptr [rbp-1856], rax
  mov rdi, [rbp-1840]
  mov rsi, rax
  mov qword ptr [rbp-1856], 0
  call vuna_Base_x46_Effect_x46_Core_x46_maskPush
  mov qword ptr [rbp-1864], rax
  mov rdi, 72
  call rt_alloc_fast
  mov qword ptr [rax+72], 0
  mov qword ptr [rax+80], 0
  mov qword ptr [rax+88], 0
  mov qword ptr [rax+96], 0
  mov qword ptr [rax+104], 0
  mov qword ptr [rax+112], 0
  mov qword ptr [rbp-1872], rax
  mov rax, [rbp-1656]
  mov qword ptr [rbp-1656], 0
  mov rdx, [rbp-1872]
  mov qword ptr [rdx], rax
  mov rax, [rbp-1672]
  mov qword ptr [rbp-1672], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1688]
  mov qword ptr [rbp-1688], 0
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-1696]
  mov qword ptr [rbp-1696], 0
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-1704]
  mov qword ptr [rbp-1704], 0
  mov qword ptr [rdx+32], rax
  mov rax, [rbp-1712]
  mov qword ptr [rbp-1712], 0
  mov qword ptr [rdx+40], rax
  mov rax, [rbp-1728]
  mov qword ptr [rbp-1728], 0
  mov qword ptr [rdx+48], rax
  mov rax, [rbp-1744]
  mov qword ptr [rdx+56], rax
  mov rax, [rbp-1864]
  mov qword ptr [rbp-1864], 0
  mov qword ptr [rdx+64], rax
  mov rax, rdx
  mov qword ptr [rbp-1872], 0
  mov qword ptr [rbp-1880], rax
  mov qword ptr [rbp-1888], rax
  mov rax, [rbp-1416]
  mov qword ptr [rbp-1896], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-1904], rax
  cmp qword ptr [rbp-1904], 0
  jne .L310
  mov rdx, [rbp-1896]
  mov rax, [rdx+8]
  mov rax, [rdx+16]
  mov rax, [rdx+24]
  mov rax, [rdx+32]
  mov qword ptr [rbp-1936], rax
  mov rax, [rdx+40]
  mov rax, [rdx+48]
  mov rax, [rdx+56]
  mov rax, [rdx+64]
  mov qword ptr [rbp-1896], 0
  mov rax, [rdx+72]
  mov rax, [rbp-1936]
  mov qword ptr [rbp-1936], 0
  jmp .L311
  .L310:
  lea rdi, [rip + .Llit_25]
  add rdi, 8
  mov rsi, [rbp-1904]
  mov rdx, [rbp-1896]
  mov qword ptr [rbp-1896], 0
  call rt_trap_case
  .L311:
  mov qword ptr [rbp-1984], rax
  mov rax, [rbp-1320]
  mov qword ptr [rbp-1320], 0
  mov qword ptr [rbp-1992], rax
  mov rdi, 56
  call rt_alloc_fast
  mov qword ptr [rbp-2000], rax
  lea rax, [rip + vuna_Base_x46_Effect_x46_Core_x46_step_lam312]
  mov rdx, [rbp-2000]
  mov qword ptr [rdx], rax
  mov qword ptr [rdx+8], 2
  mov rax, [rbp-1328]
  mov qword ptr [rbp-1328], 0
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-1416]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-1472]
  mov qword ptr [rbp-1472], 0
  mov qword ptr [rdx+32], rax
  mov rax, [rbp-1640]
  mov qword ptr [rdx+40], rax
  mov rax, [rbp-1880]
  mov qword ptr [rdx+48], rax
  mov rax, rdx
  mov qword ptr [rbp-2000], 0
  mov qword ptr [rbp-2008], rax
  call rt_alloc32
  mov qword ptr [rbp-2016], rax
  lea rax, [rip + vuna_Base_x46_Effect_x46_Core_x46_step_lam313]
  mov rdx, [rbp-2016]
  mov qword ptr [rdx], rax
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-1416]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-2016], 0
  mov qword ptr [rbp-2024], rax
  mov rdi, 40
  call rt_alloc_fast
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-2032], rax
  lea rax, [rip + vuna_Base_x46_Effect_x46_Core_x46_step_lam314]
  mov rdx, [rbp-2032]
  mov qword ptr [rdx], rax
  mov qword ptr [rdx+8], 1
  mov qword ptr [rdx+16], r12
  mov rax, [rbp-1416]
  mov qword ptr [rbp-1416], 0
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-1880]
  mov qword ptr [rbp-1880], 0
  mov qword ptr [rdx+32], rax
  mov rax, rdx
  mov qword ptr [rbp-2032], 0
  mov qword ptr [rbp-2040], rax
  mov rax, [rbp-1984]
  mov rax, [rax+8]
  cmp rax, 4
  jne .L315
  mov rsi, [rbp-1992]
  mov qword ptr [rbp-1992], 0
  mov rdx, [rbp-2008]
  mov qword ptr [rbp-2008], 0
  mov rcx, [rbp-2024]
  mov qword ptr [rbp-2024], 0
  mov r8, [rbp-2040]
  mov qword ptr [rbp-2040], 0
  mov rdi, [rbp-1984]
  mov qword ptr [rbp-1984], 0
  mov r11, [rdi]
  call r11
  jmp .L316
  .L315:
  mov rax, [rbp-2040]
  push rax
  mov rax, [rbp-2024]
  push rax
  mov rax, [rbp-2008]
  push rax
  mov rax, [rbp-1992]
  push rax
  mov rdx, rsp
  mov rsi, 4
  mov rdi, [rbp-1984]
  call rt_apply
  add rsp, 32
  .L316:
  mov qword ptr [rbp-2048], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-2056], rax
  mov rax, [rbp-1888]
  mov qword ptr [rbp-1888], 0
  mov rdx, [rbp-2056]
  mov qword ptr [rdx], rax
  mov rax, [rbp-2048]
  mov qword ptr [rbp-2048], 0
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-2056], 0
  jmp .L295
  .L294:
  lea rdi, [rip + .Llit_25]
  add rdi, 8
  mov rsi, [rbp-1400]
  mov rdx, [rbp-1392]
  mov qword ptr [rbp-1392], 0
  call rt_trap_case
  .L295:
  .L293:
  jmp .L291
  .L290:
  cmp rbx, 10
  jne .L317
  .L290x:
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov qword ptr [rbp-2064], rax
  mov rax, [rdx+16]
  mov qword ptr [rbp-2072], rax
  mov rax, [rdx+24]
  mov qword ptr [rbp-2080], rax
  mov r13, [rdx+32]
  mov rax, [rdx+40]
  mov qword ptr [rbp-2096], rax
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+48]
  mov qword ptr [rbp-2112], rax
  mov rdx, rax
  mov r15, [rdx]
  test r15, r15
  jne .L319
  mov rax, r12
  sub rax, 1
  mov qword ptr [rbp-2128], rax
  mov rax, [rip + rt_caf_Base_x46_Effect_x46_Core_x46_tailSlot]
  mov qword ptr [rbp-2136], rax
  mov r11, r13
  mov rax, [rbp-24]
  mov qword ptr [rbp-2152], rax
  mov rdx, rax
  mov qword ptr [rbp-2152], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-2160], rax
  mov rdi, [rbp-2128]
  mov rsi, [rbp-2136]
  mov rdx, r11
  mov rcx, rax
  mov qword ptr [rbp-2160], 0
  call vuna_Base_x46_Effect_x46_Core_x46_usedEpoch
  test rax, rax
  je .L321
  lea rax, [rip + .Llit_28]
  mov qword ptr [rbp-2168], rax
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
  .L321:
  mov rax, r12
  sub rax, 1
  mov qword ptr [rbp-2176], rax
  mov rax, [rbp-2064]
  mov qword ptr [rbp-2184], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-2192], rax
  mov rdx, rax
  mov qword ptr [rbp-2192], 0
  mov rax, [rdx]
  mov qword ptr [rbp-2200], rax
  mov rdi, [rbp-2176]
  mov rsi, [rbp-2184]
  mov qword ptr [rbp-2184], 0
  mov rdx, rax
  mov qword ptr [rbp-2200], 0
  call vuna_Base_x46_Effect_x46_Core_x46_reinstallIfMissing
  mov qword ptr [rbp-2208], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-2216], rax
  mov rdx, rax
  mov qword ptr [rbp-2216], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-2224], rax
  mov rax, r12
  sub rax, 1
  mov qword ptr [rbp-2232], rax
  mov rax, [rip + rt_caf_Base_x46_Effect_x46_Core_x46_tailSlot]
  mov qword ptr [rbp-2240], rax
  mov r11, r13
  mov rax, [rbp-24]
  mov qword ptr [rbp-2256], rax
  mov rdx, rax
  mov qword ptr [rbp-2256], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-2264], rax
  mov rdi, [rbp-2232]
  mov rsi, [rbp-2240]
  mov rdx, r11
  mov rcx, rax
  mov qword ptr [rbp-2264], 0
  call vuna_Base_x46_Effect_x46_Core_x46_markUsed
  mov qword ptr [rbp-2272], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-2280], rax
  mov rdx, rax
  mov qword ptr [rbp-2280], 0
  mov rax, [rdx+24]
  mov qword ptr [rbp-2288], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-2296], rax
  mov rdx, rax
  mov qword ptr [rbp-2296], 0
  mov rax, [rdx+32]
  mov qword ptr [rbp-2304], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-2312], rax
  mov rdx, rax
  mov qword ptr [rbp-2312], 0
  mov rax, [rdx+40]
  mov qword ptr [rbp-2320], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-2328], rax
  mov rdx, rax
  mov qword ptr [rbp-2328], 0
  mov rax, [rdx+48]
  mov qword ptr [rbp-2336], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-2344], rax
  mov rdx, rax
  mov qword ptr [rbp-2344], 0
  mov rax, [rdx+56]
  mov qword ptr [rbp-2352], rax
  mov rax, [rbp-2064]
  mov qword ptr [rbp-2064], 0
  mov qword ptr [rbp-2360], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-2368], rax
  cmp qword ptr [rbp-2368], 0
  jne .L323
  mov rdx, [rbp-2360]
  mov rax, [rdx+8]
  mov rax, [rdx+16]
  mov rax, [rdx+24]
  mov rax, [rdx+32]
  mov rax, [rdx+40]
  mov rax, [rdx+48]
  mov rax, [rdx+56]
  mov rax, [rdx+64]
  mov qword ptr [rbp-2360], 0
  mov rax, [rdx+72]
  jmp .L324
  .L323:
  lea rdi, [rip + .Llit_25]
  add rdi, 8
  mov rsi, [rbp-2368]
  mov rdx, [rbp-2360]
  mov qword ptr [rbp-2360], 0
  call rt_trap_case
  .L324:
  mov qword ptr [rbp-2448], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-2456], rax
  mov rdx, rax
  mov qword ptr [rbp-2456], 0
  mov rax, [rdx+64]
  mov qword ptr [rbp-2464], rax
  mov rdi, [rbp-2448]
  mov rsi, rax
  mov qword ptr [rbp-2464], 0
  call vuna_Base_x46_Effect_x46_Core_x46_maskPop
  mov qword ptr [rbp-2472], rax
  mov rdi, 72
  call rt_alloc_fast
  mov qword ptr [rax+72], 0
  mov qword ptr [rax+80], 0
  mov qword ptr [rax+88], 0
  mov qword ptr [rax+96], 0
  mov qword ptr [rax+104], 0
  mov qword ptr [rax+112], 0
  mov qword ptr [rbp-2480], rax
  mov rax, [rbp-2208]
  mov qword ptr [rbp-2208], 0
  mov rdx, [rbp-2480]
  mov qword ptr [rdx], rax
  mov rax, [rbp-2224]
  mov qword ptr [rbp-2224], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-2272]
  mov qword ptr [rbp-2272], 0
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-2288]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-2304]
  mov qword ptr [rbp-2304], 0
  mov qword ptr [rdx+32], rax
  mov rax, [rbp-2320]
  mov qword ptr [rdx+40], rax
  mov rax, [rbp-2336]
  mov qword ptr [rbp-2336], 0
  mov qword ptr [rdx+48], rax
  mov rax, [rbp-2352]
  mov qword ptr [rdx+56], rax
  mov rax, [rbp-2472]
  mov qword ptr [rbp-2472], 0
  mov qword ptr [rdx+64], rax
  mov rax, rdx
  mov qword ptr [rbp-2480], 0
  mov qword ptr [rbp-2488], rax
  mov rax, [rbp-2072]
  mov qword ptr [rbp-2072], 0
  mov qword ptr [rbp-2496], rax
  mov rax, [rbp-2096]
  mov qword ptr [rbp-2096], 0
  mov qword ptr [rbp-2504], rax
  mov rax, [rbp-2496]
  mov rax, [rax+8]
  cmp rax, 1
  jne .L325
  mov rsi, [rbp-2504]
  mov qword ptr [rbp-2504], 0
  mov rdi, [rbp-2496]
  mov qword ptr [rbp-2496], 0
  mov r11, [rdi]
  call r11
  jmp .L326
  .L325:
  sub rsp, 8
  mov rax, [rbp-2504]
  push rax
  mov rdx, rsp
  mov rsi, 1
  mov rdi, [rbp-2496]
  call rt_apply
  add rsp, 16
  .L326:
  mov qword ptr [rbp-2512], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-2520], rax
  mov rax, [rbp-2488]
  mov qword ptr [rbp-2488], 0
  mov rdx, [rbp-2520]
  mov qword ptr [rdx], rax
  mov rax, [rbp-2512]
  mov qword ptr [rbp-2512], 0
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  .L322:
  jmp .L320
  .L319:
  cmp r15, 1
  jne .L327
  .L319x:
  mov rdx, [rbp-2112]
  mov qword ptr [rbp-2112], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-2528], rax
  mov rax, r12
  sub rax, 1
  mov qword ptr [rbp-2536], rax
  mov rax, [rbp-2080]
  mov qword ptr [rbp-2544], rax
  mov r11, r13
  mov rax, [rbp-24]
  mov qword ptr [rbp-2560], rax
  mov rdx, rax
  mov qword ptr [rbp-2560], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-2568], rax
  mov rdi, [rbp-2536]
  mov rsi, [rbp-2544]
  mov rdx, r11
  mov rcx, rax
  mov qword ptr [rbp-2568], 0
  call vuna_Base_x46_Effect_x46_Core_x46_usedEpoch
  test rax, rax
  je .L329
  lea rax, [rip + .Llit_28]
  mov qword ptr [rbp-2576], rax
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
  .L329:
  mov rax, r12
  sub rax, 1
  mov qword ptr [rbp-2584], rax
  mov rax, [rbp-2064]
  mov qword ptr [rbp-2592], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-2600], rax
  mov rdx, rax
  mov qword ptr [rbp-2600], 0
  mov rax, [rdx]
  mov qword ptr [rbp-2608], rax
  mov rdi, [rbp-2584]
  mov rsi, [rbp-2592]
  mov qword ptr [rbp-2592], 0
  mov rdx, rax
  mov qword ptr [rbp-2608], 0
  call vuna_Base_x46_Effect_x46_Core_x46_reinstallIfMissing
  mov qword ptr [rbp-2616], rax
  mov rax, [rbp-2064]
  mov qword ptr [rbp-2624], rax
  mov rax, [rbp-2528]
  mov qword ptr [rbp-2528], 0
  mov qword ptr [rbp-2632], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-2640], rax
  mov rdx, rax
  mov qword ptr [rbp-2640], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-2648], rax
  mov rax, [rbp-2080]
  mov qword ptr [rbp-2656], rax
  mov rdi, 40
  call rt_alloc_fast
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-2664], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-2624]
  mov qword ptr [rbp-2624], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-2632]
  mov qword ptr [rbp-2632], 0
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-2648]
  mov qword ptr [rbp-2648], 0
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-2656]
  mov qword ptr [rdx+32], rax
  mov rax, rdx
  mov qword ptr [rbp-2664], 0
  mov qword ptr [rbp-2672], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-2680], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-2672]
  mov qword ptr [rbp-2672], 0
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-2680], 0
  mov qword ptr [rbp-2688], rax
  mov rax, r12
  sub rax, 1
  mov qword ptr [rbp-2696], rax
  mov rax, [rbp-2080]
  mov qword ptr [rbp-2704], rax
  mov r11, r13
  mov rax, [rbp-24]
  mov qword ptr [rbp-2720], rax
  mov rdx, rax
  mov qword ptr [rbp-2720], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-2728], rax
  mov rdi, [rbp-2696]
  mov rsi, [rbp-2704]
  mov rdx, r11
  mov rcx, rax
  mov qword ptr [rbp-2728], 0
  call vuna_Base_x46_Effect_x46_Core_x46_markUsed
  mov qword ptr [rbp-2736], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-2744], rax
  mov rdx, rax
  mov qword ptr [rbp-2744], 0
  mov rax, [rdx+24]
  mov qword ptr [rbp-2752], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-2760], rax
  mov rdx, rax
  mov qword ptr [rbp-2760], 0
  mov rax, [rdx+32]
  mov qword ptr [rbp-2768], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-2776], rax
  mov rdx, rax
  mov qword ptr [rbp-2776], 0
  mov rax, [rdx+40]
  mov qword ptr [rbp-2784], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-2792], rax
  mov rdx, rax
  mov qword ptr [rbp-2792], 0
  mov rax, [rdx+48]
  mov qword ptr [rbp-2800], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-2808], rax
  mov rdx, rax
  mov qword ptr [rbp-2808], 0
  mov rax, [rdx+56]
  mov qword ptr [rbp-2816], rax
  mov rax, [rbp-2064]
  mov qword ptr [rbp-2064], 0
  mov qword ptr [rbp-2824], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-2832], rax
  cmp qword ptr [rbp-2832], 0
  jne .L331
  mov rdx, [rbp-2824]
  mov rax, [rdx+8]
  mov rax, [rdx+16]
  mov rax, [rdx+24]
  mov rax, [rdx+32]
  mov rax, [rdx+40]
  mov rax, [rdx+48]
  mov rax, [rdx+56]
  mov rax, [rdx+64]
  mov qword ptr [rbp-2824], 0
  mov rax, [rdx+72]
  jmp .L332
  .L331:
  lea rdi, [rip + .Llit_25]
  add rdi, 8
  mov rsi, [rbp-2832]
  mov rdx, [rbp-2824]
  mov qword ptr [rbp-2824], 0
  call rt_trap_case
  .L332:
  mov qword ptr [rbp-2912], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-2920], rax
  mov rdx, rax
  mov qword ptr [rbp-2920], 0
  mov rax, [rdx+64]
  mov qword ptr [rbp-2928], rax
  mov rdi, [rbp-2912]
  mov rsi, rax
  mov qword ptr [rbp-2928], 0
  call vuna_Base_x46_Effect_x46_Core_x46_maskPop
  mov qword ptr [rbp-2936], rax
  mov rdi, 72
  call rt_alloc_fast
  mov qword ptr [rax+72], 0
  mov qword ptr [rax+80], 0
  mov qword ptr [rax+88], 0
  mov qword ptr [rax+96], 0
  mov qword ptr [rax+104], 0
  mov qword ptr [rax+112], 0
  mov qword ptr [rbp-2944], rax
  mov rax, [rbp-2616]
  mov qword ptr [rbp-2616], 0
  mov rdx, [rbp-2944]
  mov qword ptr [rdx], rax
  mov rax, [rbp-2688]
  mov qword ptr [rbp-2688], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-2736]
  mov qword ptr [rbp-2736], 0
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-2752]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-2768]
  mov qword ptr [rbp-2768], 0
  mov qword ptr [rdx+32], rax
  mov rax, [rbp-2784]
  mov qword ptr [rdx+40], rax
  mov rax, [rbp-2800]
  mov qword ptr [rbp-2800], 0
  mov qword ptr [rdx+48], rax
  mov rax, [rbp-2816]
  mov qword ptr [rdx+56], rax
  mov rax, [rbp-2936]
  mov qword ptr [rbp-2936], 0
  mov qword ptr [rdx+64], rax
  mov rax, rdx
  mov qword ptr [rbp-2944], 0
  mov qword ptr [rbp-2952], rax
  mov rax, [rbp-2072]
  mov qword ptr [rbp-2072], 0
  mov qword ptr [rbp-2960], rax
  mov rax, [rbp-2096]
  mov qword ptr [rbp-2096], 0
  mov qword ptr [rbp-2968], rax
  mov rax, [rbp-2960]
  mov rax, [rax+8]
  cmp rax, 1
  jne .L333
  mov rsi, [rbp-2968]
  mov qword ptr [rbp-2968], 0
  mov rdi, [rbp-2960]
  mov qword ptr [rbp-2960], 0
  mov r11, [rdi]
  call r11
  jmp .L334
  .L333:
  sub rsp, 8
  mov rax, [rbp-2968]
  push rax
  mov rdx, rsp
  mov rsi, 1
  mov rdi, [rbp-2960]
  call rt_apply
  add rsp, 16
  .L334:
  mov qword ptr [rbp-2976], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-2984], rax
  mov rax, [rbp-2952]
  mov qword ptr [rbp-2952], 0
  mov rdx, [rbp-2984]
  mov qword ptr [rdx], rax
  mov rax, [rbp-2976]
  mov qword ptr [rbp-2976], 0
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  .L330:
  jmp .L328
  .L327:
  lea rdi, [rip + .Llit_25]
  add rdi, 8
  mov rsi, r15
  mov rdx, [rbp-2112]
  mov qword ptr [rbp-2112], 0
  call rt_trap_case
  .L328:
  .L320:
  jmp .L318
  .L317:
  cmp rbx, 8
  jne .L335
  .L317x:
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov qword ptr [rbp-2992], rax
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-3000], rax
  mov qword ptr [rbp-3008], r12
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-3016], rax
  mov rax, [rbp-2992]
  mov qword ptr [rbp-3024], rax
  mov qword ptr [rbp-2992], 0
  mov qword ptr [rbp-3032], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-3040], rax
  cmp qword ptr [rbp-3040], 0
  jne .L337
  mov rdx, [rbp-3032]
  mov rax, [rdx+8]
  mov rax, [rdx+16]
  mov rax, [rdx+24]
  mov qword ptr [rbp-3064], rax
  mov rax, [rdx+32]
  mov rax, [rdx+40]
  mov rax, [rdx+48]
  mov rax, [rdx+56]
  mov rax, [rdx+64]
  mov qword ptr [rbp-3032], 0
  mov rax, [rdx+72]
  mov rax, [rbp-3064]
  mov qword ptr [rbp-3064], 0
  jmp .L338
  .L337:
  lea rdi, [rip + .Llit_25]
  add rdi, 8
  mov rsi, [rbp-3040]
  mov rdx, [rbp-3032]
  mov qword ptr [rbp-3032], 0
  call rt_trap_case
  .L338:
  mov qword ptr [rbp-3120], rax
  mov rax, [rbp-3000]
  mov qword ptr [rbp-3000], 0
  mov qword ptr [rbp-3128], rax
  mov rax, [rbp-3120]
  mov rax, [rax+8]
  cmp rax, 1
  jne .L339
  mov rsi, [rbp-3128]
  mov qword ptr [rbp-3128], 0
  mov rdi, [rbp-3120]
  mov qword ptr [rbp-3120], 0
  mov r11, [rdi]
  call r11
  jmp .L340
  .L339:
  sub rsp, 8
  mov rax, [rbp-3128]
  push rax
  mov rdx, rsp
  mov rsi, 1
  mov rdi, [rbp-3120]
  call rt_apply
  add rsp, 16
  .L340:
  mov qword ptr [rbp-3136], rax
  mov rdi, [rbp-3008]
  mov rsi, [rbp-3016]
  mov qword ptr [rbp-3016], 0
  mov rdx, [rbp-3024]
  mov qword ptr [rbp-3024], 0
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
  .L335:
  cmp rbx, 9
  jne .L341
  .L335x:
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov qword ptr [rbp-3144], rax
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-3152], rax
  mov r11, r12
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-3168], rax
  mov rax, [rbp-3144]
  mov qword ptr [rbp-3144], 0
  mov qword ptr [rbp-3176], rax
  mov rax, [rbp-3152]
  mov qword ptr [rbp-3152], 0
  mov qword ptr [rbp-3184], rax
  mov rdi, r11
  mov rsi, [rbp-3168]
  mov qword ptr [rbp-3168], 0
  mov rdx, [rbp-3176]
  mov qword ptr [rbp-3176], 0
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
  .L341:
  cmp rbx, 6
  jne .L343
  .L341x:
  mov rdx, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-3192], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-3200], rax
  mov rdx, rax
  mov qword ptr [rbp-3200], 0
  mov rax, [rdx+48]
  mov qword ptr [rbp-3208], rax
  mov rdx, rax
  mov r14, [rdx]
  test r14, r14
  jne .L345
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-3224], rax
  mov rax, [rbp-3192]
  mov qword ptr [rbp-3192], 0
  mov qword ptr [rbp-3232], rax
  mov rax, 0
  mov qword ptr [rbp-3240], rax
  mov rax, [rbp-3232]
  mov rax, [rax+8]
  cmp rax, 1
  jne .L347
  mov rsi, [rbp-3240]
  mov qword ptr [rbp-3240], 0
  mov rdi, [rbp-3232]
  mov qword ptr [rbp-3232], 0
  mov r11, [rdi]
  call r11
  jmp .L348
  .L347:
  sub rsp, 8
  mov rax, [rbp-3240]
  push rax
  mov rdx, rsp
  mov rsi, 1
  mov rdi, [rbp-3232]
  call rt_apply
  add rsp, 16
  .L348:
  mov qword ptr [rbp-3248], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-3256], rax
  mov rax, [rbp-3224]
  mov qword ptr [rbp-3224], 0
  mov rdx, [rbp-3256]
  mov qword ptr [rdx], rax
  mov rax, [rbp-3248]
  mov qword ptr [rbp-3248], 0
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-3256], 0
  jmp .L346
  .L345:
  cmp r14, 1
  jne .L349
  .L345x:
  mov rdx, [rbp-3208]
  mov rax, [rdx+8]
  mov qword ptr [rbp-3208], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-3272], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-3280], rax
  mov rdx, rax
  mov qword ptr [rbp-3280], 0
  mov rax, [rdx]
  mov qword ptr [rbp-3288], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-3296], rax
  mov rdx, rax
  mov qword ptr [rbp-3296], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-3304], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-3312], rax
  mov rdx, rax
  mov qword ptr [rbp-3312], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-3320], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-3328], rax
  mov rdx, rax
  mov qword ptr [rbp-3328], 0
  mov rax, [rdx+24]
  mov qword ptr [rbp-3336], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-3344], rax
  mov rdx, rax
  mov qword ptr [rbp-3344], 0
  mov rax, [rdx+32]
  mov qword ptr [rbp-3352], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-3360], rax
  mov rdx, rax
  mov qword ptr [rbp-3360], 0
  mov rax, [rdx+40]
  mov qword ptr [rbp-3368], rax
  mov rax, [rbp-3272]
  mov qword ptr [rbp-3272], 0
  mov qword ptr [rbp-3376], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-3384], rax
  mov rdx, rax
  mov qword ptr [rbp-3384], 0
  mov rax, [rdx+56]
  mov qword ptr [rbp-3392], rax
  mov rax, 1
  mov qword ptr [rbp-3400], rax
  mov rdi, [rbp-3392]
  mov rsi, rax
  call rt_sub
  mov qword ptr [rbp-3408], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-3416], rax
  mov rdx, rax
  mov qword ptr [rbp-3416], 0
  mov rax, [rdx+64]
  mov qword ptr [rbp-3424], rax
  mov rdi, 72
  call rt_alloc_fast
  mov qword ptr [rax+72], 0
  mov qword ptr [rax+80], 0
  mov qword ptr [rax+88], 0
  mov qword ptr [rax+96], 0
  mov qword ptr [rax+104], 0
  mov qword ptr [rax+112], 0
  mov qword ptr [rbp-3432], rax
  mov rax, [rbp-3288]
  mov qword ptr [rbp-3288], 0
  mov rdx, [rbp-3432]
  mov qword ptr [rdx], rax
  mov rax, [rbp-3304]
  mov qword ptr [rbp-3304], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-3320]
  mov qword ptr [rbp-3320], 0
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-3336]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-3352]
  mov qword ptr [rbp-3352], 0
  mov qword ptr [rdx+32], rax
  mov rax, [rbp-3368]
  mov qword ptr [rdx+40], rax
  mov rax, [rbp-3376]
  mov qword ptr [rbp-3376], 0
  mov qword ptr [rdx+48], rax
  mov rax, [rbp-3408]
  mov qword ptr [rdx+56], rax
  mov rax, [rbp-3424]
  mov qword ptr [rbp-3424], 0
  mov qword ptr [rdx+64], rax
  mov rax, rdx
  mov qword ptr [rbp-3432], 0
  mov qword ptr [rbp-3440], rax
  mov rax, [rbp-3192]
  mov qword ptr [rbp-3192], 0
  mov qword ptr [rbp-3448], rax
  mov rax, 0
  mov qword ptr [rbp-3456], rax
  mov rax, [rbp-3448]
  mov rax, [rax+8]
  cmp rax, 1
  jne .L351
  mov rsi, [rbp-3456]
  mov qword ptr [rbp-3456], 0
  mov rdi, [rbp-3448]
  mov qword ptr [rbp-3448], 0
  mov r11, [rdi]
  call r11
  jmp .L352
  .L351:
  sub rsp, 8
  mov rax, [rbp-3456]
  push rax
  mov rdx, rsp
  mov rsi, 1
  mov rdi, [rbp-3448]
  call rt_apply
  add rsp, 16
  .L352:
  mov qword ptr [rbp-3464], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-3472], rax
  mov rax, [rbp-3440]
  mov qword ptr [rbp-3440], 0
  mov rdx, [rbp-3472]
  mov qword ptr [rdx], rax
  mov rax, [rbp-3464]
  mov qword ptr [rbp-3464], 0
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-3472], 0
  jmp .L350
  .L349:
  lea rdi, [rip + .Llit_25]
  add rdi, 8
  mov rsi, r14
  mov rdx, [rbp-3208]
  mov qword ptr [rbp-3208], 0
  call rt_trap_case
  .L350:
  .L346:
  jmp .L344
  .L343:
  cmp rbx, 5
  jne .L353
  .L343x:
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov qword ptr [rbp-3480], rax
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-3488], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-3496], rax
  mov rdx, rax
  mov qword ptr [rbp-3496], 0
  mov rax, [rdx]
  mov qword ptr [rbp-3504], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-3512], rax
  mov rdx, rax
  mov qword ptr [rbp-3512], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-3520], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-3528], rax
  mov rdx, rax
  mov qword ptr [rbp-3528], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-3536], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-3544], rax
  mov rdx, rax
  mov qword ptr [rbp-3544], 0
  mov rax, [rdx+24]
  mov qword ptr [rbp-3552], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-3560], rax
  mov rdx, rax
  mov qword ptr [rbp-3560], 0
  mov rax, [rdx+32]
  mov qword ptr [rbp-3568], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-3576], rax
  mov rdx, rax
  mov qword ptr [rbp-3576], 0
  mov rax, [rdx+40]
  mov qword ptr [rbp-3584], rax
  mov rax, [rbp-3480]
  mov qword ptr [rbp-3480], 0
  mov qword ptr [rbp-3592], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-3600], rax
  mov rdx, rax
  mov qword ptr [rbp-3600], 0
  mov rax, [rdx+48]
  mov qword ptr [rbp-3608], rax
  call rt_alloc32
  mov qword ptr [rbp-3616], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-3592]
  mov qword ptr [rbp-3592], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-3608]
  mov qword ptr [rbp-3608], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-3616], 0
  mov qword ptr [rbp-3624], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-3632], rax
  mov rdx, rax
  mov qword ptr [rbp-3632], 0
  mov rax, [rdx+56]
  mov qword ptr [rbp-3640], rax
  mov rax, 1
  mov qword ptr [rbp-3648], rax
  mov rdi, [rbp-3640]
  mov rsi, rax
  call rt_add
  mov qword ptr [rbp-3656], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-3664], rax
  mov rdx, rax
  mov qword ptr [rbp-3664], 0
  mov rax, [rdx+64]
  mov qword ptr [rbp-3672], rax
  mov rdi, 72
  call rt_alloc_fast
  mov qword ptr [rax+72], 0
  mov qword ptr [rax+80], 0
  mov qword ptr [rax+88], 0
  mov qword ptr [rax+96], 0
  mov qword ptr [rax+104], 0
  mov qword ptr [rax+112], 0
  mov qword ptr [rbp-3680], rax
  mov rax, [rbp-3504]
  mov qword ptr [rbp-3504], 0
  mov rdx, [rbp-3680]
  mov qword ptr [rdx], rax
  mov rax, [rbp-3520]
  mov qword ptr [rbp-3520], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-3536]
  mov qword ptr [rbp-3536], 0
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-3552]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-3568]
  mov qword ptr [rbp-3568], 0
  mov qword ptr [rdx+32], rax
  mov rax, [rbp-3584]
  mov qword ptr [rdx+40], rax
  mov rax, [rbp-3624]
  mov qword ptr [rbp-3624], 0
  mov qword ptr [rdx+48], rax
  mov rax, [rbp-3656]
  mov qword ptr [rdx+56], rax
  mov rax, [rbp-3672]
  mov qword ptr [rbp-3672], 0
  mov qword ptr [rdx+64], rax
  mov rax, rdx
  mov qword ptr [rbp-3680], 0
  mov qword ptr [rbp-3688], rax
  mov rax, [rbp-3488]
  mov qword ptr [rbp-3488], 0
  mov qword ptr [rbp-3696], rax
  mov rax, 0
  mov qword ptr [rbp-3704], rax
  mov rax, [rbp-3696]
  mov rax, [rax+8]
  cmp rax, 1
  jne .L355
  mov rsi, [rbp-3704]
  mov qword ptr [rbp-3704], 0
  mov rdi, [rbp-3696]
  mov qword ptr [rbp-3696], 0
  mov r11, [rdi]
  call r11
  jmp .L356
  .L355:
  sub rsp, 8
  mov rax, [rbp-3704]
  push rax
  mov rdx, rsp
  mov rsi, 1
  mov rdi, [rbp-3696]
  call rt_apply
  add rsp, 16
  .L356:
  mov qword ptr [rbp-3712], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-3720], rax
  mov rax, [rbp-3688]
  mov qword ptr [rbp-3688], 0
  mov rdx, [rbp-3720]
  mov qword ptr [rdx], rax
  mov rax, [rbp-3712]
  mov qword ptr [rbp-3712], 0
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-3720], 0
  jmp .L354
  .L353:
  cmp rbx, 1
  jne .L357
  .L353x:
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov qword ptr [rbp-3728], rax
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-3736], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-3744], rax
  mov rax, [rbp-3728]
  mov qword ptr [rbp-3728], 0
  mov qword ptr [rbp-3752], rax
  mov rax, [rbp-3736]
  mov qword ptr [rbp-3736], 0
  mov qword ptr [rbp-3760], rax
  mov rax, [rbp-3752]
  mov rax, [rax+8]
  cmp rax, 1
  jne .L359
  mov rsi, [rbp-3760]
  mov qword ptr [rbp-3760], 0
  mov rdi, [rbp-3752]
  mov qword ptr [rbp-3752], 0
  mov r11, [rdi]
  call r11
  jmp .L360
  .L359:
  sub rsp, 8
  mov rax, [rbp-3760]
  push rax
  mov rdx, rsp
  mov rsi, 1
  mov rdi, [rbp-3752]
  call rt_apply
  add rsp, 16
  .L360:
  mov qword ptr [rbp-3768], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-3776], rax
  mov rax, [rbp-3744]
  mov qword ptr [rbp-3744], 0
  mov rdx, [rbp-3776]
  mov qword ptr [rdx], rax
  mov rax, [rbp-3768]
  mov qword ptr [rbp-3768], 0
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-3776], 0
  jmp .L358
  .L357:
  cmp rbx, 7
  jne .L361
  .L357x:
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-3792], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-3800], rax
  mov rax, [rbp-3792]
  mov qword ptr [rbp-3792], 0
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
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-3816], 0
  jmp .L362
  .L361:
  test rbx, rbx
  jne .L363
  .L361x:
  mov rdx, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-3824], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-3832], rax
  mov rax, [rbp-3824]
  mov qword ptr [rbp-3824], 0
  mov qword ptr [rbp-3840], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-3848], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-3840]
  mov qword ptr [rbp-3840], 0
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-3848], 0
  mov qword ptr [rbp-3856], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-3864], rax
  mov rax, [rbp-3832]
  mov qword ptr [rbp-3832], 0
  mov rdx, [rbp-3864]
  mov qword ptr [rdx], rax
  mov rax, [rbp-3856]
  mov qword ptr [rbp-3856], 0
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-3864], 0
  jmp .L364
  .L363:
  lea rdi, [rip + .Llit_25]
  add rdi, 8
  mov rsi, rbx
  mov rdx, [rbp-40]
  mov qword ptr [rbp-40], 0
  call rt_trap_case
  .L364:
  .L362:
  .L358:
  .L354:
  .L344:
  .L342:
  .L336:
  .L318:
  .L291:
  .L272:
  .L267:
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
  .L365:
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
  sub rsp, 224
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L366:
  mov rax, [rbp-16]
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-32], rax
  cmp qword ptr [rbp-32], 7
  jne .L367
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
  mov rax, [rbp-40]
  mov qword ptr [rbp-184], rax
  mov rdx, rax
  mov rax, [rdx+64]
  mov qword ptr [rbp-192], rax
  mov rdi, 72
  call rt_alloc_fast
  mov qword ptr [rax+72], 0
  mov qword ptr [rax+80], 0
  mov qword ptr [rax+88], 0
  mov qword ptr [rax+96], 0
  mov qword ptr [rax+104], 0
  mov qword ptr [rax+112], 0
  mov qword ptr [rbp-200], rax
  mov rax, [rbp-72]
  mov rdx, [rbp-200]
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
  mov rax, [rbp-192]
  mov qword ptr [rdx+64], rax
  mov qword ptr [rbp-208], rdx
  mov rax, [rbp-48]
  mov qword ptr [rbp-216], rax
  mov rdi, [rbp-56]
  mov rsi, [rbp-208]
  mov rdx, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Base_x46_Effect_x46_Core_x46_runGo
  .L367:
  mov rax, [rbp-16]
  mov qword ptr [rbp-224], rax
  mov rdi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Base_x46_Effect_x46_Core_x46_machineRun
.section .note.GNU-stack,"",@progbits
