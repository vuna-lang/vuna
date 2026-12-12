.intel_syntax noprefix
.section .rodata
.p2align 3
.Lnat_max:
.quad 0x7fffffffffffffff
.Llit_0:
  .quad 39
  .ascii "Vuna.Target.Native.Model.nativeErrText\000"
.Llit_1:
  .quad 31
  .ascii "internal native backend error: "
.Llit_2:
  .quad 33
  .ascii "native target: no main definition"
.Llit_3:
  .quad 33
  .ascii "Vuna.Target.Native.Model.regText\000"
.Llit_4:
  .quad 3
  .ascii "r15"
.Llit_5:
  .quad 3
  .ascii "r14"
.Llit_6:
  .quad 3
  .ascii "r13"
.Llit_7:
  .quad 3
  .ascii "r12"
.Llit_8:
  .quad 3
  .ascii "rbx"
.Llit_9:
  .quad 3
  .ascii "r11"
.Llit_10:
  .quad 3
  .ascii "r10"
.Llit_11:
  .quad 2
  .ascii "r9"
.Llit_12:
  .quad 2
  .ascii "r8"
.Llit_13:
  .quad 3
  .ascii "rsp"
.Llit_14:
  .quad 3
  .ascii "rbp"
.Llit_15:
  .quad 3
  .ascii "rdi"
.Llit_16:
  .quad 3
  .ascii "rsi"
.Llit_17:
  .quad 3
  .ascii "rdx"
.Llit_18:
  .quad 3
  .ascii "rcx"
.Llit_19:
  .quad 3
  .ascii "rax"
.Llit_20:
  .quad 34
  .ascii "Vuna.Target.Native.Model.reg8Text\000"
.Llit_21:
  .quad 4
  .ascii "r15b"
.Llit_22:
  .quad 4
  .ascii "r14b"
.Llit_23:
  .quad 4
  .ascii "r13b"
.Llit_24:
  .quad 4
  .ascii "r12b"
.Llit_25:
  .quad 2
  .ascii "bl"
.Llit_26:
  .quad 4
  .ascii "r11b"
.Llit_27:
  .quad 4
  .ascii "r10b"
.Llit_28:
  .quad 3
  .ascii "r9b"
.Llit_29:
  .quad 3
  .ascii "r8b"
.Llit_30:
  .quad 3
  .ascii "spl"
.Llit_31:
  .quad 3
  .ascii "bpl"
.Llit_32:
  .quad 3
  .ascii "dil"
.Llit_33:
  .quad 3
  .ascii "sil"
.Llit_34:
  .quad 2
  .ascii "dl"
.Llit_35:
  .quad 2
  .ascii "cl"
.Llit_36:
  .quad 2
  .ascii "al"
.section .text
.globl vuna_Vuna_x46_Target_x46_Native_x46_Model_x46_nativeErrText
vuna_Vuna_x46_Target_x46_Native_x46_Model_x46_nativeErrText:
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 64
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L0:
  mov rax, [rbp-16]
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov rbx, rax
  cmp rbx, 2
  jne .L1
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov qword ptr [rbp-40], rax
  lea rax, [rip + .Llit_1]
  mov qword ptr [rbp-48], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-56], rax
  mov rdi, [rbp-48]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp rt_str_concat
  .L1:
  cmp rbx, 1
  jne .L3
  .L1x:
  lea rax, [rip + .Llit_2]
  jmp .L4
  .L3:
  test rbx, rbx
  jne .L5
  .L3x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  jmp .L6
  .L5:
  lea rdi, [rip + .Llit_0]
  add rdi, 8
  mov rsi, rbx
  mov rdx, [rbp-24]
  call rt_trap_case
  .L6:
  .L4:
  .L2:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Model_x46_regText
vuna_Vuna_x46_Target_x46_Native_x46_Model_x46_regText:
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L7:
  mov rax, [rbp-16]
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rbx, [rdx]
  cmp rbx, 15
  jne .L8
  lea rax, [rip + .Llit_4]
  jmp .L9
  .L8:
  cmp rbx, 14
  jne .L10
  .L8x:
  lea rax, [rip + .Llit_5]
  jmp .L11
  .L10:
  cmp rbx, 13
  jne .L12
  .L10x:
  lea rax, [rip + .Llit_6]
  jmp .L13
  .L12:
  cmp rbx, 12
  jne .L14
  .L12x:
  lea rax, [rip + .Llit_7]
  jmp .L15
  .L14:
  cmp rbx, 11
  jne .L16
  .L14x:
  lea rax, [rip + .Llit_8]
  jmp .L17
  .L16:
  cmp rbx, 10
  jne .L18
  .L16x:
  lea rax, [rip + .Llit_9]
  jmp .L19
  .L18:
  cmp rbx, 9
  jne .L20
  .L18x:
  lea rax, [rip + .Llit_10]
  jmp .L21
  .L20:
  cmp rbx, 8
  jne .L22
  .L20x:
  lea rax, [rip + .Llit_11]
  jmp .L23
  .L22:
  cmp rbx, 7
  jne .L24
  .L22x:
  lea rax, [rip + .Llit_12]
  jmp .L25
  .L24:
  cmp rbx, 6
  jne .L26
  .L24x:
  lea rax, [rip + .Llit_13]
  jmp .L27
  .L26:
  cmp rbx, 5
  jne .L28
  .L26x:
  lea rax, [rip + .Llit_14]
  jmp .L29
  .L28:
  cmp rbx, 4
  jne .L30
  .L28x:
  lea rax, [rip + .Llit_15]
  jmp .L31
  .L30:
  cmp rbx, 3
  jne .L32
  .L30x:
  lea rax, [rip + .Llit_16]
  jmp .L33
  .L32:
  cmp rbx, 2
  jne .L34
  .L32x:
  lea rax, [rip + .Llit_17]
  jmp .L35
  .L34:
  cmp rbx, 1
  jne .L36
  .L34x:
  lea rax, [rip + .Llit_18]
  jmp .L37
  .L36:
  test rbx, rbx
  jne .L38
  .L36x:
  lea rax, [rip + .Llit_19]
  jmp .L39
  .L38:
  lea rdi, [rip + .Llit_3]
  add rdi, 8
  mov rsi, rbx
  mov rdx, [rbp-24]
  call rt_trap_case
  .L39:
  .L37:
  .L35:
  .L33:
  .L31:
  .L29:
  .L27:
  .L25:
  .L23:
  .L21:
  .L19:
  .L17:
  .L15:
  .L13:
  .L11:
  .L9:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Model_x46_reg8Text
vuna_Vuna_x46_Target_x46_Native_x46_Model_x46_reg8Text:
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L40:
  mov rax, [rbp-16]
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rbx, [rdx]
  cmp rbx, 15
  jne .L41
  lea rax, [rip + .Llit_21]
  jmp .L42
  .L41:
  cmp rbx, 14
  jne .L43
  .L41x:
  lea rax, [rip + .Llit_22]
  jmp .L44
  .L43:
  cmp rbx, 13
  jne .L45
  .L43x:
  lea rax, [rip + .Llit_23]
  jmp .L46
  .L45:
  cmp rbx, 12
  jne .L47
  .L45x:
  lea rax, [rip + .Llit_24]
  jmp .L48
  .L47:
  cmp rbx, 11
  jne .L49
  .L47x:
  lea rax, [rip + .Llit_25]
  jmp .L50
  .L49:
  cmp rbx, 10
  jne .L51
  .L49x:
  lea rax, [rip + .Llit_26]
  jmp .L52
  .L51:
  cmp rbx, 9
  jne .L53
  .L51x:
  lea rax, [rip + .Llit_27]
  jmp .L54
  .L53:
  cmp rbx, 8
  jne .L55
  .L53x:
  lea rax, [rip + .Llit_28]
  jmp .L56
  .L55:
  cmp rbx, 7
  jne .L57
  .L55x:
  lea rax, [rip + .Llit_29]
  jmp .L58
  .L57:
  cmp rbx, 6
  jne .L59
  .L57x:
  lea rax, [rip + .Llit_30]
  jmp .L60
  .L59:
  cmp rbx, 5
  jne .L61
  .L59x:
  lea rax, [rip + .Llit_31]
  jmp .L62
  .L61:
  cmp rbx, 4
  jne .L63
  .L61x:
  lea rax, [rip + .Llit_32]
  jmp .L64
  .L63:
  cmp rbx, 3
  jne .L65
  .L63x:
  lea rax, [rip + .Llit_33]
  jmp .L66
  .L65:
  cmp rbx, 2
  jne .L67
  .L65x:
  lea rax, [rip + .Llit_34]
  jmp .L68
  .L67:
  cmp rbx, 1
  jne .L69
  .L67x:
  lea rax, [rip + .Llit_35]
  jmp .L70
  .L69:
  test rbx, rbx
  jne .L71
  .L69x:
  lea rax, [rip + .Llit_36]
  jmp .L72
  .L71:
  lea rdi, [rip + .Llit_20]
  add rdi, 8
  mov rsi, rbx
  mov rdx, [rbp-24]
  call rt_trap_case
  .L72:
  .L70:
  .L68:
  .L66:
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
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.section .note.GNU-stack,"",@progbits
