.intel_syntax noprefix
.section .rodata
.Llit_0:
  .quad 1
  .ascii " "
.Llit_1:
  .quad 0
  .ascii ""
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
.globl vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_rigIsErased
vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_rigIsErased:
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
  cmp rbx, 2
  jne .L1
  mov rax, 0
  jmp .L2
  .L1:
  cmp rbx, 1
  jne .L3
  .L1x:
  mov rax, 0
  jmp .L4
  .L3:
  test rbx, rbx
  jne .L5
  .L3x:
  mov rax, 1
  jmp .L6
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
.globl vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_rigIsLinear
vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_rigIsLinear:
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .p2align 4
  .L7:
  mov rdx, [rbp-16]
  mov rax, [rdx]
  mov qword ptr [rbp-32], rax
  cmp qword ptr [rbp-32], 1
  jne .L8
  mov rax, 1
  jmp .L9
  .L8:
  mov rax, 0
  .L9:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_rigAdd
vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_rigAdd:
  push rbp
  mov rbp, rsp
  sub rsp, 96
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L10:
  mov rdx, [rbp-16]
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 1
  jne .L11
  mov rdx, [rbp-24]
  mov rax, [rdx]
  mov qword ptr [rbp-56], rax
  cmp qword ptr [rbp-56], 1
  jne .L13
  call rt_alloc16
  mov qword ptr [rbp-64], rax
  mov rdx, rax
  mov qword ptr [rdx], 2
  mov rax, rdx
  jmp .L14
  .L13:
  cmp qword ptr [rbp-56], 0
  jne .L15
  .L13x:
  mov rax, [rbp-16]
  jmp .L16
  .L15:
  call rt_alloc16
  mov qword ptr [rbp-72], rax
  mov rdx, rax
  mov qword ptr [rdx], 2
  mov rax, rdx
  .L16:
  .L14:
  jmp .L12
  .L11:
  cmp qword ptr [rbp-40], 0
  jne .L17
  .L11x:
  mov rax, [rbp-24]
  jmp .L18
  .L17:
  mov rdx, [rbp-24]
  mov rax, [rdx]
  mov qword ptr [rbp-88], rax
  cmp qword ptr [rbp-88], 0
  jne .L19
  mov rax, [rbp-16]
  jmp .L20
  .L19:
  call rt_alloc16
  mov qword ptr [rbp-96], rax
  mov rdx, rax
  mov qword ptr [rdx], 2
  mov rax, rdx
  .L20:
  .L18:
  .L12:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_rigScale
vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_rigScale:
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 112
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L21:
  mov rdx, [rbp-16]
  mov rbx, [rdx]
  cmp rbx, 2
  jne .L22
  mov rdx, [rbp-24]
  mov rax, [rdx]
  mov qword ptr [rbp-56], rax
  cmp qword ptr [rbp-56], 0
  jne .L24
  call rt_alloc16
  mov qword ptr [rbp-64], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  jmp .L25
  .L24:
  call rt_alloc16
  mov qword ptr [rbp-72], rax
  mov rdx, rax
  mov qword ptr [rdx], 2
  mov rax, rdx
  .L25:
  jmp .L23
  .L22:
  cmp rbx, 1
  jne .L26
  .L22x:
  mov rdx, [rbp-24]
  mov rax, [rdx]
  mov qword ptr [rbp-88], rax
  cmp qword ptr [rbp-88], 0
  jne .L28
  call rt_alloc16
  mov qword ptr [rbp-96], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  jmp .L29
  .L28:
  mov rax, [rbp-24]
  .L29:
  jmp .L27
  .L26:
  test rbx, rbx
  jne .L30
  .L26x:
  call rt_alloc16
  mov qword ptr [rbp-104], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  jmp .L31
  .L30:
  call rt_trap_impossible
  .L31:
  .L27:
  .L23:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_rigJoin
vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_rigJoin:
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 128
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L32:
  mov rdx, [rbp-16]
  mov rbx, [rdx]
  cmp rbx, 2
  jne .L33
  call rt_alloc16
  mov qword ptr [rbp-48], rax
  mov rdx, rax
  mov qword ptr [rdx], 2
  mov rax, rdx
  jmp .L34
  .L33:
  cmp rbx, 1
  jne .L35
  .L33x:
  mov rdx, [rbp-24]
  mov rax, [rdx]
  mov qword ptr [rbp-64], rax
  cmp qword ptr [rbp-64], 2
  jne .L37
  call rt_alloc16
  mov qword ptr [rbp-72], rax
  mov rdx, rax
  mov qword ptr [rdx], 2
  mov rax, rdx
  jmp .L38
  .L37:
  cmp qword ptr [rbp-64], 1
  jne .L39
  .L37x:
  call rt_alloc16
  mov qword ptr [rbp-80], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, rdx
  jmp .L40
  .L39:
  call rt_alloc16
  mov qword ptr [rbp-88], rax
  mov rdx, rax
  mov qword ptr [rdx], 2
  mov rax, rdx
  .L40:
  .L38:
  jmp .L36
  .L35:
  test rbx, rbx
  jne .L41
  .L35x:
  mov rdx, [rbp-24]
  mov rax, [rdx]
  mov qword ptr [rbp-104], rax
  cmp qword ptr [rbp-104], 2
  jne .L43
  call rt_alloc16
  mov qword ptr [rbp-112], rax
  mov rdx, rax
  mov qword ptr [rdx], 2
  mov rax, rdx
  jmp .L44
  .L43:
  cmp qword ptr [rbp-104], 0
  jne .L45
  .L43x:
  call rt_alloc16
  mov qword ptr [rbp-120], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  jmp .L46
  .L45:
  call rt_alloc16
  mov qword ptr [rbp-128], rax
  mov rdx, rax
  mov qword ptr [rdx], 2
  mov rax, rdx
  .L46:
  .L44:
  jmp .L42
  .L41:
  call rt_trap_impossible
  .L42:
  .L36:
  .L34:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_levelToInt
vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_levelToInt:
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  .p2align 4
  .L47:
  mov rax, rdi
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_levelZero
vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_levelZero:
  mov rax, 0
  ret
.globl vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_levelSucc
vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_levelSucc:
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  .p2align 4
  .L48:
  mov rax, rdi
  add rax, 1
  shl rax, 1
  sar rax, 1
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_levelMax
vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_levelMax:
  push rbp
  mov rbp, rsp
  sub rsp, 48
  mov qword ptr [rbp-8], 0
  .p2align 4
  .L49:
  mov qword ptr [rbp-32], rdi
  mov qword ptr [rbp-40], rsi
  cmp rdi, [rbp-40]
  jl .L50
  mov rax, [rbp-32]
  jmp .L51
  .L50:
  mov rax, [rbp-40]
  .L51:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_levelOfInt
vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_levelOfInt:
  push rbp
  mov rbp, rsp
  sub rsp, 16
  mov qword ptr [rbp-8], 0
  .p2align 4
  .L52:
  mov rax, rdi
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_levelEq
vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_levelEq:
  push rbp
  mov rbp, rsp
  sub rsp, 48
  mov qword ptr [rbp-8], 0
  .p2align 4
  .L53:
  mov qword ptr [rbp-32], rdi
  mov rax, rsi
  mov qword ptr [rbp-40], rax
  xor rax, rax
  mov r11, rdi
  mov r10, [rbp-40]
  cmp r11, r10
  sete al
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_levelLt
vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_levelLt:
  push rbp
  mov rbp, rsp
  sub rsp, 48
  mov qword ptr [rbp-8], 0
  .p2align 4
  .L54:
  mov qword ptr [rbp-32], rdi
  mov rax, rsi
  mov qword ptr [rbp-40], rax
  xor rax, rax
  mov r11, rdi
  mov r10, [rbp-40]
  cmp r11, r10
  setl al
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_binderNameOf
vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_binderNameOf:
  push rbp
  mov rbp, rsp
  sub rsp, 48
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .p2align 4
  .L55:
  mov rax, [rbp-16]
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-32], rax
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov rdx, [rbp-24]
  mov rax, [rdx+16]
  mov rax, [rbp-32]
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_binderRigOf
vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_binderRigOf:
  push rbp
  mov rbp, rsp
  sub rsp, 48
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .p2align 4
  .L56:
  mov rax, [rbp-16]
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov qword ptr [rbp-40], rax
  mov rdx, [rbp-24]
  mov rax, [rdx+16]
  mov rax, [rbp-40]
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_binderSpanOf
vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_binderSpanOf:
  push rbp
  mov rbp, rsp
  sub rsp, 48
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .p2align 4
  .L57:
  mov rax, [rbp-16]
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov rdx, [rbp-24]
  mov rax, [rdx+16]
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_binderPair
vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_binderPair:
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
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov rdx, [rbp-24]
  mov rax, [rdx+16]
  mov rax, [rbp-32]
  mov qword ptr [rbp-56], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-64], rax
  mov rdx, rax
  mov rax, [rdx]
  mov rdx, [rbp-64]
  mov rax, [rdx+8]
  mov qword ptr [rbp-80], rax
  mov rdx, [rbp-64]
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
  mov rdx, [rbp-104]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_binderPairs
vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_binderPairs:
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .p2align 4
  .L59:
  lea rax, [rip + vuna_static_vuna_gv_Vuna_x46_Compiler_x46_Core_x46_Term_x46_binderPair_1]
  mov qword ptr [rbp-24], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-32], rax
  mov rdi, [rbp-24]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Base_x46_Data_x46_List_x46_map
.globl vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_binderOfPair
vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_binderOfPair:
  push rbp
  mov rbp, rsp
  sub rsp, 80
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L60:
  mov rax, [rbp-16]
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-32], rax
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov qword ptr [rbp-40], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-48], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-56], rax
  mov rax, [rip + rt_caf_Vuna_x46_Compiler_x46_Base_x46_Source_x46_spanEmpty]
  mov qword ptr [rbp-64], rax
  call rt_alloc32
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-48]
  mov rdx, [rbp-72]
  mov qword ptr [rdx], rax
  mov rax, [rbp-56]
  mov rdx, [rbp-72]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-64]
  mov rdx, [rbp-72]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_bindersOfPairs
vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_bindersOfPairs:
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .p2align 4
  .L61:
  lea rax, [rip + vuna_static_vuna_gv_Vuna_x46_Compiler_x46_Core_x46_Term_x46_binderOfPair_1]
  mov qword ptr [rbp-24], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-32], rax
  mov rdi, [rbp-24]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Base_x46_Data_x46_List_x46_map
.globl vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_defaultFuel
vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_defaultFuel:
  mov rax, 512
  ret
.globl vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_flattenTermAppGo
vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_flattenTermAppGo:
  push rbp
  mov rbp, rsp
  sub rsp, 192
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L62:
  mov rax, [rbp-16]
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 17
  jne .L63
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
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-72], rax
  mov rdx, rax
  mov qword ptr [rdx], 2
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov rdx, [rbp-72]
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
  mov rdx, [rbp-96]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-96], 0
  jmp .L64
  .L63:
  cmp qword ptr [rbp-40], 6
  jne .L65
  .L63x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-104], rax
  mov rdx, [rbp-32]
  mov rax, [rdx+16]
  mov qword ptr [rbp-112], rax
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+24]
  mov qword ptr [rbp-120], rax
  mov rax, [rbp-104]
  mov qword ptr [rbp-16], rax
  mov rax, [rbp-112]
  mov qword ptr [rbp-128], rax
  mov rax, [rbp-120]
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
  mov qword ptr [rbp-152], rdx
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-160], rax
  call rt_alloc32
  mov qword ptr [rbp-168], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-152]
  mov rdx, [rbp-168]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-160]
  mov rdx, [rbp-168]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-24], rdx
  jmp .L62
  .L65:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-176], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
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
  .L66:
  .L64:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_termSizeCap
vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_termSizeCap:
  mov rax, 1000000
  ret
.globl vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_termSizeArgTerms
vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_termSizeArgTerms:
  push rbp
  mov rbp, rsp
  sub rsp, 112
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-112], 0
  mov qword ptr [rbp-72], 0
  mov qword ptr [rbp-16], rdi
  .L67:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-32], rax
  cmp qword ptr [rbp-32], 1
  jne .L68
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
  mov rax, [rdx]
  mov qword ptr [rbp-64], rax
  mov rdx, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov rax, [rdx+8]
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-80], rax
  mov rdi, [rbp-48]
  mov qword ptr [rbp-48], 0
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_termSizeArgTerms
  mov qword ptr [rbp-88], rax
  call rt_alloc32
  mov qword ptr [rbp-96], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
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
  jmp .L69
  .L68:
  cmp qword ptr [rbp-32], 0
  jne .L70
  .L68x:
  call rt_alloc16
  mov qword ptr [rbp-104], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  mov qword ptr [rbp-104], 0
  jmp .L71
  .L70:
  call rt_trap_impossible
  .L71:
  .L69:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_termSizeSlotTerms
vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_termSizeSlotTerms:
  push rbp
  mov rbp, rsp
  sub rsp, 288
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L72:
  mov rax, [rbp-16]
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-32], rax
  cmp qword ptr [rbp-32], 1
  jne .L73
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov qword ptr [rbp-40], rax
  mov qword ptr [rbp-48], rax
  mov rdx, rax
  mov rax, [rdx]
  mov rdx, [rbp-48]
  mov rax, [rdx+8]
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
  cmp qword ptr [rbp-104], 1
  jne .L75
  mov rdx, [rbp-96]
  mov rax, [rdx+8]
  mov qword ptr [rbp-120], rax
  call rt_alloc16
  mov qword ptr [rbp-128], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov qword ptr [rbp-136], rdx
  call rt_alloc32
  mov qword ptr [rbp-144], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-120]
  mov rdx, [rbp-144]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-136]
  mov rdx, [rbp-144]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  jmp .L76
  .L75:
  cmp qword ptr [rbp-104], 0
  jne .L77
  .L75x:
  call rt_alloc16
  mov qword ptr [rbp-152], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  jmp .L78
  .L77:
  call rt_trap_impossible
  .L78:
  .L76:
  mov qword ptr [rbp-160], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-168], rax
  mov rdx, rax
  mov rax, [rdx]
  mov rdx, [rbp-168]
  mov rax, [rdx+8]
  mov qword ptr [rbp-192], rax
  mov rdx, rax
  mov rax, [rdx]
  mov rdx, [rbp-192]
  mov rax, [rdx+8]
  mov qword ptr [rbp-216], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-224], rax
  cmp qword ptr [rbp-224], 1
  jne .L79
  mov rdx, [rbp-216]
  mov rax, [rdx+8]
  mov qword ptr [rbp-240], rax
  call rt_alloc16
  mov qword ptr [rbp-248], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov qword ptr [rbp-256], rdx
  call rt_alloc32
  mov qword ptr [rbp-264], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-240]
  mov rdx, [rbp-264]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-256]
  mov rdx, [rbp-264]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  jmp .L80
  .L79:
  cmp qword ptr [rbp-224], 0
  jne .L81
  .L79x:
  call rt_alloc16
  mov qword ptr [rbp-272], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  jmp .L82
  .L81:
  call rt_trap_impossible
  .L82:
  .L80:
  mov qword ptr [rbp-280], rax
  mov rdi, [rbp-160]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Base_x46_Data_x46_List_x46_append
  .L73:
  cmp qword ptr [rbp-32], 0
  jne .L83
  .L73x:
  call rt_alloc16
  mov qword ptr [rbp-288], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  jmp .L84
  .L83:
  call rt_trap_impossible
  .L84:
  .L74:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_termValueArgTerms
vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_termValueArgTerms:
  push rbp
  mov rbp, rsp
  sub rsp, 112
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-112], 0
  mov qword ptr [rbp-72], 0
  mov qword ptr [rbp-16], rdi
  .L85:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-32], rax
  cmp qword ptr [rbp-32], 1
  jne .L86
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
  mov rax, [rdx]
  mov qword ptr [rbp-64], rax
  mov rdx, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov rax, [rdx+8]
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-80], rax
  mov rdi, [rbp-48]
  mov qword ptr [rbp-48], 0
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_termValueArgTerms
  mov qword ptr [rbp-88], rax
  call rt_alloc32
  mov qword ptr [rbp-96], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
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
  jmp .L87
  .L86:
  cmp qword ptr [rbp-32], 0
  jne .L88
  .L86x:
  call rt_alloc16
  mov qword ptr [rbp-104], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  mov qword ptr [rbp-104], 0
  jmp .L89
  .L88:
  call rt_trap_impossible
  .L89:
  .L87:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_metaLookup
vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_metaLookup:
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .p2align 4
  .L90:
  mov rdi, [rip + rt_caf_Hashable_6a959e8f52297980_Int]
  mov rsi, [rip + rt_caf_Eq_3a1097edcb32d251_Int]
  mov rdx, [rbp-16]
  mov rcx, [rbp-24]
  mov rsp, rbp
  pop rbp
  jmp vuna_Base_x46_Container_x46_HashMap_x46_lookup
.globl vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_solsEmpty
vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_solsEmpty:
  push rbp
  mov rbp, rsp
  sub rsp, 112
  mov qword ptr [rbp-8], 0
  mov rax, [rip + rt_caf_Hashable_6a959e8f52297980_Int]
  mov qword ptr [rbp-16], rax
  mov rax, [rip + rt_caf_Eq_3a1097edcb32d251_Int]
  mov qword ptr [rbp-24], rax
  call rt_alloc16
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  mov qword ptr [rbp-40], rax
  mov rdi, [rbp-16]
  mov rsi, [rbp-24]
  mov rdx, rax
  call vuna_Base_x46_Container_x46_HashMap_x46_fromList
  mov qword ptr [rbp-48], rax
  call rt_alloc16
  mov qword ptr [rbp-56], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov qword ptr [rbp-64], rdx
  mov rax, [rip + rt_caf_Hashable_6a959e8f52297980_Int]
  mov qword ptr [rbp-72], rax
  mov rax, [rip + rt_caf_Eq_3a1097edcb32d251_Int]
  mov qword ptr [rbp-80], rax
  call rt_alloc16
  mov qword ptr [rbp-88], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  mov qword ptr [rbp-96], rax
  mov rdi, [rbp-72]
  mov rsi, [rbp-80]
  mov rdx, rax
  call vuna_Base_x46_Container_x46_HashMap_x46_fromList
  mov qword ptr [rbp-104], rax
  call rt_alloc32
  mov qword ptr [rbp-112], rax
  mov rax, [rbp-48]
  mov rdx, [rbp-112]
  mov qword ptr [rdx], rax
  mov rax, [rbp-64]
  mov rdx, [rbp-112]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-104]
  mov rdx, [rbp-112]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_solsLookup
vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_solsLookup:
  push rbp
  mov rbp, rsp
  sub rsp, 64
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L91:
  mov rax, [rbp-24]
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov rdx, [rbp-32]
  mov rax, [rdx+16]
  mov rdi, [rip + rt_caf_Hashable_6a959e8f52297980_Int]
  mov rsi, [rip + rt_caf_Eq_3a1097edcb32d251_Int]
  mov rdx, [rbp-16]
  mov rcx, [rbp-40]
  mov rsp, rbp
  pop rbp
  jmp vuna_Base_x46_Container_x46_HashMap_x46_lookup
.globl vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_solsCons
vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_solsCons:
  push rbp
  mov rbp, rsp
  sub rsp, 144
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  .L92:
  mov rax, [rbp-32]
  mov qword ptr [rbp-40], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-48], rax
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov qword ptr [rbp-56], rax
  mov rdx, [rbp-40]
  mov rax, [rdx+16]
  mov qword ptr [rbp-64], rax
  mov rdi, [rip + rt_caf_Hashable_6a959e8f52297980_Int]
  mov rsi, [rip + rt_caf_Eq_3a1097edcb32d251_Int]
  mov rdx, [rbp-16]
  mov rcx, [rbp-24]
  mov r8, [rbp-48]
  call vuna_Base_x46_Container_x46_HashMap_x46_insert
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
  mov rdx, [rbp-96]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-104], rdx
  mov rax, [rbp-56]
  mov qword ptr [rbp-112], rax
  call rt_alloc32
  mov qword ptr [rbp-120], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-104]
  mov rdx, [rbp-120]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-112]
  mov rdx, [rbp-120]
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
  mov rdx, [rbp-144]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-136]
  mov rdx, [rbp-144]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_metaScanBound
vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_metaScanBound:
  mov rax, 262144
  ret
.globl vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_globalNameAt
vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_globalNameAt:
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 496
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L93:
  mov rax, [rbp-24]
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov rbx, rax
  cmp rbx, 16
  jne .L94
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov rax, [rbp-16]
  jmp .L95
  .L94:
  cmp rbx, 15
  jne .L96
  .L94x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov rdx, [rbp-32]
  mov rax, [rdx+16]
  mov rdx, [rbp-32]
  mov rax, [rdx+24]
  mov rax, [rbp-16]
  jmp .L97
  .L96:
  cmp rbx, 14
  jne .L98
  .L96x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov rax, [rbp-16]
  jmp .L99
  .L98:
  cmp rbx, 13
  jne .L100
  .L98x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov rax, [rbp-16]
  jmp .L101
  .L100:
  cmp rbx, 12
  jne .L102
  .L100x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov rax, [rbp-16]
  jmp .L103
  .L102:
  cmp rbx, 9
  jne .L104
  .L102x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov rdx, [rbp-32]
  mov rax, [rdx+16]
  mov rax, [rbp-16]
  jmp .L105
  .L104:
  cmp rbx, 11
  jne .L106
  .L104x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov rdx, [rbp-32]
  mov rax, [rdx+16]
  mov rdx, [rbp-32]
  mov rax, [rdx+24]
  mov rdx, [rbp-32]
  mov rax, [rdx+32]
  mov rdx, [rbp-32]
  mov rax, [rdx+40]
  mov rax, [rbp-16]
  jmp .L107
  .L106:
  cmp rbx, 10
  jne .L108
  .L106x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov rdx, [rbp-32]
  mov rax, [rdx+16]
  mov rdx, [rbp-32]
  mov rax, [rdx+24]
  mov rdx, [rbp-32]
  mov rax, [rdx+32]
  mov rdx, [rbp-32]
  mov rax, [rdx+40]
  mov rax, [rbp-16]
  jmp .L109
  .L108:
  cmp rbx, 8
  jne .L110
  .L108x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov rdx, [rbp-32]
  mov rax, [rdx+16]
  mov rax, [rbp-16]
  jmp .L111
  .L110:
  cmp rbx, 18
  jne .L112
  .L110x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov rax, [rbp-16]
  jmp .L113
  .L112:
  cmp rbx, 7
  jne .L114
  .L112x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov rdx, [rbp-32]
  mov rax, [rdx+16]
  mov rax, [rbp-16]
  jmp .L115
  .L114:
  cmp rbx, 6
  jne .L116
  .L114x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov rdx, [rbp-32]
  mov rax, [rdx+16]
  mov rdx, [rbp-32]
  mov rax, [rdx+24]
  mov rax, [rbp-16]
  jmp .L117
  .L116:
  cmp rbx, 5
  jne .L118
  .L116x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov rdx, [rbp-32]
  mov rax, [rdx+16]
  mov rdx, [rbp-32]
  mov rax, [rdx+24]
  mov rdx, [rbp-32]
  mov rax, [rdx+32]
  mov rdx, [rbp-32]
  mov rax, [rdx+40]
  mov rax, [rbp-16]
  jmp .L119
  .L118:
  cmp rbx, 4
  jne .L120
  .L118x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov rdx, [rbp-32]
  mov rax, [rdx+16]
  mov rdx, [rbp-32]
  mov rax, [rdx+24]
  mov rdx, [rbp-32]
  mov rax, [rdx+32]
  mov rdx, [rbp-32]
  mov rax, [rdx+40]
  mov rax, [rbp-16]
  jmp .L121
  .L120:
  cmp rbx, 3
  jne .L122
  .L120x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov rax, [rbp-16]
  jmp .L123
  .L122:
  cmp rbx, 1
  jne .L124
  .L122x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov rax, [rbp-16]
  jmp .L125
  .L124:
  test rbx, rbx
  jne .L126
  .L124x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov rdx, [rbp-32]
  mov rax, [rdx+16]
  mov rdx, [rbp-32]
  mov rax, [rdx+24]
  mov rax, [rbp-16]
  jmp .L127
  .L126:
  cmp rbx, 17
  jne .L128
  .L126x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-384], rax
  mov rdx, [rbp-32]
  mov rax, [rdx+16]
  mov rax, [rbp-16]
  mov qword ptr [rbp-400], rax
  mov rax, [rbp-384]
  mov qword ptr [rbp-408], rax
  call rt_alloc16
  mov qword ptr [rbp-416], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov qword ptr [rbp-424], rdx
  call rt_alloc32
  mov qword ptr [rbp-432], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-408]
  mov rdx, [rbp-432]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-424]
  mov rdx, [rbp-432]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-440], rax
  mov rdi, [rbp-400]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Base_x46_Data_x46_List_x46_append
  .L128:
  cmp rbx, 2
  jne .L130
  .L128x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-448], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-456], rax
  mov rax, [rbp-448]
  mov qword ptr [rbp-464], rax
  call rt_alloc16
  mov qword ptr [rbp-472], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov qword ptr [rbp-480], rdx
  call rt_alloc32
  mov qword ptr [rbp-488], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-464]
  mov rdx, [rbp-488]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-480]
  mov rdx, [rbp-488]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-496], rax
  mov rdi, [rbp-456]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Base_x46_Data_x46_List_x46_append
  .L130:
  call rt_trap_impossible
  .L131:
  .L129:
  .L127:
  .L125:
  .L123:
  .L121:
  .L119:
  .L117:
  .L115:
  .L113:
  .L111:
  .L109:
  .L107:
  .L105:
  .L103:
  .L101:
  .L99:
  .L97:
  .L95:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_defLookup
vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_defLookup:
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .p2align 4
  .L132:
  mov rdi, [rip + rt_caf_Hashable_6a959e8f52297980_String]
  mov rsi, [rip + rt_caf_Eq_3a1097edcb32d251_String]
  mov rdx, [rbp-16]
  mov rcx, [rbp-24]
  mov rsp, rbp
  pop rbp
  jmp vuna_Base_x46_Container_x46_HashMap_x46_lookup
.globl vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_metaAt
vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_metaAt:
  push rbp
  mov rbp, rsp
  sub rsp, 64
  mov qword ptr [rbp-8], 0
  mov rax, rsi
  mov qword ptr [rbp-32], rdx
  .L133:
  mov rax, [rbp-32]
  mov qword ptr [rbp-40], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-48], rax
  cmp qword ptr [rbp-48], 1
  jne .L134
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov qword ptr [rbp-56], rax
  xor rax, rax
  mov r11, rdi
  mov r10, [rbp-56]
  cmp r11, r10
  sete al
  jmp .L135
  .L134:
  mov rax, 0
  .L135:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_lamMarkOf
vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_lamMarkOf:
  push rbp
  mov rbp, rsp
  sub rsp, 80
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L136:
  mov rax, [rbp-16]
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-32], rax
  cmp qword ptr [rbp-32], 1
  jne .L137
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov qword ptr [rbp-48], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-56], rax
  mov rdx, [rbp-48]
  mov rax, [rdx+8]
  mov rax, [rbp-56]
  jmp .L138
  .L137:
  cmp qword ptr [rbp-32], 0
  jne .L139
  .L137x:
  call rt_alloc16
  mov qword ptr [rbp-72], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  jmp .L140
  .L139:
  call rt_trap_impossible
  .L140:
  .L138:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_lamBinderTyOf
vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_lamBinderTyOf:
  push rbp
  mov rbp, rsp
  sub rsp, 144
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L141:
  mov rax, [rbp-16]
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-32], rax
  cmp qword ptr [rbp-32], 1
  jne .L142
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov qword ptr [rbp-48], rax
  mov rdx, rax
  mov rax, [rdx]
  mov rdx, [rbp-48]
  mov rax, [rdx+8]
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
  jmp .L143
  .L142:
  cmp qword ptr [rbp-32], 0
  jne .L144
  .L142x:
  call rt_alloc16
  mov qword ptr [rbp-88], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  jmp .L145
  .L144:
  call rt_trap_impossible
  .L145:
  .L143:
  mov qword ptr [rbp-96], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-104], rax
  cmp qword ptr [rbp-104], 0
  jne .L146
  call rt_alloc16
  mov qword ptr [rbp-112], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  jmp .L147
  .L146:
  cmp qword ptr [rbp-104], 1
  jne .L148
  .L146x:
  mov rdx, [rbp-96]
  mov rax, [rdx+8]
  mov qword ptr [rbp-128], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-136], rax
  mov rdx, [rbp-128]
  mov rax, [rdx+8]
  mov rax, [rbp-136]
  jmp .L149
  .L148:
  call rt_trap_impossible
  .L149:
  .L147:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_lamResultTyOf
vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_lamResultTyOf:
  push rbp
  mov rbp, rsp
  sub rsp, 144
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L150:
  mov rax, [rbp-16]
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-32], rax
  cmp qword ptr [rbp-32], 1
  jne .L151
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov qword ptr [rbp-48], rax
  mov rdx, rax
  mov rax, [rdx]
  mov rdx, [rbp-48]
  mov rax, [rdx+8]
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
  jmp .L152
  .L151:
  cmp qword ptr [rbp-32], 0
  jne .L153
  .L151x:
  call rt_alloc16
  mov qword ptr [rbp-88], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  jmp .L154
  .L153:
  call rt_trap_impossible
  .L154:
  .L152:
  mov qword ptr [rbp-96], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-104], rax
  cmp qword ptr [rbp-104], 0
  jne .L155
  call rt_alloc16
  mov qword ptr [rbp-112], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  jmp .L156
  .L155:
  cmp qword ptr [rbp-104], 1
  jne .L157
  .L155x:
  mov rdx, [rbp-96]
  mov rax, [rdx+8]
  mov qword ptr [rbp-128], rax
  mov rdx, rax
  mov rax, [rdx]
  mov rdx, [rbp-128]
  mov rax, [rdx+8]
  jmp .L158
  .L157:
  call rt_trap_impossible
  .L158:
  .L156:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_lamTyOf
vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_lamTyOf:
  push rbp
  mov rbp, rsp
  sub rsp, 208
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L159:
  mov rdx, [rbp-16]
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 0
  jne .L160
  mov rdx, [rbp-24]
  mov rax, [rdx]
  mov qword ptr [rbp-56], rax
  cmp qword ptr [rbp-56], 0
  jne .L162
  call rt_alloc16
  mov qword ptr [rbp-64], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  jmp .L163
  .L162:
  call rt_alloc16
  mov qword ptr [rbp-72], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov qword ptr [rbp-80], rdx
  mov rax, [rbp-16]
  mov qword ptr [rbp-88], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-96], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-104], rax
  mov rax, [rbp-88]
  mov rdx, [rbp-104]
  mov qword ptr [rdx], rax
  mov rax, [rbp-96]
  mov rdx, [rbp-104]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-112], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-120], rax
  mov rax, [rbp-80]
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
  .L163:
  jmp .L161
  .L160:
  call rt_alloc16
  mov qword ptr [rbp-144], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov qword ptr [rbp-152], rdx
  mov rax, [rbp-16]
  mov qword ptr [rbp-160], rax
  mov rax, [rbp-24]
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
  mov rax, [rbp-152]
  mov rdx, [rbp-192]
  mov qword ptr [rdx], rax
  mov rax, [rbp-184]
  mov rdx, [rbp-192]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-200], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-208], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-200]
  mov rdx, [rbp-208]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  .L161:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_markLamLinear
vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_markLamLinear:
  push rbp
  mov rbp, rsp
  sub rsp, 208
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L164:
  mov rax, [rbp-16]
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-32], rax
  cmp qword ptr [rbp-32], 1
  jne .L165
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov qword ptr [rbp-48], rax
  mov rdx, rax
  mov rax, [rdx]
  mov rdx, [rbp-48]
  mov rax, [rdx+8]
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
  jmp .L166
  .L165:
  cmp qword ptr [rbp-32], 0
  jne .L167
  .L165x:
  call rt_alloc16
  mov qword ptr [rbp-88], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  jmp .L168
  .L167:
  call rt_trap_impossible
  .L168:
  .L166:
  mov qword ptr [rbp-96], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-104], rax
  cmp qword ptr [rbp-104], 0
  jne .L169
  call rt_alloc16
  mov qword ptr [rbp-112], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov qword ptr [rbp-120], rdx
  call rt_alloc16
  mov qword ptr [rbp-128], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov qword ptr [rbp-136], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-144], rax
  mov rax, [rbp-120]
  mov rdx, [rbp-144]
  mov qword ptr [rdx], rax
  mov rax, [rbp-136]
  mov rdx, [rbp-144]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L170
  .L169:
  cmp qword ptr [rbp-104], 1
  jne .L171
  .L169x:
  mov rdx, [rbp-96]
  mov rax, [rdx+8]
  jmp .L172
  .L171:
  call rt_trap_impossible
  .L172:
  .L170:
  mov qword ptr [rbp-160], rax
  call rt_alloc16
  mov qword ptr [rbp-168], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov qword ptr [rbp-176], rdx
  mov rax, [rbp-160]
  mov qword ptr [rbp-184], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-192], rax
  mov rax, [rbp-176]
  mov rdx, [rbp-192]
  mov qword ptr [rdx], rax
  mov rax, [rbp-184]
  mov rdx, [rbp-192]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-200], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-208], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-200]
  mov rdx, [rbp-208]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_gv_Vuna_x46_Compiler_x46_Core_x46_Term_x46_substMetasAlt
vuna_gv_Vuna_x46_Compiler_x46_Core_x46_Term_x46_substMetasAlt:
  mov rdi, rsi
  mov rsi, rdx
  mov rdx, rcx
  mov rcx, r8
  jmp vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_substMetasAlt
.globl vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_substMetasFuel
vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_substMetasFuel:
  push rbx
  push r12
  push rbp
  mov rbp, rsp
  sub rsp, 1408
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-1408], 0
  mov qword ptr [rbp-1400], 0
  mov qword ptr [rbp-1392], 0
  mov qword ptr [rbp-1384], 0
  mov qword ptr [rbp-1376], 0
  mov qword ptr [rbp-1368], 0
  mov qword ptr [rbp-1360], 0
  mov qword ptr [rbp-1352], 0
  mov qword ptr [rbp-1344], 0
  mov qword ptr [rbp-1336], 0
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-16], 0
  mov r12, rdi
  mov qword ptr [rbp-24], rsi
  mov rbx, rdx
  mov qword ptr [rbp-40], rcx
  .L173:
  test r12, r12
  jg .L174
  .L173x:
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  jmp .L175
  .L174:
  mov rax, [rbp-40]
  mov qword ptr [rbp-48], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-56], rax
  cmp qword ptr [rbp-56], 1
  jne .L176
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
  jne .L178
  mov rsi, [rbp-80]
  mov rdx, [rbp-88]
  mov rdi, [rbp-72]
  mov r11, [rdi]
  call r11
  jmp .L179
  .L178:
  mov rax, [rbp-88]
  push rax
  mov rax, [rbp-80]
  push rax
  mov rdx, rsp
  mov rsi, 2
  mov rdi, [rbp-72]
  call rt_apply
  add rsp, 16
  .L179:
  mov qword ptr [rbp-96], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-104], rax
  cmp qword ptr [rbp-104], 0
  jne .L180
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  jmp .L181
  .L180:
  cmp qword ptr [rbp-104], 1
  jne .L182
  .L180x:
  mov rdx, [rbp-96]
  mov qword ptr [rbp-96], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-112], rax
  sub r12, 1
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], rax
  mov rax, [rbp-112]
  mov qword ptr [rbp-40], rax
  jmp .L173
  .L182:
  call rt_trap_impossible
  .L183:
  .L181:
  jmp .L177
  .L176:
  cmp qword ptr [rbp-56], 4
  jne .L184
  .L176x:
  mov rdx, [rbp-48]
  mov rax, [rdx+8]
  mov qword ptr [rbp-120], rax
  mov rdx, [rbp-48]
  mov rax, [rdx+16]
  mov qword ptr [rbp-128], rax
  mov rdx, [rbp-48]
  mov rax, [rdx+24]
  mov qword ptr [rbp-136], rax
  mov rdx, [rbp-48]
  mov rax, [rdx+32]
  mov qword ptr [rbp-144], rax
  mov rdx, [rbp-48]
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
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_substMetasFuel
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
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_substMetasFuel
  mov qword ptr [rbp-256], rax
  mov rdi, 48
  call rt_alloc_fast
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-264], rax
  mov rdx, rax
  mov qword ptr [rdx], 4
  mov rax, [rbp-160]
  mov qword ptr [rbp-160], 0
  mov rdx, [rbp-264]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-168]
  mov rdx, [rbp-264]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-176]
  mov qword ptr [rbp-176], 0
  mov rdx, [rbp-264]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-216]
  mov qword ptr [rbp-216], 0
  mov rdx, [rbp-264]
  mov qword ptr [rdx+32], rax
  mov rax, [rbp-256]
  mov qword ptr [rbp-256], 0
  mov rdx, [rbp-264]
  mov qword ptr [rdx+40], rax
  mov rax, rdx
  mov qword ptr [rbp-264], 0
  jmp .L185
  .L184:
  cmp qword ptr [rbp-56], 5
  jne .L186
  .L184x:
  mov rdx, [rbp-48]
  mov rax, [rdx+8]
  mov qword ptr [rbp-272], rax
  mov rdx, [rbp-48]
  mov rax, [rdx+16]
  mov qword ptr [rbp-280], rax
  mov rdx, [rbp-48]
  mov rax, [rdx+24]
  mov qword ptr [rbp-288], rax
  mov rdx, [rbp-48]
  mov rax, [rdx+32]
  mov qword ptr [rbp-296], rax
  mov rdx, [rbp-48]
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
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_substMetasSlot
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
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_substMetasFuel
  mov qword ptr [rbp-408], rax
  mov rdi, 48
  call rt_alloc_fast
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-416], rax
  mov rdx, rax
  mov qword ptr [rdx], 5
  mov rax, [rbp-312]
  mov qword ptr [rbp-312], 0
  mov rdx, [rbp-416]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-320]
  mov qword ptr [rbp-320], 0
  mov rdx, [rbp-416]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-360]
  mov qword ptr [rbp-360], 0
  mov rdx, [rbp-416]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-368]
  mov qword ptr [rbp-368], 0
  mov rdx, [rbp-416]
  mov qword ptr [rdx+32], rax
  mov rax, [rbp-408]
  mov qword ptr [rbp-408], 0
  mov rdx, [rbp-416]
  mov qword ptr [rdx+40], rax
  mov rax, rdx
  mov qword ptr [rbp-416], 0
  jmp .L187
  .L186:
  cmp qword ptr [rbp-56], 6
  jne .L188
  .L186x:
  mov rdx, [rbp-48]
  mov rax, [rdx+8]
  mov qword ptr [rbp-424], rax
  mov rdx, [rbp-48]
  mov rax, [rdx+16]
  mov qword ptr [rbp-432], rax
  mov rdx, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rax, [rdx+24]
  mov qword ptr [rbp-440], rax
  mov rax, r12
  sub rax, 1
  mov qword ptr [rbp-448], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-456], rax
  mov rax, rbx
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-464], rax
  mov rax, [rbp-424]
  mov qword ptr [rbp-424], 0
  mov qword ptr [rbp-472], rax
  mov rdi, [rbp-448]
  mov rsi, [rbp-456]
  mov qword ptr [rbp-456], 0
  mov rdx, [rbp-464]
  mov rcx, rax
  mov qword ptr [rbp-472], 0
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_substMetasFuel
  mov qword ptr [rbp-480], rax
  mov rax, r12
  sub rax, 1
  mov qword ptr [rbp-488], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-496], rax
  mov rax, rbx
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-504], rax
  mov rax, [rbp-432]
  mov qword ptr [rbp-432], 0
  mov qword ptr [rbp-512], rax
  mov rdi, [rbp-488]
  mov rsi, [rbp-496]
  mov qword ptr [rbp-496], 0
  mov rdx, [rbp-504]
  mov rcx, rax
  mov qword ptr [rbp-512], 0
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_substMetasFuel
  mov qword ptr [rbp-520], rax
  mov rax, [rbp-440]
  mov qword ptr [rbp-440], 0
  mov qword ptr [rbp-528], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-536], rax
  mov rdx, rax
  mov qword ptr [rdx], 6
  mov rax, [rbp-480]
  mov qword ptr [rbp-480], 0
  mov rdx, [rbp-536]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-520]
  mov qword ptr [rbp-520], 0
  mov rdx, [rbp-536]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-528]
  mov qword ptr [rbp-528], 0
  mov rdx, [rbp-536]
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  mov qword ptr [rbp-536], 0
  jmp .L189
  .L188:
  cmp qword ptr [rbp-56], 7
  jne .L190
  .L188x:
  mov rdx, [rbp-48]
  mov rax, [rdx+8]
  mov qword ptr [rbp-544], rax
  mov rdx, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-552], rax
  mov rax, [rbp-544]
  mov qword ptr [rbp-544], 0
  mov qword ptr [rbp-560], rax
  mov rax, r12
  sub rax, 1
  mov qword ptr [rbp-568], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-576], rax
  mov rax, rbx
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-584], rax
  mov rax, [rbp-552]
  mov qword ptr [rbp-552], 0
  mov qword ptr [rbp-592], rax
  mov rdi, [rbp-568]
  mov rsi, [rbp-576]
  mov qword ptr [rbp-576], 0
  mov rdx, [rbp-584]
  mov rcx, rax
  mov qword ptr [rbp-592], 0
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_substMetasArgs
  mov qword ptr [rbp-600], rax
  call rt_alloc32
  mov qword ptr [rbp-608], rax
  mov rdx, rax
  mov qword ptr [rdx], 7
  mov rax, [rbp-560]
  mov qword ptr [rbp-560], 0
  mov rdx, [rbp-608]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-600]
  mov qword ptr [rbp-600], 0
  mov rdx, [rbp-608]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-608], 0
  jmp .L191
  .L190:
  cmp qword ptr [rbp-56], 8
  jne .L192
  .L190x:
  mov rdx, [rbp-48]
  mov rax, [rdx+8]
  mov qword ptr [rbp-616], rax
  mov rdx, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-624], rax
  mov rax, [rbp-616]
  mov qword ptr [rbp-616], 0
  mov qword ptr [rbp-632], rax
  mov rax, r12
  sub rax, 1
  mov qword ptr [rbp-640], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-648], rax
  mov rax, rbx
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-656], rax
  mov rax, [rbp-624]
  mov qword ptr [rbp-624], 0
  mov qword ptr [rbp-664], rax
  mov rdi, [rbp-640]
  mov rsi, [rbp-648]
  mov qword ptr [rbp-648], 0
  mov rdx, [rbp-656]
  mov rcx, rax
  mov qword ptr [rbp-664], 0
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_substMetasArgs
  mov qword ptr [rbp-672], rax
  call rt_alloc32
  mov qword ptr [rbp-680], rax
  mov rdx, rax
  mov qword ptr [rdx], 8
  mov rax, [rbp-632]
  mov qword ptr [rbp-632], 0
  mov rdx, [rbp-680]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-672]
  mov qword ptr [rbp-672], 0
  mov rdx, [rbp-680]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-680], 0
  jmp .L193
  .L192:
  cmp qword ptr [rbp-56], 17
  jne .L194
  .L192x:
  mov rdx, [rbp-48]
  mov rax, [rdx+8]
  mov qword ptr [rbp-688], rax
  mov rdx, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-696], rax
  mov rax, [rbp-688]
  mov qword ptr [rbp-688], 0
  mov qword ptr [rbp-704], rax
  mov rax, r12
  sub rax, 1
  mov qword ptr [rbp-712], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-720], rax
  mov rax, rbx
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-728], rax
  mov rax, [rbp-696]
  mov qword ptr [rbp-696], 0
  mov qword ptr [rbp-736], rax
  mov rdi, [rbp-712]
  mov rsi, [rbp-720]
  mov qword ptr [rbp-720], 0
  mov rdx, [rbp-728]
  mov rcx, rax
  mov qword ptr [rbp-736], 0
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_substMetasArgs
  mov qword ptr [rbp-744], rax
  call rt_alloc32
  mov qword ptr [rbp-752], rax
  mov rdx, rax
  mov qword ptr [rdx], 17
  mov rax, [rbp-704]
  mov qword ptr [rbp-704], 0
  mov rdx, [rbp-752]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-744]
  mov qword ptr [rbp-744], 0
  mov rdx, [rbp-752]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-752], 0
  jmp .L195
  .L194:
  cmp qword ptr [rbp-56], 10
  jne .L196
  .L194x:
  mov rdx, [rbp-48]
  mov rax, [rdx+8]
  mov qword ptr [rbp-760], rax
  mov rdx, [rbp-48]
  mov rax, [rdx+16]
  mov qword ptr [rbp-768], rax
  mov rdx, [rbp-48]
  mov rax, [rdx+24]
  mov qword ptr [rbp-776], rax
  mov rdx, [rbp-48]
  mov rax, [rdx+32]
  mov qword ptr [rbp-784], rax
  mov rdx, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rax, [rdx+40]
  mov qword ptr [rbp-792], rax
  mov rax, r12
  sub rax, 1
  mov qword ptr [rbp-800], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-808], rax
  mov rax, rbx
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-816], rax
  mov rax, [rbp-760]
  mov qword ptr [rbp-760], 0
  mov qword ptr [rbp-824], rax
  mov rdi, [rbp-800]
  mov rsi, [rbp-808]
  mov qword ptr [rbp-808], 0
  mov rdx, [rbp-816]
  mov rcx, rax
  mov qword ptr [rbp-824], 0
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_substMetasFuel
  mov qword ptr [rbp-832], rax
  mov rax, [rbp-768]
  mov qword ptr [rbp-768], 0
  mov qword ptr [rbp-840], rax
  mov rax, [rbp-776]
  mov qword ptr [rbp-776], 0
  mov qword ptr [rbp-848], rax
  mov rax, [rbp-784]
  mov qword ptr [rbp-856], rax
  mov rax, [rbp-792]
  mov qword ptr [rbp-864], rax
  mov rdi, 48
  call rt_alloc_fast
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-872], rax
  mov rdx, rax
  mov qword ptr [rdx], 10
  mov rax, [rbp-832]
  mov qword ptr [rbp-832], 0
  mov rdx, [rbp-872]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-840]
  mov qword ptr [rbp-840], 0
  mov rdx, [rbp-872]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-848]
  mov qword ptr [rbp-848], 0
  mov rdx, [rbp-872]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-856]
  mov rdx, [rbp-872]
  mov qword ptr [rdx+32], rax
  mov rax, [rbp-864]
  mov rdx, [rbp-872]
  mov qword ptr [rdx+40], rax
  mov rax, rdx
  mov qword ptr [rbp-872], 0
  jmp .L197
  .L196:
  cmp qword ptr [rbp-56], 11
  jne .L198
  .L196x:
  mov rdx, [rbp-48]
  mov rax, [rdx+8]
  mov qword ptr [rbp-880], rax
  mov rdx, [rbp-48]
  mov rax, [rdx+16]
  mov qword ptr [rbp-888], rax
  mov rdx, [rbp-48]
  mov rax, [rdx+24]
  mov qword ptr [rbp-896], rax
  mov rdx, [rbp-48]
  mov rax, [rdx+32]
  mov qword ptr [rbp-904], rax
  mov rdx, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rax, [rdx+40]
  mov qword ptr [rbp-912], rax
  mov rax, r12
  sub rax, 1
  mov qword ptr [rbp-920], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-928], rax
  mov rax, rbx
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-936], rax
  mov rax, [rbp-880]
  mov qword ptr [rbp-880], 0
  mov qword ptr [rbp-944], rax
  mov rdi, [rbp-920]
  mov rsi, [rbp-928]
  mov qword ptr [rbp-928], 0
  mov rdx, [rbp-936]
  mov rcx, rax
  mov qword ptr [rbp-944], 0
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_substMetasFuel
  mov qword ptr [rbp-952], rax
  mov rax, [rbp-888]
  mov qword ptr [rbp-888], 0
  mov qword ptr [rbp-960], rax
  mov rax, [rbp-896]
  mov qword ptr [rbp-968], rax
  mov rax, [rbp-904]
  mov qword ptr [rbp-904], 0
  mov qword ptr [rbp-976], rax
  mov rax, r12
  sub rax, 1
  mov qword ptr [rbp-984], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-992], rax
  mov rax, rbx
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-1000], rax
  mov rdi, [rbp-896]
  mov qword ptr [rbp-896], 0
  call vuna_Base_x46_Data_x46_List_x46_lengthInt
  mov qword ptr [rbp-1008], rax
  mov rdi, rax
  mov qword ptr [rbp-1008], 0
  call rt_nat_from_int
  mov qword ptr [rbp-1016], rax
  mov rdi, rax
  call rt_nat_to_int
  mov qword ptr [rbp-1024], rax
  mov rdi, [rbp-1000]
  mov rsi, rax
  call rt_add
  mov qword ptr [rbp-1032], rax
  mov rax, [rbp-912]
  mov qword ptr [rbp-912], 0
  mov qword ptr [rbp-1040], rax
  mov rdi, [rbp-984]
  mov rsi, [rbp-992]
  mov qword ptr [rbp-992], 0
  mov rdx, [rbp-1032]
  mov rcx, rax
  mov qword ptr [rbp-1040], 0
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_substMetasFuel
  mov qword ptr [rbp-1048], rax
  mov rdi, 48
  call rt_alloc_fast
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-1056], rax
  mov rdx, rax
  mov qword ptr [rdx], 11
  mov rax, [rbp-952]
  mov qword ptr [rbp-952], 0
  mov rdx, [rbp-1056]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-960]
  mov qword ptr [rbp-960], 0
  mov rdx, [rbp-1056]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-968]
  mov qword ptr [rbp-968], 0
  mov rdx, [rbp-1056]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-976]
  mov qword ptr [rbp-976], 0
  mov rdx, [rbp-1056]
  mov qword ptr [rdx+32], rax
  mov rax, [rbp-1048]
  mov qword ptr [rbp-1048], 0
  mov rdx, [rbp-1056]
  mov qword ptr [rdx+40], rax
  mov rax, rdx
  mov qword ptr [rbp-1056], 0
  jmp .L199
  .L198:
  cmp qword ptr [rbp-56], 9
  jne .L200
  .L198x:
  mov rdx, [rbp-48]
  mov rax, [rdx+8]
  mov qword ptr [rbp-1064], rax
  mov rdx, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-1072], rax
  mov rax, r12
  sub rax, 1
  mov qword ptr [rbp-1080], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-1088], rax
  mov rax, rbx
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-1096], rax
  mov rax, [rbp-1064]
  mov qword ptr [rbp-1064], 0
  mov qword ptr [rbp-1104], rax
  mov rdi, [rbp-1080]
  mov rsi, [rbp-1088]
  mov qword ptr [rbp-1088], 0
  mov rdx, [rbp-1096]
  mov rcx, rax
  mov qword ptr [rbp-1104], 0
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_substMetasFuel
  mov qword ptr [rbp-1112], rax
  lea rax, [rip + vuna_static_vuna_gv_Vuna_x46_Compiler_x46_Core_x46_Term_x46_substMetasAlt_4]
  mov qword ptr [rbp-1120], rax
  mov rax, r12
  sub rax, 1
  mov qword ptr [rbp-1128], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-1136], rax
  mov rax, rbx
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-1144], rax
  mov rax, [rbp-1120]
  mov rax, [rax+8]
  cmp rax, 3
  jne .L202
  mov rsi, [rbp-1128]
  mov rdx, [rbp-1136]
  mov qword ptr [rbp-1136], 0
  mov rcx, [rbp-1144]
  mov rdi, [rbp-1120]
  mov qword ptr [rbp-1120], 0
  mov r11, [rdi]
  call r11
  jmp .L203
  .L202:
  sub rsp, 8
  mov rax, [rbp-1144]
  push rax
  mov rax, [rbp-1136]
  push rax
  mov rax, [rbp-1128]
  push rax
  mov rdx, rsp
  mov rsi, 3
  mov rdi, [rbp-1120]
  call rt_apply
  add rsp, 32
  .L203:
  mov qword ptr [rbp-1152], rax
  mov rax, [rbp-1072]
  mov qword ptr [rbp-1072], 0
  mov qword ptr [rbp-1160], rax
  mov rdi, [rbp-1152]
  mov qword ptr [rbp-1152], 0
  mov rsi, rax
  mov qword ptr [rbp-1160], 0
  call vuna_Base_x46_Data_x46_List_x46_map
  mov qword ptr [rbp-1168], rax
  call rt_alloc32
  mov qword ptr [rbp-1176], rax
  mov rdx, rax
  mov qword ptr [rdx], 9
  mov rax, [rbp-1112]
  mov qword ptr [rbp-1112], 0
  mov rdx, [rbp-1176]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1168]
  mov qword ptr [rbp-1168], 0
  mov rdx, [rbp-1176]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-1176], 0
  jmp .L201
  .L200:
  cmp qword ptr [rbp-56], 15
  jne .L204
  .L200x:
  mov rdx, [rbp-48]
  mov rax, [rdx+8]
  mov qword ptr [rbp-1184], rax
  mov rdx, [rbp-48]
  mov rax, [rdx+16]
  mov qword ptr [rbp-1192], rax
  mov rdx, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rax, [rdx+24]
  mov qword ptr [rbp-1200], rax
  mov rax, r12
  sub rax, 1
  mov qword ptr [rbp-1208], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-1216], rax
  mov rax, rbx
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-1224], rax
  mov rax, [rbp-1184]
  mov qword ptr [rbp-1184], 0
  mov qword ptr [rbp-1232], rax
  mov rdi, [rbp-1208]
  mov rsi, [rbp-1216]
  mov qword ptr [rbp-1216], 0
  mov rdx, [rbp-1224]
  mov rcx, rax
  mov qword ptr [rbp-1232], 0
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_substMetasFuel
  mov qword ptr [rbp-1240], rax
  mov rax, r12
  sub rax, 1
  mov qword ptr [rbp-1248], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-1256], rax
  mov rax, rbx
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-1264], rax
  mov rax, [rbp-1192]
  mov qword ptr [rbp-1192], 0
  mov qword ptr [rbp-1272], rax
  mov rdi, [rbp-1248]
  mov rsi, [rbp-1256]
  mov qword ptr [rbp-1256], 0
  mov rdx, [rbp-1264]
  mov rcx, rax
  mov qword ptr [rbp-1272], 0
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_substMetasFuel
  mov qword ptr [rbp-1280], rax
  mov rax, r12
  sub rax, 1
  mov qword ptr [rbp-1288], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-1296], rax
  mov rax, rbx
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-1304], rax
  mov rax, [rbp-1200]
  mov qword ptr [rbp-1200], 0
  mov qword ptr [rbp-1312], rax
  mov rdi, [rbp-1288]
  mov rsi, [rbp-1296]
  mov qword ptr [rbp-1296], 0
  mov rdx, [rbp-1304]
  mov rcx, rax
  mov qword ptr [rbp-1312], 0
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_substMetasFuel
  mov qword ptr [rbp-1320], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-1328], rax
  mov rdx, rax
  mov qword ptr [rdx], 15
  mov rax, [rbp-1240]
  mov qword ptr [rbp-1240], 0
  mov rdx, [rbp-1328]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1280]
  mov qword ptr [rbp-1280], 0
  mov rdx, [rbp-1328]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-1320]
  mov qword ptr [rbp-1320], 0
  mov rdx, [rbp-1328]
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  mov qword ptr [rbp-1328], 0
  jmp .L205
  .L204:
  cmp qword ptr [rbp-56], 12
  jne .L206
  .L204x:
  mov rdx, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rax, [rdx+8]
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  jmp .L207
  .L206:
  cmp qword ptr [rbp-56], 18
  jne .L208
  .L206x:
  mov rdx, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rax, [rdx+8]
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  jmp .L209
  .L208:
  cmp qword ptr [rbp-56], 13
  jne .L210
  .L208x:
  mov rdx, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rax, [rdx+8]
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  jmp .L211
  .L210:
  cmp qword ptr [rbp-56], 14
  jne .L212
  .L210x:
  mov rdx, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rax, [rdx+8]
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  jmp .L213
  .L212:
  cmp qword ptr [rbp-56], 16
  jne .L214
  .L212x:
  mov rdx, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rax, [rdx+8]
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  jmp .L215
  .L214:
  cmp qword ptr [rbp-56], 0
  jne .L216
  .L214x:
  mov rdx, [rbp-48]
  mov rax, [rdx+8]
  mov rdx, [rbp-48]
  mov rax, [rdx+16]
  mov rdx, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rax, [rdx+24]
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  jmp .L217
  .L216:
  cmp qword ptr [rbp-56], 2
  jne .L218
  .L216x:
  mov rdx, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rax, [rdx+8]
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  jmp .L219
  .L218:
  cmp qword ptr [rbp-56], 3
  jne .L220
  .L218x:
  mov rdx, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rax, [rdx+8]
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  jmp .L221
  .L220:
  call rt_trap_impossible
  .L221:
  .L219:
  .L217:
  .L215:
  .L213:
  .L211:
  .L209:
  .L207:
  .L205:
  .L201:
  .L199:
  .L197:
  .L195:
  .L193:
  .L191:
  .L189:
  .L187:
  .L185:
  .L177:
  .L175:
  mov rsp, rbp
  pop rbp
  pop r12
  pop rbx
  ret
.globl vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_substMetasArgs
vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_substMetasArgs:
  push rbp
  mov rbp, rsp
  sub rsp, 160
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-160], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  mov qword ptr [rbp-40], rcx
  .L222:
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-48], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-56], rax
  cmp qword ptr [rbp-56], 1
  jne .L223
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
  mov rdx, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-96], rax
  mov rdi, [rbp-16]
  mov rsi, [rbp-24]
  mov rdx, [rbp-32]
  mov rcx, [rbp-88]
  mov qword ptr [rbp-88], 0
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_substMetasFuel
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
  mov rdx, [rbp-120]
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
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_substMetasArgs
  mov qword ptr [rbp-136], rax
  call rt_alloc32
  mov qword ptr [rbp-144], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-128]
  mov qword ptr [rbp-128], 0
  mov rdx, [rbp-144]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-136]
  mov qword ptr [rbp-136], 0
  mov rdx, [rbp-144]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-144], 0
  jmp .L224
  .L223:
  cmp qword ptr [rbp-56], 0
  jne .L225
  .L223x:
  call rt_alloc16
  mov qword ptr [rbp-152], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  mov qword ptr [rbp-152], 0
  jmp .L226
  .L225:
  call rt_trap_impossible
  .L226:
  .L224:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_substMetasSlot
vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_substMetasSlot:
  push rbp
  mov rbp, rsp
  sub rsp, 368
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-232], 0
  mov qword ptr [rbp-224], 0
  mov qword ptr [rbp-152], 0
  mov qword ptr [rbp-120], 0
  mov qword ptr [rbp-88], 0
  mov qword ptr [rbp-80], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  mov qword ptr [rbp-40], rcx
  .L227:
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-48], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-56], rax
  cmp qword ptr [rbp-56], 1
  jne .L228
  mov rdx, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-64], rax
  mov qword ptr [rbp-72], rax
  mov rdx, rax
  mov rax, [rdx]
  mov rdx, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-96], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], 0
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
  mov rax, [rbp-96]
  mov qword ptr [rbp-136], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-144], rax
  mov rdx, [rbp-136]
  mov qword ptr [rbp-136], 0
  mov rax, [rdx+8]
  mov rax, [rbp-144]
  mov qword ptr [rbp-144], 0
  mov qword ptr [rbp-160], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-168], rax
  cmp qword ptr [rbp-168], 1
  jne .L230
  mov rdx, [rbp-160]
  mov qword ptr [rbp-160], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-176], rax
  mov rdi, [rbp-16]
  mov rsi, [rbp-24]
  mov rdx, [rbp-32]
  mov rcx, rax
  mov qword ptr [rbp-176], 0
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_substMetasFuel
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
  jmp .L231
  .L230:
  cmp qword ptr [rbp-168], 0
  jne .L232
  .L230x:
  call rt_alloc16
  mov qword ptr [rbp-200], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  mov qword ptr [rbp-200], 0
  jmp .L233
  .L232:
  call rt_trap_impossible
  .L233:
  .L231:
  mov qword ptr [rbp-208], rax
  mov rax, [rbp-96]
  mov qword ptr [rbp-96], 0
  mov qword ptr [rbp-216], rax
  mov rdx, rax
  mov rax, [rdx]
  mov rdx, [rbp-216]
  mov qword ptr [rbp-216], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-240], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-248], rax
  cmp qword ptr [rbp-248], 1
  jne .L234
  mov rdx, [rbp-240]
  mov qword ptr [rbp-240], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-256], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-264], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-272], rax
  mov rax, [rbp-32]
  add rax, 1
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-280], rax
  mov rax, [rbp-256]
  mov qword ptr [rbp-256], 0
  mov qword ptr [rbp-288], rax
  mov rdi, [rbp-264]
  mov rsi, [rbp-272]
  mov qword ptr [rbp-272], 0
  mov rdx, [rbp-280]
  mov rcx, rax
  mov qword ptr [rbp-288], 0
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_substMetasFuel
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
  jmp .L235
  .L234:
  cmp qword ptr [rbp-248], 0
  jne .L236
  .L234x:
  call rt_alloc16
  mov qword ptr [rbp-312], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  mov qword ptr [rbp-312], 0
  jmp .L237
  .L236:
  call rt_trap_impossible
  .L237:
  .L235:
  mov qword ptr [rbp-320], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-328], rax
  mov rax, [rbp-208]
  mov qword ptr [rbp-208], 0
  mov rdx, [rbp-328]
  mov qword ptr [rdx], rax
  mov rax, [rbp-320]
  mov qword ptr [rbp-320], 0
  mov rdx, [rbp-328]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-328], 0
  mov qword ptr [rbp-336], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-344], rax
  mov rax, [rbp-128]
  mov qword ptr [rbp-128], 0
  mov rdx, [rbp-344]
  mov qword ptr [rdx], rax
  mov rax, [rbp-336]
  mov qword ptr [rbp-336], 0
  mov rdx, [rbp-344]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-344], 0
  mov qword ptr [rbp-352], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-360], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-352]
  mov qword ptr [rbp-352], 0
  mov rdx, [rbp-360]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-360], 0
  jmp .L229
  .L228:
  cmp qword ptr [rbp-56], 0
  jne .L238
  .L228x:
  call rt_alloc16
  mov qword ptr [rbp-368], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  mov qword ptr [rbp-368], 0
  jmp .L239
  .L238:
  call rt_trap_impossible
  .L239:
  .L229:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_substMetasAlt
vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_substMetasAlt:
  push rbp
  mov rbp, rsp
  sub rsp, 176
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-176], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  mov qword ptr [rbp-40], rcx
  .L240:
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-48], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-56], rax
  mov rdx, [rbp-48]
  mov rax, [rdx+8]
  mov qword ptr [rbp-64], rax
  mov rdx, [rbp-48]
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
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_substMetasFuel
  mov qword ptr [rbp-160], rax
  call rt_alloc32
  mov qword ptr [rbp-168], rax
  mov rax, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov rdx, [rbp-168]
  mov qword ptr [rdx], rax
  mov rax, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov rdx, [rbp-168]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-160]
  mov qword ptr [rbp-160], 0
  mov rdx, [rbp-168]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_substMetasFuelMax
vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_substMetasFuelMax:
  mov rax, 1000000
  ret
.globl vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_freeVarAt
vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_freeVarAt:
  push rbp
  mov rbp, rsp
  sub rsp, 64
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-24], rsi
  .L241:
  mov rax, [rbp-24]
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 0
  jne .L242
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov rdx, [rbp-32]
  mov rax, [rdx+16]
  mov qword ptr [rbp-56], rax
  mov rdx, [rbp-32]
  mov rax, [rdx+24]
  xor rax, rax
  mov r11, [rbp-56]
  cmp r11, rdi
  setge al
  jmp .L243
  .L242:
  mov rax, 0
  .L243:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_negativeVarAt
vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_negativeVarAt:
  push rbp
  mov rbp, rsp
  sub rsp, 64
  mov qword ptr [rbp-8], 0
  mov rax, rdi
  mov qword ptr [rbp-24], rsi
  .L244:
  mov rax, [rbp-24]
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 0
  jne .L245
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov rdx, [rbp-32]
  mov rax, [rdx+16]
  mov qword ptr [rbp-56], rax
  mov rdx, [rbp-32]
  mov rax, [rdx+24]
  xor rax, rax
  mov r11, [rbp-56]
  test r11, r11
  setl al
  jmp .L246
  .L245:
  mov rax, 0
  .L246:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_isTypeValue
vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_isTypeValue:
  push rbp
  mov rbp, rsp
  sub rsp, 48
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .p2align 4
  .L247:
  mov rax, [rbp-16]
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-32], rax
  cmp qword ptr [rbp-32], 0
  jne .L248
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov rax, 1
  jmp .L249
  .L248:
  mov rax, 0
  .L249:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_typeLevelOf
vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_typeLevelOf:
  push rbp
  mov rbp, rsp
  sub rsp, 64
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L250:
  mov rax, [rbp-16]
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-32], rax
  cmp qword ptr [rbp-32], 0
  jne .L251
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov qword ptr [rbp-48], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-56], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-48]
  mov rdx, [rbp-56]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L252
  .L251:
  call rt_alloc16
  mov qword ptr [rbp-64], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  .L252:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_showBinders
vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_showBinders:
  push rbp
  mov rbp, rsp
  sub rsp, 80
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-72], 0
  mov qword ptr [rbp-16], rdi
  .L253:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-32], rax
  cmp qword ptr [rbp-32], 1
  jne .L254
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
  mov rax, [rdx]
  mov qword ptr [rbp-64], rax
  mov rdx, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov rax, [rdx+8]
  lea rax, [rip + .Llit_0]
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
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_showBinders
  mov rsi, rax
  mov rdi, [rbp-80]
  mov qword ptr [rbp-80], 0
  call rt_str_concat
  mov qword ptr [rbp-80], rax
  jmp .L255
  .L254:
  cmp qword ptr [rbp-32], 0
  jne .L256
  .L254x:
  lea rax, [rip + .Llit_1]
  jmp .L257
  .L256:
  call rt_trap_impossible
  .L257:
  .L255:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_showCoreChars
vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_showCoreChars:
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 192
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-192], 0
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-16], rdi
  .L258:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-32], rax
  cmp qword ptr [rbp-32], 1
  jne .L259
  mov rdx, [rbp-24]
  mov rbx, [rdx+8]
  mov rdx, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-48], rax
  mov rax, rbx
  cmp rax, 34
  jne .L261
  lea rax, [rip + .Llit_2]
  mov qword ptr [rbp-56], rax
  mov rdi, [rbp-48]
  mov qword ptr [rbp-48], 0
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_showCoreChars
  mov qword ptr [rbp-64], rax
  mov rdi, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp rt_str_concat
  .L261:
  mov rax, rbx
  cmp rax, 92
  jne .L263
  lea rax, [rip + .Llit_3]
  mov qword ptr [rbp-72], rax
  mov rdi, [rbp-48]
  mov qword ptr [rbp-48], 0
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_showCoreChars
  mov qword ptr [rbp-80], rax
  mov rdi, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp rt_str_concat
  .L263:
  mov rax, rbx
  cmp rax, 10
  jne .L265
  lea rax, [rip + .Llit_4]
  mov qword ptr [rbp-88], rax
  mov rdi, [rbp-48]
  mov qword ptr [rbp-48], 0
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_showCoreChars
  mov qword ptr [rbp-96], rax
  mov rdi, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp rt_str_concat
  .L265:
  mov rax, rbx
  cmp rax, 9
  jne .L267
  lea rax, [rip + .Llit_5]
  mov qword ptr [rbp-104], rax
  mov rdi, [rbp-48]
  mov qword ptr [rbp-48], 0
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_showCoreChars
  mov qword ptr [rbp-112], rax
  mov rdi, [rbp-104]
  mov qword ptr [rbp-104], 0
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp rt_str_concat
  .L267:
  mov rax, rbx
  cmp rax, 13
  jne .L269
  lea rax, [rip + .Llit_6]
  mov qword ptr [rbp-120], rax
  mov rdi, [rbp-48]
  mov qword ptr [rbp-48], 0
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_showCoreChars
  mov qword ptr [rbp-128], rax
  mov rdi, [rbp-120]
  mov qword ptr [rbp-120], 0
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp rt_str_concat
  .L269:
  mov qword ptr [rbp-136], rbx
  call rt_alloc16
  mov qword ptr [rbp-144], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  mov qword ptr [rbp-144], 0
  mov qword ptr [rbp-152], rax
  call rt_alloc32
  mov qword ptr [rbp-160], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, rbx
  mov rdx, [rbp-160]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-152]
  mov qword ptr [rbp-152], 0
  mov rdx, [rbp-160]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-160], 0
  mov qword ptr [rbp-168], rax
  mov rdi, rax
  mov qword ptr [rbp-168], 0
  call rt_strPack
  mov qword ptr [rbp-176], rax
  mov rdi, [rbp-48]
  mov qword ptr [rbp-48], 0
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_showCoreChars
  mov qword ptr [rbp-184], rax
  mov rdi, [rbp-176]
  mov qword ptr [rbp-176], 0
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp rt_str_concat
  .L259:
  cmp qword ptr [rbp-32], 0
  jne .L271
  .L259x:
  lea rax, [rip + .Llit_1]
  jmp .L272
  .L271:
  call rt_trap_impossible
  .L272:
  .L260:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_showCoreString
vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_showCoreString:
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L273:
  lea rax, [rip + .Llit_7]
  mov qword ptr [rbp-24], rax
  mov rdi, [rbp-16]
  call rt_strUnpack
  mov qword ptr [rbp-32], rax
  mov rdi, rax
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_showCoreChars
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
.globl vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_caseAltName
vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_caseAltName:
  push rbp
  mov rbp, rsp
  sub rsp, 48
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .p2align 4
  .L274:
  mov rax, [rbp-16]
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-32], rax
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov rdx, [rbp-24]
  mov rax, [rdx+16]
  mov rax, [rbp-32]
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_caseAltBinders
vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_caseAltBinders:
  push rbp
  mov rbp, rsp
  sub rsp, 48
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .p2align 4
  .L275:
  mov rax, [rbp-16]
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov qword ptr [rbp-40], rax
  mov rdx, [rbp-24]
  mov rax, [rdx+16]
  mov rax, [rbp-40]
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_caseAltBody
vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_caseAltBody:
  push rbp
  mov rbp, rsp
  sub rsp, 48
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .p2align 4
  .L276:
  mov rax, [rbp-16]
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov rdx, [rbp-24]
  mov rax, [rdx+16]
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_termSizeAltTerms
vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_termSizeAltTerms:
  push rbp
  mov rbp, rsp
  sub rsp, 112
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-80], 0
  mov qword ptr [rbp-72], 0
  mov qword ptr [rbp-64], 0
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
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-56], rax
  mov rdx, rax
  mov rax, [rdx]
  mov rdx, [rbp-56]
  mov rax, [rdx+8]
  mov rdx, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-88], rax
  mov rdi, [rbp-48]
  mov qword ptr [rbp-48], 0
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_termSizeAltTerms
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
  jmp .L279
  .L278:
  cmp qword ptr [rbp-32], 0
  jne .L280
  .L278x:
  call rt_alloc16
  mov qword ptr [rbp-112], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  mov qword ptr [rbp-112], 0
  jmp .L281
  .L280:
  call rt_trap_impossible
  .L281:
  .L279:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_termAllChildren
vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_termAllChildren:
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 816
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L282:
  mov rax, [rbp-16]
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov rbx, rax
  cmp rbx, 15
  jne .L283
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov qword ptr [rbp-40], rax
  mov rdx, [rbp-24]
  mov rax, [rdx+16]
  mov qword ptr [rbp-48], rax
  mov rdx, [rbp-24]
  mov rax, [rdx+24]
  mov qword ptr [rbp-56], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-64], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-80], rax
  call rt_alloc16
  mov qword ptr [rbp-88], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov qword ptr [rbp-96], rdx
  call rt_alloc32
  mov qword ptr [rbp-104], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-80]
  mov rdx, [rbp-104]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-96]
  mov rdx, [rbp-104]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-112], rdx
  call rt_alloc32
  mov qword ptr [rbp-120], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-72]
  mov rdx, [rbp-120]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-112]
  mov rdx, [rbp-120]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-128], rdx
  call rt_alloc32
  mov qword ptr [rbp-136], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-64]
  mov rdx, [rbp-136]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-128]
  mov rdx, [rbp-136]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  jmp .L284
  .L283:
  cmp rbx, 11
  jne .L285
  .L283x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov qword ptr [rbp-144], rax
  mov rdx, [rbp-24]
  mov rax, [rdx+16]
  mov rdx, [rbp-24]
  mov rax, [rdx+24]
  mov rdx, [rbp-24]
  mov rax, [rdx+32]
  mov rdx, [rbp-24]
  mov rax, [rdx+40]
  mov qword ptr [rbp-176], rax
  mov rax, [rbp-144]
  mov qword ptr [rbp-184], rax
  mov rax, [rbp-176]
  mov qword ptr [rbp-192], rax
  call rt_alloc16
  mov qword ptr [rbp-200], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov qword ptr [rbp-208], rdx
  call rt_alloc32
  mov qword ptr [rbp-216], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-192]
  mov rdx, [rbp-216]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-208]
  mov rdx, [rbp-216]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-224], rdx
  call rt_alloc32
  mov qword ptr [rbp-232], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-184]
  mov rdx, [rbp-232]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-224]
  mov rdx, [rbp-232]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  jmp .L286
  .L285:
  cmp rbx, 10
  jne .L287
  .L285x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov qword ptr [rbp-240], rax
  mov rdx, [rbp-24]
  mov rax, [rdx+16]
  mov rdx, [rbp-24]
  mov rax, [rdx+24]
  mov rdx, [rbp-24]
  mov rax, [rdx+32]
  mov rdx, [rbp-24]
  mov rax, [rdx+40]
  mov rax, [rbp-240]
  mov qword ptr [rbp-280], rax
  call rt_alloc16
  mov qword ptr [rbp-288], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov qword ptr [rbp-296], rdx
  call rt_alloc32
  mov qword ptr [rbp-304], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-280]
  mov rdx, [rbp-304]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-296]
  mov rdx, [rbp-304]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  jmp .L288
  .L287:
  cmp rbx, 9
  jne .L289
  .L287x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov qword ptr [rbp-312], rax
  mov rdx, [rbp-24]
  mov rax, [rdx+16]
  mov qword ptr [rbp-320], rax
  mov rax, [rbp-312]
  mov qword ptr [rbp-328], rax
  mov rdi, [rbp-320]
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_termSizeAltTerms
  mov qword ptr [rbp-336], rax
  call rt_alloc32
  mov qword ptr [rbp-344], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-328]
  mov rdx, [rbp-344]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-336]
  mov rdx, [rbp-344]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  jmp .L290
  .L289:
  cmp rbx, 17
  jne .L291
  .L289x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov rdx, [rbp-24]
  mov rax, [rdx+16]
  mov qword ptr [rbp-360], rax
  mov rdi, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_termSizeArgTerms
  .L291:
  cmp rbx, 8
  jne .L293
  .L291x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov rdx, [rbp-24]
  mov rax, [rdx+16]
  mov qword ptr [rbp-376], rax
  mov rdi, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_termSizeArgTerms
  .L293:
  cmp rbx, 18
  jne .L295
  .L293x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  call rt_alloc16
  mov qword ptr [rbp-392], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  jmp .L296
  .L295:
  cmp rbx, 7
  jne .L297
  .L295x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov rdx, [rbp-24]
  mov rax, [rdx+16]
  mov qword ptr [rbp-408], rax
  mov rdi, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_termSizeArgTerms
  .L297:
  cmp rbx, 6
  jne .L299
  .L297x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov qword ptr [rbp-416], rax
  mov rdx, [rbp-24]
  mov rax, [rdx+16]
  mov qword ptr [rbp-424], rax
  mov rdx, [rbp-24]
  mov rax, [rdx+24]
  mov rax, [rbp-416]
  mov qword ptr [rbp-440], rax
  mov rax, [rbp-424]
  mov qword ptr [rbp-448], rax
  call rt_alloc16
  mov qword ptr [rbp-456], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov qword ptr [rbp-464], rdx
  call rt_alloc32
  mov qword ptr [rbp-472], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-448]
  mov rdx, [rbp-472]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-464]
  mov rdx, [rbp-472]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-480], rdx
  call rt_alloc32
  mov qword ptr [rbp-488], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-440]
  mov rdx, [rbp-488]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-480]
  mov rdx, [rbp-488]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  jmp .L300
  .L299:
  cmp rbx, 5
  jne .L301
  .L299x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov rdx, [rbp-24]
  mov rax, [rdx+16]
  mov rdx, [rbp-24]
  mov rax, [rdx+24]
  mov qword ptr [rbp-512], rax
  mov rdx, [rbp-24]
  mov rax, [rdx+32]
  mov rdx, [rbp-24]
  mov rax, [rdx+40]
  mov qword ptr [rbp-528], rax
  mov rdi, [rbp-512]
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_termSizeSlotTerms
  mov qword ptr [rbp-536], rax
  mov rax, [rbp-528]
  mov qword ptr [rbp-544], rax
  call rt_alloc16
  mov qword ptr [rbp-552], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov qword ptr [rbp-560], rdx
  call rt_alloc32
  mov qword ptr [rbp-568], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-544]
  mov rdx, [rbp-568]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-560]
  mov rdx, [rbp-568]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-576], rax
  mov rdi, [rbp-536]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Base_x46_Data_x46_List_x46_append
  .L301:
  cmp rbx, 4
  jne .L303
  .L301x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov rdx, [rbp-24]
  mov rax, [rdx+16]
  mov rdx, [rbp-24]
  mov rax, [rdx+24]
  mov rdx, [rbp-24]
  mov rax, [rdx+32]
  mov qword ptr [rbp-608], rax
  mov rdx, [rbp-24]
  mov rax, [rdx+40]
  mov qword ptr [rbp-616], rax
  mov rax, [rbp-608]
  mov qword ptr [rbp-624], rax
  mov rax, [rbp-616]
  mov qword ptr [rbp-632], rax
  call rt_alloc16
  mov qword ptr [rbp-640], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov qword ptr [rbp-648], rdx
  call rt_alloc32
  mov qword ptr [rbp-656], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-632]
  mov rdx, [rbp-656]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-648]
  mov rdx, [rbp-656]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-664], rdx
  call rt_alloc32
  mov qword ptr [rbp-672], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-624]
  mov rdx, [rbp-672]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-664]
  mov rdx, [rbp-672]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  jmp .L304
  .L303:
  cmp rbx, 14
  jne .L305
  .L303x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  call rt_alloc16
  mov qword ptr [rbp-688], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  jmp .L306
  .L305:
  cmp rbx, 16
  jne .L307
  .L305x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  call rt_alloc16
  mov qword ptr [rbp-704], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  jmp .L308
  .L307:
  cmp rbx, 13
  jne .L309
  .L307x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  call rt_alloc16
  mov qword ptr [rbp-720], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  jmp .L310
  .L309:
  cmp rbx, 12
  jne .L311
  .L309x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  call rt_alloc16
  mov qword ptr [rbp-736], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  jmp .L312
  .L311:
  cmp rbx, 3
  jne .L313
  .L311x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  call rt_alloc16
  mov qword ptr [rbp-752], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  jmp .L314
  .L313:
  cmp rbx, 2
  jne .L315
  .L313x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  call rt_alloc16
  mov qword ptr [rbp-768], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  jmp .L316
  .L315:
  cmp rbx, 1
  jne .L317
  .L315x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  call rt_alloc16
  mov qword ptr [rbp-784], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  jmp .L318
  .L317:
  test rbx, rbx
  jne .L319
  .L317x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov rdx, [rbp-24]
  mov rax, [rdx+16]
  mov rdx, [rbp-24]
  mov rax, [rdx+24]
  call rt_alloc16
  mov qword ptr [rbp-816], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  jmp .L320
  .L319:
  call rt_trap_impossible
  .L320:
  .L318:
  .L316:
  .L314:
  .L312:
  .L310:
  .L308:
  .L306:
  .L304:
  .L302:
  .L300:
  .L298:
  .L296:
  .L294:
  .L292:
  .L290:
  .L288:
  .L286:
  .L284:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_termSizeGo
vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_termSizeGo:
  push rbp
  mov rbp, rsp
  sub rsp, 112
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-112], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L321:
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 1
  jne .L322
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-48], rax
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-56], rax
  mov rax, [rbp-16]
  test rax, rax
  jg .L324
  mov rax, 0
  jmp .L325
  .L324:
  mov rax, 1
  mov qword ptr [rbp-64], rax
  mov rax, [rbp-16]
  sub rax, 1
  mov qword ptr [rbp-72], rax
  mov rdi, [rbp-48]
  mov qword ptr [rbp-48], 0
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_termAllChildren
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
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_termSizeGo
  mov qword ptr [rbp-104], rax
  mov rdi, [rbp-64]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp rt_add
  .L325:
  jmp .L323
  .L322:
  cmp qword ptr [rbp-40], 0
  jne .L326
  .L322x:
  mov rax, 0
  jmp .L327
  .L326:
  call rt_trap_impossible
  .L327:
  .L323:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_termSize
vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_termSize:
  push rbp
  mov rbp, rsp
  sub rsp, 64
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L328:
  mov rax, [rip + rt_caf_Vuna_x46_Compiler_x46_Core_x46_Term_x46_termSizeCap]
  mov qword ptr [rbp-24], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-32], rax
  call rt_alloc16
  mov qword ptr [rbp-40], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov qword ptr [rbp-48], rdx
  call rt_alloc32
  mov qword ptr [rbp-56], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-32]
  mov rdx, [rbp-56]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-48]
  mov rdx, [rbp-56]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-64], rax
  mov rdi, [rbp-24]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_termSizeGo
.globl vuna_gv_Vuna_x46_Compiler_x46_Core_x46_Term_x46_caseAltBody
vuna_gv_Vuna_x46_Compiler_x46_Core_x46_Term_x46_caseAltBody:
  mov rdi, rsi
  jmp vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_caseAltBody
.globl vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_termValueChildren
vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_termValueChildren:
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 816
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L329:
  mov rax, [rbp-16]
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov rbx, rax
  cmp rbx, 15
  jne .L330
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov qword ptr [rbp-40], rax
  mov rdx, [rbp-24]
  mov rax, [rdx+16]
  mov qword ptr [rbp-48], rax
  mov rdx, [rbp-24]
  mov rax, [rdx+24]
  mov qword ptr [rbp-56], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-64], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-80], rax
  call rt_alloc16
  mov qword ptr [rbp-88], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov qword ptr [rbp-96], rdx
  call rt_alloc32
  mov qword ptr [rbp-104], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-80]
  mov rdx, [rbp-104]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-96]
  mov rdx, [rbp-104]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-112], rdx
  call rt_alloc32
  mov qword ptr [rbp-120], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-72]
  mov rdx, [rbp-120]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-112]
  mov rdx, [rbp-120]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-128], rdx
  call rt_alloc32
  mov qword ptr [rbp-136], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-64]
  mov rdx, [rbp-136]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-128]
  mov rdx, [rbp-136]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  jmp .L331
  .L330:
  cmp rbx, 11
  jne .L332
  .L330x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov qword ptr [rbp-144], rax
  mov rdx, [rbp-24]
  mov rax, [rdx+16]
  mov rdx, [rbp-24]
  mov rax, [rdx+24]
  mov rdx, [rbp-24]
  mov rax, [rdx+32]
  mov rdx, [rbp-24]
  mov rax, [rdx+40]
  mov qword ptr [rbp-176], rax
  mov rax, [rbp-144]
  mov qword ptr [rbp-184], rax
  mov rax, [rbp-176]
  mov qword ptr [rbp-192], rax
  call rt_alloc16
  mov qword ptr [rbp-200], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov qword ptr [rbp-208], rdx
  call rt_alloc32
  mov qword ptr [rbp-216], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-192]
  mov rdx, [rbp-216]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-208]
  mov rdx, [rbp-216]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-224], rdx
  call rt_alloc32
  mov qword ptr [rbp-232], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-184]
  mov rdx, [rbp-232]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-224]
  mov rdx, [rbp-232]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  jmp .L333
  .L332:
  cmp rbx, 10
  jne .L334
  .L332x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov qword ptr [rbp-240], rax
  mov rdx, [rbp-24]
  mov rax, [rdx+16]
  mov rdx, [rbp-24]
  mov rax, [rdx+24]
  mov rdx, [rbp-24]
  mov rax, [rdx+32]
  mov rdx, [rbp-24]
  mov rax, [rdx+40]
  mov rax, [rbp-240]
  mov qword ptr [rbp-280], rax
  call rt_alloc16
  mov qword ptr [rbp-288], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov qword ptr [rbp-296], rdx
  call rt_alloc32
  mov qword ptr [rbp-304], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-280]
  mov rdx, [rbp-304]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-296]
  mov rdx, [rbp-304]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  jmp .L335
  .L334:
  cmp rbx, 9
  jne .L336
  .L334x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov qword ptr [rbp-312], rax
  mov rdx, [rbp-24]
  mov rax, [rdx+16]
  mov qword ptr [rbp-320], rax
  mov rax, [rbp-312]
  mov qword ptr [rbp-328], rax
  lea rax, [rip + vuna_static_vuna_gv_Vuna_x46_Compiler_x46_Core_x46_Term_x46_caseAltBody_1]
  mov qword ptr [rbp-336], rax
  mov rax, [rbp-320]
  mov qword ptr [rbp-344], rax
  mov rdi, [rbp-336]
  mov rsi, rax
  call vuna_Base_x46_Data_x46_List_x46_map
  mov qword ptr [rbp-352], rax
  call rt_alloc32
  mov qword ptr [rbp-360], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-328]
  mov rdx, [rbp-360]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-352]
  mov rdx, [rbp-360]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  jmp .L337
  .L336:
  cmp rbx, 17
  jne .L338
  .L336x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov rdx, [rbp-24]
  mov rax, [rdx+16]
  mov qword ptr [rbp-376], rax
  mov rdi, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_termValueArgTerms
  .L338:
  cmp rbx, 8
  jne .L340
  .L338x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov rdx, [rbp-24]
  mov rax, [rdx+16]
  mov qword ptr [rbp-392], rax
  mov rdi, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_termValueArgTerms
  .L340:
  cmp rbx, 18
  jne .L342
  .L340x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  call rt_alloc16
  mov qword ptr [rbp-408], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  jmp .L343
  .L342:
  cmp rbx, 7
  jne .L344
  .L342x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov rdx, [rbp-24]
  mov rax, [rdx+16]
  mov qword ptr [rbp-424], rax
  mov rdi, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_termValueArgTerms
  .L344:
  cmp rbx, 6
  jne .L346
  .L344x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov qword ptr [rbp-432], rax
  mov rdx, [rbp-24]
  mov rax, [rdx+16]
  mov qword ptr [rbp-440], rax
  mov rdx, [rbp-24]
  mov rax, [rdx+24]
  mov rax, [rbp-432]
  mov qword ptr [rbp-456], rax
  mov rax, [rbp-440]
  mov qword ptr [rbp-464], rax
  call rt_alloc16
  mov qword ptr [rbp-472], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov qword ptr [rbp-480], rdx
  call rt_alloc32
  mov qword ptr [rbp-488], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-464]
  mov rdx, [rbp-488]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-480]
  mov rdx, [rbp-488]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-496], rdx
  call rt_alloc32
  mov qword ptr [rbp-504], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-456]
  mov rdx, [rbp-504]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-496]
  mov rdx, [rbp-504]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  jmp .L347
  .L346:
  cmp rbx, 5
  jne .L348
  .L346x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov rdx, [rbp-24]
  mov rax, [rdx+16]
  mov rdx, [rbp-24]
  mov rax, [rdx+24]
  mov rdx, [rbp-24]
  mov rax, [rdx+32]
  mov rdx, [rbp-24]
  mov rax, [rdx+40]
  mov qword ptr [rbp-552], rax
  call rt_alloc16
  mov qword ptr [rbp-560], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov qword ptr [rbp-568], rdx
  call rt_alloc32
  mov qword ptr [rbp-576], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-552]
  mov rdx, [rbp-576]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-568]
  mov rdx, [rbp-576]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  jmp .L349
  .L348:
  cmp rbx, 4
  jne .L350
  .L348x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov rdx, [rbp-24]
  mov rax, [rdx+16]
  mov rdx, [rbp-24]
  mov rax, [rdx+24]
  mov rdx, [rbp-24]
  mov rax, [rdx+32]
  mov qword ptr [rbp-608], rax
  mov rdx, [rbp-24]
  mov rax, [rdx+40]
  mov qword ptr [rbp-616], rax
  mov rax, [rbp-608]
  mov qword ptr [rbp-624], rax
  mov rax, [rbp-616]
  mov qword ptr [rbp-632], rax
  call rt_alloc16
  mov qword ptr [rbp-640], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov qword ptr [rbp-648], rdx
  call rt_alloc32
  mov qword ptr [rbp-656], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-632]
  mov rdx, [rbp-656]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-648]
  mov rdx, [rbp-656]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-664], rdx
  call rt_alloc32
  mov qword ptr [rbp-672], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-624]
  mov rdx, [rbp-672]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-664]
  mov rdx, [rbp-672]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  jmp .L351
  .L350:
  cmp rbx, 14
  jne .L352
  .L350x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  call rt_alloc16
  mov qword ptr [rbp-688], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  jmp .L353
  .L352:
  cmp rbx, 16
  jne .L354
  .L352x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  call rt_alloc16
  mov qword ptr [rbp-704], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  jmp .L355
  .L354:
  cmp rbx, 13
  jne .L356
  .L354x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  call rt_alloc16
  mov qword ptr [rbp-720], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  jmp .L357
  .L356:
  cmp rbx, 12
  jne .L358
  .L356x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  call rt_alloc16
  mov qword ptr [rbp-736], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  jmp .L359
  .L358:
  cmp rbx, 3
  jne .L360
  .L358x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  call rt_alloc16
  mov qword ptr [rbp-752], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  jmp .L361
  .L360:
  cmp rbx, 2
  jne .L362
  .L360x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  call rt_alloc16
  mov qword ptr [rbp-768], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  jmp .L363
  .L362:
  cmp rbx, 1
  jne .L364
  .L362x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  call rt_alloc16
  mov qword ptr [rbp-784], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  jmp .L365
  .L364:
  test rbx, rbx
  jne .L366
  .L364x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov rdx, [rbp-24]
  mov rax, [rdx+16]
  mov rdx, [rbp-24]
  mov rax, [rdx+24]
  call rt_alloc16
  mov qword ptr [rbp-816], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  jmp .L367
  .L366:
  call rt_trap_impossible
  .L367:
  .L365:
  .L363:
  .L361:
  .L359:
  .L357:
  .L355:
  .L353:
  .L351:
  .L349:
  .L347:
  .L345:
  .L343:
  .L341:
  .L339:
  .L337:
  .L335:
  .L333:
  .L331:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_foldTermPlain
vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_foldTermPlain:
  push rbp
  mov rbp, rsp
  sub rsp, 80
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  .L368:
  mov rax, [rbp-16]
  mov qword ptr [rbp-40], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-48], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-56], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-64], rax
  mov rax, [rbp-48]
  mov rax, [rax+8]
  cmp rax, 2
  jne .L369
  mov rsi, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov rdx, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov rdi, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov r11, [rdi]
  call r11
  jmp .L370
  .L369:
  mov rax, [rbp-64]
  push rax
  mov rax, [rbp-56]
  push rax
  mov rdx, rsp
  mov rsi, 2
  mov rdi, [rbp-48]
  call rt_apply
  add rsp, 16
  .L370:
  mov qword ptr [rbp-72], rax
  mov rdi, [rbp-32]
  mov qword ptr [rbp-32], 0
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_termValueChildren
  mov qword ptr [rbp-80], rax
  mov rdi, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rsi, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov rdx, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_foldTermPlainGo
.globl vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_foldTermPlainGo
vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_foldTermPlainGo:
  push rbp
  mov rbp, rsp
  sub rsp, 80
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-80], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  .L371:
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-40], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-48], rax
  cmp qword ptr [rbp-48], 1
  jne .L372
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov qword ptr [rbp-56], rax
  mov rdx, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-64], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-72], rax
  mov rdi, rax
  mov qword ptr [rbp-16], 0
  mov rsi, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rdx, [rbp-56]
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_foldTermPlain
  mov qword ptr [rbp-24], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-32], rax
  mov rax, [rbp-72]
  mov qword ptr [rbp-16], rax
  jmp .L371
  .L372:
  cmp qword ptr [rbp-48], 0
  jne .L374
  .L372x:
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  jmp .L375
  .L374:
  call rt_trap_impossible
  .L375:
  .L373:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_termHasUnsolvedMetaFuel
vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_termHasUnsolvedMetaFuel:
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 848
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-848], 0
  mov qword ptr [rbp-768], 0
  mov qword ptr [rbp-760], 0
  mov qword ptr [rbp-752], 0
  mov qword ptr [rbp-744], 0
  mov qword ptr [rbp-640], 0
  mov qword ptr [rbp-632], 0
  mov qword ptr [rbp-624], 0
  mov qword ptr [rbp-608], 0
  mov qword ptr [rbp-600], 0
  mov qword ptr [rbp-592], 0
  mov qword ptr [rbp-584], 0
  mov qword ptr [rbp-536], 0
  mov qword ptr [rbp-496], 0
  mov qword ptr [rbp-488], 0
  mov qword ptr [rbp-448], 0
  mov qword ptr [rbp-416], 0
  mov qword ptr [rbp-392], 0
  mov qword ptr [rbp-312], 0
  mov qword ptr [rbp-304], 0
  mov qword ptr [rbp-288], 0
  mov qword ptr [rbp-264], 0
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
  .L376:
  test rbx, rbx
  jg .L377
  .L376x:
  mov rax, 1
  jmp .L378
  .L377:
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-40], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-48], rax
  cmp qword ptr [rbp-48], 1
  jne .L379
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
  mov rdx, [rbp-64]
  mov rax, [rdx+8]
  mov rdx, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov rax, [rdx+16]
  mov rdi, [rip + rt_caf_Hashable_6a959e8f52297980_Int]
  mov rsi, [rip + rt_caf_Eq_3a1097edcb32d251_Int]
  mov rdx, [rbp-56]
  mov rcx, [rbp-72]
  mov qword ptr [rbp-72], 0
  call vuna_Base_x46_Container_x46_HashMap_x46_lookup
  mov qword ptr [rbp-96], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-104], rax
  cmp qword ptr [rbp-104], 1
  jne .L381
  mov rdx, [rbp-96]
  mov qword ptr [rbp-96], 0
  mov rax, [rdx+8]
  mov rax, 0
  jmp .L382
  .L381:
  cmp qword ptr [rbp-104], 0
  jne .L383
  .L381x:
  mov rax, 1
  jmp .L384
  .L383:
  call rt_trap_impossible
  .L384:
  .L382:
  jmp .L380
  .L379:
  cmp qword ptr [rbp-48], 0
  jne .L385
  .L379x:
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov rdx, [rbp-40]
  mov rax, [rdx+16]
  mov rdx, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+24]
  mov rax, 0
  jmp .L386
  .L385:
  cmp qword ptr [rbp-48], 2
  jne .L387
  .L385x:
  mov rdx, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+8]
  mov rax, 0
  jmp .L388
  .L387:
  cmp qword ptr [rbp-48], 3
  jne .L389
  .L387x:
  mov rdx, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+8]
  mov rax, 0
  jmp .L390
  .L389:
  cmp qword ptr [rbp-48], 4
  jne .L391
  .L389x:
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov rdx, [rbp-40]
  mov rax, [rdx+16]
  mov rdx, [rbp-40]
  mov rax, [rdx+24]
  mov rdx, [rbp-40]
  mov rax, [rdx+32]
  mov qword ptr [rbp-184], rax
  mov rdx, [rbp-40]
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
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_termHasUnsolvedMetaFuel
  test rax, rax
  je .L393
  mov rax, 1
  jmp .L394
  .L393:
  sub rbx, 1
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], rax
  mov rax, [rbp-192]
  mov qword ptr [rbp-192], 0
  mov qword ptr [rbp-32], rax
  jmp .L376
  .L394:
  jmp .L392
  .L391:
  cmp qword ptr [rbp-48], 5
  jne .L395
  .L391x:
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov rdx, [rbp-40]
  mov rax, [rdx+16]
  mov rdx, [rbp-40]
  mov rax, [rdx+24]
  mov qword ptr [rbp-240], rax
  mov rdx, [rbp-40]
  mov rax, [rdx+32]
  mov rdx, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+40]
  mov qword ptr [rbp-256], rax
  mov rax, [rbp-240]
  mov qword ptr [rbp-272], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-280], rax
  cmp qword ptr [rbp-280], 1
  jne .L397
  mov rdx, [rbp-272]
  mov qword ptr [rbp-272], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-296], rax
  mov rdx, rax
  mov rax, [rdx]
  mov rdx, [rbp-296]
  mov rax, [rdx+8]
  mov qword ptr [rbp-320], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-328], rax
  mov rdx, [rbp-320]
  mov rax, [rdx+8]
  mov qword ptr [rbp-336], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-344], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-352], rax
  mov rax, [rbp-328]
  mov qword ptr [rbp-360], rax
  mov rdi, [rbp-344]
  mov rsi, [rbp-352]
  mov rdx, rax
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_termHasUnsolvedMetaMaybeFuel
  test rax, rax
  je .L399
  mov rax, 1
  jmp .L400
  .L399:
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-368], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-376], rax
  mov rax, [rbp-336]
  mov qword ptr [rbp-336], 0
  mov qword ptr [rbp-384], rax
  mov rdi, [rbp-368]
  mov rsi, [rbp-376]
  mov rdx, rax
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_termHasUnsolvedMetaMaybeFuel
  .L400:
  jmp .L398
  .L397:
  cmp qword ptr [rbp-280], 0
  jne .L401
  .L397x:
  mov rax, 0
  jmp .L402
  .L401:
  call rt_trap_impossible
  .L402:
  .L398:
  test rax, rax
  je .L403
  .L398x:
  mov rax, 1
  jmp .L404
  .L403:
  sub rbx, 1
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], rax
  mov rax, [rbp-256]
  mov qword ptr [rbp-256], 0
  mov qword ptr [rbp-32], rax
  jmp .L376
  .L404:
  jmp .L396
  .L395:
  cmp qword ptr [rbp-48], 6
  jne .L405
  .L395x:
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov qword ptr [rbp-400], rax
  mov rdx, [rbp-40]
  mov rax, [rdx+16]
  mov qword ptr [rbp-408], rax
  mov rdx, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+24]
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-424], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-432], rax
  mov rax, [rbp-400]
  mov qword ptr [rbp-440], rax
  mov rdi, [rbp-424]
  mov rsi, [rbp-432]
  mov rdx, rax
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_termHasUnsolvedMetaFuel
  test rax, rax
  je .L407
  mov rax, 1
  jmp .L408
  .L407:
  sub rbx, 1
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], rax
  mov rax, [rbp-408]
  mov qword ptr [rbp-408], 0
  mov qword ptr [rbp-32], rax
  jmp .L376
  .L408:
  jmp .L406
  .L405:
  cmp qword ptr [rbp-48], 7
  jne .L409
  .L405x:
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov rdx, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-456], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-464], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-472], rax
  mov rax, [rbp-456]
  mov qword ptr [rbp-456], 0
  mov qword ptr [rbp-480], rax
  mov rdi, [rbp-464]
  mov rsi, [rbp-472]
  mov qword ptr [rbp-472], 0
  mov rdx, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_termHasUnsolvedMetaArgsFuel
  .L409:
  cmp qword ptr [rbp-48], 18
  jne .L411
  .L409x:
  mov rdx, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+8]
  mov rax, 0
  jmp .L412
  .L411:
  cmp qword ptr [rbp-48], 8
  jne .L413
  .L411x:
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov rdx, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-504], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-512], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-520], rax
  mov rax, [rbp-504]
  mov qword ptr [rbp-504], 0
  mov qword ptr [rbp-528], rax
  mov rdi, [rbp-512]
  mov rsi, [rbp-520]
  mov qword ptr [rbp-520], 0
  mov rdx, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_termHasUnsolvedMetaArgsFuel
  .L413:
  cmp qword ptr [rbp-48], 17
  jne .L415
  .L413x:
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov rdx, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-544], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-552], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-560], rax
  mov rax, [rbp-544]
  mov qword ptr [rbp-544], 0
  mov qword ptr [rbp-568], rax
  mov rdi, [rbp-552]
  mov rsi, [rbp-560]
  mov qword ptr [rbp-560], 0
  mov rdx, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_termHasUnsolvedMetaArgsFuel
  .L415:
  cmp qword ptr [rbp-48], 10
  jne .L417
  .L415x:
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov qword ptr [rbp-576], rax
  mov rdx, [rbp-40]
  mov rax, [rdx+16]
  mov rdx, [rbp-40]
  mov rax, [rdx+24]
  mov rdx, [rbp-40]
  mov rax, [rdx+32]
  mov rdx, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+40]
  sub rbx, 1
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], rax
  mov rax, [rbp-576]
  mov qword ptr [rbp-32], rax
  jmp .L376
  .L417:
  cmp qword ptr [rbp-48], 11
  jne .L419
  .L417x:
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov qword ptr [rbp-616], rax
  mov rdx, [rbp-40]
  mov rax, [rdx+16]
  mov rdx, [rbp-40]
  mov rax, [rdx+24]
  mov rdx, [rbp-40]
  mov rax, [rdx+32]
  mov rdx, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+40]
  mov qword ptr [rbp-648], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-656], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-664], rax
  mov rax, [rbp-616]
  mov qword ptr [rbp-672], rax
  mov rdi, [rbp-656]
  mov rsi, [rbp-664]
  mov rdx, rax
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_termHasUnsolvedMetaFuel
  test rax, rax
  je .L421
  mov rax, 1
  jmp .L422
  .L421:
  sub rbx, 1
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], rax
  mov rax, [rbp-648]
  mov qword ptr [rbp-648], 0
  mov qword ptr [rbp-32], rax
  jmp .L376
  .L422:
  jmp .L420
  .L419:
  cmp qword ptr [rbp-48], 9
  jne .L423
  .L419x:
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov qword ptr [rbp-680], rax
  mov rdx, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-688], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-696], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-704], rax
  mov rax, [rbp-680]
  mov qword ptr [rbp-680], 0
  mov qword ptr [rbp-712], rax
  mov rdi, [rbp-696]
  mov rsi, [rbp-704]
  mov qword ptr [rbp-704], 0
  mov rdx, rax
  mov qword ptr [rbp-712], 0
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_termHasUnsolvedMetaFuel
  test rax, rax
  je .L425
  mov rax, 1
  jmp .L426
  .L425:
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-720], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-728], rax
  mov rax, [rbp-688]
  mov qword ptr [rbp-688], 0
  mov qword ptr [rbp-736], rax
  mov rdi, [rbp-720]
  mov rsi, [rbp-728]
  mov qword ptr [rbp-728], 0
  mov rdx, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_termHasUnsolvedMetaAltsFuel
  .L426:
  jmp .L424
  .L423:
  cmp qword ptr [rbp-48], 12
  jne .L427
  .L423x:
  mov rdx, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+8]
  mov rax, 0
  jmp .L428
  .L427:
  cmp qword ptr [rbp-48], 13
  jne .L429
  .L427x:
  mov rdx, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+8]
  mov rax, 0
  jmp .L430
  .L429:
  cmp qword ptr [rbp-48], 16
  jne .L431
  .L429x:
  mov rdx, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+8]
  mov rax, 0
  jmp .L432
  .L431:
  cmp qword ptr [rbp-48], 14
  jne .L433
  .L431x:
  mov rdx, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+8]
  mov rax, 0
  jmp .L434
  .L433:
  cmp qword ptr [rbp-48], 15
  jne .L435
  .L433x:
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov qword ptr [rbp-776], rax
  mov rdx, [rbp-40]
  mov rax, [rdx+16]
  mov qword ptr [rbp-784], rax
  mov rdx, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+24]
  mov qword ptr [rbp-792], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-800], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-808], rax
  mov rax, [rbp-776]
  mov qword ptr [rbp-816], rax
  mov rdi, [rbp-800]
  mov rsi, [rbp-808]
  mov rdx, rax
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_termHasUnsolvedMetaFuel
  test rax, rax
  je .L437
  mov rax, 1
  jmp .L438x
  .L437:
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-824], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-832], rax
  mov rax, [rbp-784]
  mov qword ptr [rbp-784], 0
  mov qword ptr [rbp-840], rax
  mov rdi, [rbp-824]
  mov rsi, [rbp-832]
  mov rdx, rax
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_termHasUnsolvedMetaFuel
  .L438:
  test rax, rax
  je .L439
  .L438x:
  mov rax, 1
  jmp .L440
  .L439:
  sub rbx, 1
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], rax
  mov rax, [rbp-792]
  mov qword ptr [rbp-792], 0
  mov qword ptr [rbp-32], rax
  jmp .L376
  .L440:
  jmp .L436
  .L435:
  call rt_trap_impossible
  .L436:
  .L434:
  .L432:
  .L430:
  .L428:
  .L424:
  .L420:
  .L418:
  .L416:
  .L414:
  .L412:
  .L410:
  .L406:
  .L396:
  .L392:
  .L390:
  .L388:
  .L386:
  .L380:
  .L378:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_termHasUnsolvedMetaMaybeFuel
vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_termHasUnsolvedMetaMaybeFuel:
  push rbp
  mov rbp, rsp
  sub rsp, 64
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  .L441:
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-40], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-48], rax
  cmp qword ptr [rbp-48], 1
  jne .L442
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
  jmp vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_termHasUnsolvedMetaFuel
  .L442:
  cmp qword ptr [rbp-48], 0
  jne .L444
  .L442x:
  mov rax, 0
  jmp .L445
  .L444:
  call rt_trap_impossible
  .L445:
  .L443:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_termHasUnsolvedMetaArgsFuel
vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_termHasUnsolvedMetaArgsFuel:
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 128
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-128], 0
  mov qword ptr [rbp-96], 0
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-16], 0
  mov rbx, rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  .L446:
  test rbx, rbx
  jg .L447
  .L446x:
  mov rax, 1
  jmp .L448
  .L447:
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-48], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-56], rax
  cmp qword ptr [rbp-56], 1
  jne .L449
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
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-104], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-112], rax
  mov rax, [rbp-88]
  mov qword ptr [rbp-120], rax
  mov rdi, [rbp-104]
  mov rsi, [rbp-112]
  mov rdx, rax
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_termHasUnsolvedMetaFuel
  test rax, rax
  je .L451
  mov rax, 1
  jmp .L452
  .L451:
  sub rbx, 1
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], rax
  mov rax, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov qword ptr [rbp-32], rax
  jmp .L446
  .L452:
  jmp .L450
  .L449:
  cmp qword ptr [rbp-56], 0
  jne .L453
  .L449x:
  mov rax, 0
  jmp .L454
  .L453:
  call rt_trap_impossible
  .L454:
  .L450:
  .L448:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_termHasUnsolvedMetaAltsFuel
vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_termHasUnsolvedMetaAltsFuel:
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
  .L455:
  test rbx, rbx
  jg .L456
  .L455x:
  mov rax, 1
  jmp .L457
  .L456:
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-40], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-48], rax
  cmp qword ptr [rbp-48], 0
  jne .L458
  mov rax, 0
  jmp .L459
  .L458:
  cmp qword ptr [rbp-48], 1
  jne .L460
  .L458x:
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov qword ptr [rbp-56], rax
  mov rdx, [rbp-40]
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
  mov rdx, [rbp-88]
  mov rax, [rdx+8]
  mov rdx, [rbp-88]
  mov rax, [rdx+16]
  mov qword ptr [rbp-120], rax
  mov rdi, [rbp-72]
  mov rsi, [rbp-80]
  mov rdx, rax
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_termHasUnsolvedMetaFuel
  test rax, rax
  je .L462
  mov rax, 1
  jmp .L463
  .L462:
  sub rbx, 1
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-32], rax
  jmp .L455
  .L463:
  jmp .L461
  .L460:
  call rt_trap_impossible
  .L461:
  .L459:
  .L457:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_termGlobalNames
vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_termGlobalNames:
  push rbp
  mov rbp, rsp
  sub rsp, 48
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .p2align 4
  .L464:
  call rt_alloc16
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov qword ptr [rbp-32], rdx
  mov rax, [rbp-16]
  mov qword ptr [rbp-40], rax
  mov rdi, [rbp-32]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_foldTermPlain_x36_s18
.globl vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_termAnyScoped
vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_termAnyScoped:
  push rbp
  mov rbp, rsp
  sub rsp, 64
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  .L465:
  mov rax, [rbp-16]
  mov qword ptr [rbp-40], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-48], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-56], rax
  mov rax, [rbp-40]
  mov rax, [rax+8]
  cmp rax, 2
  jne .L466
  mov rsi, [rbp-48]
  mov rdx, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov rdi, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov r11, [rdi]
  call r11
  jmp .L467
  .L466:
  mov rax, [rbp-56]
  push rax
  mov rax, [rbp-48]
  push rax
  mov rdx, rsp
  mov rsi, 2
  mov rdi, [rbp-40]
  call rt_apply
  add rsp, 16
  .L467:
  test rax, rax
  je .L468
  .L467x:
  mov rax, 1
  jmp .L469
  .L468:
  mov rdi, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov rsi, [rbp-24]
  mov rdx, [rbp-32]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_termAnyScopedKids
  .L469:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_termAnyScopedKids
vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_termAnyScopedKids:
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
  mov qword ptr [rbp-640], 0
  mov qword ptr [rbp-592], 0
  mov qword ptr [rbp-584], 0
  mov qword ptr [rbp-576], 0
  mov qword ptr [rbp-536], 0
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
  .L470:
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-40], rax
  mov rdx, rax
  mov rax, [rdx]
  mov r12, rax
  cmp r12, 16
  jne .L471
  mov rdx, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+8]
  mov rax, 0
  jmp .L472
  .L471:
  cmp r12, 15
  jne .L473
  .L471x:
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov qword ptr [rbp-64], rax
  mov rdx, [rbp-40]
  mov rax, [rdx+16]
  mov qword ptr [rbp-72], rax
  mov rdx, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+24]
  mov qword ptr [rbp-80], rax
  mov rdi, [rbp-16]
  mov rsi, rbx
  mov rdx, [rbp-64]
  mov qword ptr [rbp-64], 0
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_termAnyScoped
  test rax, rax
  je .L475
  mov rax, 1
  jmp .L476x
  .L475:
  mov rdi, [rbp-16]
  mov rsi, rbx
  mov rdx, [rbp-72]
  mov qword ptr [rbp-72], 0
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_termAnyScoped
  .L476:
  test rax, rax
  je .L477
  .L476x:
  mov rax, 1
  jmp .L478
  .L477:
  mov rdi, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov rsi, rbx
  mov rdx, [rbp-80]
  mov rsp, rbp
  pop rbp
  pop r12
  pop rbx
  jmp vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_termAnyScoped
  .L478:
  jmp .L474
  .L473:
  cmp r12, 14
  jne .L479
  .L473x:
  mov rdx, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+8]
  mov rax, 0
  jmp .L480
  .L479:
  cmp r12, 13
  jne .L481
  .L479x:
  mov rdx, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+8]
  mov rax, 0
  jmp .L482
  .L481:
  cmp r12, 12
  jne .L483
  .L481x:
  mov rdx, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+8]
  mov rax, 0
  jmp .L484
  .L483:
  cmp r12, 9
  jne .L485
  .L483x:
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov qword ptr [rbp-112], rax
  mov rdx, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-120], rax
  mov rdi, [rbp-16]
  mov rsi, rbx
  mov rdx, [rbp-112]
  mov qword ptr [rbp-112], 0
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_termAnyScoped
  test rax, rax
  je .L487
  mov rax, 1
  jmp .L488
  .L487:
  mov rdi, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov rsi, rbx
  mov rdx, [rbp-120]
  mov rsp, rbp
  pop rbp
  pop r12
  pop rbx
  jmp vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_termAnyScopedAlts
  .L488:
  jmp .L486
  .L485:
  cmp r12, 11
  jne .L489
  .L485x:
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov qword ptr [rbp-128], rax
  mov rdx, [rbp-40]
  mov rax, [rdx+16]
  mov rdx, [rbp-40]
  mov rax, [rdx+24]
  mov qword ptr [rbp-144], rax
  mov rdx, [rbp-40]
  mov rax, [rdx+32]
  mov rdx, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+40]
  mov qword ptr [rbp-160], rax
  mov rdi, [rbp-16]
  mov rsi, rbx
  mov rdx, [rbp-128]
  mov qword ptr [rbp-128], 0
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_termAnyScoped
  test rax, rax
  je .L491
  mov rax, 1
  jmp .L492
  .L491:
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
  jmp vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_termAnyScoped
  .L492:
  jmp .L490
  .L489:
  cmp r12, 10
  jne .L493
  .L489x:
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov qword ptr [rbp-224], rax
  mov rdx, [rbp-40]
  mov rax, [rdx+16]
  mov rdx, [rbp-40]
  mov rax, [rdx+24]
  mov rdx, [rbp-40]
  mov rax, [rdx+32]
  mov rdx, [rbp-40]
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
  jmp vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_termAnyScoped
  .L493:
  cmp r12, 17
  jne .L495
  .L493x:
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov rdx, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-280], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-288], rax
  cmp qword ptr [rbp-288], 1
  jne .L497
  mov rdx, [rbp-280]
  mov rax, [rdx+8]
  mov qword ptr [rbp-296], rax
  mov rdx, [rbp-280]
  mov qword ptr [rbp-280], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-304], rax
  mov rax, [rbp-296]
  mov qword ptr [rbp-296], 0
  mov qword ptr [rbp-312], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-320], rax
  mov rdx, [rbp-312]
  mov qword ptr [rbp-312], 0
  mov rax, [rdx+8]
  mov rdi, [rbp-16]
  mov rsi, rbx
  mov rdx, [rbp-320]
  mov qword ptr [rbp-320], 0
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_termAnyScoped
  test rax, rax
  je .L499
  mov rax, 1
  jmp .L500
  .L499:
  mov rdi, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov rsi, rbx
  mov rdx, [rbp-304]
  mov rsp, rbp
  pop rbp
  pop r12
  pop rbx
  jmp vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_termAnyScopedArgs
  .L500:
  jmp .L498
  .L497:
  cmp qword ptr [rbp-288], 0
  jne .L501
  .L497x:
  mov rax, 0
  jmp .L502
  .L501:
  call rt_trap_impossible
  .L502:
  .L498:
  jmp .L496
  .L495:
  cmp r12, 8
  jne .L503
  .L495x:
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov rdx, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-352], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-360], rax
  cmp qword ptr [rbp-360], 1
  jne .L505
  mov rdx, [rbp-352]
  mov rax, [rdx+8]
  mov qword ptr [rbp-368], rax
  mov rdx, [rbp-352]
  mov qword ptr [rbp-352], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-376], rax
  mov rax, [rbp-368]
  mov qword ptr [rbp-368], 0
  mov qword ptr [rbp-384], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-392], rax
  mov rdx, [rbp-384]
  mov qword ptr [rbp-384], 0
  mov rax, [rdx+8]
  mov rdi, [rbp-16]
  mov rsi, rbx
  mov rdx, [rbp-392]
  mov qword ptr [rbp-392], 0
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_termAnyScoped
  test rax, rax
  je .L507
  mov rax, 1
  jmp .L508
  .L507:
  mov rdi, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov rsi, rbx
  mov rdx, [rbp-376]
  mov rsp, rbp
  pop rbp
  pop r12
  pop rbx
  jmp vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_termAnyScopedArgs
  .L508:
  jmp .L506
  .L505:
  cmp qword ptr [rbp-360], 0
  jne .L509
  .L505x:
  mov rax, 0
  jmp .L510
  .L509:
  call rt_trap_impossible
  .L510:
  .L506:
  jmp .L504
  .L503:
  cmp r12, 18
  jne .L511
  .L503x:
  mov rdx, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+8]
  mov rax, 0
  jmp .L512
  .L511:
  cmp r12, 7
  jne .L513
  .L511x:
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov rdx, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-432], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-440], rax
  cmp qword ptr [rbp-440], 1
  jne .L515
  mov rdx, [rbp-432]
  mov rax, [rdx+8]
  mov qword ptr [rbp-448], rax
  mov rdx, [rbp-432]
  mov qword ptr [rbp-432], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-456], rax
  mov rax, [rbp-448]
  mov qword ptr [rbp-448], 0
  mov qword ptr [rbp-464], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-472], rax
  mov rdx, [rbp-464]
  mov qword ptr [rbp-464], 0
  mov rax, [rdx+8]
  mov rdi, [rbp-16]
  mov rsi, rbx
  mov rdx, [rbp-472]
  mov qword ptr [rbp-472], 0
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_termAnyScoped
  test rax, rax
  je .L517
  mov rax, 1
  jmp .L518
  .L517:
  mov rdi, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov rsi, rbx
  mov rdx, [rbp-456]
  mov rsp, rbp
  pop rbp
  pop r12
  pop rbx
  jmp vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_termAnyScopedArgs
  .L518:
  jmp .L516
  .L515:
  cmp qword ptr [rbp-440], 0
  jne .L519
  .L515x:
  mov rax, 0
  jmp .L520
  .L519:
  call rt_trap_impossible
  .L520:
  .L516:
  jmp .L514
  .L513:
  cmp r12, 6
  jne .L521
  .L513x:
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov qword ptr [rbp-488], rax
  mov rdx, [rbp-40]
  mov rax, [rdx+16]
  mov qword ptr [rbp-496], rax
  mov rdx, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+24]
  mov rdi, [rbp-16]
  mov rsi, rbx
  mov rdx, [rbp-488]
  mov qword ptr [rbp-488], 0
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_termAnyScoped
  test rax, rax
  je .L523
  mov rax, 1
  jmp .L524
  .L523:
  mov rdi, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov rsi, rbx
  mov rdx, [rbp-496]
  mov rsp, rbp
  pop rbp
  pop r12
  pop rbx
  jmp vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_termAnyScoped
  .L524:
  jmp .L522
  .L521:
  cmp r12, 5
  jne .L525
  .L521x:
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov rdx, [rbp-40]
  mov rax, [rdx+16]
  mov rdx, [rbp-40]
  mov rax, [rdx+24]
  mov qword ptr [rbp-528], rax
  mov rdx, [rbp-40]
  mov rax, [rdx+32]
  mov rdx, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+40]
  mov qword ptr [rbp-544], rax
  mov rdi, [rbp-16]
  mov rsi, rbx
  mov rdx, [rbp-528]
  mov qword ptr [rbp-528], 0
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_termAnyScopedSlot
  test rax, rax
  je .L527
  mov rax, 1
  jmp .L528
  .L527:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-552], rax
  mov rax, rbx
  add rax, 1
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-560], rax
  mov rax, [rbp-544]
  mov qword ptr [rbp-544], 0
  mov qword ptr [rbp-568], rax
  mov rdi, [rbp-552]
  mov qword ptr [rbp-552], 0
  mov rsi, [rbp-560]
  mov rdx, rax
  mov rsp, rbp
  pop rbp
  pop r12
  pop rbx
  jmp vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_termAnyScoped
  .L528:
  jmp .L526
  .L525:
  cmp r12, 4
  jne .L529
  .L525x:
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov rdx, [rbp-40]
  mov rax, [rdx+16]
  mov rdx, [rbp-40]
  mov rax, [rdx+24]
  mov rdx, [rbp-40]
  mov rax, [rdx+32]
  mov qword ptr [rbp-600], rax
  mov rdx, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+40]
  mov qword ptr [rbp-608], rax
  mov rdi, [rbp-16]
  mov rsi, rbx
  mov rdx, [rbp-600]
  mov qword ptr [rbp-600], 0
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_termAnyScoped
  test rax, rax
  je .L531
  mov rax, 1
  jmp .L532
  .L531:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-616], rax
  mov rax, rbx
  add rax, 1
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-624], rax
  mov rax, [rbp-608]
  mov qword ptr [rbp-608], 0
  mov qword ptr [rbp-632], rax
  mov rdi, [rbp-616]
  mov qword ptr [rbp-616], 0
  mov rsi, [rbp-624]
  mov rdx, rax
  mov rsp, rbp
  pop rbp
  pop r12
  pop rbx
  jmp vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_termAnyScoped
  .L532:
  jmp .L530
  .L529:
  cmp r12, 3
  jne .L533
  .L529x:
  mov rdx, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+8]
  mov rax, 0
  jmp .L534
  .L533:
  cmp r12, 2
  jne .L535
  .L533x:
  mov rdx, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+8]
  mov rax, 0
  jmp .L536
  .L535:
  cmp r12, 1
  jne .L537
  .L535x:
  mov rdx, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+8]
  mov rax, 0
  jmp .L538
  .L537:
  test r12, r12
  jne .L539
  .L537x:
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov rdx, [rbp-40]
  mov rax, [rdx+16]
  mov rdx, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+24]
  mov rax, 0
  jmp .L540
  .L539:
  call rt_trap_impossible
  .L540:
  .L538:
  .L536:
  .L534:
  .L530:
  .L526:
  .L522:
  .L514:
  .L512:
  .L504:
  .L496:
  .L494:
  .L490:
  .L486:
  .L484:
  .L482:
  .L480:
  .L474:
  .L472:
  mov rsp, rbp
  pop rbp
  pop r12
  pop rbx
  ret
.globl vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_termAnyScopedSlot
vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_termAnyScopedSlot:
  push rbp
  mov rbp, rsp
  sub rsp, 208
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-208], 0
  mov qword ptr [rbp-192], 0
  mov qword ptr [rbp-184], 0
  mov qword ptr [rbp-168], 0
  mov qword ptr [rbp-160], 0
  mov qword ptr [rbp-120], 0
  mov qword ptr [rbp-96], 0
  mov qword ptr [rbp-88], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  .L541:
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-40], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-48], rax
  cmp qword ptr [rbp-48], 1
  jne .L542
  mov rdx, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-56], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-64], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-80], rax
  mov rdx, rax
  mov rax, [rdx]
  mov rdx, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov rax, [rdx+8]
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
  mov rdi, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov rsi, [rbp-72]
  mov rdx, rax
  mov qword ptr [rbp-128], 0
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_termAnyScopedMaybe
  test rax, rax
  je .L544
  mov rax, 1
  jmp .L545
  .L544:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-136], rax
  mov rax, [rbp-24]
  add rax, 1
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-144], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-152], rax
  mov rdx, rax
  mov rax, [rdx]
  mov rdx, [rbp-152]
  mov qword ptr [rbp-152], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-176], rax
  mov rdx, rax
  mov rax, [rdx]
  mov rdx, [rbp-176]
  mov qword ptr [rbp-176], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-200], rax
  mov rdi, [rbp-136]
  mov qword ptr [rbp-136], 0
  mov rsi, [rbp-144]
  mov rdx, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_termAnyScopedMaybe
  .L545:
  jmp .L543
  .L542:
  cmp qword ptr [rbp-48], 0
  jne .L546
  .L542x:
  mov rax, 0
  jmp .L547
  .L546:
  call rt_trap_impossible
  .L547:
  .L543:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_termAnyScopedMaybe
vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_termAnyScopedMaybe:
  push rbp
  mov rbp, rsp
  sub rsp, 64
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  .L548:
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-40], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-48], rax
  cmp qword ptr [rbp-48], 1
  jne .L549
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
  jmp vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_termAnyScoped
  .L549:
  cmp qword ptr [rbp-48], 0
  jne .L551
  .L549x:
  mov rax, 0
  jmp .L552
  .L551:
  call rt_trap_impossible
  .L552:
  .L550:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_termAnyScopedArgs
vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_termAnyScopedArgs:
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
  .L553:
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-40], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-48], rax
  cmp qword ptr [rbp-48], 1
  jne .L554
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
  mov rdi, [rbp-16]
  mov rsi, rbx
  mov rdx, [rbp-80]
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_termAnyScoped
  test rax, rax
  je .L556
  mov rax, 1
  jmp .L557
  .L556:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-32], rax
  jmp .L553
  .L557:
  jmp .L555
  .L554:
  cmp qword ptr [rbp-48], 0
  jne .L558
  .L554x:
  mov rax, 0
  jmp .L559
  .L558:
  call rt_trap_impossible
  .L559:
  .L555:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_termAnyScopedAlts
vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_termAnyScopedAlts:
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
  .L560:
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-40], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-48], rax
  cmp qword ptr [rbp-48], 1
  jne .L561
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov qword ptr [rbp-56], rax
  mov rdx, [rbp-40]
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
  mov rdx, [rbp-88]
  mov rax, [rdx+8]
  mov qword ptr [rbp-104], rax
  mov rdx, [rbp-88]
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
  mov rdx, [rbp-160]
  mov rax, [rdx+8]
  mov rdx, [rbp-160]
  mov rax, [rdx+16]
  mov qword ptr [rbp-192], rax
  mov rdi, [rbp-72]
  mov rsi, [rbp-152]
  mov rdx, rax
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_termAnyScoped
  test rax, rax
  je .L563
  mov rax, 1
  jmp .L564
  .L563:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-32], rax
  jmp .L560
  .L564:
  jmp .L562
  .L561:
  cmp qword ptr [rbp-48], 0
  jne .L565
  .L561x:
  mov rax, 0
  jmp .L566
  .L565:
  call rt_trap_impossible
  .L566:
  .L562:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_mapTermScoped_lam582
vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_mapTermScoped_lam582:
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
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov rdx, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+16]
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-80], rax
  mov rdx, rax
  mov rax, [rdx]
  mov rdx, [rbp-80]
  mov rax, [rdx+8]
  mov qword ptr [rbp-96], rax
  mov rdx, [rbp-80]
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
  mov rdx, [rbp-136]
  mov rax, [rdx+8]
  mov qword ptr [rbp-152], rax
  mov rdx, [rbp-136]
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
  mov rdx, [rbp-208]
  mov rax, [rdx+8]
  mov rdx, [rbp-208]
  mov qword ptr [rbp-208], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-240], rax
  mov rdi, [rbp-120]
  mov qword ptr [rbp-120], 0
  mov rsi, [rbp-200]
  mov rdx, rax
  mov qword ptr [rbp-240], 0
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_mapTermScoped
  mov qword ptr [rbp-248], rax
  call rt_alloc32
  mov qword ptr [rbp-256], rax
  mov rax, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov rdx, [rbp-256]
  mov qword ptr [rdx], rax
  mov rax, [rbp-112]
  mov qword ptr [rbp-112], 0
  mov rdx, [rbp-256]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-248]
  mov qword ptr [rbp-248], 0
  mov rdx, [rbp-256]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_mapTermScoped_lam589
vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_mapTermScoped_lam589:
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
  call vuna_Base_x46_Data_x46_Pair_x46_firstOf
  mov qword ptr [rbp-64], rax
  mov rdi, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rsi, [rbp-48]
  mov rdx, rax
  mov qword ptr [rbp-64], 0
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_mapTermScoped
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-80], rax
  mov rdi, rax
  mov qword ptr [rbp-80], 0
  call vuna_Base_x46_Data_x46_Pair_x46_secondOf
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
  mov rdx, [rbp-96]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_mapTermScoped_lam592
vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_mapTermScoped_lam592:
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
  call vuna_Base_x46_Data_x46_Pair_x46_firstOf
  mov qword ptr [rbp-64], rax
  mov rdi, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rsi, [rbp-48]
  mov rdx, rax
  mov qword ptr [rbp-64], 0
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_mapTermScoped
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-80], rax
  mov rdi, rax
  mov qword ptr [rbp-80], 0
  call vuna_Base_x46_Data_x46_Pair_x46_secondOf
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
  mov rdx, [rbp-96]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_mapTermScoped_lam597
vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_mapTermScoped_lam597:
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
  call vuna_Base_x46_Data_x46_Pair_x46_firstOf
  mov qword ptr [rbp-64], rax
  mov rdi, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rsi, [rbp-48]
  mov rdx, rax
  mov qword ptr [rbp-64], 0
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_mapTermScoped
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-80], rax
  mov rdi, rax
  mov qword ptr [rbp-80], 0
  call vuna_Base_x46_Data_x46_Pair_x46_secondOf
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
  mov rdx, [rbp-96]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_mapTermScoped_lam640
vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_mapTermScoped_lam640:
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
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov rdx, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+16]
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-80], rax
  mov rdx, rax
  mov rax, [rdx]
  mov rdx, [rbp-80]
  mov rax, [rdx+8]
  mov qword ptr [rbp-96], rax
  mov rdx, [rbp-80]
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
  mov rdx, [rbp-136]
  mov rax, [rdx+8]
  mov qword ptr [rbp-152], rax
  mov rdx, [rbp-136]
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
  mov rdx, [rbp-208]
  mov rax, [rdx+8]
  mov rdx, [rbp-208]
  mov qword ptr [rbp-208], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-240], rax
  mov rdi, [rbp-120]
  mov qword ptr [rbp-120], 0
  mov rsi, [rbp-200]
  mov rdx, rax
  mov qword ptr [rbp-240], 0
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_mapTermScoped
  mov qword ptr [rbp-248], rax
  call rt_alloc32
  mov qword ptr [rbp-256], rax
  mov rax, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov rdx, [rbp-256]
  mov qword ptr [rdx], rax
  mov rax, [rbp-112]
  mov qword ptr [rbp-112], 0
  mov rdx, [rbp-256]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-248]
  mov qword ptr [rbp-248], 0
  mov rdx, [rbp-256]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_mapTermScoped_lam647
vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_mapTermScoped_lam647:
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
  call vuna_Base_x46_Data_x46_Pair_x46_firstOf
  mov qword ptr [rbp-64], rax
  mov rdi, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rsi, [rbp-48]
  mov rdx, rax
  mov qword ptr [rbp-64], 0
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_mapTermScoped
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-80], rax
  mov rdi, rax
  mov qword ptr [rbp-80], 0
  call vuna_Base_x46_Data_x46_Pair_x46_secondOf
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
  mov rdx, [rbp-96]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_mapTermScoped_lam650
vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_mapTermScoped_lam650:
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
  call vuna_Base_x46_Data_x46_Pair_x46_firstOf
  mov qword ptr [rbp-64], rax
  mov rdi, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rsi, [rbp-48]
  mov rdx, rax
  mov qword ptr [rbp-64], 0
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_mapTermScoped
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-80], rax
  mov rdi, rax
  mov qword ptr [rbp-80], 0
  call vuna_Base_x46_Data_x46_Pair_x46_secondOf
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
  mov rdx, [rbp-96]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_mapTermScoped_lam655
vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_mapTermScoped_lam655:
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
  call vuna_Base_x46_Data_x46_Pair_x46_firstOf
  mov qword ptr [rbp-64], rax
  mov rdi, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rsi, [rbp-48]
  mov rdx, rax
  mov qword ptr [rbp-64], 0
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_mapTermScoped
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-80], rax
  mov rdi, rax
  mov qword ptr [rbp-80], 0
  call vuna_Base_x46_Data_x46_Pair_x46_secondOf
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
  mov rdx, [rbp-96]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_mapTermScoped
vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_mapTermScoped:
  push rbx
  push r12
  push r13
  push r14
  push rbp
  mov rbp, rsp
  sub rsp, 3360
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-3360], 0
  mov qword ptr [rbp-3280], 0
  mov qword ptr [rbp-3248], 0
  mov qword ptr [rbp-3224], 0
  mov qword ptr [rbp-3200], 0
  mov qword ptr [rbp-2720], 0
  mov qword ptr [rbp-2696], 0
  mov qword ptr [rbp-2672], 0
  mov qword ptr [rbp-2440], 0
  mov qword ptr [rbp-1920], 0
  mov qword ptr [rbp-1896], 0
  mov qword ptr [rbp-1872], 0
  mov qword ptr [rbp-1720], 0
  mov qword ptr [rbp-1712], 0
  mov qword ptr [rbp-1616], 0
  mov qword ptr [rbp-1592], 0
  mov qword ptr [rbp-1568], 0
  mov qword ptr [rbp-1088], 0
  mov qword ptr [rbp-1064], 0
  mov qword ptr [rbp-1040], 0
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
  .L567:
  mov rax, [rbp-16]
  mov qword ptr [rbp-40], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-48], rax
  cmp qword ptr [rbp-48], 1
  jne .L568
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov qword ptr [rbp-56], rax
  mov rdx, [rbp-40]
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
  jne .L570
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
  mov rdx, [rbp-104]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-104], 0
  jmp .L571
  .L570:
  cmp r13, 15
  jne .L572
  .L570x:
  mov rdx, [rbp-72]
  mov rax, [rdx+8]
  mov qword ptr [rbp-112], rax
  mov rdx, [rbp-72]
  mov rax, [rdx+16]
  mov qword ptr [rbp-120], rax
  mov rdx, [rbp-72]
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
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_mapTermScoped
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
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_mapTermScoped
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
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_mapTermScoped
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
  mov rdx, [rbp-232]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-192]
  mov qword ptr [rbp-192], 0
  mov rdx, [rbp-232]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-224]
  mov qword ptr [rbp-224], 0
  mov rdx, [rbp-232]
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  mov qword ptr [rbp-232], 0
  jmp .L573
  .L572:
  cmp r13, 14
  jne .L574
  .L572x:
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
  mov rdx, [rbp-256]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-256], 0
  jmp .L575
  .L574:
  cmp r13, 13
  jne .L576
  .L574x:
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
  mov rdx, [rbp-280]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-280], 0
  jmp .L577
  .L576:
  cmp r13, 12
  jne .L578
  .L576x:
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
  mov rdx, [rbp-304]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-304], 0
  jmp .L579
  .L578:
  cmp r13, 9
  jne .L580
  .L578x:
  mov rdx, [rbp-72]
  mov rax, [rdx+8]
  mov qword ptr [rbp-312], rax
  mov rdx, [rbp-72]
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
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_mapTermScoped
  mov qword ptr [rbp-352], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-360], rax
  lea rax, [rip + vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_mapTermScoped_lam582]
  mov rdx, [rbp-360]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-360]
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov rdx, [rbp-360]
  mov qword ptr [rdx+16], rax
  mov rax, rbx
  mov rdx, [rbp-360]
  mov qword ptr [rdx+24], rax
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
  mov rdx, [rbp-392]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-384]
  mov qword ptr [rbp-384], 0
  mov rdx, [rbp-392]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-392], 0
  jmp .L581
  .L580:
  cmp r13, 11
  jne .L583
  .L580x:
  mov rdx, [rbp-72]
  mov rax, [rdx+8]
  mov qword ptr [rbp-400], rax
  mov rdx, [rbp-72]
  mov rax, [rdx+16]
  mov qword ptr [rbp-408], rax
  mov rdx, [rbp-72]
  mov rax, [rdx+24]
  mov qword ptr [rbp-416], rax
  mov rdx, [rbp-72]
  mov rax, [rdx+32]
  mov qword ptr [rbp-424], rax
  mov rdx, [rbp-72]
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
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_mapTermScoped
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
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_mapTermScoped
  mov qword ptr [rbp-552], rax
  mov rdi, 48
  call rt_alloc_fast
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-560], rax
  mov rdx, rax
  mov qword ptr [rdx], 11
  mov rax, [rbp-464]
  mov qword ptr [rbp-464], 0
  mov rdx, [rbp-560]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-472]
  mov qword ptr [rbp-472], 0
  mov rdx, [rbp-560]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-480]
  mov qword ptr [rbp-480], 0
  mov rdx, [rbp-560]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-488]
  mov qword ptr [rbp-488], 0
  mov rdx, [rbp-560]
  mov qword ptr [rdx+32], rax
  mov rax, [rbp-552]
  mov qword ptr [rbp-552], 0
  mov rdx, [rbp-560]
  mov qword ptr [rdx+40], rax
  mov rax, rdx
  mov qword ptr [rbp-560], 0
  jmp .L584
  .L583:
  cmp r13, 10
  jne .L585
  .L583x:
  mov rdx, [rbp-72]
  mov rax, [rdx+8]
  mov qword ptr [rbp-568], rax
  mov rdx, [rbp-72]
  mov rax, [rdx+16]
  mov qword ptr [rbp-576], rax
  mov rdx, [rbp-72]
  mov rax, [rdx+24]
  mov qword ptr [rbp-584], rax
  mov rdx, [rbp-72]
  mov rax, [rdx+32]
  mov qword ptr [rbp-592], rax
  mov rdx, [rbp-72]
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
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_mapTermScoped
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
  mov rdx, [rbp-672]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-640]
  mov qword ptr [rbp-640], 0
  mov rdx, [rbp-672]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-648]
  mov qword ptr [rbp-648], 0
  mov rdx, [rbp-672]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-656]
  mov rdx, [rbp-672]
  mov qword ptr [rdx+32], rax
  mov rax, [rbp-664]
  mov rdx, [rbp-672]
  mov qword ptr [rdx+40], rax
  mov rax, rdx
  mov qword ptr [rbp-672], 0
  jmp .L586
  .L585:
  cmp r13, 17
  jne .L587
  .L585x:
  mov rdx, [rbp-72]
  mov rax, [rdx+8]
  mov qword ptr [rbp-680], rax
  mov rdx, [rbp-72]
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
  lea rax, [rip + vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_mapTermScoped_lam589]
  mov rdx, [rbp-704]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-704]
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov rdx, [rbp-704]
  mov qword ptr [rdx+16], rax
  mov rax, rbx
  mov rdx, [rbp-704]
  mov qword ptr [rdx+24], rax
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
  mov rdx, [rbp-736]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-728]
  mov qword ptr [rbp-728], 0
  mov rdx, [rbp-736]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-736], 0
  jmp .L588
  .L587:
  cmp r13, 8
  jne .L590
  .L587x:
  mov rdx, [rbp-72]
  mov rax, [rdx+8]
  mov qword ptr [rbp-744], rax
  mov rdx, [rbp-72]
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
  lea rax, [rip + vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_mapTermScoped_lam592]
  mov rdx, [rbp-768]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-768]
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov rdx, [rbp-768]
  mov qword ptr [rdx+16], rax
  mov rax, rbx
  mov rdx, [rbp-768]
  mov qword ptr [rdx+24], rax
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
  mov rdx, [rbp-800]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-792]
  mov qword ptr [rbp-792], 0
  mov rdx, [rbp-800]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-800], 0
  jmp .L591
  .L590:
  cmp r13, 18
  jne .L593
  .L590x:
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
  mov rdx, [rbp-824]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-824], 0
  jmp .L594
  .L593:
  cmp r13, 7
  jne .L595
  .L593x:
  mov rdx, [rbp-72]
  mov rax, [rdx+8]
  mov qword ptr [rbp-832], rax
  mov rdx, [rbp-72]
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
  lea rax, [rip + vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_mapTermScoped_lam597]
  mov rdx, [rbp-856]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-856]
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov rdx, [rbp-856]
  mov qword ptr [rdx+16], rax
  mov rax, rbx
  mov rdx, [rbp-856]
  mov qword ptr [rdx+24], rax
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
  mov rdx, [rbp-888]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-880]
  mov qword ptr [rbp-880], 0
  mov rdx, [rbp-888]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-888], 0
  jmp .L596
  .L595:
  cmp r13, 6
  jne .L598
  .L595x:
  mov rdx, [rbp-72]
  mov rax, [rdx+8]
  mov qword ptr [rbp-896], rax
  mov rdx, [rbp-72]
  mov rax, [rdx+16]
  mov qword ptr [rbp-904], rax
  mov rdx, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov rax, [rdx+24]
  mov qword ptr [rbp-912], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-920], rax
  mov rax, rbx
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-928], rax
  mov rax, [rbp-896]
  mov qword ptr [rbp-896], 0
  mov qword ptr [rbp-936], rax
  mov rdi, [rbp-920]
  mov qword ptr [rbp-920], 0
  mov rsi, [rbp-928]
  mov rdx, rax
  mov qword ptr [rbp-936], 0
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_mapTermScoped
  mov qword ptr [rbp-944], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-952], rax
  mov rax, rbx
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-960], rax
  mov rax, [rbp-904]
  mov qword ptr [rbp-904], 0
  mov qword ptr [rbp-968], rax
  mov rdi, [rbp-952]
  mov qword ptr [rbp-952], 0
  mov rsi, [rbp-960]
  mov rdx, rax
  mov qword ptr [rbp-968], 0
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_mapTermScoped
  mov qword ptr [rbp-976], rax
  mov rax, [rbp-912]
  mov qword ptr [rbp-912], 0
  mov qword ptr [rbp-984], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-992], rax
  mov rdx, rax
  mov qword ptr [rdx], 6
  mov rax, [rbp-944]
  mov qword ptr [rbp-944], 0
  mov rdx, [rbp-992]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-976]
  mov qword ptr [rbp-976], 0
  mov rdx, [rbp-992]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-984]
  mov qword ptr [rbp-984], 0
  mov rdx, [rbp-992]
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  mov qword ptr [rbp-992], 0
  jmp .L599
  .L598:
  cmp r13, 5
  jne .L600
  .L598x:
  mov rdx, [rbp-72]
  mov rax, [rdx+8]
  mov qword ptr [rbp-1000], rax
  mov rdx, [rbp-72]
  mov rax, [rdx+16]
  mov qword ptr [rbp-1008], rax
  mov rdx, [rbp-72]
  mov rax, [rdx+24]
  mov qword ptr [rbp-1016], rax
  mov rdx, [rbp-72]
  mov rax, [rdx+32]
  mov qword ptr [rbp-1024], rax
  mov rdx, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov rax, [rdx+40]
  mov qword ptr [rbp-1032], rax
  mov rax, [rbp-1016]
  mov qword ptr [rbp-1016], 0
  mov qword ptr [rbp-1048], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-1056], rax
  cmp qword ptr [rbp-1056], 1
  jne .L602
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
  mov qword ptr [rbp-1096], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-1104], rax
  mov rdx, [rbp-1096]
  mov qword ptr [rbp-1096], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-1112], rax
  mov rax, [rbp-1104]
  mov qword ptr [rbp-1104], 0
  mov qword ptr [rbp-1120], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-1128], rax
  cmp qword ptr [rbp-1128], 0
  jne .L604
  call rt_alloc16
  mov qword ptr [rbp-1136], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  mov qword ptr [rbp-1136], 0
  jmp .L605
  .L604:
  cmp qword ptr [rbp-1128], 1
  jne .L606
  .L604x:
  mov rdx, [rbp-1120]
  mov qword ptr [rbp-1120], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-1144], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-1152], rax
  mov rax, rbx
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-1160], rax
  mov rax, [rbp-1144]
  mov qword ptr [rbp-1144], 0
  mov qword ptr [rbp-1168], rax
  mov rdi, [rbp-1152]
  mov qword ptr [rbp-1152], 0
  mov rsi, [rbp-1160]
  mov rdx, rax
  mov qword ptr [rbp-1168], 0
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_mapTermScoped
  mov qword ptr [rbp-1176], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1184], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1176]
  mov qword ptr [rbp-1176], 0
  mov rdx, [rbp-1184]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-1184], 0
  jmp .L607
  .L606:
  call rt_trap_impossible
  .L607:
  .L605:
  mov qword ptr [rbp-1192], rax
  mov rax, [rbp-1112]
  mov qword ptr [rbp-1112], 0
  mov qword ptr [rbp-1200], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-1208], rax
  cmp qword ptr [rbp-1208], 0
  jne .L608
  call rt_alloc16
  mov qword ptr [rbp-1216], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  mov qword ptr [rbp-1216], 0
  jmp .L609
  .L608:
  cmp qword ptr [rbp-1208], 1
  jne .L610
  .L608x:
  mov rdx, [rbp-1200]
  mov qword ptr [rbp-1200], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-1224], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-1232], rax
  mov rax, rbx
  add rax, 1
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-1240], rax
  mov rax, [rbp-1224]
  mov qword ptr [rbp-1224], 0
  mov qword ptr [rbp-1248], rax
  mov rdi, [rbp-1232]
  mov qword ptr [rbp-1232], 0
  mov rsi, [rbp-1240]
  mov rdx, rax
  mov qword ptr [rbp-1248], 0
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_mapTermScoped
  mov qword ptr [rbp-1256], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1264], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1256]
  mov qword ptr [rbp-1256], 0
  mov rdx, [rbp-1264]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-1264], 0
  jmp .L611
  .L610:
  call rt_trap_impossible
  .L611:
  .L609:
  mov qword ptr [rbp-1272], rax
  mov rax, [rbp-1080]
  mov qword ptr [rbp-1080], 0
  mov qword ptr [rbp-1280], rax
  mov rax, [rbp-1192]
  mov qword ptr [rbp-1192], 0
  mov qword ptr [rbp-1288], rax
  mov rax, [rbp-1272]
  mov qword ptr [rbp-1272], 0
  mov qword ptr [rbp-1296], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1304], rax
  mov rax, [rbp-1288]
  mov qword ptr [rbp-1288], 0
  mov rdx, [rbp-1304]
  mov qword ptr [rdx], rax
  mov rax, [rbp-1296]
  mov qword ptr [rbp-1296], 0
  mov rdx, [rbp-1304]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-1304], 0
  mov qword ptr [rbp-1312], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1320], rax
  mov rax, [rbp-1280]
  mov qword ptr [rbp-1280], 0
  mov rdx, [rbp-1320]
  mov qword ptr [rdx], rax
  mov rax, [rbp-1312]
  mov qword ptr [rbp-1312], 0
  mov rdx, [rbp-1320]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-1320], 0
  mov qword ptr [rbp-1328], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1336], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1328]
  mov qword ptr [rbp-1328], 0
  mov rdx, [rbp-1336]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-1336], 0
  jmp .L603
  .L602:
  cmp qword ptr [rbp-1056], 0
  jne .L612
  .L602x:
  call rt_alloc16
  mov qword ptr [rbp-1344], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  mov qword ptr [rbp-1344], 0
  jmp .L613
  .L612:
  call rt_trap_impossible
  .L613:
  .L603:
  mov qword ptr [rbp-1352], rax
  mov rax, [rbp-1000]
  mov qword ptr [rbp-1000], 0
  mov qword ptr [rbp-1360], rax
  mov rax, [rbp-1008]
  mov qword ptr [rbp-1008], 0
  mov qword ptr [rbp-1368], rax
  mov rax, [rbp-1352]
  mov qword ptr [rbp-1352], 0
  mov qword ptr [rbp-1376], rax
  mov rax, [rbp-1024]
  mov qword ptr [rbp-1024], 0
  mov qword ptr [rbp-1384], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-1392], rax
  mov rax, rbx
  add rax, 1
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-1400], rax
  mov rax, [rbp-1032]
  mov qword ptr [rbp-1032], 0
  mov qword ptr [rbp-1408], rax
  mov rdi, [rbp-1392]
  mov qword ptr [rbp-1392], 0
  mov rsi, [rbp-1400]
  mov rdx, rax
  mov qword ptr [rbp-1408], 0
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_mapTermScoped
  mov qword ptr [rbp-1416], rax
  mov rdi, 48
  call rt_alloc_fast
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-1424], rax
  mov rdx, rax
  mov qword ptr [rdx], 5
  mov rax, [rbp-1360]
  mov qword ptr [rbp-1360], 0
  mov rdx, [rbp-1424]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1368]
  mov qword ptr [rbp-1368], 0
  mov rdx, [rbp-1424]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-1376]
  mov qword ptr [rbp-1376], 0
  mov rdx, [rbp-1424]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-1384]
  mov qword ptr [rbp-1384], 0
  mov rdx, [rbp-1424]
  mov qword ptr [rdx+32], rax
  mov rax, [rbp-1416]
  mov qword ptr [rbp-1416], 0
  mov rdx, [rbp-1424]
  mov qword ptr [rdx+40], rax
  mov rax, rdx
  mov qword ptr [rbp-1424], 0
  jmp .L601
  .L600:
  cmp r13, 4
  jne .L614
  .L600x:
  mov rdx, [rbp-72]
  mov rax, [rdx+8]
  mov qword ptr [rbp-1432], rax
  mov rdx, [rbp-72]
  mov rax, [rdx+16]
  mov qword ptr [rbp-1440], rax
  mov rdx, [rbp-72]
  mov rax, [rdx+24]
  mov qword ptr [rbp-1448], rax
  mov rdx, [rbp-72]
  mov rax, [rdx+32]
  mov qword ptr [rbp-1456], rax
  mov rdx, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov rax, [rdx+40]
  mov qword ptr [rbp-1464], rax
  mov rax, [rbp-1432]
  mov qword ptr [rbp-1432], 0
  mov qword ptr [rbp-1472], rax
  mov rax, [rbp-1440]
  mov qword ptr [rbp-1480], rax
  mov rax, [rbp-1448]
  mov qword ptr [rbp-1448], 0
  mov qword ptr [rbp-1488], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-1496], rax
  mov rax, rbx
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-1504], rax
  mov rax, [rbp-1456]
  mov qword ptr [rbp-1456], 0
  mov qword ptr [rbp-1512], rax
  mov rdi, [rbp-1496]
  mov qword ptr [rbp-1496], 0
  mov rsi, [rbp-1504]
  mov rdx, rax
  mov qword ptr [rbp-1512], 0
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_mapTermScoped
  mov qword ptr [rbp-1520], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-1528], rax
  mov rax, rbx
  add rax, 1
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-1536], rax
  mov rax, [rbp-1464]
  mov qword ptr [rbp-1464], 0
  mov qword ptr [rbp-1544], rax
  mov rdi, [rbp-1528]
  mov qword ptr [rbp-1528], 0
  mov rsi, [rbp-1536]
  mov rdx, rax
  mov qword ptr [rbp-1544], 0
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_mapTermScoped
  mov qword ptr [rbp-1552], rax
  mov rdi, 48
  call rt_alloc_fast
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-1560], rax
  mov rdx, rax
  mov qword ptr [rdx], 4
  mov rax, [rbp-1472]
  mov qword ptr [rbp-1472], 0
  mov rdx, [rbp-1560]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1480]
  mov rdx, [rbp-1560]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-1488]
  mov qword ptr [rbp-1488], 0
  mov rdx, [rbp-1560]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-1520]
  mov qword ptr [rbp-1520], 0
  mov rdx, [rbp-1560]
  mov qword ptr [rdx+32], rax
  mov rax, [rbp-1552]
  mov qword ptr [rbp-1552], 0
  mov rdx, [rbp-1560]
  mov qword ptr [rdx+40], rax
  mov rax, rdx
  mov qword ptr [rbp-1560], 0
  jmp .L615
  .L614:
  cmp r13, 3
  jne .L616
  .L614x:
  mov rdx, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-1576], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1584], rax
  mov rdx, rax
  mov qword ptr [rdx], 3
  mov rax, [rbp-1576]
  mov rdx, [rbp-1584]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-1584], 0
  jmp .L617
  .L616:
  cmp r13, 2
  jne .L618
  .L616x:
  mov rdx, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-1600], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1608], rax
  mov rdx, rax
  mov qword ptr [rdx], 2
  mov rax, [rbp-1600]
  mov qword ptr [rbp-1600], 0
  mov rdx, [rbp-1608]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-1608], 0
  jmp .L619
  .L618:
  cmp r13, 1
  jne .L620
  .L618x:
  mov rdx, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-1624], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1632], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1624]
  mov rdx, [rbp-1632]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-1632], 0
  jmp .L621
  .L620:
  test r13, r13
  jne .L622
  .L620x:
  mov rdx, [rbp-72]
  mov rax, [rdx+8]
  mov qword ptr [rbp-1640], rax
  mov rdx, [rbp-72]
  mov rax, [rdx+16]
  mov qword ptr [rbp-1648], rax
  mov rdx, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov rax, [rdx+24]
  mov qword ptr [rbp-1656], rax
  xor rax, rax
  mov r11, [rbp-1648]
  mov r10, [rbp-56]
  mov r8, rbx
  add r10, r8
  shl r10, 1
  sar r10, 1
  cmp r11, r10
  sete al
  test rax, rax
  je .L624
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], 0
  jmp .L625
  .L624:
  mov rax, [rbp-1640]
  mov qword ptr [rbp-1640], 0
  mov qword ptr [rbp-1664], rax
  mov rax, [rbp-1648]
  mov qword ptr [rbp-1672], rax
  mov rax, [rbp-1656]
  mov qword ptr [rbp-1656], 0
  mov qword ptr [rbp-1680], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-1688], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-1664]
  mov qword ptr [rbp-1664], 0
  mov rdx, [rbp-1688]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1672]
  mov rdx, [rbp-1688]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-1680]
  mov qword ptr [rbp-1680], 0
  mov rdx, [rbp-1688]
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  .L625:
  jmp .L623
  .L622:
  call rt_trap_impossible
  .L623:
  .L621:
  .L619:
  .L617:
  .L615:
  .L601:
  .L599:
  .L596:
  .L594:
  .L591:
  .L588:
  .L586:
  .L584:
  .L581:
  .L579:
  .L577:
  .L575:
  .L573:
  .L571:
  jmp .L569
  .L568:
  cmp qword ptr [rbp-48], 0
  jne .L626
  .L568x:
  mov rdx, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-1696], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-1704], rax
  mov rdx, rax
  mov rax, [rdx]
  mov r12, rax
  cmp r12, 16
  jne .L628
  mov rdx, [rbp-1704]
  mov qword ptr [rbp-1704], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-1728], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1736], rax
  mov rdx, rax
  mov qword ptr [rdx], 16
  mov rax, [rbp-1728]
  mov qword ptr [rbp-1728], 0
  mov rdx, [rbp-1736]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-1736], 0
  jmp .L629
  .L628:
  cmp r12, 15
  jne .L630
  .L628x:
  mov rdx, [rbp-1704]
  mov rax, [rdx+8]
  mov qword ptr [rbp-1744], rax
  mov rdx, [rbp-1704]
  mov rax, [rdx+16]
  mov qword ptr [rbp-1752], rax
  mov rdx, [rbp-1704]
  mov qword ptr [rbp-1704], 0
  mov rax, [rdx+24]
  mov qword ptr [rbp-1760], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-1768], rax
  mov rax, rbx
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-1776], rax
  mov rax, [rbp-1744]
  mov qword ptr [rbp-1744], 0
  mov qword ptr [rbp-1784], rax
  mov rdi, [rbp-1768]
  mov qword ptr [rbp-1768], 0
  mov rsi, [rbp-1776]
  mov rdx, rax
  mov qword ptr [rbp-1784], 0
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_mapTermScoped
  mov qword ptr [rbp-1792], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-1800], rax
  mov rax, rbx
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-1808], rax
  mov rax, [rbp-1752]
  mov qword ptr [rbp-1752], 0
  mov qword ptr [rbp-1816], rax
  mov rdi, [rbp-1800]
  mov qword ptr [rbp-1800], 0
  mov rsi, [rbp-1808]
  mov rdx, rax
  mov qword ptr [rbp-1816], 0
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_mapTermScoped
  mov qword ptr [rbp-1824], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-1832], rax
  mov rax, rbx
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-1840], rax
  mov rax, [rbp-1760]
  mov qword ptr [rbp-1760], 0
  mov qword ptr [rbp-1848], rax
  mov rdi, [rbp-1832]
  mov qword ptr [rbp-1832], 0
  mov rsi, [rbp-1840]
  mov rdx, rax
  mov qword ptr [rbp-1848], 0
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_mapTermScoped
  mov qword ptr [rbp-1856], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-1864], rax
  mov rdx, rax
  mov qword ptr [rdx], 15
  mov rax, [rbp-1792]
  mov qword ptr [rbp-1792], 0
  mov rdx, [rbp-1864]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1824]
  mov qword ptr [rbp-1824], 0
  mov rdx, [rbp-1864]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-1856]
  mov qword ptr [rbp-1856], 0
  mov rdx, [rbp-1864]
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  mov qword ptr [rbp-1864], 0
  jmp .L631
  .L630:
  cmp r12, 14
  jne .L632
  .L630x:
  mov rdx, [rbp-1704]
  mov qword ptr [rbp-1704], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-1880], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1888], rax
  mov rdx, rax
  mov qword ptr [rdx], 14
  mov rax, [rbp-1880]
  mov rdx, [rbp-1888]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-1888], 0
  jmp .L633
  .L632:
  cmp r12, 13
  jne .L634
  .L632x:
  mov rdx, [rbp-1704]
  mov qword ptr [rbp-1704], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-1904], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1912], rax
  mov rdx, rax
  mov qword ptr [rdx], 13
  mov rax, [rbp-1904]
  mov qword ptr [rbp-1904], 0
  mov rdx, [rbp-1912]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-1912], 0
  jmp .L635
  .L634:
  cmp r12, 12
  jne .L636
  .L634x:
  mov rdx, [rbp-1704]
  mov qword ptr [rbp-1704], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-1928], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1936], rax
  mov rdx, rax
  mov qword ptr [rdx], 12
  mov rax, [rbp-1928]
  mov rdx, [rbp-1936]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-1936], 0
  jmp .L637
  .L636:
  cmp r12, 9
  jne .L638
  .L636x:
  mov rdx, [rbp-1704]
  mov rax, [rdx+8]
  mov qword ptr [rbp-1944], rax
  mov rdx, [rbp-1704]
  mov qword ptr [rbp-1704], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-1952], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-1960], rax
  mov rax, rbx
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-1968], rax
  mov rax, [rbp-1944]
  mov qword ptr [rbp-1944], 0
  mov qword ptr [rbp-1976], rax
  mov rdi, [rbp-1960]
  mov qword ptr [rbp-1960], 0
  mov rsi, [rbp-1968]
  mov rdx, rax
  mov qword ptr [rbp-1976], 0
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_mapTermScoped
  mov qword ptr [rbp-1984], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-1992], rax
  lea rax, [rip + vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_mapTermScoped_lam640]
  mov rdx, [rbp-1992]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-1992]
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov rdx, [rbp-1992]
  mov qword ptr [rdx+16], rax
  mov rax, rbx
  mov rdx, [rbp-1992]
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  mov qword ptr [rbp-1992], 0
  mov qword ptr [rbp-2000], rax
  mov rax, [rbp-1952]
  mov qword ptr [rbp-1952], 0
  mov qword ptr [rbp-2008], rax
  mov rdi, [rbp-2000]
  mov qword ptr [rbp-2000], 0
  mov rsi, rax
  mov qword ptr [rbp-2008], 0
  call vuna_Base_x46_Data_x46_List_x46_map
  mov qword ptr [rbp-2016], rax
  call rt_alloc32
  mov qword ptr [rbp-2024], rax
  mov rdx, rax
  mov qword ptr [rdx], 9
  mov rax, [rbp-1984]
  mov qword ptr [rbp-1984], 0
  mov rdx, [rbp-2024]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-2016]
  mov qword ptr [rbp-2016], 0
  mov rdx, [rbp-2024]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-2024], 0
  jmp .L639
  .L638:
  cmp r12, 11
  jne .L641
  .L638x:
  mov rdx, [rbp-1704]
  mov rax, [rdx+8]
  mov qword ptr [rbp-2032], rax
  mov rdx, [rbp-1704]
  mov rax, [rdx+16]
  mov qword ptr [rbp-2040], rax
  mov rdx, [rbp-1704]
  mov rax, [rdx+24]
  mov qword ptr [rbp-2048], rax
  mov rdx, [rbp-1704]
  mov rax, [rdx+32]
  mov qword ptr [rbp-2056], rax
  mov rdx, [rbp-1704]
  mov qword ptr [rbp-1704], 0
  mov rax, [rdx+40]
  mov qword ptr [rbp-2064], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-2072], rax
  mov rax, rbx
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-2080], rax
  mov rax, [rbp-2032]
  mov qword ptr [rbp-2032], 0
  mov qword ptr [rbp-2088], rax
  mov rdi, [rbp-2072]
  mov qword ptr [rbp-2072], 0
  mov rsi, [rbp-2080]
  mov rdx, rax
  mov qword ptr [rbp-2088], 0
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_mapTermScoped
  mov qword ptr [rbp-2096], rax
  mov rax, [rbp-2040]
  mov qword ptr [rbp-2040], 0
  mov qword ptr [rbp-2104], rax
  mov rax, [rbp-2048]
  mov qword ptr [rbp-2112], rax
  mov rax, [rbp-2056]
  mov qword ptr [rbp-2056], 0
  mov qword ptr [rbp-2120], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-2128], rax
  mov rax, rbx
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-2136], rax
  mov rdi, [rbp-2048]
  mov qword ptr [rbp-2048], 0
  call vuna_Base_x46_Data_x46_List_x46_lengthInt
  mov qword ptr [rbp-2144], rax
  mov rdi, rax
  mov qword ptr [rbp-2144], 0
  call rt_nat_from_int
  mov qword ptr [rbp-2152], rax
  mov rdi, rax
  call rt_nat_to_int
  mov qword ptr [rbp-2160], rax
  mov rdi, [rbp-2136]
  mov rsi, rax
  call rt_add
  mov qword ptr [rbp-2168], rax
  mov rax, [rbp-2064]
  mov qword ptr [rbp-2064], 0
  mov qword ptr [rbp-2176], rax
  mov rdi, [rbp-2128]
  mov qword ptr [rbp-2128], 0
  mov rsi, [rbp-2168]
  mov rdx, rax
  mov qword ptr [rbp-2176], 0
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_mapTermScoped
  mov qword ptr [rbp-2184], rax
  mov rdi, 48
  call rt_alloc_fast
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-2192], rax
  mov rdx, rax
  mov qword ptr [rdx], 11
  mov rax, [rbp-2096]
  mov qword ptr [rbp-2096], 0
  mov rdx, [rbp-2192]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-2104]
  mov qword ptr [rbp-2104], 0
  mov rdx, [rbp-2192]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-2112]
  mov qword ptr [rbp-2112], 0
  mov rdx, [rbp-2192]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-2120]
  mov qword ptr [rbp-2120], 0
  mov rdx, [rbp-2192]
  mov qword ptr [rdx+32], rax
  mov rax, [rbp-2184]
  mov qword ptr [rbp-2184], 0
  mov rdx, [rbp-2192]
  mov qword ptr [rdx+40], rax
  mov rax, rdx
  mov qword ptr [rbp-2192], 0
  jmp .L642
  .L641:
  cmp r12, 10
  jne .L643
  .L641x:
  mov rdx, [rbp-1704]
  mov rax, [rdx+8]
  mov qword ptr [rbp-2200], rax
  mov rdx, [rbp-1704]
  mov rax, [rdx+16]
  mov qword ptr [rbp-2208], rax
  mov rdx, [rbp-1704]
  mov rax, [rdx+24]
  mov qword ptr [rbp-2216], rax
  mov rdx, [rbp-1704]
  mov rax, [rdx+32]
  mov qword ptr [rbp-2224], rax
  mov rdx, [rbp-1704]
  mov qword ptr [rbp-1704], 0
  mov rax, [rdx+40]
  mov qword ptr [rbp-2232], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-2240], rax
  mov rax, rbx
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-2248], rax
  mov rax, [rbp-2200]
  mov qword ptr [rbp-2200], 0
  mov qword ptr [rbp-2256], rax
  mov rdi, [rbp-2240]
  mov qword ptr [rbp-2240], 0
  mov rsi, [rbp-2248]
  mov rdx, rax
  mov qword ptr [rbp-2256], 0
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_mapTermScoped
  mov qword ptr [rbp-2264], rax
  mov rax, [rbp-2208]
  mov qword ptr [rbp-2208], 0
  mov qword ptr [rbp-2272], rax
  mov rax, [rbp-2216]
  mov qword ptr [rbp-2216], 0
  mov qword ptr [rbp-2280], rax
  mov rax, [rbp-2224]
  mov qword ptr [rbp-2288], rax
  mov rax, [rbp-2232]
  mov qword ptr [rbp-2296], rax
  mov rdi, 48
  call rt_alloc_fast
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-2304], rax
  mov rdx, rax
  mov qword ptr [rdx], 10
  mov rax, [rbp-2264]
  mov qword ptr [rbp-2264], 0
  mov rdx, [rbp-2304]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-2272]
  mov qword ptr [rbp-2272], 0
  mov rdx, [rbp-2304]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-2280]
  mov qword ptr [rbp-2280], 0
  mov rdx, [rbp-2304]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-2288]
  mov rdx, [rbp-2304]
  mov qword ptr [rdx+32], rax
  mov rax, [rbp-2296]
  mov rdx, [rbp-2304]
  mov qword ptr [rdx+40], rax
  mov rax, rdx
  mov qword ptr [rbp-2304], 0
  jmp .L644
  .L643:
  cmp r12, 17
  jne .L645
  .L643x:
  mov rdx, [rbp-1704]
  mov rax, [rdx+8]
  mov qword ptr [rbp-2312], rax
  mov rdx, [rbp-1704]
  mov qword ptr [rbp-1704], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-2320], rax
  mov rax, [rbp-2312]
  mov qword ptr [rbp-2312], 0
  mov qword ptr [rbp-2328], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-2336], rax
  lea rax, [rip + vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_mapTermScoped_lam647]
  mov rdx, [rbp-2336]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-2336]
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov rdx, [rbp-2336]
  mov qword ptr [rdx+16], rax
  mov rax, rbx
  mov rdx, [rbp-2336]
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  mov qword ptr [rbp-2336], 0
  mov qword ptr [rbp-2344], rax
  mov rax, [rbp-2320]
  mov qword ptr [rbp-2320], 0
  mov qword ptr [rbp-2352], rax
  mov rdi, [rbp-2344]
  mov qword ptr [rbp-2344], 0
  mov rsi, rax
  mov qword ptr [rbp-2352], 0
  call vuna_Base_x46_Data_x46_List_x46_map
  mov qword ptr [rbp-2360], rax
  call rt_alloc32
  mov qword ptr [rbp-2368], rax
  mov rdx, rax
  mov qword ptr [rdx], 17
  mov rax, [rbp-2328]
  mov qword ptr [rbp-2328], 0
  mov rdx, [rbp-2368]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-2360]
  mov qword ptr [rbp-2360], 0
  mov rdx, [rbp-2368]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-2368], 0
  jmp .L646
  .L645:
  cmp r12, 8
  jne .L648
  .L645x:
  mov rdx, [rbp-1704]
  mov rax, [rdx+8]
  mov qword ptr [rbp-2376], rax
  mov rdx, [rbp-1704]
  mov qword ptr [rbp-1704], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-2384], rax
  mov rax, [rbp-2376]
  mov qword ptr [rbp-2376], 0
  mov qword ptr [rbp-2392], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-2400], rax
  lea rax, [rip + vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_mapTermScoped_lam650]
  mov rdx, [rbp-2400]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-2400]
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov rdx, [rbp-2400]
  mov qword ptr [rdx+16], rax
  mov rax, rbx
  mov rdx, [rbp-2400]
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  mov qword ptr [rbp-2400], 0
  mov qword ptr [rbp-2408], rax
  mov rax, [rbp-2384]
  mov qword ptr [rbp-2384], 0
  mov qword ptr [rbp-2416], rax
  mov rdi, [rbp-2408]
  mov qword ptr [rbp-2408], 0
  mov rsi, rax
  mov qword ptr [rbp-2416], 0
  call vuna_Base_x46_Data_x46_List_x46_map
  mov qword ptr [rbp-2424], rax
  call rt_alloc32
  mov qword ptr [rbp-2432], rax
  mov rdx, rax
  mov qword ptr [rdx], 8
  mov rax, [rbp-2392]
  mov qword ptr [rbp-2392], 0
  mov rdx, [rbp-2432]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-2424]
  mov qword ptr [rbp-2424], 0
  mov rdx, [rbp-2432]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-2432], 0
  jmp .L649
  .L648:
  cmp r12, 18
  jne .L651
  .L648x:
  mov rdx, [rbp-1704]
  mov qword ptr [rbp-1704], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-2448], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-2456], rax
  mov rdx, rax
  mov qword ptr [rdx], 18
  mov rax, [rbp-2448]
  mov rdx, [rbp-2456]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-2456], 0
  jmp .L652
  .L651:
  cmp r12, 7
  jne .L653
  .L651x:
  mov rdx, [rbp-1704]
  mov rax, [rdx+8]
  mov qword ptr [rbp-2464], rax
  mov rdx, [rbp-1704]
  mov qword ptr [rbp-1704], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-2472], rax
  mov rax, [rbp-2464]
  mov qword ptr [rbp-2464], 0
  mov qword ptr [rbp-2480], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-2488], rax
  lea rax, [rip + vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_mapTermScoped_lam655]
  mov rdx, [rbp-2488]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-2488]
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov rdx, [rbp-2488]
  mov qword ptr [rdx+16], rax
  mov rax, rbx
  mov rdx, [rbp-2488]
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  mov qword ptr [rbp-2488], 0
  mov qword ptr [rbp-2496], rax
  mov rax, [rbp-2472]
  mov qword ptr [rbp-2472], 0
  mov qword ptr [rbp-2504], rax
  mov rdi, [rbp-2496]
  mov qword ptr [rbp-2496], 0
  mov rsi, rax
  mov qword ptr [rbp-2504], 0
  call vuna_Base_x46_Data_x46_List_x46_map
  mov qword ptr [rbp-2512], rax
  call rt_alloc32
  mov qword ptr [rbp-2520], rax
  mov rdx, rax
  mov qword ptr [rdx], 7
  mov rax, [rbp-2480]
  mov qword ptr [rbp-2480], 0
  mov rdx, [rbp-2520]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-2512]
  mov qword ptr [rbp-2512], 0
  mov rdx, [rbp-2520]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-2520], 0
  jmp .L654
  .L653:
  cmp r12, 6
  jne .L656
  .L653x:
  mov rdx, [rbp-1704]
  mov rax, [rdx+8]
  mov qword ptr [rbp-2528], rax
  mov rdx, [rbp-1704]
  mov rax, [rdx+16]
  mov qword ptr [rbp-2536], rax
  mov rdx, [rbp-1704]
  mov qword ptr [rbp-1704], 0
  mov rax, [rdx+24]
  mov qword ptr [rbp-2544], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-2552], rax
  mov rax, rbx
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-2560], rax
  mov rax, [rbp-2528]
  mov qword ptr [rbp-2528], 0
  mov qword ptr [rbp-2568], rax
  mov rdi, [rbp-2552]
  mov qword ptr [rbp-2552], 0
  mov rsi, [rbp-2560]
  mov rdx, rax
  mov qword ptr [rbp-2568], 0
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_mapTermScoped
  mov qword ptr [rbp-2576], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-2584], rax
  mov rax, rbx
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-2592], rax
  mov rax, [rbp-2536]
  mov qword ptr [rbp-2536], 0
  mov qword ptr [rbp-2600], rax
  mov rdi, [rbp-2584]
  mov qword ptr [rbp-2584], 0
  mov rsi, [rbp-2592]
  mov rdx, rax
  mov qword ptr [rbp-2600], 0
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_mapTermScoped
  mov qword ptr [rbp-2608], rax
  mov rax, [rbp-2544]
  mov qword ptr [rbp-2544], 0
  mov qword ptr [rbp-2616], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-2624], rax
  mov rdx, rax
  mov qword ptr [rdx], 6
  mov rax, [rbp-2576]
  mov qword ptr [rbp-2576], 0
  mov rdx, [rbp-2624]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-2608]
  mov qword ptr [rbp-2608], 0
  mov rdx, [rbp-2624]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-2616]
  mov qword ptr [rbp-2616], 0
  mov rdx, [rbp-2624]
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  mov qword ptr [rbp-2624], 0
  jmp .L657
  .L656:
  cmp r12, 5
  jne .L658
  .L656x:
  mov rdx, [rbp-1704]
  mov rax, [rdx+8]
  mov qword ptr [rbp-2632], rax
  mov rdx, [rbp-1704]
  mov rax, [rdx+16]
  mov qword ptr [rbp-2640], rax
  mov rdx, [rbp-1704]
  mov rax, [rdx+24]
  mov qword ptr [rbp-2648], rax
  mov rdx, [rbp-1704]
  mov rax, [rdx+32]
  mov qword ptr [rbp-2656], rax
  mov rdx, [rbp-1704]
  mov qword ptr [rbp-1704], 0
  mov rax, [rdx+40]
  mov qword ptr [rbp-2664], rax
  mov rax, [rbp-2648]
  mov qword ptr [rbp-2648], 0
  mov qword ptr [rbp-2680], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-2688], rax
  cmp qword ptr [rbp-2688], 1
  jne .L660
  mov rdx, [rbp-2680]
  mov qword ptr [rbp-2680], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-2704], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-2712], rax
  mov rdx, [rbp-2704]
  mov qword ptr [rbp-2704], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-2728], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-2736], rax
  mov rdx, [rbp-2728]
  mov qword ptr [rbp-2728], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-2744], rax
  mov rax, [rbp-2736]
  mov qword ptr [rbp-2736], 0
  mov qword ptr [rbp-2752], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-2760], rax
  cmp qword ptr [rbp-2760], 0
  jne .L662
  call rt_alloc16
  mov qword ptr [rbp-2768], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  mov qword ptr [rbp-2768], 0
  jmp .L663
  .L662:
  cmp qword ptr [rbp-2760], 1
  jne .L664
  .L662x:
  mov rdx, [rbp-2752]
  mov qword ptr [rbp-2752], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-2776], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-2784], rax
  mov rax, rbx
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-2792], rax
  mov rax, [rbp-2776]
  mov qword ptr [rbp-2776], 0
  mov qword ptr [rbp-2800], rax
  mov rdi, [rbp-2784]
  mov qword ptr [rbp-2784], 0
  mov rsi, [rbp-2792]
  mov rdx, rax
  mov qword ptr [rbp-2800], 0
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_mapTermScoped
  mov qword ptr [rbp-2808], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-2816], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-2808]
  mov qword ptr [rbp-2808], 0
  mov rdx, [rbp-2816]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-2816], 0
  jmp .L665
  .L664:
  call rt_trap_impossible
  .L665:
  .L663:
  mov qword ptr [rbp-2824], rax
  mov rax, [rbp-2744]
  mov qword ptr [rbp-2744], 0
  mov qword ptr [rbp-2832], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-2840], rax
  cmp qword ptr [rbp-2840], 0
  jne .L666
  call rt_alloc16
  mov qword ptr [rbp-2848], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  mov qword ptr [rbp-2848], 0
  jmp .L667
  .L666:
  cmp qword ptr [rbp-2840], 1
  jne .L668
  .L666x:
  mov rdx, [rbp-2832]
  mov qword ptr [rbp-2832], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-2856], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-2864], rax
  mov rax, rbx
  add rax, 1
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-2872], rax
  mov rax, [rbp-2856]
  mov qword ptr [rbp-2856], 0
  mov qword ptr [rbp-2880], rax
  mov rdi, [rbp-2864]
  mov qword ptr [rbp-2864], 0
  mov rsi, [rbp-2872]
  mov rdx, rax
  mov qword ptr [rbp-2880], 0
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_mapTermScoped
  mov qword ptr [rbp-2888], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-2896], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-2888]
  mov qword ptr [rbp-2888], 0
  mov rdx, [rbp-2896]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-2896], 0
  jmp .L669
  .L668:
  call rt_trap_impossible
  .L669:
  .L667:
  mov qword ptr [rbp-2904], rax
  mov rax, [rbp-2712]
  mov qword ptr [rbp-2712], 0
  mov qword ptr [rbp-2912], rax
  mov rax, [rbp-2824]
  mov qword ptr [rbp-2824], 0
  mov qword ptr [rbp-2920], rax
  mov rax, [rbp-2904]
  mov qword ptr [rbp-2904], 0
  mov qword ptr [rbp-2928], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-2936], rax
  mov rax, [rbp-2920]
  mov qword ptr [rbp-2920], 0
  mov rdx, [rbp-2936]
  mov qword ptr [rdx], rax
  mov rax, [rbp-2928]
  mov qword ptr [rbp-2928], 0
  mov rdx, [rbp-2936]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-2936], 0
  mov qword ptr [rbp-2944], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-2952], rax
  mov rax, [rbp-2912]
  mov qword ptr [rbp-2912], 0
  mov rdx, [rbp-2952]
  mov qword ptr [rdx], rax
  mov rax, [rbp-2944]
  mov qword ptr [rbp-2944], 0
  mov rdx, [rbp-2952]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-2952], 0
  mov qword ptr [rbp-2960], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-2968], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-2960]
  mov qword ptr [rbp-2960], 0
  mov rdx, [rbp-2968]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-2968], 0
  jmp .L661
  .L660:
  cmp qword ptr [rbp-2688], 0
  jne .L670
  .L660x:
  call rt_alloc16
  mov qword ptr [rbp-2976], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  mov qword ptr [rbp-2976], 0
  jmp .L671
  .L670:
  call rt_trap_impossible
  .L671:
  .L661:
  mov qword ptr [rbp-2984], rax
  mov rax, [rbp-2632]
  mov qword ptr [rbp-2632], 0
  mov qword ptr [rbp-2992], rax
  mov rax, [rbp-2640]
  mov qword ptr [rbp-2640], 0
  mov qword ptr [rbp-3000], rax
  mov rax, [rbp-2984]
  mov qword ptr [rbp-2984], 0
  mov qword ptr [rbp-3008], rax
  mov rax, [rbp-2656]
  mov qword ptr [rbp-2656], 0
  mov qword ptr [rbp-3016], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-3024], rax
  mov rax, rbx
  add rax, 1
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-3032], rax
  mov rax, [rbp-2664]
  mov qword ptr [rbp-2664], 0
  mov qword ptr [rbp-3040], rax
  mov rdi, [rbp-3024]
  mov qword ptr [rbp-3024], 0
  mov rsi, [rbp-3032]
  mov rdx, rax
  mov qword ptr [rbp-3040], 0
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_mapTermScoped
  mov qword ptr [rbp-3048], rax
  mov rdi, 48
  call rt_alloc_fast
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-3056], rax
  mov rdx, rax
  mov qword ptr [rdx], 5
  mov rax, [rbp-2992]
  mov qword ptr [rbp-2992], 0
  mov rdx, [rbp-3056]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-3000]
  mov qword ptr [rbp-3000], 0
  mov rdx, [rbp-3056]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-3008]
  mov qword ptr [rbp-3008], 0
  mov rdx, [rbp-3056]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-3016]
  mov qword ptr [rbp-3016], 0
  mov rdx, [rbp-3056]
  mov qword ptr [rdx+32], rax
  mov rax, [rbp-3048]
  mov qword ptr [rbp-3048], 0
  mov rdx, [rbp-3056]
  mov qword ptr [rdx+40], rax
  mov rax, rdx
  mov qword ptr [rbp-3056], 0
  jmp .L659
  .L658:
  cmp r12, 4
  jne .L672
  .L658x:
  mov rdx, [rbp-1704]
  mov rax, [rdx+8]
  mov qword ptr [rbp-3064], rax
  mov rdx, [rbp-1704]
  mov rax, [rdx+16]
  mov qword ptr [rbp-3072], rax
  mov rdx, [rbp-1704]
  mov rax, [rdx+24]
  mov qword ptr [rbp-3080], rax
  mov rdx, [rbp-1704]
  mov rax, [rdx+32]
  mov qword ptr [rbp-3088], rax
  mov rdx, [rbp-1704]
  mov qword ptr [rbp-1704], 0
  mov rax, [rdx+40]
  mov qword ptr [rbp-3096], rax
  mov rax, [rbp-3064]
  mov qword ptr [rbp-3064], 0
  mov qword ptr [rbp-3104], rax
  mov rax, [rbp-3072]
  mov qword ptr [rbp-3112], rax
  mov rax, [rbp-3080]
  mov qword ptr [rbp-3080], 0
  mov qword ptr [rbp-3120], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-3128], rax
  mov rax, rbx
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-3136], rax
  mov rax, [rbp-3088]
  mov qword ptr [rbp-3088], 0
  mov qword ptr [rbp-3144], rax
  mov rdi, [rbp-3128]
  mov qword ptr [rbp-3128], 0
  mov rsi, [rbp-3136]
  mov rdx, rax
  mov qword ptr [rbp-3144], 0
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_mapTermScoped
  mov qword ptr [rbp-3152], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-3160], rax
  mov rax, rbx
  add rax, 1
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-3168], rax
  mov rax, [rbp-3096]
  mov qword ptr [rbp-3096], 0
  mov qword ptr [rbp-3176], rax
  mov rdi, [rbp-3160]
  mov qword ptr [rbp-3160], 0
  mov rsi, [rbp-3168]
  mov rdx, rax
  mov qword ptr [rbp-3176], 0
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_mapTermScoped
  mov qword ptr [rbp-3184], rax
  mov rdi, 48
  call rt_alloc_fast
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-3192], rax
  mov rdx, rax
  mov qword ptr [rdx], 4
  mov rax, [rbp-3104]
  mov qword ptr [rbp-3104], 0
  mov rdx, [rbp-3192]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-3112]
  mov rdx, [rbp-3192]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-3120]
  mov qword ptr [rbp-3120], 0
  mov rdx, [rbp-3192]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-3152]
  mov qword ptr [rbp-3152], 0
  mov rdx, [rbp-3192]
  mov qword ptr [rdx+32], rax
  mov rax, [rbp-3184]
  mov qword ptr [rbp-3184], 0
  mov rdx, [rbp-3192]
  mov qword ptr [rdx+40], rax
  mov rax, rdx
  mov qword ptr [rbp-3192], 0
  jmp .L673
  .L672:
  cmp r12, 3
  jne .L674
  .L672x:
  mov rdx, [rbp-1704]
  mov qword ptr [rbp-1704], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-3208], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-3216], rax
  mov rdx, rax
  mov qword ptr [rdx], 3
  mov rax, [rbp-3208]
  mov rdx, [rbp-3216]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-3216], 0
  jmp .L675
  .L674:
  cmp r12, 2
  jne .L676
  .L674x:
  mov rdx, [rbp-1704]
  mov qword ptr [rbp-1704], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-3232], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-3240], rax
  mov rdx, rax
  mov qword ptr [rdx], 2
  mov rax, [rbp-3232]
  mov qword ptr [rbp-3232], 0
  mov rdx, [rbp-3240]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-3240], 0
  jmp .L677
  .L676:
  cmp r12, 1
  jne .L678
  .L676x:
  mov rdx, [rbp-1704]
  mov qword ptr [rbp-1704], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-3256], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-3264], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-3256]
  mov rdx, [rbp-3264]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-3264], 0
  jmp .L679
  .L678:
  test r12, r12
  jne .L680
  .L678x:
  mov rdx, [rbp-1704]
  mov rax, [rdx+8]
  mov qword ptr [rbp-3272], rax
  mov rdx, [rbp-1704]
  mov r14, [rdx+16]
  mov rdx, [rbp-1704]
  mov qword ptr [rbp-1704], 0
  mov rax, [rdx+24]
  mov qword ptr [rbp-3288], rax
  cmp r14, rbx
  jl .L682
  mov rax, [rbp-3272]
  mov qword ptr [rbp-3272], 0
  mov qword ptr [rbp-3296], rax
  mov rax, r14
  mov r11, [rbp-1696]
  add rax, r11
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-3304], rax
  mov rax, [rbp-3288]
  mov qword ptr [rbp-3288], 0
  mov qword ptr [rbp-3312], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-3320], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-3296]
  mov qword ptr [rbp-3296], 0
  mov rdx, [rbp-3320]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-3304]
  mov rdx, [rbp-3320]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-3312]
  mov qword ptr [rbp-3312], 0
  mov rdx, [rbp-3320]
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  mov qword ptr [rbp-3320], 0
  jmp .L683
  .L682:
  mov rax, [rbp-3272]
  mov qword ptr [rbp-3272], 0
  mov qword ptr [rbp-3328], rax
  mov qword ptr [rbp-3336], r14
  mov rax, [rbp-3288]
  mov qword ptr [rbp-3288], 0
  mov qword ptr [rbp-3344], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-3352], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-3328]
  mov qword ptr [rbp-3328], 0
  mov rdx, [rbp-3352]
  mov qword ptr [rdx+8], rax
  mov rax, r14
  mov rdx, [rbp-3352]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-3344]
  mov qword ptr [rbp-3344], 0
  mov rdx, [rbp-3352]
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  .L683:
  jmp .L681
  .L680:
  call rt_trap_impossible
  .L681:
  .L679:
  .L677:
  .L675:
  .L673:
  .L659:
  .L657:
  .L654:
  .L652:
  .L649:
  .L646:
  .L644:
  .L642:
  .L639:
  .L637:
  .L635:
  .L633:
  .L631:
  .L629:
  jmp .L627
  .L626:
  call rt_trap_impossible
  .L627:
  .L569:
  mov rsp, rbp
  pop rbp
  pop r14
  pop r13
  pop r12
  pop rbx
  ret
.globl vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_shift
vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_shift:
  push rbp
  mov rbp, rsp
  sub rsp, 80
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  .L684:
  mov rax, [rbp-24]
  mov qword ptr [rbp-40], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-48], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-40]
  mov rdx, [rbp-48]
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
  jmp vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_mapTermScoped
.globl vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_substMetasFuelFor
vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_substMetasFuelFor:
  push rbp
  mov rbp, rsp
  sub rsp, 112
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L685:
  mov rax, 128
  mov qword ptr [rbp-24], rax
  mov rax, 4
  mov qword ptr [rbp-32], rax
  mov rax, [rip + rt_caf_Vuna_x46_Compiler_x46_Core_x46_Term_x46_termSizeCap]
  mov qword ptr [rbp-40], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-48], rax
  call rt_alloc16
  mov qword ptr [rbp-56], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov qword ptr [rbp-64], rdx
  call rt_alloc32
  mov qword ptr [rbp-72], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-48]
  mov rdx, [rbp-72]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-64]
  mov rdx, [rbp-72]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-80], rax
  mov rdi, [rbp-40]
  mov rsi, rax
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_termSizeGo
  mov qword ptr [rbp-88], rax
  mov rdi, [rbp-32]
  mov rsi, rax
  call rt_mul
  mov qword ptr [rbp-96], rax
  mov rdi, [rbp-24]
  mov rsi, rax
  call rt_add
  mov qword ptr [rbp-104], rax
  mov rdi, rax
  mov rsi, [rip + rt_caf_Vuna_x46_Compiler_x46_Core_x46_Term_x46_substMetasFuelMax]
  call rt_gt_int
  test rax, rax
  je .L686
  mov rax, [rip + rt_caf_Vuna_x46_Compiler_x46_Core_x46_Term_x46_substMetasFuelMax]
  jmp .L687
  .L686:
  mov rax, [rbp-104]
  .L687:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_substMetas
vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_substMetas:
  push rbp
  mov rbp, rsp
  sub rsp, 64
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  .p2align 4
  .L688:
  mov rdi, [rbp-32]
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_substMetasFuelFor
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
  jmp vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_substMetasFuel
.globl vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_substMetaVarGo_lam690
vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_substMetaVarGo_lam690:
  push rbp
  mov rbp, rsp
  sub rsp, 112
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-112], 0
  mov qword ptr [rbp-48], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov rax, [rdi+24]
  mov qword ptr [rbp-24], rax
  mov rax, [rdi+32]
  mov qword ptr [rbp-32], rax
  mov qword ptr [rbp-40], rsi
  cmp rdx, [rbp-16]
  jne .L691
  mov rax, [rbp-24]
  mov qword ptr [rbp-56], rax
  mov rax, rsi
  mov r11, [rbp-32]
  sub rax, r11
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-64], rax
  mov rax, [rip + rt_caf_Vuna_x46_Compiler_x46_Base_x46_Source_x46_spanEmpty]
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
  mov rdx, [rbp-80]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-64]
  mov rdx, [rbp-80]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-72]
  mov rdx, [rbp-80]
  mov qword ptr [rdx+24], rax
  mov rax, rdx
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
  jmp .L692
  .L691:
  call rt_alloc16
  mov qword ptr [rbp-104], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  .L692:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_substMetaVarGo
vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_substMetaVarGo:
  push rbp
  mov rbp, rsp
  sub rsp, 80
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  mov qword ptr [rbp-40], rcx
  mov qword ptr [rbp-48], r8
  .L689:
  mov rdi, 40
  call rt_alloc_fast
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-56], rax
  lea rax, [rip + vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_substMetaVarGo_lam690]
  mov rdx, [rbp-56]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-56]
  mov qword ptr [rdx+8], 2
  mov rax, [rbp-16]
  mov rdx, [rbp-56]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-24]
  mov rdx, [rbp-56]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-32]
  mov rdx, [rbp-56]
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
  jmp vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_substMetas
.globl vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_substMetaVar
vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_substMetaVar:
  push rbp
  mov rbp, rsp
  sub rsp, 48
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  mov qword ptr [rbp-40], rcx
  .p2align 4
  .L693:
  mov rdi, [rbp-16]
  mov rsi, [rbp-24]
  mov rdx, [rbp-32]
  mov rcx, 0
  mov r8, [rbp-40]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_substMetaVarGo
.globl vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_insertDictBinderGo
vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_insertDictBinderGo:
  push rbp
  mov rbp, rsp
  sub rsp, 336
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  mov qword ptr [rbp-40], rcx
  mov qword ptr [rbp-48], r8
  .L694:
  mov rax, [rbp-48]
  mov qword ptr [rbp-56], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-64], rax
  cmp qword ptr [rbp-64], 4
  jne .L695
  mov rdx, [rbp-56]
  mov rax, [rdx+8]
  mov qword ptr [rbp-72], rax
  mov rdx, [rbp-56]
  mov rax, [rdx+16]
  mov qword ptr [rbp-80], rax
  mov rdx, [rbp-56]
  mov rax, [rdx+24]
  mov qword ptr [rbp-88], rax
  mov rdx, [rbp-56]
  mov rax, [rdx+32]
  mov qword ptr [rbp-96], rax
  mov rdx, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov rax, [rdx+40]
  mov qword ptr [rbp-104], rax
  mov rax, [rbp-40]
  cmp rax, [rbp-24]
  jne .L697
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
  mov qword ptr [rdx], 2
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
  mov rdx, [rbp-192]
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
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_mapTermScoped
  mov qword ptr [rbp-224], rax
  mov rdi, 48
  call rt_alloc_fast
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-232], rax
  mov rdx, rax
  mov qword ptr [rdx], 4
  mov rax, [rbp-144]
  mov qword ptr [rbp-144], 0
  mov rdx, [rbp-232]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-152]
  mov rdx, [rbp-232]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-168]
  mov qword ptr [rbp-168], 0
  mov rdx, [rbp-232]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-176]
  mov qword ptr [rbp-176], 0
  mov rdx, [rbp-232]
  mov qword ptr [rdx+32], rax
  mov rax, [rbp-224]
  mov qword ptr [rbp-224], 0
  mov rdx, [rbp-232]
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
  mov rdx, [rbp-248]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-120]
  mov rdx, [rbp-248]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-128]
  mov qword ptr [rbp-128], 0
  mov rdx, [rbp-248]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-136]
  mov qword ptr [rbp-136], 0
  mov rdx, [rbp-248]
  mov qword ptr [rdx+32], rax
  mov rax, [rbp-240]
  mov qword ptr [rbp-240], 0
  mov rdx, [rbp-248]
  mov qword ptr [rdx+40], rax
  mov rax, rdx
  mov qword ptr [rbp-248], 0
  jmp .L698
  .L697:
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
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_insertDictBinderGo
  mov qword ptr [rbp-328], rax
  mov rdi, 48
  call rt_alloc_fast
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-336], rax
  mov rdx, rax
  mov qword ptr [rdx], 4
  mov rax, [rbp-256]
  mov qword ptr [rbp-256], 0
  mov rdx, [rbp-336]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-264]
  mov rdx, [rbp-336]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-272]
  mov qword ptr [rbp-272], 0
  mov rdx, [rbp-336]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-280]
  mov qword ptr [rbp-280], 0
  mov rdx, [rbp-336]
  mov qword ptr [rdx+32], rax
  mov rax, [rbp-328]
  mov qword ptr [rbp-328], 0
  mov rdx, [rbp-336]
  mov qword ptr [rdx+40], rax
  mov rax, rdx
  .L698:
  jmp .L696
  .L695:
  mov rax, [rbp-48]
  .L696:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_insertDictBinder
vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_insertDictBinder:
  push rbp
  mov rbp, rsp
  sub rsp, 48
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  mov qword ptr [rbp-40], rcx
  .p2align 4
  .L699:
  mov rdi, [rbp-16]
  mov rsi, [rbp-24]
  mov rdx, [rbp-32]
  mov rcx, 0
  mov r8, [rbp-40]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_insertDictBinderGo
.globl vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_insertImplicitBinderGo
vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_insertImplicitBinderGo:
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
  .L700:
  mov rax, [rbp-56]
  mov qword ptr [rbp-64], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-72], rax
  cmp qword ptr [rbp-72], 4
  jne .L701
  mov rdx, [rbp-64]
  mov rax, [rdx+8]
  mov qword ptr [rbp-80], rax
  mov rdx, [rbp-64]
  mov rax, [rdx+16]
  mov qword ptr [rbp-88], rax
  mov rdx, [rbp-64]
  mov rax, [rdx+24]
  mov qword ptr [rbp-96], rax
  mov rdx, [rbp-64]
  mov rax, [rdx+32]
  mov qword ptr [rbp-104], rax
  mov rdx, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov rax, [rdx+40]
  mov qword ptr [rbp-112], rax
  mov rax, [rbp-48]
  cmp rax, [rbp-24]
  jne .L703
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
  mov rdx, [rbp-192]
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
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_mapTermScoped
  mov qword ptr [rbp-224], rax
  mov rdi, 48
  call rt_alloc_fast
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-232], rax
  mov rdx, rax
  mov qword ptr [rdx], 4
  mov rax, [rbp-152]
  mov qword ptr [rbp-152], 0
  mov rdx, [rbp-232]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-160]
  mov rdx, [rbp-232]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-168]
  mov qword ptr [rbp-168], 0
  mov rdx, [rbp-232]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-176]
  mov qword ptr [rbp-176], 0
  mov rdx, [rbp-232]
  mov qword ptr [rdx+32], rax
  mov rax, [rbp-224]
  mov qword ptr [rbp-224], 0
  mov rdx, [rbp-232]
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
  mov rdx, [rbp-248]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-128]
  mov rdx, [rbp-248]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-136]
  mov qword ptr [rbp-136], 0
  mov rdx, [rbp-248]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-144]
  mov qword ptr [rbp-144], 0
  mov rdx, [rbp-248]
  mov qword ptr [rdx+32], rax
  mov rax, [rbp-240]
  mov qword ptr [rbp-240], 0
  mov rdx, [rbp-248]
  mov qword ptr [rdx+40], rax
  mov rax, rdx
  mov qword ptr [rbp-248], 0
  jmp .L704
  .L703:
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
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_insertImplicitBinderGo
  mov qword ptr [rbp-336], rax
  mov rdi, 48
  call rt_alloc_fast
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-344], rax
  mov rdx, rax
  mov qword ptr [rdx], 4
  mov rax, [rbp-256]
  mov qword ptr [rbp-256], 0
  mov rdx, [rbp-344]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-264]
  mov rdx, [rbp-344]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-272]
  mov qword ptr [rbp-272], 0
  mov rdx, [rbp-344]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-280]
  mov qword ptr [rbp-280], 0
  mov rdx, [rbp-344]
  mov qword ptr [rdx+32], rax
  mov rax, [rbp-336]
  mov qword ptr [rbp-336], 0
  mov rdx, [rbp-344]
  mov qword ptr [rdx+40], rax
  mov rax, rdx
  .L704:
  jmp .L702
  .L701:
  mov rax, [rbp-56]
  .L702:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_insertImplicitBinder
vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_insertImplicitBinder:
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
  .L705:
  mov rdi, [rbp-16]
  mov rsi, [rbp-24]
  mov rdx, [rbp-32]
  mov rcx, [rbp-40]
  mov r8, 0
  mov r9, [rbp-48]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_insertImplicitBinderGo
.globl vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_hasFreeTermVar
vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_hasFreeTermVar:
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .p2align 4
  .L706:
  mov rdi, [rbp-16]
  mov rsi, [rbp-24]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_termAnyScoped_x36_s19
.globl vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_hasNegativeVar
vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_hasNegativeVar:
  push rbp
  mov rbp, rsp
  sub rsp, 16
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .p2align 4
  .L707:
  mov rdi, 0
  mov rsi, [rbp-16]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_termAnyScoped_x36_s20
.globl vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_showTerm
vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_showTerm:
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 640
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-640], 0
  mov qword ptr [rbp-632], 0
  mov qword ptr [rbp-592], 0
  mov qword ptr [rbp-488], 0
  mov qword ptr [rbp-448], 0
  mov qword ptr [rbp-440], 0
  mov qword ptr [rbp-432], 0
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
  .L708:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov rbx, rax
  cmp rbx, 15
  jne .L709
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov qword ptr [rbp-40], rax
  mov rdx, [rbp-24]
  mov rax, [rdx+16]
  mov qword ptr [rbp-48], rax
  mov rdx, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rax, [rdx+24]
  mov qword ptr [rbp-56], rax
  lea rax, [rip + .Llit_8]
  mov qword ptr [rbp-64], rax
  mov rdi, [rbp-40]
  mov qword ptr [rbp-40], 0
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_showTerm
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
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_showTerm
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
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_showTerm
  mov rsi, rax
  mov rdi, [rbp-64]
  mov qword ptr [rbp-64], 0
  call rt_str_concat
  mov qword ptr [rbp-64], rax
  jmp .L710
  .L709:
  cmp rbx, 14
  jne .L711
  .L709x:
  mov rdx, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rax, [rdx+8]
  test rax, rax
  je .L713
  lea rax, [rip + .Llit_11]
  jmp .L714
  .L713:
  lea rax, [rip + .Llit_12]
  .L714:
  jmp .L712
  .L711:
  cmp rbx, 16
  jne .L715
  .L711x:
  mov rdx, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rax, [rdx+8]
  jmp .L716
  .L715:
  cmp rbx, 13
  jne .L717
  .L715x:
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
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_showCoreChars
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
  jmp .L718
  .L717:
  cmp rbx, 18
  jne .L719
  .L717x:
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
  .L719:
  cmp rbx, 12
  jne .L721
  .L719x:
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
  .L721:
  cmp rbx, 9
  jne .L723
  .L721x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov qword ptr [rbp-128], rax
  mov rdx, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-136], rax
  lea rax, [rip + .Llit_13]
  mov qword ptr [rbp-144], rax
  mov rdi, [rbp-128]
  mov qword ptr [rbp-128], 0
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_showTerm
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
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_showCoreAlts
  mov rsi, rax
  mov rdi, [rbp-144]
  mov qword ptr [rbp-144], 0
  call rt_str_concat
  mov qword ptr [rbp-144], rax
  jmp .L724
  .L723:
  cmp rbx, 11
  jne .L725
  .L723x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov qword ptr [rbp-152], rax
  mov rdx, [rbp-24]
  mov rax, [rdx+16]
  mov qword ptr [rbp-160], rax
  mov rdx, [rbp-24]
  mov rax, [rdx+24]
  mov rdx, [rbp-24]
  mov rax, [rdx+32]
  mov rdx, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rax, [rdx+40]
  mov qword ptr [rbp-184], rax
  mov rdi, [rbp-152]
  mov qword ptr [rbp-152], 0
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_showTerm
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
  lea rax, [rip + .Llit_0]
  mov rsi, rax
  mov rdi, [rbp-192]
  mov qword ptr [rbp-192], 0
  call rt_str_concat
  mov qword ptr [rbp-192], rax
  mov rdi, [rbp-184]
  mov qword ptr [rbp-184], 0
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_showTerm
  mov rsi, rax
  mov rdi, [rbp-192]
  mov qword ptr [rbp-192], 0
  call rt_str_concat
  mov qword ptr [rbp-192], rax
  jmp .L726
  .L725:
  cmp rbx, 10
  jne .L727
  .L725x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov qword ptr [rbp-200], rax
  mov rdx, [rbp-24]
  mov rax, [rdx+16]
  mov qword ptr [rbp-208], rax
  mov rdx, [rbp-24]
  mov rax, [rdx+24]
  mov rdx, [rbp-24]
  mov rax, [rdx+32]
  mov rdx, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rax, [rdx+40]
  mov qword ptr [rbp-232], rax
  mov rdi, [rbp-200]
  mov qword ptr [rbp-200], 0
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_showTerm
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
  jmp .L728
  .L727:
  cmp rbx, 17
  jne .L729
  .L727x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov qword ptr [rbp-248], rax
  mov rdx, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-264], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-272], rax
  cmp qword ptr [rbp-272], 1
  jne .L731
  mov rdx, [rbp-264]
  mov rax, [rdx+8]
  mov qword ptr [rbp-280], rax
  mov rdx, [rbp-264]
  mov qword ptr [rbp-264], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-288], rax
  mov rax, [rbp-280]
  mov qword ptr [rbp-280], 0
  mov qword ptr [rbp-296], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-304], rax
  mov rdx, [rbp-296]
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
  lea rax, [rip + .Llit_0]
  mov rsi, rax
  mov rdi, [rbp-320]
  mov qword ptr [rbp-320], 0
  call rt_str_concat
  mov qword ptr [rbp-320], rax
  mov rdi, [rbp-304]
  mov qword ptr [rbp-304], 0
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_showTerm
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
  jmp vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_recordAppShow
  .L731:
  cmp qword ptr [rbp-272], 0
  jne .L733
  .L731x:
  mov rax, [rbp-248]
  mov qword ptr [rbp-248], 0
  jmp .L734
  .L733:
  call rt_trap_impossible
  .L734:
  .L732:
  jmp .L730
  .L729:
  cmp rbx, 8
  jne .L735
  .L729x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov qword ptr [rbp-344], rax
  mov rdx, [rbp-24]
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
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_showArgTerms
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
  jmp .L736
  .L735:
  cmp rbx, 7
  jne .L737
  .L735x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov qword ptr [rbp-368], rax
  mov rdx, [rbp-24]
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
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_showArgTerms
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
  jmp .L738
  .L737:
  cmp rbx, 6
  jne .L739
  .L737x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov qword ptr [rbp-392], rax
  mov rdx, [rbp-24]
  mov rax, [rdx+16]
  mov qword ptr [rbp-400], rax
  mov rdx, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rax, [rdx+24]
  lea rax, [rip + .Llit_18]
  mov qword ptr [rbp-416], rax
  mov rdi, [rbp-392]
  mov qword ptr [rbp-392], 0
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_showTerm
  mov rsi, rax
  mov rdi, [rbp-416]
  mov qword ptr [rbp-416], 0
  call rt_str_concat
  mov qword ptr [rbp-416], rax
  lea rax, [rip + .Llit_0]
  mov rsi, rax
  mov rdi, [rbp-416]
  mov qword ptr [rbp-416], 0
  call rt_str_concat
  mov qword ptr [rbp-416], rax
  mov rdi, [rbp-400]
  mov qword ptr [rbp-400], 0
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_showTerm
  mov rsi, rax
  mov rdi, [rbp-416]
  mov qword ptr [rbp-416], 0
  call rt_str_concat
  mov qword ptr [rbp-416], rax
  lea rax, [rip + .Llit_19]
  mov rsi, rax
  mov rdi, [rbp-416]
  mov qword ptr [rbp-416], 0
  call rt_str_concat
  mov qword ptr [rbp-416], rax
  jmp .L740
  .L739:
  cmp rbx, 5
  jne .L741
  .L739x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov qword ptr [rbp-424], rax
  mov rdx, [rbp-24]
  mov rax, [rdx+16]
  mov rdx, [rbp-24]
  mov rax, [rdx+24]
  mov rdx, [rbp-24]
  mov rax, [rdx+32]
  mov rdx, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rax, [rdx+40]
  mov qword ptr [rbp-456], rax
  lea rax, [rip + .Llit_20]
  mov qword ptr [rbp-464], rax
  mov rax, [rbp-424]
  mov qword ptr [rbp-424], 0
  mov rsi, rax
  mov rdi, [rbp-464]
  mov qword ptr [rbp-464], 0
  call rt_str_concat
  mov qword ptr [rbp-464], rax
  lea rax, [rip + .Llit_21]
  mov rsi, rax
  mov rdi, [rbp-464]
  mov qword ptr [rbp-464], 0
  call rt_str_concat
  mov qword ptr [rbp-464], rax
  mov rdi, [rbp-456]
  mov qword ptr [rbp-456], 0
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_showTerm
  mov rsi, rax
  mov rdi, [rbp-464]
  mov qword ptr [rbp-464], 0
  call rt_str_concat
  mov qword ptr [rbp-464], rax
  jmp .L742
  .L741:
  cmp rbx, 4
  jne .L743
  .L741x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov qword ptr [rbp-472], rax
  mov rdx, [rbp-24]
  mov rax, [rdx+16]
  mov qword ptr [rbp-480], rax
  mov rdx, [rbp-24]
  mov rax, [rdx+24]
  mov rdx, [rbp-24]
  mov rax, [rdx+32]
  mov qword ptr [rbp-496], rax
  mov rdx, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rax, [rdx+40]
  mov qword ptr [rbp-504], rax
  mov rax, [rbp-472]
  mov qword ptr [rbp-512], rax
  lea rax, [rip + .Llit_22]
  mov qword ptr [rbp-520], rax
  mov rdi, [rbp-512]
  mov qword ptr [rbp-512], 0
  mov rsi, rax
  mov qword ptr [rbp-520], 0
  call rt_str_eq
  test rax, rax
  je .L745
  mov rdi, [rbp-496]
  mov qword ptr [rbp-496], 0
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_showTerm
  mov qword ptr [rbp-528], rax
  lea rax, [rip + .Llit_23]
  mov rsi, rax
  mov rdi, [rbp-528]
  mov qword ptr [rbp-528], 0
  call rt_str_concat
  mov qword ptr [rbp-528], rax
  mov rdi, [rbp-504]
  mov qword ptr [rbp-504], 0
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_showTerm
  mov rsi, rax
  mov rdi, [rbp-528]
  mov qword ptr [rbp-528], 0
  call rt_str_concat
  mov qword ptr [rbp-528], rax
  jmp .L746
  .L745:
  mov rax, [rbp-480]
  test rax, rax
  je .L747
  lea rax, [rip + .Llit_24]
  mov qword ptr [rbp-536], rax
  mov rax, [rbp-472]
  mov qword ptr [rbp-472], 0
  mov rsi, rax
  mov rdi, [rbp-536]
  mov qword ptr [rbp-536], 0
  call rt_str_concat
  mov qword ptr [rbp-536], rax
  lea rax, [rip + .Llit_25]
  mov rsi, rax
  mov rdi, [rbp-536]
  mov qword ptr [rbp-536], 0
  call rt_str_concat
  mov qword ptr [rbp-536], rax
  mov rdi, [rbp-496]
  mov qword ptr [rbp-496], 0
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_showTerm
  mov rsi, rax
  mov rdi, [rbp-536]
  mov qword ptr [rbp-536], 0
  call rt_str_concat
  mov qword ptr [rbp-536], rax
  lea rax, [rip + .Llit_26]
  mov rsi, rax
  mov rdi, [rbp-536]
  mov qword ptr [rbp-536], 0
  call rt_str_concat
  mov qword ptr [rbp-536], rax
  mov rdi, [rbp-504]
  mov qword ptr [rbp-504], 0
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_showTerm
  mov rsi, rax
  mov rdi, [rbp-536]
  mov qword ptr [rbp-536], 0
  call rt_str_concat
  mov qword ptr [rbp-536], rax
  jmp .L748
  .L747:
  lea rax, [rip + .Llit_18]
  mov qword ptr [rbp-544], rax
  mov rax, [rbp-472]
  mov qword ptr [rbp-472], 0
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
  mov rdi, [rbp-496]
  mov qword ptr [rbp-496], 0
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_showTerm
  mov rsi, rax
  mov rdi, [rbp-544]
  mov qword ptr [rbp-544], 0
  call rt_str_concat
  mov qword ptr [rbp-544], rax
  lea rax, [rip + .Llit_27]
  mov rsi, rax
  mov rdi, [rbp-544]
  mov qword ptr [rbp-544], 0
  call rt_str_concat
  mov qword ptr [rbp-544], rax
  mov rdi, [rbp-504]
  mov qword ptr [rbp-504], 0
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_showTerm
  mov rsi, rax
  mov rdi, [rbp-544]
  mov qword ptr [rbp-544], 0
  call rt_str_concat
  mov qword ptr [rbp-544], rax
  .L748:
  .L746:
  jmp .L744
  .L743:
  cmp rbx, 3
  jne .L749
  .L743x:
  mov rdx, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-552], rax
  mov qword ptr [rbp-560], rax
  xor rax, rax
  mov r11, [rbp-560]
  test r11, r11
  sete al
  test rax, rax
  je .L751
  lea rax, [rip + .Llit_28]
  jmp .L752
  .L751:
  mov rax, [rbp-552]
  mov qword ptr [rbp-568], rax
  lea rax, [rip + .Llit_29]
  mov qword ptr [rbp-576], rax
  mov rdi, [rbp-568]
  call rt_str_from_int
  mov qword ptr [rbp-584], rax
  mov rdi, [rbp-576]
  mov qword ptr [rbp-576], 0
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp rt_str_concat
  .L752:
  jmp .L750
  .L749:
  cmp rbx, 2
  jne .L753
  .L749x:
  mov rdx, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rax, [rdx+8]
  jmp .L754
  .L753:
  cmp rbx, 1
  jne .L755
  .L753x:
  mov rdx, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-600], rax
  lea rax, [rip + .Llit_30]
  mov qword ptr [rbp-608], rax
  mov rdi, [rbp-600]
  call rt_str_from_int
  mov qword ptr [rbp-616], rax
  mov rdi, [rbp-608]
  mov qword ptr [rbp-608], 0
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp rt_str_concat
  .L755:
  test rbx, rbx
  jne .L757
  .L755x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov qword ptr [rbp-624], rax
  mov rdx, [rbp-24]
  mov rax, [rdx+16]
  mov rdx, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rax, [rdx+24]
  mov rax, [rbp-624]
  mov qword ptr [rbp-624], 0
  jmp .L758
  .L757:
  call rt_trap_impossible
  .L758:
  .L756:
  .L754:
  .L750:
  .L744:
  .L742:
  .L740:
  .L738:
  .L736:
  .L730:
  .L728:
  .L726:
  .L724:
  .L722:
  .L720:
  .L718:
  .L716:
  .L712:
  .L710:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_showArgTerms
vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_showArgTerms:
  push rbp
  mov rbp, rsp
  sub rsp, 80
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-72], 0
  mov qword ptr [rbp-16], rdi
  .L759:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-32], rax
  cmp qword ptr [rbp-32], 1
  jne .L760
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
  mov rax, [rdx]
  mov qword ptr [rbp-64], rax
  mov rdx, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov rax, [rdx+8]
  lea rax, [rip + .Llit_0]
  mov qword ptr [rbp-80], rax
  mov rdi, [rbp-64]
  mov qword ptr [rbp-64], 0
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_showTerm
  mov rsi, rax
  mov rdi, [rbp-80]
  mov qword ptr [rbp-80], 0
  call rt_str_concat
  mov qword ptr [rbp-80], rax
  mov rdi, [rbp-48]
  mov qword ptr [rbp-48], 0
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_showArgTerms
  mov rsi, rax
  mov rdi, [rbp-80]
  mov qword ptr [rbp-80], 0
  call rt_str_concat
  mov qword ptr [rbp-80], rax
  jmp .L761
  .L760:
  cmp qword ptr [rbp-32], 0
  jne .L762
  .L760x:
  lea rax, [rip + .Llit_1]
  jmp .L763
  .L762:
  call rt_trap_impossible
  .L763:
  .L761:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_recordAppShow
vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_recordAppShow:
  push rbp
  mov rbp, rsp
  sub rsp, 96
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-96], 0
  mov qword ptr [rbp-80], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L764:
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 1
  jne .L765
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
  lea rax, [rip + .Llit_18]
  mov qword ptr [rbp-88], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov rsi, rax
  mov rdi, [rbp-88]
  mov qword ptr [rbp-88], 0
  call rt_str_concat
  mov qword ptr [rbp-88], rax
  lea rax, [rip + .Llit_0]
  mov rsi, rax
  mov rdi, [rbp-88]
  mov qword ptr [rbp-88], 0
  call rt_str_concat
  mov qword ptr [rbp-88], rax
  mov rdi, [rbp-72]
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_showTerm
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
  jmp .L764
  .L765:
  cmp qword ptr [rbp-40], 0
  jne .L767
  .L765x:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  jmp .L768
  .L767:
  call rt_trap_impossible
  .L768:
  .L766:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_showCoreAlts
vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_showCoreAlts:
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
  .L769:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-32], rax
  cmp qword ptr [rbp-32], 1
  jne .L770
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
  mov rdx, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov rax, [rdx+16]
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-88], rax
  lea rax, [rip + vuna_static_vuna_gv_Vuna_x46_Compiler_x46_Core_x46_Term_x46_binderPair_1]
  mov qword ptr [rbp-96], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-104], rax
  mov rdx, rax
  mov rax, [rdx]
  mov rdx, [rbp-104]
  mov rax, [rdx+8]
  mov qword ptr [rbp-120], rax
  mov rdx, [rbp-104]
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
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_showBinders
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
  mov rdx, [rbp-152]
  mov rax, [rdx+8]
  mov rdx, [rbp-152]
  mov qword ptr [rbp-152], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-184], rax
  mov rdi, rax
  mov qword ptr [rbp-184], 0
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_showTerm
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
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_showCoreAlts
  mov rsi, rax
  mov rdi, [rbp-88]
  mov qword ptr [rbp-88], 0
  call rt_str_concat
  mov qword ptr [rbp-88], rax
  jmp .L771
  .L770:
  cmp qword ptr [rbp-32], 0
  jne .L772
  .L770x:
  lea rax, [rip + .Llit_1]
  jmp .L773
  .L772:
  call rt_trap_impossible
  .L773:
  .L771:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_hasUnsolvedMetaValueFuel
vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_hasUnsolvedMetaValueFuel:
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 672
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-672], 0
  mov qword ptr [rbp-664], 0
  mov qword ptr [rbp-656], 0
  mov qword ptr [rbp-648], 0
  mov qword ptr [rbp-640], 0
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
  .L774:
  test rbx, rbx
  jg .L775
  .L774x:
  mov rax, 1
  jmp .L776
  .L775:
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-40], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-48], rax
  cmp qword ptr [rbp-48], 4
  jne .L777
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov qword ptr [rbp-56], rax
  mov rdx, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+16]
  mov rax, [rbp-24]
  mov qword ptr [rbp-72], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-80], rax
  mov rdx, [rbp-72]
  mov rax, [rdx+8]
  mov rdx, [rbp-72]
  mov rax, [rdx+16]
  mov rdi, [rip + rt_caf_Hashable_6a959e8f52297980_Int]
  mov rsi, [rip + rt_caf_Eq_3a1097edcb32d251_Int]
  mov rdx, [rbp-56]
  mov rcx, [rbp-80]
  call vuna_Base_x46_Container_x46_HashMap_x46_lookup
  mov qword ptr [rbp-104], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-112], rax
  cmp qword ptr [rbp-112], 1
  jne .L779
  mov rdx, [rbp-104]
  mov qword ptr [rbp-104], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-120], rax
  sub rbx, 1
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], rax
  mov rax, [rbp-120]
  mov qword ptr [rbp-32], rax
  jmp .L774
  .L779:
  cmp qword ptr [rbp-112], 0
  jne .L781
  .L779x:
  mov rax, 1
  jmp .L782
  .L781:
  call rt_trap_impossible
  .L782:
  .L780:
  jmp .L778
  .L777:
  cmp qword ptr [rbp-48], 3
  jne .L783
  .L777x:
  mov rdx, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-136], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-144], rax
  cmp qword ptr [rbp-144], 0
  jne .L785
  mov rdx, [rbp-136]
  mov rax, [rdx+8]
  mov rdx, [rbp-136]
  mov rax, [rdx+16]
  mov rdx, [rbp-136]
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
  jmp vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_hasUnsolvedMetaListFuel
  .L785:
  cmp qword ptr [rbp-144], 1
  jne .L787
  .L785x:
  mov rdx, [rbp-136]
  mov rax, [rdx+8]
  mov rdx, [rbp-136]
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
  jmp vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_hasUnsolvedMetaListFuel
  .L787:
  call rt_trap_impossible
  .L788:
  .L786:
  jmp .L784
  .L783:
  cmp qword ptr [rbp-48], 1
  jne .L789
  .L783x:
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov rdx, [rbp-40]
  mov rax, [rdx+16]
  mov rdx, [rbp-40]
  mov rax, [rdx+24]
  mov rdx, [rbp-40]
  mov rax, [rdx+32]
  mov qword ptr [rbp-264], rax
  mov rdx, [rbp-40]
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
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_hasUnsolvedMetaValueFuel
  test rax, rax
  je .L791
  mov rax, 1
  jmp .L792
  .L791:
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
  jmp vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_hasUnsolvedMetaCloFuel
  .L792:
  jmp .L790
  .L789:
  cmp qword ptr [rbp-48], 2
  jne .L793
  .L789x:
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov rdx, [rbp-40]
  mov rax, [rdx+16]
  mov rdx, [rbp-40]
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
  jmp vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_hasUnsolvedMetaCloFuel
  .L793:
  cmp qword ptr [rbp-48], 6
  jne .L795
  .L793x:
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov rdx, [rbp-40]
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
  jmp vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_hasUnsolvedMetaListFuel
  .L795:
  cmp qword ptr [rbp-48], 14
  jne .L797
  .L795x:
  mov rdx, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+8]
  mov rax, 0
  jmp .L798
  .L797:
  cmp qword ptr [rbp-48], 5
  jne .L799
  .L797x:
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov qword ptr [rbp-424], rax
  mov rdx, [rbp-40]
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
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_hasUnsolvedMetaValueFuel
  test rax, rax
  je .L801
  mov rax, 1
  jmp .L802
  .L801:
  sub rbx, 1
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], rax
  mov rax, [rbp-432]
  mov qword ptr [rbp-432], 0
  mov qword ptr [rbp-32], rax
  jmp .L774
  .L802:
  jmp .L800
  .L799:
  cmp qword ptr [rbp-48], 7
  jne .L803
  .L799x:
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov qword ptr [rbp-464], rax
  mov rdx, [rbp-40]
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
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_hasUnsolvedMetaValueFuel
  test rax, rax
  je .L805
  mov rax, 1
  jmp .L806
  .L805:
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
  jmp vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_hasUnsolvedMetaCaseAltsFuel
  .L806:
  jmp .L804
  .L803:
  cmp qword ptr [rbp-48], 8
  jne .L807
  .L803x:
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov qword ptr [rbp-528], rax
  mov rdx, [rbp-40]
  mov rax, [rdx+16]
  mov rdx, [rbp-40]
  mov rax, [rdx+24]
  mov rdx, [rbp-40]
  mov rax, [rdx+32]
  mov rdx, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+40]
  sub rbx, 1
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], rax
  mov rax, [rbp-528]
  mov qword ptr [rbp-32], rax
  jmp .L774
  .L807:
  cmp qword ptr [rbp-48], 12
  jne .L809
  .L807x:
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov qword ptr [rbp-568], rax
  mov rdx, [rbp-40]
  mov rax, [rdx+16]
  mov qword ptr [rbp-576], rax
  mov rdx, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+24]
  mov qword ptr [rbp-584], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-592], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-600], rax
  mov rax, [rbp-568]
  mov qword ptr [rbp-608], rax
  mov rdi, [rbp-592]
  mov rsi, [rbp-600]
  mov rdx, rax
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_hasUnsolvedMetaValueFuel
  test rax, rax
  je .L811
  mov rax, 1
  jmp .L812x
  .L811:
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
  mov rdx, rax
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_hasUnsolvedMetaValueFuel
  .L812:
  test rax, rax
  je .L813
  .L812x:
  mov rax, 1
  jmp .L814
  .L813:
  sub rbx, 1
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], rax
  mov rax, [rbp-584]
  mov qword ptr [rbp-584], 0
  mov qword ptr [rbp-32], rax
  jmp .L774
  .L814:
  jmp .L810
  .L809:
  cmp qword ptr [rbp-48], 0
  jne .L815
  .L809x:
  mov rdx, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+8]
  mov rax, 0
  jmp .L816
  .L815:
  cmp qword ptr [rbp-48], 9
  jne .L817
  .L815x:
  mov rdx, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+8]
  mov rax, 0
  jmp .L818
  .L817:
  cmp qword ptr [rbp-48], 10
  jne .L819
  .L817x:
  mov rdx, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+8]
  mov rax, 0
  jmp .L820
  .L819:
  cmp qword ptr [rbp-48], 11
  jne .L821
  .L819x:
  mov rdx, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+8]
  mov rax, 0
  jmp .L822
  .L821:
  cmp qword ptr [rbp-48], 13
  jne .L823
  .L821x:
  mov rdx, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+8]
  mov rax, 0
  jmp .L824
  .L823:
  call rt_trap_impossible
  .L824:
  .L822:
  .L820:
  .L818:
  .L816:
  .L810:
  .L808:
  .L804:
  .L800:
  .L798:
  .L796:
  .L794:
  .L790:
  .L784:
  .L778:
  .L776:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_hasUnsolvedMetaListFuel
vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_hasUnsolvedMetaListFuel:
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
  .L825:
  test rbx, rbx
  jg .L826
  .L825x:
  mov rax, 1
  jmp .L827
  .L826:
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-40], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-48], rax
  cmp qword ptr [rbp-48], 0
  jne .L828
  mov rax, 0
  jmp .L829
  .L828:
  cmp qword ptr [rbp-48], 1
  jne .L830
  .L828x:
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov qword ptr [rbp-56], rax
  mov rdx, [rbp-40]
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
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_hasUnsolvedMetaValueFuel
  test rax, rax
  je .L832
  mov rax, 1
  jmp .L833
  .L832:
  sub rbx, 1
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-32], rax
  jmp .L825
  .L833:
  jmp .L831
  .L830:
  call rt_trap_impossible
  .L831:
  .L829:
  .L827:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_hasUnsolvedMetaCaseAltsFuel
vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_hasUnsolvedMetaCaseAltsFuel:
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
  .L834:
  test rbx, rbx
  jg .L835
  .L834x:
  mov rax, 1
  jmp .L836
  .L835:
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-40], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-48], rax
  cmp qword ptr [rbp-48], 0
  jne .L837
  mov rax, 0
  jmp .L838
  .L837:
  cmp qword ptr [rbp-48], 1
  jne .L839
  .L837x:
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov qword ptr [rbp-56], rax
  mov rdx, [rbp-40]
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
  mov rdx, [rbp-88]
  mov rax, [rdx+8]
  mov rdx, [rbp-88]
  mov rax, [rdx+16]
  mov qword ptr [rbp-120], rax
  mov rdi, [rbp-72]
  mov rsi, [rbp-80]
  mov rdx, rax
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_hasUnsolvedMetaCloFuel
  test rax, rax
  je .L841
  mov rax, 1
  jmp .L842
  .L841:
  sub rbx, 1
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-32], rax
  jmp .L834
  .L842:
  jmp .L840
  .L839:
  call rt_trap_impossible
  .L840:
  .L838:
  .L836:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_hasUnsolvedMetaCloFuel
vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_hasUnsolvedMetaCloFuel:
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
  .L843:
  test rbx, rbx
  jg .L844
  .L843x:
  mov rax, 1
  jmp .L845
  .L844:
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-40], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-48], rax
  mov rdx, [rbp-40]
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
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_hasUnsolvedMetaListFuel
  test rax, rax
  je .L846
  mov rax, 1
  jmp .L847
  .L846:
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
  jmp vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_termHasUnsolvedMetaFuel
  .L847:
  .L845:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_hasUnsolvedMetaValue
vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_hasUnsolvedMetaValue:
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .p2align 4
  .L848:
  mov rdi, [rip + rt_caf_Vuna_x46_Compiler_x46_Core_x46_Term_x46_metaScanBound]
  mov rsi, [rbp-16]
  mov rdx, [rbp-24]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_hasUnsolvedMetaValueFuel
.globl vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_solsList
vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_solsList:
  push rbp
  mov rbp, rsp
  sub rsp, 48
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .p2align 4
  .L849:
  mov rax, [rbp-16]
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov qword ptr [rbp-40], rax
  mov rdx, [rbp-24]
  mov rax, [rdx+16]
  mov rax, [rbp-40]
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_gv_Vuna_x46_Compiler_x46_Core_x46_Term_x46_binderPair
vuna_gv_Vuna_x46_Compiler_x46_Core_x46_Term_x46_binderPair:
  mov rdi, rsi
  jmp vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_binderPair
.globl vuna_gv_Vuna_x46_Compiler_x46_Core_x46_Term_x46_binderOfPair
vuna_gv_Vuna_x46_Compiler_x46_Core_x46_Term_x46_binderOfPair:
  mov rdi, rsi
  jmp vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_binderOfPair
.globl vuna_gv_Vuna_x46_Compiler_x46_Core_x46_Term_x46_metaAt
vuna_gv_Vuna_x46_Compiler_x46_Core_x46_Term_x46_metaAt:
  mov rdi, rsi
  mov rsi, rdx
  mov rdx, rcx
  jmp vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_metaAt
.globl vuna_gv_Vuna_x46_Compiler_x46_Core_x46_Term_x46_globalNameAt
vuna_gv_Vuna_x46_Compiler_x46_Core_x46_Term_x46_globalNameAt:
  mov rdi, rsi
  mov rsi, rdx
  jmp vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_globalNameAt
.globl vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_foldTermPlain_x36_s18
vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_foldTermPlain_x36_s18:
  push rbp
  mov rbp, rsp
  sub rsp, 48
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .p2align 4
  .L850:
  lea rax, [rip + vuna_static_vuna_gv_Vuna_x46_Compiler_x46_Core_x46_Term_x46_globalNameAt_2]
  mov qword ptr [rbp-32], rax
  mov rdi, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov rsi, [rbp-24]
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_globalNameAt
  mov qword ptr [rbp-40], rax
  mov rdi, [rbp-24]
  mov qword ptr [rbp-24], 0
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_termValueChildren
  mov qword ptr [rbp-48], rax
  mov rdi, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rsi, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rdx, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_foldTermPlainGo
.globl vuna_gv_Vuna_x46_Compiler_x46_Core_x46_Term_x46_freeVarAt
vuna_gv_Vuna_x46_Compiler_x46_Core_x46_Term_x46_freeVarAt:
  mov rdi, rsi
  mov rsi, rdx
  jmp vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_freeVarAt
.globl vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_termAnyScoped_x36_s19
vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_termAnyScoped_x36_s19:
  push rbp
  mov rbp, rsp
  sub rsp, 48
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L851:
  mov rdi, [rbp-16]
  mov rsi, [rbp-24]
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_freeVarAt
  test rax, rax
  je .L852
  mov rax, 1
  jmp .L853
  .L852:
  lea rax, [rip + vuna_static_vuna_gv_Vuna_x46_Compiler_x46_Core_x46_Term_x46_freeVarAt_2]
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
  jmp vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_termAnyScopedKids
  .L853:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_gv_Vuna_x46_Compiler_x46_Core_x46_Term_x46_negativeVarAt
vuna_gv_Vuna_x46_Compiler_x46_Core_x46_Term_x46_negativeVarAt:
  mov rdi, rsi
  mov rsi, rdx
  jmp vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_negativeVarAt
.globl vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_termAnyScoped_x36_s20
vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_termAnyScoped_x36_s20:
  push rbp
  mov rbp, rsp
  sub rsp, 48
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L854:
  mov rdi, [rbp-16]
  mov rsi, [rbp-24]
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_negativeVarAt
  test rax, rax
  je .L855
  mov rax, 1
  jmp .L856
  .L855:
  lea rax, [rip + vuna_static_vuna_gv_Vuna_x46_Compiler_x46_Core_x46_Term_x46_negativeVarAt_2]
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
  jmp vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_termAnyScopedKids
  .L856:
  mov rsp, rbp
  pop rbp
  ret
.section .note.GNU-stack,"",@progbits
