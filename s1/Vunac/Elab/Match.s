.intel_syntax noprefix
.section .rodata
.Llit_0:
  .quad 2
  .ascii "mc"
.Llit_1:
  .quad 0
  .ascii ""
.Llit_2:
  .quad 2
  .ascii "::"
.Llit_3:
  .quad 4
  .ascii "Cons"
.Llit_4:
  .quad 3
  .ascii "Nil"
.Llit_5:
  .quad 4
  .ascii "_sc_"
.Llit_6:
  .quad 1
  .ascii "_"
.Llit_7:
  .quad 14
  .ascii "pattern matrix"
.Llit_8:
  .quad 2
  .ascii "=="
.section .text
.globl vuna_Vunac_x46_Elab_x46_Match_x46_allVarPats
vuna_Vunac_x46_Elab_x46_Match_x46_allVarPats:
  push rbp
  mov rbp, rsp
  sub rsp, 192
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-192], 0
  mov qword ptr [rbp-184], 0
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
  mov qword ptr [rbp-16], rdi
  .L0:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-32], rax
  cmp qword ptr [rbp-32], 1
  jne .L1
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov qword ptr [rbp-40], rax
  mov rdx, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-48], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-56], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-64], rax
  cmp qword ptr [rbp-64], 0
  jne .L3
  mov rdx, [rbp-56]
  mov rax, [rdx+8]
  mov rdx, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov rax, [rdx+16]
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-16], rax
  jmp .L0
  .L3:
  cmp qword ptr [rbp-64], 2
  jne .L5
  .L3x:
  mov rdx, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov rax, [rdx+8]
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-16], rax
  jmp .L0
  .L5:
  cmp qword ptr [rbp-64], 1
  jne .L7
  .L5x:
  mov rdx, [rbp-56]
  mov rax, [rdx+8]
  mov rdx, [rbp-56]
  mov rax, [rdx+16]
  mov rdx, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov rax, [rdx+24]
  mov rax, 0
  jmp .L8
  .L7:
  cmp qword ptr [rbp-64], 3
  jne .L9
  .L7x:
  mov rdx, [rbp-56]
  mov rax, [rdx+8]
  mov rdx, [rbp-56]
  mov rax, [rdx+16]
  mov rdx, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov rax, [rdx+24]
  mov rax, 0
  jmp .L10
  .L9:
  cmp qword ptr [rbp-64], 4
  jne .L11
  .L9x:
  mov rdx, [rbp-56]
  mov rax, [rdx+8]
  mov rdx, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov rax, [rdx+16]
  mov rax, 0
  jmp .L12
  .L11:
  cmp qword ptr [rbp-64], 5
  jne .L13
  .L11x:
  mov rdx, [rbp-56]
  mov rax, [rdx+8]
  mov rdx, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov rax, [rdx+16]
  mov rax, 0
  jmp .L14
  .L13:
  cmp qword ptr [rbp-64], 6
  jne .L15
  .L13x:
  mov rdx, [rbp-56]
  mov rax, [rdx+8]
  mov rdx, [rbp-56]
  mov rax, [rdx+16]
  mov rdx, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov rax, [rdx+24]
  mov rax, 0
  jmp .L16
  .L15:
  call rt_trap_impossible
  .L16:
  .L14:
  .L12:
  .L10:
  .L8:
  .L6:
  .L4:
  jmp .L2
  .L1:
  cmp qword ptr [rbp-32], 0
  jne .L17
  .L1x:
  mov rax, 1
  jmp .L18
  .L17:
  call rt_trap_impossible
  .L18:
  .L2:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Elab_x46_Match_x46_isPIntPat
vuna_Vunac_x46_Elab_x46_Match_x46_isPIntPat:
  push rbp
  mov rbp, rsp
  sub rsp, 160
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-160], 0
  mov qword ptr [rbp-152], 0
  mov qword ptr [rbp-144], 0
  mov qword ptr [rbp-128], 0
  mov qword ptr [rbp-120], 0
  mov qword ptr [rbp-112], 0
  mov qword ptr [rbp-104], 0
  mov qword ptr [rbp-96], 0
  mov qword ptr [rbp-88], 0
  mov qword ptr [rbp-80], 0
  mov qword ptr [rbp-72], 0
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-16], rdi
  .L19:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-32], rax
  cmp qword ptr [rbp-32], 6
  jne .L20
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov rdx, [rbp-24]
  mov rax, [rdx+16]
  mov rdx, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rax, [rdx+24]
  mov rax, 0
  jmp .L21
  .L20:
  cmp qword ptr [rbp-32], 5
  jne .L22
  .L20x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov rdx, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rax, [rdx+16]
  mov rax, 0
  jmp .L23
  .L22:
  cmp qword ptr [rbp-32], 3
  jne .L24
  .L22x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov rdx, [rbp-24]
  mov rax, [rdx+16]
  mov rdx, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rax, [rdx+24]
  mov rax, 0
  jmp .L25
  .L24:
  cmp qword ptr [rbp-32], 2
  jne .L26
  .L24x:
  mov rdx, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rax, [rdx+8]
  mov rax, 0
  jmp .L27
  .L26:
  cmp qword ptr [rbp-32], 0
  jne .L28
  .L26x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov rdx, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rax, [rdx+16]
  mov rax, 0
  jmp .L29
  .L28:
  cmp qword ptr [rbp-32], 1
  jne .L30
  .L28x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov rdx, [rbp-24]
  mov rax, [rdx+16]
  mov qword ptr [rbp-136], rax
  mov rdx, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rax, [rdx+24]
  mov rax, [rbp-136]
  mov qword ptr [rbp-16], rax
  jmp .L19
  .L30:
  cmp qword ptr [rbp-32], 4
  jne .L32
  .L30x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov rdx, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rax, [rdx+16]
  mov rax, 1
  jmp .L33
  .L32:
  call rt_trap_impossible
  .L33:
  .L31:
  .L29:
  .L27:
  .L25:
  .L23:
  .L21:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Elab_x46_Match_x46_allPIntFirstCol
vuna_Vunac_x46_Elab_x46_Match_x46_allPIntFirstCol:
  push rbp
  mov rbp, rsp
  sub rsp, 112
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-112], 0
  mov qword ptr [rbp-104], 0
  mov qword ptr [rbp-72], 0
  mov qword ptr [rbp-16], rdi
  .L34:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-32], rax
  cmp qword ptr [rbp-32], 1
  jne .L35
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov qword ptr [rbp-40], rax
  mov rdx, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-48], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-56], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-64], rax
  mov rdx, [rbp-56]
  mov rax, [rdx+8]
  mov rax, [rbp-64]
  mov qword ptr [rbp-80], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-88], rax
  cmp qword ptr [rbp-88], 0
  jne .L37
  mov rax, 0
  jmp .L38
  .L37:
  cmp qword ptr [rbp-88], 1
  jne .L39
  .L37x:
  mov rdx, [rbp-80]
  mov rax, [rdx+8]
  mov qword ptr [rbp-96], rax
  mov rdx, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov rax, [rdx+16]
  mov rdi, [rbp-96]
  call vuna_Vunac_x46_Elab_x46_Match_x46_isPIntPat
  test rax, rax
  je .L41
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-16], rax
  jmp .L34
  .L41:
  mov rax, 0
  .L42:
  jmp .L40
  .L39:
  call rt_trap_impossible
  .L40:
  .L38:
  jmp .L36
  .L35:
  cmp qword ptr [rbp-32], 0
  jne .L43
  .L35x:
  mov rax, 1
  jmp .L44
  .L43:
  call rt_trap_impossible
  .L44:
  .L36:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Elab_x46_Match_x46_firstPIntHasZero
vuna_Vunac_x46_Elab_x46_Match_x46_firstPIntHasZero:
  push rbp
  mov rbp, rsp
  sub rsp, 400
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-400], 0
  mov qword ptr [rbp-392], 0
  mov qword ptr [rbp-384], 0
  mov qword ptr [rbp-376], 0
  mov qword ptr [rbp-368], 0
  mov qword ptr [rbp-360], 0
  mov qword ptr [rbp-352], 0
  mov qword ptr [rbp-344], 0
  mov qword ptr [rbp-336], 0
  mov qword ptr [rbp-328], 0
  mov qword ptr [rbp-320], 0
  mov qword ptr [rbp-312], 0
  mov qword ptr [rbp-304], 0
  mov qword ptr [rbp-296], 0
  mov qword ptr [rbp-288], 0
  mov qword ptr [rbp-280], 0
  mov qword ptr [rbp-272], 0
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
  mov qword ptr [rbp-160], 0
  mov qword ptr [rbp-144], 0
  mov qword ptr [rbp-136], 0
  mov qword ptr [rbp-104], 0
  mov qword ptr [rbp-72], 0
  mov qword ptr [rbp-16], rdi
  .L45:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-32], rax
  cmp qword ptr [rbp-32], 1
  jne .L46
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov qword ptr [rbp-40], rax
  mov rdx, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-48], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-56], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-64], rax
  mov rdx, [rbp-56]
  mov rax, [rdx+8]
  mov rax, [rbp-64]
  mov qword ptr [rbp-80], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-88], rax
  cmp qword ptr [rbp-88], 0
  jne .L48
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-16], rax
  jmp .L45
  .L48:
  cmp qword ptr [rbp-88], 1
  jne .L50
  .L48x:
  mov rdx, [rbp-80]
  mov rax, [rdx+8]
  mov qword ptr [rbp-96], rax
  mov rdx, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov rax, [rdx+16]
  mov rax, [rbp-96]
  mov qword ptr [rbp-112], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-120], rax
  cmp qword ptr [rbp-120], 4
  jne .L52
  mov rdx, [rbp-112]
  mov rax, [rdx+8]
  mov qword ptr [rbp-128], rax
  mov rdx, [rbp-112]
  mov qword ptr [rbp-112], 0
  mov rax, [rdx+16]
  mov rax, [rbp-128]
  test rax, rax
  jne .L54
  mov rax, 1
  jmp .L55
  .L54:
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-16], rax
  jmp .L45
  .L55:
  jmp .L53
  .L52:
  cmp qword ptr [rbp-120], 1
  jne .L56
  .L52x:
  mov rdx, [rbp-112]
  mov rax, [rdx+8]
  mov rdx, [rbp-112]
  mov rax, [rdx+16]
  mov qword ptr [rbp-152], rax
  mov rdx, [rbp-112]
  mov qword ptr [rbp-112], 0
  mov rax, [rdx+24]
  mov rax, [rbp-152]
  mov qword ptr [rbp-168], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-176], rax
  cmp qword ptr [rbp-176], 4
  jne .L58
  mov rdx, [rbp-168]
  mov rax, [rdx+8]
  mov qword ptr [rbp-184], rax
  mov rdx, [rbp-168]
  mov qword ptr [rbp-168], 0
  mov rax, [rdx+16]
  mov rax, [rbp-184]
  test rax, rax
  jne .L60
  mov rax, 1
  jmp .L61
  .L60:
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-16], rax
  jmp .L45
  .L61:
  jmp .L59
  .L58:
  cmp qword ptr [rbp-176], 0
  jne .L62
  .L58x:
  mov rdx, [rbp-168]
  mov rax, [rdx+8]
  mov rdx, [rbp-168]
  mov qword ptr [rbp-168], 0
  mov rax, [rdx+16]
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-16], rax
  jmp .L45
  .L62:
  cmp qword ptr [rbp-176], 2
  jne .L64
  .L62x:
  mov rdx, [rbp-168]
  mov qword ptr [rbp-168], 0
  mov rax, [rdx+8]
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-16], rax
  jmp .L45
  .L64:
  cmp qword ptr [rbp-176], 3
  jne .L66
  .L64x:
  mov rdx, [rbp-168]
  mov rax, [rdx+8]
  mov rdx, [rbp-168]
  mov rax, [rdx+16]
  mov rdx, [rbp-168]
  mov qword ptr [rbp-168], 0
  mov rax, [rdx+24]
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-16], rax
  jmp .L45
  .L66:
  cmp qword ptr [rbp-176], 5
  jne .L68
  .L66x:
  mov rdx, [rbp-168]
  mov rax, [rdx+8]
  mov rdx, [rbp-168]
  mov qword ptr [rbp-168], 0
  mov rax, [rdx+16]
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-16], rax
  jmp .L45
  .L68:
  cmp qword ptr [rbp-176], 6
  jne .L70
  .L68x:
  mov rdx, [rbp-168]
  mov rax, [rdx+8]
  mov rdx, [rbp-168]
  mov rax, [rdx+16]
  mov rdx, [rbp-168]
  mov qword ptr [rbp-168], 0
  mov rax, [rdx+24]
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-16], rax
  jmp .L45
  .L70:
  cmp qword ptr [rbp-176], 1
  jne .L72
  .L70x:
  mov rdx, [rbp-168]
  mov rax, [rdx+8]
  mov rdx, [rbp-168]
  mov rax, [rdx+16]
  mov rdx, [rbp-168]
  mov qword ptr [rbp-168], 0
  mov rax, [rdx+24]
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-16], rax
  jmp .L45
  .L72:
  call rt_trap_impossible
  .L73:
  .L71:
  .L69:
  .L67:
  .L65:
  .L63:
  .L59:
  jmp .L57
  .L56:
  cmp qword ptr [rbp-120], 0
  jne .L74
  .L56x:
  mov rdx, [rbp-112]
  mov rax, [rdx+8]
  mov rdx, [rbp-112]
  mov qword ptr [rbp-112], 0
  mov rax, [rdx+16]
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-16], rax
  jmp .L45
  .L74:
  cmp qword ptr [rbp-120], 2
  jne .L76
  .L74x:
  mov rdx, [rbp-112]
  mov qword ptr [rbp-112], 0
  mov rax, [rdx+8]
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-16], rax
  jmp .L45
  .L76:
  cmp qword ptr [rbp-120], 3
  jne .L78
  .L76x:
  mov rdx, [rbp-112]
  mov rax, [rdx+8]
  mov rdx, [rbp-112]
  mov rax, [rdx+16]
  mov rdx, [rbp-112]
  mov qword ptr [rbp-112], 0
  mov rax, [rdx+24]
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-16], rax
  jmp .L45
  .L78:
  cmp qword ptr [rbp-120], 5
  jne .L80
  .L78x:
  mov rdx, [rbp-112]
  mov rax, [rdx+8]
  mov rdx, [rbp-112]
  mov qword ptr [rbp-112], 0
  mov rax, [rdx+16]
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-16], rax
  jmp .L45
  .L80:
  cmp qword ptr [rbp-120], 6
  jne .L82
  .L80x:
  mov rdx, [rbp-112]
  mov rax, [rdx+8]
  mov rdx, [rbp-112]
  mov rax, [rdx+16]
  mov rdx, [rbp-112]
  mov qword ptr [rbp-112], 0
  mov rax, [rdx+24]
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-16], rax
  jmp .L45
  .L82:
  call rt_trap_impossible
  .L83:
  .L81:
  .L79:
  .L77:
  .L75:
  .L57:
  .L53:
  jmp .L51
  .L50:
  call rt_trap_impossible
  .L51:
  .L49:
  jmp .L47
  .L46:
  cmp qword ptr [rbp-32], 0
  jne .L84
  .L46x:
  mov rax, 0
  jmp .L85
  .L84:
  call rt_trap_impossible
  .L85:
  .L47:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Elab_x46_Match_x46_clauseArityTooMany
vuna_Vunac_x46_Elab_x46_Match_x46_clauseArityTooMany:
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 112
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-112], 0
  mov qword ptr [rbp-104], 0
  mov qword ptr [rbp-80], 0
  mov qword ptr [rbp-16], 0
  mov rbx, rdi
  mov qword ptr [rbp-24], rsi
  .L86:
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 1
  jne .L87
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
  mov rax, [rdx]
  mov qword ptr [rbp-72], rax
  mov rdx, [rbp-64]
  mov rax, [rdx+8]
  mov rdi, [rbp-72]
  call vuna_Base_x46_Data_x46_List_x46_length
  mov qword ptr [rbp-88], rax
  mov rdi, rax
  call rt_nat_to_int
  mov qword ptr [rbp-96], rax
  mov r11, rbx
  mov rdi, rax
  mov rsi, r11
  call rt_gt_int
  test rax, rax
  je .L89
  mov rax, 1
  jmp .L90
  .L89:
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-24], rax
  jmp .L86
  .L90:
  jmp .L88
  .L87:
  cmp qword ptr [rbp-40], 0
  jne .L91
  .L87x:
  mov rax, 0
  jmp .L92
  .L91:
  call rt_trap_impossible
  .L92:
  .L88:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Vunac_x46_Elab_x46_Match_x46_clauseHeadSpan
vuna_Vunac_x46_Elab_x46_Match_x46_clauseHeadSpan:
  push rbp
  mov rbp, rsp
  sub rsp, 64
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L93:
  mov rax, [rbp-16]
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 0
  jne .L94
  mov rdi, [rbp-24]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vunac_x46_Frontend_x46_Ast_x46_exprSpan
  .L94:
  cmp qword ptr [rbp-40], 1
  jne .L96
  .L94x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-48], rax
  mov rdx, [rbp-32]
  mov rax, [rdx+16]
  mov rdi, [rbp-48]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vunac_x46_Frontend_x46_Ast_x46_patSpan
  .L96:
  call rt_trap_impossible
  .L97:
  .L95:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Elab_x46_Match_x46_stripAsPat
vuna_Vunac_x46_Elab_x46_Match_x46_stripAsPat:
  push rbp
  mov rbp, rsp
  sub rsp, 64
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-16], rdi
  .L98:
  mov rax, [rbp-16]
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-32], rax
  cmp qword ptr [rbp-32], 1
  jne .L99
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov rdx, [rbp-24]
  mov rax, [rdx+16]
  mov qword ptr [rbp-48], rax
  mov rdx, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rax, [rdx+24]
  mov rax, [rbp-48]
  mov qword ptr [rbp-16], rax
  jmp .L98
  .L99:
  mov rax, [rbp-16]
  .L100:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Elab_x46_Match_x46_reachableGo
vuna_Vunac_x46_Elab_x46_Match_x46_reachableGo:
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 208
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-136], 0
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov rbx, rdx
  mov qword ptr [rbp-40], rcx
  mov qword ptr [rbp-48], r8
  .L101:
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-56], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-64], rax
  cmp qword ptr [rbp-64], 1
  jne .L102
  mov rdx, [rbp-56]
  mov rax, [rdx+8]
  mov qword ptr [rbp-72], rax
  mov rdx, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-80], rax
  mov rax, [rbp-72]
  mov qword ptr [rbp-88], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-96], rax
  mov rdx, [rbp-88]
  mov rax, [rdx+8]
  mov qword ptr [rbp-104], rax
  lea rax, [rip + vuna_static_vuna_gv_Vunac_x46_Elab_x46_Match_x46_stripAsPat_1]
  mov qword ptr [rbp-112], rax
  mov rax, [rbp-96]
  mov qword ptr [rbp-120], rax
  mov rdi, [rbp-112]
  mov rsi, rax
  call vuna_Base_x46_Data_x46_List_x46_map
  mov qword ptr [rbp-128], rax
  mov rdi, [rbp-16]
  mov rsi, [rbp-24]
  mov rdx, rbx
  mov rcx, [rbp-40]
  mov r8, rax
  call vuna_Vunac_x46_Elab_x46_Coverage_x46_clauseCoverWith
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-144], rax
  cmp qword ptr [rbp-144], 0
  jne .L104
  mov rdi, [rbp-96]
  mov qword ptr [rbp-96], 0
  mov rsi, [rbp-104]
  mov qword ptr [rbp-104], 0
  call vuna_Vunac_x46_Elab_x46_Match_x46_clauseHeadSpan
  mov qword ptr [rbp-152], rax
  call rt_alloc16
  mov qword ptr [rbp-160], rax
  mov rdx, rax
  mov qword ptr [rdx], 5
  mov rax, rdx
  mov qword ptr [rbp-160], 0
  mov qword ptr [rbp-168], rax
  mov rdi, [rbp-152]
  mov qword ptr [rbp-152], 0
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Vunac_x46_Base_x46_ErrorCatalog_x46_Elab_x46_tcErr0
  .L104:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], rax
  mov rax, [rbp-128]
  mov qword ptr [rbp-176], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-184], rax
  call rt_alloc32
  mov qword ptr [rbp-192], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-176]
  mov rdx, [rbp-192]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-184]
  mov rdx, [rbp-192]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-40], rdx
  mov rax, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov qword ptr [rbp-48], rax
  jmp .L101
  .L102:
  cmp qword ptr [rbp-64], 0
  jne .L106
  .L102x:
  mov rax, 1
  mov qword ptr [rbp-200], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-208], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-200]
  mov rdx, [rbp-208]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-208], 0
  jmp .L107
  .L106:
  call rt_trap_impossible
  .L107:
  .L103:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_gv_Vunac_x46_Elab_x46_Match_x46_stripAsPat
vuna_gv_Vunac_x46_Elab_x46_Match_x46_stripAsPat:
  mov rdi, rsi
  jmp vuna_Vunac_x46_Elab_x46_Match_x46_stripAsPat
.globl vuna_Vunac_x46_Elab_x46_Match_x46_matrixOf
vuna_Vunac_x46_Elab_x46_Match_x46_matrixOf:
  push rbp
  mov rbp, rsp
  sub rsp, 64
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L108:
  lea rax, [rip + vuna_static_vuna_gv_Base_x46_Data_x46_List_x46_map_2]
  mov qword ptr [rbp-24], rax
  lea rax, [rip + vuna_static_vuna_gv_Vunac_x46_Elab_x46_Match_x46_stripAsPat_1]
  mov qword ptr [rbp-32], rax
  mov rax, [rbp-24]
  mov rax, [rax+8]
  cmp rax, 1
  jne .L109
  mov rsi, [rbp-32]
  mov rdi, [rbp-24]
  mov r11, [rdi]
  call r11
  jmp .L110
  .L109:
  sub rsp, 8
  mov rax, [rbp-32]
  push rax
  mov rdx, rsp
  mov rsi, 1
  mov rdi, [rbp-24]
  call rt_apply
  add rsp, 16
  .L110:
  mov qword ptr [rbp-40], rax
  lea rax, [rip + vuna_static_vuna_gv_Base_x46_Data_x46_Tuple_x46_Ops_x46_firstOf_1]
  mov qword ptr [rbp-48], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-56], rax
  mov rdi, [rbp-48]
  mov rsi, rax
  call vuna_Base_x46_Data_x46_List_x46_map
  mov qword ptr [rbp-64], rax
  mov rdi, [rbp-40]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Base_x46_Data_x46_List_x46_map
.globl vuna_Vunac_x46_Elab_x46_Match_x46_checkReachableWith
vuna_Vunac_x46_Elab_x46_Match_x46_checkReachableWith:
  push rbp
  mov rbp, rsp
  sub rsp, 112
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  .L111:
  mov rdi, [rbp-32]
  call vuna_Vunac_x46_Elab_x46_Match_x46_matrixOf
  mov qword ptr [rbp-40], rax
  mov rdi, rax
  call vuna_Vunac_x46_Elab_x46_Coverage_x46_uniformArity
  test rax, rax
  je .L112
  mov rax, [rbp-16]
  mov qword ptr [rbp-48], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-56], rax
  mov rdi, [rbp-40]
  call vuna_Vunac_x46_Elab_x46_Coverage_x46_coverageFuelFor
  mov qword ptr [rbp-64], rax
  mov rdi, rax
  call rt_nat_from_int
  mov qword ptr [rbp-72], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-80], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-88], rax
  mov rdi, [rbp-48]
  mov rsi, [rbp-56]
  mov rdx, [rbp-72]
  mov rcx, [rbp-80]
  mov r8, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vunac_x46_Elab_x46_Match_x46_reachableGo
  .L112:
  mov rax, 1
  mov qword ptr [rbp-96], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-104], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-96]
  mov rdx, [rbp-104]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  .L113:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Elab_x46_Match_x46_arityOf
vuna_Vunac_x46_Elab_x46_Match_x46_arityOf:
  push rbp
  mov rbp, rsp
  sub rsp, 96
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L114:
  mov rax, [rbp-16]
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-32], rax
  cmp qword ptr [rbp-32], 1
  jne .L115
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov qword ptr [rbp-40], rax
  mov rdx, [rbp-24]
  mov rax, [rdx+16]
  mov rax, [rbp-40]
  mov qword ptr [rbp-56], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-64], rax
  mov rdx, [rbp-56]
  mov rax, [rdx+8]
  mov rdi, [rbp-64]
  call vuna_Base_x46_Data_x46_List_x46_length
  mov qword ptr [rbp-80], rax
  mov rdi, rax
  call rt_nat_to_int
  mov qword ptr [rbp-88], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-96], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-88]
  mov rdx, [rbp-96]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L116
  .L115:
  cmp qword ptr [rbp-32], 0
  jne .L117
  .L115x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L118
  .L117:
  call rt_trap_impossible
  .L118:
  .L116:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Elab_x46_Match_x46_paramNamesGo
vuna_Vunac_x46_Elab_x46_Match_x46_paramNamesGo:
  push rbx
  push r12
  push rbp
  mov rbp, rsp
  sub rsp, 96
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-16], 0
  mov rbx, rdi
  mov r12, rsi
  mov qword ptr [rbp-32], rdx
  .L119:
  jmp .L121
  .L120:
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-40], rax
  mov qword ptr [rbp-48], r12
  lea rax, [rip + .Llit_0]
  mov qword ptr [rbp-56], rax
  mov rax, r12
  sub rax, rbx
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-64], rax
  mov rdi, rax
  call rt_str_from_int
  mov qword ptr [rbp-72], rax
  mov rdi, [rbp-56]
  mov rsi, rax
  call rt_str_concat
  mov qword ptr [rbp-80], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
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
  mov qword ptr [rbp-32], rdx
  mov rbx, [rbp-40]
  mov rax, r12
  mov r12, rax
  .L121:
  test rbx, rbx
  jg .L120
  .L121x:
  mov rdi, [rbp-32]
  mov rsp, rbp
  pop rbp
  pop r12
  pop rbx
  jmp vuna_Base_x46_Data_x46_List_x46_reverse
.globl vuna_Vunac_x46_Elab_x46_Match_x46_paramNames
vuna_Vunac_x46_Elab_x46_Match_x46_paramNames:
  push rbp
  mov rbp, rsp
  sub rsp, 48
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .p2align 4
  .L122:
  mov rax, [rbp-16]
  mov qword ptr [rbp-24], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-32], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-40], rax
  mov rdi, [rbp-24]
  mov rsi, [rbp-32]
  mov rdx, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vunac_x46_Elab_x46_Match_x46_paramNamesGo
.globl vuna_Vunac_x46_Elab_x46_Match_x46_wrapLambdas
vuna_Vunac_x46_Elab_x46_Match_x46_wrapLambdas:
  push rbp
  mov rbp, rsp
  sub rsp, 144
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-144], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L123:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 1
  jne .L124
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
  mov rax, [rip + rt_caf_Vunac_x46_Base_x46_Loc_x46_spanEmpty]
  mov qword ptr [rbp-72], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-80], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov rdx, [rbp-80]
  mov qword ptr [rdx], rax
  mov rax, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov rdx, [rbp-80]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-80], 0
  mov qword ptr [rbp-88], rax
  lea rax, [rip + rt_zero_ctor]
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
  mov qword ptr [rbp-104], 0
  mov qword ptr [rbp-112], rax
  mov rdi, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov rsi, [rbp-24]
  mov qword ptr [rbp-24], 0
  call vuna_Vunac_x46_Elab_x46_Match_x46_wrapLambdas
  mov qword ptr [rbp-120], rax
  mov rdi, [rip + rt_caf_Vunac_x46_Base_x46_Loc_x46_spanEmpty]
  call vuna_Vunac_x46_Frontend_x46_Ast_x46_detachedNodeRef
  mov qword ptr [rbp-128], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-136], rax
  mov rdx, rax
  mov qword ptr [rdx], 3
  mov rax, [rbp-112]
  mov qword ptr [rbp-112], 0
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
  jmp .L125
  .L124:
  cmp qword ptr [rbp-40], 0
  jne .L126
  .L124x:
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  jmp .L127
  .L126:
  call rt_trap_impossible
  .L127:
  .L125:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Elab_x46_Match_x46_litPatMatches
vuna_Vunac_x46_Elab_x46_Match_x46_litPatMatches:
  push rbx
  push r12
  push rbp
  mov rbp, rsp
  sub rsp, 368
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L128:
  mov rax, [rbp-16]
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 5
  jne .L129
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-48], rax
  mov rdx, [rbp-32]
  mov rax, [rdx+16]
  mov rax, [rbp-24]
  mov qword ptr [rbp-64], rax
  mov rdx, rax
  mov rax, [rdx]
  mov r12, rax
  cmp r12, 5
  jne .L131
  mov rdx, [rbp-64]
  mov rax, [rdx+8]
  mov qword ptr [rbp-80], rax
  mov rdx, [rbp-64]
  mov rax, [rdx+16]
  mov rdi, [rbp-48]
  mov rsi, [rbp-80]
  mov rsp, rbp
  pop rbp
  pop r12
  pop rbx
  jmp rt_str_eq
  .L131:
  test r12, r12
  jne .L133
  .L131x:
  mov rdx, [rbp-64]
  mov rax, [rdx+8]
  mov rdx, [rbp-64]
  mov rax, [rdx+16]
  mov rax, 1
  jmp .L134
  .L133:
  cmp r12, 2
  jne .L135
  .L133x:
  mov rdx, [rbp-64]
  mov rax, [rdx+8]
  mov rax, 1
  jmp .L136
  .L135:
  cmp r12, 1
  jne .L137
  .L135x:
  mov rdx, [rbp-64]
  mov rax, [rdx+8]
  mov rdx, [rbp-64]
  mov rax, [rdx+16]
  mov rdx, [rbp-64]
  mov rax, [rdx+24]
  mov rax, 0
  jmp .L138
  .L137:
  cmp r12, 3
  jne .L139
  .L137x:
  mov rdx, [rbp-64]
  mov rax, [rdx+8]
  mov rdx, [rbp-64]
  mov rax, [rdx+16]
  mov rdx, [rbp-64]
  mov rax, [rdx+24]
  mov rax, 0
  jmp .L140
  .L139:
  cmp r12, 4
  jne .L141
  .L139x:
  mov rdx, [rbp-64]
  mov rax, [rdx+8]
  mov rdx, [rbp-64]
  mov rax, [rdx+16]
  mov rax, 0
  jmp .L142
  .L141:
  cmp r12, 6
  jne .L143
  .L141x:
  mov rdx, [rbp-64]
  mov rax, [rdx+8]
  mov rdx, [rbp-64]
  mov rax, [rdx+16]
  mov rdx, [rbp-64]
  mov rax, [rdx+24]
  mov rax, 0
  jmp .L144
  .L143:
  call rt_trap_impossible
  .L144:
  .L142:
  .L140:
  .L138:
  .L136:
  .L134:
  .L132:
  jmp .L130
  .L129:
  cmp qword ptr [rbp-40], 4
  jne .L145
  .L129x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-208], rax
  mov rdx, [rbp-32]
  mov rax, [rdx+16]
  mov rax, [rbp-24]
  mov qword ptr [rbp-224], rax
  mov rdx, rax
  mov rax, [rdx]
  mov rbx, rax
  cmp rbx, 4
  jne .L147
  mov rdx, [rbp-224]
  mov rax, [rdx+8]
  mov qword ptr [rbp-240], rax
  mov rdx, [rbp-224]
  mov rax, [rdx+16]
  xor rax, rax
  mov r11, [rbp-208]
  mov r10, [rbp-240]
  cmp r11, r10
  sete al
  jmp .L148
  .L147:
  test rbx, rbx
  jne .L149
  .L147x:
  mov rdx, [rbp-224]
  mov rax, [rdx+8]
  mov rdx, [rbp-224]
  mov rax, [rdx+16]
  mov rax, 1
  jmp .L150
  .L149:
  cmp rbx, 2
  jne .L151
  .L149x:
  mov rdx, [rbp-224]
  mov rax, [rdx+8]
  mov rax, 1
  jmp .L152
  .L151:
  cmp rbx, 1
  jne .L153
  .L151x:
  mov rdx, [rbp-224]
  mov rax, [rdx+8]
  mov rdx, [rbp-224]
  mov rax, [rdx+16]
  mov rdx, [rbp-224]
  mov rax, [rdx+24]
  mov rax, 0
  jmp .L154
  .L153:
  cmp rbx, 3
  jne .L155
  .L153x:
  mov rdx, [rbp-224]
  mov rax, [rdx+8]
  mov rdx, [rbp-224]
  mov rax, [rdx+16]
  mov rdx, [rbp-224]
  mov rax, [rdx+24]
  mov rax, 0
  jmp .L156
  .L155:
  cmp rbx, 5
  jne .L157
  .L155x:
  mov rdx, [rbp-224]
  mov rax, [rdx+8]
  mov rdx, [rbp-224]
  mov rax, [rdx+16]
  mov rax, 0
  jmp .L158
  .L157:
  cmp rbx, 6
  jne .L159
  .L157x:
  mov rdx, [rbp-224]
  mov rax, [rdx+8]
  mov rdx, [rbp-224]
  mov rax, [rdx+16]
  mov rdx, [rbp-224]
  mov rax, [rdx+24]
  mov rax, 0
  jmp .L160
  .L159:
  call rt_trap_impossible
  .L160:
  .L158:
  .L156:
  .L154:
  .L152:
  .L150:
  .L148:
  jmp .L146
  .L145:
  mov rax, 0
  .L146:
  .L130:
  mov rsp, rbp
  pop rbp
  pop r12
  pop rbx
  ret
.globl vuna_Vunac_x46_Elab_x46_Match_x46_litPatExpr
vuna_Vunac_x46_Elab_x46_Match_x46_litPatExpr:
  push rbp
  mov rbp, rsp
  sub rsp, 208
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L161:
  mov rax, [rbp-16]
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-32], rax
  cmp qword ptr [rbp-32], 5
  jne .L162
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov qword ptr [rbp-40], rax
  mov rdx, [rbp-24]
  mov rax, [rdx+16]
  mov qword ptr [rbp-48], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-56], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-64], rax
  call rt_alloc32
  mov qword ptr [rbp-72], rax
  mov rdx, rax
  mov qword ptr [rdx], 2
  mov rax, [rbp-56]
  mov rdx, [rbp-72]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-64]
  mov rdx, [rbp-72]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  jmp .L163
  .L162:
  cmp qword ptr [rbp-32], 4
  jne .L164
  .L162x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov qword ptr [rbp-80], rax
  mov rdx, [rbp-24]
  mov rax, [rdx+16]
  mov qword ptr [rbp-88], rax
  mov rax, [rbp-80]
  mov qword ptr [rbp-96], rax
  mov rax, [rbp-88]
  mov qword ptr [rbp-104], rax
  call rt_alloc32
  mov qword ptr [rbp-112], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-96]
  mov rdx, [rbp-112]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-104]
  mov rdx, [rbp-112]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  jmp .L165
  .L164:
  mov rax, 0
  mov qword ptr [rbp-120], rax
  lea rax, [rip + .Llit_1]
  mov qword ptr [rbp-128], rax
  mov rax, 0
  mov qword ptr [rbp-136], rax
  mov rax, 0
  mov qword ptr [rbp-144], rax
  mov rax, 0
  mov qword ptr [rbp-152], rax
  mov rax, 0
  mov qword ptr [rbp-160], rax
  mov rax, 0
  mov qword ptr [rbp-168], rax
  mov rax, 0
  mov qword ptr [rbp-176], rax
  mov rdi, 56
  call rt_alloc_fast
  mov qword ptr [rbp-184], rax
  mov rax, [rbp-128]
  mov rdx, [rbp-184]
  mov qword ptr [rdx], rax
  mov rax, [rbp-136]
  mov rdx, [rbp-184]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-144]
  mov rdx, [rbp-184]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-152]
  mov rdx, [rbp-184]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-160]
  mov rdx, [rbp-184]
  mov qword ptr [rdx+32], rax
  mov rax, [rbp-168]
  mov rdx, [rbp-184]
  mov qword ptr [rdx+40], rax
  mov rax, [rbp-176]
  mov rdx, [rbp-184]
  mov qword ptr [rdx+48], rax
  mov rax, rdx
  mov qword ptr [rbp-192], rax
  mov rdi, rax
  call vuna_Vunac_x46_Frontend_x46_Ast_x46_detachedNodeRef
  mov qword ptr [rbp-200], rax
  call rt_alloc32
  mov qword ptr [rbp-208], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-120]
  mov rdx, [rbp-208]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-200]
  mov rdx, [rbp-208]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  .L165:
  .L163:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Elab_x46_Match_x46_hasAsHead
vuna_Vunac_x46_Elab_x46_Match_x46_hasAsHead:
  push rbp
  mov rbp, rsp
  sub rsp, 144
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-144], 0
  mov qword ptr [rbp-136], 0
  mov qword ptr [rbp-128], 0
  mov qword ptr [rbp-104], 0
  mov qword ptr [rbp-72], 0
  mov qword ptr [rbp-16], rdi
  .L166:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-32], rax
  cmp qword ptr [rbp-32], 1
  jne .L167
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov qword ptr [rbp-40], rax
  mov rdx, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-48], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-56], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-64], rax
  mov rdx, [rbp-56]
  mov rax, [rdx+8]
  mov rax, [rbp-64]
  mov qword ptr [rbp-80], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-88], rax
  cmp qword ptr [rbp-88], 1
  jne .L169
  mov rdx, [rbp-80]
  mov rax, [rdx+8]
  mov qword ptr [rbp-96], rax
  mov rdx, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov rax, [rdx+16]
  mov rax, [rbp-96]
  mov qword ptr [rbp-112], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-120], rax
  cmp qword ptr [rbp-120], 1
  jne .L171
  mov rdx, [rbp-112]
  mov rax, [rdx+8]
  mov rdx, [rbp-112]
  mov rax, [rdx+16]
  mov rdx, [rbp-112]
  mov qword ptr [rbp-112], 0
  mov rax, [rdx+24]
  mov rax, 1
  jmp .L172
  .L171:
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-16], rax
  jmp .L166
  .L172:
  jmp .L170
  .L169:
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-16], rax
  jmp .L166
  .L170:
  jmp .L168
  .L167:
  cmp qword ptr [rbp-32], 0
  jne .L173
  .L167x:
  mov rax, 0
  jmp .L174
  .L173:
  call rt_trap_impossible
  .L174:
  .L168:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Elab_x46_Match_x46_innerOfHead
vuna_Vunac_x46_Elab_x46_Match_x46_innerOfHead:
  push rbp
  mov rbp, rsp
  sub rsp, 64
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L175:
  mov rax, [rbp-16]
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-32], rax
  cmp qword ptr [rbp-32], 1
  jne .L176
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov rdx, [rbp-24]
  mov rax, [rdx+16]
  mov qword ptr [rbp-48], rax
  mov rdx, [rbp-24]
  mov rax, [rdx+24]
  mov rax, [rbp-48]
  jmp .L177
  .L176:
  mov rax, [rbp-16]
  .L177:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Elab_x46_Match_x46_firstPatSpan
vuna_Vunac_x46_Elab_x46_Match_x46_firstPatSpan:
  push rbp
  mov rbp, rsp
  sub rsp, 240
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L178:
  mov rax, [rbp-16]
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-32], rax
  cmp qword ptr [rbp-32], 1
  jne .L179
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov qword ptr [rbp-40], rax
  mov rdx, [rbp-24]
  mov rax, [rdx+16]
  mov rax, [rbp-40]
  mov qword ptr [rbp-56], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-64], rax
  mov rdx, [rbp-56]
  mov rax, [rdx+8]
  mov rax, [rbp-64]
  mov qword ptr [rbp-80], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-88], rax
  cmp qword ptr [rbp-88], 1
  jne .L181
  mov rdx, [rbp-80]
  mov rax, [rdx+8]
  mov qword ptr [rbp-96], rax
  mov rdx, [rbp-80]
  mov rax, [rdx+16]
  mov rdi, [rbp-96]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vunac_x46_Frontend_x46_Ast_x46_patSpan
  .L181:
  lea rax, [rip + .Llit_1]
  mov qword ptr [rbp-112], rax
  mov rax, 0
  mov qword ptr [rbp-120], rax
  mov rax, 0
  mov qword ptr [rbp-128], rax
  mov rax, 0
  mov qword ptr [rbp-136], rax
  mov rax, 0
  mov qword ptr [rbp-144], rax
  mov rax, 0
  mov qword ptr [rbp-152], rax
  mov rax, 0
  mov qword ptr [rbp-160], rax
  mov rdi, 56
  call rt_alloc_fast
  mov qword ptr [rbp-168], rax
  mov rax, [rbp-112]
  mov rdx, [rbp-168]
  mov qword ptr [rdx], rax
  mov rax, [rbp-120]
  mov rdx, [rbp-168]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-128]
  mov rdx, [rbp-168]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-136]
  mov rdx, [rbp-168]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-144]
  mov rdx, [rbp-168]
  mov qword ptr [rdx+32], rax
  mov rax, [rbp-152]
  mov rdx, [rbp-168]
  mov qword ptr [rdx+40], rax
  mov rax, [rbp-160]
  mov rdx, [rbp-168]
  mov qword ptr [rdx+48], rax
  mov rax, rdx
  .L182:
  jmp .L180
  .L179:
  lea rax, [rip + .Llit_1]
  mov qword ptr [rbp-176], rax
  mov rax, 0
  mov qword ptr [rbp-184], rax
  mov rax, 0
  mov qword ptr [rbp-192], rax
  mov rax, 0
  mov qword ptr [rbp-200], rax
  mov rax, 0
  mov qword ptr [rbp-208], rax
  mov rax, 0
  mov qword ptr [rbp-216], rax
  mov rax, 0
  mov qword ptr [rbp-224], rax
  mov rdi, 56
  call rt_alloc_fast
  mov qword ptr [rbp-232], rax
  mov rax, [rbp-176]
  mov rdx, [rbp-232]
  mov qword ptr [rdx], rax
  mov rax, [rbp-184]
  mov rdx, [rbp-232]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-192]
  mov rdx, [rbp-232]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-200]
  mov rdx, [rbp-232]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-208]
  mov rdx, [rbp-232]
  mov qword ptr [rdx+32], rax
  mov rax, [rbp-216]
  mov rdx, [rbp-232]
  mov qword ptr [rdx+40], rax
  mov rax, [rbp-224]
  mov rdx, [rbp-232]
  mov qword ptr [rdx+48], rax
  mov rax, rdx
  .L180:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Elab_x46_Match_x46_familyOfCtor
vuna_Vunac_x46_Elab_x46_Match_x46_familyOfCtor:
  push rbp
  mov rbp, rsp
  sub rsp, 160
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-72], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L183:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 1
  jne .L184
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
  mov rax, [rdx]
  mov rdx, [rbp-64]
  mov rax, [rdx+8]
  mov qword ptr [rbp-80], rax
  mov rdx, [rbp-64]
  mov rax, [rdx+16]
  mov qword ptr [rbp-88], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-96], rax
  lea rax, [rip + vuna_static_vuna_gv_Base_x46_Data_x46_Tuple_x46_Ops_x46_firstOf_1]
  mov qword ptr [rbp-104], rax
  mov rax, [rbp-88]
  mov qword ptr [rbp-112], rax
  mov rdi, [rbp-104]
  mov rsi, rax
  call vuna_Base_x46_Data_x46_List_x46_map
  mov qword ptr [rbp-120], rax
  mov rdi, [rbp-96]
  mov rsi, rax
  call vuna_Base_x46_Data_x46_List_x46_memName
  test rax, rax
  je .L186
  mov rax, [rbp-80]
  mov qword ptr [rbp-128], rax
  mov rax, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov qword ptr [rbp-136], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-144], rax
  mov rax, [rbp-128]
  mov rdx, [rbp-144]
  mov qword ptr [rdx], rax
  mov rax, [rbp-136]
  mov qword ptr [rbp-136], 0
  mov rdx, [rbp-144]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-144], 0
  mov qword ptr [rbp-152], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-160], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-152]
  mov qword ptr [rbp-152], 0
  mov rdx, [rbp-160]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-160], 0
  jmp .L187
  .L186:
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-16], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], rax
  jmp .L183
  .L187:
  jmp .L185
  .L184:
  cmp qword ptr [rbp-40], 0
  jne .L188
  .L184x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L189
  .L188:
  call rt_trap_impossible
  .L189:
  .L185:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Elab_x46_Match_x46_anyIn
vuna_Vunac_x46_Elab_x46_Match_x46_anyIn:
  push rbp
  mov rbp, rsp
  sub rsp, 96
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-96], 0
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L190:
  mov rax, [rbp-16]
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 1
  jne .L191
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+16]
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-64], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-72], rax
  cmp qword ptr [rbp-72], 1
  jne .L193
  mov rdx, [rbp-64]
  mov rax, [rdx+8]
  mov qword ptr [rbp-80], rax
  mov rdx, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-88], rax
  mov rdi, [rbp-80]
  mov rsi, [rbp-16]
  call vuna_Base_x46_Data_x46_List_x46_memName
  test rax, rax
  je .L195
  mov rax, 1
  jmp .L196
  .L195:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], rax
  mov rax, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov qword ptr [rbp-24], rax
  jmp .L190
  .L196:
  jmp .L194
  .L193:
  cmp qword ptr [rbp-72], 0
  jne .L197
  .L193x:
  mov rax, 0
  jmp .L198
  .L197:
  call rt_trap_impossible
  .L198:
  .L194:
  jmp .L192
  .L191:
  cmp qword ptr [rbp-40], 0
  jne .L199
  .L191x:
  mov rax, 0
  jmp .L200
  .L199:
  call rt_trap_impossible
  .L200:
  .L192:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Elab_x46_Match_x46_uniqueTargetFamilyGo
vuna_Vunac_x46_Elab_x46_Match_x46_uniqueTargetFamilyGo:
  push rbp
  mov rbp, rsp
  sub rsp, 160
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-144], 0
  mov qword ptr [rbp-112], 0
  mov qword ptr [rbp-96], 0
  mov qword ptr [rbp-72], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  .L201:
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-40], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-48], rax
  cmp qword ptr [rbp-48], 1
  jne .L202
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov qword ptr [rbp-56], rax
  mov rdx, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-64], rax
  mov rdi, [rbp-16]
  mov rsi, [rbp-56]
  call vuna_Vunac_x46_Elab_x46_Match_x46_familyOfCtor
  mov qword ptr [rbp-80], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-88], rax
  cmp qword ptr [rbp-88], 1
  jne .L204
  mov rdx, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-104], rax
  mov rdx, rax
  mov rax, [rdx]
  mov rdx, [rbp-104]
  mov rax, [rdx+8]
  mov qword ptr [rbp-120], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-128], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-136], rax
  cmp qword ptr [rbp-136], 1
  jne .L206
  mov rdx, [rbp-128]
  mov qword ptr [rbp-128], 0
  mov rax, [rdx+8]
  lea rax, [rip + rt_zero_ctor]
  jmp .L207
  .L206:
  cmp qword ptr [rbp-136], 0
  jne .L208
  .L206x:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-24], rax
  mov rax, [rbp-120]
  mov qword ptr [rbp-120], 0
  mov qword ptr [rbp-152], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-160], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-152]
  mov rdx, [rbp-160]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-32], rdx
  jmp .L201
  .L208:
  call rt_trap_impossible
  .L209:
  .L207:
  jmp .L205
  .L204:
  cmp qword ptr [rbp-88], 0
  jne .L210
  .L204x:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-24], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], rax
  jmp .L201
  .L210:
  call rt_trap_impossible
  .L211:
  .L205:
  jmp .L203
  .L202:
  cmp qword ptr [rbp-48], 0
  jne .L212
  .L202x:
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  jmp .L213
  .L212:
  call rt_trap_impossible
  .L213:
  .L203:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Elab_x46_Match_x46_uniqueTargetFamily
vuna_Vunac_x46_Elab_x46_Match_x46_uniqueTargetFamily:
  push rbp
  mov rbp, rsp
  sub rsp, 48
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .p2align 4
  .L214:
  mov rax, [rbp-16]
  mov qword ptr [rbp-32], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-40], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-48], rax
  mov rdi, [rbp-32]
  mov rsi, [rbp-40]
  mov rdx, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vunac_x46_Elab_x46_Match_x46_uniqueTargetFamilyGo
.globl vuna_Vunac_x46_Elab_x46_Match_x46_overloadFamily
vuna_Vunac_x46_Elab_x46_Match_x46_overloadFamily:
  push rbp
  mov rbp, rsp
  sub rsp, 160
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L215:
  mov rdi, [rbp-24]
  call vuna_Vunac_x46_Frontend_x46_Reserved_x46_overCtorTargets
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 0
  jne .L216
  lea rax, [rip + rt_zero_ctor]
  jmp .L217
  .L216:
  mov rax, [rbp-32]
  mov qword ptr [rbp-48], rax
  mov rdi, [rbp-16]
  mov rsi, [rip + rt_caf_Vunac_x46_Base_x46_Intrinsics_x46_listFamilyName]
  call vuna_Vunac_x46_Elab_x46_Coverage_x46_familyNamed
  mov qword ptr [rbp-56], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-64], rax
  cmp qword ptr [rbp-64], 1
  jne .L218
  mov rdx, [rbp-56]
  mov rax, [rdx+8]
  mov qword ptr [rbp-80], rax
  mov rdx, rax
  mov rax, [rdx]
  mov rdx, [rbp-80]
  mov rax, [rdx+8]
  mov rdx, [rbp-80]
  mov rax, [rdx+16]
  mov qword ptr [rbp-104], rax
  lea rax, [rip + vuna_static_vuna_gv_Base_x46_Data_x46_Tuple_x46_Ops_x46_firstOf_1]
  mov qword ptr [rbp-112], rax
  mov rax, [rbp-104]
  mov qword ptr [rbp-120], rax
  mov rdi, [rbp-112]
  mov rsi, rax
  call vuna_Base_x46_Data_x46_List_x46_map
  mov qword ptr [rbp-128], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-136], rax
  mov rdi, [rbp-128]
  mov rsi, rax
  call vuna_Vunac_x46_Elab_x46_Match_x46_anyIn
  test rax, rax
  je .L220
  mov rax, [rbp-104]
  mov qword ptr [rbp-144], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-152], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-144]
  mov rdx, [rbp-152]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L221
  .L220:
  mov rdi, [rbp-16]
  mov rsi, [rbp-48]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vunac_x46_Elab_x46_Match_x46_uniqueTargetFamily
  .L221:
  jmp .L219
  .L218:
  cmp qword ptr [rbp-64], 0
  jne .L222
  .L218x:
  mov rdi, [rbp-16]
  mov rsi, [rbp-48]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vunac_x46_Elab_x46_Match_x46_uniqueTargetFamily
  .L222:
  call rt_trap_impossible
  .L223:
  .L219:
  .L217:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Elab_x46_Match_x46_familyOfHead
vuna_Vunac_x46_Elab_x46_Match_x46_familyOfHead:
  push rbp
  mov rbp, rsp
  sub rsp, 224
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L224:
  mov rdi, [rbp-16]
  mov rsi, [rbp-24]
  call vuna_Vunac_x46_Elab_x46_Match_x46_familyOfCtor
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 1
  jne .L225
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-48], rax
  mov rdi, rax
  call vuna_Base_x46_Data_x46_Tuple_x46_Ops_x46_secondOf
  mov qword ptr [rbp-56], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-64], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-56]
  mov rdx, [rbp-64]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L226
  .L225:
  cmp qword ptr [rbp-40], 0
  jne .L227
  .L225x:
  mov rdi, [rbp-24]
  call vuna_Vunac_x46_Frontend_x46_Reserved_x46_classify
  mov qword ptr [rbp-80], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-88], rax
  cmp qword ptr [rbp-88], 1
  jne .L229
  mov rdx, [rbp-80]
  mov rdx, [rdx+8]
  mov rax, [rdx]
  mov qword ptr [rbp-112], rax
  cmp qword ptr [rbp-112], 1
  jne .L231
  mov rax, [rbp-16]
  mov qword ptr [rbp-120], rax
  lea rax, [rip + .Llit_2]
  mov qword ptr [rbp-128], rax
  lea rax, [rip + .Llit_3]
  mov qword ptr [rbp-136], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-144], rax
  call rt_alloc32
  mov qword ptr [rbp-152], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-136]
  mov rdx, [rbp-152]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-144]
  mov rdx, [rbp-152]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-160], rdx
  call rt_alloc32
  mov qword ptr [rbp-168], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-128]
  mov rdx, [rbp-168]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-160]
  mov rdx, [rbp-168]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-176], rax
  mov rdi, [rbp-120]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vunac_x46_Elab_x46_Coverage_x46_familyOfShortCtors
  .L231:
  cmp qword ptr [rbp-112], 0
  jne .L233
  .L231x:
  mov rax, [rbp-16]
  mov qword ptr [rbp-184], rax
  lea rax, [rip + .Llit_4]
  mov qword ptr [rbp-192], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-200], rax
  call rt_alloc32
  mov qword ptr [rbp-208], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-192]
  mov rdx, [rbp-208]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-200]
  mov rdx, [rbp-208]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-216], rax
  mov rdi, [rbp-184]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vunac_x46_Elab_x46_Coverage_x46_familyOfShortCtors
  .L233:
  mov rdi, [rbp-16]
  mov rsi, [rbp-24]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vunac_x46_Elab_x46_Match_x46_overloadFamily
  .L229:
  mov rdi, [rbp-16]
  mov rsi, [rbp-24]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vunac_x46_Elab_x46_Match_x46_overloadFamily
  .L230:
  jmp .L228
  .L227:
  call rt_trap_impossible
  .L228:
  .L226:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Elab_x46_Match_x46_canonHeads
vuna_Vunac_x46_Elab_x46_Match_x46_canonHeads:
  push rbp
  mov rbp, rsp
  sub rsp, 160
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L235:
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 1
  jne .L236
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
  call vuna_Vunac_x46_Elab_x46_Coverage_x46_sentinelCtorIn
  mov qword ptr [rbp-64], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-72], rax
  cmp qword ptr [rbp-72], 0
  jne .L238
  lea rax, [rip + rt_zero_ctor]
  jmp .L239
  .L238:
  cmp qword ptr [rbp-72], 1
  jne .L240
  .L238x:
  mov rdx, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-80], rax
  mov rdi, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov rsi, [rbp-56]
  mov qword ptr [rbp-56], 0
  call vuna_Vunac_x46_Elab_x46_Match_x46_canonHeads
  mov qword ptr [rbp-88], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-96], rax
  cmp qword ptr [rbp-96], 0
  jne .L242
  lea rax, [rip + rt_zero_ctor]
  jmp .L243
  .L242:
  cmp qword ptr [rbp-96], 1
  jne .L244
  .L242x:
  mov rdx, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-104], rax
  mov rax, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov qword ptr [rbp-112], rax
  mov rax, [rbp-104]
  mov qword ptr [rbp-104], 0
  mov qword ptr [rbp-120], rax
  call rt_alloc32
  mov qword ptr [rbp-128], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-112]
  mov qword ptr [rbp-112], 0
  mov rdx, [rbp-128]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-120]
  mov qword ptr [rbp-120], 0
  mov rdx, [rbp-128]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-128], 0
  mov qword ptr [rbp-136], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-144], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-136]
  mov qword ptr [rbp-136], 0
  mov rdx, [rbp-144]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-144], 0
  jmp .L245
  .L244:
  call rt_trap_impossible
  .L245:
  .L243:
  jmp .L241
  .L240:
  call rt_trap_impossible
  .L241:
  .L239:
  jmp .L237
  .L236:
  cmp qword ptr [rbp-40], 0
  jne .L246
  .L236x:
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-152], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-160], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-152]
  mov qword ptr [rbp-152], 0
  mov rdx, [rbp-160]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-160], 0
  jmp .L247
  .L246:
  call rt_trap_impossible
  .L247:
  .L237:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Elab_x46_Match_x46_familyCoverVerdict
vuna_Vunac_x46_Elab_x46_Match_x46_familyCoverVerdict:
  push rbp
  mov rbp, rsp
  sub rsp, 160
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L248:
  mov rax, [rbp-24]
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 1
  jne .L249
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-48], rax
  mov rdx, [rbp-32]
  mov rax, [rdx+16]
  mov rdi, [rbp-16]
  mov rsi, [rbp-48]
  call vuna_Vunac_x46_Elab_x46_Match_x46_familyOfHead
  mov qword ptr [rbp-64], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-72], rax
  cmp qword ptr [rbp-72], 0
  jne .L251
  call rt_alloc16
  mov qword ptr [rbp-80], rax
  mov rdx, rax
  mov qword ptr [rdx], 2
  mov rax, rdx
  jmp .L252
  .L251:
  cmp qword ptr [rbp-72], 1
  jne .L253
  .L251x:
  mov rdx, [rbp-64]
  mov rax, [rdx+8]
  mov qword ptr [rbp-88], rax
  lea rax, [rip + vuna_static_vuna_gv_Base_x46_Data_x46_Tuple_x46_Ops_x46_firstOf_1]
  mov qword ptr [rbp-96], rax
  mov rax, [rbp-88]
  mov qword ptr [rbp-104], rax
  mov rdi, [rbp-96]
  mov rsi, rax
  call vuna_Base_x46_Data_x46_List_x46_map
  mov qword ptr [rbp-112], rax
  mov rdi, [rbp-88]
  mov rsi, [rbp-24]
  call vuna_Vunac_x46_Elab_x46_Match_x46_canonHeads
  mov qword ptr [rbp-120], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-128], rax
  cmp qword ptr [rbp-128], 0
  jne .L255
  call rt_alloc16
  mov qword ptr [rbp-136], rax
  mov rdx, rax
  mov qword ptr [rdx], 2
  mov rax, rdx
  jmp .L256
  .L255:
  cmp qword ptr [rbp-128], 1
  jne .L257
  .L255x:
  mov rdx, [rbp-120]
  mov rax, [rdx+8]
  mov qword ptr [rbp-144], rax
  mov rdi, [rbp-112]
  mov rsi, rax
  call vuna_Base_x46_Data_x46_List_x46_allMem
  test rax, rax
  je .L259
  lea rax, [rip + rt_zero_ctor]
  jmp .L260
  .L259:
  call rt_alloc16
  mov qword ptr [rbp-152], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, rdx
  .L260:
  jmp .L258
  .L257:
  call rt_trap_impossible
  .L258:
  .L256:
  jmp .L254
  .L253:
  call rt_trap_impossible
  .L254:
  .L252:
  jmp .L250
  .L249:
  cmp qword ptr [rbp-40], 0
  jne .L261
  .L249x:
  call rt_alloc16
  mov qword ptr [rbp-160], rax
  mov rdx, rax
  mov qword ptr [rdx], 2
  mov rax, rdx
  jmp .L262
  .L261:
  call rt_trap_impossible
  .L262:
  .L250:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Elab_x46_Match_x46_anyNeedsReachHead
vuna_Vunac_x46_Elab_x46_Match_x46_anyNeedsReachHead:
  push rbp
  mov rbp, rsp
  sub rsp, 64
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L263:
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 1
  jne .L264
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-48], rax
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-56], rax
  mov rdi, [rbp-16]
  mov rsi, [rbp-48]
  call vuna_Vunac_x46_Elab_x46_Coverage_x46_ctorNeedsReachOracle
  test rax, rax
  je .L266
  mov rax, 1
  jmp .L267
  .L266:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-24], rax
  jmp .L263
  .L267:
  jmp .L265
  .L264:
  cmp qword ptr [rbp-40], 0
  jne .L268
  .L264x:
  mov rax, 0
  jmp .L269
  .L268:
  call rt_trap_impossible
  .L269:
  .L265:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Elab_x46_Match_x46_isCatchAllHead
vuna_Vunac_x46_Elab_x46_Match_x46_isCatchAllHead:
  push rbp
  mov rbp, rsp
  sub rsp, 80
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-80], 0
  mov qword ptr [rbp-72], 0
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-16], rdi
  .L270:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-32], rax
  cmp qword ptr [rbp-32], 1
  jne .L271
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov rdx, [rbp-24]
  mov rax, [rdx+16]
  mov qword ptr [rbp-48], rax
  mov rdx, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rax, [rdx+24]
  mov rax, [rbp-48]
  mov qword ptr [rbp-16], rax
  jmp .L270
  .L271:
  cmp qword ptr [rbp-32], 2
  jne .L273
  .L271x:
  mov rdx, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rax, [rdx+8]
  mov rax, 1
  jmp .L274
  .L273:
  cmp qword ptr [rbp-32], 0
  jne .L275
  .L273x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov rdx, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rax, [rdx+16]
  mov rax, 1
  jmp .L276
  .L275:
  mov rax, 0
  .L276:
  .L274:
  .L272:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Elab_x46_Match_x46_anyCatchAllHead
vuna_Vunac_x46_Elab_x46_Match_x46_anyCatchAllHead:
  push rbp
  mov rbp, rsp
  sub rsp, 112
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-112], 0
  mov qword ptr [rbp-104], 0
  mov qword ptr [rbp-72], 0
  mov qword ptr [rbp-16], rdi
  .L277:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-32], rax
  cmp qword ptr [rbp-32], 1
  jne .L278
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov qword ptr [rbp-40], rax
  mov rdx, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-48], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-56], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-64], rax
  mov rdx, [rbp-56]
  mov rax, [rdx+8]
  mov rax, [rbp-64]
  mov qword ptr [rbp-80], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-88], rax
  cmp qword ptr [rbp-88], 1
  jne .L280
  mov rdx, [rbp-80]
  mov rax, [rdx+8]
  mov qword ptr [rbp-96], rax
  mov rdx, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov rax, [rdx+16]
  mov rdi, [rbp-96]
  call vuna_Vunac_x46_Elab_x46_Match_x46_isCatchAllHead
  test rax, rax
  je .L282
  mov rax, 1
  jmp .L283
  .L282:
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-16], rax
  jmp .L277
  .L283:
  jmp .L281
  .L280:
  cmp qword ptr [rbp-88], 0
  jne .L284
  .L280x:
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-16], rax
  jmp .L277
  .L284:
  call rt_trap_impossible
  .L285:
  .L281:
  jmp .L279
  .L278:
  cmp qword ptr [rbp-32], 0
  jne .L286
  .L278x:
  mov rax, 0
  jmp .L287
  .L286:
  call rt_trap_impossible
  .L287:
  .L279:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Elab_x46_Match_x46_hasCtorHead
vuna_Vunac_x46_Elab_x46_Match_x46_hasCtorHead:
  push rbp
  mov rbp, rsp
  sub rsp, 144
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-144], 0
  mov qword ptr [rbp-136], 0
  mov qword ptr [rbp-128], 0
  mov qword ptr [rbp-104], 0
  mov qword ptr [rbp-72], 0
  mov qword ptr [rbp-16], rdi
  .L288:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-32], rax
  cmp qword ptr [rbp-32], 1
  jne .L289
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov qword ptr [rbp-40], rax
  mov rdx, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-48], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-56], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-64], rax
  mov rdx, [rbp-56]
  mov rax, [rdx+8]
  mov rax, [rbp-64]
  mov qword ptr [rbp-80], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-88], rax
  cmp qword ptr [rbp-88], 0
  jne .L291
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-16], rax
  jmp .L288
  .L291:
  cmp qword ptr [rbp-88], 1
  jne .L293
  .L291x:
  mov rdx, [rbp-80]
  mov rax, [rdx+8]
  mov qword ptr [rbp-96], rax
  mov rdx, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov rax, [rdx+16]
  mov rax, [rbp-96]
  mov qword ptr [rbp-112], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-120], rax
  cmp qword ptr [rbp-120], 3
  jne .L295
  mov rdx, [rbp-112]
  mov rax, [rdx+8]
  mov rdx, [rbp-112]
  mov rax, [rdx+16]
  mov rdx, [rbp-112]
  mov qword ptr [rbp-112], 0
  mov rax, [rdx+24]
  mov rax, 1
  jmp .L296
  .L295:
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-16], rax
  jmp .L288
  .L296:
  jmp .L294
  .L293:
  call rt_trap_impossible
  .L294:
  .L292:
  jmp .L290
  .L289:
  cmp qword ptr [rbp-32], 0
  jne .L297
  .L289x:
  mov rax, 0
  jmp .L298
  .L297:
  call rt_trap_impossible
  .L298:
  .L290:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Elab_x46_Match_x46_allCtorHeads
vuna_Vunac_x46_Elab_x46_Match_x46_allCtorHeads:
  push rbp
  mov rbp, rsp
  sub rsp, 144
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-144], 0
  mov qword ptr [rbp-136], 0
  mov qword ptr [rbp-128], 0
  mov qword ptr [rbp-104], 0
  mov qword ptr [rbp-72], 0
  mov qword ptr [rbp-16], rdi
  .L299:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-32], rax
  cmp qword ptr [rbp-32], 1
  jne .L300
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov qword ptr [rbp-40], rax
  mov rdx, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-48], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-56], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-64], rax
  mov rdx, [rbp-56]
  mov rax, [rdx+8]
  mov rax, [rbp-64]
  mov qword ptr [rbp-80], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-88], rax
  cmp qword ptr [rbp-88], 0
  jne .L302
  mov rax, 0
  jmp .L303
  .L302:
  cmp qword ptr [rbp-88], 1
  jne .L304
  .L302x:
  mov rdx, [rbp-80]
  mov rax, [rdx+8]
  mov qword ptr [rbp-96], rax
  mov rdx, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov rax, [rdx+16]
  mov rax, [rbp-96]
  mov qword ptr [rbp-112], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-120], rax
  cmp qword ptr [rbp-120], 3
  jne .L306
  mov rdx, [rbp-112]
  mov rax, [rdx+8]
  mov rdx, [rbp-112]
  mov rax, [rdx+16]
  mov rdx, [rbp-112]
  mov qword ptr [rbp-112], 0
  mov rax, [rdx+24]
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-16], rax
  jmp .L299
  .L306:
  mov rax, 0
  .L307:
  jmp .L305
  .L304:
  call rt_trap_impossible
  .L305:
  .L303:
  jmp .L301
  .L300:
  cmp qword ptr [rbp-32], 0
  jne .L308
  .L300x:
  mov rax, 1
  jmp .L309
  .L308:
  call rt_trap_impossible
  .L309:
  .L301:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Elab_x46_Match_x46_isWildPat
vuna_Vunac_x46_Elab_x46_Match_x46_isWildPat:
  push rbp
  mov rbp, rsp
  sub rsp, 48
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .p2align 4
  .L310:
  mov rax, [rbp-16]
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-32], rax
  cmp qword ptr [rbp-32], 2
  jne .L311
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov rax, 1
  jmp .L312
  .L311:
  mov rax, 0
  .L312:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Elab_x46_Match_x46_allWildPats
vuna_Vunac_x46_Elab_x46_Match_x46_allWildPats:
  push rbp
  mov rbp, rsp
  sub rsp, 48
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L313:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-32], rax
  cmp qword ptr [rbp-32], 1
  jne .L314
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov qword ptr [rbp-40], rax
  mov rdx, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-48], rax
  mov rdi, [rbp-40]
  call vuna_Vunac_x46_Elab_x46_Match_x46_isWildPat
  test rax, rax
  je .L316
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-16], rax
  jmp .L313
  .L316:
  mov rax, 0
  .L317:
  jmp .L315
  .L314:
  cmp qword ptr [rbp-32], 0
  jne .L318
  .L314x:
  mov rax, 1
  jmp .L319
  .L318:
  call rt_trap_impossible
  .L319:
  .L315:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Elab_x46_Match_x46_firstPats
vuna_Vunac_x46_Elab_x46_Match_x46_firstPats:
  push rbp
  mov rbp, rsp
  sub rsp, 80
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L320:
  mov rax, [rbp-16]
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-32], rax
  cmp qword ptr [rbp-32], 0
  jne .L321
  lea rax, [rip + rt_zero_ctor]
  jmp .L322
  .L321:
  cmp qword ptr [rbp-32], 1
  jne .L323
  .L321x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov qword ptr [rbp-40], rax
  mov rdx, [rbp-24]
  mov rax, [rdx+16]
  mov rax, [rbp-40]
  mov qword ptr [rbp-56], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-64], rax
  mov rdx, [rbp-56]
  mov rax, [rdx+8]
  mov rax, [rbp-64]
  jmp .L324
  .L323:
  call rt_trap_impossible
  .L324:
  .L322:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Elab_x46_Match_x46_irrefutablePat
vuna_Vunac_x46_Elab_x46_Match_x46_irrefutablePat:
  push rbp
  mov rbp, rsp
  sub rsp, 80
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-80], 0
  mov qword ptr [rbp-72], 0
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-16], rdi
  .L325:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-32], rax
  cmp qword ptr [rbp-32], 1
  jne .L326
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov rdx, [rbp-24]
  mov rax, [rdx+16]
  mov qword ptr [rbp-48], rax
  mov rdx, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rax, [rdx+24]
  mov rax, [rbp-48]
  mov qword ptr [rbp-16], rax
  jmp .L325
  .L326:
  cmp qword ptr [rbp-32], 2
  jne .L328
  .L326x:
  mov rdx, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rax, [rdx+8]
  mov rax, 1
  jmp .L329
  .L328:
  cmp qword ptr [rbp-32], 0
  jne .L330
  .L328x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov rdx, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rax, [rdx+16]
  mov rax, 1
  jmp .L331
  .L330:
  mov rax, 0
  .L331:
  .L329:
  .L327:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Elab_x46_Match_x46_allIrrefutablePats
vuna_Vunac_x46_Elab_x46_Match_x46_allIrrefutablePats:
  push rbp
  mov rbp, rsp
  sub rsp, 48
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
  call vuna_Vunac_x46_Elab_x46_Match_x46_irrefutablePat
  test rax, rax
  je .L335
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-16], rax
  jmp .L332
  .L335:
  mov rax, 0
  .L336:
  jmp .L334
  .L333:
  cmp qword ptr [rbp-32], 0
  jne .L337
  .L333x:
  mov rax, 1
  jmp .L338
  .L337:
  call rt_trap_impossible
  .L338:
  .L334:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Elab_x46_Match_x46_pruneRows
vuna_Vunac_x46_Elab_x46_Match_x46_pruneRows:
  push rbp
  mov rbp, rsp
  sub rsp, 112
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-112], 0
  mov qword ptr [rbp-16], rdi
  .L339:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-32], rax
  cmp qword ptr [rbp-32], 1
  jne .L340
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov qword ptr [rbp-40], rax
  mov rdx, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-48], rax
  mov rdi, [rbp-40]
  call vuna_Base_x46_Data_x46_Tuple_x46_Ops_x46_firstOf
  mov qword ptr [rbp-56], rax
  mov rdi, rax
  mov qword ptr [rbp-56], 0
  call vuna_Vunac_x46_Elab_x46_Match_x46_allIrrefutablePats
  test rax, rax
  je .L342
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-64], rax
  lea rax, [rip + rt_zero_ctor]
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
  jmp .L343
  .L342:
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-88], rax
  mov rdi, [rbp-48]
  mov qword ptr [rbp-48], 0
  call vuna_Vunac_x46_Elab_x46_Match_x46_pruneRows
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
  .L343:
  jmp .L341
  .L340:
  cmp qword ptr [rbp-32], 0
  jne .L344
  .L340x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L345
  .L344:
  call rt_trap_impossible
  .L345:
  .L341:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Elab_x46_Match_x46_allEmptyPats
vuna_Vunac_x46_Elab_x46_Match_x46_allEmptyPats:
  push rbp
  mov rbp, rsp
  sub rsp, 96
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-96], 0
  mov qword ptr [rbp-80], 0
  mov qword ptr [rbp-72], 0
  mov qword ptr [rbp-16], rdi
  .L346:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-32], rax
  cmp qword ptr [rbp-32], 1
  jne .L347
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov qword ptr [rbp-40], rax
  mov rdx, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-48], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-56], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-64], rax
  mov rdx, [rbp-56]
  mov rax, [rdx+8]
  mov rdx, [rbp-64]
  mov rax, [rdx]
  mov qword ptr [rbp-88], rax
  cmp qword ptr [rbp-88], 0
  jne .L349
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-16], rax
  jmp .L346
  .L349:
  mov rax, 0
  .L350:
  jmp .L348
  .L347:
  cmp qword ptr [rbp-32], 0
  jne .L351
  .L347x:
  mov rax, 1
  jmp .L352
  .L351:
  call rt_trap_impossible
  .L352:
  .L348:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Elab_x46_Match_x46_bodyOfFirst
vuna_Vunac_x46_Elab_x46_Match_x46_bodyOfFirst:
  push rbp
  mov rbp, rsp
  sub rsp, 176
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L353:
  mov rax, [rbp-16]
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-32], rax
  cmp qword ptr [rbp-32], 0
  jne .L354
  mov rax, 0
  mov qword ptr [rbp-40], rax
  lea rax, [rip + .Llit_1]
  mov qword ptr [rbp-48], rax
  mov rax, 0
  mov qword ptr [rbp-56], rax
  mov rax, 0
  mov qword ptr [rbp-64], rax
  mov rax, 0
  mov qword ptr [rbp-72], rax
  mov rax, 0
  mov qword ptr [rbp-80], rax
  mov rax, 0
  mov qword ptr [rbp-88], rax
  mov rax, 0
  mov qword ptr [rbp-96], rax
  mov rdi, 56
  call rt_alloc_fast
  mov qword ptr [rbp-104], rax
  mov rax, [rbp-48]
  mov rdx, [rbp-104]
  mov qword ptr [rdx], rax
  mov rax, [rbp-56]
  mov rdx, [rbp-104]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-64]
  mov rdx, [rbp-104]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-72]
  mov rdx, [rbp-104]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-80]
  mov rdx, [rbp-104]
  mov qword ptr [rdx+32], rax
  mov rax, [rbp-88]
  mov rdx, [rbp-104]
  mov qword ptr [rdx+40], rax
  mov rax, [rbp-96]
  mov rdx, [rbp-104]
  mov qword ptr [rdx+48], rax
  mov rax, rdx
  mov qword ptr [rbp-112], rax
  mov rdi, rax
  call vuna_Vunac_x46_Frontend_x46_Ast_x46_detachedNodeRef
  mov qword ptr [rbp-120], rax
  call rt_alloc32
  mov qword ptr [rbp-128], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-40]
  mov rdx, [rbp-128]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-120]
  mov rdx, [rbp-128]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  jmp .L355
  .L354:
  cmp qword ptr [rbp-32], 1
  jne .L356
  .L354x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov qword ptr [rbp-136], rax
  mov rdx, [rbp-24]
  mov rax, [rdx+16]
  mov rax, [rbp-136]
  mov qword ptr [rbp-152], rax
  mov rdx, rax
  mov rax, [rdx]
  mov rdx, [rbp-152]
  mov rax, [rdx+8]
  jmp .L357
  .L356:
  call rt_trap_impossible
  .L357:
  .L355:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Elab_x46_Match_x46_isVarPatD
vuna_Vunac_x46_Elab_x46_Match_x46_isVarPatD:
  push rbp
  mov rbp, rsp
  sub rsp, 16
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .p2align 4
  .L358:
  mov rdi, [rbp-16]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vunac_x46_Elab_x46_Coverage_x46_patIsBinder
.globl vuna_Vunac_x46_Elab_x46_Match_x46_allVarHeads
vuna_Vunac_x46_Elab_x46_Match_x46_allVarHeads:
  push rbp
  mov rbp, rsp
  sub rsp, 112
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-112], 0
  mov qword ptr [rbp-104], 0
  mov qword ptr [rbp-72], 0
  mov qword ptr [rbp-16], rdi
  .L359:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-32], rax
  cmp qword ptr [rbp-32], 1
  jne .L360
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov qword ptr [rbp-40], rax
  mov rdx, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-48], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-56], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-64], rax
  mov rdx, [rbp-56]
  mov rax, [rdx+8]
  mov rax, [rbp-64]
  mov qword ptr [rbp-80], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-88], rax
  cmp qword ptr [rbp-88], 0
  jne .L362
  mov rax, 0
  jmp .L363
  .L362:
  cmp qword ptr [rbp-88], 1
  jne .L364
  .L362x:
  mov rdx, [rbp-80]
  mov rax, [rdx+8]
  mov qword ptr [rbp-96], rax
  mov rdx, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov rax, [rdx+16]
  mov rdi, [rbp-96]
  call vuna_Vunac_x46_Elab_x46_Match_x46_isVarPatD
  test rax, rax
  je .L366
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-16], rax
  jmp .L359
  .L366:
  mov rax, 0
  .L367:
  jmp .L365
  .L364:
  call rt_trap_impossible
  .L365:
  .L363:
  jmp .L361
  .L360:
  cmp qword ptr [rbp-32], 0
  jne .L368
  .L360x:
  mov rax, 1
  jmp .L369
  .L368:
  call rt_trap_impossible
  .L369:
  .L361:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Elab_x46_Match_x46_stripFirstCol
vuna_Vunac_x46_Elab_x46_Match_x46_stripFirstCol:
  push rbp
  mov rbp, rsp
  sub rsp, 176
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-104], 0
  mov qword ptr [rbp-96], 0
  mov qword ptr [rbp-16], rdi
  .L370:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-32], rax
  cmp qword ptr [rbp-32], 1
  jne .L371
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov qword ptr [rbp-40], rax
  mov rdx, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-48], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-56], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-64], rax
  mov rdx, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-80], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-88], rax
  cmp qword ptr [rbp-88], 1
  jne .L373
  mov rdx, [rbp-80]
  mov rax, [rdx+8]
  mov rdx, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-112], rax
  mov rax, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov qword ptr [rbp-120], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-128], rax
  mov rax, [rbp-112]
  mov qword ptr [rbp-112], 0
  mov rdx, [rbp-128]
  mov qword ptr [rdx], rax
  mov rax, [rbp-120]
  mov qword ptr [rbp-120], 0
  mov rdx, [rbp-128]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-128], 0
  mov qword ptr [rbp-136], rax
  mov rdi, [rbp-48]
  mov qword ptr [rbp-48], 0
  call vuna_Vunac_x46_Elab_x46_Match_x46_stripFirstCol
  mov qword ptr [rbp-144], rax
  call rt_alloc32
  mov qword ptr [rbp-152], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-136]
  mov qword ptr [rbp-136], 0
  mov rdx, [rbp-152]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-144]
  mov qword ptr [rbp-144], 0
  mov rdx, [rbp-152]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-152], 0
  jmp .L374
  .L373:
  cmp qword ptr [rbp-88], 0
  jne .L375
  .L373x:
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-160], rax
  mov rdi, [rbp-48]
  mov qword ptr [rbp-48], 0
  call vuna_Vunac_x46_Elab_x46_Match_x46_stripFirstCol
  mov qword ptr [rbp-168], rax
  call rt_alloc32
  mov qword ptr [rbp-176], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-160]
  mov qword ptr [rbp-160], 0
  mov rdx, [rbp-176]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-168]
  mov qword ptr [rbp-168], 0
  mov rdx, [rbp-176]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-176], 0
  jmp .L376
  .L375:
  call rt_trap_impossible
  .L376:
  .L374:
  jmp .L372
  .L371:
  cmp qword ptr [rbp-32], 0
  jne .L377
  .L371x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L378
  .L377:
  call rt_trap_impossible
  .L378:
  .L372:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Elab_x46_Match_x46_patNamesOf_lam382
vuna_Vunac_x46_Elab_x46_Match_x46_patNamesOf_lam382:
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-24], rsi
  mov rdi, rsi
  mov qword ptr [rbp-24], 0
  call vuna_Base_x46_Data_x46_Tuple_x46_Ops_x46_secondOf
  mov qword ptr [rbp-32], rax
  mov rdi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vunac_x46_Elab_x46_Match_x46_patNamesOf
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Elab_x46_Match_x46_patNamesOf
vuna_Vunac_x46_Elab_x46_Match_x46_patNamesOf:
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 240
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-216], 0
  mov qword ptr [rbp-176], 0
  mov qword ptr [rbp-152], 0
  mov qword ptr [rbp-128], 0
  mov qword ptr [rbp-112], 0
  mov qword ptr [rbp-104], 0
  mov qword ptr [rbp-96], 0
  mov qword ptr [rbp-88], 0
  mov qword ptr [rbp-80], 0
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-16], rdi
  .L379:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov rbx, rax
  cmp rbx, 6
  jne .L380
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov rdx, [rbp-24]
  mov rax, [rdx+16]
  mov qword ptr [rbp-48], rax
  mov rdx, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rax, [rdx+24]
  lea rax, [rip + vuna_static_vuna_Vunac_x46_Elab_x46_Match_x46_patNamesOf_lam382_1]
  mov qword ptr [rbp-64], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-72], rax
  mov rdi, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Base_x46_Data_x46_List_x46_concatMap
  .L380:
  cmp rbx, 5
  jne .L383
  .L380x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov rdx, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rax, [rdx+16]
  lea rax, [rip + rt_zero_ctor]
  jmp .L384
  .L383:
  cmp rbx, 4
  jne .L385
  .L383x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov rdx, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rax, [rdx+16]
  lea rax, [rip + rt_zero_ctor]
  jmp .L386
  .L385:
  cmp rbx, 3
  jne .L387
  .L385x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov rdx, [rbp-24]
  mov rax, [rdx+16]
  mov qword ptr [rbp-120], rax
  mov rdx, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rax, [rdx+24]
  lea rax, [rip + vuna_static_vuna_gv_Vunac_x46_Elab_x46_Match_x46_patNamesOf_1]
  mov qword ptr [rbp-136], rax
  mov rax, [rbp-120]
  mov qword ptr [rbp-120], 0
  mov qword ptr [rbp-144], rax
  mov rdi, [rbp-136]
  mov qword ptr [rbp-136], 0
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Base_x46_Data_x46_List_x46_concatMap
  .L387:
  cmp rbx, 2
  jne .L389
  .L387x:
  mov rdx, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rax, [rdx+8]
  lea rax, [rip + rt_zero_ctor]
  jmp .L390
  .L389:
  cmp rbx, 1
  jne .L391
  .L389x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov qword ptr [rbp-160], rax
  mov rdx, [rbp-24]
  mov rax, [rdx+16]
  mov qword ptr [rbp-168], rax
  mov rdx, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rax, [rdx+24]
  mov rax, [rbp-160]
  mov qword ptr [rbp-160], 0
  mov qword ptr [rbp-184], rax
  mov rdi, [rbp-168]
  mov qword ptr [rbp-168], 0
  call vuna_Vunac_x46_Elab_x46_Match_x46_patNamesOf
  mov qword ptr [rbp-192], rax
  call rt_alloc32
  mov qword ptr [rbp-200], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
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
  jmp .L392
  .L391:
  test rbx, rbx
  jne .L393
  .L391x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov qword ptr [rbp-208], rax
  mov rdx, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rax, [rdx+16]
  mov rax, [rbp-208]
  mov qword ptr [rbp-208], 0
  mov qword ptr [rbp-224], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-232], rax
  call rt_alloc32
  mov qword ptr [rbp-240], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-224]
  mov qword ptr [rbp-224], 0
  mov rdx, [rbp-240]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-232]
  mov qword ptr [rbp-232], 0
  mov rdx, [rbp-240]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-240], 0
  jmp .L394
  .L393:
  call rt_trap_impossible
  .L394:
  .L392:
  .L390:
  .L388:
  .L386:
  .L384:
  .L381:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Vunac_x46_Elab_x46_Match_x46_bindNames
vuna_Vunac_x46_Elab_x46_Match_x46_bindNames:
  push rbp
  mov rbp, rsp
  sub rsp, 80
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L395:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-32], rax
  cmp qword ptr [rbp-32], 1
  jne .L396
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov qword ptr [rbp-40], rax
  mov rdx, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-48], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-56], rax
  mov rdx, rax
  mov qword ptr [rbp-56], 0
  mov rax, [rdx]
  mov qword ptr [rbp-64], rax
  mov rdi, rax
  mov qword ptr [rbp-64], 0
  call vuna_Vunac_x46_Elab_x46_Match_x46_patNamesOf
  mov qword ptr [rbp-72], rax
  mov rdi, [rbp-48]
  mov qword ptr [rbp-48], 0
  call vuna_Vunac_x46_Elab_x46_Match_x46_bindNames
  mov qword ptr [rbp-80], rax
  mov rdi, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Base_x46_Data_x46_List_x46_append
  .L396:
  cmp qword ptr [rbp-32], 0
  jne .L398
  .L396x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L399
  .L398:
  call rt_trap_impossible
  .L399:
  .L397:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_gv_Vunac_x46_Elab_x46_Match_x46_renameExprF
vuna_gv_Vunac_x46_Elab_x46_Match_x46_renameExprF:
  mov rdi, rsi
  mov rsi, rdx
  mov rdx, rcx
  mov rcx, r8
  jmp vuna_Vunac_x46_Elab_x46_Match_x46_renameExprF
.globl vuna_gv_Vunac_x46_Elab_x46_Match_x46_renameBindF
vuna_gv_Vunac_x46_Elab_x46_Match_x46_renameBindF:
  mov rdi, rsi
  mov rsi, rdx
  mov rdx, rcx
  mov rcx, r8
  jmp vuna_Vunac_x46_Elab_x46_Match_x46_renameBindF
.globl vuna_gv_Vunac_x46_Elab_x46_Match_x46_renameAltF
vuna_gv_Vunac_x46_Elab_x46_Match_x46_renameAltF:
  mov rdi, rsi
  mov rsi, rdx
  mov rdx, rcx
  mov rcx, r8
  jmp vuna_Vunac_x46_Elab_x46_Match_x46_renameAltF
.globl vuna_gv_Vunac_x46_Elab_x46_Match_x46_renameFieldValueF
vuna_gv_Vunac_x46_Elab_x46_Match_x46_renameFieldValueF:
  mov rdi, rsi
  mov rsi, rdx
  mov rdx, rcx
  mov rcx, r8
  jmp vuna_Vunac_x46_Elab_x46_Match_x46_renameFieldValueF
.globl vuna_Vunac_x46_Elab_x46_Match_x46_renameExprF
vuna_Vunac_x46_Elab_x46_Match_x46_renameExprF:
  push rbx
  push r12
  push rbp
  mov rbp, rsp
  sub rsp, 1568
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-16], 0
  mov rbx, rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  mov qword ptr [rbp-40], rcx
  .L400:
  test rbx, rbx
  jg .L401
  .L400x:
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  jmp .L402
  .L401:
  mov rax, [rbp-40]
  mov qword ptr [rbp-48], rax
  mov rdx, rax
  mov rax, [rdx]
  mov r12, rax
  test r12, r12
  jne .L403
  mov rdx, [rbp-48]
  mov rax, [rdx+8]
  mov qword ptr [rbp-64], rax
  mov rdx, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-72], rax
  mov rdi, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov rsi, [rbp-24]
  mov qword ptr [rbp-24], 0
  call rt_str_eq
  test rax, rax
  je .L405
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-80], rax
  mov rax, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov qword ptr [rbp-88], rax
  call rt_alloc32
  mov qword ptr [rbp-96], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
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
  jmp .L406
  .L405:
  mov rax, [rbp-40]
  .L406:
  jmp .L404
  .L403:
  cmp r12, 1
  jne .L407
  .L403x:
  mov rdx, [rbp-48]
  mov rax, [rdx+8]
  mov qword ptr [rbp-104], rax
  mov rdx, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-112], rax
  mov rax, [rbp-104]
  mov qword ptr [rbp-120], rax
  mov rax, [rbp-112]
  mov qword ptr [rbp-112], 0
  mov qword ptr [rbp-128], rax
  call rt_alloc32
  mov qword ptr [rbp-136], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-120]
  mov rdx, [rbp-136]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-128]
  mov qword ptr [rbp-128], 0
  mov rdx, [rbp-136]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-136], 0
  jmp .L408
  .L407:
  cmp r12, 2
  jne .L409
  .L407x:
  mov rdx, [rbp-48]
  mov rax, [rdx+8]
  mov qword ptr [rbp-144], rax
  mov rdx, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-152], rax
  mov rax, [rbp-144]
  mov qword ptr [rbp-144], 0
  mov qword ptr [rbp-160], rax
  mov rax, [rbp-152]
  mov qword ptr [rbp-152], 0
  mov qword ptr [rbp-168], rax
  call rt_alloc32
  mov qword ptr [rbp-176], rax
  mov rdx, rax
  mov qword ptr [rdx], 2
  mov rax, [rbp-160]
  mov qword ptr [rbp-160], 0
  mov rdx, [rbp-176]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-168]
  mov qword ptr [rbp-168], 0
  mov rdx, [rbp-176]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-176], 0
  jmp .L410
  .L409:
  cmp r12, 14
  jne .L411
  .L409x:
  mov rdx, [rbp-48]
  mov rax, [rdx+8]
  mov qword ptr [rbp-184], rax
  mov rdx, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-192], rax
  mov rax, [rbp-184]
  mov qword ptr [rbp-184], 0
  mov qword ptr [rbp-200], rax
  mov rax, [rbp-192]
  mov qword ptr [rbp-192], 0
  mov qword ptr [rbp-208], rax
  call rt_alloc32
  mov qword ptr [rbp-216], rax
  mov rdx, rax
  mov qword ptr [rdx], 14
  mov rax, [rbp-200]
  mov qword ptr [rbp-200], 0
  mov rdx, [rbp-216]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-208]
  mov qword ptr [rbp-208], 0
  mov rdx, [rbp-216]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-216], 0
  jmp .L412
  .L411:
  cmp r12, 3
  jne .L413
  .L411x:
  mov rdx, [rbp-48]
  mov rax, [rdx+8]
  mov qword ptr [rbp-224], rax
  mov rdx, [rbp-48]
  mov rax, [rdx+16]
  mov qword ptr [rbp-232], rax
  mov rdx, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rax, [rdx+24]
  mov qword ptr [rbp-240], rax
  mov rax, [rbp-224]
  mov qword ptr [rbp-248], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-256], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-264], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-272], rax
  lea rax, [rip + vuna_static_vuna_gv_Base_x46_Data_x46_Tuple_x46_Ops_x46_firstOf_1]
  mov qword ptr [rbp-280], rax
  mov rax, [rbp-224]
  mov qword ptr [rbp-224], 0
  mov qword ptr [rbp-288], rax
  mov rdi, [rbp-280]
  mov qword ptr [rbp-280], 0
  mov rsi, rax
  mov qword ptr [rbp-288], 0
  call vuna_Base_x46_Data_x46_List_x46_map
  mov qword ptr [rbp-296], rax
  mov rax, [rbp-232]
  mov qword ptr [rbp-232], 0
  mov qword ptr [rbp-304], rax
  mov rdi, [rbp-256]
  mov rsi, [rbp-264]
  mov qword ptr [rbp-264], 0
  mov rdx, [rbp-272]
  mov qword ptr [rbp-272], 0
  mov rcx, [rbp-296]
  mov qword ptr [rbp-296], 0
  mov r8, rax
  mov qword ptr [rbp-304], 0
  call vuna_Vunac_x46_Elab_x46_Match_x46_renameExprUnlessF
  mov qword ptr [rbp-312], rax
  mov rax, [rbp-240]
  mov qword ptr [rbp-240], 0
  mov qword ptr [rbp-320], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-328], rax
  mov rdx, rax
  mov qword ptr [rdx], 3
  mov rax, [rbp-248]
  mov qword ptr [rbp-248], 0
  mov rdx, [rbp-328]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-312]
  mov qword ptr [rbp-312], 0
  mov rdx, [rbp-328]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-320]
  mov qword ptr [rbp-320], 0
  mov rdx, [rbp-328]
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  mov qword ptr [rbp-328], 0
  jmp .L414
  .L413:
  cmp r12, 4
  jne .L415
  .L413x:
  mov rdx, [rbp-48]
  mov rax, [rdx+8]
  mov qword ptr [rbp-336], rax
  mov rdx, [rbp-48]
  mov rax, [rdx+16]
  mov qword ptr [rbp-344], rax
  mov rdx, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rax, [rdx+24]
  mov qword ptr [rbp-352], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-360], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-368], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-376], rax
  mov rax, [rbp-336]
  mov qword ptr [rbp-336], 0
  mov qword ptr [rbp-384], rax
  mov rdi, [rbp-360]
  mov rsi, [rbp-368]
  mov qword ptr [rbp-368], 0
  mov rdx, [rbp-376]
  mov qword ptr [rbp-376], 0
  mov rcx, rax
  mov qword ptr [rbp-384], 0
  call vuna_Vunac_x46_Elab_x46_Match_x46_renameExprF
  mov qword ptr [rbp-392], rax
  lea rax, [rip + vuna_static_vuna_gv_Vunac_x46_Elab_x46_Match_x46_renameExprF_4]
  mov qword ptr [rbp-400], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-408], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-416], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-424], rax
  mov rax, [rbp-400]
  mov rax, [rax+8]
  cmp rax, 3
  jne .L417
  mov rsi, [rbp-408]
  mov rdx, [rbp-416]
  mov qword ptr [rbp-416], 0
  mov rcx, [rbp-424]
  mov qword ptr [rbp-424], 0
  mov rdi, [rbp-400]
  mov qword ptr [rbp-400], 0
  mov r11, [rdi]
  call r11
  jmp .L418
  .L417:
  sub rsp, 8
  mov rax, [rbp-424]
  push rax
  mov rax, [rbp-416]
  push rax
  mov rax, [rbp-408]
  push rax
  mov rdx, rsp
  mov rsi, 3
  mov rdi, [rbp-400]
  call rt_apply
  add rsp, 32
  .L418:
  mov qword ptr [rbp-432], rax
  mov rax, [rbp-344]
  mov qword ptr [rbp-344], 0
  mov qword ptr [rbp-440], rax
  mov rdi, [rbp-432]
  mov qword ptr [rbp-432], 0
  mov rsi, rax
  mov qword ptr [rbp-440], 0
  call vuna_Base_x46_Data_x46_List_x46_map
  mov qword ptr [rbp-448], rax
  mov rax, [rbp-352]
  mov qword ptr [rbp-352], 0
  mov qword ptr [rbp-456], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-464], rax
  mov rdx, rax
  mov qword ptr [rdx], 4
  mov rax, [rbp-392]
  mov qword ptr [rbp-392], 0
  mov rdx, [rbp-464]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-448]
  mov qword ptr [rbp-448], 0
  mov rdx, [rbp-464]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-456]
  mov qword ptr [rbp-456], 0
  mov rdx, [rbp-464]
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  mov qword ptr [rbp-464], 0
  jmp .L416
  .L415:
  cmp r12, 5
  jne .L419
  .L415x:
  mov rdx, [rbp-48]
  mov rax, [rdx+8]
  mov qword ptr [rbp-472], rax
  mov rdx, [rbp-48]
  mov rax, [rdx+16]
  mov qword ptr [rbp-480], rax
  mov rdx, [rbp-48]
  mov rax, [rdx+24]
  mov qword ptr [rbp-488], rax
  mov rdx, [rbp-48]
  mov rax, [rdx+32]
  mov qword ptr [rbp-496], rax
  mov rdx, [rbp-48]
  mov rax, [rdx+40]
  mov qword ptr [rbp-504], rax
  mov rdx, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rax, [rdx+48]
  mov qword ptr [rbp-512], rax
  mov rax, [rbp-472]
  mov qword ptr [rbp-520], rax
  mov rax, [rbp-480]
  mov qword ptr [rbp-528], rax
  mov rax, [rbp-488]
  mov qword ptr [rbp-488], 0
  mov qword ptr [rbp-536], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-544], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-552], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-560], rax
  mov rax, [rbp-496]
  mov qword ptr [rbp-496], 0
  mov qword ptr [rbp-568], rax
  mov rdi, [rbp-544]
  mov rsi, [rbp-552]
  mov qword ptr [rbp-552], 0
  mov rdx, [rbp-560]
  mov qword ptr [rbp-560], 0
  mov rcx, rax
  mov qword ptr [rbp-568], 0
  call vuna_Vunac_x46_Elab_x46_Match_x46_renameExprF
  mov qword ptr [rbp-576], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-584], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-592], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-600], rax
  mov rax, [rbp-472]
  mov qword ptr [rbp-472], 0
  mov qword ptr [rbp-608], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-616], rax
  call rt_alloc32
  mov qword ptr [rbp-624], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-608]
  mov qword ptr [rbp-608], 0
  mov rdx, [rbp-624]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-616]
  mov qword ptr [rbp-616], 0
  mov rdx, [rbp-624]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-624], 0
  mov qword ptr [rbp-632], rax
  mov rax, [rbp-504]
  mov qword ptr [rbp-504], 0
  mov qword ptr [rbp-640], rax
  mov rdi, [rbp-584]
  mov rsi, [rbp-592]
  mov qword ptr [rbp-592], 0
  mov rdx, [rbp-600]
  mov qword ptr [rbp-600], 0
  mov rcx, [rbp-632]
  mov qword ptr [rbp-632], 0
  mov r8, rax
  mov qword ptr [rbp-640], 0
  call vuna_Vunac_x46_Elab_x46_Match_x46_renameExprUnlessF
  mov qword ptr [rbp-648], rax
  mov rax, [rbp-512]
  mov qword ptr [rbp-512], 0
  mov qword ptr [rbp-656], rax
  mov rdi, 56
  call rt_alloc_fast
  mov qword ptr [rbp-664], rax
  mov rdx, rax
  mov qword ptr [rdx], 5
  mov rax, [rbp-520]
  mov qword ptr [rbp-520], 0
  mov rdx, [rbp-664]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-528]
  mov rdx, [rbp-664]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-536]
  mov qword ptr [rbp-536], 0
  mov rdx, [rbp-664]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-576]
  mov qword ptr [rbp-576], 0
  mov rdx, [rbp-664]
  mov qword ptr [rdx+32], rax
  mov rax, [rbp-648]
  mov qword ptr [rbp-648], 0
  mov rdx, [rbp-664]
  mov qword ptr [rdx+40], rax
  mov rax, [rbp-656]
  mov qword ptr [rbp-656], 0
  mov rdx, [rbp-664]
  mov qword ptr [rdx+48], rax
  mov rax, rdx
  mov qword ptr [rbp-664], 0
  jmp .L420
  .L419:
  cmp r12, 6
  jne .L421
  .L419x:
  mov rdx, [rbp-48]
  mov rax, [rdx+8]
  mov qword ptr [rbp-672], rax
  mov rdx, [rbp-48]
  mov rax, [rdx+16]
  mov qword ptr [rbp-680], rax
  mov rdx, [rbp-48]
  mov rax, [rdx+24]
  mov qword ptr [rbp-688], rax
  mov rdx, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rax, [rdx+32]
  mov qword ptr [rbp-696], rax
  lea rax, [rip + vuna_static_vuna_gv_Vunac_x46_Elab_x46_Match_x46_renameBindF_4]
  mov qword ptr [rbp-704], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-712], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-720], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-728], rax
  mov rax, [rbp-704]
  mov rax, [rax+8]
  cmp rax, 3
  jne .L423
  mov rsi, [rbp-712]
  mov rdx, [rbp-720]
  mov qword ptr [rbp-720], 0
  mov rcx, [rbp-728]
  mov qword ptr [rbp-728], 0
  mov rdi, [rbp-704]
  mov qword ptr [rbp-704], 0
  mov r11, [rdi]
  call r11
  jmp .L424
  .L423:
  sub rsp, 8
  mov rax, [rbp-728]
  push rax
  mov rax, [rbp-720]
  push rax
  mov rax, [rbp-712]
  push rax
  mov rdx, rsp
  mov rsi, 3
  mov rdi, [rbp-704]
  call rt_apply
  add rsp, 32
  .L424:
  mov qword ptr [rbp-736], rax
  mov rax, [rbp-672]
  mov qword ptr [rbp-744], rax
  mov rdi, [rbp-736]
  mov qword ptr [rbp-736], 0
  mov rsi, rax
  mov qword ptr [rbp-744], 0
  call vuna_Base_x46_Data_x46_List_x46_map
  mov qword ptr [rbp-752], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-760], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-768], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-776], rax
  mov rdi, [rbp-672]
  mov qword ptr [rbp-672], 0
  call vuna_Vunac_x46_Elab_x46_Match_x46_bindNames
  mov qword ptr [rbp-784], rax
  mov rax, [rbp-680]
  mov qword ptr [rbp-680], 0
  mov qword ptr [rbp-792], rax
  mov rdi, [rbp-760]
  mov rsi, [rbp-768]
  mov qword ptr [rbp-768], 0
  mov rdx, [rbp-776]
  mov qword ptr [rbp-776], 0
  mov rcx, [rbp-784]
  mov qword ptr [rbp-784], 0
  mov r8, rax
  mov qword ptr [rbp-792], 0
  call vuna_Vunac_x46_Elab_x46_Match_x46_renameExprUnlessF
  mov qword ptr [rbp-800], rax
  mov rax, [rbp-688]
  mov qword ptr [rbp-808], rax
  mov rax, [rbp-696]
  mov qword ptr [rbp-696], 0
  mov qword ptr [rbp-816], rax
  mov rdi, 40
  call rt_alloc_fast
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-824], rax
  mov rdx, rax
  mov qword ptr [rdx], 6
  mov rax, [rbp-752]
  mov qword ptr [rbp-752], 0
  mov rdx, [rbp-824]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-800]
  mov qword ptr [rbp-800], 0
  mov rdx, [rbp-824]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-808]
  mov rdx, [rbp-824]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-816]
  mov qword ptr [rbp-816], 0
  mov rdx, [rbp-824]
  mov qword ptr [rdx+32], rax
  mov rax, rdx
  mov qword ptr [rbp-824], 0
  jmp .L422
  .L421:
  cmp r12, 7
  jne .L425
  .L421x:
  mov rdx, [rbp-48]
  mov rax, [rdx+8]
  mov qword ptr [rbp-832], rax
  mov rdx, [rbp-48]
  mov rax, [rdx+16]
  mov qword ptr [rbp-840], rax
  mov rdx, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rax, [rdx+24]
  mov qword ptr [rbp-848], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-856], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-864], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-872], rax
  mov rax, [rbp-832]
  mov qword ptr [rbp-832], 0
  mov qword ptr [rbp-880], rax
  mov rdi, [rbp-856]
  mov rsi, [rbp-864]
  mov qword ptr [rbp-864], 0
  mov rdx, [rbp-872]
  mov qword ptr [rbp-872], 0
  mov rcx, rax
  mov qword ptr [rbp-880], 0
  call vuna_Vunac_x46_Elab_x46_Match_x46_renameExprF
  mov qword ptr [rbp-888], rax
  lea rax, [rip + vuna_static_vuna_gv_Vunac_x46_Elab_x46_Match_x46_renameAltF_4]
  mov qword ptr [rbp-896], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-904], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-912], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-920], rax
  mov rax, [rbp-896]
  mov rax, [rax+8]
  cmp rax, 3
  jne .L427
  mov rsi, [rbp-904]
  mov rdx, [rbp-912]
  mov qword ptr [rbp-912], 0
  mov rcx, [rbp-920]
  mov qword ptr [rbp-920], 0
  mov rdi, [rbp-896]
  mov qword ptr [rbp-896], 0
  mov r11, [rdi]
  call r11
  jmp .L428
  .L427:
  sub rsp, 8
  mov rax, [rbp-920]
  push rax
  mov rax, [rbp-912]
  push rax
  mov rax, [rbp-904]
  push rax
  mov rdx, rsp
  mov rsi, 3
  mov rdi, [rbp-896]
  call rt_apply
  add rsp, 32
  .L428:
  mov qword ptr [rbp-928], rax
  mov rax, [rbp-840]
  mov qword ptr [rbp-840], 0
  mov qword ptr [rbp-936], rax
  mov rdi, [rbp-928]
  mov qword ptr [rbp-928], 0
  mov rsi, rax
  mov qword ptr [rbp-936], 0
  call vuna_Base_x46_Data_x46_List_x46_map
  mov qword ptr [rbp-944], rax
  mov rax, [rbp-848]
  mov qword ptr [rbp-848], 0
  mov qword ptr [rbp-952], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-960], rax
  mov rdx, rax
  mov qword ptr [rdx], 7
  mov rax, [rbp-888]
  mov qword ptr [rbp-888], 0
  mov rdx, [rbp-960]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-944]
  mov qword ptr [rbp-944], 0
  mov rdx, [rbp-960]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-952]
  mov qword ptr [rbp-952], 0
  mov rdx, [rbp-960]
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  mov qword ptr [rbp-960], 0
  jmp .L426
  .L425:
  cmp r12, 8
  jne .L429
  .L425x:
  mov rdx, [rbp-48]
  mov rax, [rdx+8]
  mov qword ptr [rbp-968], rax
  mov rdx, [rbp-48]
  mov rax, [rdx+16]
  mov qword ptr [rbp-976], rax
  mov rdx, [rbp-48]
  mov rax, [rdx+24]
  mov qword ptr [rbp-984], rax
  mov rdx, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rax, [rdx+32]
  mov qword ptr [rbp-992], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-1000], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-1008], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-1016], rax
  mov rax, [rbp-968]
  mov qword ptr [rbp-968], 0
  mov qword ptr [rbp-1024], rax
  mov rdi, [rbp-1000]
  mov rsi, [rbp-1008]
  mov qword ptr [rbp-1008], 0
  mov rdx, [rbp-1016]
  mov qword ptr [rbp-1016], 0
  mov rcx, rax
  mov qword ptr [rbp-1024], 0
  call vuna_Vunac_x46_Elab_x46_Match_x46_renameExprF
  mov qword ptr [rbp-1032], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-1040], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-1048], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-1056], rax
  mov rax, [rbp-976]
  mov qword ptr [rbp-976], 0
  mov qword ptr [rbp-1064], rax
  mov rdi, [rbp-1040]
  mov rsi, [rbp-1048]
  mov qword ptr [rbp-1048], 0
  mov rdx, [rbp-1056]
  mov qword ptr [rbp-1056], 0
  mov rcx, rax
  mov qword ptr [rbp-1064], 0
  call vuna_Vunac_x46_Elab_x46_Match_x46_renameExprF
  mov qword ptr [rbp-1072], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-1080], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-1088], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-1096], rax
  mov rax, [rbp-984]
  mov qword ptr [rbp-984], 0
  mov qword ptr [rbp-1104], rax
  mov rdi, [rbp-1080]
  mov rsi, [rbp-1088]
  mov qword ptr [rbp-1088], 0
  mov rdx, [rbp-1096]
  mov qword ptr [rbp-1096], 0
  mov rcx, rax
  mov qword ptr [rbp-1104], 0
  call vuna_Vunac_x46_Elab_x46_Match_x46_renameExprF
  mov qword ptr [rbp-1112], rax
  mov rax, [rbp-992]
  mov qword ptr [rbp-992], 0
  mov qword ptr [rbp-1120], rax
  mov rdi, 40
  call rt_alloc_fast
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-1128], rax
  mov rdx, rax
  mov qword ptr [rdx], 8
  mov rax, [rbp-1032]
  mov qword ptr [rbp-1032], 0
  mov rdx, [rbp-1128]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1072]
  mov qword ptr [rbp-1072], 0
  mov rdx, [rbp-1128]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-1112]
  mov qword ptr [rbp-1112], 0
  mov rdx, [rbp-1128]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-1120]
  mov qword ptr [rbp-1120], 0
  mov rdx, [rbp-1128]
  mov qword ptr [rdx+32], rax
  mov rax, rdx
  mov qword ptr [rbp-1128], 0
  jmp .L430
  .L429:
  cmp r12, 9
  jne .L431
  .L429x:
  mov rdx, [rbp-48]
  mov rax, [rdx+8]
  mov qword ptr [rbp-1136], rax
  mov rdx, [rbp-48]
  mov rax, [rdx+16]
  mov qword ptr [rbp-1144], rax
  mov rdx, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rax, [rdx+24]
  mov qword ptr [rbp-1152], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-1160], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-1168], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-1176], rax
  mov rax, [rbp-1136]
  mov qword ptr [rbp-1136], 0
  mov qword ptr [rbp-1184], rax
  mov rdi, [rbp-1160]
  mov rsi, [rbp-1168]
  mov qword ptr [rbp-1168], 0
  mov rdx, [rbp-1176]
  mov qword ptr [rbp-1176], 0
  mov rcx, rax
  mov qword ptr [rbp-1184], 0
  call vuna_Vunac_x46_Elab_x46_Match_x46_renameExprF
  mov qword ptr [rbp-1192], rax
  mov rax, [rbp-1144]
  mov qword ptr [rbp-1144], 0
  mov qword ptr [rbp-1200], rax
  mov rax, [rbp-1152]
  mov qword ptr [rbp-1152], 0
  mov qword ptr [rbp-1208], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-1216], rax
  mov rdx, rax
  mov qword ptr [rdx], 9
  mov rax, [rbp-1192]
  mov qword ptr [rbp-1192], 0
  mov rdx, [rbp-1216]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1200]
  mov qword ptr [rbp-1200], 0
  mov rdx, [rbp-1216]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-1208]
  mov qword ptr [rbp-1208], 0
  mov rdx, [rbp-1216]
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  mov qword ptr [rbp-1216], 0
  jmp .L432
  .L431:
  cmp r12, 10
  jne .L433
  .L431x:
  mov rdx, [rbp-48]
  mov rax, [rdx+8]
  mov qword ptr [rbp-1224], rax
  mov rdx, [rbp-48]
  mov rax, [rdx+16]
  mov qword ptr [rbp-1232], rax
  mov rdx, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rax, [rdx+24]
  mov qword ptr [rbp-1240], rax
  mov rax, [rbp-1224]
  mov qword ptr [rbp-1224], 0
  mov qword ptr [rbp-1248], rax
  lea rax, [rip + vuna_static_vuna_gv_Vunac_x46_Elab_x46_Match_x46_renameFieldValueF_4]
  mov qword ptr [rbp-1256], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-1264], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-1272], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-1280], rax
  mov rax, [rbp-1256]
  mov rax, [rax+8]
  cmp rax, 3
  jne .L435
  mov rsi, [rbp-1264]
  mov rdx, [rbp-1272]
  mov qword ptr [rbp-1272], 0
  mov rcx, [rbp-1280]
  mov qword ptr [rbp-1280], 0
  mov rdi, [rbp-1256]
  mov qword ptr [rbp-1256], 0
  mov r11, [rdi]
  call r11
  jmp .L436
  .L435:
  sub rsp, 8
  mov rax, [rbp-1280]
  push rax
  mov rax, [rbp-1272]
  push rax
  mov rax, [rbp-1264]
  push rax
  mov rdx, rsp
  mov rsi, 3
  mov rdi, [rbp-1256]
  call rt_apply
  add rsp, 32
  .L436:
  mov qword ptr [rbp-1288], rax
  mov rax, [rbp-1232]
  mov qword ptr [rbp-1232], 0
  mov qword ptr [rbp-1296], rax
  mov rdi, [rbp-1288]
  mov qword ptr [rbp-1288], 0
  mov rsi, rax
  mov qword ptr [rbp-1296], 0
  call vuna_Base_x46_Data_x46_List_x46_map
  mov qword ptr [rbp-1304], rax
  mov rax, [rbp-1240]
  mov qword ptr [rbp-1240], 0
  mov qword ptr [rbp-1312], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-1320], rax
  mov rdx, rax
  mov qword ptr [rdx], 10
  mov rax, [rbp-1248]
  mov qword ptr [rbp-1248], 0
  mov rdx, [rbp-1320]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1304]
  mov qword ptr [rbp-1304], 0
  mov rdx, [rbp-1320]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-1312]
  mov qword ptr [rbp-1312], 0
  mov rdx, [rbp-1320]
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  mov qword ptr [rbp-1320], 0
  jmp .L434
  .L433:
  cmp r12, 11
  jne .L437
  .L433x:
  mov rdx, [rbp-48]
  mov rax, [rdx+8]
  mov qword ptr [rbp-1328], rax
  mov rdx, [rbp-48]
  mov rax, [rdx+16]
  mov qword ptr [rbp-1336], rax
  mov rdx, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rax, [rdx+24]
  mov qword ptr [rbp-1344], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-1352], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-1360], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-1368], rax
  mov rax, [rbp-1328]
  mov qword ptr [rbp-1328], 0
  mov qword ptr [rbp-1376], rax
  mov rdi, [rbp-1352]
  mov rsi, [rbp-1360]
  mov qword ptr [rbp-1360], 0
  mov rdx, [rbp-1368]
  mov qword ptr [rbp-1368], 0
  mov rcx, rax
  mov qword ptr [rbp-1376], 0
  call vuna_Vunac_x46_Elab_x46_Match_x46_renameExprF
  mov qword ptr [rbp-1384], rax
  lea rax, [rip + vuna_static_vuna_gv_Vunac_x46_Elab_x46_Match_x46_renameFieldValueF_4]
  mov qword ptr [rbp-1392], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-1400], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-1408], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-1416], rax
  mov rax, [rbp-1392]
  mov rax, [rax+8]
  cmp rax, 3
  jne .L439
  mov rsi, [rbp-1400]
  mov rdx, [rbp-1408]
  mov qword ptr [rbp-1408], 0
  mov rcx, [rbp-1416]
  mov qword ptr [rbp-1416], 0
  mov rdi, [rbp-1392]
  mov qword ptr [rbp-1392], 0
  mov r11, [rdi]
  call r11
  jmp .L440
  .L439:
  sub rsp, 8
  mov rax, [rbp-1416]
  push rax
  mov rax, [rbp-1408]
  push rax
  mov rax, [rbp-1400]
  push rax
  mov rdx, rsp
  mov rsi, 3
  mov rdi, [rbp-1392]
  call rt_apply
  add rsp, 32
  .L440:
  mov qword ptr [rbp-1424], rax
  mov rax, [rbp-1336]
  mov qword ptr [rbp-1336], 0
  mov qword ptr [rbp-1432], rax
  mov rdi, [rbp-1424]
  mov qword ptr [rbp-1424], 0
  mov rsi, rax
  mov qword ptr [rbp-1432], 0
  call vuna_Base_x46_Data_x46_List_x46_map
  mov qword ptr [rbp-1440], rax
  mov rax, [rbp-1344]
  mov qword ptr [rbp-1344], 0
  mov qword ptr [rbp-1448], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-1456], rax
  mov rdx, rax
  mov qword ptr [rdx], 11
  mov rax, [rbp-1384]
  mov qword ptr [rbp-1384], 0
  mov rdx, [rbp-1456]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1440]
  mov qword ptr [rbp-1440], 0
  mov rdx, [rbp-1456]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-1448]
  mov qword ptr [rbp-1448], 0
  mov rdx, [rbp-1456]
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  mov qword ptr [rbp-1456], 0
  jmp .L438
  .L437:
  cmp r12, 12
  jne .L441
  .L437x:
  mov rdx, [rbp-48]
  mov rax, [rdx+8]
  mov qword ptr [rbp-1464], rax
  mov rdx, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-1472], rax
  mov rax, [rbp-1464]
  mov qword ptr [rbp-1464], 0
  mov qword ptr [rbp-1480], rax
  mov rax, [rbp-1472]
  mov qword ptr [rbp-1472], 0
  mov qword ptr [rbp-1488], rax
  call rt_alloc32
  mov qword ptr [rbp-1496], rax
  mov rdx, rax
  mov qword ptr [rdx], 12
  mov rax, [rbp-1480]
  mov qword ptr [rbp-1480], 0
  mov rdx, [rbp-1496]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1488]
  mov qword ptr [rbp-1488], 0
  mov rdx, [rbp-1496]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-1496], 0
  jmp .L442
  .L441:
  cmp r12, 13
  jne .L443
  .L441x:
  mov rdx, [rbp-48]
  mov rax, [rdx+8]
  mov qword ptr [rbp-1504], rax
  mov rdx, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-1512], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-1520], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-1528], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-1536], rax
  mov rax, [rbp-1504]
  mov qword ptr [rbp-1504], 0
  mov qword ptr [rbp-1544], rax
  mov rdi, [rbp-1520]
  mov rsi, [rbp-1528]
  mov qword ptr [rbp-1528], 0
  mov rdx, [rbp-1536]
  mov qword ptr [rbp-1536], 0
  mov rcx, rax
  mov qword ptr [rbp-1544], 0
  call vuna_Vunac_x46_Elab_x46_Match_x46_renameInterpPartsF
  mov qword ptr [rbp-1552], rax
  mov rax, [rbp-1512]
  mov qword ptr [rbp-1512], 0
  mov qword ptr [rbp-1560], rax
  call rt_alloc32
  mov qword ptr [rbp-1568], rax
  mov rdx, rax
  mov qword ptr [rdx], 13
  mov rax, [rbp-1552]
  mov qword ptr [rbp-1552], 0
  mov rdx, [rbp-1568]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1560]
  mov qword ptr [rbp-1560], 0
  mov rdx, [rbp-1568]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-1568], 0
  jmp .L444
  .L443:
  call rt_trap_impossible
  .L444:
  .L442:
  .L438:
  .L434:
  .L432:
  .L430:
  .L426:
  .L422:
  .L420:
  .L416:
  .L414:
  .L412:
  .L410:
  .L408:
  .L404:
  .L402:
  mov rsp, rbp
  pop rbp
  pop r12
  pop rbx
  ret
.globl vuna_Vunac_x46_Elab_x46_Match_x46_renameInterpPartsF
vuna_Vunac_x46_Elab_x46_Match_x46_renameInterpPartsF:
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 288
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-288], 0
  mov qword ptr [rbp-96], 0
  mov qword ptr [rbp-16], 0
  mov rbx, rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  mov qword ptr [rbp-40], rcx
  .L445:
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-48], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-56], rax
  cmp qword ptr [rbp-56], 1
  jne .L446
  mov rdx, [rbp-48]
  mov rax, [rdx+8]
  mov qword ptr [rbp-64], rax
  mov rdx, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-80], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-88], rax
  cmp qword ptr [rbp-88], 0
  jne .L448
  mov rdx, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-104], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-112], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-104]
  mov qword ptr [rbp-104], 0
  mov rdx, [rbp-112]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-112], 0
  mov qword ptr [rbp-120], rax
  mov rax, rbx
  sub rax, 1
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-128], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-136], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-144], rax
  mov rax, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov qword ptr [rbp-152], rax
  mov rdi, [rbp-128]
  mov rsi, [rbp-136]
  mov qword ptr [rbp-136], 0
  mov rdx, [rbp-144]
  mov qword ptr [rbp-144], 0
  mov rcx, rax
  mov qword ptr [rbp-152], 0
  call vuna_Vunac_x46_Elab_x46_Match_x46_renameInterpPartsF
  mov qword ptr [rbp-160], rax
  call rt_alloc32
  mov qword ptr [rbp-168], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-120]
  mov qword ptr [rbp-120], 0
  mov rdx, [rbp-168]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-160]
  mov qword ptr [rbp-160], 0
  mov rdx, [rbp-168]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-168], 0
  jmp .L449
  .L448:
  cmp qword ptr [rbp-88], 1
  jne .L450
  .L448x:
  mov rdx, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-176], rax
  mov rax, rbx
  sub rax, 1
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-184], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-192], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-200], rax
  mov rax, [rbp-176]
  mov qword ptr [rbp-176], 0
  mov qword ptr [rbp-208], rax
  mov rdi, [rbp-184]
  mov rsi, [rbp-192]
  mov qword ptr [rbp-192], 0
  mov rdx, [rbp-200]
  mov qword ptr [rbp-200], 0
  mov rcx, rax
  mov qword ptr [rbp-208], 0
  call vuna_Vunac_x46_Elab_x46_Match_x46_renameExprF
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
  mov qword ptr [rbp-232], rax
  mov rax, rbx
  sub rax, 1
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-240], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-248], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-256], rax
  mov rax, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov qword ptr [rbp-264], rax
  mov rdi, [rbp-240]
  mov rsi, [rbp-248]
  mov qword ptr [rbp-248], 0
  mov rdx, [rbp-256]
  mov qword ptr [rbp-256], 0
  mov rcx, rax
  mov qword ptr [rbp-264], 0
  call vuna_Vunac_x46_Elab_x46_Match_x46_renameInterpPartsF
  mov qword ptr [rbp-272], rax
  call rt_alloc32
  mov qword ptr [rbp-280], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-232]
  mov qword ptr [rbp-232], 0
  mov rdx, [rbp-280]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-272]
  mov qword ptr [rbp-272], 0
  mov rdx, [rbp-280]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-280], 0
  jmp .L451
  .L450:
  call rt_trap_impossible
  .L451:
  .L449:
  jmp .L447
  .L446:
  cmp qword ptr [rbp-56], 0
  jne .L452
  .L446x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L453
  .L452:
  call rt_trap_impossible
  .L453:
  .L447:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Vunac_x46_Elab_x46_Match_x46_renameExprUnlessF
vuna_Vunac_x46_Elab_x46_Match_x46_renameExprUnlessF:
  push rbp
  mov rbp, rsp
  sub rsp, 80
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  mov qword ptr [rbp-40], rcx
  mov qword ptr [rbp-48], r8
  .L454:
  mov rdi, [rbp-24]
  mov rsi, [rbp-40]
  mov qword ptr [rbp-40], 0
  call vuna_Base_x46_Data_x46_List_x46_memName
  test rax, rax
  je .L455
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  jmp .L456
  .L455:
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
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-80], rax
  mov rdi, [rbp-56]
  mov rsi, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov rdx, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov rcx, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vunac_x46_Elab_x46_Match_x46_renameExprF
  .L456:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_gv_Vunac_x46_Elab_x46_Match_x46_renameLocalClauseF
vuna_gv_Vunac_x46_Elab_x46_Match_x46_renameLocalClauseF:
  mov rdi, rsi
  mov rsi, rdx
  mov rdx, rcx
  mov rcx, r8
  jmp vuna_Vunac_x46_Elab_x46_Match_x46_renameLocalClauseF
.globl vuna_Vunac_x46_Elab_x46_Match_x46_renameBindF
vuna_Vunac_x46_Elab_x46_Match_x46_renameBindF:
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 384
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-384], 0
  mov qword ptr [rbp-376], 0
  mov qword ptr [rbp-368], 0
  mov qword ptr [rbp-360], 0
  mov qword ptr [rbp-312], 0
  mov qword ptr [rbp-304], 0
  mov qword ptr [rbp-256], 0
  mov qword ptr [rbp-16], 0
  mov rbx, rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  mov qword ptr [rbp-40], rcx
  .L457:
  mov rax, [rbp-40]
  mov qword ptr [rbp-48], rax
  mov rdx, rax
  mov qword ptr [rbp-48], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-56], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-64], rax
  cmp qword ptr [rbp-64], 0
  jne .L458
  mov rdx, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-72], rax
  mov rax, rbx
  sub rax, 1
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-80], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-88], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-96], rax
  mov rax, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov qword ptr [rbp-104], rax
  mov rdi, [rbp-80]
  mov rsi, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov rdx, [rbp-96]
  mov qword ptr [rbp-96], 0
  mov rcx, rax
  mov qword ptr [rbp-104], 0
  call vuna_Vunac_x46_Elab_x46_Match_x46_renameExprF
  mov qword ptr [rbp-112], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-120], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-112]
  mov qword ptr [rbp-112], 0
  mov rdx, [rbp-120]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-120], 0
  jmp .L459
  .L458:
  cmp qword ptr [rbp-64], 1
  jne .L460
  .L458x:
  mov rdx, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-128], rax
  lea rax, [rip + vuna_static_vuna_gv_Vunac_x46_Elab_x46_Match_x46_renameLocalClauseF_4]
  mov qword ptr [rbp-136], rax
  mov rax, rbx
  sub rax, 1
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-144], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-152], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-160], rax
  mov rax, [rbp-136]
  mov rax, [rax+8]
  cmp rax, 3
  jne .L462
  mov rsi, [rbp-144]
  mov rdx, [rbp-152]
  mov qword ptr [rbp-152], 0
  mov rcx, [rbp-160]
  mov qword ptr [rbp-160], 0
  mov rdi, [rbp-136]
  mov qword ptr [rbp-136], 0
  mov r11, [rdi]
  call r11
  jmp .L463
  .L462:
  sub rsp, 8
  mov rax, [rbp-160]
  push rax
  mov rax, [rbp-152]
  push rax
  mov rax, [rbp-144]
  push rax
  mov rdx, rsp
  mov rsi, 3
  mov rdi, [rbp-136]
  call rt_apply
  add rsp, 32
  .L463:
  mov qword ptr [rbp-168], rax
  mov rax, [rbp-128]
  mov qword ptr [rbp-128], 0
  mov qword ptr [rbp-176], rax
  mov rdi, [rbp-168]
  mov qword ptr [rbp-168], 0
  mov rsi, rax
  mov qword ptr [rbp-176], 0
  call vuna_Base_x46_Data_x46_List_x46_map
  mov qword ptr [rbp-184], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-192], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-184]
  mov qword ptr [rbp-184], 0
  mov rdx, [rbp-192]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-192], 0
  jmp .L461
  .L460:
  call rt_trap_impossible
  .L461:
  .L459:
  mov qword ptr [rbp-200], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-208], rax
  mov rdx, rax
  mov qword ptr [rbp-208], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-216], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-224], rax
  cmp qword ptr [rbp-224], 1
  jne .L464
  mov rdx, [rbp-216]
  mov qword ptr [rbp-216], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-232], rax
  mov qword ptr [rbp-240], rax
  call rt_alloc32
  mov qword ptr [rbp-248], rax
  mov rdx, [rbp-240]
  mov rax, [rdx]
  mov rdx, [rbp-248]
  mov qword ptr [rdx], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rax, rbx
  sub rax, 1
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-264], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-272], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-280], rax
  mov rax, [rbp-232]
  mov qword ptr [rbp-232], 0
  mov qword ptr [rbp-288], rax
  mov rdx, rax
  mov qword ptr [rbp-288], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-296], rax
  mov rdi, [rbp-264]
  mov rsi, [rbp-272]
  mov qword ptr [rbp-272], 0
  mov rdx, [rbp-280]
  mov qword ptr [rbp-280], 0
  mov rcx, rax
  mov qword ptr [rbp-296], 0
  call vuna_Vunac_x46_Elab_x46_Match_x46_renameExprF
  mov rdx, [rbp-248]
  mov qword ptr [rdx+8], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-240]
  mov qword ptr [rbp-240], 0
  mov rax, [rdx+16]
  mov rdx, [rbp-248]
  mov qword ptr [rdx+16], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rax, [rbp-248]
  mov qword ptr [rbp-248], 0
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
  jmp .L465
  .L464:
  cmp qword ptr [rbp-224], 0
  jne .L466
  .L464x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L467
  .L466:
  call rt_trap_impossible
  .L467:
  .L465:
  mov qword ptr [rbp-336], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-344], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-352], rax
  mov rdx, [rbp-344]
  mov rax, [rdx]
  mov rdx, [rbp-352]
  mov qword ptr [rdx], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rax, [rbp-200]
  mov qword ptr [rbp-200], 0
  mov rdx, [rbp-352]
  mov qword ptr [rdx+8], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rax, [rbp-336]
  mov qword ptr [rbp-336], 0
  mov rdx, [rbp-352]
  mov qword ptr [rdx+16], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-344]
  mov qword ptr [rbp-344], 0
  mov rax, [rdx+24]
  mov rdx, [rbp-352]
  mov qword ptr [rdx+24], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rax, [rbp-352]
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Vunac_x46_Elab_x46_Match_x46_renameFieldValueF
vuna_Vunac_x46_Elab_x46_Match_x46_renameFieldValueF:
  push rbp
  mov rbp, rsp
  sub rsp, 96
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  mov qword ptr [rbp-40], rcx
  .L468:
  mov rdi, [rbp-40]
  call vuna_Base_x46_Data_x46_Tuple_x46_Ops_x46_firstOf
  mov qword ptr [rbp-48], rax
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
  mov rdi, [rbp-40]
  mov qword ptr [rbp-40], 0
  call vuna_Base_x46_Data_x46_Tuple_x46_Ops_x46_secondOf
  mov qword ptr [rbp-80], rax
  mov rdi, [rbp-56]
  mov rsi, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov rdx, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov rcx, rax
  mov qword ptr [rbp-80], 0
  call vuna_Vunac_x46_Elab_x46_Match_x46_renameExprF
  mov qword ptr [rbp-88], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-96], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rdx, [rbp-96]
  mov qword ptr [rdx], rax
  mov rax, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov rdx, [rbp-96]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_gv_Vunac_x46_Elab_x46_Match_x46_patNamesOf
vuna_gv_Vunac_x46_Elab_x46_Match_x46_patNamesOf:
  mov rdi, rsi
  jmp vuna_Vunac_x46_Elab_x46_Match_x46_patNamesOf
.globl vuna_Vunac_x46_Elab_x46_Match_x46_renameLocalClauseF
vuna_Vunac_x46_Elab_x46_Match_x46_renameLocalClauseF:
  push rbp
  mov rbp, rsp
  sub rsp, 160
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-160], 0
  mov qword ptr [rbp-152], 0
  mov qword ptr [rbp-144], 0
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  mov qword ptr [rbp-40], rcx
  .L469:
  mov rax, [rbp-40]
  mov qword ptr [rbp-48], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-56], rax
  mov rdx, [rbp-48]
  mov rax, [rdx]
  mov rdx, [rbp-56]
  mov qword ptr [rdx], rax
  mov rdi, rdx
  call rt_write_barrier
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
  lea rax, [rip + vuna_static_vuna_gv_Vunac_x46_Elab_x46_Match_x46_patNamesOf_1]
  mov qword ptr [rbp-96], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-104], rax
  mov rdx, rax
  mov qword ptr [rbp-104], 0
  mov rax, [rdx]
  mov qword ptr [rbp-112], rax
  mov rdi, [rbp-96]
  mov qword ptr [rbp-96], 0
  mov rsi, rax
  mov qword ptr [rbp-112], 0
  call vuna_Base_x46_Data_x46_List_x46_concatMap
  mov qword ptr [rbp-120], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-128], rax
  mov rdx, rax
  mov qword ptr [rbp-128], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-136], rax
  mov rdi, [rbp-72]
  mov rsi, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov rdx, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov rcx, [rbp-120]
  mov qword ptr [rbp-120], 0
  mov r8, rax
  mov qword ptr [rbp-136], 0
  call vuna_Vunac_x46_Elab_x46_Match_x46_renameExprUnlessF
  mov rdx, [rbp-56]
  mov qword ptr [rdx+8], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-48]
  mov rax, [rdx+16]
  mov rdx, [rbp-56]
  mov qword ptr [rdx+16], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rax, [rdx+24]
  mov rdx, [rbp-56]
  mov qword ptr [rdx+24], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rax, [rbp-56]
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Elab_x46_Match_x46_renameAltF
vuna_Vunac_x46_Elab_x46_Match_x46_renameAltF:
  push rbp
  mov rbp, rsp
  sub rsp, 144
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-144], 0
  mov qword ptr [rbp-136], 0
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  mov qword ptr [rbp-40], rcx
  .L470:
  mov rax, [rbp-40]
  mov qword ptr [rbp-48], rax
  call rt_alloc32
  mov qword ptr [rbp-56], rax
  mov rdx, [rbp-48]
  mov rax, [rdx]
  mov rdx, [rbp-56]
  mov qword ptr [rdx], rax
  mov rdi, rdx
  call rt_write_barrier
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
  mov qword ptr [rbp-96], rax
  mov rdx, rax
  mov qword ptr [rbp-96], 0
  mov rax, [rdx]
  mov qword ptr [rbp-104], rax
  mov rdi, rax
  mov qword ptr [rbp-104], 0
  call vuna_Vunac_x46_Elab_x46_Match_x46_patNamesOf
  mov qword ptr [rbp-112], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-120], rax
  mov rdx, rax
  mov qword ptr [rbp-120], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-128], rax
  mov rdi, [rbp-72]
  mov rsi, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov rdx, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov rcx, [rbp-112]
  mov qword ptr [rbp-112], 0
  mov r8, rax
  mov qword ptr [rbp-128], 0
  call vuna_Vunac_x46_Elab_x46_Match_x46_renameExprUnlessF
  mov rdx, [rbp-56]
  mov qword ptr [rdx+8], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rax, [rdx+16]
  mov rdx, [rbp-56]
  mov qword ptr [rdx+16], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rax, [rbp-56]
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Elab_x46_Match_x46_renameExpr
vuna_Vunac_x46_Elab_x46_Match_x46_renameExpr:
  push rbp
  mov rbp, rsp
  sub rsp, 64
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  .L471:
  mov rdi, 32
  mov rsi, [rbp-32]
  call vuna_Vunac_x46_Frontend_x46_AstWeight_x46_exprBudget
  mov qword ptr [rbp-40], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-48], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-56], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-64], rax
  mov rdi, [rbp-40]
  mov rsi, [rbp-48]
  mov rdx, [rbp-56]
  mov rcx, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vunac_x46_Elab_x46_Match_x46_renameExprF
.globl vuna_Vunac_x46_Elab_x46_Match_x46_literalBranchBody
vuna_Vunac_x46_Elab_x46_Match_x46_literalBranchBody:
  push rbp
  mov rbp, rsp
  sub rsp, 64
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  .L472:
  mov rax, [rbp-24]
  mov qword ptr [rbp-40], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-48], rax
  cmp qword ptr [rbp-48], 0
  jne .L473
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov qword ptr [rbp-56], rax
  mov rdx, [rbp-40]
  mov rax, [rdx+16]
  mov rdi, [rbp-56]
  mov rsi, [rbp-16]
  mov rdx, [rbp-32]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vunac_x46_Elab_x46_Match_x46_renameExpr
  .L473:
  mov rax, [rbp-32]
  .L474:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Elab_x46_Match_x46_filterLitBranch
vuna_Vunac_x46_Elab_x46_Match_x46_filterLitBranch:
  push rbp
  mov rbp, rsp
  sub rsp, 192
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-192], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  mov qword ptr [rbp-40], rcx
  .L475:
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-48], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-56], rax
  cmp qword ptr [rbp-56], 1
  jne .L476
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
  mov rax, [rbp-88]
  mov qword ptr [rbp-104], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-112], rax
  cmp qword ptr [rbp-112], 0
  jne .L478
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], rax
  mov rax, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov qword ptr [rbp-32], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], rax
  jmp .L475
  .L478:
  cmp qword ptr [rbp-112], 1
  jne .L480
  .L478x:
  mov rdx, [rbp-104]
  mov rax, [rdx+8]
  mov qword ptr [rbp-120], rax
  mov rdx, [rbp-104]
  mov qword ptr [rbp-104], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-128], rax
  mov rdi, [rbp-16]
  mov rsi, [rbp-120]
  call vuna_Vunac_x46_Elab_x46_Match_x46_litPatMatches
  test rax, rax
  je .L482
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-136], rax
  mov rax, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov qword ptr [rbp-32], rax
  mov rax, [rbp-128]
  mov qword ptr [rbp-128], 0
  mov qword ptr [rbp-144], rax
  mov rdi, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rsi, [rbp-120]
  mov rdx, [rbp-96]
  mov qword ptr [rbp-96], 0
  call vuna_Vunac_x46_Elab_x46_Match_x46_literalBranchBody
  mov qword ptr [rbp-152], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-160], rax
  mov rax, [rbp-144]
  mov rdx, [rbp-160]
  mov qword ptr [rdx], rax
  mov rax, [rbp-152]
  mov rdx, [rbp-160]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-168], rdx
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
  mov rax, [rbp-136]
  mov qword ptr [rbp-24], rax
  jmp .L475
  .L482:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], rax
  mov rax, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov qword ptr [rbp-32], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], rax
  jmp .L475
  .L480:
  call rt_trap_impossible
  .L481:
  .L479:
  jmp .L477
  .L476:
  cmp qword ptr [rbp-56], 0
  jne .L484
  .L476x:
  mov rdi, [rbp-40]
  mov rsp, rbp
  pop rbp
  jmp vuna_Base_x46_Data_x46_List_x46_reverse
  .L484:
  call rt_trap_impossible
  .L485:
  .L477:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Elab_x46_Match_x46_litBranchClauses
vuna_Vunac_x46_Elab_x46_Match_x46_litBranchClauses:
  push rbp
  mov rbp, rsp
  sub rsp, 64
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  .p2align 4
  .L486:
  mov rax, [rbp-16]
  mov qword ptr [rbp-40], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-48], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-56], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-64], rax
  mov rdi, [rbp-40]
  mov rsi, [rbp-48]
  mov rdx, [rbp-56]
  mov rcx, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vunac_x46_Elab_x46_Match_x46_filterLitBranch
.globl vuna_Vunac_x46_Elab_x46_Match_x46_renameAsHead
vuna_Vunac_x46_Elab_x46_Match_x46_renameAsHead:
  push rbp
  mov rbp, rsp
  sub rsp, 96
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  .L487:
  mov rax, [rbp-24]
  mov qword ptr [rbp-40], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-48], rax
  cmp qword ptr [rbp-48], 0
  jne .L488
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov qword ptr [rbp-56], rax
  mov rdx, [rbp-40]
  mov rax, [rdx+16]
  mov rdi, [rbp-56]
  mov rsi, [rbp-16]
  mov rdx, [rbp-32]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vunac_x46_Elab_x46_Match_x46_renameExpr
  .L488:
  cmp qword ptr [rbp-48], 1
  jne .L490
  .L488x:
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov qword ptr [rbp-72], rax
  mov rdx, [rbp-40]
  mov rax, [rdx+16]
  mov rdx, [rbp-40]
  mov rax, [rdx+24]
  mov rdi, [rbp-72]
  mov rsi, [rbp-16]
  mov rdx, [rbp-32]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vunac_x46_Elab_x46_Match_x46_renameExpr
  .L490:
  mov rax, [rbp-32]
  .L491:
  .L489:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Elab_x46_Match_x46_asInnerClause
vuna_Vunac_x46_Elab_x46_Match_x46_asInnerClause:
  push rbp
  mov rbp, rsp
  sub rsp, 144
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L492:
  mov rax, [rbp-24]
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-48], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-56], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-64], rax
  cmp qword ptr [rbp-64], 0
  jne .L493
  mov rax, [rbp-24]
  jmp .L494
  .L493:
  cmp qword ptr [rbp-64], 1
  jne .L495
  .L493x:
  mov rdx, [rbp-56]
  mov rax, [rdx+8]
  mov qword ptr [rbp-72], rax
  mov rdx, [rbp-56]
  mov rax, [rdx+16]
  mov qword ptr [rbp-80], rax
  mov rdi, [rbp-72]
  call vuna_Vunac_x46_Elab_x46_Match_x46_innerOfHead
  mov qword ptr [rbp-88], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-96], rax
  call rt_alloc32
  mov qword ptr [rbp-104], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-88]
  mov rdx, [rbp-104]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-96]
  mov rdx, [rbp-104]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-112], rdx
  mov rax, [rbp-80]
  mov qword ptr [rbp-120], rax
  mov rdi, [rbp-112]
  mov rsi, rax
  call vuna_Base_x46_Data_x46_List_x46_append
  mov qword ptr [rbp-128], rax
  mov rdi, [rbp-16]
  mov rsi, [rbp-72]
  mov rdx, [rbp-48]
  call vuna_Vunac_x46_Elab_x46_Match_x46_renameAsHead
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
  jmp .L496
  .L495:
  call rt_trap_impossible
  .L496:
  .L494:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Elab_x46_Match_x46_prepColumn
vuna_Vunac_x46_Elab_x46_Match_x46_prepColumn:
  push rbx
  push r12
  push rbp
  mov rbp, rsp
  sub rsp, 624
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-576], 0
  mov qword ptr [rbp-568], 0
  mov qword ptr [rbp-560], 0
  mov qword ptr [rbp-504], 0
  mov qword ptr [rbp-496], 0
  mov qword ptr [rbp-440], 0
  mov qword ptr [rbp-432], 0
  mov qword ptr [rbp-376], 0
  mov qword ptr [rbp-368], 0
  mov qword ptr [rbp-360], 0
  mov qword ptr [rbp-304], 0
  mov qword ptr [rbp-296], 0
  mov qword ptr [rbp-288], 0
  mov qword ptr [rbp-232], 0
  mov qword ptr [rbp-176], 0
  mov qword ptr [rbp-160], 0
  mov qword ptr [rbp-16], 0
  mov rbx, rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  .L497:
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-40], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-48], rax
  cmp qword ptr [rbp-48], 1
  jne .L498
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov qword ptr [rbp-56], rax
  mov rdx, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-64], rax
  mov rax, [rbp-56]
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
  mov qword ptr [rbp-96], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-104], rax
  cmp qword ptr [rbp-104], 0
  jne .L500
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-112], rax
  mov rdi, rbx
  mov rsi, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rdx, [rbp-64]
  mov qword ptr [rbp-64], 0
  call vuna_Vunac_x46_Elab_x46_Match_x46_prepColumn
  mov qword ptr [rbp-120], rax
  call rt_alloc32
  mov qword ptr [rbp-128], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-112]
  mov qword ptr [rbp-112], 0
  mov rdx, [rbp-128]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-120]
  mov qword ptr [rbp-120], 0
  mov rdx, [rbp-128]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-128], 0
  jmp .L501
  .L500:
  cmp qword ptr [rbp-104], 1
  jne .L502
  .L500x:
  mov rdx, [rbp-96]
  mov rax, [rdx+8]
  mov qword ptr [rbp-136], rax
  mov rdx, [rbp-96]
  mov qword ptr [rbp-96], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-144], rax
  mov rax, [rbp-136]
  mov qword ptr [rbp-136], 0
  mov qword ptr [rbp-152], rax
  mov rdx, rax
  mov rax, [rdx]
  mov r12, rax
  test r12, r12
  jne .L504
  mov rdx, [rbp-152]
  mov rax, [rdx+8]
  mov qword ptr [rbp-168], rax
  mov rdx, [rbp-152]
  mov qword ptr [rbp-152], 0
  mov rax, [rdx+16]
  mov rax, [rbp-144]
  mov qword ptr [rbp-144], 0
  mov qword ptr [rbp-184], rax
  mov rdi, [rbp-168]
  mov qword ptr [rbp-168], 0
  mov rsi, [rbp-24]
  mov rdx, [rbp-88]
  mov qword ptr [rbp-88], 0
  call vuna_Vunac_x46_Elab_x46_Match_x46_renameExpr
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
  mov rdi, rbx
  mov rsi, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rdx, [rbp-64]
  mov qword ptr [rbp-64], 0
  call vuna_Vunac_x46_Elab_x46_Match_x46_prepColumn
  mov qword ptr [rbp-216], rax
  call rt_alloc32
  mov qword ptr [rbp-224], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-208]
  mov qword ptr [rbp-208], 0
  mov rdx, [rbp-224]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-216]
  mov qword ptr [rbp-216], 0
  mov rdx, [rbp-224]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-224], 0
  jmp .L505
  .L504:
  cmp r12, 2
  jne .L506
  .L504x:
  mov rdx, [rbp-152]
  mov qword ptr [rbp-152], 0
  mov rax, [rdx+8]
  mov rax, [rbp-144]
  mov qword ptr [rbp-144], 0
  mov qword ptr [rbp-240], rax
  mov rax, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov qword ptr [rbp-248], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-256], rax
  mov rax, [rbp-240]
  mov qword ptr [rbp-240], 0
  mov rdx, [rbp-256]
  mov qword ptr [rdx], rax
  mov rax, [rbp-248]
  mov qword ptr [rbp-248], 0
  mov rdx, [rbp-256]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-256], 0
  mov qword ptr [rbp-264], rax
  mov rdi, rbx
  mov rsi, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rdx, [rbp-64]
  mov qword ptr [rbp-64], 0
  call vuna_Vunac_x46_Elab_x46_Match_x46_prepColumn
  mov qword ptr [rbp-272], rax
  call rt_alloc32
  mov qword ptr [rbp-280], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-264]
  mov qword ptr [rbp-264], 0
  mov rdx, [rbp-280]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-272]
  mov qword ptr [rbp-272], 0
  mov rdx, [rbp-280]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-280], 0
  jmp .L507
  .L506:
  cmp r12, 1
  jne .L508
  .L506x:
  mov rdx, [rbp-152]
  mov rax, [rdx+8]
  mov rdx, [rbp-152]
  mov rax, [rdx+16]
  mov rdx, [rbp-152]
  mov qword ptr [rbp-152], 0
  mov rax, [rdx+24]
  test rbx, rbx
  je .L510
  mov rax, [rbp-144]
  mov qword ptr [rbp-144], 0
  mov qword ptr [rbp-312], rax
  mov rax, [rbp-88]
  mov qword ptr [rbp-88], 0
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
  mov rdx, [rbp-328]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-328], 0
  jmp .L511
  .L510:
  mov rax, [rbp-56]
  .L511:
  mov qword ptr [rbp-336], rax
  mov rdi, rbx
  mov rsi, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rdx, [rbp-64]
  mov qword ptr [rbp-64], 0
  call vuna_Vunac_x46_Elab_x46_Match_x46_prepColumn
  mov qword ptr [rbp-344], rax
  call rt_alloc32
  mov qword ptr [rbp-352], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-336]
  mov qword ptr [rbp-336], 0
  mov rdx, [rbp-352]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-344]
  mov qword ptr [rbp-344], 0
  mov rdx, [rbp-352]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-352], 0
  jmp .L509
  .L508:
  cmp r12, 3
  jne .L512
  .L508x:
  mov rdx, [rbp-152]
  mov rax, [rdx+8]
  mov rdx, [rbp-152]
  mov rax, [rdx+16]
  mov rdx, [rbp-152]
  mov qword ptr [rbp-152], 0
  mov rax, [rdx+24]
  test rbx, rbx
  je .L514
  mov rax, [rbp-144]
  mov qword ptr [rbp-144], 0
  mov qword ptr [rbp-384], rax
  mov rax, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov qword ptr [rbp-392], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-400], rax
  mov rax, [rbp-384]
  mov qword ptr [rbp-384], 0
  mov rdx, [rbp-400]
  mov qword ptr [rdx], rax
  mov rax, [rbp-392]
  mov qword ptr [rbp-392], 0
  mov rdx, [rbp-400]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-400], 0
  jmp .L515
  .L514:
  mov rax, [rbp-56]
  .L515:
  mov qword ptr [rbp-408], rax
  mov rdi, rbx
  mov rsi, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rdx, [rbp-64]
  mov qword ptr [rbp-64], 0
  call vuna_Vunac_x46_Elab_x46_Match_x46_prepColumn
  mov qword ptr [rbp-416], rax
  call rt_alloc32
  mov qword ptr [rbp-424], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-408]
  mov qword ptr [rbp-408], 0
  mov rdx, [rbp-424]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-416]
  mov qword ptr [rbp-416], 0
  mov rdx, [rbp-424]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-424], 0
  jmp .L513
  .L512:
  cmp r12, 4
  jne .L516
  .L512x:
  mov rdx, [rbp-152]
  mov rax, [rdx+8]
  mov rdx, [rbp-152]
  mov qword ptr [rbp-152], 0
  mov rax, [rdx+16]
  test rbx, rbx
  je .L518
  mov rax, [rbp-144]
  mov qword ptr [rbp-144], 0
  mov qword ptr [rbp-448], rax
  mov rax, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov qword ptr [rbp-456], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-464], rax
  mov rax, [rbp-448]
  mov qword ptr [rbp-448], 0
  mov rdx, [rbp-464]
  mov qword ptr [rdx], rax
  mov rax, [rbp-456]
  mov qword ptr [rbp-456], 0
  mov rdx, [rbp-464]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-464], 0
  jmp .L519
  .L518:
  mov rax, [rbp-56]
  .L519:
  mov qword ptr [rbp-472], rax
  mov rdi, rbx
  mov rsi, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rdx, [rbp-64]
  mov qword ptr [rbp-64], 0
  call vuna_Vunac_x46_Elab_x46_Match_x46_prepColumn
  mov qword ptr [rbp-480], rax
  call rt_alloc32
  mov qword ptr [rbp-488], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-472]
  mov qword ptr [rbp-472], 0
  mov rdx, [rbp-488]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-480]
  mov qword ptr [rbp-480], 0
  mov rdx, [rbp-488]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-488], 0
  jmp .L517
  .L516:
  cmp r12, 5
  jne .L520
  .L516x:
  mov rdx, [rbp-152]
  mov rax, [rdx+8]
  mov rdx, [rbp-152]
  mov qword ptr [rbp-152], 0
  mov rax, [rdx+16]
  test rbx, rbx
  je .L522
  mov rax, [rbp-144]
  mov qword ptr [rbp-144], 0
  mov qword ptr [rbp-512], rax
  mov rax, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov qword ptr [rbp-520], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-528], rax
  mov rax, [rbp-512]
  mov qword ptr [rbp-512], 0
  mov rdx, [rbp-528]
  mov qword ptr [rdx], rax
  mov rax, [rbp-520]
  mov qword ptr [rbp-520], 0
  mov rdx, [rbp-528]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-528], 0
  jmp .L523
  .L522:
  mov rax, [rbp-56]
  .L523:
  mov qword ptr [rbp-536], rax
  mov rdi, rbx
  mov rsi, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rdx, [rbp-64]
  mov qword ptr [rbp-64], 0
  call vuna_Vunac_x46_Elab_x46_Match_x46_prepColumn
  mov qword ptr [rbp-544], rax
  call rt_alloc32
  mov qword ptr [rbp-552], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-536]
  mov qword ptr [rbp-536], 0
  mov rdx, [rbp-552]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-544]
  mov qword ptr [rbp-544], 0
  mov rdx, [rbp-552]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-552], 0
  jmp .L521
  .L520:
  cmp r12, 6
  jne .L524
  .L520x:
  mov rdx, [rbp-152]
  mov rax, [rdx+8]
  mov rdx, [rbp-152]
  mov rax, [rdx+16]
  mov rdx, [rbp-152]
  mov qword ptr [rbp-152], 0
  mov rax, [rdx+24]
  test rbx, rbx
  je .L526
  mov rax, [rbp-144]
  mov qword ptr [rbp-144], 0
  mov qword ptr [rbp-584], rax
  mov rax, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov qword ptr [rbp-592], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-600], rax
  mov rax, [rbp-584]
  mov qword ptr [rbp-584], 0
  mov rdx, [rbp-600]
  mov qword ptr [rdx], rax
  mov rax, [rbp-592]
  mov qword ptr [rbp-592], 0
  mov rdx, [rbp-600]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-600], 0
  jmp .L527
  .L526:
  mov rax, [rbp-56]
  .L527:
  mov qword ptr [rbp-608], rax
  mov rdi, rbx
  mov rsi, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rdx, [rbp-64]
  mov qword ptr [rbp-64], 0
  call vuna_Vunac_x46_Elab_x46_Match_x46_prepColumn
  mov qword ptr [rbp-616], rax
  call rt_alloc32
  mov qword ptr [rbp-624], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-608]
  mov qword ptr [rbp-608], 0
  mov rdx, [rbp-624]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-616]
  mov qword ptr [rbp-616], 0
  mov rdx, [rbp-624]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-624], 0
  jmp .L525
  .L524:
  call rt_trap_impossible
  .L525:
  .L521:
  .L517:
  .L513:
  .L509:
  .L507:
  .L505:
  jmp .L503
  .L502:
  call rt_trap_impossible
  .L503:
  .L501:
  jmp .L499
  .L498:
  cmp qword ptr [rbp-48], 0
  jne .L528
  .L498x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L529
  .L528:
  call rt_trap_impossible
  .L529:
  .L499:
  mov rsp, rbp
  pop rbp
  pop r12
  pop rbx
  ret
.globl vuna_Vunac_x46_Elab_x46_Match_x46_prepVarColumn
vuna_Vunac_x46_Elab_x46_Match_x46_prepVarColumn:
  push rbp
  mov rbp, rsp
  sub rsp, 48
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .p2align 4
  .L530:
  mov rax, 1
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
  jmp vuna_Vunac_x46_Elab_x46_Match_x46_prepColumn
.globl vuna_Vunac_x46_Elab_x46_Match_x46_natPatHeadName
vuna_Vunac_x46_Elab_x46_Match_x46_natPatHeadName:
  push rbp
  mov rbp, rsp
  sub rsp, 96
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-96], 0
  mov qword ptr [rbp-72], 0
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-16], rdi
  .L531:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-32], rax
  cmp qword ptr [rbp-32], 1
  jne .L532
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov rdx, [rbp-24]
  mov rax, [rdx+16]
  mov qword ptr [rbp-48], rax
  mov rdx, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rax, [rdx+24]
  mov rax, [rbp-48]
  mov qword ptr [rbp-16], rax
  jmp .L531
  .L532:
  cmp qword ptr [rbp-32], 4
  jne .L534
  .L532x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov qword ptr [rbp-64], rax
  mov rdx, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rax, [rdx+16]
  mov rax, [rbp-64]
  test rax, rax
  jne .L536
  mov rax, [rip + rt_caf_Vunac_x46_Base_x46_Intrinsics_x46_natZeroCtor]
  jmp .L537
  .L536:
  mov rax, [rip + rt_caf_Vunac_x46_Base_x46_Intrinsics_x46_natSuccCtor]
  .L537:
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
  jmp .L535
  .L534:
  lea rax, [rip + rt_zero_ctor]
  .L535:
  .L533:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Elab_x46_Match_x46_ctorHeadSpan
vuna_Vunac_x46_Elab_x46_Match_x46_ctorHeadSpan:
  push rbp
  mov rbp, rsp
  sub rsp, 272
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-272], 0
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
  mov qword ptr [rbp-152], 0
  mov qword ptr [rbp-120], 0
  mov qword ptr [rbp-88], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  .L538:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-40], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-48], rax
  cmp qword ptr [rbp-48], 1
  jne .L539
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov qword ptr [rbp-56], rax
  mov rdx, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-64], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-72], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-80], rax
  mov rdx, [rbp-72]
  mov rax, [rdx+8]
  mov rax, [rbp-80]
  mov qword ptr [rbp-96], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-104], rax
  cmp qword ptr [rbp-104], 0
  jne .L541
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-16], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], rax
  jmp .L538
  .L541:
  cmp qword ptr [rbp-104], 1
  jne .L543
  .L541x:
  mov rdx, [rbp-96]
  mov rax, [rdx+8]
  mov qword ptr [rbp-112], rax
  mov rdx, [rbp-96]
  mov qword ptr [rbp-96], 0
  mov rax, [rdx+16]
  mov rax, [rbp-112]
  mov qword ptr [rbp-128], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-136], rax
  cmp qword ptr [rbp-136], 3
  jne .L545
  mov rdx, [rbp-128]
  mov rax, [rdx+8]
  mov qword ptr [rbp-144], rax
  mov rdx, [rbp-128]
  mov rax, [rdx+16]
  mov rdx, [rbp-128]
  mov qword ptr [rbp-128], 0
  mov rax, [rdx+24]
  mov qword ptr [rbp-160], rax
  mov rdi, [rbp-144]
  mov rsi, [rbp-24]
  call rt_str_eq
  test rax, rax
  je .L547
  mov rdi, [rbp-160]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vunac_x46_Frontend_x46_Ast_x46_nodeRefSpan
  .L547:
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-16], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], rax
  jmp .L538
  .L545:
  cmp qword ptr [rbp-136], 4
  jne .L549
  .L545x:
  mov rdx, [rbp-128]
  mov rax, [rdx+8]
  mov qword ptr [rbp-168], rax
  mov rdx, [rbp-128]
  mov qword ptr [rbp-128], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-176], rax
  mov rdi, [rbp-24]
  mov rsi, [rip + rt_caf_Vunac_x46_Base_x46_Intrinsics_x46_natZeroCtor]
  call rt_str_eq
  test rax, rax
  je .L551
  xor rax, rax
  mov r11, [rbp-168]
  test r11, r11
  sete al
  jmp .L552
  .L551:
  mov rax, 0
  .L552:
  test rax, rax
  je .L553
  .L552x:
  mov rax, 1
  jmp .L554x
  .L553:
  mov rdi, [rbp-24]
  mov rsi, [rip + rt_caf_Vunac_x46_Base_x46_Intrinsics_x46_natSuccCtor]
  call rt_str_eq
  test rax, rax
  je .L555
  xor rax, rax
  mov r11, [rbp-168]
  test r11, r11
  setg al
  jmp .L556
  .L555:
  mov rax, 0
  .L556:
  .L554:
  test rax, rax
  je .L557
  .L554x:
  mov rdi, [rbp-176]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vunac_x46_Frontend_x46_Ast_x46_nodeRefSpan
  .L557:
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-16], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], rax
  jmp .L538
  .L549:
  cmp qword ptr [rbp-136], 0
  jne .L559
  .L549x:
  mov rdx, [rbp-128]
  mov rax, [rdx+8]
  mov rdx, [rbp-128]
  mov qword ptr [rbp-128], 0
  mov rax, [rdx+16]
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-16], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], rax
  jmp .L538
  .L559:
  cmp qword ptr [rbp-136], 2
  jne .L561
  .L559x:
  mov rdx, [rbp-128]
  mov qword ptr [rbp-128], 0
  mov rax, [rdx+8]
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-16], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], rax
  jmp .L538
  .L561:
  cmp qword ptr [rbp-136], 1
  jne .L563
  .L561x:
  mov rdx, [rbp-128]
  mov rax, [rdx+8]
  mov rdx, [rbp-128]
  mov rax, [rdx+16]
  mov rdx, [rbp-128]
  mov qword ptr [rbp-128], 0
  mov rax, [rdx+24]
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-16], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], rax
  jmp .L538
  .L563:
  cmp qword ptr [rbp-136], 5
  jne .L565
  .L563x:
  mov rdx, [rbp-128]
  mov rax, [rdx+8]
  mov rdx, [rbp-128]
  mov qword ptr [rbp-128], 0
  mov rax, [rdx+16]
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-16], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], rax
  jmp .L538
  .L565:
  cmp qword ptr [rbp-136], 6
  jne .L567
  .L565x:
  mov rdx, [rbp-128]
  mov rax, [rdx+8]
  mov rdx, [rbp-128]
  mov rax, [rdx+16]
  mov rdx, [rbp-128]
  mov qword ptr [rbp-128], 0
  mov rax, [rdx+24]
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-16], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], rax
  jmp .L538
  .L567:
  call rt_trap_impossible
  .L568:
  .L566:
  .L564:
  .L562:
  .L560:
  .L550:
  .L546:
  jmp .L544
  .L543:
  call rt_trap_impossible
  .L544:
  .L542:
  jmp .L540
  .L539:
  cmp qword ptr [rbp-48], 0
  jne .L569
  .L539x:
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  jmp .L570
  .L569:
  call rt_trap_impossible
  .L570:
  .L540:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Elab_x46_Match_x46_ctorSubPatCount
vuna_Vunac_x46_Elab_x46_Match_x46_ctorSubPatCount:
  push rbp
  mov rbp, rsp
  sub rsp, 272
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-272], 0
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
  mov qword ptr [rbp-152], 0
  mov qword ptr [rbp-112], 0
  mov qword ptr [rbp-80], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L571:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 1
  jne .L572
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
  mov rax, [rdx]
  mov qword ptr [rbp-72], rax
  mov rdx, [rbp-64]
  mov rax, [rdx+8]
  mov rax, [rbp-72]
  mov qword ptr [rbp-88], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-96], rax
  cmp qword ptr [rbp-96], 0
  jne .L574
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-16], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], rax
  jmp .L571
  .L574:
  cmp qword ptr [rbp-96], 1
  jne .L576
  .L574x:
  mov rdx, [rbp-88]
  mov rax, [rdx+8]
  mov qword ptr [rbp-104], rax
  mov rdx, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov rax, [rdx+16]
  mov rax, [rbp-104]
  mov qword ptr [rbp-120], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-128], rax
  cmp qword ptr [rbp-128], 3
  jne .L578
  mov rdx, [rbp-120]
  mov rax, [rdx+8]
  mov qword ptr [rbp-136], rax
  mov rdx, [rbp-120]
  mov rax, [rdx+16]
  mov qword ptr [rbp-144], rax
  mov rdx, [rbp-120]
  mov qword ptr [rbp-120], 0
  mov rax, [rdx+24]
  mov rdi, [rbp-136]
  mov rsi, [rbp-24]
  call rt_str_eq
  test rax, rax
  je .L580
  mov rdi, [rbp-144]
  mov qword ptr [rbp-144], 0
  call vuna_Base_x46_Data_x46_List_x46_length
  mov qword ptr [rbp-160], rax
  mov rdi, rax
  mov rsp, rbp
  pop rbp
  jmp rt_nat_to_int
  .L580:
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-16], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], rax
  jmp .L571
  .L578:
  cmp qword ptr [rbp-128], 4
  jne .L582
  .L578x:
  mov rdx, [rbp-120]
  mov rax, [rdx+8]
  mov qword ptr [rbp-168], rax
  mov rdx, [rbp-120]
  mov qword ptr [rbp-120], 0
  mov rax, [rdx+16]
  mov rdi, [rbp-24]
  mov rsi, [rip + rt_caf_Vunac_x46_Base_x46_Intrinsics_x46_natZeroCtor]
  call rt_str_eq
  test rax, rax
  je .L584
  mov rax, [rbp-168]
  test rax, rax
  jne .L586
  mov rax, 0
  jmp .L587
  .L586:
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-16], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], rax
  jmp .L571
  .L587:
  jmp .L585
  .L584:
  mov rdi, [rbp-24]
  mov rsi, [rip + rt_caf_Vunac_x46_Base_x46_Intrinsics_x46_natSuccCtor]
  call rt_str_eq
  test rax, rax
  je .L588
  mov rax, [rbp-168]
  test rax, rax
  jle .L590
  mov rax, 1
  jmp .L591
  .L590:
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-16], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], rax
  jmp .L571
  .L591:
  jmp .L589
  .L588:
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-16], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], rax
  jmp .L571
  .L589:
  .L585:
  jmp .L583
  .L582:
  cmp qword ptr [rbp-128], 0
  jne .L592
  .L582x:
  mov rdx, [rbp-120]
  mov rax, [rdx+8]
  mov rdx, [rbp-120]
  mov qword ptr [rbp-120], 0
  mov rax, [rdx+16]
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-16], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], rax
  jmp .L571
  .L592:
  cmp qword ptr [rbp-128], 2
  jne .L594
  .L592x:
  mov rdx, [rbp-120]
  mov qword ptr [rbp-120], 0
  mov rax, [rdx+8]
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-16], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], rax
  jmp .L571
  .L594:
  cmp qword ptr [rbp-128], 1
  jne .L596
  .L594x:
  mov rdx, [rbp-120]
  mov rax, [rdx+8]
  mov rdx, [rbp-120]
  mov rax, [rdx+16]
  mov rdx, [rbp-120]
  mov qword ptr [rbp-120], 0
  mov rax, [rdx+24]
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-16], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], rax
  jmp .L571
  .L596:
  cmp qword ptr [rbp-128], 5
  jne .L598
  .L596x:
  mov rdx, [rbp-120]
  mov rax, [rdx+8]
  mov rdx, [rbp-120]
  mov qword ptr [rbp-120], 0
  mov rax, [rdx+16]
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-16], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], rax
  jmp .L571
  .L598:
  cmp qword ptr [rbp-128], 6
  jne .L600
  .L598x:
  mov rdx, [rbp-120]
  mov rax, [rdx+8]
  mov rdx, [rbp-120]
  mov rax, [rdx+16]
  mov rdx, [rbp-120]
  mov qword ptr [rbp-120], 0
  mov rax, [rdx+24]
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-16], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], rax
  jmp .L571
  .L600:
  call rt_trap_impossible
  .L601:
  .L599:
  .L597:
  .L595:
  .L593:
  .L583:
  .L579:
  jmp .L577
  .L576:
  call rt_trap_impossible
  .L577:
  .L575:
  jmp .L573
  .L572:
  cmp qword ptr [rbp-40], 0
  jne .L602
  .L572x:
  mov rax, 0
  jmp .L603
  .L602:
  call rt_trap_impossible
  .L603:
  .L573:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Elab_x46_Match_x46_subNamesForGoGo
vuna_Vunac_x46_Elab_x46_Match_x46_subNamesForGoGo:
  push rbx
  push r12
  push rbp
  mov rbp, rsp
  sub rsp, 112
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-112], 0
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-16], rdi
  mov rbx, rsi
  mov r12, rdx
  mov qword ptr [rbp-40], rcx
  .L604:
  jmp .L606
  .L605:
  mov rax, [rbp-16]
  mov qword ptr [rbp-48], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-56], rax
  mov qword ptr [rbp-64], r12
  lea rax, [rip + .Llit_5]
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov rsi, rax
  mov rdi, [rbp-72]
  mov qword ptr [rbp-72], 0
  call rt_str_concat
  mov qword ptr [rbp-72], rax
  lea rax, [rip + .Llit_6]
  mov rsi, rax
  mov rdi, [rbp-72]
  mov qword ptr [rbp-72], 0
  call rt_str_concat
  mov qword ptr [rbp-72], rax
  mov rax, r12
  sub rax, rbx
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-80], rax
  mov rdi, rax
  call rt_str_from_int
  mov rsi, rax
  mov rdi, [rbp-72]
  mov qword ptr [rbp-72], 0
  call rt_str_concat
  mov qword ptr [rbp-72], rax
  mov qword ptr [rbp-88], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-96], rax
  call rt_alloc32
  mov qword ptr [rbp-104], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-88]
  mov rdx, [rbp-104]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-96]
  mov rdx, [rbp-104]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-40], rdx
  mov rax, [rbp-48]
  mov qword ptr [rbp-16], rax
  mov rbx, [rbp-56]
  mov rax, r12
  mov r12, rax
  .L606:
  test rbx, rbx
  jg .L605
  .L606x:
  mov rdi, [rbp-40]
  mov rsp, rbp
  pop rbp
  pop r12
  pop rbx
  jmp vuna_Base_x46_Data_x46_List_x46_reverse
.globl vuna_Vunac_x46_Elab_x46_Match_x46_subNamesForGo
vuna_Vunac_x46_Elab_x46_Match_x46_subNamesForGo:
  push rbp
  mov rbp, rsp
  sub rsp, 80
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  mov qword ptr [rbp-40], rcx
  .L607:
  mov rax, [rbp-16]
  mov qword ptr [rbp-48], rax
  mov rax, [rbp-32]
  mov r11, [rbp-24]
  sub rax, r11
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-56], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-64], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-72], rax
  mov rdi, [rbp-48]
  mov rsi, [rbp-56]
  mov rdx, [rbp-64]
  mov rcx, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vunac_x46_Elab_x46_Match_x46_subNamesForGoGo
.globl vuna_Vunac_x46_Elab_x46_Match_x46_subNamesFor
vuna_Vunac_x46_Elab_x46_Match_x46_subNamesFor:
  push rbp
  mov rbp, rsp
  sub rsp, 64
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .p2align 4
  .L608:
  mov rax, [rbp-16]
  mov qword ptr [rbp-32], rax
  mov rax, 0
  mov qword ptr [rbp-40], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-48], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-56], rax
  mov rdi, [rbp-32]
  mov rsi, [rbp-40]
  mov rdx, [rbp-48]
  mov rcx, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vunac_x46_Elab_x46_Match_x46_subNamesForGo
.globl vuna_Vunac_x46_Elab_x46_Match_x46_addNameDistinct
vuna_Vunac_x46_Elab_x46_Match_x46_addNameDistinct:
  push rbp
  mov rbp, rsp
  sub rsp, 128
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L609:
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 1
  jne .L610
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
  je .L612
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
  jmp .L613
  .L612:
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-88], rax
  mov rdi, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov rsi, [rbp-56]
  mov qword ptr [rbp-56], 0
  call vuna_Vunac_x46_Elab_x46_Match_x46_addNameDistinct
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
  .L613:
  jmp .L611
  .L610:
  cmp qword ptr [rbp-40], 0
  jne .L614
  .L610x:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-112], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-120], rax
  call rt_alloc32
  mov qword ptr [rbp-128], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-112]
  mov qword ptr [rbp-112], 0
  mov rdx, [rbp-128]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-120]
  mov qword ptr [rbp-120], 0
  mov rdx, [rbp-128]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-128], 0
  jmp .L615
  .L614:
  call rt_trap_impossible
  .L615:
  .L611:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Elab_x46_Match_x46_column0Heads
vuna_Vunac_x46_Elab_x46_Match_x46_column0Heads:
  push rbp
  mov rbp, rsp
  sub rsp, 160
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-144], 0
  mov qword ptr [rbp-136], 0
  mov qword ptr [rbp-104], 0
  mov qword ptr [rbp-72], 0
  mov qword ptr [rbp-16], rdi
  .L616:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-32], rax
  cmp qword ptr [rbp-32], 1
  jne .L617
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov qword ptr [rbp-40], rax
  mov rdx, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-48], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-56], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-64], rax
  mov rdx, [rbp-56]
  mov rax, [rdx+8]
  mov rax, [rbp-64]
  mov qword ptr [rbp-80], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-88], rax
  cmp qword ptr [rbp-88], 1
  jne .L619
  mov rdx, [rbp-80]
  mov rax, [rdx+8]
  mov qword ptr [rbp-96], rax
  mov rdx, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov rax, [rdx+16]
  mov rdi, [rbp-96]
  call vuna_Vunac_x46_Elab_x46_Match_x46_stripAsPat
  mov qword ptr [rbp-112], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-120], rax
  cmp qword ptr [rbp-120], 3
  jne .L621
  mov rdx, [rbp-112]
  mov rax, [rdx+8]
  mov qword ptr [rbp-128], rax
  mov rdx, [rbp-112]
  mov rax, [rdx+16]
  mov rdx, [rbp-112]
  mov qword ptr [rbp-112], 0
  mov rax, [rdx+24]
  mov rax, [rbp-128]
  mov qword ptr [rbp-128], 0
  mov qword ptr [rbp-152], rax
  mov rdi, [rbp-48]
  mov qword ptr [rbp-48], 0
  call vuna_Vunac_x46_Elab_x46_Match_x46_column0Heads
  mov qword ptr [rbp-160], rax
  mov rdi, [rbp-152]
  mov qword ptr [rbp-152], 0
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vunac_x46_Elab_x46_Match_x46_addNameDistinct
  .L621:
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-16], rax
  jmp .L616
  .L619:
  cmp qword ptr [rbp-88], 0
  jne .L623
  .L619x:
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-16], rax
  jmp .L616
  .L623:
  call rt_trap_impossible
  .L624:
  .L620:
  jmp .L618
  .L617:
  cmp qword ptr [rbp-32], 0
  jne .L625
  .L617x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L626
  .L625:
  call rt_trap_impossible
  .L626:
  .L618:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Elab_x46_Match_x46_needsReachOracle
vuna_Vunac_x46_Elab_x46_Match_x46_needsReachOracle:
  push rbp
  mov rbp, rsp
  sub rsp, 48
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L627:
  mov rax, [rbp-16]
  mov qword ptr [rbp-32], rax
  mov rdi, [rbp-24]
  call vuna_Vunac_x46_Elab_x46_Match_x46_column0Heads
  mov qword ptr [rbp-40], rax
  mov rdi, [rbp-32]
  mov rsi, rax
  call vuna_Vunac_x46_Elab_x46_Match_x46_anyNeedsReachHead
  test rax, rax
  je .L628
  mov rdi, [rbp-24]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vunac_x46_Elab_x46_Match_x46_anyCatchAllHead
  .L628:
  mov rax, 0
  .L629:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Elab_x46_Match_x46_natPatHeads
vuna_Vunac_x46_Elab_x46_Match_x46_natPatHeads:
  push rbp
  mov rbp, rsp
  sub rsp, 144
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-128], 0
  mov qword ptr [rbp-104], 0
  mov qword ptr [rbp-72], 0
  mov qword ptr [rbp-16], rdi
  .L630:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-32], rax
  cmp qword ptr [rbp-32], 1
  jne .L631
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov qword ptr [rbp-40], rax
  mov rdx, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-48], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-56], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-64], rax
  mov rdx, [rbp-56]
  mov rax, [rdx+8]
  mov rax, [rbp-64]
  mov qword ptr [rbp-80], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-88], rax
  cmp qword ptr [rbp-88], 0
  jne .L633
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-16], rax
  jmp .L630
  .L633:
  cmp qword ptr [rbp-88], 1
  jne .L635
  .L633x:
  mov rdx, [rbp-80]
  mov rax, [rdx+8]
  mov qword ptr [rbp-96], rax
  mov rdx, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov rax, [rdx+16]
  mov rdi, [rbp-96]
  call vuna_Vunac_x46_Elab_x46_Match_x46_natPatHeadName
  mov qword ptr [rbp-112], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-120], rax
  cmp qword ptr [rbp-120], 1
  jne .L637
  mov rdx, [rbp-112]
  mov qword ptr [rbp-112], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-136], rax
  mov rdi, [rbp-48]
  mov qword ptr [rbp-48], 0
  call vuna_Vunac_x46_Elab_x46_Match_x46_natPatHeads
  mov qword ptr [rbp-144], rax
  mov rdi, [rbp-136]
  mov qword ptr [rbp-136], 0
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vunac_x46_Elab_x46_Match_x46_addNameDistinct
  .L637:
  cmp qword ptr [rbp-120], 0
  jne .L639
  .L637x:
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-16], rax
  jmp .L630
  .L639:
  call rt_trap_impossible
  .L640:
  .L638:
  jmp .L636
  .L635:
  call rt_trap_impossible
  .L636:
  .L634:
  jmp .L632
  .L631:
  cmp qword ptr [rbp-32], 0
  jne .L641
  .L631x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L642
  .L641:
  call rt_trap_impossible
  .L642:
  .L632:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Elab_x46_Match_x46_ctorHeads
vuna_Vunac_x46_Elab_x46_Match_x46_ctorHeads:
  push rbp
  mov rbp, rsp
  sub rsp, 160
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-144], 0
  mov qword ptr [rbp-136], 0
  mov qword ptr [rbp-104], 0
  mov qword ptr [rbp-72], 0
  mov qword ptr [rbp-16], rdi
  .L643:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-32], rax
  cmp qword ptr [rbp-32], 1
  jne .L644
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov qword ptr [rbp-40], rax
  mov rdx, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-48], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-56], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-64], rax
  mov rdx, [rbp-56]
  mov rax, [rdx+8]
  mov rax, [rbp-64]
  mov qword ptr [rbp-80], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-88], rax
  cmp qword ptr [rbp-88], 0
  jne .L646
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-16], rax
  jmp .L643
  .L646:
  cmp qword ptr [rbp-88], 1
  jne .L648
  .L646x:
  mov rdx, [rbp-80]
  mov rax, [rdx+8]
  mov qword ptr [rbp-96], rax
  mov rdx, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov rax, [rdx+16]
  mov rax, [rbp-96]
  mov qword ptr [rbp-112], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-120], rax
  cmp qword ptr [rbp-120], 3
  jne .L650
  mov rdx, [rbp-112]
  mov rax, [rdx+8]
  mov qword ptr [rbp-128], rax
  mov rdx, [rbp-112]
  mov rax, [rdx+16]
  mov rdx, [rbp-112]
  mov qword ptr [rbp-112], 0
  mov rax, [rdx+24]
  mov rax, [rbp-128]
  mov qword ptr [rbp-128], 0
  mov qword ptr [rbp-152], rax
  mov rdi, [rbp-48]
  mov qword ptr [rbp-48], 0
  call vuna_Vunac_x46_Elab_x46_Match_x46_ctorHeads
  mov qword ptr [rbp-160], rax
  mov rdi, [rbp-152]
  mov qword ptr [rbp-152], 0
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vunac_x46_Elab_x46_Match_x46_addNameDistinct
  .L650:
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-16], rax
  jmp .L643
  .L648:
  call rt_trap_impossible
  .L649:
  .L647:
  jmp .L645
  .L644:
  cmp qword ptr [rbp-32], 0
  jne .L652
  .L644x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L653
  .L652:
  call rt_trap_impossible
  .L653:
  .L645:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Elab_x46_Match_x46_matrixHeads
vuna_Vunac_x46_Elab_x46_Match_x46_matrixHeads:
  push rbp
  mov rbp, rsp
  sub rsp, 48
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L654:
  mov rdi, [rbp-16]
  call vuna_Vunac_x46_Elab_x46_Match_x46_ctorHeads
  mov qword ptr [rbp-24], rax
  mov rdi, [rip + rt_caf_Vunac_x46_Base_x46_Intrinsics_x46_natZeroCtor]
  mov rsi, rax
  call vuna_Base_x46_Data_x46_List_x46_memName
  test rax, rax
  je .L655
  mov rax, 1
  jmp .L656x
  .L655:
  mov rdi, [rip + rt_caf_Vunac_x46_Base_x46_Intrinsics_x46_natSuccCtor]
  mov rsi, [rbp-24]
  call vuna_Base_x46_Data_x46_List_x46_memName
  .L656:
  test rax, rax
  je .L657
  .L656x:
  mov rax, [rbp-24]
  mov qword ptr [rbp-32], rax
  mov rdi, [rbp-16]
  call vuna_Vunac_x46_Elab_x46_Match_x46_natPatHeads
  mov qword ptr [rbp-40], rax
  mov rdi, [rbp-32]
  mov rsi, rax
  call vuna_Base_x46_Data_x46_List_x46_append
  mov qword ptr [rbp-48], rax
  mov rdi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Base_x46_Data_x46_List_x46_nubNames
  .L657:
  mov rax, [rbp-24]
  .L658:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Elab_x46_Match_x46_clausesForCtor
vuna_Vunac_x46_Elab_x46_Match_x46_clausesForCtor:
  push rbp
  mov rbp, rsp
  sub rsp, 560
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-560], 0
  mov qword ptr [rbp-552], 0
  mov qword ptr [rbp-544], 0
  mov qword ptr [rbp-536], 0
  mov qword ptr [rbp-528], 0
  mov qword ptr [rbp-520], 0
  mov qword ptr [rbp-512], 0
  mov qword ptr [rbp-504], 0
  mov qword ptr [rbp-288], 0
  mov qword ptr [rbp-232], 0
  mov qword ptr [rbp-168], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  mov qword ptr [rbp-40], rcx
  .L659:
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-48], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-56], rax
  cmp qword ptr [rbp-56], 1
  jne .L660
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
  mov rax, [rbp-88]
  mov qword ptr [rbp-104], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-112], rax
  cmp qword ptr [rbp-112], 0
  jne .L662
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], rax
  mov rax, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov qword ptr [rbp-40], rax
  jmp .L659
  .L662:
  cmp qword ptr [rbp-112], 1
  jne .L664
  .L662x:
  mov rdx, [rbp-104]
  mov rax, [rdx+8]
  mov qword ptr [rbp-120], rax
  mov rdx, [rbp-104]
  mov qword ptr [rbp-104], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-128], rax
  mov rax, [rbp-120]
  mov qword ptr [rbp-136], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-144], rax
  cmp qword ptr [rbp-144], 3
  jne .L666
  mov rdx, [rbp-136]
  mov rax, [rdx+8]
  mov qword ptr [rbp-152], rax
  mov rdx, [rbp-136]
  mov rax, [rdx+16]
  mov qword ptr [rbp-160], rax
  mov rdx, [rbp-136]
  mov qword ptr [rbp-136], 0
  mov rax, [rdx+24]
  mov rdi, [rbp-152]
  mov rsi, [rbp-16]
  call rt_str_eq
  test rax, rax
  je .L668
  mov rdi, [rbp-160]
  mov qword ptr [rbp-160], 0
  mov rsi, [rbp-128]
  mov qword ptr [rbp-128], 0
  call vuna_Base_x46_Data_x46_List_x46_append
  mov qword ptr [rbp-176], rax
  mov rax, [rbp-96]
  mov qword ptr [rbp-96], 0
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
  mov rdi, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov rsi, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rcx, [rbp-72]
  mov qword ptr [rbp-72], 0
  call vuna_Vunac_x46_Elab_x46_Match_x46_clausesForCtor
  mov qword ptr [rbp-208], rax
  call rt_alloc32
  mov qword ptr [rbp-216], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-200]
  mov qword ptr [rbp-200], 0
  mov rdx, [rbp-216]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-208]
  mov qword ptr [rbp-208], 0
  mov rdx, [rbp-216]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-216], 0
  jmp .L669
  .L668:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], rax
  mov rax, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov qword ptr [rbp-40], rax
  jmp .L659
  .L669:
  jmp .L667
  .L666:
  cmp qword ptr [rbp-144], 0
  jne .L670
  .L666x:
  mov rdx, [rbp-136]
  mov rax, [rdx+8]
  mov qword ptr [rbp-224], rax
  mov rdx, [rbp-136]
  mov qword ptr [rbp-136], 0
  mov rax, [rdx+16]
  mov rdi, [rbp-24]
  mov rsi, [rbp-128]
  mov qword ptr [rbp-128], 0
  call vuna_Base_x46_Data_x46_List_x46_append
  mov qword ptr [rbp-240], rax
  mov rdi, [rbp-224]
  mov qword ptr [rbp-224], 0
  mov rsi, [rbp-32]
  mov rdx, [rbp-96]
  mov qword ptr [rbp-96], 0
  call vuna_Vunac_x46_Elab_x46_Match_x46_renameExpr
  mov qword ptr [rbp-248], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-256], rax
  mov rax, [rbp-240]
  mov qword ptr [rbp-240], 0
  mov rdx, [rbp-256]
  mov qword ptr [rdx], rax
  mov rax, [rbp-248]
  mov qword ptr [rbp-248], 0
  mov rdx, [rbp-256]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-256], 0
  mov qword ptr [rbp-264], rax
  mov rdi, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov rsi, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rcx, [rbp-72]
  mov qword ptr [rbp-72], 0
  call vuna_Vunac_x46_Elab_x46_Match_x46_clausesForCtor
  mov qword ptr [rbp-272], rax
  call rt_alloc32
  mov qword ptr [rbp-280], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-264]
  mov qword ptr [rbp-264], 0
  mov rdx, [rbp-280]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-272]
  mov qword ptr [rbp-272], 0
  mov rdx, [rbp-280]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-280], 0
  jmp .L671
  .L670:
  cmp qword ptr [rbp-144], 2
  jne .L672
  .L670x:
  mov rdx, [rbp-136]
  mov qword ptr [rbp-136], 0
  mov rax, [rdx+8]
  mov rdi, [rbp-24]
  mov rsi, [rbp-128]
  mov qword ptr [rbp-128], 0
  call vuna_Base_x46_Data_x46_List_x46_append
  mov qword ptr [rbp-296], rax
  mov rax, [rbp-96]
  mov qword ptr [rbp-96], 0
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
  mov rdi, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov rsi, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rcx, [rbp-72]
  mov qword ptr [rbp-72], 0
  call vuna_Vunac_x46_Elab_x46_Match_x46_clausesForCtor
  mov qword ptr [rbp-328], rax
  call rt_alloc32
  mov qword ptr [rbp-336], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-320]
  mov qword ptr [rbp-320], 0
  mov rdx, [rbp-336]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-328]
  mov qword ptr [rbp-328], 0
  mov rdx, [rbp-336]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-336], 0
  jmp .L673
  .L672:
  cmp qword ptr [rbp-144], 4
  jne .L674
  .L672x:
  mov rdx, [rbp-136]
  mov rax, [rdx+8]
  mov qword ptr [rbp-344], rax
  mov rdx, [rbp-136]
  mov qword ptr [rbp-136], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-352], rax
  mov rdi, [rbp-16]
  mov rsi, [rip + rt_caf_Vunac_x46_Base_x46_Intrinsics_x46_natZeroCtor]
  call rt_str_eq
  test rax, rax
  je .L676
  mov rax, [rbp-344]
  test rax, rax
  jne .L678
  mov rax, [rbp-128]
  mov qword ptr [rbp-128], 0
  mov qword ptr [rbp-360], rax
  mov rax, [rbp-96]
  mov qword ptr [rbp-96], 0
  mov qword ptr [rbp-368], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-376], rax
  mov rax, [rbp-360]
  mov qword ptr [rbp-360], 0
  mov rdx, [rbp-376]
  mov qword ptr [rdx], rax
  mov rax, [rbp-368]
  mov qword ptr [rbp-368], 0
  mov rdx, [rbp-376]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-376], 0
  mov qword ptr [rbp-384], rax
  mov rdi, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov rsi, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rcx, [rbp-72]
  mov qword ptr [rbp-72], 0
  call vuna_Vunac_x46_Elab_x46_Match_x46_clausesForCtor
  mov qword ptr [rbp-392], rax
  call rt_alloc32
  mov qword ptr [rbp-400], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-384]
  mov qword ptr [rbp-384], 0
  mov rdx, [rbp-400]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-392]
  mov qword ptr [rbp-392], 0
  mov rdx, [rbp-400]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-400], 0
  jmp .L679
  .L678:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], rax
  mov rax, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov qword ptr [rbp-40], rax
  jmp .L659
  .L679:
  jmp .L677
  .L676:
  mov rdi, [rbp-16]
  mov rsi, [rip + rt_caf_Vunac_x46_Base_x46_Intrinsics_x46_natSuccCtor]
  call rt_str_eq
  test rax, rax
  je .L680
  mov rax, [rbp-344]
  test rax, rax
  jle .L682
  mov rax, [rbp-344]
  sub rax, 1
  mov qword ptr [rbp-408], rax
  mov rax, [rbp-352]
  mov qword ptr [rbp-352], 0
  mov qword ptr [rbp-416], rax
  call rt_alloc32
  mov qword ptr [rbp-424], rax
  mov rdx, rax
  mov qword ptr [rdx], 4
  mov rax, [rbp-408]
  mov rdx, [rbp-424]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-416]
  mov qword ptr [rbp-416], 0
  mov rdx, [rbp-424]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-424], 0
  mov qword ptr [rbp-432], rax
  mov rax, [rbp-128]
  mov qword ptr [rbp-128], 0
  mov qword ptr [rbp-440], rax
  call rt_alloc32
  mov qword ptr [rbp-448], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-432]
  mov qword ptr [rbp-432], 0
  mov rdx, [rbp-448]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-440]
  mov qword ptr [rbp-440], 0
  mov rdx, [rbp-448]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-448], 0
  mov qword ptr [rbp-456], rax
  mov rax, [rbp-96]
  mov qword ptr [rbp-96], 0
  mov qword ptr [rbp-464], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-472], rax
  mov rax, [rbp-456]
  mov qword ptr [rbp-456], 0
  mov rdx, [rbp-472]
  mov qword ptr [rdx], rax
  mov rax, [rbp-464]
  mov qword ptr [rbp-464], 0
  mov rdx, [rbp-472]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-472], 0
  mov qword ptr [rbp-480], rax
  mov rdi, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov rsi, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rcx, [rbp-72]
  mov qword ptr [rbp-72], 0
  call vuna_Vunac_x46_Elab_x46_Match_x46_clausesForCtor
  mov qword ptr [rbp-488], rax
  call rt_alloc32
  mov qword ptr [rbp-496], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-480]
  mov qword ptr [rbp-480], 0
  mov rdx, [rbp-496]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-488]
  mov qword ptr [rbp-488], 0
  mov rdx, [rbp-496]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-496], 0
  jmp .L683
  .L682:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], rax
  mov rax, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov qword ptr [rbp-40], rax
  jmp .L659
  .L683:
  jmp .L681
  .L680:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], rax
  mov rax, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov qword ptr [rbp-40], rax
  jmp .L659
  .L681:
  .L677:
  jmp .L675
  .L674:
  cmp qword ptr [rbp-144], 5
  jne .L684
  .L674x:
  mov rdx, [rbp-136]
  mov rax, [rdx+8]
  mov rdx, [rbp-136]
  mov qword ptr [rbp-136], 0
  mov rax, [rdx+16]
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], rax
  mov rax, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov qword ptr [rbp-40], rax
  jmp .L659
  .L684:
  cmp qword ptr [rbp-144], 6
  jne .L686
  .L684x:
  mov rdx, [rbp-136]
  mov rax, [rdx+8]
  mov rdx, [rbp-136]
  mov rax, [rdx+16]
  mov rdx, [rbp-136]
  mov qword ptr [rbp-136], 0
  mov rax, [rdx+24]
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], rax
  mov rax, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov qword ptr [rbp-40], rax
  jmp .L659
  .L686:
  cmp qword ptr [rbp-144], 1
  jne .L688
  .L686x:
  mov rdx, [rbp-136]
  mov rax, [rdx+8]
  mov rdx, [rbp-136]
  mov rax, [rdx+16]
  mov rdx, [rbp-136]
  mov qword ptr [rbp-136], 0
  mov rax, [rdx+24]
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], rax
  mov rax, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov qword ptr [rbp-40], rax
  jmp .L659
  .L688:
  call rt_trap_impossible
  .L689:
  .L687:
  .L685:
  .L675:
  .L673:
  .L671:
  .L667:
  jmp .L665
  .L664:
  call rt_trap_impossible
  .L665:
  .L663:
  jmp .L661
  .L660:
  cmp qword ptr [rbp-56], 0
  jne .L690
  .L660x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L691
  .L690:
  call rt_trap_impossible
  .L691:
  .L661:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Elab_x46_Match_x46_filterFallback
vuna_Vunac_x46_Elab_x46_Match_x46_filterFallback:
  push rbp
  mov rbp, rsp
  sub rsp, 128
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-104], 0
  mov qword ptr [rbp-72], 0
  mov qword ptr [rbp-16], rdi
  .L692:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-32], rax
  cmp qword ptr [rbp-32], 1
  jne .L693
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov qword ptr [rbp-40], rax
  mov rdx, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-48], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-56], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-64], rax
  mov rdx, [rbp-56]
  mov rax, [rdx+8]
  mov rax, [rbp-64]
  mov qword ptr [rbp-80], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-88], rax
  cmp qword ptr [rbp-88], 0
  jne .L695
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-16], rax
  jmp .L692
  .L695:
  cmp qword ptr [rbp-88], 1
  jne .L697
  .L695x:
  mov rdx, [rbp-80]
  mov rax, [rdx+8]
  mov qword ptr [rbp-96], rax
  mov rdx, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov rax, [rdx+16]
  mov rdi, [rbp-96]
  call vuna_Vunac_x46_Elab_x46_Match_x46_isVarPatD
  test rax, rax
  je .L699
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-112], rax
  mov rdi, [rbp-48]
  mov qword ptr [rbp-48], 0
  call vuna_Vunac_x46_Elab_x46_Match_x46_filterFallback
  mov qword ptr [rbp-120], rax
  call rt_alloc32
  mov qword ptr [rbp-128], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-112]
  mov qword ptr [rbp-112], 0
  mov rdx, [rbp-128]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-120]
  mov qword ptr [rbp-120], 0
  mov rdx, [rbp-128]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-128], 0
  jmp .L700
  .L699:
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-16], rax
  jmp .L692
  .L700:
  jmp .L698
  .L697:
  call rt_trap_impossible
  .L698:
  .L696:
  jmp .L694
  .L693:
  cmp qword ptr [rbp-32], 0
  jne .L701
  .L693x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L702
  .L701:
  call rt_trap_impossible
  .L702:
  .L694:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Elab_x46_Match_x46_prepFallbacks
vuna_Vunac_x46_Elab_x46_Match_x46_prepFallbacks:
  push rbp
  mov rbp, rsp
  sub rsp, 48
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .p2align 4
  .L703:
  mov rax, 0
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
  jmp vuna_Vunac_x46_Elab_x46_Match_x46_prepColumn
.globl vuna_Vunac_x46_Elab_x46_Match_x46_litAltExpr
vuna_Vunac_x46_Elab_x46_Match_x46_litAltExpr:
  push rbp
  mov rbp, rsp
  sub rsp, 64
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  mov qword ptr [rbp-40], rcx
  mov qword ptr [rbp-48], r8
  mov qword ptr [rbp-56], r9
  .L704:
  mov rax, [rbp-56]
  test rax, rax
  jg .L705
  lea rax, [rip + .Llit_7]
  mov qword ptr [rbp-64], rax
  mov rdi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vunac_x46_Base_x46_Diagnostic_x46_icFuel
  .L705:
  mov rdi, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov rsi, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rcx, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov r8, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov r9, [rbp-56]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vunac_x46_Elab_x46_Match_x46_litAltExprGo
.globl vuna_Vunac_x46_Elab_x46_Match_x46_litAltExprGo_lam723
vuna_Vunac_x46_Elab_x46_Match_x46_litAltExprGo_lam723:
  push rbp
  mov rbp, rsp
  sub rsp, 384
  mov qword ptr [rbp-8], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov rax, [rdi+24]
  mov qword ptr [rbp-24], rax
  mov rax, [rdi+32]
  mov qword ptr [rbp-32], rax
  mov qword ptr [rbp-40], rsi
  lea rax, [rip + .Llit_8]
  mov qword ptr [rbp-48], rax
  lea rax, [rip + .Llit_1]
  mov qword ptr [rbp-56], rax
  mov rax, 0
  mov qword ptr [rbp-64], rax
  mov rax, 0
  mov qword ptr [rbp-72], rax
  mov rax, 0
  mov qword ptr [rbp-80], rax
  mov rax, 0
  mov qword ptr [rbp-88], rax
  mov rax, 0
  mov qword ptr [rbp-96], rax
  mov rax, 0
  mov qword ptr [rbp-104], rax
  mov rdi, 56
  call rt_alloc_fast
  mov qword ptr [rbp-112], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov rdx, [rbp-112]
  mov qword ptr [rdx], rax
  mov rax, [rbp-64]
  mov rdx, [rbp-112]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-72]
  mov rdx, [rbp-112]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-80]
  mov rdx, [rbp-112]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-88]
  mov rdx, [rbp-112]
  mov qword ptr [rdx+32], rax
  mov rax, [rbp-96]
  mov rdx, [rbp-112]
  mov qword ptr [rdx+40], rax
  mov rax, [rbp-104]
  mov rdx, [rbp-112]
  mov qword ptr [rdx+48], rax
  mov rax, rdx
  mov qword ptr [rbp-112], 0
  mov qword ptr [rbp-120], rax
  mov rdi, rax
  mov qword ptr [rbp-120], 0
  call vuna_Vunac_x46_Frontend_x46_Ast_x46_detachedNodeRef
  mov qword ptr [rbp-128], rax
  call rt_alloc32
  mov qword ptr [rbp-136], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rdx, [rbp-136]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-128]
  mov qword ptr [rbp-128], 0
  mov rdx, [rbp-136]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-136], 0
  mov qword ptr [rbp-144], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-152], rax
  lea rax, [rip + .Llit_1]
  mov qword ptr [rbp-160], rax
  mov rax, 0
  mov qword ptr [rbp-168], rax
  mov rax, 0
  mov qword ptr [rbp-176], rax
  mov rax, 0
  mov qword ptr [rbp-184], rax
  mov rax, 0
  mov qword ptr [rbp-192], rax
  mov rax, 0
  mov qword ptr [rbp-200], rax
  mov rax, 0
  mov qword ptr [rbp-208], rax
  mov rdi, 56
  call rt_alloc_fast
  mov qword ptr [rbp-216], rax
  mov rax, [rbp-160]
  mov qword ptr [rbp-160], 0
  mov rdx, [rbp-216]
  mov qword ptr [rdx], rax
  mov rax, [rbp-168]
  mov rdx, [rbp-216]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-176]
  mov rdx, [rbp-216]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-184]
  mov rdx, [rbp-216]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-192]
  mov rdx, [rbp-216]
  mov qword ptr [rdx+32], rax
  mov rax, [rbp-200]
  mov rdx, [rbp-216]
  mov qword ptr [rdx+40], rax
  mov rax, [rbp-208]
  mov rdx, [rbp-216]
  mov qword ptr [rdx+48], rax
  mov rax, rdx
  mov qword ptr [rbp-216], 0
  mov qword ptr [rbp-224], rax
  mov rdi, rax
  mov qword ptr [rbp-224], 0
  call vuna_Vunac_x46_Frontend_x46_Ast_x46_detachedNodeRef
  mov qword ptr [rbp-232], rax
  call rt_alloc32
  mov qword ptr [rbp-240], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-152]
  mov qword ptr [rbp-152], 0
  mov rdx, [rbp-240]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-232]
  mov qword ptr [rbp-232], 0
  mov rdx, [rbp-240]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-240], 0
  mov qword ptr [rbp-248], rax
  mov rdi, [rbp-24]
  call vuna_Vunac_x46_Elab_x46_Match_x46_litPatExpr
  mov qword ptr [rbp-256], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-264], rax
  call rt_alloc32
  mov qword ptr [rbp-272], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-256]
  mov qword ptr [rbp-256], 0
  mov rdx, [rbp-272]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-264]
  mov qword ptr [rbp-264], 0
  mov rdx, [rbp-272]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-272], 0
  mov qword ptr [rbp-280], rax
  call rt_alloc32
  mov qword ptr [rbp-288], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-248]
  mov qword ptr [rbp-248], 0
  mov rdx, [rbp-288]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-280]
  mov qword ptr [rbp-280], 0
  mov rdx, [rbp-288]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-288], 0
  mov qword ptr [rbp-296], rax
  mov rdi, [rbp-24]
  call vuna_Vunac_x46_Frontend_x46_Ast_x46_patSpan
  mov qword ptr [rbp-304], rax
  mov rdi, rax
  mov qword ptr [rbp-304], 0
  call vuna_Vunac_x46_Frontend_x46_Ast_x46_detachedNodeRef
  mov qword ptr [rbp-312], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-320], rax
  mov rdx, rax
  mov qword ptr [rdx], 4
  mov rax, [rbp-144]
  mov qword ptr [rbp-144], 0
  mov rdx, [rbp-320]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-296]
  mov qword ptr [rbp-296], 0
  mov rdx, [rbp-320]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-312]
  mov qword ptr [rbp-312], 0
  mov rdx, [rbp-320]
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  mov qword ptr [rbp-320], 0
  mov qword ptr [rbp-328], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-336], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-344], rax
  mov rdi, [rbp-24]
  mov qword ptr [rbp-24], 0
  call vuna_Vunac_x46_Frontend_x46_Ast_x46_patSpan
  mov qword ptr [rbp-352], rax
  mov rdi, rax
  mov qword ptr [rbp-352], 0
  call vuna_Vunac_x46_Frontend_x46_Ast_x46_detachedNodeRef
  mov qword ptr [rbp-360], rax
  mov rdi, 40
  call rt_alloc_fast
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-368], rax
  mov rdx, rax
  mov qword ptr [rdx], 8
  mov rax, [rbp-328]
  mov qword ptr [rbp-328], 0
  mov rdx, [rbp-368]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-336]
  mov qword ptr [rbp-336], 0
  mov rdx, [rbp-368]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-344]
  mov qword ptr [rbp-344], 0
  mov rdx, [rbp-368]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-360]
  mov qword ptr [rbp-360], 0
  mov rdx, [rbp-368]
  mov qword ptr [rdx+32], rax
  mov rax, rdx
  mov qword ptr [rbp-368], 0
  mov qword ptr [rbp-376], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-384], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-376]
  mov qword ptr [rbp-376], 0
  mov rdx, [rbp-384]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Elab_x46_Match_x46_litAltExprGo_lam722
vuna_Vunac_x46_Elab_x46_Match_x46_litAltExprGo_lam722:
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
  mov rax, [rdi+40]
  mov qword ptr [rbp-40], rax
  mov rax, [rdi+48]
  mov qword ptr [rbp-48], rax
  mov rax, [rdi+56]
  mov qword ptr [rbp-56], rax
  mov rax, [rdi+64]
  mov qword ptr [rbp-64], rax
  mov qword ptr [rbp-72], rsi
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-80], rax
  mov rdi, [rbp-64]
  mov rsi, [rbp-32]
  mov rdx, [rbp-24]
  mov qword ptr [rbp-24], 0
  call vuna_Vunac_x46_Elab_x46_Match_x46_litBranchClauses
  mov qword ptr [rbp-88], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-96], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-104], rax
  mov rax, [rbp-56]
  sub rax, 1
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-112], rax
  mov rdi, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov rsi, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov rdx, [rbp-96]
  mov qword ptr [rbp-96], 0
  mov rcx, [rbp-104]
  mov qword ptr [rbp-104], 0
  mov r8, rax
  call vuna_Vunac_x46_Elab_x46_Match_x46_buildColumnExpr
  mov qword ptr [rbp-120], rax
  mov rdi, 40
  call rt_alloc_fast
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-128], rax
  lea rax, [rip + vuna_Vunac_x46_Elab_x46_Match_x46_litAltExprGo_lam723]
  mov rdx, [rbp-128]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-128]
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rdx, [rbp-128]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov rdx, [rbp-128]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov rdx, [rbp-128]
  mov qword ptr [rdx+32], rax
  mov rax, rdx
  mov qword ptr [rbp-128], 0
  mov qword ptr [rbp-136], rax
  mov rdi, [rbp-120]
  mov qword ptr [rbp-120], 0
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vunac_x46_Base_x46_Check_x46_bind
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Elab_x46_Match_x46_litAltExprGo_lam727
vuna_Vunac_x46_Elab_x46_Match_x46_litAltExprGo_lam727:
  push rbp
  mov rbp, rsp
  sub rsp, 384
  mov qword ptr [rbp-8], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov rax, [rdi+24]
  mov qword ptr [rbp-24], rax
  mov rax, [rdi+32]
  mov qword ptr [rbp-32], rax
  mov qword ptr [rbp-40], rsi
  lea rax, [rip + .Llit_8]
  mov qword ptr [rbp-48], rax
  lea rax, [rip + .Llit_1]
  mov qword ptr [rbp-56], rax
  mov rax, 0
  mov qword ptr [rbp-64], rax
  mov rax, 0
  mov qword ptr [rbp-72], rax
  mov rax, 0
  mov qword ptr [rbp-80], rax
  mov rax, 0
  mov qword ptr [rbp-88], rax
  mov rax, 0
  mov qword ptr [rbp-96], rax
  mov rax, 0
  mov qword ptr [rbp-104], rax
  mov rdi, 56
  call rt_alloc_fast
  mov qword ptr [rbp-112], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov rdx, [rbp-112]
  mov qword ptr [rdx], rax
  mov rax, [rbp-64]
  mov rdx, [rbp-112]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-72]
  mov rdx, [rbp-112]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-80]
  mov rdx, [rbp-112]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-88]
  mov rdx, [rbp-112]
  mov qword ptr [rdx+32], rax
  mov rax, [rbp-96]
  mov rdx, [rbp-112]
  mov qword ptr [rdx+40], rax
  mov rax, [rbp-104]
  mov rdx, [rbp-112]
  mov qword ptr [rdx+48], rax
  mov rax, rdx
  mov qword ptr [rbp-112], 0
  mov qword ptr [rbp-120], rax
  mov rdi, rax
  mov qword ptr [rbp-120], 0
  call vuna_Vunac_x46_Frontend_x46_Ast_x46_detachedNodeRef
  mov qword ptr [rbp-128], rax
  call rt_alloc32
  mov qword ptr [rbp-136], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rdx, [rbp-136]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-128]
  mov qword ptr [rbp-128], 0
  mov rdx, [rbp-136]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-136], 0
  mov qword ptr [rbp-144], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-152], rax
  lea rax, [rip + .Llit_1]
  mov qword ptr [rbp-160], rax
  mov rax, 0
  mov qword ptr [rbp-168], rax
  mov rax, 0
  mov qword ptr [rbp-176], rax
  mov rax, 0
  mov qword ptr [rbp-184], rax
  mov rax, 0
  mov qword ptr [rbp-192], rax
  mov rax, 0
  mov qword ptr [rbp-200], rax
  mov rax, 0
  mov qword ptr [rbp-208], rax
  mov rdi, 56
  call rt_alloc_fast
  mov qword ptr [rbp-216], rax
  mov rax, [rbp-160]
  mov qword ptr [rbp-160], 0
  mov rdx, [rbp-216]
  mov qword ptr [rdx], rax
  mov rax, [rbp-168]
  mov rdx, [rbp-216]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-176]
  mov rdx, [rbp-216]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-184]
  mov rdx, [rbp-216]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-192]
  mov rdx, [rbp-216]
  mov qword ptr [rdx+32], rax
  mov rax, [rbp-200]
  mov rdx, [rbp-216]
  mov qword ptr [rdx+40], rax
  mov rax, [rbp-208]
  mov rdx, [rbp-216]
  mov qword ptr [rdx+48], rax
  mov rax, rdx
  mov qword ptr [rbp-216], 0
  mov qword ptr [rbp-224], rax
  mov rdi, rax
  mov qword ptr [rbp-224], 0
  call vuna_Vunac_x46_Frontend_x46_Ast_x46_detachedNodeRef
  mov qword ptr [rbp-232], rax
  call rt_alloc32
  mov qword ptr [rbp-240], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-152]
  mov qword ptr [rbp-152], 0
  mov rdx, [rbp-240]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-232]
  mov qword ptr [rbp-232], 0
  mov rdx, [rbp-240]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-240], 0
  mov qword ptr [rbp-248], rax
  mov rdi, [rbp-24]
  call vuna_Vunac_x46_Elab_x46_Match_x46_litPatExpr
  mov qword ptr [rbp-256], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-264], rax
  call rt_alloc32
  mov qword ptr [rbp-272], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-256]
  mov qword ptr [rbp-256], 0
  mov rdx, [rbp-272]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-264]
  mov qword ptr [rbp-264], 0
  mov rdx, [rbp-272]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-272], 0
  mov qword ptr [rbp-280], rax
  call rt_alloc32
  mov qword ptr [rbp-288], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-248]
  mov qword ptr [rbp-248], 0
  mov rdx, [rbp-288]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-280]
  mov qword ptr [rbp-280], 0
  mov rdx, [rbp-288]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-288], 0
  mov qword ptr [rbp-296], rax
  mov rdi, [rbp-24]
  call vuna_Vunac_x46_Frontend_x46_Ast_x46_patSpan
  mov qword ptr [rbp-304], rax
  mov rdi, rax
  mov qword ptr [rbp-304], 0
  call vuna_Vunac_x46_Frontend_x46_Ast_x46_detachedNodeRef
  mov qword ptr [rbp-312], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-320], rax
  mov rdx, rax
  mov qword ptr [rdx], 4
  mov rax, [rbp-144]
  mov qword ptr [rbp-144], 0
  mov rdx, [rbp-320]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-296]
  mov qword ptr [rbp-296], 0
  mov rdx, [rbp-320]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-312]
  mov qword ptr [rbp-312], 0
  mov rdx, [rbp-320]
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  mov qword ptr [rbp-320], 0
  mov qword ptr [rbp-328], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-336], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-344], rax
  mov rdi, [rbp-24]
  mov qword ptr [rbp-24], 0
  call vuna_Vunac_x46_Frontend_x46_Ast_x46_patSpan
  mov qword ptr [rbp-352], rax
  mov rdi, rax
  mov qword ptr [rbp-352], 0
  call vuna_Vunac_x46_Frontend_x46_Ast_x46_detachedNodeRef
  mov qword ptr [rbp-360], rax
  mov rdi, 40
  call rt_alloc_fast
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-368], rax
  mov rdx, rax
  mov qword ptr [rdx], 8
  mov rax, [rbp-328]
  mov qword ptr [rbp-328], 0
  mov rdx, [rbp-368]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-336]
  mov qword ptr [rbp-336], 0
  mov rdx, [rbp-368]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-344]
  mov qword ptr [rbp-344], 0
  mov rdx, [rbp-368]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-360]
  mov qword ptr [rbp-360], 0
  mov rdx, [rbp-368]
  mov qword ptr [rdx+32], rax
  mov rax, rdx
  mov qword ptr [rbp-368], 0
  mov qword ptr [rbp-376], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-384], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-376]
  mov qword ptr [rbp-376], 0
  mov rdx, [rbp-384]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Elab_x46_Match_x46_litAltExprGo_lam726
vuna_Vunac_x46_Elab_x46_Match_x46_litAltExprGo_lam726:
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
  mov rax, [rdi+40]
  mov qword ptr [rbp-40], rax
  mov rax, [rdi+48]
  mov qword ptr [rbp-48], rax
  mov rax, [rdi+56]
  mov qword ptr [rbp-56], rax
  mov rax, [rdi+64]
  mov qword ptr [rbp-64], rax
  mov qword ptr [rbp-72], rsi
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-80], rax
  mov rdi, [rbp-64]
  mov rsi, [rbp-32]
  mov rdx, [rbp-24]
  mov qword ptr [rbp-24], 0
  call vuna_Vunac_x46_Elab_x46_Match_x46_litBranchClauses
  mov qword ptr [rbp-88], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-96], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-104], rax
  mov rax, [rbp-56]
  sub rax, 1
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-112], rax
  mov rdi, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov rsi, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov rdx, [rbp-96]
  mov qword ptr [rbp-96], 0
  mov rcx, [rbp-104]
  mov qword ptr [rbp-104], 0
  mov r8, rax
  call vuna_Vunac_x46_Elab_x46_Match_x46_buildColumnExpr
  mov qword ptr [rbp-120], rax
  mov rdi, 40
  call rt_alloc_fast
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-128], rax
  lea rax, [rip + vuna_Vunac_x46_Elab_x46_Match_x46_litAltExprGo_lam727]
  mov rdx, [rbp-128]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-128]
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rdx, [rbp-128]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov rdx, [rbp-128]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov rdx, [rbp-128]
  mov qword ptr [rdx+32], rax
  mov rax, rdx
  mov qword ptr [rbp-128], 0
  mov qword ptr [rbp-136], rax
  mov rdi, [rbp-120]
  mov qword ptr [rbp-120], 0
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vunac_x46_Base_x46_Check_x46_bind
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Elab_x46_Match_x46_litAltExprGo_lam731
vuna_Vunac_x46_Elab_x46_Match_x46_litAltExprGo_lam731:
  push rbp
  mov rbp, rsp
  sub rsp, 384
  mov qword ptr [rbp-8], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov rax, [rdi+24]
  mov qword ptr [rbp-24], rax
  mov rax, [rdi+32]
  mov qword ptr [rbp-32], rax
  mov qword ptr [rbp-40], rsi
  lea rax, [rip + .Llit_8]
  mov qword ptr [rbp-48], rax
  lea rax, [rip + .Llit_1]
  mov qword ptr [rbp-56], rax
  mov rax, 0
  mov qword ptr [rbp-64], rax
  mov rax, 0
  mov qword ptr [rbp-72], rax
  mov rax, 0
  mov qword ptr [rbp-80], rax
  mov rax, 0
  mov qword ptr [rbp-88], rax
  mov rax, 0
  mov qword ptr [rbp-96], rax
  mov rax, 0
  mov qword ptr [rbp-104], rax
  mov rdi, 56
  call rt_alloc_fast
  mov qword ptr [rbp-112], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov rdx, [rbp-112]
  mov qword ptr [rdx], rax
  mov rax, [rbp-64]
  mov rdx, [rbp-112]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-72]
  mov rdx, [rbp-112]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-80]
  mov rdx, [rbp-112]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-88]
  mov rdx, [rbp-112]
  mov qword ptr [rdx+32], rax
  mov rax, [rbp-96]
  mov rdx, [rbp-112]
  mov qword ptr [rdx+40], rax
  mov rax, [rbp-104]
  mov rdx, [rbp-112]
  mov qword ptr [rdx+48], rax
  mov rax, rdx
  mov qword ptr [rbp-112], 0
  mov qword ptr [rbp-120], rax
  mov rdi, rax
  mov qword ptr [rbp-120], 0
  call vuna_Vunac_x46_Frontend_x46_Ast_x46_detachedNodeRef
  mov qword ptr [rbp-128], rax
  call rt_alloc32
  mov qword ptr [rbp-136], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rdx, [rbp-136]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-128]
  mov qword ptr [rbp-128], 0
  mov rdx, [rbp-136]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-136], 0
  mov qword ptr [rbp-144], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-152], rax
  lea rax, [rip + .Llit_1]
  mov qword ptr [rbp-160], rax
  mov rax, 0
  mov qword ptr [rbp-168], rax
  mov rax, 0
  mov qword ptr [rbp-176], rax
  mov rax, 0
  mov qword ptr [rbp-184], rax
  mov rax, 0
  mov qword ptr [rbp-192], rax
  mov rax, 0
  mov qword ptr [rbp-200], rax
  mov rax, 0
  mov qword ptr [rbp-208], rax
  mov rdi, 56
  call rt_alloc_fast
  mov qword ptr [rbp-216], rax
  mov rax, [rbp-160]
  mov qword ptr [rbp-160], 0
  mov rdx, [rbp-216]
  mov qword ptr [rdx], rax
  mov rax, [rbp-168]
  mov rdx, [rbp-216]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-176]
  mov rdx, [rbp-216]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-184]
  mov rdx, [rbp-216]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-192]
  mov rdx, [rbp-216]
  mov qword ptr [rdx+32], rax
  mov rax, [rbp-200]
  mov rdx, [rbp-216]
  mov qword ptr [rdx+40], rax
  mov rax, [rbp-208]
  mov rdx, [rbp-216]
  mov qword ptr [rdx+48], rax
  mov rax, rdx
  mov qword ptr [rbp-216], 0
  mov qword ptr [rbp-224], rax
  mov rdi, rax
  mov qword ptr [rbp-224], 0
  call vuna_Vunac_x46_Frontend_x46_Ast_x46_detachedNodeRef
  mov qword ptr [rbp-232], rax
  call rt_alloc32
  mov qword ptr [rbp-240], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-152]
  mov qword ptr [rbp-152], 0
  mov rdx, [rbp-240]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-232]
  mov qword ptr [rbp-232], 0
  mov rdx, [rbp-240]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-240], 0
  mov qword ptr [rbp-248], rax
  mov rdi, [rbp-24]
  call vuna_Vunac_x46_Elab_x46_Match_x46_litPatExpr
  mov qword ptr [rbp-256], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-264], rax
  call rt_alloc32
  mov qword ptr [rbp-272], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-256]
  mov qword ptr [rbp-256], 0
  mov rdx, [rbp-272]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-264]
  mov qword ptr [rbp-264], 0
  mov rdx, [rbp-272]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-272], 0
  mov qword ptr [rbp-280], rax
  call rt_alloc32
  mov qword ptr [rbp-288], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-248]
  mov qword ptr [rbp-248], 0
  mov rdx, [rbp-288]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-280]
  mov qword ptr [rbp-280], 0
  mov rdx, [rbp-288]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-288], 0
  mov qword ptr [rbp-296], rax
  mov rdi, [rbp-24]
  call vuna_Vunac_x46_Frontend_x46_Ast_x46_patSpan
  mov qword ptr [rbp-304], rax
  mov rdi, rax
  mov qword ptr [rbp-304], 0
  call vuna_Vunac_x46_Frontend_x46_Ast_x46_detachedNodeRef
  mov qword ptr [rbp-312], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-320], rax
  mov rdx, rax
  mov qword ptr [rdx], 4
  mov rax, [rbp-144]
  mov qword ptr [rbp-144], 0
  mov rdx, [rbp-320]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-296]
  mov qword ptr [rbp-296], 0
  mov rdx, [rbp-320]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-312]
  mov qword ptr [rbp-312], 0
  mov rdx, [rbp-320]
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  mov qword ptr [rbp-320], 0
  mov qword ptr [rbp-328], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-336], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-344], rax
  mov rdi, [rbp-24]
  mov qword ptr [rbp-24], 0
  call vuna_Vunac_x46_Frontend_x46_Ast_x46_patSpan
  mov qword ptr [rbp-352], rax
  mov rdi, rax
  mov qword ptr [rbp-352], 0
  call vuna_Vunac_x46_Frontend_x46_Ast_x46_detachedNodeRef
  mov qword ptr [rbp-360], rax
  mov rdi, 40
  call rt_alloc_fast
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-368], rax
  mov rdx, rax
  mov qword ptr [rdx], 8
  mov rax, [rbp-328]
  mov qword ptr [rbp-328], 0
  mov rdx, [rbp-368]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-336]
  mov qword ptr [rbp-336], 0
  mov rdx, [rbp-368]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-344]
  mov qword ptr [rbp-344], 0
  mov rdx, [rbp-368]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-360]
  mov qword ptr [rbp-360], 0
  mov rdx, [rbp-368]
  mov qword ptr [rdx+32], rax
  mov rax, rdx
  mov qword ptr [rbp-368], 0
  mov qword ptr [rbp-376], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-384], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-376]
  mov qword ptr [rbp-376], 0
  mov rdx, [rbp-384]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Elab_x46_Match_x46_litAltExprGo_lam730
vuna_Vunac_x46_Elab_x46_Match_x46_litAltExprGo_lam730:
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
  mov rax, [rdi+40]
  mov qword ptr [rbp-40], rax
  mov rax, [rdi+48]
  mov qword ptr [rbp-48], rax
  mov rax, [rdi+56]
  mov qword ptr [rbp-56], rax
  mov rax, [rdi+64]
  mov qword ptr [rbp-64], rax
  mov qword ptr [rbp-72], rsi
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-80], rax
  mov rdi, [rbp-64]
  mov rsi, [rbp-32]
  mov rdx, [rbp-24]
  mov qword ptr [rbp-24], 0
  call vuna_Vunac_x46_Elab_x46_Match_x46_litBranchClauses
  mov qword ptr [rbp-88], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-96], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-104], rax
  mov rax, [rbp-56]
  sub rax, 1
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-112], rax
  mov rdi, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov rsi, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov rdx, [rbp-96]
  mov qword ptr [rbp-96], 0
  mov rcx, [rbp-104]
  mov qword ptr [rbp-104], 0
  mov r8, rax
  call vuna_Vunac_x46_Elab_x46_Match_x46_buildColumnExpr
  mov qword ptr [rbp-120], rax
  mov rdi, 40
  call rt_alloc_fast
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-128], rax
  lea rax, [rip + vuna_Vunac_x46_Elab_x46_Match_x46_litAltExprGo_lam731]
  mov rdx, [rbp-128]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-128]
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rdx, [rbp-128]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov rdx, [rbp-128]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov rdx, [rbp-128]
  mov qword ptr [rdx+32], rax
  mov rax, rdx
  mov qword ptr [rbp-128], 0
  mov qword ptr [rbp-136], rax
  mov rdi, [rbp-120]
  mov qword ptr [rbp-120], 0
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vunac_x46_Base_x46_Check_x46_bind
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Elab_x46_Match_x46_litAltExprGo_lam735
vuna_Vunac_x46_Elab_x46_Match_x46_litAltExprGo_lam735:
  push rbp
  mov rbp, rsp
  sub rsp, 384
  mov qword ptr [rbp-8], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov rax, [rdi+24]
  mov qword ptr [rbp-24], rax
  mov rax, [rdi+32]
  mov qword ptr [rbp-32], rax
  mov qword ptr [rbp-40], rsi
  lea rax, [rip + .Llit_8]
  mov qword ptr [rbp-48], rax
  lea rax, [rip + .Llit_1]
  mov qword ptr [rbp-56], rax
  mov rax, 0
  mov qword ptr [rbp-64], rax
  mov rax, 0
  mov qword ptr [rbp-72], rax
  mov rax, 0
  mov qword ptr [rbp-80], rax
  mov rax, 0
  mov qword ptr [rbp-88], rax
  mov rax, 0
  mov qword ptr [rbp-96], rax
  mov rax, 0
  mov qword ptr [rbp-104], rax
  mov rdi, 56
  call rt_alloc_fast
  mov qword ptr [rbp-112], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov rdx, [rbp-112]
  mov qword ptr [rdx], rax
  mov rax, [rbp-64]
  mov rdx, [rbp-112]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-72]
  mov rdx, [rbp-112]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-80]
  mov rdx, [rbp-112]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-88]
  mov rdx, [rbp-112]
  mov qword ptr [rdx+32], rax
  mov rax, [rbp-96]
  mov rdx, [rbp-112]
  mov qword ptr [rdx+40], rax
  mov rax, [rbp-104]
  mov rdx, [rbp-112]
  mov qword ptr [rdx+48], rax
  mov rax, rdx
  mov qword ptr [rbp-112], 0
  mov qword ptr [rbp-120], rax
  mov rdi, rax
  mov qword ptr [rbp-120], 0
  call vuna_Vunac_x46_Frontend_x46_Ast_x46_detachedNodeRef
  mov qword ptr [rbp-128], rax
  call rt_alloc32
  mov qword ptr [rbp-136], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rdx, [rbp-136]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-128]
  mov qword ptr [rbp-128], 0
  mov rdx, [rbp-136]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-136], 0
  mov qword ptr [rbp-144], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-152], rax
  lea rax, [rip + .Llit_1]
  mov qword ptr [rbp-160], rax
  mov rax, 0
  mov qword ptr [rbp-168], rax
  mov rax, 0
  mov qword ptr [rbp-176], rax
  mov rax, 0
  mov qword ptr [rbp-184], rax
  mov rax, 0
  mov qword ptr [rbp-192], rax
  mov rax, 0
  mov qword ptr [rbp-200], rax
  mov rax, 0
  mov qword ptr [rbp-208], rax
  mov rdi, 56
  call rt_alloc_fast
  mov qword ptr [rbp-216], rax
  mov rax, [rbp-160]
  mov qword ptr [rbp-160], 0
  mov rdx, [rbp-216]
  mov qword ptr [rdx], rax
  mov rax, [rbp-168]
  mov rdx, [rbp-216]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-176]
  mov rdx, [rbp-216]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-184]
  mov rdx, [rbp-216]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-192]
  mov rdx, [rbp-216]
  mov qword ptr [rdx+32], rax
  mov rax, [rbp-200]
  mov rdx, [rbp-216]
  mov qword ptr [rdx+40], rax
  mov rax, [rbp-208]
  mov rdx, [rbp-216]
  mov qword ptr [rdx+48], rax
  mov rax, rdx
  mov qword ptr [rbp-216], 0
  mov qword ptr [rbp-224], rax
  mov rdi, rax
  mov qword ptr [rbp-224], 0
  call vuna_Vunac_x46_Frontend_x46_Ast_x46_detachedNodeRef
  mov qword ptr [rbp-232], rax
  call rt_alloc32
  mov qword ptr [rbp-240], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-152]
  mov qword ptr [rbp-152], 0
  mov rdx, [rbp-240]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-232]
  mov qword ptr [rbp-232], 0
  mov rdx, [rbp-240]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-240], 0
  mov qword ptr [rbp-248], rax
  mov rdi, [rbp-24]
  call vuna_Vunac_x46_Elab_x46_Match_x46_litPatExpr
  mov qword ptr [rbp-256], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-264], rax
  call rt_alloc32
  mov qword ptr [rbp-272], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-256]
  mov qword ptr [rbp-256], 0
  mov rdx, [rbp-272]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-264]
  mov qword ptr [rbp-264], 0
  mov rdx, [rbp-272]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-272], 0
  mov qword ptr [rbp-280], rax
  call rt_alloc32
  mov qword ptr [rbp-288], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-248]
  mov qword ptr [rbp-248], 0
  mov rdx, [rbp-288]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-280]
  mov qword ptr [rbp-280], 0
  mov rdx, [rbp-288]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-288], 0
  mov qword ptr [rbp-296], rax
  mov rdi, [rbp-24]
  call vuna_Vunac_x46_Frontend_x46_Ast_x46_patSpan
  mov qword ptr [rbp-304], rax
  mov rdi, rax
  mov qword ptr [rbp-304], 0
  call vuna_Vunac_x46_Frontend_x46_Ast_x46_detachedNodeRef
  mov qword ptr [rbp-312], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-320], rax
  mov rdx, rax
  mov qword ptr [rdx], 4
  mov rax, [rbp-144]
  mov qword ptr [rbp-144], 0
  mov rdx, [rbp-320]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-296]
  mov qword ptr [rbp-296], 0
  mov rdx, [rbp-320]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-312]
  mov qword ptr [rbp-312], 0
  mov rdx, [rbp-320]
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  mov qword ptr [rbp-320], 0
  mov qword ptr [rbp-328], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-336], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-344], rax
  mov rdi, [rbp-24]
  mov qword ptr [rbp-24], 0
  call vuna_Vunac_x46_Frontend_x46_Ast_x46_patSpan
  mov qword ptr [rbp-352], rax
  mov rdi, rax
  mov qword ptr [rbp-352], 0
  call vuna_Vunac_x46_Frontend_x46_Ast_x46_detachedNodeRef
  mov qword ptr [rbp-360], rax
  mov rdi, 40
  call rt_alloc_fast
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-368], rax
  mov rdx, rax
  mov qword ptr [rdx], 8
  mov rax, [rbp-328]
  mov qword ptr [rbp-328], 0
  mov rdx, [rbp-368]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-336]
  mov qword ptr [rbp-336], 0
  mov rdx, [rbp-368]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-344]
  mov qword ptr [rbp-344], 0
  mov rdx, [rbp-368]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-360]
  mov qword ptr [rbp-360], 0
  mov rdx, [rbp-368]
  mov qword ptr [rdx+32], rax
  mov rax, rdx
  mov qword ptr [rbp-368], 0
  mov qword ptr [rbp-376], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-384], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-376]
  mov qword ptr [rbp-376], 0
  mov rdx, [rbp-384]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Elab_x46_Match_x46_litAltExprGo_lam734
vuna_Vunac_x46_Elab_x46_Match_x46_litAltExprGo_lam734:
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
  mov rax, [rdi+40]
  mov qword ptr [rbp-40], rax
  mov rax, [rdi+48]
  mov qword ptr [rbp-48], rax
  mov rax, [rdi+56]
  mov qword ptr [rbp-56], rax
  mov rax, [rdi+64]
  mov qword ptr [rbp-64], rax
  mov qword ptr [rbp-72], rsi
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-80], rax
  mov rdi, [rbp-64]
  mov rsi, [rbp-32]
  mov rdx, [rbp-24]
  mov qword ptr [rbp-24], 0
  call vuna_Vunac_x46_Elab_x46_Match_x46_litBranchClauses
  mov qword ptr [rbp-88], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-96], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-104], rax
  mov rax, [rbp-56]
  sub rax, 1
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-112], rax
  mov rdi, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov rsi, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov rdx, [rbp-96]
  mov qword ptr [rbp-96], 0
  mov rcx, [rbp-104]
  mov qword ptr [rbp-104], 0
  mov r8, rax
  call vuna_Vunac_x46_Elab_x46_Match_x46_buildColumnExpr
  mov qword ptr [rbp-120], rax
  mov rdi, 40
  call rt_alloc_fast
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-128], rax
  lea rax, [rip + vuna_Vunac_x46_Elab_x46_Match_x46_litAltExprGo_lam735]
  mov rdx, [rbp-128]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-128]
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rdx, [rbp-128]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov rdx, [rbp-128]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov rdx, [rbp-128]
  mov qword ptr [rdx+32], rax
  mov rax, rdx
  mov qword ptr [rbp-128], 0
  mov qword ptr [rbp-136], rax
  mov rdi, [rbp-120]
  mov qword ptr [rbp-120], 0
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vunac_x46_Base_x46_Check_x46_bind
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Elab_x46_Match_x46_litAltExprGo_lam739
vuna_Vunac_x46_Elab_x46_Match_x46_litAltExprGo_lam739:
  push rbp
  mov rbp, rsp
  sub rsp, 384
  mov qword ptr [rbp-8], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov rax, [rdi+24]
  mov qword ptr [rbp-24], rax
  mov rax, [rdi+32]
  mov qword ptr [rbp-32], rax
  mov qword ptr [rbp-40], rsi
  lea rax, [rip + .Llit_8]
  mov qword ptr [rbp-48], rax
  lea rax, [rip + .Llit_1]
  mov qword ptr [rbp-56], rax
  mov rax, 0
  mov qword ptr [rbp-64], rax
  mov rax, 0
  mov qword ptr [rbp-72], rax
  mov rax, 0
  mov qword ptr [rbp-80], rax
  mov rax, 0
  mov qword ptr [rbp-88], rax
  mov rax, 0
  mov qword ptr [rbp-96], rax
  mov rax, 0
  mov qword ptr [rbp-104], rax
  mov rdi, 56
  call rt_alloc_fast
  mov qword ptr [rbp-112], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov rdx, [rbp-112]
  mov qword ptr [rdx], rax
  mov rax, [rbp-64]
  mov rdx, [rbp-112]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-72]
  mov rdx, [rbp-112]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-80]
  mov rdx, [rbp-112]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-88]
  mov rdx, [rbp-112]
  mov qword ptr [rdx+32], rax
  mov rax, [rbp-96]
  mov rdx, [rbp-112]
  mov qword ptr [rdx+40], rax
  mov rax, [rbp-104]
  mov rdx, [rbp-112]
  mov qword ptr [rdx+48], rax
  mov rax, rdx
  mov qword ptr [rbp-112], 0
  mov qword ptr [rbp-120], rax
  mov rdi, rax
  mov qword ptr [rbp-120], 0
  call vuna_Vunac_x46_Frontend_x46_Ast_x46_detachedNodeRef
  mov qword ptr [rbp-128], rax
  call rt_alloc32
  mov qword ptr [rbp-136], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rdx, [rbp-136]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-128]
  mov qword ptr [rbp-128], 0
  mov rdx, [rbp-136]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-136], 0
  mov qword ptr [rbp-144], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-152], rax
  lea rax, [rip + .Llit_1]
  mov qword ptr [rbp-160], rax
  mov rax, 0
  mov qword ptr [rbp-168], rax
  mov rax, 0
  mov qword ptr [rbp-176], rax
  mov rax, 0
  mov qword ptr [rbp-184], rax
  mov rax, 0
  mov qword ptr [rbp-192], rax
  mov rax, 0
  mov qword ptr [rbp-200], rax
  mov rax, 0
  mov qword ptr [rbp-208], rax
  mov rdi, 56
  call rt_alloc_fast
  mov qword ptr [rbp-216], rax
  mov rax, [rbp-160]
  mov qword ptr [rbp-160], 0
  mov rdx, [rbp-216]
  mov qword ptr [rdx], rax
  mov rax, [rbp-168]
  mov rdx, [rbp-216]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-176]
  mov rdx, [rbp-216]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-184]
  mov rdx, [rbp-216]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-192]
  mov rdx, [rbp-216]
  mov qword ptr [rdx+32], rax
  mov rax, [rbp-200]
  mov rdx, [rbp-216]
  mov qword ptr [rdx+40], rax
  mov rax, [rbp-208]
  mov rdx, [rbp-216]
  mov qword ptr [rdx+48], rax
  mov rax, rdx
  mov qword ptr [rbp-216], 0
  mov qword ptr [rbp-224], rax
  mov rdi, rax
  mov qword ptr [rbp-224], 0
  call vuna_Vunac_x46_Frontend_x46_Ast_x46_detachedNodeRef
  mov qword ptr [rbp-232], rax
  call rt_alloc32
  mov qword ptr [rbp-240], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-152]
  mov qword ptr [rbp-152], 0
  mov rdx, [rbp-240]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-232]
  mov qword ptr [rbp-232], 0
  mov rdx, [rbp-240]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-240], 0
  mov qword ptr [rbp-248], rax
  mov rdi, [rbp-24]
  call vuna_Vunac_x46_Elab_x46_Match_x46_litPatExpr
  mov qword ptr [rbp-256], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-264], rax
  call rt_alloc32
  mov qword ptr [rbp-272], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-256]
  mov qword ptr [rbp-256], 0
  mov rdx, [rbp-272]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-264]
  mov qword ptr [rbp-264], 0
  mov rdx, [rbp-272]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-272], 0
  mov qword ptr [rbp-280], rax
  call rt_alloc32
  mov qword ptr [rbp-288], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-248]
  mov qword ptr [rbp-248], 0
  mov rdx, [rbp-288]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-280]
  mov qword ptr [rbp-280], 0
  mov rdx, [rbp-288]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-288], 0
  mov qword ptr [rbp-296], rax
  mov rdi, [rbp-24]
  call vuna_Vunac_x46_Frontend_x46_Ast_x46_patSpan
  mov qword ptr [rbp-304], rax
  mov rdi, rax
  mov qword ptr [rbp-304], 0
  call vuna_Vunac_x46_Frontend_x46_Ast_x46_detachedNodeRef
  mov qword ptr [rbp-312], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-320], rax
  mov rdx, rax
  mov qword ptr [rdx], 4
  mov rax, [rbp-144]
  mov qword ptr [rbp-144], 0
  mov rdx, [rbp-320]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-296]
  mov qword ptr [rbp-296], 0
  mov rdx, [rbp-320]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-312]
  mov qword ptr [rbp-312], 0
  mov rdx, [rbp-320]
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  mov qword ptr [rbp-320], 0
  mov qword ptr [rbp-328], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-336], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-344], rax
  mov rdi, [rbp-24]
  mov qword ptr [rbp-24], 0
  call vuna_Vunac_x46_Frontend_x46_Ast_x46_patSpan
  mov qword ptr [rbp-352], rax
  mov rdi, rax
  mov qword ptr [rbp-352], 0
  call vuna_Vunac_x46_Frontend_x46_Ast_x46_detachedNodeRef
  mov qword ptr [rbp-360], rax
  mov rdi, 40
  call rt_alloc_fast
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-368], rax
  mov rdx, rax
  mov qword ptr [rdx], 8
  mov rax, [rbp-328]
  mov qword ptr [rbp-328], 0
  mov rdx, [rbp-368]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-336]
  mov qword ptr [rbp-336], 0
  mov rdx, [rbp-368]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-344]
  mov qword ptr [rbp-344], 0
  mov rdx, [rbp-368]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-360]
  mov qword ptr [rbp-360], 0
  mov rdx, [rbp-368]
  mov qword ptr [rdx+32], rax
  mov rax, rdx
  mov qword ptr [rbp-368], 0
  mov qword ptr [rbp-376], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-384], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-376]
  mov qword ptr [rbp-376], 0
  mov rdx, [rbp-384]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Elab_x46_Match_x46_litAltExprGo_lam738
vuna_Vunac_x46_Elab_x46_Match_x46_litAltExprGo_lam738:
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
  mov rax, [rdi+40]
  mov qword ptr [rbp-40], rax
  mov rax, [rdi+48]
  mov qword ptr [rbp-48], rax
  mov rax, [rdi+56]
  mov qword ptr [rbp-56], rax
  mov rax, [rdi+64]
  mov qword ptr [rbp-64], rax
  mov qword ptr [rbp-72], rsi
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-80], rax
  mov rdi, [rbp-64]
  mov rsi, [rbp-32]
  mov rdx, [rbp-24]
  mov qword ptr [rbp-24], 0
  call vuna_Vunac_x46_Elab_x46_Match_x46_litBranchClauses
  mov qword ptr [rbp-88], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-96], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-104], rax
  mov rax, [rbp-56]
  sub rax, 1
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-112], rax
  mov rdi, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov rsi, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov rdx, [rbp-96]
  mov qword ptr [rbp-96], 0
  mov rcx, [rbp-104]
  mov qword ptr [rbp-104], 0
  mov r8, rax
  call vuna_Vunac_x46_Elab_x46_Match_x46_buildColumnExpr
  mov qword ptr [rbp-120], rax
  mov rdi, 40
  call rt_alloc_fast
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-128], rax
  lea rax, [rip + vuna_Vunac_x46_Elab_x46_Match_x46_litAltExprGo_lam739]
  mov rdx, [rbp-128]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-128]
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rdx, [rbp-128]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov rdx, [rbp-128]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov rdx, [rbp-128]
  mov qword ptr [rdx+32], rax
  mov rax, rdx
  mov qword ptr [rbp-128], 0
  mov qword ptr [rbp-136], rax
  mov rdi, [rbp-120]
  mov qword ptr [rbp-120], 0
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vunac_x46_Base_x46_Check_x46_bind
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Elab_x46_Match_x46_litAltExprGo
vuna_Vunac_x46_Elab_x46_Match_x46_litAltExprGo:
  push rbx
  push r12
  push rbp
  mov rbp, rsp
  sub rsp, 784
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-688], 0
  mov qword ptr [rbp-680], 0
  mov qword ptr [rbp-672], 0
  mov qword ptr [rbp-592], 0
  mov qword ptr [rbp-584], 0
  mov qword ptr [rbp-504], 0
  mov qword ptr [rbp-496], 0
  mov qword ptr [rbp-416], 0
  mov qword ptr [rbp-408], 0
  mov qword ptr [rbp-400], 0
  mov qword ptr [rbp-320], 0
  mov qword ptr [rbp-312], 0
  mov qword ptr [rbp-304], 0
  mov qword ptr [rbp-256], 0
  mov qword ptr [rbp-208], 0
  mov qword ptr [rbp-200], 0
  mov qword ptr [rbp-192], 0
  mov qword ptr [rbp-176], 0
  mov qword ptr [rbp-120], 0
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  mov qword ptr [rbp-40], rcx
  mov qword ptr [rbp-48], r8
  mov rbx, r9
  .L707:
  test rbx, rbx
  jg .L708
  .L707x:
  lea rax, [rip + .Llit_7]
  mov qword ptr [rbp-64], rax
  mov rdi, rax
  mov rsp, rbp
  pop rbp
  pop r12
  pop rbx
  jmp vuna_Vunac_x46_Base_x46_Diagnostic_x46_icFuel
  .L708:
  mov rax, [rbp-24]
  mov qword ptr [rbp-72], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-80], rax
  cmp qword ptr [rbp-80], 1
  jne .L710
  mov rdx, [rbp-72]
  mov rax, [rdx+8]
  mov qword ptr [rbp-88], rax
  mov rdx, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-96], rax
  mov rax, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov qword ptr [rbp-104], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-112], rax
  mov rdx, [rbp-104]
  mov qword ptr [rbp-104], 0
  mov rax, [rdx+8]
  mov rax, [rbp-112]
  mov qword ptr [rbp-112], 0
  mov qword ptr [rbp-128], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-136], rax
  cmp qword ptr [rbp-136], 0
  jne .L712
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-144], rax
  call rt_alloc16
  mov qword ptr [rbp-152], rax
  mov rdx, rax
  mov qword ptr [rdx], 4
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
  jmp vuna_Vunac_x46_Base_x46_ErrorCatalog_x46_Elab_x46_tcErr0
  .L712:
  cmp qword ptr [rbp-136], 1
  jne .L714
  .L712x:
  mov rdx, [rbp-128]
  mov rax, [rdx+8]
  mov qword ptr [rbp-168], rax
  mov rdx, [rbp-128]
  mov qword ptr [rbp-128], 0
  mov rax, [rdx+16]
  mov rax, [rbp-168]
  mov qword ptr [rbp-184], rax
  mov rdx, rax
  mov rax, [rdx]
  mov r12, rax
  test r12, r12
  jne .L716
  mov rdx, [rbp-184]
  mov rax, [rdx+8]
  mov rdx, [rbp-184]
  mov qword ptr [rbp-184], 0
  mov rax, [rdx+16]
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-216], rax
  mov rdi, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rsi, [rbp-24]
  mov qword ptr [rbp-24], 0
  call vuna_Vunac_x46_Elab_x46_Match_x46_prepVarColumn
  mov qword ptr [rbp-224], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-232], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-240], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-248], rax
  mov rdi, [rbp-216]
  mov qword ptr [rbp-216], 0
  mov rsi, [rbp-224]
  mov qword ptr [rbp-224], 0
  mov rdx, [rbp-232]
  mov qword ptr [rbp-232], 0
  mov rcx, [rbp-240]
  mov qword ptr [rbp-240], 0
  mov r8, rax
  mov rsp, rbp
  pop rbp
  pop r12
  pop rbx
  jmp vuna_Vunac_x46_Elab_x46_Match_x46_buildColumnExpr
  .L716:
  cmp r12, 2
  jne .L718
  .L716x:
  mov rdx, [rbp-184]
  mov qword ptr [rbp-184], 0
  mov rax, [rdx+8]
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-264], rax
  mov rdi, [rbp-24]
  mov qword ptr [rbp-24], 0
  call vuna_Vunac_x46_Elab_x46_Match_x46_stripFirstCol
  mov qword ptr [rbp-272], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-280], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-288], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-296], rax
  mov rdi, [rbp-264]
  mov qword ptr [rbp-264], 0
  mov rsi, [rbp-272]
  mov qword ptr [rbp-272], 0
  mov rdx, [rbp-280]
  mov qword ptr [rbp-280], 0
  mov rcx, [rbp-288]
  mov qword ptr [rbp-288], 0
  mov r8, rax
  mov rsp, rbp
  pop rbp
  pop r12
  pop rbx
  jmp vuna_Vunac_x46_Elab_x46_Match_x46_buildColumnExpr
  .L718:
  cmp r12, 1
  jne .L720
  .L718x:
  mov rdx, [rbp-184]
  mov rax, [rdx+8]
  mov rdx, [rbp-184]
  mov rax, [rdx+16]
  mov rdx, [rbp-184]
  mov qword ptr [rbp-184], 0
  mov rax, [rdx+24]
  mov rax, [rbp-16]
  mov qword ptr [rbp-328], rax
  mov rax, [rbp-96]
  mov qword ptr [rbp-96], 0
  mov qword ptr [rbp-336], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-344], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-352], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-360], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-368], rax
  mov rdi, [rbp-328]
  mov qword ptr [rbp-328], 0
  mov rsi, [rbp-336]
  mov qword ptr [rbp-336], 0
  mov rdx, [rbp-344]
  mov qword ptr [rbp-344], 0
  mov rcx, [rbp-352]
  mov qword ptr [rbp-352], 0
  mov r8, [rbp-360]
  mov qword ptr [rbp-360], 0
  mov r9, rax
  call vuna_Vunac_x46_Elab_x46_Match_x46_litAltExprGo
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
  lea rax, [rip + vuna_Vunac_x46_Elab_x46_Match_x46_litAltExprGo_lam722]
  mov rdx, [rbp-384]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-384]
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov rdx, [rbp-384]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rdx, [rbp-384]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rdx, [rbp-384]
  mov qword ptr [rdx+32], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rdx, [rbp-384]
  mov qword ptr [rdx+40], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rdx, [rbp-384]
  mov qword ptr [rdx+48], rax
  mov rax, rbx
  mov rdx, [rbp-384]
  mov qword ptr [rdx+56], rax
  mov rax, [rbp-168]
  mov qword ptr [rbp-168], 0
  mov rdx, [rbp-384]
  mov qword ptr [rdx+64], rax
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
  jmp vuna_Vunac_x46_Base_x46_Check_x46_bind
  .L720:
  cmp r12, 3
  jne .L724
  .L720x:
  mov rdx, [rbp-184]
  mov rax, [rdx+8]
  mov rdx, [rbp-184]
  mov rax, [rdx+16]
  mov rdx, [rbp-184]
  mov qword ptr [rbp-184], 0
  mov rax, [rdx+24]
  mov rax, [rbp-16]
  mov qword ptr [rbp-424], rax
  mov rax, [rbp-96]
  mov qword ptr [rbp-96], 0
  mov qword ptr [rbp-432], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-440], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-448], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-456], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-464], rax
  mov rdi, [rbp-424]
  mov qword ptr [rbp-424], 0
  mov rsi, [rbp-432]
  mov qword ptr [rbp-432], 0
  mov rdx, [rbp-440]
  mov qword ptr [rbp-440], 0
  mov rcx, [rbp-448]
  mov qword ptr [rbp-448], 0
  mov r8, [rbp-456]
  mov qword ptr [rbp-456], 0
  mov r9, rax
  call vuna_Vunac_x46_Elab_x46_Match_x46_litAltExprGo
  mov qword ptr [rbp-472], rax
  mov rdi, 72
  call rt_alloc_fast
  mov qword ptr [rax+72], 0
  mov qword ptr [rax+80], 0
  mov qword ptr [rax+88], 0
  mov qword ptr [rax+96], 0
  mov qword ptr [rax+104], 0
  mov qword ptr [rax+112], 0
  mov qword ptr [rbp-480], rax
  lea rax, [rip + vuna_Vunac_x46_Elab_x46_Match_x46_litAltExprGo_lam726]
  mov rdx, [rbp-480]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-480]
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov rdx, [rbp-480]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rdx, [rbp-480]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rdx, [rbp-480]
  mov qword ptr [rdx+32], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rdx, [rbp-480]
  mov qword ptr [rdx+40], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rdx, [rbp-480]
  mov qword ptr [rdx+48], rax
  mov rax, rbx
  mov rdx, [rbp-480]
  mov qword ptr [rdx+56], rax
  mov rax, [rbp-168]
  mov qword ptr [rbp-168], 0
  mov rdx, [rbp-480]
  mov qword ptr [rdx+64], rax
  mov rax, rdx
  mov qword ptr [rbp-480], 0
  mov qword ptr [rbp-488], rax
  mov rdi, [rbp-472]
  mov qword ptr [rbp-472], 0
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  pop r12
  pop rbx
  jmp vuna_Vunac_x46_Base_x46_Check_x46_bind
  .L724:
  cmp r12, 4
  jne .L728
  .L724x:
  mov rdx, [rbp-184]
  mov rax, [rdx+8]
  mov rdx, [rbp-184]
  mov qword ptr [rbp-184], 0
  mov rax, [rdx+16]
  mov rax, [rbp-16]
  mov qword ptr [rbp-512], rax
  mov rax, [rbp-96]
  mov qword ptr [rbp-96], 0
  mov qword ptr [rbp-520], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-528], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-536], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-544], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-552], rax
  mov rdi, [rbp-512]
  mov qword ptr [rbp-512], 0
  mov rsi, [rbp-520]
  mov qword ptr [rbp-520], 0
  mov rdx, [rbp-528]
  mov qword ptr [rbp-528], 0
  mov rcx, [rbp-536]
  mov qword ptr [rbp-536], 0
  mov r8, [rbp-544]
  mov qword ptr [rbp-544], 0
  mov r9, rax
  call vuna_Vunac_x46_Elab_x46_Match_x46_litAltExprGo
  mov qword ptr [rbp-560], rax
  mov rdi, 72
  call rt_alloc_fast
  mov qword ptr [rax+72], 0
  mov qword ptr [rax+80], 0
  mov qword ptr [rax+88], 0
  mov qword ptr [rax+96], 0
  mov qword ptr [rax+104], 0
  mov qword ptr [rax+112], 0
  mov qword ptr [rbp-568], rax
  lea rax, [rip + vuna_Vunac_x46_Elab_x46_Match_x46_litAltExprGo_lam730]
  mov rdx, [rbp-568]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-568]
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov rdx, [rbp-568]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rdx, [rbp-568]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rdx, [rbp-568]
  mov qword ptr [rdx+32], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rdx, [rbp-568]
  mov qword ptr [rdx+40], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rdx, [rbp-568]
  mov qword ptr [rdx+48], rax
  mov rax, rbx
  mov rdx, [rbp-568]
  mov qword ptr [rdx+56], rax
  mov rax, [rbp-168]
  mov qword ptr [rbp-168], 0
  mov rdx, [rbp-568]
  mov qword ptr [rdx+64], rax
  mov rax, rdx
  mov qword ptr [rbp-568], 0
  mov qword ptr [rbp-576], rax
  mov rdi, [rbp-560]
  mov qword ptr [rbp-560], 0
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  pop r12
  pop rbx
  jmp vuna_Vunac_x46_Base_x46_Check_x46_bind
  .L728:
  cmp r12, 5
  jne .L732
  .L728x:
  mov rdx, [rbp-184]
  mov rax, [rdx+8]
  mov rdx, [rbp-184]
  mov qword ptr [rbp-184], 0
  mov rax, [rdx+16]
  mov rax, [rbp-16]
  mov qword ptr [rbp-600], rax
  mov rax, [rbp-96]
  mov qword ptr [rbp-96], 0
  mov qword ptr [rbp-608], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-616], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-624], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-632], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-640], rax
  mov rdi, [rbp-600]
  mov qword ptr [rbp-600], 0
  mov rsi, [rbp-608]
  mov qword ptr [rbp-608], 0
  mov rdx, [rbp-616]
  mov qword ptr [rbp-616], 0
  mov rcx, [rbp-624]
  mov qword ptr [rbp-624], 0
  mov r8, [rbp-632]
  mov qword ptr [rbp-632], 0
  mov r9, rax
  call vuna_Vunac_x46_Elab_x46_Match_x46_litAltExprGo
  mov qword ptr [rbp-648], rax
  mov rdi, 72
  call rt_alloc_fast
  mov qword ptr [rax+72], 0
  mov qword ptr [rax+80], 0
  mov qword ptr [rax+88], 0
  mov qword ptr [rax+96], 0
  mov qword ptr [rax+104], 0
  mov qword ptr [rax+112], 0
  mov qword ptr [rbp-656], rax
  lea rax, [rip + vuna_Vunac_x46_Elab_x46_Match_x46_litAltExprGo_lam734]
  mov rdx, [rbp-656]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-656]
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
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
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rdx, [rbp-656]
  mov qword ptr [rdx+40], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rdx, [rbp-656]
  mov qword ptr [rdx+48], rax
  mov rax, rbx
  mov rdx, [rbp-656]
  mov qword ptr [rdx+56], rax
  mov rax, [rbp-168]
  mov qword ptr [rbp-168], 0
  mov rdx, [rbp-656]
  mov qword ptr [rdx+64], rax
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
  jmp vuna_Vunac_x46_Base_x46_Check_x46_bind
  .L732:
  cmp r12, 6
  jne .L736
  .L732x:
  mov rdx, [rbp-184]
  mov rax, [rdx+8]
  mov rdx, [rbp-184]
  mov rax, [rdx+16]
  mov rdx, [rbp-184]
  mov qword ptr [rbp-184], 0
  mov rax, [rdx+24]
  mov rax, [rbp-16]
  mov qword ptr [rbp-696], rax
  mov rax, [rbp-96]
  mov qword ptr [rbp-96], 0
  mov qword ptr [rbp-704], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-712], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-720], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-728], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-736], rax
  mov rdi, [rbp-696]
  mov qword ptr [rbp-696], 0
  mov rsi, [rbp-704]
  mov qword ptr [rbp-704], 0
  mov rdx, [rbp-712]
  mov qword ptr [rbp-712], 0
  mov rcx, [rbp-720]
  mov qword ptr [rbp-720], 0
  mov r8, [rbp-728]
  mov qword ptr [rbp-728], 0
  mov r9, rax
  call vuna_Vunac_x46_Elab_x46_Match_x46_litAltExprGo
  mov qword ptr [rbp-744], rax
  mov rdi, 72
  call rt_alloc_fast
  mov qword ptr [rax+72], 0
  mov qword ptr [rax+80], 0
  mov qword ptr [rax+88], 0
  mov qword ptr [rax+96], 0
  mov qword ptr [rax+104], 0
  mov qword ptr [rax+112], 0
  mov qword ptr [rbp-752], rax
  lea rax, [rip + vuna_Vunac_x46_Elab_x46_Match_x46_litAltExprGo_lam738]
  mov rdx, [rbp-752]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-752]
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov rdx, [rbp-752]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rdx, [rbp-752]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rdx, [rbp-752]
  mov qword ptr [rdx+32], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rdx, [rbp-752]
  mov qword ptr [rdx+40], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rdx, [rbp-752]
  mov qword ptr [rdx+48], rax
  mov rax, rbx
  mov rdx, [rbp-752]
  mov qword ptr [rdx+56], rax
  mov rax, [rbp-168]
  mov qword ptr [rbp-168], 0
  mov rdx, [rbp-752]
  mov qword ptr [rdx+64], rax
  mov rax, rdx
  mov qword ptr [rbp-752], 0
  mov qword ptr [rbp-760], rax
  mov rdi, [rbp-744]
  mov qword ptr [rbp-744], 0
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  pop r12
  pop rbx
  jmp vuna_Vunac_x46_Base_x46_Check_x46_bind
  .L736:
  call rt_trap_impossible
  .L737:
  .L733:
  .L729:
  .L725:
  .L721:
  .L719:
  .L717:
  jmp .L715
  .L714:
  call rt_trap_impossible
  .L715:
  .L713:
  jmp .L711
  .L710:
  cmp qword ptr [rbp-80], 0
  jne .L740
  .L710x:
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-768], rax
  call rt_alloc16
  mov qword ptr [rbp-776], rax
  mov rdx, rax
  mov qword ptr [rdx], 22
  mov rax, rdx
  mov qword ptr [rbp-776], 0
  mov qword ptr [rbp-784], rax
  mov rdi, [rbp-768]
  mov qword ptr [rbp-768], 0
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  pop r12
  pop rbx
  jmp vuna_Vunac_x46_Base_x46_ErrorCatalog_x46_Elab_x46_tcErr0
  .L740:
  call rt_trap_impossible
  .L741:
  .L711:
  .L709:
  mov rsp, rbp
  pop rbp
  pop r12
  pop rbx
  ret
.globl vuna_Vunac_x46_Elab_x46_Match_x46_buildColumnExpr
vuna_Vunac_x46_Elab_x46_Match_x46_buildColumnExpr:
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 464
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-464], 0
  mov qword ptr [rbp-408], 0
  mov qword ptr [rbp-352], 0
  mov qword ptr [rbp-272], 0
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  mov qword ptr [rbp-40], rcx
  mov rbx, r8
  .L742:
  test rbx, rbx
  jg .L743
  .L742x:
  call rt_alloc16
  mov qword ptr [rbp-56], rax
  mov rdx, rax
  mov qword ptr [rdx], 31
  mov rax, rdx
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-64], rax
  call rt_array_empty
  mov qword ptr [rbp-72], rax
  mov rdi, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov rsi, rax
  call vuna_Vunac_x46_Base_x46_ErrorCatalog_x46_Elab_x46_tcMsg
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
  jmp .L744
  .L743:
  mov rdi, [rbp-24]
  call vuna_Vunac_x46_Elab_x46_Match_x46_pruneRows
  mov qword ptr [rbp-96], rax
  mov rdi, rax
  call vuna_Vunac_x46_Elab_x46_Match_x46_allEmptyPats
  test rax, rax
  je .L745
  mov rdi, [rbp-24]
  mov qword ptr [rbp-24], 0
  call vuna_Vunac_x46_Elab_x46_Match_x46_pruneRows
  mov qword ptr [rbp-104], rax
  mov rdi, rax
  mov qword ptr [rbp-104], 0
  call vuna_Vunac_x46_Elab_x46_Match_x46_bodyOfFirst
  mov qword ptr [rbp-112], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-120], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-112]
  mov qword ptr [rbp-112], 0
  mov rdx, [rbp-120]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-120], 0
  jmp .L746
  .L745:
  mov rdi, [rbp-24]
  call vuna_Vunac_x46_Elab_x46_Match_x46_pruneRows
  mov qword ptr [rbp-128], rax
  mov rdi, rax
  call vuna_Vunac_x46_Elab_x46_Match_x46_firstPats
  mov qword ptr [rbp-136], rax
  mov rdi, rax
  call vuna_Vunac_x46_Elab_x46_Match_x46_allWildPats
  test rax, rax
  je .L747
  mov rdi, [rbp-24]
  mov qword ptr [rbp-24], 0
  call vuna_Vunac_x46_Elab_x46_Match_x46_pruneRows
  mov qword ptr [rbp-144], rax
  mov rdi, rax
  mov qword ptr [rbp-144], 0
  call vuna_Vunac_x46_Elab_x46_Match_x46_bodyOfFirst
  mov qword ptr [rbp-152], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-160], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-152]
  mov qword ptr [rbp-152], 0
  mov rdx, [rbp-160]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-160], 0
  jmp .L748
  .L747:
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-168], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-176], rax
  cmp qword ptr [rbp-176], 0
  jne .L749
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-184], rax
  call rt_alloc16
  mov qword ptr [rbp-192], rax
  mov rdx, rax
  mov qword ptr [rdx], 4
  mov rax, rdx
  mov qword ptr [rbp-192], 0
  mov qword ptr [rbp-200], rax
  mov rdi, [rbp-184]
  mov qword ptr [rbp-184], 0
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Vunac_x46_Base_x46_ErrorCatalog_x46_Elab_x46_tcErr0
  .L749:
  cmp qword ptr [rbp-176], 1
  jne .L751
  .L749x:
  mov rdx, [rbp-168]
  mov rax, [rdx+8]
  mov qword ptr [rbp-208], rax
  mov rdx, [rbp-168]
  mov qword ptr [rbp-168], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-216], rax
  mov rdi, [rbp-24]
  call vuna_Vunac_x46_Elab_x46_Match_x46_pruneRows
  mov qword ptr [rbp-224], rax
  mov rdi, rax
  call vuna_Vunac_x46_Elab_x46_Match_x46_hasAsHead
  test rax, rax
  je .L753
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-232], rax
  mov rdi, [rbp-24]
  mov qword ptr [rbp-24], 0
  call vuna_Vunac_x46_Elab_x46_Match_x46_pruneRows
  mov qword ptr [rbp-240], rax
  mov rax, [rbp-208]
  mov qword ptr [rbp-208], 0
  mov qword ptr [rbp-248], rax
  mov rax, [rbp-216]
  mov qword ptr [rbp-216], 0
  mov qword ptr [rbp-256], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-264], rax
  mov r11, rbx
  mov rdi, [rbp-232]
  mov qword ptr [rbp-232], 0
  mov rsi, [rbp-240]
  mov qword ptr [rbp-240], 0
  mov rdx, [rbp-248]
  mov qword ptr [rbp-248], 0
  mov rcx, [rbp-256]
  mov qword ptr [rbp-256], 0
  mov r8, rax
  mov qword ptr [rbp-264], 0
  mov r9, r11
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Vunac_x46_Elab_x46_Match_x46_asColumn
  .L753:
  mov rdi, [rbp-24]
  call vuna_Vunac_x46_Elab_x46_Match_x46_pruneRows
  mov qword ptr [rbp-280], rax
  mov rdi, rax
  call vuna_Vunac_x46_Elab_x46_Match_x46_allVarHeads
  test rax, rax
  je .L755
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], rax
  mov rax, [rbp-208]
  mov qword ptr [rbp-208], 0
  mov qword ptr [rbp-288], rax
  mov rdi, [rbp-24]
  mov qword ptr [rbp-24], 0
  call vuna_Vunac_x46_Elab_x46_Match_x46_pruneRows
  mov qword ptr [rbp-296], rax
  mov rdi, [rbp-288]
  mov rsi, rax
  call vuna_Vunac_x46_Elab_x46_Match_x46_prepVarColumn
  mov qword ptr [rbp-24], rax
  mov rax, [rbp-216]
  mov qword ptr [rbp-216], 0
  mov qword ptr [rbp-32], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], rax
  sub rbx, 1
  jmp .L742
  .L755:
  mov rdi, [rbp-24]
  call vuna_Vunac_x46_Elab_x46_Match_x46_pruneRows
  mov qword ptr [rbp-304], rax
  mov rdi, rax
  mov qword ptr [rbp-304], 0
  call vuna_Vunac_x46_Elab_x46_Match_x46_allCtorHeads
  test rax, rax
  je .L757
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-312], rax
  mov rdi, [rbp-24]
  mov qword ptr [rbp-24], 0
  call vuna_Vunac_x46_Elab_x46_Match_x46_pruneRows
  mov qword ptr [rbp-320], rax
  mov rax, [rbp-208]
  mov qword ptr [rbp-208], 0
  mov qword ptr [rbp-328], rax
  mov rax, [rbp-216]
  mov qword ptr [rbp-216], 0
  mov qword ptr [rbp-336], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-344], rax
  mov r11, rbx
  mov rdi, [rbp-312]
  mov qword ptr [rbp-312], 0
  mov rsi, [rbp-320]
  mov qword ptr [rbp-320], 0
  mov rdx, [rbp-328]
  mov qword ptr [rbp-328], 0
  mov rcx, [rbp-336]
  mov qword ptr [rbp-336], 0
  mov r8, rax
  mov qword ptr [rbp-344], 0
  mov r9, r11
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Vunac_x46_Elab_x46_Match_x46_ctorColumn
  .L757:
  mov rdi, [rbp-24]
  call vuna_Vunac_x46_Elab_x46_Match_x46_pruneRows
  mov qword ptr [rbp-360], rax
  mov rdi, rax
  mov qword ptr [rbp-360], 0
  call vuna_Vunac_x46_Elab_x46_Match_x46_hasCtorHead
  test rax, rax
  je .L759
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-368], rax
  mov rdi, [rbp-24]
  mov qword ptr [rbp-24], 0
  call vuna_Vunac_x46_Elab_x46_Match_x46_pruneRows
  mov qword ptr [rbp-376], rax
  mov rax, [rbp-208]
  mov qword ptr [rbp-208], 0
  mov qword ptr [rbp-384], rax
  mov rax, [rbp-216]
  mov qword ptr [rbp-216], 0
  mov qword ptr [rbp-392], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-400], rax
  mov r11, rbx
  mov rdi, [rbp-368]
  mov qword ptr [rbp-368], 0
  mov rsi, [rbp-376]
  mov qword ptr [rbp-376], 0
  mov rdx, [rbp-384]
  mov qword ptr [rbp-384], 0
  mov rcx, [rbp-392]
  mov qword ptr [rbp-392], 0
  mov r8, rax
  mov qword ptr [rbp-400], 0
  mov r9, r11
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Vunac_x46_Elab_x46_Match_x46_ctorColumn
  .L759:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-416], rax
  mov rdi, [rbp-24]
  mov qword ptr [rbp-24], 0
  call vuna_Vunac_x46_Elab_x46_Match_x46_pruneRows
  mov qword ptr [rbp-424], rax
  mov rax, [rbp-208]
  mov qword ptr [rbp-208], 0
  mov qword ptr [rbp-432], rax
  mov rax, [rbp-216]
  mov qword ptr [rbp-216], 0
  mov qword ptr [rbp-440], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-448], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-456], rax
  mov rdi, [rbp-416]
  mov qword ptr [rbp-416], 0
  mov rsi, [rbp-424]
  mov qword ptr [rbp-424], 0
  mov rdx, [rbp-432]
  mov qword ptr [rbp-432], 0
  mov rcx, [rbp-440]
  mov qword ptr [rbp-440], 0
  mov r8, [rbp-448]
  mov qword ptr [rbp-448], 0
  mov r9, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Vunac_x46_Elab_x46_Match_x46_litAltExpr
  .L751:
  call rt_trap_impossible
  .L752:
  .L750:
  .L748:
  .L746:
  .L744:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_gv_Vunac_x46_Elab_x46_Match_x46_asInnerClause
vuna_gv_Vunac_x46_Elab_x46_Match_x46_asInnerClause:
  mov rdi, rsi
  mov rsi, rdx
  jmp vuna_Vunac_x46_Elab_x46_Match_x46_asInnerClause
.globl vuna_Vunac_x46_Elab_x46_Match_x46_asColumn_lam766
vuna_Vunac_x46_Elab_x46_Match_x46_asColumn_lam766:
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
  mov rdx, [rbp-32]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Elab_x46_Match_x46_asColumn
vuna_Vunac_x46_Elab_x46_Match_x46_asColumn:
  push rbp
  mov rbp, rsp
  sub rsp, 208
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  mov qword ptr [rbp-40], rcx
  mov qword ptr [rbp-48], r8
  mov qword ptr [rbp-56], r9
  .L761:
  mov rax, [rbp-56]
  test rax, rax
  jg .L762
  call rt_alloc16
  mov qword ptr [rbp-64], rax
  mov rdx, rax
  mov qword ptr [rdx], 31
  mov rax, rdx
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-72], rax
  call rt_array_empty
  mov qword ptr [rbp-80], rax
  mov rdi, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov rsi, rax
  call vuna_Vunac_x46_Base_x46_ErrorCatalog_x46_Elab_x46_tcMsg
  mov qword ptr [rbp-88], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-96], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov rdx, [rbp-96]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-96], 0
  jmp .L763
  .L762:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-104], rax
  lea rax, [rip + vuna_static_vuna_gv_Vunac_x46_Elab_x46_Match_x46_asInnerClause_2]
  mov qword ptr [rbp-112], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-120], rax
  mov rax, [rbp-112]
  mov rax, [rax+8]
  cmp rax, 1
  jne .L764
  mov rsi, [rbp-120]
  mov qword ptr [rbp-120], 0
  mov rdi, [rbp-112]
  mov qword ptr [rbp-112], 0
  mov r11, [rdi]
  call r11
  jmp .L765
  .L764:
  sub rsp, 8
  mov rax, [rbp-120]
  push rax
  mov rdx, rsp
  mov rsi, 1
  mov rdi, [rbp-112]
  call rt_apply
  add rsp, 16
  .L765:
  mov qword ptr [rbp-128], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-136], rax
  mov rdi, [rbp-128]
  mov qword ptr [rbp-128], 0
  mov rsi, rax
  mov qword ptr [rbp-136], 0
  call vuna_Base_x46_Data_x46_List_x46_map
  mov qword ptr [rbp-144], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-152], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-160], rax
  call rt_alloc32
  mov qword ptr [rbp-168], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-152]
  mov qword ptr [rbp-152], 0
  mov rdx, [rbp-168]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-160]
  mov qword ptr [rbp-160], 0
  mov rdx, [rbp-168]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-168], 0
  mov qword ptr [rbp-176], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-184], rax
  mov rax, [rbp-56]
  sub rax, 1
  mov qword ptr [rbp-192], rax
  mov rdi, [rbp-104]
  mov qword ptr [rbp-104], 0
  mov rsi, [rbp-144]
  mov qword ptr [rbp-144], 0
  mov rdx, [rbp-176]
  mov qword ptr [rbp-176], 0
  mov rcx, [rbp-184]
  mov qword ptr [rbp-184], 0
  mov r8, rax
  call vuna_Vunac_x46_Elab_x46_Match_x46_buildColumnExpr
  mov qword ptr [rbp-200], rax
  lea rax, [rip + vuna_static_vuna_Vunac_x46_Elab_x46_Match_x46_asColumn_lam766_1]
  mov qword ptr [rbp-208], rax
  mov rdi, [rbp-200]
  mov qword ptr [rbp-200], 0
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vunac_x46_Base_x46_Check_x46_bind
  .L763:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Elab_x46_Match_x46_ctorColumn_lam773
vuna_Vunac_x46_Elab_x46_Match_x46_ctorColumn_lam773:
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
  mov qword ptr [rbp-40], rsi
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-48], rax
  mov rdi, [rbp-32]
  call vuna_Vunac_x46_Frontend_x46_Ast_x46_detachedNodeRef
  mov qword ptr [rbp-56], rax
  call rt_alloc32
  mov qword ptr [rbp-64], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rdx, [rbp-64]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov rdx, [rbp-64]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-72], rax
  mov rdi, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rsi, [rbp-40]
  mov qword ptr [rbp-40], 0
  call vuna_Base_x46_Data_x46_List_x46_append
  mov qword ptr [rbp-80], rax
  mov rdi, [rbp-32]
  mov qword ptr [rbp-32], 0
  call vuna_Vunac_x46_Frontend_x46_Ast_x46_detachedNodeRef
  mov qword ptr [rbp-88], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-96], rax
  mov rdx, rax
  mov qword ptr [rdx], 7
  mov rax, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov rdx, [rbp-96]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov rdx, [rbp-96]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov rdx, [rbp-96]
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  mov qword ptr [rbp-96], 0
  mov qword ptr [rbp-104], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-112], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-104]
  mov qword ptr [rbp-104], 0
  mov rdx, [rbp-112]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Elab_x46_Match_x46_ctorColumn_lam770
vuna_Vunac_x46_Elab_x46_Match_x46_ctorColumn_lam770:
  push rbp
  mov rbp, rsp
  sub rsp, 256
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-256], 0
  mov qword ptr [rbp-96], 0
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
  mov rdi, [rbp-24]
  call vuna_Vunac_x46_Elab_x46_Match_x46_firstPatSpan
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-80], rax
  mov rdi, [rbp-24]
  call vuna_Vunac_x46_Elab_x46_Match_x46_matrixHeads
  mov qword ptr [rbp-88], rax
  mov rdi, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov rsi, rax
  mov qword ptr [rbp-88], 0
  call vuna_Vunac_x46_Elab_x46_Match_x46_familyCoverVerdict
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-104], rax
  cmp qword ptr [rbp-104], 0
  jne .L771
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-112], rax
  mov rdi, [rbp-72]
  call vuna_Vunac_x46_Frontend_x46_Ast_x46_detachedNodeRef
  mov qword ptr [rbp-120], rax
  call rt_alloc32
  mov qword ptr [rbp-128], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-112]
  mov qword ptr [rbp-112], 0
  mov rdx, [rbp-128]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-120]
  mov qword ptr [rbp-120], 0
  mov rdx, [rbp-128]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-128], 0
  mov qword ptr [rbp-136], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-144], rax
  mov rdi, [rbp-72]
  mov qword ptr [rbp-72], 0
  call vuna_Vunac_x46_Frontend_x46_Ast_x46_detachedNodeRef
  mov qword ptr [rbp-152], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-160], rax
  mov rdx, rax
  mov qword ptr [rdx], 7
  mov rax, [rbp-136]
  mov qword ptr [rbp-136], 0
  mov rdx, [rbp-160]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-144]
  mov qword ptr [rbp-144], 0
  mov rdx, [rbp-160]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-152]
  mov qword ptr [rbp-152], 0
  mov rdx, [rbp-160]
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  mov qword ptr [rbp-160], 0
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
  jmp .L772
  .L771:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-184], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-192], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-200], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-208], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-216], rax
  mov rax, [rbp-56]
  sub rax, 1
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-224], rax
  mov rdi, [rbp-184]
  mov qword ptr [rbp-184], 0
  mov rsi, [rbp-192]
  mov qword ptr [rbp-192], 0
  mov rdx, [rbp-200]
  mov qword ptr [rbp-200], 0
  mov rcx, [rbp-208]
  mov qword ptr [rbp-208], 0
  mov r8, [rbp-216]
  mov qword ptr [rbp-216], 0
  mov r9, rax
  call vuna_Vunac_x46_Elab_x46_Match_x46_fallbackAltList
  mov qword ptr [rbp-232], rax
  mov rdi, 40
  call rt_alloc_fast
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-240], rax
  lea rax, [rip + vuna_Vunac_x46_Elab_x46_Match_x46_ctorColumn_lam773]
  mov rdx, [rbp-240]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-240]
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rdx, [rbp-240]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov rdx, [rbp-240]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov rdx, [rbp-240]
  mov qword ptr [rdx+32], rax
  mov rax, rdx
  mov qword ptr [rbp-240], 0
  mov qword ptr [rbp-248], rax
  mov rdi, [rbp-232]
  mov qword ptr [rbp-232], 0
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vunac_x46_Base_x46_Check_x46_bind
  .L772:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Elab_x46_Match_x46_ctorColumn
vuna_Vunac_x46_Elab_x46_Match_x46_ctorColumn:
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 144
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-144], 0
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  mov qword ptr [rbp-40], rcx
  mov qword ptr [rbp-48], r8
  mov rbx, r9
  .L767:
  test rbx, rbx
  jg .L768
  .L767x:
  lea rax, [rip + .Llit_7]
  mov qword ptr [rbp-64], rax
  mov rdi, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Vunac_x46_Base_x46_Diagnostic_x46_icFuel
  .L768:
  mov rax, [rbp-16]
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-80], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-88], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-96], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-104], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-112], rax
  mov rdi, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov rsi, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov rdx, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov rcx, [rbp-96]
  mov qword ptr [rbp-96], 0
  mov r8, [rbp-104]
  mov qword ptr [rbp-104], 0
  mov r9, rax
  call vuna_Vunac_x46_Elab_x46_Match_x46_ctorAltList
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
  lea rax, [rip + vuna_Vunac_x46_Elab_x46_Match_x46_ctorColumn_lam770]
  mov rdx, [rbp-128]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-128]
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov rdx, [rbp-128]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rdx, [rbp-128]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rdx, [rbp-128]
  mov qword ptr [rdx+32], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rdx, [rbp-128]
  mov qword ptr [rdx+40], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rdx, [rbp-128]
  mov qword ptr [rdx+48], rax
  mov rax, rbx
  mov rdx, [rbp-128]
  mov qword ptr [rdx+56], rax
  mov rax, rdx
  mov qword ptr [rbp-128], 0
  mov qword ptr [rbp-136], rax
  mov rdi, [rbp-120]
  mov qword ptr [rbp-120], 0
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Vunac_x46_Base_x46_Check_x46_bind
.globl vuna_Vunac_x46_Elab_x46_Match_x46_ctorAltList
vuna_Vunac_x46_Elab_x46_Match_x46_ctorAltList:
  push rbp
  mov rbp, rsp
  sub rsp, 128
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-128], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  mov qword ptr [rbp-40], rcx
  mov qword ptr [rbp-48], r8
  mov qword ptr [rbp-56], r9
  .L774:
  mov rax, [rbp-56]
  test rax, rax
  jg .L775
  lea rax, [rip + .Llit_7]
  mov qword ptr [rbp-64], rax
  mov rdi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vunac_x46_Base_x46_Diagnostic_x46_icFuel
  .L775:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-80], rax
  mov rdi, rax
  mov qword ptr [rbp-24], 0
  call vuna_Vunac_x46_Elab_x46_Match_x46_matrixHeads
  mov qword ptr [rbp-88], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-96], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-104], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-112], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-120], rax
  sub rsp, 8
  mov rax, [rbp-120]
  push rax
  mov rdi, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov rsi, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov rdx, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov rcx, [rbp-96]
  mov qword ptr [rbp-96], 0
  mov r8, [rbp-104]
  mov qword ptr [rbp-104], 0
  mov r9, [rbp-112]
  mov qword ptr [rbp-112], 0
  call vuna_Vunac_x46_Elab_x46_Match_x46_ctorAltListGo
  add rsp, 16
  .L776:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Elab_x46_Match_x46_ctorAltListGo_lam782
vuna_Vunac_x46_Elab_x46_Match_x46_ctorAltListGo_lam782:
  push rbp
  mov rbp, rsp
  sub rsp, 112
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-24], rsi
  lea rax, [rip + .Llit_1]
  mov qword ptr [rbp-32], rax
  mov rax, 0
  mov qword ptr [rbp-40], rax
  mov rax, 0
  mov qword ptr [rbp-48], rax
  mov rax, 0
  mov qword ptr [rbp-56], rax
  mov rax, 0
  mov qword ptr [rbp-64], rax
  mov rax, 0
  mov qword ptr [rbp-72], rax
  mov rax, 0
  mov qword ptr [rbp-80], rax
  mov rdi, 56
  call rt_alloc_fast
  mov qword ptr [rbp-88], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rdx, [rbp-88]
  mov qword ptr [rdx], rax
  mov rax, [rbp-40]
  mov rdx, [rbp-88]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-48]
  mov rdx, [rbp-88]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-56]
  mov rdx, [rbp-88]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-64]
  mov rdx, [rbp-88]
  mov qword ptr [rdx+32], rax
  mov rax, [rbp-72]
  mov rdx, [rbp-88]
  mov qword ptr [rdx+40], rax
  mov rax, [rbp-80]
  mov rdx, [rbp-88]
  mov qword ptr [rdx+48], rax
  mov rax, rdx
  mov qword ptr [rbp-88], 0
  mov qword ptr [rbp-96], rax
  mov rdi, rax
  mov qword ptr [rbp-96], 0
  call vuna_Vunac_x46_Frontend_x46_Ast_x46_detachedNodeRef
  mov qword ptr [rbp-104], rax
  call rt_alloc32
  mov qword ptr [rbp-112], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rdx, [rbp-112]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-104]
  mov qword ptr [rbp-104], 0
  mov rdx, [rbp-112]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Elab_x46_Match_x46_ctorAltListGo_lam784
vuna_Vunac_x46_Elab_x46_Match_x46_ctorAltListGo_lam784:
  push rbp
  mov rbp, rsp
  sub rsp, 224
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
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-56], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-64], rax
  mov rdi, [rbp-32]
  mov qword ptr [rbp-32], 0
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
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-96], rax
  lea rax, [rip + .Llit_1]
  mov qword ptr [rbp-104], rax
  mov rax, 0
  mov qword ptr [rbp-112], rax
  mov rax, 0
  mov qword ptr [rbp-120], rax
  mov rax, 0
  mov qword ptr [rbp-128], rax
  mov rax, 0
  mov qword ptr [rbp-136], rax
  mov rax, 0
  mov qword ptr [rbp-144], rax
  mov rax, 0
  mov qword ptr [rbp-152], rax
  mov rdi, 56
  call rt_alloc_fast
  mov qword ptr [rbp-160], rax
  mov rax, [rbp-104]
  mov qword ptr [rbp-104], 0
  mov rdx, [rbp-160]
  mov qword ptr [rdx], rax
  mov rax, [rbp-112]
  mov rdx, [rbp-160]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-120]
  mov rdx, [rbp-160]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-128]
  mov rdx, [rbp-160]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-136]
  mov rdx, [rbp-160]
  mov qword ptr [rdx+32], rax
  mov rax, [rbp-144]
  mov rdx, [rbp-160]
  mov qword ptr [rdx+40], rax
  mov rax, [rbp-152]
  mov rdx, [rbp-160]
  mov qword ptr [rdx+48], rax
  mov rax, rdx
  mov qword ptr [rbp-160], 0
  mov qword ptr [rbp-168], rax
  mov rdi, rax
  mov qword ptr [rbp-168], 0
  call vuna_Vunac_x46_Frontend_x46_Ast_x46_detachedNodeRef
  mov qword ptr [rbp-176], rax
  call rt_alloc32
  mov qword ptr [rbp-184], rax
  mov rax, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov rdx, [rbp-184]
  mov qword ptr [rdx], rax
  mov rax, [rbp-96]
  mov qword ptr [rbp-96], 0
  mov rdx, [rbp-184]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-176]
  mov qword ptr [rbp-176], 0
  mov rdx, [rbp-184]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-184], 0
  mov qword ptr [rbp-192], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-200], rax
  call rt_alloc32
  mov qword ptr [rbp-208], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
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
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-224], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-216]
  mov qword ptr [rbp-216], 0
  mov rdx, [rbp-224]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Elab_x46_Match_x46_ctorAltListGo_lam783
vuna_Vunac_x46_Elab_x46_Match_x46_ctorAltListGo_lam783:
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
  mov rax, [rdi+80]
  mov qword ptr [rbp-80], rax
  mov rax, [rdi+88]
  mov qword ptr [rbp-88], rax
  mov qword ptr [rbp-96], rsi
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-104], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-112], rax
  mov rax, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov qword ptr [rbp-120], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-128], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-136], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-144], rax
  mov rax, [rbp-56]
  sub rax, 1
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-152], rax
  sub rsp, 8
  mov rax, [rbp-152]
  push rax
  mov rdi, [rbp-104]
  mov qword ptr [rbp-104], 0
  mov rsi, [rbp-112]
  mov qword ptr [rbp-112], 0
  mov rdx, [rbp-120]
  mov qword ptr [rbp-120], 0
  mov rcx, [rbp-128]
  mov qword ptr [rbp-128], 0
  mov r8, [rbp-136]
  mov qword ptr [rbp-136], 0
  mov r9, [rbp-144]
  mov qword ptr [rbp-144], 0
  call vuna_Vunac_x46_Elab_x46_Match_x46_ctorAltListGo
  add rsp, 16
  mov qword ptr [rbp-160], rax
  mov rdi, 48
  call rt_alloc_fast
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-168], rax
  lea rax, [rip + vuna_Vunac_x46_Elab_x46_Match_x46_ctorAltListGo_lam784]
  mov rdx, [rbp-168]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-168]
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov rdx, [rbp-168]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov rdx, [rbp-168]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov rdx, [rbp-168]
  mov qword ptr [rdx+32], rax
  mov rax, [rbp-96]
  mov qword ptr [rbp-96], 0
  mov rdx, [rbp-168]
  mov qword ptr [rdx+40], rax
  mov rax, rdx
  mov qword ptr [rbp-168], 0
  mov qword ptr [rbp-176], rax
  mov rdi, [rbp-160]
  mov qword ptr [rbp-160], 0
  mov rsi, rax
  mov qword ptr [rbp-176], 0
  call vuna_Vunac_x46_Base_x46_Check_x46_bind
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Elab_x46_Match_x46_ctorAltListGo
vuna_Vunac_x46_Elab_x46_Match_x46_ctorAltListGo:
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 256
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  mov qword ptr [rbp-40], rcx
  mov qword ptr [rbp-48], r8
  mov qword ptr [rbp-56], r9
  mov rax, [rbp+32]
  mov rbx, rax
  .L777:
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-72], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-80], rax
  cmp qword ptr [rbp-80], 1
  jne .L778
  mov rdx, [rbp-72]
  mov rax, [rdx+8]
  mov qword ptr [rbp-88], rax
  mov rdx, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-96], rax
  test rbx, rbx
  jg .L780
  lea rax, [rip + .Llit_7]
  mov qword ptr [rbp-104], rax
  mov rdi, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Vunac_x46_Base_x46_Diagnostic_x46_icFuel
  .L780:
  mov rdi, [rbp-24]
  mov rsi, [rbp-88]
  call vuna_Vunac_x46_Elab_x46_Match_x46_ctorSubPatCount
  mov qword ptr [rbp-112], rax
  mov rdi, [rbp-40]
  mov rsi, rax
  mov qword ptr [rbp-112], 0
  call vuna_Vunac_x46_Elab_x46_Match_x46_subNamesFor
  mov qword ptr [rbp-120], rax
  mov rdi, rax
  mov rsi, [rbp-48]
  call vuna_Base_x46_Data_x46_List_x46_append
  mov qword ptr [rbp-128], rax
  lea rax, [rip + vuna_static_vuna_Vunac_x46_Elab_x46_Match_x46_ctorAltListGo_lam782_1]
  mov qword ptr [rbp-136], rax
  mov rax, [rbp-120]
  mov qword ptr [rbp-120], 0
  mov qword ptr [rbp-144], rax
  mov rdi, [rbp-136]
  mov qword ptr [rbp-136], 0
  mov rsi, rax
  mov qword ptr [rbp-144], 0
  call vuna_Base_x46_Data_x46_List_x46_map
  mov qword ptr [rbp-152], rax
  mov rdi, [rbp-24]
  mov rsi, [rbp-88]
  mov rdx, [rbp-56]
  call vuna_Vunac_x46_Elab_x46_Match_x46_ctorHeadSpan
  mov qword ptr [rbp-160], rax
  mov rdi, [rbp-88]
  mov rsi, [rbp-152]
  mov rdx, [rbp-40]
  mov rcx, [rbp-24]
  call vuna_Vunac_x46_Elab_x46_Match_x46_clausesForCtor
  mov qword ptr [rbp-168], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-176], rax
  mov rax, [rbp-168]
  mov qword ptr [rbp-168], 0
  mov qword ptr [rbp-184], rax
  mov rax, [rbp-128]
  mov qword ptr [rbp-128], 0
  mov qword ptr [rbp-192], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-200], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-208], rax
  mov rdi, [rbp-176]
  mov qword ptr [rbp-176], 0
  mov rsi, [rbp-184]
  mov qword ptr [rbp-184], 0
  mov rdx, [rbp-192]
  mov qword ptr [rbp-192], 0
  mov rcx, [rbp-200]
  mov qword ptr [rbp-200], 0
  mov r8, rax
  call vuna_Vunac_x46_Elab_x46_Match_x46_buildColumnExpr
  mov qword ptr [rbp-216], rax
  mov rdi, 96
  call rt_alloc_fast
  mov qword ptr [rax+96], 0
  mov qword ptr [rax+104], 0
  mov qword ptr [rax+112], 0
  mov qword ptr [rbp-224], rax
  lea rax, [rip + vuna_Vunac_x46_Elab_x46_Match_x46_ctorAltListGo_lam783]
  mov rdx, [rbp-224]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-224]
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov rdx, [rbp-224]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rdx, [rbp-224]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rdx, [rbp-224]
  mov qword ptr [rdx+32], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rdx, [rbp-224]
  mov qword ptr [rdx+40], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov rdx, [rbp-224]
  mov qword ptr [rdx+48], rax
  mov rax, rbx
  mov rdx, [rbp-224]
  mov qword ptr [rdx+56], rax
  mov rax, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov rdx, [rbp-224]
  mov qword ptr [rdx+64], rax
  mov rax, [rbp-96]
  mov qword ptr [rbp-96], 0
  mov rdx, [rbp-224]
  mov qword ptr [rdx+72], rax
  mov rax, [rbp-152]
  mov qword ptr [rbp-152], 0
  mov rdx, [rbp-224]
  mov qword ptr [rdx+80], rax
  mov rax, [rbp-160]
  mov qword ptr [rbp-160], 0
  mov rdx, [rbp-224]
  mov qword ptr [rdx+88], rax
  mov rax, rdx
  mov qword ptr [rbp-224], 0
  mov qword ptr [rbp-232], rax
  mov rdi, [rbp-216]
  mov qword ptr [rbp-216], 0
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Vunac_x46_Base_x46_Check_x46_bind
  .L778:
  cmp qword ptr [rbp-80], 0
  jne .L785
  .L778x:
  test rbx, rbx
  jg .L787
  lea rax, [rip + .Llit_7]
  mov qword ptr [rbp-240], rax
  mov rdi, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Vunac_x46_Base_x46_Diagnostic_x46_icFuel
  .L787:
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-248], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-256], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-248]
  mov qword ptr [rbp-248], 0
  mov rdx, [rbp-256]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  .L788:
  jmp .L786
  .L785:
  call rt_trap_impossible
  .L786:
  .L779:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Vunac_x46_Elab_x46_Match_x46_fallbackAltList_lam794
vuna_Vunac_x46_Elab_x46_Match_x46_fallbackAltList_lam794:
  push rbp
  mov rbp, rsp
  sub rsp, 256
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-256], 0
  mov qword ptr [rbp-16], rsi
  lea rax, [rip + .Llit_1]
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
  mov rax, 0
  mov qword ptr [rbp-72], rax
  mov rdi, 56
  call rt_alloc_fast
  mov qword ptr [rbp-80], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rdx, [rbp-80]
  mov qword ptr [rdx], rax
  mov rax, [rbp-32]
  mov rdx, [rbp-80]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-40]
  mov rdx, [rbp-80]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-48]
  mov rdx, [rbp-80]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-56]
  mov rdx, [rbp-80]
  mov qword ptr [rdx+32], rax
  mov rax, [rbp-64]
  mov rdx, [rbp-80]
  mov qword ptr [rdx+40], rax
  mov rax, [rbp-72]
  mov rdx, [rbp-80]
  mov qword ptr [rdx+48], rax
  mov rax, rdx
  mov qword ptr [rbp-80], 0
  mov qword ptr [rbp-88], rax
  mov rdi, rax
  mov qword ptr [rbp-88], 0
  call vuna_Vunac_x46_Frontend_x46_Ast_x46_detachedNodeRef
  mov qword ptr [rbp-96], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-104], rax
  mov rdx, rax
  mov qword ptr [rdx], 2
  mov rax, [rbp-96]
  mov qword ptr [rbp-96], 0
  mov rdx, [rbp-104]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-104], 0
  mov qword ptr [rbp-112], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-120], rax
  lea rax, [rip + .Llit_1]
  mov qword ptr [rbp-128], rax
  mov rax, 0
  mov qword ptr [rbp-136], rax
  mov rax, 0
  mov qword ptr [rbp-144], rax
  mov rax, 0
  mov qword ptr [rbp-152], rax
  mov rax, 0
  mov qword ptr [rbp-160], rax
  mov rax, 0
  mov qword ptr [rbp-168], rax
  mov rax, 0
  mov qword ptr [rbp-176], rax
  mov rdi, 56
  call rt_alloc_fast
  mov qword ptr [rbp-184], rax
  mov rax, [rbp-128]
  mov qword ptr [rbp-128], 0
  mov rdx, [rbp-184]
  mov qword ptr [rdx], rax
  mov rax, [rbp-136]
  mov rdx, [rbp-184]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-144]
  mov rdx, [rbp-184]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-152]
  mov rdx, [rbp-184]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-160]
  mov rdx, [rbp-184]
  mov qword ptr [rdx+32], rax
  mov rax, [rbp-168]
  mov rdx, [rbp-184]
  mov qword ptr [rdx+40], rax
  mov rax, [rbp-176]
  mov rdx, [rbp-184]
  mov qword ptr [rdx+48], rax
  mov rax, rdx
  mov qword ptr [rbp-184], 0
  mov qword ptr [rbp-192], rax
  mov rdi, rax
  mov qword ptr [rbp-192], 0
  call vuna_Vunac_x46_Frontend_x46_Ast_x46_detachedNodeRef
  mov qword ptr [rbp-200], rax
  call rt_alloc32
  mov qword ptr [rbp-208], rax
  mov rax, [rbp-112]
  mov qword ptr [rbp-112], 0
  mov rdx, [rbp-208]
  mov qword ptr [rdx], rax
  mov rax, [rbp-120]
  mov qword ptr [rbp-120], 0
  mov rdx, [rbp-208]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-200]
  mov qword ptr [rbp-200], 0
  mov rdx, [rbp-208]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-208], 0
  mov qword ptr [rbp-216], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-224], rax
  call rt_alloc32
  mov qword ptr [rbp-232], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-216]
  mov qword ptr [rbp-216], 0
  mov rdx, [rbp-232]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-224]
  mov qword ptr [rbp-224], 0
  mov rdx, [rbp-232]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-232], 0
  mov qword ptr [rbp-240], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-248], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-240]
  mov qword ptr [rbp-240], 0
  mov rdx, [rbp-248]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Elab_x46_Match_x46_fallbackAltList
vuna_Vunac_x46_Elab_x46_Match_x46_fallbackAltList:
  push rbp
  mov rbp, rsp
  sub rsp, 176
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  mov qword ptr [rbp-40], rcx
  mov qword ptr [rbp-48], r8
  mov qword ptr [rbp-56], r9
  .L789:
  mov rax, [rbp-56]
  test rax, rax
  jg .L790
  lea rax, [rip + .Llit_7]
  mov qword ptr [rbp-64], rax
  mov rdi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vunac_x46_Base_x46_Diagnostic_x46_icFuel
  .L790:
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-72], rax
  mov rdi, [rbp-32]
  mov qword ptr [rbp-32], 0
  call vuna_Vunac_x46_Elab_x46_Match_x46_filterFallback
  mov qword ptr [rbp-80], rax
  mov rdi, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov rsi, rax
  mov qword ptr [rbp-80], 0
  call vuna_Vunac_x46_Elab_x46_Match_x46_prepFallbacks
  mov qword ptr [rbp-88], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-96], rax
  cmp qword ptr [rbp-96], 0
  jne .L792
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-104], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-112], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-104]
  mov qword ptr [rbp-104], 0
  mov rdx, [rbp-112]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-112], 0
  jmp .L793
  .L792:
  mov rax, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov qword ptr [rbp-120], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-128], rax
  mov rax, [rbp-120]
  mov qword ptr [rbp-120], 0
  mov qword ptr [rbp-136], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-144], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-152], rax
  mov rax, [rbp-56]
  sub rax, 1
  mov qword ptr [rbp-160], rax
  mov rdi, [rbp-128]
  mov qword ptr [rbp-128], 0
  mov rsi, [rbp-136]
  mov qword ptr [rbp-136], 0
  mov rdx, [rbp-144]
  mov qword ptr [rbp-144], 0
  mov rcx, [rbp-152]
  mov qword ptr [rbp-152], 0
  mov r8, rax
  call vuna_Vunac_x46_Elab_x46_Match_x46_buildColumnExpr
  mov qword ptr [rbp-168], rax
  lea rax, [rip + vuna_static_vuna_Vunac_x46_Elab_x46_Match_x46_fallbackAltList_lam794_1]
  mov qword ptr [rbp-176], rax
  mov rdi, [rbp-168]
  mov qword ptr [rbp-168], 0
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vunac_x46_Base_x46_Check_x46_bind
  .L793:
  .L791:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Elab_x46_Match_x46_multiToExprWith_lam803
vuna_Vunac_x46_Elab_x46_Match_x46_multiToExprWith_lam803:
  push rbp
  mov rbp, rsp
  sub rsp, 48
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-48], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov qword ptr [rbp-24], rsi
  mov rdi, rax
  mov rsi, [rbp-24]
  call vuna_Vunac_x46_Elab_x46_Match_x46_wrapLambdas
  mov qword ptr [rbp-32], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-40], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-32]
  mov rdx, [rbp-40]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Elab_x46_Match_x46_multiToExprWith_lam802
vuna_Vunac_x46_Elab_x46_Match_x46_multiToExprWith_lam802:
  push rbp
  mov rbp, rsp
  sub rsp, 128
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-128], 0
  mov qword ptr [rbp-40], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov rax, [rdi+24]
  mov qword ptr [rbp-24], rax
  mov rax, [rdi+32]
  mov qword ptr [rbp-32], rax
  mov rax, rsi
  mov rdi, [rbp-32]
  call vuna_Vunac_x46_Elab_x46_Match_x46_paramNames
  mov qword ptr [rbp-48], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-56], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-64], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-72], rax
  mov rdi, [rbp-24]
  call vuna_Vunac_x46_Elab_x46_Match_x46_firstPatSpan
  mov qword ptr [rbp-80], rax
  mov rdi, [rbp-24]
  call vuna_Vunac_x46_Elab_x46_Match_x46_matrixOf
  mov qword ptr [rbp-88], rax
  mov rdi, rax
  call vuna_Vunac_x46_Elab_x46_Coverage_x46_coverageFuelFor
  mov qword ptr [rbp-96], rax
  mov rdi, [rbp-56]
  mov rsi, [rbp-64]
  mov rdx, [rbp-72]
  mov rcx, [rbp-80]
  mov r8, rax
  call vuna_Vunac_x46_Elab_x46_Match_x46_buildColumnExpr
  mov qword ptr [rbp-104], rax
  call rt_alloc32
  mov qword ptr [rbp-112], rax
  lea rax, [rip + vuna_Vunac_x46_Elab_x46_Match_x46_multiToExprWith_lam803]
  mov rdx, [rbp-112]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-112]
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-48]
  mov rdx, [rbp-112]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-120], rax
  mov rdi, [rbp-104]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vunac_x46_Base_x46_Check_x46_bind
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Elab_x46_Match_x46_multiToExprWith
vuna_Vunac_x46_Elab_x46_Match_x46_multiToExprWith:
  push rbp
  mov rbp, rsp
  sub rsp, 144
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  .L795:
  mov rdi, [rbp-32]
  call vuna_Vunac_x46_Elab_x46_Match_x46_arityOf
  mov qword ptr [rbp-40], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-48], rax
  cmp qword ptr [rbp-48], 0
  jne .L796
  call rt_alloc16
  mov qword ptr [rbp-56], rax
  mov rdx, rax
  mov qword ptr [rdx], 10
  mov qword ptr [rbp-64], rdx
  call rt_array_empty
  mov qword ptr [rbp-72], rax
  mov rdi, [rbp-64]
  mov rsi, rax
  call vuna_Vunac_x46_Base_x46_ErrorCatalog_x46_Elab_x46_tcMsg
  mov qword ptr [rbp-80], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-88], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-80]
  mov rdx, [rbp-88]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L797
  .L796:
  cmp qword ptr [rbp-48], 1
  jne .L798
  .L796x:
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov qword ptr [rbp-96], rax
  mov rdi, rax
  mov rsi, [rbp-32]
  call vuna_Vunac_x46_Elab_x46_Match_x46_clauseArityTooMany
  test rax, rax
  je .L800
  mov rdi, [rbp-32]
  call vuna_Vunac_x46_Elab_x46_Match_x46_firstPatSpan
  mov qword ptr [rbp-104], rax
  call rt_alloc16
  mov qword ptr [rbp-112], rax
  mov rdx, rax
  mov qword ptr [rdx], 4
  mov rax, rdx
  mov qword ptr [rbp-120], rax
  mov rdi, [rbp-104]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vunac_x46_Base_x46_ErrorCatalog_x46_Elab_x46_tcErr0
  .L800:
  mov rdi, [rbp-16]
  mov rsi, [rbp-24]
  mov rdx, [rbp-32]
  call vuna_Vunac_x46_Elab_x46_Match_x46_checkReachableWith
  mov qword ptr [rbp-128], rax
  mov rdi, 40
  call rt_alloc_fast
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-136], rax
  lea rax, [rip + vuna_Vunac_x46_Elab_x46_Match_x46_multiToExprWith_lam802]
  mov rdx, [rbp-136]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-136]
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-24]
  mov rdx, [rbp-136]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-32]
  mov rdx, [rbp-136]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-96]
  mov rdx, [rbp-136]
  mov qword ptr [rdx+32], rax
  mov rax, rdx
  mov qword ptr [rbp-144], rax
  mov rdi, [rbp-128]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vunac_x46_Base_x46_Check_x46_bind
  .L798:
  call rt_trap_impossible
  .L799:
  .L797:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Elab_x46_Match_x46_multiToExpr
vuna_Vunac_x46_Elab_x46_Match_x46_multiToExpr:
  push rbp
  mov rbp, rsp
  sub rsp, 48
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .p2align 4
  .L804:
  lea rax, [rip + rt_zero_ctor]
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
  jmp vuna_Vunac_x46_Elab_x46_Match_x46_multiToExprWith
.globl vuna_Vunac_x46_Elab_x46_Match_x46_multiToCaseExpr
vuna_Vunac_x46_Elab_x46_Match_x46_multiToCaseExpr:
  push rbp
  mov rbp, rsp
  sub rsp, 176
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  .L805:
  mov rdi, [rbp-24]
  call vuna_Vunac_x46_Elab_x46_Match_x46_arityOf
  mov qword ptr [rbp-40], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-48], rax
  cmp qword ptr [rbp-48], 0
  jne .L806
  mov rdi, [rbp-24]
  call vuna_Vunac_x46_Elab_x46_Match_x46_firstPatSpan
  mov qword ptr [rbp-56], rax
  call rt_alloc16
  mov qword ptr [rbp-64], rax
  mov rdx, rax
  mov qword ptr [rdx], 4
  mov rax, rdx
  mov qword ptr [rbp-72], rax
  mov rdi, [rbp-56]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vunac_x46_Base_x46_ErrorCatalog_x46_Elab_x46_tcErr0
  .L806:
  cmp qword ptr [rbp-48], 1
  jne .L808
  .L806x:
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov qword ptr [rbp-80], rax
  mov rdi, rax
  mov rsi, [rbp-24]
  call vuna_Vunac_x46_Elab_x46_Match_x46_clauseArityTooMany
  test rax, rax
  je .L810
  mov rdi, [rbp-24]
  call vuna_Vunac_x46_Elab_x46_Match_x46_firstPatSpan
  mov qword ptr [rbp-88], rax
  call rt_alloc16
  mov qword ptr [rbp-96], rax
  mov rdx, rax
  mov qword ptr [rdx], 4
  mov rax, rdx
  mov qword ptr [rbp-104], rax
  mov rdi, [rbp-88]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vunac_x46_Base_x46_ErrorCatalog_x46_Elab_x46_tcErr0
  .L810:
  mov rax, [rbp-16]
  mov qword ptr [rbp-112], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-120], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-128], rax
  lea rax, [rip + rt_zero_ctor]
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
  mov qword ptr [rbp-152], rdx
  mov rdi, [rbp-24]
  call vuna_Vunac_x46_Elab_x46_Match_x46_firstPatSpan
  mov qword ptr [rbp-160], rax
  mov rdi, [rbp-24]
  call vuna_Vunac_x46_Elab_x46_Match_x46_matrixOf
  mov qword ptr [rbp-168], rax
  mov rdi, rax
  call vuna_Vunac_x46_Elab_x46_Coverage_x46_coverageFuelFor
  mov qword ptr [rbp-176], rax
  mov rdi, [rbp-112]
  mov rsi, [rbp-120]
  mov rdx, [rbp-152]
  mov rcx, [rbp-160]
  mov r8, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vunac_x46_Elab_x46_Match_x46_buildColumnExpr
  .L808:
  call rt_trap_impossible
  .L809:
  .L807:
  mov rsp, rbp
  pop rbp
  ret
.section .note.GNU-stack,"",@progbits
