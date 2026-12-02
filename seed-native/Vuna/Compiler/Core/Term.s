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
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L0:
  mov rdx, [rbp-16]
  mov rax, [rdx]
  mov qword ptr [rbp-32], rax
  cmp qword ptr [rbp-32], 2
  jne .L1
  mov rax, 0
  jmp .L2
  .L1:
  cmp qword ptr [rbp-32], 1
  jne .L3
  .L1x:
  mov rax, 0
  jmp .L4
  .L3:
  cmp qword ptr [rbp-32], 0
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
.globl vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_rigOfBinder
vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_rigOfBinder:
  push rbp
  mov rbp, rsp
  sub rsp, 48
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L10:
  mov rax, [rbp-16]
  test rax, rax
  je .L11
  call rt_alloc16
  mov qword ptr [rbp-32], rax
  mov rdx, [rbp-32]
  mov qword ptr [rdx], 0
  mov rax, [rbp-32]
  jmp .L12
  .L11:
  mov rax, [rbp-24]
  test rax, rax
  je .L13
  call rt_alloc16
  mov qword ptr [rbp-40], rax
  mov rdx, [rbp-40]
  mov qword ptr [rdx], 0
  mov rax, [rbp-40]
  jmp .L14
  .L13:
  call rt_alloc16
  mov qword ptr [rbp-48], rax
  mov rdx, [rbp-48]
  mov qword ptr [rdx], 2
  mov rax, [rbp-48]
  .L14:
  .L12:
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
  .L15:
  mov rdx, [rbp-16]
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 1
  jne .L16
  mov rdx, [rbp-24]
  mov rax, [rdx]
  mov qword ptr [rbp-56], rax
  cmp qword ptr [rbp-56], 1
  jne .L18
  call rt_alloc16
  mov qword ptr [rbp-64], rax
  mov rdx, [rbp-64]
  mov qword ptr [rdx], 2
  mov rax, [rbp-64]
  jmp .L19
  .L18:
  cmp qword ptr [rbp-56], 0
  jne .L20
  .L18x:
  mov rax, [rbp-16]
  jmp .L21
  .L20:
  call rt_alloc16
  mov qword ptr [rbp-72], rax
  mov rdx, [rbp-72]
  mov qword ptr [rdx], 2
  mov rax, [rbp-72]
  .L21:
  .L19:
  jmp .L17
  .L16:
  cmp qword ptr [rbp-40], 0
  jne .L22
  .L16x:
  mov rax, [rbp-24]
  jmp .L23
  .L22:
  mov rdx, [rbp-24]
  mov rax, [rdx]
  mov qword ptr [rbp-88], rax
  cmp qword ptr [rbp-88], 0
  jne .L24
  mov rax, [rbp-16]
  jmp .L25
  .L24:
  call rt_alloc16
  mov qword ptr [rbp-96], rax
  mov rdx, [rbp-96]
  mov qword ptr [rdx], 2
  mov rax, [rbp-96]
  .L25:
  .L23:
  .L17:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_rigScale
vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_rigScale:
  push rbp
  mov rbp, rsp
  sub rsp, 112
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L26:
  mov rdx, [rbp-16]
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 2
  jne .L27
  mov rdx, [rbp-24]
  mov rax, [rdx]
  mov qword ptr [rbp-56], rax
  cmp qword ptr [rbp-56], 0
  jne .L29
  call rt_alloc16
  mov qword ptr [rbp-64], rax
  mov rdx, [rbp-64]
  mov qword ptr [rdx], 0
  mov rax, [rbp-64]
  jmp .L30
  .L29:
  call rt_alloc16
  mov qword ptr [rbp-72], rax
  mov rdx, [rbp-72]
  mov qword ptr [rdx], 2
  mov rax, [rbp-72]
  .L30:
  jmp .L28
  .L27:
  cmp qword ptr [rbp-40], 1
  jne .L31
  .L27x:
  mov rdx, [rbp-24]
  mov rax, [rdx]
  mov qword ptr [rbp-88], rax
  cmp qword ptr [rbp-88], 0
  jne .L33
  call rt_alloc16
  mov qword ptr [rbp-96], rax
  mov rdx, [rbp-96]
  mov qword ptr [rdx], 0
  mov rax, [rbp-96]
  jmp .L34
  .L33:
  mov rax, [rbp-24]
  .L34:
  jmp .L32
  .L31:
  cmp qword ptr [rbp-40], 0
  jne .L35
  .L31x:
  call rt_alloc16
  mov qword ptr [rbp-104], rax
  mov rdx, [rbp-104]
  mov qword ptr [rdx], 0
  mov rax, [rbp-104]
  jmp .L36
  .L35:
  call rt_trap_impossible
  .L36:
  .L32:
  .L28:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_rigJoin
vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_rigJoin:
  push rbp
  mov rbp, rsp
  sub rsp, 128
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L37:
  mov rdx, [rbp-16]
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 2
  jne .L38
  call rt_alloc16
  mov qword ptr [rbp-48], rax
  mov rdx, [rbp-48]
  mov qword ptr [rdx], 2
  mov rax, [rbp-48]
  jmp .L39
  .L38:
  cmp qword ptr [rbp-40], 1
  jne .L40
  .L38x:
  mov rdx, [rbp-24]
  mov rax, [rdx]
  mov qword ptr [rbp-64], rax
  cmp qword ptr [rbp-64], 2
  jne .L42
  call rt_alloc16
  mov qword ptr [rbp-72], rax
  mov rdx, [rbp-72]
  mov qword ptr [rdx], 2
  mov rax, [rbp-72]
  jmp .L43
  .L42:
  cmp qword ptr [rbp-64], 1
  jne .L44
  .L42x:
  call rt_alloc16
  mov qword ptr [rbp-80], rax
  mov rdx, [rbp-80]
  mov qword ptr [rdx], 1
  mov rax, [rbp-80]
  jmp .L45
  .L44:
  call rt_alloc16
  mov qword ptr [rbp-88], rax
  mov rdx, [rbp-88]
  mov qword ptr [rdx], 2
  mov rax, [rbp-88]
  .L45:
  .L43:
  jmp .L41
  .L40:
  cmp qword ptr [rbp-40], 0
  jne .L46
  .L40x:
  mov rdx, [rbp-24]
  mov rax, [rdx]
  mov qword ptr [rbp-104], rax
  cmp qword ptr [rbp-104], 2
  jne .L48
  call rt_alloc16
  mov qword ptr [rbp-112], rax
  mov rdx, [rbp-112]
  mov qword ptr [rdx], 2
  mov rax, [rbp-112]
  jmp .L49
  .L48:
  cmp qword ptr [rbp-104], 0
  jne .L50
  .L48x:
  call rt_alloc16
  mov qword ptr [rbp-120], rax
  mov rdx, [rbp-120]
  mov qword ptr [rdx], 0
  mov rax, [rbp-120]
  jmp .L51
  .L50:
  call rt_alloc16
  mov qword ptr [rbp-128], rax
  mov rdx, [rbp-128]
  mov qword ptr [rdx], 2
  mov rax, [rbp-128]
  .L51:
  .L49:
  jmp .L47
  .L46:
  call rt_trap_impossible
  .L47:
  .L41:
  .L39:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_levelToInt
vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_levelToInt:
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .p2align 4
  .L52:
  mov rax, [rbp-16]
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
  mov qword ptr [rbp-16], rdi
  .p2align 4
  .L53:
  mov rax, [rbp-16]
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
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .p2align 4
  .L54:
  mov rax, [rbp-16]
  mov qword ptr [rbp-32], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-40], rax
  mov rax, [rbp-32]
  cmp rax, [rbp-40]
  jl .L55
  mov rax, [rbp-32]
  jmp .L56
  .L55:
  mov rax, [rbp-40]
  .L56:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_levelOfInt
vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_levelOfInt:
  push rbp
  mov rbp, rsp
  sub rsp, 16
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .p2align 4
  .L57:
  mov rax, [rbp-16]
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_levelEq
vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_levelEq:
  push rbp
  mov rbp, rsp
  sub rsp, 48
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .p2align 4
  .L58:
  mov rax, [rbp-16]
  mov qword ptr [rbp-32], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-40], rax
  xor rax, rax
  mov r11, [rbp-32]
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
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .p2align 4
  .L59:
  mov rax, [rbp-16]
  mov qword ptr [rbp-32], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-40], rax
  xor rax, rax
  mov r11, [rbp-32]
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
  .L60:
  mov rax, [rbp-16]
  mov qword ptr [rbp-24], rax
  mov rdx, [rbp-24]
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
  .L61:
  mov rax, [rbp-16]
  mov qword ptr [rbp-24], rax
  mov rdx, [rbp-24]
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
  .L62:
  mov rax, [rbp-16]
  mov qword ptr [rbp-24], rax
  mov rdx, [rbp-24]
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
  .L63:
  mov rax, [rbp-16]
  mov qword ptr [rbp-24], rax
  mov rdx, [rbp-24]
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
  mov rdx, [rbp-64]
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
  mov rax, [rbp-104]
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
  .L64:
  lea rax, [rip + vuna_static_vuna_gv_Vuna_x46_Compiler_x46_Core_x46_Term_x46_binderPair_1]
  mov qword ptr [rbp-24], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-32], rax
  mov rdi, [rbp-24]
  mov rsi, [rbp-32]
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
  .L65:
  mov rax, [rbp-16]
  mov qword ptr [rbp-24], rax
  mov rdx, [rbp-24]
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
  mov rax, [rbp-72]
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
  .L66:
  lea rax, [rip + vuna_static_vuna_gv_Vuna_x46_Compiler_x46_Core_x46_Term_x46_binderOfPair_1]
  mov qword ptr [rbp-24], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-32], rax
  mov rdi, [rbp-24]
  mov rsi, [rbp-32]
  mov rsp, rbp
  pop rbp
  jmp vuna_Base_x46_Data_x46_List_x46_map
.globl vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_defaultFuel
vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_defaultFuel:
  mov rax, 512
  ret
.globl vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_natChainMax
vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_natChainMax:
  mov rax, 4611686018427387903
  ret
.globl vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_flattenTermAppGo
vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_flattenTermAppGo:
  push rbp
  mov rbp, rsp
  sub rsp, 192
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L67:
  mov rax, [rbp-16]
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 17
  jne .L68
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
  mov rdx, [rbp-72]
  mov qword ptr [rdx], 2
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov rdx, [rbp-72]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-72]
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
  mov rax, [rbp-96]
  mov qword ptr [rbp-96], 0
  jmp .L69
  .L68:
  cmp qword ptr [rbp-40], 6
  jne .L70
  .L68x:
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
  mov rax, [rbp-144]
  mov qword ptr [rbp-152], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-160], rax
  call rt_alloc32
  mov qword ptr [rbp-168], rax
  mov rdx, [rbp-168]
  mov qword ptr [rdx], 1
  mov rax, [rbp-152]
  mov rdx, [rbp-168]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-160]
  mov rdx, [rbp-168]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-168]
  mov qword ptr [rbp-24], rax
  jmp .L67
  .L70:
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
  mov rax, [rbp-192]
  .L71:
  .L69:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_natChainGo
vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_natChainGo:
  push rbp
  mov rbp, rsp
  sub rsp, 624
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-616], 0
  mov qword ptr [rbp-608], 0
  mov qword ptr [rbp-592], 0
  mov qword ptr [rbp-576], 0
  mov qword ptr [rbp-568], 0
  mov qword ptr [rbp-560], 0
  mov qword ptr [rbp-544], 0
  mov qword ptr [rbp-528], 0
  mov qword ptr [rbp-512], 0
  mov qword ptr [rbp-496], 0
  mov qword ptr [rbp-488], 0
  mov qword ptr [rbp-480], 0
  mov qword ptr [rbp-472], 0
  mov qword ptr [rbp-464], 0
  mov qword ptr [rbp-448], 0
  mov qword ptr [rbp-440], 0
  mov qword ptr [rbp-432], 0
  mov qword ptr [rbp-424], 0
  mov qword ptr [rbp-416], 0
  mov qword ptr [rbp-400], 0
  mov qword ptr [rbp-392], 0
  mov qword ptr [rbp-376], 0
  mov qword ptr [rbp-368], 0
  mov qword ptr [rbp-352], 0
  mov qword ptr [rbp-344], 0
  mov qword ptr [rbp-336], 0
  mov qword ptr [rbp-320], 0
  mov qword ptr [rbp-312], 0
  mov qword ptr [rbp-304], 0
  mov qword ptr [rbp-296], 0
  mov qword ptr [rbp-288], 0
  mov qword ptr [rbp-272], 0
  mov qword ptr [rbp-264], 0
  mov qword ptr [rbp-256], 0
  mov qword ptr [rbp-248], 0
  mov qword ptr [rbp-240], 0
  mov qword ptr [rbp-224], 0
  mov qword ptr [rbp-208], 0
  mov qword ptr [rbp-192], 0
  mov qword ptr [rbp-184], 0
  mov qword ptr [rbp-176], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L72:
  mov rax, [rbp-16]
  test rax, rax
  jg .L73
  call rt_alloc16
  mov qword ptr [rbp-32], rax
  mov rdx, [rbp-32]
  mov qword ptr [rdx], 0
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  jmp .L74
  .L73:
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-40], rax
  call rt_alloc16
  mov qword ptr [rbp-48], rax
  mov rdx, [rbp-48]
  mov qword ptr [rdx], 0
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-56], rax
  mov rdi, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rsi, [rbp-56]
  mov qword ptr [rbp-56], 0
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_flattenTermAppGo
  mov qword ptr [rbp-64], rax
  mov rdx, [rbp-64]
  mov rax, [rdx]
  mov qword ptr [rbp-72], rax
  mov rdx, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-80], rax
  mov rax, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov qword ptr [rbp-88], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-96], rax
  cmp qword ptr [rbp-96], 7
  jne .L75
  mov rdx, [rbp-88]
  mov rax, [rdx+8]
  mov qword ptr [rbp-104], rax
  mov rdx, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-112], rax
  mov rax, [rbp-16]
  sub rax, 1
  mov qword ptr [rbp-120], rax
  mov rax, [rbp-104]
  mov qword ptr [rbp-104], 0
  mov qword ptr [rbp-128], rax
  mov rdi, [rbp-112]
  mov qword ptr [rbp-112], 0
  mov rsi, [rbp-80]
  mov qword ptr [rbp-80], 0
  call vuna_Base_x46_Data_x46_List_x46_append
  mov qword ptr [rbp-136], rax
  mov rdi, [rbp-120]
  mov rsi, [rbp-128]
  mov qword ptr [rbp-128], 0
  mov rdx, [rbp-136]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_natChainArgs
  .L75:
  cmp qword ptr [rbp-96], 2
  jne .L77
  .L75x:
  mov rdx, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-144], rax
  mov rax, [rbp-16]
  sub rax, 1
  mov qword ptr [rbp-152], rax
  mov rax, [rbp-144]
  mov qword ptr [rbp-144], 0
  mov qword ptr [rbp-160], rax
  mov rax, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov qword ptr [rbp-168], rax
  mov rdi, [rbp-152]
  mov rsi, [rbp-160]
  mov qword ptr [rbp-160], 0
  mov rdx, [rbp-168]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_natChainArgs
  .L77:
  cmp qword ptr [rbp-96], 0
  jne .L79
  .L77x:
  mov rdx, [rbp-88]
  mov rax, [rdx+8]
  mov rdx, [rbp-88]
  mov rax, [rdx+16]
  mov rdx, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov rax, [rdx+24]
  call rt_alloc16
  mov qword ptr [rbp-200], rax
  mov rdx, [rbp-200]
  mov qword ptr [rdx], 0
  mov rax, [rbp-200]
  mov qword ptr [rbp-200], 0
  jmp .L80
  .L79:
  cmp qword ptr [rbp-96], 1
  jne .L81
  .L79x:
  mov rdx, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov rax, [rdx+8]
  call rt_alloc16
  mov qword ptr [rbp-216], rax
  mov rdx, [rbp-216]
  mov qword ptr [rdx], 0
  mov rax, [rbp-216]
  mov qword ptr [rbp-216], 0
  jmp .L82
  .L81:
  cmp qword ptr [rbp-96], 3
  jne .L83
  .L81x:
  mov rdx, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov rax, [rdx+8]
  call rt_alloc16
  mov qword ptr [rbp-232], rax
  mov rdx, [rbp-232]
  mov qword ptr [rdx], 0
  mov rax, [rbp-232]
  mov qword ptr [rbp-232], 0
  jmp .L84
  .L83:
  cmp qword ptr [rbp-96], 4
  jne .L85
  .L83x:
  mov rdx, [rbp-88]
  mov rax, [rdx+8]
  mov rdx, [rbp-88]
  mov rax, [rdx+16]
  mov rdx, [rbp-88]
  mov rax, [rdx+24]
  mov rdx, [rbp-88]
  mov rax, [rdx+32]
  mov rdx, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov rax, [rdx+40]
  call rt_alloc16
  mov qword ptr [rbp-280], rax
  mov rdx, [rbp-280]
  mov qword ptr [rdx], 0
  mov rax, [rbp-280]
  mov qword ptr [rbp-280], 0
  jmp .L86
  .L85:
  cmp qword ptr [rbp-96], 5
  jne .L87
  .L85x:
  mov rdx, [rbp-88]
  mov rax, [rdx+8]
  mov rdx, [rbp-88]
  mov rax, [rdx+16]
  mov rdx, [rbp-88]
  mov rax, [rdx+24]
  mov rdx, [rbp-88]
  mov rax, [rdx+32]
  mov rdx, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov rax, [rdx+40]
  call rt_alloc16
  mov qword ptr [rbp-328], rax
  mov rdx, [rbp-328]
  mov qword ptr [rdx], 0
  mov rax, [rbp-328]
  mov qword ptr [rbp-328], 0
  jmp .L88
  .L87:
  cmp qword ptr [rbp-96], 6
  jne .L89
  .L87x:
  mov rdx, [rbp-88]
  mov rax, [rdx+8]
  mov rdx, [rbp-88]
  mov rax, [rdx+16]
  mov rdx, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov rax, [rdx+24]
  call rt_alloc16
  mov qword ptr [rbp-360], rax
  mov rdx, [rbp-360]
  mov qword ptr [rdx], 0
  mov rax, [rbp-360]
  mov qword ptr [rbp-360], 0
  jmp .L90
  .L89:
  cmp qword ptr [rbp-96], 8
  jne .L91
  .L89x:
  mov rdx, [rbp-88]
  mov rax, [rdx+8]
  mov rdx, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov rax, [rdx+16]
  call rt_alloc16
  mov qword ptr [rbp-384], rax
  mov rdx, [rbp-384]
  mov qword ptr [rdx], 0
  mov rax, [rbp-384]
  mov qword ptr [rbp-384], 0
  jmp .L92
  .L91:
  cmp qword ptr [rbp-96], 9
  jne .L93
  .L91x:
  mov rdx, [rbp-88]
  mov rax, [rdx+8]
  mov rdx, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov rax, [rdx+16]
  call rt_alloc16
  mov qword ptr [rbp-408], rax
  mov rdx, [rbp-408]
  mov qword ptr [rdx], 0
  mov rax, [rbp-408]
  mov qword ptr [rbp-408], 0
  jmp .L94
  .L93:
  cmp qword ptr [rbp-96], 10
  jne .L95
  .L93x:
  mov rdx, [rbp-88]
  mov rax, [rdx+8]
  mov rdx, [rbp-88]
  mov rax, [rdx+16]
  mov rdx, [rbp-88]
  mov rax, [rdx+24]
  mov rdx, [rbp-88]
  mov rax, [rdx+32]
  mov rdx, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov rax, [rdx+40]
  call rt_alloc16
  mov qword ptr [rbp-456], rax
  mov rdx, [rbp-456]
  mov qword ptr [rdx], 0
  mov rax, [rbp-456]
  mov qword ptr [rbp-456], 0
  jmp .L96
  .L95:
  cmp qword ptr [rbp-96], 11
  jne .L97
  .L95x:
  mov rdx, [rbp-88]
  mov rax, [rdx+8]
  mov rdx, [rbp-88]
  mov rax, [rdx+16]
  mov rdx, [rbp-88]
  mov rax, [rdx+24]
  mov rdx, [rbp-88]
  mov rax, [rdx+32]
  mov rdx, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov rax, [rdx+40]
  call rt_alloc16
  mov qword ptr [rbp-504], rax
  mov rdx, [rbp-504]
  mov qword ptr [rdx], 0
  mov rax, [rbp-504]
  mov qword ptr [rbp-504], 0
  jmp .L98
  .L97:
  cmp qword ptr [rbp-96], 12
  jne .L99
  .L97x:
  mov rdx, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov rax, [rdx+8]
  call rt_alloc16
  mov qword ptr [rbp-520], rax
  mov rdx, [rbp-520]
  mov qword ptr [rdx], 0
  mov rax, [rbp-520]
  mov qword ptr [rbp-520], 0
  jmp .L100
  .L99:
  cmp qword ptr [rbp-96], 13
  jne .L101
  .L99x:
  mov rdx, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov rax, [rdx+8]
  call rt_alloc16
  mov qword ptr [rbp-536], rax
  mov rdx, [rbp-536]
  mov qword ptr [rdx], 0
  mov rax, [rbp-536]
  mov qword ptr [rbp-536], 0
  jmp .L102
  .L101:
  cmp qword ptr [rbp-96], 14
  jne .L103
  .L101x:
  mov rdx, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov rax, [rdx+8]
  call rt_alloc16
  mov qword ptr [rbp-552], rax
  mov rdx, [rbp-552]
  mov qword ptr [rdx], 0
  mov rax, [rbp-552]
  mov qword ptr [rbp-552], 0
  jmp .L104
  .L103:
  cmp qword ptr [rbp-96], 15
  jne .L105
  .L103x:
  mov rdx, [rbp-88]
  mov rax, [rdx+8]
  mov rdx, [rbp-88]
  mov rax, [rdx+16]
  mov rdx, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov rax, [rdx+24]
  call rt_alloc16
  mov qword ptr [rbp-584], rax
  mov rdx, [rbp-584]
  mov qword ptr [rdx], 0
  mov rax, [rbp-584]
  mov qword ptr [rbp-584], 0
  jmp .L106
  .L105:
  cmp qword ptr [rbp-96], 16
  jne .L107
  .L105x:
  mov rdx, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov rax, [rdx+8]
  call rt_alloc16
  mov qword ptr [rbp-600], rax
  mov rdx, [rbp-600]
  mov qword ptr [rdx], 0
  mov rax, [rbp-600]
  mov qword ptr [rbp-600], 0
  jmp .L108
  .L107:
  cmp qword ptr [rbp-96], 17
  jne .L109
  .L107x:
  mov rdx, [rbp-88]
  mov rax, [rdx+8]
  mov rdx, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov rax, [rdx+16]
  call rt_alloc16
  mov qword ptr [rbp-624], rax
  mov rdx, [rbp-624]
  mov qword ptr [rdx], 0
  mov rax, [rbp-624]
  mov qword ptr [rbp-624], 0
  jmp .L110
  .L109:
  call rt_trap_impossible
  .L110:
  .L108:
  .L106:
  .L104:
  .L102:
  .L100:
  .L98:
  .L96:
  .L94:
  .L92:
  .L90:
  .L88:
  .L86:
  .L84:
  .L82:
  .L80:
  .L78:
  .L76:
  .L74:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_natChainArgs
vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_natChainArgs:
  push rbp
  mov rbp, rsp
  sub rsp, 224
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-144], 0
  mov qword ptr [rbp-136], 0
  mov qword ptr [rbp-80], 0
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  .L111:
  mov rdi, [rbp-24]
  mov rsi, [rip + rt_caf_Vuna_x46_Compiler_x46_Base_x46_Intrinsics_x46_natZeroCtor]
  call rt_str_eq
  test rax, rax
  je .L112
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-48], rax
  cmp qword ptr [rbp-48], 0
  jne .L114
  mov rax, 0
  mov qword ptr [rbp-56], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-64], rax
  mov rdx, [rbp-64]
  mov qword ptr [rdx], 1
  mov rax, [rbp-56]
  mov rdx, [rbp-64]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], 0
  jmp .L115
  .L114:
  call rt_alloc16
  mov qword ptr [rbp-72], rax
  mov rdx, [rbp-72]
  mov qword ptr [rdx], 0
  mov rax, [rbp-72]
  .L115:
  jmp .L113
  .L112:
  mov rdi, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rsi, [rip + rt_caf_Vuna_x46_Compiler_x46_Base_x46_Intrinsics_x46_natSuccCtor]
  call rt_str_eq
  test rax, rax
  je .L116
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-88], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-96], rax
  cmp qword ptr [rbp-96], 1
  jne .L118
  mov rdx, [rbp-88]
  mov rax, [rdx+8]
  mov qword ptr [rbp-104], rax
  mov rdx, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-112], rax
  mov rax, [rbp-104]
  mov qword ptr [rbp-104], 0
  mov qword ptr [rbp-120], rax
  mov rdx, [rbp-120]
  mov rax, [rdx]
  mov qword ptr [rbp-128], rax
  mov rdx, [rbp-120]
  mov qword ptr [rbp-120], 0
  mov rax, [rdx+8]
  mov rax, [rbp-112]
  mov qword ptr [rbp-112], 0
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-152], rax
  cmp qword ptr [rbp-152], 0
  jne .L120
  mov rdi, [rbp-16]
  mov rsi, [rbp-128]
  mov qword ptr [rbp-128], 0
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_natChainGo
  mov qword ptr [rbp-160], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-168], rax
  cmp qword ptr [rbp-168], 1
  jne .L122
  mov rdx, [rbp-160]
  mov qword ptr [rbp-160], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-176], rax
  mov rdi, [rbp-176]
  mov rsi, [rip + rt_caf_Vuna_x46_Compiler_x46_Core_x46_Term_x46_natChainMax]
  call rt_ge_int
  test rax, rax
  je .L124
  mov rax, [rip + rt_caf_Vuna_x46_Compiler_x46_Core_x46_Term_x46_natChainMax]
  jmp .L125
  .L124:
  mov rax, [rbp-176]
  mov qword ptr [rbp-176], 0
  add rax, 1
  shl rax, 1
  sar rax, 1
  .L125:
  mov qword ptr [rbp-184], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-192], rax
  mov rdx, [rbp-192]
  mov qword ptr [rdx], 1
  mov rax, [rbp-184]
  mov qword ptr [rbp-184], 0
  mov rdx, [rbp-192]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-192]
  mov qword ptr [rbp-192], 0
  jmp .L123
  .L122:
  cmp qword ptr [rbp-168], 0
  jne .L126
  .L122x:
  call rt_alloc16
  mov qword ptr [rbp-200], rax
  mov rdx, [rbp-200]
  mov qword ptr [rdx], 0
  mov rax, [rbp-200]
  mov qword ptr [rbp-200], 0
  jmp .L127
  .L126:
  call rt_trap_impossible
  .L127:
  .L123:
  jmp .L121
  .L120:
  call rt_alloc16
  mov qword ptr [rbp-208], rax
  mov rdx, [rbp-208]
  mov qword ptr [rdx], 0
  mov rax, [rbp-208]
  .L121:
  jmp .L119
  .L118:
  call rt_alloc16
  mov qword ptr [rbp-216], rax
  mov rdx, [rbp-216]
  mov qword ptr [rdx], 0
  mov rax, [rbp-216]
  .L119:
  jmp .L117
  .L116:
  call rt_alloc16
  mov qword ptr [rbp-224], rax
  mov rdx, [rbp-224]
  mov qword ptr [rdx], 0
  mov rax, [rbp-224]
  .L117:
  .L113:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_natChainValue
vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_natChainValue:
  push rbp
  mov rbp, rsp
  sub rsp, 16
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .p2align 4
  .L128:
  mov rdi, 1000000
  mov rsi, [rbp-16]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_natChainGo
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
  .L129:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-32], rax
  cmp qword ptr [rbp-32], 1
  jne .L130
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
  mov rdx, [rbp-56]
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
  mov rdx, [rbp-96]
  mov qword ptr [rdx], 1
  mov rax, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov rdx, [rbp-96]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov rdx, [rbp-96]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-96]
  mov qword ptr [rbp-96], 0
  jmp .L131
  .L130:
  cmp qword ptr [rbp-32], 0
  jne .L132
  .L130x:
  call rt_alloc16
  mov qword ptr [rbp-104], rax
  mov rdx, [rbp-104]
  mov qword ptr [rdx], 0
  mov rax, [rbp-104]
  mov qword ptr [rbp-104], 0
  jmp .L133
  .L132:
  call rt_trap_impossible
  .L133:
  .L131:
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
  .L134:
  mov rax, [rbp-16]
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-32], rax
  cmp qword ptr [rbp-32], 1
  jne .L135
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov qword ptr [rbp-40], rax
  mov qword ptr [rbp-48], rax
  mov rdx, [rbp-48]
  mov rax, [rdx]
  mov rdx, [rbp-48]
  mov rax, [rdx+8]
  mov qword ptr [rbp-72], rax
  mov rdx, [rbp-72]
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
  jne .L137
  mov rdx, [rbp-96]
  mov rax, [rdx+8]
  mov qword ptr [rbp-120], rax
  call rt_alloc16
  mov qword ptr [rbp-128], rax
  mov rdx, [rbp-128]
  mov qword ptr [rdx], 0
  mov rax, [rbp-128]
  mov qword ptr [rbp-136], rax
  call rt_alloc32
  mov qword ptr [rbp-144], rax
  mov rdx, [rbp-144]
  mov qword ptr [rdx], 1
  mov rax, [rbp-120]
  mov rdx, [rbp-144]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-136]
  mov rdx, [rbp-144]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-144]
  jmp .L138
  .L137:
  cmp qword ptr [rbp-104], 0
  jne .L139
  .L137x:
  call rt_alloc16
  mov qword ptr [rbp-152], rax
  mov rdx, [rbp-152]
  mov qword ptr [rdx], 0
  mov rax, [rbp-152]
  jmp .L140
  .L139:
  call rt_trap_impossible
  .L140:
  .L138:
  mov qword ptr [rbp-160], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-168], rax
  mov rdx, [rbp-168]
  mov rax, [rdx]
  mov rdx, [rbp-168]
  mov rax, [rdx+8]
  mov qword ptr [rbp-192], rax
  mov rdx, [rbp-192]
  mov rax, [rdx]
  mov rdx, [rbp-192]
  mov rax, [rdx+8]
  mov qword ptr [rbp-216], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-224], rax
  cmp qword ptr [rbp-224], 1
  jne .L141
  mov rdx, [rbp-216]
  mov rax, [rdx+8]
  mov qword ptr [rbp-240], rax
  call rt_alloc16
  mov qword ptr [rbp-248], rax
  mov rdx, [rbp-248]
  mov qword ptr [rdx], 0
  mov rax, [rbp-248]
  mov qword ptr [rbp-256], rax
  call rt_alloc32
  mov qword ptr [rbp-264], rax
  mov rdx, [rbp-264]
  mov qword ptr [rdx], 1
  mov rax, [rbp-240]
  mov rdx, [rbp-264]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-256]
  mov rdx, [rbp-264]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-264]
  jmp .L142
  .L141:
  cmp qword ptr [rbp-224], 0
  jne .L143
  .L141x:
  call rt_alloc16
  mov qword ptr [rbp-272], rax
  mov rdx, [rbp-272]
  mov qword ptr [rdx], 0
  mov rax, [rbp-272]
  jmp .L144
  .L143:
  call rt_trap_impossible
  .L144:
  .L142:
  mov qword ptr [rbp-280], rax
  mov rdi, [rbp-160]
  mov rsi, [rbp-280]
  mov rsp, rbp
  pop rbp
  jmp vuna_Base_x46_Data_x46_List_x46_append
  .L135:
  cmp qword ptr [rbp-32], 0
  jne .L145
  .L135x:
  call rt_alloc16
  mov qword ptr [rbp-288], rax
  mov rdx, [rbp-288]
  mov qword ptr [rdx], 0
  mov rax, [rbp-288]
  jmp .L146
  .L145:
  call rt_trap_impossible
  .L146:
  .L136:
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
  .L147:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-32], rax
  cmp qword ptr [rbp-32], 1
  jne .L148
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
  mov rdx, [rbp-56]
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
  mov rdx, [rbp-96]
  mov qword ptr [rdx], 1
  mov rax, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov rdx, [rbp-96]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov rdx, [rbp-96]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-96]
  mov qword ptr [rbp-96], 0
  jmp .L149
  .L148:
  cmp qword ptr [rbp-32], 0
  jne .L150
  .L148x:
  call rt_alloc16
  mov qword ptr [rbp-104], rax
  mov rdx, [rbp-104]
  mov qword ptr [rdx], 0
  mov rax, [rbp-104]
  mov qword ptr [rbp-104], 0
  jmp .L151
  .L150:
  call rt_trap_impossible
  .L151:
  .L149:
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
  .L152:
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
  mov rdx, [rbp-32]
  mov qword ptr [rdx], 0
  mov rax, [rbp-32]
  mov qword ptr [rbp-40], rax
  mov rdi, [rbp-16]
  mov rsi, [rbp-24]
  mov rdx, [rbp-40]
  call vuna_Base_x46_Container_x46_HashMap_x46_fromList
  mov qword ptr [rbp-48], rax
  call rt_alloc16
  mov qword ptr [rbp-56], rax
  mov rdx, [rbp-56]
  mov qword ptr [rdx], 0
  mov rax, [rbp-56]
  mov qword ptr [rbp-64], rax
  mov rax, [rip + rt_caf_Hashable_6a959e8f52297980_Int]
  mov qword ptr [rbp-72], rax
  mov rax, [rip + rt_caf_Eq_3a1097edcb32d251_Int]
  mov qword ptr [rbp-80], rax
  call rt_alloc16
  mov qword ptr [rbp-88], rax
  mov rdx, [rbp-88]
  mov qword ptr [rdx], 0
  mov rax, [rbp-88]
  mov qword ptr [rbp-96], rax
  mov rdi, [rbp-72]
  mov rsi, [rbp-80]
  mov rdx, [rbp-96]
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
  mov rax, [rbp-112]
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
  .L153:
  mov rax, [rbp-24]
  mov qword ptr [rbp-32], rax
  mov rdx, [rbp-32]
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
  .L154:
  mov rax, [rbp-32]
  mov qword ptr [rbp-40], rax
  mov rdx, [rbp-40]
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
  mov rax, [rbp-96]
  mov qword ptr [rbp-104], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-112], rax
  call rt_alloc32
  mov qword ptr [rbp-120], rax
  mov rdx, [rbp-120]
  mov qword ptr [rdx], 1
  mov rax, [rbp-104]
  mov rdx, [rbp-120]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-112]
  mov rdx, [rbp-120]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-120]
  mov qword ptr [rbp-128], rax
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
  mov rax, [rbp-144]
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_metaScanBound
vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_metaScanBound:
  mov rax, 262144
  ret
.globl vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_globalNameAt
vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_globalNameAt:
  push rbp
  mov rbp, rsp
  sub rsp, 496
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L155:
  mov rax, [rbp-24]
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 16
  jne .L156
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov rax, [rbp-16]
  jmp .L157
  .L156:
  cmp qword ptr [rbp-40], 15
  jne .L158
  .L156x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov rdx, [rbp-32]
  mov rax, [rdx+16]
  mov rdx, [rbp-32]
  mov rax, [rdx+24]
  mov rax, [rbp-16]
  jmp .L159
  .L158:
  cmp qword ptr [rbp-40], 14
  jne .L160
  .L158x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov rax, [rbp-16]
  jmp .L161
  .L160:
  cmp qword ptr [rbp-40], 13
  jne .L162
  .L160x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov rax, [rbp-16]
  jmp .L163
  .L162:
  cmp qword ptr [rbp-40], 12
  jne .L164
  .L162x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov rax, [rbp-16]
  jmp .L165
  .L164:
  cmp qword ptr [rbp-40], 9
  jne .L166
  .L164x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov rdx, [rbp-32]
  mov rax, [rdx+16]
  mov rax, [rbp-16]
  jmp .L167
  .L166:
  cmp qword ptr [rbp-40], 11
  jne .L168
  .L166x:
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
  jmp .L169
  .L168:
  cmp qword ptr [rbp-40], 10
  jne .L170
  .L168x:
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
  jmp .L171
  .L170:
  cmp qword ptr [rbp-40], 8
  jne .L172
  .L170x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov rdx, [rbp-32]
  mov rax, [rdx+16]
  mov rax, [rbp-16]
  jmp .L173
  .L172:
  cmp qword ptr [rbp-40], 7
  jne .L174
  .L172x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov rdx, [rbp-32]
  mov rax, [rdx+16]
  mov rax, [rbp-16]
  jmp .L175
  .L174:
  cmp qword ptr [rbp-40], 6
  jne .L176
  .L174x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov rdx, [rbp-32]
  mov rax, [rdx+16]
  mov rdx, [rbp-32]
  mov rax, [rdx+24]
  mov rax, [rbp-16]
  jmp .L177
  .L176:
  cmp qword ptr [rbp-40], 5
  jne .L178
  .L176x:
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
  jmp .L179
  .L178:
  cmp qword ptr [rbp-40], 4
  jne .L180
  .L178x:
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
  jmp .L181
  .L180:
  cmp qword ptr [rbp-40], 3
  jne .L182
  .L180x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov rax, [rbp-16]
  jmp .L183
  .L182:
  cmp qword ptr [rbp-40], 1
  jne .L184
  .L182x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov rax, [rbp-16]
  jmp .L185
  .L184:
  cmp qword ptr [rbp-40], 0
  jne .L186
  .L184x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov rdx, [rbp-32]
  mov rax, [rdx+16]
  mov rdx, [rbp-32]
  mov rax, [rdx+24]
  mov rax, [rbp-16]
  jmp .L187
  .L186:
  cmp qword ptr [rbp-40], 17
  jne .L188
  .L186x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-376], rax
  mov rdx, [rbp-32]
  mov rax, [rdx+16]
  mov rax, [rbp-16]
  mov qword ptr [rbp-392], rax
  mov rax, [rbp-376]
  mov qword ptr [rbp-400], rax
  call rt_alloc16
  mov qword ptr [rbp-408], rax
  mov rdx, [rbp-408]
  mov qword ptr [rdx], 0
  mov rax, [rbp-408]
  mov qword ptr [rbp-416], rax
  call rt_alloc32
  mov qword ptr [rbp-424], rax
  mov rdx, [rbp-424]
  mov qword ptr [rdx], 1
  mov rax, [rbp-400]
  mov rdx, [rbp-424]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-416]
  mov rdx, [rbp-424]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-424]
  mov qword ptr [rbp-432], rax
  mov rdi, [rbp-392]
  mov rsi, [rbp-432]
  mov rsp, rbp
  pop rbp
  jmp vuna_Base_x46_Data_x46_List_x46_append
  .L188:
  cmp qword ptr [rbp-40], 2
  jne .L190
  .L188x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-440], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-448], rax
  mov rax, [rbp-440]
  mov qword ptr [rbp-456], rax
  call rt_alloc16
  mov qword ptr [rbp-464], rax
  mov rdx, [rbp-464]
  mov qword ptr [rdx], 0
  mov rax, [rbp-464]
  mov qword ptr [rbp-472], rax
  call rt_alloc32
  mov qword ptr [rbp-480], rax
  mov rdx, [rbp-480]
  mov qword ptr [rdx], 1
  mov rax, [rbp-456]
  mov rdx, [rbp-480]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-472]
  mov rdx, [rbp-480]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-480]
  mov qword ptr [rbp-488], rax
  mov rdi, [rbp-448]
  mov rsi, [rbp-488]
  mov rsp, rbp
  pop rbp
  jmp vuna_Base_x46_Data_x46_List_x46_append
  .L190:
  call rt_trap_impossible
  .L191:
  .L189:
  .L187:
  .L185:
  .L183:
  .L181:
  .L179:
  .L177:
  .L175:
  .L173:
  .L171:
  .L169:
  .L167:
  .L165:
  .L163:
  .L161:
  .L159:
  .L157:
  mov rsp, rbp
  pop rbp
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
  .L192:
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
  mov qword ptr [rbp-16], rdi
  mov rax, rsi
  mov qword ptr [rbp-32], rdx
  .L193:
  mov rax, [rbp-32]
  mov qword ptr [rbp-40], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-48], rax
  cmp qword ptr [rbp-48], 1
  jne .L194
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov qword ptr [rbp-56], rax
  xor rax, rax
  mov r11, [rbp-16]
  mov r10, [rbp-56]
  cmp r11, r10
  sete al
  jmp .L195
  .L194:
  mov rax, 0
  .L195:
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
  .L196:
  mov rax, [rbp-16]
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-32], rax
  cmp qword ptr [rbp-32], 1
  jne .L197
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov qword ptr [rbp-48], rax
  mov rdx, [rbp-48]
  mov rax, [rdx]
  mov qword ptr [rbp-56], rax
  mov rdx, [rbp-48]
  mov rax, [rdx+8]
  mov rax, [rbp-56]
  jmp .L198
  .L197:
  cmp qword ptr [rbp-32], 0
  jne .L199
  .L197x:
  call rt_alloc16
  mov qword ptr [rbp-72], rax
  mov rdx, [rbp-72]
  mov qword ptr [rdx], 0
  mov rax, [rbp-72]
  jmp .L200
  .L199:
  call rt_trap_impossible
  .L200:
  .L198:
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
  .L201:
  mov rax, [rbp-16]
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-32], rax
  cmp qword ptr [rbp-32], 1
  jne .L202
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov qword ptr [rbp-48], rax
  mov rdx, [rbp-48]
  mov rax, [rdx]
  mov rdx, [rbp-48]
  mov rax, [rdx+8]
  mov qword ptr [rbp-72], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-80], rax
  mov rdx, [rbp-80]
  mov qword ptr [rdx], 1
  mov rax, [rbp-72]
  mov rdx, [rbp-80]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-80]
  jmp .L203
  .L202:
  cmp qword ptr [rbp-32], 0
  jne .L204
  .L202x:
  call rt_alloc16
  mov qword ptr [rbp-88], rax
  mov rdx, [rbp-88]
  mov qword ptr [rdx], 0
  mov rax, [rbp-88]
  jmp .L205
  .L204:
  call rt_trap_impossible
  .L205:
  .L203:
  mov qword ptr [rbp-96], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-104], rax
  cmp qword ptr [rbp-104], 0
  jne .L206
  call rt_alloc16
  mov qword ptr [rbp-112], rax
  mov rdx, [rbp-112]
  mov qword ptr [rdx], 0
  mov rax, [rbp-112]
  jmp .L207
  .L206:
  cmp qword ptr [rbp-104], 1
  jne .L208
  .L206x:
  mov rdx, [rbp-96]
  mov rax, [rdx+8]
  mov qword ptr [rbp-128], rax
  mov rdx, [rbp-128]
  mov rax, [rdx]
  mov qword ptr [rbp-136], rax
  mov rdx, [rbp-128]
  mov rax, [rdx+8]
  mov rax, [rbp-136]
  jmp .L209
  .L208:
  call rt_trap_impossible
  .L209:
  .L207:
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
  .L210:
  mov rax, [rbp-16]
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-32], rax
  cmp qword ptr [rbp-32], 1
  jne .L211
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov qword ptr [rbp-48], rax
  mov rdx, [rbp-48]
  mov rax, [rdx]
  mov rdx, [rbp-48]
  mov rax, [rdx+8]
  mov qword ptr [rbp-72], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-80], rax
  mov rdx, [rbp-80]
  mov qword ptr [rdx], 1
  mov rax, [rbp-72]
  mov rdx, [rbp-80]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-80]
  jmp .L212
  .L211:
  cmp qword ptr [rbp-32], 0
  jne .L213
  .L211x:
  call rt_alloc16
  mov qword ptr [rbp-88], rax
  mov rdx, [rbp-88]
  mov qword ptr [rdx], 0
  mov rax, [rbp-88]
  jmp .L214
  .L213:
  call rt_trap_impossible
  .L214:
  .L212:
  mov qword ptr [rbp-96], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-104], rax
  cmp qword ptr [rbp-104], 0
  jne .L215
  call rt_alloc16
  mov qword ptr [rbp-112], rax
  mov rdx, [rbp-112]
  mov qword ptr [rdx], 0
  mov rax, [rbp-112]
  jmp .L216
  .L215:
  cmp qword ptr [rbp-104], 1
  jne .L217
  .L215x:
  mov rdx, [rbp-96]
  mov rax, [rdx+8]
  mov qword ptr [rbp-128], rax
  mov rdx, [rbp-128]
  mov rax, [rdx]
  mov rdx, [rbp-128]
  mov rax, [rdx+8]
  jmp .L218
  .L217:
  call rt_trap_impossible
  .L218:
  .L216:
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
  .L219:
  mov rdx, [rbp-16]
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 0
  jne .L220
  mov rdx, [rbp-24]
  mov rax, [rdx]
  mov qword ptr [rbp-56], rax
  cmp qword ptr [rbp-56], 0
  jne .L222
  call rt_alloc16
  mov qword ptr [rbp-64], rax
  mov rdx, [rbp-64]
  mov qword ptr [rdx], 0
  mov rax, [rbp-64]
  jmp .L223
  .L222:
  call rt_alloc16
  mov qword ptr [rbp-72], rax
  mov rdx, [rbp-72]
  mov qword ptr [rdx], 0
  mov rax, [rbp-72]
  mov qword ptr [rbp-80], rax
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
  mov rax, [rbp-104]
  mov qword ptr [rbp-112], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-120], rax
  mov rax, [rbp-80]
  mov rdx, [rbp-120]
  mov qword ptr [rdx], rax
  mov rax, [rbp-112]
  mov rdx, [rbp-120]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-120]
  mov qword ptr [rbp-128], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-136], rax
  mov rdx, [rbp-136]
  mov qword ptr [rdx], 1
  mov rax, [rbp-128]
  mov rdx, [rbp-136]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-136]
  .L223:
  jmp .L221
  .L220:
  call rt_alloc16
  mov qword ptr [rbp-144], rax
  mov rdx, [rbp-144]
  mov qword ptr [rdx], 0
  mov rax, [rbp-144]
  mov qword ptr [rbp-152], rax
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
  mov rax, [rbp-176]
  mov qword ptr [rbp-184], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-192], rax
  mov rax, [rbp-152]
  mov rdx, [rbp-192]
  mov qword ptr [rdx], rax
  mov rax, [rbp-184]
  mov rdx, [rbp-192]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-192]
  mov qword ptr [rbp-200], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-208], rax
  mov rdx, [rbp-208]
  mov qword ptr [rdx], 1
  mov rax, [rbp-200]
  mov rdx, [rbp-208]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-208]
  .L221:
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
  .L224:
  mov rax, [rbp-16]
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-32], rax
  cmp qword ptr [rbp-32], 1
  jne .L225
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov qword ptr [rbp-48], rax
  mov rdx, [rbp-48]
  mov rax, [rdx]
  mov rdx, [rbp-48]
  mov rax, [rdx+8]
  mov qword ptr [rbp-72], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-80], rax
  mov rdx, [rbp-80]
  mov qword ptr [rdx], 1
  mov rax, [rbp-72]
  mov rdx, [rbp-80]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-80]
  jmp .L226
  .L225:
  cmp qword ptr [rbp-32], 0
  jne .L227
  .L225x:
  call rt_alloc16
  mov qword ptr [rbp-88], rax
  mov rdx, [rbp-88]
  mov qword ptr [rdx], 0
  mov rax, [rbp-88]
  jmp .L228
  .L227:
  call rt_trap_impossible
  .L228:
  .L226:
  mov qword ptr [rbp-96], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-104], rax
  cmp qword ptr [rbp-104], 0
  jne .L229
  call rt_alloc16
  mov qword ptr [rbp-112], rax
  mov rdx, [rbp-112]
  mov qword ptr [rdx], 0
  mov rax, [rbp-112]
  mov qword ptr [rbp-120], rax
  call rt_alloc16
  mov qword ptr [rbp-128], rax
  mov rdx, [rbp-128]
  mov qword ptr [rdx], 0
  mov rax, [rbp-128]
  mov qword ptr [rbp-136], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-144], rax
  mov rax, [rbp-120]
  mov rdx, [rbp-144]
  mov qword ptr [rdx], rax
  mov rax, [rbp-136]
  mov rdx, [rbp-144]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-144]
  jmp .L230
  .L229:
  cmp qword ptr [rbp-104], 1
  jne .L231
  .L229x:
  mov rdx, [rbp-96]
  mov rax, [rdx+8]
  jmp .L232
  .L231:
  call rt_trap_impossible
  .L232:
  .L230:
  mov qword ptr [rbp-160], rax
  call rt_alloc16
  mov qword ptr [rbp-168], rax
  mov rdx, [rbp-168]
  mov qword ptr [rdx], 1
  mov rax, [rbp-168]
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
  mov rdx, [rbp-192]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-192]
  mov qword ptr [rbp-200], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-208], rax
  mov rdx, [rbp-208]
  mov qword ptr [rdx], 1
  mov rax, [rbp-200]
  mov rdx, [rbp-208]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-208]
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
  .L233:
  test r12, r12
  jg .L234
  .L233x:
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  jmp .L235
  .L234:
  mov rax, [rbp-40]
  mov qword ptr [rbp-48], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-56], rax
  cmp qword ptr [rbp-56], 1
  jne .L236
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
  jne .L238
  mov rsi, [rbp-80]
  mov rdx, [rbp-88]
  mov rdi, [rbp-72]
  mov r11, [rdi]
  call r11
  jmp .L239
  .L238:
  mov rax, [rbp-88]
  push rax
  mov rax, [rbp-80]
  push rax
  mov rdx, rsp
  mov rsi, 2
  mov rdi, [rbp-72]
  call rt_apply
  add rsp, 16
  .L239:
  mov qword ptr [rbp-96], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-104], rax
  cmp qword ptr [rbp-104], 0
  jne .L240
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  jmp .L241
  .L240:
  cmp qword ptr [rbp-104], 1
  jne .L242
  .L240x:
  mov rdx, [rbp-96]
  mov qword ptr [rbp-96], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-112], rax
  sub r12, 1
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], rax
  mov rax, [rbp-112]
  mov qword ptr [rbp-40], rax
  jmp .L233
  .L242:
  call rt_trap_impossible
  .L243:
  .L241:
  jmp .L237
  .L236:
  cmp qword ptr [rbp-56], 4
  jne .L244
  .L236x:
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
  mov rcx, [rbp-208]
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
  mov rcx, [rbp-248]
  mov qword ptr [rbp-248], 0
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_substMetasFuel
  mov qword ptr [rbp-256], rax
  mov rdi, 48
  call rt_alloc_fast
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-264], rax
  mov rdx, [rbp-264]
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
  mov rax, [rbp-264]
  mov qword ptr [rbp-264], 0
  jmp .L245
  .L244:
  cmp qword ptr [rbp-56], 5
  jne .L246
  .L244x:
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
  mov rcx, [rbp-352]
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
  mov rcx, [rbp-400]
  mov qword ptr [rbp-400], 0
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_substMetasFuel
  mov qword ptr [rbp-408], rax
  mov rdi, 48
  call rt_alloc_fast
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-416], rax
  mov rdx, [rbp-416]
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
  mov rax, [rbp-416]
  mov qword ptr [rbp-416], 0
  jmp .L247
  .L246:
  cmp qword ptr [rbp-56], 6
  jne .L248
  .L246x:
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
  mov rcx, [rbp-472]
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
  mov rcx, [rbp-512]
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
  mov rdx, [rbp-536]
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
  mov rax, [rbp-536]
  mov qword ptr [rbp-536], 0
  jmp .L249
  .L248:
  cmp qword ptr [rbp-56], 7
  jne .L250
  .L248x:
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
  mov rcx, [rbp-592]
  mov qword ptr [rbp-592], 0
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_substMetasArgs
  mov qword ptr [rbp-600], rax
  call rt_alloc32
  mov qword ptr [rbp-608], rax
  mov rdx, [rbp-608]
  mov qword ptr [rdx], 7
  mov rax, [rbp-560]
  mov qword ptr [rbp-560], 0
  mov rdx, [rbp-608]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-600]
  mov qword ptr [rbp-600], 0
  mov rdx, [rbp-608]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-608]
  mov qword ptr [rbp-608], 0
  jmp .L251
  .L250:
  cmp qword ptr [rbp-56], 8
  jne .L252
  .L250x:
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
  mov rcx, [rbp-664]
  mov qword ptr [rbp-664], 0
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_substMetasArgs
  mov qword ptr [rbp-672], rax
  call rt_alloc32
  mov qword ptr [rbp-680], rax
  mov rdx, [rbp-680]
  mov qword ptr [rdx], 8
  mov rax, [rbp-632]
  mov qword ptr [rbp-632], 0
  mov rdx, [rbp-680]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-672]
  mov qword ptr [rbp-672], 0
  mov rdx, [rbp-680]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-680]
  mov qword ptr [rbp-680], 0
  jmp .L253
  .L252:
  cmp qword ptr [rbp-56], 17
  jne .L254
  .L252x:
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
  mov rcx, [rbp-736]
  mov qword ptr [rbp-736], 0
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_substMetasArgs
  mov qword ptr [rbp-744], rax
  call rt_alloc32
  mov qword ptr [rbp-752], rax
  mov rdx, [rbp-752]
  mov qword ptr [rdx], 17
  mov rax, [rbp-704]
  mov qword ptr [rbp-704], 0
  mov rdx, [rbp-752]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-744]
  mov qword ptr [rbp-744], 0
  mov rdx, [rbp-752]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-752]
  mov qword ptr [rbp-752], 0
  jmp .L255
  .L254:
  cmp qword ptr [rbp-56], 10
  jne .L256
  .L254x:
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
  mov rcx, [rbp-824]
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
  mov rdx, [rbp-872]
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
  mov rax, [rbp-872]
  mov qword ptr [rbp-872], 0
  jmp .L257
  .L256:
  cmp qword ptr [rbp-56], 11
  jne .L258
  .L256x:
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
  mov rcx, [rbp-944]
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
  mov rdi, [rbp-1008]
  mov qword ptr [rbp-1008], 0
  call rt_nat_from_int
  mov qword ptr [rbp-1016], rax
  mov rdi, [rbp-1016]
  call rt_nat_to_int
  mov qword ptr [rbp-1024], rax
  mov rdi, [rbp-1000]
  mov rsi, [rbp-1024]
  call rt_add
  mov qword ptr [rbp-1032], rax
  mov rax, [rbp-912]
  mov qword ptr [rbp-912], 0
  mov qword ptr [rbp-1040], rax
  mov rdi, [rbp-984]
  mov rsi, [rbp-992]
  mov qword ptr [rbp-992], 0
  mov rdx, [rbp-1032]
  mov rcx, [rbp-1040]
  mov qword ptr [rbp-1040], 0
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_substMetasFuel
  mov qword ptr [rbp-1048], rax
  mov rdi, 48
  call rt_alloc_fast
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-1056], rax
  mov rdx, [rbp-1056]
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
  mov rax, [rbp-1056]
  mov qword ptr [rbp-1056], 0
  jmp .L259
  .L258:
  cmp qword ptr [rbp-56], 9
  jne .L260
  .L258x:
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
  mov rcx, [rbp-1104]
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
  jne .L262
  mov rsi, [rbp-1128]
  mov rdx, [rbp-1136]
  mov qword ptr [rbp-1136], 0
  mov rcx, [rbp-1144]
  mov rdi, [rbp-1120]
  mov qword ptr [rbp-1120], 0
  mov r11, [rdi]
  call r11
  jmp .L263
  .L262:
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
  .L263:
  mov qword ptr [rbp-1152], rax
  mov rax, [rbp-1072]
  mov qword ptr [rbp-1072], 0
  mov qword ptr [rbp-1160], rax
  mov rdi, [rbp-1152]
  mov qword ptr [rbp-1152], 0
  mov rsi, [rbp-1160]
  mov qword ptr [rbp-1160], 0
  call vuna_Base_x46_Data_x46_List_x46_map
  mov qword ptr [rbp-1168], rax
  call rt_alloc32
  mov qword ptr [rbp-1176], rax
  mov rdx, [rbp-1176]
  mov qword ptr [rdx], 9
  mov rax, [rbp-1112]
  mov qword ptr [rbp-1112], 0
  mov rdx, [rbp-1176]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1168]
  mov qword ptr [rbp-1168], 0
  mov rdx, [rbp-1176]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-1176]
  mov qword ptr [rbp-1176], 0
  jmp .L261
  .L260:
  cmp qword ptr [rbp-56], 15
  jne .L264
  .L260x:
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
  mov rcx, [rbp-1232]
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
  mov rcx, [rbp-1272]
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
  mov rcx, [rbp-1312]
  mov qword ptr [rbp-1312], 0
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_substMetasFuel
  mov qword ptr [rbp-1320], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-1328], rax
  mov rdx, [rbp-1328]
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
  mov rax, [rbp-1328]
  mov qword ptr [rbp-1328], 0
  jmp .L265
  .L264:
  cmp qword ptr [rbp-56], 12
  jne .L266
  .L264x:
  mov rdx, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rax, [rdx+8]
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  jmp .L267
  .L266:
  cmp qword ptr [rbp-56], 13
  jne .L268
  .L266x:
  mov rdx, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rax, [rdx+8]
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  jmp .L269
  .L268:
  cmp qword ptr [rbp-56], 14
  jne .L270
  .L268x:
  mov rdx, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rax, [rdx+8]
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  jmp .L271
  .L270:
  cmp qword ptr [rbp-56], 16
  jne .L272
  .L270x:
  mov rdx, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rax, [rdx+8]
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  jmp .L273
  .L272:
  cmp qword ptr [rbp-56], 0
  jne .L274
  .L272x:
  mov rdx, [rbp-48]
  mov rax, [rdx+8]
  mov rdx, [rbp-48]
  mov rax, [rdx+16]
  mov rdx, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rax, [rdx+24]
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  jmp .L275
  .L274:
  cmp qword ptr [rbp-56], 2
  jne .L276
  .L274x:
  mov rdx, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rax, [rdx+8]
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  jmp .L277
  .L276:
  cmp qword ptr [rbp-56], 3
  jne .L278
  .L276x:
  mov rdx, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rax, [rdx+8]
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  jmp .L279
  .L278:
  call rt_trap_impossible
  .L279:
  .L277:
  .L275:
  .L273:
  .L271:
  .L269:
  .L267:
  .L265:
  .L261:
  .L259:
  .L257:
  .L255:
  .L253:
  .L251:
  .L249:
  .L247:
  .L245:
  .L237:
  .L235:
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
  .L280:
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-48], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-56], rax
  cmp qword ptr [rbp-56], 1
  jne .L281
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
  mov rdx, [rbp-80]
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
  mov rax, [rbp-120]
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
  mov rdx, [rbp-144]
  mov qword ptr [rdx], 1
  mov rax, [rbp-128]
  mov qword ptr [rbp-128], 0
  mov rdx, [rbp-144]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-136]
  mov qword ptr [rbp-136], 0
  mov rdx, [rbp-144]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-144]
  mov qword ptr [rbp-144], 0
  jmp .L282
  .L281:
  cmp qword ptr [rbp-56], 0
  jne .L283
  .L281x:
  call rt_alloc16
  mov qword ptr [rbp-152], rax
  mov rdx, [rbp-152]
  mov qword ptr [rdx], 0
  mov rax, [rbp-152]
  mov qword ptr [rbp-152], 0
  jmp .L284
  .L283:
  call rt_trap_impossible
  .L284:
  .L282:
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
  .L285:
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-48], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-56], rax
  cmp qword ptr [rbp-56], 1
  jne .L286
  mov rdx, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-64], rax
  mov qword ptr [rbp-72], rax
  mov rdx, [rbp-72]
  mov rax, [rdx]
  mov rdx, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-96], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-104], rax
  mov rdx, [rbp-104]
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
  mov rdx, [rbp-136]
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
  jne .L288
  mov rdx, [rbp-160]
  mov qword ptr [rbp-160], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-176], rax
  mov rdi, [rbp-16]
  mov rsi, [rbp-24]
  mov rdx, [rbp-32]
  mov rcx, [rbp-176]
  mov qword ptr [rbp-176], 0
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_substMetasFuel
  mov qword ptr [rbp-184], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-192], rax
  mov rdx, [rbp-192]
  mov qword ptr [rdx], 1
  mov rax, [rbp-184]
  mov qword ptr [rbp-184], 0
  mov rdx, [rbp-192]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-192]
  mov qword ptr [rbp-192], 0
  jmp .L289
  .L288:
  cmp qword ptr [rbp-168], 0
  jne .L290
  .L288x:
  call rt_alloc16
  mov qword ptr [rbp-200], rax
  mov rdx, [rbp-200]
  mov qword ptr [rdx], 0
  mov rax, [rbp-200]
  mov qword ptr [rbp-200], 0
  jmp .L291
  .L290:
  call rt_trap_impossible
  .L291:
  .L289:
  mov qword ptr [rbp-208], rax
  mov rax, [rbp-96]
  mov qword ptr [rbp-96], 0
  mov qword ptr [rbp-216], rax
  mov rdx, [rbp-216]
  mov rax, [rdx]
  mov rdx, [rbp-216]
  mov qword ptr [rbp-216], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-240], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-248], rax
  cmp qword ptr [rbp-248], 1
  jne .L292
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
  mov rcx, [rbp-288]
  mov qword ptr [rbp-288], 0
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_substMetasFuel
  mov qword ptr [rbp-296], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-304], rax
  mov rdx, [rbp-304]
  mov qword ptr [rdx], 1
  mov rax, [rbp-296]
  mov qword ptr [rbp-296], 0
  mov rdx, [rbp-304]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-304]
  mov qword ptr [rbp-304], 0
  jmp .L293
  .L292:
  cmp qword ptr [rbp-248], 0
  jne .L294
  .L292x:
  call rt_alloc16
  mov qword ptr [rbp-312], rax
  mov rdx, [rbp-312]
  mov qword ptr [rdx], 0
  mov rax, [rbp-312]
  mov qword ptr [rbp-312], 0
  jmp .L295
  .L294:
  call rt_trap_impossible
  .L295:
  .L293:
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
  mov rax, [rbp-328]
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
  mov rax, [rbp-344]
  mov qword ptr [rbp-344], 0
  mov qword ptr [rbp-352], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-360], rax
  mov rdx, [rbp-360]
  mov qword ptr [rdx], 1
  mov rax, [rbp-352]
  mov qword ptr [rbp-352], 0
  mov rdx, [rbp-360]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-360]
  mov qword ptr [rbp-360], 0
  jmp .L287
  .L286:
  cmp qword ptr [rbp-56], 0
  jne .L296
  .L286x:
  call rt_alloc16
  mov qword ptr [rbp-368], rax
  mov rdx, [rbp-368]
  mov qword ptr [rdx], 0
  mov rax, [rbp-368]
  mov qword ptr [rbp-368], 0
  jmp .L297
  .L296:
  call rt_trap_impossible
  .L297:
  .L287:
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
  .L298:
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-48], rax
  mov rdx, [rbp-48]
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
  mov rdi, [rbp-120]
  mov qword ptr [rbp-120], 0
  call rt_nat_from_int
  mov qword ptr [rbp-128], rax
  mov rdi, [rbp-128]
  call rt_nat_to_int
  mov qword ptr [rbp-136], rax
  mov rdi, [rbp-112]
  mov rsi, [rbp-136]
  call rt_add
  mov qword ptr [rbp-144], rax
  mov rax, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov qword ptr [rbp-152], rax
  mov rdi, [rbp-96]
  mov rsi, [rbp-104]
  mov qword ptr [rbp-104], 0
  mov rdx, [rbp-144]
  mov rcx, [rbp-152]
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
  mov rax, [rbp-168]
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
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L299:
  mov rax, [rbp-24]
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 0
  jne .L300
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov rdx, [rbp-32]
  mov rax, [rdx+16]
  mov qword ptr [rbp-56], rax
  mov rdx, [rbp-32]
  mov rax, [rdx+24]
  xor rax, rax
  mov r11, [rbp-56]
  mov r10, [rbp-16]
  cmp r11, r10
  setge al
  jmp .L301
  .L300:
  mov rax, 0
  .L301:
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
  .L302:
  mov rax, [rbp-24]
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 0
  jne .L303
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
  jmp .L304
  .L303:
  mov rax, 0
  .L304:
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
  .L305:
  mov rax, [rbp-16]
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-32], rax
  cmp qword ptr [rbp-32], 0
  jne .L306
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov rax, 1
  jmp .L307
  .L306:
  mov rax, 0
  .L307:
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
  .L308:
  mov rax, [rbp-16]
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-32], rax
  cmp qword ptr [rbp-32], 0
  jne .L309
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov qword ptr [rbp-48], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-56], rax
  mov rdx, [rbp-56]
  mov qword ptr [rdx], 1
  mov rax, [rbp-48]
  mov rdx, [rbp-56]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-56]
  jmp .L310
  .L309:
  call rt_alloc16
  mov qword ptr [rbp-64], rax
  mov rdx, [rbp-64]
  mov qword ptr [rdx], 0
  mov rax, [rbp-64]
  .L310:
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
  .L311:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-32], rax
  cmp qword ptr [rbp-32], 1
  jne .L312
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
  mov rdx, [rbp-56]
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
  jmp .L313
  .L312:
  cmp qword ptr [rbp-32], 0
  jne .L314
  .L312x:
  lea rax, [rip + .Llit_1]
  jmp .L315
  .L314:
  call rt_trap_impossible
  .L315:
  .L313:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_showCoreChars
vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_showCoreChars:
  push rbp
  mov rbp, rsp
  sub rsp, 192
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-192], 0
  mov qword ptr [rbp-16], rdi
  .L316:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-32], rax
  cmp qword ptr [rbp-32], 1
  jne .L317
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov qword ptr [rbp-40], rax
  mov rdx, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-48], rax
  mov rax, [rbp-40]
  cmp rax, 34
  jne .L319
  lea rax, [rip + .Llit_2]
  mov qword ptr [rbp-56], rax
  mov rdi, [rbp-48]
  mov qword ptr [rbp-48], 0
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_showCoreChars
  mov qword ptr [rbp-64], rax
  mov rdi, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov rsi, [rbp-64]
  mov rsp, rbp
  pop rbp
  jmp rt_str_concat
  .L319:
  mov rax, [rbp-40]
  cmp rax, 92
  jne .L321
  lea rax, [rip + .Llit_3]
  mov qword ptr [rbp-72], rax
  mov rdi, [rbp-48]
  mov qword ptr [rbp-48], 0
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_showCoreChars
  mov qword ptr [rbp-80], rax
  mov rdi, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov rsi, [rbp-80]
  mov rsp, rbp
  pop rbp
  jmp rt_str_concat
  .L321:
  mov rax, [rbp-40]
  cmp rax, 10
  jne .L323
  lea rax, [rip + .Llit_4]
  mov qword ptr [rbp-88], rax
  mov rdi, [rbp-48]
  mov qword ptr [rbp-48], 0
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_showCoreChars
  mov qword ptr [rbp-96], rax
  mov rdi, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov rsi, [rbp-96]
  mov rsp, rbp
  pop rbp
  jmp rt_str_concat
  .L323:
  mov rax, [rbp-40]
  cmp rax, 9
  jne .L325
  lea rax, [rip + .Llit_5]
  mov qword ptr [rbp-104], rax
  mov rdi, [rbp-48]
  mov qword ptr [rbp-48], 0
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_showCoreChars
  mov qword ptr [rbp-112], rax
  mov rdi, [rbp-104]
  mov qword ptr [rbp-104], 0
  mov rsi, [rbp-112]
  mov rsp, rbp
  pop rbp
  jmp rt_str_concat
  .L325:
  mov rax, [rbp-40]
  cmp rax, 13
  jne .L327
  lea rax, [rip + .Llit_6]
  mov qword ptr [rbp-120], rax
  mov rdi, [rbp-48]
  mov qword ptr [rbp-48], 0
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_showCoreChars
  mov qword ptr [rbp-128], rax
  mov rdi, [rbp-120]
  mov qword ptr [rbp-120], 0
  mov rsi, [rbp-128]
  mov rsp, rbp
  pop rbp
  jmp rt_str_concat
  .L327:
  mov rax, [rbp-40]
  mov qword ptr [rbp-136], rax
  call rt_alloc16
  mov qword ptr [rbp-144], rax
  mov rdx, [rbp-144]
  mov qword ptr [rdx], 0
  mov rax, [rbp-144]
  mov qword ptr [rbp-144], 0
  mov qword ptr [rbp-152], rax
  call rt_alloc32
  mov qword ptr [rbp-160], rax
  mov rdx, [rbp-160]
  mov qword ptr [rdx], 1
  mov rax, [rbp-136]
  mov rdx, [rbp-160]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-152]
  mov qword ptr [rbp-152], 0
  mov rdx, [rbp-160]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-160]
  mov qword ptr [rbp-160], 0
  mov qword ptr [rbp-168], rax
  mov rdi, [rbp-168]
  mov qword ptr [rbp-168], 0
  call rt_strPack
  mov qword ptr [rbp-176], rax
  mov rdi, [rbp-48]
  mov qword ptr [rbp-48], 0
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_showCoreChars
  mov qword ptr [rbp-184], rax
  mov rdi, [rbp-176]
  mov qword ptr [rbp-176], 0
  mov rsi, [rbp-184]
  mov rsp, rbp
  pop rbp
  jmp rt_str_concat
  .L317:
  cmp qword ptr [rbp-32], 0
  jne .L329
  .L317x:
  lea rax, [rip + .Llit_1]
  jmp .L330
  .L329:
  call rt_trap_impossible
  .L330:
  .L318:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_showCoreString
vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_showCoreString:
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L331:
  lea rax, [rip + .Llit_7]
  mov qword ptr [rbp-24], rax
  mov rdi, [rbp-16]
  call rt_strUnpack
  mov qword ptr [rbp-32], rax
  mov rdi, [rbp-32]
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
  .L332:
  mov rax, [rbp-16]
  mov qword ptr [rbp-24], rax
  mov rdx, [rbp-24]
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
  .L333:
  mov rax, [rbp-16]
  mov qword ptr [rbp-24], rax
  mov rdx, [rbp-24]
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
  .L334:
  mov rax, [rbp-16]
  mov qword ptr [rbp-24], rax
  mov rdx, [rbp-24]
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
  .L335:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-32], rax
  cmp qword ptr [rbp-32], 1
  jne .L336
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
  mov rdx, [rbp-56]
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
  mov rdx, [rbp-104]
  mov qword ptr [rdx], 1
  mov rax, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov rdx, [rbp-104]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-96]
  mov qword ptr [rbp-96], 0
  mov rdx, [rbp-104]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-104]
  mov qword ptr [rbp-104], 0
  jmp .L337
  .L336:
  cmp qword ptr [rbp-32], 0
  jne .L338
  .L336x:
  call rt_alloc16
  mov qword ptr [rbp-112], rax
  mov rdx, [rbp-112]
  mov qword ptr [rdx], 0
  mov rax, [rbp-112]
  mov qword ptr [rbp-112], 0
  jmp .L339
  .L338:
  call rt_trap_impossible
  .L339:
  .L337:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_termAllChildren
vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_termAllChildren:
  push rbp
  mov rbp, rsp
  sub rsp, 800
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L340:
  mov rax, [rbp-16]
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-32], rax
  cmp qword ptr [rbp-32], 15
  jne .L341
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
  mov rdx, [rbp-88]
  mov qword ptr [rdx], 0
  mov rax, [rbp-88]
  mov qword ptr [rbp-96], rax
  call rt_alloc32
  mov qword ptr [rbp-104], rax
  mov rdx, [rbp-104]
  mov qword ptr [rdx], 1
  mov rax, [rbp-80]
  mov rdx, [rbp-104]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-96]
  mov rdx, [rbp-104]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-104]
  mov qword ptr [rbp-112], rax
  call rt_alloc32
  mov qword ptr [rbp-120], rax
  mov rdx, [rbp-120]
  mov qword ptr [rdx], 1
  mov rax, [rbp-72]
  mov rdx, [rbp-120]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-112]
  mov rdx, [rbp-120]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-120]
  mov qword ptr [rbp-128], rax
  call rt_alloc32
  mov qword ptr [rbp-136], rax
  mov rdx, [rbp-136]
  mov qword ptr [rdx], 1
  mov rax, [rbp-64]
  mov rdx, [rbp-136]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-128]
  mov rdx, [rbp-136]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-136]
  jmp .L342
  .L341:
  cmp qword ptr [rbp-32], 11
  jne .L343
  .L341x:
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
  mov rdx, [rbp-200]
  mov qword ptr [rdx], 0
  mov rax, [rbp-200]
  mov qword ptr [rbp-208], rax
  call rt_alloc32
  mov qword ptr [rbp-216], rax
  mov rdx, [rbp-216]
  mov qword ptr [rdx], 1
  mov rax, [rbp-192]
  mov rdx, [rbp-216]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-208]
  mov rdx, [rbp-216]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-216]
  mov qword ptr [rbp-224], rax
  call rt_alloc32
  mov qword ptr [rbp-232], rax
  mov rdx, [rbp-232]
  mov qword ptr [rdx], 1
  mov rax, [rbp-184]
  mov rdx, [rbp-232]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-224]
  mov rdx, [rbp-232]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-232]
  jmp .L344
  .L343:
  cmp qword ptr [rbp-32], 10
  jne .L345
  .L343x:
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
  mov rdx, [rbp-288]
  mov qword ptr [rdx], 0
  mov rax, [rbp-288]
  mov qword ptr [rbp-296], rax
  call rt_alloc32
  mov qword ptr [rbp-304], rax
  mov rdx, [rbp-304]
  mov qword ptr [rdx], 1
  mov rax, [rbp-280]
  mov rdx, [rbp-304]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-296]
  mov rdx, [rbp-304]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-304]
  jmp .L346
  .L345:
  cmp qword ptr [rbp-32], 9
  jne .L347
  .L345x:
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
  mov rdx, [rbp-344]
  mov qword ptr [rdx], 1
  mov rax, [rbp-328]
  mov rdx, [rbp-344]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-336]
  mov rdx, [rbp-344]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-344]
  jmp .L348
  .L347:
  cmp qword ptr [rbp-32], 17
  jne .L349
  .L347x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov rdx, [rbp-24]
  mov rax, [rdx+16]
  mov qword ptr [rbp-360], rax
  mov rdi, [rbp-360]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_termSizeArgTerms
  .L349:
  cmp qword ptr [rbp-32], 8
  jne .L351
  .L349x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov rdx, [rbp-24]
  mov rax, [rdx+16]
  mov qword ptr [rbp-376], rax
  mov rdi, [rbp-376]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_termSizeArgTerms
  .L351:
  cmp qword ptr [rbp-32], 7
  jne .L353
  .L351x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov rdx, [rbp-24]
  mov rax, [rdx+16]
  mov qword ptr [rbp-392], rax
  mov rdi, [rbp-392]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_termSizeArgTerms
  .L353:
  cmp qword ptr [rbp-32], 6
  jne .L355
  .L353x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov qword ptr [rbp-400], rax
  mov rdx, [rbp-24]
  mov rax, [rdx+16]
  mov qword ptr [rbp-408], rax
  mov rdx, [rbp-24]
  mov rax, [rdx+24]
  mov rax, [rbp-400]
  mov qword ptr [rbp-424], rax
  mov rax, [rbp-408]
  mov qword ptr [rbp-432], rax
  call rt_alloc16
  mov qword ptr [rbp-440], rax
  mov rdx, [rbp-440]
  mov qword ptr [rdx], 0
  mov rax, [rbp-440]
  mov qword ptr [rbp-448], rax
  call rt_alloc32
  mov qword ptr [rbp-456], rax
  mov rdx, [rbp-456]
  mov qword ptr [rdx], 1
  mov rax, [rbp-432]
  mov rdx, [rbp-456]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-448]
  mov rdx, [rbp-456]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-456]
  mov qword ptr [rbp-464], rax
  call rt_alloc32
  mov qword ptr [rbp-472], rax
  mov rdx, [rbp-472]
  mov qword ptr [rdx], 1
  mov rax, [rbp-424]
  mov rdx, [rbp-472]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-464]
  mov rdx, [rbp-472]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-472]
  jmp .L356
  .L355:
  cmp qword ptr [rbp-32], 5
  jne .L357
  .L355x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov rdx, [rbp-24]
  mov rax, [rdx+16]
  mov rdx, [rbp-24]
  mov rax, [rdx+24]
  mov qword ptr [rbp-496], rax
  mov rdx, [rbp-24]
  mov rax, [rdx+32]
  mov rdx, [rbp-24]
  mov rax, [rdx+40]
  mov qword ptr [rbp-512], rax
  mov rdi, [rbp-496]
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_termSizeSlotTerms
  mov qword ptr [rbp-520], rax
  mov rax, [rbp-512]
  mov qword ptr [rbp-528], rax
  call rt_alloc16
  mov qword ptr [rbp-536], rax
  mov rdx, [rbp-536]
  mov qword ptr [rdx], 0
  mov rax, [rbp-536]
  mov qword ptr [rbp-544], rax
  call rt_alloc32
  mov qword ptr [rbp-552], rax
  mov rdx, [rbp-552]
  mov qword ptr [rdx], 1
  mov rax, [rbp-528]
  mov rdx, [rbp-552]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-544]
  mov rdx, [rbp-552]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-552]
  mov qword ptr [rbp-560], rax
  mov rdi, [rbp-520]
  mov rsi, [rbp-560]
  mov rsp, rbp
  pop rbp
  jmp vuna_Base_x46_Data_x46_List_x46_append
  .L357:
  cmp qword ptr [rbp-32], 4
  jne .L359
  .L357x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov rdx, [rbp-24]
  mov rax, [rdx+16]
  mov rdx, [rbp-24]
  mov rax, [rdx+24]
  mov rdx, [rbp-24]
  mov rax, [rdx+32]
  mov qword ptr [rbp-592], rax
  mov rdx, [rbp-24]
  mov rax, [rdx+40]
  mov qword ptr [rbp-600], rax
  mov rax, [rbp-592]
  mov qword ptr [rbp-608], rax
  mov rax, [rbp-600]
  mov qword ptr [rbp-616], rax
  call rt_alloc16
  mov qword ptr [rbp-624], rax
  mov rdx, [rbp-624]
  mov qword ptr [rdx], 0
  mov rax, [rbp-624]
  mov qword ptr [rbp-632], rax
  call rt_alloc32
  mov qword ptr [rbp-640], rax
  mov rdx, [rbp-640]
  mov qword ptr [rdx], 1
  mov rax, [rbp-616]
  mov rdx, [rbp-640]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-632]
  mov rdx, [rbp-640]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-640]
  mov qword ptr [rbp-648], rax
  call rt_alloc32
  mov qword ptr [rbp-656], rax
  mov rdx, [rbp-656]
  mov qword ptr [rdx], 1
  mov rax, [rbp-608]
  mov rdx, [rbp-656]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-648]
  mov rdx, [rbp-656]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-656]
  jmp .L360
  .L359:
  cmp qword ptr [rbp-32], 14
  jne .L361
  .L359x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  call rt_alloc16
  mov qword ptr [rbp-672], rax
  mov rdx, [rbp-672]
  mov qword ptr [rdx], 0
  mov rax, [rbp-672]
  jmp .L362
  .L361:
  cmp qword ptr [rbp-32], 16
  jne .L363
  .L361x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  call rt_alloc16
  mov qword ptr [rbp-688], rax
  mov rdx, [rbp-688]
  mov qword ptr [rdx], 0
  mov rax, [rbp-688]
  jmp .L364
  .L363:
  cmp qword ptr [rbp-32], 13
  jne .L365
  .L363x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  call rt_alloc16
  mov qword ptr [rbp-704], rax
  mov rdx, [rbp-704]
  mov qword ptr [rdx], 0
  mov rax, [rbp-704]
  jmp .L366
  .L365:
  cmp qword ptr [rbp-32], 12
  jne .L367
  .L365x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  call rt_alloc16
  mov qword ptr [rbp-720], rax
  mov rdx, [rbp-720]
  mov qword ptr [rdx], 0
  mov rax, [rbp-720]
  jmp .L368
  .L367:
  cmp qword ptr [rbp-32], 3
  jne .L369
  .L367x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  call rt_alloc16
  mov qword ptr [rbp-736], rax
  mov rdx, [rbp-736]
  mov qword ptr [rdx], 0
  mov rax, [rbp-736]
  jmp .L370
  .L369:
  cmp qword ptr [rbp-32], 2
  jne .L371
  .L369x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  call rt_alloc16
  mov qword ptr [rbp-752], rax
  mov rdx, [rbp-752]
  mov qword ptr [rdx], 0
  mov rax, [rbp-752]
  jmp .L372
  .L371:
  cmp qword ptr [rbp-32], 1
  jne .L373
  .L371x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  call rt_alloc16
  mov qword ptr [rbp-768], rax
  mov rdx, [rbp-768]
  mov qword ptr [rdx], 0
  mov rax, [rbp-768]
  jmp .L374
  .L373:
  cmp qword ptr [rbp-32], 0
  jne .L375
  .L373x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov rdx, [rbp-24]
  mov rax, [rdx+16]
  mov rdx, [rbp-24]
  mov rax, [rdx+24]
  call rt_alloc16
  mov qword ptr [rbp-800], rax
  mov rdx, [rbp-800]
  mov qword ptr [rdx], 0
  mov rax, [rbp-800]
  jmp .L376
  .L375:
  call rt_trap_impossible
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
  .L350:
  .L348:
  .L346:
  .L344:
  .L342:
  mov rsp, rbp
  pop rbp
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
  .L377:
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 1
  jne .L378
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-48], rax
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-56], rax
  mov rax, [rbp-16]
  test rax, rax
  jg .L380
  mov rax, 0
  jmp .L381
  .L380:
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
  mov rsi, [rbp-88]
  mov qword ptr [rbp-88], 0
  call vuna_Base_x46_Data_x46_List_x46_append
  mov qword ptr [rbp-96], rax
  mov rdi, [rbp-72]
  mov rsi, [rbp-96]
  mov qword ptr [rbp-96], 0
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_termSizeGo
  mov qword ptr [rbp-104], rax
  mov rdi, [rbp-64]
  mov rsi, [rbp-104]
  mov rsp, rbp
  pop rbp
  jmp rt_add
  .L381:
  jmp .L379
  .L378:
  cmp qword ptr [rbp-40], 0
  jne .L382
  .L378x:
  mov rax, 0
  jmp .L383
  .L382:
  call rt_trap_impossible
  .L383:
  .L379:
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
  .L384:
  mov rax, [rip + rt_caf_Vuna_x46_Compiler_x46_Core_x46_Term_x46_termSizeCap]
  mov qword ptr [rbp-24], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-32], rax
  call rt_alloc16
  mov qword ptr [rbp-40], rax
  mov rdx, [rbp-40]
  mov qword ptr [rdx], 0
  mov rax, [rbp-40]
  mov qword ptr [rbp-48], rax
  call rt_alloc32
  mov qword ptr [rbp-56], rax
  mov rdx, [rbp-56]
  mov qword ptr [rdx], 1
  mov rax, [rbp-32]
  mov rdx, [rbp-56]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-48]
  mov rdx, [rbp-56]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-64], rax
  mov rdi, [rbp-24]
  mov rsi, [rbp-64]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_termSizeGo
.globl vuna_gv_Vuna_x46_Compiler_x46_Core_x46_Term_x46_caseAltBody
vuna_gv_Vuna_x46_Compiler_x46_Core_x46_Term_x46_caseAltBody:
  mov rdi, rsi
  jmp vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_caseAltBody
.globl vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_termValueChildren
vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_termValueChildren:
  push rbp
  mov rbp, rsp
  sub rsp, 800
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L385:
  mov rax, [rbp-16]
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-32], rax
  cmp qword ptr [rbp-32], 15
  jne .L386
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
  mov rdx, [rbp-88]
  mov qword ptr [rdx], 0
  mov rax, [rbp-88]
  mov qword ptr [rbp-96], rax
  call rt_alloc32
  mov qword ptr [rbp-104], rax
  mov rdx, [rbp-104]
  mov qword ptr [rdx], 1
  mov rax, [rbp-80]
  mov rdx, [rbp-104]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-96]
  mov rdx, [rbp-104]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-104]
  mov qword ptr [rbp-112], rax
  call rt_alloc32
  mov qword ptr [rbp-120], rax
  mov rdx, [rbp-120]
  mov qword ptr [rdx], 1
  mov rax, [rbp-72]
  mov rdx, [rbp-120]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-112]
  mov rdx, [rbp-120]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-120]
  mov qword ptr [rbp-128], rax
  call rt_alloc32
  mov qword ptr [rbp-136], rax
  mov rdx, [rbp-136]
  mov qword ptr [rdx], 1
  mov rax, [rbp-64]
  mov rdx, [rbp-136]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-128]
  mov rdx, [rbp-136]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-136]
  jmp .L387
  .L386:
  cmp qword ptr [rbp-32], 11
  jne .L388
  .L386x:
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
  mov rdx, [rbp-200]
  mov qword ptr [rdx], 0
  mov rax, [rbp-200]
  mov qword ptr [rbp-208], rax
  call rt_alloc32
  mov qword ptr [rbp-216], rax
  mov rdx, [rbp-216]
  mov qword ptr [rdx], 1
  mov rax, [rbp-192]
  mov rdx, [rbp-216]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-208]
  mov rdx, [rbp-216]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-216]
  mov qword ptr [rbp-224], rax
  call rt_alloc32
  mov qword ptr [rbp-232], rax
  mov rdx, [rbp-232]
  mov qword ptr [rdx], 1
  mov rax, [rbp-184]
  mov rdx, [rbp-232]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-224]
  mov rdx, [rbp-232]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-232]
  jmp .L389
  .L388:
  cmp qword ptr [rbp-32], 10
  jne .L390
  .L388x:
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
  mov rdx, [rbp-288]
  mov qword ptr [rdx], 0
  mov rax, [rbp-288]
  mov qword ptr [rbp-296], rax
  call rt_alloc32
  mov qword ptr [rbp-304], rax
  mov rdx, [rbp-304]
  mov qword ptr [rdx], 1
  mov rax, [rbp-280]
  mov rdx, [rbp-304]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-296]
  mov rdx, [rbp-304]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-304]
  jmp .L391
  .L390:
  cmp qword ptr [rbp-32], 9
  jne .L392
  .L390x:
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
  mov rsi, [rbp-344]
  call vuna_Base_x46_Data_x46_List_x46_map
  mov qword ptr [rbp-352], rax
  call rt_alloc32
  mov qword ptr [rbp-360], rax
  mov rdx, [rbp-360]
  mov qword ptr [rdx], 1
  mov rax, [rbp-328]
  mov rdx, [rbp-360]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-352]
  mov rdx, [rbp-360]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-360]
  jmp .L393
  .L392:
  cmp qword ptr [rbp-32], 17
  jne .L394
  .L392x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov rdx, [rbp-24]
  mov rax, [rdx+16]
  mov qword ptr [rbp-376], rax
  mov rdi, [rbp-376]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_termValueArgTerms
  .L394:
  cmp qword ptr [rbp-32], 8
  jne .L396
  .L394x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov rdx, [rbp-24]
  mov rax, [rdx+16]
  mov qword ptr [rbp-392], rax
  mov rdi, [rbp-392]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_termValueArgTerms
  .L396:
  cmp qword ptr [rbp-32], 7
  jne .L398
  .L396x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov rdx, [rbp-24]
  mov rax, [rdx+16]
  mov qword ptr [rbp-408], rax
  mov rdi, [rbp-408]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_termValueArgTerms
  .L398:
  cmp qword ptr [rbp-32], 6
  jne .L400
  .L398x:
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
  mov rdx, [rbp-456]
  mov qword ptr [rdx], 0
  mov rax, [rbp-456]
  mov qword ptr [rbp-464], rax
  call rt_alloc32
  mov qword ptr [rbp-472], rax
  mov rdx, [rbp-472]
  mov qword ptr [rdx], 1
  mov rax, [rbp-448]
  mov rdx, [rbp-472]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-464]
  mov rdx, [rbp-472]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-472]
  mov qword ptr [rbp-480], rax
  call rt_alloc32
  mov qword ptr [rbp-488], rax
  mov rdx, [rbp-488]
  mov qword ptr [rdx], 1
  mov rax, [rbp-440]
  mov rdx, [rbp-488]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-480]
  mov rdx, [rbp-488]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-488]
  jmp .L401
  .L400:
  cmp qword ptr [rbp-32], 5
  jne .L402
  .L400x:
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
  mov qword ptr [rbp-536], rax
  call rt_alloc16
  mov qword ptr [rbp-544], rax
  mov rdx, [rbp-544]
  mov qword ptr [rdx], 0
  mov rax, [rbp-544]
  mov qword ptr [rbp-552], rax
  call rt_alloc32
  mov qword ptr [rbp-560], rax
  mov rdx, [rbp-560]
  mov qword ptr [rdx], 1
  mov rax, [rbp-536]
  mov rdx, [rbp-560]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-552]
  mov rdx, [rbp-560]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-560]
  jmp .L403
  .L402:
  cmp qword ptr [rbp-32], 4
  jne .L404
  .L402x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov rdx, [rbp-24]
  mov rax, [rdx+16]
  mov rdx, [rbp-24]
  mov rax, [rdx+24]
  mov rdx, [rbp-24]
  mov rax, [rdx+32]
  mov qword ptr [rbp-592], rax
  mov rdx, [rbp-24]
  mov rax, [rdx+40]
  mov qword ptr [rbp-600], rax
  mov rax, [rbp-592]
  mov qword ptr [rbp-608], rax
  mov rax, [rbp-600]
  mov qword ptr [rbp-616], rax
  call rt_alloc16
  mov qword ptr [rbp-624], rax
  mov rdx, [rbp-624]
  mov qword ptr [rdx], 0
  mov rax, [rbp-624]
  mov qword ptr [rbp-632], rax
  call rt_alloc32
  mov qword ptr [rbp-640], rax
  mov rdx, [rbp-640]
  mov qword ptr [rdx], 1
  mov rax, [rbp-616]
  mov rdx, [rbp-640]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-632]
  mov rdx, [rbp-640]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-640]
  mov qword ptr [rbp-648], rax
  call rt_alloc32
  mov qword ptr [rbp-656], rax
  mov rdx, [rbp-656]
  mov qword ptr [rdx], 1
  mov rax, [rbp-608]
  mov rdx, [rbp-656]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-648]
  mov rdx, [rbp-656]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-656]
  jmp .L405
  .L404:
  cmp qword ptr [rbp-32], 14
  jne .L406
  .L404x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  call rt_alloc16
  mov qword ptr [rbp-672], rax
  mov rdx, [rbp-672]
  mov qword ptr [rdx], 0
  mov rax, [rbp-672]
  jmp .L407
  .L406:
  cmp qword ptr [rbp-32], 16
  jne .L408
  .L406x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  call rt_alloc16
  mov qword ptr [rbp-688], rax
  mov rdx, [rbp-688]
  mov qword ptr [rdx], 0
  mov rax, [rbp-688]
  jmp .L409
  .L408:
  cmp qword ptr [rbp-32], 13
  jne .L410
  .L408x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  call rt_alloc16
  mov qword ptr [rbp-704], rax
  mov rdx, [rbp-704]
  mov qword ptr [rdx], 0
  mov rax, [rbp-704]
  jmp .L411
  .L410:
  cmp qword ptr [rbp-32], 12
  jne .L412
  .L410x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  call rt_alloc16
  mov qword ptr [rbp-720], rax
  mov rdx, [rbp-720]
  mov qword ptr [rdx], 0
  mov rax, [rbp-720]
  jmp .L413
  .L412:
  cmp qword ptr [rbp-32], 3
  jne .L414
  .L412x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  call rt_alloc16
  mov qword ptr [rbp-736], rax
  mov rdx, [rbp-736]
  mov qword ptr [rdx], 0
  mov rax, [rbp-736]
  jmp .L415
  .L414:
  cmp qword ptr [rbp-32], 2
  jne .L416
  .L414x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  call rt_alloc16
  mov qword ptr [rbp-752], rax
  mov rdx, [rbp-752]
  mov qword ptr [rdx], 0
  mov rax, [rbp-752]
  jmp .L417
  .L416:
  cmp qword ptr [rbp-32], 1
  jne .L418
  .L416x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  call rt_alloc16
  mov qword ptr [rbp-768], rax
  mov rdx, [rbp-768]
  mov qword ptr [rdx], 0
  mov rax, [rbp-768]
  jmp .L419
  .L418:
  cmp qword ptr [rbp-32], 0
  jne .L420
  .L418x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov rdx, [rbp-24]
  mov rax, [rdx+16]
  mov rdx, [rbp-24]
  mov rax, [rdx+24]
  call rt_alloc16
  mov qword ptr [rbp-800], rax
  mov rdx, [rbp-800]
  mov qword ptr [rdx], 0
  mov rax, [rbp-800]
  jmp .L421
  .L420:
  call rt_trap_impossible
  .L421:
  .L419:
  .L417:
  .L415:
  .L413:
  .L411:
  .L409:
  .L407:
  .L405:
  .L403:
  .L401:
  .L399:
  .L397:
  .L395:
  .L393:
  .L391:
  .L389:
  .L387:
  mov rsp, rbp
  pop rbp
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
  .L422:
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
  jne .L423
  mov rsi, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov rdx, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov rdi, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov r11, [rdi]
  call r11
  jmp .L424
  .L423:
  mov rax, [rbp-64]
  push rax
  mov rax, [rbp-56]
  push rax
  mov rdx, rsp
  mov rsi, 2
  mov rdi, [rbp-48]
  call rt_apply
  add rsp, 16
  .L424:
  mov qword ptr [rbp-72], rax
  mov rdi, [rbp-32]
  mov qword ptr [rbp-32], 0
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_termValueChildren
  mov qword ptr [rbp-80], rax
  mov rdi, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rsi, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov rdx, [rbp-80]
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
  .L425:
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-40], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-48], rax
  cmp qword ptr [rbp-48], 1
  jne .L426
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov qword ptr [rbp-56], rax
  mov rdx, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-64], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-72], rax
  mov rdi, [rbp-16]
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
  jmp .L425
  .L426:
  cmp qword ptr [rbp-48], 0
  jne .L428
  .L426x:
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  jmp .L429
  .L428:
  call rt_trap_impossible
  .L429:
  .L427:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_termHasUnsolvedMetaFuel
vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_termHasUnsolvedMetaFuel:
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 832
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-760], 0
  mov qword ptr [rbp-752], 0
  mov qword ptr [rbp-744], 0
  mov qword ptr [rbp-736], 0
  mov qword ptr [rbp-632], 0
  mov qword ptr [rbp-624], 0
  mov qword ptr [rbp-616], 0
  mov qword ptr [rbp-600], 0
  mov qword ptr [rbp-592], 0
  mov qword ptr [rbp-584], 0
  mov qword ptr [rbp-576], 0
  mov qword ptr [rbp-528], 0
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
  .L430:
  test rbx, rbx
  jg .L431
  .L430x:
  mov rax, 1
  jmp .L432
  .L431:
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-40], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-48], rax
  cmp qword ptr [rbp-48], 1
  jne .L433
  mov rdx, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-56], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-64], rax
  mov rdx, [rbp-64]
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
  jne .L435
  mov rdx, [rbp-96]
  mov qword ptr [rbp-96], 0
  mov rax, [rdx+8]
  mov rax, 0
  jmp .L436
  .L435:
  cmp qword ptr [rbp-104], 0
  jne .L437
  .L435x:
  mov rax, 1
  jmp .L438
  .L437:
  call rt_trap_impossible
  .L438:
  .L436:
  jmp .L434
  .L433:
  cmp qword ptr [rbp-48], 0
  jne .L439
  .L433x:
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov rdx, [rbp-40]
  mov rax, [rdx+16]
  mov rdx, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+24]
  mov rax, 0
  jmp .L440
  .L439:
  cmp qword ptr [rbp-48], 2
  jne .L441
  .L439x:
  mov rdx, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+8]
  mov rax, 0
  jmp .L442
  .L441:
  cmp qword ptr [rbp-48], 3
  jne .L443
  .L441x:
  mov rdx, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+8]
  mov rax, 0
  jmp .L444
  .L443:
  cmp qword ptr [rbp-48], 4
  jne .L445
  .L443x:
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
  mov rdx, [rbp-216]
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_termHasUnsolvedMetaFuel
  test rax, rax
  je .L447
  mov rax, 1
  jmp .L448
  .L447:
  sub rbx, 1
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], rax
  mov rax, [rbp-192]
  mov qword ptr [rbp-192], 0
  mov qword ptr [rbp-32], rax
  jmp .L430
  .L448:
  jmp .L446
  .L445:
  cmp qword ptr [rbp-48], 5
  jne .L449
  .L445x:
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
  jne .L451
  mov rdx, [rbp-272]
  mov qword ptr [rbp-272], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-296], rax
  mov rdx, [rbp-296]
  mov rax, [rdx]
  mov rdx, [rbp-296]
  mov rax, [rdx+8]
  mov qword ptr [rbp-320], rax
  mov rdx, [rbp-320]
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
  mov rdx, [rbp-360]
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_termHasUnsolvedMetaMaybeFuel
  test rax, rax
  je .L453
  mov rax, 1
  jmp .L454
  .L453:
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
  mov rdx, [rbp-384]
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_termHasUnsolvedMetaMaybeFuel
  .L454:
  jmp .L452
  .L451:
  cmp qword ptr [rbp-280], 0
  jne .L455
  .L451x:
  mov rax, 0
  jmp .L456
  .L455:
  call rt_trap_impossible
  .L456:
  .L452:
  test rax, rax
  je .L457
  .L452x:
  mov rax, 1
  jmp .L458
  .L457:
  sub rbx, 1
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], rax
  mov rax, [rbp-256]
  mov qword ptr [rbp-256], 0
  mov qword ptr [rbp-32], rax
  jmp .L430
  .L458:
  jmp .L450
  .L449:
  cmp qword ptr [rbp-48], 6
  jne .L459
  .L449x:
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
  mov rdx, [rbp-440]
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_termHasUnsolvedMetaFuel
  test rax, rax
  je .L461
  mov rax, 1
  jmp .L462
  .L461:
  sub rbx, 1
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], rax
  mov rax, [rbp-408]
  mov qword ptr [rbp-408], 0
  mov qword ptr [rbp-32], rax
  jmp .L430
  .L462:
  jmp .L460
  .L459:
  cmp qword ptr [rbp-48], 7
  jne .L463
  .L459x:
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
  mov rdx, [rbp-480]
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_termHasUnsolvedMetaArgsFuel
  .L463:
  cmp qword ptr [rbp-48], 8
  jne .L465
  .L463x:
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov rdx, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-496], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-504], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-512], rax
  mov rax, [rbp-496]
  mov qword ptr [rbp-496], 0
  mov qword ptr [rbp-520], rax
  mov rdi, [rbp-504]
  mov rsi, [rbp-512]
  mov qword ptr [rbp-512], 0
  mov rdx, [rbp-520]
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_termHasUnsolvedMetaArgsFuel
  .L465:
  cmp qword ptr [rbp-48], 17
  jne .L467
  .L465x:
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov rdx, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-536], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-544], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-552], rax
  mov rax, [rbp-536]
  mov qword ptr [rbp-536], 0
  mov qword ptr [rbp-560], rax
  mov rdi, [rbp-544]
  mov rsi, [rbp-552]
  mov qword ptr [rbp-552], 0
  mov rdx, [rbp-560]
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_termHasUnsolvedMetaArgsFuel
  .L467:
  cmp qword ptr [rbp-48], 10
  jne .L469
  .L467x:
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov qword ptr [rbp-568], rax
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
  mov rax, [rbp-568]
  mov qword ptr [rbp-32], rax
  jmp .L430
  .L469:
  cmp qword ptr [rbp-48], 11
  jne .L471
  .L469x:
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov qword ptr [rbp-608], rax
  mov rdx, [rbp-40]
  mov rax, [rdx+16]
  mov rdx, [rbp-40]
  mov rax, [rdx+24]
  mov rdx, [rbp-40]
  mov rax, [rdx+32]
  mov rdx, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+40]
  mov qword ptr [rbp-640], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-648], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-656], rax
  mov rax, [rbp-608]
  mov qword ptr [rbp-664], rax
  mov rdi, [rbp-648]
  mov rsi, [rbp-656]
  mov rdx, [rbp-664]
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_termHasUnsolvedMetaFuel
  test rax, rax
  je .L473
  mov rax, 1
  jmp .L474
  .L473:
  sub rbx, 1
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], rax
  mov rax, [rbp-640]
  mov qword ptr [rbp-640], 0
  mov qword ptr [rbp-32], rax
  jmp .L430
  .L474:
  jmp .L472
  .L471:
  cmp qword ptr [rbp-48], 9
  jne .L475
  .L471x:
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov qword ptr [rbp-672], rax
  mov rdx, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-680], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-688], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-696], rax
  mov rax, [rbp-672]
  mov qword ptr [rbp-672], 0
  mov qword ptr [rbp-704], rax
  mov rdi, [rbp-688]
  mov rsi, [rbp-696]
  mov qword ptr [rbp-696], 0
  mov rdx, [rbp-704]
  mov qword ptr [rbp-704], 0
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_termHasUnsolvedMetaFuel
  test rax, rax
  je .L477
  mov rax, 1
  jmp .L478
  .L477:
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-712], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-720], rax
  mov rax, [rbp-680]
  mov qword ptr [rbp-680], 0
  mov qword ptr [rbp-728], rax
  mov rdi, [rbp-712]
  mov rsi, [rbp-720]
  mov qword ptr [rbp-720], 0
  mov rdx, [rbp-728]
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_termHasUnsolvedMetaAltsFuel
  .L478:
  jmp .L476
  .L475:
  cmp qword ptr [rbp-48], 12
  jne .L479
  .L475x:
  mov rdx, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+8]
  mov rax, 0
  jmp .L480
  .L479:
  cmp qword ptr [rbp-48], 13
  jne .L481
  .L479x:
  mov rdx, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+8]
  mov rax, 0
  jmp .L482
  .L481:
  cmp qword ptr [rbp-48], 16
  jne .L483
  .L481x:
  mov rdx, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+8]
  mov rax, 0
  jmp .L484
  .L483:
  cmp qword ptr [rbp-48], 14
  jne .L485
  .L483x:
  mov rdx, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+8]
  mov rax, 0
  jmp .L486
  .L485:
  cmp qword ptr [rbp-48], 15
  jne .L487
  .L485x:
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov qword ptr [rbp-768], rax
  mov rdx, [rbp-40]
  mov rax, [rdx+16]
  mov qword ptr [rbp-776], rax
  mov rdx, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+24]
  mov qword ptr [rbp-784], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-792], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-800], rax
  mov rax, [rbp-768]
  mov qword ptr [rbp-808], rax
  mov rdi, [rbp-792]
  mov rsi, [rbp-800]
  mov rdx, [rbp-808]
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_termHasUnsolvedMetaFuel
  test rax, rax
  je .L489
  mov rax, 1
  jmp .L490x
  .L489:
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-816], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-824], rax
  mov rax, [rbp-776]
  mov qword ptr [rbp-776], 0
  mov qword ptr [rbp-832], rax
  mov rdi, [rbp-816]
  mov rsi, [rbp-824]
  mov rdx, [rbp-832]
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_termHasUnsolvedMetaFuel
  .L490:
  test rax, rax
  je .L491
  .L490x:
  mov rax, 1
  jmp .L492
  .L491:
  sub rbx, 1
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], rax
  mov rax, [rbp-784]
  mov qword ptr [rbp-784], 0
  mov qword ptr [rbp-32], rax
  jmp .L430
  .L492:
  jmp .L488
  .L487:
  call rt_trap_impossible
  .L488:
  .L486:
  .L484:
  .L482:
  .L480:
  .L476:
  .L472:
  .L470:
  .L468:
  .L466:
  .L464:
  .L460:
  .L450:
  .L446:
  .L444:
  .L442:
  .L440:
  .L434:
  .L432:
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
  .L493:
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-40], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-48], rax
  cmp qword ptr [rbp-48], 1
  jne .L494
  mov rdx, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-56], rax
  mov rdi, [rbp-16]
  mov rsi, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rdx, [rbp-56]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_termHasUnsolvedMetaFuel
  .L494:
  cmp qword ptr [rbp-48], 0
  jne .L496
  .L494x:
  mov rax, 0
  jmp .L497
  .L496:
  call rt_trap_impossible
  .L497:
  .L495:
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
  .L498:
  test rbx, rbx
  jg .L499
  .L498x:
  mov rax, 1
  jmp .L500
  .L499:
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-48], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-56], rax
  cmp qword ptr [rbp-56], 1
  jne .L501
  mov rdx, [rbp-48]
  mov rax, [rdx+8]
  mov qword ptr [rbp-64], rax
  mov rdx, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-80], rax
  mov rdx, [rbp-80]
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
  mov rdx, [rbp-120]
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_termHasUnsolvedMetaFuel
  test rax, rax
  je .L503
  mov rax, 1
  jmp .L504
  .L503:
  sub rbx, 1
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], rax
  mov rax, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov qword ptr [rbp-32], rax
  jmp .L498
  .L504:
  jmp .L502
  .L501:
  cmp qword ptr [rbp-56], 0
  jne .L505
  .L501x:
  mov rax, 0
  jmp .L506
  .L505:
  call rt_trap_impossible
  .L506:
  .L502:
  .L500:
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
  .L507:
  test rbx, rbx
  jg .L508
  .L507x:
  mov rax, 1
  jmp .L509
  .L508:
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-40], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-48], rax
  cmp qword ptr [rbp-48], 0
  jne .L510
  mov rax, 0
  jmp .L511
  .L510:
  cmp qword ptr [rbp-48], 1
  jne .L512
  .L510x:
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
  mov rdx, [rbp-88]
  mov rax, [rdx]
  mov rdx, [rbp-88]
  mov rax, [rdx+8]
  mov rdx, [rbp-88]
  mov rax, [rdx+16]
  mov qword ptr [rbp-120], rax
  mov rdi, [rbp-72]
  mov rsi, [rbp-80]
  mov rdx, [rbp-120]
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_termHasUnsolvedMetaFuel
  test rax, rax
  je .L514
  mov rax, 1
  jmp .L515
  .L514:
  sub rbx, 1
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-32], rax
  jmp .L507
  .L515:
  jmp .L513
  .L512:
  call rt_trap_impossible
  .L513:
  .L511:
  .L509:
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
  .L516:
  call rt_alloc16
  mov qword ptr [rbp-24], rax
  mov rdx, [rbp-24]
  mov qword ptr [rdx], 0
  mov rax, [rbp-24]
  mov qword ptr [rbp-32], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-40], rax
  mov rdi, [rbp-32]
  mov rsi, [rbp-40]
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
  .L517:
  mov rax, [rbp-16]
  mov qword ptr [rbp-40], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-48], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-56], rax
  mov rax, [rbp-40]
  mov rax, [rax+8]
  cmp rax, 2
  jne .L518
  mov rsi, [rbp-48]
  mov rdx, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov rdi, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov r11, [rdi]
  call r11
  jmp .L519
  .L518:
  mov rax, [rbp-56]
  push rax
  mov rax, [rbp-48]
  push rax
  mov rdx, rsp
  mov rsi, 2
  mov rdi, [rbp-40]
  call rt_apply
  add rsp, 16
  .L519:
  test rax, rax
  je .L520
  .L519x:
  mov rax, 1
  jmp .L521
  .L520:
  mov rdi, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov rsi, [rbp-24]
  mov rdx, [rbp-32]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_termAnyScopedKids
  .L521:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_termAnyScopedKids
vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_termAnyScopedKids:
  push rbp
  mov rbp, rsp
  sub rsp, 672
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-672], 0
  mov qword ptr [rbp-664], 0
  mov qword ptr [rbp-656], 0
  mov qword ptr [rbp-648], 0
  mov qword ptr [rbp-640], 0
  mov qword ptr [rbp-632], 0
  mov qword ptr [rbp-584], 0
  mov qword ptr [rbp-576], 0
  mov qword ptr [rbp-568], 0
  mov qword ptr [rbp-528], 0
  mov qword ptr [rbp-512], 0
  mov qword ptr [rbp-504], 0
  mov qword ptr [rbp-496], 0
  mov qword ptr [rbp-472], 0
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
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  .L522:
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-40], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-48], rax
  cmp qword ptr [rbp-48], 16
  jne .L523
  mov rdx, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+8]
  mov rax, 0
  jmp .L524
  .L523:
  cmp qword ptr [rbp-48], 15
  jne .L525
  .L523x:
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
  mov rsi, [rbp-24]
  mov rdx, [rbp-64]
  mov qword ptr [rbp-64], 0
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_termAnyScoped
  test rax, rax
  je .L527
  mov rax, 1
  jmp .L528x
  .L527:
  mov rdi, [rbp-16]
  mov rsi, [rbp-24]
  mov rdx, [rbp-72]
  mov qword ptr [rbp-72], 0
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_termAnyScoped
  .L528:
  test rax, rax
  je .L529
  .L528x:
  mov rax, 1
  jmp .L530
  .L529:
  mov rdi, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov rsi, [rbp-24]
  mov rdx, [rbp-80]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_termAnyScoped
  .L530:
  jmp .L526
  .L525:
  cmp qword ptr [rbp-48], 14
  jne .L531
  .L525x:
  mov rdx, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+8]
  mov rax, 0
  jmp .L532
  .L531:
  cmp qword ptr [rbp-48], 13
  jne .L533
  .L531x:
  mov rdx, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+8]
  mov rax, 0
  jmp .L534
  .L533:
  cmp qword ptr [rbp-48], 12
  jne .L535
  .L533x:
  mov rdx, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+8]
  mov rax, 0
  jmp .L536
  .L535:
  cmp qword ptr [rbp-48], 9
  jne .L537
  .L535x:
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov qword ptr [rbp-112], rax
  mov rdx, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-120], rax
  mov rdi, [rbp-16]
  mov rsi, [rbp-24]
  mov rdx, [rbp-112]
  mov qword ptr [rbp-112], 0
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_termAnyScoped
  test rax, rax
  je .L539
  mov rax, 1
  jmp .L540
  .L539:
  mov rdi, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov rsi, [rbp-24]
  mov rdx, [rbp-120]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_termAnyScopedAlts
  .L540:
  jmp .L538
  .L537:
  cmp qword ptr [rbp-48], 11
  jne .L541
  .L537x:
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
  mov rsi, [rbp-24]
  mov rdx, [rbp-128]
  mov qword ptr [rbp-128], 0
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_termAnyScoped
  test rax, rax
  je .L543
  mov rax, 1
  jmp .L544
  .L543:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-168], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-176], rax
  mov rdi, [rbp-144]
  mov qword ptr [rbp-144], 0
  call vuna_Base_x46_Data_x46_List_x46_lengthInt
  mov qword ptr [rbp-184], rax
  mov rdi, [rbp-184]
  mov qword ptr [rbp-184], 0
  call rt_nat_from_int
  mov qword ptr [rbp-192], rax
  mov rdi, [rbp-192]
  call rt_nat_to_int
  mov qword ptr [rbp-200], rax
  mov rdi, [rbp-176]
  mov rsi, [rbp-200]
  call rt_add
  mov qword ptr [rbp-208], rax
  mov rax, [rbp-160]
  mov qword ptr [rbp-160], 0
  mov qword ptr [rbp-216], rax
  mov rdi, [rbp-168]
  mov qword ptr [rbp-168], 0
  mov rsi, [rbp-208]
  mov rdx, [rbp-216]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_termAnyScoped
  .L544:
  jmp .L542
  .L541:
  cmp qword ptr [rbp-48], 10
  jne .L545
  .L541x:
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
  mov rsi, [rbp-24]
  mov rdx, [rbp-224]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_termAnyScoped
  .L545:
  cmp qword ptr [rbp-48], 17
  jne .L547
  .L545x:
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
  jne .L549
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
  mov rdx, [rbp-312]
  mov rax, [rdx]
  mov qword ptr [rbp-320], rax
  mov rdx, [rbp-312]
  mov qword ptr [rbp-312], 0
  mov rax, [rdx+8]
  mov rdi, [rbp-16]
  mov rsi, [rbp-24]
  mov rdx, [rbp-320]
  mov qword ptr [rbp-320], 0
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_termAnyScoped
  test rax, rax
  je .L551
  mov rax, 1
  jmp .L552
  .L551:
  mov rdi, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov rsi, [rbp-24]
  mov rdx, [rbp-304]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_termAnyScopedArgs
  .L552:
  jmp .L550
  .L549:
  cmp qword ptr [rbp-288], 0
  jne .L553
  .L549x:
  mov rax, 0
  jmp .L554
  .L553:
  call rt_trap_impossible
  .L554:
  .L550:
  jmp .L548
  .L547:
  cmp qword ptr [rbp-48], 8
  jne .L555
  .L547x:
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
  jne .L557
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
  mov rdx, [rbp-384]
  mov rax, [rdx]
  mov qword ptr [rbp-392], rax
  mov rdx, [rbp-384]
  mov qword ptr [rbp-384], 0
  mov rax, [rdx+8]
  mov rdi, [rbp-16]
  mov rsi, [rbp-24]
  mov rdx, [rbp-392]
  mov qword ptr [rbp-392], 0
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_termAnyScoped
  test rax, rax
  je .L559
  mov rax, 1
  jmp .L560
  .L559:
  mov rdi, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov rsi, [rbp-24]
  mov rdx, [rbp-376]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_termAnyScopedArgs
  .L560:
  jmp .L558
  .L557:
  cmp qword ptr [rbp-360], 0
  jne .L561
  .L557x:
  mov rax, 0
  jmp .L562
  .L561:
  call rt_trap_impossible
  .L562:
  .L558:
  jmp .L556
  .L555:
  cmp qword ptr [rbp-48], 7
  jne .L563
  .L555x:
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov rdx, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-424], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-432], rax
  cmp qword ptr [rbp-432], 1
  jne .L565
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
  mov rdx, [rbp-456]
  mov rax, [rdx]
  mov qword ptr [rbp-464], rax
  mov rdx, [rbp-456]
  mov qword ptr [rbp-456], 0
  mov rax, [rdx+8]
  mov rdi, [rbp-16]
  mov rsi, [rbp-24]
  mov rdx, [rbp-464]
  mov qword ptr [rbp-464], 0
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_termAnyScoped
  test rax, rax
  je .L567
  mov rax, 1
  jmp .L568
  .L567:
  mov rdi, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov rsi, [rbp-24]
  mov rdx, [rbp-448]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_termAnyScopedArgs
  .L568:
  jmp .L566
  .L565:
  cmp qword ptr [rbp-432], 0
  jne .L569
  .L565x:
  mov rax, 0
  jmp .L570
  .L569:
  call rt_trap_impossible
  .L570:
  .L566:
  jmp .L564
  .L563:
  cmp qword ptr [rbp-48], 6
  jne .L571
  .L563x:
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov qword ptr [rbp-480], rax
  mov rdx, [rbp-40]
  mov rax, [rdx+16]
  mov qword ptr [rbp-488], rax
  mov rdx, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+24]
  mov rdi, [rbp-16]
  mov rsi, [rbp-24]
  mov rdx, [rbp-480]
  mov qword ptr [rbp-480], 0
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_termAnyScoped
  test rax, rax
  je .L573
  mov rax, 1
  jmp .L574
  .L573:
  mov rdi, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov rsi, [rbp-24]
  mov rdx, [rbp-488]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_termAnyScoped
  .L574:
  jmp .L572
  .L571:
  cmp qword ptr [rbp-48], 5
  jne .L575
  .L571x:
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov rdx, [rbp-40]
  mov rax, [rdx+16]
  mov rdx, [rbp-40]
  mov rax, [rdx+24]
  mov qword ptr [rbp-520], rax
  mov rdx, [rbp-40]
  mov rax, [rdx+32]
  mov rdx, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+40]
  mov qword ptr [rbp-536], rax
  mov rdi, [rbp-16]
  mov rsi, [rbp-24]
  mov rdx, [rbp-520]
  mov qword ptr [rbp-520], 0
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_termAnyScopedSlot
  test rax, rax
  je .L577
  mov rax, 1
  jmp .L578
  .L577:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-544], rax
  mov rax, [rbp-24]
  add rax, 1
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-552], rax
  mov rax, [rbp-536]
  mov qword ptr [rbp-536], 0
  mov qword ptr [rbp-560], rax
  mov rdi, [rbp-544]
  mov qword ptr [rbp-544], 0
  mov rsi, [rbp-552]
  mov rdx, [rbp-560]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_termAnyScoped
  .L578:
  jmp .L576
  .L575:
  cmp qword ptr [rbp-48], 4
  jne .L579
  .L575x:
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov rdx, [rbp-40]
  mov rax, [rdx+16]
  mov rdx, [rbp-40]
  mov rax, [rdx+24]
  mov rdx, [rbp-40]
  mov rax, [rdx+32]
  mov qword ptr [rbp-592], rax
  mov rdx, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+40]
  mov qword ptr [rbp-600], rax
  mov rdi, [rbp-16]
  mov rsi, [rbp-24]
  mov rdx, [rbp-592]
  mov qword ptr [rbp-592], 0
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_termAnyScoped
  test rax, rax
  je .L581
  mov rax, 1
  jmp .L582
  .L581:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-608], rax
  mov rax, [rbp-24]
  add rax, 1
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-616], rax
  mov rax, [rbp-600]
  mov qword ptr [rbp-600], 0
  mov qword ptr [rbp-624], rax
  mov rdi, [rbp-608]
  mov qword ptr [rbp-608], 0
  mov rsi, [rbp-616]
  mov rdx, [rbp-624]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_termAnyScoped
  .L582:
  jmp .L580
  .L579:
  cmp qword ptr [rbp-48], 3
  jne .L583
  .L579x:
  mov rdx, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+8]
  mov rax, 0
  jmp .L584
  .L583:
  cmp qword ptr [rbp-48], 2
  jne .L585
  .L583x:
  mov rdx, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+8]
  mov rax, 0
  jmp .L586
  .L585:
  cmp qword ptr [rbp-48], 1
  jne .L587
  .L585x:
  mov rdx, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+8]
  mov rax, 0
  jmp .L588
  .L587:
  cmp qword ptr [rbp-48], 0
  jne .L589
  .L587x:
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov rdx, [rbp-40]
  mov rax, [rdx+16]
  mov rdx, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+24]
  mov rax, 0
  jmp .L590
  .L589:
  call rt_trap_impossible
  .L590:
  .L588:
  .L586:
  .L584:
  .L580:
  .L576:
  .L572:
  .L564:
  .L556:
  .L548:
  .L546:
  .L542:
  .L538:
  .L536:
  .L534:
  .L532:
  .L526:
  .L524:
  mov rsp, rbp
  pop rbp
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
  .L591:
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-40], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-48], rax
  cmp qword ptr [rbp-48], 1
  jne .L592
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
  mov rdx, [rbp-80]
  mov rax, [rdx]
  mov rdx, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-104], rax
  mov rdx, [rbp-104]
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
  mov rdx, [rbp-128]
  mov qword ptr [rbp-128], 0
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_termAnyScopedMaybe
  test rax, rax
  je .L594
  mov rax, 1
  jmp .L595
  .L594:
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
  mov rdx, [rbp-152]
  mov rax, [rdx]
  mov rdx, [rbp-152]
  mov qword ptr [rbp-152], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-176], rax
  mov rdx, [rbp-176]
  mov rax, [rdx]
  mov rdx, [rbp-176]
  mov qword ptr [rbp-176], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-200], rax
  mov rdi, [rbp-136]
  mov qword ptr [rbp-136], 0
  mov rsi, [rbp-144]
  mov rdx, [rbp-200]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_termAnyScopedMaybe
  .L595:
  jmp .L593
  .L592:
  cmp qword ptr [rbp-48], 0
  jne .L596
  .L592x:
  mov rax, 0
  jmp .L597
  .L596:
  call rt_trap_impossible
  .L597:
  .L593:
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
  .L598:
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-40], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-48], rax
  cmp qword ptr [rbp-48], 1
  jne .L599
  mov rdx, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-56], rax
  mov rdi, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov rsi, [rbp-24]
  mov rdx, [rbp-56]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_termAnyScoped
  .L599:
  cmp qword ptr [rbp-48], 0
  jne .L601
  .L599x:
  mov rax, 0
  jmp .L602
  .L601:
  call rt_trap_impossible
  .L602:
  .L600:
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
  .L603:
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-40], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-48], rax
  cmp qword ptr [rbp-48], 1
  jne .L604
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov qword ptr [rbp-56], rax
  mov rdx, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-64], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-72], rax
  mov rdx, [rbp-72]
  mov rax, [rdx]
  mov qword ptr [rbp-80], rax
  mov rdx, [rbp-72]
  mov rax, [rdx+8]
  mov rdi, [rbp-16]
  mov rsi, rbx
  mov rdx, [rbp-80]
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_termAnyScoped
  test rax, rax
  je .L606
  mov rax, 1
  jmp .L607
  .L606:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-32], rax
  jmp .L603
  .L607:
  jmp .L605
  .L604:
  cmp qword ptr [rbp-48], 0
  jne .L608
  .L604x:
  mov rax, 0
  jmp .L609
  .L608:
  call rt_trap_impossible
  .L609:
  .L605:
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
  .L610:
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-40], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-48], rax
  cmp qword ptr [rbp-48], 1
  jne .L611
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
  mov rdx, [rbp-88]
  mov rax, [rdx]
  mov rdx, [rbp-88]
  mov rax, [rdx+8]
  mov qword ptr [rbp-104], rax
  mov rdx, [rbp-88]
  mov rax, [rdx+16]
  mov rax, [rbp-104]
  mov qword ptr [rbp-120], rax
  mov rdi, [rbp-120]
  call vuna_Base_x46_Data_x46_List_x46_lengthInt
  mov qword ptr [rbp-128], rax
  mov rdi, [rbp-128]
  call rt_nat_from_int
  mov qword ptr [rbp-136], rax
  mov rdi, [rbp-136]
  call rt_nat_to_int
  mov qword ptr [rbp-144], rax
  mov rdi, [rbp-80]
  mov rsi, [rbp-144]
  call rt_add
  mov qword ptr [rbp-152], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-160], rax
  mov rdx, [rbp-160]
  mov rax, [rdx]
  mov rdx, [rbp-160]
  mov rax, [rdx+8]
  mov rdx, [rbp-160]
  mov rax, [rdx+16]
  mov qword ptr [rbp-192], rax
  mov rdi, [rbp-72]
  mov rsi, [rbp-152]
  mov rdx, [rbp-192]
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_termAnyScoped
  test rax, rax
  je .L613
  mov rax, 1
  jmp .L614
  .L613:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-32], rax
  jmp .L610
  .L614:
  jmp .L612
  .L611:
  cmp qword ptr [rbp-48], 0
  jne .L615
  .L611x:
  mov rax, 0
  jmp .L616
  .L615:
  call rt_trap_impossible
  .L616:
  .L612:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_mapTermScoped_lam632
vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_mapTermScoped_lam632:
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
  mov rdx, [rbp-40]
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
  mov rdx, [rbp-80]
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
  mov rdx, [rbp-136]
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
  mov rdi, [rbp-168]
  mov qword ptr [rbp-168], 0
  call vuna_Base_x46_Data_x46_List_x46_lengthInt
  mov qword ptr [rbp-176], rax
  mov rdi, [rbp-176]
  mov qword ptr [rbp-176], 0
  call rt_nat_from_int
  mov qword ptr [rbp-184], rax
  mov rdi, [rbp-184]
  call rt_nat_to_int
  mov qword ptr [rbp-192], rax
  mov rdi, [rbp-128]
  mov rsi, [rbp-192]
  call rt_add
  mov qword ptr [rbp-200], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-208], rax
  mov rdx, [rbp-208]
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
  mov rdx, [rbp-240]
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
  mov rax, [rbp-256]
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_mapTermScoped_lam639
vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_mapTermScoped_lam639:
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
  mov rax, [rbp-32]
  mov qword ptr [rbp-56], rax
  mov rdi, [rbp-56]
  mov qword ptr [rbp-56], 0
  call vuna_Base_x46_Data_x46_Pair_x46_firstOf
  mov qword ptr [rbp-64], rax
  mov rdi, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rsi, [rbp-48]
  mov rdx, [rbp-64]
  mov qword ptr [rbp-64], 0
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_mapTermScoped
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-80], rax
  mov rdi, [rbp-80]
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
  mov rax, [rbp-96]
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_mapTermScoped_lam642
vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_mapTermScoped_lam642:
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
  mov rax, [rbp-32]
  mov qword ptr [rbp-56], rax
  mov rdi, [rbp-56]
  mov qword ptr [rbp-56], 0
  call vuna_Base_x46_Data_x46_Pair_x46_firstOf
  mov qword ptr [rbp-64], rax
  mov rdi, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rsi, [rbp-48]
  mov rdx, [rbp-64]
  mov qword ptr [rbp-64], 0
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_mapTermScoped
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-80], rax
  mov rdi, [rbp-80]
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
  mov rax, [rbp-96]
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_mapTermScoped_lam645
vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_mapTermScoped_lam645:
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
  mov rax, [rbp-32]
  mov qword ptr [rbp-56], rax
  mov rdi, [rbp-56]
  mov qword ptr [rbp-56], 0
  call vuna_Base_x46_Data_x46_Pair_x46_firstOf
  mov qword ptr [rbp-64], rax
  mov rdi, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rsi, [rbp-48]
  mov rdx, [rbp-64]
  mov qword ptr [rbp-64], 0
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_mapTermScoped
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-80], rax
  mov rdi, [rbp-80]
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
  mov rax, [rbp-96]
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_mapTermScoped_lam688
vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_mapTermScoped_lam688:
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
  mov rdx, [rbp-40]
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
  mov rdx, [rbp-80]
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
  mov rdx, [rbp-136]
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
  mov rdi, [rbp-168]
  mov qword ptr [rbp-168], 0
  call vuna_Base_x46_Data_x46_List_x46_lengthInt
  mov qword ptr [rbp-176], rax
  mov rdi, [rbp-176]
  mov qword ptr [rbp-176], 0
  call rt_nat_from_int
  mov qword ptr [rbp-184], rax
  mov rdi, [rbp-184]
  call rt_nat_to_int
  mov qword ptr [rbp-192], rax
  mov rdi, [rbp-128]
  mov rsi, [rbp-192]
  call rt_add
  mov qword ptr [rbp-200], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-208], rax
  mov rdx, [rbp-208]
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
  mov rdx, [rbp-240]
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
  mov rax, [rbp-256]
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_mapTermScoped_lam695
vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_mapTermScoped_lam695:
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
  mov rax, [rbp-32]
  mov qword ptr [rbp-56], rax
  mov rdi, [rbp-56]
  mov qword ptr [rbp-56], 0
  call vuna_Base_x46_Data_x46_Pair_x46_firstOf
  mov qword ptr [rbp-64], rax
  mov rdi, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rsi, [rbp-48]
  mov rdx, [rbp-64]
  mov qword ptr [rbp-64], 0
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_mapTermScoped
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-80], rax
  mov rdi, [rbp-80]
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
  mov rax, [rbp-96]
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_mapTermScoped_lam698
vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_mapTermScoped_lam698:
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
  mov rax, [rbp-32]
  mov qword ptr [rbp-56], rax
  mov rdi, [rbp-56]
  mov qword ptr [rbp-56], 0
  call vuna_Base_x46_Data_x46_Pair_x46_firstOf
  mov qword ptr [rbp-64], rax
  mov rdi, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rsi, [rbp-48]
  mov rdx, [rbp-64]
  mov qword ptr [rbp-64], 0
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_mapTermScoped
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-80], rax
  mov rdi, [rbp-80]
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
  mov rax, [rbp-96]
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_mapTermScoped_lam701
vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_mapTermScoped_lam701:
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
  mov rax, [rbp-32]
  mov qword ptr [rbp-56], rax
  mov rdi, [rbp-56]
  mov qword ptr [rbp-56], 0
  call vuna_Base_x46_Data_x46_Pair_x46_firstOf
  mov qword ptr [rbp-64], rax
  mov rdi, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rsi, [rbp-48]
  mov rdx, [rbp-64]
  mov qword ptr [rbp-64], 0
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_mapTermScoped
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-80], rax
  mov rdi, [rbp-80]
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
  mov rax, [rbp-96]
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_mapTermScoped
vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_mapTermScoped:
  push rbp
  mov rbp, rsp
  sub rsp, 3312
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-3312], 0
  mov qword ptr [rbp-3200], 0
  mov qword ptr [rbp-3176], 0
  mov qword ptr [rbp-3152], 0
  mov qword ptr [rbp-2672], 0
  mov qword ptr [rbp-2648], 0
  mov qword ptr [rbp-2624], 0
  mov qword ptr [rbp-1896], 0
  mov qword ptr [rbp-1872], 0
  mov qword ptr [rbp-1848], 0
  mov qword ptr [rbp-1696], 0
  mov qword ptr [rbp-1592], 0
  mov qword ptr [rbp-1568], 0
  mov qword ptr [rbp-1544], 0
  mov qword ptr [rbp-1064], 0
  mov qword ptr [rbp-1040], 0
  mov qword ptr [rbp-1016], 0
  mov qword ptr [rbp-288], 0
  mov qword ptr [rbp-264], 0
  mov qword ptr [rbp-240], 0
  mov qword ptr [rbp-88], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  .L617:
  mov rax, [rbp-16]
  mov qword ptr [rbp-40], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-48], rax
  cmp qword ptr [rbp-48], 1
  jne .L618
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
  mov qword ptr [rbp-80], rax
  cmp qword ptr [rbp-80], 16
  jne .L620
  mov rdx, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-96], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-104], rax
  mov rdx, [rbp-104]
  mov qword ptr [rdx], 16
  mov rax, [rbp-96]
  mov qword ptr [rbp-96], 0
  mov rdx, [rbp-104]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-104]
  mov qword ptr [rbp-104], 0
  jmp .L621
  .L620:
  cmp qword ptr [rbp-80], 15
  jne .L622
  .L620x:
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
  mov rax, [rbp-24]
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-144], rax
  mov rax, [rbp-112]
  mov qword ptr [rbp-112], 0
  mov qword ptr [rbp-152], rax
  mov rdi, [rbp-136]
  mov qword ptr [rbp-136], 0
  mov rsi, [rbp-144]
  mov rdx, [rbp-152]
  mov qword ptr [rbp-152], 0
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_mapTermScoped
  mov qword ptr [rbp-160], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-168], rax
  mov rax, [rbp-24]
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-176], rax
  mov rax, [rbp-120]
  mov qword ptr [rbp-120], 0
  mov qword ptr [rbp-184], rax
  mov rdi, [rbp-168]
  mov qword ptr [rbp-168], 0
  mov rsi, [rbp-176]
  mov rdx, [rbp-184]
  mov qword ptr [rbp-184], 0
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_mapTermScoped
  mov qword ptr [rbp-192], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-200], rax
  mov rax, [rbp-24]
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-208], rax
  mov rax, [rbp-128]
  mov qword ptr [rbp-128], 0
  mov qword ptr [rbp-216], rax
  mov rdi, [rbp-200]
  mov qword ptr [rbp-200], 0
  mov rsi, [rbp-208]
  mov rdx, [rbp-216]
  mov qword ptr [rbp-216], 0
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_mapTermScoped
  mov qword ptr [rbp-224], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-232], rax
  mov rdx, [rbp-232]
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
  mov rax, [rbp-232]
  mov qword ptr [rbp-232], 0
  jmp .L623
  .L622:
  cmp qword ptr [rbp-80], 14
  jne .L624
  .L622x:
  mov rdx, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-248], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-256], rax
  mov rdx, [rbp-256]
  mov qword ptr [rdx], 14
  mov rax, [rbp-248]
  mov rdx, [rbp-256]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-256]
  mov qword ptr [rbp-256], 0
  jmp .L625
  .L624:
  cmp qword ptr [rbp-80], 13
  jne .L626
  .L624x:
  mov rdx, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-272], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-280], rax
  mov rdx, [rbp-280]
  mov qword ptr [rdx], 13
  mov rax, [rbp-272]
  mov qword ptr [rbp-272], 0
  mov rdx, [rbp-280]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-280]
  mov qword ptr [rbp-280], 0
  jmp .L627
  .L626:
  cmp qword ptr [rbp-80], 12
  jne .L628
  .L626x:
  mov rdx, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-296], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-304], rax
  mov rdx, [rbp-304]
  mov qword ptr [rdx], 12
  mov rax, [rbp-296]
  mov rdx, [rbp-304]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-304]
  mov qword ptr [rbp-304], 0
  jmp .L629
  .L628:
  cmp qword ptr [rbp-80], 9
  jne .L630
  .L628x:
  mov rdx, [rbp-72]
  mov rax, [rdx+8]
  mov qword ptr [rbp-312], rax
  mov rdx, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-320], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-328], rax
  mov rax, [rbp-24]
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-336], rax
  mov rax, [rbp-312]
  mov qword ptr [rbp-312], 0
  mov qword ptr [rbp-344], rax
  mov rdi, [rbp-328]
  mov qword ptr [rbp-328], 0
  mov rsi, [rbp-336]
  mov rdx, [rbp-344]
  mov qword ptr [rbp-344], 0
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_mapTermScoped
  mov qword ptr [rbp-352], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-360], rax
  lea rax, [rip + vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_mapTermScoped_lam632]
  mov rdx, [rbp-360]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-360]
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov rdx, [rbp-360]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-24]
  mov rdx, [rbp-360]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-360]
  mov qword ptr [rbp-360], 0
  mov qword ptr [rbp-368], rax
  mov rax, [rbp-320]
  mov qword ptr [rbp-320], 0
  mov qword ptr [rbp-376], rax
  mov rdi, [rbp-368]
  mov qword ptr [rbp-368], 0
  mov rsi, [rbp-376]
  mov qword ptr [rbp-376], 0
  call vuna_Base_x46_Data_x46_List_x46_map
  mov qword ptr [rbp-384], rax
  call rt_alloc32
  mov qword ptr [rbp-392], rax
  mov rdx, [rbp-392]
  mov qword ptr [rdx], 9
  mov rax, [rbp-352]
  mov qword ptr [rbp-352], 0
  mov rdx, [rbp-392]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-384]
  mov qword ptr [rbp-384], 0
  mov rdx, [rbp-392]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-392]
  mov qword ptr [rbp-392], 0
  jmp .L631
  .L630:
  cmp qword ptr [rbp-80], 11
  jne .L633
  .L630x:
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
  mov rax, [rbp-24]
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-448], rax
  mov rax, [rbp-400]
  mov qword ptr [rbp-400], 0
  mov qword ptr [rbp-456], rax
  mov rdi, [rbp-440]
  mov qword ptr [rbp-440], 0
  mov rsi, [rbp-448]
  mov rdx, [rbp-456]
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
  mov rax, [rbp-24]
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-504], rax
  mov rdi, [rbp-416]
  mov qword ptr [rbp-416], 0
  call vuna_Base_x46_Data_x46_List_x46_lengthInt
  mov qword ptr [rbp-512], rax
  mov rdi, [rbp-512]
  mov qword ptr [rbp-512], 0
  call rt_nat_from_int
  mov qword ptr [rbp-520], rax
  mov rdi, [rbp-520]
  call rt_nat_to_int
  mov qword ptr [rbp-528], rax
  mov rdi, [rbp-504]
  mov rsi, [rbp-528]
  call rt_add
  mov qword ptr [rbp-536], rax
  mov rax, [rbp-432]
  mov qword ptr [rbp-432], 0
  mov qword ptr [rbp-544], rax
  mov rdi, [rbp-496]
  mov qword ptr [rbp-496], 0
  mov rsi, [rbp-536]
  mov rdx, [rbp-544]
  mov qword ptr [rbp-544], 0
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_mapTermScoped
  mov qword ptr [rbp-552], rax
  mov rdi, 48
  call rt_alloc_fast
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-560], rax
  mov rdx, [rbp-560]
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
  mov rax, [rbp-560]
  mov qword ptr [rbp-560], 0
  jmp .L634
  .L633:
  cmp qword ptr [rbp-80], 10
  jne .L635
  .L633x:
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
  mov rax, [rbp-24]
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-616], rax
  mov rax, [rbp-568]
  mov qword ptr [rbp-568], 0
  mov qword ptr [rbp-624], rax
  mov rdi, [rbp-608]
  mov qword ptr [rbp-608], 0
  mov rsi, [rbp-616]
  mov rdx, [rbp-624]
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
  mov rdx, [rbp-672]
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
  mov rax, [rbp-672]
  mov qword ptr [rbp-672], 0
  jmp .L636
  .L635:
  cmp qword ptr [rbp-80], 17
  jne .L637
  .L635x:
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
  lea rax, [rip + vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_mapTermScoped_lam639]
  mov rdx, [rbp-704]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-704]
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov rdx, [rbp-704]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-24]
  mov rdx, [rbp-704]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-704]
  mov qword ptr [rbp-704], 0
  mov qword ptr [rbp-712], rax
  mov rax, [rbp-688]
  mov qword ptr [rbp-688], 0
  mov qword ptr [rbp-720], rax
  mov rdi, [rbp-712]
  mov qword ptr [rbp-712], 0
  mov rsi, [rbp-720]
  mov qword ptr [rbp-720], 0
  call vuna_Base_x46_Data_x46_List_x46_map
  mov qword ptr [rbp-728], rax
  call rt_alloc32
  mov qword ptr [rbp-736], rax
  mov rdx, [rbp-736]
  mov qword ptr [rdx], 17
  mov rax, [rbp-696]
  mov qword ptr [rbp-696], 0
  mov rdx, [rbp-736]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-728]
  mov qword ptr [rbp-728], 0
  mov rdx, [rbp-736]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-736]
  mov qword ptr [rbp-736], 0
  jmp .L638
  .L637:
  cmp qword ptr [rbp-80], 8
  jne .L640
  .L637x:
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
  lea rax, [rip + vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_mapTermScoped_lam642]
  mov rdx, [rbp-768]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-768]
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov rdx, [rbp-768]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-24]
  mov rdx, [rbp-768]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-768]
  mov qword ptr [rbp-768], 0
  mov qword ptr [rbp-776], rax
  mov rax, [rbp-752]
  mov qword ptr [rbp-752], 0
  mov qword ptr [rbp-784], rax
  mov rdi, [rbp-776]
  mov qword ptr [rbp-776], 0
  mov rsi, [rbp-784]
  mov qword ptr [rbp-784], 0
  call vuna_Base_x46_Data_x46_List_x46_map
  mov qword ptr [rbp-792], rax
  call rt_alloc32
  mov qword ptr [rbp-800], rax
  mov rdx, [rbp-800]
  mov qword ptr [rdx], 8
  mov rax, [rbp-760]
  mov qword ptr [rbp-760], 0
  mov rdx, [rbp-800]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-792]
  mov qword ptr [rbp-792], 0
  mov rdx, [rbp-800]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-800]
  mov qword ptr [rbp-800], 0
  jmp .L641
  .L640:
  cmp qword ptr [rbp-80], 7
  jne .L643
  .L640x:
  mov rdx, [rbp-72]
  mov rax, [rdx+8]
  mov qword ptr [rbp-808], rax
  mov rdx, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-816], rax
  mov rax, [rbp-808]
  mov qword ptr [rbp-808], 0
  mov qword ptr [rbp-824], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-832], rax
  lea rax, [rip + vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_mapTermScoped_lam645]
  mov rdx, [rbp-832]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-832]
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov rdx, [rbp-832]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-24]
  mov rdx, [rbp-832]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-832]
  mov qword ptr [rbp-832], 0
  mov qword ptr [rbp-840], rax
  mov rax, [rbp-816]
  mov qword ptr [rbp-816], 0
  mov qword ptr [rbp-848], rax
  mov rdi, [rbp-840]
  mov qword ptr [rbp-840], 0
  mov rsi, [rbp-848]
  mov qword ptr [rbp-848], 0
  call vuna_Base_x46_Data_x46_List_x46_map
  mov qword ptr [rbp-856], rax
  call rt_alloc32
  mov qword ptr [rbp-864], rax
  mov rdx, [rbp-864]
  mov qword ptr [rdx], 7
  mov rax, [rbp-824]
  mov qword ptr [rbp-824], 0
  mov rdx, [rbp-864]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-856]
  mov qword ptr [rbp-856], 0
  mov rdx, [rbp-864]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-864]
  mov qword ptr [rbp-864], 0
  jmp .L644
  .L643:
  cmp qword ptr [rbp-80], 6
  jne .L646
  .L643x:
  mov rdx, [rbp-72]
  mov rax, [rdx+8]
  mov qword ptr [rbp-872], rax
  mov rdx, [rbp-72]
  mov rax, [rdx+16]
  mov qword ptr [rbp-880], rax
  mov rdx, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov rax, [rdx+24]
  mov qword ptr [rbp-888], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-896], rax
  mov rax, [rbp-24]
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-904], rax
  mov rax, [rbp-872]
  mov qword ptr [rbp-872], 0
  mov qword ptr [rbp-912], rax
  mov rdi, [rbp-896]
  mov qword ptr [rbp-896], 0
  mov rsi, [rbp-904]
  mov rdx, [rbp-912]
  mov qword ptr [rbp-912], 0
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_mapTermScoped
  mov qword ptr [rbp-920], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-928], rax
  mov rax, [rbp-24]
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-936], rax
  mov rax, [rbp-880]
  mov qword ptr [rbp-880], 0
  mov qword ptr [rbp-944], rax
  mov rdi, [rbp-928]
  mov qword ptr [rbp-928], 0
  mov rsi, [rbp-936]
  mov rdx, [rbp-944]
  mov qword ptr [rbp-944], 0
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_mapTermScoped
  mov qword ptr [rbp-952], rax
  mov rax, [rbp-888]
  mov qword ptr [rbp-888], 0
  mov qword ptr [rbp-960], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-968], rax
  mov rdx, [rbp-968]
  mov qword ptr [rdx], 6
  mov rax, [rbp-920]
  mov qword ptr [rbp-920], 0
  mov rdx, [rbp-968]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-952]
  mov qword ptr [rbp-952], 0
  mov rdx, [rbp-968]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-960]
  mov qword ptr [rbp-960], 0
  mov rdx, [rbp-968]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-968]
  mov qword ptr [rbp-968], 0
  jmp .L647
  .L646:
  cmp qword ptr [rbp-80], 5
  jne .L648
  .L646x:
  mov rdx, [rbp-72]
  mov rax, [rdx+8]
  mov qword ptr [rbp-976], rax
  mov rdx, [rbp-72]
  mov rax, [rdx+16]
  mov qword ptr [rbp-984], rax
  mov rdx, [rbp-72]
  mov rax, [rdx+24]
  mov qword ptr [rbp-992], rax
  mov rdx, [rbp-72]
  mov rax, [rdx+32]
  mov qword ptr [rbp-1000], rax
  mov rdx, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov rax, [rdx+40]
  mov qword ptr [rbp-1008], rax
  mov rax, [rbp-992]
  mov qword ptr [rbp-992], 0
  mov qword ptr [rbp-1024], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-1032], rax
  cmp qword ptr [rbp-1032], 1
  jne .L650
  mov rdx, [rbp-1024]
  mov qword ptr [rbp-1024], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-1048], rax
  mov rdx, [rbp-1048]
  mov rax, [rdx]
  mov qword ptr [rbp-1056], rax
  mov rdx, [rbp-1048]
  mov qword ptr [rbp-1048], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-1072], rax
  mov rdx, [rbp-1072]
  mov rax, [rdx]
  mov qword ptr [rbp-1080], rax
  mov rdx, [rbp-1072]
  mov qword ptr [rbp-1072], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-1088], rax
  mov rax, [rbp-1080]
  mov qword ptr [rbp-1080], 0
  mov qword ptr [rbp-1096], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-1104], rax
  cmp qword ptr [rbp-1104], 0
  jne .L652
  call rt_alloc16
  mov qword ptr [rbp-1112], rax
  mov rdx, [rbp-1112]
  mov qword ptr [rdx], 0
  mov rax, [rbp-1112]
  mov qword ptr [rbp-1112], 0
  jmp .L653
  .L652:
  cmp qword ptr [rbp-1104], 1
  jne .L654
  .L652x:
  mov rdx, [rbp-1096]
  mov qword ptr [rbp-1096], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-1120], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-1128], rax
  mov rax, [rbp-24]
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-1136], rax
  mov rax, [rbp-1120]
  mov qword ptr [rbp-1120], 0
  mov qword ptr [rbp-1144], rax
  mov rdi, [rbp-1128]
  mov qword ptr [rbp-1128], 0
  mov rsi, [rbp-1136]
  mov rdx, [rbp-1144]
  mov qword ptr [rbp-1144], 0
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_mapTermScoped
  mov qword ptr [rbp-1152], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1160], rax
  mov rdx, [rbp-1160]
  mov qword ptr [rdx], 1
  mov rax, [rbp-1152]
  mov qword ptr [rbp-1152], 0
  mov rdx, [rbp-1160]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1160]
  mov qword ptr [rbp-1160], 0
  jmp .L655
  .L654:
  call rt_trap_impossible
  .L655:
  .L653:
  mov qword ptr [rbp-1168], rax
  mov rax, [rbp-1088]
  mov qword ptr [rbp-1088], 0
  mov qword ptr [rbp-1176], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-1184], rax
  cmp qword ptr [rbp-1184], 0
  jne .L656
  call rt_alloc16
  mov qword ptr [rbp-1192], rax
  mov rdx, [rbp-1192]
  mov qword ptr [rdx], 0
  mov rax, [rbp-1192]
  mov qword ptr [rbp-1192], 0
  jmp .L657
  .L656:
  cmp qword ptr [rbp-1184], 1
  jne .L658
  .L656x:
  mov rdx, [rbp-1176]
  mov qword ptr [rbp-1176], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-1200], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-1208], rax
  mov rax, [rbp-24]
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
  mov rdx, [rbp-1224]
  mov qword ptr [rbp-1224], 0
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_mapTermScoped
  mov qword ptr [rbp-1232], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1240], rax
  mov rdx, [rbp-1240]
  mov qword ptr [rdx], 1
  mov rax, [rbp-1232]
  mov qword ptr [rbp-1232], 0
  mov rdx, [rbp-1240]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1240]
  mov qword ptr [rbp-1240], 0
  jmp .L659
  .L658:
  call rt_trap_impossible
  .L659:
  .L657:
  mov qword ptr [rbp-1248], rax
  mov rax, [rbp-1056]
  mov qword ptr [rbp-1056], 0
  mov qword ptr [rbp-1256], rax
  mov rax, [rbp-1168]
  mov qword ptr [rbp-1168], 0
  mov qword ptr [rbp-1264], rax
  mov rax, [rbp-1248]
  mov qword ptr [rbp-1248], 0
  mov qword ptr [rbp-1272], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1280], rax
  mov rax, [rbp-1264]
  mov qword ptr [rbp-1264], 0
  mov rdx, [rbp-1280]
  mov qword ptr [rdx], rax
  mov rax, [rbp-1272]
  mov qword ptr [rbp-1272], 0
  mov rdx, [rbp-1280]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1280]
  mov qword ptr [rbp-1280], 0
  mov qword ptr [rbp-1288], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1296], rax
  mov rax, [rbp-1256]
  mov qword ptr [rbp-1256], 0
  mov rdx, [rbp-1296]
  mov qword ptr [rdx], rax
  mov rax, [rbp-1288]
  mov qword ptr [rbp-1288], 0
  mov rdx, [rbp-1296]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1296]
  mov qword ptr [rbp-1296], 0
  mov qword ptr [rbp-1304], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1312], rax
  mov rdx, [rbp-1312]
  mov qword ptr [rdx], 1
  mov rax, [rbp-1304]
  mov qword ptr [rbp-1304], 0
  mov rdx, [rbp-1312]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1312]
  mov qword ptr [rbp-1312], 0
  jmp .L651
  .L650:
  cmp qword ptr [rbp-1032], 0
  jne .L660
  .L650x:
  call rt_alloc16
  mov qword ptr [rbp-1320], rax
  mov rdx, [rbp-1320]
  mov qword ptr [rdx], 0
  mov rax, [rbp-1320]
  mov qword ptr [rbp-1320], 0
  jmp .L661
  .L660:
  call rt_trap_impossible
  .L661:
  .L651:
  mov qword ptr [rbp-1328], rax
  mov rax, [rbp-976]
  mov qword ptr [rbp-976], 0
  mov qword ptr [rbp-1336], rax
  mov rax, [rbp-984]
  mov qword ptr [rbp-984], 0
  mov qword ptr [rbp-1344], rax
  mov rax, [rbp-1328]
  mov qword ptr [rbp-1328], 0
  mov qword ptr [rbp-1352], rax
  mov rax, [rbp-1000]
  mov qword ptr [rbp-1000], 0
  mov qword ptr [rbp-1360], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-1368], rax
  mov rax, [rbp-24]
  add rax, 1
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-1376], rax
  mov rax, [rbp-1008]
  mov qword ptr [rbp-1008], 0
  mov qword ptr [rbp-1384], rax
  mov rdi, [rbp-1368]
  mov qword ptr [rbp-1368], 0
  mov rsi, [rbp-1376]
  mov rdx, [rbp-1384]
  mov qword ptr [rbp-1384], 0
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_mapTermScoped
  mov qword ptr [rbp-1392], rax
  mov rdi, 48
  call rt_alloc_fast
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-1400], rax
  mov rdx, [rbp-1400]
  mov qword ptr [rdx], 5
  mov rax, [rbp-1336]
  mov qword ptr [rbp-1336], 0
  mov rdx, [rbp-1400]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1344]
  mov qword ptr [rbp-1344], 0
  mov rdx, [rbp-1400]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-1352]
  mov qword ptr [rbp-1352], 0
  mov rdx, [rbp-1400]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-1360]
  mov qword ptr [rbp-1360], 0
  mov rdx, [rbp-1400]
  mov qword ptr [rdx+32], rax
  mov rax, [rbp-1392]
  mov qword ptr [rbp-1392], 0
  mov rdx, [rbp-1400]
  mov qword ptr [rdx+40], rax
  mov rax, [rbp-1400]
  mov qword ptr [rbp-1400], 0
  jmp .L649
  .L648:
  cmp qword ptr [rbp-80], 4
  jne .L662
  .L648x:
  mov rdx, [rbp-72]
  mov rax, [rdx+8]
  mov qword ptr [rbp-1408], rax
  mov rdx, [rbp-72]
  mov rax, [rdx+16]
  mov qword ptr [rbp-1416], rax
  mov rdx, [rbp-72]
  mov rax, [rdx+24]
  mov qword ptr [rbp-1424], rax
  mov rdx, [rbp-72]
  mov rax, [rdx+32]
  mov qword ptr [rbp-1432], rax
  mov rdx, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov rax, [rdx+40]
  mov qword ptr [rbp-1440], rax
  mov rax, [rbp-1408]
  mov qword ptr [rbp-1408], 0
  mov qword ptr [rbp-1448], rax
  mov rax, [rbp-1416]
  mov qword ptr [rbp-1456], rax
  mov rax, [rbp-1424]
  mov qword ptr [rbp-1424], 0
  mov qword ptr [rbp-1464], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-1472], rax
  mov rax, [rbp-24]
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-1480], rax
  mov rax, [rbp-1432]
  mov qword ptr [rbp-1432], 0
  mov qword ptr [rbp-1488], rax
  mov rdi, [rbp-1472]
  mov qword ptr [rbp-1472], 0
  mov rsi, [rbp-1480]
  mov rdx, [rbp-1488]
  mov qword ptr [rbp-1488], 0
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_mapTermScoped
  mov qword ptr [rbp-1496], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-1504], rax
  mov rax, [rbp-24]
  add rax, 1
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-1512], rax
  mov rax, [rbp-1440]
  mov qword ptr [rbp-1440], 0
  mov qword ptr [rbp-1520], rax
  mov rdi, [rbp-1504]
  mov qword ptr [rbp-1504], 0
  mov rsi, [rbp-1512]
  mov rdx, [rbp-1520]
  mov qword ptr [rbp-1520], 0
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_mapTermScoped
  mov qword ptr [rbp-1528], rax
  mov rdi, 48
  call rt_alloc_fast
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-1536], rax
  mov rdx, [rbp-1536]
  mov qword ptr [rdx], 4
  mov rax, [rbp-1448]
  mov qword ptr [rbp-1448], 0
  mov rdx, [rbp-1536]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1456]
  mov rdx, [rbp-1536]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-1464]
  mov qword ptr [rbp-1464], 0
  mov rdx, [rbp-1536]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-1496]
  mov qword ptr [rbp-1496], 0
  mov rdx, [rbp-1536]
  mov qword ptr [rdx+32], rax
  mov rax, [rbp-1528]
  mov qword ptr [rbp-1528], 0
  mov rdx, [rbp-1536]
  mov qword ptr [rdx+40], rax
  mov rax, [rbp-1536]
  mov qword ptr [rbp-1536], 0
  jmp .L663
  .L662:
  cmp qword ptr [rbp-80], 3
  jne .L664
  .L662x:
  mov rdx, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-1552], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1560], rax
  mov rdx, [rbp-1560]
  mov qword ptr [rdx], 3
  mov rax, [rbp-1552]
  mov rdx, [rbp-1560]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1560]
  mov qword ptr [rbp-1560], 0
  jmp .L665
  .L664:
  cmp qword ptr [rbp-80], 2
  jne .L666
  .L664x:
  mov rdx, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-1576], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1584], rax
  mov rdx, [rbp-1584]
  mov qword ptr [rdx], 2
  mov rax, [rbp-1576]
  mov qword ptr [rbp-1576], 0
  mov rdx, [rbp-1584]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1584]
  mov qword ptr [rbp-1584], 0
  jmp .L667
  .L666:
  cmp qword ptr [rbp-80], 1
  jne .L668
  .L666x:
  mov rdx, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-1600], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1608], rax
  mov rdx, [rbp-1608]
  mov qword ptr [rdx], 1
  mov rax, [rbp-1600]
  mov rdx, [rbp-1608]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1608]
  mov qword ptr [rbp-1608], 0
  jmp .L669
  .L668:
  cmp qword ptr [rbp-80], 0
  jne .L670
  .L668x:
  mov rdx, [rbp-72]
  mov rax, [rdx+8]
  mov qword ptr [rbp-1616], rax
  mov rdx, [rbp-72]
  mov rax, [rdx+16]
  mov qword ptr [rbp-1624], rax
  mov rdx, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov rax, [rdx+24]
  mov qword ptr [rbp-1632], rax
  xor rax, rax
  mov r11, [rbp-1624]
  mov r10, [rbp-56]
  mov r8, [rbp-24]
  add r10, r8
  shl r10, 1
  sar r10, 1
  cmp r11, r10
  sete al
  test rax, rax
  je .L672
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], 0
  jmp .L673
  .L672:
  mov rax, [rbp-1616]
  mov qword ptr [rbp-1616], 0
  mov qword ptr [rbp-1640], rax
  mov rax, [rbp-1624]
  mov qword ptr [rbp-1648], rax
  mov rax, [rbp-1632]
  mov qword ptr [rbp-1632], 0
  mov qword ptr [rbp-1656], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-1664], rax
  mov rdx, [rbp-1664]
  mov qword ptr [rdx], 0
  mov rax, [rbp-1640]
  mov qword ptr [rbp-1640], 0
  mov rdx, [rbp-1664]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1648]
  mov rdx, [rbp-1664]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-1656]
  mov qword ptr [rbp-1656], 0
  mov rdx, [rbp-1664]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-1664]
  .L673:
  jmp .L671
  .L670:
  call rt_trap_impossible
  .L671:
  .L669:
  .L667:
  .L665:
  .L663:
  .L649:
  .L647:
  .L644:
  .L641:
  .L638:
  .L636:
  .L634:
  .L631:
  .L629:
  .L627:
  .L625:
  .L623:
  .L621:
  jmp .L619
  .L618:
  cmp qword ptr [rbp-48], 0
  jne .L674
  .L618x:
  mov rdx, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-1672], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-1680], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-1688], rax
  cmp qword ptr [rbp-1688], 16
  jne .L676
  mov rdx, [rbp-1680]
  mov qword ptr [rbp-1680], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-1704], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1712], rax
  mov rdx, [rbp-1712]
  mov qword ptr [rdx], 16
  mov rax, [rbp-1704]
  mov qword ptr [rbp-1704], 0
  mov rdx, [rbp-1712]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1712]
  mov qword ptr [rbp-1712], 0
  jmp .L677
  .L676:
  cmp qword ptr [rbp-1688], 15
  jne .L678
  .L676x:
  mov rdx, [rbp-1680]
  mov rax, [rdx+8]
  mov qword ptr [rbp-1720], rax
  mov rdx, [rbp-1680]
  mov rax, [rdx+16]
  mov qword ptr [rbp-1728], rax
  mov rdx, [rbp-1680]
  mov qword ptr [rbp-1680], 0
  mov rax, [rdx+24]
  mov qword ptr [rbp-1736], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-1744], rax
  mov rax, [rbp-24]
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-1752], rax
  mov rax, [rbp-1720]
  mov qword ptr [rbp-1720], 0
  mov qword ptr [rbp-1760], rax
  mov rdi, [rbp-1744]
  mov qword ptr [rbp-1744], 0
  mov rsi, [rbp-1752]
  mov rdx, [rbp-1760]
  mov qword ptr [rbp-1760], 0
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_mapTermScoped
  mov qword ptr [rbp-1768], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-1776], rax
  mov rax, [rbp-24]
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-1784], rax
  mov rax, [rbp-1728]
  mov qword ptr [rbp-1728], 0
  mov qword ptr [rbp-1792], rax
  mov rdi, [rbp-1776]
  mov qword ptr [rbp-1776], 0
  mov rsi, [rbp-1784]
  mov rdx, [rbp-1792]
  mov qword ptr [rbp-1792], 0
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_mapTermScoped
  mov qword ptr [rbp-1800], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-1808], rax
  mov rax, [rbp-24]
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-1816], rax
  mov rax, [rbp-1736]
  mov qword ptr [rbp-1736], 0
  mov qword ptr [rbp-1824], rax
  mov rdi, [rbp-1808]
  mov qword ptr [rbp-1808], 0
  mov rsi, [rbp-1816]
  mov rdx, [rbp-1824]
  mov qword ptr [rbp-1824], 0
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_mapTermScoped
  mov qword ptr [rbp-1832], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-1840], rax
  mov rdx, [rbp-1840]
  mov qword ptr [rdx], 15
  mov rax, [rbp-1768]
  mov qword ptr [rbp-1768], 0
  mov rdx, [rbp-1840]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1800]
  mov qword ptr [rbp-1800], 0
  mov rdx, [rbp-1840]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-1832]
  mov qword ptr [rbp-1832], 0
  mov rdx, [rbp-1840]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-1840]
  mov qword ptr [rbp-1840], 0
  jmp .L679
  .L678:
  cmp qword ptr [rbp-1688], 14
  jne .L680
  .L678x:
  mov rdx, [rbp-1680]
  mov qword ptr [rbp-1680], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-1856], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1864], rax
  mov rdx, [rbp-1864]
  mov qword ptr [rdx], 14
  mov rax, [rbp-1856]
  mov rdx, [rbp-1864]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1864]
  mov qword ptr [rbp-1864], 0
  jmp .L681
  .L680:
  cmp qword ptr [rbp-1688], 13
  jne .L682
  .L680x:
  mov rdx, [rbp-1680]
  mov qword ptr [rbp-1680], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-1880], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1888], rax
  mov rdx, [rbp-1888]
  mov qword ptr [rdx], 13
  mov rax, [rbp-1880]
  mov qword ptr [rbp-1880], 0
  mov rdx, [rbp-1888]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1888]
  mov qword ptr [rbp-1888], 0
  jmp .L683
  .L682:
  cmp qword ptr [rbp-1688], 12
  jne .L684
  .L682x:
  mov rdx, [rbp-1680]
  mov qword ptr [rbp-1680], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-1904], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1912], rax
  mov rdx, [rbp-1912]
  mov qword ptr [rdx], 12
  mov rax, [rbp-1904]
  mov rdx, [rbp-1912]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1912]
  mov qword ptr [rbp-1912], 0
  jmp .L685
  .L684:
  cmp qword ptr [rbp-1688], 9
  jne .L686
  .L684x:
  mov rdx, [rbp-1680]
  mov rax, [rdx+8]
  mov qword ptr [rbp-1920], rax
  mov rdx, [rbp-1680]
  mov qword ptr [rbp-1680], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-1928], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-1936], rax
  mov rax, [rbp-24]
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-1944], rax
  mov rax, [rbp-1920]
  mov qword ptr [rbp-1920], 0
  mov qword ptr [rbp-1952], rax
  mov rdi, [rbp-1936]
  mov qword ptr [rbp-1936], 0
  mov rsi, [rbp-1944]
  mov rdx, [rbp-1952]
  mov qword ptr [rbp-1952], 0
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_mapTermScoped
  mov qword ptr [rbp-1960], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-1968], rax
  lea rax, [rip + vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_mapTermScoped_lam688]
  mov rdx, [rbp-1968]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-1968]
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov rdx, [rbp-1968]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-24]
  mov rdx, [rbp-1968]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-1968]
  mov qword ptr [rbp-1968], 0
  mov qword ptr [rbp-1976], rax
  mov rax, [rbp-1928]
  mov qword ptr [rbp-1928], 0
  mov qword ptr [rbp-1984], rax
  mov rdi, [rbp-1976]
  mov qword ptr [rbp-1976], 0
  mov rsi, [rbp-1984]
  mov qword ptr [rbp-1984], 0
  call vuna_Base_x46_Data_x46_List_x46_map
  mov qword ptr [rbp-1992], rax
  call rt_alloc32
  mov qword ptr [rbp-2000], rax
  mov rdx, [rbp-2000]
  mov qword ptr [rdx], 9
  mov rax, [rbp-1960]
  mov qword ptr [rbp-1960], 0
  mov rdx, [rbp-2000]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1992]
  mov qword ptr [rbp-1992], 0
  mov rdx, [rbp-2000]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-2000]
  mov qword ptr [rbp-2000], 0
  jmp .L687
  .L686:
  cmp qword ptr [rbp-1688], 11
  jne .L689
  .L686x:
  mov rdx, [rbp-1680]
  mov rax, [rdx+8]
  mov qword ptr [rbp-2008], rax
  mov rdx, [rbp-1680]
  mov rax, [rdx+16]
  mov qword ptr [rbp-2016], rax
  mov rdx, [rbp-1680]
  mov rax, [rdx+24]
  mov qword ptr [rbp-2024], rax
  mov rdx, [rbp-1680]
  mov rax, [rdx+32]
  mov qword ptr [rbp-2032], rax
  mov rdx, [rbp-1680]
  mov qword ptr [rbp-1680], 0
  mov rax, [rdx+40]
  mov qword ptr [rbp-2040], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-2048], rax
  mov rax, [rbp-24]
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-2056], rax
  mov rax, [rbp-2008]
  mov qword ptr [rbp-2008], 0
  mov qword ptr [rbp-2064], rax
  mov rdi, [rbp-2048]
  mov qword ptr [rbp-2048], 0
  mov rsi, [rbp-2056]
  mov rdx, [rbp-2064]
  mov qword ptr [rbp-2064], 0
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_mapTermScoped
  mov qword ptr [rbp-2072], rax
  mov rax, [rbp-2016]
  mov qword ptr [rbp-2016], 0
  mov qword ptr [rbp-2080], rax
  mov rax, [rbp-2024]
  mov qword ptr [rbp-2088], rax
  mov rax, [rbp-2032]
  mov qword ptr [rbp-2032], 0
  mov qword ptr [rbp-2096], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-2104], rax
  mov rax, [rbp-24]
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-2112], rax
  mov rdi, [rbp-2024]
  mov qword ptr [rbp-2024], 0
  call vuna_Base_x46_Data_x46_List_x46_lengthInt
  mov qword ptr [rbp-2120], rax
  mov rdi, [rbp-2120]
  mov qword ptr [rbp-2120], 0
  call rt_nat_from_int
  mov qword ptr [rbp-2128], rax
  mov rdi, [rbp-2128]
  call rt_nat_to_int
  mov qword ptr [rbp-2136], rax
  mov rdi, [rbp-2112]
  mov rsi, [rbp-2136]
  call rt_add
  mov qword ptr [rbp-2144], rax
  mov rax, [rbp-2040]
  mov qword ptr [rbp-2040], 0
  mov qword ptr [rbp-2152], rax
  mov rdi, [rbp-2104]
  mov qword ptr [rbp-2104], 0
  mov rsi, [rbp-2144]
  mov rdx, [rbp-2152]
  mov qword ptr [rbp-2152], 0
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_mapTermScoped
  mov qword ptr [rbp-2160], rax
  mov rdi, 48
  call rt_alloc_fast
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-2168], rax
  mov rdx, [rbp-2168]
  mov qword ptr [rdx], 11
  mov rax, [rbp-2072]
  mov qword ptr [rbp-2072], 0
  mov rdx, [rbp-2168]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-2080]
  mov qword ptr [rbp-2080], 0
  mov rdx, [rbp-2168]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-2088]
  mov qword ptr [rbp-2088], 0
  mov rdx, [rbp-2168]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-2096]
  mov qword ptr [rbp-2096], 0
  mov rdx, [rbp-2168]
  mov qword ptr [rdx+32], rax
  mov rax, [rbp-2160]
  mov qword ptr [rbp-2160], 0
  mov rdx, [rbp-2168]
  mov qword ptr [rdx+40], rax
  mov rax, [rbp-2168]
  mov qword ptr [rbp-2168], 0
  jmp .L690
  .L689:
  cmp qword ptr [rbp-1688], 10
  jne .L691
  .L689x:
  mov rdx, [rbp-1680]
  mov rax, [rdx+8]
  mov qword ptr [rbp-2176], rax
  mov rdx, [rbp-1680]
  mov rax, [rdx+16]
  mov qword ptr [rbp-2184], rax
  mov rdx, [rbp-1680]
  mov rax, [rdx+24]
  mov qword ptr [rbp-2192], rax
  mov rdx, [rbp-1680]
  mov rax, [rdx+32]
  mov qword ptr [rbp-2200], rax
  mov rdx, [rbp-1680]
  mov qword ptr [rbp-1680], 0
  mov rax, [rdx+40]
  mov qword ptr [rbp-2208], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-2216], rax
  mov rax, [rbp-24]
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-2224], rax
  mov rax, [rbp-2176]
  mov qword ptr [rbp-2176], 0
  mov qword ptr [rbp-2232], rax
  mov rdi, [rbp-2216]
  mov qword ptr [rbp-2216], 0
  mov rsi, [rbp-2224]
  mov rdx, [rbp-2232]
  mov qword ptr [rbp-2232], 0
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_mapTermScoped
  mov qword ptr [rbp-2240], rax
  mov rax, [rbp-2184]
  mov qword ptr [rbp-2184], 0
  mov qword ptr [rbp-2248], rax
  mov rax, [rbp-2192]
  mov qword ptr [rbp-2192], 0
  mov qword ptr [rbp-2256], rax
  mov rax, [rbp-2200]
  mov qword ptr [rbp-2264], rax
  mov rax, [rbp-2208]
  mov qword ptr [rbp-2272], rax
  mov rdi, 48
  call rt_alloc_fast
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-2280], rax
  mov rdx, [rbp-2280]
  mov qword ptr [rdx], 10
  mov rax, [rbp-2240]
  mov qword ptr [rbp-2240], 0
  mov rdx, [rbp-2280]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-2248]
  mov qword ptr [rbp-2248], 0
  mov rdx, [rbp-2280]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-2256]
  mov qword ptr [rbp-2256], 0
  mov rdx, [rbp-2280]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-2264]
  mov rdx, [rbp-2280]
  mov qword ptr [rdx+32], rax
  mov rax, [rbp-2272]
  mov rdx, [rbp-2280]
  mov qword ptr [rdx+40], rax
  mov rax, [rbp-2280]
  mov qword ptr [rbp-2280], 0
  jmp .L692
  .L691:
  cmp qword ptr [rbp-1688], 17
  jne .L693
  .L691x:
  mov rdx, [rbp-1680]
  mov rax, [rdx+8]
  mov qword ptr [rbp-2288], rax
  mov rdx, [rbp-1680]
  mov qword ptr [rbp-1680], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-2296], rax
  mov rax, [rbp-2288]
  mov qword ptr [rbp-2288], 0
  mov qword ptr [rbp-2304], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-2312], rax
  lea rax, [rip + vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_mapTermScoped_lam695]
  mov rdx, [rbp-2312]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-2312]
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov rdx, [rbp-2312]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-24]
  mov rdx, [rbp-2312]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-2312]
  mov qword ptr [rbp-2312], 0
  mov qword ptr [rbp-2320], rax
  mov rax, [rbp-2296]
  mov qword ptr [rbp-2296], 0
  mov qword ptr [rbp-2328], rax
  mov rdi, [rbp-2320]
  mov qword ptr [rbp-2320], 0
  mov rsi, [rbp-2328]
  mov qword ptr [rbp-2328], 0
  call vuna_Base_x46_Data_x46_List_x46_map
  mov qword ptr [rbp-2336], rax
  call rt_alloc32
  mov qword ptr [rbp-2344], rax
  mov rdx, [rbp-2344]
  mov qword ptr [rdx], 17
  mov rax, [rbp-2304]
  mov qword ptr [rbp-2304], 0
  mov rdx, [rbp-2344]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-2336]
  mov qword ptr [rbp-2336], 0
  mov rdx, [rbp-2344]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-2344]
  mov qword ptr [rbp-2344], 0
  jmp .L694
  .L693:
  cmp qword ptr [rbp-1688], 8
  jne .L696
  .L693x:
  mov rdx, [rbp-1680]
  mov rax, [rdx+8]
  mov qword ptr [rbp-2352], rax
  mov rdx, [rbp-1680]
  mov qword ptr [rbp-1680], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-2360], rax
  mov rax, [rbp-2352]
  mov qword ptr [rbp-2352], 0
  mov qword ptr [rbp-2368], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-2376], rax
  lea rax, [rip + vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_mapTermScoped_lam698]
  mov rdx, [rbp-2376]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-2376]
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov rdx, [rbp-2376]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-24]
  mov rdx, [rbp-2376]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-2376]
  mov qword ptr [rbp-2376], 0
  mov qword ptr [rbp-2384], rax
  mov rax, [rbp-2360]
  mov qword ptr [rbp-2360], 0
  mov qword ptr [rbp-2392], rax
  mov rdi, [rbp-2384]
  mov qword ptr [rbp-2384], 0
  mov rsi, [rbp-2392]
  mov qword ptr [rbp-2392], 0
  call vuna_Base_x46_Data_x46_List_x46_map
  mov qword ptr [rbp-2400], rax
  call rt_alloc32
  mov qword ptr [rbp-2408], rax
  mov rdx, [rbp-2408]
  mov qword ptr [rdx], 8
  mov rax, [rbp-2368]
  mov qword ptr [rbp-2368], 0
  mov rdx, [rbp-2408]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-2400]
  mov qword ptr [rbp-2400], 0
  mov rdx, [rbp-2408]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-2408]
  mov qword ptr [rbp-2408], 0
  jmp .L697
  .L696:
  cmp qword ptr [rbp-1688], 7
  jne .L699
  .L696x:
  mov rdx, [rbp-1680]
  mov rax, [rdx+8]
  mov qword ptr [rbp-2416], rax
  mov rdx, [rbp-1680]
  mov qword ptr [rbp-1680], 0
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
  lea rax, [rip + vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_mapTermScoped_lam701]
  mov rdx, [rbp-2440]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-2440]
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov rdx, [rbp-2440]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-24]
  mov rdx, [rbp-2440]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-2440]
  mov qword ptr [rbp-2440], 0
  mov qword ptr [rbp-2448], rax
  mov rax, [rbp-2424]
  mov qword ptr [rbp-2424], 0
  mov qword ptr [rbp-2456], rax
  mov rdi, [rbp-2448]
  mov qword ptr [rbp-2448], 0
  mov rsi, [rbp-2456]
  mov qword ptr [rbp-2456], 0
  call vuna_Base_x46_Data_x46_List_x46_map
  mov qword ptr [rbp-2464], rax
  call rt_alloc32
  mov qword ptr [rbp-2472], rax
  mov rdx, [rbp-2472]
  mov qword ptr [rdx], 7
  mov rax, [rbp-2432]
  mov qword ptr [rbp-2432], 0
  mov rdx, [rbp-2472]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-2464]
  mov qword ptr [rbp-2464], 0
  mov rdx, [rbp-2472]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-2472]
  mov qword ptr [rbp-2472], 0
  jmp .L700
  .L699:
  cmp qword ptr [rbp-1688], 6
  jne .L702
  .L699x:
  mov rdx, [rbp-1680]
  mov rax, [rdx+8]
  mov qword ptr [rbp-2480], rax
  mov rdx, [rbp-1680]
  mov rax, [rdx+16]
  mov qword ptr [rbp-2488], rax
  mov rdx, [rbp-1680]
  mov qword ptr [rbp-1680], 0
  mov rax, [rdx+24]
  mov qword ptr [rbp-2496], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-2504], rax
  mov rax, [rbp-24]
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-2512], rax
  mov rax, [rbp-2480]
  mov qword ptr [rbp-2480], 0
  mov qword ptr [rbp-2520], rax
  mov rdi, [rbp-2504]
  mov qword ptr [rbp-2504], 0
  mov rsi, [rbp-2512]
  mov rdx, [rbp-2520]
  mov qword ptr [rbp-2520], 0
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_mapTermScoped
  mov qword ptr [rbp-2528], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-2536], rax
  mov rax, [rbp-24]
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-2544], rax
  mov rax, [rbp-2488]
  mov qword ptr [rbp-2488], 0
  mov qword ptr [rbp-2552], rax
  mov rdi, [rbp-2536]
  mov qword ptr [rbp-2536], 0
  mov rsi, [rbp-2544]
  mov rdx, [rbp-2552]
  mov qword ptr [rbp-2552], 0
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_mapTermScoped
  mov qword ptr [rbp-2560], rax
  mov rax, [rbp-2496]
  mov qword ptr [rbp-2496], 0
  mov qword ptr [rbp-2568], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-2576], rax
  mov rdx, [rbp-2576]
  mov qword ptr [rdx], 6
  mov rax, [rbp-2528]
  mov qword ptr [rbp-2528], 0
  mov rdx, [rbp-2576]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-2560]
  mov qword ptr [rbp-2560], 0
  mov rdx, [rbp-2576]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-2568]
  mov qword ptr [rbp-2568], 0
  mov rdx, [rbp-2576]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-2576]
  mov qword ptr [rbp-2576], 0
  jmp .L703
  .L702:
  cmp qword ptr [rbp-1688], 5
  jne .L704
  .L702x:
  mov rdx, [rbp-1680]
  mov rax, [rdx+8]
  mov qword ptr [rbp-2584], rax
  mov rdx, [rbp-1680]
  mov rax, [rdx+16]
  mov qword ptr [rbp-2592], rax
  mov rdx, [rbp-1680]
  mov rax, [rdx+24]
  mov qword ptr [rbp-2600], rax
  mov rdx, [rbp-1680]
  mov rax, [rdx+32]
  mov qword ptr [rbp-2608], rax
  mov rdx, [rbp-1680]
  mov qword ptr [rbp-1680], 0
  mov rax, [rdx+40]
  mov qword ptr [rbp-2616], rax
  mov rax, [rbp-2600]
  mov qword ptr [rbp-2600], 0
  mov qword ptr [rbp-2632], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-2640], rax
  cmp qword ptr [rbp-2640], 1
  jne .L706
  mov rdx, [rbp-2632]
  mov qword ptr [rbp-2632], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-2656], rax
  mov rdx, [rbp-2656]
  mov rax, [rdx]
  mov qword ptr [rbp-2664], rax
  mov rdx, [rbp-2656]
  mov qword ptr [rbp-2656], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-2680], rax
  mov rdx, [rbp-2680]
  mov rax, [rdx]
  mov qword ptr [rbp-2688], rax
  mov rdx, [rbp-2680]
  mov qword ptr [rbp-2680], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-2696], rax
  mov rax, [rbp-2688]
  mov qword ptr [rbp-2688], 0
  mov qword ptr [rbp-2704], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-2712], rax
  cmp qword ptr [rbp-2712], 0
  jne .L708
  call rt_alloc16
  mov qword ptr [rbp-2720], rax
  mov rdx, [rbp-2720]
  mov qword ptr [rdx], 0
  mov rax, [rbp-2720]
  mov qword ptr [rbp-2720], 0
  jmp .L709
  .L708:
  cmp qword ptr [rbp-2712], 1
  jne .L710
  .L708x:
  mov rdx, [rbp-2704]
  mov qword ptr [rbp-2704], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-2728], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-2736], rax
  mov rax, [rbp-24]
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-2744], rax
  mov rax, [rbp-2728]
  mov qword ptr [rbp-2728], 0
  mov qword ptr [rbp-2752], rax
  mov rdi, [rbp-2736]
  mov qword ptr [rbp-2736], 0
  mov rsi, [rbp-2744]
  mov rdx, [rbp-2752]
  mov qword ptr [rbp-2752], 0
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_mapTermScoped
  mov qword ptr [rbp-2760], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-2768], rax
  mov rdx, [rbp-2768]
  mov qword ptr [rdx], 1
  mov rax, [rbp-2760]
  mov qword ptr [rbp-2760], 0
  mov rdx, [rbp-2768]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-2768]
  mov qword ptr [rbp-2768], 0
  jmp .L711
  .L710:
  call rt_trap_impossible
  .L711:
  .L709:
  mov qword ptr [rbp-2776], rax
  mov rax, [rbp-2696]
  mov qword ptr [rbp-2696], 0
  mov qword ptr [rbp-2784], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-2792], rax
  cmp qword ptr [rbp-2792], 0
  jne .L712
  call rt_alloc16
  mov qword ptr [rbp-2800], rax
  mov rdx, [rbp-2800]
  mov qword ptr [rdx], 0
  mov rax, [rbp-2800]
  mov qword ptr [rbp-2800], 0
  jmp .L713
  .L712:
  cmp qword ptr [rbp-2792], 1
  jne .L714
  .L712x:
  mov rdx, [rbp-2784]
  mov qword ptr [rbp-2784], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-2808], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-2816], rax
  mov rax, [rbp-24]
  add rax, 1
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-2824], rax
  mov rax, [rbp-2808]
  mov qword ptr [rbp-2808], 0
  mov qword ptr [rbp-2832], rax
  mov rdi, [rbp-2816]
  mov qword ptr [rbp-2816], 0
  mov rsi, [rbp-2824]
  mov rdx, [rbp-2832]
  mov qword ptr [rbp-2832], 0
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_mapTermScoped
  mov qword ptr [rbp-2840], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-2848], rax
  mov rdx, [rbp-2848]
  mov qword ptr [rdx], 1
  mov rax, [rbp-2840]
  mov qword ptr [rbp-2840], 0
  mov rdx, [rbp-2848]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-2848]
  mov qword ptr [rbp-2848], 0
  jmp .L715
  .L714:
  call rt_trap_impossible
  .L715:
  .L713:
  mov qword ptr [rbp-2856], rax
  mov rax, [rbp-2664]
  mov qword ptr [rbp-2664], 0
  mov qword ptr [rbp-2864], rax
  mov rax, [rbp-2776]
  mov qword ptr [rbp-2776], 0
  mov qword ptr [rbp-2872], rax
  mov rax, [rbp-2856]
  mov qword ptr [rbp-2856], 0
  mov qword ptr [rbp-2880], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-2888], rax
  mov rax, [rbp-2872]
  mov qword ptr [rbp-2872], 0
  mov rdx, [rbp-2888]
  mov qword ptr [rdx], rax
  mov rax, [rbp-2880]
  mov qword ptr [rbp-2880], 0
  mov rdx, [rbp-2888]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-2888]
  mov qword ptr [rbp-2888], 0
  mov qword ptr [rbp-2896], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-2904], rax
  mov rax, [rbp-2864]
  mov qword ptr [rbp-2864], 0
  mov rdx, [rbp-2904]
  mov qword ptr [rdx], rax
  mov rax, [rbp-2896]
  mov qword ptr [rbp-2896], 0
  mov rdx, [rbp-2904]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-2904]
  mov qword ptr [rbp-2904], 0
  mov qword ptr [rbp-2912], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-2920], rax
  mov rdx, [rbp-2920]
  mov qword ptr [rdx], 1
  mov rax, [rbp-2912]
  mov qword ptr [rbp-2912], 0
  mov rdx, [rbp-2920]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-2920]
  mov qword ptr [rbp-2920], 0
  jmp .L707
  .L706:
  cmp qword ptr [rbp-2640], 0
  jne .L716
  .L706x:
  call rt_alloc16
  mov qword ptr [rbp-2928], rax
  mov rdx, [rbp-2928]
  mov qword ptr [rdx], 0
  mov rax, [rbp-2928]
  mov qword ptr [rbp-2928], 0
  jmp .L717
  .L716:
  call rt_trap_impossible
  .L717:
  .L707:
  mov qword ptr [rbp-2936], rax
  mov rax, [rbp-2584]
  mov qword ptr [rbp-2584], 0
  mov qword ptr [rbp-2944], rax
  mov rax, [rbp-2592]
  mov qword ptr [rbp-2592], 0
  mov qword ptr [rbp-2952], rax
  mov rax, [rbp-2936]
  mov qword ptr [rbp-2936], 0
  mov qword ptr [rbp-2960], rax
  mov rax, [rbp-2608]
  mov qword ptr [rbp-2608], 0
  mov qword ptr [rbp-2968], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-2976], rax
  mov rax, [rbp-24]
  add rax, 1
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-2984], rax
  mov rax, [rbp-2616]
  mov qword ptr [rbp-2616], 0
  mov qword ptr [rbp-2992], rax
  mov rdi, [rbp-2976]
  mov qword ptr [rbp-2976], 0
  mov rsi, [rbp-2984]
  mov rdx, [rbp-2992]
  mov qword ptr [rbp-2992], 0
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_mapTermScoped
  mov qword ptr [rbp-3000], rax
  mov rdi, 48
  call rt_alloc_fast
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-3008], rax
  mov rdx, [rbp-3008]
  mov qword ptr [rdx], 5
  mov rax, [rbp-2944]
  mov qword ptr [rbp-2944], 0
  mov rdx, [rbp-3008]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-2952]
  mov qword ptr [rbp-2952], 0
  mov rdx, [rbp-3008]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-2960]
  mov qword ptr [rbp-2960], 0
  mov rdx, [rbp-3008]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-2968]
  mov qword ptr [rbp-2968], 0
  mov rdx, [rbp-3008]
  mov qword ptr [rdx+32], rax
  mov rax, [rbp-3000]
  mov qword ptr [rbp-3000], 0
  mov rdx, [rbp-3008]
  mov qword ptr [rdx+40], rax
  mov rax, [rbp-3008]
  mov qword ptr [rbp-3008], 0
  jmp .L705
  .L704:
  cmp qword ptr [rbp-1688], 4
  jne .L718
  .L704x:
  mov rdx, [rbp-1680]
  mov rax, [rdx+8]
  mov qword ptr [rbp-3016], rax
  mov rdx, [rbp-1680]
  mov rax, [rdx+16]
  mov qword ptr [rbp-3024], rax
  mov rdx, [rbp-1680]
  mov rax, [rdx+24]
  mov qword ptr [rbp-3032], rax
  mov rdx, [rbp-1680]
  mov rax, [rdx+32]
  mov qword ptr [rbp-3040], rax
  mov rdx, [rbp-1680]
  mov qword ptr [rbp-1680], 0
  mov rax, [rdx+40]
  mov qword ptr [rbp-3048], rax
  mov rax, [rbp-3016]
  mov qword ptr [rbp-3016], 0
  mov qword ptr [rbp-3056], rax
  mov rax, [rbp-3024]
  mov qword ptr [rbp-3064], rax
  mov rax, [rbp-3032]
  mov qword ptr [rbp-3032], 0
  mov qword ptr [rbp-3072], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-3080], rax
  mov rax, [rbp-24]
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-3088], rax
  mov rax, [rbp-3040]
  mov qword ptr [rbp-3040], 0
  mov qword ptr [rbp-3096], rax
  mov rdi, [rbp-3080]
  mov qword ptr [rbp-3080], 0
  mov rsi, [rbp-3088]
  mov rdx, [rbp-3096]
  mov qword ptr [rbp-3096], 0
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_mapTermScoped
  mov qword ptr [rbp-3104], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-3112], rax
  mov rax, [rbp-24]
  add rax, 1
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-3120], rax
  mov rax, [rbp-3048]
  mov qword ptr [rbp-3048], 0
  mov qword ptr [rbp-3128], rax
  mov rdi, [rbp-3112]
  mov qword ptr [rbp-3112], 0
  mov rsi, [rbp-3120]
  mov rdx, [rbp-3128]
  mov qword ptr [rbp-3128], 0
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_mapTermScoped
  mov qword ptr [rbp-3136], rax
  mov rdi, 48
  call rt_alloc_fast
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-3144], rax
  mov rdx, [rbp-3144]
  mov qword ptr [rdx], 4
  mov rax, [rbp-3056]
  mov qword ptr [rbp-3056], 0
  mov rdx, [rbp-3144]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-3064]
  mov rdx, [rbp-3144]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-3072]
  mov qword ptr [rbp-3072], 0
  mov rdx, [rbp-3144]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-3104]
  mov qword ptr [rbp-3104], 0
  mov rdx, [rbp-3144]
  mov qword ptr [rdx+32], rax
  mov rax, [rbp-3136]
  mov qword ptr [rbp-3136], 0
  mov rdx, [rbp-3144]
  mov qword ptr [rdx+40], rax
  mov rax, [rbp-3144]
  mov qword ptr [rbp-3144], 0
  jmp .L719
  .L718:
  cmp qword ptr [rbp-1688], 3
  jne .L720
  .L718x:
  mov rdx, [rbp-1680]
  mov qword ptr [rbp-1680], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-3160], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-3168], rax
  mov rdx, [rbp-3168]
  mov qword ptr [rdx], 3
  mov rax, [rbp-3160]
  mov rdx, [rbp-3168]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-3168]
  mov qword ptr [rbp-3168], 0
  jmp .L721
  .L720:
  cmp qword ptr [rbp-1688], 2
  jne .L722
  .L720x:
  mov rdx, [rbp-1680]
  mov qword ptr [rbp-1680], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-3184], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-3192], rax
  mov rdx, [rbp-3192]
  mov qword ptr [rdx], 2
  mov rax, [rbp-3184]
  mov qword ptr [rbp-3184], 0
  mov rdx, [rbp-3192]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-3192]
  mov qword ptr [rbp-3192], 0
  jmp .L723
  .L722:
  cmp qword ptr [rbp-1688], 1
  jne .L724
  .L722x:
  mov rdx, [rbp-1680]
  mov qword ptr [rbp-1680], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-3208], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-3216], rax
  mov rdx, [rbp-3216]
  mov qword ptr [rdx], 1
  mov rax, [rbp-3208]
  mov rdx, [rbp-3216]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-3216]
  mov qword ptr [rbp-3216], 0
  jmp .L725
  .L724:
  cmp qword ptr [rbp-1688], 0
  jne .L726
  .L724x:
  mov rdx, [rbp-1680]
  mov rax, [rdx+8]
  mov qword ptr [rbp-3224], rax
  mov rdx, [rbp-1680]
  mov rax, [rdx+16]
  mov qword ptr [rbp-3232], rax
  mov rdx, [rbp-1680]
  mov qword ptr [rbp-1680], 0
  mov rax, [rdx+24]
  mov qword ptr [rbp-3240], rax
  mov rax, [rbp-3232]
  cmp rax, [rbp-24]
  jl .L728
  mov rax, [rbp-3224]
  mov qword ptr [rbp-3224], 0
  mov qword ptr [rbp-3248], rax
  mov rax, [rbp-3232]
  mov r11, [rbp-1672]
  add rax, r11
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-3256], rax
  mov rax, [rbp-3240]
  mov qword ptr [rbp-3240], 0
  mov qword ptr [rbp-3264], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-3272], rax
  mov rdx, [rbp-3272]
  mov qword ptr [rdx], 0
  mov rax, [rbp-3248]
  mov qword ptr [rbp-3248], 0
  mov rdx, [rbp-3272]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-3256]
  mov rdx, [rbp-3272]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-3264]
  mov qword ptr [rbp-3264], 0
  mov rdx, [rbp-3272]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-3272]
  mov qword ptr [rbp-3272], 0
  jmp .L729
  .L728:
  mov rax, [rbp-3224]
  mov qword ptr [rbp-3224], 0
  mov qword ptr [rbp-3280], rax
  mov rax, [rbp-3232]
  mov qword ptr [rbp-3288], rax
  mov rax, [rbp-3240]
  mov qword ptr [rbp-3240], 0
  mov qword ptr [rbp-3296], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-3304], rax
  mov rdx, [rbp-3304]
  mov qword ptr [rdx], 0
  mov rax, [rbp-3280]
  mov qword ptr [rbp-3280], 0
  mov rdx, [rbp-3304]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-3288]
  mov rdx, [rbp-3304]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-3296]
  mov qword ptr [rbp-3296], 0
  mov rdx, [rbp-3304]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-3304]
  .L729:
  jmp .L727
  .L726:
  call rt_trap_impossible
  .L727:
  .L725:
  .L723:
  .L721:
  .L719:
  .L705:
  .L703:
  .L700:
  .L697:
  .L694:
  .L692:
  .L690:
  .L687:
  .L685:
  .L683:
  .L681:
  .L679:
  .L677:
  jmp .L675
  .L674:
  call rt_trap_impossible
  .L675:
  .L619:
  mov rsp, rbp
  pop rbp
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
  .L730:
  mov rax, [rbp-24]
  mov qword ptr [rbp-40], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-48], rax
  mov rdx, [rbp-48]
  mov qword ptr [rdx], 0
  mov rax, [rbp-40]
  mov rdx, [rbp-48]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-56], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-64], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-72], rax
  mov rdi, [rbp-56]
  mov rsi, [rbp-64]
  mov rdx, [rbp-72]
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
  .L731:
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
  mov rdx, [rbp-56]
  mov qword ptr [rdx], 0
  mov rax, [rbp-56]
  mov qword ptr [rbp-64], rax
  call rt_alloc32
  mov qword ptr [rbp-72], rax
  mov rdx, [rbp-72]
  mov qword ptr [rdx], 1
  mov rax, [rbp-48]
  mov rdx, [rbp-72]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-64]
  mov rdx, [rbp-72]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-72]
  mov qword ptr [rbp-80], rax
  mov rdi, [rbp-40]
  mov rsi, [rbp-80]
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_termSizeGo
  mov qword ptr [rbp-88], rax
  mov rdi, [rbp-32]
  mov rsi, [rbp-88]
  call rt_mul
  mov qword ptr [rbp-96], rax
  mov rdi, [rbp-24]
  mov rsi, [rbp-96]
  call rt_add
  mov qword ptr [rbp-104], rax
  mov rdi, [rbp-104]
  mov rsi, [rip + rt_caf_Vuna_x46_Compiler_x46_Core_x46_Term_x46_substMetasFuelMax]
  call rt_gt_int
  test rax, rax
  je .L732
  mov rax, [rip + rt_caf_Vuna_x46_Compiler_x46_Core_x46_Term_x46_substMetasFuelMax]
  jmp .L733
  .L732:
  mov rax, [rbp-104]
  .L733:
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
  .L734:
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
  mov rcx, [rbp-64]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_substMetasFuel
.globl vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_substMetaVarGo_lam736
vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_substMetaVarGo_lam736:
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
  jne .L737
  mov rax, [rbp-24]
  mov qword ptr [rbp-56], rax
  mov rax, [rbp-40]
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
  mov rdx, [rbp-80]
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
  mov rax, [rbp-80]
  mov qword ptr [rbp-88], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-96], rax
  mov rdx, [rbp-96]
  mov qword ptr [rdx], 1
  mov rax, [rbp-88]
  mov rdx, [rbp-96]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-96]
  jmp .L738
  .L737:
  call rt_alloc16
  mov qword ptr [rbp-104], rax
  mov rdx, [rbp-104]
  mov qword ptr [rdx], 0
  mov rax, [rbp-104]
  .L738:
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
  .L735:
  mov rdi, 40
  call rt_alloc_fast
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-56], rax
  lea rax, [rip + vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_substMetaVarGo_lam736]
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
  mov rax, [rbp-56]
  mov qword ptr [rbp-64], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-80], rax
  mov rdi, [rbp-64]
  mov rsi, [rbp-72]
  mov rdx, [rbp-80]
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
  .L739:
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
  .L740:
  mov rax, [rbp-48]
  mov qword ptr [rbp-56], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-64], rax
  cmp qword ptr [rbp-64], 4
  jne .L741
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
  jne .L743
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
  mov rdx, [rbp-160]
  mov qword ptr [rdx], 2
  mov rax, [rbp-160]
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
  mov rdx, [rbp-192]
  mov qword ptr [rdx], 0
  mov rax, [rbp-184]
  mov rdx, [rbp-192]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-192]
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
  mov rdx, [rbp-216]
  mov qword ptr [rbp-216], 0
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_mapTermScoped
  mov qword ptr [rbp-224], rax
  mov rdi, 48
  call rt_alloc_fast
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-232], rax
  mov rdx, [rbp-232]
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
  mov rax, [rbp-232]
  mov qword ptr [rbp-232], 0
  mov qword ptr [rbp-240], rax
  mov rdi, 48
  call rt_alloc_fast
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-248], rax
  mov rdx, [rbp-248]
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
  mov rax, [rbp-248]
  mov qword ptr [rbp-248], 0
  jmp .L744
  .L743:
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
  mov r8, [rbp-320]
  mov qword ptr [rbp-320], 0
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_insertDictBinderGo
  mov qword ptr [rbp-328], rax
  mov rdi, 48
  call rt_alloc_fast
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-336], rax
  mov rdx, [rbp-336]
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
  mov rax, [rbp-336]
  .L744:
  jmp .L742
  .L741:
  mov rax, [rbp-48]
  .L742:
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
  .L745:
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
  .L746:
  mov rax, [rbp-56]
  mov qword ptr [rbp-64], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-72], rax
  cmp qword ptr [rbp-72], 4
  jne .L747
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
  jne .L749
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
  mov rdx, [rbp-192]
  mov qword ptr [rdx], 0
  mov rax, [rbp-184]
  mov rdx, [rbp-192]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-192]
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
  mov rdx, [rbp-216]
  mov qword ptr [rbp-216], 0
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_mapTermScoped
  mov qword ptr [rbp-224], rax
  mov rdi, 48
  call rt_alloc_fast
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-232], rax
  mov rdx, [rbp-232]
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
  mov rax, [rbp-232]
  mov qword ptr [rbp-232], 0
  mov qword ptr [rbp-240], rax
  mov rdi, 48
  call rt_alloc_fast
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-248], rax
  mov rdx, [rbp-248]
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
  mov rax, [rbp-248]
  mov qword ptr [rbp-248], 0
  jmp .L750
  .L749:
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
  mov r9, [rbp-328]
  mov qword ptr [rbp-328], 0
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_insertImplicitBinderGo
  mov qword ptr [rbp-336], rax
  mov rdi, 48
  call rt_alloc_fast
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-344], rax
  mov rdx, [rbp-344]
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
  mov rax, [rbp-344]
  .L750:
  jmp .L748
  .L747:
  mov rax, [rbp-56]
  .L748:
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
  .L751:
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
  .L752:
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
  .L753:
  mov rdi, 0
  mov rsi, [rbp-16]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_termAnyScoped_x36_s20
.globl vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_showTerm
vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_showTerm:
  push rbp
  mov rbp, rsp
  sub rsp, 640
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-640], 0
  mov qword ptr [rbp-632], 0
  mov qword ptr [rbp-624], 0
  mov qword ptr [rbp-584], 0
  mov qword ptr [rbp-480], 0
  mov qword ptr [rbp-440], 0
  mov qword ptr [rbp-432], 0
  mov qword ptr [rbp-424], 0
  mov qword ptr [rbp-400], 0
  mov qword ptr [rbp-304], 0
  mov qword ptr [rbp-248], 0
  mov qword ptr [rbp-216], 0
  mov qword ptr [rbp-208], 0
  mov qword ptr [rbp-168], 0
  mov qword ptr [rbp-160], 0
  mov qword ptr [rbp-80], 0
  mov qword ptr [rbp-72], 0
  mov qword ptr [rbp-16], rdi
  .L754:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-32], rax
  cmp qword ptr [rbp-32], 15
  jne .L755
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
  jmp .L756
  .L755:
  cmp qword ptr [rbp-32], 14
  jne .L757
  .L755x:
  mov rdx, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rax, [rdx+8]
  test rax, rax
  je .L759
  lea rax, [rip + .Llit_11]
  jmp .L760
  .L759:
  lea rax, [rip + .Llit_12]
  .L760:
  jmp .L758
  .L757:
  cmp qword ptr [rbp-32], 16
  jne .L761
  .L757x:
  mov rdx, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rax, [rdx+8]
  jmp .L762
  .L761:
  cmp qword ptr [rbp-32], 13
  jne .L763
  .L761x:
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
  mov rdi, [rbp-104]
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
  jmp .L764
  .L763:
  cmp qword ptr [rbp-32], 12
  jne .L765
  .L763x:
  mov rdx, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-112], rax
  mov rdi, [rbp-112]
  mov rsp, rbp
  pop rbp
  jmp rt_str_from_int
  .L765:
  cmp qword ptr [rbp-32], 9
  jne .L767
  .L765x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov qword ptr [rbp-120], rax
  mov rdx, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-128], rax
  lea rax, [rip + .Llit_13]
  mov qword ptr [rbp-136], rax
  mov rdi, [rbp-120]
  mov qword ptr [rbp-120], 0
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_showTerm
  mov rsi, rax
  mov rdi, [rbp-136]
  mov qword ptr [rbp-136], 0
  call rt_str_concat
  mov qword ptr [rbp-136], rax
  lea rax, [rip + .Llit_14]
  mov rsi, rax
  mov rdi, [rbp-136]
  mov qword ptr [rbp-136], 0
  call rt_str_concat
  mov qword ptr [rbp-136], rax
  mov rdi, [rbp-128]
  mov qword ptr [rbp-128], 0
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_showCoreAlts
  mov rsi, rax
  mov rdi, [rbp-136]
  mov qword ptr [rbp-136], 0
  call rt_str_concat
  mov qword ptr [rbp-136], rax
  jmp .L768
  .L767:
  cmp qword ptr [rbp-32], 11
  jne .L769
  .L767x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov qword ptr [rbp-144], rax
  mov rdx, [rbp-24]
  mov rax, [rdx+16]
  mov qword ptr [rbp-152], rax
  mov rdx, [rbp-24]
  mov rax, [rdx+24]
  mov rdx, [rbp-24]
  mov rax, [rdx+32]
  mov rdx, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rax, [rdx+40]
  mov qword ptr [rbp-176], rax
  mov rdi, [rbp-144]
  mov qword ptr [rbp-144], 0
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_showTerm
  mov qword ptr [rbp-184], rax
  lea rax, [rip + .Llit_15]
  mov rsi, rax
  mov rdi, [rbp-184]
  mov qword ptr [rbp-184], 0
  call rt_str_concat
  mov qword ptr [rbp-184], rax
  mov rax, [rbp-152]
  mov qword ptr [rbp-152], 0
  mov rsi, rax
  mov rdi, [rbp-184]
  mov qword ptr [rbp-184], 0
  call rt_str_concat
  mov qword ptr [rbp-184], rax
  lea rax, [rip + .Llit_0]
  mov rsi, rax
  mov rdi, [rbp-184]
  mov qword ptr [rbp-184], 0
  call rt_str_concat
  mov qword ptr [rbp-184], rax
  mov rdi, [rbp-176]
  mov qword ptr [rbp-176], 0
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_showTerm
  mov rsi, rax
  mov rdi, [rbp-184]
  mov qword ptr [rbp-184], 0
  call rt_str_concat
  mov qword ptr [rbp-184], rax
  jmp .L770
  .L769:
  cmp qword ptr [rbp-32], 10
  jne .L771
  .L769x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov qword ptr [rbp-192], rax
  mov rdx, [rbp-24]
  mov rax, [rdx+16]
  mov qword ptr [rbp-200], rax
  mov rdx, [rbp-24]
  mov rax, [rdx+24]
  mov rdx, [rbp-24]
  mov rax, [rdx+32]
  mov rdx, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rax, [rdx+40]
  mov qword ptr [rbp-224], rax
  mov rdi, [rbp-192]
  mov qword ptr [rbp-192], 0
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_showTerm
  mov qword ptr [rbp-232], rax
  lea rax, [rip + .Llit_16]
  mov rsi, rax
  mov rdi, [rbp-232]
  mov qword ptr [rbp-232], 0
  call rt_str_concat
  mov qword ptr [rbp-232], rax
  mov rax, [rbp-200]
  mov qword ptr [rbp-200], 0
  mov rsi, rax
  mov rdi, [rbp-232]
  mov qword ptr [rbp-232], 0
  call rt_str_concat
  mov qword ptr [rbp-232], rax
  lea rax, [rip + .Llit_17]
  mov rsi, rax
  mov rdi, [rbp-232]
  mov qword ptr [rbp-232], 0
  call rt_str_concat
  mov qword ptr [rbp-232], rax
  mov rdi, [rbp-224]
  call rt_str_from_int
  mov rsi, rax
  mov rdi, [rbp-232]
  mov qword ptr [rbp-232], 0
  call rt_str_concat
  mov qword ptr [rbp-232], rax
  jmp .L772
  .L771:
  cmp qword ptr [rbp-32], 17
  jne .L773
  .L771x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov qword ptr [rbp-240], rax
  mov rdx, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-256], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-264], rax
  cmp qword ptr [rbp-264], 1
  jne .L775
  mov rdx, [rbp-256]
  mov rax, [rdx+8]
  mov qword ptr [rbp-272], rax
  mov rdx, [rbp-256]
  mov qword ptr [rbp-256], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-280], rax
  mov rax, [rbp-272]
  mov qword ptr [rbp-272], 0
  mov qword ptr [rbp-288], rax
  mov rdx, [rbp-288]
  mov rax, [rdx]
  mov qword ptr [rbp-296], rax
  mov rdx, [rbp-288]
  mov qword ptr [rbp-288], 0
  mov rax, [rdx+8]
  lea rax, [rip + .Llit_18]
  mov qword ptr [rbp-312], rax
  mov rax, [rbp-240]
  mov qword ptr [rbp-240], 0
  mov rsi, rax
  mov rdi, [rbp-312]
  mov qword ptr [rbp-312], 0
  call rt_str_concat
  mov qword ptr [rbp-312], rax
  lea rax, [rip + .Llit_0]
  mov rsi, rax
  mov rdi, [rbp-312]
  mov qword ptr [rbp-312], 0
  call rt_str_concat
  mov qword ptr [rbp-312], rax
  mov rdi, [rbp-296]
  mov qword ptr [rbp-296], 0
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_showTerm
  mov rsi, rax
  mov rdi, [rbp-312]
  mov qword ptr [rbp-312], 0
  call rt_str_concat
  mov qword ptr [rbp-312], rax
  lea rax, [rip + .Llit_19]
  mov rsi, rax
  mov rdi, [rbp-312]
  mov qword ptr [rbp-312], 0
  call rt_str_concat
  mov qword ptr [rbp-312], rax
  mov qword ptr [rbp-320], rax
  mov rax, [rbp-280]
  mov qword ptr [rbp-280], 0
  mov qword ptr [rbp-328], rax
  mov rdi, [rbp-320]
  mov qword ptr [rbp-320], 0
  mov rsi, [rbp-328]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_recordAppShow
  .L775:
  cmp qword ptr [rbp-264], 0
  jne .L777
  .L775x:
  mov rax, [rbp-240]
  mov qword ptr [rbp-240], 0
  jmp .L778
  .L777:
  call rt_trap_impossible
  .L778:
  .L776:
  jmp .L774
  .L773:
  cmp qword ptr [rbp-32], 8
  jne .L779
  .L773x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov qword ptr [rbp-336], rax
  mov rdx, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-344], rax
  lea rax, [rip + .Llit_18]
  mov qword ptr [rbp-352], rax
  mov rax, [rbp-336]
  mov qword ptr [rbp-336], 0
  mov rsi, rax
  mov rdi, [rbp-352]
  mov qword ptr [rbp-352], 0
  call rt_str_concat
  mov qword ptr [rbp-352], rax
  mov rdi, [rbp-344]
  mov qword ptr [rbp-344], 0
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_showArgTerms
  mov rsi, rax
  mov rdi, [rbp-352]
  mov qword ptr [rbp-352], 0
  call rt_str_concat
  mov qword ptr [rbp-352], rax
  lea rax, [rip + .Llit_19]
  mov rsi, rax
  mov rdi, [rbp-352]
  mov qword ptr [rbp-352], 0
  call rt_str_concat
  mov qword ptr [rbp-352], rax
  jmp .L780
  .L779:
  cmp qword ptr [rbp-32], 7
  jne .L781
  .L779x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov qword ptr [rbp-360], rax
  mov rdx, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-368], rax
  lea rax, [rip + .Llit_18]
  mov qword ptr [rbp-376], rax
  mov rax, [rbp-360]
  mov qword ptr [rbp-360], 0
  mov rsi, rax
  mov rdi, [rbp-376]
  mov qword ptr [rbp-376], 0
  call rt_str_concat
  mov qword ptr [rbp-376], rax
  mov rdi, [rbp-368]
  mov qword ptr [rbp-368], 0
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_showArgTerms
  mov rsi, rax
  mov rdi, [rbp-376]
  mov qword ptr [rbp-376], 0
  call rt_str_concat
  mov qword ptr [rbp-376], rax
  lea rax, [rip + .Llit_19]
  mov rsi, rax
  mov rdi, [rbp-376]
  mov qword ptr [rbp-376], 0
  call rt_str_concat
  mov qword ptr [rbp-376], rax
  jmp .L782
  .L781:
  cmp qword ptr [rbp-32], 6
  jne .L783
  .L781x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov qword ptr [rbp-384], rax
  mov rdx, [rbp-24]
  mov rax, [rdx+16]
  mov qword ptr [rbp-392], rax
  mov rdx, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rax, [rdx+24]
  lea rax, [rip + .Llit_18]
  mov qword ptr [rbp-408], rax
  mov rdi, [rbp-384]
  mov qword ptr [rbp-384], 0
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_showTerm
  mov rsi, rax
  mov rdi, [rbp-408]
  mov qword ptr [rbp-408], 0
  call rt_str_concat
  mov qword ptr [rbp-408], rax
  lea rax, [rip + .Llit_0]
  mov rsi, rax
  mov rdi, [rbp-408]
  mov qword ptr [rbp-408], 0
  call rt_str_concat
  mov qword ptr [rbp-408], rax
  mov rdi, [rbp-392]
  mov qword ptr [rbp-392], 0
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_showTerm
  mov rsi, rax
  mov rdi, [rbp-408]
  mov qword ptr [rbp-408], 0
  call rt_str_concat
  mov qword ptr [rbp-408], rax
  lea rax, [rip + .Llit_19]
  mov rsi, rax
  mov rdi, [rbp-408]
  mov qword ptr [rbp-408], 0
  call rt_str_concat
  mov qword ptr [rbp-408], rax
  jmp .L784
  .L783:
  cmp qword ptr [rbp-32], 5
  jne .L785
  .L783x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov qword ptr [rbp-416], rax
  mov rdx, [rbp-24]
  mov rax, [rdx+16]
  mov rdx, [rbp-24]
  mov rax, [rdx+24]
  mov rdx, [rbp-24]
  mov rax, [rdx+32]
  mov rdx, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rax, [rdx+40]
  mov qword ptr [rbp-448], rax
  lea rax, [rip + .Llit_20]
  mov qword ptr [rbp-456], rax
  mov rax, [rbp-416]
  mov qword ptr [rbp-416], 0
  mov rsi, rax
  mov rdi, [rbp-456]
  mov qword ptr [rbp-456], 0
  call rt_str_concat
  mov qword ptr [rbp-456], rax
  lea rax, [rip + .Llit_21]
  mov rsi, rax
  mov rdi, [rbp-456]
  mov qword ptr [rbp-456], 0
  call rt_str_concat
  mov qword ptr [rbp-456], rax
  mov rdi, [rbp-448]
  mov qword ptr [rbp-448], 0
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_showTerm
  mov rsi, rax
  mov rdi, [rbp-456]
  mov qword ptr [rbp-456], 0
  call rt_str_concat
  mov qword ptr [rbp-456], rax
  jmp .L786
  .L785:
  cmp qword ptr [rbp-32], 4
  jne .L787
  .L785x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov qword ptr [rbp-464], rax
  mov rdx, [rbp-24]
  mov rax, [rdx+16]
  mov qword ptr [rbp-472], rax
  mov rdx, [rbp-24]
  mov rax, [rdx+24]
  mov rdx, [rbp-24]
  mov rax, [rdx+32]
  mov qword ptr [rbp-488], rax
  mov rdx, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rax, [rdx+40]
  mov qword ptr [rbp-496], rax
  mov rax, [rbp-464]
  mov qword ptr [rbp-504], rax
  lea rax, [rip + .Llit_22]
  mov qword ptr [rbp-512], rax
  mov rdi, [rbp-504]
  mov qword ptr [rbp-504], 0
  mov rsi, [rbp-512]
  mov qword ptr [rbp-512], 0
  call rt_str_eq
  test rax, rax
  je .L789
  mov rdi, [rbp-488]
  mov qword ptr [rbp-488], 0
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_showTerm
  mov qword ptr [rbp-520], rax
  lea rax, [rip + .Llit_23]
  mov rsi, rax
  mov rdi, [rbp-520]
  mov qword ptr [rbp-520], 0
  call rt_str_concat
  mov qword ptr [rbp-520], rax
  mov rdi, [rbp-496]
  mov qword ptr [rbp-496], 0
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_showTerm
  mov rsi, rax
  mov rdi, [rbp-520]
  mov qword ptr [rbp-520], 0
  call rt_str_concat
  mov qword ptr [rbp-520], rax
  jmp .L790
  .L789:
  mov rax, [rbp-472]
  test rax, rax
  je .L791
  lea rax, [rip + .Llit_24]
  mov qword ptr [rbp-528], rax
  mov rax, [rbp-464]
  mov qword ptr [rbp-464], 0
  mov rsi, rax
  mov rdi, [rbp-528]
  mov qword ptr [rbp-528], 0
  call rt_str_concat
  mov qword ptr [rbp-528], rax
  lea rax, [rip + .Llit_25]
  mov rsi, rax
  mov rdi, [rbp-528]
  mov qword ptr [rbp-528], 0
  call rt_str_concat
  mov qword ptr [rbp-528], rax
  mov rdi, [rbp-488]
  mov qword ptr [rbp-488], 0
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_showTerm
  mov rsi, rax
  mov rdi, [rbp-528]
  mov qword ptr [rbp-528], 0
  call rt_str_concat
  mov qword ptr [rbp-528], rax
  lea rax, [rip + .Llit_26]
  mov rsi, rax
  mov rdi, [rbp-528]
  mov qword ptr [rbp-528], 0
  call rt_str_concat
  mov qword ptr [rbp-528], rax
  mov rdi, [rbp-496]
  mov qword ptr [rbp-496], 0
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_showTerm
  mov rsi, rax
  mov rdi, [rbp-528]
  mov qword ptr [rbp-528], 0
  call rt_str_concat
  mov qword ptr [rbp-528], rax
  jmp .L792
  .L791:
  lea rax, [rip + .Llit_18]
  mov qword ptr [rbp-536], rax
  mov rax, [rbp-464]
  mov qword ptr [rbp-464], 0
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
  mov rdi, [rbp-488]
  mov qword ptr [rbp-488], 0
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_showTerm
  mov rsi, rax
  mov rdi, [rbp-536]
  mov qword ptr [rbp-536], 0
  call rt_str_concat
  mov qword ptr [rbp-536], rax
  lea rax, [rip + .Llit_27]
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
  .L792:
  .L790:
  jmp .L788
  .L787:
  cmp qword ptr [rbp-32], 3
  jne .L793
  .L787x:
  mov rdx, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-544], rax
  mov qword ptr [rbp-552], rax
  xor rax, rax
  mov r11, [rbp-552]
  test r11, r11
  sete al
  test rax, rax
  je .L795
  lea rax, [rip + .Llit_28]
  jmp .L796
  .L795:
  mov rax, [rbp-544]
  mov qword ptr [rbp-560], rax
  lea rax, [rip + .Llit_29]
  mov qword ptr [rbp-568], rax
  mov rdi, [rbp-560]
  call rt_str_from_int
  mov qword ptr [rbp-576], rax
  mov rdi, [rbp-568]
  mov qword ptr [rbp-568], 0
  mov rsi, [rbp-576]
  mov rsp, rbp
  pop rbp
  jmp rt_str_concat
  .L796:
  jmp .L794
  .L793:
  cmp qword ptr [rbp-32], 2
  jne .L797
  .L793x:
  mov rdx, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rax, [rdx+8]
  jmp .L798
  .L797:
  cmp qword ptr [rbp-32], 1
  jne .L799
  .L797x:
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
  mov rsi, [rbp-608]
  mov rsp, rbp
  pop rbp
  jmp rt_str_concat
  .L799:
  cmp qword ptr [rbp-32], 0
  jne .L801
  .L799x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov qword ptr [rbp-616], rax
  mov rdx, [rbp-24]
  mov rax, [rdx+16]
  mov rdx, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rax, [rdx+24]
  mov rax, [rbp-616]
  mov qword ptr [rbp-616], 0
  jmp .L802
  .L801:
  call rt_trap_impossible
  .L802:
  .L800:
  .L798:
  .L794:
  .L788:
  .L786:
  .L784:
  .L782:
  .L780:
  .L774:
  .L772:
  .L770:
  .L768:
  .L766:
  .L764:
  .L762:
  .L758:
  .L756:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_showArgTerms
vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_showArgTerms:
  push rbp
  mov rbp, rsp
  sub rsp, 80
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-72], 0
  mov qword ptr [rbp-16], rdi
  .L803:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-32], rax
  cmp qword ptr [rbp-32], 1
  jne .L804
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
  mov rdx, [rbp-56]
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
  jmp .L805
  .L804:
  cmp qword ptr [rbp-32], 0
  jne .L806
  .L804x:
  lea rax, [rip + .Llit_1]
  jmp .L807
  .L806:
  call rt_trap_impossible
  .L807:
  .L805:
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
  .L808:
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 1
  jne .L809
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-48], rax
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-56], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-64], rax
  mov rdx, [rbp-64]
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
  jmp .L808
  .L809:
  cmp qword ptr [rbp-40], 0
  jne .L811
  .L809x:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  jmp .L812
  .L811:
  call rt_trap_impossible
  .L812:
  .L810:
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
  .L813:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-32], rax
  cmp qword ptr [rbp-32], 1
  jne .L814
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov qword ptr [rbp-40], rax
  mov rdx, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-48], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-56], rax
  mov rdx, [rbp-56]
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
  mov rdx, [rbp-104]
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
  mov rsi, [rbp-136]
  mov qword ptr [rbp-136], 0
  call vuna_Base_x46_Data_x46_List_x46_map
  mov qword ptr [rbp-144], rax
  mov rdi, [rbp-144]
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
  mov rdx, [rbp-152]
  mov rax, [rdx]
  mov rdx, [rbp-152]
  mov rax, [rdx+8]
  mov rdx, [rbp-152]
  mov qword ptr [rbp-152], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-184], rax
  mov rdi, [rbp-184]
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
  jmp .L815
  .L814:
  cmp qword ptr [rbp-32], 0
  jne .L816
  .L814x:
  lea rax, [rip + .Llit_1]
  jmp .L817
  .L816:
  call rt_trap_impossible
  .L817:
  .L815:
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
  mov qword ptr [rbp-632], 0
  mov qword ptr [rbp-552], 0
  mov qword ptr [rbp-544], 0
  mov qword ptr [rbp-536], 0
  mov qword ptr [rbp-528], 0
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
  .L818:
  test rbx, rbx
  jg .L819
  .L818x:
  mov rax, 1
  jmp .L820
  .L819:
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-40], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-48], rax
  cmp qword ptr [rbp-48], 4
  jne .L821
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov qword ptr [rbp-56], rax
  mov rdx, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+16]
  mov rax, [rbp-24]
  mov qword ptr [rbp-72], rax
  mov rdx, [rbp-72]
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
  jne .L823
  mov rdx, [rbp-104]
  mov qword ptr [rbp-104], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-120], rax
  sub rbx, 1
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], rax
  mov rax, [rbp-120]
  mov qword ptr [rbp-32], rax
  jmp .L818
  .L823:
  cmp qword ptr [rbp-112], 0
  jne .L825
  .L823x:
  mov rax, 1
  jmp .L826
  .L825:
  call rt_trap_impossible
  .L826:
  .L824:
  jmp .L822
  .L821:
  cmp qword ptr [rbp-48], 3
  jne .L827
  .L821x:
  mov rdx, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-136], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-144], rax
  cmp qword ptr [rbp-144], 0
  jne .L829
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
  mov rdx, [rbp-192]
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_hasUnsolvedMetaListFuel
  .L829:
  cmp qword ptr [rbp-144], 1
  jne .L831
  .L829x:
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
  mov rdx, [rbp-232]
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_hasUnsolvedMetaListFuel
  .L831:
  call rt_trap_impossible
  .L832:
  .L830:
  jmp .L828
  .L827:
  cmp qword ptr [rbp-48], 1
  jne .L833
  .L827x:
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
  mov rdx, [rbp-296]
  mov qword ptr [rbp-296], 0
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_hasUnsolvedMetaValueFuel
  test rax, rax
  je .L835
  mov rax, 1
  jmp .L836
  .L835:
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
  mov rdx, [rbp-320]
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_hasUnsolvedMetaCloFuel
  .L836:
  jmp .L834
  .L833:
  cmp qword ptr [rbp-48], 2
  jne .L837
  .L833x:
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
  mov rdx, [rbp-368]
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_hasUnsolvedMetaCloFuel
  .L837:
  cmp qword ptr [rbp-48], 6
  jne .L839
  .L837x:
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
  mov rdx, [rbp-408]
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_hasUnsolvedMetaListFuel
  .L839:
  cmp qword ptr [rbp-48], 5
  jne .L841
  .L839x:
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov qword ptr [rbp-416], rax
  mov rdx, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-424], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-432], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-440], rax
  mov rax, [rbp-416]
  mov qword ptr [rbp-448], rax
  mov rdi, [rbp-432]
  mov rsi, [rbp-440]
  mov rdx, [rbp-448]
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_hasUnsolvedMetaValueFuel
  test rax, rax
  je .L843
  mov rax, 1
  jmp .L844
  .L843:
  sub rbx, 1
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], rax
  mov rax, [rbp-424]
  mov qword ptr [rbp-424], 0
  mov qword ptr [rbp-32], rax
  jmp .L818
  .L844:
  jmp .L842
  .L841:
  cmp qword ptr [rbp-48], 7
  jne .L845
  .L841x:
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov qword ptr [rbp-456], rax
  mov rdx, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-464], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-472], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-480], rax
  mov rax, [rbp-456]
  mov qword ptr [rbp-456], 0
  mov qword ptr [rbp-488], rax
  mov rdi, [rbp-472]
  mov rsi, [rbp-480]
  mov qword ptr [rbp-480], 0
  mov rdx, [rbp-488]
  mov qword ptr [rbp-488], 0
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_hasUnsolvedMetaValueFuel
  test rax, rax
  je .L847
  mov rax, 1
  jmp .L848
  .L847:
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-496], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-504], rax
  mov rax, [rbp-464]
  mov qword ptr [rbp-464], 0
  mov qword ptr [rbp-512], rax
  mov rdi, [rbp-496]
  mov rsi, [rbp-504]
  mov qword ptr [rbp-504], 0
  mov rdx, [rbp-512]
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_hasUnsolvedMetaCaseAltsFuel
  .L848:
  jmp .L846
  .L845:
  cmp qword ptr [rbp-48], 8
  jne .L849
  .L845x:
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov qword ptr [rbp-520], rax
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
  mov rax, [rbp-520]
  mov qword ptr [rbp-32], rax
  jmp .L818
  .L849:
  cmp qword ptr [rbp-48], 12
  jne .L851
  .L849x:
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov qword ptr [rbp-560], rax
  mov rdx, [rbp-40]
  mov rax, [rdx+16]
  mov qword ptr [rbp-568], rax
  mov rdx, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+24]
  mov qword ptr [rbp-576], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-584], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-592], rax
  mov rax, [rbp-560]
  mov qword ptr [rbp-600], rax
  mov rdi, [rbp-584]
  mov rsi, [rbp-592]
  mov rdx, [rbp-600]
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_hasUnsolvedMetaValueFuel
  test rax, rax
  je .L853
  mov rax, 1
  jmp .L854x
  .L853:
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-608], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-616], rax
  mov rax, [rbp-568]
  mov qword ptr [rbp-568], 0
  mov qword ptr [rbp-624], rax
  mov rdi, [rbp-608]
  mov rsi, [rbp-616]
  mov rdx, [rbp-624]
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_hasUnsolvedMetaValueFuel
  .L854:
  test rax, rax
  je .L855
  .L854x:
  mov rax, 1
  jmp .L856
  .L855:
  sub rbx, 1
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], rax
  mov rax, [rbp-576]
  mov qword ptr [rbp-576], 0
  mov qword ptr [rbp-32], rax
  jmp .L818
  .L856:
  jmp .L852
  .L851:
  cmp qword ptr [rbp-48], 0
  jne .L857
  .L851x:
  mov rdx, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+8]
  mov rax, 0
  jmp .L858
  .L857:
  cmp qword ptr [rbp-48], 9
  jne .L859
  .L857x:
  mov rdx, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+8]
  mov rax, 0
  jmp .L860
  .L859:
  cmp qword ptr [rbp-48], 10
  jne .L861
  .L859x:
  mov rdx, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+8]
  mov rax, 0
  jmp .L862
  .L861:
  cmp qword ptr [rbp-48], 11
  jne .L863
  .L861x:
  mov rdx, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+8]
  mov rax, 0
  jmp .L864
  .L863:
  cmp qword ptr [rbp-48], 13
  jne .L865
  .L863x:
  mov rdx, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+8]
  mov rax, 0
  jmp .L866
  .L865:
  call rt_trap_impossible
  .L866:
  .L864:
  .L862:
  .L860:
  .L858:
  .L852:
  .L850:
  .L846:
  .L842:
  .L840:
  .L838:
  .L834:
  .L828:
  .L822:
  .L820:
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
  .L867:
  test rbx, rbx
  jg .L868
  .L867x:
  mov rax, 1
  jmp .L869
  .L868:
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-40], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-48], rax
  cmp qword ptr [rbp-48], 0
  jne .L870
  mov rax, 0
  jmp .L871
  .L870:
  cmp qword ptr [rbp-48], 1
  jne .L872
  .L870x:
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
  mov rdx, [rbp-88]
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_hasUnsolvedMetaValueFuel
  test rax, rax
  je .L874
  mov rax, 1
  jmp .L875
  .L874:
  sub rbx, 1
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-32], rax
  jmp .L867
  .L875:
  jmp .L873
  .L872:
  call rt_trap_impossible
  .L873:
  .L871:
  .L869:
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
  .L876:
  test rbx, rbx
  jg .L877
  .L876x:
  mov rax, 1
  jmp .L878
  .L877:
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-40], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-48], rax
  cmp qword ptr [rbp-48], 0
  jne .L879
  mov rax, 0
  jmp .L880
  .L879:
  cmp qword ptr [rbp-48], 1
  jne .L881
  .L879x:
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
  mov rdx, [rbp-88]
  mov rax, [rdx]
  mov rdx, [rbp-88]
  mov rax, [rdx+8]
  mov rdx, [rbp-88]
  mov rax, [rdx+16]
  mov qword ptr [rbp-120], rax
  mov rdi, [rbp-72]
  mov rsi, [rbp-80]
  mov rdx, [rbp-120]
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_hasUnsolvedMetaCloFuel
  test rax, rax
  je .L883
  mov rax, 1
  jmp .L884
  .L883:
  sub rbx, 1
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-32], rax
  jmp .L876
  .L884:
  jmp .L882
  .L881:
  call rt_trap_impossible
  .L882:
  .L880:
  .L878:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_hasUnsolvedMetaCloFuel
vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_hasUnsolvedMetaCloFuel:
  push rbp
  mov rbp, rsp
  sub rsp, 112
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-112], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  .L885:
  mov rax, [rbp-16]
  test rax, rax
  jg .L886
  mov rax, 1
  jmp .L887
  .L886:
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-40], rax
  mov rdx, [rbp-40]
  mov rax, [rdx]
  mov qword ptr [rbp-48], rax
  mov rdx, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-56], rax
  mov rax, [rbp-16]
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
  mov rdx, [rbp-80]
  mov qword ptr [rbp-80], 0
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_hasUnsolvedMetaListFuel
  test rax, rax
  je .L888
  mov rax, 1
  jmp .L889
  .L888:
  mov rax, [rbp-16]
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
  mov rdx, [rbp-104]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_termHasUnsolvedMetaFuel
  .L889:
  .L887:
  mov rsp, rbp
  pop rbp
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
  .L890:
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
  .L891:
  mov rax, [rbp-16]
  mov qword ptr [rbp-24], rax
  mov rdx, [rbp-24]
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
  .L892:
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
  mov rdx, [rbp-48]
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
  .L893:
  mov rdi, [rbp-16]
  mov rsi, [rbp-24]
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_freeVarAt
  test rax, rax
  je .L894
  mov rax, 1
  jmp .L895
  .L894:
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
  mov rdx, [rbp-48]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_termAnyScopedKids
  .L895:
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
  .L896:
  mov rdi, [rbp-16]
  mov rsi, [rbp-24]
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_negativeVarAt
  test rax, rax
  je .L897
  mov rax, 1
  jmp .L898
  .L897:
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
  mov rdx, [rbp-48]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_termAnyScopedKids
  .L898:
  mov rsp, rbp
  pop rbp
  ret
.section .note.GNU-stack,"",@progbits
