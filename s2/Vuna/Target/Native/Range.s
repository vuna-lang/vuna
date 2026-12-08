.intel_syntax noprefix
.section .rodata
.Llit_0:
  .quad 1
  .ascii "+"
.Llit_1:
  .quad 1
  .ascii "-"
.Llit_2:
  .quad 1
  .ascii "*"
.Llit_3:
  .quad 1
  .ascii "/"
.Llit_4:
  .quad 6
  .ascii "bitAnd"
.Llit_5:
  .quad 10
  .ascii "natFromInt"
.Llit_6:
  .quad 8
  .ascii "natToInt"
.Llit_7:
  .quad 6
  .ascii "natAdd"
.Llit_8:
  .quad 6
  .ascii "natSub"
.Llit_9:
  .quad 9
  .ascii "bi_lt_int"
.Llit_10:
  .quad 9
  .ascii "bi_gt_int"
.Llit_11:
  .quad 9
  .ascii "bi_le_int"
.Llit_12:
  .quad 9
  .ascii "bi_ge_int"
.Llit_13:
  .quad 9
  .ascii "bi_eq_int"
.Llit_14:
  .quad 10
  .ascii "bi_neq_int"
.section .text
.globl vuna_Vuna_x46_Target_x46_Native_x46_Range_x46_fullRange
vuna_Vuna_x46_Target_x46_Native_x46_Range_x46_fullRange:
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  mov rax, [rip + rt_caf_Vuna_x46_Target_x46_Native_x46_Abi_x46_nativeMinInt]
  mov qword ptr [rbp-16], rax
  mov rax, [rip + rt_caf_Vuna_x46_Target_x46_Native_x46_Abi_x46_nativeMaxInt]
  mov qword ptr [rbp-24], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-32], rax
  mov rax, [rbp-16]
  mov rdx, [rbp-32]
  mov qword ptr [rdx], rax
  mov rax, [rbp-24]
  mov rdx, [rbp-32]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Range_x46_satAdd
vuna_Vuna_x46_Target_x46_Native_x46_Range_x46_satAdd:
  push rbx
  push r12
  push rbp
  mov rbp, rsp
  sub rsp, 64
  mov qword ptr [rbp-8], 0
  mov r12, rdi
  mov rbx, rsi
  .L0:
  test rbx, rbx
  jle .L1
  .L0x:
  mov qword ptr [rbp-32], r12
  mov rdi, [rip + rt_caf_Vuna_x46_Target_x46_Native_x46_Abi_x46_nativeMaxInt]
  mov rsi, rbx
  call rt_sub
  mov qword ptr [rbp-40], rax
  mov rdi, r12
  mov rsi, rax
  call rt_gt_int
  test rax, rax
  je .L3
  mov rax, [rip + rt_caf_Vuna_x46_Target_x46_Native_x46_Abi_x46_nativeMaxInt]
  jmp .L4
  .L3:
  mov rax, r12
  add rax, rbx
  shl rax, 1
  sar rax, 1
  .L4:
  jmp .L2
  .L1:
  test rbx, rbx
  jge .L5
  .L1x:
  mov qword ptr [rbp-48], r12
  mov rdi, [rip + rt_caf_Vuna_x46_Target_x46_Native_x46_Abi_x46_nativeMinInt]
  mov rsi, rbx
  call rt_sub
  mov qword ptr [rbp-56], rax
  mov rdi, r12
  mov rsi, rax
  call rt_lt_int
  test rax, rax
  je .L7
  mov rax, [rip + rt_caf_Vuna_x46_Target_x46_Native_x46_Abi_x46_nativeMinInt]
  jmp .L8
  .L7:
  mov rax, r12
  add rax, rbx
  shl rax, 1
  sar rax, 1
  .L8:
  jmp .L6
  .L5:
  mov rax, r12
  .L6:
  .L2:
  mov rsp, rbp
  pop rbp
  pop r12
  pop rbx
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Range_x46_satSub
vuna_Vuna_x46_Target_x46_Native_x46_Range_x46_satSub:
  push rbx
  push r12
  push rbp
  mov rbp, rsp
  sub rsp, 64
  mov qword ptr [rbp-8], 0
  mov r12, rdi
  mov rbx, rsi
  .L9:
  test rbx, rbx
  jle .L10
  .L9x:
  mov qword ptr [rbp-32], r12
  mov rdi, [rip + rt_caf_Vuna_x46_Target_x46_Native_x46_Abi_x46_nativeMinInt]
  mov rsi, rbx
  call rt_add
  mov qword ptr [rbp-40], rax
  mov rdi, r12
  mov rsi, rax
  call rt_lt_int
  test rax, rax
  je .L12
  mov rax, [rip + rt_caf_Vuna_x46_Target_x46_Native_x46_Abi_x46_nativeMinInt]
  jmp .L13
  .L12:
  mov rax, r12
  sub rax, rbx
  shl rax, 1
  sar rax, 1
  .L13:
  jmp .L11
  .L10:
  test rbx, rbx
  jge .L14
  .L10x:
  mov qword ptr [rbp-48], r12
  mov rdi, [rip + rt_caf_Vuna_x46_Target_x46_Native_x46_Abi_x46_nativeMaxInt]
  mov rsi, rbx
  call rt_add
  mov qword ptr [rbp-56], rax
  mov rdi, r12
  mov rsi, rax
  call rt_gt_int
  test rax, rax
  je .L16
  mov rax, [rip + rt_caf_Vuna_x46_Target_x46_Native_x46_Abi_x46_nativeMaxInt]
  jmp .L17
  .L16:
  mov rax, r12
  sub rax, rbx
  shl rax, 1
  sar rax, 1
  .L17:
  jmp .L15
  .L14:
  mov rax, r12
  .L15:
  .L11:
  mov rsp, rbp
  pop rbp
  pop r12
  pop rbx
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Range_x46_magOf
vuna_Vuna_x46_Target_x46_Native_x46_Range_x46_magOf:
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 16
  mov qword ptr [rbp-8], 0
  mov rbx, rdi
  .p2align 4
  .L18:
  test rbx, rbx
  jge .L19
  .L18x:
  mov rdi, 0
  mov rsi, rbx
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Vuna_x46_Target_x46_Native_x46_Range_x46_satSub
  .L19:
  mov rax, rbx
  .L20:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Range_x46_satMul
vuna_Vuna_x46_Target_x46_Native_x46_Range_x46_satMul:
  push rbx
  push r12
  push rbp
  mov rbp, rsp
  sub rsp, 64
  mov qword ptr [rbp-8], 0
  mov r12, rdi
  mov rbx, rsi
  .L21:
  test r12, r12
  jne .L22
  .L21x:
  mov rax, 1
  jmp .L23x
  .L22:
  xor rax, rax
  test rbx, rbx
  sete al
  .L23:
  test rax, rax
  je .L24
  .L23x:
  mov rax, 0
  jmp .L25
  .L24:
  cmp r12, 1
  jne .L26
  .L24x:
  mov rax, rbx
  jmp .L27
  .L26:
  cmp rbx, 1
  jne .L28
  .L26x:
  mov rax, r12
  jmp .L29
  .L28:
  cmp r12, -1
  jne .L30
  .L28x:
  mov rdi, 0
  mov rsi, rbx
  mov rsp, rbp
  pop rbp
  pop r12
  pop rbx
  jmp vuna_Vuna_x46_Target_x46_Native_x46_Range_x46_satSub
  .L30:
  cmp rbx, -1
  jne .L32
  .L30x:
  mov rdi, 0
  mov rsi, r12
  mov rsp, rbp
  pop rbp
  pop r12
  pop rbx
  jmp vuna_Vuna_x46_Target_x46_Native_x46_Range_x46_satSub
  .L32:
  mov rdi, r12
  mov rsi, [rip + rt_caf_Vuna_x46_Target_x46_Native_x46_Abi_x46_nativeMinInt]
  call rt_eq_int
  test rax, rax
  je .L34
  mov rax, 1
  jmp .L35x
  .L34:
  mov rdi, rbx
  mov rsi, [rip + rt_caf_Vuna_x46_Target_x46_Native_x46_Abi_x46_nativeMinInt]
  call rt_eq_int
  .L35:
  test rax, rax
  je .L36
  .L35x:
  test r12, r12
  jle .L38
  mov rax, 1
  jmp .L39x
  .L38:
  xor rax, rax
  test rbx, rbx
  setg al
  .L39:
  test rax, rax
  je .L40
  .L39x:
  mov rax, [rip + rt_caf_Vuna_x46_Target_x46_Native_x46_Abi_x46_nativeMinInt]
  jmp .L41
  .L40:
  mov rax, [rip + rt_caf_Vuna_x46_Target_x46_Native_x46_Abi_x46_nativeMaxInt]
  .L41:
  jmp .L37
  .L36:
  mov rdi, r12
  call vuna_Vuna_x46_Target_x46_Native_x46_Range_x46_magOf
  mov qword ptr [rbp-32], rax
  mov rdi, rbx
  call vuna_Vuna_x46_Target_x46_Native_x46_Range_x46_magOf
  mov qword ptr [rbp-40], rax
  test r12, r12
  jge .L42
  xor rax, rax
  test rbx, rbx
  setg al
  jmp .L43
  .L42:
  mov rax, 0
  .L43:
  test rax, rax
  je .L44
  .L43x:
  mov rax, 1
  jmp .L45
  .L44:
  test r12, r12
  jle .L46
  .L44x:
  xor rax, rax
  test rbx, rbx
  setl al
  jmp .L47
  .L46:
  mov rax, 0
  .L47:
  .L45:
  mov qword ptr [rbp-48], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-56], rax
  mov rdi, [rip + rt_caf_Vuna_x46_Target_x46_Native_x46_Abi_x46_nativeMaxInt]
  mov rsi, [rbp-40]
  call rt_div
  mov qword ptr [rbp-64], rax
  mov rdi, [rbp-56]
  mov rsi, rax
  call rt_gt_int
  test rax, rax
  je .L48
  mov rax, [rbp-48]
  test rax, rax
  je .L50
  mov rax, [rip + rt_caf_Vuna_x46_Target_x46_Native_x46_Abi_x46_nativeMinInt]
  jmp .L51
  .L50:
  mov rax, [rip + rt_caf_Vuna_x46_Target_x46_Native_x46_Abi_x46_nativeMaxInt]
  .L51:
  jmp .L49
  .L48:
  mov rax, [rbp-48]
  test rax, rax
  je .L52
  mov rax, 0
  mov r11, [rbp-32]
  mov r10, [rbp-40]
  imul r11, r10
  sub rax, r11
  shl rax, 1
  sar rax, 1
  jmp .L53
  .L52:
  mov rax, [rbp-32]
  mov r11, [rbp-40]
  imul rax, r11
  shl rax, 1
  sar rax, 1
  .L53:
  .L49:
  .L37:
  .L33:
  .L31:
  .L29:
  .L27:
  .L25:
  mov rsp, rbp
  pop rbp
  pop r12
  pop rbx
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Range_x46_fitsAdd
vuna_Vuna_x46_Target_x46_Native_x46_Range_x46_fitsAdd:
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 64
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov rbx, rsi
  .L54:
  test rbx, rbx
  jl .L55
  .L54x:
  mov rax, [rbp-16]
  mov qword ptr [rbp-32], rax
  mov rdi, [rip + rt_caf_Vuna_x46_Target_x46_Native_x46_Abi_x46_nativeMaxInt]
  mov rsi, rbx
  call rt_sub
  mov qword ptr [rbp-40], rax
  mov rdi, [rbp-32]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp rt_le_int
  .L55:
  mov rax, [rbp-16]
  mov qword ptr [rbp-48], rax
  mov rdi, [rip + rt_caf_Vuna_x46_Target_x46_Native_x46_Abi_x46_nativeMinInt]
  mov rsi, rbx
  call rt_sub
  mov qword ptr [rbp-56], rax
  mov rdi, [rbp-48]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp rt_ge_int
.globl vuna_Vuna_x46_Target_x46_Native_x46_Range_x46_fitsSub
vuna_Vuna_x46_Target_x46_Native_x46_Range_x46_fitsSub:
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 64
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov rbx, rsi
  .L57:
  test rbx, rbx
  jl .L58
  .L57x:
  mov rax, [rbp-16]
  mov qword ptr [rbp-32], rax
  mov rdi, [rip + rt_caf_Vuna_x46_Target_x46_Native_x46_Abi_x46_nativeMinInt]
  mov rsi, rbx
  call rt_add
  mov qword ptr [rbp-40], rax
  mov rdi, [rbp-32]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp rt_ge_int
  .L58:
  mov rax, [rbp-16]
  mov qword ptr [rbp-48], rax
  mov rdi, [rip + rt_caf_Vuna_x46_Target_x46_Native_x46_Abi_x46_nativeMaxInt]
  mov rsi, rbx
  call rt_add
  mov qword ptr [rbp-56], rax
  mov rdi, [rbp-48]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp rt_le_int
.globl vuna_Vuna_x46_Target_x46_Native_x46_Range_x46_fitsMul
vuna_Vuna_x46_Target_x46_Native_x46_Range_x46_fitsMul:
  push rbx
  push r12
  push rbp
  mov rbp, rsp
  sub rsp, 64
  mov qword ptr [rbp-8], 0
  mov r12, rdi
  mov rbx, rsi
  .L60:
  test r12, r12
  jne .L61
  .L60x:
  mov rax, 1
  jmp .L62x
  .L61:
  xor rax, rax
  test rbx, rbx
  sete al
  .L62:
  test rax, rax
  je .L63
  .L62x:
  mov rax, 1
  jmp .L64
  .L63:
  cmp r12, 1
  jne .L65
  .L63x:
  mov rax, 1
  jmp .L66x
  .L65:
  xor rax, rax
  cmp rbx, 1
  sete al
  .L66:
  test rax, rax
  je .L67
  .L66x:
  mov rax, 1
  jmp .L68
  .L67:
  cmp r12, -1
  jne .L69
  .L67x:
  mov rdi, rbx
  mov rsi, [rip + rt_caf_Vuna_x46_Target_x46_Native_x46_Abi_x46_nativeMinInt]
  mov rsp, rbp
  pop rbp
  pop r12
  pop rbx
  jmp rt_neq_int
  .L69:
  cmp rbx, -1
  jne .L71
  .L69x:
  mov rdi, r12
  mov rsi, [rip + rt_caf_Vuna_x46_Target_x46_Native_x46_Abi_x46_nativeMinInt]
  mov rsp, rbp
  pop rbp
  pop r12
  pop rbx
  jmp rt_neq_int
  .L71:
  mov rdi, r12
  mov rsi, [rip + rt_caf_Vuna_x46_Target_x46_Native_x46_Abi_x46_nativeMinInt]
  call rt_eq_int
  test rax, rax
  je .L73
  mov rax, 1
  jmp .L74x
  .L73:
  mov rdi, rbx
  mov rsi, [rip + rt_caf_Vuna_x46_Target_x46_Native_x46_Abi_x46_nativeMinInt]
  call rt_eq_int
  .L74:
  test rax, rax
  je .L75
  .L74x:
  mov rax, 0
  jmp .L76
  .L75:
  mov rdi, r12
  call vuna_Vuna_x46_Target_x46_Native_x46_Range_x46_magOf
  mov qword ptr [rbp-32], rax
  mov rax, [rip + rt_caf_Vuna_x46_Target_x46_Native_x46_Abi_x46_nativeMaxInt]
  mov qword ptr [rbp-40], rax
  mov rdi, rbx
  call vuna_Vuna_x46_Target_x46_Native_x46_Range_x46_magOf
  mov qword ptr [rbp-48], rax
  mov rdi, [rbp-40]
  mov rsi, rax
  call rt_div
  mov qword ptr [rbp-56], rax
  mov rdi, [rbp-32]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  pop r12
  pop rbx
  jmp rt_le_int
  .L76:
  .L72:
  .L70:
  .L68:
  .L64:
  mov rsp, rbp
  pop rbp
  pop r12
  pop rbx
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Range_x46_overflowFree
vuna_Vuna_x46_Target_x46_Native_x46_Range_x46_overflowFree:
  push rbp
  mov rbp, rsp
  sub rsp, 224
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  .L77:
  mov rax, [rbp-16]
  mov qword ptr [rbp-40], rax
  lea rax, [rip + .Llit_0]
  mov qword ptr [rbp-48], rax
  mov rdi, [rbp-40]
  mov rsi, rax
  call rt_str_eq
  test rax, rax
  je .L78
  mov rax, [rbp-24]
  mov qword ptr [rbp-56], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-64], rax
  mov rdx, [rbp-56]
  mov rax, [rdx+8]
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-80], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-88], rax
  mov rdx, [rbp-80]
  mov rax, [rdx+8]
  mov qword ptr [rbp-96], rax
  mov rdi, [rbp-64]
  mov rsi, [rbp-88]
  call vuna_Vuna_x46_Target_x46_Native_x46_Range_x46_fitsAdd
  test rax, rax
  je .L80
  mov rdi, [rbp-72]
  mov rsi, [rbp-96]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Target_x46_Native_x46_Range_x46_fitsAdd
  .L80:
  mov rax, 0
  .L81:
  jmp .L79
  .L78:
  mov rax, [rbp-16]
  mov qword ptr [rbp-104], rax
  lea rax, [rip + .Llit_1]
  mov qword ptr [rbp-112], rax
  mov rdi, [rbp-104]
  mov rsi, rax
  call rt_str_eq
  test rax, rax
  je .L82
  mov rax, [rbp-24]
  mov qword ptr [rbp-120], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-128], rax
  mov rdx, [rbp-120]
  mov rax, [rdx+8]
  mov qword ptr [rbp-136], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-144], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-152], rax
  mov rdx, [rbp-144]
  mov rax, [rdx+8]
  mov qword ptr [rbp-160], rax
  mov rdi, [rbp-128]
  mov rsi, rax
  call vuna_Vuna_x46_Target_x46_Native_x46_Range_x46_fitsSub
  test rax, rax
  je .L84
  mov rdi, [rbp-136]
  mov rsi, [rbp-152]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Target_x46_Native_x46_Range_x46_fitsSub
  .L84:
  mov rax, 0
  .L85:
  jmp .L83
  .L82:
  mov rax, [rbp-16]
  mov qword ptr [rbp-168], rax
  lea rax, [rip + .Llit_2]
  mov qword ptr [rbp-176], rax
  mov rdi, [rbp-168]
  mov rsi, rax
  call rt_str_eq
  test rax, rax
  je .L86
  mov rax, [rbp-24]
  mov qword ptr [rbp-184], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-192], rax
  mov rdx, [rbp-184]
  mov rax, [rdx+8]
  mov qword ptr [rbp-200], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-208], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-216], rax
  mov rdx, [rbp-208]
  mov rax, [rdx+8]
  mov qword ptr [rbp-224], rax
  mov rdi, [rbp-192]
  mov rsi, [rbp-216]
  call vuna_Vuna_x46_Target_x46_Native_x46_Range_x46_fitsMul
  test rax, rax
  je .L88
  mov rdi, [rbp-192]
  mov rsi, [rbp-224]
  call vuna_Vuna_x46_Target_x46_Native_x46_Range_x46_fitsMul
  jmp .L89
  .L88:
  mov rax, 0
  .L89:
  test rax, rax
  je .L90
  .L89x:
  mov rdi, [rbp-200]
  mov rsi, [rbp-216]
  call vuna_Vuna_x46_Target_x46_Native_x46_Range_x46_fitsMul
  jmp .L91
  .L90:
  mov rax, 0
  .L91:
  test rax, rax
  je .L92
  .L91x:
  mov rdi, [rbp-200]
  mov rsi, [rbp-224]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Target_x46_Native_x46_Range_x46_fitsMul
  .L92:
  mov rax, 0
  .L93:
  jmp .L87
  .L86:
  mov rax, 0
  .L87:
  .L83:
  .L79:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Range_x46_nonNegative
vuna_Vuna_x46_Target_x46_Native_x46_Range_x46_nonNegative:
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
  mov qword ptr [rbp-32], rax
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  xor rax, rax
  mov r11, [rbp-32]
  test r11, r11
  setge al
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Range_x46_minInt2
vuna_Vuna_x46_Target_x46_Native_x46_Range_x46_minInt2:
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  .p2align 4
  .L95:
  cmp rdi, rsi
  jg .L96
  .L95x:
  mov rax, rdi
  jmp .L97
  .L96:
  mov rax, rsi
  .L97:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Range_x46_maxInt2
vuna_Vuna_x46_Target_x46_Native_x46_Range_x46_maxInt2:
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  .p2align 4
  .L98:
  cmp rdi, rsi
  jl .L99
  .L98x:
  mov rax, rdi
  jmp .L100
  .L99:
  mov rax, rsi
  .L100:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Range_x46_lookupRange
vuna_Vuna_x46_Target_x46_Native_x46_Range_x46_lookupRange:
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 112
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], 0
  mov rbx, rdi
  mov qword ptr [rbp-24], rsi
  .L101:
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 1
  jne .L102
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
  mov qword ptr [rbp-80], rax
  mov rdx, [rbp-64]
  mov rax, [rdx+16]
  mov qword ptr [rbp-88], rax
  mov rax, [rbp-72]
  cmp rax, rbx
  jne .L104
  mov rax, [rbp-80]
  mov qword ptr [rbp-96], rax
  mov rax, [rbp-88]
  mov qword ptr [rbp-104], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-112], rax
  mov rax, [rbp-96]
  mov rdx, [rbp-112]
  mov qword ptr [rdx], rax
  mov rax, [rbp-104]
  mov rdx, [rbp-112]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-112], 0
  jmp .L105
  .L104:
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-24], rax
  jmp .L101
  .L105:
  jmp .L103
  .L102:
  cmp qword ptr [rbp-40], 0
  jne .L106
  .L102x:
  mov rax, [rip + rt_caf_Vuna_x46_Target_x46_Native_x46_Range_x46_fullRange]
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
.globl vuna_Vuna_x46_Target_x46_Native_x46_Range_x46_addRanges
vuna_Vuna_x46_Target_x46_Native_x46_Range_x46_addRanges:
  push rbp
  mov rbp, rsp
  sub rsp, 96
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L108:
  mov rax, [rbp-16]
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-48], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-56], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-64], rax
  mov rdx, [rbp-56]
  mov rax, [rdx+8]
  mov qword ptr [rbp-72], rax
  mov rdi, [rbp-40]
  mov rsi, [rbp-64]
  call vuna_Vuna_x46_Target_x46_Native_x46_Range_x46_satAdd
  mov qword ptr [rbp-80], rax
  mov rdi, [rbp-48]
  mov rsi, [rbp-72]
  call vuna_Vuna_x46_Target_x46_Native_x46_Range_x46_satAdd
  mov qword ptr [rbp-88], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-96], rax
  mov rax, [rbp-80]
  mov rdx, [rbp-96]
  mov qword ptr [rdx], rax
  mov rax, [rbp-88]
  mov rdx, [rbp-96]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Range_x46_subRanges
vuna_Vuna_x46_Target_x46_Native_x46_Range_x46_subRanges:
  push rbp
  mov rbp, rsp
  sub rsp, 96
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L109:
  mov rax, [rbp-16]
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-48], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-56], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-64], rax
  mov rdx, [rbp-56]
  mov rax, [rdx+8]
  mov qword ptr [rbp-72], rax
  mov rdi, [rbp-40]
  mov rsi, rax
  call vuna_Vuna_x46_Target_x46_Native_x46_Range_x46_satSub
  mov qword ptr [rbp-80], rax
  mov rdi, [rbp-48]
  mov rsi, [rbp-64]
  call vuna_Vuna_x46_Target_x46_Native_x46_Range_x46_satSub
  mov qword ptr [rbp-88], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-96], rax
  mov rax, [rbp-80]
  mov rdx, [rbp-96]
  mov qword ptr [rdx], rax
  mov rax, [rbp-88]
  mov rdx, [rbp-96]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Range_x46_mulRanges
vuna_Vuna_x46_Target_x46_Native_x46_Range_x46_mulRanges:
  push rbp
  mov rbp, rsp
  sub rsp, 160
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L110:
  mov rax, [rbp-16]
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-48], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-56], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-64], rax
  mov rdx, [rbp-56]
  mov rax, [rdx+8]
  mov qword ptr [rbp-72], rax
  mov rdi, [rbp-40]
  mov rsi, [rbp-64]
  call vuna_Vuna_x46_Target_x46_Native_x46_Range_x46_satMul
  mov qword ptr [rbp-80], rax
  mov rdi, [rbp-40]
  mov rsi, [rbp-72]
  call vuna_Vuna_x46_Target_x46_Native_x46_Range_x46_satMul
  mov qword ptr [rbp-88], rax
  mov rdi, [rbp-48]
  mov rsi, [rbp-64]
  call vuna_Vuna_x46_Target_x46_Native_x46_Range_x46_satMul
  mov qword ptr [rbp-96], rax
  mov rdi, [rbp-48]
  mov rsi, [rbp-72]
  call vuna_Vuna_x46_Target_x46_Native_x46_Range_x46_satMul
  mov qword ptr [rbp-104], rax
  mov rdi, [rbp-80]
  mov rsi, [rbp-88]
  call vuna_Vuna_x46_Target_x46_Native_x46_Range_x46_minInt2
  mov qword ptr [rbp-112], rax
  mov rdi, [rbp-96]
  mov rsi, [rbp-104]
  call vuna_Vuna_x46_Target_x46_Native_x46_Range_x46_minInt2
  mov qword ptr [rbp-120], rax
  mov rdi, [rbp-112]
  mov rsi, rax
  call vuna_Vuna_x46_Target_x46_Native_x46_Range_x46_minInt2
  mov qword ptr [rbp-128], rax
  mov rdi, [rbp-80]
  mov rsi, [rbp-88]
  call vuna_Vuna_x46_Target_x46_Native_x46_Range_x46_maxInt2
  mov qword ptr [rbp-136], rax
  mov rdi, [rbp-96]
  mov rsi, [rbp-104]
  call vuna_Vuna_x46_Target_x46_Native_x46_Range_x46_maxInt2
  mov qword ptr [rbp-144], rax
  mov rdi, [rbp-136]
  mov rsi, rax
  call vuna_Vuna_x46_Target_x46_Native_x46_Range_x46_maxInt2
  mov qword ptr [rbp-152], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-160], rax
  mov rax, [rbp-128]
  mov rdx, [rbp-160]
  mov qword ptr [rdx], rax
  mov rax, [rbp-152]
  mov rdx, [rbp-160]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Range_x46_clampNonNeg
vuna_Vuna_x46_Target_x46_Native_x46_Range_x46_clampNonNeg:
  push rbp
  mov rbp, rsp
  sub rsp, 64
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L111:
  mov rax, [rbp-16]
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-32], rax
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov qword ptr [rbp-40], rax
  mov rdi, 0
  mov rsi, [rbp-32]
  call vuna_Vuna_x46_Target_x46_Native_x46_Range_x46_maxInt2
  mov qword ptr [rbp-48], rax
  mov rdi, 0
  mov rsi, [rbp-40]
  call vuna_Vuna_x46_Target_x46_Native_x46_Range_x46_maxInt2
  mov qword ptr [rbp-56], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-64], rax
  mov rax, [rbp-48]
  mov rdx, [rbp-64]
  mov qword ptr [rdx], rax
  mov rax, [rbp-56]
  mov rdx, [rbp-64]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Range_x46_divRange
vuna_Vuna_x46_Target_x46_Native_x46_Range_x46_divRange:
  push rbx
  push r12
  push rbp
  mov rbp, rsp
  sub rsp, 160
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov rbx, rsi
  .L112:
  mov rax, [rbp-16]
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov r12, [rdx]
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-48], rax
  test rbx, rbx
  jg .L113
  mov rax, [rip + rt_caf_Vuna_x46_Target_x46_Native_x46_Range_x46_fullRange]
  jmp .L114
  .L113:
  test r12, r12
  jl .L115
  .L113x:
  mov rdi, r12
  mov rsi, rbx
  call rt_div
  mov qword ptr [rbp-56], rax
  mov rdi, [rbp-48]
  mov rsi, rbx
  call rt_div
  mov qword ptr [rbp-64], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-56]
  mov rdx, [rbp-72]
  mov qword ptr [rdx], rax
  mov rax, [rbp-64]
  mov rdx, [rbp-72]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L116
  .L115:
  mov rdi, r12
  call vuna_Vuna_x46_Target_x46_Native_x46_Range_x46_magOf
  mov qword ptr [rbp-80], rax
  mov rdi, [rbp-48]
  call vuna_Vuna_x46_Target_x46_Native_x46_Range_x46_magOf
  mov qword ptr [rbp-88], rax
  mov rdi, [rbp-80]
  mov rsi, rax
  call vuna_Vuna_x46_Target_x46_Native_x46_Range_x46_maxInt2
  mov qword ptr [rbp-96], rax
  mov r11, rbx
  mov rdi, rax
  mov rsi, r11
  call rt_div
  mov qword ptr [rbp-112], rax
  mov qword ptr [rbp-120], rax
  mov rdi, [rip + rt_caf_Vuna_x46_Target_x46_Native_x46_Abi_x46_nativeMaxInt]
  mov rsi, 1
  call rt_sub
  mov qword ptr [rbp-128], rax
  mov rdi, [rbp-120]
  mov rsi, rax
  call rt_ge_int
  test rax, rax
  je .L117
  mov rax, [rip + rt_caf_Vuna_x46_Target_x46_Native_x46_Range_x46_fullRange]
  jmp .L118
  .L117:
  mov rax, 0
  mov r11, [rbp-112]
  add r11, 1
  sub rax, r11
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-136], rax
  mov rax, [rbp-112]
  add rax, 1
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-144], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-152], rax
  mov rax, [rbp-136]
  mov rdx, [rbp-152]
  mov qword ptr [rdx], rax
  mov rax, [rbp-144]
  mov rdx, [rbp-152]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  .L118:
  .L116:
  .L114:
  mov rsp, rbp
  pop rbp
  pop r12
  pop rbx
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Range_x46_rangeOfRt
vuna_Vuna_x46_Target_x46_Native_x46_Range_x46_rangeOfRt:
  push rbp
  mov rbp, rsp
  sub rsp, 1040
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-1040], 0
  mov qword ptr [rbp-1000], 0
  mov qword ptr [rbp-992], 0
  mov qword ptr [rbp-960], 0
  mov qword ptr [rbp-880], 0
  mov qword ptr [rbp-872], 0
  mov qword ptr [rbp-840], 0
  mov qword ptr [rbp-776], 0
  mov qword ptr [rbp-768], 0
  mov qword ptr [rbp-704], 0
  mov qword ptr [rbp-696], 0
  mov qword ptr [rbp-616], 0
  mov qword ptr [rbp-552], 0
  mov qword ptr [rbp-544], 0
  mov qword ptr [rbp-480], 0
  mov qword ptr [rbp-416], 0
  mov qword ptr [rbp-344], 0
  mov qword ptr [rbp-336], 0
  mov qword ptr [rbp-304], 0
  mov qword ptr [rbp-232], 0
  mov qword ptr [rbp-224], 0
  mov qword ptr [rbp-192], 0
  mov qword ptr [rbp-120], 0
  mov qword ptr [rbp-112], 0
  mov qword ptr [rbp-80], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  .L119:
  mov rax, [rbp-24]
  mov qword ptr [rbp-40], rax
  lea rax, [rip + .Llit_0]
  mov qword ptr [rbp-48], rax
  mov rdi, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rsi, rax
  mov qword ptr [rbp-48], 0
  call rt_str_eq
  test rax, rax
  je .L120
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-56], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-64], rax
  cmp qword ptr [rbp-64], 1
  jne .L122
  mov rdx, [rbp-56]
  mov rax, [rdx+8]
  mov qword ptr [rbp-72], rax
  mov rdx, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-88], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-96], rax
  cmp qword ptr [rbp-96], 1
  jne .L124
  mov rdx, [rbp-88]
  mov rax, [rdx+8]
  mov qword ptr [rbp-104], rax
  mov rdx, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov rdx, [rdx+16]
  mov rax, [rdx]
  mov qword ptr [rbp-128], rax
  cmp qword ptr [rbp-128], 0
  jne .L126
  mov rdi, [rbp-16]
  mov rsi, [rbp-72]
  mov qword ptr [rbp-72], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Range_x46_rangeOf
  mov qword ptr [rbp-136], rax
  mov rdi, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov rsi, [rbp-104]
  mov qword ptr [rbp-104], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Range_x46_rangeOf
  mov qword ptr [rbp-144], rax
  mov rdi, [rbp-136]
  mov qword ptr [rbp-136], 0
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Target_x46_Native_x46_Range_x46_addRanges
  .L126:
  mov rax, [rip + rt_caf_Vuna_x46_Target_x46_Native_x46_Range_x46_fullRange]
  .L127:
  jmp .L125
  .L124:
  mov rax, [rip + rt_caf_Vuna_x46_Target_x46_Native_x46_Range_x46_fullRange]
  .L125:
  jmp .L123
  .L122:
  mov rax, [rip + rt_caf_Vuna_x46_Target_x46_Native_x46_Range_x46_fullRange]
  .L123:
  jmp .L121
  .L120:
  mov rax, [rbp-24]
  mov qword ptr [rbp-152], rax
  lea rax, [rip + .Llit_1]
  mov qword ptr [rbp-160], rax
  mov rdi, [rbp-152]
  mov qword ptr [rbp-152], 0
  mov rsi, rax
  mov qword ptr [rbp-160], 0
  call rt_str_eq
  test rax, rax
  je .L128
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-168], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-176], rax
  cmp qword ptr [rbp-176], 1
  jne .L130
  mov rdx, [rbp-168]
  mov rax, [rdx+8]
  mov qword ptr [rbp-184], rax
  mov rdx, [rbp-168]
  mov qword ptr [rbp-168], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-200], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-208], rax
  cmp qword ptr [rbp-208], 1
  jne .L132
  mov rdx, [rbp-200]
  mov rax, [rdx+8]
  mov qword ptr [rbp-216], rax
  mov rdx, [rbp-200]
  mov qword ptr [rbp-200], 0
  mov rdx, [rdx+16]
  mov rax, [rdx]
  mov qword ptr [rbp-240], rax
  cmp qword ptr [rbp-240], 0
  jne .L134
  mov rdi, [rbp-16]
  mov rsi, [rbp-184]
  mov qword ptr [rbp-184], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Range_x46_rangeOf
  mov qword ptr [rbp-248], rax
  mov rdi, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov rsi, [rbp-216]
  mov qword ptr [rbp-216], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Range_x46_rangeOf
  mov qword ptr [rbp-256], rax
  mov rdi, [rbp-248]
  mov qword ptr [rbp-248], 0
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Target_x46_Native_x46_Range_x46_subRanges
  .L134:
  mov rax, [rip + rt_caf_Vuna_x46_Target_x46_Native_x46_Range_x46_fullRange]
  .L135:
  jmp .L133
  .L132:
  mov rax, [rip + rt_caf_Vuna_x46_Target_x46_Native_x46_Range_x46_fullRange]
  .L133:
  jmp .L131
  .L130:
  mov rax, [rip + rt_caf_Vuna_x46_Target_x46_Native_x46_Range_x46_fullRange]
  .L131:
  jmp .L129
  .L128:
  mov rax, [rbp-24]
  mov qword ptr [rbp-264], rax
  lea rax, [rip + .Llit_2]
  mov qword ptr [rbp-272], rax
  mov rdi, [rbp-264]
  mov qword ptr [rbp-264], 0
  mov rsi, rax
  mov qword ptr [rbp-272], 0
  call rt_str_eq
  test rax, rax
  je .L136
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-280], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-288], rax
  cmp qword ptr [rbp-288], 1
  jne .L138
  mov rdx, [rbp-280]
  mov rax, [rdx+8]
  mov qword ptr [rbp-296], rax
  mov rdx, [rbp-280]
  mov qword ptr [rbp-280], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-312], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-320], rax
  cmp qword ptr [rbp-320], 1
  jne .L140
  mov rdx, [rbp-312]
  mov rax, [rdx+8]
  mov qword ptr [rbp-328], rax
  mov rdx, [rbp-312]
  mov qword ptr [rbp-312], 0
  mov rdx, [rdx+16]
  mov rax, [rdx]
  mov qword ptr [rbp-352], rax
  cmp qword ptr [rbp-352], 0
  jne .L142
  mov rdi, [rbp-16]
  mov rsi, [rbp-296]
  mov qword ptr [rbp-296], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Range_x46_rangeOf
  mov qword ptr [rbp-360], rax
  mov rdi, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov rsi, [rbp-328]
  mov qword ptr [rbp-328], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Range_x46_rangeOf
  mov qword ptr [rbp-368], rax
  mov rdi, [rbp-360]
  mov qword ptr [rbp-360], 0
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Target_x46_Native_x46_Range_x46_mulRanges
  .L142:
  mov rax, [rip + rt_caf_Vuna_x46_Target_x46_Native_x46_Range_x46_fullRange]
  .L143:
  jmp .L141
  .L140:
  mov rax, [rip + rt_caf_Vuna_x46_Target_x46_Native_x46_Range_x46_fullRange]
  .L141:
  jmp .L139
  .L138:
  mov rax, [rip + rt_caf_Vuna_x46_Target_x46_Native_x46_Range_x46_fullRange]
  .L139:
  jmp .L137
  .L136:
  mov rax, [rbp-24]
  mov qword ptr [rbp-376], rax
  lea rax, [rip + .Llit_3]
  mov qword ptr [rbp-384], rax
  mov rdi, [rbp-376]
  mov qword ptr [rbp-376], 0
  mov rsi, rax
  mov qword ptr [rbp-384], 0
  call rt_str_eq
  test rax, rax
  je .L144
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-392], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-400], rax
  cmp qword ptr [rbp-400], 1
  jne .L146
  mov rdx, [rbp-392]
  mov rax, [rdx+8]
  mov qword ptr [rbp-408], rax
  mov rdx, [rbp-392]
  mov qword ptr [rbp-392], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-424], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-432], rax
  cmp qword ptr [rbp-432], 1
  jne .L148
  mov rdx, [rbp-424]
  mov rax, [rdx+8]
  mov qword ptr [rbp-440], rax
  mov rdx, [rbp-424]
  mov qword ptr [rbp-424], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-448], rax
  mov rax, [rbp-440]
  mov qword ptr [rbp-440], 0
  mov qword ptr [rbp-456], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-464], rax
  cmp qword ptr [rbp-464], 8
  jne .L150
  mov rdx, [rbp-456]
  mov qword ptr [rbp-456], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-472], rax
  mov rax, [rbp-448]
  mov qword ptr [rbp-448], 0
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-488], rax
  cmp qword ptr [rbp-488], 0
  jne .L152
  mov rdi, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov rsi, [rbp-408]
  mov qword ptr [rbp-408], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Range_x46_rangeOf
  mov qword ptr [rbp-496], rax
  mov rax, [rbp-472]
  mov qword ptr [rbp-504], rax
  mov rdi, [rbp-496]
  mov qword ptr [rbp-496], 0
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Target_x46_Native_x46_Range_x46_divRange
  .L152:
  mov rax, [rip + rt_caf_Vuna_x46_Target_x46_Native_x46_Range_x46_fullRange]
  .L153:
  jmp .L151
  .L150:
  mov rax, [rip + rt_caf_Vuna_x46_Target_x46_Native_x46_Range_x46_fullRange]
  .L151:
  jmp .L149
  .L148:
  mov rax, [rip + rt_caf_Vuna_x46_Target_x46_Native_x46_Range_x46_fullRange]
  .L149:
  jmp .L147
  .L146:
  mov rax, [rip + rt_caf_Vuna_x46_Target_x46_Native_x46_Range_x46_fullRange]
  .L147:
  jmp .L145
  .L144:
  mov rax, [rbp-24]
  mov qword ptr [rbp-512], rax
  lea rax, [rip + .Llit_4]
  mov qword ptr [rbp-520], rax
  mov rdi, [rbp-512]
  mov qword ptr [rbp-512], 0
  mov rsi, rax
  mov qword ptr [rbp-520], 0
  call rt_str_eq
  test rax, rax
  je .L154
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-528], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-536], rax
  cmp qword ptr [rbp-536], 1
  jne .L156
  mov rdx, [rbp-528]
  mov rax, [rdx+8]
  mov rdx, [rbp-528]
  mov qword ptr [rbp-528], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-560], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-568], rax
  cmp qword ptr [rbp-568], 1
  jne .L158
  mov rdx, [rbp-560]
  mov rax, [rdx+8]
  mov qword ptr [rbp-576], rax
  mov rdx, [rbp-560]
  mov qword ptr [rbp-560], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-584], rax
  mov rax, [rbp-576]
  mov qword ptr [rbp-576], 0
  mov qword ptr [rbp-592], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-600], rax
  cmp qword ptr [rbp-600], 8
  jne .L160
  mov rdx, [rbp-592]
  mov qword ptr [rbp-592], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-608], rax
  mov rax, [rbp-584]
  mov qword ptr [rbp-584], 0
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-624], rax
  cmp qword ptr [rbp-624], 0
  jne .L162
  mov rax, [rbp-608]
  test rax, rax
  jl .L164
  mov rax, 0
  mov qword ptr [rbp-632], rax
  mov rdi, [rbp-608]
  mov rsi, [rip + rt_caf_Vuna_x46_Target_x46_Native_x46_Abi_x46_nativeMaxInt]
  call vuna_Vuna_x46_Target_x46_Native_x46_Range_x46_minInt2
  mov qword ptr [rbp-640], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-648], rax
  mov rax, [rbp-632]
  mov rdx, [rbp-648]
  mov qword ptr [rdx], rax
  mov rax, [rbp-640]
  mov qword ptr [rbp-640], 0
  mov rdx, [rbp-648]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-648], 0
  jmp .L165
  .L164:
  mov rax, [rip + rt_caf_Vuna_x46_Target_x46_Native_x46_Range_x46_fullRange]
  .L165:
  jmp .L163
  .L162:
  mov rax, [rip + rt_caf_Vuna_x46_Target_x46_Native_x46_Range_x46_fullRange]
  .L163:
  jmp .L161
  .L160:
  mov rax, [rip + rt_caf_Vuna_x46_Target_x46_Native_x46_Range_x46_fullRange]
  .L161:
  jmp .L159
  .L158:
  mov rax, [rip + rt_caf_Vuna_x46_Target_x46_Native_x46_Range_x46_fullRange]
  .L159:
  jmp .L157
  .L156:
  mov rax, [rip + rt_caf_Vuna_x46_Target_x46_Native_x46_Range_x46_fullRange]
  .L157:
  jmp .L155
  .L154:
  mov rax, [rbp-24]
  mov qword ptr [rbp-656], rax
  lea rax, [rip + .Llit_5]
  mov qword ptr [rbp-664], rax
  mov rdi, [rbp-656]
  mov qword ptr [rbp-656], 0
  mov rsi, rax
  mov qword ptr [rbp-664], 0
  call rt_str_eq
  test rax, rax
  je .L166
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-672], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-680], rax
  cmp qword ptr [rbp-680], 1
  jne .L168
  mov rdx, [rbp-672]
  mov rax, [rdx+8]
  mov qword ptr [rbp-688], rax
  mov rdx, [rbp-672]
  mov qword ptr [rbp-672], 0
  mov rdx, [rdx+16]
  mov rax, [rdx]
  mov qword ptr [rbp-712], rax
  cmp qword ptr [rbp-712], 0
  jne .L170
  mov rdi, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov rsi, [rbp-688]
  mov qword ptr [rbp-688], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Range_x46_rangeOf
  mov qword ptr [rbp-720], rax
  mov rdi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Target_x46_Native_x46_Range_x46_clampNonNeg
  .L170:
  mov rax, [rip + rt_caf_Vuna_x46_Target_x46_Native_x46_Range_x46_fullRange]
  .L171:
  jmp .L169
  .L168:
  mov rax, [rip + rt_caf_Vuna_x46_Target_x46_Native_x46_Range_x46_fullRange]
  .L169:
  jmp .L167
  .L166:
  mov rax, [rbp-24]
  mov qword ptr [rbp-728], rax
  lea rax, [rip + .Llit_6]
  mov qword ptr [rbp-736], rax
  mov rdi, [rbp-728]
  mov qword ptr [rbp-728], 0
  mov rsi, rax
  mov qword ptr [rbp-736], 0
  call rt_str_eq
  test rax, rax
  je .L172
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-744], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-752], rax
  cmp qword ptr [rbp-752], 1
  jne .L174
  mov rdx, [rbp-744]
  mov rax, [rdx+8]
  mov qword ptr [rbp-760], rax
  mov rdx, [rbp-744]
  mov qword ptr [rbp-744], 0
  mov rdx, [rdx+16]
  mov rax, [rdx]
  mov qword ptr [rbp-784], rax
  cmp qword ptr [rbp-784], 0
  jne .L176
  mov rdi, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov rsi, [rbp-760]
  mov qword ptr [rbp-760], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Range_x46_rangeOf
  mov qword ptr [rbp-792], rax
  mov rdi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Target_x46_Native_x46_Range_x46_clampNonNeg
  .L176:
  mov rax, [rip + rt_caf_Vuna_x46_Target_x46_Native_x46_Range_x46_fullRange]
  .L177:
  jmp .L175
  .L174:
  mov rax, [rip + rt_caf_Vuna_x46_Target_x46_Native_x46_Range_x46_fullRange]
  .L175:
  jmp .L173
  .L172:
  mov rax, [rbp-24]
  mov qword ptr [rbp-800], rax
  lea rax, [rip + .Llit_7]
  mov qword ptr [rbp-808], rax
  mov rdi, [rbp-800]
  mov qword ptr [rbp-800], 0
  mov rsi, rax
  mov qword ptr [rbp-808], 0
  call rt_str_eq
  test rax, rax
  je .L178
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-816], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-824], rax
  cmp qword ptr [rbp-824], 1
  jne .L180
  mov rdx, [rbp-816]
  mov rax, [rdx+8]
  mov qword ptr [rbp-832], rax
  mov rdx, [rbp-816]
  mov qword ptr [rbp-816], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-848], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-856], rax
  cmp qword ptr [rbp-856], 1
  jne .L182
  mov rdx, [rbp-848]
  mov rax, [rdx+8]
  mov qword ptr [rbp-864], rax
  mov rdx, [rbp-848]
  mov qword ptr [rbp-848], 0
  mov rdx, [rdx+16]
  mov rax, [rdx]
  mov qword ptr [rbp-888], rax
  cmp qword ptr [rbp-888], 0
  jne .L184
  mov rdi, [rbp-16]
  mov rsi, [rbp-832]
  mov qword ptr [rbp-832], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Range_x46_rangeOf
  mov qword ptr [rbp-896], rax
  mov rdi, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov rsi, [rbp-864]
  mov qword ptr [rbp-864], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Range_x46_rangeOf
  mov qword ptr [rbp-904], rax
  mov rdi, [rbp-896]
  mov qword ptr [rbp-896], 0
  mov rsi, rax
  mov qword ptr [rbp-904], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Range_x46_addRanges
  mov qword ptr [rbp-912], rax
  mov rdi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Target_x46_Native_x46_Range_x46_clampNonNeg
  .L184:
  mov rax, [rip + rt_caf_Vuna_x46_Target_x46_Native_x46_Range_x46_fullRange]
  .L185:
  jmp .L183
  .L182:
  mov rax, [rip + rt_caf_Vuna_x46_Target_x46_Native_x46_Range_x46_fullRange]
  .L183:
  jmp .L181
  .L180:
  mov rax, [rip + rt_caf_Vuna_x46_Target_x46_Native_x46_Range_x46_fullRange]
  .L181:
  jmp .L179
  .L178:
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-920], rax
  lea rax, [rip + .Llit_8]
  mov qword ptr [rbp-928], rax
  mov rdi, [rbp-920]
  mov qword ptr [rbp-920], 0
  mov rsi, rax
  mov qword ptr [rbp-928], 0
  call rt_str_eq
  test rax, rax
  je .L186
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-936], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-944], rax
  cmp qword ptr [rbp-944], 1
  jne .L188
  mov rdx, [rbp-936]
  mov rax, [rdx+8]
  mov qword ptr [rbp-952], rax
  mov rdx, [rbp-936]
  mov qword ptr [rbp-936], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-968], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-976], rax
  cmp qword ptr [rbp-976], 1
  jne .L190
  mov rdx, [rbp-968]
  mov rax, [rdx+8]
  mov qword ptr [rbp-984], rax
  mov rdx, [rbp-968]
  mov qword ptr [rbp-968], 0
  mov rdx, [rdx+16]
  mov rax, [rdx]
  mov qword ptr [rbp-1008], rax
  cmp qword ptr [rbp-1008], 0
  jne .L192
  mov rdi, [rbp-16]
  mov rsi, [rbp-952]
  mov qword ptr [rbp-952], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Range_x46_rangeOf
  mov qword ptr [rbp-1016], rax
  mov rdi, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov rsi, [rbp-984]
  mov qword ptr [rbp-984], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Range_x46_rangeOf
  mov qword ptr [rbp-1024], rax
  mov rdi, [rbp-1016]
  mov qword ptr [rbp-1016], 0
  mov rsi, rax
  mov qword ptr [rbp-1024], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Range_x46_subRanges
  mov qword ptr [rbp-1032], rax
  mov rdi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Target_x46_Native_x46_Range_x46_clampNonNeg
  .L192:
  mov rax, [rip + rt_caf_Vuna_x46_Target_x46_Native_x46_Range_x46_fullRange]
  .L193:
  jmp .L191
  .L190:
  mov rax, [rip + rt_caf_Vuna_x46_Target_x46_Native_x46_Range_x46_fullRange]
  .L191:
  jmp .L189
  .L188:
  mov rax, [rip + rt_caf_Vuna_x46_Target_x46_Native_x46_Range_x46_fullRange]
  .L189:
  jmp .L187
  .L186:
  mov rax, [rip + rt_caf_Vuna_x46_Target_x46_Native_x46_Range_x46_fullRange]
  .L187:
  .L179:
  .L173:
  .L167:
  .L155:
  .L145:
  .L137:
  .L129:
  .L121:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Range_x46_rangeOf
vuna_Vuna_x46_Target_x46_Native_x46_Range_x46_rangeOf:
  push rbp
  mov rbp, rsp
  sub rsp, 176
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-120], 0
  mov qword ptr [rbp-104], 0
  mov qword ptr [rbp-96], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L194:
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 6
  jne .L195
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-48], rax
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-56], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-64], rax
  mov rdi, [rbp-48]
  mov qword ptr [rbp-48], 0
  call vuna_Vuna_x46_Ir_x46_Sym_x46_irRtSymText
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-80], rax
  mov rdi, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov rsi, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov rdx, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Target_x46_Native_x46_Range_x46_rangeOfRt
  .L195:
  cmp qword ptr [rbp-40], 15
  jne .L197
  .L195x:
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-88], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], rax
  mov rax, [rbp-88]
  mov qword ptr [rbp-24], rax
  jmp .L194
  .L197:
  cmp qword ptr [rbp-40], 7
  jne .L199
  .L197x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov rdx, [rbp-32]
  mov rax, [rdx+16]
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+24]
  mov qword ptr [rbp-112], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], rax
  mov rax, [rbp-112]
  mov qword ptr [rbp-24], rax
  jmp .L194
  .L199:
  cmp qword ptr [rbp-40], 0
  jne .L201
  .L199x:
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-128], rax
  mov rdx, rax
  mov qword ptr [rbp-128], 0
  mov rax, [rdx]
  mov qword ptr [rbp-136], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-144], rax
  mov rdi, [rbp-136]
  mov qword ptr [rbp-136], 0
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Target_x46_Native_x46_Range_x46_lookupRange
  .L201:
  cmp qword ptr [rbp-40], 8
  jne .L203
  .L201x:
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-152], rax
  mov qword ptr [rbp-160], rax
  mov rax, [rbp-152]
  mov qword ptr [rbp-168], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-176], rax
  mov rax, [rbp-160]
  mov rdx, [rbp-176]
  mov qword ptr [rdx], rax
  mov rax, [rbp-168]
  mov rdx, [rbp-176]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-176], 0
  jmp .L204
  .L203:
  mov rax, [rip + rt_caf_Vuna_x46_Target_x46_Native_x46_Range_x46_fullRange]
  .L204:
  .L202:
  .L200:
  .L198:
  .L196:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Range_x46_flipCmp
vuna_Vuna_x46_Target_x46_Native_x46_Range_x46_flipCmp:
  push rbp
  mov rbp, rsp
  sub rsp, 208
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L205:
  mov rax, [rbp-16]
  mov qword ptr [rbp-24], rax
  lea rax, [rip + .Llit_9]
  mov qword ptr [rbp-32], rax
  mov rdi, [rbp-24]
  mov rsi, rax
  call rt_str_eq
  test rax, rax
  je .L206
  lea rax, [rip + .Llit_10]
  mov qword ptr [rbp-40], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-48], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-40]
  mov rdx, [rbp-48]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L207
  .L206:
  mov rax, [rbp-16]
  mov qword ptr [rbp-56], rax
  lea rax, [rip + .Llit_10]
  mov qword ptr [rbp-64], rax
  mov rdi, [rbp-56]
  mov rsi, rax
  call rt_str_eq
  test rax, rax
  je .L208
  lea rax, [rip + .Llit_9]
  mov qword ptr [rbp-72], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-80], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-72]
  mov rdx, [rbp-80]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L209
  .L208:
  mov rax, [rbp-16]
  mov qword ptr [rbp-88], rax
  lea rax, [rip + .Llit_11]
  mov qword ptr [rbp-96], rax
  mov rdi, [rbp-88]
  mov rsi, rax
  call rt_str_eq
  test rax, rax
  je .L210
  lea rax, [rip + .Llit_12]
  mov qword ptr [rbp-104], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-112], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-104]
  mov rdx, [rbp-112]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L211
  .L210:
  mov rax, [rbp-16]
  mov qword ptr [rbp-120], rax
  lea rax, [rip + .Llit_12]
  mov qword ptr [rbp-128], rax
  mov rdi, [rbp-120]
  mov rsi, rax
  call rt_str_eq
  test rax, rax
  je .L212
  lea rax, [rip + .Llit_11]
  mov qword ptr [rbp-136], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-144], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-136]
  mov rdx, [rbp-144]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L213
  .L212:
  mov rax, [rbp-16]
  mov qword ptr [rbp-152], rax
  lea rax, [rip + .Llit_13]
  mov qword ptr [rbp-160], rax
  mov rdi, [rbp-152]
  mov rsi, rax
  call rt_str_eq
  test rax, rax
  je .L214
  lea rax, [rip + .Llit_13]
  mov qword ptr [rbp-168], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-176], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-168]
  mov rdx, [rbp-176]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L215
  .L214:
  mov rax, [rbp-16]
  mov qword ptr [rbp-184], rax
  lea rax, [rip + .Llit_14]
  mov qword ptr [rbp-192], rax
  mov rdi, [rbp-184]
  mov rsi, rax
  call rt_str_eq
  test rax, rax
  je .L216
  lea rax, [rip + .Llit_14]
  mov qword ptr [rbp-200], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-208], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-200]
  mov rdx, [rbp-208]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L217
  .L216:
  lea rax, [rip + rt_zero_ctor]
  .L217:
  .L215:
  .L213:
  .L211:
  .L209:
  .L207:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Range_x46_cmpShape
vuna_Vuna_x46_Target_x46_Native_x46_Range_x46_cmpShape:
  push rbp
  mov rbp, rsp
  sub rsp, 256
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  .L218:
  mov rax, [rbp-24]
  mov qword ptr [rbp-40], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-48], rax
  cmp qword ptr [rbp-48], 8
  jne .L219
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov qword ptr [rbp-56], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-64], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-72], rax
  cmp qword ptr [rbp-72], 0
  jne .L221
  mov rdx, [rbp-64]
  mov rax, [rdx+8]
  mov qword ptr [rbp-80], rax
  mov rdi, [rbp-16]
  call vuna_Vuna_x46_Target_x46_Native_x46_Range_x46_flipCmp
  mov qword ptr [rbp-88], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-96], rax
  cmp qword ptr [rbp-96], 1
  jne .L223
  mov rdx, [rbp-88]
  mov rax, [rdx+8]
  mov qword ptr [rbp-112], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-120], rax
  mov rax, [rbp-80]
  mov qword ptr [rbp-128], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-136], rax
  call rt_alloc32
  mov qword ptr [rbp-144], rax
  mov rax, [rbp-112]
  mov rdx, [rbp-144]
  mov qword ptr [rdx], rax
  mov rax, [rbp-120]
  mov rdx, [rbp-144]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-136]
  mov rdx, [rbp-144]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-152], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-160], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-152]
  mov rdx, [rbp-160]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L224
  .L223:
  cmp qword ptr [rbp-96], 0
  jne .L225
  .L223x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L226
  .L225:
  call rt_trap_impossible
  .L226:
  .L224:
  jmp .L222
  .L221:
  lea rax, [rip + rt_zero_ctor]
  .L222:
  jmp .L220
  .L219:
  cmp qword ptr [rbp-48], 0
  jne .L227
  .L219x:
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov qword ptr [rbp-168], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-176], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-184], rax
  cmp qword ptr [rbp-184], 8
  jne .L229
  mov rdx, [rbp-176]
  mov rax, [rdx+8]
  mov qword ptr [rbp-192], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-200], rax
  mov rax, [rbp-192]
  mov qword ptr [rbp-208], rax
  mov rax, [rbp-168]
  mov qword ptr [rbp-216], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-224], rax
  call rt_alloc32
  mov qword ptr [rbp-232], rax
  mov rax, [rbp-200]
  mov rdx, [rbp-232]
  mov qword ptr [rdx], rax
  mov rax, [rbp-208]
  mov rdx, [rbp-232]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-224]
  mov rdx, [rbp-232]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-240], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-248], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-240]
  mov rdx, [rbp-248]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L230
  .L229:
  lea rax, [rip + rt_zero_ctor]
  .L230:
  jmp .L228
  .L227:
  lea rax, [rip + rt_zero_ctor]
  .L228:
  .L220:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Range_x46_thenRange
vuna_Vuna_x46_Target_x46_Native_x46_Range_x46_thenRange:
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 304
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov rbx, rsi
  .L231:
  mov rax, [rbp-16]
  mov qword ptr [rbp-32], rax
  lea rax, [rip + .Llit_9]
  mov qword ptr [rbp-40], rax
  mov rdi, [rbp-32]
  mov rsi, rax
  call rt_str_eq
  test rax, rax
  je .L232
  mov rdi, rbx
  mov rsi, [rip + rt_caf_Vuna_x46_Target_x46_Native_x46_Abi_x46_nativeMinInt]
  call rt_eq_int
  test rax, rax
  je .L234
  lea rax, [rip + rt_zero_ctor]
  jmp .L235
  .L234:
  mov rax, [rip + rt_caf_Vuna_x46_Target_x46_Native_x46_Abi_x46_nativeMinInt]
  mov qword ptr [rbp-48], rax
  mov rax, rbx
  sub rax, 1
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-56], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-64], rax
  mov rax, [rbp-48]
  mov rdx, [rbp-64]
  mov qword ptr [rdx], rax
  mov rax, [rbp-56]
  mov rdx, [rbp-64]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-72], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-80], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-72]
  mov rdx, [rbp-80]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  .L235:
  jmp .L233
  .L232:
  mov rax, [rbp-16]
  mov qword ptr [rbp-88], rax
  lea rax, [rip + .Llit_11]
  mov qword ptr [rbp-96], rax
  mov rdi, [rbp-88]
  mov rsi, rax
  call rt_str_eq
  test rax, rax
  je .L236
  mov rax, [rip + rt_caf_Vuna_x46_Target_x46_Native_x46_Abi_x46_nativeMinInt]
  mov qword ptr [rbp-104], rax
  mov qword ptr [rbp-112], rbx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-120], rax
  mov rax, [rbp-104]
  mov rdx, [rbp-120]
  mov qword ptr [rdx], rax
  mov rax, rbx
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
  jmp .L237
  .L236:
  mov rax, [rbp-16]
  mov qword ptr [rbp-144], rax
  lea rax, [rip + .Llit_10]
  mov qword ptr [rbp-152], rax
  mov rdi, [rbp-144]
  mov rsi, rax
  call rt_str_eq
  test rax, rax
  je .L238
  mov rdi, rbx
  mov rsi, [rip + rt_caf_Vuna_x46_Target_x46_Native_x46_Abi_x46_nativeMaxInt]
  call rt_eq_int
  test rax, rax
  je .L240
  lea rax, [rip + rt_zero_ctor]
  jmp .L241
  .L240:
  mov rax, rbx
  add rax, 1
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-160], rax
  mov rax, [rip + rt_caf_Vuna_x46_Target_x46_Native_x46_Abi_x46_nativeMaxInt]
  mov qword ptr [rbp-168], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-176], rax
  mov rax, [rbp-160]
  mov rdx, [rbp-176]
  mov qword ptr [rdx], rax
  mov rax, [rbp-168]
  mov rdx, [rbp-176]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-184], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-192], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-184]
  mov rdx, [rbp-192]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  .L241:
  jmp .L239
  .L238:
  mov rax, [rbp-16]
  mov qword ptr [rbp-200], rax
  lea rax, [rip + .Llit_12]
  mov qword ptr [rbp-208], rax
  mov rdi, [rbp-200]
  mov rsi, rax
  call rt_str_eq
  test rax, rax
  je .L242
  mov qword ptr [rbp-216], rbx
  mov rax, [rip + rt_caf_Vuna_x46_Target_x46_Native_x46_Abi_x46_nativeMaxInt]
  mov qword ptr [rbp-224], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-232], rax
  mov rax, rbx
  mov rdx, [rbp-232]
  mov qword ptr [rdx], rax
  mov rax, [rbp-224]
  mov rdx, [rbp-232]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-240], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-248], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-240]
  mov rdx, [rbp-248]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L243
  .L242:
  mov rax, [rbp-16]
  mov qword ptr [rbp-256], rax
  lea rax, [rip + .Llit_13]
  mov qword ptr [rbp-264], rax
  mov rdi, [rbp-256]
  mov rsi, rax
  call rt_str_eq
  test rax, rax
  je .L244
  mov qword ptr [rbp-272], rbx
  mov qword ptr [rbp-280], rbx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-288], rax
  mov rax, rbx
  mov rdx, [rbp-288]
  mov qword ptr [rdx], rax
  mov rax, rbx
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
  jmp .L245
  .L244:
  lea rax, [rip + rt_zero_ctor]
  .L245:
  .L243:
  .L239:
  .L237:
  .L233:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Range_x46_elseRange
vuna_Vuna_x46_Target_x46_Native_x46_Range_x46_elseRange:
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 304
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov rbx, rsi
  .L246:
  mov rax, [rbp-16]
  mov qword ptr [rbp-32], rax
  lea rax, [rip + .Llit_9]
  mov qword ptr [rbp-40], rax
  mov rdi, [rbp-32]
  mov rsi, rax
  call rt_str_eq
  test rax, rax
  je .L247
  mov qword ptr [rbp-48], rbx
  mov rax, [rip + rt_caf_Vuna_x46_Target_x46_Native_x46_Abi_x46_nativeMaxInt]
  mov qword ptr [rbp-56], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-64], rax
  mov rax, rbx
  mov rdx, [rbp-64]
  mov qword ptr [rdx], rax
  mov rax, [rbp-56]
  mov rdx, [rbp-64]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-72], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-80], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-72]
  mov rdx, [rbp-80]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L248
  .L247:
  mov rax, [rbp-16]
  mov qword ptr [rbp-88], rax
  lea rax, [rip + .Llit_11]
  mov qword ptr [rbp-96], rax
  mov rdi, [rbp-88]
  mov rsi, rax
  call rt_str_eq
  test rax, rax
  je .L249
  mov rdi, rbx
  mov rsi, [rip + rt_caf_Vuna_x46_Target_x46_Native_x46_Abi_x46_nativeMaxInt]
  call rt_eq_int
  test rax, rax
  je .L251
  lea rax, [rip + rt_zero_ctor]
  jmp .L252
  .L251:
  mov rax, rbx
  add rax, 1
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-104], rax
  mov rax, [rip + rt_caf_Vuna_x46_Target_x46_Native_x46_Abi_x46_nativeMaxInt]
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
  .L252:
  jmp .L250
  .L249:
  mov rax, [rbp-16]
  mov qword ptr [rbp-144], rax
  lea rax, [rip + .Llit_10]
  mov qword ptr [rbp-152], rax
  mov rdi, [rbp-144]
  mov rsi, rax
  call rt_str_eq
  test rax, rax
  je .L253
  mov rax, [rip + rt_caf_Vuna_x46_Target_x46_Native_x46_Abi_x46_nativeMinInt]
  mov qword ptr [rbp-160], rax
  mov qword ptr [rbp-168], rbx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-176], rax
  mov rax, [rbp-160]
  mov rdx, [rbp-176]
  mov qword ptr [rdx], rax
  mov rax, rbx
  mov rdx, [rbp-176]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-184], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-192], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-184]
  mov rdx, [rbp-192]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L254
  .L253:
  mov rax, [rbp-16]
  mov qword ptr [rbp-200], rax
  lea rax, [rip + .Llit_12]
  mov qword ptr [rbp-208], rax
  mov rdi, [rbp-200]
  mov rsi, rax
  call rt_str_eq
  test rax, rax
  je .L255
  mov rdi, rbx
  mov rsi, [rip + rt_caf_Vuna_x46_Target_x46_Native_x46_Abi_x46_nativeMinInt]
  call rt_eq_int
  test rax, rax
  je .L257
  lea rax, [rip + rt_zero_ctor]
  jmp .L258
  .L257:
  mov rax, [rip + rt_caf_Vuna_x46_Target_x46_Native_x46_Abi_x46_nativeMinInt]
  mov qword ptr [rbp-216], rax
  mov rax, rbx
  sub rax, 1
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-224], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-232], rax
  mov rax, [rbp-216]
  mov rdx, [rbp-232]
  mov qword ptr [rdx], rax
  mov rax, [rbp-224]
  mov rdx, [rbp-232]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-240], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-248], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-240]
  mov rdx, [rbp-248]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  .L258:
  jmp .L256
  .L255:
  mov rax, [rbp-16]
  mov qword ptr [rbp-256], rax
  lea rax, [rip + .Llit_14]
  mov qword ptr [rbp-264], rax
  mov rdi, [rbp-256]
  mov rsi, rax
  call rt_str_eq
  test rax, rax
  je .L259
  mov qword ptr [rbp-272], rbx
  mov qword ptr [rbp-280], rbx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-288], rax
  mov rax, rbx
  mov rdx, [rbp-288]
  mov qword ptr [rdx], rax
  mov rax, rbx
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
  jmp .L260
  .L259:
  lea rax, [rip + rt_zero_ctor]
  .L260:
  .L256:
  .L254:
  .L250:
  .L248:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Range_x46_intersectRange
vuna_Vuna_x46_Target_x46_Native_x46_Range_x46_intersectRange:
  push rbp
  mov rbp, rsp
  sub rsp, 128
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L261:
  mov rax, [rbp-16]
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-48], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-56], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-64], rax
  mov rdx, [rbp-56]
  mov rax, [rdx+8]
  mov qword ptr [rbp-72], rax
  mov rdi, [rbp-40]
  mov rsi, [rbp-64]
  call vuna_Vuna_x46_Target_x46_Native_x46_Range_x46_maxInt2
  mov qword ptr [rbp-80], rax
  mov rdi, [rbp-48]
  mov rsi, [rbp-72]
  call vuna_Vuna_x46_Target_x46_Native_x46_Range_x46_minInt2
  mov qword ptr [rbp-88], rax
  mov rax, [rbp-80]
  cmp rax, [rbp-88]
  jg .L262
  mov rax, [rbp-80]
  mov qword ptr [rbp-96], rax
  mov rax, [rbp-88]
  mov qword ptr [rbp-104], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-112], rax
  mov rax, [rbp-96]
  mov rdx, [rbp-112]
  mov qword ptr [rdx], rax
  mov rax, [rbp-104]
  mov rdx, [rbp-112]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-120], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-128], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-120]
  mov rdx, [rbp-128]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L263
  .L262:
  lea rax, [rip + rt_zero_ctor]
  .L263:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Range_x46_narrow
vuna_Vuna_x46_Target_x46_Native_x46_Range_x46_narrow:
  push rbp
  mov rbp, rsp
  sub rsp, 160
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  .L264:
  mov rdi, [rbp-24]
  mov rsi, [rbp-16]
  call vuna_Vuna_x46_Target_x46_Native_x46_Range_x46_lookupRange
  mov qword ptr [rbp-40], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-48], rax
  mov rdi, [rbp-40]
  mov rsi, rax
  call vuna_Vuna_x46_Target_x46_Native_x46_Range_x46_intersectRange
  mov qword ptr [rbp-64], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-72], rax
  cmp qword ptr [rbp-72], 1
  jne .L265
  mov rdx, [rbp-64]
  mov rax, [rdx+8]
  mov qword ptr [rbp-88], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-96], rax
  mov rdx, [rbp-88]
  mov rax, [rdx+8]
  mov qword ptr [rbp-104], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-112], rax
  mov rax, [rbp-96]
  mov qword ptr [rbp-120], rax
  mov rax, [rbp-104]
  mov qword ptr [rbp-128], rax
  call rt_alloc32
  mov qword ptr [rbp-136], rax
  mov rax, [rbp-112]
  mov rdx, [rbp-136]
  mov qword ptr [rdx], rax
  mov rax, [rbp-120]
  mov rdx, [rbp-136]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-128]
  mov rdx, [rbp-136]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-144], rdx
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-152], rax
  call rt_alloc32
  mov qword ptr [rbp-160], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-144]
  mov rdx, [rbp-160]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-152]
  mov rdx, [rbp-160]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  jmp .L266
  .L265:
  cmp qword ptr [rbp-72], 0
  jne .L267
  .L265x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L268
  .L267:
  call rt_trap_impossible
  .L268:
  .L266:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Range_x46_factsThen
vuna_Vuna_x46_Target_x46_Native_x46_Range_x46_factsThen:
  push rbp
  mov rbp, rsp
  sub rsp, 256
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L269:
  mov rax, [rbp-24]
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 6
  jne .L270
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-48], rax
  mov rdx, [rbp-32]
  mov rax, [rdx+16]
  mov qword ptr [rbp-64], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-72], rax
  cmp qword ptr [rbp-72], 1
  jne .L272
  mov rdx, [rbp-64]
  mov rax, [rdx+8]
  mov qword ptr [rbp-80], rax
  mov rdx, [rbp-64]
  mov rax, [rdx+16]
  mov qword ptr [rbp-96], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-104], rax
  cmp qword ptr [rbp-104], 1
  jne .L274
  mov rdx, [rbp-96]
  mov rax, [rdx+8]
  mov qword ptr [rbp-112], rax
  mov rdx, [rbp-96]
  mov rdx, [rdx+16]
  mov rax, [rdx]
  mov qword ptr [rbp-136], rax
  cmp qword ptr [rbp-136], 0
  jne .L276
  mov rdi, [rbp-48]
  call vuna_Vuna_x46_Ir_x46_Sym_x46_irRtSymText
  mov qword ptr [rbp-144], rax
  mov rax, [rbp-80]
  mov qword ptr [rbp-152], rax
  mov rax, [rbp-112]
  mov qword ptr [rbp-160], rax
  mov rdi, [rbp-144]
  mov rsi, [rbp-152]
  mov rdx, rax
  call vuna_Vuna_x46_Target_x46_Native_x46_Range_x46_cmpShape
  mov qword ptr [rbp-176], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-184], rax
  cmp qword ptr [rbp-184], 1
  jne .L278
  mov rdx, [rbp-176]
  mov rax, [rdx+8]
  mov qword ptr [rbp-200], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-208], rax
  mov rdx, [rbp-200]
  mov rax, [rdx+8]
  mov qword ptr [rbp-216], rax
  mov rdx, [rbp-200]
  mov rax, [rdx+16]
  mov qword ptr [rbp-224], rax
  mov rdi, [rbp-208]
  mov rsi, [rbp-216]
  call vuna_Vuna_x46_Target_x46_Native_x46_Range_x46_thenRange
  mov qword ptr [rbp-232], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-240], rax
  cmp qword ptr [rbp-240], 0
  jne .L280
  lea rax, [rip + rt_zero_ctor]
  jmp .L281
  .L280:
  cmp qword ptr [rbp-240], 1
  jne .L282
  .L280x:
  mov rdx, [rbp-232]
  mov rax, [rdx+8]
  mov qword ptr [rbp-248], rax
  mov rdi, [rbp-16]
  mov rsi, [rbp-224]
  mov rdx, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Target_x46_Native_x46_Range_x46_narrow
  .L282:
  call rt_trap_impossible
  .L283:
  .L281:
  jmp .L279
  .L278:
  cmp qword ptr [rbp-184], 0
  jne .L284
  .L278x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L285
  .L284:
  call rt_trap_impossible
  .L285:
  .L279:
  jmp .L277
  .L276:
  lea rax, [rip + rt_zero_ctor]
  .L277:
  jmp .L275
  .L274:
  lea rax, [rip + rt_zero_ctor]
  .L275:
  jmp .L273
  .L272:
  lea rax, [rip + rt_zero_ctor]
  .L273:
  jmp .L271
  .L270:
  lea rax, [rip + rt_zero_ctor]
  .L271:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Range_x46_factsElse
vuna_Vuna_x46_Target_x46_Native_x46_Range_x46_factsElse:
  push rbp
  mov rbp, rsp
  sub rsp, 256
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L286:
  mov rax, [rbp-24]
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 6
  jne .L287
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-48], rax
  mov rdx, [rbp-32]
  mov rax, [rdx+16]
  mov qword ptr [rbp-64], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-72], rax
  cmp qword ptr [rbp-72], 1
  jne .L289
  mov rdx, [rbp-64]
  mov rax, [rdx+8]
  mov qword ptr [rbp-80], rax
  mov rdx, [rbp-64]
  mov rax, [rdx+16]
  mov qword ptr [rbp-96], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-104], rax
  cmp qword ptr [rbp-104], 1
  jne .L291
  mov rdx, [rbp-96]
  mov rax, [rdx+8]
  mov qword ptr [rbp-112], rax
  mov rdx, [rbp-96]
  mov rdx, [rdx+16]
  mov rax, [rdx]
  mov qword ptr [rbp-136], rax
  cmp qword ptr [rbp-136], 0
  jne .L293
  mov rdi, [rbp-48]
  call vuna_Vuna_x46_Ir_x46_Sym_x46_irRtSymText
  mov qword ptr [rbp-144], rax
  mov rax, [rbp-80]
  mov qword ptr [rbp-152], rax
  mov rax, [rbp-112]
  mov qword ptr [rbp-160], rax
  mov rdi, [rbp-144]
  mov rsi, [rbp-152]
  mov rdx, rax
  call vuna_Vuna_x46_Target_x46_Native_x46_Range_x46_cmpShape
  mov qword ptr [rbp-176], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-184], rax
  cmp qword ptr [rbp-184], 1
  jne .L295
  mov rdx, [rbp-176]
  mov rax, [rdx+8]
  mov qword ptr [rbp-200], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-208], rax
  mov rdx, [rbp-200]
  mov rax, [rdx+8]
  mov qword ptr [rbp-216], rax
  mov rdx, [rbp-200]
  mov rax, [rdx+16]
  mov qword ptr [rbp-224], rax
  mov rdi, [rbp-208]
  mov rsi, [rbp-216]
  call vuna_Vuna_x46_Target_x46_Native_x46_Range_x46_elseRange
  mov qword ptr [rbp-232], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-240], rax
  cmp qword ptr [rbp-240], 0
  jne .L297
  lea rax, [rip + rt_zero_ctor]
  jmp .L298
  .L297:
  cmp qword ptr [rbp-240], 1
  jne .L299
  .L297x:
  mov rdx, [rbp-232]
  mov rax, [rdx+8]
  mov qword ptr [rbp-248], rax
  mov rdi, [rbp-16]
  mov rsi, [rbp-224]
  mov rdx, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Target_x46_Native_x46_Range_x46_narrow
  .L299:
  call rt_trap_impossible
  .L300:
  .L298:
  jmp .L296
  .L295:
  cmp qword ptr [rbp-184], 0
  jne .L301
  .L295x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L302
  .L301:
  call rt_trap_impossible
  .L302:
  .L296:
  jmp .L294
  .L293:
  lea rax, [rip + rt_zero_ctor]
  .L294:
  jmp .L292
  .L291:
  lea rax, [rip + rt_zero_ctor]
  .L292:
  jmp .L290
  .L289:
  lea rax, [rip + rt_zero_ctor]
  .L290:
  jmp .L288
  .L287:
  lea rax, [rip + rt_zero_ctor]
  .L288:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Range_x46_scrutBinderId
vuna_Vuna_x46_Target_x46_Native_x46_Range_x46_scrutBinderId:
  push rbp
  mov rbp, rsp
  sub rsp, 96
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-72], 0
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-16], rdi
  .L303:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-32], rax
  cmp qword ptr [rbp-32], 15
  jne .L304
  mov rdx, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-16], rax
  jmp .L303
  .L304:
  cmp qword ptr [rbp-32], 7
  jne .L306
  .L304x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov rdx, [rbp-24]
  mov rax, [rdx+16]
  mov rdx, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rax, [rdx+24]
  mov qword ptr [rbp-16], rax
  jmp .L303
  .L306:
  cmp qword ptr [rbp-32], 0
  jne .L308
  .L306x:
  mov rdx, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-80], rax
  mov rdx, rax
  mov qword ptr [rbp-80], 0
  mov rax, [rdx]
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
  jmp .L309
  .L308:
  lea rax, [rip + rt_zero_ctor]
  .L309:
  .L307:
  .L305:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Range_x46_factsNatZero
vuna_Vuna_x46_Target_x46_Native_x46_Range_x46_factsNatZero:
  push rbp
  mov rbp, rsp
  sub rsp, 96
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L310:
  mov rdi, [rbp-24]
  call vuna_Vuna_x46_Target_x46_Native_x46_Range_x46_scrutBinderId
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 0
  jne .L311
  lea rax, [rip + rt_zero_ctor]
  jmp .L312
  .L311:
  cmp qword ptr [rbp-40], 1
  jne .L313
  .L311x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-48], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-56], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-64], rax
  mov rax, 0
  mov qword ptr [rbp-72], rax
  mov rax, 0
  mov qword ptr [rbp-80], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-88], rax
  mov rax, [rbp-72]
  mov rdx, [rbp-88]
  mov qword ptr [rdx], rax
  mov rax, [rbp-80]
  mov rdx, [rbp-88]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-96], rax
  mov rdi, [rbp-56]
  mov rsi, [rbp-64]
  mov rdx, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Target_x46_Native_x46_Range_x46_narrow
  .L313:
  call rt_trap_impossible
  .L314:
  .L312:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Range_x46_factsNatSucc
vuna_Vuna_x46_Target_x46_Native_x46_Range_x46_factsNatSucc:
  push rbp
  mov rbp, rsp
  sub rsp, 96
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L315:
  mov rdi, [rbp-24]
  call vuna_Vuna_x46_Target_x46_Native_x46_Range_x46_scrutBinderId
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 0
  jne .L316
  lea rax, [rip + rt_zero_ctor]
  jmp .L317
  .L316:
  cmp qword ptr [rbp-40], 1
  jne .L318
  .L316x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-48], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-56], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-64], rax
  mov rax, 1
  mov qword ptr [rbp-72], rax
  mov rax, [rip + rt_caf_Vuna_x46_Target_x46_Native_x46_Abi_x46_nativeMaxInt]
  mov qword ptr [rbp-80], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-88], rax
  mov rax, [rbp-72]
  mov rdx, [rbp-88]
  mov qword ptr [rdx], rax
  mov rax, [rbp-80]
  mov rdx, [rbp-88]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-96], rax
  mov rdi, [rbp-56]
  mov rsi, [rbp-64]
  mov rdx, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Target_x46_Native_x46_Range_x46_narrow
  .L318:
  call rt_trap_impossible
  .L319:
  .L317:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Range_x46_runtimeBindersOf
vuna_Vuna_x46_Target_x46_Native_x46_Range_x46_runtimeBindersOf:
  push rbp
  mov rbp, rsp
  sub rsp, 80
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L320:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-32], rax
  cmp qword ptr [rbp-32], 1
  jne .L321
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
  mov rax, [rdx+16]
  test rax, rax
  je .L323
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-16], rax
  jmp .L320
  .L323:
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-64], rax
  mov rdi, [rbp-48]
  mov qword ptr [rbp-48], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Range_x46_runtimeBindersOf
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
  .L324:
  jmp .L322
  .L321:
  cmp qword ptr [rbp-32], 0
  jne .L325
  .L321x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L326
  .L325:
  call rt_trap_impossible
  .L326:
  .L322:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Range_x46_factsLet
vuna_Vuna_x46_Target_x46_Native_x46_Range_x46_factsLet:
  push rbp
  mov rbp, rsp
  sub rsp, 176
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  .L327:
  mov rdi, [rbp-24]
  call vuna_Vuna_x46_Target_x46_Native_x46_Range_x46_runtimeBindersOf
  mov qword ptr [rbp-48], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-56], rax
  cmp qword ptr [rbp-56], 1
  jne .L328
  mov rdx, [rbp-48]
  mov rax, [rdx+8]
  mov qword ptr [rbp-64], rax
  mov rdx, [rbp-48]
  mov rdx, [rdx+16]
  mov rax, [rdx]
  mov qword ptr [rbp-88], rax
  cmp qword ptr [rbp-88], 0
  jne .L330
  mov rdi, [rbp-16]
  mov rsi, [rbp-32]
  call vuna_Vuna_x46_Target_x46_Native_x46_Range_x46_rangeOf
  mov qword ptr [rbp-96], rax
  mov rdi, rax
  call vuna_Base_x46_Data_x46_Tuple_x46_Ops_x46_firstOf
  mov qword ptr [rbp-104], rax
  mov rax, [rip + rt_caf_Vuna_x46_Target_x46_Native_x46_Abi_x46_nativeMinInt]
  mov qword ptr [rbp-112], rax
  mov rdi, [rbp-104]
  mov rsi, rax
  call rt_neq_int
  test rax, rax
  je .L332
  mov rax, 1
  jmp .L333x
  .L332:
  mov rdi, [rbp-96]
  call vuna_Base_x46_Data_x46_Tuple_x46_Ops_x46_secondOf
  mov qword ptr [rbp-120], rax
  mov rax, [rip + rt_caf_Vuna_x46_Target_x46_Native_x46_Abi_x46_nativeMaxInt]
  mov qword ptr [rbp-128], rax
  mov rdi, [rbp-120]
  mov rsi, rax
  call rt_neq_int
  .L333:
  test rax, rax
  je .L334
  .L333x:
  mov rax, [rbp-16]
  mov qword ptr [rbp-144], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-152], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-160], rax
  mov rax, [rbp-96]
  mov qword ptr [rbp-168], rax
  mov rdi, [rbp-144]
  mov rsi, [rbp-160]
  mov rdx, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Target_x46_Native_x46_Range_x46_narrow
  .L334:
  lea rax, [rip + rt_zero_ctor]
  .L335:
  jmp .L331
  .L330:
  lea rax, [rip + rt_zero_ctor]
  .L331:
  jmp .L329
  .L328:
  lea rax, [rip + rt_zero_ctor]
  .L329:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_gv_Vuna_x46_Target_x46_Native_x46_Range_x46_rangeOf
vuna_gv_Vuna_x46_Target_x46_Native_x46_Range_x46_rangeOf:
  mov rdi, rsi
  mov rsi, rdx
  jmp vuna_Vuna_x46_Target_x46_Native_x46_Range_x46_rangeOf
.section .note.GNU-stack,"",@progbits
