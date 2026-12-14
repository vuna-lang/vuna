.intel_syntax noprefix
.section .rodata
.p2align 3
.Lnat_max:
.quad 0x7fffffffffffffff
.Llit_0:
  .quad 0
  .ascii ""
.Llit_1:
  .quad 26
  .ascii "Vunac.Frontend.Cst.tokTag\000"
.Llit_2:
  .quad 3
  .ascii "eof"
.Llit_3:
  .quad 3
  .ascii "sym"
.Llit_4:
  .quad 4
  .ascii "tmpl"
.Llit_5:
  .quad 3
  .ascii "str"
.Llit_6:
  .quad 5
  .ascii "float"
.Llit_7:
  .quad 3
  .ascii "int"
.Llit_8:
  .quad 2
  .ascii "kw"
.Llit_9:
  .quad 5
  .ascii "ident"
.Llit_10:
  .quad 34
  .ascii "Vunac.Frontend.Cst.toTrivComments\000"
.Llit_11:
  .quad 37
  .ascii "Vunac.Frontend.Cst.commentTriviaKind\000"
.Llit_12:
  .quad 29
  .ascii "Vunac.Frontend.Cst.gapTrivia\000"
.Llit_13:
  .quad 38
  .ascii "Vunac.Frontend.Cst.takeCommentsBefore\000"
.Llit_14:
  .quad 31
  .ascii "Vunac.Frontend.Cst.buildTokens\000"
.Llit_15:
  .quad 27
  .ascii "Vunac.Frontend.Cst.nodeSem\000"
.Llit_16:
  .quad 28
  .ascii "Vunac.Frontend.Cst.nodeSpan\000"
.Llit_17:
  .quad 31
  .ascii "Vunac.Frontend.Cst.cstChildren\000"
.Llit_18:
  .quad 34
  .ascii "Vunac.Frontend.Cst.lastSpanOfList\000"
.Llit_19:
  .quad 28
  .ascii "Vunac.Frontend.Cst.headSpan\000"
.Llit_20:
  .quad 30
  .ascii "Vunac.Frontend.Cst.pushLeaves\000"
.Llit_21:
  .quad 29
  .ascii "Vunac.Frontend.Cst.attachSem\000"
.Llit_22:
  .quad 33
  .ascii "Vunac.Frontend.Cst.closeTopFrame\000"
.Llit_23:
  .quad 34
  .ascii "Vunac.Frontend.Cst.nestFrameCount\000"
.Llit_24:
  .quad 34
  .ascii "Vunac.Frontend.Cst.closeAllFrames\000"
.Llit_25:
  .quad 30
  .ascii "Vunac.Frontend.Cst.eventIndex\000"
.Llit_26:
  .quad 30
  .ascii "Vunac.Frontend.Cst.nestEvents\000"
.Llit_27:
  .quad 30
  .ascii "Vunac.Frontend.Cst.finishRoot\000"
.Llit_28:
  .quad 30
  .ascii "Vunac.Frontend.Cst.tokensSpan\000"
.Llit_29:
  .quad 30
  .ascii "Vunac.Frontend.Cst.holeRootOf\000"
.Llit_30:
  .quad 35
  .ascii "Vunac.Frontend.Cst.lookupHoleTrees\000"
.Llit_31:
  .quad 37
  .ascii "Vunac.Frontend.Cst.parenDepthOfFacts\000"
.Llit_32:
  .quad 34
  .ascii "Vunac.Frontend.Cst.lookupBacktick\000"
.Llit_33:
  .quad 33
  .ascii "Vunac.Frontend.Cst.lookupSection\000"
.Llit_34:
  .quad 32
  .ascii "Vunac.Frontend.Cst.lookupInterp\000"
.Llit_35:
  .quad 36
  .ascii "Vunac.Frontend.Cst.applySurfaceTree\000"
.Llit_36:
  .quad 29
  .ascii "Vunac.Frontend.Cst.factsStep\000"
.Llit_37:
  .quad 31
  .ascii "Vunac.Frontend.Cst.factsGoList\000"
.Llit_38:
  .quad 31
  .ascii "Vunac.Frontend.Cst.isOpenParen\000"
.Llit_39:
  .quad 1
  .ascii "("
.Llit_40:
  .quad 32
  .ascii "Vunac.Frontend.Cst.isCloseParen\000"
.Llit_41:
  .quad 1
  .ascii ")"
.Llit_42:
  .quad 32
  .ascii "Vunac.Frontend.Cst.isParenFrame\000"
.Llit_43:
  .quad 31
  .ascii "Vunac.Frontend.Cst.isExprFrame\000"
.Llit_44:
  .quad 32
  .ascii "Vunac.Frontend.Cst.consumeParen\000"
.Llit_45:
  .quad 29
  .ascii "Vunac.Frontend.Cst.headTokOf\000"
.Llit_46:
  .quad 29
  .ascii "Vunac.Frontend.Cst.parenWalk\000"
.section .text
.globl vuna_Vunac_x46_Frontend_x46_Cst_x46_lineCurStart
vuna_Vunac_x46_Frontend_x46_Cst_x46_lineCurStart:
  push rbp
  mov rbp, rsp
  sub rsp, 48
  mov qword ptr [rbp-8], 0
  mov rax, 0
  mov qword ptr [rbp-16], rax
  mov rax, 1
  mov qword ptr [rbp-24], rax
  mov rax, 1
  mov qword ptr [rbp-32], rax
  mov rax, 0
  mov qword ptr [rbp-40], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-48], rax
  mov rax, [rbp-16]
  mov rdx, [rbp-48]
  mov qword ptr [rdx], rax
  mov rax, [rbp-24]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-32]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-40]
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Frontend_x46_Cst_x46_curPos
vuna_Vunac_x46_Frontend_x46_Cst_x46_curPos:
  push rbp
  mov rbp, rsp
  sub rsp, 96
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L0:
  mov rax, [rbp-16]
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx+8]
  mov qword ptr [rbp-32], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-40], rax
  mov rdx, rax
  mov rax, [rdx+16]
  mov qword ptr [rbp-48], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-56], rax
  mov rdx, rax
  mov rax, [rdx+24]
  mov qword ptr [rbp-64], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-72], rax
  mov rdx, rax
  mov rax, [rdx+24]
  mov qword ptr [rbp-80], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-88], rax
  mov rax, [rbp-32]
  mov rdx, [rbp-88]
  mov qword ptr [rdx], rax
  mov rax, [rbp-48]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-64]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-80]
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Frontend_x46_Cst_x46_stepCur
vuna_Vunac_x46_Frontend_x46_Cst_x46_stepCur:
  push rbp
  mov rbp, rsp
  sub rsp, 304
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L1:
  mov rax, [rbp-16]
  mov qword ptr [rbp-32], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-40], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-48], rax
  mov rdi, [rbp-32]
  mov rsi, rax
  call rt_str_at
  mov qword ptr [rbp-56], rax
  mov rax, 10
  mov qword ptr [rbp-64], rax
  mov rdi, [rbp-56]
  mov rsi, rax
  call rt_eq_int
  test rax, rax
  je .L2
  mov rax, [rbp-24]
  mov qword ptr [rbp-72], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-80], rax
  mov rax, 1
  mov qword ptr [rbp-88], rax
  mov rdi, [rbp-80]
  mov rsi, rax
  call rt_add
  mov qword ptr [rbp-96], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-104], rax
  mov rdx, rax
  mov rax, [rdx+8]
  mov qword ptr [rbp-112], rax
  mov rax, 1
  mov qword ptr [rbp-120], rax
  mov rdi, [rbp-112]
  mov rsi, rax
  call rt_add
  mov qword ptr [rbp-128], rax
  mov rax, 1
  mov qword ptr [rbp-136], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-144], rax
  mov rdx, rax
  mov rax, [rdx+24]
  mov qword ptr [rbp-152], rax
  mov rax, 1
  mov qword ptr [rbp-160], rax
  mov rdi, [rbp-152]
  mov rsi, rax
  call rt_add
  mov qword ptr [rbp-168], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-176], rax
  mov rax, [rbp-96]
  mov rdx, [rbp-176]
  mov qword ptr [rdx], rax
  mov rax, [rbp-128]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-136]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-168]
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  jmp .L3
  .L2:
  mov rax, [rbp-24]
  mov qword ptr [rbp-184], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-192], rax
  mov rax, 1
  mov qword ptr [rbp-200], rax
  mov rdi, [rbp-192]
  mov rsi, rax
  call rt_add
  mov qword ptr [rbp-208], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-216], rax
  mov rdx, rax
  mov rax, [rdx+8]
  mov qword ptr [rbp-224], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-232], rax
  mov rdx, rax
  mov rax, [rdx+16]
  mov qword ptr [rbp-240], rax
  mov rax, 1
  mov qword ptr [rbp-248], rax
  mov rdi, [rbp-240]
  mov rsi, rax
  call rt_add
  mov qword ptr [rbp-256], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-264], rax
  mov rdx, rax
  mov rax, [rdx+24]
  mov qword ptr [rbp-272], rax
  mov rax, 1
  mov qword ptr [rbp-280], rax
  mov rdi, [rbp-272]
  mov rsi, rax
  call rt_add
  mov qword ptr [rbp-288], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-296], rax
  mov rax, [rbp-208]
  mov rdx, [rbp-296]
  mov qword ptr [rdx], rax
  mov rax, [rbp-224]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-256]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-288]
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  .L3:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Frontend_x46_Cst_x46_advanceTo
vuna_Vunac_x46_Frontend_x46_Cst_x46_advanceTo:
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
  .L4:
  test rbx, rbx
  jg .L5
  .L4x:
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  jmp .L6
  .L5:
  mov rax, [rbp-32]
  mov qword ptr [rbp-48], rax
  mov rdx, rax
  mov rax, [rdx+8]
  mov qword ptr [rbp-56], rax
  mov rdi, [rbp-40]
  call vuna_Vunac_x46_Base_x46_Loc_x46_posLine
  mov qword ptr [rbp-64], rax
  mov rdi, [rbp-56]
  mov rsi, rax
  call rt_gt_int
  test rax, rax
  je .L7
  mov rax, 1
  jmp .L8x
  .L7:
  mov rax, [rbp-32]
  mov qword ptr [rbp-72], rax
  mov rdx, rax
  mov rax, [rdx+8]
  mov qword ptr [rbp-80], rax
  mov rdi, [rbp-40]
  call vuna_Vunac_x46_Base_x46_Loc_x46_posLine
  mov qword ptr [rbp-88], rax
  mov rdi, [rbp-80]
  mov rsi, rax
  call rt_eq_int
  test rax, rax
  je .L9
  mov rax, [rbp-32]
  mov qword ptr [rbp-96], rax
  mov rdx, rax
  mov rax, [rdx+16]
  mov qword ptr [rbp-104], rax
  mov rdi, [rbp-40]
  call vuna_Vunac_x46_Base_x46_Loc_x46_posCol
  mov qword ptr [rbp-112], rax
  mov rdi, [rbp-104]
  mov rsi, rax
  call rt_ge_int
  jmp .L10
  .L9:
  mov rax, 0
  .L10:
  .L8:
  test rax, rax
  je .L11
  .L8x:
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  jmp .L12
  .L11:
  mov rax, [rbp-32]
  mov qword ptr [rbp-120], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-128], rax
  mov rax, [rbp-24]
  mov rax, [rax]
  mov qword ptr [rbp-136], rax
  mov rdi, [rbp-128]
  mov rsi, rax
  call rt_ge_int
  test rax, rax
  je .L13
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  jmp .L14
  .L13:
  sub rbx, 1
  mov rax, [rbp-24]
  mov qword ptr [rbp-144], rax
  mov rdi, rax
  mov qword ptr [rbp-24], 0
  mov rsi, [rbp-32]
  mov qword ptr [rbp-32], 0
  call vuna_Vunac_x46_Frontend_x46_Cst_x46_stepCur
  mov qword ptr [rbp-32], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], rax
  mov rax, [rbp-144]
  mov qword ptr [rbp-24], rax
  jmp .L4
  .L14:
  .L12:
  .L6:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Vunac_x46_Frontend_x46_Cst_x46_advanceBy
vuna_Vunac_x46_Frontend_x46_Cst_x46_advanceBy:
  push rbx
  push r12
  push rbp
  mov rbp, rsp
  sub rsp, 80
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-80], 0
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-16], 0
  mov r12, rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  mov rbx, rcx
  .L15:
  test r12, r12
  jg .L16
  .L15x:
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  jmp .L17
  .L16:
  test rbx, rbx
  jg .L18
  .L16x:
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  jmp .L19
  .L18:
  mov rax, [rbp-32]
  mov qword ptr [rbp-48], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-56], rax
  mov rax, [rbp-24]
  mov rax, [rax]
  mov qword ptr [rbp-64], rax
  mov rdi, [rbp-56]
  mov rsi, rax
  call rt_ge_int
  test rax, rax
  je .L20
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  jmp .L21
  .L20:
  sub r12, 1
  mov rax, [rbp-24]
  mov qword ptr [rbp-72], rax
  mov rdi, rax
  mov qword ptr [rbp-24], 0
  mov rsi, [rbp-32]
  mov qword ptr [rbp-32], 0
  call vuna_Vunac_x46_Frontend_x46_Cst_x46_stepCur
  mov qword ptr [rbp-32], rax
  sub rbx, 1
  mov rax, [rbp-72]
  mov qword ptr [rbp-24], rax
  jmp .L15
  .L21:
  .L19:
  .L17:
  mov rsp, rbp
  pop rbp
  pop r12
  pop rbx
  ret
.globl vuna_Vunac_x46_Frontend_x46_Cst_x46_sliceText
vuna_Vunac_x46_Frontend_x46_Cst_x46_sliceText:
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 64
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov rbx, rsi
  mov qword ptr [rbp-32], rdx
  .L22:
  mov rax, [rbp-32]
  cmp rax, rbx
  jg .L23
  lea rax, [rip + .Llit_0]
  jmp .L24
  .L23:
  mov r11, rbx
  mov rax, [rbp-32]
  sub rax, rbx
  mov qword ptr [rbp-48], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-56], rax
  mov rdi, r11
  mov rsi, [rbp-48]
  mov rdx, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp rt_str_substring
  .L24:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Vunac_x46_Frontend_x46_Cst_x46_tokTag
vuna_Vunac_x46_Frontend_x46_Cst_x46_tokTag:
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 112
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L25:
  mov rax, [rbp-16]
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rbx, [rdx]
  cmp rbx, 6
  jne .L26
  lea rax, [rip + .Llit_2]
  jmp .L27
  .L26:
  cmp rbx, 5
  jne .L28
  .L26x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  lea rax, [rip + .Llit_3]
  jmp .L29
  .L28:
  cmp rbx, 4
  jne .L30
  .L28x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov rax, [rdx+16]
  mov rax, [rdx+24]
  lea rax, [rip + .Llit_4]
  jmp .L31
  .L30:
  cmp rbx, 3
  jne .L32
  .L30x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  lea rax, [rip + .Llit_5]
  jmp .L33
  .L32:
  cmp rbx, 7
  jne .L34
  .L32x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  lea rax, [rip + .Llit_6]
  jmp .L35
  .L34:
  cmp rbx, 2
  jne .L36
  .L34x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  lea rax, [rip + .Llit_7]
  jmp .L37
  .L36:
  cmp rbx, 1
  jne .L38
  .L36x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  lea rax, [rip + .Llit_8]
  jmp .L39
  .L38:
  test rbx, rbx
  jne .L40
  .L38x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  lea rax, [rip + .Llit_9]
  jmp .L41
  .L40:
  lea rdi, [rip + .Llit_1]
  add rdi, 8
  mov rsi, rbx
  mov rdx, [rbp-24]
  call rt_trap_case
  .L41:
  .L39:
  .L37:
  .L35:
  .L33:
  .L31:
  .L29:
  .L27:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Vunac_x46_Frontend_x46_Cst_x46_spanStartOf
vuna_Vunac_x46_Frontend_x46_Cst_x46_spanStartOf:
  push rbp
  mov rbp, rsp
  sub rsp, 64
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L42:
  mov rdi, [rbp-16]
  call vuna_Vunac_x46_Base_x46_Loc_x46_spanStartLine
  mov qword ptr [rbp-24], rax
  mov rdi, [rbp-16]
  call vuna_Vunac_x46_Base_x46_Loc_x46_spanStartCol
  mov qword ptr [rbp-32], rax
  mov rdi, [rbp-16]
  call vuna_Vunac_x46_Base_x46_Loc_x46_spanStartOffset
  mov qword ptr [rbp-40], rax
  mov rdi, [rbp-16]
  call vuna_Vunac_x46_Base_x46_Loc_x46_spanStartOffset
  mov qword ptr [rbp-48], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-56], rax
  mov rax, [rbp-24]
  mov rdx, [rbp-56]
  mov qword ptr [rdx], rax
  mov rax, [rbp-32]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-40]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-48]
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Frontend_x46_Cst_x46_spanEndOf
vuna_Vunac_x46_Frontend_x46_Cst_x46_spanEndOf:
  push rbp
  mov rbp, rsp
  sub rsp, 64
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L43:
  mov rdi, [rbp-16]
  call vuna_Vunac_x46_Base_x46_Loc_x46_spanEndLine
  mov qword ptr [rbp-24], rax
  mov rdi, [rbp-16]
  call vuna_Vunac_x46_Base_x46_Loc_x46_spanEndCol
  mov qword ptr [rbp-32], rax
  mov rdi, [rbp-16]
  call vuna_Vunac_x46_Base_x46_Loc_x46_spanEndOffset
  mov qword ptr [rbp-40], rax
  mov rdi, [rbp-16]
  call vuna_Vunac_x46_Base_x46_Loc_x46_spanEndOffset
  mov qword ptr [rbp-48], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-56], rax
  mov rax, [rbp-24]
  mov rdx, [rbp-56]
  mov qword ptr [rdx], rax
  mov rax, [rbp-32]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-40]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-48]
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Frontend_x46_Cst_x46_toTrivComments
vuna_Vunac_x46_Frontend_x46_Cst_x46_toTrivComments:
  push rbx
  push r12
  push rbp
  mov rbp, rsp
  sub rsp, 336
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-336], 0
  mov qword ptr [rbp-96], 0
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-16], 0
  mov rbx, rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  mov qword ptr [rbp-40], rcx
  .L44:
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-48], rax
  mov rdx, rax
  mov rax, [rdx]
  mov r12, rax
  cmp r12, 1
  jne .L45
  mov rdx, [rbp-48]
  mov rax, [rdx+8]
  mov qword ptr [rbp-64], rax
  mov qword ptr [rbp-48], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-80], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-88], rax
  mov rax, [rdx+8]
  mov qword ptr [rbp-80], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-104], rax
  mov qword ptr [rbp-112], rbx
  mov rax, [rbp-24]
  mov qword ptr [rbp-120], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-128], rax
  mov rdi, [rbp-104]
  call vuna_Vunac_x46_Frontend_x46_Cst_x46_spanStartOf
  mov qword ptr [rbp-136], rax
  mov rdi, rbx
  mov rsi, [rbp-120]
  mov qword ptr [rbp-120], 0
  mov rdx, [rbp-128]
  mov qword ptr [rbp-128], 0
  mov rcx, rax
  mov qword ptr [rbp-136], 0
  call vuna_Vunac_x46_Frontend_x46_Cst_x46_advanceTo
  mov qword ptr [rbp-144], rax
  mov qword ptr [rbp-152], rbx
  mov rax, [rbp-24]
  mov qword ptr [rbp-160], rax
  mov rax, [rbp-144]
  mov qword ptr [rbp-168], rax
  mov rdi, [rbp-104]
  call vuna_Vunac_x46_Frontend_x46_Cst_x46_spanEndOf
  mov qword ptr [rbp-176], rax
  mov rdi, rbx
  mov rsi, [rbp-160]
  mov qword ptr [rbp-160], 0
  mov rdx, [rbp-168]
  mov qword ptr [rbp-168], 0
  mov rcx, rax
  mov qword ptr [rbp-176], 0
  call vuna_Vunac_x46_Frontend_x46_Cst_x46_advanceTo
  mov qword ptr [rbp-184], rax
  mov rdi, rbx
  mov rsi, [rbp-24]
  mov rdx, rax
  mov qword ptr [rbp-184], 0
  mov rcx, 1
  call vuna_Vunac_x46_Frontend_x46_Cst_x46_advanceBy
  mov qword ptr [rbp-192], rax
  mov rdi, rbx
  mov rsi, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rdx, rax
  mov rcx, [rbp-72]
  mov qword ptr [rbp-72], 0
  call vuna_Vunac_x46_Frontend_x46_Cst_x46_toTrivComments
  mov qword ptr [rbp-200], rax
  mov rax, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov qword ptr [rbp-208], rax
  mov rax, [rbp-104]
  mov qword ptr [rbp-104], 0
  mov qword ptr [rbp-216], rax
  mov rax, [rbp-144]
  mov qword ptr [rbp-144], 0
  mov qword ptr [rbp-224], rax
  mov rdx, rax
  mov qword ptr [rbp-224], 0
  mov rax, [rdx]
  mov qword ptr [rbp-232], rax
  mov rax, [rbp-192]
  mov qword ptr [rbp-192], 0
  mov qword ptr [rbp-240], rax
  mov rdx, rax
  mov qword ptr [rbp-240], 0
  mov rax, [rdx]
  mov qword ptr [rbp-248], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-256], rax
  mov rax, [rbp-208]
  mov qword ptr [rbp-208], 0
  mov rdx, [rbp-256]
  mov qword ptr [rdx], rax
  mov rax, [rbp-216]
  mov qword ptr [rbp-216], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-232]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-248]
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  mov qword ptr [rbp-256], 0
  mov qword ptr [rbp-264], rax
  mov rdi, [rbp-200]
  call vuna_Base_x46_Data_x46_Tuple_x46_Ops_x46_firstOf
  mov qword ptr [rbp-272], rax
  call rt_alloc32
  mov qword ptr [rbp-280], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-264]
  mov qword ptr [rbp-264], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-272]
  mov qword ptr [rbp-272], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-280], 0
  mov qword ptr [rbp-288], rax
  mov rdi, [rbp-200]
  mov qword ptr [rbp-200], 0
  call vuna_Base_x46_Data_x46_Tuple_x46_Ops_x46_secondOf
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
  jmp .L46
  .L45:
  test r12, r12
  jne .L47
  .L45x:
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-312], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-320], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-328], rax
  mov rax, [rbp-312]
  mov qword ptr [rbp-312], 0
  mov rdx, [rbp-328]
  mov qword ptr [rdx], rax
  mov rax, [rbp-320]
  mov qword ptr [rbp-320], 0
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-328], 0
  jmp .L48
  .L47:
  lea rdi, [rip + .Llit_10]
  add rdi, 8
  mov rsi, r12
  mov rdx, [rbp-48]
  mov qword ptr [rbp-48], 0
  call rt_trap_case
  .L48:
  .L46:
  mov rsp, rbp
  pop rbp
  pop r12
  pop rbx
  ret
.globl vuna_Vunac_x46_Frontend_x46_Cst_x46_spaceTrivia
vuna_Vunac_x46_Frontend_x46_Cst_x46_spaceTrivia:
  push rbp
  mov rbp, rsp
  sub rsp, 192
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  .L49:
  mov rdi, [rbp-24]
  call vuna_Base_x46_Data_x46_Tuple_x46_Ops_x46_firstOf
  mov qword ptr [rbp-40], rax
  mov rdi, [rbp-32]
  call vuna_Base_x46_Data_x46_Tuple_x46_Ops_x46_firstOf
  mov qword ptr [rbp-48], rax
  cmp rax, [rbp-40]
  jg .L50
  lea rax, [rip + rt_zero_ctor]
  jmp .L51
  .L50:
  mov rdi, [rbp-24]
  call vuna_Base_x46_Data_x46_Tuple_x46_Ops_x46_secondOf
  mov qword ptr [rbp-56], rax
  mov rdi, [rbp-32]
  call vuna_Base_x46_Data_x46_Tuple_x46_Ops_x46_secondOf
  mov qword ptr [rbp-64], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-72], rax
  mov rdi, [rbp-16]
  mov rsi, [rbp-40]
  mov rdx, [rbp-48]
  call vuna_Vunac_x46_Frontend_x46_Cst_x46_sliceText
  mov qword ptr [rbp-80], rax
  lea rax, [rip + .Llit_0]
  mov qword ptr [rbp-88], rax
  mov rdi, [rbp-56]
  call vuna_Vunac_x46_Base_x46_Loc_x46_posLine
  mov qword ptr [rbp-96], rax
  mov rdi, [rbp-56]
  call vuna_Vunac_x46_Base_x46_Loc_x46_posCol
  mov qword ptr [rbp-104], rax
  mov rdi, [rbp-64]
  call vuna_Vunac_x46_Base_x46_Loc_x46_posLine
  mov qword ptr [rbp-112], rax
  mov rdi, [rbp-64]
  call vuna_Vunac_x46_Base_x46_Loc_x46_posCol
  mov qword ptr [rbp-120], rax
  mov rdi, [rbp-56]
  call vuna_Vunac_x46_Base_x46_Loc_x46_posOffset
  mov qword ptr [rbp-128], rax
  mov rdi, [rbp-64]
  call vuna_Vunac_x46_Base_x46_Loc_x46_posOffset
  mov qword ptr [rbp-136], rax
  mov rdi, 56
  call rt_alloc_fast
  mov qword ptr [rbp-144], rax
  mov rax, [rbp-88]
  mov rdx, [rbp-144]
  mov qword ptr [rdx], rax
  mov rax, [rbp-96]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-104]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-112]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-120]
  mov qword ptr [rdx+32], rax
  mov rax, [rbp-128]
  mov qword ptr [rdx+40], rax
  mov rax, [rbp-136]
  mov qword ptr [rdx+48], rax
  mov qword ptr [rbp-152], rdx
  call rt_alloc32
  mov qword ptr [rbp-160], rax
  mov rax, [rbp-72]
  mov rdx, [rbp-160]
  mov qword ptr [rdx], rax
  mov rax, [rbp-80]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-152]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-168], rdx
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-176], rax
  call rt_alloc32
  mov qword ptr [rbp-184], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-168]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-176]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  .L51:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Frontend_x46_Cst_x46_commentTriviaKind
vuna_Vunac_x46_Frontend_x46_Cst_x46_commentTriviaKind:
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 48
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L52:
  mov rax, [rbp-16]
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rbx, [rdx]
  cmp rbx, 1
  jne .L53
  call rt_alloc16
  mov qword ptr [rbp-40], rax
  mov rdx, rax
  mov qword ptr [rdx], 2
  mov rax, rdx
  jmp .L54
  .L53:
  test rbx, rbx
  jne .L55
  .L53x:
  call rt_alloc16
  mov qword ptr [rbp-48], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, rdx
  jmp .L56
  .L55:
  lea rdi, [rip + .Llit_11]
  add rdi, 8
  mov rsi, rbx
  mov rdx, [rbp-24]
  call rt_trap_case
  .L56:
  .L54:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Vunac_x46_Frontend_x46_Cst_x46_commentTrivia
vuna_Vunac_x46_Frontend_x46_Cst_x46_commentTrivia:
  push rbp
  mov rbp, rsp
  sub rsp, 128
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L57:
  mov rax, [rbp-24]
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  mov rdi, rax
  call vuna_Vunac_x46_Frontend_x46_Cst_x46_commentTriviaKind
  mov qword ptr [rbp-48], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-56], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-64], rax
  mov rdx, rax
  mov rax, [rdx+16]
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-80], rax
  mov rdx, rax
  mov rax, [rdx+24]
  mov qword ptr [rbp-88], rax
  mov rdi, [rbp-56]
  mov rsi, [rbp-72]
  mov rdx, rax
  call vuna_Vunac_x46_Frontend_x46_Cst_x46_sliceText
  mov qword ptr [rbp-96], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-104], rax
  mov rdx, rax
  mov rax, [rdx+8]
  mov qword ptr [rbp-112], rax
  call rt_alloc32
  mov qword ptr [rbp-120], rax
  mov rax, [rbp-48]
  mov rdx, [rbp-120]
  mov qword ptr [rdx], rax
  mov rax, [rbp-96]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-112]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Frontend_x46_Cst_x46_commentEndPos
vuna_Vunac_x46_Frontend_x46_Cst_x46_commentEndPos:
  push rbp
  mov rbp, rsp
  sub rsp, 80
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L58:
  mov rax, [rbp-16]
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx+24]
  mov qword ptr [rbp-32], rax
  mov rax, 0
  mov qword ptr [rbp-40], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-48], rax
  mov rdx, rax
  mov rax, [rdx+8]
  mov qword ptr [rbp-56], rax
  mov rdi, rax
  call vuna_Vunac_x46_Frontend_x46_Cst_x46_spanEndOf
  mov qword ptr [rbp-64], rax
  mov rdi, [rbp-40]
  mov rsi, rax
  call vuna_Vunac_x46_Frontend_x46_Lexer_x46_advanceChar
  mov qword ptr [rbp-72], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-80], rax
  mov rax, [rbp-32]
  mov rdx, [rbp-80]
  mov qword ptr [rdx], rax
  mov rax, [rbp-72]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Frontend_x46_Cst_x46_gapTrivia
vuna_Vunac_x46_Frontend_x46_Cst_x46_gapTrivia:
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 224
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-224], 0
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  mov qword ptr [rbp-40], rcx
  .L59:
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-48], rax
  mov rdx, rax
  mov rax, [rdx]
  mov rbx, rax
  cmp rbx, 1
  jne .L60
  mov rdx, [rbp-48]
  mov rax, [rdx+8]
  mov qword ptr [rbp-64], rax
  mov qword ptr [rbp-48], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-80], rax
  mov rdx, rax
  mov qword ptr [rbp-80], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-88], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-96], rax
  mov rdx, rax
  mov qword ptr [rbp-96], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-104], rax
  mov rdi, rax
  mov qword ptr [rbp-104], 0
  call vuna_Vunac_x46_Frontend_x46_Cst_x46_spanStartOf
  mov qword ptr [rbp-112], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-120], rax
  mov rax, [rbp-88]
  mov rdx, [rbp-120]
  mov qword ptr [rdx], rax
  mov rax, [rbp-112]
  mov qword ptr [rbp-112], 0
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-120], 0
  mov qword ptr [rbp-128], rax
  mov rdi, [rbp-16]
  mov rsi, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rdx, rax
  mov qword ptr [rbp-128], 0
  call vuna_Vunac_x46_Frontend_x46_Cst_x46_spaceTrivia
  mov qword ptr [rbp-136], rax
  mov rdi, [rbp-16]
  mov rsi, [rbp-64]
  call vuna_Vunac_x46_Frontend_x46_Cst_x46_commentTrivia
  mov qword ptr [rbp-144], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-152], rax
  call rt_alloc32
  mov qword ptr [rbp-160], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-144]
  mov qword ptr [rbp-144], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-152]
  mov qword ptr [rbp-152], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-160], 0
  mov qword ptr [rbp-168], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-176], rax
  mov rdi, [rbp-64]
  mov qword ptr [rbp-64], 0
  call vuna_Vunac_x46_Frontend_x46_Cst_x46_commentEndPos
  mov qword ptr [rbp-184], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-192], rax
  mov rax, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov qword ptr [rbp-200], rax
  mov rdi, [rbp-176]
  mov qword ptr [rbp-176], 0
  mov rsi, [rbp-184]
  mov qword ptr [rbp-184], 0
  mov rdx, [rbp-192]
  mov qword ptr [rbp-192], 0
  mov rcx, rax
  mov qword ptr [rbp-200], 0
  call vuna_Vunac_x46_Frontend_x46_Cst_x46_gapTrivia
  mov qword ptr [rbp-208], rax
  mov rdi, [rbp-168]
  mov qword ptr [rbp-168], 0
  mov rsi, rax
  mov qword ptr [rbp-208], 0
  call vuna_Base_x46_Data_x46_List_x46_append
  mov qword ptr [rbp-216], rax
  mov rdi, [rbp-136]
  mov qword ptr [rbp-136], 0
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Base_x46_Data_x46_List_x46_append
  .L60:
  test rbx, rbx
  jne .L62
  .L60x:
  mov rdi, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov rsi, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rdx, [rbp-32]
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Vunac_x46_Frontend_x46_Cst_x46_spaceTrivia
  .L62:
  lea rdi, [rip + .Llit_12]
  add rdi, 8
  mov rsi, rbx
  mov rdx, [rbp-48]
  mov qword ptr [rbp-48], 0
  call rt_trap_case
  .L63:
  .L61:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Vunac_x46_Frontend_x46_Cst_x46_takeCommentsBefore
vuna_Vunac_x46_Frontend_x46_Cst_x46_takeCommentsBefore:
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 208
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L64:
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov rbx, rax
  cmp rbx, 1
  jne .L65
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-48], rax
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-56], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-64], rax
  mov rdx, rax
  mov qword ptr [rbp-64], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-80], rax
  mov rdi, [rbp-72]
  mov rsi, rax
  call rt_lt_int
  test rax, rax
  je .L67
  mov rdi, [rbp-16]
  mov rsi, [rbp-56]
  mov qword ptr [rbp-56], 0
  call vuna_Vunac_x46_Frontend_x46_Cst_x46_takeCommentsBefore
  mov qword ptr [rbp-88], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-96], rax
  mov rdi, [rbp-88]
  call vuna_Base_x46_Data_x46_Tuple_x46_Ops_x46_firstOf
  mov qword ptr [rbp-104], rax
  call rt_alloc32
  mov qword ptr [rbp-112], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-96]
  mov qword ptr [rbp-96], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-104]
  mov qword ptr [rbp-104], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-112], 0
  mov qword ptr [rbp-120], rax
  mov rdi, [rbp-88]
  mov qword ptr [rbp-88], 0
  call vuna_Base_x46_Data_x46_Tuple_x46_Ops_x46_secondOf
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
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-136], 0
  jmp .L68
  .L67:
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-144], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-152], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-160], rax
  call rt_alloc32
  mov qword ptr [rbp-168], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-152]
  mov qword ptr [rbp-152], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-160]
  mov qword ptr [rbp-160], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-168], 0
  mov qword ptr [rbp-176], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-184], rax
  mov rax, [rbp-144]
  mov qword ptr [rbp-144], 0
  mov rdx, [rbp-184]
  mov qword ptr [rdx], rax
  mov rax, [rbp-176]
  mov qword ptr [rbp-176], 0
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  .L68:
  jmp .L66
  .L65:
  test rbx, rbx
  jne .L69
  .L65x:
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-192], rax
  lea rax, [rip + rt_zero_ctor]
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
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-208], 0
  jmp .L70
  .L69:
  lea rdi, [rip + .Llit_13]
  add rdi, 8
  mov rsi, rbx
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  call rt_trap_case
  .L70:
  .L66:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Vunac_x46_Frontend_x46_Cst_x46_commentStartsAtOrAfter
vuna_Vunac_x46_Frontend_x46_Cst_x46_commentStartsAtOrAfter:
  push rbp
  mov rbp, rsp
  sub rsp, 48
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .p2align 4
  .L71:
  mov rax, [rbp-24]
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx+16]
  mov qword ptr [rbp-40], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-48], rax
  mov rdi, [rbp-40]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp rt_ge_int
.globl vuna_Vunac_x46_Frontend_x46_Cst_x46_tokenNode
vuna_Vunac_x46_Frontend_x46_Cst_x46_tokenNode:
  push rbp
  mov rbp, rsp
  sub rsp, 432
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  mov qword ptr [rbp-40], rcx
  mov qword ptr [rbp-48], r8
  .L72:
  mov rax, [rbp-48]
  mov qword ptr [rbp-56], rax
  mov rdx, rax
  mov rax, [rdx+8]
  mov qword ptr [rbp-64], rax
  mov rdi, rax
  call vuna_Vunac_x46_Base_x46_Loc_x46_posEndOffset
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-80], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-88], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-96], rax
  mov rax, [rbp-72]
  mov qword ptr [rbp-104], rax
  mov rdi, [rbp-80]
  mov rsi, [rbp-96]
  mov rdx, rax
  call vuna_Vunac_x46_Frontend_x46_Cst_x46_sliceText
  mov qword ptr [rbp-112], rax
  mov rax, [rbp-16]
  mov rax, [rax]
  mov qword ptr [rbp-120], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-128], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-136], rax
  mov rax, [rbp-72]
  mov qword ptr [rbp-144], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-152], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-160], rax
  mov rdi, [rbp-144]
  mov rsi, rax
  call rt_sub
  mov qword ptr [rbp-168], rax
  mov rdi, [rbp-120]
  mov rsi, [rbp-128]
  mov rdx, [rbp-136]
  mov rcx, rax
  call vuna_Vunac_x46_Frontend_x46_Cst_x46_advanceBy
  mov qword ptr [rbp-176], rax
  mov rdi, [rbp-24]
  call vuna_Vunac_x46_Frontend_x46_Cst_x46_curPos
  mov qword ptr [rbp-184], rax
  lea rax, [rip + .Llit_0]
  mov qword ptr [rbp-192], rax
  mov rdi, [rbp-184]
  call vuna_Vunac_x46_Base_x46_Loc_x46_posLine
  mov qword ptr [rbp-200], rax
  mov rdi, [rbp-184]
  call vuna_Vunac_x46_Base_x46_Loc_x46_posCol
  mov qword ptr [rbp-208], rax
  mov rdi, [rbp-176]
  call vuna_Vunac_x46_Frontend_x46_Cst_x46_curPos
  mov qword ptr [rbp-216], rax
  mov rdi, rax
  call vuna_Vunac_x46_Base_x46_Loc_x46_posLine
  mov qword ptr [rbp-224], rax
  mov rdi, [rbp-176]
  call vuna_Vunac_x46_Frontend_x46_Cst_x46_curPos
  mov qword ptr [rbp-232], rax
  mov rdi, rax
  call vuna_Vunac_x46_Base_x46_Loc_x46_posCol
  mov qword ptr [rbp-240], rax
  mov rdi, [rbp-184]
  call vuna_Vunac_x46_Base_x46_Loc_x46_posOffset
  mov qword ptr [rbp-248], rax
  mov rdi, [rbp-176]
  call vuna_Vunac_x46_Frontend_x46_Cst_x46_curPos
  mov qword ptr [rbp-256], rax
  mov rdi, rax
  call vuna_Vunac_x46_Base_x46_Loc_x46_posOffset
  mov qword ptr [rbp-264], rax
  mov rdi, 56
  call rt_alloc_fast
  mov qword ptr [rbp-272], rax
  mov rax, [rbp-192]
  mov rdx, [rbp-272]
  mov qword ptr [rdx], rax
  mov rax, [rbp-200]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-208]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-224]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-240]
  mov qword ptr [rdx+32], rax
  mov rax, [rbp-248]
  mov qword ptr [rdx+40], rax
  mov rax, [rbp-264]
  mov qword ptr [rdx+48], rax
  mov qword ptr [rbp-280], rdx
  mov rax, [rbp-48]
  mov qword ptr [rbp-288], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-296], rax
  mov rdi, rax
  call vuna_Vunac_x46_Frontend_x46_Cst_x46_tokTag
  mov qword ptr [rbp-304], rax
  mov rax, [rbp-112]
  mov qword ptr [rbp-312], rax
  mov rax, [rbp-280]
  mov qword ptr [rbp-320], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-328], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-336], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-344], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-352], rax
  mov rax, [rbp-184]
  mov qword ptr [rbp-360], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-368], rax
  mov rax, [rbp-352]
  mov rdx, [rbp-368]
  mov qword ptr [rdx], rax
  mov rax, [rbp-360]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-376], rdx
  mov rax, [rbp-40]
  mov qword ptr [rbp-384], rax
  mov rdi, [rbp-328]
  mov rsi, [rbp-336]
  mov rdx, [rbp-376]
  mov rcx, rax
  call vuna_Vunac_x46_Frontend_x46_Cst_x46_gapTrivia
  mov qword ptr [rbp-392], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-400], rax
  mov rax, [rbp-304]
  mov rdx, [rbp-400]
  mov qword ptr [rdx], rax
  mov rax, [rbp-312]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-320]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-392]
  mov qword ptr [rdx+24], rax
  mov qword ptr [rbp-408], rdx
  mov rax, [rbp-176]
  mov qword ptr [rbp-416], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-424], rax
  mov rax, [rbp-408]
  mov rdx, [rbp-424]
  mov qword ptr [rdx], rax
  mov rax, [rbp-416]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Frontend_x46_Cst_x46_buildTokens
vuna_Vunac_x46_Frontend_x46_Cst_x46_buildTokens:
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 320
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-320], 0
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  mov qword ptr [rbp-40], rcx
  mov qword ptr [rbp-48], r8
  .L73:
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-56], rax
  mov rdx, rax
  mov rax, [rdx]
  mov rbx, rax
  cmp rbx, 1
  jne .L74
  mov rdx, [rbp-56]
  mov rax, [rdx+8]
  mov qword ptr [rbp-72], rax
  mov qword ptr [rbp-56], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-80], rax
  mov rax, [rbp-16]
  mov rax, [rax]
  mov qword ptr [rbp-88], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-96], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-104], rax
  mov rax, [rbp-72]
  mov qword ptr [rbp-112], rax
  mov rdx, rax
  mov qword ptr [rbp-112], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-120], rax
  mov rdi, [rbp-88]
  mov rsi, [rbp-96]
  mov qword ptr [rbp-96], 0
  mov rdx, [rbp-104]
  mov qword ptr [rbp-104], 0
  mov rcx, rax
  mov qword ptr [rbp-120], 0
  call vuna_Vunac_x46_Frontend_x46_Cst_x46_advanceTo
  mov qword ptr [rbp-128], rax
  mov qword ptr [rbp-136], rax
  mov rdx, rax
  mov qword ptr [rbp-136], 0
  mov rax, [rdx]
  mov qword ptr [rbp-144], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-152], rax
  mov rdi, [rbp-144]
  mov rsi, rax
  mov qword ptr [rbp-152], 0
  call vuna_Vunac_x46_Frontend_x46_Cst_x46_takeCommentsBefore
  mov qword ptr [rbp-160], rax
  lea rax, [rip + vuna_static_vuna_gv_Vunac_x46_Frontend_x46_Cst_x46_commentStartsAtOrAfter_2]
  mov qword ptr [rbp-168], rax
  mov rdi, [rbp-40]
  call vuna_Base_x46_Data_x46_Tuple_x46_Ops_x46_firstOf
  mov qword ptr [rbp-176], rax
  mov rax, [rbp-168]
  mov rax, [rax+8]
  cmp rax, 1
  jne .L76
  mov rsi, [rbp-176]
  mov qword ptr [rbp-176], 0
  mov rdi, [rbp-168]
  mov qword ptr [rbp-168], 0
  mov r11, [rdi]
  call r11
  jmp .L77
  .L76:
  sub rsp, 8
  mov rax, [rbp-176]
  push rax
  mov rdx, rsp
  mov rsi, 1
  mov rdi, [rbp-168]
  call rt_apply
  add rsp, 16
  .L77:
  mov qword ptr [rbp-184], rax
  mov rdi, [rbp-160]
  call vuna_Base_x46_Data_x46_Tuple_x46_Ops_x46_firstOf
  mov qword ptr [rbp-192], rax
  mov rdi, [rbp-184]
  mov qword ptr [rbp-184], 0
  mov rsi, rax
  mov qword ptr [rbp-192], 0
  call vuna_Base_x46_Data_x46_List_x46_filter
  mov qword ptr [rbp-200], rax
  mov rdi, [rbp-16]
  mov rsi, [rbp-128]
  mov qword ptr [rbp-128], 0
  mov rdx, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rcx, rax
  mov qword ptr [rbp-200], 0
  mov r8, [rbp-72]
  mov qword ptr [rbp-72], 0
  call vuna_Vunac_x46_Frontend_x46_Cst_x46_tokenNode
  mov qword ptr [rbp-208], rax
  mov rdi, rax
  call vuna_Base_x46_Data_x46_Tuple_x46_Ops_x46_secondOf
  mov qword ptr [rbp-216], rax
  mov rdi, [rbp-208]
  mov qword ptr [rbp-208], 0
  call vuna_Base_x46_Data_x46_Tuple_x46_Ops_x46_firstOf
  mov qword ptr [rbp-224], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-232], rax
  mov rdi, [rbp-160]
  mov qword ptr [rbp-160], 0
  call vuna_Base_x46_Data_x46_Tuple_x46_Ops_x46_secondOf
  mov qword ptr [rbp-240], rax
  mov rax, [rbp-216]
  mov qword ptr [rbp-248], rax
  mov qword ptr [rbp-256], rax
  mov rdx, rax
  mov qword ptr [rbp-256], 0
  mov rax, [rdx]
  mov qword ptr [rbp-264], rax
  mov rdi, [rbp-216]
  mov qword ptr [rbp-216], 0
  call vuna_Vunac_x46_Frontend_x46_Cst_x46_curPos
  mov qword ptr [rbp-272], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-280], rax
  mov rax, [rbp-264]
  mov rdx, [rbp-280]
  mov qword ptr [rdx], rax
  mov rax, [rbp-272]
  mov qword ptr [rbp-272], 0
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-280], 0
  mov qword ptr [rbp-288], rax
  mov rax, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov qword ptr [rbp-296], rax
  mov rdi, [rbp-232]
  mov qword ptr [rbp-232], 0
  mov rsi, [rbp-240]
  mov qword ptr [rbp-240], 0
  mov rdx, [rbp-248]
  mov qword ptr [rbp-248], 0
  mov rcx, [rbp-288]
  mov qword ptr [rbp-288], 0
  mov r8, rax
  mov qword ptr [rbp-296], 0
  call vuna_Vunac_x46_Frontend_x46_Cst_x46_buildTokens
  mov qword ptr [rbp-304], rax
  call rt_alloc32
  mov qword ptr [rbp-312], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-224]
  mov qword ptr [rbp-224], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-304]
  mov qword ptr [rbp-304], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-312], 0
  jmp .L75
  .L74:
  test rbx, rbx
  jne .L78
  .L74x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L79
  .L78:
  lea rdi, [rip + .Llit_14]
  add rdi, 8
  mov rsi, rbx
  mov rdx, [rbp-56]
  mov qword ptr [rbp-56], 0
  call rt_trap_case
  .L79:
  .L75:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Vunac_x46_Frontend_x46_Cst_x46_lexTokensOf
vuna_Vunac_x46_Frontend_x46_Cst_x46_lexTokensOf:
  push rbp
  mov rbp, rsp
  sub rsp, 176
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  .L80:
  mov rax, [rbp-16]
  mov rax, [rax]
  mov qword ptr [rbp-40], rax
  mov rax, 1
  mov qword ptr [rbp-48], rax
  mov rdi, [rbp-40]
  mov rsi, rax
  call rt_add
  mov qword ptr [rbp-56], rax
  mov rdi, rax
  mov rsi, [rbp-16]
  mov rdx, [rip + rt_caf_Vunac_x46_Frontend_x46_Cst_x46_lineCurStart]
  mov rcx, [rbp-32]
  call vuna_Vunac_x46_Frontend_x46_Cst_x46_toTrivComments
  mov qword ptr [rbp-64], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-72], rax
  mov rdi, [rbp-64]
  call vuna_Base_x46_Data_x46_Tuple_x46_Ops_x46_firstOf
  mov qword ptr [rbp-80], rax
  mov rax, [rip + rt_caf_Vunac_x46_Frontend_x46_Cst_x46_lineCurStart]
  mov qword ptr [rbp-88], rax
  mov rax, 0
  mov qword ptr [rbp-96], rax
  mov rax, 1
  mov qword ptr [rbp-104], rax
  mov rax, 1
  mov qword ptr [rbp-112], rax
  mov rax, 0
  mov qword ptr [rbp-120], rax
  mov rax, 0
  mov qword ptr [rbp-128], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-136], rax
  mov rax, [rbp-104]
  mov rdx, [rbp-136]
  mov qword ptr [rdx], rax
  mov rax, [rbp-112]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-120]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-128]
  mov qword ptr [rdx+24], rax
  mov qword ptr [rbp-144], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-152], rax
  mov rax, [rbp-96]
  mov rdx, [rbp-152]
  mov qword ptr [rdx], rax
  mov rax, [rbp-144]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-160], rdx
  mov rax, [rbp-24]
  mov qword ptr [rbp-168], rax
  mov rdi, [rbp-72]
  mov rsi, [rbp-80]
  mov rdx, [rbp-88]
  mov rcx, [rbp-160]
  mov r8, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vunac_x46_Frontend_x46_Cst_x46_buildTokens
.globl vuna_Vunac_x46_Frontend_x46_Cst_x46_lineCurAt
vuna_Vunac_x46_Frontend_x46_Cst_x46_lineCurAt:
  push rbp
  mov rbp, rsp
  sub rsp, 64
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L81:
  mov rdi, [rbp-16]
  call vuna_Vunac_x46_Base_x46_Loc_x46_posOffset
  mov qword ptr [rbp-24], rax
  mov rdi, [rbp-16]
  call vuna_Vunac_x46_Base_x46_Loc_x46_posLine
  mov qword ptr [rbp-32], rax
  mov rdi, [rbp-16]
  call vuna_Vunac_x46_Base_x46_Loc_x46_posCol
  mov qword ptr [rbp-40], rax
  mov rdi, [rbp-16]
  call vuna_Vunac_x46_Base_x46_Loc_x46_posOffset
  mov qword ptr [rbp-48], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-56], rax
  mov rax, [rbp-24]
  mov rdx, [rbp-56]
  mov qword ptr [rdx], rax
  mov rax, [rbp-32]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-40]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-48]
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Frontend_x46_Cst_x46_lexTokensOfFrom
vuna_Vunac_x46_Frontend_x46_Cst_x46_lexTokensOfFrom:
  push rbp
  mov rbp, rsp
  sub rsp, 96
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  .L82:
  mov rax, [rbp-16]
  mov qword ptr [rbp-40], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-48], rax
  mov rdi, [rbp-24]
  call vuna_Vunac_x46_Frontend_x46_Cst_x46_lineCurAt
  mov qword ptr [rbp-56], rax
  mov rdi, [rbp-24]
  call vuna_Vunac_x46_Base_x46_Loc_x46_posOffset
  mov qword ptr [rbp-64], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-72], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-80], rax
  mov rax, [rbp-64]
  mov rdx, [rbp-80]
  mov qword ptr [rdx], rax
  mov rax, [rbp-72]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-88], rdx
  mov rax, [rbp-32]
  mov qword ptr [rbp-96], rax
  mov rdi, [rbp-40]
  mov rsi, [rbp-48]
  mov rdx, [rbp-56]
  mov rcx, [rbp-88]
  mov r8, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vunac_x46_Frontend_x46_Cst_x46_buildTokens
.globl vuna_Vunac_x46_Frontend_x46_Cst_x46_emptyCstSurface
vuna_Vunac_x46_Frontend_x46_Cst_x46_emptyCstSurface:
  push rbp
  mov rbp, rsp
  sub rsp, 64
  mov qword ptr [rbp-8], 0
  mov rax, 0
  mov qword ptr [rbp-16], rax
  mov rax, 0
  mov qword ptr [rbp-24], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-32], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-40], rax
  lea rax, [rip + rt_zero_ctor]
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
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-32]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-40]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-48]
  mov qword ptr [rdx+32], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Frontend_x46_Cst_x46_nodeSem
vuna_Vunac_x46_Frontend_x46_Cst_x46_nodeSem:
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 96
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L83:
  mov rax, [rbp-16]
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov rbx, rax
  cmp rbx, 1
  jne .L84
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov rax, [rdx+16]
  mov rax, [rdx+24]
  mov rax, [rdx+32]
  mov rax, [rdx+40]
  mov qword ptr [rbp-72], rax
  mov rax, [rdx+48]
  mov rax, [rbp-72]
  jmp .L85
  .L84:
  test rbx, rbx
  jne .L86
  .L84x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  lea rax, [rip + rt_zero_ctor]
  jmp .L87
  .L86:
  lea rdi, [rip + .Llit_15]
  add rdi, 8
  mov rsi, rbx
  mov rdx, [rbp-24]
  call rt_trap_case
  .L87:
  .L85:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Vunac_x46_Frontend_x46_Cst_x46_nodeSpan
vuna_Vunac_x46_Frontend_x46_Cst_x46_nodeSpan:
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 96
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L88:
  mov rax, [rbp-16]
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov rbx, rax
  cmp rbx, 1
  jne .L89
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov rax, [rdx+16]
  mov rax, [rdx+24]
  mov qword ptr [rbp-56], rax
  mov rax, [rdx+32]
  mov rax, [rdx+40]
  mov rax, [rdx+48]
  mov rax, [rbp-56]
  jmp .L90
  .L89:
  test rbx, rbx
  jne .L91
  .L89x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov qword ptr [rbp-96], rax
  mov rdx, rax
  mov rax, [rdx+16]
  jmp .L92
  .L91:
  lea rdi, [rip + .Llit_16]
  add rdi, 8
  mov rsi, rbx
  mov rdx, [rbp-24]
  call rt_trap_case
  .L92:
  .L90:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Vunac_x46_Frontend_x46_Cst_x46_cstChildren
vuna_Vunac_x46_Frontend_x46_Cst_x46_cstChildren:
  push rbx
  push r12
  push rbp
  mov rbp, rsp
  sub rsp, 144
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L93:
  mov rax, [rbp-24]
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov r12, rax
  cmp r12, 1
  jne .L94
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov rax, [rdx+16]
  mov rax, [rdx+24]
  mov rax, [rdx+32]
  mov qword ptr [rbp-72], rax
  mov rax, [rdx+40]
  mov rax, [rdx+48]
  mov qword ptr [rbp-88], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-96], rax
  mov rdx, rax
  mov rbx, [rdx]
  test rbx, rbx
  jne .L96
  mov rax, [rbp-88]
  jmp .L97
  .L96:
  cmp rbx, 1
  jne .L98
  .L96x:
  mov rax, [rbp-88]
  mov qword ptr [rbp-112], rax
  mov rax, [rbp-72]
  mov qword ptr [rbp-120], rax
  mov rdx, rax
  mov rax, [rdx+32]
  mov qword ptr [rbp-128], rax
  mov rdi, [rbp-112]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  pop r12
  pop rbx
  jmp vuna_Base_x46_Data_x46_List_x46_append
  .L98:
  lea rdi, [rip + .Llit_17]
  add rdi, 8
  mov rsi, rbx
  mov rdx, [rbp-96]
  call rt_trap_case
  .L99:
  .L97:
  jmp .L95
  .L94:
  test r12, r12
  jne .L100
  .L94x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  lea rax, [rip + rt_zero_ctor]
  jmp .L101
  .L100:
  lea rdi, [rip + .Llit_17]
  add rdi, 8
  mov rsi, r12
  mov rdx, [rbp-32]
  call rt_trap_case
  .L101:
  .L95:
  mov rsp, rbp
  pop rbp
  pop r12
  pop rbx
  ret
.globl vuna_Vunac_x46_Frontend_x46_Cst_x46_cstWalkFuel
vuna_Vunac_x46_Frontend_x46_Cst_x46_cstWalkFuel:
  mov rax, 1000000
  ret
.globl vuna_Vunac_x46_Frontend_x46_Cst_x46_nodeChildren
vuna_Vunac_x46_Frontend_x46_Cst_x46_nodeChildren:
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .p2align 4
  .L102:
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-24], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-32], rax
  mov rdi, [rbp-24]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vunac_x46_Frontend_x46_Cst_x46_cstChildren
.globl vuna_Vunac_x46_Frontend_x46_Cst_x46_spanFrom
vuna_Vunac_x46_Frontend_x46_Cst_x46_spanFrom:
  push rbp
  mov rbp, rsp
  sub rsp, 96
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L103:
  lea rax, [rip + .Llit_0]
  mov qword ptr [rbp-32], rax
  mov rdi, [rbp-16]
  call vuna_Vunac_x46_Base_x46_Loc_x46_spanStartLine
  mov qword ptr [rbp-40], rax
  mov rdi, [rbp-16]
  call vuna_Vunac_x46_Base_x46_Loc_x46_spanStartCol
  mov qword ptr [rbp-48], rax
  mov rdi, [rbp-24]
  call vuna_Vunac_x46_Base_x46_Loc_x46_spanEndLine
  mov qword ptr [rbp-56], rax
  mov rdi, [rbp-24]
  call vuna_Vunac_x46_Base_x46_Loc_x46_spanEndCol
  mov qword ptr [rbp-64], rax
  mov rdi, [rbp-16]
  call vuna_Vunac_x46_Base_x46_Loc_x46_spanStartOffset
  mov qword ptr [rbp-72], rax
  mov rdi, [rbp-24]
  call vuna_Vunac_x46_Base_x46_Loc_x46_spanEndOffset
  mov qword ptr [rbp-80], rax
  mov rdi, 56
  call rt_alloc_fast
  mov qword ptr [rbp-88], rax
  mov rax, [rbp-32]
  mov rdx, [rbp-88]
  mov qword ptr [rdx], rax
  mov rax, [rbp-40]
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
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Frontend_x46_Cst_x46_degenerateSpan
vuna_Vunac_x46_Frontend_x46_Cst_x46_degenerateSpan:
  push rbp
  mov rbp, rsp
  sub rsp, 80
  mov qword ptr [rbp-8], 0
  lea rax, [rip + .Llit_0]
  mov qword ptr [rbp-16], rax
  mov rax, 1
  mov qword ptr [rbp-24], rax
  mov rax, 1
  mov qword ptr [rbp-32], rax
  mov rax, 1
  mov qword ptr [rbp-40], rax
  mov rax, 1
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
.globl vuna_Vunac_x46_Frontend_x46_Cst_x46_lastSpanOfList
vuna_Vunac_x46_Frontend_x46_Cst_x46_lastSpanOfList:
  push rbp
  mov rbp, rsp
  sub rsp, 64
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L104:
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 1
  jne .L105
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-48], rax
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-56], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-16], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-24], rax
  jmp .L104
  .L105:
  cmp qword ptr [rbp-40], 0
  jne .L107
  .L105x:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  jmp .L108
  .L107:
  lea rdi, [rip + .Llit_18]
  add rdi, 8
  mov rsi, [rbp-40]
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  call rt_trap_case
  .L108:
  .L106:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Frontend_x46_Cst_x46_lastSpanOf
vuna_Vunac_x46_Frontend_x46_Cst_x46_lastSpanOf:
  push rbp
  mov rbp, rsp
  sub rsp, 64
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .p2align 4
  .L109:
  mov rax, [rbp-16]
  mov qword ptr [rbp-32], rax
  lea rax, [rip + vuna_static_vuna_gv_Vunac_x46_Frontend_x46_Cst_x46_nodeSpan_1]
  mov qword ptr [rbp-40], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-48], rax
  mov rdi, [rbp-40]
  mov rsi, rax
  call vuna_Base_x46_Data_x46_List_x46_map
  mov qword ptr [rbp-56], rax
  mov rdi, [rbp-32]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vunac_x46_Frontend_x46_Cst_x46_lastSpanOfList
.globl vuna_Vunac_x46_Frontend_x46_Cst_x46_headSpan
vuna_Vunac_x46_Frontend_x46_Cst_x46_headSpan:
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 64
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L110:
  mov rax, [rbp-24]
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov rbx, rax
  cmp rbx, 1
  jne .L111
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-48], rax
  mov rax, [rdx+16]
  mov rax, [rbp-48]
  mov qword ptr [rbp-64], rax
  mov rdx, rax
  mov rax, [rdx+16]
  jmp .L112
  .L111:
  test rbx, rbx
  jne .L113
  .L111x:
  mov rax, [rbp-16]
  jmp .L114
  .L113:
  lea rdi, [rip + .Llit_19]
  add rdi, 8
  mov rsi, rbx
  mov rdx, [rbp-32]
  call rt_trap_case
  .L114:
  .L112:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Vunac_x46_Frontend_x46_Cst_x46_finishFrame
vuna_Vunac_x46_Frontend_x46_Cst_x46_finishFrame:
  push rbp
  mov rbp, rsp
  sub rsp, 176
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L115:
  mov rax, [rbp-16]
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx+24]
  mov qword ptr [rbp-32], rax
  mov rdi, rax
  call vuna_Base_x46_Data_x46_List_x46_reverse
  mov qword ptr [rbp-40], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-48], rax
  mov rdx, rax
  mov rax, [rdx+16]
  mov qword ptr [rbp-56], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-64], rax
  mov rdi, [rbp-56]
  mov rsi, rax
  call vuna_Vunac_x46_Frontend_x46_Cst_x46_lastSpanOf
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-80], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-88], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-96], rax
  mov rdx, rax
  mov rax, [rdx+8]
  mov qword ptr [rbp-104], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-112], rax
  mov rdx, rax
  mov rax, [rdx+16]
  mov qword ptr [rbp-120], rax
  mov rax, [rbp-72]
  mov qword ptr [rbp-128], rax
  mov rdi, [rbp-120]
  mov rsi, rax
  call vuna_Vunac_x46_Frontend_x46_Cst_x46_spanFrom
  mov qword ptr [rbp-136], rax
  mov rax, [rip + rt_caf_Vunac_x46_Frontend_x46_Cst_x46_emptyCstSurface]
  mov qword ptr [rbp-144], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-152], rax
  mov rdx, rax
  mov rax, [rdx+32]
  mov qword ptr [rbp-160], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-168], rax
  mov rdi, 56
  call rt_alloc_fast
  mov qword ptr [rbp-176], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-88]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-104]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-136]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-144]
  mov qword ptr [rdx+32], rax
  mov rax, [rbp-160]
  mov qword ptr [rdx+40], rax
  mov rax, [rbp-168]
  mov qword ptr [rdx+48], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Frontend_x46_Cst_x46_pushLeaves
vuna_Vunac_x46_Frontend_x46_Cst_x46_pushLeaves:
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 192
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L116:
  mov rax, [rbp-24]
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov rbx, rax
  cmp rbx, 1
  jne .L117
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-48], rax
  mov rax, [rdx+16]
  mov qword ptr [rbp-56], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-64], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-80], rax
  mov rdx, rax
  mov rax, [rdx+8]
  mov qword ptr [rbp-88], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-96], rax
  mov rdx, rax
  mov rax, [rdx+16]
  mov qword ptr [rbp-104], rax
  mov rdi, [rbp-16]
  call vuna_Base_x46_Data_x46_List_x46_reverse
  mov qword ptr [rbp-112], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-120], rax
  mov rdx, rax
  mov rax, [rdx+24]
  mov qword ptr [rbp-128], rax
  mov rdi, [rbp-112]
  mov rsi, rax
  call vuna_Base_x46_Data_x46_List_x46_append
  mov qword ptr [rbp-136], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-144], rax
  mov rdx, rax
  mov rax, [rdx+32]
  mov qword ptr [rbp-152], rax
  mov rdi, 40
  call rt_alloc_fast
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-160], rax
  mov rax, [rbp-72]
  mov rdx, [rbp-160]
  mov qword ptr [rdx], rax
  mov rax, [rbp-88]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-104]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-136]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-152]
  mov qword ptr [rdx+32], rax
  mov qword ptr [rbp-168], rdx
  mov rax, [rbp-56]
  mov qword ptr [rbp-176], rax
  call rt_alloc32
  mov qword ptr [rbp-184], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-168]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-176]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  jmp .L118
  .L117:
  test rbx, rbx
  jne .L119
  .L117x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L120
  .L119:
  lea rdi, [rip + .Llit_20]
  add rdi, 8
  mov rsi, rbx
  mov rdx, [rbp-32]
  call rt_trap_case
  .L120:
  .L118:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Vunac_x46_Frontend_x46_Cst_x46_pushInto
vuna_Vunac_x46_Frontend_x46_Cst_x46_pushInto:
  push rbp
  mov rbp, rsp
  sub rsp, 144
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L121:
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
  mov rax, [rbp-24]
  mov qword ptr [rbp-64], rax
  mov rdx, rax
  mov rax, [rdx+16]
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-80], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-88], rax
  mov rdx, rax
  mov rax, [rdx+24]
  mov qword ptr [rbp-96], rax
  call rt_alloc32
  mov qword ptr [rbp-104], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-80]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-96]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-112], rdx
  mov rax, [rbp-24]
  mov qword ptr [rbp-120], rax
  mov rdx, rax
  mov rax, [rdx+32]
  mov qword ptr [rbp-128], rax
  mov rdi, 40
  call rt_alloc_fast
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-136], rax
  mov rax, [rbp-40]
  mov rdx, [rbp-136]
  mov qword ptr [rdx], rax
  mov rax, [rbp-56]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-72]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-112]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-128]
  mov qword ptr [rdx+32], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Frontend_x46_Cst_x46_attachSem
vuna_Vunac_x46_Frontend_x46_Cst_x46_attachSem:
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 176
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L122:
  mov rax, [rbp-24]
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov rbx, rax
  cmp rbx, 1
  jne .L123
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-48], rax
  mov rax, [rdx+16]
  mov qword ptr [rbp-56], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-64], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-80], rax
  mov rdx, rax
  mov rax, [rdx+8]
  mov qword ptr [rbp-88], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-96], rax
  mov rdx, rax
  mov rax, [rdx+16]
  mov qword ptr [rbp-104], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-112], rax
  mov rdx, rax
  mov rax, [rdx+24]
  mov qword ptr [rbp-120], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-128], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-136], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-128]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-144], rdx
  mov rdi, 40
  call rt_alloc_fast
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-152], rax
  mov rax, [rbp-72]
  mov rdx, [rbp-152]
  mov qword ptr [rdx], rax
  mov rax, [rbp-88]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-104]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-120]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-144]
  mov qword ptr [rdx+32], rax
  mov qword ptr [rbp-160], rdx
  mov rax, [rbp-56]
  mov qword ptr [rbp-168], rax
  call rt_alloc32
  mov qword ptr [rbp-176], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-160]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-168]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  jmp .L124
  .L123:
  test rbx, rbx
  jne .L125
  .L123x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L126
  .L125:
  lea rdi, [rip + .Llit_21]
  add rdi, 8
  mov rsi, rbx
  mov rdx, [rbp-32]
  call rt_trap_case
  .L126:
  .L124:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Vunac_x46_Frontend_x46_Cst_x46_closeTopFrame
vuna_Vunac_x46_Frontend_x46_Cst_x46_closeTopFrame:
  push rbx
  push r12
  push rbp
  mov rbp, rsp
  sub rsp, 144
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L127:
  mov rax, [rbp-16]
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov r12, rax
  cmp r12, 1
  jne .L128
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov qword ptr [rbp-40], rax
  mov rax, [rdx+16]
  mov qword ptr [rbp-56], rax
  mov rdx, rax
  mov rax, [rdx]
  mov rbx, rax
  cmp rbx, 1
  jne .L130
  mov rdx, [rbp-56]
  mov rax, [rdx+8]
  mov qword ptr [rbp-72], rax
  mov rax, [rdx+16]
  mov qword ptr [rbp-80], rax
  mov rdi, [rbp-40]
  call vuna_Vunac_x46_Frontend_x46_Cst_x46_finishFrame
  mov qword ptr [rbp-88], rax
  mov rax, [rbp-72]
  mov qword ptr [rbp-96], rax
  mov rdi, [rbp-88]
  mov rsi, rax
  call vuna_Vunac_x46_Frontend_x46_Cst_x46_pushInto
  mov qword ptr [rbp-104], rax
  mov rax, [rbp-80]
  mov qword ptr [rbp-112], rax
  call rt_alloc32
  mov qword ptr [rbp-120], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-104]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-112]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  jmp .L131
  .L130:
  test rbx, rbx
  jne .L132
  .L130x:
  mov rax, [rbp-40]
  mov qword ptr [rbp-128], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-136], rax
  call rt_alloc32
  mov qword ptr [rbp-144], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-128]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-136]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  jmp .L133
  .L132:
  lea rdi, [rip + .Llit_22]
  add rdi, 8
  mov rsi, rbx
  mov rdx, [rbp-56]
  call rt_trap_case
  .L133:
  .L131:
  jmp .L129
  .L128:
  test r12, r12
  jne .L134
  .L128x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L135
  .L134:
  lea rdi, [rip + .Llit_22]
  add rdi, 8
  mov rsi, r12
  mov rdx, [rbp-24]
  call rt_trap_case
  .L135:
  .L129:
  mov rsp, rbp
  pop rbp
  pop r12
  pop rbx
  ret
.globl vuna_Vunac_x46_Frontend_x46_Cst_x46_nestFrameCount
vuna_Vunac_x46_Frontend_x46_Cst_x46_nestFrameCount:
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 64
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-16], rdi
  .L136:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov rbx, rax
  cmp rbx, 1
  jne .L137
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov qword ptr [rbp-24], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-48], rax
  mov rax, 1
  mov qword ptr [rbp-56], rax
  mov rdi, [rbp-48]
  mov qword ptr [rbp-48], 0
  call vuna_Vunac_x46_Frontend_x46_Cst_x46_nestFrameCount
  mov qword ptr [rbp-64], rax
  mov rdi, [rbp-56]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp rt_add
  .L137:
  test rbx, rbx
  jne .L139
  .L137x:
  mov rax, 0
  jmp .L140
  .L139:
  lea rdi, [rip + .Llit_23]
  add rdi, 8
  mov rsi, rbx
  mov rdx, [rbp-24]
  mov qword ptr [rbp-24], 0
  call rt_trap_case
  .L140:
  .L138:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Vunac_x46_Frontend_x46_Cst_x46_closeAllFrames
vuna_Vunac_x46_Frontend_x46_Cst_x46_closeAllFrames:
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 96
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-96], 0
  mov qword ptr [rbp-88], 0
  mov qword ptr [rbp-80], 0
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-16], 0
  mov rbx, rdi
  mov qword ptr [rbp-24], rsi
  .L141:
  test rbx, rbx
  jg .L142
  .L141x:
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  jmp .L143
  .L142:
  mov rax, [rbp-24]
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 1
  jne .L144
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-64], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-72], rax
  cmp qword ptr [rbp-72], 1
  jne .L146
  mov rdx, [rbp-64]
  mov rax, [rdx+8]
  mov qword ptr [rbp-64], 0
  mov rax, [rdx+16]
  sub rbx, 1
  mov rdi, [rbp-24]
  mov qword ptr [rbp-24], 0
  call vuna_Vunac_x46_Frontend_x46_Cst_x46_closeTopFrame
  mov qword ptr [rbp-24], rax
  jmp .L141
  .L146:
  mov rax, [rbp-24]
  .L147:
  jmp .L145
  .L144:
  mov rax, [rbp-24]
  .L145:
  .L143:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Vunac_x46_Frontend_x46_Cst_x46_eventIndex
vuna_Vunac_x46_Frontend_x46_Cst_x46_eventIndex:
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 80
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L148:
  mov rax, [rbp-16]
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov rbx, rax
  cmp rbx, 2
  jne .L149
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  jmp .L150
  .L149:
  cmp rbx, 1
  jne .L151
  .L149x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov rax, [rdx+16]
  mov rax, 0
  jmp .L152
  .L151:
  test rbx, rbx
  jne .L153
  .L151x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov rax, [rdx+16]
  mov qword ptr [rbp-72], rax
  mov rax, [rdx+24]
  mov rax, [rbp-72]
  jmp .L154
  .L153:
  lea rdi, [rip + .Llit_25]
  add rdi, 8
  mov rsi, rbx
  mov rdx, [rbp-24]
  call rt_trap_case
  .L154:
  .L152:
  .L150:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Vunac_x46_Frontend_x46_Cst_x46_nestEvents_lam160
vuna_Vunac_x46_Frontend_x46_Cst_x46_nestEvents_lam160:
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
.globl vuna_Vunac_x46_Frontend_x46_Cst_x46_nestEvents_lam169
vuna_Vunac_x46_Frontend_x46_Cst_x46_nestEvents_lam169:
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
.globl vuna_Vunac_x46_Frontend_x46_Cst_x46_nestEvents
vuna_Vunac_x46_Frontend_x46_Cst_x46_nestEvents:
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 368
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-304], 0
  mov qword ptr [rbp-216], 0
  mov qword ptr [rbp-192], 0
  mov qword ptr [rbp-96], 0
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-16], rdi
  mov rbx, rsi
  mov qword ptr [rbp-32], rdx
  mov qword ptr [rbp-40], rcx
  .L155:
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-48], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-56], rax
  cmp qword ptr [rbp-56], 1
  jne .L156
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
  cmp qword ptr [rbp-88], 1
  jne .L158
  mov rdx, [rbp-80]
  mov rax, [rdx+8]
  mov qword ptr [rbp-80], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-104], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], rax
  mov rdi, [rbp-104]
  mov rsi, [rbp-32]
  mov qword ptr [rbp-32], 0
  call vuna_Vunac_x46_Frontend_x46_Cst_x46_attachSem
  mov qword ptr [rbp-32], rax
  mov rax, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov qword ptr [rbp-40], rax
  jmp .L155
  .L158:
  mov rdi, [rbp-64]
  call vuna_Vunac_x46_Frontend_x46_Cst_x46_eventIndex
  mov qword ptr [rbp-112], rax
  sub rax, rbx
  mov qword ptr [rbp-120], rax
  mov rdi, rax
  mov rsi, [rbp-16]
  call vuna_Base_x46_Data_x46_List_x46_drop
  mov qword ptr [rbp-128], rax
  lea rax, [rip + vuna_static_vuna_Vunac_x46_Frontend_x46_Cst_x46_nestEvents_lam160_1]
  mov qword ptr [rbp-136], rax
  mov rdi, [rbp-120]
  mov rsi, [rbp-16]
  mov qword ptr [rbp-16], 0
  call vuna_Base_x46_Data_x46_List_x46_take
  mov qword ptr [rbp-144], rax
  mov rdi, [rbp-136]
  mov rsi, rax
  call vuna_Base_x46_Data_x46_List_x46_map
  mov qword ptr [rbp-152], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-160], rax
  mov rdi, [rbp-152]
  mov rsi, rax
  call vuna_Vunac_x46_Frontend_x46_Cst_x46_pushLeaves
  mov qword ptr [rbp-168], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-176], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-184], rax
  cmp qword ptr [rbp-184], 1
  jne .L161
  mov rdx, [rbp-176]
  mov rax, [rdx+8]
  mov qword ptr [rbp-176], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-200], rax
  mov rax, [rbp-128]
  mov qword ptr [rbp-128], 0
  mov qword ptr [rbp-16], rax
  mov rax, [rbp-112]
  mov qword ptr [rbp-112], 0
  mov rbx, rax
  mov rdi, [rbp-200]
  mov rsi, [rbp-168]
  mov qword ptr [rbp-168], 0
  call vuna_Vunac_x46_Frontend_x46_Cst_x46_attachSem
  mov qword ptr [rbp-32], rax
  mov rax, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov qword ptr [rbp-40], rax
  jmp .L155
  .L161:
  cmp qword ptr [rbp-184], 0
  jne .L163
  .L161x:
  mov rdx, [rbp-176]
  mov rax, [rdx+8]
  mov qword ptr [rbp-208], rax
  mov rax, [rdx+16]
  mov qword ptr [rbp-176], 0
  mov rax, [rdx+24]
  mov qword ptr [rbp-224], rax
  mov rax, [rbp-128]
  mov qword ptr [rbp-16], rax
  mov rax, [rbp-112]
  mov qword ptr [rbp-112], 0
  mov rbx, rax
  mov rax, [rbp-208]
  mov qword ptr [rbp-232], rax
  mov rax, [rbp-224]
  mov qword ptr [rbp-240], rax
  mov rdi, [rip + rt_caf_Vunac_x46_Frontend_x46_Cst_x46_degenerateSpan]
  mov rsi, [rbp-128]
  mov qword ptr [rbp-128], 0
  call vuna_Vunac_x46_Frontend_x46_Cst_x46_headSpan
  mov qword ptr [rbp-248], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-256], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-264], rax
  mov rdi, 40
  call rt_alloc_fast
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-272], rax
  mov rax, [rbp-232]
  mov rdx, [rbp-272]
  mov qword ptr [rdx], rax
  mov rax, [rbp-240]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-248]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-256]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-264]
  mov qword ptr [rdx+32], rax
  mov qword ptr [rbp-280], rdx
  mov rax, [rbp-168]
  mov qword ptr [rbp-168], 0
  mov qword ptr [rbp-288], rax
  call rt_alloc32
  mov qword ptr [rbp-296], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-280]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-288]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-32], rdx
  mov rax, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov qword ptr [rbp-40], rax
  jmp .L155
  .L163:
  cmp qword ptr [rbp-184], 2
  jne .L165
  .L163x:
  mov rdx, [rbp-176]
  mov qword ptr [rbp-176], 0
  mov rax, [rdx+8]
  mov rax, [rbp-128]
  mov qword ptr [rbp-128], 0
  mov qword ptr [rbp-16], rax
  mov rax, [rbp-112]
  mov qword ptr [rbp-112], 0
  mov rbx, rax
  mov rdi, [rbp-168]
  mov qword ptr [rbp-168], 0
  call vuna_Vunac_x46_Frontend_x46_Cst_x46_closeTopFrame
  mov qword ptr [rbp-32], rax
  mov rax, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov qword ptr [rbp-40], rax
  jmp .L155
  .L165:
  lea rdi, [rip + .Llit_26]
  add rdi, 8
  mov rsi, [rbp-184]
  mov rdx, [rbp-176]
  mov qword ptr [rbp-176], 0
  call rt_trap_case
  .L166:
  .L164:
  .L162:
  .L159:
  jmp .L157
  .L156:
  cmp qword ptr [rbp-56], 0
  jne .L167
  .L156x:
  mov rdi, [rbp-32]
  call vuna_Vunac_x46_Frontend_x46_Cst_x46_nestFrameCount
  mov qword ptr [rbp-312], rax
  mov rax, 1
  mov qword ptr [rbp-320], rax
  mov rdi, [rbp-312]
  mov qword ptr [rbp-312], 0
  mov rsi, rax
  call rt_add
  mov qword ptr [rbp-328], rax
  lea rax, [rip + vuna_static_vuna_Vunac_x46_Frontend_x46_Cst_x46_nestEvents_lam169_1]
  mov qword ptr [rbp-336], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-344], rax
  mov rdi, [rbp-336]
  mov qword ptr [rbp-336], 0
  mov rsi, rax
  mov qword ptr [rbp-344], 0
  call vuna_Base_x46_Data_x46_List_x46_map
  mov qword ptr [rbp-352], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-360], rax
  mov rdi, [rbp-352]
  mov qword ptr [rbp-352], 0
  mov rsi, rax
  mov qword ptr [rbp-360], 0
  call vuna_Vunac_x46_Frontend_x46_Cst_x46_pushLeaves
  mov qword ptr [rbp-368], rax
  mov rdi, [rbp-328]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Vunac_x46_Frontend_x46_Cst_x46_closeAllFrames
  .L167:
  lea rdi, [rip + .Llit_26]
  add rdi, 8
  mov rsi, [rbp-56]
  mov rdx, [rbp-48]
  mov qword ptr [rbp-48], 0
  call rt_trap_case
  .L168:
  .L157:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Vunac_x46_Frontend_x46_Cst_x46_finishRoot
vuna_Vunac_x46_Frontend_x46_Cst_x46_finishRoot:
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 208
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L170:
  mov rax, [rbp-24]
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rbx, [rdx]
  test rbx, rbx
  jne .L171
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-48], rax
  mov rax, 0
  mov qword ptr [rbp-56], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-64], rax
  mov rax, [rip + rt_caf_Vunac_x46_Frontend_x46_Cst_x46_emptyCstSurface]
  mov qword ptr [rbp-72], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-80], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-88], rax
  mov rdi, 56
  call rt_alloc_fast
  mov qword ptr [rbp-96], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-48]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-56]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-64]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-72]
  mov qword ptr [rdx+32], rax
  mov rax, [rbp-80]
  mov qword ptr [rdx+40], rax
  mov rax, [rbp-88]
  mov qword ptr [rdx+48], rax
  mov rax, rdx
  jmp .L172
  .L171:
  cmp rbx, 1
  jne .L173
  .L171x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-104], rax
  mov rax, [rdx+16]
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-120], rax
  mov rax, [rbp-104]
  mov qword ptr [rbp-128], rax
  mov rdx, rax
  mov rax, [rdx+8]
  mov qword ptr [rbp-136], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-144], rax
  mov rax, [rip + rt_caf_Vunac_x46_Frontend_x46_Cst_x46_emptyCstSurface]
  mov qword ptr [rbp-152], rax
  mov rax, [rbp-104]
  mov qword ptr [rbp-160], rax
  mov rdx, rax
  mov rax, [rdx+32]
  mov qword ptr [rbp-168], rax
  mov rax, [rbp-104]
  mov qword ptr [rbp-176], rax
  mov rdx, rax
  mov rax, [rdx+24]
  mov qword ptr [rbp-184], rax
  mov rdi, rax
  call vuna_Base_x46_Data_x46_List_x46_reverse
  mov qword ptr [rbp-192], rax
  mov rdi, 56
  call rt_alloc_fast
  mov qword ptr [rbp-200], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-120]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-136]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-144]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-152]
  mov qword ptr [rdx+32], rax
  mov rax, [rbp-168]
  mov qword ptr [rdx+40], rax
  mov rax, [rbp-192]
  mov qword ptr [rdx+48], rax
  mov rax, rdx
  jmp .L174
  .L173:
  lea rdi, [rip + .Llit_27]
  add rdi, 8
  mov rsi, rbx
  mov rdx, [rbp-32]
  call rt_trap_case
  .L174:
  .L172:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Vunac_x46_Frontend_x46_Cst_x46_tokenSpanOf
vuna_Vunac_x46_Frontend_x46_Cst_x46_tokenSpanOf:
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .p2align 4
  .L175:
  mov rax, [rbp-16]
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx+16]
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Frontend_x46_Cst_x46_tokensSpan
vuna_Vunac_x46_Frontend_x46_Cst_x46_tokensSpan:
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 112
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L176:
  mov rax, [rbp-16]
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov rbx, rax
  cmp rbx, 1
  jne .L177
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov qword ptr [rbp-40], rax
  mov rax, [rdx+16]
  mov qword ptr [rbp-48], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-56], rax
  mov rdx, rax
  mov rax, [rdx+16]
  mov qword ptr [rbp-64], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-72], rax
  mov rdx, rax
  mov rax, [rdx+16]
  mov qword ptr [rbp-80], rax
  lea rax, [rip + vuna_static_vuna_gv_Vunac_x46_Frontend_x46_Cst_x46_tokenSpanOf_1]
  mov qword ptr [rbp-88], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-96], rax
  mov rdi, [rbp-88]
  mov rsi, rax
  call vuna_Base_x46_Data_x46_List_x46_map
  mov qword ptr [rbp-104], rax
  mov rdi, [rbp-80]
  mov rsi, rax
  call vuna_Vunac_x46_Frontend_x46_Cst_x46_lastSpanOfList
  mov qword ptr [rbp-112], rax
  mov rdi, [rbp-64]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Vunac_x46_Frontend_x46_Cst_x46_spanFrom
  .L177:
  test rbx, rbx
  jne .L179
  .L177x:
  mov rax, [rip + rt_caf_Vunac_x46_Frontend_x46_Cst_x46_degenerateSpan]
  jmp .L180
  .L179:
  lea rdi, [rip + .Llit_28]
  add rdi, 8
  mov rsi, rbx
  mov rdx, [rbp-24]
  call rt_trap_case
  .L180:
  .L178:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Vunac_x46_Frontend_x46_Cst_x46_nestToTree
vuna_Vunac_x46_Frontend_x46_Cst_x46_nestToTree:
  push rbp
  mov rbp, rsp
  sub rsp, 160
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L181:
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-32], rax
  mov rax, 0
  mov qword ptr [rbp-40], rax
  mov rdi, [rip + rt_caf_Vunac_x46_Frontend_x46_Cst_x46_degenerateSpan]
  mov rsi, [rbp-16]
  call vuna_Vunac_x46_Frontend_x46_Cst_x46_headSpan
  mov qword ptr [rbp-48], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-56], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-64], rax
  mov rdi, 40
  call rt_alloc_fast
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-32]
  mov rdx, [rbp-72]
  mov qword ptr [rdx], rax
  mov rax, [rbp-40]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-48]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-56]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-64]
  mov qword ptr [rdx+32], rax
  mov qword ptr [rbp-80], rdx
  mov rax, [rbp-16]
  mov qword ptr [rbp-88], rax
  mov rax, 0
  mov qword ptr [rbp-96], rax
  mov rax, [rbp-80]
  mov qword ptr [rbp-104], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-112], rax
  call rt_alloc32
  mov qword ptr [rbp-120], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-104]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-112]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-128], rdx
  mov rax, [rbp-24]
  mov qword ptr [rbp-136], rax
  mov rdi, [rbp-88]
  mov rsi, [rbp-96]
  mov rdx, [rbp-128]
  mov rcx, rax
  call vuna_Vunac_x46_Frontend_x46_Cst_x46_nestEvents
  mov qword ptr [rbp-144], rax
  mov rdi, [rbp-16]
  call vuna_Vunac_x46_Frontend_x46_Cst_x46_tokensSpan
  mov qword ptr [rbp-152], rax
  mov rdi, rax
  mov rsi, [rbp-144]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vunac_x46_Frontend_x46_Cst_x46_finishRoot
.globl vuna_Vunac_x46_Frontend_x46_Cst_x46_holeRootOf
vuna_Vunac_x46_Frontend_x46_Cst_x46_holeRootOf:
  push rbp
  mov rbp, rsp
  sub rsp, 80
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L182:
  mov rdi, [rbp-16]
  call vuna_Vunac_x46_Frontend_x46_Cst_x46_nodeChildren
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 1
  jne .L183
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-48], rax
  mov rdx, [rdx+16]
  mov rax, [rdx]
  mov qword ptr [rbp-72], rax
  cmp qword ptr [rbp-72], 0
  jne .L185
  mov rax, [rbp-48]
  jmp .L186
  .L185:
  mov rax, [rbp-16]
  .L186:
  jmp .L184
  .L183:
  mov rax, [rbp-16]
  .L184:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Frontend_x46_Cst_x46_lookupHoleTrees
vuna_Vunac_x46_Frontend_x46_Cst_x46_lookupHoleTrees:
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 96
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], 0
  mov rbx, rdi
  mov qword ptr [rbp-24], rsi
  .L187:
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 1
  jne .L188
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-48], rax
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-56], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-64], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-72], rax
  mov rax, [rdx+8]
  mov qword ptr [rbp-80], rax
  mov rax, [rbp-72]
  cmp rax, rbx
  jne .L190
  mov rax, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov qword ptr [rbp-88], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-96], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-96], 0
  jmp .L191
  .L190:
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-24], rax
  jmp .L187
  .L191:
  jmp .L189
  .L188:
  cmp qword ptr [rbp-40], 0
  jne .L192
  .L188x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L193
  .L192:
  lea rdi, [rip + .Llit_30]
  add rdi, 8
  mov rsi, [rbp-40]
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  call rt_trap_case
  .L193:
  .L189:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Vunac_x46_Frontend_x46_Cst_x46_emptyKey
vuna_Vunac_x46_Frontend_x46_Cst_x46_emptyKey:
  mov rax, -1
  ret
.globl vuna_Vunac_x46_Frontend_x46_Cst_x46_emptyParenTable
vuna_Vunac_x46_Frontend_x46_Cst_x46_emptyParenTable:
  push rbp
  mov rbp, rsp
  sub rsp, 112
  mov qword ptr [rbp-8], 0
  mov rax, [rip + rt_caf_Hashable_6a959e8f52297980_Core_x36_46_x36_Int]
  mov qword ptr [rbp-16], rax
  mov rax, [rip + rt_caf_Eq_e3b81211eb806eeb_Core_x36_46_x36_Int]
  mov qword ptr [rbp-24], rax
  mov rax, [rip + rt_caf_Vunac_x46_Frontend_x46_Cst_x46_emptyKey]
  mov qword ptr [rbp-32], rax
  mov rax, [rip + rt_caf_Eq_e3b81211eb806eeb_Core_x36_46_x36_Int]
  mov qword ptr [rbp-40], rax
  mov rax, [rip + rt_caf_Vunac_x46_Frontend_x46_Cst_x46_emptyKey]
  mov qword ptr [rbp-48], rax
  mov rax, 0
  mov qword ptr [rbp-56], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-64], rax
  mov rax, [rbp-48]
  mov rdx, [rbp-64]
  mov qword ptr [rdx], rax
  mov rax, [rbp-56]
  mov qword ptr [rdx+8], rax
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
  mov rax, rdx
  mov qword ptr [rbp-96], rax
  mov rdi, [rbp-40]
  mov rsi, rax
  call vuna_Base_x46_Container_x46_HashMap_x46_fromList_x36_s9573
  mov qword ptr [rbp-104], rax
  mov rdi, [rbp-16]
  mov rsi, [rbp-24]
  mov rdx, [rbp-32]
  mov rcx, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Base_x46_Container_x46_HashMap_x46_remove
.globl vuna_Vunac_x46_Frontend_x46_Cst_x46_emptyFixityFacts
vuna_Vunac_x46_Frontend_x46_Cst_x46_emptyFixityFacts:
  push rbp
  mov rbp, rsp
  sub rsp, 48
  mov qword ptr [rbp-8], 0
  mov rax, [rip + rt_caf_Vunac_x46_Frontend_x46_Cst_x46_emptyParenTable]
  mov qword ptr [rbp-16], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-24], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-32], rax
  call rt_alloc32
  mov qword ptr [rbp-40], rax
  mov rax, [rbp-16]
  mov rdx, [rbp-40]
  mov qword ptr [rdx], rax
  mov rax, [rbp-24]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-32]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Frontend_x46_Cst_x46_parenDepthOfFacts
vuna_Vunac_x46_Frontend_x46_Cst_x46_parenDepthOfFacts:
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 80
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L194:
  mov rax, [rip + rt_caf_Eq_e3b81211eb806eeb_Core_x36_46_x36_Int]
  mov qword ptr [rbp-32], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-40], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-48], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-56], rax
  mov rdi, [rbp-32]
  mov rsi, [rbp-40]
  mov rdx, rax
  call vuna_Base_x46_Container_x46_HashMap_x46_lookup_x36_s9572
  mov qword ptr [rbp-64], rax
  mov rdx, rax
  mov rax, [rdx]
  mov rbx, rax
  cmp rbx, 1
  jne .L195
  mov rdx, [rbp-64]
  mov rax, [rdx+8]
  jmp .L196
  .L195:
  test rbx, rbx
  jne .L197
  .L195x:
  mov rax, 0
  jmp .L198
  .L197:
  lea rdi, [rip + .Llit_31]
  add rdi, 8
  mov rsi, rbx
  mov rdx, [rbp-64]
  call rt_trap_case
  .L198:
  .L196:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Vunac_x46_Frontend_x46_Cst_x46_lookupBacktick
vuna_Vunac_x46_Frontend_x46_Cst_x46_lookupBacktick:
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 80
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-80], 0
  mov qword ptr [rbp-72], 0
  mov qword ptr [rbp-16], 0
  mov rbx, rdi
  mov qword ptr [rbp-24], rsi
  .L199:
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 1
  jne .L200
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-48], rax
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-56], rax
  mov rdi, [rbp-48]
  call vuna_Base_x46_Data_x46_Tuple_x46_Ops_x46_firstOf
  mov qword ptr [rbp-64], rax
  mov r11, rbx
  mov rdi, rax
  mov rsi, r11
  call rt_eq_int
  test rax, rax
  je .L202
  mov rdi, [rbp-48]
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Base_x46_Data_x46_Tuple_x46_Ops_x46_secondOf
  .L202:
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-24], rax
  jmp .L199
  .L200:
  cmp qword ptr [rbp-40], 0
  jne .L204
  .L200x:
  mov rax, 0
  jmp .L205
  .L204:
  lea rdi, [rip + .Llit_32]
  add rdi, 8
  mov rsi, [rbp-40]
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  call rt_trap_case
  .L205:
  .L201:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Vunac_x46_Frontend_x46_Cst_x46_backtickOfFacts
vuna_Vunac_x46_Frontend_x46_Cst_x46_backtickOfFacts:
  push rbp
  mov rbp, rsp
  sub rsp, 48
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .p2align 4
  .L206:
  mov rax, [rbp-24]
  mov qword ptr [rbp-32], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-40], rax
  mov rdx, rax
  mov rax, [rdx+8]
  mov qword ptr [rbp-48], rax
  mov rdi, [rbp-32]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vunac_x46_Frontend_x46_Cst_x46_lookupBacktick
.globl vuna_Vunac_x46_Frontend_x46_Cst_x46_lookupSection
vuna_Vunac_x46_Frontend_x46_Cst_x46_lookupSection:
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 96
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-96], 0
  mov qword ptr [rbp-72], 0
  mov qword ptr [rbp-16], 0
  mov rbx, rdi
  mov qword ptr [rbp-24], rsi
  .L207:
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 1
  jne .L208
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-48], rax
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-56], rax
  mov rdi, [rbp-48]
  call vuna_Base_x46_Data_x46_Tuple_x46_Ops_x46_firstOf
  mov qword ptr [rbp-64], rax
  mov r11, rbx
  mov rdi, rax
  mov rsi, r11
  call rt_eq_int
  test rax, rax
  je .L210
  mov rdi, [rbp-48]
  mov qword ptr [rbp-48], 0
  call vuna_Base_x46_Data_x46_Tuple_x46_Ops_x46_secondOf
  mov qword ptr [rbp-80], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-88], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-88], 0
  jmp .L211
  .L210:
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-24], rax
  jmp .L207
  .L211:
  jmp .L209
  .L208:
  cmp qword ptr [rbp-40], 0
  jne .L212
  .L208x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L213
  .L212:
  lea rdi, [rip + .Llit_33]
  add rdi, 8
  mov rsi, [rbp-40]
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  call rt_trap_case
  .L213:
  .L209:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Vunac_x46_Frontend_x46_Cst_x46_sectionOfFacts
vuna_Vunac_x46_Frontend_x46_Cst_x46_sectionOfFacts:
  push rbp
  mov rbp, rsp
  sub rsp, 48
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .p2align 4
  .L214:
  mov rdi, [rbp-24]
  call vuna_Vunac_x46_Base_x46_Loc_x46_spanStartOffset
  mov qword ptr [rbp-32], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-40], rax
  mov rdx, rax
  mov rax, [rdx+16]
  mov qword ptr [rbp-48], rax
  mov rdi, [rbp-32]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vunac_x46_Frontend_x46_Cst_x46_lookupSection
.globl vuna_Vunac_x46_Frontend_x46_Cst_x46_lookupInterp
vuna_Vunac_x46_Frontend_x46_Cst_x46_lookupInterp:
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 80
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-80], 0
  mov qword ptr [rbp-72], 0
  mov qword ptr [rbp-16], 0
  mov rbx, rdi
  mov qword ptr [rbp-24], rsi
  .L215:
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 1
  jne .L216
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-48], rax
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-56], rax
  mov rdi, [rbp-48]
  call vuna_Base_x46_Data_x46_Tuple_x46_Ops_x46_firstOf
  mov qword ptr [rbp-64], rax
  mov r11, rbx
  mov rdi, rax
  mov rsi, r11
  call rt_eq_int
  test rax, rax
  je .L218
  mov rdi, [rbp-48]
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Base_x46_Data_x46_Tuple_x46_Ops_x46_secondOf
  .L218:
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-24], rax
  jmp .L215
  .L216:
  cmp qword ptr [rbp-40], 0
  jne .L220
  .L216x:
  mov rax, 0
  jmp .L221
  .L220:
  lea rdi, [rip + .Llit_34]
  add rdi, 8
  mov rsi, [rbp-40]
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  call rt_trap_case
  .L221:
  .L217:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Vunac_x46_Frontend_x46_Cst_x46_applySurfaceTree
vuna_Vunac_x46_Frontend_x46_Cst_x46_applySurfaceTree:
  push rbx
  push r12
  push r13
  push r14
  push rbp
  mov rbp, rsp
  sub rsp, 432
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-432], 0
  mov qword ptr [rbp-408], 0
  mov qword ptr [rbp-256], 0
  mov qword ptr [rbp-248], 0
  mov qword ptr [rbp-152], 0
  mov qword ptr [rbp-144], 0
  mov qword ptr [rbp-136], 0
  mov qword ptr [rbp-104], 0
  mov qword ptr [rbp-88], 0
  mov qword ptr [rbp-72], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  mov qword ptr [rbp-40], rcx
  mov qword ptr [rbp-48], r8
  mov qword ptr [rbp-56], r9
  .L222:
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-64], rax
  mov rdx, rax
  mov rax, [rdx]
  mov r14, rax
  cmp r14, 1
  jne .L223
  mov rdx, [rbp-64]
  mov rax, [rdx+8]
  mov qword ptr [rbp-80], rax
  mov rbx, [rdx+16]
  mov rax, [rdx+24]
  mov qword ptr [rbp-96], rax
  mov rax, [rdx+32]
  mov rax, [rdx+40]
  mov qword ptr [rbp-112], rax
  mov qword ptr [rbp-64], 0
  mov rax, [rdx+48]
  mov qword ptr [rbp-120], rax
  mov rdi, [rip + rt_caf_Eq_e3b81211eb806eeb_Core_x36_46_x36_Int]
  mov rsi, rbx
  mov rdx, [rbp-16]
  call vuna_Base_x46_Container_x46_HashMap_x46_lookup_x36_s9572
  mov qword ptr [rbp-128], rax
  mov rdx, rax
  mov rax, [rdx]
  mov r13, rax
  cmp r13, 1
  jne .L225
  mov rdx, [rbp-128]
  mov qword ptr [rbp-128], 0
  mov rax, [rdx+8]
  jmp .L226
  .L225:
  test r13, r13
  jne .L227
  .L225x:
  mov rax, 0
  jmp .L228
  .L227:
  lea rdi, [rip + .Llit_35]
  add rdi, 8
  mov rsi, r13
  mov rdx, [rbp-128]
  mov qword ptr [rbp-128], 0
  call rt_trap_case
  .L228:
  .L226:
  mov qword ptr [rbp-160], rax
  mov rdi, rbx
  mov rsi, [rbp-24]
  call vuna_Vunac_x46_Frontend_x46_Cst_x46_lookupBacktick
  mov qword ptr [rbp-168], rax
  mov rdi, [rbp-96]
  call vuna_Vunac_x46_Base_x46_Loc_x46_spanStartOffset
  mov qword ptr [rbp-176], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-184], rax
  mov rdi, [rbp-176]
  mov qword ptr [rbp-176], 0
  mov rsi, rax
  mov qword ptr [rbp-184], 0
  call vuna_Vunac_x46_Frontend_x46_Cst_x46_lookupSection
  mov qword ptr [rbp-192], rax
  mov rdi, [rbp-96]
  call vuna_Vunac_x46_Base_x46_Loc_x46_spanStartOffset
  mov qword ptr [rbp-200], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-208], rax
  mov rdi, [rbp-200]
  mov qword ptr [rbp-200], 0
  mov rsi, rax
  mov qword ptr [rbp-208], 0
  call vuna_Vunac_x46_Frontend_x46_Cst_x46_lookupInterp
  test rax, rax
  je .L229
  mov rax, 1
  mov qword ptr [rbp-216], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-224], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-216]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-224], 0
  jmp .L230
  .L229:
  lea rax, [rip + rt_zero_ctor]
  .L230:
  mov qword ptr [rbp-232], rax
  mov rdi, rbx
  mov rsi, [rbp-48]
  call vuna_Vunac_x46_Frontend_x46_Cst_x46_lookupHoleTrees
  mov qword ptr [rbp-240], rax
  mov rdx, rax
  mov rax, [rdx]
  mov r12, rax
  cmp r12, 1
  jne .L231
  mov rdx, [rbp-240]
  mov qword ptr [rbp-240], 0
  mov rax, [rdx+8]
  jmp .L232
  .L231:
  test r12, r12
  jne .L233
  .L231x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L234
  .L233:
  lea rdi, [rip + .Llit_35]
  add rdi, 8
  mov rsi, r12
  mov rdx, [rbp-240]
  mov qword ptr [rbp-240], 0
  call rt_trap_case
  .L234:
  .L232:
  mov qword ptr [rbp-264], rax
  mov rdi, 40
  call rt_alloc_fast
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-272], rax
  mov rax, [rbp-160]
  mov qword ptr [rbp-160], 0
  mov rdx, [rbp-272]
  mov qword ptr [rdx], rax
  mov rax, [rbp-168]
  mov qword ptr [rbp-168], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-192]
  mov qword ptr [rbp-192], 0
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-232]
  mov qword ptr [rbp-232], 0
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-264]
  mov qword ptr [rbp-264], 0
  mov qword ptr [rdx+32], rax
  mov rax, rdx
  mov qword ptr [rbp-272], 0
  mov qword ptr [rbp-280], rax
  mov rax, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov qword ptr [rbp-288], rax
  mov qword ptr [rbp-296], rbx
  mov rax, [rbp-96]
  mov qword ptr [rbp-96], 0
  mov qword ptr [rbp-304], rax
  mov rax, [rbp-280]
  mov qword ptr [rbp-280], 0
  mov qword ptr [rbp-312], rax
  mov rax, [rbp-112]
  mov qword ptr [rbp-112], 0
  mov qword ptr [rbp-320], rax
  lea rax, [rip + vuna_static_vuna_gv_Vunac_x46_Frontend_x46_Cst_x46_applySurfaceTree_6]
  mov qword ptr [rbp-328], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-336], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-344], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-352], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-360], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-368], rax
  mov rax, [rbp-328]
  mov rax, [rax+8]
  cmp rax, 5
  jne .L235
  mov rsi, [rbp-336]
  mov qword ptr [rbp-336], 0
  mov rdx, [rbp-344]
  mov qword ptr [rbp-344], 0
  mov rcx, [rbp-352]
  mov qword ptr [rbp-352], 0
  mov r8, [rbp-360]
  mov qword ptr [rbp-360], 0
  mov r9, [rbp-368]
  mov qword ptr [rbp-368], 0
  mov rdi, [rbp-328]
  mov qword ptr [rbp-328], 0
  mov r11, [rdi]
  call r11
  jmp .L236
  .L235:
  sub rsp, 8
  mov rax, [rbp-368]
  push rax
  mov rax, [rbp-360]
  push rax
  mov rax, [rbp-352]
  push rax
  mov rax, [rbp-344]
  push rax
  mov rax, [rbp-336]
  push rax
  mov rdx, rsp
  mov rsi, 5
  mov rdi, [rbp-328]
  call rt_apply
  add rsp, 48
  .L236:
  mov qword ptr [rbp-376], rax
  mov rax, [rbp-120]
  mov qword ptr [rbp-120], 0
  mov qword ptr [rbp-384], rax
  mov rdi, [rbp-376]
  mov qword ptr [rbp-376], 0
  mov rsi, rax
  mov qword ptr [rbp-384], 0
  call vuna_Base_x46_Data_x46_List_x46_map
  mov qword ptr [rbp-392], rax
  mov rdi, 56
  call rt_alloc_fast
  mov qword ptr [rbp-400], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-288]
  mov qword ptr [rbp-288], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-296]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-304]
  mov qword ptr [rbp-304], 0
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-312]
  mov qword ptr [rbp-312], 0
  mov qword ptr [rdx+32], rax
  mov rax, [rbp-320]
  mov qword ptr [rbp-320], 0
  mov qword ptr [rdx+40], rax
  mov rax, [rbp-392]
  mov qword ptr [rbp-392], 0
  mov qword ptr [rdx+48], rax
  mov rax, rdx
  mov qword ptr [rbp-400], 0
  jmp .L224
  .L223:
  test r14, r14
  jne .L237
  .L223x:
  mov rdx, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-416], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-424], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-416]
  mov qword ptr [rbp-416], 0
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-424], 0
  jmp .L238
  .L237:
  lea rdi, [rip + .Llit_35]
  add rdi, 8
  mov rsi, r14
  mov rdx, [rbp-64]
  mov qword ptr [rbp-64], 0
  call rt_trap_case
  .L238:
  .L224:
  mov rsp, rbp
  pop rbp
  pop r14
  pop r13
  pop r12
  pop rbx
  ret
.globl vuna_Vunac_x46_Frontend_x46_Cst_x46_nestToTreeWithSurface
vuna_Vunac_x46_Frontend_x46_Cst_x46_nestToTreeWithSurface:
  push rbp
  mov rbp, rsp
  sub rsp, 128
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  mov qword ptr [rbp-40], rcx
  mov qword ptr [rbp-48], r8
  mov qword ptr [rbp-56], r9
  mov rax, [rbp+16]
  mov qword ptr [rbp-64], rax
  .L239:
  mov rdi, [rip + rt_caf_Eq_e3b81211eb806eeb_Core_x36_46_x36_Int]
  mov rsi, [rbp-32]
  call vuna_Base_x46_Container_x46_HashMap_x46_fromList_x36_s9573
  mov qword ptr [rbp-80], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-88], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-96], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-104], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-112], rax
  mov rdi, [rbp-16]
  mov rsi, [rbp-24]
  call vuna_Vunac_x46_Frontend_x46_Cst_x46_nestToTree
  mov qword ptr [rbp-120], rax
  mov rdi, [rbp-80]
  mov rsi, [rbp-88]
  mov rdx, [rbp-96]
  mov rcx, [rbp-104]
  mov r8, [rbp-112]
  mov r9, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vunac_x46_Frontend_x46_Cst_x46_applySurfaceTree
.globl vuna_Vunac_x46_Frontend_x46_Cst_x46_emptyFactEntries
vuna_Vunac_x46_Frontend_x46_Cst_x46_emptyFactEntries:
  push rbp
  mov rbp, rsp
  sub rsp, 48
  mov qword ptr [rbp-8], 0
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-16], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-24], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-32], rax
  call rt_alloc32
  mov qword ptr [rbp-40], rax
  mov rax, [rbp-16]
  mov rdx, [rbp-40]
  mov qword ptr [rdx], rax
  mov rax, [rbp-24]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-32]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Frontend_x46_Cst_x46_factsGo
vuna_Vunac_x46_Frontend_x46_Cst_x46_factsGo:
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  .p2align 4
  .L240:
  mov rax, [rbp-16]
  test rax, rax
  jg .L241
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  jmp .L242
  .L241:
  mov rdi, [rbp-16]
  mov rsi, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rdx, [rbp-32]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vunac_x46_Frontend_x46_Cst_x46_factsStep
  .L242:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Frontend_x46_Cst_x46_factsStep
vuna_Vunac_x46_Frontend_x46_Cst_x46_factsStep:
  push rbx
  push r12
  push rbp
  mov rbp, rsp
  sub rsp, 544
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-544], 0
  mov qword ptr [rbp-536], 0
  mov qword ptr [rbp-472], 0
  mov qword ptr [rbp-408], 0
  mov qword ptr [rbp-400], 0
  mov qword ptr [rbp-368], 0
  mov qword ptr [rbp-336], 0
  mov qword ptr [rbp-328], 0
  mov qword ptr [rbp-264], 0
  mov qword ptr [rbp-224], 0
  mov qword ptr [rbp-216], 0
  mov qword ptr [rbp-208], 0
  mov qword ptr [rbp-96], 0
  mov qword ptr [rbp-88], 0
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  .L243:
  mov rax, [rbp-24]
  mov qword ptr [rbp-40], rax
  mov rdx, rax
  mov rax, [rdx]
  mov r12, rax
  cmp r12, 1
  jne .L244
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov rax, [rdx+16]
  mov qword ptr [rbp-64], rax
  mov rax, [rdx+24]
  mov qword ptr [rbp-72], rax
  mov rax, [rdx+32]
  mov qword ptr [rbp-80], rax
  mov rax, [rdx+40]
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+48]
  mov rax, [rbp-80]
  mov qword ptr [rbp-104], rax
  mov rdx, rax
  mov qword ptr [rbp-104], 0
  mov rax, [rdx]
  mov qword ptr [rbp-112], rax
  mov rax, 0
  mov qword ptr [rbp-120], rax
  mov rdi, [rbp-112]
  mov rsi, rax
  call rt_gt_int
  test rax, rax
  je .L246
  mov rax, [rbp-32]
  mov qword ptr [rbp-128], rax
  call rt_alloc32
  mov qword ptr [rbp-136], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-144], rax
  mov rax, [rbp-80]
  mov qword ptr [rbp-152], rax
  mov rdx, rax
  mov qword ptr [rbp-152], 0
  mov rax, [rdx]
  mov qword ptr [rbp-160], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-168], rax
  mov rax, [rbp-144]
  mov rdx, [rbp-168]
  mov qword ptr [rdx], rax
  mov rax, [rbp-160]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-168], 0
  mov qword ptr [rbp-176], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-184], rax
  mov rdx, rax
  mov qword ptr [rbp-184], 0
  mov rax, [rdx]
  mov qword ptr [rbp-192], rax
  call rt_alloc32
  mov qword ptr [rbp-200], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-176]
  mov qword ptr [rbp-176], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-192]
  mov qword ptr [rbp-192], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-200], 0
  mov rdx, [rbp-136]
  mov qword ptr [rdx], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-128]
  mov rax, [rdx+8]
  mov rdx, [rbp-136]
  mov qword ptr [rdx+8], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-128]
  mov qword ptr [rbp-128], 0
  mov rax, [rdx+16]
  mov rdx, [rbp-136]
  mov qword ptr [rdx+16], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rax, [rbp-136]
  mov qword ptr [rbp-136], 0
  jmp .L247
  .L246:
  mov rax, [rbp-32]
  .L247:
  mov qword ptr [rbp-232], rax
  mov rax, [rbp-80]
  mov qword ptr [rbp-240], rax
  mov rdx, rax
  mov qword ptr [rbp-240], 0
  mov rax, [rdx+8]
  test rax, rax
  je .L248
  mov rax, [rbp-232]
  mov qword ptr [rbp-248], rax
  call rt_alloc32
  mov qword ptr [rbp-256], rax
  mov rdx, [rbp-248]
  mov rax, [rdx]
  mov rdx, [rbp-256]
  mov qword ptr [rdx], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rax, [rbp-64]
  mov qword ptr [rbp-272], rax
  mov rax, 1
  mov qword ptr [rbp-280], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-288], rax
  mov rax, [rbp-272]
  mov rdx, [rbp-288]
  mov qword ptr [rdx], rax
  mov rax, [rbp-280]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-288], 0
  mov qword ptr [rbp-296], rax
  mov rax, [rbp-232]
  mov qword ptr [rbp-232], 0
  mov qword ptr [rbp-304], rax
  mov rdx, rax
  mov qword ptr [rbp-304], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-312], rax
  call rt_alloc32
  mov qword ptr [rbp-320], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-296]
  mov qword ptr [rbp-296], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-312]
  mov qword ptr [rbp-312], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-320], 0
  mov rdx, [rbp-256]
  mov qword ptr [rdx+8], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-248]
  mov qword ptr [rbp-248], 0
  mov rax, [rdx+16]
  mov rdx, [rbp-256]
  mov qword ptr [rdx+16], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rax, [rbp-256]
  mov qword ptr [rbp-256], 0
  jmp .L249
  .L248:
  mov rax, [rbp-232]
  .L249:
  mov qword ptr [rbp-344], rax
  mov rax, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov qword ptr [rbp-352], rax
  mov rdx, rax
  mov qword ptr [rbp-352], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-360], rax
  mov rdx, rax
  mov rax, [rdx]
  mov rbx, rax
  cmp rbx, 1
  jne .L250
  mov rdx, [rbp-360]
  mov qword ptr [rbp-360], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-376], rax
  mov rax, [rbp-344]
  mov qword ptr [rbp-384], rax
  call rt_alloc32
  mov qword ptr [rbp-392], rax
  mov rdx, [rbp-384]
  mov rax, [rdx]
  mov rdx, [rbp-392]
  mov qword ptr [rdx], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-384]
  mov qword ptr [rbp-384], 0
  mov rax, [rdx+8]
  mov rdx, [rbp-392]
  mov qword ptr [rdx+8], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdi, [rbp-72]
  mov qword ptr [rbp-72], 0
  call vuna_Vunac_x46_Base_x46_Loc_x46_spanStartOffset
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
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-432], 0
  mov qword ptr [rbp-440], rax
  mov rax, [rbp-344]
  mov qword ptr [rbp-344], 0
  mov qword ptr [rbp-448], rax
  mov rdx, rax
  mov qword ptr [rbp-448], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-456], rax
  call rt_alloc32
  mov qword ptr [rbp-464], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-440]
  mov qword ptr [rbp-440], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-456]
  mov qword ptr [rbp-456], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-464], 0
  mov rdx, [rbp-392]
  mov qword ptr [rdx+16], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rax, [rbp-392]
  mov qword ptr [rbp-392], 0
  jmp .L251
  .L250:
  test rbx, rbx
  jne .L252
  .L250x:
  mov rax, [rbp-344]
  mov qword ptr [rbp-344], 0
  jmp .L253
  .L252:
  lea rdi, [rip + .Llit_36]
  add rdi, 8
  mov rsi, rbx
  mov rdx, [rbp-360]
  mov qword ptr [rbp-360], 0
  call rt_trap_case
  .L253:
  .L251:
  mov qword ptr [rbp-480], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-488], rax
  call rt_alloc16
  mov qword ptr [rbp-496], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, rdx
  mov qword ptr [rbp-496], 0
  mov qword ptr [rbp-504], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-512], rax
  mov rdi, [rbp-504]
  mov qword ptr [rbp-504], 0
  mov rsi, rax
  mov qword ptr [rbp-512], 0
  call vuna_Vunac_x46_Frontend_x46_Cst_x46_cstChildren
  mov qword ptr [rbp-520], rax
  mov rax, [rbp-480]
  mov qword ptr [rbp-480], 0
  mov qword ptr [rbp-528], rax
  mov rdi, [rbp-488]
  mov rsi, [rbp-520]
  mov qword ptr [rbp-520], 0
  mov rdx, rax
  mov rsp, rbp
  pop rbp
  pop r12
  pop rbx
  jmp vuna_Vunac_x46_Frontend_x46_Cst_x46_factsGoList
  .L244:
  test r12, r12
  jne .L254
  .L244x:
  mov rdx, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+8]
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  jmp .L255
  .L254:
  lea rdi, [rip + .Llit_36]
  add rdi, 8
  mov rsi, r12
  mov rdx, [rbp-40]
  mov qword ptr [rbp-40], 0
  call rt_trap_case
  .L255:
  .L245:
  mov rsp, rbp
  pop rbp
  pop r12
  pop rbx
  ret
.globl vuna_Vunac_x46_Frontend_x46_Cst_x46_factsGoList
vuna_Vunac_x46_Frontend_x46_Cst_x46_factsGoList:
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 96
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], 0
  mov rbx, rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  .L256:
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-40], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-48], rax
  cmp qword ptr [rbp-48], 1
  jne .L257
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov qword ptr [rbp-56], rax
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-64], rax
  mov qword ptr [rbp-72], rbx
  mov qword ptr [rbp-24], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-80], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-88], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-96], rax
  mov rdi, [rbp-80]
  mov rsi, [rbp-88]
  mov rdx, rax
  call vuna_Vunac_x46_Frontend_x46_Cst_x46_factsGo
  mov qword ptr [rbp-32], rax
  mov rax, rbx
  mov rbx, rax
  jmp .L256
  .L257:
  cmp qword ptr [rbp-48], 0
  jne .L259
  .L257x:
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  jmp .L260
  .L259:
  lea rdi, [rip + .Llit_37]
  add rdi, 8
  mov rsi, [rbp-48]
  mov rdx, [rbp-40]
  mov qword ptr [rbp-40], 0
  call rt_trap_case
  .L260:
  .L258:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Vunac_x46_Frontend_x46_Cst_x46_surfaceIndexOfParts_lam262
vuna_Vunac_x46_Frontend_x46_Cst_x46_surfaceIndexOfParts_lam262:
  push rbp
  mov rbp, rsp
  sub rsp, 48
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-24], rsi
  mov rdi, rsi
  call vuna_Base_x46_Data_x46_Tuple_x46_Ops_x46_secondOf
  mov qword ptr [rbp-32], rax
  mov rax, 0
  mov qword ptr [rbp-40], rax
  mov rdi, [rbp-32]
  mov rsi, rax
  call rt_gt_int
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Frontend_x46_Cst_x46_surfaceIndexOfParts_lam263
vuna_Vunac_x46_Frontend_x46_Cst_x46_surfaceIndexOfParts_lam263:
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-24], rsi
  mov rdi, rsi
  call vuna_Base_x46_Data_x46_Tuple_x46_Ops_x46_secondOf
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Frontend_x46_Cst_x46_surfaceIndexOfParts_lam264
vuna_Vunac_x46_Frontend_x46_Cst_x46_surfaceIndexOfParts_lam264:
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-24], rsi
  mov rdi, rsi
  call vuna_Base_x46_Data_x46_Tuple_x46_Ops_x46_secondOf
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Frontend_x46_Cst_x46_surfaceIndexOfParts
vuna_Vunac_x46_Frontend_x46_Cst_x46_surfaceIndexOfParts:
  push rbp
  mov rbp, rsp
  sub rsp, 272
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  mov qword ptr [rbp-40], rcx
  mov qword ptr [rbp-48], r8
  .L261:
  mov rdi, [rip + rt_caf_Vunac_x46_Frontend_x46_Cst_x46_cstWalkFuel]
  mov rsi, [rbp-48]
  mov rdx, [rip + rt_caf_Vunac_x46_Frontend_x46_Cst_x46_emptyFactEntries]
  call vuna_Vunac_x46_Frontend_x46_Cst_x46_factsGoList
  mov qword ptr [rbp-56], rax
  lea rax, [rip + vuna_static_vuna_Vunac_x46_Frontend_x46_Cst_x46_surfaceIndexOfParts_lam262_1]
  mov qword ptr [rbp-64], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-72], rax
  mov rdi, [rbp-64]
  mov rsi, rax
  call vuna_Base_x46_Data_x46_List_x46_filter
  mov qword ptr [rbp-80], rax
  lea rax, [rip + vuna_static_vuna_Vunac_x46_Frontend_x46_Cst_x46_surfaceIndexOfParts_lam263_1]
  mov qword ptr [rbp-88], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-96], rax
  mov rdi, [rbp-88]
  mov rsi, rax
  call vuna_Base_x46_Data_x46_List_x46_filter
  mov qword ptr [rbp-104], rax
  mov rax, [rbp-80]
  mov qword ptr [rbp-112], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-120], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-128], rax
  mov rdi, [rbp-112]
  mov rsi, rax
  call vuna_Base_x46_Data_x46_List_x46_append
  mov qword ptr [rbp-136], rax
  mov rax, [rbp-104]
  mov qword ptr [rbp-144], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-152], rax
  mov rdx, rax
  mov rax, [rdx+8]
  mov qword ptr [rbp-160], rax
  mov rdi, [rbp-144]
  mov rsi, rax
  call vuna_Base_x46_Data_x46_List_x46_append
  mov qword ptr [rbp-168], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-176], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-184], rax
  mov rdx, rax
  mov rax, [rdx+16]
  mov qword ptr [rbp-192], rax
  mov rdi, [rbp-176]
  mov rsi, rax
  call vuna_Base_x46_Data_x46_List_x46_append
  mov qword ptr [rbp-200], rax
  lea rax, [rip + vuna_static_vuna_Vunac_x46_Frontend_x46_Cst_x46_surfaceIndexOfParts_lam264_1]
  mov qword ptr [rbp-208], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-216], rax
  mov rdi, [rbp-208]
  mov rsi, rax
  call vuna_Base_x46_Data_x46_List_x46_filter
  mov qword ptr [rbp-224], rax
  mov rdi, [rip + rt_caf_Eq_e3b81211eb806eeb_Core_x36_46_x36_Int]
  mov rsi, [rbp-136]
  call vuna_Base_x46_Container_x46_HashMap_x46_fromList_x36_s9573
  mov qword ptr [rbp-232], rax
  mov rax, [rbp-168]
  mov qword ptr [rbp-240], rax
  mov rax, [rbp-200]
  mov qword ptr [rbp-248], rax
  mov rax, [rbp-224]
  mov qword ptr [rbp-256], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-264], rax
  mov rax, [rbp-232]
  mov rdx, [rbp-264]
  mov qword ptr [rdx], rax
  mov rax, [rbp-240]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-248]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-256]
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Frontend_x46_Cst_x46_fixityFactsOfParts
vuna_Vunac_x46_Frontend_x46_Cst_x46_fixityFactsOfParts:
  push rbp
  mov rbp, rsp
  sub rsp, 144
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  mov qword ptr [rbp-40], rcx
  .L265:
  mov rax, [rbp-16]
  mov qword ptr [rbp-48], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-56], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-64], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-80], rax
  mov rdi, [rbp-48]
  mov rsi, [rbp-56]
  mov rdx, [rbp-64]
  mov rcx, [rbp-72]
  mov r8, rax
  call vuna_Vunac_x46_Frontend_x46_Cst_x46_surfaceIndexOfParts
  mov qword ptr [rbp-88], rax
  mov qword ptr [rbp-96], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-104], rax
  mov rax, [rbp-88]
  mov qword ptr [rbp-112], rax
  mov rdx, rax
  mov rax, [rdx+8]
  mov qword ptr [rbp-120], rax
  mov rax, [rbp-88]
  mov qword ptr [rbp-128], rax
  mov rdx, rax
  mov rax, [rdx+16]
  mov qword ptr [rbp-136], rax
  call rt_alloc32
  mov qword ptr [rbp-144], rax
  mov rax, [rbp-104]
  mov rdx, [rbp-144]
  mov qword ptr [rdx], rax
  mov rax, [rbp-120]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-136]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Frontend_x46_Cst_x46_openFrame
vuna_Vunac_x46_Frontend_x46_Cst_x46_openFrame:
  push rbp
  mov rbp, rsp
  sub rsp, 144
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  mov qword ptr [rbp-40], rcx
  mov qword ptr [rbp-48], r8
  .L266:
  mov rax, [rbp-16]
  mov qword ptr [rbp-56], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-64], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-80], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-88], rax
  mov rax, 0
  mov qword ptr [rbp-96], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-104], rax
  mov rax, 0
  mov qword ptr [rbp-112], rax
  mov rax, 0
  mov qword ptr [rbp-120], rax
  mov rax, 0
  mov qword ptr [rbp-128], rax
  mov rdi, 80
  call rt_alloc_fast
  mov qword ptr [rax+80], 0
  mov qword ptr [rax+88], 0
  mov qword ptr [rax+96], 0
  mov qword ptr [rax+104], 0
  mov qword ptr [rax+112], 0
  mov qword ptr [rbp-136], rax
  mov rax, [rbp-56]
  mov rdx, [rbp-136]
  mov qword ptr [rdx], rax
  mov rax, [rbp-64]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-72]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-80]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-88]
  mov qword ptr [rdx+32], rax
  mov rax, [rbp-96]
  mov qword ptr [rdx+40], rax
  mov rax, [rbp-104]
  mov qword ptr [rdx+48], rax
  mov rax, [rbp-112]
  mov qword ptr [rdx+56], rax
  mov rax, [rbp-120]
  mov qword ptr [rdx+64], rax
  mov rax, [rbp-128]
  mov qword ptr [rdx+72], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Frontend_x46_Cst_x46_addKid
vuna_Vunac_x46_Frontend_x46_Cst_x46_addKid:
  push rbp
  mov rbp, rsp
  sub rsp, 224
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  mov qword ptr [rbp-40], rcx
  mov qword ptr [rbp-48], r8
  .L267:
  mov rax, [rbp-48]
  mov qword ptr [rbp-56], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-64], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-72], rax
  mov rdx, rax
  mov rax, [rdx+8]
  mov qword ptr [rbp-80], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-88], rax
  mov rdx, rax
  mov rax, [rdx+16]
  mov qword ptr [rbp-96], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-104], rax
  mov rdx, rax
  mov rax, [rdx+24]
  mov qword ptr [rbp-112], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-120], rax
  mov rdx, rax
  mov rax, [rdx+32]
  mov qword ptr [rbp-128], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-136], rax
  mov rdx, rax
  mov rax, [rdx+40]
  mov qword ptr [rbp-144], rax
  mov rax, 1
  mov qword ptr [rbp-152], rax
  mov rdi, [rbp-144]
  mov rsi, rax
  call rt_add
  mov qword ptr [rbp-160], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-168], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-176], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-168]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-184], rdx
  mov rax, [rbp-24]
  mov qword ptr [rbp-192], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-200], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-208], rax
  mov rdi, 80
  call rt_alloc_fast
  mov qword ptr [rax+80], 0
  mov qword ptr [rax+88], 0
  mov qword ptr [rax+96], 0
  mov qword ptr [rax+104], 0
  mov qword ptr [rax+112], 0
  mov qword ptr [rbp-216], rax
  mov rax, [rbp-64]
  mov rdx, [rbp-216]
  mov qword ptr [rdx], rax
  mov rax, [rbp-80]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-96]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-112]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-128]
  mov qword ptr [rdx+32], rax
  mov rax, [rbp-160]
  mov qword ptr [rdx+40], rax
  mov rax, [rbp-184]
  mov qword ptr [rdx+48], rax
  mov rax, [rbp-192]
  mov qword ptr [rdx+56], rax
  mov rax, [rbp-200]
  mov qword ptr [rdx+64], rax
  mov rax, [rbp-208]
  mov qword ptr [rdx+72], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Frontend_x46_Cst_x46_isOpenParen
vuna_Vunac_x46_Frontend_x46_Cst_x46_isOpenParen:
  push rbp
  mov rbp, rsp
  sub rsp, 80
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L268:
  mov rax, [rbp-16]
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-32], rax
  cmp qword ptr [rbp-32], 1
  jne .L269
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov qword ptr [rbp-48], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-56], rax
  cmp qword ptr [rbp-56], 5
  jne .L271
  mov rdx, [rbp-48]
  mov rax, [rdx+8]
  mov qword ptr [rbp-72], rax
  lea rax, [rip + .Llit_39]
  mov qword ptr [rbp-80], rax
  mov rdi, [rbp-72]
  mov rsi, rax
  call rt_str_eq
  jmp .L272
  .L271:
  mov rax, 0
  .L272:
  jmp .L270
  .L269:
  mov rax, 0
  .L270:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Frontend_x46_Cst_x46_isCloseParen
vuna_Vunac_x46_Frontend_x46_Cst_x46_isCloseParen:
  push rbp
  mov rbp, rsp
  sub rsp, 80
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L273:
  mov rax, [rbp-16]
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-32], rax
  cmp qword ptr [rbp-32], 1
  jne .L274
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov qword ptr [rbp-48], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-56], rax
  cmp qword ptr [rbp-56], 5
  jne .L276
  mov rdx, [rbp-48]
  mov rax, [rdx+8]
  mov qword ptr [rbp-72], rax
  lea rax, [rip + .Llit_41]
  mov qword ptr [rbp-80], rax
  mov rdi, [rbp-72]
  mov rsi, rax
  call rt_str_eq
  jmp .L277
  .L276:
  mov rax, 0
  .L277:
  jmp .L275
  .L274:
  mov rax, 0
  .L275:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Frontend_x46_Cst_x46_isParenFrame
vuna_Vunac_x46_Frontend_x46_Cst_x46_isParenFrame:
  push rbp
  mov rbp, rsp
  sub rsp, 224
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  .L278:
  mov rax, [rbp-32]
  mov qword ptr [rbp-40], rax
  mov rdx, rax
  mov rdx, [rdx]
  mov rax, [rdx]
  mov qword ptr [rbp-56], rax
  cmp qword ptr [rbp-56], 11
  jne .L279
  mov rax, [rbp-32]
  mov qword ptr [rbp-64], rax
  mov rdx, rax
  mov rax, [rdx+40]
  mov qword ptr [rbp-72], rax
  mov rax, 1
  mov qword ptr [rbp-80], rax
  mov rdi, [rbp-72]
  mov rsi, rax
  call rt_eq_int
  test rax, rax
  je .L281
  mov rax, [rbp-32]
  mov qword ptr [rbp-88], rax
  mov rdx, rax
  mov rax, [rdx+48]
  mov qword ptr [rbp-96], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-104], rax
  cmp qword ptr [rbp-104], 1
  jne .L283
  mov rdx, [rbp-96]
  mov rdx, [rdx+8]
  mov rax, [rdx]
  mov qword ptr [rbp-128], rax
  cmp qword ptr [rbp-128], 11
  jne .L285
  mov rax, [rbp-32]
  mov qword ptr [rbp-136], rax
  mov rdx, rax
  mov rax, [rdx+24]
  mov qword ptr [rbp-144], rax
  mov rdi, rax
  call vuna_Vunac_x46_Frontend_x46_Cst_x46_isOpenParen
  test rax, rax
  je .L287
  mov rdi, [rbp-24]
  call vuna_Vunac_x46_Frontend_x46_Cst_x46_isCloseParen
  jmp .L288
  .L287:
  mov rax, 0
  .L288:
  test rax, rax
  je .L289
  .L288x:
  mov rax, [rbp-32]
  mov qword ptr [rbp-152], rax
  mov rdx, rax
  mov rax, [rdx+56]
  mov qword ptr [rbp-160], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-168], rax
  mov rdx, rax
  mov rax, [rdx+16]
  mov qword ptr [rbp-176], rax
  mov rax, 1
  mov qword ptr [rbp-184], rax
  mov rdi, [rbp-176]
  mov rsi, rax
  call rt_add
  mov qword ptr [rbp-192], rax
  mov rdi, [rbp-160]
  mov rsi, rax
  call rt_eq_int
  jmp .L290
  .L289:
  mov rax, 0
  .L290:
  test rax, rax
  je .L291
  .L290x:
  mov rax, [rbp-32]
  mov qword ptr [rbp-200], rax
  mov rdx, rax
  mov rax, [rdx+64]
  mov qword ptr [rbp-208], rax
  mov rax, [rbp-16]
  sub rax, 1
  mov qword ptr [rbp-216], rax
  mov rdi, [rbp-208]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp rt_eq_int
  .L291:
  mov rax, 0
  .L292:
  jmp .L286
  .L285:
  mov rax, 0
  .L286:
  jmp .L284
  .L283:
  mov rax, 0
  .L284:
  jmp .L282
  .L281:
  mov rax, 0
  .L282:
  jmp .L280
  .L279:
  mov rax, 0
  .L280:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Frontend_x46_Cst_x46_isExprFrame
vuna_Vunac_x46_Frontend_x46_Cst_x46_isExprFrame:
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .p2align 4
  .L293:
  mov rdx, [rbp-16]
  mov rax, [rdx]
  mov qword ptr [rbp-32], rax
  cmp qword ptr [rbp-32], 11
  jne .L294
  mov rax, 1
  jmp .L295
  .L294:
  mov rax, 0
  .L295:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Frontend_x46_Cst_x46_adjacentParenDepth
vuna_Vunac_x46_Frontend_x46_Cst_x46_adjacentParenDepth:
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  .L296:
  mov rdi, [rbp-16]
  call vuna_Vunac_x46_Frontend_x46_Cst_x46_isExprFrame
  test rax, rax
  je .L297
  mov rdi, [rbp-24]
  call vuna_Vunac_x46_Frontend_x46_Cst_x46_isOpenParen
  jmp .L298
  .L297:
  mov rax, 0
  .L298:
  test rax, rax
  je .L299
  .L298x:
  mov rdi, [rbp-32]
  call vuna_Vunac_x46_Frontend_x46_Cst_x46_isCloseParen
  jmp .L300
  .L299:
  mov rax, 0
  .L300:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Frontend_x46_Cst_x46_consumeParen
vuna_Vunac_x46_Frontend_x46_Cst_x46_consumeParen:
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 144
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-144], 0
  mov qword ptr [rbp-16], 0
  mov rbx, rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  .L301:
  test rbx, rbx
  jg .L302
  .L301x:
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-40], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-48], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-56], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rdx, [rbp-56]
  mov qword ptr [rdx], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-56], 0
  jmp .L303
  .L302:
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-64], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-72], rax
  cmp qword ptr [rbp-72], 0
  jne .L304
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-80], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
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
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-96], 0
  jmp .L305
  .L304:
  cmp qword ptr [rbp-72], 1
  jne .L306
  .L304x:
  mov rdx, [rbp-64]
  mov rax, [rdx+8]
  mov qword ptr [rbp-104], rax
  mov qword ptr [rbp-64], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-112], rax
  sub rbx, 1
  mov rax, [rbp-104]
  mov qword ptr [rbp-120], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-128], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-136], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-128]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-24], rdx
  mov rax, [rbp-112]
  mov qword ptr [rbp-32], rax
  jmp .L301
  .L306:
  lea rdi, [rip + .Llit_44]
  add rdi, 8
  mov rsi, [rbp-72]
  mov rdx, [rbp-64]
  mov qword ptr [rbp-64], 0
  call rt_trap_case
  .L307:
  .L305:
  .L303:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Vunac_x46_Frontend_x46_Cst_x46_headTokOf
vuna_Vunac_x46_Frontend_x46_Cst_x46_headTokOf:
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 80
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L308:
  mov rax, [rbp-16]
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov rbx, rax
  cmp rbx, 1
  jne .L309
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov qword ptr [rbp-40], rax
  mov rax, [rdx+16]
  mov rax, [rbp-40]
  mov qword ptr [rbp-56], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-64], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-72], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-64]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L310
  .L309:
  test rbx, rbx
  jne .L311
  .L309x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L312
  .L311:
  lea rdi, [rip + .Llit_45]
  add rdi, 8
  mov rsi, rbx
  mov rdx, [rbp-24]
  call rt_trap_case
  .L312:
  .L310:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Vunac_x46_Frontend_x46_Cst_x46_parenWalk
vuna_Vunac_x46_Frontend_x46_Cst_x46_parenWalk:
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 624
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-624], 0
  mov qword ptr [rbp-616], 0
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov rbx, rdx
  mov qword ptr [rbp-40], rcx
  mov qword ptr [rbp-48], r8
  mov qword ptr [rbp-56], r9
  .L313:
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-64], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-72], rax
  cmp qword ptr [rbp-72], 1
  jne .L314
  mov rdx, [rbp-64]
  mov rax, [rdx+8]
  mov qword ptr [rbp-80], rax
  mov qword ptr [rbp-64], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-88], rax
  mov rax, [rbp-80]
  mov qword ptr [rbp-96], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-104], rax
  cmp qword ptr [rbp-104], 2
  jne .L316
  mov rdx, [rbp-96]
  mov qword ptr [rbp-96], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-112], rax
  sub rax, rbx
  mov qword ptr [rbp-120], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-128], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-136], rax
  mov rdi, [rbp-120]
  mov rsi, [rbp-128]
  mov rdx, rax
  call vuna_Vunac_x46_Frontend_x46_Cst_x46_consumeParen
  mov qword ptr [rbp-144], rax
  mov rdi, rax
  call vuna_Base_x46_Data_x46_Tuple_x46_Ops_x46_firstOf
  mov qword ptr [rbp-152], rax
  mov rdi, [rbp-144]
  call vuna_Base_x46_Data_x46_Tuple_x46_Ops_x46_secondOf
  mov qword ptr [rbp-160], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-168], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-176], rax
  cmp qword ptr [rbp-176], 0
  jne .L318
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-24], rax
  mov rbx, [rbp-112]
  mov rax, [rbp-160]
  mov qword ptr [rbp-160], 0
  mov qword ptr [rbp-40], rax
  mov rax, [rbp-152]
  mov qword ptr [rbp-152], 0
  mov qword ptr [rbp-48], rax
  mov rax, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov qword ptr [rbp-56], rax
  jmp .L313
  .L318:
  cmp qword ptr [rbp-176], 1
  jne .L320
  .L318x:
  mov rdx, [rbp-168]
  mov rax, [rdx+8]
  mov qword ptr [rbp-184], rax
  mov qword ptr [rbp-168], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-192], rax
  mov rdi, [rbp-112]
  mov rsi, [rbp-160]
  mov rdx, [rbp-184]
  call vuna_Vunac_x46_Frontend_x46_Cst_x46_isParenFrame
  test rax, rax
  je .L322
  mov rax, [rbp-184]
  mov qword ptr [rbp-200], rax
  mov rdx, rax
  mov rax, [rdx+72]
  mov qword ptr [rbp-208], rax
  mov rax, 1
  mov qword ptr [rbp-216], rax
  mov rdi, [rbp-208]
  mov rsi, rax
  call rt_add
  jmp .L323
  .L322:
  mov rax, 0
  .L323:
  mov qword ptr [rbp-224], rax
  mov qword ptr [rbp-232], rax
  mov rax, [rbp-184]
  mov qword ptr [rbp-240], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-248], rax
  mov rax, [rbp-184]
  mov qword ptr [rbp-256], rax
  mov rdx, rax
  mov rax, [rdx+32]
  mov qword ptr [rbp-264], rax
  mov rdi, [rbp-152]
  call vuna_Vunac_x46_Frontend_x46_Cst_x46_headTokOf
  mov qword ptr [rbp-272], rax
  mov rdi, [rbp-248]
  mov rsi, [rbp-264]
  mov rdx, rax
  call vuna_Vunac_x46_Frontend_x46_Cst_x46_adjacentParenDepth
  mov qword ptr [rbp-280], rax
  mov rdi, [rbp-232]
  mov rsi, rax
  call rt_add
  mov qword ptr [rbp-288], rax
  test rax, rax
  jle .L324
  mov rax, [rbp-184]
  mov qword ptr [rbp-296], rax
  mov rdx, rax
  mov rax, [rdx+8]
  mov qword ptr [rbp-304], rax
  mov rax, [rbp-288]
  mov qword ptr [rbp-312], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-320], rax
  mov rax, [rbp-304]
  mov rdx, [rbp-320]
  mov qword ptr [rdx], rax
  mov rax, [rbp-312]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-328], rdx
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-336], rax
  call rt_alloc32
  mov qword ptr [rbp-344], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-328]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-336]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  jmp .L325
  .L324:
  mov rax, [rbp-16]
  .L325:
  mov qword ptr [rbp-352], rax
  mov rax, [rbp-192]
  mov qword ptr [rbp-192], 0
  mov qword ptr [rbp-360], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-368], rax
  cmp qword ptr [rbp-368], 0
  jne .L326
  lea rax, [rip + rt_zero_ctor]
  jmp .L327
  .L326:
  cmp qword ptr [rbp-368], 1
  jne .L328
  .L326x:
  mov rdx, [rbp-360]
  mov rax, [rdx+8]
  mov qword ptr [rbp-376], rax
  mov qword ptr [rbp-360], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-384], rax
  mov rax, [rbp-184]
  mov qword ptr [rbp-392], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-400], rax
  mov rax, [rbp-184]
  mov qword ptr [rbp-408], rax
  mov rdx, rax
  mov rax, [rdx+16]
  mov qword ptr [rbp-416], rax
  mov rax, [rbp-112]
  mov qword ptr [rbp-424], rax
  mov rax, [rbp-224]
  mov qword ptr [rbp-224], 0
  mov qword ptr [rbp-432], rax
  mov rax, [rbp-376]
  mov qword ptr [rbp-440], rax
  mov rdi, [rbp-400]
  mov rsi, [rbp-416]
  mov rdx, [rbp-424]
  mov rcx, [rbp-432]
  mov r8, rax
  call vuna_Vunac_x46_Frontend_x46_Cst_x46_addKid
  mov qword ptr [rbp-448], rax
  mov rax, [rbp-384]
  mov qword ptr [rbp-456], rax
  call rt_alloc32
  mov qword ptr [rbp-464], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-448]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-456]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  jmp .L329
  .L328:
  lea rdi, [rip + .Llit_46]
  add rdi, 8
  mov rsi, [rbp-368]
  mov rdx, [rbp-360]
  mov qword ptr [rbp-360], 0
  call rt_trap_case
  .L329:
  .L327:
  mov qword ptr [rbp-472], rax
  mov rax, [rbp-352]
  mov qword ptr [rbp-352], 0
  mov qword ptr [rbp-16], rax
  mov rax, [rbp-472]
  mov qword ptr [rbp-24], rax
  mov rbx, [rbp-112]
  mov rax, [rbp-160]
  mov qword ptr [rbp-160], 0
  mov qword ptr [rbp-40], rax
  mov rax, [rbp-152]
  mov qword ptr [rbp-152], 0
  mov qword ptr [rbp-48], rax
  mov rax, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov qword ptr [rbp-56], rax
  jmp .L313
  .L320:
  lea rdi, [rip + .Llit_46]
  add rdi, 8
  mov rsi, [rbp-176]
  mov rdx, [rbp-168]
  mov qword ptr [rbp-168], 0
  call rt_trap_case
  .L321:
  .L319:
  jmp .L317
  .L316:
  cmp qword ptr [rbp-104], 0
  jne .L330
  .L316x:
  mov rdx, [rbp-96]
  mov rax, [rdx+8]
  mov qword ptr [rbp-480], rax
  mov rax, [rdx+16]
  mov qword ptr [rbp-488], rax
  mov qword ptr [rbp-96], 0
  mov rax, [rdx+24]
  mov qword ptr [rbp-496], rax
  mov rax, [rbp-488]
  sub rax, rbx
  mov qword ptr [rbp-504], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-512], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-520], rax
  mov rdi, [rbp-504]
  mov rsi, [rbp-512]
  mov rdx, rax
  call vuna_Vunac_x46_Frontend_x46_Cst_x46_consumeParen
  mov qword ptr [rbp-528], rax
  mov rdi, rax
  call vuna_Base_x46_Data_x46_Tuple_x46_Ops_x46_firstOf
  mov qword ptr [rbp-536], rax
  mov rdi, [rbp-528]
  call vuna_Base_x46_Data_x46_Tuple_x46_Ops_x46_secondOf
  mov qword ptr [rbp-544], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], rax
  mov rax, [rbp-480]
  mov qword ptr [rbp-552], rax
  mov rax, [rbp-496]
  mov qword ptr [rbp-560], rax
  mov rax, [rbp-488]
  mov qword ptr [rbp-568], rax
  mov rdi, [rbp-536]
  call vuna_Vunac_x46_Frontend_x46_Cst_x46_headTokOf
  mov qword ptr [rbp-576], rax
  mov rax, [rbp-544]
  mov qword ptr [rbp-584], rax
  mov rdi, [rbp-552]
  mov rsi, [rbp-560]
  mov rdx, [rbp-568]
  mov rcx, [rbp-576]
  mov r8, rax
  call vuna_Vunac_x46_Frontend_x46_Cst_x46_openFrame
  mov qword ptr [rbp-592], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-600], rax
  call rt_alloc32
  mov qword ptr [rbp-608], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-592]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-600]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-24], rdx
  mov rbx, [rbp-488]
  mov rax, [rbp-544]
  mov qword ptr [rbp-40], rax
  mov rax, [rbp-536]
  mov qword ptr [rbp-48], rax
  mov rax, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov qword ptr [rbp-56], rax
  jmp .L313
  .L330:
  cmp qword ptr [rbp-104], 1
  jne .L332
  .L330x:
  mov rdx, [rbp-96]
  mov rax, [rdx+8]
  mov qword ptr [rbp-96], 0
  mov rax, [rdx+16]
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], rax
  mov rax, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov qword ptr [rbp-56], rax
  jmp .L313
  .L332:
  lea rdi, [rip + .Llit_46]
  add rdi, 8
  mov rsi, [rbp-104]
  mov rdx, [rbp-96]
  mov qword ptr [rbp-96], 0
  call rt_trap_case
  .L333:
  .L331:
  .L317:
  jmp .L315
  .L314:
  cmp qword ptr [rbp-72], 0
  jne .L334
  .L314x:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  jmp .L335
  .L334:
  lea rdi, [rip + .Llit_46]
  add rdi, 8
  mov rsi, [rbp-72]
  mov rdx, [rbp-64]
  mov qword ptr [rbp-64], 0
  call rt_trap_case
  .L335:
  .L315:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Vunac_x46_Frontend_x46_Cst_x46_parenEntriesOf
vuna_Vunac_x46_Frontend_x46_Cst_x46_parenEntriesOf:
  push rbp
  mov rbp, rsp
  sub rsp, 80
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L336:
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-32], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-40], rax
  mov rax, 0
  mov qword ptr [rbp-48], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-56], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-64], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-72], rax
  mov rdi, [rbp-32]
  mov rsi, [rbp-40]
  mov rdx, [rbp-48]
  mov rcx, [rbp-56]
  mov r8, [rbp-64]
  mov r9, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vunac_x46_Frontend_x46_Cst_x46_parenWalk
.section .note.GNU-stack,"",@progbits
