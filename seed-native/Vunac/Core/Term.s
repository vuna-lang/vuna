.intel_syntax noprefix
.section .rodata
.Llit_0:
  .quad 0
  .ascii ""
.Llit_1:
  .quad 1
  .ascii " "
.Llit_2:
  .quad 2
  .ascii "\\\""
.Llit_3:
  .quad 2
  .ascii "\\\\"
.Llit_4:
  .quad 2
  .ascii "\\n"
.Llit_5:
  .quad 2
  .ascii "\\t"
.Llit_6:
  .quad 2
  .ascii "\\r"
.Llit_7:
  .quad 1
  .ascii "\""
.Llit_8:
  .quad 3
  .ascii "if "
.Llit_9:
  .quad 6
  .ascii " then "
.Llit_10:
  .quad 6
  .ascii " else "
.Llit_11:
  .quad 4
  .ascii "True"
.Llit_12:
  .quad 5
  .ascii "False"
.Llit_13:
  .quad 5
  .ascii "case "
.Llit_14:
  .quad 4
  .ascii " of "
.Llit_15:
  .quad 6
  .ascii " with "
.Llit_16:
  .quad 1
  .ascii "."
.Llit_17:
  .quad 1
  .ascii "#"
.Llit_18:
  .quad 1
  .ascii "("
.Llit_19:
  .quad 1
  .ascii ")"
.Llit_20:
  .quad 1
  .ascii "\\"
.Llit_21:
  .quad 4
  .ascii " => "
.Llit_22:
  .quad 1
  .ascii "_"
.Llit_23:
  .quad 4
  .ascii " -> "
.Llit_24:
  .quad 1
  .ascii "{"
.Llit_25:
  .quad 3
  .ascii " : "
.Llit_26:
  .quad 5
  .ascii "} -> "
.Llit_27:
  .quad 5
  .ascii ") -> "
.Llit_28:
  .quad 4
  .ascii "Type"
.Llit_29:
  .quad 5
  .ascii "Type "
.Llit_30:
  .quad 1
  .ascii "?"
.Llit_31:
  .quad 3
  .ascii " | "
.section .text
.globl vuna_Vunac_x46_Core_x46_Term_x46_rigIsErased
vuna_Vunac_x46_Core_x46_Term_x46_rigIsErased:
  mov rax, 497
  mov [rip + rt_alloc_owner], rax
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L0:
  mov rdx, [rbp-16]
  mov rbx, [rdx]
  cmp rbx, 3
  jne .L1
  mov rax, 0
  jmp .L2
  .L1:
  cmp rbx, 2
  jne .L3
  .L1x:
  mov rax, 0
  jmp .L4
  .L3:
  cmp rbx, 1
  jne .L5
  .L3x:
  mov rax, 0
  jmp .L6
  .L5:
  test rbx, rbx
  jne .L7
  .L5x:
  mov rax, 1
  jmp .L8
  .L7:
  call rt_trap_impossible
  .L8:
  .L6:
  .L4:
  .L2:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Vunac_x46_Core_x46_Term_x46_rigIsLinear
vuna_Vunac_x46_Core_x46_Term_x46_rigIsLinear:
  mov rax, 498
  mov [rip + rt_alloc_owner], rax
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .p2align 4
  .L9:
  mov rdx, [rbp-16]
  mov rax, [rdx]
  mov qword ptr [rbp-32], rax
  cmp qword ptr [rbp-32], 1
  jne .L10
  mov rax, 1
  jmp .L11
  .L10:
  mov rax, 0
  .L11:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Core_x46_Term_x46_rigIsAtMost1
vuna_Vunac_x46_Core_x46_Term_x46_rigIsAtMost1:
  mov rax, 499
  mov [rip + rt_alloc_owner], rax
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .p2align 4
  .L12:
  mov rdx, [rbp-16]
  mov rax, [rdx]
  mov qword ptr [rbp-32], rax
  cmp qword ptr [rbp-32], 2
  jne .L13
  mov rax, 1
  jmp .L14
  .L13:
  mov rax, 0
  .L14:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Core_x46_Term_x46_rigOfBinder
vuna_Vunac_x46_Core_x46_Term_x46_rigOfBinder:
  mov rax, 500
  mov [rip + rt_alloc_owner], rax
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L15:
  mov rax, [rbp-16]
  test rax, rax
  je .L16
  lea rax, [rip + rt_zero_ctor]
  jmp .L17
  .L16:
  mov rax, [rbp-24]
  test rax, rax
  je .L18
  lea rax, [rip + rt_zero_ctor]
  jmp .L19
  .L18:
  call rt_alloc16
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov qword ptr [rdx], 3
  mov rax, rdx
  .L19:
  .L17:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Core_x46_Term_x46_rigAdd
vuna_Vunac_x46_Core_x46_Term_x46_rigAdd:
  mov rax, 501
  mov [rip + rt_alloc_owner], rax
  push rbp
  mov rbp, rsp
  sub rsp, 96
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L20:
  mov rdx, [rbp-16]
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 1
  jne .L21
  mov rdx, [rbp-24]
  mov rax, [rdx]
  mov qword ptr [rbp-56], rax
  cmp qword ptr [rbp-56], 1
  jne .L23
  call rt_alloc16
  mov qword ptr [rbp-64], rax
  mov rdx, rax
  mov qword ptr [rdx], 3
  mov rax, rdx
  jmp .L24
  .L23:
  cmp qword ptr [rbp-56], 0
  jne .L25
  .L23x:
  mov rax, [rbp-16]
  jmp .L26
  .L25:
  call rt_alloc16
  mov qword ptr [rbp-72], rax
  mov rdx, rax
  mov qword ptr [rdx], 3
  mov rax, rdx
  .L26:
  .L24:
  jmp .L22
  .L21:
  cmp qword ptr [rbp-40], 0
  jne .L27
  .L21x:
  mov rax, [rbp-24]
  jmp .L28
  .L27:
  mov rdx, [rbp-24]
  mov rax, [rdx]
  mov qword ptr [rbp-88], rax
  cmp qword ptr [rbp-88], 0
  jne .L29
  mov rax, [rbp-16]
  jmp .L30
  .L29:
  call rt_alloc16
  mov qword ptr [rbp-96], rax
  mov rdx, rax
  mov qword ptr [rdx], 3
  mov rax, rdx
  .L30:
  .L28:
  .L22:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Core_x46_Term_x46_rigScale
vuna_Vunac_x46_Core_x46_Term_x46_rigScale:
  mov rax, 502
  mov [rip + rt_alloc_owner], rax
  push rbx
  push r12
  push rbp
  mov rbp, rsp
  sub rsp, 128
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L31:
  mov rdx, [rbp-16]
  mov r12, [rdx]
  cmp r12, 3
  jne .L32
  mov rdx, [rbp-24]
  mov rax, [rdx]
  mov qword ptr [rbp-56], rax
  cmp qword ptr [rbp-56], 0
  jne .L34
  lea rax, [rip + rt_zero_ctor]
  jmp .L35
  .L34:
  call rt_alloc16
  mov qword ptr [rbp-64], rax
  mov rdx, rax
  mov qword ptr [rdx], 3
  mov rax, rdx
  .L35:
  jmp .L33
  .L32:
  cmp r12, 2
  jne .L36
  .L32x:
  mov rdx, [rbp-24]
  mov rbx, [rdx]
  cmp rbx, 3
  jne .L38
  call rt_alloc16
  mov qword ptr [rbp-88], rax
  mov rdx, rax
  mov qword ptr [rdx], 3
  mov rax, rdx
  jmp .L39
  .L38:
  cmp rbx, 2
  jne .L40
  .L38x:
  call rt_alloc16
  mov qword ptr [rbp-96], rax
  mov rdx, rax
  mov qword ptr [rdx], 2
  mov rax, rdx
  jmp .L41
  .L40:
  cmp rbx, 1
  jne .L42
  .L40x:
  call rt_alloc16
  mov qword ptr [rbp-104], rax
  mov rdx, rax
  mov qword ptr [rdx], 2
  mov rax, rdx
  jmp .L43
  .L42:
  test rbx, rbx
  jne .L44
  .L42x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L45
  .L44:
  call rt_trap_impossible
  .L45:
  .L43:
  .L41:
  .L39:
  jmp .L37
  .L36:
  cmp r12, 1
  jne .L46
  .L36x:
  mov rdx, [rbp-24]
  mov rax, [rdx]
  mov qword ptr [rbp-120], rax
  cmp qword ptr [rbp-120], 0
  jne .L48
  lea rax, [rip + rt_zero_ctor]
  jmp .L49
  .L48:
  mov rax, [rbp-24]
  .L49:
  jmp .L47
  .L46:
  test r12, r12
  jne .L50
  .L46x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L51
  .L50:
  call rt_trap_impossible
  .L51:
  .L47:
  .L37:
  .L33:
  mov rsp, rbp
  pop rbp
  pop r12
  pop rbx
  ret
.globl vuna_Vunac_x46_Core_x46_Term_x46_rigJoin
vuna_Vunac_x46_Core_x46_Term_x46_rigJoin:
  mov rax, 503
  mov [rip + rt_alloc_owner], rax
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 160
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L52:
  mov rdx, [rbp-16]
  mov rbx, [rdx]
  cmp rbx, 3
  jne .L53
  call rt_alloc16
  mov qword ptr [rbp-48], rax
  mov rdx, rax
  mov qword ptr [rdx], 3
  mov rax, rdx
  jmp .L54
  .L53:
  cmp rbx, 1
  jne .L55
  .L53x:
  mov rdx, [rbp-24]
  mov rax, [rdx]
  mov qword ptr [rbp-64], rax
  cmp qword ptr [rbp-64], 3
  jne .L57
  call rt_alloc16
  mov qword ptr [rbp-72], rax
  mov rdx, rax
  mov qword ptr [rdx], 3
  mov rax, rdx
  jmp .L58
  .L57:
  cmp qword ptr [rbp-64], 1
  jne .L59
  .L57x:
  call rt_alloc16
  mov qword ptr [rbp-80], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, rdx
  jmp .L60
  .L59:
  call rt_alloc16
  mov qword ptr [rbp-88], rax
  mov rdx, rax
  mov qword ptr [rdx], 2
  mov rax, rdx
  .L60:
  .L58:
  jmp .L56
  .L55:
  test rbx, rbx
  jne .L61
  .L55x:
  mov rdx, [rbp-24]
  mov rax, [rdx]
  mov qword ptr [rbp-104], rax
  cmp qword ptr [rbp-104], 3
  jne .L63
  call rt_alloc16
  mov qword ptr [rbp-112], rax
  mov rdx, rax
  mov qword ptr [rdx], 3
  mov rax, rdx
  jmp .L64
  .L63:
  cmp qword ptr [rbp-104], 0
  jne .L65
  .L63x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L66
  .L65:
  call rt_alloc16
  mov qword ptr [rbp-120], rax
  mov rdx, rax
  mov qword ptr [rdx], 2
  mov rax, rdx
  .L66:
  .L64:
  jmp .L62
  .L61:
  mov rdx, [rbp-24]
  mov rax, [rdx]
  mov qword ptr [rbp-136], rax
  cmp qword ptr [rbp-136], 3
  jne .L67
  call rt_alloc16
  mov qword ptr [rbp-144], rax
  mov rdx, rax
  mov qword ptr [rdx], 3
  mov rax, rdx
  jmp .L68
  .L67:
  call rt_alloc16
  mov qword ptr [rbp-152], rax
  mov rdx, rax
  mov qword ptr [rdx], 2
  mov rax, rdx
  .L68:
  .L62:
  .L56:
  .L54:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Vunac_x46_Core_x46_Term_x46_rigFits
vuna_Vunac_x46_Core_x46_Term_x46_rigFits:
  mov rax, 504
  mov [rip + rt_alloc_owner], rax
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 96
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L69:
  mov rdx, [rbp-16]
  mov rbx, [rdx]
  cmp rbx, 3
  jne .L70
  mov rax, 1
  jmp .L71
  .L70:
  cmp rbx, 2
  jne .L72
  .L70x:
  mov rdx, [rbp-24]
  mov rax, [rdx]
  mov qword ptr [rbp-56], rax
  cmp qword ptr [rbp-56], 3
  jne .L74
  mov rax, 1
  jmp .L75
  .L74:
  mov rax, 0
  .L75:
  xor rax, 1
  jmp .L73
  .L72:
  cmp rbx, 1
  jne .L76
  .L72x:
  mov rdx, [rbp-24]
  mov rax, [rdx]
  mov qword ptr [rbp-72], rax
  cmp qword ptr [rbp-72], 1
  jne .L78
  mov rax, 1
  jmp .L79
  .L78:
  mov rax, 0
  .L79:
  jmp .L77
  .L76:
  test rbx, rbx
  jne .L80
  .L76x:
  mov rdx, [rbp-24]
  mov rax, [rdx]
  mov qword ptr [rbp-88], rax
  cmp qword ptr [rbp-88], 0
  jne .L82
  mov rax, 1
  jmp .L83
  .L82:
  mov rax, 0
  .L83:
  jmp .L81
  .L80:
  call rt_trap_impossible
  .L81:
  .L77:
  .L73:
  .L71:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Vunac_x46_Core_x46_Term_x46_noArgRigs_lam84
vuna_Vunac_x46_Core_x46_Term_x46_noArgRigs_lam84:
  push rbp
  mov rbp, rsp
  sub rsp, 16
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], 0
  mov rax, rsi
  lea rax, [rip + rt_zero_ctor]
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Core_x46_Term_x46_noArgRigs
vuna_Vunac_x46_Core_x46_Term_x46_noArgRigs:
  mov rax, 505
  mov [rip + rt_alloc_owner], rax
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  lea rax, [rip + vuna_static_vuna_Vunac_x46_Core_x46_Term_x46_noArgRigs_lam84_1]
  mov qword ptr [rbp-16], rax
  call rt_alloc16
  mov qword ptr [rbp-24], rax
  mov rax, [rbp-16]
  mov rdx, [rbp-24]
  mov qword ptr [rdx], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Core_x46_Term_x46_levelToInt
vuna_Vunac_x46_Core_x46_Term_x46_levelToInt:
  mov rax, 506
  mov [rip + rt_alloc_owner], rax
  push rbp
  mov rbp, rsp
  sub rsp, 16
  mov qword ptr [rbp-8], 0
  .p2align 4
  .L85:
  mov rax, rdi
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Core_x46_Term_x46_levelZero
vuna_Vunac_x46_Core_x46_Term_x46_levelZero:
  mov rax, 507
  mov [rip + rt_alloc_owner], rax
  mov rax, 0
  ret
.globl vuna_Vunac_x46_Core_x46_Term_x46_levelSucc
vuna_Vunac_x46_Core_x46_Term_x46_levelSucc:
  mov rax, 508
  mov [rip + rt_alloc_owner], rax
  push rbp
  mov rbp, rsp
  sub rsp, 16
  mov qword ptr [rbp-8], 0
  .p2align 4
  .L86:
  mov rax, rdi
  add rax, 1
  shl rax, 1
  sar rax, 1
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Core_x46_Term_x46_levelMax
vuna_Vunac_x46_Core_x46_Term_x46_levelMax:
  mov rax, 509
  mov [rip + rt_alloc_owner], rax
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  .p2align 4
  .L87:
  cmp rdi, rsi
  jl .L88
  .L87x:
  mov rax, rdi
  jmp .L89
  .L88:
  mov rax, rsi
  .L89:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Core_x46_Term_x46_levelOfInt
vuna_Vunac_x46_Core_x46_Term_x46_levelOfInt:
  mov rax, 510
  mov [rip + rt_alloc_owner], rax
  push rbp
  mov rbp, rsp
  sub rsp, 16
  mov qword ptr [rbp-8], 0
  .p2align 4
  .L90:
  mov rax, rdi
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Core_x46_Term_x46_levelEq
vuna_Vunac_x46_Core_x46_Term_x46_levelEq:
  mov rax, 511
  mov [rip + rt_alloc_owner], rax
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  .p2align 4
  .L91:
  xor rax, rax
  cmp rdi, rsi
  sete al
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Core_x46_Term_x46_levelLt
vuna_Vunac_x46_Core_x46_Term_x46_levelLt:
  mov rax, 512
  mov [rip + rt_alloc_owner], rax
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  .p2align 4
  .L92:
  xor rax, rax
  cmp rdi, rsi
  setl al
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Core_x46_Term_x46_binderNameOf
vuna_Vunac_x46_Core_x46_Term_x46_binderNameOf:
  mov rax, 513
  mov [rip + rt_alloc_owner], rax
  push rbp
  mov rbp, rsp
  sub rsp, 48
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .p2align 4
  .L93:
  mov rax, [rbp-16]
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-32], rax
  mov rax, [rdx+8]
  mov rax, [rdx+16]
  mov rax, [rbp-32]
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Core_x46_Term_x46_binderRigOf
vuna_Vunac_x46_Core_x46_Term_x46_binderRigOf:
  mov rax, 514
  mov [rip + rt_alloc_owner], rax
  push rbp
  mov rbp, rsp
  sub rsp, 48
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .p2align 4
  .L94:
  mov rax, [rbp-16]
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov rax, [rdx+8]
  mov qword ptr [rbp-40], rax
  mov rax, [rdx+16]
  mov rax, [rbp-40]
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Core_x46_Term_x46_binderSpanOf
vuna_Vunac_x46_Core_x46_Term_x46_binderSpanOf:
  mov rax, 515
  mov [rip + rt_alloc_owner], rax
  push rbp
  mov rbp, rsp
  sub rsp, 48
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .p2align 4
  .L95:
  mov rax, [rbp-16]
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov rax, [rdx+8]
  mov rax, [rdx+16]
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Core_x46_Term_x46_binderPair
vuna_Vunac_x46_Core_x46_Term_x46_binderPair:
  mov rax, 516
  mov [rip + rt_alloc_owner], rax
  push rbp
  mov rbp, rsp
  sub rsp, 112
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L96:
  mov rax, [rbp-16]
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-32], rax
  mov rax, [rdx+8]
  mov rax, [rdx+16]
  mov rax, [rbp-32]
  mov qword ptr [rbp-56], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-64], rax
  mov rdx, rax
  mov rax, [rdx]
  mov rax, [rdx+8]
  mov qword ptr [rbp-80], rax
  mov rax, [rdx+16]
  mov rax, [rbp-80]
  mov qword ptr [rbp-96], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-104], rax
  mov rax, [rbp-56]
  mov rdx, [rbp-104]
  mov qword ptr [rdx], rax
  mov rax, [rbp-96]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Core_x46_Term_x46_binderPairs
vuna_Vunac_x46_Core_x46_Term_x46_binderPairs:
  mov rax, 517
  mov [rip + rt_alloc_owner], rax
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .p2align 4
  .L97:
  lea rax, [rip + vuna_static_vuna_gv_Vunac_x46_Core_x46_Term_x46_binderPair_1]
  mov qword ptr [rbp-24], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-32], rax
  mov rdi, [rbp-24]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Base_x46_Data_x46_List_x46_map
.globl vuna_Vunac_x46_Core_x46_Term_x46_binderOfPair
vuna_Vunac_x46_Core_x46_Term_x46_binderOfPair:
  mov rax, 518
  mov [rip + rt_alloc_owner], rax
  push rbp
  mov rbp, rsp
  sub rsp, 80
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L98:
  mov rax, [rbp-16]
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-32], rax
  mov rax, [rdx+8]
  mov qword ptr [rbp-40], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-48], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-56], rax
  mov rax, [rip + rt_caf_Vunac_x46_Base_x46_Loc_x46_spanEmpty]
  mov qword ptr [rbp-64], rax
  call rt_alloc32
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-48]
  mov rdx, [rbp-72]
  mov qword ptr [rdx], rax
  mov rax, [rbp-56]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-64]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Core_x46_Term_x46_bindersOfPairs
vuna_Vunac_x46_Core_x46_Term_x46_bindersOfPairs:
  mov rax, 519
  mov [rip + rt_alloc_owner], rax
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .p2align 4
  .L99:
  lea rax, [rip + vuna_static_vuna_gv_Vunac_x46_Core_x46_Term_x46_binderOfPair_1]
  mov qword ptr [rbp-24], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-32], rax
  mov rdi, [rbp-24]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Base_x46_Data_x46_List_x46_map
.globl vuna_Vunac_x46_Core_x46_Term_x46_defaultFuel
vuna_Vunac_x46_Core_x46_Term_x46_defaultFuel:
  mov rax, 520
  mov [rip + rt_alloc_owner], rax
  mov rax, 512
  ret
.globl vuna_Vunac_x46_Core_x46_Term_x46_flattenTermAppGo
vuna_Vunac_x46_Core_x46_Term_x46_flattenTermAppGo:
  mov rax, 521
  mov [rip + rt_alloc_owner], rax
  push rbp
  mov rbp, rsp
  sub rsp, 208
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-208], 0
  mov qword ptr [rbp-128], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L100:
  mov rax, [rbp-16]
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 17
  jne .L101
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-48], rax
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-56], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-64], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-72], rax
  mov rdx, rax
  mov qword ptr [rdx], 2
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-72], 0
  mov qword ptr [rbp-80], rax
  mov rdi, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov rsi, [rbp-24]
  mov qword ptr [rbp-24], 0
  call vuna_Base_x46_Data_x46_List_x46_append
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
  jmp .L102
  .L101:
  cmp qword ptr [rbp-40], 6
  jne .L103
  .L101x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-104], rax
  mov rax, [rdx+16]
  mov qword ptr [rbp-112], rax
  mov rax, [rdx+24]
  mov qword ptr [rbp-120], rax
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+32]
  mov rax, [rbp-104]
  mov qword ptr [rbp-16], rax
  mov rax, [rbp-112]
  mov qword ptr [rbp-136], rax
  mov rax, [rbp-120]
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
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-168], rax
  call rt_alloc32
  mov qword ptr [rbp-176], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-160]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-168]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-24], rdx
  jmp .L100
  .L103:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-184], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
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
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  .L104:
  .L102:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Core_x46_Term_x46_flattenTermApp
vuna_Vunac_x46_Core_x46_Term_x46_flattenTermApp:
  mov rax, 522
  mov [rip + rt_alloc_owner], rax
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .p2align 4
  .L105:
  mov rax, [rbp-16]
  mov qword ptr [rbp-24], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-32], rax
  mov rdi, [rbp-24]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vunac_x46_Core_x46_Term_x46_flattenTermAppGo
.globl vuna_Vunac_x46_Core_x46_Term_x46_spineOfType
vuna_Vunac_x46_Core_x46_Term_x46_spineOfType:
  mov rax, 523
  mov [rip + rt_alloc_owner], rax
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 272
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-272], 0
  mov qword ptr [rbp-152], 0
  mov qword ptr [rbp-144], 0
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-16], rdi
  .L106:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov rbx, rax
  cmp rbx, 2
  jne .L107
  mov rdx, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-48], rax
  lea rax, [rip + rt_zero_ctor]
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
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-64], 0
  jmp .L108
  .L107:
  cmp rbx, 17
  jne .L109
  .L107x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov qword ptr [rbp-72], rax
  mov qword ptr [rbp-24], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-80], rax
  mov rax, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov qword ptr [rbp-88], rax
  lea rax, [rip + vuna_static_vuna_gv_Base_x46_Data_x46_Tuple_x46_Ops_x46_firstOf_1]
  mov qword ptr [rbp-96], rax
  mov rax, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov qword ptr [rbp-104], rax
  mov rdi, [rbp-96]
  mov qword ptr [rbp-96], 0
  mov rsi, rax
  mov qword ptr [rbp-104], 0
  call vuna_Base_x46_Data_x46_List_x46_map
  mov qword ptr [rbp-112], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-120], rax
  mov rax, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov rdx, [rbp-120]
  mov qword ptr [rdx], rax
  mov rax, [rbp-112]
  mov qword ptr [rbp-112], 0
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-120], 0
  jmp .L110
  .L109:
  cmp rbx, 6
  jne .L111
  .L109x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov qword ptr [rbp-128], rax
  mov rax, [rdx+16]
  mov qword ptr [rbp-136], rax
  mov rax, [rdx+24]
  mov qword ptr [rbp-24], 0
  mov rax, [rdx+32]
  mov rdi, [rbp-128]
  mov qword ptr [rbp-128], 0
  call vuna_Vunac_x46_Core_x46_Term_x46_spineOfType
  mov qword ptr [rbp-160], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-168], rax
  mov qword ptr [rbp-160], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-176], rax
  mov rax, [rbp-168]
  mov qword ptr [rbp-168], 0
  mov qword ptr [rbp-184], rax
  mov rax, [rbp-176]
  mov qword ptr [rbp-176], 0
  mov qword ptr [rbp-192], rax
  mov rax, [rbp-136]
  mov qword ptr [rbp-136], 0
  mov qword ptr [rbp-200], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-208], rax
  call rt_alloc32
  mov qword ptr [rbp-216], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-200]
  mov qword ptr [rbp-200], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-208]
  mov qword ptr [rbp-208], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-216], 0
  mov qword ptr [rbp-224], rax
  mov rdi, [rbp-192]
  mov qword ptr [rbp-192], 0
  mov rsi, rax
  mov qword ptr [rbp-224], 0
  call vuna_Base_x46_Data_x46_List_x46_append
  mov qword ptr [rbp-232], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-240], rax
  mov rax, [rbp-184]
  mov qword ptr [rbp-184], 0
  mov rdx, [rbp-240]
  mov qword ptr [rdx], rax
  mov rax, [rbp-232]
  mov qword ptr [rbp-232], 0
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-240], 0
  jmp .L112
  .L111:
  lea rax, [rip + .Llit_0]
  mov qword ptr [rbp-248], rax
  lea rax, [rip + rt_zero_ctor]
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
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  .L112:
  .L110:
  .L108:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Vunac_x46_Core_x46_Term_x46_resultSpine
vuna_Vunac_x46_Core_x46_Term_x46_resultSpine:
  mov rax, 524
  mov [rip + rt_alloc_owner], rax
  push rbp
  mov rbp, rsp
  sub rsp, 80
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-80], 0
  mov qword ptr [rbp-72], 0
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-16], rdi
  .L113:
  mov rax, [rbp-16]
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-32], rax
  cmp qword ptr [rbp-32], 4
  jne .L114
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov rax, [rdx+16]
  mov rax, [rdx+24]
  mov rax, [rdx+32]
  mov qword ptr [rbp-24], 0
  mov rax, [rdx+40]
  mov qword ptr [rbp-16], rax
  jmp .L113
  .L114:
  mov rdi, [rbp-16]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vunac_x46_Core_x46_Term_x46_spineOfType
.globl vuna_Vunac_x46_Core_x46_Term_x46_termSizeCap
vuna_Vunac_x46_Core_x46_Term_x46_termSizeCap:
  mov rax, 525
  mov [rip + rt_alloc_owner], rax
  mov rax, 1000000
  ret
.globl vuna_Vunac_x46_Core_x46_Term_x46_termSizeArgTerms
vuna_Vunac_x46_Core_x46_Term_x46_termSizeArgTerms:
  mov rax, 526
  mov [rip + rt_alloc_owner], rax
  push rbp
  mov rbp, rsp
  sub rsp, 96
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-72], 0
  mov qword ptr [rbp-16], rdi
  .L116:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-32], rax
  cmp qword ptr [rbp-32], 1
  jne .L117
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov qword ptr [rbp-40], rax
  mov qword ptr [rbp-24], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-48], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-56], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-64], rax
  mov qword ptr [rbp-56], 0
  mov rax, [rdx+8]
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-80], rax
  mov rdi, [rbp-48]
  mov qword ptr [rbp-48], 0
  call vuna_Vunac_x46_Core_x46_Term_x46_termSizeArgTerms
  mov qword ptr [rbp-88], rax
  call rt_alloc32
  mov qword ptr [rbp-96], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-96], 0
  jmp .L118
  .L117:
  cmp qword ptr [rbp-32], 0
  jne .L119
  .L117x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L120
  .L119:
  call rt_trap_impossible
  .L120:
  .L118:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Core_x46_Term_x46_metaLookup
vuna_Vunac_x46_Core_x46_Term_x46_metaLookup:
  mov rax, 527
  mov [rip + rt_alloc_owner], rax
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .p2align 4
  .L121:
  mov rdi, [rip + rt_caf_Eq_e3b81211eb806eeb_Core_x36_46_x36_Int]
  mov rsi, [rbp-16]
  mov rdx, [rbp-24]
  mov rsp, rbp
  pop rbp
  jmp vuna_Base_x46_Container_x46_HashMap_x46_lookup_x36_s9334
.globl vuna_Vunac_x46_Core_x46_Term_x46_solsEmpty
vuna_Vunac_x46_Core_x46_Term_x46_solsEmpty:
  mov rax, 528
  mov [rip + rt_alloc_owner], rax
  push rbp
  mov rbp, rsp
  sub rsp, 64
  mov qword ptr [rbp-8], 0
  mov rax, [rip + rt_caf_Eq_e3b81211eb806eeb_Core_x36_46_x36_Int]
  mov qword ptr [rbp-16], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-24], rax
  mov rdi, [rbp-16]
  mov rsi, rax
  call vuna_Base_x46_Container_x46_HashMap_x46_fromList_x36_s9335
  mov qword ptr [rbp-32], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-40], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-48], rax
  call rt_alloc32
  mov qword ptr [rbp-56], rax
  mov rax, [rbp-32]
  mov rdx, [rbp-56]
  mov qword ptr [rdx], rax
  mov rax, [rbp-40]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-48]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Core_x46_Term_x46_solsOf
vuna_Vunac_x46_Core_x46_Term_x46_solsOf:
  mov rax, 529
  mov [rip + rt_alloc_owner], rax
  push rbp
  mov rbp, rsp
  sub rsp, 64
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  .L122:
  mov rax, [rbp-16]
  mov qword ptr [rbp-40], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-48], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-56], rax
  call rt_alloc32
  mov qword ptr [rbp-64], rax
  mov rax, [rbp-40]
  mov rdx, [rbp-64]
  mov qword ptr [rdx], rax
  mov rax, [rbp-48]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-56]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Core_x46_Term_x46_depthInRuns
vuna_Vunac_x46_Core_x46_Term_x46_depthInRuns:
  mov rax, 530
  mov [rip + rt_alloc_owner], rax
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 96
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], 0
  mov rbx, rdi
  mov qword ptr [rbp-24], rsi
  .L123:
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 1
  jne .L124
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
  jg .L126
  mov rax, [rbp-80]
  mov qword ptr [rbp-88], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-96], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-88]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-96], 0
  jmp .L127
  .L126:
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-24], rax
  jmp .L123
  .L127:
  jmp .L125
  .L124:
  cmp qword ptr [rbp-40], 0
  jne .L128
  .L124x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L129
  .L128:
  call rt_trap_impossible
  .L129:
  .L125:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Vunac_x46_Core_x46_Term_x46_solsDepthAt
vuna_Vunac_x46_Core_x46_Term_x46_solsDepthAt:
  mov rax, 531
  mov [rip + rt_alloc_owner], rax
  push rbp
  mov rbp, rsp
  sub rsp, 64
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .p2align 4
  .L130:
  mov rax, [rbp-24]
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov rax, [rdx+8]
  mov rax, [rdx+16]
  mov qword ptr [rbp-56], rax
  mov rdi, [rbp-16]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vunac_x46_Core_x46_Term_x46_depthInRuns
.globl vuna_Vunac_x46_Core_x46_Term_x46_solsLookup
vuna_Vunac_x46_Core_x46_Term_x46_solsLookup:
  mov rax, 532
  mov [rip + rt_alloc_owner], rax
  push rbp
  mov rbp, rsp
  sub rsp, 64
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L131:
  mov rax, [rbp-24]
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  mov rax, [rdx+8]
  mov rax, [rdx+16]
  mov rdi, [rip + rt_caf_Eq_e3b81211eb806eeb_Core_x36_46_x36_Int]
  mov rsi, [rbp-16]
  mov rdx, [rbp-40]
  mov rsp, rbp
  pop rbp
  jmp vuna_Base_x46_Container_x46_HashMap_x46_lookup_x36_s9334
.globl vuna_Vunac_x46_Core_x46_Term_x46_solsCons
vuna_Vunac_x46_Core_x46_Term_x46_solsCons:
  mov rax, 533
  mov [rip + rt_alloc_owner], rax
  push rbp
  mov rbp, rsp
  sub rsp, 144
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  .L132:
  mov rax, [rbp-32]
  mov qword ptr [rbp-40], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-48], rax
  mov rax, [rdx+8]
  mov qword ptr [rbp-56], rax
  mov rax, [rdx+16]
  mov qword ptr [rbp-64], rax
  mov rdi, [rip + rt_caf_Eq_e3b81211eb806eeb_Core_x36_46_x36_Int]
  mov rsi, [rbp-16]
  mov rdx, [rbp-24]
  mov rcx, [rbp-48]
  call vuna_Base_x46_Container_x46_HashMap_x46_insert_x36_s9336
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-80], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-88], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-96], rax
  mov rax, [rbp-80]
  mov rdx, [rbp-96]
  mov qword ptr [rdx], rax
  mov rax, [rbp-88]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-104], rdx
  mov rax, [rbp-56]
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
  mov rax, [rbp-64]
  mov qword ptr [rbp-136], rax
  call rt_alloc32
  mov qword ptr [rbp-144], rax
  mov rax, [rbp-72]
  mov rdx, [rbp-144]
  mov qword ptr [rdx], rax
  mov rax, [rbp-128]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-136]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Core_x46_Term_x46_metaScanBound
vuna_Vunac_x46_Core_x46_Term_x46_metaScanBound:
  mov rax, 534
  mov [rip + rt_alloc_owner], rax
  mov rax, 262144
  ret
.globl vuna_Vunac_x46_Core_x46_Term_x46_termGlobalNameAt
vuna_Vunac_x46_Core_x46_Term_x46_termGlobalNameAt:
  mov rax, 535
  mov [rip + rt_alloc_owner], rax
  push rbp
  mov rbp, rsp
  sub rsp, 112
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L133:
  mov rax, [rbp-24]
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 17
  jne .L134
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-48], rax
  mov rax, [rdx+16]
  mov rax, [rbp-48]
  mov qword ptr [rbp-64], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-72], rax
  call rt_alloc32
  mov qword ptr [rbp-80], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-64]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-72]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  jmp .L135
  .L134:
  cmp qword ptr [rbp-40], 2
  jne .L136
  .L134x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-96], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-104], rax
  call rt_alloc32
  mov qword ptr [rbp-112], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-96]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-104]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  jmp .L137
  .L136:
  mov rax, [rbp-16]
  .L137:
  .L135:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Core_x46_Term_x46_defLookup
vuna_Vunac_x46_Core_x46_Term_x46_defLookup:
  mov rax, 536
  mov [rip + rt_alloc_owner], rax
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .p2align 4
  .L138:
  mov rdi, [rip + rt_caf_Eq_e3b81211eb806eeb_Core_x36_46_x36_String]
  mov rsi, [rbp-16]
  mov rdx, [rbp-24]
  mov rsp, rbp
  pop rbp
  jmp vuna_Base_x46_Container_x46_HashMap_x46_lookup_x36_s9332
.globl vuna_Vunac_x46_Core_x46_Term_x46_metaAt
vuna_Vunac_x46_Core_x46_Term_x46_metaAt:
  mov rax, 537
  mov [rip + rt_alloc_owner], rax
  push rbp
  mov rbp, rsp
  sub rsp, 64
  mov qword ptr [rbp-8], 0
  mov rax, rsi
  mov qword ptr [rbp-32], rdx
  .L139:
  mov rax, [rbp-32]
  mov qword ptr [rbp-40], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-48], rax
  cmp qword ptr [rbp-48], 1
  jne .L140
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov qword ptr [rbp-56], rax
  xor rax, rax
  mov r11, rdi
  mov r10, [rbp-56]
  cmp r11, r10
  sete al
  jmp .L141
  .L140:
  mov rax, 0
  .L141:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Core_x46_Term_x46_lamMarkOf
vuna_Vunac_x46_Core_x46_Term_x46_lamMarkOf:
  mov rax, 538
  mov [rip + rt_alloc_owner], rax
  push rbp
  mov rbp, rsp
  sub rsp, 80
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L142:
  mov rax, [rbp-16]
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-32], rax
  cmp qword ptr [rbp-32], 1
  jne .L143
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov qword ptr [rbp-48], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-56], rax
  mov rax, [rdx+8]
  mov rax, [rdx+16]
  mov rax, [rbp-56]
  jmp .L144
  .L143:
  cmp qword ptr [rbp-32], 0
  jne .L145
  .L143x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L146
  .L145:
  call rt_trap_impossible
  .L146:
  .L144:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Core_x46_Term_x46_lamBinderTyOf
vuna_Vunac_x46_Core_x46_Term_x46_lamBinderTyOf:
  mov rax, 539
  mov [rip + rt_alloc_owner], rax
  push rbp
  mov rbp, rsp
  sub rsp, 160
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L147:
  mov rax, [rbp-16]
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-32], rax
  cmp qword ptr [rbp-32], 1
  jne .L148
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov qword ptr [rbp-48], rax
  mov rdx, rax
  mov rax, [rdx]
  mov rax, [rdx+8]
  mov qword ptr [rbp-64], rax
  mov rax, [rdx+16]
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-80], rax
  mov rax, [rbp-72]
  mov qword ptr [rbp-88], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-96], rax
  mov rax, [rbp-80]
  mov rdx, [rbp-96]
  mov qword ptr [rdx], rax
  mov rax, [rbp-88]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-104], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-112], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-104]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L149
  .L148:
  cmp qword ptr [rbp-32], 0
  jne .L150
  .L148x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L151
  .L150:
  call rt_trap_impossible
  .L151:
  .L149:
  mov qword ptr [rbp-120], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-128], rax
  cmp qword ptr [rbp-128], 0
  jne .L152
  lea rax, [rip + rt_zero_ctor]
  jmp .L153
  .L152:
  cmp qword ptr [rbp-128], 1
  jne .L154
  .L152x:
  mov rdx, [rbp-120]
  mov rax, [rdx+8]
  mov qword ptr [rbp-144], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-152], rax
  mov rax, [rdx+8]
  mov rax, [rbp-152]
  jmp .L155
  .L154:
  call rt_trap_impossible
  .L155:
  .L153:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Core_x46_Term_x46_lamResultTyOf
vuna_Vunac_x46_Core_x46_Term_x46_lamResultTyOf:
  mov rax, 540
  mov [rip + rt_alloc_owner], rax
  push rbp
  mov rbp, rsp
  sub rsp, 160
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L156:
  mov rax, [rbp-16]
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-32], rax
  cmp qword ptr [rbp-32], 1
  jne .L157
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov qword ptr [rbp-48], rax
  mov rdx, rax
  mov rax, [rdx]
  mov rax, [rdx+8]
  mov qword ptr [rbp-64], rax
  mov rax, [rdx+16]
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-80], rax
  mov rax, [rbp-72]
  mov qword ptr [rbp-88], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-96], rax
  mov rax, [rbp-80]
  mov rdx, [rbp-96]
  mov qword ptr [rdx], rax
  mov rax, [rbp-88]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-104], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-112], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-104]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L158
  .L157:
  cmp qword ptr [rbp-32], 0
  jne .L159
  .L157x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L160
  .L159:
  call rt_trap_impossible
  .L160:
  .L158:
  mov qword ptr [rbp-120], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-128], rax
  cmp qword ptr [rbp-128], 0
  jne .L161
  lea rax, [rip + rt_zero_ctor]
  jmp .L162
  .L161:
  cmp qword ptr [rbp-128], 1
  jne .L163
  .L161x:
  mov rdx, [rbp-120]
  mov rax, [rdx+8]
  mov qword ptr [rbp-144], rax
  mov rdx, rax
  mov rax, [rdx]
  mov rax, [rdx+8]
  jmp .L164
  .L163:
  call rt_trap_impossible
  .L164:
  .L162:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Core_x46_Term_x46_lamTyOf
vuna_Vunac_x46_Core_x46_Term_x46_lamTyOf:
  mov rax, 541
  mov [rip + rt_alloc_owner], rax
  push rbp
  mov rbp, rsp
  sub rsp, 160
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L165:
  mov rdx, [rbp-16]
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 0
  jne .L166
  mov rdx, [rbp-24]
  mov rax, [rdx]
  mov qword ptr [rbp-56], rax
  cmp qword ptr [rbp-56], 0
  jne .L168
  lea rax, [rip + rt_zero_ctor]
  jmp .L169
  .L168:
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-64], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-80], rax
  call rt_alloc32
  mov qword ptr [rbp-88], rax
  mov rax, [rbp-64]
  mov rdx, [rbp-88]
  mov qword ptr [rdx], rax
  mov rax, [rbp-72]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-80]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-96], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-104], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-96]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  .L169:
  jmp .L167
  .L166:
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-112], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-120], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-128], rax
  call rt_alloc32
  mov qword ptr [rbp-136], rax
  mov rax, [rbp-112]
  mov rdx, [rbp-136]
  mov qword ptr [rdx], rax
  mov rax, [rbp-120]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-128]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-144], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-152], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-144]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  .L167:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Core_x46_Term_x46_markLamLinear
vuna_Vunac_x46_Core_x46_Term_x46_markLamLinear:
  mov rax, 542
  mov [rip + rt_alloc_owner], rax
  push rbp
  mov rbp, rsp
  sub rsp, 272
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L170:
  mov rax, [rbp-16]
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-32], rax
  cmp qword ptr [rbp-32], 1
  jne .L171
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov qword ptr [rbp-48], rax
  mov rdx, rax
  mov rax, [rdx]
  mov rax, [rdx+8]
  mov qword ptr [rbp-64], rax
  mov rax, [rdx+16]
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-80], rax
  mov rax, [rbp-72]
  mov qword ptr [rbp-88], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-96], rax
  mov rax, [rbp-80]
  mov rdx, [rbp-96]
  mov qword ptr [rdx], rax
  mov rax, [rbp-88]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-104], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-112], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-104]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L172
  .L171:
  cmp qword ptr [rbp-32], 0
  jne .L173
  .L171x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L174
  .L173:
  call rt_trap_impossible
  .L174:
  .L172:
  mov qword ptr [rbp-120], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-128], rax
  cmp qword ptr [rbp-128], 0
  jne .L175
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-136], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-144], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-152], rax
  mov rax, [rbp-136]
  mov rdx, [rbp-152]
  mov qword ptr [rdx], rax
  mov rax, [rbp-144]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L176
  .L175:
  cmp qword ptr [rbp-128], 1
  jne .L177
  .L175x:
  mov rdx, [rbp-120]
  mov rax, [rdx+8]
  jmp .L178
  .L177:
  call rt_trap_impossible
  .L178:
  .L176:
  mov qword ptr [rbp-168], rax
  call rt_alloc16
  mov qword ptr [rbp-176], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov qword ptr [rbp-184], rdx
  mov rax, [rbp-168]
  mov qword ptr [rbp-192], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-200], rax
  mov rax, [rdx+8]
  mov rax, [rbp-200]
  mov qword ptr [rbp-216], rax
  mov rax, [rbp-168]
  mov qword ptr [rbp-224], rax
  mov rdx, rax
  mov rax, [rdx]
  mov rax, [rdx+8]
  mov qword ptr [rbp-248], rax
  call rt_alloc32
  mov qword ptr [rbp-256], rax
  mov rax, [rbp-184]
  mov rdx, [rbp-256]
  mov qword ptr [rdx], rax
  mov rax, [rbp-216]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-248]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-264], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-272], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-264]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_gv_Vunac_x46_Core_x46_Term_x46_substMetasAlt
vuna_gv_Vunac_x46_Core_x46_Term_x46_substMetasAlt:
  mov rdi, rsi
  mov rsi, rdx
  mov rdx, rcx
  mov rcx, r8
  jmp vuna_Vunac_x46_Core_x46_Term_x46_substMetasAlt
.globl vuna_Vunac_x46_Core_x46_Term_x46_substMetasFuel
vuna_Vunac_x46_Core_x46_Term_x46_substMetasFuel:
  mov rax, 543
  mov [rip + rt_alloc_owner], rax
  push rbx
  push r12
  push rbp
  mov rbp, rsp
  sub rsp, 1424
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-1424], 0
  mov qword ptr [rbp-1416], 0
  mov qword ptr [rbp-1408], 0
  mov qword ptr [rbp-1400], 0
  mov qword ptr [rbp-1392], 0
  mov qword ptr [rbp-1384], 0
  mov qword ptr [rbp-1376], 0
  mov qword ptr [rbp-1368], 0
  mov qword ptr [rbp-1360], 0
  mov qword ptr [rbp-1352], 0
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-16], 0
  mov r12, rdi
  mov qword ptr [rbp-24], rsi
  mov rbx, rdx
  mov qword ptr [rbp-40], rcx
  .L179:
  test r12, r12
  jg .L180
  .L179x:
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  jmp .L181
  .L180:
  mov rax, [rbp-40]
  mov qword ptr [rbp-48], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-56], rax
  cmp qword ptr [rbp-56], 1
  jne .L182
  mov rdx, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-64], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-72], rax
  mov rax, rbx
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-80], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-88], rax
  mov rax, [rbp-72]
  mov rax, [rax+8]
  cmp rax, 2
  jne .L184
  mov rsi, [rbp-80]
  mov rdx, [rbp-88]
  mov rdi, [rbp-72]
  mov r11, [rdi]
  call r11
  jmp .L185
  .L184:
  mov rax, [rbp-88]
  push rax
  mov rax, [rbp-80]
  push rax
  mov rdx, rsp
  mov rsi, 2
  mov rdi, [rbp-72]
  call rt_apply
  add rsp, 16
  .L185:
  mov qword ptr [rbp-96], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-104], rax
  cmp qword ptr [rbp-104], 0
  jne .L186
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  jmp .L187
  .L186:
  cmp qword ptr [rbp-104], 1
  jne .L188
  .L186x:
  mov rdx, [rbp-96]
  mov qword ptr [rbp-96], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-112], rax
  sub r12, 1
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], rax
  mov rax, [rbp-112]
  mov qword ptr [rbp-40], rax
  jmp .L179
  .L188:
  call rt_trap_impossible
  .L189:
  .L187:
  jmp .L183
  .L182:
  cmp qword ptr [rbp-56], 4
  jne .L190
  .L182x:
  mov rdx, [rbp-48]
  mov rax, [rdx+8]
  mov qword ptr [rbp-120], rax
  mov rax, [rdx+16]
  mov qword ptr [rbp-128], rax
  mov rax, [rdx+24]
  mov qword ptr [rbp-136], rax
  mov rax, [rdx+32]
  mov qword ptr [rbp-144], rax
  mov qword ptr [rbp-48], 0
  mov rax, [rdx+40]
  mov qword ptr [rbp-152], rax
  mov rax, [rbp-120]
  mov qword ptr [rbp-120], 0
  mov qword ptr [rbp-160], rax
  mov rax, [rbp-128]
  mov qword ptr [rbp-168], rax
  mov rax, [rbp-136]
  mov qword ptr [rbp-136], 0
  mov qword ptr [rbp-176], rax
  mov rax, r12
  sub rax, 1
  mov qword ptr [rbp-184], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-192], rax
  mov rax, rbx
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-200], rax
  mov rax, [rbp-144]
  mov qword ptr [rbp-144], 0
  mov qword ptr [rbp-208], rax
  mov rdi, [rbp-184]
  mov rsi, [rbp-192]
  mov qword ptr [rbp-192], 0
  mov rdx, [rbp-200]
  mov rcx, rax
  mov qword ptr [rbp-208], 0
  call vuna_Vunac_x46_Core_x46_Term_x46_substMetasFuel
  mov qword ptr [rbp-216], rax
  mov rax, r12
  sub rax, 1
  mov qword ptr [rbp-224], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-232], rax
  mov rax, rbx
  add rax, 1
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-240], rax
  mov rax, [rbp-152]
  mov qword ptr [rbp-152], 0
  mov qword ptr [rbp-248], rax
  mov rdi, [rbp-224]
  mov rsi, [rbp-232]
  mov qword ptr [rbp-232], 0
  mov rdx, [rbp-240]
  mov rcx, rax
  mov qword ptr [rbp-248], 0
  call vuna_Vunac_x46_Core_x46_Term_x46_substMetasFuel
  mov qword ptr [rbp-256], rax
  mov rdi, 48
  call rt_alloc_fast
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-264], rax
  mov rdx, rax
  mov qword ptr [rdx], 4
  mov rax, [rbp-160]
  mov qword ptr [rbp-160], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-168]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-176]
  mov qword ptr [rbp-176], 0
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-216]
  mov qword ptr [rbp-216], 0
  mov qword ptr [rdx+32], rax
  mov rax, [rbp-256]
  mov qword ptr [rbp-256], 0
  mov qword ptr [rdx+40], rax
  mov rax, rdx
  mov qword ptr [rbp-264], 0
  jmp .L191
  .L190:
  cmp qword ptr [rbp-56], 5
  jne .L192
  .L190x:
  mov rdx, [rbp-48]
  mov rax, [rdx+8]
  mov qword ptr [rbp-272], rax
  mov rax, [rdx+16]
  mov qword ptr [rbp-280], rax
  mov rax, [rdx+24]
  mov qword ptr [rbp-288], rax
  mov rax, [rdx+32]
  mov qword ptr [rbp-296], rax
  mov qword ptr [rbp-48], 0
  mov rax, [rdx+40]
  mov qword ptr [rbp-304], rax
  mov rax, [rbp-272]
  mov qword ptr [rbp-272], 0
  mov qword ptr [rbp-312], rax
  mov rax, [rbp-280]
  mov qword ptr [rbp-280], 0
  mov qword ptr [rbp-320], rax
  mov rax, r12
  sub rax, 1
  mov qword ptr [rbp-328], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-336], rax
  mov rax, rbx
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-344], rax
  mov rax, [rbp-288]
  mov qword ptr [rbp-288], 0
  mov qword ptr [rbp-352], rax
  mov rdi, [rbp-328]
  mov rsi, [rbp-336]
  mov qword ptr [rbp-336], 0
  mov rdx, [rbp-344]
  mov rcx, rax
  mov qword ptr [rbp-352], 0
  call vuna_Vunac_x46_Core_x46_Term_x46_substMetasSlot
  mov qword ptr [rbp-360], rax
  mov rax, [rbp-296]
  mov qword ptr [rbp-296], 0
  mov qword ptr [rbp-368], rax
  mov rax, r12
  sub rax, 1
  mov qword ptr [rbp-376], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-384], rax
  mov rax, rbx
  add rax, 1
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-392], rax
  mov rax, [rbp-304]
  mov qword ptr [rbp-304], 0
  mov qword ptr [rbp-400], rax
  mov rdi, [rbp-376]
  mov rsi, [rbp-384]
  mov qword ptr [rbp-384], 0
  mov rdx, [rbp-392]
  mov rcx, rax
  mov qword ptr [rbp-400], 0
  call vuna_Vunac_x46_Core_x46_Term_x46_substMetasFuel
  mov qword ptr [rbp-408], rax
  mov rdi, 48
  call rt_alloc_fast
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-416], rax
  mov rdx, rax
  mov qword ptr [rdx], 5
  mov rax, [rbp-312]
  mov qword ptr [rbp-312], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-320]
  mov qword ptr [rbp-320], 0
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-360]
  mov qword ptr [rbp-360], 0
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-368]
  mov qword ptr [rbp-368], 0
  mov qword ptr [rdx+32], rax
  mov rax, [rbp-408]
  mov qword ptr [rbp-408], 0
  mov qword ptr [rdx+40], rax
  mov rax, rdx
  mov qword ptr [rbp-416], 0
  jmp .L193
  .L192:
  cmp qword ptr [rbp-56], 6
  jne .L194
  .L192x:
  mov rdx, [rbp-48]
  mov rax, [rdx+8]
  mov qword ptr [rbp-424], rax
  mov rax, [rdx+16]
  mov qword ptr [rbp-432], rax
  mov rax, [rdx+24]
  mov qword ptr [rbp-440], rax
  mov qword ptr [rbp-48], 0
  mov rax, [rdx+32]
  mov qword ptr [rbp-448], rax
  mov rax, r12
  sub rax, 1
  mov qword ptr [rbp-456], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-464], rax
  mov rax, rbx
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-472], rax
  mov rax, [rbp-424]
  mov qword ptr [rbp-424], 0
  mov qword ptr [rbp-480], rax
  mov rdi, [rbp-456]
  mov rsi, [rbp-464]
  mov qword ptr [rbp-464], 0
  mov rdx, [rbp-472]
  mov rcx, rax
  mov qword ptr [rbp-480], 0
  call vuna_Vunac_x46_Core_x46_Term_x46_substMetasFuel
  mov qword ptr [rbp-488], rax
  mov rax, r12
  sub rax, 1
  mov qword ptr [rbp-496], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-504], rax
  mov rax, rbx
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-512], rax
  mov rax, [rbp-432]
  mov qword ptr [rbp-432], 0
  mov qword ptr [rbp-520], rax
  mov rdi, [rbp-496]
  mov rsi, [rbp-504]
  mov qword ptr [rbp-504], 0
  mov rdx, [rbp-512]
  mov rcx, rax
  mov qword ptr [rbp-520], 0
  call vuna_Vunac_x46_Core_x46_Term_x46_substMetasFuel
  mov qword ptr [rbp-528], rax
  mov rax, [rbp-440]
  mov qword ptr [rbp-440], 0
  mov qword ptr [rbp-536], rax
  mov rax, [rbp-448]
  mov qword ptr [rbp-448], 0
  mov qword ptr [rbp-544], rax
  mov rdi, 40
  call rt_alloc_fast
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-552], rax
  mov rdx, rax
  mov qword ptr [rdx], 6
  mov rax, [rbp-488]
  mov qword ptr [rbp-488], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-528]
  mov qword ptr [rbp-528], 0
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-536]
  mov qword ptr [rbp-536], 0
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-544]
  mov qword ptr [rbp-544], 0
  mov qword ptr [rdx+32], rax
  mov rax, rdx
  mov qword ptr [rbp-552], 0
  jmp .L195
  .L194:
  cmp qword ptr [rbp-56], 7
  jne .L196
  .L194x:
  mov rdx, [rbp-48]
  mov rax, [rdx+8]
  mov qword ptr [rbp-560], rax
  mov qword ptr [rbp-48], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-568], rax
  mov rax, [rbp-560]
  mov qword ptr [rbp-560], 0
  mov qword ptr [rbp-576], rax
  mov rax, r12
  sub rax, 1
  mov qword ptr [rbp-584], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-592], rax
  mov rax, rbx
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-600], rax
  mov rax, [rbp-568]
  mov qword ptr [rbp-568], 0
  mov qword ptr [rbp-608], rax
  mov rdi, [rbp-584]
  mov rsi, [rbp-592]
  mov qword ptr [rbp-592], 0
  mov rdx, [rbp-600]
  mov rcx, rax
  mov qword ptr [rbp-608], 0
  call vuna_Vunac_x46_Core_x46_Term_x46_substMetasArgs
  mov qword ptr [rbp-616], rax
  call rt_alloc32
  mov qword ptr [rbp-624], rax
  mov rdx, rax
  mov qword ptr [rdx], 7
  mov rax, [rbp-576]
  mov qword ptr [rbp-576], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-616]
  mov qword ptr [rbp-616], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-624], 0
  jmp .L197
  .L196:
  cmp qword ptr [rbp-56], 8
  jne .L198
  .L196x:
  mov rdx, [rbp-48]
  mov rax, [rdx+8]
  mov qword ptr [rbp-632], rax
  mov qword ptr [rbp-48], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-640], rax
  mov rax, [rbp-632]
  mov qword ptr [rbp-632], 0
  mov qword ptr [rbp-648], rax
  mov rax, r12
  sub rax, 1
  mov qword ptr [rbp-656], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-664], rax
  mov rax, rbx
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-672], rax
  mov rax, [rbp-640]
  mov qword ptr [rbp-640], 0
  mov qword ptr [rbp-680], rax
  mov rdi, [rbp-656]
  mov rsi, [rbp-664]
  mov qword ptr [rbp-664], 0
  mov rdx, [rbp-672]
  mov rcx, rax
  mov qword ptr [rbp-680], 0
  call vuna_Vunac_x46_Core_x46_Term_x46_substMetasArgs
  mov qword ptr [rbp-688], rax
  call rt_alloc32
  mov qword ptr [rbp-696], rax
  mov rdx, rax
  mov qword ptr [rdx], 8
  mov rax, [rbp-648]
  mov qword ptr [rbp-648], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-688]
  mov qword ptr [rbp-688], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-696], 0
  jmp .L199
  .L198:
  cmp qword ptr [rbp-56], 17
  jne .L200
  .L198x:
  mov rdx, [rbp-48]
  mov rax, [rdx+8]
  mov qword ptr [rbp-704], rax
  mov qword ptr [rbp-48], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-712], rax
  mov rax, [rbp-704]
  mov qword ptr [rbp-704], 0
  mov qword ptr [rbp-720], rax
  mov rax, r12
  sub rax, 1
  mov qword ptr [rbp-728], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-736], rax
  mov rax, rbx
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-744], rax
  mov rax, [rbp-712]
  mov qword ptr [rbp-712], 0
  mov qword ptr [rbp-752], rax
  mov rdi, [rbp-728]
  mov rsi, [rbp-736]
  mov qword ptr [rbp-736], 0
  mov rdx, [rbp-744]
  mov rcx, rax
  mov qword ptr [rbp-752], 0
  call vuna_Vunac_x46_Core_x46_Term_x46_substMetasArgs
  mov qword ptr [rbp-760], rax
  call rt_alloc32
  mov qword ptr [rbp-768], rax
  mov rdx, rax
  mov qword ptr [rdx], 17
  mov rax, [rbp-720]
  mov qword ptr [rbp-720], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-760]
  mov qword ptr [rbp-760], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-768], 0
  jmp .L201
  .L200:
  cmp qword ptr [rbp-56], 10
  jne .L202
  .L200x:
  mov rdx, [rbp-48]
  mov rax, [rdx+8]
  mov qword ptr [rbp-776], rax
  mov rax, [rdx+16]
  mov qword ptr [rbp-784], rax
  mov rax, [rdx+24]
  mov qword ptr [rbp-792], rax
  mov rax, [rdx+32]
  mov qword ptr [rbp-800], rax
  mov qword ptr [rbp-48], 0
  mov rax, [rdx+40]
  mov qword ptr [rbp-808], rax
  mov rax, r12
  sub rax, 1
  mov qword ptr [rbp-816], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-824], rax
  mov rax, rbx
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-832], rax
  mov rax, [rbp-776]
  mov qword ptr [rbp-776], 0
  mov qword ptr [rbp-840], rax
  mov rdi, [rbp-816]
  mov rsi, [rbp-824]
  mov qword ptr [rbp-824], 0
  mov rdx, [rbp-832]
  mov rcx, rax
  mov qword ptr [rbp-840], 0
  call vuna_Vunac_x46_Core_x46_Term_x46_substMetasFuel
  mov qword ptr [rbp-848], rax
  mov rax, [rbp-784]
  mov qword ptr [rbp-784], 0
  mov qword ptr [rbp-856], rax
  mov rax, [rbp-792]
  mov qword ptr [rbp-792], 0
  mov qword ptr [rbp-864], rax
  mov rax, [rbp-800]
  mov qword ptr [rbp-872], rax
  mov rax, [rbp-808]
  mov qword ptr [rbp-880], rax
  mov rdi, 48
  call rt_alloc_fast
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-888], rax
  mov rdx, rax
  mov qword ptr [rdx], 10
  mov rax, [rbp-848]
  mov qword ptr [rbp-848], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-856]
  mov qword ptr [rbp-856], 0
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-864]
  mov qword ptr [rbp-864], 0
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-872]
  mov qword ptr [rdx+32], rax
  mov rax, [rbp-880]
  mov qword ptr [rdx+40], rax
  mov rax, rdx
  mov qword ptr [rbp-888], 0
  jmp .L203
  .L202:
  cmp qword ptr [rbp-56], 11
  jne .L204
  .L202x:
  mov rdx, [rbp-48]
  mov rax, [rdx+8]
  mov qword ptr [rbp-896], rax
  mov rax, [rdx+16]
  mov qword ptr [rbp-904], rax
  mov rax, [rdx+24]
  mov qword ptr [rbp-912], rax
  mov rax, [rdx+32]
  mov qword ptr [rbp-920], rax
  mov qword ptr [rbp-48], 0
  mov rax, [rdx+40]
  mov qword ptr [rbp-928], rax
  mov rax, r12
  sub rax, 1
  mov qword ptr [rbp-936], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-944], rax
  mov rax, rbx
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-952], rax
  mov rax, [rbp-896]
  mov qword ptr [rbp-896], 0
  mov qword ptr [rbp-960], rax
  mov rdi, [rbp-936]
  mov rsi, [rbp-944]
  mov qword ptr [rbp-944], 0
  mov rdx, [rbp-952]
  mov rcx, rax
  mov qword ptr [rbp-960], 0
  call vuna_Vunac_x46_Core_x46_Term_x46_substMetasFuel
  mov qword ptr [rbp-968], rax
  mov rax, [rbp-904]
  mov qword ptr [rbp-904], 0
  mov qword ptr [rbp-976], rax
  mov rax, [rbp-912]
  mov qword ptr [rbp-984], rax
  mov rax, [rbp-920]
  mov qword ptr [rbp-920], 0
  mov qword ptr [rbp-992], rax
  mov rax, r12
  sub rax, 1
  mov qword ptr [rbp-1000], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-1008], rax
  mov rax, rbx
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-1016], rax
  mov rdi, [rbp-912]
  mov qword ptr [rbp-912], 0
  call vuna_Base_x46_Data_x46_List_x46_lengthInt
  mov qword ptr [rbp-1024], rax
  mov rdi, rax
  mov qword ptr [rbp-1024], 0
  call rt_nat_from_int
  mov qword ptr [rbp-1032], rax
  mov rdi, rax
  call rt_nat_to_int
  mov qword ptr [rbp-1040], rax
  mov rdi, [rbp-1016]
  mov rsi, rax
  call rt_add
  mov qword ptr [rbp-1048], rax
  mov rax, [rbp-928]
  mov qword ptr [rbp-928], 0
  mov qword ptr [rbp-1056], rax
  mov rdi, [rbp-1000]
  mov rsi, [rbp-1008]
  mov qword ptr [rbp-1008], 0
  mov rdx, [rbp-1048]
  mov rcx, rax
  mov qword ptr [rbp-1056], 0
  call vuna_Vunac_x46_Core_x46_Term_x46_substMetasFuel
  mov qword ptr [rbp-1064], rax
  mov rdi, 48
  call rt_alloc_fast
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-1072], rax
  mov rdx, rax
  mov qword ptr [rdx], 11
  mov rax, [rbp-968]
  mov qword ptr [rbp-968], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-976]
  mov qword ptr [rbp-976], 0
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-984]
  mov qword ptr [rbp-984], 0
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-992]
  mov qword ptr [rbp-992], 0
  mov qword ptr [rdx+32], rax
  mov rax, [rbp-1064]
  mov qword ptr [rbp-1064], 0
  mov qword ptr [rdx+40], rax
  mov rax, rdx
  mov qword ptr [rbp-1072], 0
  jmp .L205
  .L204:
  cmp qword ptr [rbp-56], 9
  jne .L206
  .L204x:
  mov rdx, [rbp-48]
  mov rax, [rdx+8]
  mov qword ptr [rbp-1080], rax
  mov qword ptr [rbp-48], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-1088], rax
  mov rax, r12
  sub rax, 1
  mov qword ptr [rbp-1096], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-1104], rax
  mov rax, rbx
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-1112], rax
  mov rax, [rbp-1080]
  mov qword ptr [rbp-1080], 0
  mov qword ptr [rbp-1120], rax
  mov rdi, [rbp-1096]
  mov rsi, [rbp-1104]
  mov qword ptr [rbp-1104], 0
  mov rdx, [rbp-1112]
  mov rcx, rax
  mov qword ptr [rbp-1120], 0
  call vuna_Vunac_x46_Core_x46_Term_x46_substMetasFuel
  mov qword ptr [rbp-1128], rax
  lea rax, [rip + vuna_static_vuna_gv_Vunac_x46_Core_x46_Term_x46_substMetasAlt_4]
  mov qword ptr [rbp-1136], rax
  mov rax, r12
  sub rax, 1
  mov qword ptr [rbp-1144], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-1152], rax
  mov rax, rbx
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-1160], rax
  mov rax, [rbp-1136]
  mov rax, [rax+8]
  cmp rax, 3
  jne .L208
  mov rsi, [rbp-1144]
  mov rdx, [rbp-1152]
  mov qword ptr [rbp-1152], 0
  mov rcx, [rbp-1160]
  mov rdi, [rbp-1136]
  mov qword ptr [rbp-1136], 0
  mov r11, [rdi]
  call r11
  jmp .L209
  .L208:
  sub rsp, 8
  mov rax, [rbp-1160]
  push rax
  mov rax, [rbp-1152]
  push rax
  mov rax, [rbp-1144]
  push rax
  mov rdx, rsp
  mov rsi, 3
  mov rdi, [rbp-1136]
  call rt_apply
  add rsp, 32
  .L209:
  mov qword ptr [rbp-1168], rax
  mov rax, [rbp-1088]
  mov qword ptr [rbp-1088], 0
  mov qword ptr [rbp-1176], rax
  mov rdi, [rbp-1168]
  mov qword ptr [rbp-1168], 0
  mov rsi, rax
  mov qword ptr [rbp-1176], 0
  call vuna_Base_x46_Data_x46_List_x46_map
  mov qword ptr [rbp-1184], rax
  call rt_alloc32
  mov qword ptr [rbp-1192], rax
  mov rdx, rax
  mov qword ptr [rdx], 9
  mov rax, [rbp-1128]
  mov qword ptr [rbp-1128], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1184]
  mov qword ptr [rbp-1184], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-1192], 0
  jmp .L207
  .L206:
  cmp qword ptr [rbp-56], 15
  jne .L210
  .L206x:
  mov rdx, [rbp-48]
  mov rax, [rdx+8]
  mov qword ptr [rbp-1200], rax
  mov rax, [rdx+16]
  mov qword ptr [rbp-1208], rax
  mov qword ptr [rbp-48], 0
  mov rax, [rdx+24]
  mov qword ptr [rbp-1216], rax
  mov rax, r12
  sub rax, 1
  mov qword ptr [rbp-1224], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-1232], rax
  mov rax, rbx
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-1240], rax
  mov rax, [rbp-1200]
  mov qword ptr [rbp-1200], 0
  mov qword ptr [rbp-1248], rax
  mov rdi, [rbp-1224]
  mov rsi, [rbp-1232]
  mov qword ptr [rbp-1232], 0
  mov rdx, [rbp-1240]
  mov rcx, rax
  mov qword ptr [rbp-1248], 0
  call vuna_Vunac_x46_Core_x46_Term_x46_substMetasFuel
  mov qword ptr [rbp-1256], rax
  mov rax, r12
  sub rax, 1
  mov qword ptr [rbp-1264], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-1272], rax
  mov rax, rbx
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-1280], rax
  mov rax, [rbp-1208]
  mov qword ptr [rbp-1208], 0
  mov qword ptr [rbp-1288], rax
  mov rdi, [rbp-1264]
  mov rsi, [rbp-1272]
  mov qword ptr [rbp-1272], 0
  mov rdx, [rbp-1280]
  mov rcx, rax
  mov qword ptr [rbp-1288], 0
  call vuna_Vunac_x46_Core_x46_Term_x46_substMetasFuel
  mov qword ptr [rbp-1296], rax
  mov rax, r12
  sub rax, 1
  mov qword ptr [rbp-1304], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-1312], rax
  mov rax, rbx
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-1320], rax
  mov rax, [rbp-1216]
  mov qword ptr [rbp-1216], 0
  mov qword ptr [rbp-1328], rax
  mov rdi, [rbp-1304]
  mov rsi, [rbp-1312]
  mov qword ptr [rbp-1312], 0
  mov rdx, [rbp-1320]
  mov rcx, rax
  mov qword ptr [rbp-1328], 0
  call vuna_Vunac_x46_Core_x46_Term_x46_substMetasFuel
  mov qword ptr [rbp-1336], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-1344], rax
  mov rdx, rax
  mov qword ptr [rdx], 15
  mov rax, [rbp-1256]
  mov qword ptr [rbp-1256], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1296]
  mov qword ptr [rbp-1296], 0
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-1336]
  mov qword ptr [rbp-1336], 0
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  mov qword ptr [rbp-1344], 0
  jmp .L211
  .L210:
  cmp qword ptr [rbp-56], 12
  jne .L212
  .L210x:
  mov rdx, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rax, [rdx+8]
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  jmp .L213
  .L212:
  cmp qword ptr [rbp-56], 18
  jne .L214
  .L212x:
  mov rdx, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rax, [rdx+8]
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  jmp .L215
  .L214:
  cmp qword ptr [rbp-56], 13
  jne .L216
  .L214x:
  mov rdx, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rax, [rdx+8]
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  jmp .L217
  .L216:
  cmp qword ptr [rbp-56], 14
  jne .L218
  .L216x:
  mov rdx, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rax, [rdx+8]
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  jmp .L219
  .L218:
  cmp qword ptr [rbp-56], 16
  jne .L220
  .L218x:
  mov rdx, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rax, [rdx+8]
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  jmp .L221
  .L220:
  cmp qword ptr [rbp-56], 0
  jne .L222
  .L220x:
  mov rdx, [rbp-48]
  mov rax, [rdx+8]
  mov rax, [rdx+16]
  mov qword ptr [rbp-48], 0
  mov rax, [rdx+24]
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  jmp .L223
  .L222:
  cmp qword ptr [rbp-56], 2
  jne .L224
  .L222x:
  mov rdx, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rax, [rdx+8]
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  jmp .L225
  .L224:
  cmp qword ptr [rbp-56], 3
  jne .L226
  .L224x:
  mov rdx, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rax, [rdx+8]
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  jmp .L227
  .L226:
  call rt_trap_impossible
  .L227:
  .L225:
  .L223:
  .L221:
  .L219:
  .L217:
  .L215:
  .L213:
  .L211:
  .L207:
  .L205:
  .L203:
  .L201:
  .L199:
  .L197:
  .L195:
  .L193:
  .L191:
  .L183:
  .L181:
  mov rsp, rbp
  pop rbp
  pop r12
  pop rbx
  ret
.globl vuna_Vunac_x46_Core_x46_Term_x46_substMetasArgs
vuna_Vunac_x46_Core_x46_Term_x46_substMetasArgs:
  mov rax, 544
  mov [rip + rt_alloc_owner], rax
  push rbp
  mov rbp, rsp
  sub rsp, 144
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  mov qword ptr [rbp-40], rcx
  .L228:
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-48], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-56], rax
  cmp qword ptr [rbp-56], 1
  jne .L229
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
  mov qword ptr [rbp-80], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-96], rax
  mov rdi, [rbp-16]
  mov rsi, [rbp-24]
  mov rdx, [rbp-32]
  mov rcx, [rbp-88]
  mov qword ptr [rbp-88], 0
  call vuna_Vunac_x46_Core_x46_Term_x46_substMetasFuel
  mov qword ptr [rbp-104], rax
  mov rax, [rbp-96]
  mov qword ptr [rbp-96], 0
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
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-120], 0
  mov qword ptr [rbp-128], rax
  mov rdi, [rbp-16]
  mov rsi, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rdx, [rbp-32]
  mov rcx, [rbp-72]
  mov qword ptr [rbp-72], 0
  call vuna_Vunac_x46_Core_x46_Term_x46_substMetasArgs
  mov qword ptr [rbp-136], rax
  call rt_alloc32
  mov qword ptr [rbp-144], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-128]
  mov qword ptr [rbp-128], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-136]
  mov qword ptr [rbp-136], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-144], 0
  jmp .L230
  .L229:
  cmp qword ptr [rbp-56], 0
  jne .L231
  .L229x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L232
  .L231:
  call rt_trap_impossible
  .L232:
  .L230:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Core_x46_Term_x46_substMetasSlot
vuna_Vunac_x46_Core_x46_Term_x46_substMetasSlot:
  mov rax, 545
  mov [rip + rt_alloc_owner], rax
  push rbp
  mov rbp, rsp
  sub rsp, 256
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  mov qword ptr [rbp-40], rcx
  .L233:
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-48], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-56], rax
  cmp qword ptr [rbp-56], 1
  jne .L234
  mov rdx, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-72], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-80], rax
  mov rax, [rdx+8]
  mov qword ptr [rbp-88], rax
  mov qword ptr [rbp-72], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-96], rax
  mov rax, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov qword ptr [rbp-104], rax
  mov rax, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov qword ptr [rbp-112], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-120], rax
  cmp qword ptr [rbp-120], 1
  jne .L236
  mov rdx, [rbp-112]
  mov qword ptr [rbp-112], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-128], rax
  mov rdi, [rbp-16]
  mov rsi, [rbp-24]
  mov rdx, [rbp-32]
  mov rcx, rax
  mov qword ptr [rbp-128], 0
  call vuna_Vunac_x46_Core_x46_Term_x46_substMetasFuel
  mov qword ptr [rbp-136], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-144], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-136]
  mov qword ptr [rbp-136], 0
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-144], 0
  jmp .L237
  .L236:
  cmp qword ptr [rbp-120], 0
  jne .L238
  .L236x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L239
  .L238:
  call rt_trap_impossible
  .L239:
  .L237:
  mov qword ptr [rbp-152], rax
  mov rax, [rbp-96]
  mov qword ptr [rbp-96], 0
  mov qword ptr [rbp-160], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-168], rax
  cmp qword ptr [rbp-168], 1
  jne .L240
  mov rdx, [rbp-160]
  mov qword ptr [rbp-160], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-176], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-184], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-192], rax
  mov rax, [rbp-32]
  add rax, 1
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-200], rax
  mov rax, [rbp-176]
  mov qword ptr [rbp-176], 0
  mov qword ptr [rbp-208], rax
  mov rdi, [rbp-184]
  mov rsi, [rbp-192]
  mov qword ptr [rbp-192], 0
  mov rdx, [rbp-200]
  mov rcx, rax
  mov qword ptr [rbp-208], 0
  call vuna_Vunac_x46_Core_x46_Term_x46_substMetasFuel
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
  jmp .L241
  .L240:
  cmp qword ptr [rbp-168], 0
  jne .L242
  .L240x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L243
  .L242:
  call rt_trap_impossible
  .L243:
  .L241:
  mov qword ptr [rbp-232], rax
  call rt_alloc32
  mov qword ptr [rbp-240], rax
  mov rax, [rbp-104]
  mov qword ptr [rbp-104], 0
  mov rdx, [rbp-240]
  mov qword ptr [rdx], rax
  mov rax, [rbp-152]
  mov qword ptr [rbp-152], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-232]
  mov qword ptr [rbp-232], 0
  mov qword ptr [rdx+16], rax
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
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-256], 0
  jmp .L235
  .L234:
  cmp qword ptr [rbp-56], 0
  jne .L244
  .L234x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L245
  .L244:
  call rt_trap_impossible
  .L245:
  .L235:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Core_x46_Term_x46_substMetasAlt
vuna_Vunac_x46_Core_x46_Term_x46_substMetasAlt:
  mov rax, 546
  mov [rip + rt_alloc_owner], rax
  push rbp
  mov rbp, rsp
  sub rsp, 176
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-176], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  mov qword ptr [rbp-40], rcx
  .L246:
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-48], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-56], rax
  mov rax, [rdx+8]
  mov qword ptr [rbp-64], rax
  mov qword ptr [rbp-48], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-80], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-88], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-96], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-104], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-112], rax
  mov rdi, [rbp-64]
  mov qword ptr [rbp-64], 0
  call vuna_Base_x46_Data_x46_List_x46_lengthInt
  mov qword ptr [rbp-120], rax
  mov rdi, rax
  mov qword ptr [rbp-120], 0
  call rt_nat_from_int
  mov qword ptr [rbp-128], rax
  mov rdi, rax
  call rt_nat_to_int
  mov qword ptr [rbp-136], rax
  mov rdi, [rbp-112]
  mov rsi, rax
  call rt_add
  mov qword ptr [rbp-144], rax
  mov rax, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov qword ptr [rbp-152], rax
  mov rdi, [rbp-96]
  mov rsi, [rbp-104]
  mov qword ptr [rbp-104], 0
  mov rdx, [rbp-144]
  mov rcx, rax
  mov qword ptr [rbp-152], 0
  call vuna_Vunac_x46_Core_x46_Term_x46_substMetasFuel
  mov qword ptr [rbp-160], rax
  call rt_alloc32
  mov qword ptr [rbp-168], rax
  mov rax, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov rdx, [rbp-168]
  mov qword ptr [rdx], rax
  mov rax, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-160]
  mov qword ptr [rbp-160], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Core_x46_Term_x46_substMetasFuelMax
vuna_Vunac_x46_Core_x46_Term_x46_substMetasFuelMax:
  mov rax, 547
  mov [rip + rt_alloc_owner], rax
  mov rax, 1000000
  ret
.globl vuna_Vunac_x46_Core_x46_Term_x46_freeVarAt
vuna_Vunac_x46_Core_x46_Term_x46_freeVarAt:
  mov rax, 548
  mov [rip + rt_alloc_owner], rax
  push rbp
  mov rbp, rsp
  sub rsp, 64
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-24], rsi
  .L247:
  mov rax, [rbp-24]
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 0
  jne .L248
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov rax, [rdx+16]
  mov qword ptr [rbp-56], rax
  mov rax, [rdx+24]
  xor rax, rax
  mov r11, [rbp-56]
  cmp r11, rdi
  setge al
  jmp .L249
  .L248:
  mov rax, 0
  .L249:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Core_x46_Term_x46_negativeVarAt
vuna_Vunac_x46_Core_x46_Term_x46_negativeVarAt:
  mov rax, 549
  mov [rip + rt_alloc_owner], rax
  push rbp
  mov rbp, rsp
  sub rsp, 64
  mov qword ptr [rbp-8], 0
  mov rax, rdi
  mov qword ptr [rbp-24], rsi
  .L250:
  mov rax, [rbp-24]
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 0
  jne .L251
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov rax, [rdx+16]
  mov qword ptr [rbp-56], rax
  mov rax, [rdx+24]
  xor rax, rax
  mov r11, [rbp-56]
  test r11, r11
  setl al
  jmp .L252
  .L251:
  mov rax, 0
  .L252:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Core_x46_Term_x46_isTypeValue
vuna_Vunac_x46_Core_x46_Term_x46_isTypeValue:
  mov rax, 550
  mov [rip + rt_alloc_owner], rax
  push rbp
  mov rbp, rsp
  sub rsp, 48
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .p2align 4
  .L253:
  mov rax, [rbp-16]
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-32], rax
  cmp qword ptr [rbp-32], 0
  jne .L254
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov rax, 1
  jmp .L255
  .L254:
  mov rax, 0
  .L255:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Core_x46_Term_x46_typeLevelOf
vuna_Vunac_x46_Core_x46_Term_x46_typeLevelOf:
  mov rax, 551
  mov [rip + rt_alloc_owner], rax
  push rbp
  mov rbp, rsp
  sub rsp, 64
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L256:
  mov rax, [rbp-16]
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-32], rax
  cmp qword ptr [rbp-32], 0
  jne .L257
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov qword ptr [rbp-48], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-56], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-48]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L258
  .L257:
  lea rax, [rip + rt_zero_ctor]
  .L258:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Core_x46_Term_x46_showBinders
vuna_Vunac_x46_Core_x46_Term_x46_showBinders:
  mov rax, 552
  mov [rip + rt_alloc_owner], rax
  push rbp
  mov rbp, rsp
  sub rsp, 80
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-72], 0
  mov qword ptr [rbp-16], rdi
  .L259:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-32], rax
  cmp qword ptr [rbp-32], 1
  jne .L260
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov qword ptr [rbp-40], rax
  mov qword ptr [rbp-24], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-48], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-56], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-64], rax
  mov qword ptr [rbp-56], 0
  mov rax, [rdx+8]
  lea rax, [rip + .Llit_1]
  mov qword ptr [rbp-80], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov rsi, rax
  mov rdi, [rbp-80]
  mov qword ptr [rbp-80], 0
  call rt_str_concat
  mov qword ptr [rbp-80], rax
  mov rdi, [rbp-48]
  mov qword ptr [rbp-48], 0
  call vuna_Vunac_x46_Core_x46_Term_x46_showBinders
  mov rsi, rax
  mov rdi, [rbp-80]
  mov qword ptr [rbp-80], 0
  call rt_str_concat
  mov qword ptr [rbp-80], rax
  jmp .L261
  .L260:
  cmp qword ptr [rbp-32], 0
  jne .L262
  .L260x:
  lea rax, [rip + .Llit_0]
  jmp .L263
  .L262:
  call rt_trap_impossible
  .L263:
  .L261:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Core_x46_Term_x46_showCoreChars
vuna_Vunac_x46_Core_x46_Term_x46_showCoreChars:
  mov rax, 553
  mov [rip + rt_alloc_owner], rax
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 176
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-16], rdi
  .L264:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-32], rax
  cmp qword ptr [rbp-32], 1
  jne .L265
  mov rdx, [rbp-24]
  mov rbx, [rdx+8]
  mov qword ptr [rbp-24], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-48], rax
  cmp rbx, 34
  jne .L267
  lea rax, [rip + .Llit_2]
  mov qword ptr [rbp-56], rax
  mov rdi, [rbp-48]
  mov qword ptr [rbp-48], 0
  call vuna_Vunac_x46_Core_x46_Term_x46_showCoreChars
  mov qword ptr [rbp-64], rax
  mov rdi, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp rt_str_concat
  .L267:
  cmp rbx, 92
  jne .L269
  .L267x:
  lea rax, [rip + .Llit_3]
  mov qword ptr [rbp-72], rax
  mov rdi, [rbp-48]
  mov qword ptr [rbp-48], 0
  call vuna_Vunac_x46_Core_x46_Term_x46_showCoreChars
  mov qword ptr [rbp-80], rax
  mov rdi, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp rt_str_concat
  .L269:
  cmp rbx, 10
  jne .L271
  .L269x:
  lea rax, [rip + .Llit_4]
  mov qword ptr [rbp-88], rax
  mov rdi, [rbp-48]
  mov qword ptr [rbp-48], 0
  call vuna_Vunac_x46_Core_x46_Term_x46_showCoreChars
  mov qword ptr [rbp-96], rax
  mov rdi, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp rt_str_concat
  .L271:
  cmp rbx, 9
  jne .L273
  .L271x:
  lea rax, [rip + .Llit_5]
  mov qword ptr [rbp-104], rax
  mov rdi, [rbp-48]
  mov qword ptr [rbp-48], 0
  call vuna_Vunac_x46_Core_x46_Term_x46_showCoreChars
  mov qword ptr [rbp-112], rax
  mov rdi, [rbp-104]
  mov qword ptr [rbp-104], 0
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp rt_str_concat
  .L273:
  cmp rbx, 13
  jne .L275
  .L273x:
  lea rax, [rip + .Llit_6]
  mov qword ptr [rbp-120], rax
  mov rdi, [rbp-48]
  mov qword ptr [rbp-48], 0
  call vuna_Vunac_x46_Core_x46_Term_x46_showCoreChars
  mov qword ptr [rbp-128], rax
  mov rdi, [rbp-120]
  mov qword ptr [rbp-120], 0
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp rt_str_concat
  .L275:
  mov qword ptr [rbp-136], rbx
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-144], rax
  call rt_alloc32
  mov qword ptr [rbp-152], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov qword ptr [rdx+8], rbx
  mov rax, [rbp-144]
  mov qword ptr [rbp-144], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-152], 0
  mov qword ptr [rbp-160], rax
  mov rdi, rax
  mov qword ptr [rbp-160], 0
  call rt_strPack
  mov qword ptr [rbp-168], rax
  mov rdi, [rbp-48]
  mov qword ptr [rbp-48], 0
  call vuna_Vunac_x46_Core_x46_Term_x46_showCoreChars
  mov qword ptr [rbp-176], rax
  mov rdi, [rbp-168]
  mov qword ptr [rbp-168], 0
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp rt_str_concat
  .L265:
  cmp qword ptr [rbp-32], 0
  jne .L277
  .L265x:
  lea rax, [rip + .Llit_0]
  jmp .L278
  .L277:
  call rt_trap_impossible
  .L278:
  .L266:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Vunac_x46_Core_x46_Term_x46_showCoreString
vuna_Vunac_x46_Core_x46_Term_x46_showCoreString:
  mov rax, 554
  mov [rip + rt_alloc_owner], rax
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L279:
  lea rax, [rip + .Llit_7]
  mov qword ptr [rbp-24], rax
  mov rdi, [rbp-16]
  call rt_strUnpack
  mov qword ptr [rbp-32], rax
  mov rdi, rax
  call vuna_Vunac_x46_Core_x46_Term_x46_showCoreChars
  mov rsi, rax
  mov rdi, [rbp-24]
  call rt_str_concat
  mov qword ptr [rbp-24], rax
  lea rax, [rip + .Llit_7]
  mov rsi, rax
  mov rdi, [rbp-24]
  call rt_str_concat
  mov qword ptr [rbp-24], rax
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Core_x46_Term_x46_argRigsFor
vuna_Vunac_x46_Core_x46_Term_x46_argRigsFor:
  mov rax, 555
  mov [rip + rt_alloc_owner], rax
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .p2align 4
  .L280:
  mov rax, [rbp-16]
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Core_x46_Term_x46_caseAltName
vuna_Vunac_x46_Core_x46_Term_x46_caseAltName:
  mov rax, 556
  mov [rip + rt_alloc_owner], rax
  push rbp
  mov rbp, rsp
  sub rsp, 48
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .p2align 4
  .L281:
  mov rax, [rbp-16]
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-32], rax
  mov rax, [rdx+8]
  mov rax, [rdx+16]
  mov rax, [rbp-32]
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Core_x46_Term_x46_caseAltBinders
vuna_Vunac_x46_Core_x46_Term_x46_caseAltBinders:
  mov rax, 557
  mov [rip + rt_alloc_owner], rax
  push rbp
  mov rbp, rsp
  sub rsp, 48
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .p2align 4
  .L282:
  mov rax, [rbp-16]
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov rax, [rdx+8]
  mov qword ptr [rbp-40], rax
  mov rax, [rdx+16]
  mov rax, [rbp-40]
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Core_x46_Term_x46_caseAltBody
vuna_Vunac_x46_Core_x46_Term_x46_caseAltBody:
  mov rax, 558
  mov [rip + rt_alloc_owner], rax
  push rbp
  mov rbp, rsp
  sub rsp, 48
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .p2align 4
  .L283:
  mov rax, [rbp-16]
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov rax, [rdx+8]
  mov rax, [rdx+16]
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Core_x46_Term_x46_termSizeAltTerms
vuna_Vunac_x46_Core_x46_Term_x46_termSizeAltTerms:
  mov rax, 559
  mov [rip + rt_alloc_owner], rax
  push rbp
  mov rbp, rsp
  sub rsp, 112
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-112], 0
  mov qword ptr [rbp-80], 0
  mov qword ptr [rbp-72], 0
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-16], rdi
  .L284:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-32], rax
  cmp qword ptr [rbp-32], 1
  jne .L285
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov qword ptr [rbp-40], rax
  mov qword ptr [rbp-24], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-48], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-56], rax
  mov rdx, rax
  mov rax, [rdx]
  mov rax, [rdx+8]
  mov qword ptr [rbp-56], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-88], rax
  mov rdi, [rbp-48]
  mov qword ptr [rbp-48], 0
  call vuna_Vunac_x46_Core_x46_Term_x46_termSizeAltTerms
  mov qword ptr [rbp-96], rax
  call rt_alloc32
  mov qword ptr [rbp-104], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-96]
  mov qword ptr [rbp-96], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-104], 0
  jmp .L286
  .L285:
  cmp qword ptr [rbp-32], 0
  jne .L287
  .L285x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L288
  .L287:
  call rt_trap_impossible
  .L288:
  .L286:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Core_x46_Term_x46_termAllChildren
vuna_Vunac_x46_Core_x46_Term_x46_termAllChildren:
  mov rax, 560
  mov [rip + rt_alloc_owner], rax
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 880
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L289:
  mov rax, [rbp-16]
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov rbx, rax
  cmp rbx, 15
  jne .L290
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov qword ptr [rbp-40], rax
  mov rax, [rdx+16]
  mov qword ptr [rbp-48], rax
  mov rax, [rdx+24]
  mov qword ptr [rbp-56], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-64], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-80], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-88], rax
  call rt_alloc32
  mov qword ptr [rbp-96], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-80]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-88]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-104], rdx
  call rt_alloc32
  mov qword ptr [rbp-112], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-72]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-104]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-120], rdx
  call rt_alloc32
  mov qword ptr [rbp-128], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-64]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-120]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  jmp .L291
  .L290:
  cmp rbx, 11
  jne .L292
  .L290x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov qword ptr [rbp-136], rax
  mov rax, [rdx+16]
  mov rax, [rdx+24]
  mov rax, [rdx+32]
  mov rax, [rdx+40]
  mov qword ptr [rbp-168], rax
  mov rax, [rbp-136]
  mov qword ptr [rbp-176], rax
  mov rax, [rbp-168]
  mov qword ptr [rbp-184], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-192], rax
  call rt_alloc32
  mov qword ptr [rbp-200], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-184]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-192]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-208], rdx
  call rt_alloc32
  mov qword ptr [rbp-216], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-176]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-208]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  jmp .L293
  .L292:
  cmp rbx, 10
  jne .L294
  .L292x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov qword ptr [rbp-224], rax
  mov rax, [rdx+16]
  mov rax, [rdx+24]
  mov rax, [rdx+32]
  mov rax, [rdx+40]
  mov rax, [rbp-224]
  mov qword ptr [rbp-264], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-272], rax
  call rt_alloc32
  mov qword ptr [rbp-280], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-264]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-272]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  jmp .L295
  .L294:
  cmp rbx, 9
  jne .L296
  .L294x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov qword ptr [rbp-288], rax
  mov rax, [rdx+16]
  mov qword ptr [rbp-296], rax
  mov rax, [rbp-288]
  mov qword ptr [rbp-304], rax
  mov rdi, [rbp-296]
  call vuna_Vunac_x46_Core_x46_Term_x46_termSizeAltTerms
  mov qword ptr [rbp-312], rax
  call rt_alloc32
  mov qword ptr [rbp-320], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-304]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-312]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  jmp .L297
  .L296:
  cmp rbx, 17
  jne .L298
  .L296x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov rax, [rdx+16]
  mov qword ptr [rbp-336], rax
  mov rdi, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Vunac_x46_Core_x46_Term_x46_termSizeArgTerms
  .L298:
  cmp rbx, 8
  jne .L300
  .L298x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov rax, [rdx+16]
  mov qword ptr [rbp-352], rax
  mov rdi, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Vunac_x46_Core_x46_Term_x46_termSizeArgTerms
  .L300:
  cmp rbx, 18
  jne .L302
  .L300x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  lea rax, [rip + rt_zero_ctor]
  jmp .L303
  .L302:
  cmp rbx, 7
  jne .L304
  .L302x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov rax, [rdx+16]
  mov qword ptr [rbp-376], rax
  mov rdi, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Vunac_x46_Core_x46_Term_x46_termSizeArgTerms
  .L304:
  cmp rbx, 6
  jne .L306
  .L304x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov qword ptr [rbp-384], rax
  mov rax, [rdx+16]
  mov qword ptr [rbp-392], rax
  mov rax, [rdx+24]
  mov rax, [rdx+32]
  mov rax, [rbp-384]
  mov qword ptr [rbp-416], rax
  mov rax, [rbp-392]
  mov qword ptr [rbp-424], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-432], rax
  call rt_alloc32
  mov qword ptr [rbp-440], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-424]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-432]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-448], rdx
  call rt_alloc32
  mov qword ptr [rbp-456], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-416]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-448]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  jmp .L307
  .L306:
  cmp rbx, 5
  jne .L308
  .L306x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov rax, [rdx+16]
  mov rax, [rdx+24]
  mov qword ptr [rbp-480], rax
  mov rax, [rdx+32]
  mov rax, [rdx+40]
  mov qword ptr [rbp-496], rax
  mov rax, [rbp-480]
  mov qword ptr [rbp-504], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-512], rax
  cmp qword ptr [rbp-512], 1
  jne .L310
  mov rdx, [rbp-504]
  mov rax, [rdx+8]
  mov qword ptr [rbp-528], rax
  mov rdx, rax
  mov rax, [rdx]
  mov rax, [rdx+8]
  mov qword ptr [rbp-544], rax
  mov rax, [rdx+16]
  mov qword ptr [rbp-552], rax
  mov rax, [rbp-544]
  mov qword ptr [rbp-560], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-568], rax
  cmp qword ptr [rbp-568], 1
  jne .L312
  mov rdx, [rbp-560]
  mov rax, [rdx+8]
  mov qword ptr [rbp-584], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-592], rax
  call rt_alloc32
  mov qword ptr [rbp-600], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-584]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-592]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  jmp .L313
  .L312:
  cmp qword ptr [rbp-568], 0
  jne .L314
  .L312x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L315
  .L314:
  call rt_trap_impossible
  .L315:
  .L313:
  mov qword ptr [rbp-608], rax
  mov rax, [rbp-552]
  mov qword ptr [rbp-616], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-624], rax
  cmp qword ptr [rbp-624], 1
  jne .L316
  mov rdx, [rbp-616]
  mov rax, [rdx+8]
  mov qword ptr [rbp-640], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-648], rax
  call rt_alloc32
  mov qword ptr [rbp-656], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-640]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-648]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  jmp .L317
  .L316:
  cmp qword ptr [rbp-624], 0
  jne .L318
  .L316x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L319
  .L318:
  call rt_trap_impossible
  .L319:
  .L317:
  mov qword ptr [rbp-664], rax
  mov rdi, [rbp-608]
  mov rsi, rax
  call vuna_Base_x46_Data_x46_List_x46_append
  jmp .L311
  .L310:
  cmp qword ptr [rbp-512], 0
  jne .L320
  .L310x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L321
  .L320:
  call rt_trap_impossible
  .L321:
  .L311:
  mov qword ptr [rbp-672], rax
  mov rax, [rbp-496]
  mov qword ptr [rbp-680], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-688], rax
  call rt_alloc32
  mov qword ptr [rbp-696], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-680]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-688]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-704], rax
  mov rdi, [rbp-672]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Base_x46_Data_x46_List_x46_append
  .L308:
  cmp rbx, 4
  jne .L322
  .L308x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov rax, [rdx+16]
  mov rax, [rdx+24]
  mov rax, [rdx+32]
  mov qword ptr [rbp-736], rax
  mov rax, [rdx+40]
  mov qword ptr [rbp-744], rax
  mov rax, [rbp-736]
  mov qword ptr [rbp-752], rax
  mov rax, [rbp-744]
  mov qword ptr [rbp-760], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-768], rax
  call rt_alloc32
  mov qword ptr [rbp-776], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-760]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-768]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-784], rdx
  call rt_alloc32
  mov qword ptr [rbp-792], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-752]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-784]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  jmp .L323
  .L322:
  cmp rbx, 14
  jne .L324
  .L322x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  lea rax, [rip + rt_zero_ctor]
  jmp .L325
  .L324:
  cmp rbx, 16
  jne .L326
  .L324x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  lea rax, [rip + rt_zero_ctor]
  jmp .L327
  .L326:
  cmp rbx, 13
  jne .L328
  .L326x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  lea rax, [rip + rt_zero_ctor]
  jmp .L329
  .L328:
  cmp rbx, 12
  jne .L330
  .L328x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  lea rax, [rip + rt_zero_ctor]
  jmp .L331
  .L330:
  cmp rbx, 3
  jne .L332
  .L330x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  lea rax, [rip + rt_zero_ctor]
  jmp .L333
  .L332:
  cmp rbx, 2
  jne .L334
  .L332x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  lea rax, [rip + rt_zero_ctor]
  jmp .L335
  .L334:
  cmp rbx, 1
  jne .L336
  .L334x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  lea rax, [rip + rt_zero_ctor]
  jmp .L337
  .L336:
  test rbx, rbx
  jne .L338
  .L336x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov rax, [rdx+16]
  mov rax, [rdx+24]
  lea rax, [rip + rt_zero_ctor]
  jmp .L339
  .L338:
  call rt_trap_impossible
  .L339:
  .L337:
  .L335:
  .L333:
  .L331:
  .L329:
  .L327:
  .L325:
  .L323:
  .L309:
  .L307:
  .L305:
  .L303:
  .L301:
  .L299:
  .L297:
  .L295:
  .L293:
  .L291:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Vunac_x46_Core_x46_Term_x46_termSizeGo
vuna_Vunac_x46_Core_x46_Term_x46_termSizeGo:
  mov rax, 561
  mov [rip + rt_alloc_owner], rax
  push rbp
  mov rbp, rsp
  sub rsp, 112
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-112], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L340:
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 1
  jne .L341
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-48], rax
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-56], rax
  mov rax, [rbp-16]
  test rax, rax
  jg .L343
  mov rax, 0
  jmp .L344
  .L343:
  mov rax, 1
  mov qword ptr [rbp-64], rax
  mov rax, [rbp-16]
  sub rax, 1
  mov qword ptr [rbp-72], rax
  mov rdi, [rbp-48]
  mov qword ptr [rbp-48], 0
  call vuna_Vunac_x46_Core_x46_Term_x46_termAllChildren
  mov qword ptr [rbp-80], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-88], rax
  mov rdi, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov rsi, rax
  mov qword ptr [rbp-88], 0
  call vuna_Base_x46_Data_x46_List_x46_append
  mov qword ptr [rbp-96], rax
  mov rdi, [rbp-72]
  mov rsi, rax
  mov qword ptr [rbp-96], 0
  call vuna_Vunac_x46_Core_x46_Term_x46_termSizeGo
  mov qword ptr [rbp-104], rax
  mov rdi, [rbp-64]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp rt_add
  .L344:
  jmp .L342
  .L341:
  cmp qword ptr [rbp-40], 0
  jne .L345
  .L341x:
  mov rax, 0
  jmp .L346
  .L345:
  call rt_trap_impossible
  .L346:
  .L342:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Core_x46_Term_x46_termSize
vuna_Vunac_x46_Core_x46_Term_x46_termSize:
  mov rax, 562
  mov [rip + rt_alloc_owner], rax
  push rbp
  mov rbp, rsp
  sub rsp, 64
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L347:
  mov rax, [rip + rt_caf_Vunac_x46_Core_x46_Term_x46_termSizeCap]
  mov qword ptr [rbp-24], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-32], rax
  lea rax, [rip + rt_zero_ctor]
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
  mov qword ptr [rbp-56], rax
  mov rdi, [rbp-24]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vunac_x46_Core_x46_Term_x46_termSizeGo
.globl vuna_Vunac_x46_Core_x46_Term_x46_foldTermPlain
vuna_Vunac_x46_Core_x46_Term_x46_foldTermPlain:
  mov rax, 563
  mov [rip + rt_alloc_owner], rax
  push rbp
  mov rbp, rsp
  sub rsp, 528
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-456], 0
  mov qword ptr [rbp-448], 0
  mov qword ptr [rbp-440], 0
  mov qword ptr [rbp-424], 0
  mov qword ptr [rbp-416], 0
  mov qword ptr [rbp-408], 0
  mov qword ptr [rbp-400], 0
  mov qword ptr [rbp-336], 0
  mov qword ptr [rbp-320], 0
  mov qword ptr [rbp-304], 0
  mov qword ptr [rbp-288], 0
  mov qword ptr [rbp-280], 0
  mov qword ptr [rbp-248], 0
  mov qword ptr [rbp-240], 0
  mov qword ptr [rbp-232], 0
  mov qword ptr [rbp-224], 0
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
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  .L348:
  mov rax, [rbp-16]
  mov qword ptr [rbp-40], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-48], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-56], rax
  mov rax, [rbp-40]
  mov rax, [rax+8]
  cmp rax, 2
  jne .L349
  mov rsi, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rdx, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov rdi, [rbp-40]
  mov r11, [rdi]
  call r11
  jmp .L350
  .L349:
  mov rax, [rbp-56]
  push rax
  mov rax, [rbp-48]
  push rax
  mov rdx, rsp
  mov rsi, 2
  mov rdi, [rbp-40]
  call rt_apply
  add rsp, 16
  .L350:
  mov qword ptr [rbp-64], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-72], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-80], rax
  cmp qword ptr [rbp-80], 0
  jne .L351
  mov rdx, [rbp-72]
  mov rax, [rdx+8]
  mov rax, [rdx+16]
  mov qword ptr [rbp-72], 0
  mov rax, [rdx+24]
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], 0
  jmp .L352
  .L351:
  cmp qword ptr [rbp-80], 1
  jne .L353
  .L351x:
  mov rdx, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov rax, [rdx+8]
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], 0
  jmp .L354
  .L353:
  cmp qword ptr [rbp-80], 2
  jne .L355
  .L353x:
  mov rdx, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov rax, [rdx+8]
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], 0
  jmp .L356
  .L355:
  cmp qword ptr [rbp-80], 3
  jne .L357
  .L355x:
  mov rdx, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov rax, [rdx+8]
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], 0
  jmp .L358
  .L357:
  cmp qword ptr [rbp-80], 12
  jne .L359
  .L357x:
  mov rdx, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov rax, [rdx+8]
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], 0
  jmp .L360
  .L359:
  cmp qword ptr [rbp-80], 13
  jne .L361
  .L359x:
  mov rdx, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov rax, [rdx+8]
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], 0
  jmp .L362
  .L361:
  cmp qword ptr [rbp-80], 16
  jne .L363
  .L361x:
  mov rdx, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov rax, [rdx+8]
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], 0
  jmp .L364
  .L363:
  cmp qword ptr [rbp-80], 14
  jne .L365
  .L363x:
  mov rdx, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov rax, [rdx+8]
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], 0
  jmp .L366
  .L365:
  cmp qword ptr [rbp-80], 18
  jne .L367
  .L365x:
  mov rdx, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov rax, [rdx+8]
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], 0
  jmp .L368
  .L367:
  cmp qword ptr [rbp-80], 4
  jne .L369
  .L367x:
  mov rdx, [rbp-72]
  mov rax, [rdx+8]
  mov rax, [rdx+16]
  mov rax, [rdx+24]
  mov rax, [rdx+32]
  mov qword ptr [rbp-200], rax
  mov qword ptr [rbp-72], 0
  mov rax, [rdx+40]
  mov qword ptr [rbp-208], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-216], rax
  mov rdi, rax
  mov qword ptr [rbp-16], 0
  mov rsi, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov rdx, [rbp-200]
  call vuna_Vunac_x46_Core_x46_Term_x46_foldTermPlain
  mov qword ptr [rbp-24], rax
  mov rax, [rbp-208]
  mov qword ptr [rbp-32], rax
  mov rax, [rbp-216]
  mov qword ptr [rbp-16], rax
  jmp .L348
  .L369:
  cmp qword ptr [rbp-80], 5
  jne .L371
  .L369x:
  mov rdx, [rbp-72]
  mov rax, [rdx+8]
  mov rax, [rdx+16]
  mov rax, [rdx+24]
  mov rax, [rdx+32]
  mov qword ptr [rbp-72], 0
  mov rax, [rdx+40]
  mov qword ptr [rbp-256], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-24], rax
  mov rax, [rbp-256]
  mov qword ptr [rbp-32], rax
  jmp .L348
  .L371:
  cmp qword ptr [rbp-80], 6
  jne .L373
  .L371x:
  mov rdx, [rbp-72]
  mov rax, [rdx+8]
  mov qword ptr [rbp-264], rax
  mov rax, [rdx+16]
  mov qword ptr [rbp-272], rax
  mov rax, [rdx+24]
  mov qword ptr [rbp-72], 0
  mov rax, [rdx+32]
  mov rax, [rbp-16]
  mov qword ptr [rbp-296], rax
  mov rdi, rax
  mov qword ptr [rbp-16], 0
  mov rsi, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov rdx, [rbp-264]
  call vuna_Vunac_x46_Core_x46_Term_x46_foldTermPlain
  mov qword ptr [rbp-24], rax
  mov rax, [rbp-272]
  mov qword ptr [rbp-32], rax
  mov rax, [rbp-296]
  mov qword ptr [rbp-16], rax
  jmp .L348
  .L373:
  cmp qword ptr [rbp-80], 7
  jne .L375
  .L373x:
  mov rdx, [rbp-72]
  mov rax, [rdx+8]
  mov qword ptr [rbp-72], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-312], rax
  mov rdi, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov rsi, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov rdx, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vunac_x46_Core_x46_Term_x46_foldTermArgs
  .L375:
  cmp qword ptr [rbp-80], 8
  jne .L377
  .L375x:
  mov rdx, [rbp-72]
  mov rax, [rdx+8]
  mov qword ptr [rbp-72], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-328], rax
  mov rdi, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov rsi, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov rdx, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vunac_x46_Core_x46_Term_x46_foldTermArgs
  .L377:
  cmp qword ptr [rbp-80], 17
  jne .L379
  .L377x:
  mov rdx, [rbp-72]
  mov rax, [rdx+8]
  mov qword ptr [rbp-72], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-344], rax
  mov rdi, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov rsi, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov rdx, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vunac_x46_Core_x46_Term_x46_foldTermArgs
  .L379:
  cmp qword ptr [rbp-80], 9
  jne .L381
  .L379x:
  mov rdx, [rbp-72]
  mov rax, [rdx+8]
  mov qword ptr [rbp-352], rax
  mov qword ptr [rbp-72], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-360], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-368], rax
  mov rdi, rax
  mov qword ptr [rbp-16], 0
  mov rsi, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov rdx, [rbp-352]
  mov qword ptr [rbp-352], 0
  call vuna_Vunac_x46_Core_x46_Term_x46_foldTermPlain
  mov qword ptr [rbp-376], rax
  mov rax, [rbp-360]
  mov qword ptr [rbp-360], 0
  mov qword ptr [rbp-384], rax
  mov rdi, [rbp-368]
  mov qword ptr [rbp-368], 0
  mov rsi, [rbp-376]
  mov qword ptr [rbp-376], 0
  mov rdx, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vunac_x46_Core_x46_Term_x46_foldTermAlts
  .L381:
  cmp qword ptr [rbp-80], 10
  jne .L383
  .L381x:
  mov rdx, [rbp-72]
  mov rax, [rdx+8]
  mov qword ptr [rbp-392], rax
  mov rax, [rdx+16]
  mov rax, [rdx+24]
  mov rax, [rdx+32]
  mov qword ptr [rbp-72], 0
  mov rax, [rdx+40]
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-24], rax
  mov rax, [rbp-392]
  mov qword ptr [rbp-32], rax
  jmp .L348
  .L383:
  cmp qword ptr [rbp-80], 11
  jne .L385
  .L383x:
  mov rdx, [rbp-72]
  mov rax, [rdx+8]
  mov qword ptr [rbp-432], rax
  mov rax, [rdx+16]
  mov rax, [rdx+24]
  mov rax, [rdx+32]
  mov qword ptr [rbp-72], 0
  mov rax, [rdx+40]
  mov qword ptr [rbp-464], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-472], rax
  mov rdi, rax
  mov qword ptr [rbp-16], 0
  mov rsi, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov rdx, [rbp-432]
  call vuna_Vunac_x46_Core_x46_Term_x46_foldTermPlain
  mov qword ptr [rbp-24], rax
  mov rax, [rbp-464]
  mov qword ptr [rbp-32], rax
  mov rax, [rbp-472]
  mov qword ptr [rbp-16], rax
  jmp .L348
  .L385:
  cmp qword ptr [rbp-80], 15
  jne .L387
  .L385x:
  mov rdx, [rbp-72]
  mov rax, [rdx+8]
  mov qword ptr [rbp-480], rax
  mov rax, [rdx+16]
  mov qword ptr [rbp-488], rax
  mov qword ptr [rbp-72], 0
  mov rax, [rdx+24]
  mov qword ptr [rbp-496], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-504], rax
  mov qword ptr [rbp-512], rax
  mov rdi, rax
  mov qword ptr [rbp-16], 0
  mov rsi, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov rdx, [rbp-480]
  call vuna_Vunac_x46_Core_x46_Term_x46_foldTermPlain
  mov qword ptr [rbp-520], rax
  mov rax, [rbp-488]
  mov qword ptr [rbp-528], rax
  mov rdi, [rbp-512]
  mov rsi, [rbp-520]
  mov rdx, rax
  call vuna_Vunac_x46_Core_x46_Term_x46_foldTermPlain
  mov qword ptr [rbp-24], rax
  mov rax, [rbp-496]
  mov qword ptr [rbp-32], rax
  mov rax, [rbp-504]
  mov qword ptr [rbp-16], rax
  jmp .L348
  .L387:
  call rt_trap_impossible
  .L388:
  .L386:
  .L384:
  .L382:
  .L380:
  .L378:
  .L376:
  .L374:
  .L372:
  .L370:
  .L368:
  .L366:
  .L364:
  .L362:
  .L360:
  .L358:
  .L356:
  .L354:
  .L352:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Core_x46_Term_x46_foldTermArgs
vuna_Vunac_x46_Core_x46_Term_x46_foldTermArgs:
  mov rax, 564
  mov [rip + rt_alloc_owner], rax
  push rbp
  mov rbp, rsp
  sub rsp, 96
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-88], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  .L389:
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-40], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-48], rax
  cmp qword ptr [rbp-48], 1
  jne .L390
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov qword ptr [rbp-56], rax
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-64], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-72], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-80], rax
  mov rax, [rdx+8]
  mov rax, [rbp-16]
  mov qword ptr [rbp-96], rax
  mov rdi, rax
  mov qword ptr [rbp-16], 0
  mov rsi, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rdx, [rbp-80]
  call vuna_Vunac_x46_Core_x46_Term_x46_foldTermPlain
  mov qword ptr [rbp-24], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-32], rax
  mov rax, [rbp-96]
  mov qword ptr [rbp-16], rax
  jmp .L389
  .L390:
  cmp qword ptr [rbp-48], 0
  jne .L392
  .L390x:
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  jmp .L393
  .L392:
  call rt_trap_impossible
  .L393:
  .L391:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Core_x46_Term_x46_foldTermAlts
vuna_Vunac_x46_Core_x46_Term_x46_foldTermAlts:
  mov rax, 565
  mov [rip + rt_alloc_owner], rax
  push rbp
  mov rbp, rsp
  sub rsp, 128
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-120], 0
  mov qword ptr [rbp-112], 0
  mov qword ptr [rbp-104], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  .L394:
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-40], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-48], rax
  cmp qword ptr [rbp-48], 1
  jne .L395
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov qword ptr [rbp-56], rax
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-64], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-72], rax
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-80], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-88], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-96], rax
  mov rdx, rax
  mov rax, [rdx]
  mov rax, [rdx+8]
  mov rax, [rdx+16]
  mov qword ptr [rbp-128], rax
  mov rdi, [rbp-80]
  mov rsi, [rbp-88]
  mov rdx, rax
  call vuna_Vunac_x46_Core_x46_Term_x46_foldTermPlain
  mov qword ptr [rbp-24], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-32], rax
  mov rax, [rbp-72]
  mov qword ptr [rbp-16], rax
  jmp .L394
  .L395:
  cmp qword ptr [rbp-48], 0
  jne .L397
  .L395x:
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  jmp .L398
  .L397:
  call rt_trap_impossible
  .L398:
  .L396:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Core_x46_Term_x46_termHasUnsolvedMetaFuel
vuna_Vunac_x46_Core_x46_Term_x46_termHasUnsolvedMetaFuel:
  mov rax, 566
  mov [rip + rt_alloc_owner], rax
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 832
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-832], 0
  mov qword ptr [rbp-752], 0
  mov qword ptr [rbp-744], 0
  mov qword ptr [rbp-736], 0
  mov qword ptr [rbp-728], 0
  mov qword ptr [rbp-624], 0
  mov qword ptr [rbp-616], 0
  mov qword ptr [rbp-608], 0
  mov qword ptr [rbp-592], 0
  mov qword ptr [rbp-584], 0
  mov qword ptr [rbp-576], 0
  mov qword ptr [rbp-568], 0
  mov qword ptr [rbp-520], 0
  mov qword ptr [rbp-480], 0
  mov qword ptr [rbp-472], 0
  mov qword ptr [rbp-432], 0
  mov qword ptr [rbp-400], 0
  mov qword ptr [rbp-392], 0
  mov qword ptr [rbp-368], 0
  mov qword ptr [rbp-296], 0
  mov qword ptr [rbp-280], 0
  mov qword ptr [rbp-248], 0
  mov qword ptr [rbp-232], 0
  mov qword ptr [rbp-224], 0
  mov qword ptr [rbp-176], 0
  mov qword ptr [rbp-168], 0
  mov qword ptr [rbp-160], 0
  mov qword ptr [rbp-152], 0
  mov qword ptr [rbp-144], 0
  mov qword ptr [rbp-136], 0
  mov qword ptr [rbp-128], 0
  mov qword ptr [rbp-120], 0
  mov qword ptr [rbp-112], 0
  mov qword ptr [rbp-88], 0
  mov qword ptr [rbp-80], 0
  mov qword ptr [rbp-16], 0
  mov rbx, rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  .L399:
  test rbx, rbx
  jg .L400
  .L399x:
  mov rax, 1
  jmp .L401
  .L400:
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-40], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-48], rax
  cmp qword ptr [rbp-48], 1
  jne .L402
  mov rdx, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-56], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-64], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-72], rax
  mov rax, [rdx+8]
  mov qword ptr [rbp-64], 0
  mov rax, [rdx+16]
  mov rdi, [rip + rt_caf_Eq_e3b81211eb806eeb_Core_x36_46_x36_Int]
  mov rsi, [rbp-56]
  mov rdx, [rbp-72]
  mov qword ptr [rbp-72], 0
  call vuna_Base_x46_Container_x46_HashMap_x46_lookup_x36_s9334
  mov qword ptr [rbp-96], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-104], rax
  cmp qword ptr [rbp-104], 1
  jne .L404
  mov rdx, [rbp-96]
  mov qword ptr [rbp-96], 0
  mov rax, [rdx+8]
  mov rax, 0
  jmp .L405
  .L404:
  cmp qword ptr [rbp-104], 0
  jne .L406
  .L404x:
  mov rax, 1
  jmp .L407
  .L406:
  call rt_trap_impossible
  .L407:
  .L405:
  jmp .L403
  .L402:
  cmp qword ptr [rbp-48], 0
  jne .L408
  .L402x:
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov rax, [rdx+16]
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+24]
  mov rax, 0
  jmp .L409
  .L408:
  cmp qword ptr [rbp-48], 2
  jne .L410
  .L408x:
  mov rdx, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+8]
  mov rax, 0
  jmp .L411
  .L410:
  cmp qword ptr [rbp-48], 3
  jne .L412
  .L410x:
  mov rdx, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+8]
  mov rax, 0
  jmp .L413
  .L412:
  cmp qword ptr [rbp-48], 4
  jne .L414
  .L412x:
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov rax, [rdx+16]
  mov rax, [rdx+24]
  mov rax, [rdx+32]
  mov qword ptr [rbp-184], rax
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+40]
  mov qword ptr [rbp-192], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-200], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-208], rax
  mov rax, [rbp-184]
  mov qword ptr [rbp-216], rax
  mov rdi, [rbp-200]
  mov rsi, [rbp-208]
  mov rdx, rax
  call vuna_Vunac_x46_Core_x46_Term_x46_termHasUnsolvedMetaFuel
  test rax, rax
  je .L416
  mov rax, 1
  jmp .L417
  .L416:
  sub rbx, 1
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], rax
  mov rax, [rbp-192]
  mov qword ptr [rbp-192], 0
  mov qword ptr [rbp-32], rax
  jmp .L399
  .L417:
  jmp .L415
  .L414:
  cmp qword ptr [rbp-48], 5
  jne .L418
  .L414x:
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov rax, [rdx+16]
  mov rax, [rdx+24]
  mov qword ptr [rbp-240], rax
  mov rax, [rdx+32]
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+40]
  mov qword ptr [rbp-256], rax
  mov rax, [rbp-240]
  mov qword ptr [rbp-264], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-272], rax
  cmp qword ptr [rbp-272], 1
  jne .L420
  mov rdx, [rbp-264]
  mov qword ptr [rbp-264], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-288], rax
  mov rdx, rax
  mov rax, [rdx]
  mov rax, [rdx+8]
  mov qword ptr [rbp-304], rax
  mov rax, [rdx+16]
  mov qword ptr [rbp-312], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-320], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-328], rax
  mov rax, [rbp-304]
  mov qword ptr [rbp-336], rax
  mov rdi, [rbp-320]
  mov rsi, [rbp-328]
  mov rdx, rax
  call vuna_Vunac_x46_Core_x46_Term_x46_termHasUnsolvedMetaMaybeFuel
  test rax, rax
  je .L422
  mov rax, 1
  jmp .L423
  .L422:
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-344], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-352], rax
  mov rax, [rbp-312]
  mov qword ptr [rbp-312], 0
  mov qword ptr [rbp-360], rax
  mov rdi, [rbp-344]
  mov rsi, [rbp-352]
  mov rdx, rax
  call vuna_Vunac_x46_Core_x46_Term_x46_termHasUnsolvedMetaMaybeFuel
  .L423:
  jmp .L421
  .L420:
  cmp qword ptr [rbp-272], 0
  jne .L424
  .L420x:
  mov rax, 0
  jmp .L425
  .L424:
  call rt_trap_impossible
  .L425:
  .L421:
  test rax, rax
  je .L426
  .L421x:
  mov rax, 1
  jmp .L427
  .L426:
  sub rbx, 1
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], rax
  mov rax, [rbp-256]
  mov qword ptr [rbp-256], 0
  mov qword ptr [rbp-32], rax
  jmp .L399
  .L427:
  jmp .L419
  .L418:
  cmp qword ptr [rbp-48], 6
  jne .L428
  .L418x:
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov qword ptr [rbp-376], rax
  mov rax, [rdx+16]
  mov qword ptr [rbp-384], rax
  mov rax, [rdx+24]
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+32]
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-408], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-416], rax
  mov rax, [rbp-376]
  mov qword ptr [rbp-424], rax
  mov rdi, [rbp-408]
  mov rsi, [rbp-416]
  mov rdx, rax
  call vuna_Vunac_x46_Core_x46_Term_x46_termHasUnsolvedMetaFuel
  test rax, rax
  je .L430
  mov rax, 1
  jmp .L431
  .L430:
  sub rbx, 1
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], rax
  mov rax, [rbp-384]
  mov qword ptr [rbp-384], 0
  mov qword ptr [rbp-32], rax
  jmp .L399
  .L431:
  jmp .L429
  .L428:
  cmp qword ptr [rbp-48], 7
  jne .L432
  .L428x:
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-440], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-448], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-456], rax
  mov rax, [rbp-440]
  mov qword ptr [rbp-440], 0
  mov qword ptr [rbp-464], rax
  mov rdi, [rbp-448]
  mov rsi, [rbp-456]
  mov qword ptr [rbp-456], 0
  mov rdx, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Vunac_x46_Core_x46_Term_x46_termHasUnsolvedMetaArgsFuel
  .L432:
  cmp qword ptr [rbp-48], 18
  jne .L434
  .L432x:
  mov rdx, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+8]
  mov rax, 0
  jmp .L435
  .L434:
  cmp qword ptr [rbp-48], 8
  jne .L436
  .L434x:
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-488], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-496], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-504], rax
  mov rax, [rbp-488]
  mov qword ptr [rbp-488], 0
  mov qword ptr [rbp-512], rax
  mov rdi, [rbp-496]
  mov rsi, [rbp-504]
  mov qword ptr [rbp-504], 0
  mov rdx, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Vunac_x46_Core_x46_Term_x46_termHasUnsolvedMetaArgsFuel
  .L436:
  cmp qword ptr [rbp-48], 17
  jne .L438
  .L436x:
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-528], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-536], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-544], rax
  mov rax, [rbp-528]
  mov qword ptr [rbp-528], 0
  mov qword ptr [rbp-552], rax
  mov rdi, [rbp-536]
  mov rsi, [rbp-544]
  mov qword ptr [rbp-544], 0
  mov rdx, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Vunac_x46_Core_x46_Term_x46_termHasUnsolvedMetaArgsFuel
  .L438:
  cmp qword ptr [rbp-48], 10
  jne .L440
  .L438x:
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov qword ptr [rbp-560], rax
  mov rax, [rdx+16]
  mov rax, [rdx+24]
  mov rax, [rdx+32]
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+40]
  sub rbx, 1
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], rax
  mov rax, [rbp-560]
  mov qword ptr [rbp-32], rax
  jmp .L399
  .L440:
  cmp qword ptr [rbp-48], 11
  jne .L442
  .L440x:
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov qword ptr [rbp-600], rax
  mov rax, [rdx+16]
  mov rax, [rdx+24]
  mov rax, [rdx+32]
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+40]
  mov qword ptr [rbp-632], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-640], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-648], rax
  mov rax, [rbp-600]
  mov qword ptr [rbp-656], rax
  mov rdi, [rbp-640]
  mov rsi, [rbp-648]
  mov rdx, rax
  call vuna_Vunac_x46_Core_x46_Term_x46_termHasUnsolvedMetaFuel
  test rax, rax
  je .L444
  mov rax, 1
  jmp .L445
  .L444:
  sub rbx, 1
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], rax
  mov rax, [rbp-632]
  mov qword ptr [rbp-632], 0
  mov qword ptr [rbp-32], rax
  jmp .L399
  .L445:
  jmp .L443
  .L442:
  cmp qword ptr [rbp-48], 9
  jne .L446
  .L442x:
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov qword ptr [rbp-664], rax
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-672], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-680], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-688], rax
  mov rax, [rbp-664]
  mov qword ptr [rbp-664], 0
  mov qword ptr [rbp-696], rax
  mov rdi, [rbp-680]
  mov rsi, [rbp-688]
  mov qword ptr [rbp-688], 0
  mov rdx, rax
  mov qword ptr [rbp-696], 0
  call vuna_Vunac_x46_Core_x46_Term_x46_termHasUnsolvedMetaFuel
  test rax, rax
  je .L448
  mov rax, 1
  jmp .L449
  .L448:
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-704], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-712], rax
  mov rax, [rbp-672]
  mov qword ptr [rbp-672], 0
  mov qword ptr [rbp-720], rax
  mov rdi, [rbp-704]
  mov rsi, [rbp-712]
  mov qword ptr [rbp-712], 0
  mov rdx, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Vunac_x46_Core_x46_Term_x46_termHasUnsolvedMetaAltsFuel
  .L449:
  jmp .L447
  .L446:
  cmp qword ptr [rbp-48], 12
  jne .L450
  .L446x:
  mov rdx, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+8]
  mov rax, 0
  jmp .L451
  .L450:
  cmp qword ptr [rbp-48], 13
  jne .L452
  .L450x:
  mov rdx, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+8]
  mov rax, 0
  jmp .L453
  .L452:
  cmp qword ptr [rbp-48], 16
  jne .L454
  .L452x:
  mov rdx, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+8]
  mov rax, 0
  jmp .L455
  .L454:
  cmp qword ptr [rbp-48], 14
  jne .L456
  .L454x:
  mov rdx, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+8]
  mov rax, 0
  jmp .L457
  .L456:
  cmp qword ptr [rbp-48], 15
  jne .L458
  .L456x:
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov qword ptr [rbp-760], rax
  mov rax, [rdx+16]
  mov qword ptr [rbp-768], rax
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+24]
  mov qword ptr [rbp-776], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-784], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-792], rax
  mov rax, [rbp-760]
  mov qword ptr [rbp-800], rax
  mov rdi, [rbp-784]
  mov rsi, [rbp-792]
  mov rdx, rax
  call vuna_Vunac_x46_Core_x46_Term_x46_termHasUnsolvedMetaFuel
  test rax, rax
  je .L460
  mov rax, 1
  jmp .L461x
  .L460:
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-808], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-816], rax
  mov rax, [rbp-768]
  mov qword ptr [rbp-768], 0
  mov qword ptr [rbp-824], rax
  mov rdi, [rbp-808]
  mov rsi, [rbp-816]
  mov rdx, rax
  call vuna_Vunac_x46_Core_x46_Term_x46_termHasUnsolvedMetaFuel
  .L461:
  test rax, rax
  je .L462
  .L461x:
  mov rax, 1
  jmp .L463
  .L462:
  sub rbx, 1
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], rax
  mov rax, [rbp-776]
  mov qword ptr [rbp-776], 0
  mov qword ptr [rbp-32], rax
  jmp .L399
  .L463:
  jmp .L459
  .L458:
  call rt_trap_impossible
  .L459:
  .L457:
  .L455:
  .L453:
  .L451:
  .L447:
  .L443:
  .L441:
  .L439:
  .L437:
  .L435:
  .L433:
  .L429:
  .L419:
  .L415:
  .L413:
  .L411:
  .L409:
  .L403:
  .L401:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Vunac_x46_Core_x46_Term_x46_termHasUnsolvedMetaMaybeFuel
vuna_Vunac_x46_Core_x46_Term_x46_termHasUnsolvedMetaMaybeFuel:
  mov rax, 567
  mov [rip + rt_alloc_owner], rax
  push rbp
  mov rbp, rsp
  sub rsp, 64
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  .L464:
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-40], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-48], rax
  cmp qword ptr [rbp-48], 1
  jne .L465
  mov rdx, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-56], rax
  mov rdi, [rbp-16]
  mov rsi, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rdx, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vunac_x46_Core_x46_Term_x46_termHasUnsolvedMetaFuel
  .L465:
  cmp qword ptr [rbp-48], 0
  jne .L467
  .L465x:
  mov rax, 0
  jmp .L468
  .L467:
  call rt_trap_impossible
  .L468:
  .L466:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Core_x46_Term_x46_termHasUnsolvedMetaArgsFuel
vuna_Vunac_x46_Core_x46_Term_x46_termHasUnsolvedMetaArgsFuel:
  mov rax, 568
  mov [rip + rt_alloc_owner], rax
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 112
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-88], 0
  mov qword ptr [rbp-16], 0
  mov rbx, rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  .L469:
  test rbx, rbx
  jg .L470
  .L469x:
  mov rax, 1
  jmp .L471
  .L470:
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-40], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-48], rax
  cmp qword ptr [rbp-48], 1
  jne .L472
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov qword ptr [rbp-56], rax
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-64], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-72], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-80], rax
  mov rax, [rdx+8]
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-96], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-104], rax
  mov rax, [rbp-80]
  mov qword ptr [rbp-112], rax
  mov rdi, [rbp-96]
  mov rsi, [rbp-104]
  mov rdx, rax
  call vuna_Vunac_x46_Core_x46_Term_x46_termHasUnsolvedMetaFuel
  test rax, rax
  je .L474
  mov rax, 1
  jmp .L475
  .L474:
  sub rbx, 1
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-32], rax
  jmp .L469
  .L475:
  jmp .L473
  .L472:
  cmp qword ptr [rbp-48], 0
  jne .L476
  .L472x:
  mov rax, 0
  jmp .L477
  .L476:
  call rt_trap_impossible
  .L477:
  .L473:
  .L471:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Vunac_x46_Core_x46_Term_x46_termHasUnsolvedMetaAltsFuel
vuna_Vunac_x46_Core_x46_Term_x46_termHasUnsolvedMetaAltsFuel:
  mov rax, 569
  mov [rip + rt_alloc_owner], rax
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 128
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-128], 0
  mov qword ptr [rbp-112], 0
  mov qword ptr [rbp-104], 0
  mov qword ptr [rbp-96], 0
  mov qword ptr [rbp-16], 0
  mov rbx, rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  .L478:
  test rbx, rbx
  jg .L479
  .L478x:
  mov rax, 1
  jmp .L480
  .L479:
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-40], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-48], rax
  cmp qword ptr [rbp-48], 0
  jne .L481
  mov rax, 0
  jmp .L482
  .L481:
  cmp qword ptr [rbp-48], 1
  jne .L483
  .L481x:
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov qword ptr [rbp-56], rax
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-64], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-80], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-88], rax
  mov rdx, rax
  mov rax, [rdx]
  mov rax, [rdx+8]
  mov rax, [rdx+16]
  mov qword ptr [rbp-120], rax
  mov rdi, [rbp-72]
  mov rsi, [rbp-80]
  mov rdx, rax
  call vuna_Vunac_x46_Core_x46_Term_x46_termHasUnsolvedMetaFuel
  test rax, rax
  je .L485
  mov rax, 1
  jmp .L486
  .L485:
  sub rbx, 1
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-32], rax
  jmp .L478
  .L486:
  jmp .L484
  .L483:
  call rt_trap_impossible
  .L484:
  .L482:
  .L480:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Vunac_x46_Core_x46_Term_x46_termGlobalNames
vuna_Vunac_x46_Core_x46_Term_x46_termGlobalNames:
  mov rax, 570
  mov [rip + rt_alloc_owner], rax
  push rbp
  mov rbp, rsp
  sub rsp, 48
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .p2align 4
  .L487:
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-24], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-32], rax
  mov rdi, [rbp-24]
  mov rsi, rax
  call vuna_Vunac_x46_Core_x46_Term_x46_foldTermPlain_x36_s9337
  mov qword ptr [rbp-40], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-48], rax
  mov rdi, [rbp-40]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Base_x46_Data_x46_List_x46_reverseOnto
.globl vuna_Vunac_x46_Core_x46_Term_x46_termAnyScoped
vuna_Vunac_x46_Core_x46_Term_x46_termAnyScoped:
  mov rax, 571
  mov [rip + rt_alloc_owner], rax
  push rbp
  mov rbp, rsp
  sub rsp, 64
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  .L488:
  mov rax, [rbp-16]
  mov qword ptr [rbp-40], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-48], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-56], rax
  mov rax, [rbp-40]
  mov rax, [rax+8]
  cmp rax, 2
  jne .L489
  mov rsi, [rbp-48]
  mov rdx, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov rdi, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov r11, [rdi]
  call r11
  jmp .L490
  .L489:
  mov rax, [rbp-56]
  push rax
  mov rax, [rbp-48]
  push rax
  mov rdx, rsp
  mov rsi, 2
  mov rdi, [rbp-40]
  call rt_apply
  add rsp, 16
  .L490:
  test rax, rax
  je .L491
  .L490x:
  mov rax, 1
  jmp .L492
  .L491:
  mov rdi, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov rsi, [rbp-24]
  mov rdx, [rbp-32]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vunac_x46_Core_x46_Term_x46_termAnyScopedKids
  .L492:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Core_x46_Term_x46_termAnyScopedKids
vuna_Vunac_x46_Core_x46_Term_x46_termAnyScopedKids:
  mov rax, 572
  mov [rip + rt_alloc_owner], rax
  push rbx
  push r12
  push rbp
  mov rbp, rsp
  sub rsp, 688
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-688], 0
  mov qword ptr [rbp-680], 0
  mov qword ptr [rbp-672], 0
  mov qword ptr [rbp-664], 0
  mov qword ptr [rbp-656], 0
  mov qword ptr [rbp-648], 0
  mov qword ptr [rbp-600], 0
  mov qword ptr [rbp-592], 0
  mov qword ptr [rbp-584], 0
  mov qword ptr [rbp-544], 0
  mov qword ptr [rbp-528], 0
  mov qword ptr [rbp-520], 0
  mov qword ptr [rbp-512], 0
  mov qword ptr [rbp-504], 0
  mov qword ptr [rbp-480], 0
  mov qword ptr [rbp-424], 0
  mov qword ptr [rbp-416], 0
  mov qword ptr [rbp-408], 0
  mov qword ptr [rbp-400], 0
  mov qword ptr [rbp-344], 0
  mov qword ptr [rbp-336], 0
  mov qword ptr [rbp-328], 0
  mov qword ptr [rbp-272], 0
  mov qword ptr [rbp-264], 0
  mov qword ptr [rbp-256], 0
  mov qword ptr [rbp-248], 0
  mov qword ptr [rbp-240], 0
  mov qword ptr [rbp-232], 0
  mov qword ptr [rbp-152], 0
  mov qword ptr [rbp-136], 0
  mov qword ptr [rbp-104], 0
  mov qword ptr [rbp-96], 0
  mov qword ptr [rbp-88], 0
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-16], rdi
  mov rbx, rsi
  mov qword ptr [rbp-32], rdx
  .L493:
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-40], rax
  mov rdx, rax
  mov rax, [rdx]
  mov r12, rax
  cmp r12, 16
  jne .L494
  mov rdx, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+8]
  mov rax, 0
  jmp .L495
  .L494:
  cmp r12, 15
  jne .L496
  .L494x:
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov qword ptr [rbp-64], rax
  mov rax, [rdx+16]
  mov qword ptr [rbp-72], rax
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+24]
  mov qword ptr [rbp-80], rax
  mov rdi, [rbp-16]
  mov rsi, rbx
  mov rdx, [rbp-64]
  mov qword ptr [rbp-64], 0
  call vuna_Vunac_x46_Core_x46_Term_x46_termAnyScoped
  test rax, rax
  je .L498
  mov rax, 1
  jmp .L499x
  .L498:
  mov rdi, [rbp-16]
  mov rsi, rbx
  mov rdx, [rbp-72]
  mov qword ptr [rbp-72], 0
  call vuna_Vunac_x46_Core_x46_Term_x46_termAnyScoped
  .L499:
  test rax, rax
  je .L500
  .L499x:
  mov rax, 1
  jmp .L501
  .L500:
  mov rdi, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov rsi, rbx
  mov rdx, [rbp-80]
  mov rsp, rbp
  pop rbp
  pop r12
  pop rbx
  jmp vuna_Vunac_x46_Core_x46_Term_x46_termAnyScoped
  .L501:
  jmp .L497
  .L496:
  cmp r12, 14
  jne .L502
  .L496x:
  mov rdx, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+8]
  mov rax, 0
  jmp .L503
  .L502:
  cmp r12, 13
  jne .L504
  .L502x:
  mov rdx, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+8]
  mov rax, 0
  jmp .L505
  .L504:
  cmp r12, 12
  jne .L506
  .L504x:
  mov rdx, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+8]
  mov rax, 0
  jmp .L507
  .L506:
  cmp r12, 9
  jne .L508
  .L506x:
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov qword ptr [rbp-112], rax
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-120], rax
  mov rdi, [rbp-16]
  mov rsi, rbx
  mov rdx, [rbp-112]
  mov qword ptr [rbp-112], 0
  call vuna_Vunac_x46_Core_x46_Term_x46_termAnyScoped
  test rax, rax
  je .L510
  mov rax, 1
  jmp .L511
  .L510:
  mov rdi, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov rsi, rbx
  mov rdx, [rbp-120]
  mov rsp, rbp
  pop rbp
  pop r12
  pop rbx
  jmp vuna_Vunac_x46_Core_x46_Term_x46_termAnyScopedAlts
  .L511:
  jmp .L509
  .L508:
  cmp r12, 11
  jne .L512
  .L508x:
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov qword ptr [rbp-128], rax
  mov rax, [rdx+16]
  mov rax, [rdx+24]
  mov qword ptr [rbp-144], rax
  mov rax, [rdx+32]
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+40]
  mov qword ptr [rbp-160], rax
  mov rdi, [rbp-16]
  mov rsi, rbx
  mov rdx, [rbp-128]
  mov qword ptr [rbp-128], 0
  call vuna_Vunac_x46_Core_x46_Term_x46_termAnyScoped
  test rax, rax
  je .L514
  mov rax, 1
  jmp .L515
  .L514:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-168], rax
  mov qword ptr [rbp-176], rbx
  mov rdi, [rbp-144]
  mov qword ptr [rbp-144], 0
  call vuna_Base_x46_Data_x46_List_x46_lengthInt
  mov qword ptr [rbp-184], rax
  mov rdi, rax
  mov qword ptr [rbp-184], 0
  call rt_nat_from_int
  mov qword ptr [rbp-192], rax
  mov rdi, rax
  call rt_nat_to_int
  mov qword ptr [rbp-200], rax
  mov rdi, rbx
  mov rsi, rax
  call rt_add
  mov qword ptr [rbp-208], rax
  mov rax, [rbp-160]
  mov qword ptr [rbp-160], 0
  mov qword ptr [rbp-216], rax
  mov rdi, [rbp-168]
  mov qword ptr [rbp-168], 0
  mov rsi, [rbp-208]
  mov rdx, rax
  mov rsp, rbp
  pop rbp
  pop r12
  pop rbx
  jmp vuna_Vunac_x46_Core_x46_Term_x46_termAnyScoped
  .L515:
  jmp .L513
  .L512:
  cmp r12, 10
  jne .L516
  .L512x:
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov qword ptr [rbp-224], rax
  mov rax, [rdx+16]
  mov rax, [rdx+24]
  mov rax, [rdx+32]
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+40]
  mov rdi, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov rsi, rbx
  mov rdx, [rbp-224]
  mov rsp, rbp
  pop rbp
  pop r12
  pop rbx
  jmp vuna_Vunac_x46_Core_x46_Term_x46_termAnyScoped
  .L516:
  cmp r12, 17
  jne .L518
  .L516x:
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-280], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-288], rax
  cmp qword ptr [rbp-288], 1
  jne .L520
  mov rdx, [rbp-280]
  mov rax, [rdx+8]
  mov qword ptr [rbp-296], rax
  mov qword ptr [rbp-280], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-304], rax
  mov rax, [rbp-296]
  mov qword ptr [rbp-296], 0
  mov qword ptr [rbp-312], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-320], rax
  mov qword ptr [rbp-312], 0
  mov rax, [rdx+8]
  mov rdi, [rbp-16]
  mov rsi, rbx
  mov rdx, [rbp-320]
  mov qword ptr [rbp-320], 0
  call vuna_Vunac_x46_Core_x46_Term_x46_termAnyScoped
  test rax, rax
  je .L522
  mov rax, 1
  jmp .L523
  .L522:
  mov rdi, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov rsi, rbx
  mov rdx, [rbp-304]
  mov rsp, rbp
  pop rbp
  pop r12
  pop rbx
  jmp vuna_Vunac_x46_Core_x46_Term_x46_termAnyScopedArgs
  .L523:
  jmp .L521
  .L520:
  cmp qword ptr [rbp-288], 0
  jne .L524
  .L520x:
  mov rax, 0
  jmp .L525
  .L524:
  call rt_trap_impossible
  .L525:
  .L521:
  jmp .L519
  .L518:
  cmp r12, 8
  jne .L526
  .L518x:
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-352], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-360], rax
  cmp qword ptr [rbp-360], 1
  jne .L528
  mov rdx, [rbp-352]
  mov rax, [rdx+8]
  mov qword ptr [rbp-368], rax
  mov qword ptr [rbp-352], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-376], rax
  mov rax, [rbp-368]
  mov qword ptr [rbp-368], 0
  mov qword ptr [rbp-384], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-392], rax
  mov qword ptr [rbp-384], 0
  mov rax, [rdx+8]
  mov rdi, [rbp-16]
  mov rsi, rbx
  mov rdx, [rbp-392]
  mov qword ptr [rbp-392], 0
  call vuna_Vunac_x46_Core_x46_Term_x46_termAnyScoped
  test rax, rax
  je .L530
  mov rax, 1
  jmp .L531
  .L530:
  mov rdi, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov rsi, rbx
  mov rdx, [rbp-376]
  mov rsp, rbp
  pop rbp
  pop r12
  pop rbx
  jmp vuna_Vunac_x46_Core_x46_Term_x46_termAnyScopedArgs
  .L531:
  jmp .L529
  .L528:
  cmp qword ptr [rbp-360], 0
  jne .L532
  .L528x:
  mov rax, 0
  jmp .L533
  .L532:
  call rt_trap_impossible
  .L533:
  .L529:
  jmp .L527
  .L526:
  cmp r12, 18
  jne .L534
  .L526x:
  mov rdx, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+8]
  mov rax, 0
  jmp .L535
  .L534:
  cmp r12, 7
  jne .L536
  .L534x:
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-432], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-440], rax
  cmp qword ptr [rbp-440], 1
  jne .L538
  mov rdx, [rbp-432]
  mov rax, [rdx+8]
  mov qword ptr [rbp-448], rax
  mov qword ptr [rbp-432], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-456], rax
  mov rax, [rbp-448]
  mov qword ptr [rbp-448], 0
  mov qword ptr [rbp-464], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-472], rax
  mov qword ptr [rbp-464], 0
  mov rax, [rdx+8]
  mov rdi, [rbp-16]
  mov rsi, rbx
  mov rdx, [rbp-472]
  mov qword ptr [rbp-472], 0
  call vuna_Vunac_x46_Core_x46_Term_x46_termAnyScoped
  test rax, rax
  je .L540
  mov rax, 1
  jmp .L541
  .L540:
  mov rdi, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov rsi, rbx
  mov rdx, [rbp-456]
  mov rsp, rbp
  pop rbp
  pop r12
  pop rbx
  jmp vuna_Vunac_x46_Core_x46_Term_x46_termAnyScopedArgs
  .L541:
  jmp .L539
  .L538:
  cmp qword ptr [rbp-440], 0
  jne .L542
  .L538x:
  mov rax, 0
  jmp .L543
  .L542:
  call rt_trap_impossible
  .L543:
  .L539:
  jmp .L537
  .L536:
  cmp r12, 6
  jne .L544
  .L536x:
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov qword ptr [rbp-488], rax
  mov rax, [rdx+16]
  mov qword ptr [rbp-496], rax
  mov rax, [rdx+24]
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+32]
  mov rdi, [rbp-16]
  mov rsi, rbx
  mov rdx, [rbp-488]
  mov qword ptr [rbp-488], 0
  call vuna_Vunac_x46_Core_x46_Term_x46_termAnyScoped
  test rax, rax
  je .L546
  mov rax, 1
  jmp .L547
  .L546:
  mov rdi, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov rsi, rbx
  mov rdx, [rbp-496]
  mov rsp, rbp
  pop rbp
  pop r12
  pop rbx
  jmp vuna_Vunac_x46_Core_x46_Term_x46_termAnyScoped
  .L547:
  jmp .L545
  .L544:
  cmp r12, 5
  jne .L548
  .L544x:
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov rax, [rdx+16]
  mov rax, [rdx+24]
  mov qword ptr [rbp-536], rax
  mov rax, [rdx+32]
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+40]
  mov qword ptr [rbp-552], rax
  mov rdi, [rbp-16]
  mov rsi, rbx
  mov rdx, [rbp-536]
  mov qword ptr [rbp-536], 0
  call vuna_Vunac_x46_Core_x46_Term_x46_termAnyScopedSlot
  test rax, rax
  je .L550
  mov rax, 1
  jmp .L551
  .L550:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-560], rax
  mov rax, rbx
  add rax, 1
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-568], rax
  mov rax, [rbp-552]
  mov qword ptr [rbp-552], 0
  mov qword ptr [rbp-576], rax
  mov rdi, [rbp-560]
  mov qword ptr [rbp-560], 0
  mov rsi, [rbp-568]
  mov rdx, rax
  mov rsp, rbp
  pop rbp
  pop r12
  pop rbx
  jmp vuna_Vunac_x46_Core_x46_Term_x46_termAnyScoped
  .L551:
  jmp .L549
  .L548:
  cmp r12, 4
  jne .L552
  .L548x:
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov rax, [rdx+16]
  mov rax, [rdx+24]
  mov rax, [rdx+32]
  mov qword ptr [rbp-608], rax
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+40]
  mov qword ptr [rbp-616], rax
  mov rdi, [rbp-16]
  mov rsi, rbx
  mov rdx, [rbp-608]
  mov qword ptr [rbp-608], 0
  call vuna_Vunac_x46_Core_x46_Term_x46_termAnyScoped
  test rax, rax
  je .L554
  mov rax, 1
  jmp .L555
  .L554:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-624], rax
  mov rax, rbx
  add rax, 1
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-632], rax
  mov rax, [rbp-616]
  mov qword ptr [rbp-616], 0
  mov qword ptr [rbp-640], rax
  mov rdi, [rbp-624]
  mov qword ptr [rbp-624], 0
  mov rsi, [rbp-632]
  mov rdx, rax
  mov rsp, rbp
  pop rbp
  pop r12
  pop rbx
  jmp vuna_Vunac_x46_Core_x46_Term_x46_termAnyScoped
  .L555:
  jmp .L553
  .L552:
  cmp r12, 3
  jne .L556
  .L552x:
  mov rdx, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+8]
  mov rax, 0
  jmp .L557
  .L556:
  cmp r12, 2
  jne .L558
  .L556x:
  mov rdx, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+8]
  mov rax, 0
  jmp .L559
  .L558:
  cmp r12, 1
  jne .L560
  .L558x:
  mov rdx, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+8]
  mov rax, 0
  jmp .L561
  .L560:
  test r12, r12
  jne .L562
  .L560x:
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov rax, [rdx+16]
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+24]
  mov rax, 0
  jmp .L563
  .L562:
  call rt_trap_impossible
  .L563:
  .L561:
  .L559:
  .L557:
  .L553:
  .L549:
  .L545:
  .L537:
  .L535:
  .L527:
  .L519:
  .L517:
  .L513:
  .L509:
  .L507:
  .L505:
  .L503:
  .L497:
  .L495:
  mov rsp, rbp
  pop rbp
  pop r12
  pop rbx
  ret
.globl vuna_Vunac_x46_Core_x46_Term_x46_termAnyScopedSlot
vuna_Vunac_x46_Core_x46_Term_x46_termAnyScopedSlot:
  mov rax, 573
  mov [rip + rt_alloc_owner], rax
  push rbp
  mov rbp, rsp
  sub rsp, 112
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-72], 0
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  .L564:
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-40], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-48], rax
  cmp qword ptr [rbp-48], 1
  jne .L565
  mov rdx, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-64], rax
  mov rdx, rax
  mov rax, [rdx]
  mov rax, [rdx+8]
  mov qword ptr [rbp-80], rax
  mov qword ptr [rbp-64], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-88], rax
  mov rdi, [rbp-16]
  mov rsi, [rbp-24]
  mov rdx, [rbp-80]
  mov qword ptr [rbp-80], 0
  call vuna_Vunac_x46_Core_x46_Term_x46_termAnyScopedMaybe
  test rax, rax
  je .L567
  mov rax, 1
  jmp .L568
  .L567:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-96], rax
  mov rax, [rbp-24]
  add rax, 1
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-104], rax
  mov rax, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov qword ptr [rbp-112], rax
  mov rdi, [rbp-96]
  mov qword ptr [rbp-96], 0
  mov rsi, [rbp-104]
  mov rdx, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vunac_x46_Core_x46_Term_x46_termAnyScopedMaybe
  .L568:
  jmp .L566
  .L565:
  cmp qword ptr [rbp-48], 0
  jne .L569
  .L565x:
  mov rax, 0
  jmp .L570
  .L569:
  call rt_trap_impossible
  .L570:
  .L566:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Core_x46_Term_x46_termAnyScopedMaybe
vuna_Vunac_x46_Core_x46_Term_x46_termAnyScopedMaybe:
  mov rax, 574
  mov [rip + rt_alloc_owner], rax
  push rbp
  mov rbp, rsp
  sub rsp, 64
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  .L571:
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-40], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-48], rax
  cmp qword ptr [rbp-48], 1
  jne .L572
  mov rdx, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-56], rax
  mov rdi, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov rsi, [rbp-24]
  mov rdx, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vunac_x46_Core_x46_Term_x46_termAnyScoped
  .L572:
  cmp qword ptr [rbp-48], 0
  jne .L574
  .L572x:
  mov rax, 0
  jmp .L575
  .L574:
  call rt_trap_impossible
  .L575:
  .L573:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Core_x46_Term_x46_termAnyScopedArgs
vuna_Vunac_x46_Core_x46_Term_x46_termAnyScopedArgs:
  mov rax, 575
  mov [rip + rt_alloc_owner], rax
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 96
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-96], 0
  mov qword ptr [rbp-88], 0
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-16], rdi
  mov rbx, rsi
  mov qword ptr [rbp-32], rdx
  .L576:
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-40], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-48], rax
  cmp qword ptr [rbp-48], 1
  jne .L577
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov qword ptr [rbp-56], rax
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-64], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-72], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-80], rax
  mov rax, [rdx+8]
  mov rdi, [rbp-16]
  mov rsi, rbx
  mov rdx, [rbp-80]
  call vuna_Vunac_x46_Core_x46_Term_x46_termAnyScoped
  test rax, rax
  je .L579
  mov rax, 1
  jmp .L580
  .L579:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-32], rax
  jmp .L576
  .L580:
  jmp .L578
  .L577:
  cmp qword ptr [rbp-48], 0
  jne .L581
  .L577x:
  mov rax, 0
  jmp .L582
  .L581:
  call rt_trap_impossible
  .L582:
  .L578:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Vunac_x46_Core_x46_Term_x46_termAnyScopedAlts
vuna_Vunac_x46_Core_x46_Term_x46_termAnyScopedAlts:
  mov rax, 576
  mov [rip + rt_alloc_owner], rax
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 192
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-184], 0
  mov qword ptr [rbp-176], 0
  mov qword ptr [rbp-168], 0
  mov qword ptr [rbp-112], 0
  mov qword ptr [rbp-96], 0
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-16], rdi
  mov rbx, rsi
  mov qword ptr [rbp-32], rdx
  .L583:
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-40], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-48], rax
  cmp qword ptr [rbp-48], 1
  jne .L584
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov qword ptr [rbp-56], rax
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-64], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-72], rax
  mov qword ptr [rbp-80], rbx
  mov rax, [rbp-56]
  mov qword ptr [rbp-88], rax
  mov rdx, rax
  mov rax, [rdx]
  mov rax, [rdx+8]
  mov qword ptr [rbp-104], rax
  mov rax, [rdx+16]
  mov rax, [rbp-104]
  mov qword ptr [rbp-120], rax
  mov rdi, rax
  call vuna_Base_x46_Data_x46_List_x46_lengthInt
  mov qword ptr [rbp-128], rax
  mov rdi, rax
  call rt_nat_from_int
  mov qword ptr [rbp-136], rax
  mov rdi, rax
  call rt_nat_to_int
  mov qword ptr [rbp-144], rax
  mov rdi, rbx
  mov rsi, rax
  call rt_add
  mov qword ptr [rbp-152], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-160], rax
  mov rdx, rax
  mov rax, [rdx]
  mov rax, [rdx+8]
  mov rax, [rdx+16]
  mov qword ptr [rbp-192], rax
  mov rdi, [rbp-72]
  mov rsi, [rbp-152]
  mov rdx, rax
  call vuna_Vunac_x46_Core_x46_Term_x46_termAnyScoped
  test rax, rax
  je .L586
  mov rax, 1
  jmp .L587
  .L586:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-32], rax
  jmp .L583
  .L587:
  jmp .L585
  .L584:
  cmp qword ptr [rbp-48], 0
  jne .L588
  .L584x:
  mov rax, 0
  jmp .L589
  .L588:
  call rt_trap_impossible
  .L589:
  .L585:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_gv_Vunac_x46_Core_x46_Term_x46_metaAt
vuna_gv_Vunac_x46_Core_x46_Term_x46_metaAt:
  mov rdi, rsi
  mov rsi, rdx
  mov rdx, rcx
  jmp vuna_Vunac_x46_Core_x46_Term_x46_metaAt
.globl vuna_Vunac_x46_Core_x46_Term_x46_hasMeta
vuna_Vunac_x46_Core_x46_Term_x46_hasMeta:
  mov rax, 577
  mov [rip + rt_alloc_owner], rax
  push rbp
  mov rbp, rsp
  sub rsp, 80
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  .L590:
  lea rax, [rip + vuna_static_vuna_gv_Vunac_x46_Core_x46_Term_x46_metaAt_3]
  mov qword ptr [rbp-40], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-48], rax
  mov rax, [rbp-40]
  mov rax, [rax+8]
  cmp rax, 1
  jne .L591
  mov rsi, [rbp-48]
  mov rdi, [rbp-40]
  mov r11, [rdi]
  call r11
  jmp .L592
  .L591:
  sub rsp, 8
  mov rax, [rbp-48]
  push rax
  mov rdx, rsp
  mov rsi, 1
  mov rdi, [rbp-40]
  call rt_apply
  add rsp, 16
  .L592:
  mov qword ptr [rbp-56], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-64], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-72], rax
  mov rdi, [rbp-56]
  mov rsi, [rbp-64]
  mov rdx, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vunac_x46_Core_x46_Term_x46_termAnyScoped
.globl vuna_Vunac_x46_Core_x46_Term_x46_mapTermScoped_lam608
vuna_Vunac_x46_Core_x46_Term_x46_mapTermScoped_lam608:
  push rbp
  mov rbp, rsp
  sub rsp, 256
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-232], 0
  mov qword ptr [rbp-224], 0
  mov qword ptr [rbp-216], 0
  mov qword ptr [rbp-160], 0
  mov qword ptr [rbp-144], 0
  mov qword ptr [rbp-104], 0
  mov qword ptr [rbp-88], 0
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-56], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov rax, [rdi+24]
  mov qword ptr [rbp-24], rax
  mov rax, rsi
  mov qword ptr [rbp-32], rax
  mov qword ptr [rbp-40], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-48], rax
  mov rax, [rdx+8]
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+16]
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-80], rax
  mov rdx, rax
  mov rax, [rdx]
  mov rax, [rdx+8]
  mov qword ptr [rbp-96], rax
  mov qword ptr [rbp-80], 0
  mov rax, [rdx+16]
  mov rax, [rbp-96]
  mov qword ptr [rbp-96], 0
  mov qword ptr [rbp-112], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-120], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-128], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-136], rax
  mov rdx, rax
  mov rax, [rdx]
  mov rax, [rdx+8]
  mov qword ptr [rbp-152], rax
  mov qword ptr [rbp-136], 0
  mov rax, [rdx+16]
  mov rax, [rbp-152]
  mov qword ptr [rbp-152], 0
  mov qword ptr [rbp-168], rax
  mov rdi, rax
  mov qword ptr [rbp-168], 0
  call vuna_Base_x46_Data_x46_List_x46_lengthInt
  mov qword ptr [rbp-176], rax
  mov rdi, rax
  mov qword ptr [rbp-176], 0
  call rt_nat_from_int
  mov qword ptr [rbp-184], rax
  mov rdi, rax
  call rt_nat_to_int
  mov qword ptr [rbp-192], rax
  mov rdi, [rbp-128]
  mov rsi, rax
  call rt_add
  mov qword ptr [rbp-200], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-208], rax
  mov rdx, rax
  mov rax, [rdx]
  mov rax, [rdx+8]
  mov qword ptr [rbp-208], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-240], rax
  mov rdi, [rbp-120]
  mov qword ptr [rbp-120], 0
  mov rsi, [rbp-200]
  mov rdx, rax
  mov qword ptr [rbp-240], 0
  call vuna_Vunac_x46_Core_x46_Term_x46_mapTermScoped
  mov qword ptr [rbp-248], rax
  call rt_alloc32
  mov qword ptr [rbp-256], rax
  mov rax, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov rdx, [rbp-256]
  mov qword ptr [rdx], rax
  mov rax, [rbp-112]
  mov qword ptr [rbp-112], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-248]
  mov qword ptr [rbp-248], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Core_x46_Term_x46_mapTermScoped_lam615
vuna_Vunac_x46_Core_x46_Term_x46_mapTermScoped_lam615:
  push rbp
  mov rbp, rsp
  sub rsp, 96
  mov qword ptr [rbp-8], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov rax, [rdi+24]
  mov qword ptr [rbp-24], rax
  mov qword ptr [rbp-32], rsi
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-40], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-48], rax
  mov rax, rsi
  mov qword ptr [rbp-56], rax
  mov rdi, rax
  mov qword ptr [rbp-56], 0
  call vuna_Base_x46_Data_x46_Tuple_x46_Ops_x46_firstOf
  mov qword ptr [rbp-64], rax
  mov rdi, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rsi, [rbp-48]
  mov rdx, rax
  mov qword ptr [rbp-64], 0
  call vuna_Vunac_x46_Core_x46_Term_x46_mapTermScoped
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-80], rax
  mov rdi, rax
  mov qword ptr [rbp-80], 0
  call vuna_Base_x46_Data_x46_Tuple_x46_Ops_x46_secondOf
  mov qword ptr [rbp-88], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-96], rax
  mov rax, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov rdx, [rbp-96]
  mov qword ptr [rdx], rax
  mov rax, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Core_x46_Term_x46_mapTermScoped_lam618
vuna_Vunac_x46_Core_x46_Term_x46_mapTermScoped_lam618:
  push rbp
  mov rbp, rsp
  sub rsp, 96
  mov qword ptr [rbp-8], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov rax, [rdi+24]
  mov qword ptr [rbp-24], rax
  mov qword ptr [rbp-32], rsi
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-40], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-48], rax
  mov rax, rsi
  mov qword ptr [rbp-56], rax
  mov rdi, rax
  mov qword ptr [rbp-56], 0
  call vuna_Base_x46_Data_x46_Tuple_x46_Ops_x46_firstOf
  mov qword ptr [rbp-64], rax
  mov rdi, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rsi, [rbp-48]
  mov rdx, rax
  mov qword ptr [rbp-64], 0
  call vuna_Vunac_x46_Core_x46_Term_x46_mapTermScoped
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-80], rax
  mov rdi, rax
  mov qword ptr [rbp-80], 0
  call vuna_Base_x46_Data_x46_Tuple_x46_Ops_x46_secondOf
  mov qword ptr [rbp-88], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-96], rax
  mov rax, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov rdx, [rbp-96]
  mov qword ptr [rdx], rax
  mov rax, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Core_x46_Term_x46_mapTermScoped_lam623
vuna_Vunac_x46_Core_x46_Term_x46_mapTermScoped_lam623:
  push rbp
  mov rbp, rsp
  sub rsp, 96
  mov qword ptr [rbp-8], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov rax, [rdi+24]
  mov qword ptr [rbp-24], rax
  mov qword ptr [rbp-32], rsi
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-40], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-48], rax
  mov rax, rsi
  mov qword ptr [rbp-56], rax
  mov rdi, rax
  mov qword ptr [rbp-56], 0
  call vuna_Base_x46_Data_x46_Tuple_x46_Ops_x46_firstOf
  mov qword ptr [rbp-64], rax
  mov rdi, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rsi, [rbp-48]
  mov rdx, rax
  mov qword ptr [rbp-64], 0
  call vuna_Vunac_x46_Core_x46_Term_x46_mapTermScoped
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-80], rax
  mov rdi, rax
  mov qword ptr [rbp-80], 0
  call vuna_Base_x46_Data_x46_Tuple_x46_Ops_x46_secondOf
  mov qword ptr [rbp-88], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-96], rax
  mov rax, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov rdx, [rbp-96]
  mov qword ptr [rdx], rax
  mov rax, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Core_x46_Term_x46_mapTermScoped_lam666
vuna_Vunac_x46_Core_x46_Term_x46_mapTermScoped_lam666:
  push rbp
  mov rbp, rsp
  sub rsp, 256
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-232], 0
  mov qword ptr [rbp-224], 0
  mov qword ptr [rbp-216], 0
  mov qword ptr [rbp-160], 0
  mov qword ptr [rbp-144], 0
  mov qword ptr [rbp-104], 0
  mov qword ptr [rbp-88], 0
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-56], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov rax, [rdi+24]
  mov qword ptr [rbp-24], rax
  mov rax, rsi
  mov qword ptr [rbp-32], rax
  mov qword ptr [rbp-40], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-48], rax
  mov rax, [rdx+8]
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+16]
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-80], rax
  mov rdx, rax
  mov rax, [rdx]
  mov rax, [rdx+8]
  mov qword ptr [rbp-96], rax
  mov qword ptr [rbp-80], 0
  mov rax, [rdx+16]
  mov rax, [rbp-96]
  mov qword ptr [rbp-96], 0
  mov qword ptr [rbp-112], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-120], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-128], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-136], rax
  mov rdx, rax
  mov rax, [rdx]
  mov rax, [rdx+8]
  mov qword ptr [rbp-152], rax
  mov qword ptr [rbp-136], 0
  mov rax, [rdx+16]
  mov rax, [rbp-152]
  mov qword ptr [rbp-152], 0
  mov qword ptr [rbp-168], rax
  mov rdi, rax
  mov qword ptr [rbp-168], 0
  call vuna_Base_x46_Data_x46_List_x46_lengthInt
  mov qword ptr [rbp-176], rax
  mov rdi, rax
  mov qword ptr [rbp-176], 0
  call rt_nat_from_int
  mov qword ptr [rbp-184], rax
  mov rdi, rax
  call rt_nat_to_int
  mov qword ptr [rbp-192], rax
  mov rdi, [rbp-128]
  mov rsi, rax
  call rt_add
  mov qword ptr [rbp-200], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-208], rax
  mov rdx, rax
  mov rax, [rdx]
  mov rax, [rdx+8]
  mov qword ptr [rbp-208], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-240], rax
  mov rdi, [rbp-120]
  mov qword ptr [rbp-120], 0
  mov rsi, [rbp-200]
  mov rdx, rax
  mov qword ptr [rbp-240], 0
  call vuna_Vunac_x46_Core_x46_Term_x46_mapTermScoped
  mov qword ptr [rbp-248], rax
  call rt_alloc32
  mov qword ptr [rbp-256], rax
  mov rax, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov rdx, [rbp-256]
  mov qword ptr [rdx], rax
  mov rax, [rbp-112]
  mov qword ptr [rbp-112], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-248]
  mov qword ptr [rbp-248], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Core_x46_Term_x46_mapTermScoped_lam673
vuna_Vunac_x46_Core_x46_Term_x46_mapTermScoped_lam673:
  push rbp
  mov rbp, rsp
  sub rsp, 96
  mov qword ptr [rbp-8], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov rax, [rdi+24]
  mov qword ptr [rbp-24], rax
  mov qword ptr [rbp-32], rsi
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-40], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-48], rax
  mov rax, rsi
  mov qword ptr [rbp-56], rax
  mov rdi, rax
  mov qword ptr [rbp-56], 0
  call vuna_Base_x46_Data_x46_Tuple_x46_Ops_x46_firstOf
  mov qword ptr [rbp-64], rax
  mov rdi, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rsi, [rbp-48]
  mov rdx, rax
  mov qword ptr [rbp-64], 0
  call vuna_Vunac_x46_Core_x46_Term_x46_mapTermScoped
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-80], rax
  mov rdi, rax
  mov qword ptr [rbp-80], 0
  call vuna_Base_x46_Data_x46_Tuple_x46_Ops_x46_secondOf
  mov qword ptr [rbp-88], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-96], rax
  mov rax, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov rdx, [rbp-96]
  mov qword ptr [rdx], rax
  mov rax, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Core_x46_Term_x46_mapTermScoped_lam676
vuna_Vunac_x46_Core_x46_Term_x46_mapTermScoped_lam676:
  push rbp
  mov rbp, rsp
  sub rsp, 96
  mov qword ptr [rbp-8], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov rax, [rdi+24]
  mov qword ptr [rbp-24], rax
  mov qword ptr [rbp-32], rsi
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-40], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-48], rax
  mov rax, rsi
  mov qword ptr [rbp-56], rax
  mov rdi, rax
  mov qword ptr [rbp-56], 0
  call vuna_Base_x46_Data_x46_Tuple_x46_Ops_x46_firstOf
  mov qword ptr [rbp-64], rax
  mov rdi, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rsi, [rbp-48]
  mov rdx, rax
  mov qword ptr [rbp-64], 0
  call vuna_Vunac_x46_Core_x46_Term_x46_mapTermScoped
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-80], rax
  mov rdi, rax
  mov qword ptr [rbp-80], 0
  call vuna_Base_x46_Data_x46_Tuple_x46_Ops_x46_secondOf
  mov qword ptr [rbp-88], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-96], rax
  mov rax, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov rdx, [rbp-96]
  mov qword ptr [rdx], rax
  mov rax, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Core_x46_Term_x46_mapTermScoped_lam681
vuna_Vunac_x46_Core_x46_Term_x46_mapTermScoped_lam681:
  push rbp
  mov rbp, rsp
  sub rsp, 96
  mov qword ptr [rbp-8], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov rax, [rdi+24]
  mov qword ptr [rbp-24], rax
  mov qword ptr [rbp-32], rsi
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-40], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-48], rax
  mov rax, rsi
  mov qword ptr [rbp-56], rax
  mov rdi, rax
  mov qword ptr [rbp-56], 0
  call vuna_Base_x46_Data_x46_Tuple_x46_Ops_x46_firstOf
  mov qword ptr [rbp-64], rax
  mov rdi, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rsi, [rbp-48]
  mov rdx, rax
  mov qword ptr [rbp-64], 0
  call vuna_Vunac_x46_Core_x46_Term_x46_mapTermScoped
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-80], rax
  mov rdi, rax
  mov qword ptr [rbp-80], 0
  call vuna_Base_x46_Data_x46_Tuple_x46_Ops_x46_secondOf
  mov qword ptr [rbp-88], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-96], rax
  mov rax, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov rdx, [rbp-96]
  mov qword ptr [rdx], rax
  mov rax, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Core_x46_Term_x46_mapTermScoped
vuna_Vunac_x46_Core_x46_Term_x46_mapTermScoped:
  mov rax, 578
  mov [rip + rt_alloc_owner], rax
  push rbx
  push r12
  push r13
  push r14
  push rbp
  mov rbp, rsp
  sub rsp, 3264
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-3264], 0
  mov qword ptr [rbp-3184], 0
  mov qword ptr [rbp-3152], 0
  mov qword ptr [rbp-3128], 0
  mov qword ptr [rbp-3104], 0
  mov qword ptr [rbp-2656], 0
  mov qword ptr [rbp-2392], 0
  mov qword ptr [rbp-1872], 0
  mov qword ptr [rbp-1848], 0
  mov qword ptr [rbp-1824], 0
  mov qword ptr [rbp-1672], 0
  mov qword ptr [rbp-1664], 0
  mov qword ptr [rbp-1568], 0
  mov qword ptr [rbp-1544], 0
  mov qword ptr [rbp-1520], 0
  mov qword ptr [rbp-1072], 0
  mov qword ptr [rbp-808], 0
  mov qword ptr [rbp-288], 0
  mov qword ptr [rbp-264], 0
  mov qword ptr [rbp-240], 0
  mov qword ptr [rbp-88], 0
  mov qword ptr [rbp-80], 0
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-16], rdi
  mov rbx, rsi
  mov qword ptr [rbp-32], rdx
  .L593:
  mov rax, [rbp-16]
  mov qword ptr [rbp-40], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-48], rax
  cmp qword ptr [rbp-48], 1
  jne .L594
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov qword ptr [rbp-56], rax
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-64], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-72], rax
  mov rdx, rax
  mov rax, [rdx]
  mov r13, rax
  cmp r13, 16
  jne .L596
  mov rdx, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-96], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-104], rax
  mov rdx, rax
  mov qword ptr [rdx], 16
  mov rax, [rbp-96]
  mov qword ptr [rbp-96], 0
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-104], 0
  jmp .L597
  .L596:
  cmp r13, 15
  jne .L598
  .L596x:
  mov rdx, [rbp-72]
  mov rax, [rdx+8]
  mov qword ptr [rbp-112], rax
  mov rax, [rdx+16]
  mov qword ptr [rbp-120], rax
  mov qword ptr [rbp-72], 0
  mov rax, [rdx+24]
  mov qword ptr [rbp-128], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-136], rax
  mov rax, rbx
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-144], rax
  mov rax, [rbp-112]
  mov qword ptr [rbp-112], 0
  mov qword ptr [rbp-152], rax
  mov rdi, [rbp-136]
  mov qword ptr [rbp-136], 0
  mov rsi, [rbp-144]
  mov rdx, rax
  mov qword ptr [rbp-152], 0
  call vuna_Vunac_x46_Core_x46_Term_x46_mapTermScoped
  mov qword ptr [rbp-160], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-168], rax
  mov rax, rbx
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-176], rax
  mov rax, [rbp-120]
  mov qword ptr [rbp-120], 0
  mov qword ptr [rbp-184], rax
  mov rdi, [rbp-168]
  mov qword ptr [rbp-168], 0
  mov rsi, [rbp-176]
  mov rdx, rax
  mov qword ptr [rbp-184], 0
  call vuna_Vunac_x46_Core_x46_Term_x46_mapTermScoped
  mov qword ptr [rbp-192], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-200], rax
  mov rax, rbx
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-208], rax
  mov rax, [rbp-128]
  mov qword ptr [rbp-128], 0
  mov qword ptr [rbp-216], rax
  mov rdi, [rbp-200]
  mov qword ptr [rbp-200], 0
  mov rsi, [rbp-208]
  mov rdx, rax
  mov qword ptr [rbp-216], 0
  call vuna_Vunac_x46_Core_x46_Term_x46_mapTermScoped
  mov qword ptr [rbp-224], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-232], rax
  mov rdx, rax
  mov qword ptr [rdx], 15
  mov rax, [rbp-160]
  mov qword ptr [rbp-160], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-192]
  mov qword ptr [rbp-192], 0
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-224]
  mov qword ptr [rbp-224], 0
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  mov qword ptr [rbp-232], 0
  jmp .L599
  .L598:
  cmp r13, 14
  jne .L600
  .L598x:
  mov rdx, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-248], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-256], rax
  mov rdx, rax
  mov qword ptr [rdx], 14
  mov rax, [rbp-248]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-256], 0
  jmp .L601
  .L600:
  cmp r13, 13
  jne .L602
  .L600x:
  mov rdx, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-272], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-280], rax
  mov rdx, rax
  mov qword ptr [rdx], 13
  mov rax, [rbp-272]
  mov qword ptr [rbp-272], 0
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-280], 0
  jmp .L603
  .L602:
  cmp r13, 12
  jne .L604
  .L602x:
  mov rdx, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-296], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-304], rax
  mov rdx, rax
  mov qword ptr [rdx], 12
  mov rax, [rbp-296]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-304], 0
  jmp .L605
  .L604:
  cmp r13, 9
  jne .L606
  .L604x:
  mov rdx, [rbp-72]
  mov rax, [rdx+8]
  mov qword ptr [rbp-312], rax
  mov qword ptr [rbp-72], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-320], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-328], rax
  mov rax, rbx
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-336], rax
  mov rax, [rbp-312]
  mov qword ptr [rbp-312], 0
  mov qword ptr [rbp-344], rax
  mov rdi, [rbp-328]
  mov qword ptr [rbp-328], 0
  mov rsi, [rbp-336]
  mov rdx, rax
  mov qword ptr [rbp-344], 0
  call vuna_Vunac_x46_Core_x46_Term_x46_mapTermScoped
  mov qword ptr [rbp-352], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-360], rax
  lea rax, [rip + vuna_Vunac_x46_Core_x46_Term_x46_mapTermScoped_lam608]
  mov rdx, [rbp-360]
  mov qword ptr [rdx], rax
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rdx+16], rax
  mov qword ptr [rdx+24], rbx
  mov rax, rdx
  mov qword ptr [rbp-360], 0
  mov qword ptr [rbp-368], rax
  mov rax, [rbp-320]
  mov qword ptr [rbp-320], 0
  mov qword ptr [rbp-376], rax
  mov rdi, [rbp-368]
  mov qword ptr [rbp-368], 0
  mov rsi, rax
  mov qword ptr [rbp-376], 0
  call vuna_Base_x46_Data_x46_List_x46_map
  mov qword ptr [rbp-384], rax
  call rt_alloc32
  mov qword ptr [rbp-392], rax
  mov rdx, rax
  mov qword ptr [rdx], 9
  mov rax, [rbp-352]
  mov qword ptr [rbp-352], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-384]
  mov qword ptr [rbp-384], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-392], 0
  jmp .L607
  .L606:
  cmp r13, 11
  jne .L609
  .L606x:
  mov rdx, [rbp-72]
  mov rax, [rdx+8]
  mov qword ptr [rbp-400], rax
  mov rax, [rdx+16]
  mov qword ptr [rbp-408], rax
  mov rax, [rdx+24]
  mov qword ptr [rbp-416], rax
  mov rax, [rdx+32]
  mov qword ptr [rbp-424], rax
  mov qword ptr [rbp-72], 0
  mov rax, [rdx+40]
  mov qword ptr [rbp-432], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-440], rax
  mov rax, rbx
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-448], rax
  mov rax, [rbp-400]
  mov qword ptr [rbp-400], 0
  mov qword ptr [rbp-456], rax
  mov rdi, [rbp-440]
  mov qword ptr [rbp-440], 0
  mov rsi, [rbp-448]
  mov rdx, rax
  mov qword ptr [rbp-456], 0
  call vuna_Vunac_x46_Core_x46_Term_x46_mapTermScoped
  mov qword ptr [rbp-464], rax
  mov rax, [rbp-408]
  mov qword ptr [rbp-408], 0
  mov qword ptr [rbp-472], rax
  mov rax, [rbp-416]
  mov qword ptr [rbp-480], rax
  mov rax, [rbp-424]
  mov qword ptr [rbp-424], 0
  mov qword ptr [rbp-488], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-496], rax
  mov rax, rbx
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-504], rax
  mov rdi, [rbp-416]
  mov qword ptr [rbp-416], 0
  call vuna_Base_x46_Data_x46_List_x46_lengthInt
  mov qword ptr [rbp-512], rax
  mov rdi, rax
  mov qword ptr [rbp-512], 0
  call rt_nat_from_int
  mov qword ptr [rbp-520], rax
  mov rdi, rax
  call rt_nat_to_int
  mov qword ptr [rbp-528], rax
  mov rdi, [rbp-504]
  mov rsi, rax
  call rt_add
  mov qword ptr [rbp-536], rax
  mov rax, [rbp-432]
  mov qword ptr [rbp-432], 0
  mov qword ptr [rbp-544], rax
  mov rdi, [rbp-496]
  mov qword ptr [rbp-496], 0
  mov rsi, [rbp-536]
  mov rdx, rax
  mov qword ptr [rbp-544], 0
  call vuna_Vunac_x46_Core_x46_Term_x46_mapTermScoped
  mov qword ptr [rbp-552], rax
  mov rdi, 48
  call rt_alloc_fast
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-560], rax
  mov rdx, rax
  mov qword ptr [rdx], 11
  mov rax, [rbp-464]
  mov qword ptr [rbp-464], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-472]
  mov qword ptr [rbp-472], 0
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-480]
  mov qword ptr [rbp-480], 0
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-488]
  mov qword ptr [rbp-488], 0
  mov qword ptr [rdx+32], rax
  mov rax, [rbp-552]
  mov qword ptr [rbp-552], 0
  mov qword ptr [rdx+40], rax
  mov rax, rdx
  mov qword ptr [rbp-560], 0
  jmp .L610
  .L609:
  cmp r13, 10
  jne .L611
  .L609x:
  mov rdx, [rbp-72]
  mov rax, [rdx+8]
  mov qword ptr [rbp-568], rax
  mov rax, [rdx+16]
  mov qword ptr [rbp-576], rax
  mov rax, [rdx+24]
  mov qword ptr [rbp-584], rax
  mov rax, [rdx+32]
  mov qword ptr [rbp-592], rax
  mov qword ptr [rbp-72], 0
  mov rax, [rdx+40]
  mov qword ptr [rbp-600], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-608], rax
  mov rax, rbx
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-616], rax
  mov rax, [rbp-568]
  mov qword ptr [rbp-568], 0
  mov qword ptr [rbp-624], rax
  mov rdi, [rbp-608]
  mov qword ptr [rbp-608], 0
  mov rsi, [rbp-616]
  mov rdx, rax
  mov qword ptr [rbp-624], 0
  call vuna_Vunac_x46_Core_x46_Term_x46_mapTermScoped
  mov qword ptr [rbp-632], rax
  mov rax, [rbp-576]
  mov qword ptr [rbp-576], 0
  mov qword ptr [rbp-640], rax
  mov rax, [rbp-584]
  mov qword ptr [rbp-584], 0
  mov qword ptr [rbp-648], rax
  mov rax, [rbp-592]
  mov qword ptr [rbp-656], rax
  mov rax, [rbp-600]
  mov qword ptr [rbp-664], rax
  mov rdi, 48
  call rt_alloc_fast
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-672], rax
  mov rdx, rax
  mov qword ptr [rdx], 10
  mov rax, [rbp-632]
  mov qword ptr [rbp-632], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-640]
  mov qword ptr [rbp-640], 0
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-648]
  mov qword ptr [rbp-648], 0
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-656]
  mov qword ptr [rdx+32], rax
  mov rax, [rbp-664]
  mov qword ptr [rdx+40], rax
  mov rax, rdx
  mov qword ptr [rbp-672], 0
  jmp .L612
  .L611:
  cmp r13, 17
  jne .L613
  .L611x:
  mov rdx, [rbp-72]
  mov rax, [rdx+8]
  mov qword ptr [rbp-680], rax
  mov qword ptr [rbp-72], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-688], rax
  mov rax, [rbp-680]
  mov qword ptr [rbp-680], 0
  mov qword ptr [rbp-696], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-704], rax
  lea rax, [rip + vuna_Vunac_x46_Core_x46_Term_x46_mapTermScoped_lam615]
  mov rdx, [rbp-704]
  mov qword ptr [rdx], rax
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rdx+16], rax
  mov qword ptr [rdx+24], rbx
  mov rax, rdx
  mov qword ptr [rbp-704], 0
  mov qword ptr [rbp-712], rax
  mov rax, [rbp-688]
  mov qword ptr [rbp-688], 0
  mov qword ptr [rbp-720], rax
  mov rdi, [rbp-712]
  mov qword ptr [rbp-712], 0
  mov rsi, rax
  mov qword ptr [rbp-720], 0
  call vuna_Base_x46_Data_x46_List_x46_map
  mov qword ptr [rbp-728], rax
  call rt_alloc32
  mov qword ptr [rbp-736], rax
  mov rdx, rax
  mov qword ptr [rdx], 17
  mov rax, [rbp-696]
  mov qword ptr [rbp-696], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-728]
  mov qword ptr [rbp-728], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-736], 0
  jmp .L614
  .L613:
  cmp r13, 8
  jne .L616
  .L613x:
  mov rdx, [rbp-72]
  mov rax, [rdx+8]
  mov qword ptr [rbp-744], rax
  mov qword ptr [rbp-72], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-752], rax
  mov rax, [rbp-744]
  mov qword ptr [rbp-744], 0
  mov qword ptr [rbp-760], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-768], rax
  lea rax, [rip + vuna_Vunac_x46_Core_x46_Term_x46_mapTermScoped_lam618]
  mov rdx, [rbp-768]
  mov qword ptr [rdx], rax
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rdx+16], rax
  mov qword ptr [rdx+24], rbx
  mov rax, rdx
  mov qword ptr [rbp-768], 0
  mov qword ptr [rbp-776], rax
  mov rax, [rbp-752]
  mov qword ptr [rbp-752], 0
  mov qword ptr [rbp-784], rax
  mov rdi, [rbp-776]
  mov qword ptr [rbp-776], 0
  mov rsi, rax
  mov qword ptr [rbp-784], 0
  call vuna_Base_x46_Data_x46_List_x46_map
  mov qword ptr [rbp-792], rax
  call rt_alloc32
  mov qword ptr [rbp-800], rax
  mov rdx, rax
  mov qword ptr [rdx], 8
  mov rax, [rbp-760]
  mov qword ptr [rbp-760], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-792]
  mov qword ptr [rbp-792], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-800], 0
  jmp .L617
  .L616:
  cmp r13, 18
  jne .L619
  .L616x:
  mov rdx, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-816], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-824], rax
  mov rdx, rax
  mov qword ptr [rdx], 18
  mov rax, [rbp-816]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-824], 0
  jmp .L620
  .L619:
  cmp r13, 7
  jne .L621
  .L619x:
  mov rdx, [rbp-72]
  mov rax, [rdx+8]
  mov qword ptr [rbp-832], rax
  mov qword ptr [rbp-72], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-840], rax
  mov rax, [rbp-832]
  mov qword ptr [rbp-832], 0
  mov qword ptr [rbp-848], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-856], rax
  lea rax, [rip + vuna_Vunac_x46_Core_x46_Term_x46_mapTermScoped_lam623]
  mov rdx, [rbp-856]
  mov qword ptr [rdx], rax
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rdx+16], rax
  mov qword ptr [rdx+24], rbx
  mov rax, rdx
  mov qword ptr [rbp-856], 0
  mov qword ptr [rbp-864], rax
  mov rax, [rbp-840]
  mov qword ptr [rbp-840], 0
  mov qword ptr [rbp-872], rax
  mov rdi, [rbp-864]
  mov qword ptr [rbp-864], 0
  mov rsi, rax
  mov qword ptr [rbp-872], 0
  call vuna_Base_x46_Data_x46_List_x46_map
  mov qword ptr [rbp-880], rax
  call rt_alloc32
  mov qword ptr [rbp-888], rax
  mov rdx, rax
  mov qword ptr [rdx], 7
  mov rax, [rbp-848]
  mov qword ptr [rbp-848], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-880]
  mov qword ptr [rbp-880], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-888], 0
  jmp .L622
  .L621:
  cmp r13, 6
  jne .L624
  .L621x:
  mov rdx, [rbp-72]
  mov rax, [rdx+8]
  mov qword ptr [rbp-896], rax
  mov rax, [rdx+16]
  mov qword ptr [rbp-904], rax
  mov rax, [rdx+24]
  mov qword ptr [rbp-912], rax
  mov qword ptr [rbp-72], 0
  mov rax, [rdx+32]
  mov qword ptr [rbp-920], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-928], rax
  mov rax, rbx
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-936], rax
  mov rax, [rbp-896]
  mov qword ptr [rbp-896], 0
  mov qword ptr [rbp-944], rax
  mov rdi, [rbp-928]
  mov qword ptr [rbp-928], 0
  mov rsi, [rbp-936]
  mov rdx, rax
  mov qword ptr [rbp-944], 0
  call vuna_Vunac_x46_Core_x46_Term_x46_mapTermScoped
  mov qword ptr [rbp-952], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-960], rax
  mov rax, rbx
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-968], rax
  mov rax, [rbp-904]
  mov qword ptr [rbp-904], 0
  mov qword ptr [rbp-976], rax
  mov rdi, [rbp-960]
  mov qword ptr [rbp-960], 0
  mov rsi, [rbp-968]
  mov rdx, rax
  mov qword ptr [rbp-976], 0
  call vuna_Vunac_x46_Core_x46_Term_x46_mapTermScoped
  mov qword ptr [rbp-984], rax
  mov rax, [rbp-912]
  mov qword ptr [rbp-912], 0
  mov qword ptr [rbp-992], rax
  mov rax, [rbp-920]
  mov qword ptr [rbp-920], 0
  mov qword ptr [rbp-1000], rax
  mov rdi, 40
  call rt_alloc_fast
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-1008], rax
  mov rdx, rax
  mov qword ptr [rdx], 6
  mov rax, [rbp-952]
  mov qword ptr [rbp-952], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-984]
  mov qword ptr [rbp-984], 0
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-992]
  mov qword ptr [rbp-992], 0
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-1000]
  mov qword ptr [rbp-1000], 0
  mov qword ptr [rdx+32], rax
  mov rax, rdx
  mov qword ptr [rbp-1008], 0
  jmp .L625
  .L624:
  cmp r13, 5
  jne .L626
  .L624x:
  mov rdx, [rbp-72]
  mov rax, [rdx+8]
  mov qword ptr [rbp-1016], rax
  mov rax, [rdx+16]
  mov qword ptr [rbp-1024], rax
  mov rax, [rdx+24]
  mov qword ptr [rbp-1032], rax
  mov rax, [rdx+32]
  mov qword ptr [rbp-1040], rax
  mov qword ptr [rbp-72], 0
  mov rax, [rdx+40]
  mov qword ptr [rbp-1048], rax
  mov rax, [rbp-1032]
  mov qword ptr [rbp-1032], 0
  mov qword ptr [rbp-1056], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-1064], rax
  cmp qword ptr [rbp-1064], 1
  jne .L628
  mov rdx, [rbp-1056]
  mov qword ptr [rbp-1056], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-1080], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-1088], rax
  mov rax, [rdx+8]
  mov qword ptr [rbp-1096], rax
  mov qword ptr [rbp-1080], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-1104], rax
  mov rax, [rbp-1096]
  mov qword ptr [rbp-1096], 0
  mov qword ptr [rbp-1112], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-1120], rax
  cmp qword ptr [rbp-1120], 0
  jne .L630
  lea rax, [rip + rt_zero_ctor]
  jmp .L631
  .L630:
  cmp qword ptr [rbp-1120], 1
  jne .L632
  .L630x:
  mov rdx, [rbp-1112]
  mov qword ptr [rbp-1112], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-1128], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-1136], rax
  mov rax, rbx
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-1144], rax
  mov rax, [rbp-1128]
  mov qword ptr [rbp-1128], 0
  mov qword ptr [rbp-1152], rax
  mov rdi, [rbp-1136]
  mov qword ptr [rbp-1136], 0
  mov rsi, [rbp-1144]
  mov rdx, rax
  mov qword ptr [rbp-1152], 0
  call vuna_Vunac_x46_Core_x46_Term_x46_mapTermScoped
  mov qword ptr [rbp-1160], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1168], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1160]
  mov qword ptr [rbp-1160], 0
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-1168], 0
  jmp .L633
  .L632:
  call rt_trap_impossible
  .L633:
  .L631:
  mov qword ptr [rbp-1176], rax
  mov rax, [rbp-1104]
  mov qword ptr [rbp-1104], 0
  mov qword ptr [rbp-1184], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-1192], rax
  cmp qword ptr [rbp-1192], 0
  jne .L634
  lea rax, [rip + rt_zero_ctor]
  jmp .L635
  .L634:
  cmp qword ptr [rbp-1192], 1
  jne .L636
  .L634x:
  mov rdx, [rbp-1184]
  mov qword ptr [rbp-1184], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-1200], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-1208], rax
  mov rax, rbx
  add rax, 1
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-1216], rax
  mov rax, [rbp-1200]
  mov qword ptr [rbp-1200], 0
  mov qword ptr [rbp-1224], rax
  mov rdi, [rbp-1208]
  mov qword ptr [rbp-1208], 0
  mov rsi, [rbp-1216]
  mov rdx, rax
  mov qword ptr [rbp-1224], 0
  call vuna_Vunac_x46_Core_x46_Term_x46_mapTermScoped
  mov qword ptr [rbp-1232], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1240], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1232]
  mov qword ptr [rbp-1232], 0
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-1240], 0
  jmp .L637
  .L636:
  call rt_trap_impossible
  .L637:
  .L635:
  mov qword ptr [rbp-1248], rax
  mov rax, [rbp-1088]
  mov qword ptr [rbp-1088], 0
  mov qword ptr [rbp-1256], rax
  mov rax, [rbp-1176]
  mov qword ptr [rbp-1176], 0
  mov qword ptr [rbp-1264], rax
  mov rax, [rbp-1248]
  mov qword ptr [rbp-1248], 0
  mov qword ptr [rbp-1272], rax
  call rt_alloc32
  mov qword ptr [rbp-1280], rax
  mov rax, [rbp-1256]
  mov qword ptr [rbp-1256], 0
  mov rdx, [rbp-1280]
  mov qword ptr [rdx], rax
  mov rax, [rbp-1264]
  mov qword ptr [rbp-1264], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1272]
  mov qword ptr [rbp-1272], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-1280], 0
  mov qword ptr [rbp-1288], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1296], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1288]
  mov qword ptr [rbp-1288], 0
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-1296], 0
  jmp .L629
  .L628:
  cmp qword ptr [rbp-1064], 0
  jne .L638
  .L628x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L639
  .L638:
  call rt_trap_impossible
  .L639:
  .L629:
  mov qword ptr [rbp-1304], rax
  mov rax, [rbp-1016]
  mov qword ptr [rbp-1016], 0
  mov qword ptr [rbp-1312], rax
  mov rax, [rbp-1024]
  mov qword ptr [rbp-1024], 0
  mov qword ptr [rbp-1320], rax
  mov rax, [rbp-1304]
  mov qword ptr [rbp-1304], 0
  mov qword ptr [rbp-1328], rax
  mov rax, [rbp-1040]
  mov qword ptr [rbp-1040], 0
  mov qword ptr [rbp-1336], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-1344], rax
  mov rax, rbx
  add rax, 1
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-1352], rax
  mov rax, [rbp-1048]
  mov qword ptr [rbp-1048], 0
  mov qword ptr [rbp-1360], rax
  mov rdi, [rbp-1344]
  mov qword ptr [rbp-1344], 0
  mov rsi, [rbp-1352]
  mov rdx, rax
  mov qword ptr [rbp-1360], 0
  call vuna_Vunac_x46_Core_x46_Term_x46_mapTermScoped
  mov qword ptr [rbp-1368], rax
  mov rdi, 48
  call rt_alloc_fast
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-1376], rax
  mov rdx, rax
  mov qword ptr [rdx], 5
  mov rax, [rbp-1312]
  mov qword ptr [rbp-1312], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1320]
  mov qword ptr [rbp-1320], 0
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-1328]
  mov qword ptr [rbp-1328], 0
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-1336]
  mov qword ptr [rbp-1336], 0
  mov qword ptr [rdx+32], rax
  mov rax, [rbp-1368]
  mov qword ptr [rbp-1368], 0
  mov qword ptr [rdx+40], rax
  mov rax, rdx
  mov qword ptr [rbp-1376], 0
  jmp .L627
  .L626:
  cmp r13, 4
  jne .L640
  .L626x:
  mov rdx, [rbp-72]
  mov rax, [rdx+8]
  mov qword ptr [rbp-1384], rax
  mov rax, [rdx+16]
  mov qword ptr [rbp-1392], rax
  mov rax, [rdx+24]
  mov qword ptr [rbp-1400], rax
  mov rax, [rdx+32]
  mov qword ptr [rbp-1408], rax
  mov qword ptr [rbp-72], 0
  mov rax, [rdx+40]
  mov qword ptr [rbp-1416], rax
  mov rax, [rbp-1384]
  mov qword ptr [rbp-1384], 0
  mov qword ptr [rbp-1424], rax
  mov rax, [rbp-1392]
  mov qword ptr [rbp-1432], rax
  mov rax, [rbp-1400]
  mov qword ptr [rbp-1400], 0
  mov qword ptr [rbp-1440], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-1448], rax
  mov rax, rbx
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-1456], rax
  mov rax, [rbp-1408]
  mov qword ptr [rbp-1408], 0
  mov qword ptr [rbp-1464], rax
  mov rdi, [rbp-1448]
  mov qword ptr [rbp-1448], 0
  mov rsi, [rbp-1456]
  mov rdx, rax
  mov qword ptr [rbp-1464], 0
  call vuna_Vunac_x46_Core_x46_Term_x46_mapTermScoped
  mov qword ptr [rbp-1472], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-1480], rax
  mov rax, rbx
  add rax, 1
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-1488], rax
  mov rax, [rbp-1416]
  mov qword ptr [rbp-1416], 0
  mov qword ptr [rbp-1496], rax
  mov rdi, [rbp-1480]
  mov qword ptr [rbp-1480], 0
  mov rsi, [rbp-1488]
  mov rdx, rax
  mov qword ptr [rbp-1496], 0
  call vuna_Vunac_x46_Core_x46_Term_x46_mapTermScoped
  mov qword ptr [rbp-1504], rax
  mov rdi, 48
  call rt_alloc_fast
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-1512], rax
  mov rdx, rax
  mov qword ptr [rdx], 4
  mov rax, [rbp-1424]
  mov qword ptr [rbp-1424], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1432]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-1440]
  mov qword ptr [rbp-1440], 0
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-1472]
  mov qword ptr [rbp-1472], 0
  mov qword ptr [rdx+32], rax
  mov rax, [rbp-1504]
  mov qword ptr [rbp-1504], 0
  mov qword ptr [rdx+40], rax
  mov rax, rdx
  mov qword ptr [rbp-1512], 0
  jmp .L641
  .L640:
  cmp r13, 3
  jne .L642
  .L640x:
  mov rdx, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-1528], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1536], rax
  mov rdx, rax
  mov qword ptr [rdx], 3
  mov rax, [rbp-1528]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-1536], 0
  jmp .L643
  .L642:
  cmp r13, 2
  jne .L644
  .L642x:
  mov rdx, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-1552], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1560], rax
  mov rdx, rax
  mov qword ptr [rdx], 2
  mov rax, [rbp-1552]
  mov qword ptr [rbp-1552], 0
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-1560], 0
  jmp .L645
  .L644:
  cmp r13, 1
  jne .L646
  .L644x:
  mov rdx, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-1576], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1584], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1576]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-1584], 0
  jmp .L647
  .L646:
  test r13, r13
  jne .L648
  .L646x:
  mov rdx, [rbp-72]
  mov rax, [rdx+8]
  mov qword ptr [rbp-1592], rax
  mov rax, [rdx+16]
  mov qword ptr [rbp-1600], rax
  mov qword ptr [rbp-72], 0
  mov rax, [rdx+24]
  mov qword ptr [rbp-1608], rax
  xor rax, rax
  mov r11, [rbp-1600]
  mov r10, [rbp-56]
  mov r8, rbx
  add r10, r8
  shl r10, 1
  sar r10, 1
  cmp r11, r10
  sete al
  test rax, rax
  je .L650
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], 0
  jmp .L651
  .L650:
  mov rax, [rbp-1592]
  mov qword ptr [rbp-1592], 0
  mov qword ptr [rbp-1616], rax
  mov rax, [rbp-1600]
  mov qword ptr [rbp-1624], rax
  mov rax, [rbp-1608]
  mov qword ptr [rbp-1608], 0
  mov qword ptr [rbp-1632], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-1640], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-1616]
  mov qword ptr [rbp-1616], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1624]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-1632]
  mov qword ptr [rbp-1632], 0
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  .L651:
  jmp .L649
  .L648:
  call rt_trap_impossible
  .L649:
  .L647:
  .L645:
  .L643:
  .L641:
  .L627:
  .L625:
  .L622:
  .L620:
  .L617:
  .L614:
  .L612:
  .L610:
  .L607:
  .L605:
  .L603:
  .L601:
  .L599:
  .L597:
  jmp .L595
  .L594:
  cmp qword ptr [rbp-48], 0
  jne .L652
  .L594x:
  mov rdx, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-1648], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-1656], rax
  mov rdx, rax
  mov rax, [rdx]
  mov r12, rax
  cmp r12, 16
  jne .L654
  mov rdx, [rbp-1656]
  mov qword ptr [rbp-1656], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-1680], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1688], rax
  mov rdx, rax
  mov qword ptr [rdx], 16
  mov rax, [rbp-1680]
  mov qword ptr [rbp-1680], 0
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-1688], 0
  jmp .L655
  .L654:
  cmp r12, 15
  jne .L656
  .L654x:
  mov rdx, [rbp-1656]
  mov rax, [rdx+8]
  mov qword ptr [rbp-1696], rax
  mov rax, [rdx+16]
  mov qword ptr [rbp-1704], rax
  mov qword ptr [rbp-1656], 0
  mov rax, [rdx+24]
  mov qword ptr [rbp-1712], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-1720], rax
  mov rax, rbx
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-1728], rax
  mov rax, [rbp-1696]
  mov qword ptr [rbp-1696], 0
  mov qword ptr [rbp-1736], rax
  mov rdi, [rbp-1720]
  mov qword ptr [rbp-1720], 0
  mov rsi, [rbp-1728]
  mov rdx, rax
  mov qword ptr [rbp-1736], 0
  call vuna_Vunac_x46_Core_x46_Term_x46_mapTermScoped
  mov qword ptr [rbp-1744], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-1752], rax
  mov rax, rbx
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-1760], rax
  mov rax, [rbp-1704]
  mov qword ptr [rbp-1704], 0
  mov qword ptr [rbp-1768], rax
  mov rdi, [rbp-1752]
  mov qword ptr [rbp-1752], 0
  mov rsi, [rbp-1760]
  mov rdx, rax
  mov qword ptr [rbp-1768], 0
  call vuna_Vunac_x46_Core_x46_Term_x46_mapTermScoped
  mov qword ptr [rbp-1776], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-1784], rax
  mov rax, rbx
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-1792], rax
  mov rax, [rbp-1712]
  mov qword ptr [rbp-1712], 0
  mov qword ptr [rbp-1800], rax
  mov rdi, [rbp-1784]
  mov qword ptr [rbp-1784], 0
  mov rsi, [rbp-1792]
  mov rdx, rax
  mov qword ptr [rbp-1800], 0
  call vuna_Vunac_x46_Core_x46_Term_x46_mapTermScoped
  mov qword ptr [rbp-1808], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-1816], rax
  mov rdx, rax
  mov qword ptr [rdx], 15
  mov rax, [rbp-1744]
  mov qword ptr [rbp-1744], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1776]
  mov qword ptr [rbp-1776], 0
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-1808]
  mov qword ptr [rbp-1808], 0
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  mov qword ptr [rbp-1816], 0
  jmp .L657
  .L656:
  cmp r12, 14
  jne .L658
  .L656x:
  mov rdx, [rbp-1656]
  mov qword ptr [rbp-1656], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-1832], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1840], rax
  mov rdx, rax
  mov qword ptr [rdx], 14
  mov rax, [rbp-1832]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-1840], 0
  jmp .L659
  .L658:
  cmp r12, 13
  jne .L660
  .L658x:
  mov rdx, [rbp-1656]
  mov qword ptr [rbp-1656], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-1856], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1864], rax
  mov rdx, rax
  mov qword ptr [rdx], 13
  mov rax, [rbp-1856]
  mov qword ptr [rbp-1856], 0
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-1864], 0
  jmp .L661
  .L660:
  cmp r12, 12
  jne .L662
  .L660x:
  mov rdx, [rbp-1656]
  mov qword ptr [rbp-1656], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-1880], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1888], rax
  mov rdx, rax
  mov qword ptr [rdx], 12
  mov rax, [rbp-1880]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-1888], 0
  jmp .L663
  .L662:
  cmp r12, 9
  jne .L664
  .L662x:
  mov rdx, [rbp-1656]
  mov rax, [rdx+8]
  mov qword ptr [rbp-1896], rax
  mov qword ptr [rbp-1656], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-1904], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-1912], rax
  mov rax, rbx
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-1920], rax
  mov rax, [rbp-1896]
  mov qword ptr [rbp-1896], 0
  mov qword ptr [rbp-1928], rax
  mov rdi, [rbp-1912]
  mov qword ptr [rbp-1912], 0
  mov rsi, [rbp-1920]
  mov rdx, rax
  mov qword ptr [rbp-1928], 0
  call vuna_Vunac_x46_Core_x46_Term_x46_mapTermScoped
  mov qword ptr [rbp-1936], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-1944], rax
  lea rax, [rip + vuna_Vunac_x46_Core_x46_Term_x46_mapTermScoped_lam666]
  mov rdx, [rbp-1944]
  mov qword ptr [rdx], rax
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rdx+16], rax
  mov qword ptr [rdx+24], rbx
  mov rax, rdx
  mov qword ptr [rbp-1944], 0
  mov qword ptr [rbp-1952], rax
  mov rax, [rbp-1904]
  mov qword ptr [rbp-1904], 0
  mov qword ptr [rbp-1960], rax
  mov rdi, [rbp-1952]
  mov qword ptr [rbp-1952], 0
  mov rsi, rax
  mov qword ptr [rbp-1960], 0
  call vuna_Base_x46_Data_x46_List_x46_map
  mov qword ptr [rbp-1968], rax
  call rt_alloc32
  mov qword ptr [rbp-1976], rax
  mov rdx, rax
  mov qword ptr [rdx], 9
  mov rax, [rbp-1936]
  mov qword ptr [rbp-1936], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1968]
  mov qword ptr [rbp-1968], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-1976], 0
  jmp .L665
  .L664:
  cmp r12, 11
  jne .L667
  .L664x:
  mov rdx, [rbp-1656]
  mov rax, [rdx+8]
  mov qword ptr [rbp-1984], rax
  mov rax, [rdx+16]
  mov qword ptr [rbp-1992], rax
  mov rax, [rdx+24]
  mov qword ptr [rbp-2000], rax
  mov rax, [rdx+32]
  mov qword ptr [rbp-2008], rax
  mov qword ptr [rbp-1656], 0
  mov rax, [rdx+40]
  mov qword ptr [rbp-2016], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-2024], rax
  mov rax, rbx
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-2032], rax
  mov rax, [rbp-1984]
  mov qword ptr [rbp-1984], 0
  mov qword ptr [rbp-2040], rax
  mov rdi, [rbp-2024]
  mov qword ptr [rbp-2024], 0
  mov rsi, [rbp-2032]
  mov rdx, rax
  mov qword ptr [rbp-2040], 0
  call vuna_Vunac_x46_Core_x46_Term_x46_mapTermScoped
  mov qword ptr [rbp-2048], rax
  mov rax, [rbp-1992]
  mov qword ptr [rbp-1992], 0
  mov qword ptr [rbp-2056], rax
  mov rax, [rbp-2000]
  mov qword ptr [rbp-2064], rax
  mov rax, [rbp-2008]
  mov qword ptr [rbp-2008], 0
  mov qword ptr [rbp-2072], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-2080], rax
  mov rax, rbx
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-2088], rax
  mov rdi, [rbp-2000]
  mov qword ptr [rbp-2000], 0
  call vuna_Base_x46_Data_x46_List_x46_lengthInt
  mov qword ptr [rbp-2096], rax
  mov rdi, rax
  mov qword ptr [rbp-2096], 0
  call rt_nat_from_int
  mov qword ptr [rbp-2104], rax
  mov rdi, rax
  call rt_nat_to_int
  mov qword ptr [rbp-2112], rax
  mov rdi, [rbp-2088]
  mov rsi, rax
  call rt_add
  mov qword ptr [rbp-2120], rax
  mov rax, [rbp-2016]
  mov qword ptr [rbp-2016], 0
  mov qword ptr [rbp-2128], rax
  mov rdi, [rbp-2080]
  mov qword ptr [rbp-2080], 0
  mov rsi, [rbp-2120]
  mov rdx, rax
  mov qword ptr [rbp-2128], 0
  call vuna_Vunac_x46_Core_x46_Term_x46_mapTermScoped
  mov qword ptr [rbp-2136], rax
  mov rdi, 48
  call rt_alloc_fast
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-2144], rax
  mov rdx, rax
  mov qword ptr [rdx], 11
  mov rax, [rbp-2048]
  mov qword ptr [rbp-2048], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-2056]
  mov qword ptr [rbp-2056], 0
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-2064]
  mov qword ptr [rbp-2064], 0
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-2072]
  mov qword ptr [rbp-2072], 0
  mov qword ptr [rdx+32], rax
  mov rax, [rbp-2136]
  mov qword ptr [rbp-2136], 0
  mov qword ptr [rdx+40], rax
  mov rax, rdx
  mov qword ptr [rbp-2144], 0
  jmp .L668
  .L667:
  cmp r12, 10
  jne .L669
  .L667x:
  mov rdx, [rbp-1656]
  mov rax, [rdx+8]
  mov qword ptr [rbp-2152], rax
  mov rax, [rdx+16]
  mov qword ptr [rbp-2160], rax
  mov rax, [rdx+24]
  mov qword ptr [rbp-2168], rax
  mov rax, [rdx+32]
  mov qword ptr [rbp-2176], rax
  mov qword ptr [rbp-1656], 0
  mov rax, [rdx+40]
  mov qword ptr [rbp-2184], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-2192], rax
  mov rax, rbx
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-2200], rax
  mov rax, [rbp-2152]
  mov qword ptr [rbp-2152], 0
  mov qword ptr [rbp-2208], rax
  mov rdi, [rbp-2192]
  mov qword ptr [rbp-2192], 0
  mov rsi, [rbp-2200]
  mov rdx, rax
  mov qword ptr [rbp-2208], 0
  call vuna_Vunac_x46_Core_x46_Term_x46_mapTermScoped
  mov qword ptr [rbp-2216], rax
  mov rax, [rbp-2160]
  mov qword ptr [rbp-2160], 0
  mov qword ptr [rbp-2224], rax
  mov rax, [rbp-2168]
  mov qword ptr [rbp-2168], 0
  mov qword ptr [rbp-2232], rax
  mov rax, [rbp-2176]
  mov qword ptr [rbp-2240], rax
  mov rax, [rbp-2184]
  mov qword ptr [rbp-2248], rax
  mov rdi, 48
  call rt_alloc_fast
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-2256], rax
  mov rdx, rax
  mov qword ptr [rdx], 10
  mov rax, [rbp-2216]
  mov qword ptr [rbp-2216], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-2224]
  mov qword ptr [rbp-2224], 0
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-2232]
  mov qword ptr [rbp-2232], 0
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-2240]
  mov qword ptr [rdx+32], rax
  mov rax, [rbp-2248]
  mov qword ptr [rdx+40], rax
  mov rax, rdx
  mov qword ptr [rbp-2256], 0
  jmp .L670
  .L669:
  cmp r12, 17
  jne .L671
  .L669x:
  mov rdx, [rbp-1656]
  mov rax, [rdx+8]
  mov qword ptr [rbp-2264], rax
  mov qword ptr [rbp-1656], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-2272], rax
  mov rax, [rbp-2264]
  mov qword ptr [rbp-2264], 0
  mov qword ptr [rbp-2280], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-2288], rax
  lea rax, [rip + vuna_Vunac_x46_Core_x46_Term_x46_mapTermScoped_lam673]
  mov rdx, [rbp-2288]
  mov qword ptr [rdx], rax
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rdx+16], rax
  mov qword ptr [rdx+24], rbx
  mov rax, rdx
  mov qword ptr [rbp-2288], 0
  mov qword ptr [rbp-2296], rax
  mov rax, [rbp-2272]
  mov qword ptr [rbp-2272], 0
  mov qword ptr [rbp-2304], rax
  mov rdi, [rbp-2296]
  mov qword ptr [rbp-2296], 0
  mov rsi, rax
  mov qword ptr [rbp-2304], 0
  call vuna_Base_x46_Data_x46_List_x46_map
  mov qword ptr [rbp-2312], rax
  call rt_alloc32
  mov qword ptr [rbp-2320], rax
  mov rdx, rax
  mov qword ptr [rdx], 17
  mov rax, [rbp-2280]
  mov qword ptr [rbp-2280], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-2312]
  mov qword ptr [rbp-2312], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-2320], 0
  jmp .L672
  .L671:
  cmp r12, 8
  jne .L674
  .L671x:
  mov rdx, [rbp-1656]
  mov rax, [rdx+8]
  mov qword ptr [rbp-2328], rax
  mov qword ptr [rbp-1656], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-2336], rax
  mov rax, [rbp-2328]
  mov qword ptr [rbp-2328], 0
  mov qword ptr [rbp-2344], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-2352], rax
  lea rax, [rip + vuna_Vunac_x46_Core_x46_Term_x46_mapTermScoped_lam676]
  mov rdx, [rbp-2352]
  mov qword ptr [rdx], rax
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rdx+16], rax
  mov qword ptr [rdx+24], rbx
  mov rax, rdx
  mov qword ptr [rbp-2352], 0
  mov qword ptr [rbp-2360], rax
  mov rax, [rbp-2336]
  mov qword ptr [rbp-2336], 0
  mov qword ptr [rbp-2368], rax
  mov rdi, [rbp-2360]
  mov qword ptr [rbp-2360], 0
  mov rsi, rax
  mov qword ptr [rbp-2368], 0
  call vuna_Base_x46_Data_x46_List_x46_map
  mov qword ptr [rbp-2376], rax
  call rt_alloc32
  mov qword ptr [rbp-2384], rax
  mov rdx, rax
  mov qword ptr [rdx], 8
  mov rax, [rbp-2344]
  mov qword ptr [rbp-2344], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-2376]
  mov qword ptr [rbp-2376], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-2384], 0
  jmp .L675
  .L674:
  cmp r12, 18
  jne .L677
  .L674x:
  mov rdx, [rbp-1656]
  mov qword ptr [rbp-1656], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-2400], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-2408], rax
  mov rdx, rax
  mov qword ptr [rdx], 18
  mov rax, [rbp-2400]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-2408], 0
  jmp .L678
  .L677:
  cmp r12, 7
  jne .L679
  .L677x:
  mov rdx, [rbp-1656]
  mov rax, [rdx+8]
  mov qword ptr [rbp-2416], rax
  mov qword ptr [rbp-1656], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-2424], rax
  mov rax, [rbp-2416]
  mov qword ptr [rbp-2416], 0
  mov qword ptr [rbp-2432], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-2440], rax
  lea rax, [rip + vuna_Vunac_x46_Core_x46_Term_x46_mapTermScoped_lam681]
  mov rdx, [rbp-2440]
  mov qword ptr [rdx], rax
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rdx+16], rax
  mov qword ptr [rdx+24], rbx
  mov rax, rdx
  mov qword ptr [rbp-2440], 0
  mov qword ptr [rbp-2448], rax
  mov rax, [rbp-2424]
  mov qword ptr [rbp-2424], 0
  mov qword ptr [rbp-2456], rax
  mov rdi, [rbp-2448]
  mov qword ptr [rbp-2448], 0
  mov rsi, rax
  mov qword ptr [rbp-2456], 0
  call vuna_Base_x46_Data_x46_List_x46_map
  mov qword ptr [rbp-2464], rax
  call rt_alloc32
  mov qword ptr [rbp-2472], rax
  mov rdx, rax
  mov qword ptr [rdx], 7
  mov rax, [rbp-2432]
  mov qword ptr [rbp-2432], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-2464]
  mov qword ptr [rbp-2464], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-2472], 0
  jmp .L680
  .L679:
  cmp r12, 6
  jne .L682
  .L679x:
  mov rdx, [rbp-1656]
  mov rax, [rdx+8]
  mov qword ptr [rbp-2480], rax
  mov rax, [rdx+16]
  mov qword ptr [rbp-2488], rax
  mov rax, [rdx+24]
  mov qword ptr [rbp-2496], rax
  mov qword ptr [rbp-1656], 0
  mov rax, [rdx+32]
  mov qword ptr [rbp-2504], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-2512], rax
  mov rax, rbx
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-2520], rax
  mov rax, [rbp-2480]
  mov qword ptr [rbp-2480], 0
  mov qword ptr [rbp-2528], rax
  mov rdi, [rbp-2512]
  mov qword ptr [rbp-2512], 0
  mov rsi, [rbp-2520]
  mov rdx, rax
  mov qword ptr [rbp-2528], 0
  call vuna_Vunac_x46_Core_x46_Term_x46_mapTermScoped
  mov qword ptr [rbp-2536], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-2544], rax
  mov rax, rbx
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-2552], rax
  mov rax, [rbp-2488]
  mov qword ptr [rbp-2488], 0
  mov qword ptr [rbp-2560], rax
  mov rdi, [rbp-2544]
  mov qword ptr [rbp-2544], 0
  mov rsi, [rbp-2552]
  mov rdx, rax
  mov qword ptr [rbp-2560], 0
  call vuna_Vunac_x46_Core_x46_Term_x46_mapTermScoped
  mov qword ptr [rbp-2568], rax
  mov rax, [rbp-2496]
  mov qword ptr [rbp-2496], 0
  mov qword ptr [rbp-2576], rax
  mov rax, [rbp-2504]
  mov qword ptr [rbp-2504], 0
  mov qword ptr [rbp-2584], rax
  mov rdi, 40
  call rt_alloc_fast
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-2592], rax
  mov rdx, rax
  mov qword ptr [rdx], 6
  mov rax, [rbp-2536]
  mov qword ptr [rbp-2536], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-2568]
  mov qword ptr [rbp-2568], 0
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-2576]
  mov qword ptr [rbp-2576], 0
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-2584]
  mov qword ptr [rbp-2584], 0
  mov qword ptr [rdx+32], rax
  mov rax, rdx
  mov qword ptr [rbp-2592], 0
  jmp .L683
  .L682:
  cmp r12, 5
  jne .L684
  .L682x:
  mov rdx, [rbp-1656]
  mov rax, [rdx+8]
  mov qword ptr [rbp-2600], rax
  mov rax, [rdx+16]
  mov qword ptr [rbp-2608], rax
  mov rax, [rdx+24]
  mov qword ptr [rbp-2616], rax
  mov rax, [rdx+32]
  mov qword ptr [rbp-2624], rax
  mov qword ptr [rbp-1656], 0
  mov rax, [rdx+40]
  mov qword ptr [rbp-2632], rax
  mov rax, [rbp-2616]
  mov qword ptr [rbp-2616], 0
  mov qword ptr [rbp-2640], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-2648], rax
  cmp qword ptr [rbp-2648], 1
  jne .L686
  mov rdx, [rbp-2640]
  mov qword ptr [rbp-2640], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-2664], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-2672], rax
  mov rax, [rdx+8]
  mov qword ptr [rbp-2680], rax
  mov qword ptr [rbp-2664], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-2688], rax
  mov rax, [rbp-2680]
  mov qword ptr [rbp-2680], 0
  mov qword ptr [rbp-2696], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-2704], rax
  cmp qword ptr [rbp-2704], 0
  jne .L688
  lea rax, [rip + rt_zero_ctor]
  jmp .L689
  .L688:
  cmp qword ptr [rbp-2704], 1
  jne .L690
  .L688x:
  mov rdx, [rbp-2696]
  mov qword ptr [rbp-2696], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-2712], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-2720], rax
  mov rax, rbx
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-2728], rax
  mov rax, [rbp-2712]
  mov qword ptr [rbp-2712], 0
  mov qword ptr [rbp-2736], rax
  mov rdi, [rbp-2720]
  mov qword ptr [rbp-2720], 0
  mov rsi, [rbp-2728]
  mov rdx, rax
  mov qword ptr [rbp-2736], 0
  call vuna_Vunac_x46_Core_x46_Term_x46_mapTermScoped
  mov qword ptr [rbp-2744], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-2752], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-2744]
  mov qword ptr [rbp-2744], 0
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-2752], 0
  jmp .L691
  .L690:
  call rt_trap_impossible
  .L691:
  .L689:
  mov qword ptr [rbp-2760], rax
  mov rax, [rbp-2688]
  mov qword ptr [rbp-2688], 0
  mov qword ptr [rbp-2768], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-2776], rax
  cmp qword ptr [rbp-2776], 0
  jne .L692
  lea rax, [rip + rt_zero_ctor]
  jmp .L693
  .L692:
  cmp qword ptr [rbp-2776], 1
  jne .L694
  .L692x:
  mov rdx, [rbp-2768]
  mov qword ptr [rbp-2768], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-2784], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-2792], rax
  mov rax, rbx
  add rax, 1
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-2800], rax
  mov rax, [rbp-2784]
  mov qword ptr [rbp-2784], 0
  mov qword ptr [rbp-2808], rax
  mov rdi, [rbp-2792]
  mov qword ptr [rbp-2792], 0
  mov rsi, [rbp-2800]
  mov rdx, rax
  mov qword ptr [rbp-2808], 0
  call vuna_Vunac_x46_Core_x46_Term_x46_mapTermScoped
  mov qword ptr [rbp-2816], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-2824], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-2816]
  mov qword ptr [rbp-2816], 0
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-2824], 0
  jmp .L695
  .L694:
  call rt_trap_impossible
  .L695:
  .L693:
  mov qword ptr [rbp-2832], rax
  mov rax, [rbp-2672]
  mov qword ptr [rbp-2672], 0
  mov qword ptr [rbp-2840], rax
  mov rax, [rbp-2760]
  mov qword ptr [rbp-2760], 0
  mov qword ptr [rbp-2848], rax
  mov rax, [rbp-2832]
  mov qword ptr [rbp-2832], 0
  mov qword ptr [rbp-2856], rax
  call rt_alloc32
  mov qword ptr [rbp-2864], rax
  mov rax, [rbp-2840]
  mov qword ptr [rbp-2840], 0
  mov rdx, [rbp-2864]
  mov qword ptr [rdx], rax
  mov rax, [rbp-2848]
  mov qword ptr [rbp-2848], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-2856]
  mov qword ptr [rbp-2856], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-2864], 0
  mov qword ptr [rbp-2872], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-2880], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-2872]
  mov qword ptr [rbp-2872], 0
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-2880], 0
  jmp .L687
  .L686:
  cmp qword ptr [rbp-2648], 0
  jne .L696
  .L686x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L697
  .L696:
  call rt_trap_impossible
  .L697:
  .L687:
  mov qword ptr [rbp-2888], rax
  mov rax, [rbp-2600]
  mov qword ptr [rbp-2600], 0
  mov qword ptr [rbp-2896], rax
  mov rax, [rbp-2608]
  mov qword ptr [rbp-2608], 0
  mov qword ptr [rbp-2904], rax
  mov rax, [rbp-2888]
  mov qword ptr [rbp-2888], 0
  mov qword ptr [rbp-2912], rax
  mov rax, [rbp-2624]
  mov qword ptr [rbp-2624], 0
  mov qword ptr [rbp-2920], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-2928], rax
  mov rax, rbx
  add rax, 1
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-2936], rax
  mov rax, [rbp-2632]
  mov qword ptr [rbp-2632], 0
  mov qword ptr [rbp-2944], rax
  mov rdi, [rbp-2928]
  mov qword ptr [rbp-2928], 0
  mov rsi, [rbp-2936]
  mov rdx, rax
  mov qword ptr [rbp-2944], 0
  call vuna_Vunac_x46_Core_x46_Term_x46_mapTermScoped
  mov qword ptr [rbp-2952], rax
  mov rdi, 48
  call rt_alloc_fast
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-2960], rax
  mov rdx, rax
  mov qword ptr [rdx], 5
  mov rax, [rbp-2896]
  mov qword ptr [rbp-2896], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-2904]
  mov qword ptr [rbp-2904], 0
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-2912]
  mov qword ptr [rbp-2912], 0
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-2920]
  mov qword ptr [rbp-2920], 0
  mov qword ptr [rdx+32], rax
  mov rax, [rbp-2952]
  mov qword ptr [rbp-2952], 0
  mov qword ptr [rdx+40], rax
  mov rax, rdx
  mov qword ptr [rbp-2960], 0
  jmp .L685
  .L684:
  cmp r12, 4
  jne .L698
  .L684x:
  mov rdx, [rbp-1656]
  mov rax, [rdx+8]
  mov qword ptr [rbp-2968], rax
  mov rax, [rdx+16]
  mov qword ptr [rbp-2976], rax
  mov rax, [rdx+24]
  mov qword ptr [rbp-2984], rax
  mov rax, [rdx+32]
  mov qword ptr [rbp-2992], rax
  mov qword ptr [rbp-1656], 0
  mov rax, [rdx+40]
  mov qword ptr [rbp-3000], rax
  mov rax, [rbp-2968]
  mov qword ptr [rbp-2968], 0
  mov qword ptr [rbp-3008], rax
  mov rax, [rbp-2976]
  mov qword ptr [rbp-3016], rax
  mov rax, [rbp-2984]
  mov qword ptr [rbp-2984], 0
  mov qword ptr [rbp-3024], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-3032], rax
  mov rax, rbx
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-3040], rax
  mov rax, [rbp-2992]
  mov qword ptr [rbp-2992], 0
  mov qword ptr [rbp-3048], rax
  mov rdi, [rbp-3032]
  mov qword ptr [rbp-3032], 0
  mov rsi, [rbp-3040]
  mov rdx, rax
  mov qword ptr [rbp-3048], 0
  call vuna_Vunac_x46_Core_x46_Term_x46_mapTermScoped
  mov qword ptr [rbp-3056], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-3064], rax
  mov rax, rbx
  add rax, 1
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-3072], rax
  mov rax, [rbp-3000]
  mov qword ptr [rbp-3000], 0
  mov qword ptr [rbp-3080], rax
  mov rdi, [rbp-3064]
  mov qword ptr [rbp-3064], 0
  mov rsi, [rbp-3072]
  mov rdx, rax
  mov qword ptr [rbp-3080], 0
  call vuna_Vunac_x46_Core_x46_Term_x46_mapTermScoped
  mov qword ptr [rbp-3088], rax
  mov rdi, 48
  call rt_alloc_fast
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-3096], rax
  mov rdx, rax
  mov qword ptr [rdx], 4
  mov rax, [rbp-3008]
  mov qword ptr [rbp-3008], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-3016]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-3024]
  mov qword ptr [rbp-3024], 0
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-3056]
  mov qword ptr [rbp-3056], 0
  mov qword ptr [rdx+32], rax
  mov rax, [rbp-3088]
  mov qword ptr [rbp-3088], 0
  mov qword ptr [rdx+40], rax
  mov rax, rdx
  mov qword ptr [rbp-3096], 0
  jmp .L699
  .L698:
  cmp r12, 3
  jne .L700
  .L698x:
  mov rdx, [rbp-1656]
  mov qword ptr [rbp-1656], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-3112], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-3120], rax
  mov rdx, rax
  mov qword ptr [rdx], 3
  mov rax, [rbp-3112]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-3120], 0
  jmp .L701
  .L700:
  cmp r12, 2
  jne .L702
  .L700x:
  mov rdx, [rbp-1656]
  mov qword ptr [rbp-1656], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-3136], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-3144], rax
  mov rdx, rax
  mov qword ptr [rdx], 2
  mov rax, [rbp-3136]
  mov qword ptr [rbp-3136], 0
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-3144], 0
  jmp .L703
  .L702:
  cmp r12, 1
  jne .L704
  .L702x:
  mov rdx, [rbp-1656]
  mov qword ptr [rbp-1656], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-3160], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-3168], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-3160]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-3168], 0
  jmp .L705
  .L704:
  test r12, r12
  jne .L706
  .L704x:
  mov rdx, [rbp-1656]
  mov rax, [rdx+8]
  mov qword ptr [rbp-3176], rax
  mov r14, [rdx+16]
  mov qword ptr [rbp-1656], 0
  mov rax, [rdx+24]
  mov qword ptr [rbp-3192], rax
  cmp r14, rbx
  jl .L708
  mov rax, [rbp-3176]
  mov qword ptr [rbp-3176], 0
  mov qword ptr [rbp-3200], rax
  mov rax, r14
  mov r11, [rbp-1648]
  add rax, r11
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-3208], rax
  mov rax, [rbp-3192]
  mov qword ptr [rbp-3192], 0
  mov qword ptr [rbp-3216], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-3224], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-3200]
  mov qword ptr [rbp-3200], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-3208]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-3216]
  mov qword ptr [rbp-3216], 0
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  mov qword ptr [rbp-3224], 0
  jmp .L709
  .L708:
  mov rax, [rbp-3176]
  mov qword ptr [rbp-3176], 0
  mov qword ptr [rbp-3232], rax
  mov qword ptr [rbp-3240], r14
  mov rax, [rbp-3192]
  mov qword ptr [rbp-3192], 0
  mov qword ptr [rbp-3248], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-3256], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-3232]
  mov qword ptr [rbp-3232], 0
  mov qword ptr [rdx+8], rax
  mov qword ptr [rdx+16], r14
  mov rax, [rbp-3248]
  mov qword ptr [rbp-3248], 0
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  .L709:
  jmp .L707
  .L706:
  call rt_trap_impossible
  .L707:
  .L705:
  .L703:
  .L701:
  .L699:
  .L685:
  .L683:
  .L680:
  .L678:
  .L675:
  .L672:
  .L670:
  .L668:
  .L665:
  .L663:
  .L661:
  .L659:
  .L657:
  .L655:
  jmp .L653
  .L652:
  call rt_trap_impossible
  .L653:
  .L595:
  mov rsp, rbp
  pop rbp
  pop r14
  pop r13
  pop r12
  pop rbx
  ret
.globl vuna_Vunac_x46_Core_x46_Term_x46_shift
vuna_Vunac_x46_Core_x46_Term_x46_shift:
  mov rax, 579
  mov [rip + rt_alloc_owner], rax
  push rbp
  mov rbp, rsp
  sub rsp, 80
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  .L710:
  mov rax, [rbp-24]
  mov qword ptr [rbp-40], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-48], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-40]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-56], rdx
  mov rax, [rbp-16]
  mov qword ptr [rbp-64], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-72], rax
  mov rdi, [rbp-56]
  mov rsi, [rbp-64]
  mov rdx, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vunac_x46_Core_x46_Term_x46_mapTermScoped
.globl vuna_Vunac_x46_Core_x46_Term_x46_substVarAt
vuna_Vunac_x46_Core_x46_Term_x46_substVarAt:
  mov rax, 580
  mov [rip + rt_alloc_owner], rax
  push rbp
  mov rbp, rsp
  sub rsp, 80
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  .L711:
  mov rax, [rbp-16]
  mov qword ptr [rbp-40], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-48], rax
  call rt_alloc32
  mov qword ptr [rbp-56], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-40]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-48]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-64], rdx
  mov rax, 0
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-80], rax
  mov rdi, [rbp-64]
  mov rsi, [rbp-72]
  mov rdx, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vunac_x46_Core_x46_Term_x46_mapTermScoped
.globl vuna_Vunac_x46_Core_x46_Term_x46_substMetasFuelFor
vuna_Vunac_x46_Core_x46_Term_x46_substMetasFuelFor:
  mov rax, 581
  mov [rip + rt_alloc_owner], rax
  push rbp
  mov rbp, rsp
  sub rsp, 96
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L712:
  mov rax, 128
  mov qword ptr [rbp-24], rax
  mov rax, 4
  mov qword ptr [rbp-32], rax
  mov rax, [rip + rt_caf_Vunac_x46_Core_x46_Term_x46_termSizeCap]
  mov qword ptr [rbp-40], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-48], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-56], rax
  call rt_alloc32
  mov qword ptr [rbp-64], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-48]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-56]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-72], rax
  mov rdi, [rbp-40]
  mov rsi, rax
  call vuna_Vunac_x46_Core_x46_Term_x46_termSizeGo
  mov qword ptr [rbp-80], rax
  mov rdi, [rbp-32]
  mov rsi, rax
  call rt_mul
  mov qword ptr [rbp-88], rax
  mov rdi, [rbp-24]
  mov rsi, rax
  call rt_add
  mov qword ptr [rbp-96], rax
  xor rax, rax
  mov r11, [rbp-96]
  mov r10, [rip + rt_caf_Vunac_x46_Core_x46_Term_x46_substMetasFuelMax]
  cmp r11, r10
  setg al
  test rax, rax
  je .L713
  mov rax, [rip + rt_caf_Vunac_x46_Core_x46_Term_x46_substMetasFuelMax]
  jmp .L714
  .L713:
  mov rax, [rbp-96]
  .L714:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Core_x46_Term_x46_substMetas
vuna_Vunac_x46_Core_x46_Term_x46_substMetas:
  mov rax, 582
  mov [rip + rt_alloc_owner], rax
  push rbp
  mov rbp, rsp
  sub rsp, 64
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  .p2align 4
  .L715:
  mov rdi, [rbp-32]
  call vuna_Vunac_x46_Core_x46_Term_x46_substMetasFuelFor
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
  jmp vuna_Vunac_x46_Core_x46_Term_x46_substMetasFuel
.globl vuna_Vunac_x46_Core_x46_Term_x46_substMetaVarGo_lam717
vuna_Vunac_x46_Core_x46_Term_x46_substMetaVarGo_lam717:
  push rbp
  mov rbp, rsp
  sub rsp, 96
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-48], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov rax, [rdi+24]
  mov qword ptr [rbp-24], rax
  mov rax, [rdi+32]
  mov qword ptr [rbp-32], rax
  mov qword ptr [rbp-40], rsi
  cmp rdx, [rbp-16]
  jne .L718
  mov rax, [rbp-24]
  mov qword ptr [rbp-56], rax
  mov rax, rsi
  mov r11, [rbp-32]
  sub rax, r11
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-64], rax
  mov rax, [rip + rt_caf_Vunac_x46_Base_x46_Loc_x46_spanEmpty]
  mov qword ptr [rbp-72], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-80], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-56]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-64]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-72]
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  mov qword ptr [rbp-88], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-96], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-88]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L719
  .L718:
  lea rax, [rip + rt_zero_ctor]
  .L719:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Core_x46_Term_x46_substMetaVarGo
vuna_Vunac_x46_Core_x46_Term_x46_substMetaVarGo:
  mov rax, 583
  mov [rip + rt_alloc_owner], rax
  push rbp
  mov rbp, rsp
  sub rsp, 80
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  mov qword ptr [rbp-40], rcx
  mov qword ptr [rbp-48], r8
  .L716:
  mov rdi, 40
  call rt_alloc_fast
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-56], rax
  lea rax, [rip + vuna_Vunac_x46_Core_x46_Term_x46_substMetaVarGo_lam717]
  mov rdx, [rbp-56]
  mov qword ptr [rdx], rax
  mov qword ptr [rdx+8], 2
  mov rax, [rbp-16]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-24]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-32]
  mov qword ptr [rdx+32], rax
  mov qword ptr [rbp-64], rdx
  mov rax, [rbp-40]
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-80], rax
  mov rdi, [rbp-64]
  mov rsi, [rbp-72]
  mov rdx, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vunac_x46_Core_x46_Term_x46_substMetas
.globl vuna_Vunac_x46_Core_x46_Term_x46_substMetaVar
vuna_Vunac_x46_Core_x46_Term_x46_substMetaVar:
  mov rax, 584
  mov [rip + rt_alloc_owner], rax
  push rbp
  mov rbp, rsp
  sub rsp, 48
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  mov qword ptr [rbp-40], rcx
  .p2align 4
  .L720:
  mov rdi, [rbp-16]
  mov rsi, [rbp-24]
  mov rdx, [rbp-32]
  mov rcx, 0
  mov r8, [rbp-40]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vunac_x46_Core_x46_Term_x46_substMetaVarGo
.globl vuna_Vunac_x46_Core_x46_Term_x46_insertDictBinderGo
vuna_Vunac_x46_Core_x46_Term_x46_insertDictBinderGo:
  mov rax, 585
  mov [rip + rt_alloc_owner], rax
  push rbp
  mov rbp, rsp
  sub rsp, 336
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  mov qword ptr [rbp-40], rcx
  mov qword ptr [rbp-48], r8
  .L721:
  mov rax, [rbp-48]
  mov qword ptr [rbp-56], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-64], rax
  cmp qword ptr [rbp-64], 4
  jne .L722
  mov rdx, [rbp-56]
  mov rax, [rdx+8]
  mov qword ptr [rbp-72], rax
  mov rax, [rdx+16]
  mov qword ptr [rbp-80], rax
  mov rax, [rdx+24]
  mov qword ptr [rbp-88], rax
  mov rax, [rdx+32]
  mov qword ptr [rbp-96], rax
  mov qword ptr [rbp-56], 0
  mov rax, [rdx+40]
  mov qword ptr [rbp-104], rax
  mov rax, [rbp-40]
  cmp rax, [rbp-24]
  jne .L724
  mov rax, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov qword ptr [rbp-112], rax
  mov rax, [rbp-80]
  mov qword ptr [rbp-120], rax
  mov rax, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov qword ptr [rbp-128], rax
  mov rax, [rbp-96]
  mov qword ptr [rbp-96], 0
  mov qword ptr [rbp-136], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-144], rax
  mov rax, 1
  mov qword ptr [rbp-152], rax
  call rt_alloc16
  mov qword ptr [rbp-160], rax
  mov rdx, rax
  mov qword ptr [rdx], 3
  mov rax, rdx
  mov qword ptr [rbp-160], 0
  mov qword ptr [rbp-168], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-176], rax
  mov rax, 1
  mov qword ptr [rbp-184], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-192], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-184]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-192], 0
  mov qword ptr [rbp-200], rax
  mov rax, 0
  mov qword ptr [rbp-208], rax
  mov rax, [rbp-104]
  mov qword ptr [rbp-104], 0
  mov qword ptr [rbp-216], rax
  mov rdi, [rbp-200]
  mov qword ptr [rbp-200], 0
  mov rsi, [rbp-208]
  mov rdx, rax
  mov qword ptr [rbp-216], 0
  call vuna_Vunac_x46_Core_x46_Term_x46_mapTermScoped
  mov qword ptr [rbp-224], rax
  mov rdi, 48
  call rt_alloc_fast
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-232], rax
  mov rdx, rax
  mov qword ptr [rdx], 4
  mov rax, [rbp-144]
  mov qword ptr [rbp-144], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-152]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-168]
  mov qword ptr [rbp-168], 0
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-176]
  mov qword ptr [rbp-176], 0
  mov qword ptr [rdx+32], rax
  mov rax, [rbp-224]
  mov qword ptr [rbp-224], 0
  mov qword ptr [rdx+40], rax
  mov rax, rdx
  mov qword ptr [rbp-232], 0
  mov qword ptr [rbp-240], rax
  mov rdi, 48
  call rt_alloc_fast
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-248], rax
  mov rdx, rax
  mov qword ptr [rdx], 4
  mov rax, [rbp-112]
  mov qword ptr [rbp-112], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-120]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-128]
  mov qword ptr [rbp-128], 0
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-136]
  mov qword ptr [rbp-136], 0
  mov qword ptr [rdx+32], rax
  mov rax, [rbp-240]
  mov qword ptr [rbp-240], 0
  mov qword ptr [rdx+40], rax
  mov rax, rdx
  mov qword ptr [rbp-248], 0
  jmp .L725
  .L724:
  mov rax, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov qword ptr [rbp-256], rax
  mov rax, [rbp-80]
  mov qword ptr [rbp-264], rax
  mov rax, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov qword ptr [rbp-272], rax
  mov rax, [rbp-96]
  mov qword ptr [rbp-96], 0
  mov qword ptr [rbp-280], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-288], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-296], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-304], rax
  mov rax, [rbp-40]
  add rax, 1
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-312], rax
  mov rax, [rbp-104]
  mov qword ptr [rbp-104], 0
  mov qword ptr [rbp-320], rax
  mov rdi, [rbp-288]
  mov qword ptr [rbp-288], 0
  mov rsi, [rbp-296]
  mov rdx, [rbp-304]
  mov qword ptr [rbp-304], 0
  mov rcx, [rbp-312]
  mov r8, rax
  mov qword ptr [rbp-320], 0
  call vuna_Vunac_x46_Core_x46_Term_x46_insertDictBinderGo
  mov qword ptr [rbp-328], rax
  mov rdi, 48
  call rt_alloc_fast
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-336], rax
  mov rdx, rax
  mov qword ptr [rdx], 4
  mov rax, [rbp-256]
  mov qword ptr [rbp-256], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-264]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-272]
  mov qword ptr [rbp-272], 0
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-280]
  mov qword ptr [rbp-280], 0
  mov qword ptr [rdx+32], rax
  mov rax, [rbp-328]
  mov qword ptr [rbp-328], 0
  mov qword ptr [rdx+40], rax
  mov rax, rdx
  .L725:
  jmp .L723
  .L722:
  mov rax, [rbp-48]
  .L723:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Core_x46_Term_x46_insertDictBinder
vuna_Vunac_x46_Core_x46_Term_x46_insertDictBinder:
  mov rax, 586
  mov [rip + rt_alloc_owner], rax
  push rbp
  mov rbp, rsp
  sub rsp, 48
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  mov qword ptr [rbp-40], rcx
  .p2align 4
  .L726:
  mov rdi, [rbp-16]
  mov rsi, [rbp-24]
  mov rdx, [rbp-32]
  mov rcx, 0
  mov r8, [rbp-40]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vunac_x46_Core_x46_Term_x46_insertDictBinderGo
.globl vuna_Vunac_x46_Core_x46_Term_x46_insertImplicitBinderGo
vuna_Vunac_x46_Core_x46_Term_x46_insertImplicitBinderGo:
  mov rax, 587
  mov [rip + rt_alloc_owner], rax
  push rbp
  mov rbp, rsp
  sub rsp, 352
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-352], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  mov qword ptr [rbp-40], rcx
  mov qword ptr [rbp-48], r8
  mov qword ptr [rbp-56], r9
  .L727:
  mov rax, [rbp-56]
  mov qword ptr [rbp-64], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-72], rax
  cmp qword ptr [rbp-72], 4
  jne .L728
  mov rdx, [rbp-64]
  mov rax, [rdx+8]
  mov qword ptr [rbp-80], rax
  mov rax, [rdx+16]
  mov qword ptr [rbp-88], rax
  mov rax, [rdx+24]
  mov qword ptr [rbp-96], rax
  mov rax, [rdx+32]
  mov qword ptr [rbp-104], rax
  mov qword ptr [rbp-64], 0
  mov rax, [rdx+40]
  mov qword ptr [rbp-112], rax
  mov rax, [rbp-48]
  cmp rax, [rbp-24]
  jne .L730
  mov rax, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov qword ptr [rbp-120], rax
  mov rax, [rbp-88]
  mov qword ptr [rbp-128], rax
  mov rax, [rbp-96]
  mov qword ptr [rbp-96], 0
  mov qword ptr [rbp-136], rax
  mov rax, [rbp-104]
  mov qword ptr [rbp-104], 0
  mov qword ptr [rbp-144], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-152], rax
  mov rax, 1
  mov qword ptr [rbp-160], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-168], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-176], rax
  mov rax, 1
  mov qword ptr [rbp-184], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-192], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-184]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-192], 0
  mov qword ptr [rbp-200], rax
  mov rax, 0
  mov qword ptr [rbp-208], rax
  mov rax, [rbp-112]
  mov qword ptr [rbp-112], 0
  mov qword ptr [rbp-216], rax
  mov rdi, [rbp-200]
  mov qword ptr [rbp-200], 0
  mov rsi, [rbp-208]
  mov rdx, rax
  mov qword ptr [rbp-216], 0
  call vuna_Vunac_x46_Core_x46_Term_x46_mapTermScoped
  mov qword ptr [rbp-224], rax
  mov rdi, 48
  call rt_alloc_fast
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-232], rax
  mov rdx, rax
  mov qword ptr [rdx], 4
  mov rax, [rbp-152]
  mov qword ptr [rbp-152], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-160]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-168]
  mov qword ptr [rbp-168], 0
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-176]
  mov qword ptr [rbp-176], 0
  mov qword ptr [rdx+32], rax
  mov rax, [rbp-224]
  mov qword ptr [rbp-224], 0
  mov qword ptr [rdx+40], rax
  mov rax, rdx
  mov qword ptr [rbp-232], 0
  mov qword ptr [rbp-240], rax
  mov rdi, 48
  call rt_alloc_fast
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-248], rax
  mov rdx, rax
  mov qword ptr [rdx], 4
  mov rax, [rbp-120]
  mov qword ptr [rbp-120], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-128]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-136]
  mov qword ptr [rbp-136], 0
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-144]
  mov qword ptr [rbp-144], 0
  mov qword ptr [rdx+32], rax
  mov rax, [rbp-240]
  mov qword ptr [rbp-240], 0
  mov qword ptr [rdx+40], rax
  mov rax, rdx
  mov qword ptr [rbp-248], 0
  jmp .L731
  .L730:
  mov rax, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov qword ptr [rbp-256], rax
  mov rax, [rbp-88]
  mov qword ptr [rbp-264], rax
  mov rax, [rbp-96]
  mov qword ptr [rbp-96], 0
  mov qword ptr [rbp-272], rax
  mov rax, [rbp-104]
  mov qword ptr [rbp-104], 0
  mov qword ptr [rbp-280], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-288], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-296], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-304], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-312], rax
  mov rax, [rbp-48]
  add rax, 1
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-320], rax
  mov rax, [rbp-112]
  mov qword ptr [rbp-112], 0
  mov qword ptr [rbp-328], rax
  mov rdi, [rbp-288]
  mov qword ptr [rbp-288], 0
  mov rsi, [rbp-296]
  mov rdx, [rbp-304]
  mov qword ptr [rbp-304], 0
  mov rcx, [rbp-312]
  mov qword ptr [rbp-312], 0
  mov r8, [rbp-320]
  mov r9, rax
  mov qword ptr [rbp-328], 0
  call vuna_Vunac_x46_Core_x46_Term_x46_insertImplicitBinderGo
  mov qword ptr [rbp-336], rax
  mov rdi, 48
  call rt_alloc_fast
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-344], rax
  mov rdx, rax
  mov qword ptr [rdx], 4
  mov rax, [rbp-256]
  mov qword ptr [rbp-256], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-264]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-272]
  mov qword ptr [rbp-272], 0
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-280]
  mov qword ptr [rbp-280], 0
  mov qword ptr [rdx+32], rax
  mov rax, [rbp-336]
  mov qword ptr [rbp-336], 0
  mov qword ptr [rdx+40], rax
  mov rax, rdx
  .L731:
  jmp .L729
  .L728:
  mov rax, [rbp-56]
  .L729:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Core_x46_Term_x46_insertImplicitBinder
vuna_Vunac_x46_Core_x46_Term_x46_insertImplicitBinder:
  mov rax, 588
  mov [rip + rt_alloc_owner], rax
  push rbp
  mov rbp, rsp
  sub rsp, 48
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  mov qword ptr [rbp-40], rcx
  mov qword ptr [rbp-48], r8
  .p2align 4
  .L732:
  mov rdi, [rbp-16]
  mov rsi, [rbp-24]
  mov rdx, [rbp-32]
  mov rcx, [rbp-40]
  mov r8, 0
  mov r9, [rbp-48]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vunac_x46_Core_x46_Term_x46_insertImplicitBinderGo
.globl vuna_Vunac_x46_Core_x46_Term_x46_hasFreeTermVar
vuna_Vunac_x46_Core_x46_Term_x46_hasFreeTermVar:
  mov rax, 589
  mov [rip + rt_alloc_owner], rax
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .p2align 4
  .L733:
  mov rdi, [rbp-16]
  mov rsi, [rbp-24]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vunac_x46_Core_x46_Term_x46_termAnyScoped_x36_s9338
.globl vuna_Vunac_x46_Core_x46_Term_x46_hasNegativeVar
vuna_Vunac_x46_Core_x46_Term_x46_hasNegativeVar:
  mov rax, 590
  mov [rip + rt_alloc_owner], rax
  push rbp
  mov rbp, rsp
  sub rsp, 16
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .p2align 4
  .L734:
  mov rdi, 0
  mov rsi, [rbp-16]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vunac_x46_Core_x46_Term_x46_termAnyScoped_x36_s9339
.globl vuna_Vunac_x46_Core_x46_Term_x46_showTerm
vuna_Vunac_x46_Core_x46_Term_x46_showTerm:
  mov rax, 591
  mov [rip + rt_alloc_owner], rax
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 640
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-640], 0
  mov qword ptr [rbp-632], 0
  mov qword ptr [rbp-624], 0
  mov qword ptr [rbp-584], 0
  mov qword ptr [rbp-496], 0
  mov qword ptr [rbp-456], 0
  mov qword ptr [rbp-448], 0
  mov qword ptr [rbp-440], 0
  mov qword ptr [rbp-416], 0
  mov qword ptr [rbp-408], 0
  mov qword ptr [rbp-312], 0
  mov qword ptr [rbp-256], 0
  mov qword ptr [rbp-224], 0
  mov qword ptr [rbp-216], 0
  mov qword ptr [rbp-176], 0
  mov qword ptr [rbp-168], 0
  mov qword ptr [rbp-80], 0
  mov qword ptr [rbp-72], 0
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-16], rdi
  .L735:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov rbx, rax
  cmp rbx, 15
  jne .L736
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov qword ptr [rbp-40], rax
  mov rax, [rdx+16]
  mov qword ptr [rbp-48], rax
  mov qword ptr [rbp-24], 0
  mov rax, [rdx+24]
  mov qword ptr [rbp-56], rax
  lea rax, [rip + .Llit_8]
  mov qword ptr [rbp-64], rax
  mov rdi, [rbp-40]
  mov qword ptr [rbp-40], 0
  call vuna_Vunac_x46_Core_x46_Term_x46_showTerm
  mov rsi, rax
  mov rdi, [rbp-64]
  mov qword ptr [rbp-64], 0
  call rt_str_concat
  mov qword ptr [rbp-64], rax
  lea rax, [rip + .Llit_9]
  mov rsi, rax
  mov rdi, [rbp-64]
  mov qword ptr [rbp-64], 0
  call rt_str_concat
  mov qword ptr [rbp-64], rax
  mov rdi, [rbp-48]
  mov qword ptr [rbp-48], 0
  call vuna_Vunac_x46_Core_x46_Term_x46_showTerm
  mov rsi, rax
  mov rdi, [rbp-64]
  mov qword ptr [rbp-64], 0
  call rt_str_concat
  mov qword ptr [rbp-64], rax
  lea rax, [rip + .Llit_10]
  mov rsi, rax
  mov rdi, [rbp-64]
  mov qword ptr [rbp-64], 0
  call rt_str_concat
  mov qword ptr [rbp-64], rax
  mov rdi, [rbp-56]
  mov qword ptr [rbp-56], 0
  call vuna_Vunac_x46_Core_x46_Term_x46_showTerm
  mov rsi, rax
  mov rdi, [rbp-64]
  mov qword ptr [rbp-64], 0
  call rt_str_concat
  mov qword ptr [rbp-64], rax
  jmp .L737
  .L736:
  cmp rbx, 14
  jne .L738
  .L736x:
  mov rdx, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rax, [rdx+8]
  test rax, rax
  je .L740
  lea rax, [rip + .Llit_11]
  jmp .L741
  .L740:
  lea rax, [rip + .Llit_12]
  .L741:
  jmp .L739
  .L738:
  cmp rbx, 16
  jne .L742
  .L738x:
  mov rdx, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rax, [rdx+8]
  jmp .L743
  .L742:
  cmp rbx, 13
  jne .L744
  .L742x:
  mov rdx, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-88], rax
  lea rax, [rip + .Llit_7]
  mov qword ptr [rbp-96], rax
  mov rdi, [rbp-88]
  mov qword ptr [rbp-88], 0
  call rt_strUnpack
  mov qword ptr [rbp-104], rax
  mov rdi, rax
  mov qword ptr [rbp-104], 0
  call vuna_Vunac_x46_Core_x46_Term_x46_showCoreChars
  mov rsi, rax
  mov rdi, [rbp-96]
  mov qword ptr [rbp-96], 0
  call rt_str_concat
  mov qword ptr [rbp-96], rax
  lea rax, [rip + .Llit_7]
  mov rsi, rax
  mov rdi, [rbp-96]
  mov qword ptr [rbp-96], 0
  call rt_str_concat
  mov qword ptr [rbp-96], rax
  jmp .L745
  .L744:
  cmp rbx, 18
  jne .L746
  .L744x:
  mov rdx, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-112], rax
  mov rdi, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp rt_str_from_int
  .L746:
  cmp rbx, 12
  jne .L748
  .L746x:
  mov rdx, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-120], rax
  mov rdi, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp rt_str_from_int
  .L748:
  cmp rbx, 9
  jne .L750
  .L748x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov qword ptr [rbp-128], rax
  mov qword ptr [rbp-24], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-136], rax
  lea rax, [rip + .Llit_13]
  mov qword ptr [rbp-144], rax
  mov rdi, [rbp-128]
  mov qword ptr [rbp-128], 0
  call vuna_Vunac_x46_Core_x46_Term_x46_showTerm
  mov rsi, rax
  mov rdi, [rbp-144]
  mov qword ptr [rbp-144], 0
  call rt_str_concat
  mov qword ptr [rbp-144], rax
  lea rax, [rip + .Llit_14]
  mov rsi, rax
  mov rdi, [rbp-144]
  mov qword ptr [rbp-144], 0
  call rt_str_concat
  mov qword ptr [rbp-144], rax
  mov rdi, [rbp-136]
  mov qword ptr [rbp-136], 0
  call vuna_Vunac_x46_Core_x46_Term_x46_showCoreAlts
  mov rsi, rax
  mov rdi, [rbp-144]
  mov qword ptr [rbp-144], 0
  call rt_str_concat
  mov qword ptr [rbp-144], rax
  jmp .L751
  .L750:
  cmp rbx, 11
  jne .L752
  .L750x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov qword ptr [rbp-152], rax
  mov rax, [rdx+16]
  mov qword ptr [rbp-160], rax
  mov rax, [rdx+24]
  mov rax, [rdx+32]
  mov qword ptr [rbp-24], 0
  mov rax, [rdx+40]
  mov qword ptr [rbp-184], rax
  mov rdi, [rbp-152]
  mov qword ptr [rbp-152], 0
  call vuna_Vunac_x46_Core_x46_Term_x46_showTerm
  mov qword ptr [rbp-192], rax
  lea rax, [rip + .Llit_15]
  mov rsi, rax
  mov rdi, [rbp-192]
  mov qword ptr [rbp-192], 0
  call rt_str_concat
  mov qword ptr [rbp-192], rax
  mov rax, [rbp-160]
  mov qword ptr [rbp-160], 0
  mov rsi, rax
  mov rdi, [rbp-192]
  mov qword ptr [rbp-192], 0
  call rt_str_concat
  mov qword ptr [rbp-192], rax
  lea rax, [rip + .Llit_1]
  mov rsi, rax
  mov rdi, [rbp-192]
  mov qword ptr [rbp-192], 0
  call rt_str_concat
  mov qword ptr [rbp-192], rax
  mov rdi, [rbp-184]
  mov qword ptr [rbp-184], 0
  call vuna_Vunac_x46_Core_x46_Term_x46_showTerm
  mov rsi, rax
  mov rdi, [rbp-192]
  mov qword ptr [rbp-192], 0
  call rt_str_concat
  mov qword ptr [rbp-192], rax
  jmp .L753
  .L752:
  cmp rbx, 10
  jne .L754
  .L752x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov qword ptr [rbp-200], rax
  mov rax, [rdx+16]
  mov qword ptr [rbp-208], rax
  mov rax, [rdx+24]
  mov rax, [rdx+32]
  mov qword ptr [rbp-24], 0
  mov rax, [rdx+40]
  mov qword ptr [rbp-232], rax
  mov rdi, [rbp-200]
  mov qword ptr [rbp-200], 0
  call vuna_Vunac_x46_Core_x46_Term_x46_showTerm
  mov qword ptr [rbp-240], rax
  lea rax, [rip + .Llit_16]
  mov rsi, rax
  mov rdi, [rbp-240]
  mov qword ptr [rbp-240], 0
  call rt_str_concat
  mov qword ptr [rbp-240], rax
  mov rax, [rbp-208]
  mov qword ptr [rbp-208], 0
  mov rsi, rax
  mov rdi, [rbp-240]
  mov qword ptr [rbp-240], 0
  call rt_str_concat
  mov qword ptr [rbp-240], rax
  lea rax, [rip + .Llit_17]
  mov rsi, rax
  mov rdi, [rbp-240]
  mov qword ptr [rbp-240], 0
  call rt_str_concat
  mov qword ptr [rbp-240], rax
  mov rdi, [rbp-232]
  call rt_str_from_int
  mov rsi, rax
  mov rdi, [rbp-240]
  mov qword ptr [rbp-240], 0
  call rt_str_concat
  mov qword ptr [rbp-240], rax
  jmp .L755
  .L754:
  cmp rbx, 17
  jne .L756
  .L754x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov qword ptr [rbp-248], rax
  mov qword ptr [rbp-24], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-264], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-272], rax
  cmp qword ptr [rbp-272], 1
  jne .L758
  mov rdx, [rbp-264]
  mov rax, [rdx+8]
  mov qword ptr [rbp-280], rax
  mov qword ptr [rbp-264], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-288], rax
  mov rax, [rbp-280]
  mov qword ptr [rbp-280], 0
  mov qword ptr [rbp-296], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-304], rax
  mov qword ptr [rbp-296], 0
  mov rax, [rdx+8]
  lea rax, [rip + .Llit_18]
  mov qword ptr [rbp-320], rax
  mov rax, [rbp-248]
  mov qword ptr [rbp-248], 0
  mov rsi, rax
  mov rdi, [rbp-320]
  mov qword ptr [rbp-320], 0
  call rt_str_concat
  mov qword ptr [rbp-320], rax
  lea rax, [rip + .Llit_1]
  mov rsi, rax
  mov rdi, [rbp-320]
  mov qword ptr [rbp-320], 0
  call rt_str_concat
  mov qword ptr [rbp-320], rax
  mov rdi, [rbp-304]
  mov qword ptr [rbp-304], 0
  call vuna_Vunac_x46_Core_x46_Term_x46_showTerm
  mov rsi, rax
  mov rdi, [rbp-320]
  mov qword ptr [rbp-320], 0
  call rt_str_concat
  mov qword ptr [rbp-320], rax
  lea rax, [rip + .Llit_19]
  mov rsi, rax
  mov rdi, [rbp-320]
  mov qword ptr [rbp-320], 0
  call rt_str_concat
  mov qword ptr [rbp-320], rax
  mov qword ptr [rbp-328], rax
  mov rax, [rbp-288]
  mov qword ptr [rbp-288], 0
  mov qword ptr [rbp-336], rax
  mov rdi, [rbp-328]
  mov qword ptr [rbp-328], 0
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Vunac_x46_Core_x46_Term_x46_recordAppShow
  .L758:
  cmp qword ptr [rbp-272], 0
  jne .L760
  .L758x:
  mov rax, [rbp-248]
  mov qword ptr [rbp-248], 0
  jmp .L761
  .L760:
  call rt_trap_impossible
  .L761:
  .L759:
  jmp .L757
  .L756:
  cmp rbx, 8
  jne .L762
  .L756x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov qword ptr [rbp-344], rax
  mov qword ptr [rbp-24], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-352], rax
  lea rax, [rip + .Llit_18]
  mov qword ptr [rbp-360], rax
  mov rax, [rbp-344]
  mov qword ptr [rbp-344], 0
  mov rsi, rax
  mov rdi, [rbp-360]
  mov qword ptr [rbp-360], 0
  call rt_str_concat
  mov qword ptr [rbp-360], rax
  mov rdi, [rbp-352]
  mov qword ptr [rbp-352], 0
  call vuna_Vunac_x46_Core_x46_Term_x46_showArgTerms
  mov rsi, rax
  mov rdi, [rbp-360]
  mov qword ptr [rbp-360], 0
  call rt_str_concat
  mov qword ptr [rbp-360], rax
  lea rax, [rip + .Llit_19]
  mov rsi, rax
  mov rdi, [rbp-360]
  mov qword ptr [rbp-360], 0
  call rt_str_concat
  mov qword ptr [rbp-360], rax
  jmp .L763
  .L762:
  cmp rbx, 7
  jne .L764
  .L762x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov qword ptr [rbp-368], rax
  mov qword ptr [rbp-24], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-376], rax
  lea rax, [rip + .Llit_18]
  mov qword ptr [rbp-384], rax
  mov rax, [rbp-368]
  mov qword ptr [rbp-368], 0
  mov rsi, rax
  mov rdi, [rbp-384]
  mov qword ptr [rbp-384], 0
  call rt_str_concat
  mov qword ptr [rbp-384], rax
  mov rdi, [rbp-376]
  mov qword ptr [rbp-376], 0
  call vuna_Vunac_x46_Core_x46_Term_x46_showArgTerms
  mov rsi, rax
  mov rdi, [rbp-384]
  mov qword ptr [rbp-384], 0
  call rt_str_concat
  mov qword ptr [rbp-384], rax
  lea rax, [rip + .Llit_19]
  mov rsi, rax
  mov rdi, [rbp-384]
  mov qword ptr [rbp-384], 0
  call rt_str_concat
  mov qword ptr [rbp-384], rax
  jmp .L765
  .L764:
  cmp rbx, 6
  jne .L766
  .L764x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov qword ptr [rbp-392], rax
  mov rax, [rdx+16]
  mov qword ptr [rbp-400], rax
  mov rax, [rdx+24]
  mov qword ptr [rbp-24], 0
  mov rax, [rdx+32]
  lea rax, [rip + .Llit_18]
  mov qword ptr [rbp-424], rax
  mov rdi, [rbp-392]
  mov qword ptr [rbp-392], 0
  call vuna_Vunac_x46_Core_x46_Term_x46_showTerm
  mov rsi, rax
  mov rdi, [rbp-424]
  mov qword ptr [rbp-424], 0
  call rt_str_concat
  mov qword ptr [rbp-424], rax
  lea rax, [rip + .Llit_1]
  mov rsi, rax
  mov rdi, [rbp-424]
  mov qword ptr [rbp-424], 0
  call rt_str_concat
  mov qword ptr [rbp-424], rax
  mov rdi, [rbp-400]
  mov qword ptr [rbp-400], 0
  call vuna_Vunac_x46_Core_x46_Term_x46_showTerm
  mov rsi, rax
  mov rdi, [rbp-424]
  mov qword ptr [rbp-424], 0
  call rt_str_concat
  mov qword ptr [rbp-424], rax
  lea rax, [rip + .Llit_19]
  mov rsi, rax
  mov rdi, [rbp-424]
  mov qword ptr [rbp-424], 0
  call rt_str_concat
  mov qword ptr [rbp-424], rax
  jmp .L767
  .L766:
  cmp rbx, 5
  jne .L768
  .L766x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov qword ptr [rbp-432], rax
  mov rax, [rdx+16]
  mov rax, [rdx+24]
  mov rax, [rdx+32]
  mov qword ptr [rbp-24], 0
  mov rax, [rdx+40]
  mov qword ptr [rbp-464], rax
  lea rax, [rip + .Llit_20]
  mov qword ptr [rbp-472], rax
  mov rax, [rbp-432]
  mov qword ptr [rbp-432], 0
  mov rsi, rax
  mov rdi, [rbp-472]
  mov qword ptr [rbp-472], 0
  call rt_str_concat
  mov qword ptr [rbp-472], rax
  lea rax, [rip + .Llit_21]
  mov rsi, rax
  mov rdi, [rbp-472]
  mov qword ptr [rbp-472], 0
  call rt_str_concat
  mov qword ptr [rbp-472], rax
  mov rdi, [rbp-464]
  mov qword ptr [rbp-464], 0
  call vuna_Vunac_x46_Core_x46_Term_x46_showTerm
  mov rsi, rax
  mov rdi, [rbp-472]
  mov qword ptr [rbp-472], 0
  call rt_str_concat
  mov qword ptr [rbp-472], rax
  jmp .L769
  .L768:
  cmp rbx, 4
  jne .L770
  .L768x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov qword ptr [rbp-480], rax
  mov rax, [rdx+16]
  mov qword ptr [rbp-488], rax
  mov rax, [rdx+24]
  mov rax, [rdx+32]
  mov qword ptr [rbp-504], rax
  mov qword ptr [rbp-24], 0
  mov rax, [rdx+40]
  mov qword ptr [rbp-512], rax
  mov rax, [rbp-480]
  mov qword ptr [rbp-520], rax
  lea rax, [rip + .Llit_22]
  mov qword ptr [rbp-528], rax
  mov rdi, [rbp-520]
  mov qword ptr [rbp-520], 0
  mov rsi, rax
  mov qword ptr [rbp-528], 0
  call rt_str_eq
  test rax, rax
  je .L772
  mov rdi, [rbp-504]
  mov qword ptr [rbp-504], 0
  call vuna_Vunac_x46_Core_x46_Term_x46_showTerm
  mov qword ptr [rbp-536], rax
  lea rax, [rip + .Llit_23]
  mov rsi, rax
  mov rdi, [rbp-536]
  mov qword ptr [rbp-536], 0
  call rt_str_concat
  mov qword ptr [rbp-536], rax
  mov rdi, [rbp-512]
  mov qword ptr [rbp-512], 0
  call vuna_Vunac_x46_Core_x46_Term_x46_showTerm
  mov rsi, rax
  mov rdi, [rbp-536]
  mov qword ptr [rbp-536], 0
  call rt_str_concat
  mov qword ptr [rbp-536], rax
  jmp .L773
  .L772:
  mov rax, [rbp-488]
  test rax, rax
  je .L774
  lea rax, [rip + .Llit_24]
  mov qword ptr [rbp-544], rax
  mov rax, [rbp-480]
  mov qword ptr [rbp-480], 0
  mov rsi, rax
  mov rdi, [rbp-544]
  mov qword ptr [rbp-544], 0
  call rt_str_concat
  mov qword ptr [rbp-544], rax
  lea rax, [rip + .Llit_25]
  mov rsi, rax
  mov rdi, [rbp-544]
  mov qword ptr [rbp-544], 0
  call rt_str_concat
  mov qword ptr [rbp-544], rax
  mov rdi, [rbp-504]
  mov qword ptr [rbp-504], 0
  call vuna_Vunac_x46_Core_x46_Term_x46_showTerm
  mov rsi, rax
  mov rdi, [rbp-544]
  mov qword ptr [rbp-544], 0
  call rt_str_concat
  mov qword ptr [rbp-544], rax
  lea rax, [rip + .Llit_26]
  mov rsi, rax
  mov rdi, [rbp-544]
  mov qword ptr [rbp-544], 0
  call rt_str_concat
  mov qword ptr [rbp-544], rax
  mov rdi, [rbp-512]
  mov qword ptr [rbp-512], 0
  call vuna_Vunac_x46_Core_x46_Term_x46_showTerm
  mov rsi, rax
  mov rdi, [rbp-544]
  mov qword ptr [rbp-544], 0
  call rt_str_concat
  mov qword ptr [rbp-544], rax
  jmp .L775
  .L774:
  lea rax, [rip + .Llit_18]
  mov qword ptr [rbp-552], rax
  mov rax, [rbp-480]
  mov qword ptr [rbp-480], 0
  mov rsi, rax
  mov rdi, [rbp-552]
  mov qword ptr [rbp-552], 0
  call rt_str_concat
  mov qword ptr [rbp-552], rax
  lea rax, [rip + .Llit_25]
  mov rsi, rax
  mov rdi, [rbp-552]
  mov qword ptr [rbp-552], 0
  call rt_str_concat
  mov qword ptr [rbp-552], rax
  mov rdi, [rbp-504]
  mov qword ptr [rbp-504], 0
  call vuna_Vunac_x46_Core_x46_Term_x46_showTerm
  mov rsi, rax
  mov rdi, [rbp-552]
  mov qword ptr [rbp-552], 0
  call rt_str_concat
  mov qword ptr [rbp-552], rax
  lea rax, [rip + .Llit_27]
  mov rsi, rax
  mov rdi, [rbp-552]
  mov qword ptr [rbp-552], 0
  call rt_str_concat
  mov qword ptr [rbp-552], rax
  mov rdi, [rbp-512]
  mov qword ptr [rbp-512], 0
  call vuna_Vunac_x46_Core_x46_Term_x46_showTerm
  mov rsi, rax
  mov rdi, [rbp-552]
  mov qword ptr [rbp-552], 0
  call rt_str_concat
  mov qword ptr [rbp-552], rax
  .L775:
  .L773:
  jmp .L771
  .L770:
  cmp rbx, 3
  jne .L776
  .L770x:
  mov rdx, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-560], rax
  test rax, rax
  jne .L778
  lea rax, [rip + .Llit_28]
  jmp .L779
  .L778:
  lea rax, [rip + .Llit_29]
  mov qword ptr [rbp-568], rax
  mov rdi, [rbp-560]
  call rt_str_from_int
  mov qword ptr [rbp-576], rax
  mov rdi, [rbp-568]
  mov qword ptr [rbp-568], 0
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp rt_str_concat
  .L779:
  jmp .L777
  .L776:
  cmp rbx, 2
  jne .L780
  .L776x:
  mov rdx, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rax, [rdx+8]
  jmp .L781
  .L780:
  cmp rbx, 1
  jne .L782
  .L780x:
  mov rdx, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-592], rax
  lea rax, [rip + .Llit_30]
  mov qword ptr [rbp-600], rax
  mov rdi, [rbp-592]
  call rt_str_from_int
  mov qword ptr [rbp-608], rax
  mov rdi, [rbp-600]
  mov qword ptr [rbp-600], 0
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp rt_str_concat
  .L782:
  test rbx, rbx
  jne .L784
  .L782x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov qword ptr [rbp-616], rax
  mov rax, [rdx+16]
  mov qword ptr [rbp-24], 0
  mov rax, [rdx+24]
  mov rax, [rbp-616]
  mov qword ptr [rbp-616], 0
  jmp .L785
  .L784:
  call rt_trap_impossible
  .L785:
  .L783:
  .L781:
  .L777:
  .L771:
  .L769:
  .L767:
  .L765:
  .L763:
  .L757:
  .L755:
  .L753:
  .L751:
  .L749:
  .L747:
  .L745:
  .L743:
  .L739:
  .L737:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Vunac_x46_Core_x46_Term_x46_showArgTerms
vuna_Vunac_x46_Core_x46_Term_x46_showArgTerms:
  mov rax, 592
  mov [rip + rt_alloc_owner], rax
  push rbp
  mov rbp, rsp
  sub rsp, 80
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-72], 0
  mov qword ptr [rbp-16], rdi
  .L786:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-32], rax
  cmp qword ptr [rbp-32], 1
  jne .L787
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov qword ptr [rbp-40], rax
  mov qword ptr [rbp-24], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-48], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-56], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-64], rax
  mov qword ptr [rbp-56], 0
  mov rax, [rdx+8]
  lea rax, [rip + .Llit_1]
  mov qword ptr [rbp-80], rax
  mov rdi, [rbp-64]
  mov qword ptr [rbp-64], 0
  call vuna_Vunac_x46_Core_x46_Term_x46_showTerm
  mov rsi, rax
  mov rdi, [rbp-80]
  mov qword ptr [rbp-80], 0
  call rt_str_concat
  mov qword ptr [rbp-80], rax
  mov rdi, [rbp-48]
  mov qword ptr [rbp-48], 0
  call vuna_Vunac_x46_Core_x46_Term_x46_showArgTerms
  mov rsi, rax
  mov rdi, [rbp-80]
  mov qword ptr [rbp-80], 0
  call rt_str_concat
  mov qword ptr [rbp-80], rax
  jmp .L788
  .L787:
  cmp qword ptr [rbp-32], 0
  jne .L789
  .L787x:
  lea rax, [rip + .Llit_0]
  jmp .L790
  .L789:
  call rt_trap_impossible
  .L790:
  .L788:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Core_x46_Term_x46_recordAppShow
vuna_Vunac_x46_Core_x46_Term_x46_recordAppShow:
  mov rax, 593
  mov [rip + rt_alloc_owner], rax
  push rbp
  mov rbp, rsp
  sub rsp, 96
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-96], 0
  mov qword ptr [rbp-80], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L791:
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 1
  jne .L792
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
  lea rax, [rip + .Llit_18]
  mov qword ptr [rbp-88], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov rsi, rax
  mov rdi, [rbp-88]
  mov qword ptr [rbp-88], 0
  call rt_str_concat
  mov qword ptr [rbp-88], rax
  lea rax, [rip + .Llit_1]
  mov rsi, rax
  mov rdi, [rbp-88]
  mov qword ptr [rbp-88], 0
  call rt_str_concat
  mov qword ptr [rbp-88], rax
  mov rdi, [rbp-72]
  call vuna_Vunac_x46_Core_x46_Term_x46_showTerm
  mov rsi, rax
  mov rdi, [rbp-88]
  mov qword ptr [rbp-88], 0
  call rt_str_concat
  mov qword ptr [rbp-88], rax
  lea rax, [rip + .Llit_19]
  mov rsi, rax
  mov rdi, [rbp-88]
  mov qword ptr [rbp-88], 0
  call rt_str_concat
  mov qword ptr [rbp-88], rax
  mov qword ptr [rbp-16], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-24], rax
  jmp .L791
  .L792:
  cmp qword ptr [rbp-40], 0
  jne .L794
  .L792x:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  jmp .L795
  .L794:
  call rt_trap_impossible
  .L795:
  .L793:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Core_x46_Term_x46_showCoreAlts
vuna_Vunac_x46_Core_x46_Term_x46_showCoreAlts:
  mov rax, 594
  mov [rip + rt_alloc_owner], rax
  push rbp
  mov rbp, rsp
  sub rsp, 192
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-192], 0
  mov qword ptr [rbp-176], 0
  mov qword ptr [rbp-168], 0
  mov qword ptr [rbp-160], 0
  mov qword ptr [rbp-128], 0
  mov qword ptr [rbp-112], 0
  mov qword ptr [rbp-80], 0
  mov qword ptr [rbp-72], 0
  mov qword ptr [rbp-16], rdi
  .L796:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-32], rax
  cmp qword ptr [rbp-32], 1
  jne .L797
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov qword ptr [rbp-40], rax
  mov qword ptr [rbp-24], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-48], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-56], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-64], rax
  mov rax, [rdx+8]
  mov qword ptr [rbp-56], 0
  mov rax, [rdx+16]
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-88], rax
  lea rax, [rip + vuna_static_vuna_gv_Vunac_x46_Core_x46_Term_x46_binderPair_1]
  mov qword ptr [rbp-96], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-104], rax
  mov rdx, rax
  mov rax, [rdx]
  mov rax, [rdx+8]
  mov qword ptr [rbp-120], rax
  mov qword ptr [rbp-104], 0
  mov rax, [rdx+16]
  mov rax, [rbp-120]
  mov qword ptr [rbp-120], 0
  mov qword ptr [rbp-136], rax
  mov rdi, [rbp-96]
  mov qword ptr [rbp-96], 0
  mov rsi, rax
  mov qword ptr [rbp-136], 0
  call vuna_Base_x46_Data_x46_List_x46_map
  mov qword ptr [rbp-144], rax
  mov rdi, rax
  mov qword ptr [rbp-144], 0
  call vuna_Vunac_x46_Core_x46_Term_x46_showBinders
  mov rsi, rax
  mov rdi, [rbp-88]
  mov qword ptr [rbp-88], 0
  call rt_str_concat
  mov qword ptr [rbp-88], rax
  lea rax, [rip + .Llit_21]
  mov rsi, rax
  mov rdi, [rbp-88]
  mov qword ptr [rbp-88], 0
  call rt_str_concat
  mov qword ptr [rbp-88], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-152], rax
  mov rdx, rax
  mov rax, [rdx]
  mov rax, [rdx+8]
  mov qword ptr [rbp-152], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-184], rax
  mov rdi, rax
  mov qword ptr [rbp-184], 0
  call vuna_Vunac_x46_Core_x46_Term_x46_showTerm
  mov rsi, rax
  mov rdi, [rbp-88]
  mov qword ptr [rbp-88], 0
  call rt_str_concat
  mov qword ptr [rbp-88], rax
  lea rax, [rip + .Llit_31]
  mov rsi, rax
  mov rdi, [rbp-88]
  mov qword ptr [rbp-88], 0
  call rt_str_concat
  mov qword ptr [rbp-88], rax
  mov rdi, [rbp-48]
  mov qword ptr [rbp-48], 0
  call vuna_Vunac_x46_Core_x46_Term_x46_showCoreAlts
  mov rsi, rax
  mov rdi, [rbp-88]
  mov qword ptr [rbp-88], 0
  call rt_str_concat
  mov qword ptr [rbp-88], rax
  jmp .L798
  .L797:
  cmp qword ptr [rbp-32], 0
  jne .L799
  .L797x:
  lea rax, [rip + .Llit_0]
  jmp .L800
  .L799:
  call rt_trap_impossible
  .L800:
  .L798:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Core_x46_Term_x46_hasUnsolvedMetaValueFuel
vuna_Vunac_x46_Core_x46_Term_x46_hasUnsolvedMetaValueFuel:
  mov rax, 595
  mov [rip + rt_alloc_owner], rax
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 704
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-704], 0
  mov qword ptr [rbp-696], 0
  mov qword ptr [rbp-688], 0
  mov qword ptr [rbp-680], 0
  mov qword ptr [rbp-672], 0
  mov qword ptr [rbp-664], 0
  mov qword ptr [rbp-560], 0
  mov qword ptr [rbp-552], 0
  mov qword ptr [rbp-544], 0
  mov qword ptr [rbp-536], 0
  mov qword ptr [rbp-416], 0
  mov qword ptr [rbp-376], 0
  mov qword ptr [rbp-336], 0
  mov qword ptr [rbp-328], 0
  mov qword ptr [rbp-256], 0
  mov qword ptr [rbp-248], 0
  mov qword ptr [rbp-240], 0
  mov qword ptr [rbp-200], 0
  mov qword ptr [rbp-160], 0
  mov qword ptr [rbp-152], 0
  mov qword ptr [rbp-128], 0
  mov qword ptr [rbp-96], 0
  mov qword ptr [rbp-88], 0
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-16], 0
  mov rbx, rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  .L801:
  test rbx, rbx
  jg .L802
  .L801x:
  mov rax, 1
  jmp .L803
  .L802:
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-40], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-48], rax
  cmp qword ptr [rbp-48], 4
  jne .L804
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov qword ptr [rbp-56], rax
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+16]
  mov rax, [rbp-24]
  mov qword ptr [rbp-72], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-80], rax
  mov rax, [rdx+8]
  mov rax, [rdx+16]
  mov rdi, [rip + rt_caf_Eq_e3b81211eb806eeb_Core_x36_46_x36_Int]
  mov rsi, [rbp-56]
  mov rdx, [rbp-80]
  call vuna_Base_x46_Container_x46_HashMap_x46_lookup_x36_s9334
  mov qword ptr [rbp-104], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-112], rax
  cmp qword ptr [rbp-112], 1
  jne .L806
  mov rdx, [rbp-104]
  mov qword ptr [rbp-104], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-120], rax
  sub rbx, 1
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], rax
  mov rax, [rbp-120]
  mov qword ptr [rbp-32], rax
  jmp .L801
  .L806:
  cmp qword ptr [rbp-112], 0
  jne .L808
  .L806x:
  mov rax, 1
  jmp .L809
  .L808:
  call rt_trap_impossible
  .L809:
  .L807:
  jmp .L805
  .L804:
  cmp qword ptr [rbp-48], 3
  jne .L810
  .L804x:
  mov rdx, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-136], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-144], rax
  cmp qword ptr [rbp-144], 0
  jne .L812
  mov rdx, [rbp-136]
  mov rax, [rdx+8]
  mov rax, [rdx+16]
  mov qword ptr [rbp-136], 0
  mov rax, [rdx+24]
  mov qword ptr [rbp-168], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-176], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-184], rax
  mov rax, [rbp-168]
  mov qword ptr [rbp-168], 0
  mov qword ptr [rbp-192], rax
  mov rdi, [rbp-176]
  mov rsi, [rbp-184]
  mov qword ptr [rbp-184], 0
  mov rdx, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Vunac_x46_Core_x46_Term_x46_hasUnsolvedMetaListFuel
  .L812:
  cmp qword ptr [rbp-144], 1
  jne .L814
  .L812x:
  mov rdx, [rbp-136]
  mov rax, [rdx+8]
  mov qword ptr [rbp-136], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-208], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-216], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-224], rax
  mov rax, [rbp-208]
  mov qword ptr [rbp-208], 0
  mov qword ptr [rbp-232], rax
  mov rdi, [rbp-216]
  mov rsi, [rbp-224]
  mov qword ptr [rbp-224], 0
  mov rdx, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Vunac_x46_Core_x46_Term_x46_hasUnsolvedMetaListFuel
  .L814:
  call rt_trap_impossible
  .L815:
  .L813:
  jmp .L811
  .L810:
  cmp qword ptr [rbp-48], 1
  jne .L816
  .L810x:
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov rax, [rdx+16]
  mov rax, [rdx+24]
  mov rax, [rdx+32]
  mov qword ptr [rbp-264], rax
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+40]
  mov qword ptr [rbp-272], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-280], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-288], rax
  mov rax, [rbp-264]
  mov qword ptr [rbp-264], 0
  mov qword ptr [rbp-296], rax
  mov rdi, [rbp-280]
  mov rsi, [rbp-288]
  mov qword ptr [rbp-288], 0
  mov rdx, rax
  mov qword ptr [rbp-296], 0
  call vuna_Vunac_x46_Core_x46_Term_x46_hasUnsolvedMetaValueFuel
  test rax, rax
  je .L818
  mov rax, 1
  jmp .L819
  .L818:
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-304], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-312], rax
  mov rax, [rbp-272]
  mov qword ptr [rbp-272], 0
  mov qword ptr [rbp-320], rax
  mov rdi, [rbp-304]
  mov rsi, [rbp-312]
  mov qword ptr [rbp-312], 0
  mov rdx, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Vunac_x46_Core_x46_Term_x46_hasUnsolvedMetaCloFuel
  .L819:
  jmp .L817
  .L816:
  cmp qword ptr [rbp-48], 2
  jne .L820
  .L816x:
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov rax, [rdx+16]
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+24]
  mov qword ptr [rbp-344], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-352], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-360], rax
  mov rax, [rbp-344]
  mov qword ptr [rbp-344], 0
  mov qword ptr [rbp-368], rax
  mov rdi, [rbp-352]
  mov rsi, [rbp-360]
  mov qword ptr [rbp-360], 0
  mov rdx, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Vunac_x46_Core_x46_Term_x46_hasUnsolvedMetaCloFuel
  .L820:
  cmp qword ptr [rbp-48], 6
  jne .L822
  .L820x:
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-384], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-392], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-400], rax
  mov rax, [rbp-384]
  mov qword ptr [rbp-384], 0
  mov qword ptr [rbp-408], rax
  mov rdi, [rbp-392]
  mov rsi, [rbp-400]
  mov qword ptr [rbp-400], 0
  mov rdx, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Vunac_x46_Core_x46_Term_x46_hasUnsolvedMetaListFuel
  .L822:
  cmp qword ptr [rbp-48], 14
  jne .L824
  .L822x:
  mov rdx, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+8]
  mov rax, 0
  jmp .L825
  .L824:
  cmp qword ptr [rbp-48], 5
  jne .L826
  .L824x:
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov qword ptr [rbp-424], rax
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-432], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-440], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-448], rax
  mov rax, [rbp-424]
  mov qword ptr [rbp-456], rax
  mov rdi, [rbp-440]
  mov rsi, [rbp-448]
  mov rdx, rax
  call vuna_Vunac_x46_Core_x46_Term_x46_hasUnsolvedMetaValueFuel
  test rax, rax
  je .L828
  mov rax, 1
  jmp .L829
  .L828:
  sub rbx, 1
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], rax
  mov rax, [rbp-432]
  mov qword ptr [rbp-432], 0
  mov qword ptr [rbp-32], rax
  jmp .L801
  .L829:
  jmp .L827
  .L826:
  cmp qword ptr [rbp-48], 7
  jne .L830
  .L826x:
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov qword ptr [rbp-464], rax
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-472], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-480], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-488], rax
  mov rax, [rbp-464]
  mov qword ptr [rbp-464], 0
  mov qword ptr [rbp-496], rax
  mov rdi, [rbp-480]
  mov rsi, [rbp-488]
  mov qword ptr [rbp-488], 0
  mov rdx, rax
  mov qword ptr [rbp-496], 0
  call vuna_Vunac_x46_Core_x46_Term_x46_hasUnsolvedMetaValueFuel
  test rax, rax
  je .L832
  mov rax, 1
  jmp .L833
  .L832:
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-504], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-512], rax
  mov rax, [rbp-472]
  mov qword ptr [rbp-472], 0
  mov qword ptr [rbp-520], rax
  mov rdi, [rbp-504]
  mov rsi, [rbp-512]
  mov qword ptr [rbp-512], 0
  mov rdx, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Vunac_x46_Core_x46_Term_x46_hasUnsolvedMetaCaseAltsFuel
  .L833:
  jmp .L831
  .L830:
  cmp qword ptr [rbp-48], 8
  jne .L834
  .L830x:
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov qword ptr [rbp-528], rax
  mov rax, [rdx+16]
  mov rax, [rdx+24]
  mov rax, [rdx+32]
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+40]
  sub rbx, 1
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], rax
  mov rax, [rbp-528]
  mov qword ptr [rbp-32], rax
  jmp .L801
  .L834:
  cmp qword ptr [rbp-48], 12
  jne .L836
  .L834x:
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov qword ptr [rbp-568], rax
  mov rax, [rdx+16]
  mov qword ptr [rbp-576], rax
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+24]
  mov qword ptr [rbp-584], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-592], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-600], rax
  mov rax, [rbp-568]
  mov qword ptr [rbp-568], 0
  mov qword ptr [rbp-608], rax
  mov rdi, [rbp-592]
  mov rsi, [rbp-600]
  mov qword ptr [rbp-600], 0
  mov rdx, rax
  mov qword ptr [rbp-608], 0
  call vuna_Vunac_x46_Core_x46_Term_x46_hasUnsolvedMetaValueFuel
  test rax, rax
  je .L838
  mov rax, 1
  jmp .L839x
  .L838:
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-616], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-624], rax
  mov rax, [rbp-576]
  mov qword ptr [rbp-576], 0
  mov qword ptr [rbp-632], rax
  mov rdi, [rbp-616]
  mov rsi, [rbp-624]
  mov qword ptr [rbp-624], 0
  mov rdx, rax
  mov qword ptr [rbp-632], 0
  call vuna_Vunac_x46_Core_x46_Term_x46_hasUnsolvedMetaCloFuel
  .L839:
  test rax, rax
  je .L840
  .L839x:
  mov rax, 1
  jmp .L841
  .L840:
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-640], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-648], rax
  mov rax, [rbp-584]
  mov qword ptr [rbp-584], 0
  mov qword ptr [rbp-656], rax
  mov rdi, [rbp-640]
  mov rsi, [rbp-648]
  mov qword ptr [rbp-648], 0
  mov rdx, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Vunac_x46_Core_x46_Term_x46_hasUnsolvedMetaCloFuel
  .L841:
  jmp .L837
  .L836:
  cmp qword ptr [rbp-48], 0
  jne .L842
  .L836x:
  mov rdx, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+8]
  mov rax, 0
  jmp .L843
  .L842:
  cmp qword ptr [rbp-48], 9
  jne .L844
  .L842x:
  mov rdx, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+8]
  mov rax, 0
  jmp .L845
  .L844:
  cmp qword ptr [rbp-48], 10
  jne .L846
  .L844x:
  mov rdx, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+8]
  mov rax, 0
  jmp .L847
  .L846:
  cmp qword ptr [rbp-48], 11
  jne .L848
  .L846x:
  mov rdx, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+8]
  mov rax, 0
  jmp .L849
  .L848:
  cmp qword ptr [rbp-48], 13
  jne .L850
  .L848x:
  mov rdx, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+8]
  mov rax, 0
  jmp .L851
  .L850:
  call rt_trap_impossible
  .L851:
  .L849:
  .L847:
  .L845:
  .L843:
  .L837:
  .L835:
  .L831:
  .L827:
  .L825:
  .L823:
  .L821:
  .L817:
  .L811:
  .L805:
  .L803:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Vunac_x46_Core_x46_Term_x46_hasUnsolvedMetaListFuel
vuna_Vunac_x46_Core_x46_Term_x46_hasUnsolvedMetaListFuel:
  mov rax, 596
  mov [rip + rt_alloc_owner], rax
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 96
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-96], 0
  mov qword ptr [rbp-16], 0
  mov rbx, rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  .L852:
  test rbx, rbx
  jg .L853
  .L852x:
  mov rax, 1
  jmp .L854
  .L853:
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-40], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-48], rax
  cmp qword ptr [rbp-48], 0
  jne .L855
  mov rax, 0
  jmp .L856
  .L855:
  cmp qword ptr [rbp-48], 1
  jne .L857
  .L855x:
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov qword ptr [rbp-56], rax
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-64], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-80], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-88], rax
  mov rdi, [rbp-72]
  mov rsi, [rbp-80]
  mov rdx, rax
  call vuna_Vunac_x46_Core_x46_Term_x46_hasUnsolvedMetaValueFuel
  test rax, rax
  je .L859
  mov rax, 1
  jmp .L860
  .L859:
  sub rbx, 1
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-32], rax
  jmp .L852
  .L860:
  jmp .L858
  .L857:
  call rt_trap_impossible
  .L858:
  .L856:
  .L854:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Vunac_x46_Core_x46_Term_x46_hasUnsolvedMetaCaseAltsFuel
vuna_Vunac_x46_Core_x46_Term_x46_hasUnsolvedMetaCaseAltsFuel:
  mov rax, 597
  mov [rip + rt_alloc_owner], rax
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 128
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-128], 0
  mov qword ptr [rbp-112], 0
  mov qword ptr [rbp-104], 0
  mov qword ptr [rbp-96], 0
  mov qword ptr [rbp-16], 0
  mov rbx, rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  .L861:
  test rbx, rbx
  jg .L862
  .L861x:
  mov rax, 1
  jmp .L863
  .L862:
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-40], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-48], rax
  cmp qword ptr [rbp-48], 0
  jne .L864
  mov rax, 0
  jmp .L865
  .L864:
  cmp qword ptr [rbp-48], 1
  jne .L866
  .L864x:
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov qword ptr [rbp-56], rax
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-64], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-80], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-88], rax
  mov rdx, rax
  mov rax, [rdx]
  mov rax, [rdx+8]
  mov rax, [rdx+16]
  mov qword ptr [rbp-120], rax
  mov rdi, [rbp-72]
  mov rsi, [rbp-80]
  mov rdx, rax
  call vuna_Vunac_x46_Core_x46_Term_x46_hasUnsolvedMetaCloFuel
  test rax, rax
  je .L868
  mov rax, 1
  jmp .L869
  .L868:
  sub rbx, 1
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-32], rax
  jmp .L861
  .L869:
  jmp .L867
  .L866:
  call rt_trap_impossible
  .L867:
  .L865:
  .L863:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Vunac_x46_Core_x46_Term_x46_hasUnsolvedMetaCloFuel
vuna_Vunac_x46_Core_x46_Term_x46_hasUnsolvedMetaCloFuel:
  mov rax, 598
  mov [rip + rt_alloc_owner], rax
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 112
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-112], 0
  mov qword ptr [rbp-16], 0
  mov rbx, rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  .L870:
  test rbx, rbx
  jg .L871
  .L870x:
  mov rax, 1
  jmp .L872
  .L871:
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-40], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-48], rax
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-56], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-64], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-80], rax
  mov rdi, [rbp-64]
  mov rsi, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov rdx, rax
  mov qword ptr [rbp-80], 0
  call vuna_Vunac_x46_Core_x46_Term_x46_hasUnsolvedMetaListFuel
  test rax, rax
  je .L873
  mov rax, 1
  jmp .L874
  .L873:
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-88], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-96], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-104], rax
  mov rdi, [rbp-88]
  mov rsi, [rbp-96]
  mov qword ptr [rbp-96], 0
  mov rdx, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Vunac_x46_Core_x46_Term_x46_termHasUnsolvedMetaFuel
  .L874:
  .L872:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Vunac_x46_Core_x46_Term_x46_hasUnsolvedMetaValue
vuna_Vunac_x46_Core_x46_Term_x46_hasUnsolvedMetaValue:
  mov rax, 599
  mov [rip + rt_alloc_owner], rax
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .p2align 4
  .L875:
  mov rdi, [rip + rt_caf_Vunac_x46_Core_x46_Term_x46_metaScanBound]
  mov rsi, [rbp-16]
  mov rdx, [rbp-24]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vunac_x46_Core_x46_Term_x46_hasUnsolvedMetaValueFuel
.globl vuna_Vunac_x46_Core_x46_Term_x46_solsList
vuna_Vunac_x46_Core_x46_Term_x46_solsList:
  mov rax, 600
  mov [rip + rt_alloc_owner], rax
  push rbp
  mov rbp, rsp
  sub rsp, 48
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .p2align 4
  .L876:
  mov rax, [rbp-16]
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov rax, [rdx+8]
  mov qword ptr [rbp-40], rax
  mov rax, [rdx+16]
  mov rax, [rbp-40]
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_gv_Vunac_x46_Core_x46_Term_x46_binderPair
vuna_gv_Vunac_x46_Core_x46_Term_x46_binderPair:
  mov rdi, rsi
  jmp vuna_Vunac_x46_Core_x46_Term_x46_binderPair
.globl vuna_gv_Vunac_x46_Core_x46_Term_x46_binderOfPair
vuna_gv_Vunac_x46_Core_x46_Term_x46_binderOfPair:
  mov rdi, rsi
  jmp vuna_Vunac_x46_Core_x46_Term_x46_binderOfPair
.globl vuna_gv_Vunac_x46_Core_x46_Term_x46_argRigsFor
vuna_gv_Vunac_x46_Core_x46_Term_x46_argRigsFor:
  mov rdi, rsi
  jmp vuna_Vunac_x46_Core_x46_Term_x46_argRigsFor
.globl vuna_gv_Vunac_x46_Core_x46_Term_x46_termGlobalNameAt
vuna_gv_Vunac_x46_Core_x46_Term_x46_termGlobalNameAt:
  mov rdi, rsi
  mov rsi, rdx
  jmp vuna_Vunac_x46_Core_x46_Term_x46_termGlobalNameAt
.globl vuna_Vunac_x46_Core_x46_Term_x46_foldTermPlain_x36_s9337
vuna_Vunac_x46_Core_x46_Term_x46_foldTermPlain_x36_s9337:
  mov rax, 9246
  mov [rip + rt_alloc_owner], rax
  push rbp
  mov rbp, rsp
  sub rsp, 528
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-480], 0
  mov qword ptr [rbp-472], 0
  mov qword ptr [rbp-464], 0
  mov qword ptr [rbp-448], 0
  mov qword ptr [rbp-440], 0
  mov qword ptr [rbp-432], 0
  mov qword ptr [rbp-424], 0
  mov qword ptr [rbp-336], 0
  mov qword ptr [rbp-296], 0
  mov qword ptr [rbp-256], 0
  mov qword ptr [rbp-248], 0
  mov qword ptr [rbp-240], 0
  mov qword ptr [rbp-208], 0
  mov qword ptr [rbp-200], 0
  mov qword ptr [rbp-192], 0
  mov qword ptr [rbp-184], 0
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
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L877:
  mov rdi, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov rsi, [rbp-24]
  call vuna_Vunac_x46_Core_x46_Term_x46_termGlobalNameAt
  mov qword ptr [rbp-32], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-40], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-48], rax
  cmp qword ptr [rbp-48], 0
  jne .L878
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov rax, [rdx+16]
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+24]
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  jmp .L879
  .L878:
  cmp qword ptr [rbp-48], 1
  jne .L880
  .L878x:
  mov rdx, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+8]
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  jmp .L881
  .L880:
  cmp qword ptr [rbp-48], 2
  jne .L882
  .L880x:
  mov rdx, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+8]
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  jmp .L883
  .L882:
  cmp qword ptr [rbp-48], 3
  jne .L884
  .L882x:
  mov rdx, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+8]
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  jmp .L885
  .L884:
  cmp qword ptr [rbp-48], 12
  jne .L886
  .L884x:
  mov rdx, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+8]
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  jmp .L887
  .L886:
  cmp qword ptr [rbp-48], 13
  jne .L888
  .L886x:
  mov rdx, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+8]
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  jmp .L889
  .L888:
  cmp qword ptr [rbp-48], 16
  jne .L890
  .L888x:
  mov rdx, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+8]
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  jmp .L891
  .L890:
  cmp qword ptr [rbp-48], 14
  jne .L892
  .L890x:
  mov rdx, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+8]
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  jmp .L893
  .L892:
  cmp qword ptr [rbp-48], 18
  jne .L894
  .L892x:
  mov rdx, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+8]
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  jmp .L895
  .L894:
  cmp qword ptr [rbp-48], 4
  jne .L896
  .L894x:
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov rax, [rdx+16]
  mov rax, [rdx+24]
  mov rax, [rdx+32]
  mov qword ptr [rbp-168], rax
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+40]
  mov qword ptr [rbp-176], rax
  mov rdi, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rsi, [rbp-168]
  call vuna_Vunac_x46_Core_x46_Term_x46_foldTermPlain_x36_s9337
  mov qword ptr [rbp-16], rax
  mov rax, [rbp-176]
  mov qword ptr [rbp-24], rax
  jmp .L877
  .L896:
  cmp qword ptr [rbp-48], 5
  jne .L898
  .L896x:
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov rax, [rdx+16]
  mov rax, [rdx+24]
  mov rax, [rdx+32]
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+40]
  mov qword ptr [rbp-216], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-16], rax
  mov rax, [rbp-216]
  mov qword ptr [rbp-24], rax
  jmp .L877
  .L898:
  cmp qword ptr [rbp-48], 6
  jne .L900
  .L898x:
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov qword ptr [rbp-224], rax
  mov rax, [rdx+16]
  mov qword ptr [rbp-232], rax
  mov rax, [rdx+24]
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+32]
  mov rdi, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rsi, [rbp-224]
  call vuna_Vunac_x46_Core_x46_Term_x46_foldTermPlain_x36_s9337
  mov qword ptr [rbp-16], rax
  mov rax, [rbp-232]
  mov qword ptr [rbp-24], rax
  jmp .L877
  .L900:
  cmp qword ptr [rbp-48], 7
  jne .L902
  .L900x:
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-264], rax
  lea rax, [rip + vuna_static_vuna_gv_Vunac_x46_Core_x46_Term_x46_termGlobalNameAt_2]
  mov qword ptr [rbp-272], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-280], rax
  mov rax, [rbp-264]
  mov qword ptr [rbp-264], 0
  mov qword ptr [rbp-288], rax
  mov rdi, [rbp-272]
  mov qword ptr [rbp-272], 0
  mov rsi, [rbp-280]
  mov qword ptr [rbp-280], 0
  mov rdx, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vunac_x46_Core_x46_Term_x46_foldTermArgs
  .L902:
  cmp qword ptr [rbp-48], 8
  jne .L904
  .L902x:
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-304], rax
  lea rax, [rip + vuna_static_vuna_gv_Vunac_x46_Core_x46_Term_x46_termGlobalNameAt_2]
  mov qword ptr [rbp-312], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-320], rax
  mov rax, [rbp-304]
  mov qword ptr [rbp-304], 0
  mov qword ptr [rbp-328], rax
  mov rdi, [rbp-312]
  mov qword ptr [rbp-312], 0
  mov rsi, [rbp-320]
  mov qword ptr [rbp-320], 0
  mov rdx, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vunac_x46_Core_x46_Term_x46_foldTermArgs
  .L904:
  cmp qword ptr [rbp-48], 17
  jne .L906
  .L904x:
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-344], rax
  lea rax, [rip + vuna_static_vuna_gv_Vunac_x46_Core_x46_Term_x46_termGlobalNameAt_2]
  mov qword ptr [rbp-352], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-360], rax
  mov rax, [rbp-344]
  mov qword ptr [rbp-344], 0
  mov qword ptr [rbp-368], rax
  mov rdi, [rbp-352]
  mov qword ptr [rbp-352], 0
  mov rsi, [rbp-360]
  mov qword ptr [rbp-360], 0
  mov rdx, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vunac_x46_Core_x46_Term_x46_foldTermArgs
  .L906:
  cmp qword ptr [rbp-48], 9
  jne .L908
  .L906x:
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov qword ptr [rbp-376], rax
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-384], rax
  lea rax, [rip + vuna_static_vuna_gv_Vunac_x46_Core_x46_Term_x46_termGlobalNameAt_2]
  mov qword ptr [rbp-392], rax
  mov rdi, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rsi, [rbp-376]
  mov qword ptr [rbp-376], 0
  call vuna_Vunac_x46_Core_x46_Term_x46_foldTermPlain_x36_s9337
  mov qword ptr [rbp-400], rax
  mov rax, [rbp-384]
  mov qword ptr [rbp-384], 0
  mov qword ptr [rbp-408], rax
  mov rdi, [rbp-392]
  mov qword ptr [rbp-392], 0
  mov rsi, [rbp-400]
  mov qword ptr [rbp-400], 0
  mov rdx, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vunac_x46_Core_x46_Term_x46_foldTermAlts
  .L908:
  cmp qword ptr [rbp-48], 10
  jne .L910
  .L908x:
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov qword ptr [rbp-416], rax
  mov rax, [rdx+16]
  mov rax, [rdx+24]
  mov rax, [rdx+32]
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+40]
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-16], rax
  mov rax, [rbp-416]
  mov qword ptr [rbp-24], rax
  jmp .L877
  .L910:
  cmp qword ptr [rbp-48], 11
  jne .L912
  .L910x:
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov qword ptr [rbp-456], rax
  mov rax, [rdx+16]
  mov rax, [rdx+24]
  mov rax, [rdx+32]
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+40]
  mov qword ptr [rbp-488], rax
  mov rdi, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rsi, [rbp-456]
  call vuna_Vunac_x46_Core_x46_Term_x46_foldTermPlain_x36_s9337
  mov qword ptr [rbp-16], rax
  mov rax, [rbp-488]
  mov qword ptr [rbp-24], rax
  jmp .L877
  .L912:
  cmp qword ptr [rbp-48], 15
  jne .L914
  .L912x:
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov qword ptr [rbp-496], rax
  mov rax, [rdx+16]
  mov qword ptr [rbp-504], rax
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+24]
  mov qword ptr [rbp-512], rax
  mov rdi, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rsi, [rbp-496]
  call vuna_Vunac_x46_Core_x46_Term_x46_foldTermPlain_x36_s9337
  mov qword ptr [rbp-520], rax
  mov rax, [rbp-504]
  mov qword ptr [rbp-528], rax
  mov rdi, [rbp-520]
  mov rsi, rax
  call vuna_Vunac_x46_Core_x46_Term_x46_foldTermPlain_x36_s9337
  mov qword ptr [rbp-16], rax
  mov rax, [rbp-512]
  mov qword ptr [rbp-24], rax
  jmp .L877
  .L914:
  call rt_trap_impossible
  .L915:
  .L913:
  .L911:
  .L909:
  .L907:
  .L905:
  .L903:
  .L901:
  .L899:
  .L897:
  .L895:
  .L893:
  .L891:
  .L889:
  .L887:
  .L885:
  .L883:
  .L881:
  .L879:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_gv_Vunac_x46_Core_x46_Term_x46_freeVarAt
vuna_gv_Vunac_x46_Core_x46_Term_x46_freeVarAt:
  mov rdi, rsi
  mov rsi, rdx
  jmp vuna_Vunac_x46_Core_x46_Term_x46_freeVarAt
.globl vuna_Vunac_x46_Core_x46_Term_x46_termAnyScoped_x36_s9338
vuna_Vunac_x46_Core_x46_Term_x46_termAnyScoped_x36_s9338:
  mov rax, 9247
  mov [rip + rt_alloc_owner], rax
  push rbp
  mov rbp, rsp
  sub rsp, 48
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L916:
  mov rdi, [rbp-16]
  mov rsi, [rbp-24]
  call vuna_Vunac_x46_Core_x46_Term_x46_freeVarAt
  test rax, rax
  je .L917
  mov rax, 1
  jmp .L918
  .L917:
  lea rax, [rip + vuna_static_vuna_gv_Vunac_x46_Core_x46_Term_x46_freeVarAt_2]
  mov qword ptr [rbp-32], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-40], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-48], rax
  mov rdi, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rsi, [rbp-40]
  mov rdx, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vunac_x46_Core_x46_Term_x46_termAnyScopedKids
  .L918:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_gv_Vunac_x46_Core_x46_Term_x46_negativeVarAt
vuna_gv_Vunac_x46_Core_x46_Term_x46_negativeVarAt:
  mov rdi, rsi
  mov rsi, rdx
  jmp vuna_Vunac_x46_Core_x46_Term_x46_negativeVarAt
.globl vuna_Vunac_x46_Core_x46_Term_x46_termAnyScoped_x36_s9339
vuna_Vunac_x46_Core_x46_Term_x46_termAnyScoped_x36_s9339:
  mov rax, 9248
  mov [rip + rt_alloc_owner], rax
  push rbp
  mov rbp, rsp
  sub rsp, 48
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L919:
  mov rdi, [rbp-16]
  mov rsi, [rbp-24]
  call vuna_Vunac_x46_Core_x46_Term_x46_negativeVarAt
  test rax, rax
  je .L920
  mov rax, 1
  jmp .L921
  .L920:
  lea rax, [rip + vuna_static_vuna_gv_Vunac_x46_Core_x46_Term_x46_negativeVarAt_2]
  mov qword ptr [rbp-32], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-40], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-48], rax
  mov rdi, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rsi, [rbp-40]
  mov rdx, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vunac_x46_Core_x46_Term_x46_termAnyScopedKids
  .L921:
  mov rsp, rbp
  pop rbp
  ret
.section .note.GNU-stack,"",@progbits
