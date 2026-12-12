.intel_syntax noprefix
.section .rodata
.p2align 3
.Lnat_max:
.quad 0x7fffffffffffffff
.Llit_0:
  .quad 38
  .ascii "Vuna.Target.Native.Range.overflowFree\000"
.Llit_1:
  .quad 1
  .ascii "+"
.Llit_2:
  .quad 1
  .ascii "-"
.Llit_3:
  .quad 1
  .ascii "*"
.Llit_4:
  .quad 37
  .ascii "Vuna.Target.Native.Range.nonNegative\000"
.Llit_5:
  .quad 37
  .ascii "Vuna.Target.Native.Range.lookupRange\000"
.Llit_6:
  .quad 37
  .ascii "Vuna.Target.Native.Range.clampNonNeg\000"
.Llit_7:
  .quad 34
  .ascii "Vuna.Target.Native.Range.divRange\000"
.Llit_8:
  .quad 35
  .ascii "Vuna.Target.Native.Range.rangeOfRt\000"
.Llit_9:
  .quad 1
  .ascii "/"
.Llit_10:
  .quad 6
  .ascii "bitAnd"
.Llit_11:
  .quad 10
  .ascii "natFromInt"
.Llit_12:
  .quad 8
  .ascii "natToInt"
.Llit_13:
  .quad 6
  .ascii "natAdd"
.Llit_14:
  .quad 6
  .ascii "natSub"
.Llit_15:
  .quad 33
  .ascii "Vuna.Target.Native.Range.rangeOf\000"
.Llit_16:
  .quad 9
  .ascii "bi_lt_int"
.Llit_17:
  .quad 9
  .ascii "bi_gt_int"
.Llit_18:
  .quad 9
  .ascii "bi_le_int"
.Llit_19:
  .quad 9
  .ascii "bi_ge_int"
.Llit_20:
  .quad 9
  .ascii "bi_eq_int"
.Llit_21:
  .quad 10
  .ascii "bi_neq_int"
.Llit_22:
  .quad 34
  .ascii "Vuna.Target.Native.Range.cmpShape\000"
.Llit_23:
  .quad 40
  .ascii "Vuna.Target.Native.Range.intersectRange\000"
.Llit_24:
  .quad 32
  .ascii "Vuna.Target.Native.Range.narrow\000"
.Llit_25:
  .quad 35
  .ascii "Vuna.Target.Native.Range.factsThen\000"
.Llit_26:
  .quad 35
  .ascii "Vuna.Target.Native.Range.factsElse\000"
.Llit_27:
  .quad 39
  .ascii "Vuna.Target.Native.Range.scrutBinderId\000"
.Llit_28:
  .quad 38
  .ascii "Vuna.Target.Native.Range.factsNatZero\000"
.Llit_29:
  .quad 38
  .ascii "Vuna.Target.Native.Range.factsNatSucc\000"
.Llit_30:
  .quad 42
  .ascii "Vuna.Target.Native.Range.runtimeBindersOf\000"
.Llit_31:
  .quad 34
  .ascii "Vuna.Target.Native.Range.factsLet\000"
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
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Range_x46_satAdd
vuna_Vuna_x46_Target_x46_Native_x46_Range_x46_satAdd:
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  .L0:
  mov rax, rsi
  test rax, rax
  jle .L1
  mov r11, rdi
  mov r10, [rip + rt_caf_Vuna_x46_Target_x46_Native_x46_Abi_x46_nativeMaxInt]
  mov r8, rsi
  sub r10, r8
  xor rax, rax
  cmp r11, r10
  setg al
  test rax, rax
  je .L3
  mov rax, [rip + rt_caf_Vuna_x46_Target_x46_Native_x46_Abi_x46_nativeMaxInt]
  jmp .L4
  .L3:
  mov rax, rdi
  add rax, rsi
  .L4:
  jmp .L2
  .L1:
  mov rax, rsi
  test rax, rax
  jge .L5
  mov r11, rdi
  mov r10, [rip + rt_caf_Vuna_x46_Target_x46_Native_x46_Abi_x46_nativeMinInt]
  mov r8, rsi
  sub r10, r8
  xor rax, rax
  cmp r11, r10
  setl al
  test rax, rax
  je .L7
  mov rax, [rip + rt_caf_Vuna_x46_Target_x46_Native_x46_Abi_x46_nativeMinInt]
  jmp .L8
  .L7:
  mov rax, rdi
  add rax, rsi
  .L8:
  jmp .L6
  .L5:
  mov rax, rdi
  .L6:
  .L2:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Range_x46_satSub
vuna_Vuna_x46_Target_x46_Native_x46_Range_x46_satSub:
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  .L9:
  mov rax, rsi
  test rax, rax
  jle .L10
  mov r11, rdi
  mov r10, [rip + rt_caf_Vuna_x46_Target_x46_Native_x46_Abi_x46_nativeMinInt]
  mov r8, rsi
  add r10, r8
  xor rax, rax
  cmp r11, r10
  setl al
  test rax, rax
  je .L12
  mov rax, [rip + rt_caf_Vuna_x46_Target_x46_Native_x46_Abi_x46_nativeMinInt]
  jmp .L13
  .L12:
  mov rax, rdi
  sub rax, rsi
  .L13:
  jmp .L11
  .L10:
  mov rax, rsi
  test rax, rax
  jge .L14
  mov r11, rdi
  mov r10, [rip + rt_caf_Vuna_x46_Target_x46_Native_x46_Abi_x46_nativeMaxInt]
  mov r8, rsi
  add r10, r8
  xor rax, rax
  cmp r11, r10
  setg al
  test rax, rax
  je .L16
  mov rax, [rip + rt_caf_Vuna_x46_Target_x46_Native_x46_Abi_x46_nativeMaxInt]
  jmp .L17
  .L16:
  mov rax, rdi
  sub rax, rsi
  .L17:
  jmp .L15
  .L14:
  mov rax, rdi
  .L15:
  .L11:
  mov rsp, rbp
  pop rbp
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
  mov r11, rbx
  mov r10, 0
  xor rax, rax
  cmp r11, r10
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
  mov r11, r12
  mov r10, [rip + rt_caf_Vuna_x46_Target_x46_Native_x46_Abi_x46_nativeMinInt]
  xor rax, rax
  cmp r11, r10
  sete al
  test rax, rax
  je .L34
  mov rax, 1
  jmp .L35x
  .L34:
  mov r11, rbx
  mov r10, [rip + rt_caf_Vuna_x46_Target_x46_Native_x46_Abi_x46_nativeMinInt]
  xor rax, rax
  cmp r11, r10
  sete al
  .L35:
  test rax, rax
  je .L36
  .L35x:
  test r12, r12
  jle .L38
  mov rax, 1
  jmp .L39x
  .L38:
  mov r11, rbx
  mov r10, 0
  xor rax, rax
  cmp r11, r10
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
  mov rax, r12
  test rax, rax
  jge .L42
  mov r11, rbx
  mov r10, 0
  xor rax, rax
  cmp r11, r10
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
  mov rax, r12
  test rax, rax
  jle .L46
  mov r11, rbx
  mov r10, 0
  xor rax, rax
  cmp r11, r10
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
  jmp .L53
  .L52:
  mov rax, [rbp-32]
  mov r11, [rbp-40]
  imul rax, r11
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
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  .L54:
  mov rax, rsi
  test rax, rax
  jl .L55
  mov r11, rdi
  mov r10, [rip + rt_caf_Vuna_x46_Target_x46_Native_x46_Abi_x46_nativeMaxInt]
  mov r8, rsi
  sub r10, r8
  xor rax, rax
  cmp r11, r10
  setle al
  jmp .L56
  .L55:
  mov r11, rdi
  mov r10, [rip + rt_caf_Vuna_x46_Target_x46_Native_x46_Abi_x46_nativeMinInt]
  mov r8, rsi
  sub r10, r8
  xor rax, rax
  cmp r11, r10
  setge al
  .L56:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Range_x46_fitsSub
vuna_Vuna_x46_Target_x46_Native_x46_Range_x46_fitsSub:
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  .L57:
  mov rax, rsi
  test rax, rax
  jl .L58
  mov r11, rdi
  mov r10, [rip + rt_caf_Vuna_x46_Target_x46_Native_x46_Abi_x46_nativeMinInt]
  mov r8, rsi
  add r10, r8
  xor rax, rax
  cmp r11, r10
  setge al
  jmp .L59
  .L58:
  mov r11, rdi
  mov r10, [rip + rt_caf_Vuna_x46_Target_x46_Native_x46_Abi_x46_nativeMaxInt]
  mov r8, rsi
  add r10, r8
  xor rax, rax
  cmp r11, r10
  setle al
  .L59:
  mov rsp, rbp
  pop rbp
  ret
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
  mov r11, rbx
  mov r10, 0
  xor rax, rax
  cmp r11, r10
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
  mov r11, rbx
  mov r10, 1
  xor rax, rax
  cmp r11, r10
  sete al
  .L66:
  test rax, rax
  je .L67
  .L66x:
  mov rax, 1
  jmp .L68
  .L67:
  mov rax, r12
  cmp rax, -1
  jne .L69
  mov r11, rbx
  mov r10, [rip + rt_caf_Vuna_x46_Target_x46_Native_x46_Abi_x46_nativeMinInt]
  xor rax, rax
  cmp r11, r10
  setne al
  jmp .L70
  .L69:
  mov rax, rbx
  cmp rax, -1
  jne .L71
  mov r11, r12
  mov r10, [rip + rt_caf_Vuna_x46_Target_x46_Native_x46_Abi_x46_nativeMinInt]
  xor rax, rax
  cmp r11, r10
  setne al
  jmp .L72
  .L71:
  mov r11, r12
  mov r10, [rip + rt_caf_Vuna_x46_Target_x46_Native_x46_Abi_x46_nativeMinInt]
  xor rax, rax
  cmp r11, r10
  sete al
  test rax, rax
  je .L73
  mov rax, 1
  jmp .L74x
  .L73:
  mov r11, rbx
  mov r10, [rip + rt_caf_Vuna_x46_Target_x46_Native_x46_Abi_x46_nativeMinInt]
  xor rax, rax
  cmp r11, r10
  sete al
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
  lea rax, [rip + .Llit_1]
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
  mov rax, [rdx+8]
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-80], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-88], rax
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
  lea rax, [rip + .Llit_2]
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
  mov rax, [rdx+8]
  mov qword ptr [rbp-136], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-144], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-152], rax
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
  lea rax, [rip + .Llit_3]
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
  mov rax, [rdx+8]
  mov qword ptr [rbp-200], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-208], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-216], rax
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
  mov rax, [rdx+8]
  mov r11, [rbp-32]
  mov r10, 0
  xor rax, rax
  cmp r11, r10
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
  lea rdi, [rip + .Llit_5]
  add rdi, 8
  mov rsi, [rbp-40]
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  call rt_trap_case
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
  sub rsp, 112
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L108:
  lea rax, [rip + .Llit_1]
  mov qword ptr [rbp-32], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-40], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-48], rax
  mov rdi, [rbp-32]
  mov rsi, [rbp-40]
  mov rdx, rax
  call vuna_Vuna_x46_Target_x46_Native_x46_Range_x46_overflowFree
  test rax, rax
  je .L109
  mov rdi, [rbp-16]
  call vuna_Base_x46_Data_x46_Tuple_x46_Ops_x46_firstOf
  mov qword ptr [rbp-56], rax
  mov rdi, [rbp-24]
  call vuna_Base_x46_Data_x46_Tuple_x46_Ops_x46_firstOf
  mov qword ptr [rbp-64], rax
  mov rdi, [rbp-56]
  mov rsi, rax
  call vuna_Vuna_x46_Target_x46_Native_x46_Range_x46_satAdd
  mov qword ptr [rbp-72], rax
  mov rdi, [rbp-16]
  call vuna_Base_x46_Data_x46_Tuple_x46_Ops_x46_secondOf
  mov qword ptr [rbp-80], rax
  mov rdi, [rbp-24]
  call vuna_Base_x46_Data_x46_Tuple_x46_Ops_x46_secondOf
  mov qword ptr [rbp-88], rax
  mov rdi, [rbp-80]
  mov rsi, rax
  call vuna_Vuna_x46_Target_x46_Native_x46_Range_x46_satAdd
  mov qword ptr [rbp-96], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-104], rax
  mov rax, [rbp-72]
  mov rdx, [rbp-104]
  mov qword ptr [rdx], rax
  mov rax, [rbp-96]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L110
  .L109:
  mov rax, [rip + rt_caf_Vuna_x46_Target_x46_Native_x46_Range_x46_fullRange]
  .L110:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Range_x46_subRanges
vuna_Vuna_x46_Target_x46_Native_x46_Range_x46_subRanges:
  push rbp
  mov rbp, rsp
  sub rsp, 112
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L111:
  lea rax, [rip + .Llit_2]
  mov qword ptr [rbp-32], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-40], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-48], rax
  mov rdi, [rbp-32]
  mov rsi, [rbp-40]
  mov rdx, rax
  call vuna_Vuna_x46_Target_x46_Native_x46_Range_x46_overflowFree
  test rax, rax
  je .L112
  mov rdi, [rbp-16]
  call vuna_Base_x46_Data_x46_Tuple_x46_Ops_x46_firstOf
  mov qword ptr [rbp-56], rax
  mov rdi, [rbp-24]
  call vuna_Base_x46_Data_x46_Tuple_x46_Ops_x46_secondOf
  mov qword ptr [rbp-64], rax
  mov rdi, [rbp-56]
  mov rsi, rax
  call vuna_Vuna_x46_Target_x46_Native_x46_Range_x46_satSub
  mov qword ptr [rbp-72], rax
  mov rdi, [rbp-16]
  call vuna_Base_x46_Data_x46_Tuple_x46_Ops_x46_secondOf
  mov qword ptr [rbp-80], rax
  mov rdi, [rbp-24]
  call vuna_Base_x46_Data_x46_Tuple_x46_Ops_x46_firstOf
  mov qword ptr [rbp-88], rax
  mov rdi, [rbp-80]
  mov rsi, rax
  call vuna_Vuna_x46_Target_x46_Native_x46_Range_x46_satSub
  mov qword ptr [rbp-96], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-104], rax
  mov rax, [rbp-72]
  mov rdx, [rbp-104]
  mov qword ptr [rdx], rax
  mov rax, [rbp-96]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L113
  .L112:
  mov rax, [rip + rt_caf_Vuna_x46_Target_x46_Native_x46_Range_x46_fullRange]
  .L113:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Range_x46_mulRanges
vuna_Vuna_x46_Target_x46_Native_x46_Range_x46_mulRanges:
  push rbp
  mov rbp, rsp
  sub rsp, 208
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L114:
  lea rax, [rip + .Llit_3]
  mov qword ptr [rbp-32], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-40], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-48], rax
  mov rdi, [rbp-32]
  mov rsi, [rbp-40]
  mov rdx, rax
  call vuna_Vuna_x46_Target_x46_Native_x46_Range_x46_overflowFree
  test rax, rax
  je .L115
  mov rdi, [rbp-16]
  call vuna_Base_x46_Data_x46_Tuple_x46_Ops_x46_firstOf
  mov qword ptr [rbp-56], rax
  mov rdi, [rbp-24]
  call vuna_Base_x46_Data_x46_Tuple_x46_Ops_x46_firstOf
  mov qword ptr [rbp-64], rax
  mov rdi, [rbp-56]
  mov rsi, rax
  call vuna_Vuna_x46_Target_x46_Native_x46_Range_x46_satMul
  mov qword ptr [rbp-72], rax
  mov rdi, [rbp-16]
  call vuna_Base_x46_Data_x46_Tuple_x46_Ops_x46_firstOf
  mov qword ptr [rbp-80], rax
  mov rdi, [rbp-24]
  call vuna_Base_x46_Data_x46_Tuple_x46_Ops_x46_secondOf
  mov qword ptr [rbp-88], rax
  mov rdi, [rbp-80]
  mov rsi, rax
  call vuna_Vuna_x46_Target_x46_Native_x46_Range_x46_satMul
  mov qword ptr [rbp-96], rax
  mov rdi, [rbp-16]
  call vuna_Base_x46_Data_x46_Tuple_x46_Ops_x46_secondOf
  mov qword ptr [rbp-104], rax
  mov rdi, [rbp-24]
  call vuna_Base_x46_Data_x46_Tuple_x46_Ops_x46_firstOf
  mov qword ptr [rbp-112], rax
  mov rdi, [rbp-104]
  mov rsi, rax
  call vuna_Vuna_x46_Target_x46_Native_x46_Range_x46_satMul
  mov qword ptr [rbp-120], rax
  mov rdi, [rbp-16]
  call vuna_Base_x46_Data_x46_Tuple_x46_Ops_x46_secondOf
  mov qword ptr [rbp-128], rax
  mov rdi, [rbp-24]
  call vuna_Base_x46_Data_x46_Tuple_x46_Ops_x46_secondOf
  mov qword ptr [rbp-136], rax
  mov rdi, [rbp-128]
  mov rsi, rax
  call vuna_Vuna_x46_Target_x46_Native_x46_Range_x46_satMul
  mov qword ptr [rbp-144], rax
  mov rdi, [rbp-72]
  mov rsi, [rbp-96]
  call vuna_Vuna_x46_Target_x46_Native_x46_Range_x46_minInt2
  mov qword ptr [rbp-152], rax
  mov rdi, [rbp-120]
  mov rsi, [rbp-144]
  call vuna_Vuna_x46_Target_x46_Native_x46_Range_x46_minInt2
  mov qword ptr [rbp-160], rax
  mov rdi, [rbp-152]
  mov rsi, rax
  call vuna_Vuna_x46_Target_x46_Native_x46_Range_x46_minInt2
  mov qword ptr [rbp-168], rax
  mov rdi, [rbp-72]
  mov rsi, [rbp-96]
  call vuna_Vuna_x46_Target_x46_Native_x46_Range_x46_maxInt2
  mov qword ptr [rbp-176], rax
  mov rdi, [rbp-120]
  mov rsi, [rbp-144]
  call vuna_Vuna_x46_Target_x46_Native_x46_Range_x46_maxInt2
  mov qword ptr [rbp-184], rax
  mov rdi, [rbp-176]
  mov rsi, rax
  call vuna_Vuna_x46_Target_x46_Native_x46_Range_x46_maxInt2
  mov qword ptr [rbp-192], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-200], rax
  mov rax, [rbp-168]
  mov rdx, [rbp-200]
  mov qword ptr [rdx], rax
  mov rax, [rbp-192]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L116
  .L115:
  mov rax, [rip + rt_caf_Vuna_x46_Target_x46_Native_x46_Range_x46_fullRange]
  .L116:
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
  .L117:
  mov rax, [rbp-16]
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-32], rax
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
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Range_x46_divRange
vuna_Vuna_x46_Target_x46_Native_x46_Range_x46_divRange:
  push rbx
  push r12
  push r13
  push r14
  push rbp
  mov rbp, rsp
  sub rsp, 144
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov rbx, rsi
  .L118:
  mov rax, [rbp-16]
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov r14, [rdx]
  mov rax, [rdx+8]
  mov qword ptr [rbp-48], rax
  test rbx, rbx
  jg .L119
  mov rax, [rip + rt_caf_Vuna_x46_Target_x46_Native_x46_Range_x46_fullRange]
  jmp .L120
  .L119:
  test r14, r14
  jl .L121
  .L119x:
  mov rdi, r14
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
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L122
  .L121:
  mov rdi, r14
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
  mov r12, rax
  mov r11, r12
  mov r10, [rip + rt_caf_Vuna_x46_Target_x46_Native_x46_Abi_x46_nativeMaxInt]
  mov r8, 1
  sub r10, r8
  xor rax, rax
  cmp r11, r10
  setge al
  test rax, rax
  je .L123
  mov rax, [rip + rt_caf_Vuna_x46_Target_x46_Native_x46_Range_x46_fullRange]
  jmp .L124
  .L123:
  mov rax, 0
  mov r11, r12
  add r11, 1
  sub rax, r11
  mov qword ptr [rbp-120], rax
  mov rax, r12
  add rax, 1
  mov qword ptr [rbp-128], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-136], rax
  mov rax, [rbp-120]
  mov rdx, [rbp-136]
  mov qword ptr [rdx], rax
  mov rax, [rbp-128]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  .L124:
  .L122:
  .L120:
  mov rsp, rbp
  pop rbp
  pop r14
  pop r13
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
  .L125:
  mov rax, [rbp-24]
  mov qword ptr [rbp-40], rax
  lea rax, [rip + .Llit_1]
  mov qword ptr [rbp-48], rax
  mov rdi, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rsi, rax
  mov qword ptr [rbp-48], 0
  call rt_str_eq
  test rax, rax
  je .L126
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-56], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-64], rax
  cmp qword ptr [rbp-64], 1
  jne .L128
  mov rdx, [rbp-56]
  mov rax, [rdx+8]
  mov qword ptr [rbp-72], rax
  mov qword ptr [rbp-56], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-88], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-96], rax
  cmp qword ptr [rbp-96], 1
  jne .L130
  mov rdx, [rbp-88]
  mov rax, [rdx+8]
  mov qword ptr [rbp-104], rax
  mov qword ptr [rbp-88], 0
  mov rdx, [rdx+16]
  mov rax, [rdx]
  mov qword ptr [rbp-128], rax
  cmp qword ptr [rbp-128], 0
  jne .L132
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
  .L132:
  mov rax, [rip + rt_caf_Vuna_x46_Target_x46_Native_x46_Range_x46_fullRange]
  .L133:
  jmp .L131
  .L130:
  mov rax, [rip + rt_caf_Vuna_x46_Target_x46_Native_x46_Range_x46_fullRange]
  .L131:
  jmp .L129
  .L128:
  mov rax, [rip + rt_caf_Vuna_x46_Target_x46_Native_x46_Range_x46_fullRange]
  .L129:
  jmp .L127
  .L126:
  mov rax, [rbp-24]
  mov qword ptr [rbp-152], rax
  lea rax, [rip + .Llit_2]
  mov qword ptr [rbp-160], rax
  mov rdi, [rbp-152]
  mov qword ptr [rbp-152], 0
  mov rsi, rax
  mov qword ptr [rbp-160], 0
  call rt_str_eq
  test rax, rax
  je .L134
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-168], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-176], rax
  cmp qword ptr [rbp-176], 1
  jne .L136
  mov rdx, [rbp-168]
  mov rax, [rdx+8]
  mov qword ptr [rbp-184], rax
  mov qword ptr [rbp-168], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-200], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-208], rax
  cmp qword ptr [rbp-208], 1
  jne .L138
  mov rdx, [rbp-200]
  mov rax, [rdx+8]
  mov qword ptr [rbp-216], rax
  mov qword ptr [rbp-200], 0
  mov rdx, [rdx+16]
  mov rax, [rdx]
  mov qword ptr [rbp-240], rax
  cmp qword ptr [rbp-240], 0
  jne .L140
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
  .L140:
  mov rax, [rip + rt_caf_Vuna_x46_Target_x46_Native_x46_Range_x46_fullRange]
  .L141:
  jmp .L139
  .L138:
  mov rax, [rip + rt_caf_Vuna_x46_Target_x46_Native_x46_Range_x46_fullRange]
  .L139:
  jmp .L137
  .L136:
  mov rax, [rip + rt_caf_Vuna_x46_Target_x46_Native_x46_Range_x46_fullRange]
  .L137:
  jmp .L135
  .L134:
  mov rax, [rbp-24]
  mov qword ptr [rbp-264], rax
  lea rax, [rip + .Llit_3]
  mov qword ptr [rbp-272], rax
  mov rdi, [rbp-264]
  mov qword ptr [rbp-264], 0
  mov rsi, rax
  mov qword ptr [rbp-272], 0
  call rt_str_eq
  test rax, rax
  je .L142
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-280], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-288], rax
  cmp qword ptr [rbp-288], 1
  jne .L144
  mov rdx, [rbp-280]
  mov rax, [rdx+8]
  mov qword ptr [rbp-296], rax
  mov qword ptr [rbp-280], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-312], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-320], rax
  cmp qword ptr [rbp-320], 1
  jne .L146
  mov rdx, [rbp-312]
  mov rax, [rdx+8]
  mov qword ptr [rbp-328], rax
  mov qword ptr [rbp-312], 0
  mov rdx, [rdx+16]
  mov rax, [rdx]
  mov qword ptr [rbp-352], rax
  cmp qword ptr [rbp-352], 0
  jne .L148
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
  .L148:
  mov rax, [rip + rt_caf_Vuna_x46_Target_x46_Native_x46_Range_x46_fullRange]
  .L149:
  jmp .L147
  .L146:
  mov rax, [rip + rt_caf_Vuna_x46_Target_x46_Native_x46_Range_x46_fullRange]
  .L147:
  jmp .L145
  .L144:
  mov rax, [rip + rt_caf_Vuna_x46_Target_x46_Native_x46_Range_x46_fullRange]
  .L145:
  jmp .L143
  .L142:
  mov rax, [rbp-24]
  mov qword ptr [rbp-376], rax
  lea rax, [rip + .Llit_9]
  mov qword ptr [rbp-384], rax
  mov rdi, [rbp-376]
  mov qword ptr [rbp-376], 0
  mov rsi, rax
  mov qword ptr [rbp-384], 0
  call rt_str_eq
  test rax, rax
  je .L150
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-392], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-400], rax
  cmp qword ptr [rbp-400], 1
  jne .L152
  mov rdx, [rbp-392]
  mov rax, [rdx+8]
  mov qword ptr [rbp-408], rax
  mov qword ptr [rbp-392], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-424], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-432], rax
  cmp qword ptr [rbp-432], 1
  jne .L154
  mov rdx, [rbp-424]
  mov rax, [rdx+8]
  mov qword ptr [rbp-440], rax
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
  jne .L156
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
  jne .L158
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
  .L158:
  mov rax, [rip + rt_caf_Vuna_x46_Target_x46_Native_x46_Range_x46_fullRange]
  .L159:
  jmp .L157
  .L156:
  mov rax, [rip + rt_caf_Vuna_x46_Target_x46_Native_x46_Range_x46_fullRange]
  .L157:
  jmp .L155
  .L154:
  mov rax, [rip + rt_caf_Vuna_x46_Target_x46_Native_x46_Range_x46_fullRange]
  .L155:
  jmp .L153
  .L152:
  mov rax, [rip + rt_caf_Vuna_x46_Target_x46_Native_x46_Range_x46_fullRange]
  .L153:
  jmp .L151
  .L150:
  mov rax, [rbp-24]
  mov qword ptr [rbp-512], rax
  lea rax, [rip + .Llit_10]
  mov qword ptr [rbp-520], rax
  mov rdi, [rbp-512]
  mov qword ptr [rbp-512], 0
  mov rsi, rax
  mov qword ptr [rbp-520], 0
  call rt_str_eq
  test rax, rax
  je .L160
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-528], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-536], rax
  cmp qword ptr [rbp-536], 1
  jne .L162
  mov rdx, [rbp-528]
  mov rax, [rdx+8]
  mov qword ptr [rbp-528], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-560], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-568], rax
  cmp qword ptr [rbp-568], 1
  jne .L164
  mov rdx, [rbp-560]
  mov rax, [rdx+8]
  mov qword ptr [rbp-576], rax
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
  jne .L166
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
  jne .L168
  mov rax, [rbp-608]
  test rax, rax
  jl .L170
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
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-648], 0
  jmp .L171
  .L170:
  mov rax, [rip + rt_caf_Vuna_x46_Target_x46_Native_x46_Range_x46_fullRange]
  .L171:
  jmp .L169
  .L168:
  mov rax, [rip + rt_caf_Vuna_x46_Target_x46_Native_x46_Range_x46_fullRange]
  .L169:
  jmp .L167
  .L166:
  mov rax, [rip + rt_caf_Vuna_x46_Target_x46_Native_x46_Range_x46_fullRange]
  .L167:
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
  mov rax, [rbp-24]
  mov qword ptr [rbp-656], rax
  lea rax, [rip + .Llit_11]
  mov qword ptr [rbp-664], rax
  mov rdi, [rbp-656]
  mov qword ptr [rbp-656], 0
  mov rsi, rax
  mov qword ptr [rbp-664], 0
  call rt_str_eq
  test rax, rax
  je .L172
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-672], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-680], rax
  cmp qword ptr [rbp-680], 1
  jne .L174
  mov rdx, [rbp-672]
  mov rax, [rdx+8]
  mov qword ptr [rbp-688], rax
  mov qword ptr [rbp-672], 0
  mov rdx, [rdx+16]
  mov rax, [rdx]
  mov qword ptr [rbp-712], rax
  cmp qword ptr [rbp-712], 0
  jne .L176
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
  mov qword ptr [rbp-728], rax
  lea rax, [rip + .Llit_12]
  mov qword ptr [rbp-736], rax
  mov rdi, [rbp-728]
  mov qword ptr [rbp-728], 0
  mov rsi, rax
  mov qword ptr [rbp-736], 0
  call rt_str_eq
  test rax, rax
  je .L178
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-744], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-752], rax
  cmp qword ptr [rbp-752], 1
  jne .L180
  mov rdx, [rbp-744]
  mov rax, [rdx+8]
  mov qword ptr [rbp-760], rax
  mov qword ptr [rbp-744], 0
  mov rdx, [rdx+16]
  mov rax, [rdx]
  mov qword ptr [rbp-784], rax
  cmp qword ptr [rbp-784], 0
  jne .L182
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
  mov qword ptr [rbp-800], rax
  lea rax, [rip + .Llit_13]
  mov qword ptr [rbp-808], rax
  mov rdi, [rbp-800]
  mov qword ptr [rbp-800], 0
  mov rsi, rax
  mov qword ptr [rbp-808], 0
  call rt_str_eq
  test rax, rax
  je .L184
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-816], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-824], rax
  cmp qword ptr [rbp-824], 1
  jne .L186
  mov rdx, [rbp-816]
  mov rax, [rdx+8]
  mov qword ptr [rbp-832], rax
  mov qword ptr [rbp-816], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-848], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-856], rax
  cmp qword ptr [rbp-856], 1
  jne .L188
  mov rdx, [rbp-848]
  mov rax, [rdx+8]
  mov qword ptr [rbp-864], rax
  mov qword ptr [rbp-848], 0
  mov rdx, [rdx+16]
  mov rax, [rdx]
  mov qword ptr [rbp-888], rax
  cmp qword ptr [rbp-888], 0
  jne .L190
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
  jmp .L185
  .L184:
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-920], rax
  lea rax, [rip + .Llit_14]
  mov qword ptr [rbp-928], rax
  mov rdi, [rbp-920]
  mov qword ptr [rbp-920], 0
  mov rsi, rax
  mov qword ptr [rbp-928], 0
  call rt_str_eq
  test rax, rax
  je .L192
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-936], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-944], rax
  cmp qword ptr [rbp-944], 1
  jne .L194
  mov rdx, [rbp-936]
  mov rax, [rdx+8]
  mov qword ptr [rbp-952], rax
  mov qword ptr [rbp-936], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-968], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-976], rax
  cmp qword ptr [rbp-976], 1
  jne .L196
  mov rdx, [rbp-968]
  mov rax, [rdx+8]
  mov qword ptr [rbp-984], rax
  mov qword ptr [rbp-968], 0
  mov rdx, [rdx+16]
  mov rax, [rdx]
  mov qword ptr [rbp-1008], rax
  cmp qword ptr [rbp-1008], 0
  jne .L198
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
  .L198:
  mov rax, [rip + rt_caf_Vuna_x46_Target_x46_Native_x46_Range_x46_fullRange]
  .L199:
  jmp .L197
  .L196:
  mov rax, [rip + rt_caf_Vuna_x46_Target_x46_Native_x46_Range_x46_fullRange]
  .L197:
  jmp .L195
  .L194:
  mov rax, [rip + rt_caf_Vuna_x46_Target_x46_Native_x46_Range_x46_fullRange]
  .L195:
  jmp .L193
  .L192:
  mov rax, [rip + rt_caf_Vuna_x46_Target_x46_Native_x46_Range_x46_fullRange]
  .L193:
  .L185:
  .L179:
  .L173:
  .L161:
  .L151:
  .L143:
  .L135:
  .L127:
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
  .L200:
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 6
  jne .L201
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-48], rax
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
  .L201:
  cmp qword ptr [rbp-40], 15
  jne .L203
  .L201x:
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-88], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], rax
  mov rax, [rbp-88]
  mov qword ptr [rbp-24], rax
  jmp .L200
  .L203:
  cmp qword ptr [rbp-40], 7
  jne .L205
  .L203x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov rax, [rdx+16]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+24]
  mov qword ptr [rbp-112], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], rax
  mov rax, [rbp-112]
  mov qword ptr [rbp-24], rax
  jmp .L200
  .L205:
  cmp qword ptr [rbp-40], 0
  jne .L207
  .L205x:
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
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Target_x46_Native_x46_Range_x46_lookupRange
  .L207:
  cmp qword ptr [rbp-40], 8
  jne .L209
  .L207x:
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-152], rax
  mov qword ptr [rbp-160], rax
  mov qword ptr [rbp-168], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-176], rax
  mov rax, [rbp-160]
  mov rdx, [rbp-176]
  mov qword ptr [rdx], rax
  mov rax, [rbp-168]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-176], 0
  jmp .L210
  .L209:
  mov rax, [rip + rt_caf_Vuna_x46_Target_x46_Native_x46_Range_x46_fullRange]
  .L210:
  .L208:
  .L206:
  .L204:
  .L202:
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
  .L211:
  mov rax, [rbp-16]
  mov qword ptr [rbp-24], rax
  lea rax, [rip + .Llit_16]
  mov qword ptr [rbp-32], rax
  mov rdi, [rbp-24]
  mov rsi, rax
  call rt_str_eq
  test rax, rax
  je .L212
  lea rax, [rip + .Llit_17]
  mov qword ptr [rbp-40], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-48], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-40]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L213
  .L212:
  mov rax, [rbp-16]
  mov qword ptr [rbp-56], rax
  lea rax, [rip + .Llit_17]
  mov qword ptr [rbp-64], rax
  mov rdi, [rbp-56]
  mov rsi, rax
  call rt_str_eq
  test rax, rax
  je .L214
  lea rax, [rip + .Llit_16]
  mov qword ptr [rbp-72], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-80], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-72]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L215
  .L214:
  mov rax, [rbp-16]
  mov qword ptr [rbp-88], rax
  lea rax, [rip + .Llit_18]
  mov qword ptr [rbp-96], rax
  mov rdi, [rbp-88]
  mov rsi, rax
  call rt_str_eq
  test rax, rax
  je .L216
  lea rax, [rip + .Llit_19]
  mov qword ptr [rbp-104], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-112], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-104]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L217
  .L216:
  mov rax, [rbp-16]
  mov qword ptr [rbp-120], rax
  lea rax, [rip + .Llit_19]
  mov qword ptr [rbp-128], rax
  mov rdi, [rbp-120]
  mov rsi, rax
  call rt_str_eq
  test rax, rax
  je .L218
  lea rax, [rip + .Llit_18]
  mov qword ptr [rbp-136], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-144], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-136]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L219
  .L218:
  mov rax, [rbp-16]
  mov qword ptr [rbp-152], rax
  lea rax, [rip + .Llit_20]
  mov qword ptr [rbp-160], rax
  mov rdi, [rbp-152]
  mov rsi, rax
  call rt_str_eq
  test rax, rax
  je .L220
  lea rax, [rip + .Llit_20]
  mov qword ptr [rbp-168], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-176], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-168]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L221
  .L220:
  mov rax, [rbp-16]
  mov qword ptr [rbp-184], rax
  lea rax, [rip + .Llit_21]
  mov qword ptr [rbp-192], rax
  mov rdi, [rbp-184]
  mov rsi, rax
  call rt_str_eq
  test rax, rax
  je .L222
  lea rax, [rip + .Llit_21]
  mov qword ptr [rbp-200], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-208], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-200]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L223
  .L222:
  lea rax, [rip + rt_zero_ctor]
  .L223:
  .L221:
  .L219:
  .L217:
  .L215:
  .L213:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Range_x46_cmpShape
vuna_Vuna_x46_Target_x46_Native_x46_Range_x46_cmpShape:
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 256
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  .L224:
  mov rax, [rbp-24]
  mov qword ptr [rbp-40], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-48], rax
  cmp qword ptr [rbp-48], 8
  jne .L225
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov qword ptr [rbp-56], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-64], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-72], rax
  cmp qword ptr [rbp-72], 0
  jne .L227
  mov rdx, [rbp-64]
  mov rax, [rdx+8]
  mov qword ptr [rbp-80], rax
  mov rdi, [rbp-16]
  call vuna_Vuna_x46_Target_x46_Native_x46_Range_x46_flipCmp
  mov qword ptr [rbp-88], rax
  mov rdx, rax
  mov rax, [rdx]
  mov rbx, rax
  cmp rbx, 1
  jne .L229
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
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-136]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-152], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-160], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-152]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L230
  .L229:
  test rbx, rbx
  jne .L231
  .L229x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L232
  .L231:
  lea rdi, [rip + .Llit_22]
  add rdi, 8
  mov rsi, rbx
  mov rdx, [rbp-88]
  call rt_trap_case
  .L232:
  .L230:
  jmp .L228
  .L227:
  lea rax, [rip + rt_zero_ctor]
  .L228:
  jmp .L226
  .L225:
  cmp qword ptr [rbp-48], 0
  jne .L233
  .L225x:
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov qword ptr [rbp-168], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-176], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-184], rax
  cmp qword ptr [rbp-184], 8
  jne .L235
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
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-224]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-240], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-248], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-240]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L236
  .L235:
  lea rax, [rip + rt_zero_ctor]
  .L236:
  jmp .L234
  .L233:
  lea rax, [rip + rt_zero_ctor]
  .L234:
  .L226:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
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
  .L237:
  mov rax, [rbp-16]
  mov qword ptr [rbp-32], rax
  lea rax, [rip + .Llit_16]
  mov qword ptr [rbp-40], rax
  mov rdi, [rbp-32]
  mov rsi, rax
  call rt_str_eq
  test rax, rax
  je .L238
  mov r11, rbx
  mov r10, [rip + rt_caf_Vuna_x46_Target_x46_Native_x46_Abi_x46_nativeMinInt]
  xor rax, rax
  cmp r11, r10
  sete al
  test rax, rax
  je .L240
  lea rax, [rip + rt_zero_ctor]
  jmp .L241
  .L240:
  mov rax, [rip + rt_caf_Vuna_x46_Target_x46_Native_x46_Abi_x46_nativeMinInt]
  mov qword ptr [rbp-48], rax
  mov rax, rbx
  sub rax, 1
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
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-80], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-72]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  .L241:
  jmp .L239
  .L238:
  mov rax, [rbp-16]
  mov qword ptr [rbp-88], rax
  lea rax, [rip + .Llit_18]
  mov qword ptr [rbp-96], rax
  mov rdi, [rbp-88]
  mov rsi, rax
  call rt_str_eq
  test rax, rax
  je .L242
  mov rax, [rip + rt_caf_Vuna_x46_Target_x46_Native_x46_Abi_x46_nativeMinInt]
  mov qword ptr [rbp-104], rax
  mov qword ptr [rbp-112], rbx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-120], rax
  mov rax, [rbp-104]
  mov rdx, [rbp-120]
  mov qword ptr [rdx], rax
  mov qword ptr [rdx+8], rbx
  mov qword ptr [rbp-128], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-136], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-128]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L243
  .L242:
  mov rax, [rbp-16]
  mov qword ptr [rbp-144], rax
  lea rax, [rip + .Llit_17]
  mov qword ptr [rbp-152], rax
  mov rdi, [rbp-144]
  mov rsi, rax
  call rt_str_eq
  test rax, rax
  je .L244
  mov r11, rbx
  mov r10, [rip + rt_caf_Vuna_x46_Target_x46_Native_x46_Abi_x46_nativeMaxInt]
  xor rax, rax
  cmp r11, r10
  sete al
  test rax, rax
  je .L246
  lea rax, [rip + rt_zero_ctor]
  jmp .L247
  .L246:
  mov rax, rbx
  add rax, 1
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
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-184], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-192], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-184]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  .L247:
  jmp .L245
  .L244:
  mov rax, [rbp-16]
  mov qword ptr [rbp-200], rax
  lea rax, [rip + .Llit_19]
  mov qword ptr [rbp-208], rax
  mov rdi, [rbp-200]
  mov rsi, rax
  call rt_str_eq
  test rax, rax
  je .L248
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
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-240], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-248], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-240]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L249
  .L248:
  mov rax, [rbp-16]
  mov qword ptr [rbp-256], rax
  lea rax, [rip + .Llit_20]
  mov qword ptr [rbp-264], rax
  mov rdi, [rbp-256]
  mov rsi, rax
  call rt_str_eq
  test rax, rax
  je .L250
  mov qword ptr [rbp-272], rbx
  mov qword ptr [rbp-280], rbx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-288], rax
  mov rax, rbx
  mov rdx, [rbp-288]
  mov qword ptr [rdx], rax
  mov qword ptr [rdx+8], rbx
  mov qword ptr [rbp-296], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-304], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-296]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L251
  .L250:
  lea rax, [rip + rt_zero_ctor]
  .L251:
  .L249:
  .L245:
  .L243:
  .L239:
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
  .L252:
  mov rax, [rbp-16]
  mov qword ptr [rbp-32], rax
  lea rax, [rip + .Llit_16]
  mov qword ptr [rbp-40], rax
  mov rdi, [rbp-32]
  mov rsi, rax
  call rt_str_eq
  test rax, rax
  je .L253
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
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-72], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-80], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-72]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L254
  .L253:
  mov rax, [rbp-16]
  mov qword ptr [rbp-88], rax
  lea rax, [rip + .Llit_18]
  mov qword ptr [rbp-96], rax
  mov rdi, [rbp-88]
  mov rsi, rax
  call rt_str_eq
  test rax, rax
  je .L255
  mov r11, rbx
  mov r10, [rip + rt_caf_Vuna_x46_Target_x46_Native_x46_Abi_x46_nativeMaxInt]
  xor rax, rax
  cmp r11, r10
  sete al
  test rax, rax
  je .L257
  lea rax, [rip + rt_zero_ctor]
  jmp .L258
  .L257:
  mov rax, rbx
  add rax, 1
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
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-128], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-136], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-128]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  .L258:
  jmp .L256
  .L255:
  mov rax, [rbp-16]
  mov qword ptr [rbp-144], rax
  lea rax, [rip + .Llit_17]
  mov qword ptr [rbp-152], rax
  mov rdi, [rbp-144]
  mov rsi, rax
  call rt_str_eq
  test rax, rax
  je .L259
  mov rax, [rip + rt_caf_Vuna_x46_Target_x46_Native_x46_Abi_x46_nativeMinInt]
  mov qword ptr [rbp-160], rax
  mov qword ptr [rbp-168], rbx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-176], rax
  mov rax, [rbp-160]
  mov rdx, [rbp-176]
  mov qword ptr [rdx], rax
  mov qword ptr [rdx+8], rbx
  mov qword ptr [rbp-184], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-192], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-184]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L260
  .L259:
  mov rax, [rbp-16]
  mov qword ptr [rbp-200], rax
  lea rax, [rip + .Llit_19]
  mov qword ptr [rbp-208], rax
  mov rdi, [rbp-200]
  mov rsi, rax
  call rt_str_eq
  test rax, rax
  je .L261
  mov r11, rbx
  mov r10, [rip + rt_caf_Vuna_x46_Target_x46_Native_x46_Abi_x46_nativeMinInt]
  xor rax, rax
  cmp r11, r10
  sete al
  test rax, rax
  je .L263
  lea rax, [rip + rt_zero_ctor]
  jmp .L264
  .L263:
  mov rax, [rip + rt_caf_Vuna_x46_Target_x46_Native_x46_Abi_x46_nativeMinInt]
  mov qword ptr [rbp-216], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-224], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-232], rax
  mov rax, [rbp-216]
  mov rdx, [rbp-232]
  mov qword ptr [rdx], rax
  mov rax, [rbp-224]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-240], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-248], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-240]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  .L264:
  jmp .L262
  .L261:
  mov rax, [rbp-16]
  mov qword ptr [rbp-256], rax
  lea rax, [rip + .Llit_21]
  mov qword ptr [rbp-264], rax
  mov rdi, [rbp-256]
  mov rsi, rax
  call rt_str_eq
  test rax, rax
  je .L265
  mov qword ptr [rbp-272], rbx
  mov qword ptr [rbp-280], rbx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-288], rax
  mov rax, rbx
  mov rdx, [rbp-288]
  mov qword ptr [rdx], rax
  mov qword ptr [rdx+8], rbx
  mov qword ptr [rbp-296], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-304], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-296]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L266
  .L265:
  lea rax, [rip + rt_zero_ctor]
  .L266:
  .L262:
  .L260:
  .L256:
  .L254:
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
  .L267:
  mov rax, [rbp-16]
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  mov rax, [rdx+8]
  mov qword ptr [rbp-48], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-56], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-64], rax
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
  jg .L268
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
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-120], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-128], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-120]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L269
  .L268:
  lea rax, [rip + rt_zero_ctor]
  .L269:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Range_x46_narrow
vuna_Vuna_x46_Target_x46_Native_x46_Range_x46_narrow:
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 160
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  .L270:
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
  mov rbx, rax
  cmp rbx, 1
  jne .L271
  mov rdx, [rbp-64]
  mov rax, [rdx+8]
  mov qword ptr [rbp-88], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-96], rax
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
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-128]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-144], rdx
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-152], rax
  call rt_alloc32
  mov qword ptr [rbp-160], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-144]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-152]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  jmp .L272
  .L271:
  test rbx, rbx
  jne .L273
  .L271x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L274
  .L273:
  lea rdi, [rip + .Llit_24]
  add rdi, 8
  mov rsi, rbx
  mov rdx, [rbp-64]
  call rt_trap_case
  .L274:
  .L272:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Range_x46_factsThen
vuna_Vuna_x46_Target_x46_Native_x46_Range_x46_factsThen:
  push rbx
  push r12
  push rbp
  mov rbp, rsp
  sub rsp, 256
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L275:
  mov rax, [rbp-24]
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 6
  jne .L276
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-48], rax
  mov rax, [rdx+16]
  mov qword ptr [rbp-64], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-72], rax
  cmp qword ptr [rbp-72], 1
  jne .L278
  mov rdx, [rbp-64]
  mov rax, [rdx+8]
  mov qword ptr [rbp-80], rax
  mov rax, [rdx+16]
  mov qword ptr [rbp-96], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-104], rax
  cmp qword ptr [rbp-104], 1
  jne .L280
  mov rdx, [rbp-96]
  mov rax, [rdx+8]
  mov qword ptr [rbp-112], rax
  mov rdx, [rdx+16]
  mov rax, [rdx]
  mov qword ptr [rbp-136], rax
  cmp qword ptr [rbp-136], 0
  jne .L282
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
  mov r12, rax
  cmp r12, 1
  jne .L284
  mov rdx, [rbp-176]
  mov rax, [rdx+8]
  mov qword ptr [rbp-200], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-208], rax
  mov rax, [rdx+8]
  mov qword ptr [rbp-216], rax
  mov rax, [rdx+16]
  mov qword ptr [rbp-224], rax
  mov rdi, [rbp-208]
  mov rsi, [rbp-216]
  call vuna_Vuna_x46_Target_x46_Native_x46_Range_x46_thenRange
  mov qword ptr [rbp-232], rax
  mov rdx, rax
  mov rbx, [rdx]
  test rbx, rbx
  jne .L286
  lea rax, [rip + rt_zero_ctor]
  jmp .L287
  .L286:
  cmp rbx, 1
  jne .L288
  .L286x:
  mov rdx, [rbp-232]
  mov rax, [rdx+8]
  mov qword ptr [rbp-248], rax
  mov rdi, [rbp-16]
  mov rsi, [rbp-224]
  mov rdx, rax
  mov rsp, rbp
  pop rbp
  pop r12
  pop rbx
  jmp vuna_Vuna_x46_Target_x46_Native_x46_Range_x46_narrow
  .L288:
  lea rdi, [rip + .Llit_25]
  add rdi, 8
  mov rsi, rbx
  mov rdx, [rbp-232]
  call rt_trap_case
  .L289:
  .L287:
  jmp .L285
  .L284:
  test r12, r12
  jne .L290
  .L284x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L291
  .L290:
  lea rdi, [rip + .Llit_25]
  add rdi, 8
  mov rsi, r12
  mov rdx, [rbp-176]
  call rt_trap_case
  .L291:
  .L285:
  jmp .L283
  .L282:
  lea rax, [rip + rt_zero_ctor]
  .L283:
  jmp .L281
  .L280:
  lea rax, [rip + rt_zero_ctor]
  .L281:
  jmp .L279
  .L278:
  lea rax, [rip + rt_zero_ctor]
  .L279:
  jmp .L277
  .L276:
  lea rax, [rip + rt_zero_ctor]
  .L277:
  mov rsp, rbp
  pop rbp
  pop r12
  pop rbx
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Range_x46_factsElse
vuna_Vuna_x46_Target_x46_Native_x46_Range_x46_factsElse:
  push rbx
  push r12
  push rbp
  mov rbp, rsp
  sub rsp, 256
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L292:
  mov rax, [rbp-24]
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 6
  jne .L293
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-48], rax
  mov rax, [rdx+16]
  mov qword ptr [rbp-64], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-72], rax
  cmp qword ptr [rbp-72], 1
  jne .L295
  mov rdx, [rbp-64]
  mov rax, [rdx+8]
  mov qword ptr [rbp-80], rax
  mov rax, [rdx+16]
  mov qword ptr [rbp-96], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-104], rax
  cmp qword ptr [rbp-104], 1
  jne .L297
  mov rdx, [rbp-96]
  mov rax, [rdx+8]
  mov qword ptr [rbp-112], rax
  mov rdx, [rdx+16]
  mov rax, [rdx]
  mov qword ptr [rbp-136], rax
  cmp qword ptr [rbp-136], 0
  jne .L299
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
  mov r12, rax
  cmp r12, 1
  jne .L301
  mov rdx, [rbp-176]
  mov rax, [rdx+8]
  mov qword ptr [rbp-200], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-208], rax
  mov rax, [rdx+8]
  mov qword ptr [rbp-216], rax
  mov rax, [rdx+16]
  mov qword ptr [rbp-224], rax
  mov rdi, [rbp-208]
  mov rsi, [rbp-216]
  call vuna_Vuna_x46_Target_x46_Native_x46_Range_x46_elseRange
  mov qword ptr [rbp-232], rax
  mov rdx, rax
  mov rbx, [rdx]
  test rbx, rbx
  jne .L303
  lea rax, [rip + rt_zero_ctor]
  jmp .L304
  .L303:
  cmp rbx, 1
  jne .L305
  .L303x:
  mov rdx, [rbp-232]
  mov rax, [rdx+8]
  mov qword ptr [rbp-248], rax
  mov rdi, [rbp-16]
  mov rsi, [rbp-224]
  mov rdx, rax
  mov rsp, rbp
  pop rbp
  pop r12
  pop rbx
  jmp vuna_Vuna_x46_Target_x46_Native_x46_Range_x46_narrow
  .L305:
  lea rdi, [rip + .Llit_26]
  add rdi, 8
  mov rsi, rbx
  mov rdx, [rbp-232]
  call rt_trap_case
  .L306:
  .L304:
  jmp .L302
  .L301:
  test r12, r12
  jne .L307
  .L301x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L308
  .L307:
  lea rdi, [rip + .Llit_26]
  add rdi, 8
  mov rsi, r12
  mov rdx, [rbp-176]
  call rt_trap_case
  .L308:
  .L302:
  jmp .L300
  .L299:
  lea rax, [rip + rt_zero_ctor]
  .L300:
  jmp .L298
  .L297:
  lea rax, [rip + rt_zero_ctor]
  .L298:
  jmp .L296
  .L295:
  lea rax, [rip + rt_zero_ctor]
  .L296:
  jmp .L294
  .L293:
  lea rax, [rip + rt_zero_ctor]
  .L294:
  mov rsp, rbp
  pop rbp
  pop r12
  pop rbx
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
  .L309:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-32], rax
  cmp qword ptr [rbp-32], 15
  jne .L310
  mov rdx, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-16], rax
  jmp .L309
  .L310:
  cmp qword ptr [rbp-32], 7
  jne .L312
  .L310x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov rax, [rdx+16]
  mov qword ptr [rbp-24], 0
  mov rax, [rdx+24]
  mov qword ptr [rbp-16], rax
  jmp .L309
  .L312:
  cmp qword ptr [rbp-32], 0
  jne .L314
  .L312x:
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
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-96], 0
  jmp .L315
  .L314:
  lea rax, [rip + rt_zero_ctor]
  .L315:
  .L313:
  .L311:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Range_x46_factsNatZero
vuna_Vuna_x46_Target_x46_Native_x46_Range_x46_factsNatZero:
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 96
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L316:
  mov rdi, [rbp-24]
  call vuna_Vuna_x46_Target_x46_Native_x46_Range_x46_scrutBinderId
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rbx, [rdx]
  test rbx, rbx
  jne .L317
  lea rax, [rip + rt_zero_ctor]
  jmp .L318
  .L317:
  cmp rbx, 1
  jne .L319
  .L317x:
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
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-96], rax
  mov rdi, [rbp-56]
  mov rsi, [rbp-64]
  mov rdx, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Vuna_x46_Target_x46_Native_x46_Range_x46_narrow
  .L319:
  lea rdi, [rip + .Llit_28]
  add rdi, 8
  mov rsi, rbx
  mov rdx, [rbp-32]
  call rt_trap_case
  .L320:
  .L318:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Range_x46_factsNatSucc
vuna_Vuna_x46_Target_x46_Native_x46_Range_x46_factsNatSucc:
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 96
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L321:
  mov rdi, [rbp-24]
  call vuna_Vuna_x46_Target_x46_Native_x46_Range_x46_scrutBinderId
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rbx, [rdx]
  test rbx, rbx
  jne .L322
  lea rax, [rip + rt_zero_ctor]
  jmp .L323
  .L322:
  cmp rbx, 1
  jne .L324
  .L322x:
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
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-96], rax
  mov rdi, [rbp-56]
  mov rsi, [rbp-64]
  mov rdx, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Vuna_x46_Target_x46_Native_x46_Range_x46_narrow
  .L324:
  lea rdi, [rip + .Llit_29]
  add rdi, 8
  mov rsi, rbx
  mov rdx, [rbp-32]
  call rt_trap_case
  .L325:
  .L323:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Range_x46_runtimeBindersOf
vuna_Vuna_x46_Target_x46_Native_x46_Range_x46_runtimeBindersOf:
  push rbp
  mov rbp, rsp
  sub rsp, 80
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L326:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-32], rax
  cmp qword ptr [rbp-32], 1
  jne .L327
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov qword ptr [rbp-40], rax
  mov qword ptr [rbp-24], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-48], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-56], rax
  mov rdx, rax
  mov rax, [rdx+16]
  test rax, rax
  je .L329
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-16], rax
  jmp .L326
  .L329:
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
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  .L330:
  jmp .L328
  .L327:
  cmp qword ptr [rbp-32], 0
  jne .L331
  .L327x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L332
  .L331:
  lea rdi, [rip + .Llit_30]
  add rdi, 8
  mov rsi, [rbp-32]
  mov rdx, [rbp-24]
  mov qword ptr [rbp-24], 0
  call rt_trap_case
  .L332:
  .L328:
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
  .L333:
  mov rdi, [rbp-24]
  call vuna_Vuna_x46_Target_x46_Native_x46_Range_x46_runtimeBindersOf
  mov qword ptr [rbp-48], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-56], rax
  cmp qword ptr [rbp-56], 1
  jne .L334
  mov rdx, [rbp-48]
  mov rax, [rdx+8]
  mov qword ptr [rbp-64], rax
  mov rdx, [rdx+16]
  mov rax, [rdx]
  mov qword ptr [rbp-88], rax
  cmp qword ptr [rbp-88], 0
  jne .L336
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
  je .L338
  mov rax, 1
  jmp .L339x
  .L338:
  mov rdi, [rbp-96]
  call vuna_Base_x46_Data_x46_Tuple_x46_Ops_x46_secondOf
  mov qword ptr [rbp-120], rax
  mov rax, [rip + rt_caf_Vuna_x46_Target_x46_Native_x46_Abi_x46_nativeMaxInt]
  mov qword ptr [rbp-128], rax
  mov rdi, [rbp-120]
  mov rsi, rax
  call rt_neq_int
  .L339:
  test rax, rax
  je .L340
  .L339x:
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
  .L340:
  lea rax, [rip + rt_zero_ctor]
  .L341:
  jmp .L337
  .L336:
  lea rax, [rip + rt_zero_ctor]
  .L337:
  jmp .L335
  .L334:
  lea rax, [rip + rt_zero_ctor]
  .L335:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_gv_Vuna_x46_Target_x46_Native_x46_Range_x46_rangeOf
vuna_gv_Vuna_x46_Target_x46_Native_x46_Range_x46_rangeOf:
  mov rdi, rsi
  mov rsi, rdx
  jmp vuna_Vuna_x46_Target_x46_Native_x46_Range_x46_rangeOf
.section .note.GNU-stack,"",@progbits
