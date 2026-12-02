.intel_syntax noprefix
.section .rodata
.Llit_0:
  .quad 2
  .ascii ", "
.Llit_1:
  .quad 0
  .ascii ""
.Llit_2:
  .quad 9
  .ascii "bi_le_int"
.Llit_3:
  .quad 2
  .ascii "le"
.Llit_4:
  .quad 9
  .ascii "bi_ge_int"
.Llit_5:
  .quad 2
  .ascii "ge"
.Llit_6:
  .quad 9
  .ascii "bi_lt_int"
.Llit_7:
  .quad 2
  .ascii "lt"
.Llit_8:
  .quad 9
  .ascii "bi_gt_int"
.Llit_9:
  .quad 2
  .ascii "gt"
.Llit_10:
  .quad 8
  .ascii "natToInt"
.Llit_11:
  .quad 10
  .ascii "natFromInt"
.Llit_12:
  .quad 5
  .ascii "toInt"
.Llit_13:
  .quad 2
  .ascii "<="
.Llit_14:
  .quad 2
  .ascii ">="
.Llit_15:
  .quad 1
  .ascii "<"
.Llit_16:
  .quad 1
  .ascii ">"
.Llit_17:
  .quad 2
  .ascii "&&"
.Llit_18:
  .quad 2
  .ascii "||"
.Llit_19:
  .quad 7
  .ascii "$field."
.Llit_20:
  .quad 1
  .ascii "-"
.Llit_21:
  .quad 18
  .ascii "Base.Class.Num.sub"
.Llit_22:
  .quad 16
  .ascii "Base.Class.Num.-"
.Llit_23:
  .quad 6
  .ascii "natSub"
.Llit_24:
  .quad 1
  .ascii "+"
.Llit_25:
  .quad 18
  .ascii "Base.Class.Num.add"
.Llit_26:
  .quad 16
  .ascii "Base.Class.Num.+"
.Llit_27:
  .quad 1
  .ascii "S"
.Llit_28:
  .quad 4
  .ascii "Succ"
.Llit_29:
  .quad 1
  .ascii "Z"
.Llit_30:
  .quad 4
  .ascii "Zero"
.Llit_31:
  .quad 14
  .ascii "Base.Data.List"
.Llit_32:
  .quad 3
  .ascii "map"
.Llit_33:
  .quad 6
  .ascii "filter"
.Llit_34:
  .quad 9
  .ascii "concatMap"
.Llit_35:
  .quad 8
  .ascii "mapMaybe"
.Llit_36:
  .quad 5
  .ascii "foldl"
.Llit_37:
  .quad 5
  .ascii "foldr"
.Llit_38:
  .quad 16
  .ascii "Base.Data.Result"
.Llit_39:
  .quad 25
  .ascii "Vuna.Compiler.Base.Common"
.Llit_40:
  .quad 8
  .ascii "traverse"
.Llit_41:
  .quad 42
  .ascii "\345\274\261\347\216\257\345\217\257\350\276\276\346\200\247\346\243\200\346\237\245\350\266\205\345\207\272\346\255\245\346\225\260\344\270\212\351\231\220\357\274\210"
.Llit_42:
  .quad 42
  .ascii "\357\274\211\357\274\214\346\214\211\343\200\214\345\217\257\350\203\275\345\255\230\345\234\250\347\216\257\343\200\215\344\277\235\345\256\210\345\244\204\347\220\206"
.Llit_43:
  .quad 14
  .ascii "strict subterm"
.Llit_44:
  .quad 61
  .ascii "decreases by a constant, with the non-negativity guard proven"
.Llit_45:
  .quad 64
  .ascii "decreases by a constant, but the non-negativity guard is missing"
.Llit_46:
  .quad 44
  .ascii "no known size (not a subterm of a parameter)"
.Llit_47:
  .quad 31
  .ascii "decreases a different parameter"
.Llit_48:
  .quad 9
  .ascii "unchanged"
.Llit_49:
  .quad 70
  .ascii "increases instead of decreasing (ascending counters are not supported)"
.Llit_50:
  .quad 16
  .ascii "no size relation"
.section .text
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Measure_x46_maxInt
vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Measure_x46_maxInt:
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .p2align 4
  .L0:
  mov rax, [rbp-16]
  cmp rax, [rbp-24]
  jl .L1
  mov rax, [rbp-16]
  jmp .L2
  .L1:
  mov rax, [rbp-24]
  .L2:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Measure_x46_notEmpty
vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Measure_x46_notEmpty:
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .p2align 4
  .L3:
  mov rdx, [rbp-16]
  mov rax, [rdx]
  mov qword ptr [rbp-32], rax
  cmp qword ptr [rbp-32], 0
  jne .L4
  mov rax, 0
  jmp .L5
  .L4:
  mov rax, 1
  .L5:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Measure_x46_allEqTo
vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Measure_x46_allEqTo:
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
  .L6:
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 1
  jne .L7
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-48], rax
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-56], rax
  cmp rbx, [rbp-48]
  jne .L9
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-24], rax
  jmp .L6
  .L9:
  mov rax, 0
  .L10:
  jmp .L8
  .L7:
  cmp qword ptr [rbp-40], 0
  jne .L11
  .L7x:
  mov rax, 1
  jmp .L12
  .L11:
  call rt_trap_impossible
  .L12:
  .L8:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Measure_x46_allSame
vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Measure_x46_allSame:
  push rbp
  mov rbp, rsp
  sub rsp, 48
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L13:
  mov rax, [rbp-16]
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-32], rax
  cmp qword ptr [rbp-32], 1
  jne .L14
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov qword ptr [rbp-40], rax
  mov rdx, [rbp-24]
  mov rax, [rdx+16]
  mov qword ptr [rbp-48], rax
  mov rdi, [rbp-40]
  mov rsi, [rbp-48]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Measure_x46_allEqTo
  .L14:
  cmp qword ptr [rbp-32], 0
  jne .L16
  .L14x:
  mov rax, 1
  jmp .L17
  .L16:
  call rt_trap_impossible
  .L17:
  .L15:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Measure_x46_dedup
vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Measure_x46_dedup:
  push rbp
  mov rbp, rsp
  sub rsp, 16
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .p2align 4
  .L18:
  mov rdi, [rbp-16]
  mov rsp, rbp
  pop rbp
  jmp vuna_Base_x46_Data_x46_List_x46_nubNames
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Measure_x46_joinComma
vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Measure_x46_joinComma:
  push rbp
  mov rbp, rsp
  sub rsp, 80
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-80], 0
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-16], rdi
  .L19:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-32], rax
  cmp qword ptr [rbp-32], 1
  jne .L20
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov qword ptr [rbp-40], rax
  mov rdx, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-48], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-64], rax
  cmp qword ptr [rbp-64], 0
  jne .L22
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  jmp .L23
  .L22:
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-72], rax
  lea rax, [rip + .Llit_0]
  mov rsi, rax
  mov rdi, [rbp-72]
  mov qword ptr [rbp-72], 0
  call rt_str_concat
  mov qword ptr [rbp-72], rax
  mov rdi, [rbp-48]
  mov qword ptr [rbp-48], 0
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Measure_x46_joinComma
  mov rsi, rax
  mov rdi, [rbp-72]
  mov qword ptr [rbp-72], 0
  call rt_str_concat
  mov qword ptr [rbp-72], rax
  .L23:
  jmp .L21
  .L20:
  cmp qword ptr [rbp-32], 0
  jne .L24
  .L20x:
  lea rax, [rip + .Llit_1]
  jmp .L25
  .L24:
  call rt_trap_impossible
  .L25:
  .L21:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Measure_x46_isGaveUp
vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Measure_x46_isGaveUp:
  push rbp
  mov rbp, rsp
  sub rsp, 48
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L26:
  mov rax, [rbp-16]
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-32], rax
  cmp qword ptr [rbp-32], 1
  jne .L27
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov rax, 1
  jmp .L28
  .L27:
  cmp qword ptr [rbp-32], 0
  jne .L29
  .L27x:
  mov rax, 0
  jmp .L30
  .L29:
  call rt_trap_impossible
  .L30:
  .L28:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Measure_x46_gaveUpDetail
vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Measure_x46_gaveUpDetail:
  push rbp
  mov rbp, rsp
  sub rsp, 48
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L31:
  mov rax, [rbp-16]
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-32], rax
  cmp qword ptr [rbp-32], 1
  jne .L32
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  jmp .L33
  .L32:
  cmp qword ptr [rbp-32], 0
  jne .L34
  .L32x:
  lea rax, [rip + .Llit_1]
  jmp .L35
  .L34:
  call rt_trap_impossible
  .L35:
  .L33:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Measure_x46_mergeGiveUp
vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Measure_x46_mergeGiveUp:
  push rbp
  mov rbp, rsp
  sub rsp, 48
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .p2align 4
  .L36:
  mov rdx, [rbp-16]
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 0
  jne .L37
  mov rax, [rbp-24]
  jmp .L38
  .L37:
  mov rax, [rbp-16]
  .L38:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Measure_x46_posTblOfGo
vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Measure_x46_posTblOfGo:
  push rbp
  mov rbp, rsp
  sub rsp, 240
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L39:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 1
  jne .L40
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
  mov qword ptr [rbp-80], rax
  mov rdi, [rip + rt_caf_Hashable_6a959e8f52297980_String]
  mov rsi, [rip + rt_caf_Eq_3a1097edcb32d251_String]
  mov rdx, [rbp-72]
  mov rcx, [rbp-24]
  call vuna_Base_x46_Container_x46_HashMap_x46_lookup
  mov qword ptr [rbp-88], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-96], rax
  cmp qword ptr [rbp-96], 1
  jne .L42
  mov rdx, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-104], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-16], rax
  mov rax, [rip + rt_caf_Hashable_6a959e8f52297980_String]
  mov qword ptr [rbp-112], rax
  mov rax, [rip + rt_caf_Eq_3a1097edcb32d251_String]
  mov qword ptr [rbp-120], rax
  mov rax, [rbp-72]
  mov qword ptr [rbp-128], rax
  mov rax, [rbp-80]
  mov qword ptr [rbp-136], rax
  mov rax, [rbp-104]
  mov qword ptr [rbp-144], rax
  call rt_alloc32
  mov qword ptr [rbp-152], rax
  mov rdx, [rbp-152]
  mov qword ptr [rdx], 1
  mov rax, [rbp-136]
  mov rdx, [rbp-152]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-144]
  mov rdx, [rbp-152]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-152]
  mov qword ptr [rbp-160], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-168], rax
  mov rdi, [rbp-112]
  mov rsi, [rbp-120]
  mov rdx, [rbp-128]
  mov rcx, [rbp-160]
  mov r8, [rbp-168]
  call vuna_Base_x46_Container_x46_HashMap_x46_insert
  mov qword ptr [rbp-24], rax
  jmp .L39
  .L42:
  cmp qword ptr [rbp-96], 0
  jne .L44
  .L42x:
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-16], rax
  mov rax, [rip + rt_caf_Hashable_6a959e8f52297980_String]
  mov qword ptr [rbp-176], rax
  mov rax, [rip + rt_caf_Eq_3a1097edcb32d251_String]
  mov qword ptr [rbp-184], rax
  mov rax, [rbp-72]
  mov qword ptr [rbp-192], rax
  mov rax, [rbp-80]
  mov qword ptr [rbp-200], rax
  call rt_alloc16
  mov qword ptr [rbp-208], rax
  mov rdx, [rbp-208]
  mov qword ptr [rdx], 0
  mov rax, [rbp-208]
  mov qword ptr [rbp-216], rax
  call rt_alloc32
  mov qword ptr [rbp-224], rax
  mov rdx, [rbp-224]
  mov qword ptr [rdx], 1
  mov rax, [rbp-200]
  mov rdx, [rbp-224]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-216]
  mov rdx, [rbp-224]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-224]
  mov qword ptr [rbp-232], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-240], rax
  mov rdi, [rbp-176]
  mov rsi, [rbp-184]
  mov rdx, [rbp-192]
  mov rcx, [rbp-232]
  mov r8, [rbp-240]
  call vuna_Base_x46_Container_x46_HashMap_x46_insert
  mov qword ptr [rbp-24], rax
  jmp .L39
  .L44:
  call rt_trap_impossible
  .L45:
  .L43:
  jmp .L41
  .L40:
  cmp qword ptr [rbp-40], 0
  jne .L46
  .L40x:
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  jmp .L47
  .L46:
  call rt_trap_impossible
  .L47:
  .L41:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Measure_x46_posTblOf
vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Measure_x46_posTblOf:
  push rbp
  mov rbp, rsp
  sub rsp, 64
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L48:
  mov rax, [rbp-16]
  mov qword ptr [rbp-24], rax
  mov rax, [rip + rt_caf_Hashable_6a959e8f52297980_String]
  mov qword ptr [rbp-32], rax
  mov rax, [rip + rt_caf_Eq_3a1097edcb32d251_String]
  mov qword ptr [rbp-40], rax
  call rt_alloc16
  mov qword ptr [rbp-48], rax
  mov rdx, [rbp-48]
  mov qword ptr [rdx], 0
  mov rax, [rbp-48]
  mov qword ptr [rbp-56], rax
  mov rdi, [rbp-32]
  mov rsi, [rbp-40]
  mov rdx, [rbp-56]
  call vuna_Base_x46_Container_x46_HashMap_x46_fromList
  mov qword ptr [rbp-64], rax
  mov rdi, [rbp-24]
  mov rsi, [rbp-64]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Measure_x46_posTblOfGo
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Measure_x46_memInt
vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Measure_x46_memInt:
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
  .L49:
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 1
  jne .L50
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-48], rax
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-56], rax
  cmp rbx, [rbp-48]
  jne .L52
  mov rax, 1
  jmp .L53
  .L52:
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-24], rax
  jmp .L49
  .L53:
  jmp .L51
  .L50:
  cmp qword ptr [rbp-40], 0
  jne .L54
  .L50x:
  mov rax, 0
  jmp .L55
  .L54:
  call rt_trap_impossible
  .L55:
  .L51:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Measure_x46_posHasTbl
vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Measure_x46_posHasTbl:
  push rbp
  mov rbp, rsp
  sub rsp, 64
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  .L56:
  mov rdi, [rip + rt_caf_Hashable_6a959e8f52297980_String]
  mov rsi, [rip + rt_caf_Eq_3a1097edcb32d251_String]
  mov rdx, [rbp-16]
  mov rcx, [rbp-32]
  call vuna_Base_x46_Container_x46_HashMap_x46_lookup
  mov qword ptr [rbp-40], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-48], rax
  cmp qword ptr [rbp-48], 1
  jne .L57
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov qword ptr [rbp-56], rax
  mov rdi, [rbp-24]
  mov rsi, [rbp-56]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Measure_x46_memInt
  .L57:
  cmp qword ptr [rbp-48], 0
  jne .L59
  .L57x:
  mov rax, 0
  jmp .L60
  .L59:
  call rt_trap_impossible
  .L60:
  .L58:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Measure_x46_posFilterTbl
vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Measure_x46_posFilterTbl:
  push rbp
  mov rbp, rsp
  sub rsp, 144
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-144], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L61:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 1
  jne .L62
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
  mov qword ptr [rbp-80], rax
  mov rdi, [rbp-72]
  mov rsi, [rbp-80]
  mov rdx, [rbp-24]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Measure_x46_posHasTbl
  test rax, rax
  je .L64
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-16], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], rax
  jmp .L61
  .L64:
  mov rax, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov qword ptr [rbp-88], rax
  mov rax, [rbp-80]
  mov qword ptr [rbp-96], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-104], rax
  mov rax, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov rdx, [rbp-104]
  mov qword ptr [rdx], rax
  mov rax, [rbp-96]
  mov rdx, [rbp-104]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-104]
  mov qword ptr [rbp-104], 0
  mov qword ptr [rbp-112], rax
  mov rdi, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov rsi, [rbp-24]
  mov qword ptr [rbp-24], 0
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Measure_x46_posFilterTbl
  mov qword ptr [rbp-120], rax
  call rt_alloc32
  mov qword ptr [rbp-128], rax
  mov rdx, [rbp-128]
  mov qword ptr [rdx], 1
  mov rax, [rbp-112]
  mov qword ptr [rbp-112], 0
  mov rdx, [rbp-128]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-120]
  mov qword ptr [rbp-120], 0
  mov rdx, [rbp-128]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-128]
  .L65:
  jmp .L63
  .L62:
  cmp qword ptr [rbp-40], 0
  jne .L66
  .L62x:
  call rt_alloc16
  mov qword ptr [rbp-136], rax
  mov rdx, [rbp-136]
  mov qword ptr [rdx], 0
  mov rax, [rbp-136]
  mov qword ptr [rbp-136], 0
  jmp .L67
  .L66:
  call rt_trap_impossible
  .L67:
  .L63:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Measure_x46_posUnionTbl
vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Measure_x46_posUnionTbl:
  push rbp
  mov rbp, rsp
  sub rsp, 64
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .p2align 4
  .L68:
  mov rax, [rbp-24]
  mov qword ptr [rbp-32], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-40], rax
  mov rdi, [rbp-24]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Measure_x46_posTblOf
  mov qword ptr [rbp-48], rax
  mov rdi, [rbp-40]
  mov rsi, [rbp-48]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Measure_x46_posFilterTbl
  mov qword ptr [rbp-56], rax
  mov rdi, [rbp-32]
  mov rsi, [rbp-56]
  mov rsp, rbp
  pop rbp
  jmp vuna_Base_x46_Data_x46_List_x46_append
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Measure_x46_dedupInts
vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Measure_x46_dedupInts:
  push rbp
  mov rbp, rsp
  sub rsp, 80
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L69:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-32], rax
  cmp qword ptr [rbp-32], 1
  jne .L70
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov qword ptr [rbp-40], rax
  mov rdx, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-48], rax
  mov rdi, [rbp-40]
  mov rsi, [rbp-48]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Measure_x46_memInt
  test rax, rax
  je .L72
  mov rax, [rbp-48]
  mov qword ptr [rbp-16], rax
  jmp .L69
  .L72:
  mov rax, [rbp-40]
  mov qword ptr [rbp-56], rax
  mov rdi, [rbp-48]
  mov qword ptr [rbp-48], 0
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Measure_x46_dedupInts
  mov qword ptr [rbp-64], rax
  call rt_alloc32
  mov qword ptr [rbp-72], rax
  mov rdx, [rbp-72]
  mov qword ptr [rdx], 1
  mov rax, [rbp-56]
  mov rdx, [rbp-72]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov rdx, [rbp-72]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-72]
  .L73:
  jmp .L71
  .L70:
  cmp qword ptr [rbp-32], 0
  jne .L74
  .L70x:
  call rt_alloc16
  mov qword ptr [rbp-80], rax
  mov rdx, [rbp-80]
  mov qword ptr [rdx], 0
  mov rax, [rbp-80]
  mov qword ptr [rbp-80], 0
  jmp .L75
  .L74:
  call rt_trap_impossible
  .L75:
  .L71:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Measure_x46_posEntryPairs_lam77
vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Measure_x46_posEntryPairs_lam77:
  push rbp
  mov rbp, rsp
  sub rsp, 48
  mov qword ptr [rbp-8], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov qword ptr [rbp-24], rsi
  mov rax, [rbp-16]
  mov qword ptr [rbp-32], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-40], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-48], rax
  mov rax, [rbp-32]
  mov rdx, [rbp-48]
  mov qword ptr [rdx], rax
  mov rax, [rbp-40]
  mov rdx, [rbp-48]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-48]
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Measure_x46_posEntryPairs
vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Measure_x46_posEntryPairs:
  push rbp
  mov rbp, rsp
  sub rsp, 64
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L76:
  mov rax, [rbp-16]
  mov qword ptr [rbp-24], rax
  mov rdx, [rbp-24]
  mov rax, [rdx]
  mov qword ptr [rbp-32], rax
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov qword ptr [rbp-40], rax
  call rt_alloc32
  mov qword ptr [rbp-48], rax
  lea rax, [rip + vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Measure_x46_posEntryPairs_lam77]
  mov rdx, [rbp-48]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-48]
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-32]
  mov rdx, [rbp-48]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-56], rax
  mov rdi, [rbp-40]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Measure_x46_dedupInts
  mov qword ptr [rbp-64], rax
  mov rdi, [rbp-56]
  mov rsi, [rbp-64]
  mov rsp, rbp
  pop rbp
  jmp vuna_Base_x46_Data_x46_List_x46_map
.globl vuna_gv_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Measure_x46_posEntryPairs
vuna_gv_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Measure_x46_posEntryPairs:
  mov rdi, rsi
  jmp vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Measure_x46_posEntryPairs
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Measure_x46_posTblPairs
vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Measure_x46_posTblPairs:
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .p2align 4
  .L78:
  lea rax, [rip + vuna_static_vuna_gv_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Measure_x46_posEntryPairs_1]
  mov qword ptr [rbp-24], rax
  mov rdi, [rbp-16]
  call vuna_Base_x46_Container_x46_HashMap_x46_toList
  mov qword ptr [rbp-32], rax
  mov rdi, [rbp-24]
  mov rsi, [rbp-32]
  mov rsp, rbp
  pop rbp
  jmp vuna_Base_x46_Data_x46_List_x46_concatMap
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Measure_x46_posNormalize
vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Measure_x46_posNormalize:
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .p2align 4
  .L79:
  mov rdi, [rbp-16]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Measure_x46_posTblOf
  mov qword ptr [rbp-24], rax
  mov rdi, [rbp-24]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Measure_x46_posTblPairs
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Measure_x46_funDeclsOf
vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Measure_x46_funDeclsOf:
  push rbp
  mov rbp, rsp
  sub rsp, 496
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-496], 0
  mov qword ptr [rbp-480], 0
  mov qword ptr [rbp-472], 0
  mov qword ptr [rbp-464], 0
  mov qword ptr [rbp-456], 0
  mov qword ptr [rbp-448], 0
  mov qword ptr [rbp-440], 0
  mov qword ptr [rbp-432], 0
  mov qword ptr [rbp-424], 0
  mov qword ptr [rbp-416], 0
  mov qword ptr [rbp-408], 0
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
  mov qword ptr [rbp-200], 0
  mov qword ptr [rbp-184], 0
  mov qword ptr [rbp-176], 0
  mov qword ptr [rbp-96], 0
  mov qword ptr [rbp-16], rdi
  .L80:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-32], rax
  cmp qword ptr [rbp-32], 1
  jne .L81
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
  cmp qword ptr [rbp-64], 4
  jne .L83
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
  mov qword ptr [rbp-56], 0
  mov rax, [rdx+32]
  mov rax, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov qword ptr [rbp-104], rax
  mov rax, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov qword ptr [rbp-112], rax
  mov rax, [rbp-88]
  mov qword ptr [rbp-88], 0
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
  mov rax, [rbp-128]
  mov qword ptr [rbp-128], 0
  mov qword ptr [rbp-136], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-144], rax
  mov rax, [rbp-104]
  mov qword ptr [rbp-104], 0
  mov rdx, [rbp-144]
  mov qword ptr [rdx], rax
  mov rax, [rbp-136]
  mov qword ptr [rbp-136], 0
  mov rdx, [rbp-144]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-144]
  mov qword ptr [rbp-144], 0
  mov qword ptr [rbp-152], rax
  mov rdi, [rbp-48]
  mov qword ptr [rbp-48], 0
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Measure_x46_funDeclsOf
  mov qword ptr [rbp-160], rax
  call rt_alloc32
  mov qword ptr [rbp-168], rax
  mov rdx, [rbp-168]
  mov qword ptr [rdx], 1
  mov rax, [rbp-152]
  mov qword ptr [rbp-152], 0
  mov rdx, [rbp-168]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-160]
  mov qword ptr [rbp-160], 0
  mov rdx, [rbp-168]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-168]
  mov qword ptr [rbp-168], 0
  jmp .L84
  .L83:
  cmp qword ptr [rbp-64], 7
  jne .L85
  .L83x:
  mov rdx, [rbp-56]
  mov rax, [rdx+8]
  mov rdx, [rbp-56]
  mov rax, [rdx+16]
  mov rdx, [rbp-56]
  mov rax, [rdx+24]
  mov qword ptr [rbp-192], rax
  mov rdx, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov rax, [rdx+32]
  mov rdi, [rbp-192]
  mov qword ptr [rbp-192], 0
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Measure_x46_funDeclsOf
  mov qword ptr [rbp-208], rax
  mov rdi, [rbp-48]
  mov qword ptr [rbp-48], 0
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Measure_x46_funDeclsOf
  mov qword ptr [rbp-216], rax
  mov rdi, [rbp-208]
  mov qword ptr [rbp-208], 0
  mov rsi, [rbp-216]
  mov rsp, rbp
  pop rbp
  jmp vuna_Base_x46_Data_x46_List_x46_append
  .L85:
  cmp qword ptr [rbp-64], 0
  jne .L87
  .L85x:
  mov rdx, [rbp-56]
  mov rax, [rdx+8]
  mov rdx, [rbp-56]
  mov rax, [rdx+16]
  mov rdx, [rbp-56]
  mov rax, [rdx+24]
  mov rdx, [rbp-56]
  mov rax, [rdx+32]
  mov rdx, [rbp-56]
  mov rax, [rdx+40]
  mov rdx, [rbp-56]
  mov rax, [rdx+48]
  mov rdx, [rbp-56]
  mov rax, [rdx+56]
  mov rdx, [rbp-56]
  mov rax, [rdx+64]
  mov rdx, [rbp-56]
  mov rax, [rdx+72]
  mov rdx, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov rax, [rdx+80]
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-16], rax
  jmp .L80
  .L87:
  cmp qword ptr [rbp-64], 1
  jne .L89
  .L87x:
  mov rdx, [rbp-56]
  mov rax, [rdx+8]
  mov rdx, [rbp-56]
  mov rax, [rdx+16]
  mov rdx, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov rax, [rdx+24]
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-16], rax
  jmp .L80
  .L89:
  cmp qword ptr [rbp-64], 2
  jne .L91
  .L89x:
  mov rdx, [rbp-56]
  mov rax, [rdx+8]
  mov rdx, [rbp-56]
  mov rax, [rdx+16]
  mov rdx, [rbp-56]
  mov rax, [rdx+24]
  mov rdx, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov rax, [rdx+32]
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-16], rax
  jmp .L80
  .L91:
  cmp qword ptr [rbp-64], 3
  jne .L93
  .L91x:
  mov rdx, [rbp-56]
  mov rax, [rdx+8]
  mov rdx, [rbp-56]
  mov rax, [rdx+16]
  mov rdx, [rbp-56]
  mov rax, [rdx+24]
  mov rdx, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov rax, [rdx+32]
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-16], rax
  jmp .L80
  .L93:
  cmp qword ptr [rbp-64], 5
  jne .L95
  .L93x:
  mov rdx, [rbp-56]
  mov rax, [rdx+8]
  mov rdx, [rbp-56]
  mov rax, [rdx+16]
  mov rdx, [rbp-56]
  mov rax, [rdx+24]
  mov rdx, [rbp-56]
  mov rax, [rdx+32]
  mov rdx, [rbp-56]
  mov rax, [rdx+40]
  mov rdx, [rbp-56]
  mov rax, [rdx+48]
  mov rdx, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov rax, [rdx+56]
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-16], rax
  jmp .L80
  .L95:
  cmp qword ptr [rbp-64], 6
  jne .L97
  .L95x:
  mov rdx, [rbp-56]
  mov rax, [rdx+8]
  mov rdx, [rbp-56]
  mov rax, [rdx+16]
  mov rdx, [rbp-56]
  mov rax, [rdx+24]
  mov rdx, [rbp-56]
  mov rax, [rdx+32]
  mov rdx, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov rax, [rdx+40]
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-16], rax
  jmp .L80
  .L97:
  call rt_trap_impossible
  .L98:
  .L96:
  .L94:
  .L92:
  .L90:
  .L88:
  .L86:
  .L84:
  jmp .L82
  .L81:
  cmp qword ptr [rbp-32], 0
  jne .L99
  .L81x:
  call rt_alloc16
  mov qword ptr [rbp-488], rax
  mov rdx, [rbp-488]
  mov qword ptr [rdx], 0
  mov rax, [rbp-488]
  mov qword ptr [rbp-488], 0
  jmp .L100
  .L99:
  call rt_trap_impossible
  .L100:
  .L82:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Measure_x46_groupDefsGo
vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Measure_x46_groupDefsGo:
  push rbp
  mov rbp, rsp
  sub rsp, 304
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-304], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  .L101:
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-40], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-48], rax
  cmp qword ptr [rbp-48], 1
  jne .L102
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
  mov qword ptr [rbp-88], rax
  mov rdi, [rip + rt_caf_Hashable_6a959e8f52297980_String]
  mov rsi, [rip + rt_caf_Eq_3a1097edcb32d251_String]
  mov rdx, [rbp-80]
  mov rcx, [rbp-16]
  call vuna_Base_x46_Container_x46_HashMap_x46_lookup
  mov qword ptr [rbp-96], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-104], rax
  cmp qword ptr [rbp-104], 1
  jne .L104
  mov rdx, [rbp-96]
  mov qword ptr [rbp-96], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-112], rax
  mov rax, [rip + rt_caf_Hashable_6a959e8f52297980_String]
  mov qword ptr [rbp-120], rax
  mov rax, [rip + rt_caf_Eq_3a1097edcb32d251_String]
  mov qword ptr [rbp-128], rax
  mov rax, [rbp-80]
  mov qword ptr [rbp-136], rax
  mov rax, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov qword ptr [rbp-144], rax
  mov rax, [rbp-112]
  mov qword ptr [rbp-152], rax
  call rt_alloc32
  mov qword ptr [rbp-160], rax
  mov rdx, [rbp-160]
  mov qword ptr [rdx], 1
  mov rax, [rbp-144]
  mov rdx, [rbp-160]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-152]
  mov rdx, [rbp-160]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-160]
  mov qword ptr [rbp-168], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-176], rax
  mov rdi, [rbp-120]
  mov rsi, [rbp-128]
  mov rdx, [rbp-136]
  mov rcx, [rbp-168]
  mov r8, [rbp-176]
  call vuna_Base_x46_Container_x46_HashMap_x46_insert
  mov qword ptr [rbp-16], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-32], rax
  jmp .L101
  .L104:
  cmp qword ptr [rbp-104], 0
  jne .L106
  .L104x:
  mov rax, [rip + rt_caf_Hashable_6a959e8f52297980_String]
  mov qword ptr [rbp-184], rax
  mov rax, [rip + rt_caf_Eq_3a1097edcb32d251_String]
  mov qword ptr [rbp-192], rax
  mov rax, [rbp-80]
  mov qword ptr [rbp-200], rax
  mov rax, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov qword ptr [rbp-208], rax
  call rt_alloc16
  mov qword ptr [rbp-216], rax
  mov rdx, [rbp-216]
  mov qword ptr [rdx], 0
  mov rax, [rbp-216]
  mov qword ptr [rbp-224], rax
  call rt_alloc32
  mov qword ptr [rbp-232], rax
  mov rdx, [rbp-232]
  mov qword ptr [rdx], 1
  mov rax, [rbp-208]
  mov rdx, [rbp-232]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-224]
  mov rdx, [rbp-232]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-232]
  mov qword ptr [rbp-240], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-248], rax
  mov rdi, [rbp-184]
  mov rsi, [rbp-192]
  mov rdx, [rbp-200]
  mov rcx, [rbp-240]
  mov r8, [rbp-248]
  call vuna_Base_x46_Container_x46_HashMap_x46_insert
  mov qword ptr [rbp-16], rax
  mov rax, [rbp-80]
  mov qword ptr [rbp-256], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-264], rax
  call rt_alloc32
  mov qword ptr [rbp-272], rax
  mov rdx, [rbp-272]
  mov qword ptr [rdx], 1
  mov rax, [rbp-256]
  mov rdx, [rbp-272]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-264]
  mov rdx, [rbp-272]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-272]
  mov qword ptr [rbp-24], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-32], rax
  jmp .L101
  .L106:
  call rt_trap_impossible
  .L107:
  .L105:
  jmp .L103
  .L102:
  cmp qword ptr [rbp-48], 0
  jne .L108
  .L102x:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-280], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-288], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-296], rax
  mov rax, [rbp-280]
  mov qword ptr [rbp-280], 0
  mov rdx, [rbp-296]
  mov qword ptr [rdx], rax
  mov rax, [rbp-288]
  mov qword ptr [rbp-288], 0
  mov rdx, [rbp-296]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-296]
  mov qword ptr [rbp-296], 0
  jmp .L109
  .L108:
  call rt_trap_impossible
  .L109:
  .L103:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Measure_x46_groupDefs_lam111
vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Measure_x46_groupDefs_lam111:
  push rbp
  mov rbp, rsp
  sub rsp, 96
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-96], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov qword ptr [rbp-24], rsi
  mov rdi, [rip + rt_caf_Hashable_6a959e8f52297980_String]
  mov rsi, [rip + rt_caf_Eq_3a1097edcb32d251_String]
  mov rdx, [rbp-24]
  mov rcx, [rbp-16]
  call vuna_Base_x46_Container_x46_HashMap_x46_lookup
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 1
  jne .L112
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-48], rax
  mov rdi, [rbp-48]
  call vuna_Base_x46_Data_x46_List_x46_reverse
  jmp .L113
  .L112:
  cmp qword ptr [rbp-40], 0
  jne .L114
  call rt_alloc16
  mov qword ptr [rbp-56], rax
  mov rdx, [rbp-56]
  mov qword ptr [rdx], 0
  mov rax, [rbp-56]
  jmp .L115
  .L114:
  call rt_trap_impossible
  .L115:
  .L113:
  mov qword ptr [rbp-64], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-64]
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
  mov rax, [rbp-88]
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Measure_x46_groupDefs
vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Measure_x46_groupDefs:
  push rbp
  mov rbp, rsp
  sub rsp, 128
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L110:
  mov rax, [rip + rt_caf_Hashable_6a959e8f52297980_String]
  mov qword ptr [rbp-24], rax
  mov rax, [rip + rt_caf_Eq_3a1097edcb32d251_String]
  mov qword ptr [rbp-32], rax
  call rt_alloc16
  mov qword ptr [rbp-40], rax
  mov rdx, [rbp-40]
  mov qword ptr [rdx], 0
  mov rax, [rbp-40]
  mov qword ptr [rbp-48], rax
  mov rdi, [rbp-24]
  mov rsi, [rbp-32]
  mov rdx, [rbp-48]
  call vuna_Base_x46_Container_x46_HashMap_x46_fromList
  mov qword ptr [rbp-56], rax
  call rt_alloc16
  mov qword ptr [rbp-64], rax
  mov rdx, [rbp-64]
  mov qword ptr [rdx], 0
  mov rax, [rbp-64]
  mov qword ptr [rbp-72], rax
  mov rdi, [rbp-16]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Measure_x46_funDeclsOf
  mov qword ptr [rbp-80], rax
  mov rdi, [rbp-56]
  mov rsi, [rbp-72]
  mov rdx, [rbp-80]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Measure_x46_groupDefsGo
  mov qword ptr [rbp-88], rax
  mov rdi, [rbp-88]
  call vuna_Base_x46_Data_x46_Pair_x46_firstOf
  mov qword ptr [rbp-96], rax
  mov rdi, [rbp-88]
  call vuna_Base_x46_Data_x46_Pair_x46_secondOf
  mov qword ptr [rbp-104], rax
  call rt_alloc32
  mov qword ptr [rbp-112], rax
  lea rax, [rip + vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Measure_x46_groupDefs_lam111]
  mov rdx, [rbp-112]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-112]
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-96]
  mov rdx, [rbp-112]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-112]
  mov qword ptr [rbp-120], rax
  mov rdi, [rbp-104]
  call vuna_Base_x46_Data_x46_List_x46_reverse
  mov qword ptr [rbp-128], rax
  mov rdi, [rbp-120]
  mov rsi, [rbp-128]
  mov rsp, rbp
  pop rbp
  jmp vuna_Base_x46_Data_x46_List_x46_map
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Measure_x46_defNames
vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Measure_x46_defNames:
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .p2align 4
  .L116:
  lea rax, [rip + vuna_static_vuna_gv_Base_x46_Data_x46_Pair_x46_firstOf_1]
  mov qword ptr [rbp-24], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-32], rax
  mov rdi, [rbp-24]
  mov rsi, [rbp-32]
  mov rsp, rbp
  pop rbp
  jmp vuna_Base_x46_Data_x46_List_x46_map
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Measure_x46_pvarParamsOf
vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Measure_x46_pvarParamsOf:
  push rbp
  mov rbp, rsp
  sub rsp, 128
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-128], 0
  mov qword ptr [rbp-80], 0
  mov qword ptr [rbp-16], rdi
  .L117:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-32], rax
  cmp qword ptr [rbp-32], 1
  jne .L118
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
  cmp qword ptr [rbp-64], 0
  jne .L120
  mov rdx, [rbp-56]
  mov rax, [rdx+8]
  mov qword ptr [rbp-72], rax
  mov rdx, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov rax, [rdx+16]
  mov rax, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov qword ptr [rbp-88], rax
  mov rdi, [rbp-48]
  mov qword ptr [rbp-48], 0
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Measure_x46_pvarParamsOf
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
  jmp .L121
  .L120:
  call rt_alloc16
  mov qword ptr [rbp-112], rax
  mov rdx, [rbp-112]
  mov qword ptr [rdx], 0
  mov rax, [rbp-112]
  .L121:
  jmp .L119
  .L118:
  cmp qword ptr [rbp-32], 0
  jne .L122
  .L118x:
  call rt_alloc16
  mov qword ptr [rbp-120], rax
  mov rdx, [rbp-120]
  mov qword ptr [rdx], 0
  mov rax, [rbp-120]
  mov qword ptr [rbp-120], 0
  jmp .L123
  .L122:
  call rt_trap_impossible
  .L123:
  .L119:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Measure_x46_paramPositionOf
vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Measure_x46_paramPositionOf:
  push rbp
  mov rbp, rsp
  sub rsp, 128
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-96], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L124:
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 1
  jne .L125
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
  call rt_str_eq
  test rax, rax
  je .L127
  mov rax, 0
  mov qword ptr [rbp-64], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-72], rax
  mov rdx, [rbp-72]
  mov qword ptr [rdx], 1
  mov rax, [rbp-64]
  mov rdx, [rbp-72]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-72]
  mov qword ptr [rbp-72], 0
  jmp .L128
  .L127:
  mov rdi, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov rsi, [rbp-56]
  mov qword ptr [rbp-56], 0
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Measure_x46_paramPositionOf
  mov qword ptr [rbp-80], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-88], rax
  cmp qword ptr [rbp-88], 1
  jne .L129
  mov rdx, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov rax, [rdx+8]
  add rax, 1
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-104], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-112], rax
  mov rdx, [rbp-112]
  mov qword ptr [rdx], 1
  mov rax, [rbp-104]
  mov rdx, [rbp-112]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-112]
  mov qword ptr [rbp-112], 0
  jmp .L130
  .L129:
  cmp qword ptr [rbp-88], 0
  jne .L131
  .L129x:
  call rt_alloc16
  mov qword ptr [rbp-120], rax
  mov rdx, [rbp-120]
  mov qword ptr [rdx], 0
  mov rax, [rbp-120]
  mov qword ptr [rbp-120], 0
  jmp .L132
  .L131:
  call rt_trap_impossible
  .L132:
  .L130:
  .L128:
  jmp .L126
  .L125:
  cmp qword ptr [rbp-40], 0
  jne .L133
  .L125x:
  call rt_alloc16
  mov qword ptr [rbp-128], rax
  mov rdx, [rbp-128]
  mov qword ptr [rdx], 0
  mov rax, [rbp-128]
  mov qword ptr [rbp-128], 0
  jmp .L134
  .L133:
  call rt_trap_impossible
  .L134:
  .L126:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Measure_x46_spineOf
vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Measure_x46_spineOf:
  push rbp
  mov rbp, rsp
  sub rsp, 144
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-144], 0
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-16], rdi
  .L135:
  mov rax, [rbp-16]
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-32], rax
  cmp qword ptr [rbp-32], 4
  jne .L136
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov qword ptr [rbp-40], rax
  mov rdx, [rbp-24]
  mov rax, [rdx+16]
  mov qword ptr [rbp-48], rax
  mov rdx, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rax, [rdx+24]
  mov rdi, [rbp-40]
  mov qword ptr [rbp-40], 0
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Measure_x46_spineOf
  mov qword ptr [rbp-64], rax
  mov rdi, [rbp-64]
  call vuna_Base_x46_Data_x46_Pair_x46_firstOf
  mov qword ptr [rbp-72], rax
  mov rdi, [rbp-64]
  mov qword ptr [rbp-64], 0
  call vuna_Base_x46_Data_x46_Pair_x46_secondOf
  mov qword ptr [rbp-80], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-88], rax
  mov rdi, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov rsi, [rbp-88]
  mov qword ptr [rbp-88], 0
  call vuna_Base_x46_Data_x46_List_x46_append
  mov qword ptr [rbp-96], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-104], rax
  mov rax, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov rdx, [rbp-104]
  mov qword ptr [rdx], rax
  mov rax, [rbp-96]
  mov qword ptr [rbp-96], 0
  mov rdx, [rbp-104]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-104]
  mov qword ptr [rbp-104], 0
  jmp .L137
  .L136:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-112], rax
  call rt_alloc16
  mov qword ptr [rbp-120], rax
  mov rdx, [rbp-120]
  mov qword ptr [rdx], 0
  mov rax, [rbp-120]
  mov qword ptr [rbp-120], 0
  mov qword ptr [rbp-128], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-136], rax
  mov rax, [rbp-112]
  mov qword ptr [rbp-112], 0
  mov rdx, [rbp-136]
  mov qword ptr [rdx], rax
  mov rax, [rbp-128]
  mov qword ptr [rbp-128], 0
  mov rdx, [rbp-136]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-136]
  .L137:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Measure_x46_fwdTmplOk
vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Measure_x46_fwdTmplOk:
  push rbp
  mov rbp, rsp
  sub rsp, 144
  mov qword ptr [rbp-8], 0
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
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-16], rdi
  .L138:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-32], rax
  cmp qword ptr [rbp-32], 4
  jne .L139
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov qword ptr [rbp-40], rax
  mov rdx, [rbp-24]
  mov rax, [rdx+16]
  mov qword ptr [rbp-48], rax
  mov rdx, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rax, [rdx+24]
  mov rdi, [rbp-40]
  mov qword ptr [rbp-40], 0
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Measure_x46_fwdTmplOk
  test rax, rax
  je .L141
  mov rdi, [rbp-48]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Measure_x46_fwdTmplsOk
  .L141:
  mov rax, 0
  .L142:
  jmp .L140
  .L139:
  cmp qword ptr [rbp-32], 9
  jne .L143
  .L139x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov qword ptr [rbp-64], rax
  mov rdx, [rbp-24]
  mov rax, [rdx+16]
  mov rdx, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rax, [rdx+24]
  mov rax, [rbp-64]
  mov qword ptr [rbp-16], rax
  jmp .L138
  .L143:
  cmp qword ptr [rbp-32], 14
  jne .L145
  .L143x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov rdx, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rax, [rdx+16]
  mov rax, 1
  jmp .L146
  .L145:
  cmp qword ptr [rbp-32], 2
  jne .L147
  .L145x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov rdx, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rax, [rdx+16]
  mov rax, 1
  jmp .L148
  .L147:
  cmp qword ptr [rbp-32], 1
  jne .L149
  .L147x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov rdx, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rax, [rdx+16]
  mov rax, 1
  jmp .L150
  .L149:
  cmp qword ptr [rbp-32], 0
  jne .L151
  .L149x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov rdx, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rax, [rdx+16]
  mov rax, 1
  jmp .L152
  .L151:
  mov rax, 0
  .L152:
  .L150:
  .L148:
  .L146:
  .L144:
  .L140:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Measure_x46_fwdTmplsOk
vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Measure_x46_fwdTmplsOk:
  push rbp
  mov rbp, rsp
  sub rsp, 48
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L153:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-32], rax
  cmp qword ptr [rbp-32], 1
  jne .L154
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov qword ptr [rbp-40], rax
  mov rdx, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-48], rax
  mov rdi, [rbp-40]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Measure_x46_fwdTmplOk
  test rax, rax
  je .L156
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-16], rax
  jmp .L153
  .L156:
  mov rax, 0
  .L157:
  jmp .L155
  .L154:
  cmp qword ptr [rbp-32], 0
  jne .L158
  .L154x:
  mov rax, 1
  jmp .L159
  .L158:
  call rt_trap_impossible
  .L159:
  .L155:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Measure_x46_mentionsName
vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Measure_x46_mentionsName:
  push rbp
  mov rbp, rsp
  sub rsp, 112
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-112], 0
  mov qword ptr [rbp-104], 0
  mov qword ptr [rbp-88], 0
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L160:
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 9
  jne .L161
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-48], rax
  mov rdx, [rbp-32]
  mov rax, [rdx+16]
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+24]
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-24], rax
  jmp .L160
  .L161:
  cmp qword ptr [rbp-40], 4
  jne .L163
  .L161x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-72], rax
  mov rdx, [rbp-32]
  mov rax, [rdx+16]
  mov qword ptr [rbp-80], rax
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+24]
  mov rdi, [rbp-16]
  mov rsi, [rbp-72]
  mov qword ptr [rbp-72], 0
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Measure_x46_mentionsName
  test rax, rax
  je .L165
  mov rax, 1
  jmp .L166
  .L165:
  mov rdi, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov rsi, [rbp-80]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Measure_x46_anyMentionsName
  .L166:
  jmp .L164
  .L163:
  cmp qword ptr [rbp-40], 0
  jne .L167
  .L163x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-96], rax
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+16]
  mov rdi, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov rsi, [rbp-96]
  mov rsp, rbp
  pop rbp
  jmp rt_str_eq
  .L167:
  mov rax, 0
  .L168:
  .L164:
  .L162:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Measure_x46_anyMentionsName
vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Measure_x46_anyMentionsName:
  push rbp
  mov rbp, rsp
  sub rsp, 64
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L169:
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 1
  jne .L170
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-48], rax
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-56], rax
  mov rdi, [rbp-16]
  mov rsi, [rbp-48]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Measure_x46_mentionsName
  test rax, rax
  je .L172
  mov rax, 1
  jmp .L173
  .L172:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-24], rax
  jmp .L169
  .L173:
  jmp .L171
  .L170:
  cmp qword ptr [rbp-40], 0
  jne .L174
  .L170x:
  mov rax, 0
  jmp .L175
  .L174:
  call rt_trap_impossible
  .L175:
  .L171:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Measure_x46_sameFwdVar
vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Measure_x46_sameFwdVar:
  push rbp
  mov rbp, rsp
  sub rsp, 112
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  mov qword ptr [rbp-40], rcx
  .L176:
  mov rdi, [rbp-24]
  mov rsi, [rbp-16]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Measure_x46_paramPositionOf
  mov qword ptr [rbp-48], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-56], rax
  cmp qword ptr [rbp-56], 1
  jne .L177
  mov rdx, [rbp-48]
  mov rax, [rdx+8]
  mov qword ptr [rbp-64], rax
  mov rdi, [rbp-40]
  mov rsi, [rbp-32]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Measure_x46_paramPositionOf
  mov qword ptr [rbp-72], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-80], rax
  cmp qword ptr [rbp-80], 1
  jne .L179
  mov rdx, [rbp-72]
  mov rax, [rdx+8]
  mov qword ptr [rbp-88], rax
  xor rax, rax
  mov r11, [rbp-64]
  mov r10, [rbp-88]
  cmp r11, r10
  sete al
  jmp .L180
  .L179:
  cmp qword ptr [rbp-80], 0
  jne .L181
  .L179x:
  mov rax, 0
  jmp .L182
  .L181:
  call rt_trap_impossible
  .L182:
  .L180:
  jmp .L178
  .L177:
  cmp qword ptr [rbp-56], 0
  jne .L183
  .L177x:
  mov rdi, [rbp-40]
  mov rsi, [rbp-32]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Measure_x46_paramPositionOf
  mov qword ptr [rbp-96], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-104], rax
  cmp qword ptr [rbp-104], 1
  jne .L185
  mov rdx, [rbp-96]
  mov rax, [rdx+8]
  mov rax, 0
  jmp .L186
  .L185:
  cmp qword ptr [rbp-104], 0
  jne .L187
  .L185x:
  mov rdi, [rbp-24]
  mov rsi, [rbp-40]
  mov rsp, rbp
  pop rbp
  jmp rt_str_eq
  .L187:
  call rt_trap_impossible
  .L188:
  .L186:
  jmp .L184
  .L183:
  call rt_trap_impossible
  .L184:
  .L178:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Measure_x46_sameFwdArg
vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Measure_x46_sameFwdArg:
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 528
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-528], 0
  mov qword ptr [rbp-520], 0
  mov qword ptr [rbp-488], 0
  mov qword ptr [rbp-472], 0
  mov qword ptr [rbp-440], 0
  mov qword ptr [rbp-424], 0
  mov qword ptr [rbp-392], 0
  mov qword ptr [rbp-376], 0
  mov qword ptr [rbp-344], 0
  mov qword ptr [rbp-328], 0
  mov qword ptr [rbp-288], 0
  mov qword ptr [rbp-184], 0
  mov qword ptr [rbp-144], 0
  mov qword ptr [rbp-80], 0
  mov qword ptr [rbp-16], 0
  mov rbx, rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  mov qword ptr [rbp-40], rcx
  mov qword ptr [rbp-48], r8
  .L189:
  test rbx, rbx
  jg .L190
  .L189x:
  mov rax, 0
  jmp .L191
  .L190:
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-56], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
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
  mov rax, [rbp-72]
  mov qword ptr [rbp-88], rax
  mov rdx, [rbp-88]
  mov rax, [rdx]
  mov qword ptr [rbp-96], rax
  mov rdx, [rbp-88]
  mov rax, [rdx+8]
  mov qword ptr [rbp-104], rax
  mov rax, [rbp-96]
  mov qword ptr [rbp-112], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-120], rax
  cmp qword ptr [rbp-120], 4
  jne .L192
  mov rdx, [rbp-112]
  mov rax, [rdx+8]
  mov qword ptr [rbp-128], rax
  mov rdx, [rbp-112]
  mov rax, [rdx+16]
  mov qword ptr [rbp-136], rax
  mov rdx, [rbp-112]
  mov qword ptr [rbp-112], 0
  mov rax, [rdx+24]
  mov rax, [rbp-104]
  mov qword ptr [rbp-104], 0
  mov qword ptr [rbp-152], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-160], rax
  cmp qword ptr [rbp-160], 4
  jne .L194
  mov rdx, [rbp-152]
  mov rax, [rdx+8]
  mov qword ptr [rbp-168], rax
  mov rdx, [rbp-152]
  mov rax, [rdx+16]
  mov qword ptr [rbp-176], rax
  mov rdx, [rbp-152]
  mov qword ptr [rbp-152], 0
  mov rax, [rdx+24]
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-192], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-200], rax
  mov rax, [rbp-128]
  mov qword ptr [rbp-128], 0
  mov qword ptr [rbp-208], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-216], rax
  mov rax, [rbp-168]
  mov qword ptr [rbp-168], 0
  mov qword ptr [rbp-224], rax
  mov rdi, [rbp-192]
  mov rsi, [rbp-200]
  mov qword ptr [rbp-200], 0
  mov rdx, [rbp-208]
  mov qword ptr [rbp-208], 0
  mov rcx, [rbp-216]
  mov qword ptr [rbp-216], 0
  mov r8, [rbp-224]
  mov qword ptr [rbp-224], 0
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Measure_x46_sameFwdArg
  test rax, rax
  je .L196
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-232], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-240], rax
  mov rax, [rbp-136]
  mov qword ptr [rbp-136], 0
  mov qword ptr [rbp-248], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-256], rax
  mov rax, [rbp-176]
  mov qword ptr [rbp-176], 0
  mov qword ptr [rbp-264], rax
  mov rdi, [rbp-232]
  mov rsi, [rbp-240]
  mov qword ptr [rbp-240], 0
  mov rdx, [rbp-248]
  mov qword ptr [rbp-248], 0
  mov rcx, [rbp-256]
  mov qword ptr [rbp-256], 0
  mov r8, [rbp-264]
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Measure_x46_sameFwdArgs
  .L196:
  mov rax, 0
  .L197:
  jmp .L195
  .L194:
  mov rax, 0
  .L195:
  jmp .L193
  .L192:
  cmp qword ptr [rbp-120], 9
  jne .L198
  .L192x:
  mov rdx, [rbp-112]
  mov rax, [rdx+8]
  mov qword ptr [rbp-272], rax
  mov rdx, [rbp-112]
  mov rax, [rdx+16]
  mov qword ptr [rbp-280], rax
  mov rdx, [rbp-112]
  mov qword ptr [rbp-112], 0
  mov rax, [rdx+24]
  mov rax, [rbp-104]
  mov qword ptr [rbp-104], 0
  mov qword ptr [rbp-296], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-304], rax
  cmp qword ptr [rbp-304], 9
  jne .L200
  mov rdx, [rbp-296]
  mov rax, [rdx+8]
  mov qword ptr [rbp-312], rax
  mov rdx, [rbp-296]
  mov rax, [rdx+16]
  mov qword ptr [rbp-320], rax
  mov rdx, [rbp-296]
  mov qword ptr [rbp-296], 0
  mov rax, [rdx+24]
  mov rdi, [rbp-280]
  mov qword ptr [rbp-280], 0
  mov rsi, [rbp-320]
  call rt_str_eq
  test rax, rax
  je .L202
  sub rbx, 1
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], rax
  mov rax, [rbp-272]
  mov qword ptr [rbp-272], 0
  mov qword ptr [rbp-32], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], rax
  mov rax, [rbp-312]
  mov qword ptr [rbp-312], 0
  mov qword ptr [rbp-48], rax
  jmp .L189
  .L202:
  mov rax, 0
  .L203:
  jmp .L201
  .L200:
  mov rax, 0
  .L201:
  jmp .L199
  .L198:
  cmp qword ptr [rbp-120], 14
  jne .L204
  .L198x:
  mov rdx, [rbp-112]
  mov rax, [rdx+8]
  mov qword ptr [rbp-336], rax
  mov rdx, [rbp-112]
  mov qword ptr [rbp-112], 0
  mov rax, [rdx+16]
  mov rax, [rbp-104]
  mov qword ptr [rbp-104], 0
  mov qword ptr [rbp-352], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-360], rax
  cmp qword ptr [rbp-360], 14
  jne .L206
  mov rdx, [rbp-352]
  mov rax, [rdx+8]
  mov qword ptr [rbp-368], rax
  mov rdx, [rbp-352]
  mov qword ptr [rbp-352], 0
  mov rax, [rdx+16]
  mov rdi, [rbp-336]
  mov qword ptr [rbp-336], 0
  mov rsi, [rbp-368]
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp rt_str_eq
  .L206:
  mov rax, 0
  .L207:
  jmp .L205
  .L204:
  cmp qword ptr [rbp-120], 2
  jne .L208
  .L204x:
  mov rdx, [rbp-112]
  mov rax, [rdx+8]
  mov qword ptr [rbp-384], rax
  mov rdx, [rbp-112]
  mov qword ptr [rbp-112], 0
  mov rax, [rdx+16]
  mov rax, [rbp-104]
  mov qword ptr [rbp-104], 0
  mov qword ptr [rbp-400], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-408], rax
  cmp qword ptr [rbp-408], 2
  jne .L210
  mov rdx, [rbp-400]
  mov rax, [rdx+8]
  mov qword ptr [rbp-416], rax
  mov rdx, [rbp-400]
  mov qword ptr [rbp-400], 0
  mov rax, [rdx+16]
  mov rdi, [rbp-384]
  mov qword ptr [rbp-384], 0
  mov rsi, [rbp-416]
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp rt_str_eq
  .L210:
  mov rax, 0
  .L211:
  jmp .L209
  .L208:
  cmp qword ptr [rbp-120], 1
  jne .L212
  .L208x:
  mov rdx, [rbp-112]
  mov rax, [rdx+8]
  mov qword ptr [rbp-432], rax
  mov rdx, [rbp-112]
  mov qword ptr [rbp-112], 0
  mov rax, [rdx+16]
  mov rax, [rbp-104]
  mov qword ptr [rbp-104], 0
  mov qword ptr [rbp-448], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-456], rax
  cmp qword ptr [rbp-456], 1
  jne .L214
  mov rdx, [rbp-448]
  mov rax, [rdx+8]
  mov qword ptr [rbp-464], rax
  mov rdx, [rbp-448]
  mov qword ptr [rbp-448], 0
  mov rax, [rdx+16]
  xor rax, rax
  mov r11, [rbp-432]
  mov r10, [rbp-464]
  cmp r11, r10
  sete al
  jmp .L215
  .L214:
  mov rax, 0
  .L215:
  jmp .L213
  .L212:
  cmp qword ptr [rbp-120], 0
  jne .L216
  .L212x:
  mov rdx, [rbp-112]
  mov rax, [rdx+8]
  mov qword ptr [rbp-480], rax
  mov rdx, [rbp-112]
  mov qword ptr [rbp-112], 0
  mov rax, [rdx+16]
  mov rax, [rbp-104]
  mov qword ptr [rbp-104], 0
  mov qword ptr [rbp-496], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-504], rax
  cmp qword ptr [rbp-504], 0
  jne .L218
  mov rdx, [rbp-496]
  mov rax, [rdx+8]
  mov qword ptr [rbp-512], rax
  mov rdx, [rbp-496]
  mov qword ptr [rbp-496], 0
  mov rax, [rdx+16]
  mov rdi, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rsi, [rbp-480]
  mov qword ptr [rbp-480], 0
  mov rdx, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rcx, [rbp-512]
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Measure_x46_sameFwdVar
  .L218:
  mov rax, 0
  .L219:
  jmp .L217
  .L216:
  mov rax, 0
  .L217:
  .L213:
  .L209:
  .L205:
  .L199:
  .L193:
  .L191:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Measure_x46_sameFwdArgs
vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Measure_x46_sameFwdArgs:
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 176
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-176], 0
  mov qword ptr [rbp-72], 0
  mov qword ptr [rbp-16], 0
  mov rbx, rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  mov qword ptr [rbp-40], rcx
  mov qword ptr [rbp-48], r8
  .L220:
  test rbx, rbx
  jg .L221
  .L220x:
  mov rax, 0
  jmp .L222
  .L221:
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-56], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-64], rax
  cmp qword ptr [rbp-64], 0
  jne .L223
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-80], rax
  cmp qword ptr [rbp-80], 0
  jne .L225
  mov rax, 1
  jmp .L226
  .L225:
  mov rax, 0
  .L226:
  jmp .L224
  .L223:
  cmp qword ptr [rbp-64], 1
  jne .L227
  .L223x:
  mov rdx, [rbp-56]
  mov rax, [rdx+8]
  mov qword ptr [rbp-88], rax
  mov rdx, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-96], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-104], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-112], rax
  cmp qword ptr [rbp-112], 0
  jne .L229
  mov rax, 0
  jmp .L230
  .L229:
  cmp qword ptr [rbp-112], 1
  jne .L231
  .L229x:
  mov rdx, [rbp-104]
  mov rax, [rdx+8]
  mov qword ptr [rbp-120], rax
  mov rdx, [rbp-104]
  mov qword ptr [rbp-104], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-128], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-136], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-144], rax
  mov rax, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov qword ptr [rbp-152], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-160], rax
  mov rax, [rbp-120]
  mov qword ptr [rbp-168], rax
  mov rdi, [rbp-136]
  mov rsi, [rbp-144]
  mov rdx, [rbp-152]
  mov rcx, [rbp-160]
  mov r8, [rbp-168]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Measure_x46_sameFwdArg
  test rax, rax
  je .L233
  sub rbx, 1
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], rax
  mov rax, [rbp-96]
  mov qword ptr [rbp-96], 0
  mov qword ptr [rbp-32], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], rax
  mov rax, [rbp-128]
  mov qword ptr [rbp-128], 0
  mov qword ptr [rbp-48], rax
  jmp .L220
  .L233:
  mov rax, 0
  .L234:
  jmp .L232
  .L231:
  call rt_trap_impossible
  .L232:
  .L230:
  jmp .L228
  .L227:
  call rt_trap_impossible
  .L228:
  .L224:
  .L222:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Measure_x46_lookupForwarder
vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Measure_x46_lookupForwarder:
  push rbp
  mov rbp, rsp
  sub rsp, 112
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-112], 0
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
  mov rax, [rbp-48]
  mov qword ptr [rbp-64], rax
  mov rdx, [rbp-64]
  mov rax, [rdx]
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-80], rax
  mov rdi, [rbp-72]
  mov rsi, [rbp-80]
  call rt_str_eq
  test rax, rax
  je .L238
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-88], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-96], rax
  mov rdx, [rbp-96]
  mov qword ptr [rdx], 1
  mov rax, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov rdx, [rbp-96]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-96]
  mov qword ptr [rbp-96], 0
  jmp .L239
  .L238:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-24], rax
  jmp .L235
  .L239:
  jmp .L237
  .L236:
  cmp qword ptr [rbp-40], 0
  jne .L240
  .L236x:
  call rt_alloc16
  mov qword ptr [rbp-104], rax
  mov rdx, [rbp-104]
  mov qword ptr [rdx], 0
  mov rax, [rbp-104]
  mov qword ptr [rbp-104], 0
  jmp .L241
  .L240:
  call rt_trap_impossible
  .L241:
  .L237:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Measure_x46_forwarderOfHit
vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Measure_x46_forwarderOfHit:
  push rbp
  mov rbp, rsp
  sub rsp, 304
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  mov qword ptr [rbp-40], rcx
  mov qword ptr [rbp-48], r8
  .L242:
  mov rdi, [rbp-40]
  mov rsi, [rbp-32]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Measure_x46_paramPositionOf
  mov qword ptr [rbp-56], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-64], rax
  cmp qword ptr [rbp-64], 1
  jne .L243
  mov rdx, [rbp-56]
  mov rax, [rdx+8]
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-80], rax
  mov rdi, [rbp-32]
  call vuna_Base_x46_Data_x46_List_x46_length
  mov qword ptr [rbp-88], rax
  mov rdi, [rbp-88]
  call rt_nat_to_int
  mov qword ptr [rbp-96], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-104], rax
  mov rax, [rbp-72]
  mov qword ptr [rbp-112], rax
  lea rax, [rip + .Llit_1]
  mov qword ptr [rbp-120], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-128], rax
  mov rdi, 48
  call rt_alloc_fast
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-136], rax
  mov rax, [rbp-80]
  mov rdx, [rbp-136]
  mov qword ptr [rdx], rax
  mov rax, [rbp-96]
  mov rdx, [rbp-136]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-104]
  mov rdx, [rbp-136]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-112]
  mov rdx, [rbp-136]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-120]
  mov rdx, [rbp-136]
  mov qword ptr [rdx+32], rax
  mov rax, [rbp-128]
  mov rdx, [rbp-136]
  mov qword ptr [rdx+40], rax
  mov rax, [rbp-136]
  mov qword ptr [rbp-144], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-152], rax
  mov rdx, [rbp-152]
  mov qword ptr [rdx], 1
  mov rax, [rbp-144]
  mov rdx, [rbp-152]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-152]
  jmp .L244
  .L243:
  cmp qword ptr [rbp-64], 0
  jne .L245
  .L243x:
  mov rdi, [rbp-40]
  mov rsi, [rbp-16]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Measure_x46_lookupForwarder
  mov qword ptr [rbp-160], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-168], rax
  cmp qword ptr [rbp-168], 1
  jne .L247
  mov rdx, [rbp-160]
  mov rax, [rdx+8]
  mov qword ptr [rbp-176], rax
  mov rdi, [rbp-48]
  call vuna_Base_x46_Data_x46_List_x46_length
  mov qword ptr [rbp-184], rax
  mov rdi, [rbp-184]
  call rt_nat_to_int
  mov qword ptr [rbp-192], rax
  mov rax, [rbp-176]
  mov qword ptr [rbp-200], rax
  mov rdx, [rbp-200]
  mov rax, [rdx+8]
  mov qword ptr [rbp-208], rax
  mov rdi, [rbp-192]
  mov rsi, [rbp-208]
  call rt_le_int
  test rax, rax
  je .L249
  mov rax, [rbp-24]
  mov qword ptr [rbp-216], rax
  mov rdi, [rbp-32]
  call vuna_Base_x46_Data_x46_List_x46_length
  mov qword ptr [rbp-224], rax
  mov rdi, [rbp-224]
  call rt_nat_to_int
  mov qword ptr [rbp-232], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-240], rax
  mov rax, -1
  mov qword ptr [rbp-248], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-256], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-264], rax
  mov rdi, 48
  call rt_alloc_fast
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-272], rax
  mov rax, [rbp-216]
  mov rdx, [rbp-272]
  mov qword ptr [rdx], rax
  mov rax, [rbp-232]
  mov rdx, [rbp-272]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-240]
  mov rdx, [rbp-272]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-248]
  mov rdx, [rbp-272]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-256]
  mov rdx, [rbp-272]
  mov qword ptr [rdx+32], rax
  mov rax, [rbp-264]
  mov rdx, [rbp-272]
  mov qword ptr [rdx+40], rax
  mov rax, [rbp-272]
  mov qword ptr [rbp-280], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-288], rax
  mov rdx, [rbp-288]
  mov qword ptr [rdx], 1
  mov rax, [rbp-280]
  mov rdx, [rbp-288]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-288]
  jmp .L250
  .L249:
  call rt_alloc16
  mov qword ptr [rbp-296], rax
  mov rdx, [rbp-296]
  mov qword ptr [rdx], 0
  mov rax, [rbp-296]
  .L250:
  jmp .L248
  .L247:
  cmp qword ptr [rbp-168], 0
  jne .L251
  .L247x:
  call rt_alloc16
  mov qword ptr [rbp-304], rax
  mov rdx, [rbp-304]
  mov qword ptr [rdx], 0
  mov rax, [rbp-304]
  jmp .L252
  .L251:
  call rt_trap_impossible
  .L252:
  .L248:
  jmp .L246
  .L245:
  call rt_trap_impossible
  .L246:
  .L244:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Measure_x46_forwarderOfCall
vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Measure_x46_forwarderOfCall:
  push rbp
  mov rbp, rsp
  sub rsp, 64
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  mov qword ptr [rbp-40], rcx
  mov qword ptr [rbp-48], r8
  .L253:
  mov rdi, [rbp-48]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Measure_x46_fwdTmplsOk
  test rax, rax
  je .L254
  mov rdi, [rbp-48]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Measure_x46_notEmpty
  jmp .L255
  .L254:
  mov rax, 0
  .L255:
  test rax, rax
  je .L256
  .L255x:
  mov rdi, [rbp-24]
  mov rsi, [rbp-48]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Measure_x46_anyMentionsName
  test rax, rax
  je .L258
  call rt_alloc16
  mov qword ptr [rbp-56], rax
  mov rdx, [rbp-56]
  mov qword ptr [rdx], 0
  mov rax, [rbp-56]
  jmp .L259
  .L258:
  mov rdi, [rbp-16]
  mov rsi, [rbp-24]
  mov rdx, [rbp-32]
  mov rcx, [rbp-40]
  mov r8, [rbp-48]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Measure_x46_forwarderOfHit
  .L259:
  jmp .L257
  .L256:
  call rt_alloc16
  mov qword ptr [rbp-64], rax
  mov rdx, [rbp-64]
  mov qword ptr [rdx], 0
  mov rax, [rbp-64]
  .L257:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Measure_x46_forwarderOfClause
vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Measure_x46_forwarderOfClause:
  push rbp
  mov rbp, rsp
  sub rsp, 176
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  .L260:
  mov rax, [rbp-32]
  mov qword ptr [rbp-40], rax
  mov rdx, [rbp-40]
  mov rax, [rdx]
  mov qword ptr [rbp-48], rax
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov qword ptr [rbp-56], rax
  mov rdi, [rbp-48]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Measure_x46_pvarParamsOf
  mov qword ptr [rbp-64], rax
  mov rdi, [rbp-64]
  call vuna_Base_x46_Data_x46_List_x46_length
  mov qword ptr [rbp-72], rax
  mov rdi, [rbp-72]
  call rt_nat_to_int
  mov qword ptr [rbp-80], rax
  mov rdi, [rbp-48]
  call vuna_Base_x46_Data_x46_List_x46_length
  mov qword ptr [rbp-88], rax
  mov rdi, [rbp-88]
  call rt_nat_to_int
  mov qword ptr [rbp-96], rax
  mov rdi, [rbp-80]
  mov rsi, [rbp-96]
  call rt_eq_int
  test rax, rax
  je .L261
  mov rdi, [rbp-64]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Measure_x46_notEmpty
  jmp .L262
  .L261:
  mov rax, 0
  .L262:
  test rax, rax
  je .L263
  .L262x:
  mov rdi, [rbp-56]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Measure_x46_spineOf
  mov qword ptr [rbp-112], rax
  mov rdx, [rbp-112]
  mov rax, [rdx]
  mov qword ptr [rbp-120], rax
  mov rdx, [rbp-112]
  mov rax, [rdx+8]
  mov qword ptr [rbp-128], rax
  mov rax, [rbp-120]
  mov qword ptr [rbp-136], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-144], rax
  cmp qword ptr [rbp-144], 0
  jne .L265
  mov rdx, [rbp-136]
  mov rax, [rdx+8]
  mov qword ptr [rbp-152], rax
  mov rdx, [rbp-136]
  mov rax, [rdx+16]
  mov rdi, [rbp-16]
  mov rsi, [rbp-24]
  mov rdx, [rbp-64]
  mov rcx, [rbp-152]
  mov r8, [rbp-128]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Measure_x46_forwarderOfCall
  .L265:
  call rt_alloc16
  mov qword ptr [rbp-168], rax
  mov rdx, [rbp-168]
  mov qword ptr [rdx], 0
  mov rax, [rbp-168]
  .L266:
  jmp .L264
  .L263:
  call rt_alloc16
  mov qword ptr [rbp-176], rax
  mov rdx, [rbp-176]
  mov qword ptr [rdx], 0
  mov rax, [rbp-176]
  .L264:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Measure_x46_takeArgs
vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Measure_x46_takeArgs:
  push rbp
  mov rbp, rsp
  sub rsp, 112
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L267:
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 1
  jne .L268
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-48], rax
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-56], rax
  mov rax, [rbp-16]
  test rax, rax
  jg .L270
  call rt_alloc16
  mov qword ptr [rbp-64], rax
  mov rdx, [rbp-64]
  mov qword ptr [rdx], 0
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], 0
  jmp .L271
  .L270:
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-16]
  sub rax, 1
  mov qword ptr [rbp-80], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-88], rax
  mov rdi, [rbp-80]
  mov rsi, [rbp-88]
  mov qword ptr [rbp-88], 0
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Measure_x46_takeArgs
  mov qword ptr [rbp-96], rax
  call rt_alloc32
  mov qword ptr [rbp-104], rax
  mov rdx, [rbp-104]
  mov qword ptr [rdx], 1
  mov rax, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov rdx, [rbp-104]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-96]
  mov qword ptr [rbp-96], 0
  mov rdx, [rbp-104]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-104]
  .L271:
  jmp .L269
  .L268:
  cmp qword ptr [rbp-40], 0
  jne .L272
  .L268x:
  call rt_alloc16
  mov qword ptr [rbp-112], rax
  mov rdx, [rbp-112]
  mov qword ptr [rdx], 0
  mov rax, [rbp-112]
  mov qword ptr [rbp-112], 0
  jmp .L273
  .L272:
  call rt_trap_impossible
  .L273:
  .L269:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Measure_x46_dropArgs
vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Measure_x46_dropArgs:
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
  .L274:
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 1
  jne .L275
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-48], rax
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-56], rax
  test rbx, rbx
  jg .L277
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-64], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-72], rax
  call rt_alloc32
  mov qword ptr [rbp-80], rax
  mov rdx, [rbp-80]
  mov qword ptr [rdx], 1
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov rdx, [rbp-80]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov rdx, [rbp-80]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-80]
  mov qword ptr [rbp-80], 0
  jmp .L278
  .L277:
  sub rbx, 1
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-24], rax
  jmp .L274
  .L278:
  jmp .L276
  .L275:
  cmp qword ptr [rbp-40], 0
  jne .L279
  .L275x:
  call rt_alloc16
  mov qword ptr [rbp-88], rax
  mov rdx, [rbp-88]
  mov qword ptr [rdx], 0
  mov rax, [rbp-88]
  mov qword ptr [rbp-88], 0
  jmp .L280
  .L279:
  call rt_trap_impossible
  .L280:
  .L276:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Measure_x46_sumF
vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Measure_x46_sumF:
  push rbp
  mov rbp, rsp
  sub rsp, 64
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L281:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-32], rax
  cmp qword ptr [rbp-32], 1
  jne .L282
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov qword ptr [rbp-40], rax
  mov rdx, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-48], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-56], rax
  mov rdi, [rbp-48]
  mov qword ptr [rbp-48], 0
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Measure_x46_sumF
  mov qword ptr [rbp-64], rax
  mov rdi, [rbp-56]
  mov rsi, [rbp-64]
  mov rsp, rbp
  pop rbp
  jmp rt_add
  .L282:
  cmp qword ptr [rbp-32], 0
  jne .L284
  .L282x:
  mov rax, 0
  jmp .L285
  .L284:
  call rt_trap_impossible
  .L285:
  .L283:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Measure_x46_templWeight
vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Measure_x46_templWeight:
  push rbp
  mov rbp, rsp
  sub rsp, 160
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-160], 0
  mov qword ptr [rbp-96], 0
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-16], rdi
  .L286:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-32], rax
  cmp qword ptr [rbp-32], 9
  jne .L287
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov qword ptr [rbp-40], rax
  mov rdx, [rbp-24]
  mov rax, [rdx+16]
  mov rdx, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rax, [rdx+24]
  mov rax, 1
  mov qword ptr [rbp-64], rax
  mov rdi, [rbp-40]
  mov qword ptr [rbp-40], 0
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Measure_x46_templWeight
  mov qword ptr [rbp-72], rax
  mov rdi, [rbp-64]
  mov rsi, [rbp-72]
  mov rsp, rbp
  pop rbp
  jmp rt_add
  .L287:
  cmp qword ptr [rbp-32], 4
  jne .L289
  .L287x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov qword ptr [rbp-80], rax
  mov rdx, [rbp-24]
  mov rax, [rdx+16]
  mov qword ptr [rbp-88], rax
  mov rdx, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rax, [rdx+24]
  mov rax, 1
  mov qword ptr [rbp-104], rax
  mov rdi, [rbp-80]
  mov qword ptr [rbp-80], 0
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Measure_x46_templWeight
  mov qword ptr [rbp-112], rax
  mov rdi, [rbp-104]
  mov rsi, [rbp-112]
  mov qword ptr [rbp-112], 0
  call rt_add
  mov qword ptr [rbp-120], rax
  lea rax, [rip + vuna_static_vuna_gv_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Measure_x46_templWeight_1]
  mov qword ptr [rbp-128], rax
  mov rax, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov qword ptr [rbp-136], rax
  mov rdi, [rbp-128]
  mov qword ptr [rbp-128], 0
  mov rsi, [rbp-136]
  mov qword ptr [rbp-136], 0
  call vuna_Base_x46_Data_x46_List_x46_map
  mov qword ptr [rbp-144], rax
  mov rdi, [rbp-144]
  mov qword ptr [rbp-144], 0
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Measure_x46_sumF
  mov qword ptr [rbp-152], rax
  mov rdi, [rbp-120]
  mov rsi, [rbp-152]
  mov rsp, rbp
  pop rbp
  jmp rt_add
  .L289:
  mov rax, 1
  .L290:
  .L288:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_gv_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Measure_x46_templWeight
vuna_gv_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Measure_x46_templWeight:
  mov rdi, rsi
  jmp vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Measure_x46_templWeight
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Measure_x46_templsWeight
vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Measure_x46_templsWeight:
  push rbp
  mov rbp, rsp
  sub rsp, 48
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .p2align 4
  .L291:
  lea rax, [rip + vuna_static_vuna_gv_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Measure_x46_templWeight_1]
  mov qword ptr [rbp-24], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-32], rax
  mov rdi, [rbp-24]
  mov rsi, [rbp-32]
  call vuna_Base_x46_Data_x46_List_x46_map
  mov qword ptr [rbp-40], rax
  mov rdi, [rbp-40]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Measure_x46_sumF
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Measure_x46_sameForwarder
vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Measure_x46_sameForwarder:
  push rbp
  mov rbp, rsp
  sub rsp, 256
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L292:
  mov rax, [rbp-16]
  mov qword ptr [rbp-32], rax
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-40], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-48], rax
  mov rdx, [rbp-48]
  mov rax, [rdx+8]
  mov qword ptr [rbp-56], rax
  mov rdi, [rbp-40]
  mov rsi, [rbp-56]
  call rt_eq_int
  test rax, rax
  je .L293
  mov rax, [rbp-16]
  mov qword ptr [rbp-64], rax
  mov rdx, [rbp-64]
  mov rax, [rdx+24]
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-80], rax
  mov rdx, [rbp-80]
  mov rax, [rdx+24]
  mov qword ptr [rbp-88], rax
  mov rdi, [rbp-72]
  mov rsi, [rbp-88]
  call rt_eq_int
  jmp .L294
  .L293:
  mov rax, 0
  .L294:
  test rax, rax
  je .L295
  .L294x:
  mov rax, [rbp-16]
  mov qword ptr [rbp-96], rax
  mov rdx, [rbp-96]
  mov rax, [rdx+32]
  mov qword ptr [rbp-104], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-112], rax
  mov rdx, [rbp-112]
  mov rax, [rdx+32]
  mov qword ptr [rbp-120], rax
  mov rdi, [rbp-104]
  mov rsi, [rbp-120]
  call rt_str_eq
  jmp .L296
  .L295:
  mov rax, 0
  .L296:
  test rax, rax
  je .L297
  .L296x:
  mov rax, 2
  mov qword ptr [rbp-128], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-136], rax
  mov rdx, [rbp-136]
  mov rax, [rdx+40]
  mov qword ptr [rbp-144], rax
  mov rdi, [rbp-144]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Measure_x46_templsWeight
  mov qword ptr [rbp-152], rax
  mov rdi, [rbp-128]
  mov rsi, [rbp-152]
  call rt_add
  mov qword ptr [rbp-160], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-168], rax
  mov rdx, [rbp-168]
  mov rax, [rdx+40]
  mov qword ptr [rbp-176], rax
  mov rdi, [rbp-176]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Measure_x46_templsWeight
  mov qword ptr [rbp-184], rax
  mov rdi, [rbp-160]
  mov rsi, [rbp-184]
  call rt_add
  mov qword ptr [rbp-192], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-200], rax
  mov rdx, [rbp-200]
  mov rax, [rdx+16]
  mov qword ptr [rbp-208], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-216], rax
  mov rdx, [rbp-216]
  mov rax, [rdx+40]
  mov qword ptr [rbp-224], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-232], rax
  mov rdx, [rbp-232]
  mov rax, [rdx+16]
  mov qword ptr [rbp-240], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-248], rax
  mov rdx, [rbp-248]
  mov rax, [rdx+40]
  mov qword ptr [rbp-256], rax
  mov rdi, [rbp-192]
  mov rsi, [rbp-208]
  mov rdx, [rbp-224]
  mov rcx, [rbp-240]
  mov r8, [rbp-256]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Measure_x46_sameFwdArgs
  .L297:
  mov rax, 0
  .L298:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Measure_x46_matchForwarders
vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Measure_x46_matchForwarders:
  push rbp
  mov rbp, rsp
  sub rsp, 128
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-128], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  .L299:
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-40], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-48], rax
  cmp qword ptr [rbp-48], 1
  jne .L300
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov qword ptr [rbp-56], rax
  mov rdx, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-64], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-80], rax
  mov rdx, [rbp-80]
  mov rax, [rdx]
  mov qword ptr [rbp-88], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-96], rax
  mov rdi, [rbp-72]
  mov rsi, [rbp-88]
  mov rdx, [rbp-96]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Measure_x46_forwarderOfClause
  mov qword ptr [rbp-104], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-112], rax
  cmp qword ptr [rbp-112], 1
  jne .L302
  mov rdx, [rbp-104]
  mov qword ptr [rbp-104], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-120], rax
  mov rdi, [rbp-24]
  mov rsi, [rbp-120]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Measure_x46_sameForwarder
  test rax, rax
  je .L304
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-32], rax
  jmp .L299
  .L304:
  mov rax, 0
  .L305:
  jmp .L303
  .L302:
  cmp qword ptr [rbp-112], 0
  jne .L306
  .L302x:
  mov rax, 0
  jmp .L307
  .L306:
  call rt_trap_impossible
  .L307:
  .L303:
  jmp .L301
  .L300:
  cmp qword ptr [rbp-48], 0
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
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Measure_x46_forwarderOfGroup
vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Measure_x46_forwarderOfGroup:
  push rbp
  mov rbp, rsp
  sub rsp, 144
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L310:
  mov rax, [rbp-24]
  mov qword ptr [rbp-32], rax
  mov rdx, [rbp-32]
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-56], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-64], rax
  cmp qword ptr [rbp-64], 1
  jne .L311
  mov rdx, [rbp-56]
  mov rax, [rdx+8]
  mov qword ptr [rbp-72], rax
  mov rdx, [rbp-56]
  mov rax, [rdx+16]
  mov qword ptr [rbp-80], rax
  mov rdi, [rbp-16]
  mov rsi, [rbp-40]
  mov rdx, [rbp-72]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Measure_x46_forwarderOfClause
  mov qword ptr [rbp-88], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-96], rax
  cmp qword ptr [rbp-96], 1
  jne .L313
  mov rdx, [rbp-88]
  mov rax, [rdx+8]
  mov qword ptr [rbp-104], rax
  mov rdi, [rbp-16]
  mov rsi, [rbp-104]
  mov rdx, [rbp-80]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Measure_x46_matchForwarders
  test rax, rax
  je .L315
  mov rax, [rbp-104]
  mov qword ptr [rbp-112], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-120], rax
  mov rdx, [rbp-120]
  mov qword ptr [rdx], 1
  mov rax, [rbp-112]
  mov rdx, [rbp-120]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-120]
  jmp .L316
  .L315:
  call rt_alloc16
  mov qword ptr [rbp-128], rax
  mov rdx, [rbp-128]
  mov qword ptr [rdx], 0
  mov rax, [rbp-128]
  .L316:
  jmp .L314
  .L313:
  cmp qword ptr [rbp-96], 0
  jne .L317
  .L313x:
  call rt_alloc16
  mov qword ptr [rbp-136], rax
  mov rdx, [rbp-136]
  mov qword ptr [rdx], 0
  mov rax, [rbp-136]
  jmp .L318
  .L317:
  call rt_trap_impossible
  .L318:
  .L314:
  jmp .L312
  .L311:
  call rt_alloc16
  mov qword ptr [rbp-144], rax
  mov rdx, [rbp-144]
  mov qword ptr [rdx], 0
  mov rax, [rbp-144]
  .L312:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Measure_x46_forwardersScan
vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Measure_x46_forwardersScan:
  push rbp
  mov rbp, rsp
  sub rsp, 112
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  .L319:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-40], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-48], rax
  cmp qword ptr [rbp-48], 1
  jne .L320
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov qword ptr [rbp-56], rax
  mov rdx, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-64], rax
  mov rdi, [rbp-24]
  mov rsi, [rbp-56]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Measure_x46_forwarderOfGroup
  mov qword ptr [rbp-72], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-80], rax
  cmp qword ptr [rbp-80], 1
  jne .L322
  mov rdx, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-88], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-16], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], rax
  mov rax, [rbp-88]
  mov qword ptr [rbp-96], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-104], rax
  call rt_alloc32
  mov qword ptr [rbp-112], rax
  mov rdx, [rbp-112]
  mov qword ptr [rdx], 1
  mov rax, [rbp-96]
  mov rdx, [rbp-112]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-104]
  mov rdx, [rbp-112]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-112]
  mov qword ptr [rbp-32], rax
  jmp .L319
  .L322:
  cmp qword ptr [rbp-80], 0
  jne .L324
  .L322x:
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-16], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], rax
  jmp .L319
  .L324:
  call rt_trap_impossible
  .L325:
  .L323:
  jmp .L321
  .L320:
  cmp qword ptr [rbp-48], 0
  jne .L326
  .L320x:
  mov rdi, [rbp-32]
  mov rsp, rbp
  pop rbp
  jmp vuna_Base_x46_Data_x46_List_x46_reverse
  .L326:
  call rt_trap_impossible
  .L327:
  .L321:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Measure_x46_forwardersFix
vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Measure_x46_forwardersFix:
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 112
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-112], 0
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-16], rdi
  mov rbx, rsi
  mov qword ptr [rbp-32], rdx
  .L328:
  test rbx, rbx
  jg .L329
  .L328x:
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  jmp .L330
  .L329:
  mov rax, [rbp-16]
  mov qword ptr [rbp-40], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-48], rax
  call rt_alloc16
  mov qword ptr [rbp-56], rax
  mov rdx, [rbp-56]
  mov qword ptr [rdx], 0
  mov rax, [rbp-56]
  mov qword ptr [rbp-64], rax
  mov rdi, [rbp-40]
  mov rsi, [rbp-48]
  mov rdx, [rbp-64]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Measure_x46_forwardersScan
  mov qword ptr [rbp-72], rax
  mov rdi, [rbp-72]
  call vuna_Base_x46_Data_x46_List_x46_length
  mov qword ptr [rbp-80], rax
  mov rdi, [rbp-80]
  call rt_nat_to_int
  mov qword ptr [rbp-88], rax
  mov rdi, [rbp-32]
  mov qword ptr [rbp-32], 0
  call vuna_Base_x46_Data_x46_List_x46_length
  mov qword ptr [rbp-96], rax
  mov rdi, [rbp-96]
  call rt_nat_to_int
  mov qword ptr [rbp-104], rax
  mov rdi, [rbp-88]
  mov rsi, [rbp-104]
  call rt_eq_int
  test rax, rax
  je .L331
  mov rax, [rbp-72]
  mov qword ptr [rbp-72], 0
  jmp .L332
  .L331:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], rax
  sub rbx, 1
  mov rax, [rbp-72]
  mov qword ptr [rbp-32], rax
  jmp .L328
  .L332:
  .L330:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Measure_x46_forwardersOf
vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Measure_x46_forwardersOf:
  push rbp
  mov rbp, rsp
  sub rsp, 64
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L333:
  mov rdi, [rbp-16]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Measure_x46_groupDefs
  mov qword ptr [rbp-24], rax
  mov qword ptr [rbp-32], rax
  mov rdi, [rbp-24]
  call vuna_Base_x46_Data_x46_List_x46_length
  mov qword ptr [rbp-40], rax
  mov rdi, [rbp-40]
  call rt_nat_to_int
  mov qword ptr [rbp-48], rax
  call rt_alloc16
  mov qword ptr [rbp-56], rax
  mov rdx, [rbp-56]
  mov qword ptr [rdx], 0
  mov rax, [rbp-56]
  mov qword ptr [rbp-64], rax
  mov rdi, [rbp-32]
  mov rsi, [rbp-48]
  mov rdx, [rbp-64]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Measure_x46_forwardersFix
.globl vuna_gv_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Measure_x46_declFuel
vuna_gv_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Measure_x46_declFuel:
  mov rdi, rsi
  jmp vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Measure_x46_declFuel
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Measure_x46_declFuel
vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Measure_x46_declFuel:
  push rbp
  mov rbp, rsp
  sub rsp, 144
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-144], 0
  mov qword ptr [rbp-136], 0
  mov qword ptr [rbp-120], 0
  mov qword ptr [rbp-112], 0
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-16], rdi
  .L334:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-32], rax
  cmp qword ptr [rbp-32], 7
  jne .L335
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov rdx, [rbp-24]
  mov rax, [rdx+16]
  mov rdx, [rbp-24]
  mov rax, [rdx+24]
  mov qword ptr [rbp-56], rax
  mov rdx, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rax, [rdx+32]
  mov rax, 64
  mov qword ptr [rbp-72], rax
  lea rax, [rip + vuna_static_vuna_gv_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Measure_x46_declFuel_1]
  mov qword ptr [rbp-80], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-88], rax
  mov rdi, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov rsi, [rbp-88]
  mov qword ptr [rbp-88], 0
  call vuna_Base_x46_Data_x46_List_x46_map
  mov qword ptr [rbp-96], rax
  mov rdi, [rbp-96]
  mov qword ptr [rbp-96], 0
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Measure_x46_sumF
  mov qword ptr [rbp-104], rax
  mov rdi, [rbp-72]
  mov rsi, [rbp-104]
  mov rsp, rbp
  pop rbp
  jmp rt_add
  .L335:
  cmp qword ptr [rbp-32], 4
  jne .L337
  .L335x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov rdx, [rbp-24]
  mov rax, [rdx+16]
  mov rdx, [rbp-24]
  mov rax, [rdx+24]
  mov qword ptr [rbp-128], rax
  mov rdx, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rax, [rdx+32]
  mov rdi, 64
  mov rsi, [rbp-128]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Frontend_x46_AstQuery_x46_exprBudget
  .L337:
  mov rax, 0
  .L338:
  .L336:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Measure_x46_clausesOfDefTbl
vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Measure_x46_clausesOfDefTbl:
  push rbp
  mov rbp, rsp
  sub rsp, 64
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L339:
  mov rdi, [rip + rt_caf_Hashable_6a959e8f52297980_String]
  mov rsi, [rip + rt_caf_Eq_3a1097edcb32d251_String]
  mov rdx, [rbp-16]
  mov rcx, [rbp-24]
  call vuna_Base_x46_Container_x46_HashMap_x46_lookup
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 1
  jne .L340
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  jmp .L341
  .L340:
  cmp qword ptr [rbp-40], 0
  jne .L342
  .L340x:
  call rt_alloc16
  mov qword ptr [rbp-56], rax
  mov rdx, [rbp-56]
  mov qword ptr [rdx], 0
  mov rax, [rbp-56]
  jmp .L343
  .L342:
  call rt_trap_impossible
  .L343:
  .L341:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Measure_x46_defArity
vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Measure_x46_defArity:
  push rbp
  mov rbp, rsp
  sub rsp, 80
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L344:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-32], rax
  cmp qword ptr [rbp-32], 1
  jne .L345
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov qword ptr [rbp-40], rax
  mov rdx, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-48], rax
  mov rdi, [rbp-40]
  mov qword ptr [rbp-40], 0
  call vuna_Base_x46_Data_x46_Pair_x46_firstOf
  mov qword ptr [rbp-56], rax
  mov rdi, [rbp-56]
  mov qword ptr [rbp-56], 0
  call vuna_Base_x46_Data_x46_List_x46_length
  mov qword ptr [rbp-64], rax
  mov rdi, [rbp-64]
  mov qword ptr [rbp-64], 0
  call rt_nat_to_int
  mov qword ptr [rbp-72], rax
  mov rdi, [rbp-48]
  mov qword ptr [rbp-48], 0
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Measure_x46_defArity
  mov qword ptr [rbp-80], rax
  mov rdi, [rbp-72]
  mov rsi, [rbp-80]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Measure_x46_maxInt
  .L345:
  cmp qword ptr [rbp-32], 0
  jne .L347
  .L345x:
  mov rax, 0
  jmp .L348
  .L347:
  call rt_trap_impossible
  .L348:
  .L346:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Measure_x46_maxArityOf
vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Measure_x46_maxArityOf:
  push rbp
  mov rbp, rsp
  sub rsp, 80
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L349:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 1
  jne .L350
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-48], rax
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-56], rax
  mov rdi, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rsi, [rbp-24]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Measure_x46_clausesOfDefTbl
  mov qword ptr [rbp-64], rax
  mov rdi, [rbp-64]
  mov qword ptr [rbp-64], 0
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Measure_x46_defArity
  mov qword ptr [rbp-72], rax
  mov rdi, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov rsi, [rbp-24]
  mov qword ptr [rbp-24], 0
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Measure_x46_maxArityOf
  mov qword ptr [rbp-80], rax
  mov rdi, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov rsi, [rbp-80]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Measure_x46_maxInt
  .L350:
  cmp qword ptr [rbp-40], 0
  jne .L352
  .L350x:
  mov rax, 0
  jmp .L353
  .L352:
  call rt_trap_impossible
  .L353:
  .L351:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Measure_x46_ctorNameOf
vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Measure_x46_ctorNameOf:
  push rbp
  mov rbp, rsp
  sub rsp, 64
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .p2align 4
  .L354:
  mov rax, [rbp-16]
  mov qword ptr [rbp-24], rax
  mov rdx, [rbp-24]
  mov rax, [rdx]
  mov qword ptr [rbp-32], rax
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov rdx, [rbp-24]
  mov rax, [rdx+16]
  mov rdx, [rbp-24]
  mov rax, [rdx+24]
  mov rax, [rbp-32]
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_gv_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Measure_x46_ctorNameOf
vuna_gv_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Measure_x46_ctorNameOf:
  mov rdi, rsi
  jmp vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Measure_x46_ctorNameOf
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Measure_x46_ctorNamesOf
vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Measure_x46_ctorNamesOf:
  push rbp
  mov rbp, rsp
  sub rsp, 464
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-464], 0
  mov qword ptr [rbp-448], 0
  mov qword ptr [rbp-440], 0
  mov qword ptr [rbp-432], 0
  mov qword ptr [rbp-424], 0
  mov qword ptr [rbp-416], 0
  mov qword ptr [rbp-408], 0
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
  mov qword ptr [rbp-232], 0
  mov qword ptr [rbp-224], 0
  mov qword ptr [rbp-216], 0
  mov qword ptr [rbp-208], 0
  mov qword ptr [rbp-200], 0
  mov qword ptr [rbp-192], 0
  mov qword ptr [rbp-144], 0
  mov qword ptr [rbp-136], 0
  mov qword ptr [rbp-128], 0
  mov qword ptr [rbp-120], 0
  mov qword ptr [rbp-112], 0
  mov qword ptr [rbp-104], 0
  mov qword ptr [rbp-88], 0
  mov qword ptr [rbp-80], 0
  mov qword ptr [rbp-72], 0
  mov qword ptr [rbp-16], rdi
  .L355:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-32], rax
  cmp qword ptr [rbp-32], 1
  jne .L356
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
  jne .L358
  mov rdx, [rbp-56]
  mov rax, [rdx+8]
  mov rdx, [rbp-56]
  mov rax, [rdx+16]
  mov rdx, [rbp-56]
  mov rax, [rdx+24]
  mov rdx, [rbp-56]
  mov rax, [rdx+32]
  mov qword ptr [rbp-96], rax
  mov rdx, [rbp-56]
  mov rax, [rdx+40]
  mov rdx, [rbp-56]
  mov rax, [rdx+48]
  mov rdx, [rbp-56]
  mov rax, [rdx+56]
  mov rdx, [rbp-56]
  mov rax, [rdx+64]
  mov rdx, [rbp-56]
  mov rax, [rdx+72]
  mov rdx, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov rax, [rdx+80]
  lea rax, [rip + vuna_static_vuna_gv_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Measure_x46_ctorNameOf_1]
  mov qword ptr [rbp-152], rax
  mov rax, [rbp-96]
  mov qword ptr [rbp-96], 0
  mov qword ptr [rbp-160], rax
  mov rdi, [rbp-152]
  mov qword ptr [rbp-152], 0
  mov rsi, [rbp-160]
  mov qword ptr [rbp-160], 0
  call vuna_Base_x46_Data_x46_List_x46_map
  mov qword ptr [rbp-168], rax
  mov rdi, [rbp-48]
  mov qword ptr [rbp-48], 0
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Measure_x46_ctorNamesOf
  mov qword ptr [rbp-176], rax
  mov rdi, [rbp-168]
  mov qword ptr [rbp-168], 0
  mov rsi, [rbp-176]
  mov rsp, rbp
  pop rbp
  jmp vuna_Base_x46_Data_x46_List_x46_append
  .L358:
  cmp qword ptr [rbp-64], 5
  jne .L360
  .L358x:
  mov rdx, [rbp-56]
  mov rax, [rdx+8]
  mov qword ptr [rbp-184], rax
  mov rdx, [rbp-56]
  mov rax, [rdx+16]
  mov rdx, [rbp-56]
  mov rax, [rdx+24]
  mov rdx, [rbp-56]
  mov rax, [rdx+32]
  mov rdx, [rbp-56]
  mov rax, [rdx+40]
  mov rdx, [rbp-56]
  mov rax, [rdx+48]
  mov rdx, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov rax, [rdx+56]
  mov rax, [rbp-184]
  mov qword ptr [rbp-184], 0
  mov qword ptr [rbp-240], rax
  mov rdi, [rbp-48]
  mov qword ptr [rbp-48], 0
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Measure_x46_ctorNamesOf
  mov qword ptr [rbp-248], rax
  call rt_alloc32
  mov qword ptr [rbp-256], rax
  mov rdx, [rbp-256]
  mov qword ptr [rdx], 1
  mov rax, [rbp-240]
  mov qword ptr [rbp-240], 0
  mov rdx, [rbp-256]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-248]
  mov qword ptr [rbp-248], 0
  mov rdx, [rbp-256]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-256]
  mov qword ptr [rbp-256], 0
  jmp .L361
  .L360:
  cmp qword ptr [rbp-64], 1
  jne .L362
  .L360x:
  mov rdx, [rbp-56]
  mov rax, [rdx+8]
  mov rdx, [rbp-56]
  mov rax, [rdx+16]
  mov rdx, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov rax, [rdx+24]
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-16], rax
  jmp .L355
  .L362:
  cmp qword ptr [rbp-64], 2
  jne .L364
  .L362x:
  mov rdx, [rbp-56]
  mov rax, [rdx+8]
  mov rdx, [rbp-56]
  mov rax, [rdx+16]
  mov rdx, [rbp-56]
  mov rax, [rdx+24]
  mov rdx, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov rax, [rdx+32]
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-16], rax
  jmp .L355
  .L364:
  cmp qword ptr [rbp-64], 3
  jne .L366
  .L364x:
  mov rdx, [rbp-56]
  mov rax, [rdx+8]
  mov rdx, [rbp-56]
  mov rax, [rdx+16]
  mov rdx, [rbp-56]
  mov rax, [rdx+24]
  mov rdx, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov rax, [rdx+32]
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-16], rax
  jmp .L355
  .L366:
  cmp qword ptr [rbp-64], 4
  jne .L368
  .L366x:
  mov rdx, [rbp-56]
  mov rax, [rdx+8]
  mov rdx, [rbp-56]
  mov rax, [rdx+16]
  mov rdx, [rbp-56]
  mov rax, [rdx+24]
  mov rdx, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov rax, [rdx+32]
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-16], rax
  jmp .L355
  .L368:
  cmp qword ptr [rbp-64], 6
  jne .L370
  .L368x:
  mov rdx, [rbp-56]
  mov rax, [rdx+8]
  mov rdx, [rbp-56]
  mov rax, [rdx+16]
  mov rdx, [rbp-56]
  mov rax, [rdx+24]
  mov rdx, [rbp-56]
  mov rax, [rdx+32]
  mov rdx, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov rax, [rdx+40]
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-16], rax
  jmp .L355
  .L370:
  cmp qword ptr [rbp-64], 7
  jne .L372
  .L370x:
  mov rdx, [rbp-56]
  mov rax, [rdx+8]
  mov rdx, [rbp-56]
  mov rax, [rdx+16]
  mov rdx, [rbp-56]
  mov rax, [rdx+24]
  mov rdx, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov rax, [rdx+32]
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-16], rax
  jmp .L355
  .L372:
  call rt_trap_impossible
  .L373:
  .L371:
  .L369:
  .L367:
  .L365:
  .L363:
  .L361:
  .L359:
  jmp .L357
  .L356:
  cmp qword ptr [rbp-32], 0
  jne .L374
  .L356x:
  call rt_alloc16
  mov qword ptr [rbp-456], rax
  mov rdx, [rbp-456]
  mov qword ptr [rdx], 0
  mov rax, [rbp-456]
  mov qword ptr [rbp-456], 0
  jmp .L375
  .L374:
  call rt_trap_impossible
  .L375:
  .L357:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Measure_x46_patSizeStrict
vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Measure_x46_patSizeStrict:
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 704
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-584], 0
  mov qword ptr [rbp-456], 0
  mov qword ptr [rbp-440], 0
  mov qword ptr [rbp-312], 0
  mov qword ptr [rbp-280], 0
  mov qword ptr [rbp-264], 0
  mov qword ptr [rbp-128], 0
  mov qword ptr [rbp-80], 0
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-16], rdi
  mov rbx, rsi
  mov qword ptr [rbp-32], rdx
  mov qword ptr [rbp-40], rcx
  .L376:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-48], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-56], rax
  cmp qword ptr [rbp-56], 6
  jne .L377
  mov rdx, [rbp-48]
  mov rax, [rdx+8]
  mov rdx, [rbp-48]
  mov rax, [rdx+16]
  mov qword ptr [rbp-72], rax
  mov rdx, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rax, [rdx+24]
  mov rax, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov qword ptr [rbp-88], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-96], rax
  cmp qword ptr [rbp-96], 1
  jne .L379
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
  mov rdx, [rbp-120]
  mov qword ptr [rbp-120], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-136], rax
  mov rax, [rbp-112]
  mov qword ptr [rbp-112], 0
  mov qword ptr [rbp-144], rax
  mov qword ptr [rbp-152], rbx
  mov rax, [rbp-32]
  mov qword ptr [rbp-160], rax
  mov rax, 1
  mov qword ptr [rbp-168], rax
  mov rax, [rbp-136]
  mov qword ptr [rbp-136], 0
  mov qword ptr [rbp-176], rax
  mov qword ptr [rbp-184], rbx
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-192], rax
  mov rax, 0
  mov qword ptr [rbp-200], rax
  call rt_alloc16
  mov qword ptr [rbp-208], rax
  mov rdx, [rbp-208]
  mov qword ptr [rdx], 0
  mov rax, [rbp-208]
  mov qword ptr [rbp-208], 0
  mov qword ptr [rbp-216], rax
  call rt_alloc32
  mov qword ptr [rbp-224], rax
  mov rdx, [rbp-224]
  mov qword ptr [rdx], 1
  mov rax, [rbp-200]
  mov rdx, [rbp-224]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-216]
  mov qword ptr [rbp-216], 0
  mov rdx, [rbp-224]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-224]
  mov qword ptr [rbp-224], 0
  mov qword ptr [rbp-232], rax
  mov rdi, [rbp-192]
  mov qword ptr [rbp-192], 0
  mov rsi, [rbp-232]
  mov qword ptr [rbp-232], 0
  call vuna_Base_x46_Data_x46_List_x46_append
  mov qword ptr [rbp-240], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-248], rax
  mov rdi, [rbp-176]
  mov qword ptr [rbp-176], 0
  mov rsi, [rbp-184]
  mov rdx, [rbp-240]
  mov qword ptr [rbp-240], 0
  mov rcx, [rbp-248]
  mov qword ptr [rbp-248], 0
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Measure_x46_patSizeStrict
  mov qword ptr [rbp-256], rax
  mov rdi, [rbp-144]
  mov qword ptr [rbp-144], 0
  mov rsi, [rbp-152]
  mov rdx, [rbp-160]
  mov qword ptr [rbp-160], 0
  mov rcx, [rbp-168]
  mov r8, [rbp-256]
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Measure_x46_fieldsSizeStrict
  .L379:
  cmp qword ptr [rbp-96], 0
  jne .L381
  .L379x:
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  jmp .L382
  .L381:
  call rt_trap_impossible
  .L382:
  .L380:
  jmp .L378
  .L377:
  cmp qword ptr [rbp-56], 3
  jne .L383
  .L377x:
  mov rdx, [rbp-48]
  mov rax, [rdx+8]
  mov rdx, [rbp-48]
  mov rax, [rdx+16]
  mov qword ptr [rbp-272], rax
  mov rdx, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rax, [rdx+24]
  mov rax, [rbp-272]
  mov qword ptr [rbp-272], 0
  mov qword ptr [rbp-288], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-296], rax
  cmp qword ptr [rbp-296], 1
  jne .L385
  mov rdx, [rbp-288]
  mov rax, [rdx+8]
  mov qword ptr [rbp-304], rax
  mov rdx, [rbp-288]
  mov qword ptr [rbp-288], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-320], rax
  mov qword ptr [rbp-328], rbx
  mov rax, [rbp-32]
  mov qword ptr [rbp-336], rax
  mov rax, 1
  mov qword ptr [rbp-344], rax
  mov rax, [rbp-304]
  mov qword ptr [rbp-304], 0
  mov qword ptr [rbp-352], rax
  mov qword ptr [rbp-360], rbx
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-368], rax
  mov rax, 0
  mov qword ptr [rbp-376], rax
  call rt_alloc16
  mov qword ptr [rbp-384], rax
  mov rdx, [rbp-384]
  mov qword ptr [rdx], 0
  mov rax, [rbp-384]
  mov qword ptr [rbp-384], 0
  mov qword ptr [rbp-392], rax
  call rt_alloc32
  mov qword ptr [rbp-400], rax
  mov rdx, [rbp-400]
  mov qword ptr [rdx], 1
  mov rax, [rbp-376]
  mov rdx, [rbp-400]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-392]
  mov qword ptr [rbp-392], 0
  mov rdx, [rbp-400]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-400]
  mov qword ptr [rbp-400], 0
  mov qword ptr [rbp-408], rax
  mov rdi, [rbp-368]
  mov qword ptr [rbp-368], 0
  mov rsi, [rbp-408]
  mov qword ptr [rbp-408], 0
  call vuna_Base_x46_Data_x46_List_x46_append
  mov qword ptr [rbp-416], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-424], rax
  mov rdi, [rbp-352]
  mov qword ptr [rbp-352], 0
  mov rsi, [rbp-360]
  mov rdx, [rbp-416]
  mov qword ptr [rbp-416], 0
  mov rcx, [rbp-424]
  mov qword ptr [rbp-424], 0
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Measure_x46_patSizeStrict
  mov qword ptr [rbp-432], rax
  mov rdi, [rbp-320]
  mov qword ptr [rbp-320], 0
  mov rsi, [rbp-328]
  mov rdx, [rbp-336]
  mov qword ptr [rbp-336], 0
  mov rcx, [rbp-344]
  mov r8, [rbp-432]
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Measure_x46_patsSizeStrict
  .L385:
  cmp qword ptr [rbp-296], 0
  jne .L387
  .L385x:
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  jmp .L388
  .L387:
  call rt_trap_impossible
  .L388:
  .L386:
  jmp .L384
  .L383:
  cmp qword ptr [rbp-56], 2
  jne .L389
  .L383x:
  mov rdx, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rax, [rdx+8]
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  jmp .L390
  .L389:
  cmp qword ptr [rbp-56], 0
  jne .L391
  .L389x:
  mov rdx, [rbp-48]
  mov rax, [rdx+8]
  mov qword ptr [rbp-448], rax
  mov rdx, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rax, [rdx+16]
  mov rax, [rbp-448]
  mov qword ptr [rbp-448], 0
  mov qword ptr [rbp-464], rax
  mov qword ptr [rbp-472], rbx
  mov rdi, [rbp-32]
  call vuna_Base_x46_Data_x46_List_x46_length
  mov qword ptr [rbp-480], rax
  mov rdi, [rbp-480]
  mov qword ptr [rbp-480], 0
  call rt_nat_to_int
  mov qword ptr [rbp-488], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-496], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-504], rax
  mov rax, [rbp-488]
  mov rdx, [rbp-504]
  mov qword ptr [rdx], rax
  mov rax, [rbp-496]
  mov qword ptr [rbp-496], 0
  mov rdx, [rbp-504]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-504]
  mov qword ptr [rbp-504], 0
  mov qword ptr [rbp-512], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-520], rax
  mov rax, [rbp-472]
  mov rdx, [rbp-520]
  mov qword ptr [rdx], rax
  mov rax, [rbp-512]
  mov qword ptr [rbp-512], 0
  mov rdx, [rbp-520]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-520]
  mov qword ptr [rbp-520], 0
  mov qword ptr [rbp-528], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-536], rax
  mov rax, [rbp-464]
  mov qword ptr [rbp-464], 0
  mov rdx, [rbp-536]
  mov qword ptr [rdx], rax
  mov rax, [rbp-528]
  mov qword ptr [rbp-528], 0
  mov rdx, [rbp-536]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-536]
  mov qword ptr [rbp-536], 0
  mov qword ptr [rbp-544], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-552], rax
  call rt_alloc32
  mov qword ptr [rbp-560], rax
  mov rdx, [rbp-560]
  mov qword ptr [rdx], 1
  mov rax, [rbp-544]
  mov qword ptr [rbp-544], 0
  mov rdx, [rbp-560]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-552]
  mov qword ptr [rbp-552], 0
  mov rdx, [rbp-560]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-560]
  mov qword ptr [rbp-560], 0
  jmp .L392
  .L391:
  cmp qword ptr [rbp-56], 1
  jne .L393
  .L391x:
  mov rdx, [rbp-48]
  mov rax, [rdx+8]
  mov qword ptr [rbp-568], rax
  mov rdx, [rbp-48]
  mov rax, [rdx+16]
  mov qword ptr [rbp-576], rax
  mov rdx, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rax, [rdx+24]
  mov rax, [rbp-576]
  mov qword ptr [rbp-16], rax
  mov qword ptr [rbp-592], rbx
  mov rax, [rbp-32]
  mov qword ptr [rbp-600], rax
  mov rax, [rbp-568]
  mov qword ptr [rbp-608], rax
  mov qword ptr [rbp-616], rbx
  mov rdi, [rbp-32]
  call vuna_Base_x46_Data_x46_List_x46_length
  mov qword ptr [rbp-624], rax
  mov rdi, [rbp-624]
  call rt_nat_to_int
  mov qword ptr [rbp-632], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-640], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-648], rax
  mov rax, [rbp-632]
  mov rdx, [rbp-648]
  mov qword ptr [rdx], rax
  mov rax, [rbp-640]
  mov rdx, [rbp-648]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-648]
  mov qword ptr [rbp-656], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-664], rax
  mov rax, [rbp-616]
  mov rdx, [rbp-664]
  mov qword ptr [rdx], rax
  mov rax, [rbp-656]
  mov rdx, [rbp-664]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-664]
  mov qword ptr [rbp-672], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-680], rax
  mov rax, [rbp-608]
  mov rdx, [rbp-680]
  mov qword ptr [rdx], rax
  mov rax, [rbp-672]
  mov rdx, [rbp-680]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-680]
  mov qword ptr [rbp-688], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-696], rax
  call rt_alloc32
  mov qword ptr [rbp-704], rax
  mov rdx, [rbp-704]
  mov qword ptr [rdx], 1
  mov rax, [rbp-688]
  mov rdx, [rbp-704]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-696]
  mov rdx, [rbp-704]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-704]
  mov qword ptr [rbp-40], rax
  mov rbx, [rbp-592]
  mov rax, [rbp-600]
  mov qword ptr [rbp-32], rax
  jmp .L376
  .L393:
  mov rax, [rbp-40]
  .L394:
  .L392:
  .L390:
  .L384:
  .L378:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Measure_x46_patsSizeStrict
vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Measure_x46_patsSizeStrict:
  push rbx
  push r12
  push rbp
  mov rbp, rsp
  sub rsp, 192
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-192], 0
  mov qword ptr [rbp-80], 0
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-16], rdi
  mov r12, rsi
  mov qword ptr [rbp-32], rdx
  mov rbx, rcx
  mov qword ptr [rbp-48], r8
  .L395:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-56], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-64], rax
  cmp qword ptr [rbp-64], 1
  jne .L396
  mov rdx, [rbp-56]
  mov rax, [rdx+8]
  mov qword ptr [rbp-72], rax
  mov rdx, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-16], rax
  mov qword ptr [rbp-88], r12
  mov rax, [rbp-32]
  mov qword ptr [rbp-96], rax
  mov rax, rbx
  add rax, 1
  mov qword ptr [rbp-104], rax
  mov rax, [rbp-72]
  mov qword ptr [rbp-112], rax
  mov qword ptr [rbp-120], r12
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-128], rax
  mov rax, rbx
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-136], rax
  call rt_alloc16
  mov qword ptr [rbp-144], rax
  mov rdx, [rbp-144]
  mov qword ptr [rdx], 0
  mov rax, [rbp-144]
  mov qword ptr [rbp-152], rax
  call rt_alloc32
  mov qword ptr [rbp-160], rax
  mov rdx, [rbp-160]
  mov qword ptr [rdx], 1
  mov rax, [rbp-136]
  mov rdx, [rbp-160]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-152]
  mov rdx, [rbp-160]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-160]
  mov qword ptr [rbp-168], rax
  mov rdi, [rbp-128]
  mov rsi, [rbp-168]
  call vuna_Base_x46_Data_x46_List_x46_append
  mov qword ptr [rbp-176], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-184], rax
  mov rdi, [rbp-112]
  mov rsi, [rbp-120]
  mov rdx, [rbp-176]
  mov rcx, [rbp-184]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Measure_x46_patSizeStrict
  mov qword ptr [rbp-48], rax
  mov r12, [rbp-88]
  mov rax, [rbp-96]
  mov qword ptr [rbp-32], rax
  mov rax, [rbp-104]
  mov rbx, rax
  jmp .L395
  .L396:
  cmp qword ptr [rbp-64], 0
  jne .L398
  .L396x:
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  jmp .L399
  .L398:
  call rt_trap_impossible
  .L399:
  .L397:
  mov rsp, rbp
  pop rbp
  pop r12
  pop rbx
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Measure_x46_fieldsSizeStrict
vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Measure_x46_fieldsSizeStrict:
  push rbx
  push r12
  push rbp
  mov rbp, rsp
  sub rsp, 208
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-96], 0
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-16], rdi
  mov r12, rsi
  mov qword ptr [rbp-32], rdx
  mov rbx, rcx
  mov qword ptr [rbp-48], r8
  .L400:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-56], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-64], rax
  cmp qword ptr [rbp-64], 1
  jne .L401
  mov rdx, [rbp-56]
  mov rax, [rdx+8]
  mov qword ptr [rbp-72], rax
  mov rdx, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-80], rax
  mov rax, [rbp-72]
  mov qword ptr [rbp-88], rax
  mov rdx, [rbp-88]
  mov rax, [rdx]
  mov rdx, [rbp-88]
  mov rax, [rdx+8]
  mov qword ptr [rbp-104], rax
  mov rax, [rbp-80]
  mov qword ptr [rbp-16], rax
  mov qword ptr [rbp-112], r12
  mov rax, [rbp-32]
  mov qword ptr [rbp-120], rax
  mov rax, rbx
  add rax, 1
  mov qword ptr [rbp-128], rax
  mov rax, [rbp-104]
  mov qword ptr [rbp-136], rax
  mov qword ptr [rbp-144], r12
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-152], rax
  mov rax, rbx
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-160], rax
  call rt_alloc16
  mov qword ptr [rbp-168], rax
  mov rdx, [rbp-168]
  mov qword ptr [rdx], 0
  mov rax, [rbp-168]
  mov qword ptr [rbp-176], rax
  call rt_alloc32
  mov qword ptr [rbp-184], rax
  mov rdx, [rbp-184]
  mov qword ptr [rdx], 1
  mov rax, [rbp-160]
  mov rdx, [rbp-184]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-176]
  mov rdx, [rbp-184]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-184]
  mov qword ptr [rbp-192], rax
  mov rdi, [rbp-152]
  mov rsi, [rbp-192]
  call vuna_Base_x46_Data_x46_List_x46_append
  mov qword ptr [rbp-200], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-208], rax
  mov rdi, [rbp-136]
  mov rsi, [rbp-144]
  mov rdx, [rbp-200]
  mov rcx, [rbp-208]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Measure_x46_patSizeStrict
  mov qword ptr [rbp-48], rax
  mov r12, [rbp-112]
  mov rax, [rbp-120]
  mov qword ptr [rbp-32], rax
  mov rax, [rbp-128]
  mov rbx, rax
  jmp .L400
  .L401:
  cmp qword ptr [rbp-64], 0
  jne .L403
  .L401x:
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  jmp .L404
  .L403:
  call rt_trap_impossible
  .L404:
  .L402:
  mov rsp, rbp
  pop rbp
  pop r12
  pop rbx
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Measure_x46_strSizeEntriesGo
vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Measure_x46_strSizeEntriesGo:
  push rbp
  mov rbp, rsp
  sub rsp, 144
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L405:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 1
  jne .L406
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
  mov rax, [rbp-24]
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-72], rax
  call rt_alloc16
  mov qword ptr [rbp-80], rax
  mov rdx, [rbp-80]
  mov qword ptr [rdx], 0
  mov rax, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov qword ptr [rbp-88], rax
  call rt_alloc16
  mov qword ptr [rbp-96], rax
  mov rdx, [rbp-96]
  mov qword ptr [rdx], 0
  mov rax, [rbp-96]
  mov qword ptr [rbp-96], 0
  mov qword ptr [rbp-104], rax
  mov rdi, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov rsi, [rbp-72]
  mov rdx, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov rcx, [rbp-104]
  mov qword ptr [rbp-104], 0
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Measure_x46_patSizeStrict
  mov qword ptr [rbp-112], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-120], rax
  mov rax, [rbp-24]
  add rax, 1
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-128], rax
  mov rdi, [rbp-120]
  mov qword ptr [rbp-120], 0
  mov rsi, [rbp-128]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Measure_x46_strSizeEntriesGo
  mov qword ptr [rbp-136], rax
  mov rdi, [rbp-112]
  mov qword ptr [rbp-112], 0
  mov rsi, [rbp-136]
  mov rsp, rbp
  pop rbp
  jmp vuna_Base_x46_Data_x46_List_x46_append
  .L406:
  cmp qword ptr [rbp-40], 0
  jne .L408
  .L406x:
  call rt_alloc16
  mov qword ptr [rbp-144], rax
  mov rdx, [rbp-144]
  mov qword ptr [rdx], 0
  mov rax, [rbp-144]
  mov qword ptr [rbp-144], 0
  jmp .L409
  .L408:
  call rt_trap_impossible
  .L409:
  .L407:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Measure_x46_strSizeEntries
vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Measure_x46_strSizeEntries:
  push rbp
  mov rbp, rsp
  sub rsp, 16
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .p2align 4
  .L410:
  mov rdi, [rbp-16]
  mov rsi, 0
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Measure_x46_strSizeEntriesGo
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Measure_x46_sizeOfVarStrict
vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Measure_x46_sizeOfVarStrict:
  push rbp
  mov rbp, rsp
  sub rsp, 112
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-112], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L411:
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 1
  jne .L412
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
  mov qword ptr [rbp-80], rax
  mov rdi, [rbp-72]
  mov rsi, [rbp-16]
  call rt_str_eq
  test rax, rax
  je .L414
  mov rax, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov qword ptr [rbp-88], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-96], rax
  mov rdx, [rbp-96]
  mov qword ptr [rdx], 1
  mov rax, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov rdx, [rbp-96]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-96]
  mov qword ptr [rbp-96], 0
  jmp .L415
  .L414:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-24], rax
  jmp .L411
  .L415:
  jmp .L413
  .L412:
  cmp qword ptr [rbp-40], 0
  jne .L416
  .L412x:
  call rt_alloc16
  mov qword ptr [rbp-104], rax
  mov rdx, [rbp-104]
  mov qword ptr [rdx], 0
  mov rax, [rbp-104]
  mov qword ptr [rbp-104], 0
  jmp .L417
  .L416:
  call rt_trap_impossible
  .L417:
  .L413:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Measure_x46_cmpOpOf
vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Measure_x46_cmpOpOf:
  push rbp
  mov rbp, rsp
  sub rsp, 80
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L418:
  mov rax, [rbp-16]
  mov qword ptr [rbp-24], rax
  lea rax, [rip + .Llit_2]
  mov qword ptr [rbp-32], rax
  mov rdi, [rbp-24]
  mov rsi, [rbp-32]
  call rt_str_eq
  test rax, rax
  je .L419
  lea rax, [rip + .Llit_3]
  jmp .L420
  .L419:
  mov rax, [rbp-16]
  mov qword ptr [rbp-40], rax
  lea rax, [rip + .Llit_4]
  mov qword ptr [rbp-48], rax
  mov rdi, [rbp-40]
  mov rsi, [rbp-48]
  call rt_str_eq
  test rax, rax
  je .L421
  lea rax, [rip + .Llit_5]
  jmp .L422
  .L421:
  mov rax, [rbp-16]
  mov qword ptr [rbp-56], rax
  lea rax, [rip + .Llit_6]
  mov qword ptr [rbp-64], rax
  mov rdi, [rbp-56]
  mov rsi, [rbp-64]
  call rt_str_eq
  test rax, rax
  je .L423
  lea rax, [rip + .Llit_7]
  jmp .L424
  .L423:
  mov rax, [rbp-16]
  mov qword ptr [rbp-72], rax
  lea rax, [rip + .Llit_8]
  mov qword ptr [rbp-80], rax
  mov rdi, [rbp-72]
  mov rsi, [rbp-80]
  call rt_str_eq
  test rax, rax
  je .L425
  lea rax, [rip + .Llit_9]
  jmp .L426
  .L425:
  mov rax, [rbp-16]
  .L426:
  .L424:
  .L422:
  .L420:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Measure_x46_opBaseName
vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Measure_x46_opBaseName:
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .p2align 4
  .L427:
  mov rdi, [rbp-16]
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Source_x46_splitOnDot
  mov qword ptr [rbp-24], rax
  mov rdi, [rbp-24]
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Source_x46_splitLastDot
  mov qword ptr [rbp-32], rax
  mov rdi, [rbp-32]
  mov rsp, rbp
  pop rbp
  jmp vuna_Base_x46_Data_x46_Pair_x46_secondOf
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Measure_x46_lastTwoGo
vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Measure_x46_lastTwoGo:
  push rbp
  mov rbp, rsp
  sub rsp, 96
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-96], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  .L428:
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-40], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-48], rax
  cmp qword ptr [rbp-48], 1
  jne .L429
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov qword ptr [rbp-56], rax
  mov rdx, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-64], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-16], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-24], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-32], rax
  jmp .L428
  .L429:
  cmp qword ptr [rbp-48], 0
  jne .L431
  .L429x:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-80], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-88], rax
  mov rax, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov rdx, [rbp-88]
  mov qword ptr [rdx], rax
  mov rax, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov rdx, [rbp-88]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-88]
  mov qword ptr [rbp-88], 0
  jmp .L432
  .L431:
  call rt_trap_impossible
  .L432:
  .L430:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Measure_x46_lastTwo
vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Measure_x46_lastTwo:
  push rbp
  mov rbp, rsp
  sub rsp, 112
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L433:
  mov rax, [rbp-16]
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-32], rax
  cmp qword ptr [rbp-32], 1
  jne .L434
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov qword ptr [rbp-40], rax
  mov rdx, [rbp-24]
  mov rax, [rdx+16]
  mov qword ptr [rbp-56], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-64], rax
  cmp qword ptr [rbp-64], 1
  jne .L436
  mov rdx, [rbp-56]
  mov rax, [rdx+8]
  mov qword ptr [rbp-72], rax
  mov rdx, [rbp-56]
  mov rax, [rdx+16]
  mov qword ptr [rbp-80], rax
  mov rdi, [rbp-40]
  mov rsi, [rbp-72]
  mov rdx, [rbp-80]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Measure_x46_lastTwoGo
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
  jmp .L437
  .L436:
  call rt_alloc16
  mov qword ptr [rbp-104], rax
  mov rdx, [rbp-104]
  mov qword ptr [rdx], 0
  mov rax, [rbp-104]
  .L437:
  jmp .L435
  .L434:
  call rt_alloc16
  mov qword ptr [rbp-112], rax
  mov rdx, [rbp-112]
  mov qword ptr [rdx], 0
  mov rax, [rbp-112]
  .L435:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Measure_x46_isNatCoerceName
vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Measure_x46_isNatCoerceName:
  push rbp
  mov rbp, rsp
  sub rsp, 80
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L438:
  mov rdi, [rbp-16]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Measure_x46_opBaseName
  mov qword ptr [rbp-24], rax
  mov qword ptr [rbp-32], rax
  lea rax, [rip + .Llit_10]
  mov qword ptr [rbp-40], rax
  mov rdi, [rbp-32]
  mov rsi, [rbp-40]
  call rt_str_eq
  test rax, rax
  je .L439
  mov rax, 1
  jmp .L440x
  .L439:
  mov rax, [rbp-24]
  mov qword ptr [rbp-48], rax
  lea rax, [rip + .Llit_11]
  mov qword ptr [rbp-56], rax
  mov rdi, [rbp-48]
  mov rsi, [rbp-56]
  call rt_str_eq
  .L440:
  test rax, rax
  je .L441
  .L440x:
  mov rax, 1
  jmp .L442
  .L441:
  mov rax, [rbp-24]
  mov qword ptr [rbp-64], rax
  lea rax, [rip + .Llit_12]
  mov qword ptr [rbp-72], rax
  mov rdi, [rbp-64]
  mov rsi, [rbp-72]
  mov rsp, rbp
  pop rbp
  jmp rt_str_eq
  .L442:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Measure_x46_varOfExpr
vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Measure_x46_varOfExpr:
  push rbp
  mov rbp, rsp
  sub rsp, 208
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-184], 0
  mov qword ptr [rbp-128], 0
  mov qword ptr [rbp-120], 0
  mov qword ptr [rbp-88], 0
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-16], rdi
  .L443:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-32], rax
  cmp qword ptr [rbp-32], 4
  jne .L444
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov qword ptr [rbp-40], rax
  mov rdx, [rbp-24]
  mov rax, [rdx+16]
  mov qword ptr [rbp-48], rax
  mov rdx, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rax, [rdx+24]
  mov rax, [rbp-40]
  mov qword ptr [rbp-64], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-72], rax
  cmp qword ptr [rbp-72], 0
  jne .L446
  mov rdx, [rbp-64]
  mov rax, [rdx+8]
  mov qword ptr [rbp-80], rax
  mov rdx, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov rax, [rdx+16]
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-96], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-104], rax
  cmp qword ptr [rbp-104], 1
  jne .L448
  mov rdx, [rbp-96]
  mov rax, [rdx+8]
  mov qword ptr [rbp-112], rax
  mov rdx, [rbp-96]
  mov qword ptr [rbp-96], 0
  mov rdx, [rdx+16]
  mov rax, [rdx]
  mov qword ptr [rbp-136], rax
  cmp qword ptr [rbp-136], 0
  jne .L450
  mov rdi, [rbp-80]
  mov qword ptr [rbp-80], 0
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Measure_x46_isNatCoerceName
  test rax, rax
  je .L452
  mov rax, [rbp-112]
  mov qword ptr [rbp-112], 0
  mov qword ptr [rbp-16], rax
  jmp .L443
  .L452:
  call rt_alloc16
  mov qword ptr [rbp-144], rax
  mov rdx, [rbp-144]
  mov qword ptr [rdx], 0
  mov rax, [rbp-144]
  .L453:
  jmp .L451
  .L450:
  call rt_alloc16
  mov qword ptr [rbp-152], rax
  mov rdx, [rbp-152]
  mov qword ptr [rdx], 0
  mov rax, [rbp-152]
  .L451:
  jmp .L449
  .L448:
  call rt_alloc16
  mov qword ptr [rbp-160], rax
  mov rdx, [rbp-160]
  mov qword ptr [rdx], 0
  mov rax, [rbp-160]
  .L449:
  jmp .L447
  .L446:
  call rt_alloc16
  mov qword ptr [rbp-168], rax
  mov rdx, [rbp-168]
  mov qword ptr [rdx], 0
  mov rax, [rbp-168]
  .L447:
  jmp .L445
  .L444:
  cmp qword ptr [rbp-32], 0
  jne .L454
  .L444x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov qword ptr [rbp-176], rax
  mov rdx, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rax, [rdx+16]
  mov rax, [rbp-176]
  mov qword ptr [rbp-176], 0
  mov qword ptr [rbp-192], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-200], rax
  mov rdx, [rbp-200]
  mov qword ptr [rdx], 1
  mov rax, [rbp-192]
  mov qword ptr [rbp-192], 0
  mov rdx, [rbp-200]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-200]
  mov qword ptr [rbp-200], 0
  jmp .L455
  .L454:
  call rt_alloc16
  mov qword ptr [rbp-208], rax
  mov rdx, [rbp-208]
  mov qword ptr [rdx], 0
  mov rax, [rbp-208]
  .L455:
  .L445:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Measure_x46_guardLE
vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Measure_x46_guardLE:
  push rbp
  mov rbp, rsp
  sub rsp, 128
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L456:
  mov rdi, [rbp-16]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Measure_x46_lastTwo
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 0
  jne .L457
  call rt_alloc16
  mov qword ptr [rbp-48], rax
  mov rdx, [rbp-48]
  mov qword ptr [rdx], 0
  mov rax, [rbp-48]
  jmp .L458
  .L457:
  cmp qword ptr [rbp-40], 1
  jne .L459
  .L457x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-64], rax
  mov rdx, [rbp-64]
  mov rax, [rdx]
  mov qword ptr [rbp-72], rax
  mov rdx, [rbp-64]
  mov rax, [rdx+8]
  mov qword ptr [rbp-88], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-96], rax
  cmp qword ptr [rbp-96], 1
  jne .L461
  mov rdx, [rbp-88]
  mov rax, [rdx+8]
  mov qword ptr [rbp-104], rax
  mov rdx, [rbp-88]
  mov rax, [rdx+16]
  mov rax, [rbp-104]
  test rax, rax
  jne .L463
  mov rdi, [rbp-72]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Measure_x46_varOfExpr
  .L463:
  call rt_alloc16
  mov qword ptr [rbp-120], rax
  mov rdx, [rbp-120]
  mov qword ptr [rdx], 0
  mov rax, [rbp-120]
  .L464:
  jmp .L462
  .L461:
  call rt_alloc16
  mov qword ptr [rbp-128], rax
  mov rdx, [rbp-128]
  mov qword ptr [rdx], 0
  mov rax, [rbp-128]
  .L462:
  jmp .L460
  .L459:
  call rt_trap_impossible
  .L460:
  .L458:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Measure_x46_guardGE
vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Measure_x46_guardGE:
  push rbp
  mov rbp, rsp
  sub rsp, 128
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L465:
  mov rdi, [rbp-16]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Measure_x46_lastTwo
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 0
  jne .L466
  call rt_alloc16
  mov qword ptr [rbp-48], rax
  mov rdx, [rbp-48]
  mov qword ptr [rdx], 0
  mov rax, [rbp-48]
  jmp .L467
  .L466:
  cmp qword ptr [rbp-40], 1
  jne .L468
  .L466x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-64], rax
  mov rdx, [rbp-64]
  mov rax, [rdx]
  mov qword ptr [rbp-72], rax
  mov rdx, [rbp-64]
  mov rax, [rdx+8]
  mov qword ptr [rbp-80], rax
  mov rax, [rbp-72]
  mov qword ptr [rbp-88], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-96], rax
  cmp qword ptr [rbp-96], 1
  jne .L470
  mov rdx, [rbp-88]
  mov rax, [rdx+8]
  mov qword ptr [rbp-104], rax
  mov rdx, [rbp-88]
  mov rax, [rdx+16]
  mov rax, [rbp-104]
  test rax, rax
  jne .L472
  mov rdi, [rbp-80]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Measure_x46_varOfExpr
  .L472:
  call rt_alloc16
  mov qword ptr [rbp-120], rax
  mov rdx, [rbp-120]
  mov qword ptr [rdx], 0
  mov rax, [rbp-120]
  .L473:
  jmp .L471
  .L470:
  call rt_alloc16
  mov qword ptr [rbp-128], rax
  mov rdx, [rbp-128]
  mov qword ptr [rdx], 0
  mov rax, [rbp-128]
  .L471:
  jmp .L469
  .L468:
  call rt_trap_impossible
  .L469:
  .L467:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Measure_x46_guardLT
vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Measure_x46_guardLT:
  push rbp
  mov rbp, rsp
  sub rsp, 128
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L474:
  mov rdi, [rbp-16]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Measure_x46_lastTwo
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 0
  jne .L475
  call rt_alloc16
  mov qword ptr [rbp-48], rax
  mov rdx, [rbp-48]
  mov qword ptr [rdx], 0
  mov rax, [rbp-48]
  jmp .L476
  .L475:
  cmp qword ptr [rbp-40], 1
  jne .L477
  .L475x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-64], rax
  mov rdx, [rbp-64]
  mov rax, [rdx]
  mov qword ptr [rbp-72], rax
  mov rdx, [rbp-64]
  mov rax, [rdx+8]
  mov qword ptr [rbp-88], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-96], rax
  cmp qword ptr [rbp-96], 1
  jne .L479
  mov rdx, [rbp-88]
  mov rax, [rdx+8]
  mov qword ptr [rbp-104], rax
  mov rdx, [rbp-88]
  mov rax, [rdx+16]
  mov rax, [rbp-104]
  cmp rax, 1
  jne .L481
  mov rdi, [rbp-72]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Measure_x46_varOfExpr
  .L481:
  call rt_alloc16
  mov qword ptr [rbp-120], rax
  mov rdx, [rbp-120]
  mov qword ptr [rdx], 0
  mov rax, [rbp-120]
  .L482:
  jmp .L480
  .L479:
  call rt_alloc16
  mov qword ptr [rbp-128], rax
  mov rdx, [rbp-128]
  mov qword ptr [rdx], 0
  mov rax, [rbp-128]
  .L480:
  jmp .L478
  .L477:
  call rt_trap_impossible
  .L478:
  .L476:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Measure_x46_guardPosVar
vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Measure_x46_guardPosVar:
  push rbp
  mov rbp, rsp
  sub rsp, 272
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L483:
  mov rax, [rbp-16]
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 4
  jne .L484
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-48], rax
  mov rdx, [rbp-32]
  mov rax, [rdx+16]
  mov qword ptr [rbp-56], rax
  mov rdx, [rbp-32]
  mov rax, [rdx+24]
  mov rax, [rbp-48]
  mov qword ptr [rbp-72], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-80], rax
  cmp qword ptr [rbp-80], 0
  jne .L486
  mov rdx, [rbp-72]
  mov rax, [rdx+8]
  mov qword ptr [rbp-88], rax
  mov rdx, [rbp-72]
  mov rax, [rdx+16]
  mov rdi, [rbp-88]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Measure_x46_opBaseName
  mov qword ptr [rbp-104], rax
  mov rdi, [rbp-104]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Measure_x46_cmpOpOf
  mov qword ptr [rbp-112], rax
  lea rax, [rip + .Llit_3]
  mov qword ptr [rbp-120], rax
  mov rdi, [rbp-112]
  mov rsi, [rbp-120]
  call rt_str_eq
  test rax, rax
  je .L488
  mov rdi, [rbp-56]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Measure_x46_guardLE
  .L488:
  mov rdi, [rbp-88]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Measure_x46_opBaseName
  mov qword ptr [rbp-128], rax
  mov rdi, [rbp-128]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Measure_x46_cmpOpOf
  mov qword ptr [rbp-136], rax
  lea rax, [rip + .Llit_5]
  mov qword ptr [rbp-144], rax
  mov rdi, [rbp-136]
  mov rsi, [rbp-144]
  call rt_str_eq
  test rax, rax
  je .L490
  mov rdi, [rbp-56]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Measure_x46_guardGE
  .L490:
  mov rdi, [rbp-88]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Measure_x46_opBaseName
  mov qword ptr [rbp-152], rax
  mov rdi, [rbp-152]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Measure_x46_cmpOpOf
  mov qword ptr [rbp-160], rax
  lea rax, [rip + .Llit_7]
  mov qword ptr [rbp-168], rax
  mov rdi, [rbp-160]
  mov rsi, [rbp-168]
  call rt_str_eq
  test rax, rax
  je .L492
  mov rdi, [rbp-56]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Measure_x46_guardLT
  .L492:
  mov rdi, [rbp-88]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Measure_x46_opBaseName
  mov qword ptr [rbp-176], rax
  mov rdi, [rbp-176]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Measure_x46_cmpOpOf
  mov qword ptr [rbp-184], rax
  lea rax, [rip + .Llit_13]
  mov qword ptr [rbp-192], rax
  mov rdi, [rbp-184]
  mov rsi, [rbp-192]
  call rt_str_eq
  test rax, rax
  je .L494
  mov rdi, [rbp-56]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Measure_x46_guardLE
  .L494:
  mov rdi, [rbp-88]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Measure_x46_opBaseName
  mov qword ptr [rbp-200], rax
  mov rdi, [rbp-200]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Measure_x46_cmpOpOf
  mov qword ptr [rbp-208], rax
  lea rax, [rip + .Llit_14]
  mov qword ptr [rbp-216], rax
  mov rdi, [rbp-208]
  mov rsi, [rbp-216]
  call rt_str_eq
  test rax, rax
  je .L496
  mov rdi, [rbp-56]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Measure_x46_guardGE
  .L496:
  mov rdi, [rbp-88]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Measure_x46_opBaseName
  mov qword ptr [rbp-224], rax
  mov rdi, [rbp-224]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Measure_x46_cmpOpOf
  mov qword ptr [rbp-232], rax
  lea rax, [rip + .Llit_15]
  mov qword ptr [rbp-240], rax
  mov rdi, [rbp-232]
  mov rsi, [rbp-240]
  call rt_str_eq
  test rax, rax
  je .L498
  mov rdi, [rbp-56]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Measure_x46_guardLT
  .L498:
  call rt_alloc16
  mov qword ptr [rbp-248], rax
  mov rdx, [rbp-248]
  mov qword ptr [rdx], 0
  mov rax, [rbp-248]
  .L499:
  .L497:
  .L495:
  .L493:
  .L491:
  .L489:
  jmp .L487
  .L486:
  call rt_alloc16
  mov qword ptr [rbp-256], rax
  mov rdx, [rbp-256]
  mov qword ptr [rdx], 0
  mov rax, [rbp-256]
  .L487:
  jmp .L485
  .L484:
  call rt_alloc16
  mov qword ptr [rbp-264], rax
  mov rdx, [rbp-264]
  mov qword ptr [rdx], 0
  mov rax, [rbp-264]
  .L485:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Measure_x46_guardUnion
vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Measure_x46_guardUnion:
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .p2align 4
  .L500:
  mov rdi, [rbp-16]
  mov rsi, [rbp-24]
  call vuna_Base_x46_Data_x46_List_x46_append
  mov qword ptr [rbp-32], rax
  mov rdi, [rbp-32]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Measure_x46_dedup
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Measure_x46_guardInter
vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Measure_x46_guardInter:
  push rbp
  mov rbp, rsp
  sub rsp, 96
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-96], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L501:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 1
  jne .L502
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-48], rax
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-56], rax
  mov rdi, [rbp-48]
  mov rsi, [rbp-24]
  call vuna_Base_x46_Data_x46_List_x46_memName
  test rax, rax
  je .L504
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-64], rax
  mov rdi, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov rsi, [rbp-24]
  mov qword ptr [rbp-24], 0
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Measure_x46_guardInter
  mov qword ptr [rbp-72], rax
  call rt_alloc32
  mov qword ptr [rbp-80], rax
  mov rdx, [rbp-80]
  mov qword ptr [rdx], 1
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov rdx, [rbp-80]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov rdx, [rbp-80]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-80]
  mov qword ptr [rbp-80], 0
  jmp .L505
  .L504:
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-16], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], rax
  jmp .L501
  .L505:
  jmp .L503
  .L502:
  cmp qword ptr [rbp-40], 0
  jne .L506
  .L502x:
  call rt_alloc16
  mov qword ptr [rbp-88], rax
  mov rdx, [rbp-88]
  mov qword ptr [rdx], 0
  mov rax, [rbp-88]
  mov qword ptr [rbp-88], 0
  jmp .L507
  .L506:
  call rt_trap_impossible
  .L507:
  .L503:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Measure_x46_guardThenPosAtom
vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Measure_x46_guardThenPosAtom:
  push rbp
  mov rbp, rsp
  sub rsp, 336
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L508:
  mov rdi, [rbp-24]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Measure_x46_lastTwo
  mov qword ptr [rbp-40], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-48], rax
  cmp qword ptr [rbp-48], 0
  jne .L509
  call rt_alloc16
  mov qword ptr [rbp-56], rax
  mov rdx, [rbp-56]
  mov qword ptr [rdx], 0
  mov rax, [rbp-56]
  jmp .L510
  .L509:
  cmp qword ptr [rbp-48], 1
  jne .L511
  .L509x:
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov qword ptr [rbp-72], rax
  mov rdx, [rbp-72]
  mov rax, [rdx]
  mov qword ptr [rbp-80], rax
  mov rdx, [rbp-72]
  mov rax, [rdx+8]
  mov qword ptr [rbp-88], rax
  mov qword ptr [rbp-96], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-104], rax
  cmp qword ptr [rbp-104], 1
  jne .L513
  mov rdx, [rbp-96]
  mov rax, [rdx+8]
  mov qword ptr [rbp-112], rax
  mov rdx, [rbp-96]
  mov rax, [rdx+16]
  mov rax, [rbp-16]
  mov qword ptr [rbp-128], rax
  lea rax, [rip + .Llit_9]
  mov qword ptr [rbp-136], rax
  mov rdi, [rbp-128]
  mov rsi, [rbp-136]
  call rt_str_eq
  test rax, rax
  je .L515
  mov rax, 1
  jmp .L516x
  .L515:
  mov rax, [rbp-16]
  mov qword ptr [rbp-144], rax
  lea rax, [rip + .Llit_16]
  mov qword ptr [rbp-152], rax
  mov rdi, [rbp-144]
  mov rsi, [rbp-152]
  call rt_str_eq
  .L516:
  test rax, rax
  je .L517
  .L516x:
  mov rax, [rbp-112]
  test rax, rax
  jl .L519
  mov rdi, [rbp-80]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Measure_x46_varOfExpr
  .L519:
  call rt_alloc16
  mov qword ptr [rbp-160], rax
  mov rdx, [rbp-160]
  mov qword ptr [rdx], 0
  mov rax, [rbp-160]
  .L520:
  jmp .L518
  .L517:
  mov rax, [rbp-16]
  mov qword ptr [rbp-168], rax
  lea rax, [rip + .Llit_5]
  mov qword ptr [rbp-176], rax
  mov rdi, [rbp-168]
  mov rsi, [rbp-176]
  call rt_str_eq
  test rax, rax
  je .L521
  mov rax, 1
  jmp .L522x
  .L521:
  mov rax, [rbp-16]
  mov qword ptr [rbp-184], rax
  lea rax, [rip + .Llit_14]
  mov qword ptr [rbp-192], rax
  mov rdi, [rbp-184]
  mov rsi, [rbp-192]
  call rt_str_eq
  .L522:
  test rax, rax
  je .L523
  .L522x:
  mov rax, [rbp-112]
  cmp rax, 1
  jl .L525
  mov rdi, [rbp-80]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Measure_x46_varOfExpr
  .L525:
  call rt_alloc16
  mov qword ptr [rbp-200], rax
  mov rdx, [rbp-200]
  mov qword ptr [rdx], 0
  mov rax, [rbp-200]
  .L526:
  jmp .L524
  .L523:
  call rt_alloc16
  mov qword ptr [rbp-208], rax
  mov rdx, [rbp-208]
  mov qword ptr [rdx], 0
  mov rax, [rbp-208]
  .L524:
  .L518:
  jmp .L514
  .L513:
  mov rax, [rbp-80]
  mov qword ptr [rbp-216], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-224], rax
  cmp qword ptr [rbp-224], 1
  jne .L527
  mov rdx, [rbp-216]
  mov rax, [rdx+8]
  mov qword ptr [rbp-232], rax
  mov rdx, [rbp-216]
  mov rax, [rdx+16]
  mov rax, [rbp-16]
  mov qword ptr [rbp-248], rax
  lea rax, [rip + .Llit_7]
  mov qword ptr [rbp-256], rax
  mov rdi, [rbp-248]
  mov rsi, [rbp-256]
  call rt_str_eq
  test rax, rax
  je .L529
  mov rax, 1
  jmp .L530x
  .L529:
  mov rax, [rbp-16]
  mov qword ptr [rbp-264], rax
  lea rax, [rip + .Llit_15]
  mov qword ptr [rbp-272], rax
  mov rdi, [rbp-264]
  mov rsi, [rbp-272]
  call rt_str_eq
  .L530:
  test rax, rax
  je .L531
  .L530x:
  mov rax, [rbp-232]
  test rax, rax
  jl .L533
  mov rdi, [rbp-88]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Measure_x46_varOfExpr
  .L533:
  call rt_alloc16
  mov qword ptr [rbp-280], rax
  mov rdx, [rbp-280]
  mov qword ptr [rdx], 0
  mov rax, [rbp-280]
  .L534:
  jmp .L532
  .L531:
  mov rax, [rbp-16]
  mov qword ptr [rbp-288], rax
  lea rax, [rip + .Llit_3]
  mov qword ptr [rbp-296], rax
  mov rdi, [rbp-288]
  mov rsi, [rbp-296]
  call rt_str_eq
  test rax, rax
  je .L535
  mov rax, 1
  jmp .L536x
  .L535:
  mov rax, [rbp-16]
  mov qword ptr [rbp-304], rax
  lea rax, [rip + .Llit_13]
  mov qword ptr [rbp-312], rax
  mov rdi, [rbp-304]
  mov rsi, [rbp-312]
  call rt_str_eq
  .L536:
  test rax, rax
  je .L537
  .L536x:
  mov rax, [rbp-232]
  cmp rax, 1
  jl .L539
  mov rdi, [rbp-88]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Measure_x46_varOfExpr
  .L539:
  call rt_alloc16
  mov qword ptr [rbp-320], rax
  mov rdx, [rbp-320]
  mov qword ptr [rdx], 0
  mov rax, [rbp-320]
  .L540:
  jmp .L538
  .L537:
  call rt_alloc16
  mov qword ptr [rbp-328], rax
  mov rdx, [rbp-328]
  mov qword ptr [rdx], 0
  mov rax, [rbp-328]
  .L538:
  .L532:
  jmp .L528
  .L527:
  call rt_alloc16
  mov qword ptr [rbp-336], rax
  mov rdx, [rbp-336]
  mov qword ptr [rdx], 0
  mov rax, [rbp-336]
  .L528:
  .L514:
  jmp .L512
  .L511:
  call rt_trap_impossible
  .L512:
  .L510:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Measure_x46_guardElsePosAtom
vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Measure_x46_guardElsePosAtom:
  push rbp
  mov rbp, rsp
  sub rsp, 336
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L541:
  mov rdi, [rbp-24]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Measure_x46_lastTwo
  mov qword ptr [rbp-40], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-48], rax
  cmp qword ptr [rbp-48], 0
  jne .L542
  call rt_alloc16
  mov qword ptr [rbp-56], rax
  mov rdx, [rbp-56]
  mov qword ptr [rdx], 0
  mov rax, [rbp-56]
  jmp .L543
  .L542:
  cmp qword ptr [rbp-48], 1
  jne .L544
  .L542x:
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov qword ptr [rbp-72], rax
  mov rdx, [rbp-72]
  mov rax, [rdx]
  mov qword ptr [rbp-80], rax
  mov rdx, [rbp-72]
  mov rax, [rdx+8]
  mov qword ptr [rbp-88], rax
  mov qword ptr [rbp-96], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-104], rax
  cmp qword ptr [rbp-104], 1
  jne .L546
  mov rdx, [rbp-96]
  mov rax, [rdx+8]
  mov qword ptr [rbp-112], rax
  mov rdx, [rbp-96]
  mov rax, [rdx+16]
  mov rax, [rbp-16]
  mov qword ptr [rbp-128], rax
  lea rax, [rip + .Llit_3]
  mov qword ptr [rbp-136], rax
  mov rdi, [rbp-128]
  mov rsi, [rbp-136]
  call rt_str_eq
  test rax, rax
  je .L548
  mov rax, 1
  jmp .L549x
  .L548:
  mov rax, [rbp-16]
  mov qword ptr [rbp-144], rax
  lea rax, [rip + .Llit_13]
  mov qword ptr [rbp-152], rax
  mov rdi, [rbp-144]
  mov rsi, [rbp-152]
  call rt_str_eq
  .L549:
  test rax, rax
  je .L550
  .L549x:
  mov rax, [rbp-112]
  test rax, rax
  jl .L552
  mov rdi, [rbp-80]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Measure_x46_varOfExpr
  .L552:
  call rt_alloc16
  mov qword ptr [rbp-160], rax
  mov rdx, [rbp-160]
  mov qword ptr [rdx], 0
  mov rax, [rbp-160]
  .L553:
  jmp .L551
  .L550:
  mov rax, [rbp-16]
  mov qword ptr [rbp-168], rax
  lea rax, [rip + .Llit_7]
  mov qword ptr [rbp-176], rax
  mov rdi, [rbp-168]
  mov rsi, [rbp-176]
  call rt_str_eq
  test rax, rax
  je .L554
  mov rax, 1
  jmp .L555x
  .L554:
  mov rax, [rbp-16]
  mov qword ptr [rbp-184], rax
  lea rax, [rip + .Llit_15]
  mov qword ptr [rbp-192], rax
  mov rdi, [rbp-184]
  mov rsi, [rbp-192]
  call rt_str_eq
  .L555:
  test rax, rax
  je .L556
  .L555x:
  mov rax, [rbp-112]
  cmp rax, 1
  jl .L558
  mov rdi, [rbp-80]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Measure_x46_varOfExpr
  .L558:
  call rt_alloc16
  mov qword ptr [rbp-200], rax
  mov rdx, [rbp-200]
  mov qword ptr [rdx], 0
  mov rax, [rbp-200]
  .L559:
  jmp .L557
  .L556:
  call rt_alloc16
  mov qword ptr [rbp-208], rax
  mov rdx, [rbp-208]
  mov qword ptr [rdx], 0
  mov rax, [rbp-208]
  .L557:
  .L551:
  jmp .L547
  .L546:
  mov rax, [rbp-80]
  mov qword ptr [rbp-216], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-224], rax
  cmp qword ptr [rbp-224], 1
  jne .L560
  mov rdx, [rbp-216]
  mov rax, [rdx+8]
  mov qword ptr [rbp-232], rax
  mov rdx, [rbp-216]
  mov rax, [rdx+16]
  mov rax, [rbp-16]
  mov qword ptr [rbp-248], rax
  lea rax, [rip + .Llit_5]
  mov qword ptr [rbp-256], rax
  mov rdi, [rbp-248]
  mov rsi, [rbp-256]
  call rt_str_eq
  test rax, rax
  je .L562
  mov rax, 1
  jmp .L563x
  .L562:
  mov rax, [rbp-16]
  mov qword ptr [rbp-264], rax
  lea rax, [rip + .Llit_14]
  mov qword ptr [rbp-272], rax
  mov rdi, [rbp-264]
  mov rsi, [rbp-272]
  call rt_str_eq
  .L563:
  test rax, rax
  je .L564
  .L563x:
  mov rax, [rbp-232]
  test rax, rax
  jl .L566
  mov rdi, [rbp-88]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Measure_x46_varOfExpr
  .L566:
  call rt_alloc16
  mov qword ptr [rbp-280], rax
  mov rdx, [rbp-280]
  mov qword ptr [rdx], 0
  mov rax, [rbp-280]
  .L567:
  jmp .L565
  .L564:
  mov rax, [rbp-16]
  mov qword ptr [rbp-288], rax
  lea rax, [rip + .Llit_9]
  mov qword ptr [rbp-296], rax
  mov rdi, [rbp-288]
  mov rsi, [rbp-296]
  call rt_str_eq
  test rax, rax
  je .L568
  mov rax, 1
  jmp .L569x
  .L568:
  mov rax, [rbp-16]
  mov qword ptr [rbp-304], rax
  lea rax, [rip + .Llit_16]
  mov qword ptr [rbp-312], rax
  mov rdi, [rbp-304]
  mov rsi, [rbp-312]
  call rt_str_eq
  .L569:
  test rax, rax
  je .L570
  .L569x:
  mov rax, [rbp-232]
  cmp rax, 1
  jl .L572
  mov rdi, [rbp-88]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Measure_x46_varOfExpr
  .L572:
  call rt_alloc16
  mov qword ptr [rbp-320], rax
  mov rdx, [rbp-320]
  mov qword ptr [rdx], 0
  mov rax, [rbp-320]
  .L573:
  jmp .L571
  .L570:
  call rt_alloc16
  mov qword ptr [rbp-328], rax
  mov rdx, [rbp-328]
  mov qword ptr [rdx], 0
  mov rax, [rbp-328]
  .L571:
  .L565:
  jmp .L561
  .L560:
  call rt_alloc16
  mov qword ptr [rbp-336], rax
  mov rdx, [rbp-336]
  mov qword ptr [rdx], 0
  mov rax, [rbp-336]
  .L561:
  .L547:
  jmp .L545
  .L544:
  call rt_trap_impossible
  .L545:
  .L543:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Measure_x46_isTrueLit
vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Measure_x46_isTrueLit:
  push rbp
  mov rbp, rsp
  sub rsp, 48
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L574:
  mov rax, [rbp-16]
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-32], rax
  cmp qword ptr [rbp-32], 1
  jne .L575
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov qword ptr [rbp-40], rax
  mov rdx, [rbp-24]
  mov rax, [rdx+16]
  xor rax, rax
  mov r11, [rbp-40]
  test r11, r11
  setne al
  jmp .L576
  .L575:
  mov rax, 0
  .L576:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Measure_x46_guardElsePosVars
vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Measure_x46_guardElsePosVars:
  push rbp
  mov rbp, rsp
  sub rsp, 528
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-496], 0
  mov qword ptr [rbp-416], 0
  mov qword ptr [rbp-344], 0
  mov qword ptr [rbp-336], 0
  mov qword ptr [rbp-304], 0
  mov qword ptr [rbp-272], 0
  mov qword ptr [rbp-200], 0
  mov qword ptr [rbp-192], 0
  mov qword ptr [rbp-160], 0
  mov qword ptr [rbp-128], 0
  mov qword ptr [rbp-88], 0
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-16], rdi
  .L577:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-32], rax
  cmp qword ptr [rbp-32], 4
  jne .L578
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov qword ptr [rbp-40], rax
  mov rdx, [rbp-24]
  mov rax, [rdx+16]
  mov qword ptr [rbp-48], rax
  mov rdx, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rax, [rdx+24]
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-64], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-72], rax
  cmp qword ptr [rbp-72], 0
  jne .L580
  mov rdx, [rbp-64]
  mov rax, [rdx+8]
  mov qword ptr [rbp-80], rax
  mov rdx, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov rax, [rdx+16]
  mov rdi, [rbp-80]
  mov qword ptr [rbp-80], 0
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Measure_x46_opBaseName
  mov qword ptr [rbp-96], rax
  mov rdi, [rbp-96]
  mov qword ptr [rbp-96], 0
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Measure_x46_cmpOpOf
  mov qword ptr [rbp-104], rax
  mov qword ptr [rbp-112], rax
  lea rax, [rip + .Llit_17]
  mov qword ptr [rbp-120], rax
  mov rdi, [rbp-112]
  mov qword ptr [rbp-112], 0
  mov rsi, [rbp-120]
  mov qword ptr [rbp-120], 0
  call rt_str_eq
  test rax, rax
  je .L582
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-136], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-144], rax
  cmp qword ptr [rbp-144], 1
  jne .L584
  mov rdx, [rbp-136]
  mov rax, [rdx+8]
  mov qword ptr [rbp-152], rax
  mov rdx, [rbp-136]
  mov qword ptr [rbp-136], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-168], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-176], rax
  cmp qword ptr [rbp-176], 1
  jne .L586
  mov rdx, [rbp-168]
  mov rax, [rdx+8]
  mov qword ptr [rbp-184], rax
  mov rdx, [rbp-168]
  mov qword ptr [rbp-168], 0
  mov rdx, [rdx+16]
  mov rax, [rdx]
  mov qword ptr [rbp-208], rax
  cmp qword ptr [rbp-208], 0
  jne .L588
  mov rdi, [rbp-152]
  mov qword ptr [rbp-152], 0
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Measure_x46_guardElsePosVars
  mov qword ptr [rbp-216], rax
  mov rdi, [rbp-184]
  mov qword ptr [rbp-184], 0
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Measure_x46_guardElsePosVars
  mov qword ptr [rbp-224], rax
  mov rdi, [rbp-216]
  mov qword ptr [rbp-216], 0
  mov rsi, [rbp-224]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Measure_x46_guardInter
  .L588:
  call rt_alloc16
  mov qword ptr [rbp-232], rax
  mov rdx, [rbp-232]
  mov qword ptr [rdx], 0
  mov rax, [rbp-232]
  .L589:
  jmp .L587
  .L586:
  call rt_alloc16
  mov qword ptr [rbp-240], rax
  mov rdx, [rbp-240]
  mov qword ptr [rdx], 0
  mov rax, [rbp-240]
  .L587:
  jmp .L585
  .L584:
  call rt_alloc16
  mov qword ptr [rbp-248], rax
  mov rdx, [rbp-248]
  mov qword ptr [rdx], 0
  mov rax, [rbp-248]
  .L585:
  jmp .L583
  .L582:
  mov rax, [rbp-104]
  mov qword ptr [rbp-256], rax
  lea rax, [rip + .Llit_18]
  mov qword ptr [rbp-264], rax
  mov rdi, [rbp-256]
  mov qword ptr [rbp-256], 0
  mov rsi, [rbp-264]
  mov qword ptr [rbp-264], 0
  call rt_str_eq
  test rax, rax
  je .L590
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-280], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-288], rax
  cmp qword ptr [rbp-288], 1
  jne .L592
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
  jne .L594
  mov rdx, [rbp-312]
  mov rax, [rdx+8]
  mov qword ptr [rbp-328], rax
  mov rdx, [rbp-312]
  mov qword ptr [rbp-312], 0
  mov rdx, [rdx+16]
  mov rax, [rdx]
  mov qword ptr [rbp-352], rax
  cmp qword ptr [rbp-352], 0
  jne .L596
  mov rdi, [rbp-296]
  mov qword ptr [rbp-296], 0
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Measure_x46_guardElsePosVars
  mov qword ptr [rbp-360], rax
  mov rdi, [rbp-328]
  mov qword ptr [rbp-328], 0
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Measure_x46_guardElsePosVars
  mov qword ptr [rbp-368], rax
  mov rdi, [rbp-360]
  mov qword ptr [rbp-360], 0
  mov rsi, [rbp-368]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Measure_x46_guardUnion
  .L596:
  call rt_alloc16
  mov qword ptr [rbp-376], rax
  mov rdx, [rbp-376]
  mov qword ptr [rdx], 0
  mov rax, [rbp-376]
  .L597:
  jmp .L595
  .L594:
  call rt_alloc16
  mov qword ptr [rbp-384], rax
  mov rdx, [rbp-384]
  mov qword ptr [rdx], 0
  mov rax, [rbp-384]
  .L595:
  jmp .L593
  .L592:
  call rt_alloc16
  mov qword ptr [rbp-392], rax
  mov rdx, [rbp-392]
  mov qword ptr [rdx], 0
  mov rax, [rbp-392]
  .L593:
  jmp .L591
  .L590:
  mov rdi, [rbp-104]
  mov qword ptr [rbp-104], 0
  mov rsi, [rbp-48]
  mov qword ptr [rbp-48], 0
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Measure_x46_guardElsePosAtom
  mov qword ptr [rbp-400], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-408], rax
  cmp qword ptr [rbp-408], 1
  jne .L598
  mov rdx, [rbp-400]
  mov qword ptr [rbp-400], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-424], rax
  call rt_alloc16
  mov qword ptr [rbp-432], rax
  mov rdx, [rbp-432]
  mov qword ptr [rdx], 0
  mov rax, [rbp-432]
  mov qword ptr [rbp-432], 0
  mov qword ptr [rbp-440], rax
  call rt_alloc32
  mov qword ptr [rbp-448], rax
  mov rdx, [rbp-448]
  mov qword ptr [rdx], 1
  mov rax, [rbp-424]
  mov qword ptr [rbp-424], 0
  mov rdx, [rbp-448]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-440]
  mov qword ptr [rbp-440], 0
  mov rdx, [rbp-448]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-448]
  mov qword ptr [rbp-448], 0
  jmp .L599
  .L598:
  cmp qword ptr [rbp-408], 0
  jne .L600
  .L598x:
  call rt_alloc16
  mov qword ptr [rbp-456], rax
  mov rdx, [rbp-456]
  mov qword ptr [rdx], 0
  mov rax, [rbp-456]
  mov qword ptr [rbp-456], 0
  jmp .L601
  .L600:
  call rt_trap_impossible
  .L601:
  .L599:
  .L591:
  .L583:
  jmp .L581
  .L580:
  call rt_alloc16
  mov qword ptr [rbp-464], rax
  mov rdx, [rbp-464]
  mov qword ptr [rdx], 0
  mov rax, [rbp-464]
  .L581:
  jmp .L579
  .L578:
  cmp qword ptr [rbp-32], 8
  jne .L602
  .L578x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov qword ptr [rbp-472], rax
  mov rdx, [rbp-24]
  mov rax, [rdx+16]
  mov qword ptr [rbp-480], rax
  mov rdx, [rbp-24]
  mov rax, [rdx+24]
  mov qword ptr [rbp-488], rax
  mov rdx, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rax, [rdx+32]
  mov rdi, [rbp-480]
  mov qword ptr [rbp-480], 0
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Measure_x46_isTrueLit
  test rax, rax
  je .L604
  mov rdi, [rbp-472]
  mov qword ptr [rbp-472], 0
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Measure_x46_guardElsePosVars
  mov qword ptr [rbp-504], rax
  mov rdi, [rbp-488]
  mov qword ptr [rbp-488], 0
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Measure_x46_guardElsePosVars
  mov qword ptr [rbp-512], rax
  mov rdi, [rbp-504]
  mov qword ptr [rbp-504], 0
  mov rsi, [rbp-512]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Measure_x46_guardUnion
  .L604:
  call rt_alloc16
  mov qword ptr [rbp-520], rax
  mov rdx, [rbp-520]
  mov qword ptr [rdx], 0
  mov rax, [rbp-520]
  .L605:
  jmp .L603
  .L602:
  call rt_alloc16
  mov qword ptr [rbp-528], rax
  mov rdx, [rbp-528]
  mov qword ptr [rdx], 0
  mov rax, [rbp-528]
  .L603:
  .L579:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Measure_x46_isFalseLit
vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Measure_x46_isFalseLit:
  push rbp
  mov rbp, rsp
  sub rsp, 48
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L606:
  mov rax, [rbp-16]
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-32], rax
  cmp qword ptr [rbp-32], 1
  jne .L607
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov qword ptr [rbp-40], rax
  mov rdx, [rbp-24]
  mov rax, [rdx+16]
  xor rax, rax
  mov r11, [rbp-40]
  test r11, r11
  sete al
  jmp .L608
  .L607:
  mov rax, 0
  .L608:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Measure_x46_guardThenPosVars
vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Measure_x46_guardThenPosVars:
  push rbp
  mov rbp, rsp
  sub rsp, 528
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-496], 0
  mov qword ptr [rbp-416], 0
  mov qword ptr [rbp-344], 0
  mov qword ptr [rbp-336], 0
  mov qword ptr [rbp-304], 0
  mov qword ptr [rbp-272], 0
  mov qword ptr [rbp-200], 0
  mov qword ptr [rbp-192], 0
  mov qword ptr [rbp-160], 0
  mov qword ptr [rbp-128], 0
  mov qword ptr [rbp-88], 0
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-16], rdi
  .L609:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-32], rax
  cmp qword ptr [rbp-32], 4
  jne .L610
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov qword ptr [rbp-40], rax
  mov rdx, [rbp-24]
  mov rax, [rdx+16]
  mov qword ptr [rbp-48], rax
  mov rdx, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rax, [rdx+24]
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-64], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-72], rax
  cmp qword ptr [rbp-72], 0
  jne .L612
  mov rdx, [rbp-64]
  mov rax, [rdx+8]
  mov qword ptr [rbp-80], rax
  mov rdx, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov rax, [rdx+16]
  mov rdi, [rbp-80]
  mov qword ptr [rbp-80], 0
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Measure_x46_opBaseName
  mov qword ptr [rbp-96], rax
  mov rdi, [rbp-96]
  mov qword ptr [rbp-96], 0
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Measure_x46_cmpOpOf
  mov qword ptr [rbp-104], rax
  mov qword ptr [rbp-112], rax
  lea rax, [rip + .Llit_17]
  mov qword ptr [rbp-120], rax
  mov rdi, [rbp-112]
  mov qword ptr [rbp-112], 0
  mov rsi, [rbp-120]
  mov qword ptr [rbp-120], 0
  call rt_str_eq
  test rax, rax
  je .L614
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-136], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-144], rax
  cmp qword ptr [rbp-144], 1
  jne .L616
  mov rdx, [rbp-136]
  mov rax, [rdx+8]
  mov qword ptr [rbp-152], rax
  mov rdx, [rbp-136]
  mov qword ptr [rbp-136], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-168], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-176], rax
  cmp qword ptr [rbp-176], 1
  jne .L618
  mov rdx, [rbp-168]
  mov rax, [rdx+8]
  mov qword ptr [rbp-184], rax
  mov rdx, [rbp-168]
  mov qword ptr [rbp-168], 0
  mov rdx, [rdx+16]
  mov rax, [rdx]
  mov qword ptr [rbp-208], rax
  cmp qword ptr [rbp-208], 0
  jne .L620
  mov rdi, [rbp-152]
  mov qword ptr [rbp-152], 0
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Measure_x46_guardThenPosVars
  mov qword ptr [rbp-216], rax
  mov rdi, [rbp-184]
  mov qword ptr [rbp-184], 0
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Measure_x46_guardThenPosVars
  mov qword ptr [rbp-224], rax
  mov rdi, [rbp-216]
  mov qword ptr [rbp-216], 0
  mov rsi, [rbp-224]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Measure_x46_guardUnion
  .L620:
  call rt_alloc16
  mov qword ptr [rbp-232], rax
  mov rdx, [rbp-232]
  mov qword ptr [rdx], 0
  mov rax, [rbp-232]
  .L621:
  jmp .L619
  .L618:
  call rt_alloc16
  mov qword ptr [rbp-240], rax
  mov rdx, [rbp-240]
  mov qword ptr [rdx], 0
  mov rax, [rbp-240]
  .L619:
  jmp .L617
  .L616:
  call rt_alloc16
  mov qword ptr [rbp-248], rax
  mov rdx, [rbp-248]
  mov qword ptr [rdx], 0
  mov rax, [rbp-248]
  .L617:
  jmp .L615
  .L614:
  mov rax, [rbp-104]
  mov qword ptr [rbp-256], rax
  lea rax, [rip + .Llit_18]
  mov qword ptr [rbp-264], rax
  mov rdi, [rbp-256]
  mov qword ptr [rbp-256], 0
  mov rsi, [rbp-264]
  mov qword ptr [rbp-264], 0
  call rt_str_eq
  test rax, rax
  je .L622
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-280], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-288], rax
  cmp qword ptr [rbp-288], 1
  jne .L624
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
  jne .L626
  mov rdx, [rbp-312]
  mov rax, [rdx+8]
  mov qword ptr [rbp-328], rax
  mov rdx, [rbp-312]
  mov qword ptr [rbp-312], 0
  mov rdx, [rdx+16]
  mov rax, [rdx]
  mov qword ptr [rbp-352], rax
  cmp qword ptr [rbp-352], 0
  jne .L628
  mov rdi, [rbp-296]
  mov qword ptr [rbp-296], 0
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Measure_x46_guardThenPosVars
  mov qword ptr [rbp-360], rax
  mov rdi, [rbp-328]
  mov qword ptr [rbp-328], 0
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Measure_x46_guardThenPosVars
  mov qword ptr [rbp-368], rax
  mov rdi, [rbp-360]
  mov qword ptr [rbp-360], 0
  mov rsi, [rbp-368]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Measure_x46_guardInter
  .L628:
  call rt_alloc16
  mov qword ptr [rbp-376], rax
  mov rdx, [rbp-376]
  mov qword ptr [rdx], 0
  mov rax, [rbp-376]
  .L629:
  jmp .L627
  .L626:
  call rt_alloc16
  mov qword ptr [rbp-384], rax
  mov rdx, [rbp-384]
  mov qword ptr [rdx], 0
  mov rax, [rbp-384]
  .L627:
  jmp .L625
  .L624:
  call rt_alloc16
  mov qword ptr [rbp-392], rax
  mov rdx, [rbp-392]
  mov qword ptr [rdx], 0
  mov rax, [rbp-392]
  .L625:
  jmp .L623
  .L622:
  mov rdi, [rbp-104]
  mov qword ptr [rbp-104], 0
  mov rsi, [rbp-48]
  mov qword ptr [rbp-48], 0
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Measure_x46_guardThenPosAtom
  mov qword ptr [rbp-400], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-408], rax
  cmp qword ptr [rbp-408], 1
  jne .L630
  mov rdx, [rbp-400]
  mov qword ptr [rbp-400], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-424], rax
  call rt_alloc16
  mov qword ptr [rbp-432], rax
  mov rdx, [rbp-432]
  mov qword ptr [rdx], 0
  mov rax, [rbp-432]
  mov qword ptr [rbp-432], 0
  mov qword ptr [rbp-440], rax
  call rt_alloc32
  mov qword ptr [rbp-448], rax
  mov rdx, [rbp-448]
  mov qword ptr [rdx], 1
  mov rax, [rbp-424]
  mov qword ptr [rbp-424], 0
  mov rdx, [rbp-448]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-440]
  mov qword ptr [rbp-440], 0
  mov rdx, [rbp-448]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-448]
  mov qword ptr [rbp-448], 0
  jmp .L631
  .L630:
  cmp qword ptr [rbp-408], 0
  jne .L632
  .L630x:
  call rt_alloc16
  mov qword ptr [rbp-456], rax
  mov rdx, [rbp-456]
  mov qword ptr [rdx], 0
  mov rax, [rbp-456]
  mov qword ptr [rbp-456], 0
  jmp .L633
  .L632:
  call rt_trap_impossible
  .L633:
  .L631:
  .L623:
  .L615:
  jmp .L613
  .L612:
  call rt_alloc16
  mov qword ptr [rbp-464], rax
  mov rdx, [rbp-464]
  mov qword ptr [rdx], 0
  mov rax, [rbp-464]
  .L613:
  jmp .L611
  .L610:
  cmp qword ptr [rbp-32], 8
  jne .L634
  .L610x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov qword ptr [rbp-472], rax
  mov rdx, [rbp-24]
  mov rax, [rdx+16]
  mov qword ptr [rbp-480], rax
  mov rdx, [rbp-24]
  mov rax, [rdx+24]
  mov qword ptr [rbp-488], rax
  mov rdx, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rax, [rdx+32]
  mov rdi, [rbp-488]
  mov qword ptr [rbp-488], 0
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Measure_x46_isFalseLit
  test rax, rax
  je .L636
  mov rdi, [rbp-472]
  mov qword ptr [rbp-472], 0
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Measure_x46_guardThenPosVars
  mov qword ptr [rbp-504], rax
  mov rdi, [rbp-480]
  mov qword ptr [rbp-480], 0
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Measure_x46_guardThenPosVars
  mov qword ptr [rbp-512], rax
  mov rdi, [rbp-504]
  mov qword ptr [rbp-504], 0
  mov rsi, [rbp-512]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Measure_x46_guardUnion
  .L636:
  call rt_alloc16
  mov qword ptr [rbp-520], rax
  mov rdx, [rbp-520]
  mov qword ptr [rdx], 0
  mov rax, [rbp-520]
  .L637:
  jmp .L635
  .L634:
  call rt_alloc16
  mov qword ptr [rbp-528], rax
  mov rdx, [rbp-528]
  mov qword ptr [rdx], 0
  mov rax, [rbp-528]
  .L635:
  .L611:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Measure_x46_pathInPats
vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Measure_x46_pathInPats:
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 192
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-168], 0
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  mov rbx, rcx
  .L638:
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-48], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-56], rax
  cmp qword ptr [rbp-56], 1
  jne .L639
  mov rdx, [rbp-48]
  mov rax, [rdx+8]
  mov qword ptr [rbp-64], rax
  mov rdx, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-80], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-88], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-96], rax
  mov rax, rbx
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-104], rax
  call rt_alloc16
  mov qword ptr [rbp-112], rax
  mov rdx, [rbp-112]
  mov qword ptr [rdx], 0
  mov rax, [rbp-112]
  mov qword ptr [rbp-120], rax
  call rt_alloc32
  mov qword ptr [rbp-128], rax
  mov rdx, [rbp-128]
  mov qword ptr [rdx], 1
  mov rax, [rbp-104]
  mov rdx, [rbp-128]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-120]
  mov rdx, [rbp-128]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-128]
  mov qword ptr [rbp-136], rax
  mov rdi, [rbp-96]
  mov rsi, [rbp-136]
  call vuna_Base_x46_Data_x46_List_x46_append
  mov qword ptr [rbp-144], rax
  mov rdi, [rbp-80]
  mov rsi, [rbp-88]
  mov rdx, [rbp-144]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Measure_x46_pathInPat
  mov qword ptr [rbp-152], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-160], rax
  cmp qword ptr [rbp-160], 1
  jne .L641
  mov rdx, [rbp-152]
  mov qword ptr [rbp-152], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-176], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-184], rax
  mov rdx, [rbp-184]
  mov qword ptr [rdx], 1
  mov rax, [rbp-176]
  mov qword ptr [rbp-176], 0
  mov rdx, [rbp-184]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-184]
  mov qword ptr [rbp-184], 0
  jmp .L642
  .L641:
  cmp qword ptr [rbp-160], 0
  jne .L643
  .L641x:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], rax
  mov rax, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov qword ptr [rbp-24], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], rax
  add rbx, 1
  jmp .L638
  .L643:
  call rt_trap_impossible
  .L644:
  .L642:
  jmp .L640
  .L639:
  cmp qword ptr [rbp-56], 0
  jne .L645
  .L639x:
  call rt_alloc16
  mov qword ptr [rbp-192], rax
  mov rdx, [rbp-192]
  mov qword ptr [rdx], 0
  mov rax, [rbp-192]
  mov qword ptr [rbp-192], 0
  jmp .L646
  .L645:
  call rt_trap_impossible
  .L646:
  .L640:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Measure_x46_pathInFields
vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Measure_x46_pathInFields:
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 224
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-224], 0
  mov qword ptr [rbp-192], 0
  mov qword ptr [rbp-88], 0
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  mov rbx, rcx
  .L647:
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-48], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-56], rax
  cmp qword ptr [rbp-56], 1
  jne .L648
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
  mov rdx, [rbp-80]
  mov rax, [rdx+8]
  mov qword ptr [rbp-96], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-104], rax
  mov rax, [rbp-96]
  mov qword ptr [rbp-112], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-120], rax
  mov rax, rbx
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-128], rax
  call rt_alloc16
  mov qword ptr [rbp-136], rax
  mov rdx, [rbp-136]
  mov qword ptr [rdx], 0
  mov rax, [rbp-136]
  mov qword ptr [rbp-144], rax
  call rt_alloc32
  mov qword ptr [rbp-152], rax
  mov rdx, [rbp-152]
  mov qword ptr [rdx], 1
  mov rax, [rbp-128]
  mov rdx, [rbp-152]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-144]
  mov rdx, [rbp-152]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-152]
  mov qword ptr [rbp-160], rax
  mov rdi, [rbp-120]
  mov rsi, [rbp-160]
  call vuna_Base_x46_Data_x46_List_x46_append
  mov qword ptr [rbp-168], rax
  mov rdi, [rbp-104]
  mov rsi, [rbp-112]
  mov rdx, [rbp-168]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Measure_x46_pathInPat
  mov qword ptr [rbp-176], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-184], rax
  cmp qword ptr [rbp-184], 1
  jne .L650
  mov rdx, [rbp-176]
  mov qword ptr [rbp-176], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-200], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-208], rax
  mov rdx, [rbp-208]
  mov qword ptr [rdx], 1
  mov rax, [rbp-200]
  mov qword ptr [rbp-200], 0
  mov rdx, [rbp-208]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-208]
  mov qword ptr [rbp-208], 0
  jmp .L651
  .L650:
  cmp qword ptr [rbp-184], 0
  jne .L652
  .L650x:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], rax
  mov rax, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov qword ptr [rbp-24], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], rax
  add rbx, 1
  jmp .L647
  .L652:
  call rt_trap_impossible
  .L653:
  .L651:
  jmp .L649
  .L648:
  cmp qword ptr [rbp-56], 0
  jne .L654
  .L648x:
  call rt_alloc16
  mov qword ptr [rbp-216], rax
  mov rdx, [rbp-216]
  mov qword ptr [rdx], 0
  mov rax, [rbp-216]
  mov qword ptr [rbp-216], 0
  jmp .L655
  .L654:
  call rt_trap_impossible
  .L655:
  .L649:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Measure_x46_pathInPat
vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Measure_x46_pathInPat:
  push rbp
  mov rbp, rsp
  sub rsp, 160
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-128], 0
  mov qword ptr [rbp-104], 0
  mov qword ptr [rbp-96], 0
  mov qword ptr [rbp-80], 0
  mov qword ptr [rbp-72], 0
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  .L656:
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-40], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-48], rax
  cmp qword ptr [rbp-48], 6
  jne .L657
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov rdx, [rbp-40]
  mov rax, [rdx+16]
  mov qword ptr [rbp-64], rax
  mov rdx, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+24]
  mov rdi, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov rsi, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rcx, 0
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Measure_x46_pathInFields
  .L657:
  cmp qword ptr [rbp-48], 3
  jne .L659
  .L657x:
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov rdx, [rbp-40]
  mov rax, [rdx+16]
  mov qword ptr [rbp-88], rax
  mov rdx, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+24]
  mov rdi, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov rsi, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rcx, 0
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Measure_x46_pathInPats
  .L659:
  cmp qword ptr [rbp-48], 2
  jne .L661
  .L659x:
  mov rdx, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+8]
  call rt_alloc16
  mov qword ptr [rbp-112], rax
  mov rdx, [rbp-112]
  mov qword ptr [rdx], 0
  mov rax, [rbp-112]
  mov qword ptr [rbp-112], 0
  jmp .L662
  .L661:
  cmp qword ptr [rbp-48], 0
  jne .L663
  .L661x:
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov qword ptr [rbp-120], rax
  mov rdx, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+16]
  mov rdi, [rbp-120]
  mov qword ptr [rbp-120], 0
  mov rsi, [rbp-16]
  mov qword ptr [rbp-16], 0
  call rt_str_eq
  test rax, rax
  je .L665
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-136], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-144], rax
  mov rdx, [rbp-144]
  mov qword ptr [rdx], 1
  mov rax, [rbp-136]
  mov qword ptr [rbp-136], 0
  mov rdx, [rbp-144]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-144]
  mov qword ptr [rbp-144], 0
  jmp .L666
  .L665:
  call rt_alloc16
  mov qword ptr [rbp-152], rax
  mov rdx, [rbp-152]
  mov qword ptr [rdx], 0
  mov rax, [rbp-152]
  .L666:
  jmp .L664
  .L663:
  call rt_alloc16
  mov qword ptr [rbp-160], rax
  mov rdx, [rbp-160]
  mov qword ptr [rdx], 0
  mov rax, [rbp-160]
  .L664:
  .L662:
  .L660:
  .L658:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Measure_x46_projectionOfDef
vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Measure_x46_projectionOfDef:
  push rbp
  mov rbp, rsp
  sub rsp, 1168
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L667:
  mov rdi, [rbp-16]
  call vuna_Base_x46_Data_x46_Pair_x46_secondOf
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 1
  jne .L668
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-48], rax
  mov rdx, [rbp-32]
  mov rdx, [rdx+16]
  mov rax, [rdx]
  mov qword ptr [rbp-72], rax
  cmp qword ptr [rbp-72], 0
  jne .L670
  mov rdi, [rbp-48]
  call vuna_Base_x46_Data_x46_Pair_x46_firstOf
  mov qword ptr [rbp-88], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-96], rax
  cmp qword ptr [rbp-96], 1
  jne .L672
  mov rdx, [rbp-88]
  mov rax, [rdx+8]
  mov qword ptr [rbp-104], rax
  mov rdx, [rbp-88]
  mov rdx, [rdx+16]
  mov rax, [rdx]
  mov qword ptr [rbp-128], rax
  cmp qword ptr [rbp-128], 0
  jne .L674
  mov rdi, [rbp-48]
  call vuna_Base_x46_Data_x46_Pair_x46_secondOf
  mov qword ptr [rbp-136], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-144], rax
  cmp qword ptr [rbp-144], 0
  jne .L676
  mov rdx, [rbp-136]
  mov rax, [rdx+8]
  mov qword ptr [rbp-152], rax
  mov rdx, [rbp-136]
  mov rax, [rdx+16]
  mov rax, [rbp-152]
  mov qword ptr [rbp-168], rax
  mov rax, [rbp-104]
  mov qword ptr [rbp-176], rax
  call rt_alloc16
  mov qword ptr [rbp-184], rax
  mov rdx, [rbp-184]
  mov qword ptr [rdx], 0
  mov rax, [rbp-184]
  mov qword ptr [rbp-192], rax
  mov rdi, [rbp-168]
  mov rsi, [rbp-176]
  mov rdx, [rbp-192]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Measure_x46_pathInPat
  mov qword ptr [rbp-200], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-208], rax
  cmp qword ptr [rbp-208], 1
  jne .L678
  mov rdx, [rbp-200]
  mov rax, [rdx+8]
  mov qword ptr [rbp-216], rax
  mov rdi, [rbp-216]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Measure_x46_notEmpty
  test rax, rax
  je .L680
  mov rdi, [rbp-16]
  call vuna_Base_x46_Data_x46_Pair_x46_firstOf
  mov qword ptr [rbp-224], rax
  mov rax, [rbp-216]
  mov qword ptr [rbp-232], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-240], rax
  mov rax, [rbp-224]
  mov rdx, [rbp-240]
  mov qword ptr [rdx], rax
  mov rax, [rbp-232]
  mov rdx, [rbp-240]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-240]
  mov qword ptr [rbp-248], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-256], rax
  mov rdx, [rbp-256]
  mov qword ptr [rdx], 1
  mov rax, [rbp-248]
  mov rdx, [rbp-256]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-256]
  jmp .L681
  .L680:
  call rt_alloc16
  mov qword ptr [rbp-264], rax
  mov rdx, [rbp-264]
  mov qword ptr [rdx], 0
  mov rax, [rbp-264]
  .L681:
  jmp .L679
  .L678:
  cmp qword ptr [rbp-208], 0
  jne .L682
  .L678x:
  call rt_alloc16
  mov qword ptr [rbp-272], rax
  mov rdx, [rbp-272]
  mov qword ptr [rdx], 0
  mov rax, [rbp-272]
  jmp .L683
  .L682:
  call rt_trap_impossible
  .L683:
  .L679:
  jmp .L677
  .L676:
  cmp qword ptr [rbp-144], 7
  jne .L684
  .L676x:
  mov rdx, [rbp-136]
  mov rax, [rdx+8]
  mov qword ptr [rbp-280], rax
  mov rdx, [rbp-136]
  mov rax, [rdx+16]
  mov qword ptr [rbp-288], rax
  mov rdx, [rbp-136]
  mov rax, [rdx+24]
  mov rax, [rbp-104]
  mov qword ptr [rbp-304], rax
  mov rax, [rbp-280]
  mov qword ptr [rbp-312], rax
  mov rax, [rbp-288]
  mov qword ptr [rbp-320], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-328], rax
  mov rax, [rbp-312]
  mov rdx, [rbp-328]
  mov qword ptr [rdx], rax
  mov rax, [rbp-320]
  mov rdx, [rbp-328]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-328]
  mov qword ptr [rbp-336], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-344], rax
  mov rax, [rbp-304]
  mov rdx, [rbp-344]
  mov qword ptr [rdx], rax
  mov rax, [rbp-336]
  mov rdx, [rbp-344]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-344]
  mov qword ptr [rbp-360], rax
  mov rdx, [rbp-360]
  mov rax, [rdx]
  mov qword ptr [rbp-368], rax
  mov rdx, [rbp-360]
  mov rax, [rdx+8]
  mov qword ptr [rbp-376], rax
  mov rax, [rbp-368]
  mov qword ptr [rbp-384], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-392], rax
  cmp qword ptr [rbp-392], 0
  jne .L686
  mov rdx, [rbp-384]
  mov rax, [rdx+8]
  mov qword ptr [rbp-400], rax
  mov rdx, [rbp-384]
  mov rax, [rdx+16]
  mov rax, [rbp-376]
  mov qword ptr [rbp-416], rax
  mov rdx, [rbp-416]
  mov rax, [rdx]
  mov qword ptr [rbp-424], rax
  mov rdx, [rbp-416]
  mov rax, [rdx+8]
  mov qword ptr [rbp-432], rax
  mov rax, [rbp-424]
  mov qword ptr [rbp-440], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-448], rax
  cmp qword ptr [rbp-448], 0
  jne .L688
  mov rdx, [rbp-440]
  mov rax, [rdx+8]
  mov qword ptr [rbp-456], rax
  mov rdx, [rbp-440]
  mov rax, [rdx+16]
  mov rax, [rbp-432]
  mov qword ptr [rbp-472], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-480], rax
  cmp qword ptr [rbp-480], 1
  jne .L690
  mov rdx, [rbp-472]
  mov rax, [rdx+8]
  mov qword ptr [rbp-488], rax
  mov rdx, [rbp-472]
  mov rdx, [rdx+16]
  mov rax, [rdx]
  mov qword ptr [rbp-512], rax
  cmp qword ptr [rbp-512], 0
  jne .L692
  mov rdi, [rbp-400]
  mov rsi, [rbp-456]
  call rt_str_eq
  test rax, rax
  je .L694
  mov rax, [rbp-488]
  mov qword ptr [rbp-520], rax
  mov rdx, [rbp-520]
  mov rax, [rdx+8]
  mov qword ptr [rbp-528], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-536], rax
  cmp qword ptr [rbp-536], 0
  jne .L696
  mov rdx, [rbp-528]
  mov rax, [rdx+8]
  mov qword ptr [rbp-544], rax
  mov rdx, [rbp-528]
  mov rax, [rdx+16]
  mov rax, [rbp-544]
  mov qword ptr [rbp-560], rax
  mov rax, [rbp-488]
  mov qword ptr [rbp-568], rax
  mov rdx, [rbp-568]
  mov rax, [rdx]
  mov qword ptr [rbp-576], rax
  call rt_alloc16
  mov qword ptr [rbp-584], rax
  mov rdx, [rbp-584]
  mov qword ptr [rdx], 0
  mov rax, [rbp-584]
  mov qword ptr [rbp-592], rax
  mov rdi, [rbp-560]
  mov rsi, [rbp-576]
  mov rdx, [rbp-592]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Measure_x46_pathInPat
  mov qword ptr [rbp-600], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-608], rax
  cmp qword ptr [rbp-608], 1
  jne .L698
  mov rdx, [rbp-600]
  mov rax, [rdx+8]
  mov qword ptr [rbp-616], rax
  mov rdi, [rbp-616]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Measure_x46_notEmpty
  test rax, rax
  je .L700
  mov rdi, [rbp-16]
  call vuna_Base_x46_Data_x46_Pair_x46_firstOf
  mov qword ptr [rbp-624], rax
  mov rax, [rbp-616]
  mov qword ptr [rbp-632], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-640], rax
  mov rax, [rbp-624]
  mov rdx, [rbp-640]
  mov qword ptr [rdx], rax
  mov rax, [rbp-632]
  mov rdx, [rbp-640]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-640]
  mov qword ptr [rbp-648], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-656], rax
  mov rdx, [rbp-656]
  mov qword ptr [rdx], 1
  mov rax, [rbp-648]
  mov rdx, [rbp-656]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-656]
  jmp .L701
  .L700:
  call rt_alloc16
  mov qword ptr [rbp-664], rax
  mov rdx, [rbp-664]
  mov qword ptr [rdx], 0
  mov rax, [rbp-664]
  .L701:
  jmp .L699
  .L698:
  cmp qword ptr [rbp-608], 0
  jne .L702
  .L698x:
  call rt_alloc16
  mov qword ptr [rbp-672], rax
  mov rdx, [rbp-672]
  mov qword ptr [rdx], 0
  mov rax, [rbp-672]
  jmp .L703
  .L702:
  call rt_trap_impossible
  .L703:
  .L699:
  jmp .L697
  .L696:
  call rt_alloc16
  mov qword ptr [rbp-680], rax
  mov rdx, [rbp-680]
  mov qword ptr [rdx], 0
  mov rax, [rbp-680]
  .L697:
  jmp .L695
  .L694:
  call rt_alloc16
  mov qword ptr [rbp-688], rax
  mov rdx, [rbp-688]
  mov qword ptr [rdx], 0
  mov rax, [rbp-688]
  .L695:
  jmp .L693
  .L692:
  call rt_alloc16
  mov qword ptr [rbp-696], rax
  mov rdx, [rbp-696]
  mov qword ptr [rdx], 0
  mov rax, [rbp-696]
  .L693:
  jmp .L691
  .L690:
  call rt_alloc16
  mov qword ptr [rbp-704], rax
  mov rdx, [rbp-704]
  mov qword ptr [rdx], 0
  mov rax, [rbp-704]
  .L691:
  jmp .L689
  .L688:
  call rt_alloc16
  mov qword ptr [rbp-712], rax
  mov rdx, [rbp-712]
  mov qword ptr [rdx], 0
  mov rax, [rbp-712]
  .L689:
  jmp .L687
  .L686:
  call rt_alloc16
  mov qword ptr [rbp-720], rax
  mov rdx, [rbp-720]
  mov qword ptr [rdx], 0
  mov rax, [rbp-720]
  .L687:
  jmp .L685
  .L684:
  cmp qword ptr [rbp-144], 1
  jne .L704
  .L684x:
  mov rdx, [rbp-136]
  mov rax, [rdx+8]
  mov rdx, [rbp-136]
  mov rax, [rdx+16]
  call rt_alloc16
  mov qword ptr [rbp-744], rax
  mov rdx, [rbp-744]
  mov qword ptr [rdx], 0
  mov rax, [rbp-744]
  jmp .L705
  .L704:
  cmp qword ptr [rbp-144], 2
  jne .L706
  .L704x:
  mov rdx, [rbp-136]
  mov rax, [rdx+8]
  mov rdx, [rbp-136]
  mov rax, [rdx+16]
  call rt_alloc16
  mov qword ptr [rbp-768], rax
  mov rdx, [rbp-768]
  mov qword ptr [rdx], 0
  mov rax, [rbp-768]
  jmp .L707
  .L706:
  cmp qword ptr [rbp-144], 3
  jne .L708
  .L706x:
  mov rdx, [rbp-136]
  mov rax, [rdx+8]
  mov rdx, [rbp-136]
  mov rax, [rdx+16]
  mov rdx, [rbp-136]
  mov rax, [rdx+24]
  call rt_alloc16
  mov qword ptr [rbp-800], rax
  mov rdx, [rbp-800]
  mov qword ptr [rdx], 0
  mov rax, [rbp-800]
  jmp .L709
  .L708:
  cmp qword ptr [rbp-144], 4
  jne .L710
  .L708x:
  mov rdx, [rbp-136]
  mov rax, [rdx+8]
  mov rdx, [rbp-136]
  mov rax, [rdx+16]
  mov rdx, [rbp-136]
  mov rax, [rdx+24]
  call rt_alloc16
  mov qword ptr [rbp-832], rax
  mov rdx, [rbp-832]
  mov qword ptr [rdx], 0
  mov rax, [rbp-832]
  jmp .L711
  .L710:
  cmp qword ptr [rbp-144], 5
  jne .L712
  .L710x:
  mov rdx, [rbp-136]
  mov rax, [rdx+8]
  mov rdx, [rbp-136]
  mov rax, [rdx+16]
  mov rdx, [rbp-136]
  mov rax, [rdx+24]
  mov rdx, [rbp-136]
  mov rax, [rdx+32]
  mov rdx, [rbp-136]
  mov rax, [rdx+40]
  mov rdx, [rbp-136]
  mov rax, [rdx+48]
  call rt_alloc16
  mov qword ptr [rbp-888], rax
  mov rdx, [rbp-888]
  mov qword ptr [rdx], 0
  mov rax, [rbp-888]
  jmp .L713
  .L712:
  cmp qword ptr [rbp-144], 6
  jne .L714
  .L712x:
  mov rdx, [rbp-136]
  mov rax, [rdx+8]
  mov rdx, [rbp-136]
  mov rax, [rdx+16]
  mov rdx, [rbp-136]
  mov rax, [rdx+24]
  mov rdx, [rbp-136]
  mov rax, [rdx+32]
  call rt_alloc16
  mov qword ptr [rbp-928], rax
  mov rdx, [rbp-928]
  mov qword ptr [rdx], 0
  mov rax, [rbp-928]
  jmp .L715
  .L714:
  cmp qword ptr [rbp-144], 8
  jne .L716
  .L714x:
  mov rdx, [rbp-136]
  mov rax, [rdx+8]
  mov rdx, [rbp-136]
  mov rax, [rdx+16]
  mov rdx, [rbp-136]
  mov rax, [rdx+24]
  mov rdx, [rbp-136]
  mov rax, [rdx+32]
  call rt_alloc16
  mov qword ptr [rbp-968], rax
  mov rdx, [rbp-968]
  mov qword ptr [rdx], 0
  mov rax, [rbp-968]
  jmp .L717
  .L716:
  cmp qword ptr [rbp-144], 9
  jne .L718
  .L716x:
  mov rdx, [rbp-136]
  mov rax, [rdx+8]
  mov rdx, [rbp-136]
  mov rax, [rdx+16]
  mov rdx, [rbp-136]
  mov rax, [rdx+24]
  call rt_alloc16
  mov qword ptr [rbp-1000], rax
  mov rdx, [rbp-1000]
  mov qword ptr [rdx], 0
  mov rax, [rbp-1000]
  jmp .L719
  .L718:
  cmp qword ptr [rbp-144], 10
  jne .L720
  .L718x:
  mov rdx, [rbp-136]
  mov rax, [rdx+8]
  mov rdx, [rbp-136]
  mov rax, [rdx+16]
  mov rdx, [rbp-136]
  mov rax, [rdx+24]
  call rt_alloc16
  mov qword ptr [rbp-1032], rax
  mov rdx, [rbp-1032]
  mov qword ptr [rdx], 0
  mov rax, [rbp-1032]
  jmp .L721
  .L720:
  cmp qword ptr [rbp-144], 11
  jne .L722
  .L720x:
  mov rdx, [rbp-136]
  mov rax, [rdx+8]
  mov rdx, [rbp-136]
  mov rax, [rdx+16]
  mov rdx, [rbp-136]
  mov rax, [rdx+24]
  call rt_alloc16
  mov qword ptr [rbp-1064], rax
  mov rdx, [rbp-1064]
  mov qword ptr [rdx], 0
  mov rax, [rbp-1064]
  jmp .L723
  .L722:
  cmp qword ptr [rbp-144], 12
  jne .L724
  .L722x:
  mov rdx, [rbp-136]
  mov rax, [rdx+8]
  mov rdx, [rbp-136]
  mov rax, [rdx+16]
  call rt_alloc16
  mov qword ptr [rbp-1088], rax
  mov rdx, [rbp-1088]
  mov qword ptr [rdx], 0
  mov rax, [rbp-1088]
  jmp .L725
  .L724:
  cmp qword ptr [rbp-144], 13
  jne .L726
  .L724x:
  mov rdx, [rbp-136]
  mov rax, [rdx+8]
  mov rdx, [rbp-136]
  mov rax, [rdx+16]
  call rt_alloc16
  mov qword ptr [rbp-1112], rax
  mov rdx, [rbp-1112]
  mov qword ptr [rdx], 0
  mov rax, [rbp-1112]
  jmp .L727
  .L726:
  cmp qword ptr [rbp-144], 14
  jne .L728
  .L726x:
  mov rdx, [rbp-136]
  mov rax, [rdx+8]
  mov rdx, [rbp-136]
  mov rax, [rdx+16]
  call rt_alloc16
  mov qword ptr [rbp-1136], rax
  mov rdx, [rbp-1136]
  mov qword ptr [rdx], 0
  mov rax, [rbp-1136]
  jmp .L729
  .L728:
  call rt_trap_impossible
  .L729:
  .L727:
  .L725:
  .L723:
  .L721:
  .L719:
  .L717:
  .L715:
  .L713:
  .L711:
  .L709:
  .L707:
  .L705:
  .L685:
  .L677:
  jmp .L675
  .L674:
  call rt_alloc16
  mov qword ptr [rbp-1144], rax
  mov rdx, [rbp-1144]
  mov qword ptr [rdx], 0
  mov rax, [rbp-1144]
  .L675:
  jmp .L673
  .L672:
  call rt_alloc16
  mov qword ptr [rbp-1152], rax
  mov rdx, [rbp-1152]
  mov qword ptr [rdx], 0
  mov rax, [rbp-1152]
  .L673:
  jmp .L671
  .L670:
  call rt_alloc16
  mov qword ptr [rbp-1160], rax
  mov rdx, [rbp-1160]
  mov qword ptr [rdx], 0
  mov rax, [rbp-1160]
  .L671:
  jmp .L669
  .L668:
  call rt_alloc16
  mov qword ptr [rbp-1168], rax
  mov rdx, [rbp-1168]
  mov qword ptr [rdx], 0
  mov rax, [rbp-1168]
  .L669:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Measure_x46_projectionsOf
vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Measure_x46_projectionsOf:
  push rbp
  mov rbp, rsp
  sub rsp, 112
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-112], 0
  mov qword ptr [rbp-72], 0
  mov qword ptr [rbp-16], rdi
  .L730:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-32], rax
  cmp qword ptr [rbp-32], 1
  jne .L731
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov qword ptr [rbp-40], rax
  mov rdx, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-48], rax
  mov rdi, [rbp-40]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Measure_x46_projectionOfDef
  mov qword ptr [rbp-56], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-64], rax
  cmp qword ptr [rbp-64], 1
  jne .L733
  mov rdx, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-80], rax
  mov rdi, [rbp-48]
  mov qword ptr [rbp-48], 0
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Measure_x46_projectionsOf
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
  jmp .L734
  .L733:
  cmp qword ptr [rbp-64], 0
  jne .L735
  .L733x:
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-16], rax
  jmp .L730
  .L735:
  call rt_trap_impossible
  .L736:
  .L734:
  jmp .L732
  .L731:
  cmp qword ptr [rbp-32], 0
  jne .L737
  .L731x:
  call rt_alloc16
  mov qword ptr [rbp-104], rax
  mov rdx, [rbp-104]
  mov qword ptr [rdx], 0
  mov rax, [rbp-104]
  mov qword ptr [rbp-104], 0
  jmp .L738
  .L737:
  call rt_trap_impossible
  .L738:
  .L732:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Measure_x46_fieldProjPrefix
vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Measure_x46_fieldProjPrefix:
  lea rax, [rip + .Llit_19]
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Measure_x46_fieldEntryName
vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Measure_x46_fieldEntryName:
  push rbp
  mov rbp, rsp
  sub rsp, 16
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .p2align 4
  .L739:
  mov rdi, [rbp-16]
  mov rsp, rbp
  pop rbp
  jmp vuna_Base_x46_Data_x46_Pair_x46_firstOf
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Measure_x46_fieldEntryIndex
vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Measure_x46_fieldEntryIndex:
  push rbp
  mov rbp, rsp
  sub rsp, 16
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .p2align 4
  .L740:
  mov rdi, [rbp-16]
  mov rsp, rbp
  pop rbp
  jmp vuna_Base_x46_Data_x46_Pair_x46_secondOf
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Measure_x46_fieldNameOfField
vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Measure_x46_fieldNameOfField:
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .p2align 4
  .L741:
  mov rax, [rbp-16]
  mov qword ptr [rbp-24], rax
  mov rdx, [rbp-24]
  mov rax, [rdx]
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Measure_x46_numberedFieldNames
vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Measure_x46_numberedFieldNames:
  push rbp
  mov rbp, rsp
  sub rsp, 128
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L742:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 1
  jne .L743
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-48], rax
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-56], rax
  mov rdi, [rbp-48]
  mov qword ptr [rbp-48], 0
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Measure_x46_fieldNameOfField
  mov qword ptr [rbp-64], rax
  mov rax, [rbp-24]
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-72], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-80], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov rdx, [rbp-80]
  mov qword ptr [rdx], rax
  mov rax, [rbp-72]
  mov rdx, [rbp-80]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov qword ptr [rbp-88], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-96], rax
  mov rax, [rbp-24]
  add rax, 1
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-104], rax
  mov rdi, [rbp-96]
  mov qword ptr [rbp-96], 0
  mov rsi, [rbp-104]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Measure_x46_numberedFieldNames
  mov qword ptr [rbp-112], rax
  call rt_alloc32
  mov qword ptr [rbp-120], rax
  mov rdx, [rbp-120]
  mov qword ptr [rdx], 1
  mov rax, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov rdx, [rbp-120]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-112]
  mov qword ptr [rbp-112], 0
  mov rdx, [rbp-120]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-120]
  mov qword ptr [rbp-120], 0
  jmp .L744
  .L743:
  cmp qword ptr [rbp-40], 0
  jne .L745
  .L743x:
  call rt_alloc16
  mov qword ptr [rbp-128], rax
  mov rdx, [rbp-128]
  mov qword ptr [rdx], 0
  mov rax, [rbp-128]
  mov qword ptr [rbp-128], 0
  jmp .L746
  .L745:
  call rt_trap_impossible
  .L746:
  .L744:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Measure_x46_recordFieldEntries
vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Measure_x46_recordFieldEntries:
  push rbp
  mov rbp, rsp
  sub rsp, 208
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-128], 0
  mov qword ptr [rbp-120], 0
  mov qword ptr [rbp-112], 0
  mov qword ptr [rbp-104], 0
  mov qword ptr [rbp-88], 0
  mov qword ptr [rbp-80], 0
  mov qword ptr [rbp-16], rdi
  .L747:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-32], rax
  cmp qword ptr [rbp-32], 1
  jne .L748
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov qword ptr [rbp-40], rax
  mov rdx, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-48], rax
  mov rdi, [rbp-48]
  mov qword ptr [rbp-48], 0
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Measure_x46_recordFieldEntries
  mov qword ptr [rbp-56], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-64], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-72], rax
  cmp qword ptr [rbp-72], 5
  jne .L750
  mov rdx, [rbp-64]
  mov rax, [rdx+8]
  mov rdx, [rbp-64]
  mov rax, [rdx+16]
  mov rdx, [rbp-64]
  mov rax, [rdx+24]
  mov qword ptr [rbp-96], rax
  mov rdx, [rbp-64]
  mov rax, [rdx+32]
  mov rdx, [rbp-64]
  mov rax, [rdx+40]
  mov rdx, [rbp-64]
  mov rax, [rdx+48]
  mov rdx, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov rax, [rdx+56]
  mov rdi, [rbp-96]
  mov qword ptr [rbp-96], 0
  mov rsi, 0
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Measure_x46_numberedFieldNames
  mov qword ptr [rbp-136], rax
  mov rdi, [rbp-56]
  call vuna_Base_x46_Data_x46_Pair_x46_firstOf
  mov qword ptr [rbp-144], rax
  mov rdi, [rbp-136]
  mov qword ptr [rbp-136], 0
  mov rsi, [rbp-144]
  mov qword ptr [rbp-144], 0
  call vuna_Base_x46_Data_x46_List_x46_append
  mov qword ptr [rbp-152], rax
  mov rdi, [rbp-56]
  mov qword ptr [rbp-56], 0
  call vuna_Base_x46_Data_x46_Pair_x46_secondOf
  mov qword ptr [rbp-160], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-168], rax
  mov rax, [rbp-152]
  mov qword ptr [rbp-152], 0
  mov rdx, [rbp-168]
  mov qword ptr [rdx], rax
  mov rax, [rbp-160]
  mov qword ptr [rbp-160], 0
  mov rdx, [rbp-168]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-168]
  mov qword ptr [rbp-168], 0
  jmp .L751
  .L750:
  mov rax, [rbp-56]
  .L751:
  jmp .L749
  .L748:
  cmp qword ptr [rbp-32], 0
  jne .L752
  .L748x:
  call rt_alloc16
  mov qword ptr [rbp-176], rax
  mov rdx, [rbp-176]
  mov qword ptr [rdx], 0
  mov rax, [rbp-176]
  mov qword ptr [rbp-176], 0
  mov qword ptr [rbp-184], rax
  call rt_alloc16
  mov qword ptr [rbp-192], rax
  mov rdx, [rbp-192]
  mov qword ptr [rdx], 0
  mov rax, [rbp-192]
  mov qword ptr [rbp-192], 0
  mov qword ptr [rbp-200], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-208], rax
  mov rax, [rbp-184]
  mov qword ptr [rbp-184], 0
  mov rdx, [rbp-208]
  mov qword ptr [rdx], rax
  mov rax, [rbp-200]
  mov qword ptr [rbp-200], 0
  mov rdx, [rbp-208]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-208]
  mov qword ptr [rbp-208], 0
  jmp .L753
  .L752:
  call rt_trap_impossible
  .L753:
  .L749:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_gv_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Measure_x46_fieldEntryIndex
vuna_gv_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Measure_x46_fieldEntryIndex:
  mov rdi, rsi
  jmp vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Measure_x46_fieldEntryIndex
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Measure_x46_fieldIndexOfEntries_lam755
vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Measure_x46_fieldIndexOfEntries_lam755:
  push rbp
  mov rbp, rsp
  sub rsp, 48
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-48], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov qword ptr [rbp-24], rsi
  mov rdi, [rbp-24]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Measure_x46_fieldEntryName
  mov qword ptr [rbp-32], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-40], rax
  mov rdi, [rbp-32]
  mov rsi, [rbp-40]
  mov rsp, rbp
  pop rbp
  jmp rt_str_eq
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Measure_x46_fieldIndexOfEntries
vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Measure_x46_fieldIndexOfEntries:
  push rbp
  mov rbp, rsp
  sub rsp, 160
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L754:
  lea rax, [rip + vuna_static_vuna_gv_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Measure_x46_fieldEntryIndex_1]
  mov qword ptr [rbp-32], rax
  call rt_alloc32
  mov qword ptr [rbp-40], rax
  lea rax, [rip + vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Measure_x46_fieldIndexOfEntries_lam755]
  mov rdx, [rbp-40]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-40]
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-16]
  mov rdx, [rbp-40]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-48], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-56], rax
  mov rdi, [rbp-48]
  mov rsi, [rbp-56]
  call vuna_Base_x46_Data_x46_List_x46_filter
  mov qword ptr [rbp-64], rax
  mov rdi, [rbp-32]
  mov rsi, [rbp-64]
  call vuna_Base_x46_Data_x46_List_x46_map
  mov qword ptr [rbp-72], rax
  mov rdi, [rbp-72]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Measure_x46_dedupInts
  mov qword ptr [rbp-88], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-96], rax
  cmp qword ptr [rbp-96], 1
  jne .L756
  mov rdx, [rbp-88]
  mov rax, [rdx+8]
  mov qword ptr [rbp-104], rax
  mov rdx, [rbp-88]
  mov rdx, [rdx+16]
  mov rax, [rdx]
  mov qword ptr [rbp-128], rax
  cmp qword ptr [rbp-128], 0
  jne .L758
  mov rax, [rbp-104]
  mov qword ptr [rbp-136], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-144], rax
  mov rdx, [rbp-144]
  mov qword ptr [rdx], 1
  mov rax, [rbp-136]
  mov rdx, [rbp-144]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-144]
  jmp .L759
  .L758:
  call rt_alloc16
  mov qword ptr [rbp-152], rax
  mov rdx, [rbp-152]
  mov qword ptr [rdx], 0
  mov rax, [rbp-152]
  .L759:
  jmp .L757
  .L756:
  call rt_alloc16
  mov qword ptr [rbp-160], rax
  mov rdx, [rbp-160]
  mov qword ptr [rdx], 0
  mov rax, [rbp-160]
  .L757:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Measure_x46_fieldProjectionsGo
vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Measure_x46_fieldProjectionsGo:
  push rbp
  mov rbp, rsp
  sub rsp, 176
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  .L760:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-40], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-48], rax
  cmp qword ptr [rbp-48], 1
  jne .L761
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov qword ptr [rbp-56], rax
  mov rdx, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-64], rax
  mov rdi, [rbp-56]
  mov rsi, [rbp-32]
  call vuna_Base_x46_Data_x46_List_x46_memName
  test rax, rax
  je .L763
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-16], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], rax
  jmp .L760
  .L763:
  mov rdi, [rbp-56]
  mov rsi, [rbp-24]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Measure_x46_fieldIndexOfEntries
  mov qword ptr [rbp-72], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-80], rax
  cmp qword ptr [rbp-80], 1
  jne .L765
  mov rdx, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-88], rax
  mov rdi, [rip + rt_caf_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Measure_x46_fieldProjPrefix]
  mov rsi, [rbp-56]
  mov qword ptr [rbp-56], 0
  call rt_str_concat
  mov qword ptr [rbp-96], rax
  mov rax, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov qword ptr [rbp-104], rax
  call rt_alloc16
  mov qword ptr [rbp-112], rax
  mov rdx, [rbp-112]
  mov qword ptr [rdx], 0
  mov rax, [rbp-112]
  mov qword ptr [rbp-112], 0
  mov qword ptr [rbp-120], rax
  call rt_alloc32
  mov qword ptr [rbp-128], rax
  mov rdx, [rbp-128]
  mov qword ptr [rdx], 1
  mov rax, [rbp-104]
  mov qword ptr [rbp-104], 0
  mov rdx, [rbp-128]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-120]
  mov qword ptr [rbp-120], 0
  mov rdx, [rbp-128]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-128]
  mov qword ptr [rbp-128], 0
  mov qword ptr [rbp-136], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-144], rax
  mov rax, [rbp-96]
  mov qword ptr [rbp-96], 0
  mov rdx, [rbp-144]
  mov qword ptr [rdx], rax
  mov rax, [rbp-136]
  mov qword ptr [rbp-136], 0
  mov rdx, [rbp-144]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-144]
  mov qword ptr [rbp-144], 0
  mov qword ptr [rbp-152], rax
  mov rdi, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov rsi, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Measure_x46_fieldProjectionsGo
  mov qword ptr [rbp-160], rax
  call rt_alloc32
  mov qword ptr [rbp-168], rax
  mov rdx, [rbp-168]
  mov qword ptr [rdx], 1
  mov rax, [rbp-152]
  mov qword ptr [rbp-152], 0
  mov rdx, [rbp-168]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-160]
  mov qword ptr [rbp-160], 0
  mov rdx, [rbp-168]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-168]
  mov qword ptr [rbp-168], 0
  jmp .L766
  .L765:
  cmp qword ptr [rbp-80], 0
  jne .L767
  .L765x:
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-16], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], rax
  jmp .L760
  .L767:
  call rt_trap_impossible
  .L768:
  .L766:
  .L764:
  jmp .L762
  .L761:
  cmp qword ptr [rbp-48], 0
  jne .L769
  .L761x:
  call rt_alloc16
  mov qword ptr [rbp-176], rax
  mov rdx, [rbp-176]
  mov qword ptr [rdx], 0
  mov rax, [rbp-176]
  mov qword ptr [rbp-176], 0
  jmp .L770
  .L769:
  call rt_trap_impossible
  .L770:
  .L762:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_gv_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Measure_x46_fieldEntryName
vuna_gv_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Measure_x46_fieldEntryName:
  mov rdi, rsi
  jmp vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Measure_x46_fieldEntryName
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Measure_x46_fieldProjectionsOf
vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Measure_x46_fieldProjectionsOf:
  push rbp
  mov rbp, rsp
  sub rsp, 96
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L771:
  mov rdi, [rbp-16]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Measure_x46_recordFieldEntries
  mov qword ptr [rbp-24], rax
  mov rdi, [rbp-24]
  call vuna_Base_x46_Data_x46_Pair_x46_firstOf
  mov qword ptr [rbp-32], rax
  mov rdi, [rbp-24]
  call vuna_Base_x46_Data_x46_Pair_x46_secondOf
  mov qword ptr [rbp-40], rax
  lea rax, [rip + vuna_static_vuna_gv_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Measure_x46_fieldEntryName_1]
  mov qword ptr [rbp-48], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-56], rax
  mov rdi, [rbp-48]
  mov rsi, [rbp-56]
  call vuna_Base_x46_Data_x46_List_x46_map
  mov qword ptr [rbp-64], rax
  mov rdi, [rbp-64]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Measure_x46_dedup
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-80], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-88], rax
  mov rdi, [rbp-72]
  mov rsi, [rbp-80]
  mov rdx, [rbp-88]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Measure_x46_fieldProjectionsGo
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Measure_x46_fieldProjPath
vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Measure_x46_fieldProjPath:
  push rbp
  mov rbp, rsp
  sub rsp, 112
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-112], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L772:
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 1
  jne .L773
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
  mov qword ptr [rbp-80], rax
  mov rdi, [rbp-16]
  mov rsi, [rbp-72]
  call rt_str_eq
  test rax, rax
  je .L775
  mov rax, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov qword ptr [rbp-88], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-96], rax
  mov rdx, [rbp-96]
  mov qword ptr [rdx], 1
  mov rax, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov rdx, [rbp-96]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-96]
  mov qword ptr [rbp-96], 0
  jmp .L776
  .L775:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-24], rax
  jmp .L772
  .L776:
  jmp .L774
  .L773:
  cmp qword ptr [rbp-40], 0
  jne .L777
  .L773x:
  call rt_alloc16
  mov qword ptr [rbp-104], rax
  mov rdx, [rbp-104]
  mov qword ptr [rdx], 0
  mov rax, [rbp-104]
  mov qword ptr [rbp-104], 0
  jmp .L778
  .L777:
  call rt_trap_impossible
  .L778:
  .L774:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Measure_x46_fieldIndexOf
vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Measure_x46_fieldIndexOf:
  push rbp
  mov rbp, rsp
  sub rsp, 160
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L779:
  mov rdi, [rip + rt_caf_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Measure_x46_fieldProjPrefix]
  mov rsi, [rbp-16]
  call rt_str_concat
  mov qword ptr [rbp-32], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-40], rax
  mov rdi, [rbp-32]
  mov rsi, [rbp-40]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Measure_x46_fieldProjPath
  mov qword ptr [rbp-48], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-56], rax
  cmp qword ptr [rbp-56], 1
  jne .L780
  mov rdx, [rbp-48]
  mov rax, [rdx+8]
  mov qword ptr [rbp-80], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-88], rax
  cmp qword ptr [rbp-88], 1
  jne .L782
  mov rdx, [rbp-80]
  mov rax, [rdx+8]
  mov qword ptr [rbp-96], rax
  mov rdx, [rbp-80]
  mov rdx, [rdx+16]
  mov rax, [rdx]
  mov qword ptr [rbp-120], rax
  cmp qword ptr [rbp-120], 0
  jne .L784
  mov rax, [rbp-96]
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
  jmp .L785
  .L784:
  call rt_alloc16
  mov qword ptr [rbp-144], rax
  mov rdx, [rbp-144]
  mov qword ptr [rdx], 0
  mov rax, [rbp-144]
  .L785:
  jmp .L783
  .L782:
  call rt_alloc16
  mov qword ptr [rbp-152], rax
  mov rdx, [rbp-152]
  mov qword ptr [rdx], 0
  mov rax, [rbp-152]
  .L783:
  jmp .L781
  .L780:
  cmp qword ptr [rbp-56], 0
  jne .L786
  .L780x:
  call rt_alloc16
  mov qword ptr [rbp-160], rax
  mov rdx, [rbp-160]
  mov qword ptr [rdx], 0
  mov rax, [rbp-160]
  jmp .L787
  .L786:
  call rt_trap_impossible
  .L787:
  .L781:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Measure_x46_sizeOfExpr
vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Measure_x46_sizeOfExpr:
  push rbp
  mov rbp, rsp
  sub rsp, 336
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-336], 0
  mov qword ptr [rbp-320], 0
  mov qword ptr [rbp-136], 0
  mov qword ptr [rbp-112], 0
  mov qword ptr [rbp-80], 0
  mov qword ptr [rbp-72], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  .L788:
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-40], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-48], rax
  cmp qword ptr [rbp-48], 9
  jne .L789
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov qword ptr [rbp-56], rax
  mov rdx, [rbp-40]
  mov rax, [rdx+16]
  mov qword ptr [rbp-64], rax
  mov rdx, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+24]
  mov rdi, [rbp-16]
  mov rsi, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rdx, [rbp-56]
  mov qword ptr [rbp-56], 0
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Measure_x46_sizeOfExpr
  mov qword ptr [rbp-88], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-96], rax
  cmp qword ptr [rbp-96], 0
  jne .L791
  call rt_alloc16
  mov qword ptr [rbp-104], rax
  mov rdx, [rbp-104]
  mov qword ptr [rdx], 0
  mov rax, [rbp-104]
  mov qword ptr [rbp-104], 0
  jmp .L792
  .L791:
  cmp qword ptr [rbp-96], 1
  jne .L793
  .L791x:
  mov rdx, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-120], rax
  mov rdx, [rbp-120]
  mov rax, [rdx]
  mov qword ptr [rbp-128], rax
  mov rdx, [rbp-120]
  mov qword ptr [rbp-120], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-144], rax
  mov rdx, [rbp-144]
  mov rax, [rdx]
  mov qword ptr [rbp-152], rax
  mov rdx, [rbp-144]
  mov qword ptr [rbp-144], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-160], rax
  mov rdi, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov rsi, [rbp-16]
  mov qword ptr [rbp-16], 0
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Measure_x46_fieldIndexOf
  mov qword ptr [rbp-168], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-176], rax
  cmp qword ptr [rbp-176], 1
  jne .L795
  mov rdx, [rbp-168]
  mov qword ptr [rbp-168], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-184], rax
  mov rax, [rbp-128]
  mov qword ptr [rbp-128], 0
  mov qword ptr [rbp-192], rax
  mov rax, [rbp-152]
  mov qword ptr [rbp-152], 0
  add rax, 1
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-200], rax
  mov rax, [rbp-160]
  mov qword ptr [rbp-160], 0
  mov qword ptr [rbp-208], rax
  mov rax, [rbp-184]
  mov qword ptr [rbp-184], 0
  mov qword ptr [rbp-216], rax
  call rt_alloc16
  mov qword ptr [rbp-224], rax
  mov rdx, [rbp-224]
  mov qword ptr [rdx], 0
  mov rax, [rbp-224]
  mov qword ptr [rbp-224], 0
  mov qword ptr [rbp-232], rax
  call rt_alloc32
  mov qword ptr [rbp-240], rax
  mov rdx, [rbp-240]
  mov qword ptr [rdx], 1
  mov rax, [rbp-216]
  mov qword ptr [rbp-216], 0
  mov rdx, [rbp-240]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-232]
  mov qword ptr [rbp-232], 0
  mov rdx, [rbp-240]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-240]
  mov qword ptr [rbp-240], 0
  mov qword ptr [rbp-248], rax
  mov rdi, [rbp-208]
  mov qword ptr [rbp-208], 0
  mov rsi, [rbp-248]
  mov qword ptr [rbp-248], 0
  call vuna_Base_x46_Data_x46_List_x46_append
  mov qword ptr [rbp-256], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-264], rax
  mov rax, [rbp-200]
  mov rdx, [rbp-264]
  mov qword ptr [rdx], rax
  mov rax, [rbp-256]
  mov qword ptr [rbp-256], 0
  mov rdx, [rbp-264]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-264]
  mov qword ptr [rbp-264], 0
  mov qword ptr [rbp-272], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-280], rax
  mov rax, [rbp-192]
  mov qword ptr [rbp-192], 0
  mov rdx, [rbp-280]
  mov qword ptr [rdx], rax
  mov rax, [rbp-272]
  mov qword ptr [rbp-272], 0
  mov rdx, [rbp-280]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-280]
  mov qword ptr [rbp-280], 0
  mov qword ptr [rbp-288], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-296], rax
  mov rdx, [rbp-296]
  mov qword ptr [rdx], 1
  mov rax, [rbp-288]
  mov qword ptr [rbp-288], 0
  mov rdx, [rbp-296]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-296]
  mov qword ptr [rbp-296], 0
  jmp .L796
  .L795:
  cmp qword ptr [rbp-176], 0
  jne .L797
  .L795x:
  call rt_alloc16
  mov qword ptr [rbp-304], rax
  mov rdx, [rbp-304]
  mov qword ptr [rdx], 0
  mov rax, [rbp-304]
  mov qword ptr [rbp-304], 0
  jmp .L798
  .L797:
  call rt_trap_impossible
  .L798:
  .L796:
  jmp .L794
  .L793:
  call rt_trap_impossible
  .L794:
  .L792:
  jmp .L790
  .L789:
  cmp qword ptr [rbp-48], 0
  jne .L799
  .L789x:
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov qword ptr [rbp-312], rax
  mov rdx, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+16]
  mov rdi, [rbp-312]
  mov qword ptr [rbp-312], 0
  mov rsi, [rbp-24]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Measure_x46_sizeOfVarStrict
  .L799:
  call rt_alloc16
  mov qword ptr [rbp-328], rax
  mov rdx, [rbp-328]
  mov qword ptr [rdx], 0
  mov rax, [rbp-328]
  .L800:
  .L790:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Measure_x46_extendSizesStrict
vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Measure_x46_extendSizesStrict:
  push rbp
  mov rbp, rsp
  sub rsp, 496
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-496], 0
  mov qword ptr [rbp-488], 0
  mov qword ptr [rbp-480], 0
  mov qword ptr [rbp-472], 0
  mov qword ptr [rbp-464], 0
  mov qword ptr [rbp-456], 0
  mov qword ptr [rbp-384], 0
  mov qword ptr [rbp-368], 0
  mov qword ptr [rbp-296], 0
  mov qword ptr [rbp-280], 0
  mov qword ptr [rbp-224], 0
  mov qword ptr [rbp-152], 0
  mov qword ptr [rbp-112], 0
  mov qword ptr [rbp-96], 0
  mov qword ptr [rbp-72], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  mov qword ptr [rbp-40], rcx
  .L801:
  mov rdi, [rbp-16]
  mov rsi, [rbp-24]
  mov rdx, [rbp-32]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Measure_x46_sizeOfExpr
  mov qword ptr [rbp-48], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-56], rax
  cmp qword ptr [rbp-56], 1
  jne .L802
  mov rdx, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-64], rax
  mov qword ptr [rbp-80], rax
  mov rdx, [rbp-80]
  mov rax, [rdx]
  mov qword ptr [rbp-88], rax
  mov rdx, [rbp-80]
  mov rax, [rdx+8]
  mov qword ptr [rbp-104], rax
  mov rdx, [rbp-104]
  mov rax, [rdx]
  mov rdx, [rbp-104]
  mov rax, [rdx+8]
  mov qword ptr [rbp-120], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-128], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-136], rax
  cmp qword ptr [rbp-136], 0
  jne .L804
  mov rdx, [rbp-128]
  mov rax, [rdx+8]
  mov qword ptr [rbp-144], rax
  mov rdx, [rbp-128]
  mov qword ptr [rbp-128], 0
  mov rax, [rdx+16]
  mov rax, [rbp-144]
  mov qword ptr [rbp-144], 0
  mov qword ptr [rbp-160], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-168], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-176], rax
  mov rax, [rbp-160]
  mov qword ptr [rbp-160], 0
  mov rdx, [rbp-176]
  mov qword ptr [rdx], rax
  mov rax, [rbp-168]
  mov qword ptr [rbp-168], 0
  mov rdx, [rbp-176]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-176]
  mov qword ptr [rbp-176], 0
  mov qword ptr [rbp-184], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-192], rax
  call rt_alloc32
  mov qword ptr [rbp-200], rax
  mov rdx, [rbp-200]
  mov qword ptr [rdx], 1
  mov rax, [rbp-184]
  mov qword ptr [rbp-184], 0
  mov rdx, [rbp-200]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-192]
  mov qword ptr [rbp-192], 0
  mov rdx, [rbp-200]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-200]
  mov qword ptr [rbp-200], 0
  jmp .L805
  .L804:
  cmp qword ptr [rbp-136], 1
  jne .L806
  .L804x:
  mov rdx, [rbp-128]
  mov rax, [rdx+8]
  mov qword ptr [rbp-208], rax
  mov rdx, [rbp-128]
  mov rax, [rdx+16]
  mov qword ptr [rbp-216], rax
  mov rdx, [rbp-128]
  mov qword ptr [rbp-128], 0
  mov rax, [rdx+24]
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], rax
  mov rax, [rbp-208]
  mov qword ptr [rbp-232], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-240], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-248], rax
  mov rax, [rbp-232]
  mov rdx, [rbp-248]
  mov qword ptr [rdx], rax
  mov rax, [rbp-240]
  mov rdx, [rbp-248]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-248]
  mov qword ptr [rbp-256], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-264], rax
  call rt_alloc32
  mov qword ptr [rbp-272], rax
  mov rdx, [rbp-272]
  mov qword ptr [rdx], 1
  mov rax, [rbp-256]
  mov rdx, [rbp-272]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-264]
  mov rdx, [rbp-272]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-272]
  mov qword ptr [rbp-24], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], rax
  mov rax, [rbp-216]
  mov qword ptr [rbp-40], rax
  jmp .L801
  .L806:
  cmp qword ptr [rbp-136], 3
  jne .L808
  .L806x:
  mov rdx, [rbp-128]
  mov rax, [rdx+8]
  mov rdx, [rbp-128]
  mov rax, [rdx+16]
  mov qword ptr [rbp-288], rax
  mov rdx, [rbp-128]
  mov qword ptr [rbp-128], 0
  mov rax, [rdx+24]
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-304], rax
  mov rax, [rbp-288]
  mov qword ptr [rbp-288], 0
  mov qword ptr [rbp-312], rax
  mov rax, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov qword ptr [rbp-320], rax
  mov rax, [rbp-120]
  mov qword ptr [rbp-120], 0
  mov qword ptr [rbp-328], rax
  mov rax, 0
  mov qword ptr [rbp-336], rax
  call rt_alloc16
  mov qword ptr [rbp-344], rax
  mov rdx, [rbp-344]
  mov qword ptr [rdx], 0
  mov rax, [rbp-344]
  mov qword ptr [rbp-344], 0
  mov qword ptr [rbp-352], rax
  mov rdi, [rbp-312]
  mov qword ptr [rbp-312], 0
  mov rsi, [rbp-320]
  mov qword ptr [rbp-320], 0
  mov rdx, [rbp-328]
  mov qword ptr [rbp-328], 0
  mov rcx, [rbp-336]
  mov r8, [rbp-352]
  mov qword ptr [rbp-352], 0
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Measure_x46_patsSizeStrict
  mov qword ptr [rbp-360], rax
  mov rdi, [rbp-304]
  mov qword ptr [rbp-304], 0
  mov rsi, [rbp-360]
  mov rsp, rbp
  pop rbp
  jmp vuna_Base_x46_Data_x46_List_x46_append
  .L808:
  cmp qword ptr [rbp-136], 6
  jne .L810
  .L808x:
  mov rdx, [rbp-128]
  mov rax, [rdx+8]
  mov rdx, [rbp-128]
  mov rax, [rdx+16]
  mov qword ptr [rbp-376], rax
  mov rdx, [rbp-128]
  mov qword ptr [rbp-128], 0
  mov rax, [rdx+24]
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-392], rax
  mov rax, [rbp-376]
  mov qword ptr [rbp-376], 0
  mov qword ptr [rbp-400], rax
  mov rax, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov qword ptr [rbp-408], rax
  mov rax, [rbp-120]
  mov qword ptr [rbp-120], 0
  mov qword ptr [rbp-416], rax
  mov rax, 0
  mov qword ptr [rbp-424], rax
  call rt_alloc16
  mov qword ptr [rbp-432], rax
  mov rdx, [rbp-432]
  mov qword ptr [rdx], 0
  mov rax, [rbp-432]
  mov qword ptr [rbp-432], 0
  mov qword ptr [rbp-440], rax
  mov rdi, [rbp-400]
  mov qword ptr [rbp-400], 0
  mov rsi, [rbp-408]
  mov qword ptr [rbp-408], 0
  mov rdx, [rbp-416]
  mov qword ptr [rbp-416], 0
  mov rcx, [rbp-424]
  mov r8, [rbp-440]
  mov qword ptr [rbp-440], 0
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Measure_x46_fieldsSizeStrict
  mov qword ptr [rbp-448], rax
  mov rdi, [rbp-392]
  mov qword ptr [rbp-392], 0
  mov rsi, [rbp-448]
  mov rsp, rbp
  pop rbp
  jmp vuna_Base_x46_Data_x46_List_x46_append
  .L810:
  cmp qword ptr [rbp-136], 2
  jne .L812
  .L810x:
  mov rdx, [rbp-128]
  mov qword ptr [rbp-128], 0
  mov rax, [rdx+8]
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  jmp .L813
  .L812:
  cmp qword ptr [rbp-136], 4
  jne .L814
  .L812x:
  mov rdx, [rbp-128]
  mov rax, [rdx+8]
  mov rdx, [rbp-128]
  mov qword ptr [rbp-128], 0
  mov rax, [rdx+16]
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  jmp .L815
  .L814:
  cmp qword ptr [rbp-136], 5
  jne .L816
  .L814x:
  mov rdx, [rbp-128]
  mov rax, [rdx+8]
  mov rdx, [rbp-128]
  mov qword ptr [rbp-128], 0
  mov rax, [rdx+16]
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  jmp .L817
  .L816:
  call rt_trap_impossible
  .L817:
  .L815:
  .L813:
  .L811:
  .L809:
  .L807:
  .L805:
  jmp .L803
  .L802:
  cmp qword ptr [rbp-56], 0
  jne .L818
  .L802x:
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  jmp .L819
  .L818:
  call rt_trap_impossible
  .L819:
  .L803:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Measure_x46_extendLocalClauses
vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Measure_x46_extendLocalClauses:
  push rbp
  mov rbp, rsp
  sub rsp, 128
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  .L820:
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-40], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-48], rax
  cmp qword ptr [rbp-48], 1
  jne .L821
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov qword ptr [rbp-56], rax
  mov rdx, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-64], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-80], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-88], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-96], rax
  mov rdx, [rbp-96]
  mov rax, [rdx+8]
  mov qword ptr [rbp-104], rax
  mov rdi, [rip + rt_caf_Vuna_x46_Compiler_x46_Base_x46_Source_x46_spanEmpty]
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Ast_x46_detachedNodeRef
  mov qword ptr [rbp-112], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-120], rax
  mov rdx, [rbp-120]
  mov qword ptr [rdx], 2
  mov rax, [rbp-112]
  mov rdx, [rbp-120]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-120]
  mov qword ptr [rbp-128], rax
  mov rdi, [rbp-80]
  mov rsi, [rbp-88]
  mov rdx, [rbp-104]
  mov rcx, [rbp-128]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Measure_x46_extendSizesStrict
  mov qword ptr [rbp-24], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-32], rax
  mov rax, [rbp-72]
  mov qword ptr [rbp-16], rax
  jmp .L820
  .L821:
  cmp qword ptr [rbp-48], 0
  jne .L823
  .L821x:
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  jmp .L824
  .L823:
  call rt_trap_impossible
  .L824:
  .L822:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Measure_x46_extendBindingSizes
vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Measure_x46_extendBindingSizes:
  push rbp
  mov rbp, rsp
  sub rsp, 112
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  .L825:
  mov rax, [rbp-32]
  mov qword ptr [rbp-40], rax
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov qword ptr [rbp-48], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-56], rax
  cmp qword ptr [rbp-56], 0
  jne .L826
  mov rdx, [rbp-48]
  mov rax, [rdx+8]
  mov qword ptr [rbp-64], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-80], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-88], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-96], rax
  mov rdx, [rbp-96]
  mov rax, [rdx]
  mov qword ptr [rbp-104], rax
  mov rdi, [rbp-72]
  mov rsi, [rbp-80]
  mov rdx, [rbp-88]
  mov rcx, [rbp-104]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Measure_x46_extendSizesStrict
  .L826:
  cmp qword ptr [rbp-56], 1
  jne .L828
  .L826x:
  mov rdx, [rbp-48]
  mov rax, [rdx+8]
  mov qword ptr [rbp-112], rax
  mov rdi, [rbp-16]
  mov rsi, [rbp-24]
  mov rdx, [rbp-112]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Measure_x46_extendLocalClauses
  .L828:
  call rt_trap_impossible
  .L829:
  .L827:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Measure_x46_extendByBinds
vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Measure_x46_extendByBinds:
  push rbp
  mov rbp, rsp
  sub rsp, 80
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-80], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  .L830:
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-40], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-48], rax
  cmp qword ptr [rbp-48], 1
  jne .L831
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov qword ptr [rbp-56], rax
  mov rdx, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-64], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-24], rax
  mov rdi, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov rsi, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rdx, [rbp-56]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Measure_x46_extendBindingSizes
  mov qword ptr [rbp-32], rax
  mov rax, [rbp-72]
  mov qword ptr [rbp-16], rax
  jmp .L830
  .L831:
  cmp qword ptr [rbp-48], 0
  jne .L833
  .L831x:
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  jmp .L834
  .L833:
  call rt_trap_impossible
  .L834:
  .L832:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Measure_x46_projHas
vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Measure_x46_projHas:
  push rbp
  mov rbp, rsp
  sub rsp, 80
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-80], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L835:
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 1
  jne .L836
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
  mov rdi, [rbp-16]
  mov rsi, [rbp-72]
  call rt_str_eq
  test rax, rax
  je .L838
  mov rax, 1
  jmp .L839
  .L838:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-24], rax
  jmp .L835
  .L839:
  jmp .L837
  .L836:
  cmp qword ptr [rbp-40], 0
  jne .L840
  .L836x:
  mov rax, 0
  jmp .L841
  .L840:
  call rt_trap_impossible
  .L841:
  .L837:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Measure_x46_sameCtorGo
vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Measure_x46_sameCtorGo:
  push rbp
  mov rbp, rsp
  sub rsp, 240
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-160], 0
  mov qword ptr [rbp-136], 0
  mov qword ptr [rbp-128], 0
  mov qword ptr [rbp-104], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  mov qword ptr [rbp-40], rcx
  .L842:
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-48], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-56], rax
  cmp qword ptr [rbp-56], 1
  jne .L843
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
  jne .L845
  mov rdx, [rbp-80]
  mov rax, [rdx+8]
  mov qword ptr [rbp-96], rax
  mov rdx, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov rax, [rdx+16]
  mov rdi, [rbp-96]
  mov qword ptr [rbp-96], 0
  mov rsi, [rbp-32]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Measure_x46_sizeOfVarStrict
  mov qword ptr [rbp-112], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-120], rax
  cmp qword ptr [rbp-120], 1
  jne .L847
  mov rdx, [rbp-112]
  mov qword ptr [rbp-112], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-144], rax
  mov rdx, [rbp-144]
  mov rax, [rdx]
  mov qword ptr [rbp-152], rax
  mov rdx, [rbp-144]
  mov qword ptr [rbp-144], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-168], rax
  mov rdx, [rbp-168]
  mov rax, [rdx]
  mov qword ptr [rbp-176], rax
  mov rdx, [rbp-168]
  mov qword ptr [rbp-168], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-184], rax
  mov rax, [rbp-152]
  mov qword ptr [rbp-152], 0
  mov qword ptr [rbp-192], rax
  mov rax, [rbp-176]
  mov qword ptr [rbp-176], 0
  mov qword ptr [rbp-200], rax
  mov rax, [rbp-184]
  mov qword ptr [rbp-184], 0
  mov qword ptr [rbp-208], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-216], rax
  mov rax, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov qword ptr [rbp-224], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-232], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-240], rax
  sub rsp, 8
  mov rax, [rbp-240]
  push rax
  mov rdi, [rbp-192]
  mov qword ptr [rbp-192], 0
  mov rsi, [rbp-200]
  mov qword ptr [rbp-200], 0
  mov rdx, [rbp-208]
  mov qword ptr [rbp-208], 0
  mov rcx, [rbp-216]
  mov r8, [rbp-224]
  mov qword ptr [rbp-224], 0
  mov r9, [rbp-232]
  mov qword ptr [rbp-232], 0
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Measure_x46_sameCtorField
  add rsp, 16
  jmp .L848
  .L847:
  cmp qword ptr [rbp-120], 0
  jne .L849
  .L847x:
  mov rax, 0
  jmp .L850
  .L849:
  call rt_trap_impossible
  .L850:
  .L848:
  jmp .L846
  .L845:
  mov rax, 0
  .L846:
  jmp .L844
  .L843:
  cmp qword ptr [rbp-56], 0
  jne .L851
  .L843x:
  xor rax, rax
  mov r11, [rbp-40]
  test r11, r11
  setg al
  jmp .L852
  .L851:
  call rt_trap_impossible
  .L852:
  .L844:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Measure_x46_sameCtorField
vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Measure_x46_sameCtorField:
  push rbp
  mov rbp, rsp
  sub rsp, 144
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-104], 0
  mov qword ptr [rbp-96], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  mov qword ptr [rbp-40], rcx
  mov qword ptr [rbp-48], r8
  mov qword ptr [rbp-56], r9
  mov rax, [rbp+16]
  mov qword ptr [rbp-64], rax
  .L853:
  mov rax, [rbp-16]
  cmp rax, [rbp-40]
  jne .L854
  mov rax, [rbp-24]
  cmp rax, 1
  jne .L856
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-72], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-80], rax
  cmp qword ptr [rbp-80], 1
  jne .L858
  mov rdx, [rbp-72]
  mov rax, [rdx+8]
  mov qword ptr [rbp-88], rax
  mov rdx, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov rdx, [rdx+16]
  mov rax, [rdx]
  mov qword ptr [rbp-112], rax
  cmp qword ptr [rbp-112], 0
  jne .L860
  mov rax, [rbp-88]
  cmp rax, [rbp-64]
  jne .L862
  mov rax, [rbp-40]
  mov qword ptr [rbp-120], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-128], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-136], rax
  mov rax, [rbp-64]
  add rax, 1
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-144], rax
  mov rdi, [rbp-120]
  mov rsi, [rbp-128]
  mov qword ptr [rbp-128], 0
  mov rdx, [rbp-136]
  mov qword ptr [rbp-136], 0
  mov rcx, [rbp-144]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Measure_x46_sameCtorGo
  .L862:
  mov rax, 0
  .L863:
  jmp .L861
  .L860:
  mov rax, 0
  .L861:
  jmp .L859
  .L858:
  cmp qword ptr [rbp-80], 0
  jne .L864
  .L858x:
  mov rax, 0
  jmp .L865
  .L864:
  call rt_trap_impossible
  .L865:
  .L859:
  jmp .L857
  .L856:
  mov rax, 0
  .L857:
  jmp .L855
  .L854:
  mov rax, 0
  .L855:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Measure_x46_sameCtorApp
vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Measure_x46_sameCtorApp:
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  .p2align 4
  .L866:
  mov rdi, [rbp-16]
  mov rsi, [rbp-24]
  mov rdx, [rbp-32]
  mov rcx, 0
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Measure_x46_sameCtorGo
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Measure_x46_findWrapField
vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Measure_x46_findWrapField:
  push rbx
  push r12
  push rbp
  mov rbp, rsp
  sub rsp, 240
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-192], 0
  mov qword ptr [rbp-160], 0
  mov qword ptr [rbp-136], 0
  mov qword ptr [rbp-128], 0
  mov qword ptr [rbp-104], 0
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-16], 0
  mov rbx, rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  mov r12, rcx
  .L867:
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-48], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-56], rax
  cmp qword ptr [rbp-56], 1
  jne .L868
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
  cmp qword ptr [rbp-88], 0
  jne .L870
  mov rdx, [rbp-80]
  mov rax, [rdx+8]
  mov qword ptr [rbp-96], rax
  mov rdx, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov rax, [rdx+16]
  mov rdi, [rbp-96]
  mov rsi, [rbp-32]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Measure_x46_sizeOfVarStrict
  mov qword ptr [rbp-112], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-120], rax
  cmp qword ptr [rbp-120], 1
  jne .L872
  mov rdx, [rbp-112]
  mov qword ptr [rbp-112], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-144], rax
  mov rdx, [rbp-144]
  mov rax, [rdx]
  mov qword ptr [rbp-152], rax
  mov rdx, [rbp-144]
  mov rax, [rdx+8]
  mov qword ptr [rbp-168], rax
  mov rdx, [rbp-168]
  mov rax, [rdx]
  mov qword ptr [rbp-176], rax
  mov rdx, [rbp-168]
  mov rax, [rdx+8]
  mov qword ptr [rbp-184], rax
  mov rax, [rbp-152]
  cmp rax, rbx
  jne .L874
  mov r11, rbx
  mov rax, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov qword ptr [rbp-200], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-208], rax
  mov rax, r12
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-216], rax
  mov rax, [rbp-176]
  mov qword ptr [rbp-176], 0
  mov qword ptr [rbp-224], rax
  mov rax, [rbp-184]
  mov qword ptr [rbp-184], 0
  mov qword ptr [rbp-232], rax
  mov rdi, r11
  mov rsi, [rbp-200]
  mov qword ptr [rbp-200], 0
  mov rdx, [rbp-208]
  mov qword ptr [rbp-208], 0
  mov rcx, [rbp-216]
  mov r8, [rbp-224]
  mov qword ptr [rbp-224], 0
  mov r9, [rbp-232]
  mov rsp, rbp
  pop rbp
  pop r12
  pop rbx
  jmp vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Measure_x46_wrapCheck
  .L874:
  mov rax, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov qword ptr [rbp-24], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], rax
  add r12, 1
  jmp .L867
  .L872:
  cmp qword ptr [rbp-120], 0
  jne .L876
  .L872x:
  mov rax, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov qword ptr [rbp-24], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], rax
  add r12, 1
  jmp .L867
  .L876:
  call rt_trap_impossible
  .L877:
  .L873:
  jmp .L871
  .L870:
  mov rax, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov qword ptr [rbp-24], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], rax
  add r12, 1
  jmp .L867
  .L871:
  jmp .L869
  .L868:
  cmp qword ptr [rbp-56], 0
  jne .L878
  .L868x:
  call rt_alloc16
  mov qword ptr [rbp-240], rax
  mov rdx, [rbp-240]
  mov qword ptr [rdx], 0
  mov rax, [rbp-240]
  mov qword ptr [rbp-240], 0
  jmp .L879
  .L878:
  call rt_trap_impossible
  .L879:
  .L869:
  mov rsp, rbp
  pop rbp
  pop r12
  pop rbx
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Measure_x46_wrapCheck
vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Measure_x46_wrapCheck:
  push rbp
  mov rbp, rsp
  sub rsp, 240
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-240], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  mov qword ptr [rbp-40], rcx
  mov qword ptr [rbp-48], r8
  mov qword ptr [rbp-56], r9
  .L880:
  mov rax, [rbp-48]
  test rax, rax
  jle .L881
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-64], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-72], rax
  cmp qword ptr [rbp-72], 1
  jne .L883
  mov rdx, [rbp-64]
  mov rax, [rdx+8]
  mov qword ptr [rbp-80], rax
  mov rdx, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-88], rax
  mov rax, [rbp-80]
  cmp rax, [rbp-40]
  jne .L885
  mov rdi, [rbp-88]
  mov qword ptr [rbp-88], 0
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Measure_x46_notEmpty
  test rax, rax
  je .L887
  mov rax, [rbp-40]
  add rax, 2
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-96], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-104], rax
  mov rdx, [rbp-104]
  mov qword ptr [rdx], 1
  mov rax, [rbp-96]
  mov rdx, [rbp-104]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-104]
  mov qword ptr [rbp-104], 0
  jmp .L888
  .L887:
  mov rax, [rbp-16]
  mov qword ptr [rbp-112], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-120], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-128], rax
  mov rax, [rbp-40]
  add rax, 1
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-136], rax
  mov rdi, [rbp-112]
  mov rsi, [rbp-120]
  mov qword ptr [rbp-120], 0
  mov rdx, [rbp-128]
  mov qword ptr [rbp-128], 0
  mov rcx, [rbp-136]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Measure_x46_findWrapField
  .L888:
  jmp .L886
  .L885:
  mov rax, [rbp-16]
  mov qword ptr [rbp-144], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-152], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-160], rax
  mov rax, [rbp-40]
  add rax, 1
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-168], rax
  mov rdi, [rbp-144]
  mov rsi, [rbp-152]
  mov qword ptr [rbp-152], 0
  mov rdx, [rbp-160]
  mov qword ptr [rbp-160], 0
  mov rcx, [rbp-168]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Measure_x46_findWrapField
  .L886:
  jmp .L884
  .L883:
  cmp qword ptr [rbp-72], 0
  jne .L889
  .L883x:
  mov rax, [rbp-16]
  mov qword ptr [rbp-176], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-184], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-192], rax
  mov rax, [rbp-40]
  add rax, 1
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-200], rax
  mov rdi, [rbp-176]
  mov rsi, [rbp-184]
  mov qword ptr [rbp-184], 0
  mov rdx, [rbp-192]
  mov qword ptr [rbp-192], 0
  mov rcx, [rbp-200]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Measure_x46_findWrapField
  .L889:
  call rt_trap_impossible
  .L890:
  .L884:
  jmp .L882
  .L881:
  mov rax, [rbp-16]
  mov qword ptr [rbp-208], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-216], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-224], rax
  mov rax, [rbp-40]
  add rax, 1
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-232], rax
  mov rdi, [rbp-208]
  mov rsi, [rbp-216]
  mov qword ptr [rbp-216], 0
  mov rdx, [rbp-224]
  mov qword ptr [rbp-224], 0
  mov rcx, [rbp-232]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Measure_x46_findWrapField
  .L882:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Measure_x46_posVarIn
vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Measure_x46_posVarIn:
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
  .L891:
  mov rdi, [rbp-16]
  mov rsi, [rbp-48]
  call vuna_Base_x46_Data_x46_List_x46_memName
  test rax, rax
  je .L892
  mov rax, 1
  jmp .L893
  .L892:
  mov rdi, [rbp-32]
  mov rsi, [rbp-24]
  mov rdx, [rbp-40]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Measure_x46_posHasTbl
  .L893:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Measure_x46_isSubOpName
vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Measure_x46_isSubOpName:
  push rbp
  mov rbp, rsp
  sub rsp, 80
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L894:
  mov rax, [rbp-16]
  mov qword ptr [rbp-24], rax
  lea rax, [rip + .Llit_20]
  mov qword ptr [rbp-32], rax
  mov rdi, [rbp-24]
  mov rsi, [rbp-32]
  call rt_str_eq
  test rax, rax
  je .L895
  mov rax, 1
  jmp .L896x
  .L895:
  mov rax, [rbp-16]
  mov qword ptr [rbp-40], rax
  lea rax, [rip + .Llit_21]
  mov qword ptr [rbp-48], rax
  mov rdi, [rbp-40]
  mov rsi, [rbp-48]
  call rt_str_eq
  .L896:
  test rax, rax
  je .L897
  .L896x:
  mov rax, 1
  jmp .L898x
  .L897:
  mov rax, [rbp-16]
  mov qword ptr [rbp-56], rax
  lea rax, [rip + .Llit_22]
  mov qword ptr [rbp-64], rax
  mov rdi, [rbp-56]
  mov rsi, [rbp-64]
  call rt_str_eq
  .L898:
  test rax, rax
  je .L899
  .L898x:
  mov rax, 1
  jmp .L900
  .L899:
  mov rdi, [rbp-16]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Measure_x46_opBaseName
  mov qword ptr [rbp-72], rax
  lea rax, [rip + .Llit_23]
  mov qword ptr [rbp-80], rax
  mov rdi, [rbp-72]
  mov rsi, [rbp-80]
  mov rsp, rbp
  pop rbp
  jmp rt_str_eq
  .L900:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Measure_x46_isAddOpName
vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Measure_x46_isAddOpName:
  push rbp
  mov rbp, rsp
  sub rsp, 64
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L901:
  mov rax, [rbp-16]
  mov qword ptr [rbp-24], rax
  lea rax, [rip + .Llit_24]
  mov qword ptr [rbp-32], rax
  mov rdi, [rbp-24]
  mov rsi, [rbp-32]
  call rt_str_eq
  test rax, rax
  je .L902
  mov rax, 1
  jmp .L903x
  .L902:
  mov rax, [rbp-16]
  mov qword ptr [rbp-40], rax
  lea rax, [rip + .Llit_25]
  mov qword ptr [rbp-48], rax
  mov rdi, [rbp-40]
  mov rsi, [rbp-48]
  call rt_str_eq
  .L903:
  test rax, rax
  je .L904
  .L903x:
  mov rax, 1
  jmp .L905
  .L904:
  mov rax, [rbp-16]
  mov qword ptr [rbp-56], rax
  lea rax, [rip + .Llit_26]
  mov qword ptr [rbp-64], rax
  mov rdi, [rbp-56]
  mov rsi, [rbp-64]
  mov rsp, rbp
  pop rbp
  jmp rt_str_eq
  .L905:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Measure_x46_natLitOf
vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Measure_x46_natLitOf:
  push rbp
  mov rbp, rsp
  sub rsp, 384
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-352], 0
  mov qword ptr [rbp-272], 0
  mov qword ptr [rbp-200], 0
  mov qword ptr [rbp-128], 0
  mov qword ptr [rbp-120], 0
  mov qword ptr [rbp-88], 0
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-16], rdi
  .L906:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-32], rax
  cmp qword ptr [rbp-32], 4
  jne .L907
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov qword ptr [rbp-40], rax
  mov rdx, [rbp-24]
  mov rax, [rdx+16]
  mov qword ptr [rbp-48], rax
  mov rdx, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rax, [rdx+24]
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-64], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-72], rax
  cmp qword ptr [rbp-72], 0
  jne .L909
  mov rdx, [rbp-64]
  mov rax, [rdx+8]
  mov qword ptr [rbp-80], rax
  mov rdx, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov rax, [rdx+16]
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-96], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-104], rax
  cmp qword ptr [rbp-104], 1
  jne .L911
  mov rdx, [rbp-96]
  mov rax, [rdx+8]
  mov qword ptr [rbp-112], rax
  mov rdx, [rbp-96]
  mov qword ptr [rbp-96], 0
  mov rdx, [rdx+16]
  mov rax, [rdx]
  mov qword ptr [rbp-136], rax
  cmp qword ptr [rbp-136], 0
  jne .L913
  mov rdi, [rbp-80]
  mov qword ptr [rbp-80], 0
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Measure_x46_opBaseName
  mov qword ptr [rbp-144], rax
  mov qword ptr [rbp-152], rax
  lea rax, [rip + .Llit_27]
  mov qword ptr [rbp-160], rax
  mov rdi, [rbp-152]
  mov qword ptr [rbp-152], 0
  mov rsi, [rbp-160]
  mov qword ptr [rbp-160], 0
  call rt_str_eq
  test rax, rax
  je .L915
  mov rax, 1
  jmp .L916x
  .L915:
  mov rax, [rbp-144]
  mov qword ptr [rbp-144], 0
  mov qword ptr [rbp-168], rax
  lea rax, [rip + .Llit_28]
  mov qword ptr [rbp-176], rax
  mov rdi, [rbp-168]
  mov qword ptr [rbp-168], 0
  mov rsi, [rbp-176]
  mov qword ptr [rbp-176], 0
  call rt_str_eq
  .L916:
  test rax, rax
  je .L917
  .L916x:
  mov rdi, [rbp-112]
  mov qword ptr [rbp-112], 0
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Measure_x46_natLitOf
  mov qword ptr [rbp-184], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-192], rax
  cmp qword ptr [rbp-192], 1
  jne .L919
  mov rdx, [rbp-184]
  mov qword ptr [rbp-184], 0
  mov rax, [rdx+8]
  add rax, 1
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-208], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-216], rax
  mov rdx, [rbp-216]
  mov qword ptr [rdx], 1
  mov rax, [rbp-208]
  mov rdx, [rbp-216]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-216]
  mov qword ptr [rbp-216], 0
  jmp .L920
  .L919:
  cmp qword ptr [rbp-192], 0
  jne .L921
  .L919x:
  call rt_alloc16
  mov qword ptr [rbp-224], rax
  mov rdx, [rbp-224]
  mov qword ptr [rdx], 0
  mov rax, [rbp-224]
  mov qword ptr [rbp-224], 0
  jmp .L922
  .L921:
  call rt_trap_impossible
  .L922:
  .L920:
  jmp .L918
  .L917:
  call rt_alloc16
  mov qword ptr [rbp-232], rax
  mov rdx, [rbp-232]
  mov qword ptr [rdx], 0
  mov rax, [rbp-232]
  .L918:
  jmp .L914
  .L913:
  call rt_alloc16
  mov qword ptr [rbp-240], rax
  mov rdx, [rbp-240]
  mov qword ptr [rdx], 0
  mov rax, [rbp-240]
  .L914:
  jmp .L912
  .L911:
  call rt_alloc16
  mov qword ptr [rbp-248], rax
  mov rdx, [rbp-248]
  mov qword ptr [rdx], 0
  mov rax, [rbp-248]
  .L912:
  jmp .L910
  .L909:
  call rt_alloc16
  mov qword ptr [rbp-256], rax
  mov rdx, [rbp-256]
  mov qword ptr [rdx], 0
  mov rax, [rbp-256]
  .L910:
  jmp .L908
  .L907:
  cmp qword ptr [rbp-32], 0
  jne .L923
  .L907x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov qword ptr [rbp-264], rax
  mov rdx, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rax, [rdx+16]
  mov rdi, [rbp-264]
  mov qword ptr [rbp-264], 0
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Measure_x46_opBaseName
  mov qword ptr [rbp-280], rax
  mov qword ptr [rbp-288], rax
  lea rax, [rip + .Llit_29]
  mov qword ptr [rbp-296], rax
  mov rdi, [rbp-288]
  mov qword ptr [rbp-288], 0
  mov rsi, [rbp-296]
  mov qword ptr [rbp-296], 0
  call rt_str_eq
  test rax, rax
  je .L925
  mov rax, 1
  jmp .L926x
  .L925:
  mov rax, [rbp-280]
  mov qword ptr [rbp-280], 0
  mov qword ptr [rbp-304], rax
  lea rax, [rip + .Llit_30]
  mov qword ptr [rbp-312], rax
  mov rdi, [rbp-304]
  mov qword ptr [rbp-304], 0
  mov rsi, [rbp-312]
  mov qword ptr [rbp-312], 0
  call rt_str_eq
  .L926:
  test rax, rax
  je .L927
  .L926x:
  mov rax, 0
  mov qword ptr [rbp-320], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-328], rax
  mov rdx, [rbp-328]
  mov qword ptr [rdx], 1
  mov rax, [rbp-320]
  mov rdx, [rbp-328]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-328]
  mov qword ptr [rbp-328], 0
  jmp .L928
  .L927:
  call rt_alloc16
  mov qword ptr [rbp-336], rax
  mov rdx, [rbp-336]
  mov qword ptr [rdx], 0
  mov rax, [rbp-336]
  .L928:
  jmp .L924
  .L923:
  cmp qword ptr [rbp-32], 1
  jne .L929
  .L923x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov qword ptr [rbp-344], rax
  mov rdx, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rax, [rdx+16]
  mov rax, [rbp-344]
  test rax, rax
  jl .L931
  mov rax, [rbp-344]
  mov qword ptr [rbp-360], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-368], rax
  mov rdx, [rbp-368]
  mov qword ptr [rdx], 1
  mov rax, [rbp-360]
  mov rdx, [rbp-368]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-368]
  mov qword ptr [rbp-368], 0
  jmp .L932
  .L931:
  call rt_alloc16
  mov qword ptr [rbp-376], rax
  mov rdx, [rbp-376]
  mov qword ptr [rdx], 0
  mov rax, [rbp-376]
  .L932:
  jmp .L930
  .L929:
  call rt_alloc16
  mov qword ptr [rbp-384], rax
  mov rdx, [rbp-384]
  mov qword ptr [rdx], 0
  mov rax, [rbp-384]
  .L930:
  .L924:
  .L908:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Measure_x46_arithMinusBase
vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Measure_x46_arithMinusBase:
  push rbp
  mov rbp, rsp
  sub rsp, 240
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov rax, rdx
  mov qword ptr [rbp-40], rcx
  mov qword ptr [rbp-48], r8
  mov qword ptr [rbp-56], r9
  mov rax, [rbp+16]
  mov qword ptr [rbp-64], rax
  .L933:
  mov rax, [rbp-24]
  mov qword ptr [rbp-72], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-80], rax
  cmp qword ptr [rbp-80], 0
  jne .L934
  mov rdx, [rbp-72]
  mov rax, [rdx+8]
  mov qword ptr [rbp-88], rax
  mov rdx, [rbp-72]
  mov rax, [rdx+16]
  mov rdi, [rbp-88]
  mov rsi, [rbp-40]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Measure_x46_sizeOfVarStrict
  mov qword ptr [rbp-104], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-112], rax
  cmp qword ptr [rbp-112], 1
  jne .L936
  mov rdx, [rbp-104]
  mov rax, [rdx+8]
  mov qword ptr [rbp-136], rax
  mov rdx, [rbp-136]
  mov rax, [rdx]
  mov qword ptr [rbp-144], rax
  mov rdx, [rbp-136]
  mov rax, [rdx+8]
  mov qword ptr [rbp-160], rax
  mov rdx, [rbp-160]
  mov rax, [rdx]
  mov qword ptr [rbp-168], rax
  mov rdx, [rbp-160]
  mov rax, [rdx+8]
  mov rax, [rbp-144]
  cmp rax, [rbp-16]
  jne .L938
  mov rax, [rbp-168]
  test rax, rax
  jne .L940
  mov rdi, [rbp-88]
  mov rsi, [rbp-16]
  mov rdx, [rbp-48]
  mov rcx, [rbp-56]
  mov r8, [rbp-64]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Measure_x46_posVarIn
  test rax, rax
  je .L942
  mov rax, 4
  mov qword ptr [rbp-184], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-192], rax
  mov rdx, [rbp-192]
  mov qword ptr [rdx], 1
  mov rax, [rbp-184]
  mov rdx, [rbp-192]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-192]
  jmp .L943
  .L942:
  call rt_alloc16
  mov qword ptr [rbp-200], rax
  mov rdx, [rbp-200]
  mov qword ptr [rdx], 0
  mov rax, [rbp-200]
  .L943:
  jmp .L941
  .L940:
  call rt_alloc16
  mov qword ptr [rbp-208], rax
  mov rdx, [rbp-208]
  mov qword ptr [rdx], 0
  mov rax, [rbp-208]
  .L941:
  jmp .L939
  .L938:
  call rt_alloc16
  mov qword ptr [rbp-216], rax
  mov rdx, [rbp-216]
  mov qword ptr [rdx], 0
  mov rax, [rbp-216]
  .L939:
  jmp .L937
  .L936:
  cmp qword ptr [rbp-112], 0
  jne .L944
  .L936x:
  call rt_alloc16
  mov qword ptr [rbp-224], rax
  mov rdx, [rbp-224]
  mov qword ptr [rdx], 0
  mov rax, [rbp-224]
  jmp .L945
  .L944:
  call rt_trap_impossible
  .L945:
  .L937:
  jmp .L935
  .L934:
  call rt_alloc16
  mov qword ptr [rbp-232], rax
  mov rdx, [rbp-232]
  mov qword ptr [rdx], 0
  mov rax, [rbp-232]
  .L935:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Measure_x46_arithMinus
vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Measure_x46_arithMinus:
  push rbp
  mov rbp, rsp
  sub rsp, 224
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  mov qword ptr [rbp-40], rcx
  mov qword ptr [rbp-48], r8
  mov qword ptr [rbp-56], r9
  .L946:
  mov rdi, [rbp-24]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Measure_x46_lastTwo
  mov qword ptr [rbp-72], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-80], rax
  cmp qword ptr [rbp-80], 0
  jne .L947
  call rt_alloc16
  mov qword ptr [rbp-88], rax
  mov rdx, [rbp-88]
  mov qword ptr [rdx], 0
  mov rax, [rbp-88]
  jmp .L948
  .L947:
  cmp qword ptr [rbp-80], 1
  jne .L949
  .L947x:
  mov rdx, [rbp-72]
  mov rax, [rdx+8]
  mov qword ptr [rbp-104], rax
  mov rdx, [rbp-104]
  mov rax, [rdx]
  mov qword ptr [rbp-112], rax
  mov rdx, [rbp-104]
  mov rax, [rdx+8]
  mov qword ptr [rbp-120], rax
  mov rdi, [rbp-120]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Measure_x46_natLitOf
  mov qword ptr [rbp-128], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-136], rax
  cmp qword ptr [rbp-136], 1
  jne .L951
  mov rdx, [rbp-128]
  mov rax, [rdx+8]
  mov qword ptr [rbp-144], rax
  test rax, rax
  jle .L953
  mov rax, [rbp-16]
  mov qword ptr [rbp-152], rax
  mov rax, [rbp-112]
  mov qword ptr [rbp-160], rax
  mov rax, [rbp-144]
  mov qword ptr [rbp-168], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-176], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-184], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-192], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-200], rax
  sub rsp, 8
  mov rax, [rbp-200]
  push rax
  mov rdi, [rbp-152]
  mov rsi, [rbp-160]
  mov rdx, [rbp-168]
  mov rcx, [rbp-176]
  mov r8, [rbp-184]
  mov r9, [rbp-192]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Measure_x46_arithMinusBase
  add rsp, 16
  jmp .L954
  .L953:
  call rt_alloc16
  mov qword ptr [rbp-208], rax
  mov rdx, [rbp-208]
  mov qword ptr [rdx], 0
  mov rax, [rbp-208]
  .L954:
  jmp .L952
  .L951:
  cmp qword ptr [rbp-136], 0
  jne .L955
  .L951x:
  call rt_alloc16
  mov qword ptr [rbp-216], rax
  mov rdx, [rbp-216]
  mov qword ptr [rdx], 0
  mov rax, [rbp-216]
  jmp .L956
  .L955:
  call rt_trap_impossible
  .L956:
  .L952:
  jmp .L950
  .L949:
  call rt_trap_impossible
  .L950:
  .L948:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Measure_x46_arithRel
vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Measure_x46_arithRel:
  push rbp
  mov rbp, rsp
  sub rsp, 160
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  mov qword ptr [rbp-40], rcx
  mov qword ptr [rbp-48], r8
  mov qword ptr [rbp-56], r9
  .L957:
  mov rax, [rbp-24]
  mov qword ptr [rbp-64], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-72], rax
  cmp qword ptr [rbp-72], 4
  jne .L958
  mov rdx, [rbp-64]
  mov rax, [rdx+8]
  mov qword ptr [rbp-80], rax
  mov rdx, [rbp-64]
  mov rax, [rdx+16]
  mov qword ptr [rbp-88], rax
  mov rdx, [rbp-64]
  mov rax, [rdx+24]
  mov rax, [rbp-80]
  mov qword ptr [rbp-104], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-112], rax
  cmp qword ptr [rbp-112], 0
  jne .L960
  mov rdx, [rbp-104]
  mov rax, [rdx+8]
  mov qword ptr [rbp-120], rax
  mov rdx, [rbp-104]
  mov rax, [rdx+16]
  mov rdi, [rbp-120]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Measure_x46_isSubOpName
  test rax, rax
  je .L962
  mov rdi, [rbp-16]
  mov rsi, [rbp-88]
  mov rdx, [rbp-32]
  mov rcx, [rbp-40]
  mov r8, [rbp-48]
  mov r9, [rbp-56]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Measure_x46_arithMinus
  .L962:
  call rt_alloc16
  mov qword ptr [rbp-136], rax
  mov rdx, [rbp-136]
  mov qword ptr [rdx], 0
  mov rax, [rbp-136]
  .L963:
  jmp .L961
  .L960:
  call rt_alloc16
  mov qword ptr [rbp-144], rax
  mov rdx, [rbp-144]
  mov qword ptr [rdx], 0
  mov rax, [rbp-144]
  .L961:
  jmp .L959
  .L958:
  call rt_alloc16
  mov qword ptr [rbp-152], rax
  mov rdx, [rbp-152]
  mov qword ptr [rdx], 0
  mov rax, [rbp-152]
  .L959:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Measure_x46_lastOf
vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Measure_x46_lastOf:
  push rbp
  mov rbp, rsp
  sub rsp, 96
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-96], 0
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-16], rdi
  .L964:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-32], rax
  cmp qword ptr [rbp-32], 1
  jne .L965
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov qword ptr [rbp-40], rax
  mov rdx, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-48], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-64], rax
  cmp qword ptr [rbp-64], 0
  jne .L967
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-72], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-80], rax
  mov rdx, [rbp-80]
  mov qword ptr [rdx], 1
  mov rax, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov rdx, [rbp-80]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-80]
  mov qword ptr [rbp-80], 0
  jmp .L968
  .L967:
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-16], rax
  jmp .L964
  .L968:
  jmp .L966
  .L965:
  cmp qword ptr [rbp-32], 0
  jne .L969
  .L965x:
  call rt_alloc16
  mov qword ptr [rbp-88], rax
  mov rdx, [rbp-88]
  mov qword ptr [rdx], 0
  mov rax, [rbp-88]
  mov qword ptr [rbp-88], 0
  jmp .L970
  .L969:
  call rt_trap_impossible
  .L970:
  .L966:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Measure_x46_projRel
vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Measure_x46_projRel:
  push rbp
  mov rbp, rsp
  sub rsp, 224
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  .L971:
  mov rdi, [rbp-24]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Measure_x46_lastOf
  mov qword ptr [rbp-40], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-48], rax
  cmp qword ptr [rbp-48], 1
  jne .L972
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov qword ptr [rbp-64], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-72], rax
  cmp qword ptr [rbp-72], 0
  jne .L974
  mov rdx, [rbp-64]
  mov rax, [rdx+8]
  mov qword ptr [rbp-80], rax
  mov rdx, [rbp-64]
  mov rax, [rdx+16]
  mov rdi, [rbp-80]
  mov rsi, [rbp-32]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Measure_x46_sizeOfVarStrict
  mov qword ptr [rbp-96], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-104], rax
  cmp qword ptr [rbp-104], 1
  jne .L976
  mov rdx, [rbp-96]
  mov rax, [rdx+8]
  mov qword ptr [rbp-128], rax
  mov rdx, [rbp-128]
  mov rax, [rdx]
  mov qword ptr [rbp-136], rax
  mov rdx, [rbp-128]
  mov rax, [rdx+8]
  mov qword ptr [rbp-152], rax
  mov rdx, [rbp-152]
  mov rax, [rdx]
  mov rdx, [rbp-152]
  mov rax, [rdx+8]
  mov rax, [rbp-136]
  cmp rax, [rbp-16]
  jne .L978
  mov rax, 1
  mov qword ptr [rbp-176], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-184], rax
  mov rdx, [rbp-184]
  mov qword ptr [rdx], 1
  mov rax, [rbp-176]
  mov rdx, [rbp-184]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-184]
  jmp .L979
  .L978:
  call rt_alloc16
  mov qword ptr [rbp-192], rax
  mov rdx, [rbp-192]
  mov qword ptr [rdx], 0
  mov rax, [rbp-192]
  .L979:
  jmp .L977
  .L976:
  cmp qword ptr [rbp-104], 0
  jne .L980
  .L976x:
  call rt_alloc16
  mov qword ptr [rbp-200], rax
  mov rdx, [rbp-200]
  mov qword ptr [rdx], 0
  mov rax, [rbp-200]
  jmp .L981
  .L980:
  call rt_trap_impossible
  .L981:
  .L977:
  jmp .L975
  .L974:
  call rt_alloc16
  mov qword ptr [rbp-208], rax
  mov rdx, [rbp-208]
  mov qword ptr [rdx], 0
  mov rax, [rbp-208]
  .L975:
  jmp .L973
  .L972:
  cmp qword ptr [rbp-48], 0
  jne .L982
  .L972x:
  call rt_alloc16
  mov qword ptr [rbp-216], rax
  mov rdx, [rbp-216]
  mov qword ptr [rdx], 0
  mov rax, [rbp-216]
  jmp .L983
  .L982:
  call rt_trap_impossible
  .L983:
  .L973:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Measure_x46_groupHead
vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Measure_x46_groupHead:
  push rbp
  mov rbp, rsp
  sub rsp, 96
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L984:
  mov rax, [rbp-24]
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 0
  jne .L985
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-48], rax
  mov rdx, [rbp-32]
  mov rax, [rdx+16]
  mov rdi, [rbp-48]
  mov rsi, [rbp-16]
  call vuna_Base_x46_Data_x46_List_x46_memName
  test rax, rax
  je .L987
  mov rax, [rbp-48]
  mov qword ptr [rbp-64], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-72], rax
  mov rdx, [rbp-72]
  mov qword ptr [rdx], 1
  mov rax, [rbp-64]
  mov rdx, [rbp-72]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-72]
  jmp .L988
  .L987:
  call rt_alloc16
  mov qword ptr [rbp-80], rax
  mov rdx, [rbp-80]
  mov qword ptr [rdx], 0
  mov rax, [rbp-80]
  .L988:
  jmp .L986
  .L985:
  call rt_alloc16
  mov qword ptr [rbp-88], rax
  mov rdx, [rbp-88]
  mov qword ptr [rdx], 0
  mov rax, [rbp-88]
  .L986:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Measure_x46_nthExpr
vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Measure_x46_nthExpr:
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 80
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-16], rdi
  mov rbx, rsi
  .L989:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 1
  jne .L990
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-48], rax
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-56], rax
  test rbx, rbx
  jg .L992
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-64], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-72], rax
  mov rdx, [rbp-72]
  mov qword ptr [rdx], 1
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov rdx, [rbp-72]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-72]
  mov qword ptr [rbp-72], 0
  jmp .L993
  .L992:
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-16], rax
  sub rbx, 1
  jmp .L989
  .L993:
  jmp .L991
  .L990:
  cmp qword ptr [rbp-40], 0
  jne .L994
  .L990x:
  call rt_alloc16
  mov qword ptr [rbp-80], rax
  mov rdx, [rbp-80]
  mov qword ptr [rdx], 0
  mov rax, [rbp-80]
  mov qword ptr [rbp-80], 0
  jmp .L995
  .L994:
  call rt_trap_impossible
  .L995:
  .L991:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Measure_x46_substFwd
vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Measure_x46_substFwd:
  push rbp
  mov rbp, rsp
  sub rsp, 320
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-320], 0
  mov qword ptr [rbp-264], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  .L996:
  mov rax, [rbp-32]
  mov qword ptr [rbp-40], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-48], rax
  cmp qword ptr [rbp-48], 9
  jne .L997
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov qword ptr [rbp-56], rax
  mov rdx, [rbp-40]
  mov rax, [rdx+16]
  mov qword ptr [rbp-64], rax
  mov rdx, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+24]
  mov qword ptr [rbp-72], rax
  mov rdi, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov rsi, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rdx, [rbp-56]
  mov qword ptr [rbp-56], 0
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Measure_x46_substFwd
  mov qword ptr [rbp-80], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-88], rax
  mov rax, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov qword ptr [rbp-96], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-104], rax
  mov rdx, [rbp-104]
  mov qword ptr [rdx], 9
  mov rax, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov rdx, [rbp-104]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov rdx, [rbp-104]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-96]
  mov qword ptr [rbp-96], 0
  mov rdx, [rbp-104]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-104]
  mov qword ptr [rbp-104], 0
  jmp .L998
  .L997:
  cmp qword ptr [rbp-48], 4
  jne .L999
  .L997x:
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov qword ptr [rbp-112], rax
  mov rdx, [rbp-40]
  mov rax, [rdx+16]
  mov qword ptr [rbp-120], rax
  mov rdx, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+24]
  mov qword ptr [rbp-128], rax
  mov rdi, [rbp-16]
  mov rsi, [rbp-24]
  mov rdx, [rbp-112]
  mov qword ptr [rbp-112], 0
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Measure_x46_substFwd
  mov qword ptr [rbp-136], rax
  lea rax, [rip + vuna_static_vuna_gv_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Measure_x46_substFwd_3]
  mov qword ptr [rbp-144], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-152], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-160], rax
  mov rax, [rbp-144]
  mov rax, [rax+8]
  cmp rax, 2
  jne .L1001
  mov rsi, [rbp-152]
  mov qword ptr [rbp-152], 0
  mov rdx, [rbp-160]
  mov qword ptr [rbp-160], 0
  mov rdi, [rbp-144]
  mov qword ptr [rbp-144], 0
  mov r11, [rdi]
  call r11
  jmp .L1002
  .L1001:
  mov rax, [rbp-160]
  push rax
  mov rax, [rbp-152]
  push rax
  mov rdx, rsp
  mov rsi, 2
  mov rdi, [rbp-144]
  call rt_apply
  add rsp, 16
  .L1002:
  mov qword ptr [rbp-168], rax
  mov rax, [rbp-120]
  mov qword ptr [rbp-120], 0
  mov qword ptr [rbp-176], rax
  mov rdi, [rbp-168]
  mov qword ptr [rbp-168], 0
  mov rsi, [rbp-176]
  mov qword ptr [rbp-176], 0
  call vuna_Base_x46_Data_x46_List_x46_map
  mov qword ptr [rbp-184], rax
  mov rax, [rbp-128]
  mov qword ptr [rbp-128], 0
  mov qword ptr [rbp-192], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-200], rax
  mov rdx, [rbp-200]
  mov qword ptr [rdx], 4
  mov rax, [rbp-136]
  mov qword ptr [rbp-136], 0
  mov rdx, [rbp-200]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-184]
  mov qword ptr [rbp-184], 0
  mov rdx, [rbp-200]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-192]
  mov qword ptr [rbp-192], 0
  mov rdx, [rbp-200]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-200]
  mov qword ptr [rbp-200], 0
  jmp .L1000
  .L999:
  cmp qword ptr [rbp-48], 0
  jne .L1003
  .L999x:
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov qword ptr [rbp-208], rax
  mov rdx, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-216], rax
  mov rdi, [rbp-208]
  mov rsi, [rbp-16]
  mov qword ptr [rbp-16], 0
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Measure_x46_paramPositionOf
  mov qword ptr [rbp-224], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-232], rax
  cmp qword ptr [rbp-232], 1
  jne .L1005
  mov rdx, [rbp-224]
  mov qword ptr [rbp-224], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-240], rax
  mov rdi, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rsi, [rbp-240]
  mov qword ptr [rbp-240], 0
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Measure_x46_nthExpr
  mov qword ptr [rbp-248], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-256], rax
  cmp qword ptr [rbp-256], 1
  jne .L1007
  mov rdx, [rbp-248]
  mov qword ptr [rbp-248], 0
  mov rax, [rdx+8]
  jmp .L1008
  .L1007:
  cmp qword ptr [rbp-256], 0
  jne .L1009
  .L1007x:
  mov rax, [rbp-208]
  mov qword ptr [rbp-208], 0
  mov qword ptr [rbp-272], rax
  mov rax, [rbp-216]
  mov qword ptr [rbp-216], 0
  mov qword ptr [rbp-280], rax
  call rt_alloc32
  mov qword ptr [rbp-288], rax
  mov rdx, [rbp-288]
  mov qword ptr [rdx], 0
  mov rax, [rbp-272]
  mov qword ptr [rbp-272], 0
  mov rdx, [rbp-288]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-280]
  mov qword ptr [rbp-280], 0
  mov rdx, [rbp-288]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-288]
  mov qword ptr [rbp-288], 0
  jmp .L1010
  .L1009:
  call rt_trap_impossible
  .L1010:
  .L1008:
  jmp .L1006
  .L1005:
  cmp qword ptr [rbp-232], 0
  jne .L1011
  .L1005x:
  mov rax, [rbp-208]
  mov qword ptr [rbp-208], 0
  mov qword ptr [rbp-296], rax
  mov rax, [rbp-216]
  mov qword ptr [rbp-216], 0
  mov qword ptr [rbp-304], rax
  call rt_alloc32
  mov qword ptr [rbp-312], rax
  mov rdx, [rbp-312]
  mov qword ptr [rdx], 0
  mov rax, [rbp-296]
  mov qword ptr [rbp-296], 0
  mov rdx, [rbp-312]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-304]
  mov qword ptr [rbp-304], 0
  mov rdx, [rbp-312]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-312]
  mov qword ptr [rbp-312], 0
  jmp .L1012
  .L1011:
  call rt_trap_impossible
  .L1012:
  .L1006:
  jmp .L1004
  .L1003:
  mov rax, [rbp-32]
  .L1004:
  .L1000:
  .L998:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Measure_x46_fwFieldsF
vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Measure_x46_fwFieldsF:
  push rbp
  mov rbp, rsp
  sub rsp, 192
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  .L1013:
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-40], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-48], rax
  cmp qword ptr [rbp-48], 1
  jne .L1014
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov qword ptr [rbp-56], rax
  mov rdx, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-64], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-72], rax
  mov rdx, [rbp-72]
  mov rax, [rdx]
  mov qword ptr [rbp-80], rax
  mov rdx, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-88], rax
  mov rax, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov qword ptr [rbp-96], rax
  mov rax, [rbp-16]
  sub rax, 1
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-104], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-112], rax
  mov rax, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov qword ptr [rbp-120], rax
  mov rdi, [rbp-104]
  mov rsi, [rbp-112]
  mov qword ptr [rbp-112], 0
  mov rdx, [rbp-120]
  mov qword ptr [rbp-120], 0
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Measure_x46_fwExprF
  mov qword ptr [rbp-128], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-136], rax
  mov rax, [rbp-96]
  mov qword ptr [rbp-96], 0
  mov rdx, [rbp-136]
  mov qword ptr [rdx], rax
  mov rax, [rbp-128]
  mov qword ptr [rbp-128], 0
  mov rdx, [rbp-136]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-136]
  mov qword ptr [rbp-136], 0
  mov qword ptr [rbp-144], rax
  mov rax, [rbp-16]
  sub rax, 1
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-152], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-160], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-168], rax
  mov rdi, [rbp-152]
  mov rsi, [rbp-160]
  mov qword ptr [rbp-160], 0
  mov rdx, [rbp-168]
  mov qword ptr [rbp-168], 0
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Measure_x46_fwFieldsF
  mov qword ptr [rbp-176], rax
  call rt_alloc32
  mov qword ptr [rbp-184], rax
  mov rdx, [rbp-184]
  mov qword ptr [rdx], 1
  mov rax, [rbp-144]
  mov qword ptr [rbp-144], 0
  mov rdx, [rbp-184]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-176]
  mov qword ptr [rbp-176], 0
  mov rdx, [rbp-184]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-184]
  mov qword ptr [rbp-184], 0
  jmp .L1015
  .L1014:
  cmp qword ptr [rbp-48], 0
  jne .L1016
  .L1014x:
  call rt_alloc16
  mov qword ptr [rbp-192], rax
  mov rdx, [rbp-192]
  mov qword ptr [rdx], 0
  mov rax, [rbp-192]
  mov qword ptr [rbp-192], 0
  jmp .L1017
  .L1016:
  call rt_trap_impossible
  .L1017:
  .L1015:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Measure_x46_fwBindsF
vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Measure_x46_fwBindsF:
  push rbp
  mov rbp, rsp
  sub rsp, 144
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  .L1018:
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-40], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-48], rax
  cmp qword ptr [rbp-48], 1
  jne .L1019
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov qword ptr [rbp-56], rax
  mov rdx, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-64], rax
  mov rax, [rbp-16]
  sub rax, 1
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-80], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-88], rax
  mov rdi, [rbp-72]
  mov rsi, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov rdx, [rbp-88]
  mov qword ptr [rbp-88], 0
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Measure_x46_fwBindingF
  mov qword ptr [rbp-96], rax
  mov rax, [rbp-16]
  sub rax, 1
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-104], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-112], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-120], rax
  mov rdi, [rbp-104]
  mov rsi, [rbp-112]
  mov qword ptr [rbp-112], 0
  mov rdx, [rbp-120]
  mov qword ptr [rbp-120], 0
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Measure_x46_fwBindsF
  mov qword ptr [rbp-128], rax
  call rt_alloc32
  mov qword ptr [rbp-136], rax
  mov rdx, [rbp-136]
  mov qword ptr [rdx], 1
  mov rax, [rbp-96]
  mov qword ptr [rbp-96], 0
  mov rdx, [rbp-136]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-128]
  mov qword ptr [rbp-128], 0
  mov rdx, [rbp-136]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-136]
  mov qword ptr [rbp-136], 0
  jmp .L1020
  .L1019:
  cmp qword ptr [rbp-48], 0
  jne .L1021
  .L1019x:
  call rt_alloc16
  mov qword ptr [rbp-144], rax
  mov rdx, [rbp-144]
  mov qword ptr [rdx], 0
  mov rax, [rbp-144]
  mov qword ptr [rbp-144], 0
  jmp .L1022
  .L1021:
  call rt_trap_impossible
  .L1022:
  .L1020:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Measure_x46_fwBindingF
vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Measure_x46_fwBindingF:
  push rbp
  mov rbp, rsp
  sub rsp, 336
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-336], 0
  mov qword ptr [rbp-328], 0
  mov qword ptr [rbp-320], 0
  mov qword ptr [rbp-312], 0
  mov qword ptr [rbp-256], 0
  mov qword ptr [rbp-248], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  .L1023:
  mov rax, [rbp-32]
  mov qword ptr [rbp-40], rax
  mov rdx, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-48], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-56], rax
  cmp qword ptr [rbp-56], 0
  jne .L1024
  mov rdx, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-64], rax
  mov rax, [rbp-16]
  sub rax, 1
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-80], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-88], rax
  mov rdi, [rbp-72]
  mov rsi, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov rdx, [rbp-88]
  mov qword ptr [rbp-88], 0
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Measure_x46_fwExprF
  mov qword ptr [rbp-96], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-104], rax
  mov rdx, [rbp-104]
  mov qword ptr [rdx], 0
  mov rax, [rbp-96]
  mov qword ptr [rbp-96], 0
  mov rdx, [rbp-104]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-104]
  mov qword ptr [rbp-104], 0
  jmp .L1025
  .L1024:
  cmp qword ptr [rbp-56], 1
  jne .L1026
  .L1024x:
  mov rdx, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-112], rax
  mov rax, [rbp-16]
  sub rax, 1
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-120], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-128], rax
  mov rax, [rbp-112]
  mov qword ptr [rbp-112], 0
  mov qword ptr [rbp-136], rax
  mov rdi, [rbp-120]
  mov rsi, [rbp-128]
  mov qword ptr [rbp-128], 0
  mov rdx, [rbp-136]
  mov qword ptr [rbp-136], 0
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Measure_x46_fwClausesF
  mov qword ptr [rbp-144], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-152], rax
  mov rdx, [rbp-152]
  mov qword ptr [rdx], 1
  mov rax, [rbp-144]
  mov qword ptr [rbp-144], 0
  mov rdx, [rbp-152]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-152]
  mov qword ptr [rbp-152], 0
  jmp .L1027
  .L1026:
  call rt_trap_impossible
  .L1027:
  .L1025:
  mov qword ptr [rbp-160], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-168], rax
  mov rdx, [rbp-168]
  mov qword ptr [rbp-168], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-176], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-184], rax
  cmp qword ptr [rbp-184], 1
  jne .L1028
  mov rdx, [rbp-176]
  mov qword ptr [rbp-176], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-192], rax
  mov qword ptr [rbp-200], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-208], rax
  mov rax, [rbp-16]
  sub rax, 1
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-216], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-224], rax
  mov rax, [rbp-192]
  mov qword ptr [rbp-192], 0
  mov qword ptr [rbp-232], rax
  mov rdx, [rbp-232]
  mov qword ptr [rbp-232], 0
  mov rax, [rdx]
  mov qword ptr [rbp-240], rax
  mov rdi, [rbp-216]
  mov rsi, [rbp-224]
  mov qword ptr [rbp-224], 0
  mov rdx, [rbp-240]
  mov qword ptr [rbp-240], 0
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Measure_x46_fwExprF
  mov rdx, [rbp-208]
  mov qword ptr [rdx], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-200]
  mov qword ptr [rbp-200], 0
  mov rax, [rdx+8]
  mov rdx, [rbp-208]
  mov qword ptr [rdx+8], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rax, [rbp-208]
  mov qword ptr [rbp-208], 0
  mov qword ptr [rbp-264], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-272], rax
  mov rdx, [rbp-272]
  mov qword ptr [rdx], 1
  mov rax, [rbp-264]
  mov qword ptr [rbp-264], 0
  mov rdx, [rbp-272]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-272]
  mov qword ptr [rbp-272], 0
  jmp .L1029
  .L1028:
  cmp qword ptr [rbp-184], 0
  jne .L1030
  .L1028x:
  call rt_alloc16
  mov qword ptr [rbp-280], rax
  mov rdx, [rbp-280]
  mov qword ptr [rdx], 0
  mov rax, [rbp-280]
  mov qword ptr [rbp-280], 0
  jmp .L1031
  .L1030:
  call rt_trap_impossible
  .L1031:
  .L1029:
  mov qword ptr [rbp-288], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-296], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-304], rax
  mov rdx, [rbp-296]
  mov rax, [rdx]
  mov rdx, [rbp-304]
  mov qword ptr [rdx], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rax, [rbp-160]
  mov qword ptr [rbp-160], 0
  mov rdx, [rbp-304]
  mov qword ptr [rdx+8], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rax, [rbp-288]
  mov qword ptr [rbp-288], 0
  mov rdx, [rbp-304]
  mov qword ptr [rdx+16], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-296]
  mov qword ptr [rbp-296], 0
  mov rax, [rdx+24]
  mov rdx, [rbp-304]
  mov qword ptr [rdx+24], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rax, [rbp-304]
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Measure_x46_fwAltsF
vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Measure_x46_fwAltsF:
  push rbp
  mov rbp, rsp
  sub rsp, 192
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-136], 0
  mov qword ptr [rbp-128], 0
  mov qword ptr [rbp-88], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  .L1032:
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-40], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-48], rax
  cmp qword ptr [rbp-48], 1
  jne .L1033
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov qword ptr [rbp-56], rax
  mov rdx, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-64], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-72], rax
  call rt_alloc32
  mov qword ptr [rbp-80], rax
  mov rdx, [rbp-72]
  mov rax, [rdx]
  mov rdx, [rbp-80]
  mov qword ptr [rdx], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rax, [rbp-16]
  sub rax, 1
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-96], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-104], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-112], rax
  mov rdx, [rbp-112]
  mov qword ptr [rbp-112], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-120], rax
  mov rdi, [rbp-96]
  mov rsi, [rbp-104]
  mov qword ptr [rbp-104], 0
  mov rdx, [rbp-120]
  mov qword ptr [rbp-120], 0
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Measure_x46_fwExprF
  mov rdx, [rbp-80]
  mov qword ptr [rdx+8], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov rax, [rdx+16]
  mov rdx, [rbp-80]
  mov qword ptr [rdx+16], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rax, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov qword ptr [rbp-144], rax
  mov rax, [rbp-16]
  sub rax, 1
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-152], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-160], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-168], rax
  mov rdi, [rbp-152]
  mov rsi, [rbp-160]
  mov qword ptr [rbp-160], 0
  mov rdx, [rbp-168]
  mov qword ptr [rbp-168], 0
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Measure_x46_fwAltsF
  mov qword ptr [rbp-176], rax
  call rt_alloc32
  mov qword ptr [rbp-184], rax
  mov rdx, [rbp-184]
  mov qword ptr [rdx], 1
  mov rax, [rbp-144]
  mov qword ptr [rbp-144], 0
  mov rdx, [rbp-184]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-176]
  mov qword ptr [rbp-176], 0
  mov rdx, [rbp-184]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-184]
  mov qword ptr [rbp-184], 0
  jmp .L1034
  .L1033:
  cmp qword ptr [rbp-48], 0
  jne .L1035
  .L1033x:
  call rt_alloc16
  mov qword ptr [rbp-192], rax
  mov rdx, [rbp-192]
  mov qword ptr [rdx], 0
  mov rax, [rbp-192]
  mov qword ptr [rbp-192], 0
  jmp .L1036
  .L1035:
  call rt_trap_impossible
  .L1036:
  .L1034:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Measure_x46_fwClausesF
vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Measure_x46_fwClausesF:
  push rbp
  mov rbp, rsp
  sub rsp, 208
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-208], 0
  mov qword ptr [rbp-144], 0
  mov qword ptr [rbp-136], 0
  mov qword ptr [rbp-128], 0
  mov qword ptr [rbp-88], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  .L1037:
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-40], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-48], rax
  cmp qword ptr [rbp-48], 1
  jne .L1038
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov qword ptr [rbp-56], rax
  mov rdx, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-64], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-72], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-80], rax
  mov rdx, [rbp-72]
  mov rax, [rdx]
  mov rdx, [rbp-80]
  mov qword ptr [rdx], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rax, [rbp-16]
  sub rax, 1
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-96], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-104], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-112], rax
  mov rdx, [rbp-112]
  mov qword ptr [rbp-112], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-120], rax
  mov rdi, [rbp-96]
  mov rsi, [rbp-104]
  mov qword ptr [rbp-104], 0
  mov rdx, [rbp-120]
  mov qword ptr [rbp-120], 0
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Measure_x46_fwExprF
  mov rdx, [rbp-80]
  mov qword ptr [rdx+8], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-72]
  mov rax, [rdx+16]
  mov rdx, [rbp-80]
  mov qword ptr [rdx+16], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov rax, [rdx+24]
  mov rdx, [rbp-80]
  mov qword ptr [rdx+24], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rax, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov qword ptr [rbp-152], rax
  mov rax, [rbp-16]
  sub rax, 1
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-160], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-168], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-176], rax
  mov rdi, [rbp-160]
  mov rsi, [rbp-168]
  mov qword ptr [rbp-168], 0
  mov rdx, [rbp-176]
  mov qword ptr [rbp-176], 0
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Measure_x46_fwClausesF
  mov qword ptr [rbp-184], rax
  call rt_alloc32
  mov qword ptr [rbp-192], rax
  mov rdx, [rbp-192]
  mov qword ptr [rdx], 1
  mov rax, [rbp-152]
  mov qword ptr [rbp-152], 0
  mov rdx, [rbp-192]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-184]
  mov qword ptr [rbp-184], 0
  mov rdx, [rbp-192]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-192]
  mov qword ptr [rbp-192], 0
  jmp .L1039
  .L1038:
  cmp qword ptr [rbp-48], 0
  jne .L1040
  .L1038x:
  call rt_alloc16
  mov qword ptr [rbp-200], rax
  mov rdx, [rbp-200]
  mov qword ptr [rdx], 0
  mov rax, [rbp-200]
  mov qword ptr [rbp-200], 0
  jmp .L1041
  .L1040:
  call rt_trap_impossible
  .L1041:
  .L1039:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Measure_x46_fwStmtsF
vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Measure_x46_fwStmtsF:
  push rbp
  mov rbp, rsp
  sub rsp, 448
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-448], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  .L1042:
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-40], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-48], rax
  cmp qword ptr [rbp-48], 1
  jne .L1043
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov qword ptr [rbp-56], rax
  mov rdx, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-64], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-72], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-80], rax
  cmp qword ptr [rbp-80], 0
  jne .L1045
  mov rdx, [rbp-72]
  mov rax, [rdx+8]
  mov qword ptr [rbp-88], rax
  mov rdx, [rbp-72]
  mov rax, [rdx+16]
  mov qword ptr [rbp-96], rax
  mov rdx, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov rax, [rdx+24]
  mov qword ptr [rbp-104], rax
  mov rax, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov qword ptr [rbp-112], rax
  mov rax, [rbp-16]
  sub rax, 1
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-120], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-128], rax
  mov rax, [rbp-96]
  mov qword ptr [rbp-96], 0
  mov qword ptr [rbp-136], rax
  mov rdi, [rbp-120]
  mov rsi, [rbp-128]
  mov qword ptr [rbp-128], 0
  mov rdx, [rbp-136]
  mov qword ptr [rbp-136], 0
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Measure_x46_fwExprF
  mov qword ptr [rbp-144], rax
  mov rax, [rbp-104]
  mov qword ptr [rbp-104], 0
  mov qword ptr [rbp-152], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-160], rax
  mov rdx, [rbp-160]
  mov qword ptr [rdx], 0
  mov rax, [rbp-112]
  mov qword ptr [rbp-112], 0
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
  mov rax, [rbp-160]
  mov qword ptr [rbp-160], 0
  mov qword ptr [rbp-168], rax
  mov rax, [rbp-16]
  sub rax, 1
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-176], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-184], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-192], rax
  mov rdi, [rbp-176]
  mov rsi, [rbp-184]
  mov qword ptr [rbp-184], 0
  mov rdx, [rbp-192]
  mov qword ptr [rbp-192], 0
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Measure_x46_fwStmtsF
  mov qword ptr [rbp-200], rax
  call rt_alloc32
  mov qword ptr [rbp-208], rax
  mov rdx, [rbp-208]
  mov qword ptr [rdx], 1
  mov rax, [rbp-168]
  mov qword ptr [rbp-168], 0
  mov rdx, [rbp-208]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-200]
  mov qword ptr [rbp-200], 0
  mov rdx, [rbp-208]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-208]
  mov qword ptr [rbp-208], 0
  jmp .L1046
  .L1045:
  cmp qword ptr [rbp-80], 1
  jne .L1047
  .L1045x:
  mov rdx, [rbp-72]
  mov rax, [rdx+8]
  mov qword ptr [rbp-216], rax
  mov rdx, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-224], rax
  mov rax, [rbp-16]
  sub rax, 1
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-232], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-240], rax
  mov rax, [rbp-216]
  mov qword ptr [rbp-216], 0
  mov qword ptr [rbp-248], rax
  mov rdi, [rbp-232]
  mov rsi, [rbp-240]
  mov qword ptr [rbp-240], 0
  mov rdx, [rbp-248]
  mov qword ptr [rbp-248], 0
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Measure_x46_fwExprF
  mov qword ptr [rbp-256], rax
  mov rax, [rbp-224]
  mov qword ptr [rbp-224], 0
  mov qword ptr [rbp-264], rax
  call rt_alloc32
  mov qword ptr [rbp-272], rax
  mov rdx, [rbp-272]
  mov qword ptr [rdx], 1
  mov rax, [rbp-256]
  mov qword ptr [rbp-256], 0
  mov rdx, [rbp-272]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-264]
  mov qword ptr [rbp-264], 0
  mov rdx, [rbp-272]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-272]
  mov qword ptr [rbp-272], 0
  mov qword ptr [rbp-280], rax
  mov rax, [rbp-16]
  sub rax, 1
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-288], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-296], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-304], rax
  mov rdi, [rbp-288]
  mov rsi, [rbp-296]
  mov qword ptr [rbp-296], 0
  mov rdx, [rbp-304]
  mov qword ptr [rbp-304], 0
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Measure_x46_fwStmtsF
  mov qword ptr [rbp-312], rax
  call rt_alloc32
  mov qword ptr [rbp-320], rax
  mov rdx, [rbp-320]
  mov qword ptr [rdx], 1
  mov rax, [rbp-280]
  mov qword ptr [rbp-280], 0
  mov rdx, [rbp-320]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-312]
  mov qword ptr [rbp-312], 0
  mov rdx, [rbp-320]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-320]
  mov qword ptr [rbp-320], 0
  jmp .L1048
  .L1047:
  cmp qword ptr [rbp-80], 2
  jne .L1049
  .L1047x:
  mov rdx, [rbp-72]
  mov rax, [rdx+8]
  mov qword ptr [rbp-328], rax
  mov rdx, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-336], rax
  mov rax, [rbp-16]
  sub rax, 1
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-344], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-352], rax
  mov rax, [rbp-328]
  mov qword ptr [rbp-328], 0
  mov qword ptr [rbp-360], rax
  mov rdi, [rbp-344]
  mov rsi, [rbp-352]
  mov qword ptr [rbp-352], 0
  mov rdx, [rbp-360]
  mov qword ptr [rbp-360], 0
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Measure_x46_fwBindsF
  mov qword ptr [rbp-368], rax
  mov rax, [rbp-336]
  mov qword ptr [rbp-336], 0
  mov qword ptr [rbp-376], rax
  call rt_alloc32
  mov qword ptr [rbp-384], rax
  mov rdx, [rbp-384]
  mov qword ptr [rdx], 2
  mov rax, [rbp-368]
  mov qword ptr [rbp-368], 0
  mov rdx, [rbp-384]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-376]
  mov qword ptr [rbp-376], 0
  mov rdx, [rbp-384]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-384]
  mov qword ptr [rbp-384], 0
  mov qword ptr [rbp-392], rax
  mov rax, [rbp-16]
  sub rax, 1
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-400], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-408], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-416], rax
  mov rdi, [rbp-400]
  mov rsi, [rbp-408]
  mov qword ptr [rbp-408], 0
  mov rdx, [rbp-416]
  mov qword ptr [rbp-416], 0
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Measure_x46_fwStmtsF
  mov qword ptr [rbp-424], rax
  call rt_alloc32
  mov qword ptr [rbp-432], rax
  mov rdx, [rbp-432]
  mov qword ptr [rdx], 1
  mov rax, [rbp-392]
  mov qword ptr [rbp-392], 0
  mov rdx, [rbp-432]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-424]
  mov qword ptr [rbp-424], 0
  mov rdx, [rbp-432]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-432]
  mov qword ptr [rbp-432], 0
  jmp .L1050
  .L1049:
  call rt_trap_impossible
  .L1050:
  .L1048:
  .L1046:
  jmp .L1044
  .L1043:
  cmp qword ptr [rbp-48], 0
  jne .L1051
  .L1043x:
  call rt_alloc16
  mov qword ptr [rbp-440], rax
  mov rdx, [rbp-440]
  mov qword ptr [rdx], 0
  mov rax, [rbp-440]
  mov qword ptr [rbp-440], 0
  jmp .L1052
  .L1051:
  call rt_trap_impossible
  .L1052:
  .L1044:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Measure_x46_fwPartsF
vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Measure_x46_fwPartsF:
  push rbp
  mov rbp, rsp
  sub rsp, 256
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-88], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  .L1053:
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-40], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-48], rax
  cmp qword ptr [rbp-48], 1
  jne .L1054
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov qword ptr [rbp-56], rax
  mov rdx, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-64], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-72], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-80], rax
  cmp qword ptr [rbp-80], 0
  jne .L1056
  mov rdx, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-96], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-104], rax
  mov rdx, [rbp-104]
  mov qword ptr [rdx], 0
  mov rax, [rbp-96]
  mov qword ptr [rbp-96], 0
  mov rdx, [rbp-104]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-104]
  mov qword ptr [rbp-104], 0
  mov qword ptr [rbp-112], rax
  mov rax, [rbp-16]
  sub rax, 1
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-120], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-128], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-136], rax
  mov rdi, [rbp-120]
  mov rsi, [rbp-128]
  mov qword ptr [rbp-128], 0
  mov rdx, [rbp-136]
  mov qword ptr [rbp-136], 0
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Measure_x46_fwPartsF
  mov qword ptr [rbp-144], rax
  call rt_alloc32
  mov qword ptr [rbp-152], rax
  mov rdx, [rbp-152]
  mov qword ptr [rdx], 1
  mov rax, [rbp-112]
  mov qword ptr [rbp-112], 0
  mov rdx, [rbp-152]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-144]
  mov qword ptr [rbp-144], 0
  mov rdx, [rbp-152]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-152]
  mov qword ptr [rbp-152], 0
  jmp .L1057
  .L1056:
  cmp qword ptr [rbp-80], 1
  jne .L1058
  .L1056x:
  mov rdx, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-160], rax
  mov rax, [rbp-16]
  sub rax, 1
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-168], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-176], rax
  mov rax, [rbp-160]
  mov qword ptr [rbp-160], 0
  mov qword ptr [rbp-184], rax
  mov rdi, [rbp-168]
  mov rsi, [rbp-176]
  mov qword ptr [rbp-176], 0
  mov rdx, [rbp-184]
  mov qword ptr [rbp-184], 0
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Measure_x46_fwExprF
  mov qword ptr [rbp-192], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-200], rax
  mov rdx, [rbp-200]
  mov qword ptr [rdx], 1
  mov rax, [rbp-192]
  mov qword ptr [rbp-192], 0
  mov rdx, [rbp-200]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-200]
  mov qword ptr [rbp-200], 0
  mov qword ptr [rbp-208], rax
  mov rax, [rbp-16]
  sub rax, 1
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-216], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-224], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-232], rax
  mov rdi, [rbp-216]
  mov rsi, [rbp-224]
  mov qword ptr [rbp-224], 0
  mov rdx, [rbp-232]
  mov qword ptr [rbp-232], 0
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Measure_x46_fwPartsF
  mov qword ptr [rbp-240], rax
  call rt_alloc32
  mov qword ptr [rbp-248], rax
  mov rdx, [rbp-248]
  mov qword ptr [rdx], 1
  mov rax, [rbp-208]
  mov qword ptr [rbp-208], 0
  mov rdx, [rbp-248]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-240]
  mov qword ptr [rbp-240], 0
  mov rdx, [rbp-248]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-248]
  mov qword ptr [rbp-248], 0
  jmp .L1059
  .L1058:
  call rt_trap_impossible
  .L1059:
  .L1057:
  jmp .L1055
  .L1054:
  cmp qword ptr [rbp-48], 0
  jne .L1060
  .L1054x:
  call rt_alloc16
  mov qword ptr [rbp-256], rax
  mov rdx, [rbp-256]
  mov qword ptr [rdx], 0
  mov rax, [rbp-256]
  mov qword ptr [rbp-256], 0
  jmp .L1061
  .L1060:
  call rt_trap_impossible
  .L1061:
  .L1055:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Measure_x46_fwArgsF
vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Measure_x46_fwArgsF:
  push rbp
  mov rbp, rsp
  sub rsp, 144
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  .L1062:
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-40], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-48], rax
  cmp qword ptr [rbp-48], 1
  jne .L1063
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov qword ptr [rbp-56], rax
  mov rdx, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-64], rax
  mov rax, [rbp-16]
  sub rax, 1
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-80], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-88], rax
  mov rdi, [rbp-72]
  mov rsi, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov rdx, [rbp-88]
  mov qword ptr [rbp-88], 0
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Measure_x46_fwExprF
  mov qword ptr [rbp-96], rax
  mov rax, [rbp-16]
  sub rax, 1
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-104], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-112], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-120], rax
  mov rdi, [rbp-104]
  mov rsi, [rbp-112]
  mov qword ptr [rbp-112], 0
  mov rdx, [rbp-120]
  mov qword ptr [rbp-120], 0
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Measure_x46_fwArgsF
  mov qword ptr [rbp-128], rax
  call rt_alloc32
  mov qword ptr [rbp-136], rax
  mov rdx, [rbp-136]
  mov qword ptr [rdx], 1
  mov rax, [rbp-96]
  mov qword ptr [rbp-96], 0
  mov rdx, [rbp-136]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-128]
  mov qword ptr [rbp-128], 0
  mov rdx, [rbp-136]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-136]
  mov qword ptr [rbp-136], 0
  jmp .L1064
  .L1063:
  cmp qword ptr [rbp-48], 0
  jne .L1065
  .L1063x:
  call rt_alloc16
  mov qword ptr [rbp-144], rax
  mov rdx, [rbp-144]
  mov qword ptr [rdx], 0
  mov rax, [rbp-144]
  mov qword ptr [rbp-144], 0
  jmp .L1066
  .L1065:
  call rt_trap_impossible
  .L1066:
  .L1064:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Measure_x46_fwdReduce
vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Measure_x46_fwdReduce:
  push rbp
  mov rbp, rsp
  sub rsp, 1184
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-1184], 0
  mov qword ptr [rbp-1144], 0
  mov qword ptr [rbp-1136], 0
  mov qword ptr [rbp-1096], 0
  mov qword ptr [rbp-1088], 0
  mov qword ptr [rbp-1048], 0
  mov qword ptr [rbp-1040], 0
  mov qword ptr [rbp-1000], 0
  mov qword ptr [rbp-992], 0
  mov qword ptr [rbp-984], 0
  mov qword ptr [rbp-944], 0
  mov qword ptr [rbp-936], 0
  mov qword ptr [rbp-928], 0
  mov qword ptr [rbp-888], 0
  mov qword ptr [rbp-880], 0
  mov qword ptr [rbp-872], 0
  mov qword ptr [rbp-832], 0
  mov qword ptr [rbp-824], 0
  mov qword ptr [rbp-816], 0
  mov qword ptr [rbp-808], 0
  mov qword ptr [rbp-768], 0
  mov qword ptr [rbp-760], 0
  mov qword ptr [rbp-752], 0
  mov qword ptr [rbp-712], 0
  mov qword ptr [rbp-704], 0
  mov qword ptr [rbp-696], 0
  mov qword ptr [rbp-688], 0
  mov qword ptr [rbp-648], 0
  mov qword ptr [rbp-640], 0
  mov qword ptr [rbp-632], 0
  mov qword ptr [rbp-624], 0
  mov qword ptr [rbp-616], 0
  mov qword ptr [rbp-608], 0
  mov qword ptr [rbp-568], 0
  mov qword ptr [rbp-560], 0
  mov qword ptr [rbp-552], 0
  mov qword ptr [rbp-512], 0
  mov qword ptr [rbp-504], 0
  mov qword ptr [rbp-464], 0
  mov qword ptr [rbp-456], 0
  mov qword ptr [rbp-304], 0
  mov qword ptr [rbp-272], 0
  mov qword ptr [rbp-256], 0
  mov qword ptr [rbp-248], 0
  mov qword ptr [rbp-240], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  mov qword ptr [rbp-40], rcx
  mov qword ptr [rbp-48], r8
  .L1067:
  mov rax, [rbp-16]
  test rax, rax
  jg .L1068
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-56], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-64], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-72], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-80], rax
  mov rdx, [rbp-80]
  mov qword ptr [rdx], 4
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
  mov rax, [rbp-80]
  mov qword ptr [rbp-80], 0
  jmp .L1069
  .L1068:
  mov rax, [rbp-32]
  mov qword ptr [rbp-88], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-96], rax
  cmp qword ptr [rbp-96], 0
  jne .L1070
  mov rdx, [rbp-88]
  mov rax, [rdx+8]
  mov qword ptr [rbp-104], rax
  mov rdx, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-112], rax
  mov rdi, [rbp-104]
  mov rsi, [rbp-24]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Measure_x46_lookupForwarder
  mov qword ptr [rbp-120], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-128], rax
  cmp qword ptr [rbp-128], 1
  jne .L1072
  mov rdx, [rbp-120]
  mov qword ptr [rbp-120], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-136], rax
  mov rax, [rbp-16]
  sub rax, 1
  mov qword ptr [rbp-144], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-152], rax
  mov rax, [rbp-136]
  mov qword ptr [rbp-136], 0
  mov qword ptr [rbp-160], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-168], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-176], rax
  mov rdi, [rbp-144]
  mov rsi, [rbp-152]
  mov qword ptr [rbp-152], 0
  mov rdx, [rbp-160]
  mov qword ptr [rbp-160], 0
  mov rcx, [rbp-168]
  mov qword ptr [rbp-168], 0
  mov r8, [rbp-176]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Measure_x46_fwdReduceTaken
  .L1072:
  cmp qword ptr [rbp-128], 0
  jne .L1074
  .L1072x:
  mov rax, [rbp-104]
  mov qword ptr [rbp-104], 0
  mov qword ptr [rbp-184], rax
  mov rax, [rbp-112]
  mov qword ptr [rbp-112], 0
  mov qword ptr [rbp-192], rax
  call rt_alloc32
  mov qword ptr [rbp-200], rax
  mov rdx, [rbp-200]
  mov qword ptr [rdx], 0
  mov rax, [rbp-184]
  mov qword ptr [rbp-184], 0
  mov rdx, [rbp-200]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-192]
  mov qword ptr [rbp-192], 0
  mov rdx, [rbp-200]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-200]
  mov qword ptr [rbp-200], 0
  mov qword ptr [rbp-208], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-216], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-224], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-232], rax
  mov rdx, [rbp-232]
  mov qword ptr [rdx], 4
  mov rax, [rbp-208]
  mov qword ptr [rbp-208], 0
  mov rdx, [rbp-232]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-216]
  mov qword ptr [rbp-216], 0
  mov rdx, [rbp-232]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-224]
  mov qword ptr [rbp-224], 0
  mov rdx, [rbp-232]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-232]
  mov qword ptr [rbp-232], 0
  jmp .L1075
  .L1074:
  call rt_trap_impossible
  .L1075:
  .L1073:
  jmp .L1071
  .L1070:
  cmp qword ptr [rbp-96], 4
  jne .L1076
  .L1070x:
  mov rdx, [rbp-88]
  mov rax, [rdx+8]
  mov rdx, [rbp-88]
  mov rax, [rdx+16]
  mov rdx, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov rax, [rdx+24]
  mov rdi, [rbp-32]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Measure_x46_spineOf
  mov qword ptr [rbp-264], rax
  mov rdi, [rbp-264]
  call vuna_Base_x46_Data_x46_Pair_x46_firstOf
  mov qword ptr [rbp-280], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-288], rax
  cmp qword ptr [rbp-288], 0
  jne .L1078
  mov rdx, [rbp-280]
  mov rax, [rdx+8]
  mov qword ptr [rbp-296], rax
  mov rdx, [rbp-280]
  mov qword ptr [rbp-280], 0
  mov rax, [rdx+16]
  mov rdi, [rbp-296]
  mov qword ptr [rbp-296], 0
  mov rsi, [rbp-24]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Measure_x46_lookupForwarder
  mov qword ptr [rbp-312], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-320], rax
  cmp qword ptr [rbp-320], 1
  jne .L1080
  mov rdx, [rbp-312]
  mov qword ptr [rbp-312], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-328], rax
  mov rax, [rbp-16]
  sub rax, 1
  mov qword ptr [rbp-336], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-344], rax
  mov rax, [rbp-328]
  mov qword ptr [rbp-328], 0
  mov qword ptr [rbp-352], rax
  mov rdi, [rbp-264]
  mov qword ptr [rbp-264], 0
  call vuna_Base_x46_Data_x46_Pair_x46_secondOf
  mov qword ptr [rbp-360], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-368], rax
  mov rdi, [rbp-360]
  mov qword ptr [rbp-360], 0
  mov rsi, [rbp-368]
  mov qword ptr [rbp-368], 0
  call vuna_Base_x46_Data_x46_List_x46_append
  mov qword ptr [rbp-376], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-384], rax
  mov rdi, [rbp-336]
  mov rsi, [rbp-344]
  mov qword ptr [rbp-344], 0
  mov rdx, [rbp-352]
  mov qword ptr [rbp-352], 0
  mov rcx, [rbp-376]
  mov qword ptr [rbp-376], 0
  mov r8, [rbp-384]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Measure_x46_fwdReduceTaken
  .L1080:
  cmp qword ptr [rbp-320], 0
  jne .L1082
  .L1080x:
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-392], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-400], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-408], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-416], rax
  mov rdx, [rbp-416]
  mov qword ptr [rdx], 4
  mov rax, [rbp-392]
  mov qword ptr [rbp-392], 0
  mov rdx, [rbp-416]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-400]
  mov qword ptr [rbp-400], 0
  mov rdx, [rbp-416]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-408]
  mov qword ptr [rbp-408], 0
  mov rdx, [rbp-416]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-416]
  mov qword ptr [rbp-416], 0
  jmp .L1083
  .L1082:
  call rt_trap_impossible
  .L1083:
  .L1081:
  jmp .L1079
  .L1078:
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-424], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-432], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-440], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-448], rax
  mov rdx, [rbp-448]
  mov qword ptr [rdx], 4
  mov rax, [rbp-424]
  mov qword ptr [rbp-424], 0
  mov rdx, [rbp-448]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-432]
  mov qword ptr [rbp-432], 0
  mov rdx, [rbp-448]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-440]
  mov qword ptr [rbp-440], 0
  mov rdx, [rbp-448]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-448]
  .L1079:
  jmp .L1077
  .L1076:
  cmp qword ptr [rbp-96], 1
  jne .L1084
  .L1076x:
  mov rdx, [rbp-88]
  mov rax, [rdx+8]
  mov rdx, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov rax, [rdx+16]
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-472], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-480], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-488], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-496], rax
  mov rdx, [rbp-496]
  mov qword ptr [rdx], 4
  mov rax, [rbp-472]
  mov qword ptr [rbp-472], 0
  mov rdx, [rbp-496]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-480]
  mov qword ptr [rbp-480], 0
  mov rdx, [rbp-496]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-488]
  mov qword ptr [rbp-488], 0
  mov rdx, [rbp-496]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-496]
  mov qword ptr [rbp-496], 0
  jmp .L1085
  .L1084:
  cmp qword ptr [rbp-96], 2
  jne .L1086
  .L1084x:
  mov rdx, [rbp-88]
  mov rax, [rdx+8]
  mov rdx, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov rax, [rdx+16]
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-520], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-528], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-536], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-544], rax
  mov rdx, [rbp-544]
  mov qword ptr [rdx], 4
  mov rax, [rbp-520]
  mov qword ptr [rbp-520], 0
  mov rdx, [rbp-544]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-528]
  mov qword ptr [rbp-528], 0
  mov rdx, [rbp-544]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-536]
  mov qword ptr [rbp-536], 0
  mov rdx, [rbp-544]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-544]
  mov qword ptr [rbp-544], 0
  jmp .L1087
  .L1086:
  cmp qword ptr [rbp-96], 3
  jne .L1088
  .L1086x:
  mov rdx, [rbp-88]
  mov rax, [rdx+8]
  mov rdx, [rbp-88]
  mov rax, [rdx+16]
  mov rdx, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov rax, [rdx+24]
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-576], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-584], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-592], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-600], rax
  mov rdx, [rbp-600]
  mov qword ptr [rdx], 4
  mov rax, [rbp-576]
  mov qword ptr [rbp-576], 0
  mov rdx, [rbp-600]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-584]
  mov qword ptr [rbp-584], 0
  mov rdx, [rbp-600]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-592]
  mov qword ptr [rbp-592], 0
  mov rdx, [rbp-600]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-600]
  mov qword ptr [rbp-600], 0
  jmp .L1089
  .L1088:
  cmp qword ptr [rbp-96], 5
  jne .L1090
  .L1088x:
  mov rdx, [rbp-88]
  mov rax, [rdx+8]
  mov rdx, [rbp-88]
  mov rax, [rdx+16]
  mov rdx, [rbp-88]
  mov rax, [rdx+24]
  mov rdx, [rbp-88]
  mov rax, [rdx+32]
  mov rdx, [rbp-88]
  mov rax, [rdx+40]
  mov rdx, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov rax, [rdx+48]
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-656], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-664], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-672], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-680], rax
  mov rdx, [rbp-680]
  mov qword ptr [rdx], 4
  mov rax, [rbp-656]
  mov qword ptr [rbp-656], 0
  mov rdx, [rbp-680]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-664]
  mov qword ptr [rbp-664], 0
  mov rdx, [rbp-680]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-672]
  mov qword ptr [rbp-672], 0
  mov rdx, [rbp-680]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-680]
  mov qword ptr [rbp-680], 0
  jmp .L1091
  .L1090:
  cmp qword ptr [rbp-96], 6
  jne .L1092
  .L1090x:
  mov rdx, [rbp-88]
  mov rax, [rdx+8]
  mov rdx, [rbp-88]
  mov rax, [rdx+16]
  mov rdx, [rbp-88]
  mov rax, [rdx+24]
  mov rdx, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov rax, [rdx+32]
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-720], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-728], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-736], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-744], rax
  mov rdx, [rbp-744]
  mov qword ptr [rdx], 4
  mov rax, [rbp-720]
  mov qword ptr [rbp-720], 0
  mov rdx, [rbp-744]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-728]
  mov qword ptr [rbp-728], 0
  mov rdx, [rbp-744]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-736]
  mov qword ptr [rbp-736], 0
  mov rdx, [rbp-744]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-744]
  mov qword ptr [rbp-744], 0
  jmp .L1093
  .L1092:
  cmp qword ptr [rbp-96], 7
  jne .L1094
  .L1092x:
  mov rdx, [rbp-88]
  mov rax, [rdx+8]
  mov rdx, [rbp-88]
  mov rax, [rdx+16]
  mov rdx, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov rax, [rdx+24]
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-776], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-784], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-792], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-800], rax
  mov rdx, [rbp-800]
  mov qword ptr [rdx], 4
  mov rax, [rbp-776]
  mov qword ptr [rbp-776], 0
  mov rdx, [rbp-800]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-784]
  mov qword ptr [rbp-784], 0
  mov rdx, [rbp-800]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-792]
  mov qword ptr [rbp-792], 0
  mov rdx, [rbp-800]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-800]
  mov qword ptr [rbp-800], 0
  jmp .L1095
  .L1094:
  cmp qword ptr [rbp-96], 8
  jne .L1096
  .L1094x:
  mov rdx, [rbp-88]
  mov rax, [rdx+8]
  mov rdx, [rbp-88]
  mov rax, [rdx+16]
  mov rdx, [rbp-88]
  mov rax, [rdx+24]
  mov rdx, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov rax, [rdx+32]
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-840], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-848], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-856], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-864], rax
  mov rdx, [rbp-864]
  mov qword ptr [rdx], 4
  mov rax, [rbp-840]
  mov qword ptr [rbp-840], 0
  mov rdx, [rbp-864]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-848]
  mov qword ptr [rbp-848], 0
  mov rdx, [rbp-864]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-856]
  mov qword ptr [rbp-856], 0
  mov rdx, [rbp-864]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-864]
  mov qword ptr [rbp-864], 0
  jmp .L1097
  .L1096:
  cmp qword ptr [rbp-96], 9
  jne .L1098
  .L1096x:
  mov rdx, [rbp-88]
  mov rax, [rdx+8]
  mov rdx, [rbp-88]
  mov rax, [rdx+16]
  mov rdx, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov rax, [rdx+24]
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-896], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-904], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-912], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-920], rax
  mov rdx, [rbp-920]
  mov qword ptr [rdx], 4
  mov rax, [rbp-896]
  mov qword ptr [rbp-896], 0
  mov rdx, [rbp-920]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-904]
  mov qword ptr [rbp-904], 0
  mov rdx, [rbp-920]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-912]
  mov qword ptr [rbp-912], 0
  mov rdx, [rbp-920]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-920]
  mov qword ptr [rbp-920], 0
  jmp .L1099
  .L1098:
  cmp qword ptr [rbp-96], 10
  jne .L1100
  .L1098x:
  mov rdx, [rbp-88]
  mov rax, [rdx+8]
  mov rdx, [rbp-88]
  mov rax, [rdx+16]
  mov rdx, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov rax, [rdx+24]
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-952], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-960], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-968], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-976], rax
  mov rdx, [rbp-976]
  mov qword ptr [rdx], 4
  mov rax, [rbp-952]
  mov qword ptr [rbp-952], 0
  mov rdx, [rbp-976]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-960]
  mov qword ptr [rbp-960], 0
  mov rdx, [rbp-976]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-968]
  mov qword ptr [rbp-968], 0
  mov rdx, [rbp-976]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-976]
  mov qword ptr [rbp-976], 0
  jmp .L1101
  .L1100:
  cmp qword ptr [rbp-96], 11
  jne .L1102
  .L1100x:
  mov rdx, [rbp-88]
  mov rax, [rdx+8]
  mov rdx, [rbp-88]
  mov rax, [rdx+16]
  mov rdx, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov rax, [rdx+24]
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-1008], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-1016], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-1024], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-1032], rax
  mov rdx, [rbp-1032]
  mov qword ptr [rdx], 4
  mov rax, [rbp-1008]
  mov qword ptr [rbp-1008], 0
  mov rdx, [rbp-1032]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1016]
  mov qword ptr [rbp-1016], 0
  mov rdx, [rbp-1032]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-1024]
  mov qword ptr [rbp-1024], 0
  mov rdx, [rbp-1032]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-1032]
  mov qword ptr [rbp-1032], 0
  jmp .L1103
  .L1102:
  cmp qword ptr [rbp-96], 12
  jne .L1104
  .L1102x:
  mov rdx, [rbp-88]
  mov rax, [rdx+8]
  mov rdx, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov rax, [rdx+16]
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-1056], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-1064], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-1072], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-1080], rax
  mov rdx, [rbp-1080]
  mov qword ptr [rdx], 4
  mov rax, [rbp-1056]
  mov qword ptr [rbp-1056], 0
  mov rdx, [rbp-1080]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1064]
  mov qword ptr [rbp-1064], 0
  mov rdx, [rbp-1080]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-1072]
  mov qword ptr [rbp-1072], 0
  mov rdx, [rbp-1080]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-1080]
  mov qword ptr [rbp-1080], 0
  jmp .L1105
  .L1104:
  cmp qword ptr [rbp-96], 13
  jne .L1106
  .L1104x:
  mov rdx, [rbp-88]
  mov rax, [rdx+8]
  mov rdx, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov rax, [rdx+16]
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-1104], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-1112], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-1120], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-1128], rax
  mov rdx, [rbp-1128]
  mov qword ptr [rdx], 4
  mov rax, [rbp-1104]
  mov qword ptr [rbp-1104], 0
  mov rdx, [rbp-1128]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1112]
  mov qword ptr [rbp-1112], 0
  mov rdx, [rbp-1128]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-1120]
  mov qword ptr [rbp-1120], 0
  mov rdx, [rbp-1128]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-1128]
  mov qword ptr [rbp-1128], 0
  jmp .L1107
  .L1106:
  cmp qword ptr [rbp-96], 14
  jne .L1108
  .L1106x:
  mov rdx, [rbp-88]
  mov rax, [rdx+8]
  mov rdx, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov rax, [rdx+16]
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-1152], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-1160], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-1168], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-1176], rax
  mov rdx, [rbp-1176]
  mov qword ptr [rdx], 4
  mov rax, [rbp-1152]
  mov qword ptr [rbp-1152], 0
  mov rdx, [rbp-1176]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1160]
  mov qword ptr [rbp-1160], 0
  mov rdx, [rbp-1176]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-1168]
  mov qword ptr [rbp-1168], 0
  mov rdx, [rbp-1176]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-1176]
  mov qword ptr [rbp-1176], 0
  jmp .L1109
  .L1108:
  call rt_trap_impossible
  .L1109:
  .L1107:
  .L1105:
  .L1103:
  .L1101:
  .L1099:
  .L1097:
  .L1095:
  .L1093:
  .L1091:
  .L1089:
  .L1087:
  .L1085:
  .L1077:
  .L1071:
  .L1069:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_gv_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Measure_x46_substFwd
vuna_gv_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Measure_x46_substFwd:
  mov rdi, rsi
  mov rsi, rdx
  mov rdx, rcx
  jmp vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Measure_x46_substFwd
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Measure_x46_fwdReduceTaken
vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Measure_x46_fwdReduceTaken:
  push rbp
  mov rbp, rsp
  sub rsp, 560
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-560], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  mov qword ptr [rbp-40], rcx
  mov qword ptr [rbp-48], r8
  .L1110:
  mov rdi, [rbp-40]
  call vuna_Base_x46_Data_x46_List_x46_length
  mov qword ptr [rbp-56], rax
  mov rdi, [rbp-56]
  mov qword ptr [rbp-56], 0
  call rt_nat_to_int
  mov qword ptr [rbp-64], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-72], rax
  mov rdx, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-80], rax
  mov rdi, [rbp-64]
  mov rsi, [rbp-80]
  mov qword ptr [rbp-80], 0
  call rt_ge_int
  test rax, rax
  je .L1111
  mov rax, [rbp-32]
  mov qword ptr [rbp-88], rax
  mov rdx, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-96], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-104], rax
  mov rdi, [rbp-96]
  mov qword ptr [rbp-96], 0
  mov rsi, [rbp-104]
  mov qword ptr [rbp-104], 0
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Measure_x46_takeArgs
  mov qword ptr [rbp-112], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-120], rax
  mov rdx, [rbp-120]
  mov qword ptr [rbp-120], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-128], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-136], rax
  mov rdi, [rbp-128]
  mov qword ptr [rbp-128], 0
  mov rsi, [rbp-136]
  mov qword ptr [rbp-136], 0
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Measure_x46_dropArgs
  mov qword ptr [rbp-144], rax
  mov rax, [rbp-16]
  sub rax, 1
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-152], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-160], rax
  lea rax, [rip + vuna_static_vuna_gv_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Measure_x46_substFwd_3]
  mov qword ptr [rbp-168], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-176], rax
  mov rdx, [rbp-176]
  mov qword ptr [rbp-176], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-184], rax
  mov rax, [rbp-112]
  mov qword ptr [rbp-192], rax
  mov rax, [rbp-168]
  mov rax, [rax+8]
  cmp rax, 2
  jne .L1113
  mov rsi, [rbp-184]
  mov qword ptr [rbp-184], 0
  mov rdx, [rbp-192]
  mov qword ptr [rbp-192], 0
  mov rdi, [rbp-168]
  mov qword ptr [rbp-168], 0
  mov r11, [rdi]
  call r11
  jmp .L1114
  .L1113:
  mov rax, [rbp-192]
  push rax
  mov rax, [rbp-184]
  push rax
  mov rdx, rsp
  mov rsi, 2
  mov rdi, [rbp-168]
  call rt_apply
  add rsp, 16
  .L1114:
  mov qword ptr [rbp-200], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-208], rax
  mov rdx, [rbp-208]
  mov qword ptr [rbp-208], 0
  mov rax, [rdx+40]
  mov qword ptr [rbp-216], rax
  mov rdi, [rbp-200]
  mov qword ptr [rbp-200], 0
  mov rsi, [rbp-216]
  mov qword ptr [rbp-216], 0
  call vuna_Base_x46_Data_x46_List_x46_map
  mov qword ptr [rbp-224], rax
  mov rdi, [rbp-152]
  mov rsi, [rbp-160]
  mov qword ptr [rbp-160], 0
  mov rdx, [rbp-224]
  mov qword ptr [rbp-224], 0
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Measure_x46_fwArgsF
  mov qword ptr [rbp-232], rax
  mov rdi, [rbp-232]
  mov qword ptr [rbp-232], 0
  mov rsi, [rbp-144]
  mov qword ptr [rbp-144], 0
  call vuna_Base_x46_Data_x46_List_x46_append
  mov qword ptr [rbp-240], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-248], rax
  mov rdx, [rbp-248]
  mov qword ptr [rbp-248], 0
  mov rax, [rdx+24]
  mov qword ptr [rbp-256], rax
  mov rax, 0
  mov qword ptr [rbp-264], rax
  mov rdi, [rbp-256]
  mov qword ptr [rbp-256], 0
  mov rsi, [rbp-264]
  call rt_ge_int
  test rax, rax
  je .L1115
  mov rax, [rbp-112]
  mov qword ptr [rbp-112], 0
  mov qword ptr [rbp-272], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-280], rax
  mov rdx, [rbp-280]
  mov qword ptr [rbp-280], 0
  mov rax, [rdx+24]
  mov qword ptr [rbp-288], rax
  mov rdi, [rbp-272]
  mov qword ptr [rbp-272], 0
  mov rsi, [rbp-288]
  mov qword ptr [rbp-288], 0
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Measure_x46_nthExpr
  mov qword ptr [rbp-296], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-304], rax
  cmp qword ptr [rbp-304], 1
  jne .L1117
  mov rdx, [rbp-296]
  mov qword ptr [rbp-296], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-312], rax
  mov rax, [rbp-16]
  sub rax, 1
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-320], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-328], rax
  mov rax, [rbp-312]
  mov qword ptr [rbp-312], 0
  mov qword ptr [rbp-336], rax
  mov rax, [rbp-240]
  mov qword ptr [rbp-240], 0
  mov qword ptr [rbp-344], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-352], rax
  mov rdi, [rbp-320]
  mov rsi, [rbp-328]
  mov qword ptr [rbp-328], 0
  mov rdx, [rbp-336]
  mov qword ptr [rbp-336], 0
  mov rcx, [rbp-344]
  mov qword ptr [rbp-344], 0
  mov r8, [rbp-352]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Measure_x46_fwdReduce
  .L1117:
  cmp qword ptr [rbp-304], 0
  jne .L1119
  .L1117x:
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-360], rax
  mov rdx, [rbp-360]
  mov qword ptr [rbp-360], 0
  mov rax, [rdx]
  mov qword ptr [rbp-368], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-376], rax
  call rt_alloc32
  mov qword ptr [rbp-384], rax
  mov rdx, [rbp-384]
  mov qword ptr [rdx], 0
  mov rax, [rbp-368]
  mov qword ptr [rbp-368], 0
  mov rdx, [rbp-384]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-376]
  mov qword ptr [rbp-376], 0
  mov rdx, [rbp-384]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-384]
  mov qword ptr [rbp-384], 0
  mov qword ptr [rbp-392], rax
  mov rax, [rbp-240]
  mov qword ptr [rbp-240], 0
  mov qword ptr [rbp-400], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-408], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-416], rax
  mov rdx, [rbp-416]
  mov qword ptr [rdx], 4
  mov rax, [rbp-392]
  mov qword ptr [rbp-392], 0
  mov rdx, [rbp-416]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-400]
  mov qword ptr [rbp-400], 0
  mov rdx, [rbp-416]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-408]
  mov qword ptr [rbp-408], 0
  mov rdx, [rbp-416]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-416]
  mov qword ptr [rbp-416], 0
  jmp .L1120
  .L1119:
  call rt_trap_impossible
  .L1120:
  .L1118:
  jmp .L1116
  .L1115:
  mov rax, [rbp-16]
  sub rax, 1
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-424], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-432], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-440], rax
  mov rdx, [rbp-440]
  mov qword ptr [rbp-440], 0
  mov rax, [rdx+32]
  mov qword ptr [rbp-448], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-456], rax
  call rt_alloc32
  mov qword ptr [rbp-464], rax
  mov rdx, [rbp-464]
  mov qword ptr [rdx], 0
  mov rax, [rbp-448]
  mov qword ptr [rbp-448], 0
  mov rdx, [rbp-464]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-456]
  mov qword ptr [rbp-456], 0
  mov rdx, [rbp-464]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-464]
  mov qword ptr [rbp-464], 0
  mov qword ptr [rbp-472], rax
  mov rax, [rbp-240]
  mov qword ptr [rbp-240], 0
  mov qword ptr [rbp-480], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-488], rax
  mov rdi, [rbp-424]
  mov rsi, [rbp-432]
  mov qword ptr [rbp-432], 0
  mov rdx, [rbp-472]
  mov qword ptr [rbp-472], 0
  mov rcx, [rbp-480]
  mov qword ptr [rbp-480], 0
  mov r8, [rbp-488]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Measure_x46_fwdReduce
  .L1116:
  jmp .L1112
  .L1111:
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-496], rax
  mov rdx, [rbp-496]
  mov qword ptr [rbp-496], 0
  mov rax, [rdx]
  mov qword ptr [rbp-504], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-512], rax
  call rt_alloc32
  mov qword ptr [rbp-520], rax
  mov rdx, [rbp-520]
  mov qword ptr [rdx], 0
  mov rax, [rbp-504]
  mov qword ptr [rbp-504], 0
  mov rdx, [rbp-520]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-512]
  mov qword ptr [rbp-512], 0
  mov rdx, [rbp-520]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-520]
  mov qword ptr [rbp-520], 0
  mov qword ptr [rbp-528], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-536], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-544], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-552], rax
  mov rdx, [rbp-552]
  mov qword ptr [rdx], 4
  mov rax, [rbp-528]
  mov qword ptr [rbp-528], 0
  mov rdx, [rbp-552]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-536]
  mov qword ptr [rbp-536], 0
  mov rdx, [rbp-552]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-544]
  mov qword ptr [rbp-544], 0
  mov rdx, [rbp-552]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-552]
  .L1112:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Measure_x46_fwExprF
vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Measure_x46_fwExprF:
  push rbp
  mov rbp, rsp
  sub rsp, 2672
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-2672], 0
  mov qword ptr [rbp-2664], 0
  mov qword ptr [rbp-2656], 0
  mov qword ptr [rbp-2648], 0
  mov qword ptr [rbp-2640], 0
  mov qword ptr [rbp-2632], 0
  mov qword ptr [rbp-2624], 0
  mov qword ptr [rbp-2616], 0
  mov qword ptr [rbp-2608], 0
  mov qword ptr [rbp-1552], 0
  mov qword ptr [rbp-1544], 0
  mov qword ptr [rbp-1480], 0
  mov qword ptr [rbp-1472], 0
  mov qword ptr [rbp-1408], 0
  mov qword ptr [rbp-1400], 0
  mov qword ptr [rbp-1336], 0
  mov qword ptr [rbp-1328], 0
  mov qword ptr [rbp-1320], 0
  mov qword ptr [rbp-1256], 0
  mov qword ptr [rbp-1248], 0
  mov qword ptr [rbp-1240], 0
  mov qword ptr [rbp-1176], 0
  mov qword ptr [rbp-1168], 0
  mov qword ptr [rbp-1160], 0
  mov qword ptr [rbp-1096], 0
  mov qword ptr [rbp-1088], 0
  mov qword ptr [rbp-1080], 0
  mov qword ptr [rbp-1072], 0
  mov qword ptr [rbp-1008], 0
  mov qword ptr [rbp-1000], 0
  mov qword ptr [rbp-992], 0
  mov qword ptr [rbp-928], 0
  mov qword ptr [rbp-920], 0
  mov qword ptr [rbp-912], 0
  mov qword ptr [rbp-904], 0
  mov qword ptr [rbp-840], 0
  mov qword ptr [rbp-832], 0
  mov qword ptr [rbp-824], 0
  mov qword ptr [rbp-816], 0
  mov qword ptr [rbp-808], 0
  mov qword ptr [rbp-800], 0
  mov qword ptr [rbp-736], 0
  mov qword ptr [rbp-728], 0
  mov qword ptr [rbp-720], 0
  mov qword ptr [rbp-656], 0
  mov qword ptr [rbp-648], 0
  mov qword ptr [rbp-584], 0
  mov qword ptr [rbp-576], 0
  mov qword ptr [rbp-368], 0
  mov qword ptr [rbp-304], 0
  mov qword ptr [rbp-296], 0
  mov qword ptr [rbp-288], 0
  mov qword ptr [rbp-160], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  .L1121:
  mov rax, [rbp-16]
  test rax, rax
  jg .L1122
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  jmp .L1123
  .L1122:
  mov rax, [rbp-32]
  mov qword ptr [rbp-40], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-48], rax
  cmp qword ptr [rbp-48], 4
  jne .L1124
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov qword ptr [rbp-56], rax
  mov rdx, [rbp-40]
  mov rax, [rdx+16]
  mov qword ptr [rbp-64], rax
  mov rdx, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+24]
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-16]
  sub rax, 1
  mov qword ptr [rbp-80], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-88], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-96], rax
  mov rdi, [rbp-80]
  mov rsi, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov rdx, [rbp-96]
  mov qword ptr [rbp-96], 0
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Measure_x46_fwArgsF
  mov qword ptr [rbp-104], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-112], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-120], rax
  cmp qword ptr [rbp-120], 0
  jne .L1126
  mov rdx, [rbp-112]
  mov rax, [rdx+8]
  mov qword ptr [rbp-128], rax
  mov rdx, [rbp-112]
  mov qword ptr [rbp-112], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-136], rax
  mov rdi, [rbp-128]
  mov rsi, [rbp-24]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Measure_x46_lookupForwarder
  mov qword ptr [rbp-144], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-152], rax
  cmp qword ptr [rbp-152], 1
  jne .L1128
  mov rdx, [rbp-144]
  mov qword ptr [rbp-144], 0
  mov rax, [rdx+8]
  mov rax, [rbp-16]
  sub rax, 1
  mov qword ptr [rbp-168], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-176], rax
  mov rax, [rbp-128]
  mov qword ptr [rbp-128], 0
  mov qword ptr [rbp-184], rax
  mov rax, [rbp-136]
  mov qword ptr [rbp-136], 0
  mov qword ptr [rbp-192], rax
  call rt_alloc32
  mov qword ptr [rbp-200], rax
  mov rdx, [rbp-200]
  mov qword ptr [rdx], 0
  mov rax, [rbp-184]
  mov qword ptr [rbp-184], 0
  mov rdx, [rbp-200]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-192]
  mov qword ptr [rbp-192], 0
  mov rdx, [rbp-200]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-200]
  mov qword ptr [rbp-200], 0
  mov qword ptr [rbp-208], rax
  mov rax, [rbp-104]
  mov qword ptr [rbp-104], 0
  mov qword ptr [rbp-216], rax
  mov rax, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov qword ptr [rbp-224], rax
  mov rdi, [rbp-168]
  mov rsi, [rbp-176]
  mov qword ptr [rbp-176], 0
  mov rdx, [rbp-208]
  mov qword ptr [rbp-208], 0
  mov rcx, [rbp-216]
  mov qword ptr [rbp-216], 0
  mov r8, [rbp-224]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Measure_x46_fwdReduce
  .L1128:
  cmp qword ptr [rbp-152], 0
  jne .L1130
  .L1128x:
  mov rax, [rbp-128]
  mov qword ptr [rbp-128], 0
  mov qword ptr [rbp-232], rax
  mov rax, [rbp-136]
  mov qword ptr [rbp-136], 0
  mov qword ptr [rbp-240], rax
  call rt_alloc32
  mov qword ptr [rbp-248], rax
  mov rdx, [rbp-248]
  mov qword ptr [rdx], 0
  mov rax, [rbp-232]
  mov qword ptr [rbp-232], 0
  mov rdx, [rbp-248]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-240]
  mov qword ptr [rbp-240], 0
  mov rdx, [rbp-248]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-248]
  mov qword ptr [rbp-248], 0
  mov qword ptr [rbp-256], rax
  mov rax, [rbp-104]
  mov qword ptr [rbp-104], 0
  mov qword ptr [rbp-264], rax
  mov rax, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov qword ptr [rbp-272], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-280], rax
  mov rdx, [rbp-280]
  mov qword ptr [rdx], 4
  mov rax, [rbp-256]
  mov qword ptr [rbp-256], 0
  mov rdx, [rbp-280]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-264]
  mov qword ptr [rbp-264], 0
  mov rdx, [rbp-280]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-272]
  mov qword ptr [rbp-272], 0
  mov rdx, [rbp-280]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-280]
  mov qword ptr [rbp-280], 0
  jmp .L1131
  .L1130:
  call rt_trap_impossible
  .L1131:
  .L1129:
  jmp .L1127
  .L1126:
  cmp qword ptr [rbp-120], 4
  jne .L1132
  .L1126x:
  mov rdx, [rbp-112]
  mov rax, [rdx+8]
  mov rdx, [rbp-112]
  mov rax, [rdx+16]
  mov rdx, [rbp-112]
  mov qword ptr [rbp-112], 0
  mov rax, [rdx+24]
  mov rdi, [rbp-32]
  mov qword ptr [rbp-32], 0
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Measure_x46_spineOf
  mov qword ptr [rbp-312], rax
  mov rdi, [rbp-312]
  call vuna_Base_x46_Data_x46_Pair_x46_firstOf
  mov qword ptr [rbp-320], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-328], rax
  cmp qword ptr [rbp-328], 0
  jne .L1134
  mov rdx, [rbp-320]
  mov rax, [rdx+8]
  mov qword ptr [rbp-336], rax
  mov rdx, [rbp-320]
  mov qword ptr [rbp-320], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-344], rax
  mov rdi, [rbp-336]
  mov rsi, [rbp-24]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Measure_x46_lookupForwarder
  mov qword ptr [rbp-352], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-360], rax
  cmp qword ptr [rbp-360], 1
  jne .L1136
  mov rdx, [rbp-352]
  mov qword ptr [rbp-352], 0
  mov rax, [rdx+8]
  mov rax, [rbp-16]
  sub rax, 1
  mov qword ptr [rbp-376], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-384], rax
  mov rax, [rbp-336]
  mov qword ptr [rbp-336], 0
  mov qword ptr [rbp-392], rax
  mov rax, [rbp-344]
  mov qword ptr [rbp-344], 0
  mov qword ptr [rbp-400], rax
  call rt_alloc32
  mov qword ptr [rbp-408], rax
  mov rdx, [rbp-408]
  mov qword ptr [rdx], 0
  mov rax, [rbp-392]
  mov qword ptr [rbp-392], 0
  mov rdx, [rbp-408]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-400]
  mov qword ptr [rbp-400], 0
  mov rdx, [rbp-408]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-408]
  mov qword ptr [rbp-408], 0
  mov qword ptr [rbp-416], rax
  mov rax, [rbp-16]
  sub rax, 1
  mov qword ptr [rbp-424], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-432], rax
  mov rdi, [rbp-312]
  mov qword ptr [rbp-312], 0
  call vuna_Base_x46_Data_x46_Pair_x46_secondOf
  mov qword ptr [rbp-440], rax
  mov rdi, [rbp-424]
  mov rsi, [rbp-432]
  mov qword ptr [rbp-432], 0
  mov rdx, [rbp-440]
  mov qword ptr [rbp-440], 0
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Measure_x46_fwArgsF
  mov qword ptr [rbp-448], rax
  mov rax, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov qword ptr [rbp-456], rax
  mov rdi, [rbp-376]
  mov rsi, [rbp-384]
  mov qword ptr [rbp-384], 0
  mov rdx, [rbp-416]
  mov qword ptr [rbp-416], 0
  mov rcx, [rbp-448]
  mov qword ptr [rbp-448], 0
  mov r8, [rbp-456]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Measure_x46_fwdReduce
  .L1136:
  cmp qword ptr [rbp-360], 0
  jne .L1138
  .L1136x:
  mov rax, [rbp-16]
  sub rax, 1
  mov qword ptr [rbp-464], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-472], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-480], rax
  mov rdi, [rbp-464]
  mov rsi, [rbp-472]
  mov qword ptr [rbp-472], 0
  mov rdx, [rbp-480]
  mov qword ptr [rbp-480], 0
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Measure_x46_fwExprF
  mov qword ptr [rbp-488], rax
  mov rax, [rbp-104]
  mov qword ptr [rbp-104], 0
  mov qword ptr [rbp-496], rax
  mov rax, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov qword ptr [rbp-504], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-512], rax
  mov rdx, [rbp-512]
  mov qword ptr [rdx], 4
  mov rax, [rbp-488]
  mov qword ptr [rbp-488], 0
  mov rdx, [rbp-512]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-496]
  mov qword ptr [rbp-496], 0
  mov rdx, [rbp-512]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-504]
  mov qword ptr [rbp-504], 0
  mov rdx, [rbp-512]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-512]
  mov qword ptr [rbp-512], 0
  jmp .L1139
  .L1138:
  call rt_trap_impossible
  .L1139:
  .L1137:
  jmp .L1135
  .L1134:
  mov rax, [rbp-16]
  sub rax, 1
  mov qword ptr [rbp-520], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-528], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-536], rax
  mov rdi, [rbp-520]
  mov rsi, [rbp-528]
  mov qword ptr [rbp-528], 0
  mov rdx, [rbp-536]
  mov qword ptr [rbp-536], 0
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Measure_x46_fwExprF
  mov qword ptr [rbp-544], rax
  mov rax, [rbp-104]
  mov qword ptr [rbp-104], 0
  mov qword ptr [rbp-552], rax
  mov rax, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov qword ptr [rbp-560], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-568], rax
  mov rdx, [rbp-568]
  mov qword ptr [rdx], 4
  mov rax, [rbp-544]
  mov qword ptr [rbp-544], 0
  mov rdx, [rbp-568]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-552]
  mov qword ptr [rbp-552], 0
  mov rdx, [rbp-568]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-560]
  mov qword ptr [rbp-560], 0
  mov rdx, [rbp-568]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-568]
  .L1135:
  jmp .L1133
  .L1132:
  cmp qword ptr [rbp-120], 1
  jne .L1140
  .L1132x:
  mov rdx, [rbp-112]
  mov rax, [rdx+8]
  mov rdx, [rbp-112]
  mov qword ptr [rbp-112], 0
  mov rax, [rdx+16]
  mov rax, [rbp-16]
  sub rax, 1
  mov qword ptr [rbp-592], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-600], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-608], rax
  mov rdi, [rbp-592]
  mov rsi, [rbp-600]
  mov qword ptr [rbp-600], 0
  mov rdx, [rbp-608]
  mov qword ptr [rbp-608], 0
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Measure_x46_fwExprF
  mov qword ptr [rbp-616], rax
  mov rax, [rbp-104]
  mov qword ptr [rbp-104], 0
  mov qword ptr [rbp-624], rax
  mov rax, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov qword ptr [rbp-632], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-640], rax
  mov rdx, [rbp-640]
  mov qword ptr [rdx], 4
  mov rax, [rbp-616]
  mov qword ptr [rbp-616], 0
  mov rdx, [rbp-640]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-624]
  mov qword ptr [rbp-624], 0
  mov rdx, [rbp-640]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-632]
  mov qword ptr [rbp-632], 0
  mov rdx, [rbp-640]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-640]
  mov qword ptr [rbp-640], 0
  jmp .L1141
  .L1140:
  cmp qword ptr [rbp-120], 2
  jne .L1142
  .L1140x:
  mov rdx, [rbp-112]
  mov rax, [rdx+8]
  mov rdx, [rbp-112]
  mov qword ptr [rbp-112], 0
  mov rax, [rdx+16]
  mov rax, [rbp-16]
  sub rax, 1
  mov qword ptr [rbp-664], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-672], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-680], rax
  mov rdi, [rbp-664]
  mov rsi, [rbp-672]
  mov qword ptr [rbp-672], 0
  mov rdx, [rbp-680]
  mov qword ptr [rbp-680], 0
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Measure_x46_fwExprF
  mov qword ptr [rbp-688], rax
  mov rax, [rbp-104]
  mov qword ptr [rbp-104], 0
  mov qword ptr [rbp-696], rax
  mov rax, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov qword ptr [rbp-704], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-712], rax
  mov rdx, [rbp-712]
  mov qword ptr [rdx], 4
  mov rax, [rbp-688]
  mov qword ptr [rbp-688], 0
  mov rdx, [rbp-712]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-696]
  mov qword ptr [rbp-696], 0
  mov rdx, [rbp-712]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-704]
  mov qword ptr [rbp-704], 0
  mov rdx, [rbp-712]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-712]
  mov qword ptr [rbp-712], 0
  jmp .L1143
  .L1142:
  cmp qword ptr [rbp-120], 3
  jne .L1144
  .L1142x:
  mov rdx, [rbp-112]
  mov rax, [rdx+8]
  mov rdx, [rbp-112]
  mov rax, [rdx+16]
  mov rdx, [rbp-112]
  mov qword ptr [rbp-112], 0
  mov rax, [rdx+24]
  mov rax, [rbp-16]
  sub rax, 1
  mov qword ptr [rbp-744], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-752], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-760], rax
  mov rdi, [rbp-744]
  mov rsi, [rbp-752]
  mov qword ptr [rbp-752], 0
  mov rdx, [rbp-760]
  mov qword ptr [rbp-760], 0
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Measure_x46_fwExprF
  mov qword ptr [rbp-768], rax
  mov rax, [rbp-104]
  mov qword ptr [rbp-104], 0
  mov qword ptr [rbp-776], rax
  mov rax, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov qword ptr [rbp-784], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-792], rax
  mov rdx, [rbp-792]
  mov qword ptr [rdx], 4
  mov rax, [rbp-768]
  mov qword ptr [rbp-768], 0
  mov rdx, [rbp-792]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-776]
  mov qword ptr [rbp-776], 0
  mov rdx, [rbp-792]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-784]
  mov qword ptr [rbp-784], 0
  mov rdx, [rbp-792]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-792]
  mov qword ptr [rbp-792], 0
  jmp .L1145
  .L1144:
  cmp qword ptr [rbp-120], 5
  jne .L1146
  .L1144x:
  mov rdx, [rbp-112]
  mov rax, [rdx+8]
  mov rdx, [rbp-112]
  mov rax, [rdx+16]
  mov rdx, [rbp-112]
  mov rax, [rdx+24]
  mov rdx, [rbp-112]
  mov rax, [rdx+32]
  mov rdx, [rbp-112]
  mov rax, [rdx+40]
  mov rdx, [rbp-112]
  mov qword ptr [rbp-112], 0
  mov rax, [rdx+48]
  mov rax, [rbp-16]
  sub rax, 1
  mov qword ptr [rbp-848], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-856], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-864], rax
  mov rdi, [rbp-848]
  mov rsi, [rbp-856]
  mov qword ptr [rbp-856], 0
  mov rdx, [rbp-864]
  mov qword ptr [rbp-864], 0
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Measure_x46_fwExprF
  mov qword ptr [rbp-872], rax
  mov rax, [rbp-104]
  mov qword ptr [rbp-104], 0
  mov qword ptr [rbp-880], rax
  mov rax, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov qword ptr [rbp-888], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-896], rax
  mov rdx, [rbp-896]
  mov qword ptr [rdx], 4
  mov rax, [rbp-872]
  mov qword ptr [rbp-872], 0
  mov rdx, [rbp-896]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-880]
  mov qword ptr [rbp-880], 0
  mov rdx, [rbp-896]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-888]
  mov qword ptr [rbp-888], 0
  mov rdx, [rbp-896]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-896]
  mov qword ptr [rbp-896], 0
  jmp .L1147
  .L1146:
  cmp qword ptr [rbp-120], 6
  jne .L1148
  .L1146x:
  mov rdx, [rbp-112]
  mov rax, [rdx+8]
  mov rdx, [rbp-112]
  mov rax, [rdx+16]
  mov rdx, [rbp-112]
  mov rax, [rdx+24]
  mov rdx, [rbp-112]
  mov qword ptr [rbp-112], 0
  mov rax, [rdx+32]
  mov rax, [rbp-16]
  sub rax, 1
  mov qword ptr [rbp-936], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-944], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-952], rax
  mov rdi, [rbp-936]
  mov rsi, [rbp-944]
  mov qword ptr [rbp-944], 0
  mov rdx, [rbp-952]
  mov qword ptr [rbp-952], 0
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Measure_x46_fwExprF
  mov qword ptr [rbp-960], rax
  mov rax, [rbp-104]
  mov qword ptr [rbp-104], 0
  mov qword ptr [rbp-968], rax
  mov rax, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov qword ptr [rbp-976], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-984], rax
  mov rdx, [rbp-984]
  mov qword ptr [rdx], 4
  mov rax, [rbp-960]
  mov qword ptr [rbp-960], 0
  mov rdx, [rbp-984]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-968]
  mov qword ptr [rbp-968], 0
  mov rdx, [rbp-984]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-976]
  mov qword ptr [rbp-976], 0
  mov rdx, [rbp-984]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-984]
  mov qword ptr [rbp-984], 0
  jmp .L1149
  .L1148:
  cmp qword ptr [rbp-120], 7
  jne .L1150
  .L1148x:
  mov rdx, [rbp-112]
  mov rax, [rdx+8]
  mov rdx, [rbp-112]
  mov rax, [rdx+16]
  mov rdx, [rbp-112]
  mov qword ptr [rbp-112], 0
  mov rax, [rdx+24]
  mov rax, [rbp-16]
  sub rax, 1
  mov qword ptr [rbp-1016], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-1024], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-1032], rax
  mov rdi, [rbp-1016]
  mov rsi, [rbp-1024]
  mov qword ptr [rbp-1024], 0
  mov rdx, [rbp-1032]
  mov qword ptr [rbp-1032], 0
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Measure_x46_fwExprF
  mov qword ptr [rbp-1040], rax
  mov rax, [rbp-104]
  mov qword ptr [rbp-104], 0
  mov qword ptr [rbp-1048], rax
  mov rax, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov qword ptr [rbp-1056], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-1064], rax
  mov rdx, [rbp-1064]
  mov qword ptr [rdx], 4
  mov rax, [rbp-1040]
  mov qword ptr [rbp-1040], 0
  mov rdx, [rbp-1064]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1048]
  mov qword ptr [rbp-1048], 0
  mov rdx, [rbp-1064]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-1056]
  mov qword ptr [rbp-1056], 0
  mov rdx, [rbp-1064]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-1064]
  mov qword ptr [rbp-1064], 0
  jmp .L1151
  .L1150:
  cmp qword ptr [rbp-120], 8
  jne .L1152
  .L1150x:
  mov rdx, [rbp-112]
  mov rax, [rdx+8]
  mov rdx, [rbp-112]
  mov rax, [rdx+16]
  mov rdx, [rbp-112]
  mov rax, [rdx+24]
  mov rdx, [rbp-112]
  mov qword ptr [rbp-112], 0
  mov rax, [rdx+32]
  mov rax, [rbp-16]
  sub rax, 1
  mov qword ptr [rbp-1104], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-1112], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-1120], rax
  mov rdi, [rbp-1104]
  mov rsi, [rbp-1112]
  mov qword ptr [rbp-1112], 0
  mov rdx, [rbp-1120]
  mov qword ptr [rbp-1120], 0
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Measure_x46_fwExprF
  mov qword ptr [rbp-1128], rax
  mov rax, [rbp-104]
  mov qword ptr [rbp-104], 0
  mov qword ptr [rbp-1136], rax
  mov rax, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov qword ptr [rbp-1144], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-1152], rax
  mov rdx, [rbp-1152]
  mov qword ptr [rdx], 4
  mov rax, [rbp-1128]
  mov qword ptr [rbp-1128], 0
  mov rdx, [rbp-1152]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1136]
  mov qword ptr [rbp-1136], 0
  mov rdx, [rbp-1152]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-1144]
  mov qword ptr [rbp-1144], 0
  mov rdx, [rbp-1152]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-1152]
  mov qword ptr [rbp-1152], 0
  jmp .L1153
  .L1152:
  cmp qword ptr [rbp-120], 9
  jne .L1154
  .L1152x:
  mov rdx, [rbp-112]
  mov rax, [rdx+8]
  mov rdx, [rbp-112]
  mov rax, [rdx+16]
  mov rdx, [rbp-112]
  mov qword ptr [rbp-112], 0
  mov rax, [rdx+24]
  mov rax, [rbp-16]
  sub rax, 1
  mov qword ptr [rbp-1184], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-1192], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-1200], rax
  mov rdi, [rbp-1184]
  mov rsi, [rbp-1192]
  mov qword ptr [rbp-1192], 0
  mov rdx, [rbp-1200]
  mov qword ptr [rbp-1200], 0
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Measure_x46_fwExprF
  mov qword ptr [rbp-1208], rax
  mov rax, [rbp-104]
  mov qword ptr [rbp-104], 0
  mov qword ptr [rbp-1216], rax
  mov rax, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov qword ptr [rbp-1224], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-1232], rax
  mov rdx, [rbp-1232]
  mov qword ptr [rdx], 4
  mov rax, [rbp-1208]
  mov qword ptr [rbp-1208], 0
  mov rdx, [rbp-1232]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1216]
  mov qword ptr [rbp-1216], 0
  mov rdx, [rbp-1232]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-1224]
  mov qword ptr [rbp-1224], 0
  mov rdx, [rbp-1232]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-1232]
  mov qword ptr [rbp-1232], 0
  jmp .L1155
  .L1154:
  cmp qword ptr [rbp-120], 10
  jne .L1156
  .L1154x:
  mov rdx, [rbp-112]
  mov rax, [rdx+8]
  mov rdx, [rbp-112]
  mov rax, [rdx+16]
  mov rdx, [rbp-112]
  mov qword ptr [rbp-112], 0
  mov rax, [rdx+24]
  mov rax, [rbp-16]
  sub rax, 1
  mov qword ptr [rbp-1264], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-1272], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-1280], rax
  mov rdi, [rbp-1264]
  mov rsi, [rbp-1272]
  mov qword ptr [rbp-1272], 0
  mov rdx, [rbp-1280]
  mov qword ptr [rbp-1280], 0
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Measure_x46_fwExprF
  mov qword ptr [rbp-1288], rax
  mov rax, [rbp-104]
  mov qword ptr [rbp-104], 0
  mov qword ptr [rbp-1296], rax
  mov rax, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov qword ptr [rbp-1304], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-1312], rax
  mov rdx, [rbp-1312]
  mov qword ptr [rdx], 4
  mov rax, [rbp-1288]
  mov qword ptr [rbp-1288], 0
  mov rdx, [rbp-1312]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1296]
  mov qword ptr [rbp-1296], 0
  mov rdx, [rbp-1312]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-1304]
  mov qword ptr [rbp-1304], 0
  mov rdx, [rbp-1312]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-1312]
  mov qword ptr [rbp-1312], 0
  jmp .L1157
  .L1156:
  cmp qword ptr [rbp-120], 11
  jne .L1158
  .L1156x:
  mov rdx, [rbp-112]
  mov rax, [rdx+8]
  mov rdx, [rbp-112]
  mov rax, [rdx+16]
  mov rdx, [rbp-112]
  mov qword ptr [rbp-112], 0
  mov rax, [rdx+24]
  mov rax, [rbp-16]
  sub rax, 1
  mov qword ptr [rbp-1344], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-1352], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-1360], rax
  mov rdi, [rbp-1344]
  mov rsi, [rbp-1352]
  mov qword ptr [rbp-1352], 0
  mov rdx, [rbp-1360]
  mov qword ptr [rbp-1360], 0
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Measure_x46_fwExprF
  mov qword ptr [rbp-1368], rax
  mov rax, [rbp-104]
  mov qword ptr [rbp-104], 0
  mov qword ptr [rbp-1376], rax
  mov rax, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov qword ptr [rbp-1384], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-1392], rax
  mov rdx, [rbp-1392]
  mov qword ptr [rdx], 4
  mov rax, [rbp-1368]
  mov qword ptr [rbp-1368], 0
  mov rdx, [rbp-1392]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1376]
  mov qword ptr [rbp-1376], 0
  mov rdx, [rbp-1392]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-1384]
  mov qword ptr [rbp-1384], 0
  mov rdx, [rbp-1392]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-1392]
  mov qword ptr [rbp-1392], 0
  jmp .L1159
  .L1158:
  cmp qword ptr [rbp-120], 12
  jne .L1160
  .L1158x:
  mov rdx, [rbp-112]
  mov rax, [rdx+8]
  mov rdx, [rbp-112]
  mov qword ptr [rbp-112], 0
  mov rax, [rdx+16]
  mov rax, [rbp-16]
  sub rax, 1
  mov qword ptr [rbp-1416], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-1424], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-1432], rax
  mov rdi, [rbp-1416]
  mov rsi, [rbp-1424]
  mov qword ptr [rbp-1424], 0
  mov rdx, [rbp-1432]
  mov qword ptr [rbp-1432], 0
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Measure_x46_fwExprF
  mov qword ptr [rbp-1440], rax
  mov rax, [rbp-104]
  mov qword ptr [rbp-104], 0
  mov qword ptr [rbp-1448], rax
  mov rax, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov qword ptr [rbp-1456], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-1464], rax
  mov rdx, [rbp-1464]
  mov qword ptr [rdx], 4
  mov rax, [rbp-1440]
  mov qword ptr [rbp-1440], 0
  mov rdx, [rbp-1464]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1448]
  mov qword ptr [rbp-1448], 0
  mov rdx, [rbp-1464]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-1456]
  mov qword ptr [rbp-1456], 0
  mov rdx, [rbp-1464]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-1464]
  mov qword ptr [rbp-1464], 0
  jmp .L1161
  .L1160:
  cmp qword ptr [rbp-120], 13
  jne .L1162
  .L1160x:
  mov rdx, [rbp-112]
  mov rax, [rdx+8]
  mov rdx, [rbp-112]
  mov qword ptr [rbp-112], 0
  mov rax, [rdx+16]
  mov rax, [rbp-16]
  sub rax, 1
  mov qword ptr [rbp-1488], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-1496], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-1504], rax
  mov rdi, [rbp-1488]
  mov rsi, [rbp-1496]
  mov qword ptr [rbp-1496], 0
  mov rdx, [rbp-1504]
  mov qword ptr [rbp-1504], 0
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Measure_x46_fwExprF
  mov qword ptr [rbp-1512], rax
  mov rax, [rbp-104]
  mov qword ptr [rbp-104], 0
  mov qword ptr [rbp-1520], rax
  mov rax, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov qword ptr [rbp-1528], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-1536], rax
  mov rdx, [rbp-1536]
  mov qword ptr [rdx], 4
  mov rax, [rbp-1512]
  mov qword ptr [rbp-1512], 0
  mov rdx, [rbp-1536]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1520]
  mov qword ptr [rbp-1520], 0
  mov rdx, [rbp-1536]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-1528]
  mov qword ptr [rbp-1528], 0
  mov rdx, [rbp-1536]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-1536]
  mov qword ptr [rbp-1536], 0
  jmp .L1163
  .L1162:
  cmp qword ptr [rbp-120], 14
  jne .L1164
  .L1162x:
  mov rdx, [rbp-112]
  mov rax, [rdx+8]
  mov rdx, [rbp-112]
  mov qword ptr [rbp-112], 0
  mov rax, [rdx+16]
  mov rax, [rbp-16]
  sub rax, 1
  mov qword ptr [rbp-1560], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-1568], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-1576], rax
  mov rdi, [rbp-1560]
  mov rsi, [rbp-1568]
  mov qword ptr [rbp-1568], 0
  mov rdx, [rbp-1576]
  mov qword ptr [rbp-1576], 0
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Measure_x46_fwExprF
  mov qword ptr [rbp-1584], rax
  mov rax, [rbp-104]
  mov qword ptr [rbp-104], 0
  mov qword ptr [rbp-1592], rax
  mov rax, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov qword ptr [rbp-1600], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-1608], rax
  mov rdx, [rbp-1608]
  mov qword ptr [rdx], 4
  mov rax, [rbp-1584]
  mov qword ptr [rbp-1584], 0
  mov rdx, [rbp-1608]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1592]
  mov qword ptr [rbp-1592], 0
  mov rdx, [rbp-1608]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-1600]
  mov qword ptr [rbp-1600], 0
  mov rdx, [rbp-1608]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-1608]
  mov qword ptr [rbp-1608], 0
  jmp .L1165
  .L1164:
  call rt_trap_impossible
  .L1165:
  .L1163:
  .L1161:
  .L1159:
  .L1157:
  .L1155:
  .L1153:
  .L1151:
  .L1149:
  .L1147:
  .L1145:
  .L1143:
  .L1141:
  .L1133:
  .L1127:
  jmp .L1125
  .L1124:
  cmp qword ptr [rbp-48], 3
  jne .L1166
  .L1124x:
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov qword ptr [rbp-1616], rax
  mov rdx, [rbp-40]
  mov rax, [rdx+16]
  mov qword ptr [rbp-1624], rax
  mov rdx, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+24]
  mov qword ptr [rbp-1632], rax
  mov rax, [rbp-1616]
  mov qword ptr [rbp-1616], 0
  mov qword ptr [rbp-1640], rax
  mov rax, [rbp-16]
  sub rax, 1
  mov qword ptr [rbp-1648], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-1656], rax
  mov rax, [rbp-1624]
  mov qword ptr [rbp-1624], 0
  mov qword ptr [rbp-1664], rax
  mov rdi, [rbp-1648]
  mov rsi, [rbp-1656]
  mov qword ptr [rbp-1656], 0
  mov rdx, [rbp-1664]
  mov qword ptr [rbp-1664], 0
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Measure_x46_fwExprF
  mov qword ptr [rbp-1672], rax
  mov rax, [rbp-1632]
  mov qword ptr [rbp-1632], 0
  mov qword ptr [rbp-1680], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-1688], rax
  mov rdx, [rbp-1688]
  mov qword ptr [rdx], 3
  mov rax, [rbp-1640]
  mov qword ptr [rbp-1640], 0
  mov rdx, [rbp-1688]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1672]
  mov qword ptr [rbp-1672], 0
  mov rdx, [rbp-1688]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-1680]
  mov qword ptr [rbp-1680], 0
  mov rdx, [rbp-1688]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-1688]
  mov qword ptr [rbp-1688], 0
  jmp .L1167
  .L1166:
  cmp qword ptr [rbp-48], 6
  jne .L1168
  .L1166x:
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov qword ptr [rbp-1696], rax
  mov rdx, [rbp-40]
  mov rax, [rdx+16]
  mov qword ptr [rbp-1704], rax
  mov rdx, [rbp-40]
  mov rax, [rdx+24]
  mov qword ptr [rbp-1712], rax
  mov rdx, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+32]
  mov qword ptr [rbp-1720], rax
  mov rax, [rbp-16]
  sub rax, 1
  mov qword ptr [rbp-1728], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-1736], rax
  mov rax, [rbp-1696]
  mov qword ptr [rbp-1696], 0
  mov qword ptr [rbp-1744], rax
  mov rdi, [rbp-1728]
  mov rsi, [rbp-1736]
  mov qword ptr [rbp-1736], 0
  mov rdx, [rbp-1744]
  mov qword ptr [rbp-1744], 0
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Measure_x46_fwBindsF
  mov qword ptr [rbp-1752], rax
  mov rax, [rbp-16]
  sub rax, 1
  mov qword ptr [rbp-1760], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-1768], rax
  mov rax, [rbp-1704]
  mov qword ptr [rbp-1704], 0
  mov qword ptr [rbp-1776], rax
  mov rdi, [rbp-1760]
  mov rsi, [rbp-1768]
  mov qword ptr [rbp-1768], 0
  mov rdx, [rbp-1776]
  mov qword ptr [rbp-1776], 0
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Measure_x46_fwExprF
  mov qword ptr [rbp-1784], rax
  mov rax, [rbp-1712]
  mov qword ptr [rbp-1792], rax
  mov rax, [rbp-1720]
  mov qword ptr [rbp-1720], 0
  mov qword ptr [rbp-1800], rax
  mov rdi, 40
  call rt_alloc_fast
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-1808], rax
  mov rdx, [rbp-1808]
  mov qword ptr [rdx], 6
  mov rax, [rbp-1752]
  mov qword ptr [rbp-1752], 0
  mov rdx, [rbp-1808]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1784]
  mov qword ptr [rbp-1784], 0
  mov rdx, [rbp-1808]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-1792]
  mov rdx, [rbp-1808]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-1800]
  mov qword ptr [rbp-1800], 0
  mov rdx, [rbp-1808]
  mov qword ptr [rdx+32], rax
  mov rax, [rbp-1808]
  mov qword ptr [rbp-1808], 0
  jmp .L1169
  .L1168:
  cmp qword ptr [rbp-48], 7
  jne .L1170
  .L1168x:
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov qword ptr [rbp-1816], rax
  mov rdx, [rbp-40]
  mov rax, [rdx+16]
  mov qword ptr [rbp-1824], rax
  mov rdx, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+24]
  mov qword ptr [rbp-1832], rax
  mov rax, [rbp-16]
  sub rax, 1
  mov qword ptr [rbp-1840], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-1848], rax
  mov rax, [rbp-1816]
  mov qword ptr [rbp-1816], 0
  mov qword ptr [rbp-1856], rax
  mov rdi, [rbp-1840]
  mov rsi, [rbp-1848]
  mov qword ptr [rbp-1848], 0
  mov rdx, [rbp-1856]
  mov qword ptr [rbp-1856], 0
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Measure_x46_fwExprF
  mov qword ptr [rbp-1864], rax
  mov rax, [rbp-16]
  sub rax, 1
  mov qword ptr [rbp-1872], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-1880], rax
  mov rax, [rbp-1824]
  mov qword ptr [rbp-1824], 0
  mov qword ptr [rbp-1888], rax
  mov rdi, [rbp-1872]
  mov rsi, [rbp-1880]
  mov qword ptr [rbp-1880], 0
  mov rdx, [rbp-1888]
  mov qword ptr [rbp-1888], 0
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Measure_x46_fwAltsF
  mov qword ptr [rbp-1896], rax
  mov rax, [rbp-1832]
  mov qword ptr [rbp-1832], 0
  mov qword ptr [rbp-1904], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-1912], rax
  mov rdx, [rbp-1912]
  mov qword ptr [rdx], 7
  mov rax, [rbp-1864]
  mov qword ptr [rbp-1864], 0
  mov rdx, [rbp-1912]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1896]
  mov qword ptr [rbp-1896], 0
  mov rdx, [rbp-1912]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-1904]
  mov qword ptr [rbp-1904], 0
  mov rdx, [rbp-1912]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-1912]
  mov qword ptr [rbp-1912], 0
  jmp .L1171
  .L1170:
  cmp qword ptr [rbp-48], 8
  jne .L1172
  .L1170x:
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov qword ptr [rbp-1920], rax
  mov rdx, [rbp-40]
  mov rax, [rdx+16]
  mov qword ptr [rbp-1928], rax
  mov rdx, [rbp-40]
  mov rax, [rdx+24]
  mov qword ptr [rbp-1936], rax
  mov rdx, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+32]
  mov qword ptr [rbp-1944], rax
  mov rax, [rbp-16]
  sub rax, 1
  mov qword ptr [rbp-1952], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-1960], rax
  mov rax, [rbp-1920]
  mov qword ptr [rbp-1920], 0
  mov qword ptr [rbp-1968], rax
  mov rdi, [rbp-1952]
  mov rsi, [rbp-1960]
  mov qword ptr [rbp-1960], 0
  mov rdx, [rbp-1968]
  mov qword ptr [rbp-1968], 0
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Measure_x46_fwExprF
  mov qword ptr [rbp-1976], rax
  mov rax, [rbp-16]
  sub rax, 1
  mov qword ptr [rbp-1984], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-1992], rax
  mov rax, [rbp-1928]
  mov qword ptr [rbp-1928], 0
  mov qword ptr [rbp-2000], rax
  mov rdi, [rbp-1984]
  mov rsi, [rbp-1992]
  mov qword ptr [rbp-1992], 0
  mov rdx, [rbp-2000]
  mov qword ptr [rbp-2000], 0
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Measure_x46_fwExprF
  mov qword ptr [rbp-2008], rax
  mov rax, [rbp-16]
  sub rax, 1
  mov qword ptr [rbp-2016], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-2024], rax
  mov rax, [rbp-1936]
  mov qword ptr [rbp-1936], 0
  mov qword ptr [rbp-2032], rax
  mov rdi, [rbp-2016]
  mov rsi, [rbp-2024]
  mov qword ptr [rbp-2024], 0
  mov rdx, [rbp-2032]
  mov qword ptr [rbp-2032], 0
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Measure_x46_fwExprF
  mov qword ptr [rbp-2040], rax
  mov rax, [rbp-1944]
  mov qword ptr [rbp-1944], 0
  mov qword ptr [rbp-2048], rax
  mov rdi, 40
  call rt_alloc_fast
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-2056], rax
  mov rdx, [rbp-2056]
  mov qword ptr [rdx], 8
  mov rax, [rbp-1976]
  mov qword ptr [rbp-1976], 0
  mov rdx, [rbp-2056]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-2008]
  mov qword ptr [rbp-2008], 0
  mov rdx, [rbp-2056]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-2040]
  mov qword ptr [rbp-2040], 0
  mov rdx, [rbp-2056]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-2048]
  mov qword ptr [rbp-2048], 0
  mov rdx, [rbp-2056]
  mov qword ptr [rdx+32], rax
  mov rax, [rbp-2056]
  mov qword ptr [rbp-2056], 0
  jmp .L1173
  .L1172:
  cmp qword ptr [rbp-48], 9
  jne .L1174
  .L1172x:
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov qword ptr [rbp-2064], rax
  mov rdx, [rbp-40]
  mov rax, [rdx+16]
  mov qword ptr [rbp-2072], rax
  mov rdx, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+24]
  mov qword ptr [rbp-2080], rax
  mov rax, [rbp-16]
  sub rax, 1
  mov qword ptr [rbp-2088], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-2096], rax
  mov rax, [rbp-2064]
  mov qword ptr [rbp-2064], 0
  mov qword ptr [rbp-2104], rax
  mov rdi, [rbp-2088]
  mov rsi, [rbp-2096]
  mov qword ptr [rbp-2096], 0
  mov rdx, [rbp-2104]
  mov qword ptr [rbp-2104], 0
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Measure_x46_fwExprF
  mov qword ptr [rbp-2112], rax
  mov rax, [rbp-2072]
  mov qword ptr [rbp-2072], 0
  mov qword ptr [rbp-2120], rax
  mov rax, [rbp-2080]
  mov qword ptr [rbp-2080], 0
  mov qword ptr [rbp-2128], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-2136], rax
  mov rdx, [rbp-2136]
  mov qword ptr [rdx], 9
  mov rax, [rbp-2112]
  mov qword ptr [rbp-2112], 0
  mov rdx, [rbp-2136]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-2120]
  mov qword ptr [rbp-2120], 0
  mov rdx, [rbp-2136]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-2128]
  mov qword ptr [rbp-2128], 0
  mov rdx, [rbp-2136]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-2136]
  mov qword ptr [rbp-2136], 0
  jmp .L1175
  .L1174:
  cmp qword ptr [rbp-48], 10
  jne .L1176
  .L1174x:
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov qword ptr [rbp-2144], rax
  mov rdx, [rbp-40]
  mov rax, [rdx+16]
  mov qword ptr [rbp-2152], rax
  mov rdx, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+24]
  mov qword ptr [rbp-2160], rax
  mov rax, [rbp-2144]
  mov qword ptr [rbp-2144], 0
  mov qword ptr [rbp-2168], rax
  mov rax, [rbp-16]
  sub rax, 1
  mov qword ptr [rbp-2176], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-2184], rax
  mov rax, [rbp-2152]
  mov qword ptr [rbp-2152], 0
  mov qword ptr [rbp-2192], rax
  mov rdi, [rbp-2176]
  mov rsi, [rbp-2184]
  mov qword ptr [rbp-2184], 0
  mov rdx, [rbp-2192]
  mov qword ptr [rbp-2192], 0
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Measure_x46_fwFieldsF
  mov qword ptr [rbp-2200], rax
  mov rax, [rbp-2160]
  mov qword ptr [rbp-2160], 0
  mov qword ptr [rbp-2208], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-2216], rax
  mov rdx, [rbp-2216]
  mov qword ptr [rdx], 10
  mov rax, [rbp-2168]
  mov qword ptr [rbp-2168], 0
  mov rdx, [rbp-2216]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-2200]
  mov qword ptr [rbp-2200], 0
  mov rdx, [rbp-2216]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-2208]
  mov qword ptr [rbp-2208], 0
  mov rdx, [rbp-2216]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-2216]
  mov qword ptr [rbp-2216], 0
  jmp .L1177
  .L1176:
  cmp qword ptr [rbp-48], 11
  jne .L1178
  .L1176x:
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov qword ptr [rbp-2224], rax
  mov rdx, [rbp-40]
  mov rax, [rdx+16]
  mov qword ptr [rbp-2232], rax
  mov rdx, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+24]
  mov qword ptr [rbp-2240], rax
  mov rax, [rbp-16]
  sub rax, 1
  mov qword ptr [rbp-2248], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-2256], rax
  mov rax, [rbp-2224]
  mov qword ptr [rbp-2224], 0
  mov qword ptr [rbp-2264], rax
  mov rdi, [rbp-2248]
  mov rsi, [rbp-2256]
  mov qword ptr [rbp-2256], 0
  mov rdx, [rbp-2264]
  mov qword ptr [rbp-2264], 0
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Measure_x46_fwExprF
  mov qword ptr [rbp-2272], rax
  mov rax, [rbp-16]
  sub rax, 1
  mov qword ptr [rbp-2280], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-2288], rax
  mov rax, [rbp-2232]
  mov qword ptr [rbp-2232], 0
  mov qword ptr [rbp-2296], rax
  mov rdi, [rbp-2280]
  mov rsi, [rbp-2288]
  mov qword ptr [rbp-2288], 0
  mov rdx, [rbp-2296]
  mov qword ptr [rbp-2296], 0
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Measure_x46_fwFieldsF
  mov qword ptr [rbp-2304], rax
  mov rax, [rbp-2240]
  mov qword ptr [rbp-2240], 0
  mov qword ptr [rbp-2312], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-2320], rax
  mov rdx, [rbp-2320]
  mov qword ptr [rdx], 11
  mov rax, [rbp-2272]
  mov qword ptr [rbp-2272], 0
  mov rdx, [rbp-2320]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-2304]
  mov qword ptr [rbp-2304], 0
  mov rdx, [rbp-2320]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-2312]
  mov qword ptr [rbp-2312], 0
  mov rdx, [rbp-2320]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-2320]
  mov qword ptr [rbp-2320], 0
  jmp .L1179
  .L1178:
  cmp qword ptr [rbp-48], 12
  jne .L1180
  .L1178x:
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov qword ptr [rbp-2328], rax
  mov rdx, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-2336], rax
  mov rax, [rbp-16]
  sub rax, 1
  mov qword ptr [rbp-2344], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-2352], rax
  mov rax, [rbp-2328]
  mov qword ptr [rbp-2328], 0
  mov qword ptr [rbp-2360], rax
  mov rdi, [rbp-2344]
  mov rsi, [rbp-2352]
  mov qword ptr [rbp-2352], 0
  mov rdx, [rbp-2360]
  mov qword ptr [rbp-2360], 0
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Measure_x46_fwStmtsF
  mov qword ptr [rbp-2368], rax
  mov rax, [rbp-2336]
  mov qword ptr [rbp-2336], 0
  mov qword ptr [rbp-2376], rax
  call rt_alloc32
  mov qword ptr [rbp-2384], rax
  mov rdx, [rbp-2384]
  mov qword ptr [rdx], 12
  mov rax, [rbp-2368]
  mov qword ptr [rbp-2368], 0
  mov rdx, [rbp-2384]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-2376]
  mov qword ptr [rbp-2376], 0
  mov rdx, [rbp-2384]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-2384]
  mov qword ptr [rbp-2384], 0
  jmp .L1181
  .L1180:
  cmp qword ptr [rbp-48], 5
  jne .L1182
  .L1180x:
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov qword ptr [rbp-2392], rax
  mov rdx, [rbp-40]
  mov rax, [rdx+16]
  mov qword ptr [rbp-2400], rax
  mov rdx, [rbp-40]
  mov rax, [rdx+24]
  mov qword ptr [rbp-2408], rax
  mov rdx, [rbp-40]
  mov rax, [rdx+32]
  mov qword ptr [rbp-2416], rax
  mov rdx, [rbp-40]
  mov rax, [rdx+40]
  mov qword ptr [rbp-2424], rax
  mov rdx, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+48]
  mov qword ptr [rbp-2432], rax
  mov rax, [rbp-2392]
  mov qword ptr [rbp-2392], 0
  mov qword ptr [rbp-2440], rax
  mov rax, [rbp-2400]
  mov qword ptr [rbp-2448], rax
  mov rax, [rbp-2408]
  mov qword ptr [rbp-2408], 0
  mov qword ptr [rbp-2456], rax
  mov rax, [rbp-16]
  sub rax, 1
  mov qword ptr [rbp-2464], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-2472], rax
  mov rax, [rbp-2416]
  mov qword ptr [rbp-2416], 0
  mov qword ptr [rbp-2480], rax
  mov rdi, [rbp-2464]
  mov rsi, [rbp-2472]
  mov qword ptr [rbp-2472], 0
  mov rdx, [rbp-2480]
  mov qword ptr [rbp-2480], 0
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Measure_x46_fwExprF
  mov qword ptr [rbp-2488], rax
  mov rax, [rbp-16]
  sub rax, 1
  mov qword ptr [rbp-2496], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-2504], rax
  mov rax, [rbp-2424]
  mov qword ptr [rbp-2424], 0
  mov qword ptr [rbp-2512], rax
  mov rdi, [rbp-2496]
  mov rsi, [rbp-2504]
  mov qword ptr [rbp-2504], 0
  mov rdx, [rbp-2512]
  mov qword ptr [rbp-2512], 0
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Measure_x46_fwExprF
  mov qword ptr [rbp-2520], rax
  mov rax, [rbp-2432]
  mov qword ptr [rbp-2432], 0
  mov qword ptr [rbp-2528], rax
  mov rdi, 56
  call rt_alloc_fast
  mov qword ptr [rbp-2536], rax
  mov rdx, [rbp-2536]
  mov qword ptr [rdx], 5
  mov rax, [rbp-2440]
  mov qword ptr [rbp-2440], 0
  mov rdx, [rbp-2536]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-2448]
  mov rdx, [rbp-2536]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-2456]
  mov qword ptr [rbp-2456], 0
  mov rdx, [rbp-2536]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-2488]
  mov qword ptr [rbp-2488], 0
  mov rdx, [rbp-2536]
  mov qword ptr [rdx+32], rax
  mov rax, [rbp-2520]
  mov qword ptr [rbp-2520], 0
  mov rdx, [rbp-2536]
  mov qword ptr [rdx+40], rax
  mov rax, [rbp-2528]
  mov qword ptr [rbp-2528], 0
  mov rdx, [rbp-2536]
  mov qword ptr [rdx+48], rax
  mov rax, [rbp-2536]
  mov qword ptr [rbp-2536], 0
  jmp .L1183
  .L1182:
  cmp qword ptr [rbp-48], 13
  jne .L1184
  .L1182x:
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov qword ptr [rbp-2544], rax
  mov rdx, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-2552], rax
  mov rax, [rbp-16]
  sub rax, 1
  mov qword ptr [rbp-2560], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-2568], rax
  mov rax, [rbp-2544]
  mov qword ptr [rbp-2544], 0
  mov qword ptr [rbp-2576], rax
  mov rdi, [rbp-2560]
  mov rsi, [rbp-2568]
  mov qword ptr [rbp-2568], 0
  mov rdx, [rbp-2576]
  mov qword ptr [rbp-2576], 0
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Measure_x46_fwPartsF
  mov qword ptr [rbp-2584], rax
  mov rax, [rbp-2552]
  mov qword ptr [rbp-2552], 0
  mov qword ptr [rbp-2592], rax
  call rt_alloc32
  mov qword ptr [rbp-2600], rax
  mov rdx, [rbp-2600]
  mov qword ptr [rdx], 13
  mov rax, [rbp-2584]
  mov qword ptr [rbp-2584], 0
  mov rdx, [rbp-2600]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-2592]
  mov qword ptr [rbp-2592], 0
  mov rdx, [rbp-2600]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-2600]
  mov qword ptr [rbp-2600], 0
  jmp .L1185
  .L1184:
  cmp qword ptr [rbp-48], 0
  jne .L1186
  .L1184x:
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov rdx, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+16]
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  jmp .L1187
  .L1186:
  cmp qword ptr [rbp-48], 1
  jne .L1188
  .L1186x:
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov rdx, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+16]
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  jmp .L1189
  .L1188:
  cmp qword ptr [rbp-48], 2
  jne .L1190
  .L1188x:
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov rdx, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+16]
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  jmp .L1191
  .L1190:
  cmp qword ptr [rbp-48], 14
  jne .L1192
  .L1190x:
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov rdx, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+16]
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  jmp .L1193
  .L1192:
  call rt_trap_impossible
  .L1193:
  .L1191:
  .L1189:
  .L1187:
  .L1185:
  .L1183:
  .L1181:
  .L1179:
  .L1177:
  .L1175:
  .L1173:
  .L1171:
  .L1169:
  .L1167:
  .L1125:
  .L1123:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_gv_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Measure_x46_fwDeclF
vuna_gv_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Measure_x46_fwDeclF:
  mov rdi, rsi
  mov rsi, rdx
  mov rdx, rcx
  jmp vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Measure_x46_fwDeclF
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Measure_x46_fwDeclF
vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Measure_x46_fwDeclF:
  push rbp
  mov rbp, rsp
  sub rsp, 528
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-528], 0
  mov qword ptr [rbp-520], 0
  mov qword ptr [rbp-512], 0
  mov qword ptr [rbp-504], 0
  mov qword ptr [rbp-496], 0
  mov qword ptr [rbp-488], 0
  mov qword ptr [rbp-480], 0
  mov qword ptr [rbp-472], 0
  mov qword ptr [rbp-464], 0
  mov qword ptr [rbp-456], 0
  mov qword ptr [rbp-448], 0
  mov qword ptr [rbp-440], 0
  mov qword ptr [rbp-432], 0
  mov qword ptr [rbp-424], 0
  mov qword ptr [rbp-416], 0
  mov qword ptr [rbp-408], 0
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
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  .L1194:
  mov rax, [rbp-16]
  test rax, rax
  jg .L1195
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  jmp .L1196
  .L1195:
  mov rax, [rbp-32]
  mov qword ptr [rbp-40], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-48], rax
  cmp qword ptr [rbp-48], 4
  jne .L1197
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov qword ptr [rbp-56], rax
  mov rdx, [rbp-40]
  mov rax, [rdx+16]
  mov qword ptr [rbp-64], rax
  mov rdx, [rbp-40]
  mov rax, [rdx+24]
  mov qword ptr [rbp-72], rax
  mov rdx, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+32]
  mov qword ptr [rbp-80], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-88], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-96], rax
  mov rax, [rbp-16]
  sub rax, 1
  mov qword ptr [rbp-104], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-112], rax
  mov rax, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov qword ptr [rbp-120], rax
  mov rdi, [rbp-104]
  mov rsi, [rbp-112]
  mov qword ptr [rbp-112], 0
  mov rdx, [rbp-120]
  mov qword ptr [rbp-120], 0
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Measure_x46_fwExprF
  mov qword ptr [rbp-128], rax
  mov rax, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov qword ptr [rbp-136], rax
  mov rdi, 40
  call rt_alloc_fast
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-144], rax
  mov rdx, [rbp-144]
  mov qword ptr [rdx], 4
  mov rax, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov rdx, [rbp-144]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-96]
  mov qword ptr [rbp-96], 0
  mov rdx, [rbp-144]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-128]
  mov qword ptr [rbp-128], 0
  mov rdx, [rbp-144]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-136]
  mov qword ptr [rbp-136], 0
  mov rdx, [rbp-144]
  mov qword ptr [rdx+32], rax
  mov rax, [rbp-144]
  mov qword ptr [rbp-144], 0
  jmp .L1198
  .L1197:
  cmp qword ptr [rbp-48], 7
  jne .L1199
  .L1197x:
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov qword ptr [rbp-152], rax
  mov rdx, [rbp-40]
  mov rax, [rdx+16]
  mov qword ptr [rbp-160], rax
  mov rdx, [rbp-40]
  mov rax, [rdx+24]
  mov qword ptr [rbp-168], rax
  mov rdx, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+32]
  mov qword ptr [rbp-176], rax
  mov rax, [rbp-152]
  mov qword ptr [rbp-152], 0
  mov qword ptr [rbp-184], rax
  mov rax, [rbp-160]
  mov qword ptr [rbp-160], 0
  mov qword ptr [rbp-192], rax
  lea rax, [rip + vuna_static_vuna_gv_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Measure_x46_fwDeclF_3]
  mov qword ptr [rbp-200], rax
  mov rax, [rbp-16]
  sub rax, 1
  mov qword ptr [rbp-208], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-216], rax
  mov rax, [rbp-200]
  mov rax, [rax+8]
  cmp rax, 2
  jne .L1201
  mov rsi, [rbp-208]
  mov rdx, [rbp-216]
  mov qword ptr [rbp-216], 0
  mov rdi, [rbp-200]
  mov qword ptr [rbp-200], 0
  mov r11, [rdi]
  call r11
  jmp .L1202
  .L1201:
  mov rax, [rbp-216]
  push rax
  mov rax, [rbp-208]
  push rax
  mov rdx, rsp
  mov rsi, 2
  mov rdi, [rbp-200]
  call rt_apply
  add rsp, 16
  .L1202:
  mov qword ptr [rbp-224], rax
  mov rax, [rbp-168]
  mov qword ptr [rbp-168], 0
  mov qword ptr [rbp-232], rax
  mov rdi, [rbp-224]
  mov qword ptr [rbp-224], 0
  mov rsi, [rbp-232]
  mov qword ptr [rbp-232], 0
  call vuna_Base_x46_Data_x46_List_x46_map
  mov qword ptr [rbp-240], rax
  mov rax, [rbp-176]
  mov qword ptr [rbp-176], 0
  mov qword ptr [rbp-248], rax
  mov rdi, 40
  call rt_alloc_fast
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-256], rax
  mov rdx, [rbp-256]
  mov qword ptr [rdx], 7
  mov rax, [rbp-184]
  mov qword ptr [rbp-184], 0
  mov rdx, [rbp-256]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-192]
  mov qword ptr [rbp-192], 0
  mov rdx, [rbp-256]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-240]
  mov qword ptr [rbp-240], 0
  mov rdx, [rbp-256]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-248]
  mov qword ptr [rbp-248], 0
  mov rdx, [rbp-256]
  mov qword ptr [rdx+32], rax
  mov rax, [rbp-256]
  mov qword ptr [rbp-256], 0
  jmp .L1200
  .L1199:
  cmp qword ptr [rbp-48], 0
  jne .L1203
  .L1199x:
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov rdx, [rbp-40]
  mov rax, [rdx+16]
  mov rdx, [rbp-40]
  mov rax, [rdx+24]
  mov rdx, [rbp-40]
  mov rax, [rdx+32]
  mov rdx, [rbp-40]
  mov rax, [rdx+40]
  mov rdx, [rbp-40]
  mov rax, [rdx+48]
  mov rdx, [rbp-40]
  mov rax, [rdx+56]
  mov rdx, [rbp-40]
  mov rax, [rdx+64]
  mov rdx, [rbp-40]
  mov rax, [rdx+72]
  mov rdx, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+80]
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  jmp .L1204
  .L1203:
  cmp qword ptr [rbp-48], 1
  jne .L1205
  .L1203x:
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov rdx, [rbp-40]
  mov rax, [rdx+16]
  mov rdx, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+24]
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  jmp .L1206
  .L1205:
  cmp qword ptr [rbp-48], 2
  jne .L1207
  .L1205x:
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov rdx, [rbp-40]
  mov rax, [rdx+16]
  mov rdx, [rbp-40]
  mov rax, [rdx+24]
  mov rdx, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+32]
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  jmp .L1208
  .L1207:
  cmp qword ptr [rbp-48], 3
  jne .L1209
  .L1207x:
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov rdx, [rbp-40]
  mov rax, [rdx+16]
  mov rdx, [rbp-40]
  mov rax, [rdx+24]
  mov rdx, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+32]
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  jmp .L1210
  .L1209:
  cmp qword ptr [rbp-48], 5
  jne .L1211
  .L1209x:
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov rdx, [rbp-40]
  mov rax, [rdx+16]
  mov rdx, [rbp-40]
  mov rax, [rdx+24]
  mov rdx, [rbp-40]
  mov rax, [rdx+32]
  mov rdx, [rbp-40]
  mov rax, [rdx+40]
  mov rdx, [rbp-40]
  mov rax, [rdx+48]
  mov rdx, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+56]
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  jmp .L1212
  .L1211:
  cmp qword ptr [rbp-48], 6
  jne .L1213
  .L1211x:
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov rdx, [rbp-40]
  mov rax, [rdx+16]
  mov rdx, [rbp-40]
  mov rax, [rdx+24]
  mov rdx, [rbp-40]
  mov rax, [rdx+32]
  mov rdx, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+40]
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  jmp .L1214
  .L1213:
  call rt_trap_impossible
  .L1214:
  .L1212:
  .L1210:
  .L1208:
  .L1206:
  .L1204:
  .L1200:
  .L1198:
  .L1196:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Measure_x46_fwDecl
vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Measure_x46_fwDecl:
  push rbp
  mov rbp, rsp
  sub rsp, 48
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .p2align 4
  .L1215:
  mov rdi, [rbp-24]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Measure_x46_declFuel
  mov qword ptr [rbp-32], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-40], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-48], rax
  mov rdi, [rbp-32]
  mov rsi, [rbp-40]
  mov rdx, [rbp-48]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Measure_x46_fwDeclF
.globl vuna_gv_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Measure_x46_fwDecl
vuna_gv_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Measure_x46_fwDecl:
  mov rdi, rsi
  mov rsi, rdx
  jmp vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Measure_x46_fwDecl
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Measure_x46_expandForwarders
vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Measure_x46_expandForwarders:
  push rbp
  mov rbp, rsp
  sub rsp, 80
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L1216:
  mov rdi, [rbp-16]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Measure_x46_forwardersOf
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-32], rax
  cmp qword ptr [rbp-32], 0
  jne .L1217
  mov rax, [rbp-16]
  jmp .L1218
  .L1217:
  mov rax, [rbp-24]
  mov qword ptr [rbp-40], rax
  lea rax, [rip + vuna_static_vuna_gv_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Measure_x46_fwDecl_2]
  mov qword ptr [rbp-48], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-56], rax
  mov rax, [rbp-48]
  mov rax, [rax+8]
  cmp rax, 1
  jne .L1219
  mov rsi, [rbp-56]
  mov rdi, [rbp-48]
  mov r11, [rdi]
  call r11
  jmp .L1220
  .L1219:
  sub rsp, 8
  mov rax, [rbp-56]
  push rax
  mov rdx, rsp
  mov rsi, 1
  mov rdi, [rbp-48]
  call rt_apply
  add rsp, 16
  .L1220:
  mov qword ptr [rbp-64], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-72], rax
  mov rdi, [rbp-64]
  mov rsi, [rbp-72]
  mov rsp, rbp
  pop rbp
  jmp vuna_Base_x46_Data_x46_List_x46_map
  .L1218:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Measure_x46_argPositive
vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Measure_x46_argPositive:
  push rbp
  mov rbp, rsp
  sub rsp, 528
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  mov qword ptr [rbp-40], rcx
  mov qword ptr [rbp-48], r8
  mov qword ptr [rbp-56], r9
  .L1221:
  mov rdi, [rbp-16]
  mov rsi, [rbp-24]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Measure_x46_nthExpr
  mov qword ptr [rbp-64], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-72], rax
  cmp qword ptr [rbp-72], 0
  jne .L1222
  mov rax, 0
  jmp .L1223
  .L1222:
  cmp qword ptr [rbp-72], 1
  jne .L1224
  .L1222x:
  mov rdx, [rbp-64]
  mov rax, [rdx+8]
  mov qword ptr [rbp-88], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-96], rax
  cmp qword ptr [rbp-96], 1
  jne .L1226
  mov rdx, [rbp-88]
  mov rax, [rdx+8]
  mov qword ptr [rbp-104], rax
  mov rdx, [rbp-88]
  mov rax, [rdx+16]
  xor rax, rax
  mov r11, [rbp-104]
  test r11, r11
  setg al
  jmp .L1227
  .L1226:
  cmp qword ptr [rbp-96], 0
  jne .L1228
  .L1226x:
  mov rdx, [rbp-88]
  mov rax, [rdx+8]
  mov qword ptr [rbp-120], rax
  mov rdx, [rbp-88]
  mov rax, [rdx+16]
  mov rdi, [rbp-120]
  mov rsi, [rbp-56]
  call vuna_Base_x46_Data_x46_List_x46_memName
  test rax, rax
  je .L1230
  mov rax, 1
  jmp .L1231
  .L1230:
  mov rdi, [rbp-120]
  mov rsi, [rbp-32]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Measure_x46_sizeOfVarStrict
  mov qword ptr [rbp-136], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-144], rax
  cmp qword ptr [rbp-144], 1
  jne .L1232
  mov rdx, [rbp-136]
  mov rax, [rdx+8]
  mov qword ptr [rbp-168], rax
  mov rdx, [rbp-168]
  mov rax, [rdx]
  mov qword ptr [rbp-176], rax
  mov rdx, [rbp-168]
  mov rax, [rdx+8]
  mov qword ptr [rbp-192], rax
  mov rdx, [rbp-192]
  mov rax, [rdx]
  mov qword ptr [rbp-200], rax
  mov rdx, [rbp-192]
  mov rax, [rdx+8]
  mov rax, [rbp-200]
  test rax, rax
  jne .L1234
  mov rdi, [rbp-40]
  mov rsi, [rbp-176]
  mov rdx, [rbp-48]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Measure_x46_posHasTbl
  .L1234:
  mov rax, 0
  .L1235:
  jmp .L1233
  .L1232:
  cmp qword ptr [rbp-144], 0
  jne .L1236
  .L1232x:
  mov rax, 0
  jmp .L1237
  .L1236:
  call rt_trap_impossible
  .L1237:
  .L1233:
  .L1231:
  jmp .L1229
  .L1228:
  cmp qword ptr [rbp-96], 2
  jne .L1238
  .L1228x:
  mov rdx, [rbp-88]
  mov rax, [rdx+8]
  mov rdx, [rbp-88]
  mov rax, [rdx+16]
  mov rax, 0
  jmp .L1239
  .L1238:
  cmp qword ptr [rbp-96], 3
  jne .L1240
  .L1238x:
  mov rdx, [rbp-88]
  mov rax, [rdx+8]
  mov rdx, [rbp-88]
  mov rax, [rdx+16]
  mov rdx, [rbp-88]
  mov rax, [rdx+24]
  mov rax, 0
  jmp .L1241
  .L1240:
  cmp qword ptr [rbp-96], 4
  jne .L1242
  .L1240x:
  mov rdx, [rbp-88]
  mov rax, [rdx+8]
  mov rdx, [rbp-88]
  mov rax, [rdx+16]
  mov rdx, [rbp-88]
  mov rax, [rdx+24]
  mov rax, 0
  jmp .L1243
  .L1242:
  cmp qword ptr [rbp-96], 5
  jne .L1244
  .L1242x:
  mov rdx, [rbp-88]
  mov rax, [rdx+8]
  mov rdx, [rbp-88]
  mov rax, [rdx+16]
  mov rdx, [rbp-88]
  mov rax, [rdx+24]
  mov rdx, [rbp-88]
  mov rax, [rdx+32]
  mov rdx, [rbp-88]
  mov rax, [rdx+40]
  mov rdx, [rbp-88]
  mov rax, [rdx+48]
  mov rax, 0
  jmp .L1245
  .L1244:
  cmp qword ptr [rbp-96], 6
  jne .L1246
  .L1244x:
  mov rdx, [rbp-88]
  mov rax, [rdx+8]
  mov rdx, [rbp-88]
  mov rax, [rdx+16]
  mov rdx, [rbp-88]
  mov rax, [rdx+24]
  mov rdx, [rbp-88]
  mov rax, [rdx+32]
  mov rax, 0
  jmp .L1247
  .L1246:
  cmp qword ptr [rbp-96], 7
  jne .L1248
  .L1246x:
  mov rdx, [rbp-88]
  mov rax, [rdx+8]
  mov rdx, [rbp-88]
  mov rax, [rdx+16]
  mov rdx, [rbp-88]
  mov rax, [rdx+24]
  mov rax, 0
  jmp .L1249
  .L1248:
  cmp qword ptr [rbp-96], 8
  jne .L1250
  .L1248x:
  mov rdx, [rbp-88]
  mov rax, [rdx+8]
  mov rdx, [rbp-88]
  mov rax, [rdx+16]
  mov rdx, [rbp-88]
  mov rax, [rdx+24]
  mov rdx, [rbp-88]
  mov rax, [rdx+32]
  mov rax, 0
  jmp .L1251
  .L1250:
  cmp qword ptr [rbp-96], 9
  jne .L1252
  .L1250x:
  mov rdx, [rbp-88]
  mov rax, [rdx+8]
  mov rdx, [rbp-88]
  mov rax, [rdx+16]
  mov rdx, [rbp-88]
  mov rax, [rdx+24]
  mov rax, 0
  jmp .L1253
  .L1252:
  cmp qword ptr [rbp-96], 10
  jne .L1254
  .L1252x:
  mov rdx, [rbp-88]
  mov rax, [rdx+8]
  mov rdx, [rbp-88]
  mov rax, [rdx+16]
  mov rdx, [rbp-88]
  mov rax, [rdx+24]
  mov rax, 0
  jmp .L1255
  .L1254:
  cmp qword ptr [rbp-96], 11
  jne .L1256
  .L1254x:
  mov rdx, [rbp-88]
  mov rax, [rdx+8]
  mov rdx, [rbp-88]
  mov rax, [rdx+16]
  mov rdx, [rbp-88]
  mov rax, [rdx+24]
  mov rax, 0
  jmp .L1257
  .L1256:
  cmp qword ptr [rbp-96], 12
  jne .L1258
  .L1256x:
  mov rdx, [rbp-88]
  mov rax, [rdx+8]
  mov rdx, [rbp-88]
  mov rax, [rdx+16]
  mov rax, 0
  jmp .L1259
  .L1258:
  cmp qword ptr [rbp-96], 13
  jne .L1260
  .L1258x:
  mov rdx, [rbp-88]
  mov rax, [rdx+8]
  mov rdx, [rbp-88]
  mov rax, [rdx+16]
  mov rax, 0
  jmp .L1261
  .L1260:
  cmp qword ptr [rbp-96], 14
  jne .L1262
  .L1260x:
  mov rdx, [rbp-88]
  mov rax, [rdx+8]
  mov rdx, [rbp-88]
  mov rax, [rdx+16]
  mov rax, 0
  jmp .L1263
  .L1262:
  call rt_trap_impossible
  .L1263:
  .L1261:
  .L1259:
  .L1257:
  .L1255:
  .L1253:
  .L1251:
  .L1249:
  .L1247:
  .L1245:
  .L1243:
  .L1241:
  .L1239:
  .L1229:
  .L1227:
  jmp .L1225
  .L1224:
  call rt_trap_impossible
  .L1225:
  .L1223:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Measure_x46_unaryHofSpec
vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Measure_x46_unaryHofSpec:
  push rbp
  mov rbp, rsp
  sub rsp, 48
  mov qword ptr [rbp-8], 0
  mov rax, 1
  mov qword ptr [rbp-16], rax
  mov rax, 0
  mov qword ptr [rbp-24], rax
  mov rax, 1
  mov qword ptr [rbp-32], rax
  call rt_alloc32
  mov qword ptr [rbp-40], rax
  mov rax, [rbp-16]
  mov rdx, [rbp-40]
  mov qword ptr [rdx], rax
  mov rax, [rbp-24]
  mov rdx, [rbp-40]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-32]
  mov rdx, [rbp-40]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-40]
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Measure_x46_foldLHofSpec
vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Measure_x46_foldLHofSpec:
  push rbp
  mov rbp, rsp
  sub rsp, 48
  mov qword ptr [rbp-8], 0
  mov rax, 2
  mov qword ptr [rbp-16], rax
  mov rax, 1
  mov qword ptr [rbp-24], rax
  mov rax, 2
  mov qword ptr [rbp-32], rax
  call rt_alloc32
  mov qword ptr [rbp-40], rax
  mov rax, [rbp-16]
  mov rdx, [rbp-40]
  mov qword ptr [rdx], rax
  mov rax, [rbp-24]
  mov rdx, [rbp-40]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-32]
  mov rdx, [rbp-40]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-40]
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Measure_x46_foldRHofSpec
vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Measure_x46_foldRHofSpec:
  push rbp
  mov rbp, rsp
  sub rsp, 48
  mov qword ptr [rbp-8], 0
  mov rax, 2
  mov qword ptr [rbp-16], rax
  mov rax, 0
  mov qword ptr [rbp-24], rax
  mov rax, 2
  mov qword ptr [rbp-32], rax
  call rt_alloc32
  mov qword ptr [rbp-40], rax
  mov rax, [rbp-16]
  mov rdx, [rbp-40]
  mov qword ptr [rdx], rax
  mov rax, [rbp-24]
  mov rdx, [rbp-40]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-32]
  mov rdx, [rbp-40]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-40]
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Measure_x46_hofSpecIn
vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Measure_x46_hofSpecIn:
  push rbp
  mov rbp, rsp
  sub rsp, 272
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L1264:
  mov rax, [rbp-16]
  mov qword ptr [rbp-32], rax
  lea rax, [rip + .Llit_31]
  mov qword ptr [rbp-40], rax
  mov rdi, [rbp-32]
  mov rsi, [rbp-40]
  call rt_str_eq
  test rax, rax
  je .L1265
  mov rax, [rbp-24]
  mov qword ptr [rbp-48], rax
  lea rax, [rip + .Llit_32]
  mov qword ptr [rbp-56], rax
  mov rdi, [rbp-48]
  mov rsi, [rbp-56]
  call rt_str_eq
  test rax, rax
  je .L1267
  mov rax, 1
  jmp .L1268x
  .L1267:
  mov rax, [rbp-24]
  mov qword ptr [rbp-64], rax
  lea rax, [rip + .Llit_33]
  mov qword ptr [rbp-72], rax
  mov rdi, [rbp-64]
  mov rsi, [rbp-72]
  call rt_str_eq
  .L1268:
  test rax, rax
  je .L1269
  .L1268x:
  mov rax, 1
  jmp .L1270x
  .L1269:
  mov rax, [rbp-24]
  mov qword ptr [rbp-80], rax
  lea rax, [rip + .Llit_34]
  mov qword ptr [rbp-88], rax
  mov rdi, [rbp-80]
  mov rsi, [rbp-88]
  call rt_str_eq
  .L1270:
  test rax, rax
  je .L1271
  .L1270x:
  mov rax, 1
  jmp .L1272x
  .L1271:
  mov rax, [rbp-24]
  mov qword ptr [rbp-96], rax
  lea rax, [rip + .Llit_35]
  mov qword ptr [rbp-104], rax
  mov rdi, [rbp-96]
  mov rsi, [rbp-104]
  call rt_str_eq
  .L1272:
  test rax, rax
  je .L1273
  .L1272x:
  mov rax, [rip + rt_caf_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Measure_x46_unaryHofSpec]
  mov qword ptr [rbp-112], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-120], rax
  mov rdx, [rbp-120]
  mov qword ptr [rdx], 1
  mov rax, [rbp-112]
  mov rdx, [rbp-120]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-120]
  jmp .L1274
  .L1273:
  mov rax, [rbp-24]
  mov qword ptr [rbp-128], rax
  lea rax, [rip + .Llit_36]
  mov qword ptr [rbp-136], rax
  mov rdi, [rbp-128]
  mov rsi, [rbp-136]
  call rt_str_eq
  test rax, rax
  je .L1275
  mov rax, [rip + rt_caf_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Measure_x46_foldLHofSpec]
  mov qword ptr [rbp-144], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-152], rax
  mov rdx, [rbp-152]
  mov qword ptr [rdx], 1
  mov rax, [rbp-144]
  mov rdx, [rbp-152]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-152]
  jmp .L1276
  .L1275:
  mov rax, [rbp-24]
  mov qword ptr [rbp-160], rax
  lea rax, [rip + .Llit_37]
  mov qword ptr [rbp-168], rax
  mov rdi, [rbp-160]
  mov rsi, [rbp-168]
  call rt_str_eq
  test rax, rax
  je .L1277
  mov rax, [rip + rt_caf_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Measure_x46_foldRHofSpec]
  mov qword ptr [rbp-176], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-184], rax
  mov rdx, [rbp-184]
  mov qword ptr [rdx], 1
  mov rax, [rbp-176]
  mov rdx, [rbp-184]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-184]
  jmp .L1278
  .L1277:
  call rt_alloc16
  mov qword ptr [rbp-192], rax
  mov rdx, [rbp-192]
  mov qword ptr [rdx], 0
  mov rax, [rbp-192]
  .L1278:
  .L1276:
  .L1274:
  jmp .L1266
  .L1265:
  mov rax, [rbp-16]
  mov qword ptr [rbp-200], rax
  lea rax, [rip + .Llit_38]
  mov qword ptr [rbp-208], rax
  mov rdi, [rbp-200]
  mov rsi, [rbp-208]
  call rt_str_eq
  test rax, rax
  je .L1279
  mov rax, 1
  jmp .L1280x
  .L1279:
  mov rax, [rbp-16]
  mov qword ptr [rbp-216], rax
  lea rax, [rip + .Llit_39]
  mov qword ptr [rbp-224], rax
  mov rdi, [rbp-216]
  mov rsi, [rbp-224]
  call rt_str_eq
  .L1280:
  test rax, rax
  je .L1281
  .L1280x:
  mov rax, [rbp-24]
  mov qword ptr [rbp-232], rax
  lea rax, [rip + .Llit_40]
  mov qword ptr [rbp-240], rax
  mov rdi, [rbp-232]
  mov rsi, [rbp-240]
  call rt_str_eq
  test rax, rax
  je .L1283
  mov rax, [rip + rt_caf_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Measure_x46_unaryHofSpec]
  mov qword ptr [rbp-248], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-256], rax
  mov rdx, [rbp-256]
  mov qword ptr [rdx], 1
  mov rax, [rbp-248]
  mov rdx, [rbp-256]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-256]
  jmp .L1284
  .L1283:
  call rt_alloc16
  mov qword ptr [rbp-264], rax
  mov rdx, [rbp-264]
  mov qword ptr [rdx], 0
  mov rax, [rbp-264]
  .L1284:
  jmp .L1282
  .L1281:
  call rt_alloc16
  mov qword ptr [rbp-272], rax
  mov rdx, [rbp-272]
  mov qword ptr [rdx], 0
  mov rax, [rbp-272]
  .L1282:
  .L1266:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Measure_x46_hofSpecOf
vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Measure_x46_hofSpecOf:
  push rbp
  mov rbp, rsp
  sub rsp, 64
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L1285:
  mov rdi, [rbp-16]
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Name_x46_splitGlobalKey
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-32], rax
  cmp qword ptr [rbp-32], 1
  jne .L1286
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov qword ptr [rbp-40], rax
  mov rdi, [rbp-40]
  call vuna_Base_x46_Data_x46_Pair_x46_firstOf
  mov qword ptr [rbp-48], rax
  mov rdi, [rbp-40]
  call vuna_Base_x46_Data_x46_Pair_x46_secondOf
  mov qword ptr [rbp-56], rax
  mov rdi, [rbp-48]
  mov rsi, [rbp-56]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Measure_x46_hofSpecIn
  .L1286:
  cmp qword ptr [rbp-32], 0
  jne .L1288
  .L1286x:
  call rt_alloc16
  mov qword ptr [rbp-64], rax
  mov rdx, [rbp-64]
  mov qword ptr [rdx], 0
  mov rax, [rbp-64]
  jmp .L1289
  .L1288:
  call rt_trap_impossible
  .L1289:
  .L1287:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Measure_x46_nthName
vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Measure_x46_nthName:
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 80
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-16], rdi
  mov rbx, rsi
  .L1290:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 1
  jne .L1291
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-48], rax
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-56], rax
  test rbx, rbx
  jg .L1293
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-64], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-72], rax
  mov rdx, [rbp-72]
  mov qword ptr [rdx], 1
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov rdx, [rbp-72]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-72]
  mov qword ptr [rbp-72], 0
  jmp .L1294
  .L1293:
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-16], rax
  sub rbx, 1
  jmp .L1290
  .L1294:
  jmp .L1292
  .L1291:
  cmp qword ptr [rbp-40], 0
  jne .L1295
  .L1291x:
  call rt_alloc16
  mov qword ptr [rbp-80], rax
  mov rdx, [rbp-80]
  mov qword ptr [rdx], 0
  mov rax, [rbp-80]
  mov qword ptr [rbp-80], 0
  jmp .L1296
  .L1295:
  call rt_trap_impossible
  .L1296:
  .L1292:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Measure_x46_peelLam
vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Measure_x46_peelLam:
  push rbp
  mov rbp, rsp
  sub rsp, 336
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-336], 0
  mov qword ptr [rbp-224], 0
  mov qword ptr [rbp-192], 0
  mov qword ptr [rbp-112], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L1297:
  mov rax, [rbp-16]
  test rax, rax
  jg .L1298
  call rt_alloc16
  mov qword ptr [rbp-32], rax
  mov rdx, [rbp-32]
  mov qword ptr [rdx], 0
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
  mov rdx, [rbp-56]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-64], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-72], rax
  mov rdx, [rbp-72]
  mov qword ptr [rdx], 1
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov rdx, [rbp-72]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-72]
  mov qword ptr [rbp-72], 0
  jmp .L1299
  .L1298:
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-80], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-88], rax
  cmp qword ptr [rbp-88], 3
  jne .L1300
  mov rdx, [rbp-80]
  mov rax, [rdx+8]
  mov qword ptr [rbp-96], rax
  mov rdx, [rbp-80]
  mov rax, [rdx+16]
  mov qword ptr [rbp-104], rax
  mov rdx, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov rax, [rdx+24]
  mov rdi, [rbp-96]
  call vuna_Base_x46_Data_x46_List_x46_length
  mov qword ptr [rbp-120], rax
  mov rdi, [rbp-120]
  mov qword ptr [rbp-120], 0
  call rt_nat_to_int
  mov qword ptr [rbp-128], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-136], rax
  mov rdi, [rbp-128]
  mov rsi, [rbp-136]
  call rt_gt_int
  test rax, rax
  je .L1302
  call rt_alloc16
  mov qword ptr [rbp-144], rax
  mov rdx, [rbp-144]
  mov qword ptr [rdx], 0
  mov rax, [rbp-144]
  mov qword ptr [rbp-144], 0
  jmp .L1303
  .L1302:
  mov rax, [rbp-16]
  mov qword ptr [rbp-152], rax
  mov rdi, [rbp-96]
  call vuna_Base_x46_Data_x46_List_x46_length
  mov qword ptr [rbp-160], rax
  mov rdi, [rbp-160]
  mov qword ptr [rbp-160], 0
  call rt_nat_to_int
  mov qword ptr [rbp-168], rax
  mov rdi, [rbp-152]
  mov rsi, [rbp-168]
  call rt_sub
  mov qword ptr [rbp-176], rax
  mov rax, [rbp-104]
  mov qword ptr [rbp-104], 0
  mov qword ptr [rbp-184], rax
  mov rdi, [rbp-176]
  mov rsi, [rbp-184]
  mov qword ptr [rbp-184], 0
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Measure_x46_peelLam
  mov qword ptr [rbp-200], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-208], rax
  cmp qword ptr [rbp-208], 0
  jne .L1304
  call rt_alloc16
  mov qword ptr [rbp-216], rax
  mov rdx, [rbp-216]
  mov qword ptr [rdx], 0
  mov rax, [rbp-216]
  mov qword ptr [rbp-216], 0
  jmp .L1305
  .L1304:
  cmp qword ptr [rbp-208], 1
  jne .L1306
  .L1304x:
  mov rdx, [rbp-200]
  mov qword ptr [rbp-200], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-232], rax
  mov rdx, [rbp-232]
  mov rax, [rdx]
  mov qword ptr [rbp-240], rax
  mov rdx, [rbp-232]
  mov qword ptr [rbp-232], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-248], rax
  lea rax, [rip + vuna_static_vuna_gv_Base_x46_Data_x46_Pair_x46_firstOf_1]
  mov qword ptr [rbp-256], rax
  mov rax, [rbp-96]
  mov qword ptr [rbp-96], 0
  mov qword ptr [rbp-264], rax
  mov rdi, [rbp-256]
  mov qword ptr [rbp-256], 0
  mov rsi, [rbp-264]
  mov qword ptr [rbp-264], 0
  call vuna_Base_x46_Data_x46_List_x46_map
  mov qword ptr [rbp-272], rax
  mov rax, [rbp-240]
  mov qword ptr [rbp-240], 0
  mov qword ptr [rbp-280], rax
  mov rdi, [rbp-272]
  mov qword ptr [rbp-272], 0
  mov rsi, [rbp-280]
  mov qword ptr [rbp-280], 0
  call vuna_Base_x46_Data_x46_List_x46_append
  mov qword ptr [rbp-288], rax
  mov rax, [rbp-248]
  mov qword ptr [rbp-248], 0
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
  mov rdx, [rbp-304]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-304]
  mov qword ptr [rbp-304], 0
  mov qword ptr [rbp-312], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-320], rax
  mov rdx, [rbp-320]
  mov qword ptr [rdx], 1
  mov rax, [rbp-312]
  mov qword ptr [rbp-312], 0
  mov rdx, [rbp-320]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-320]
  mov qword ptr [rbp-320], 0
  jmp .L1307
  .L1306:
  call rt_trap_impossible
  .L1307:
  .L1305:
  .L1303:
  jmp .L1301
  .L1300:
  call rt_alloc16
  mov qword ptr [rbp-328], rax
  mov rdx, [rbp-328]
  mov qword ptr [rdx], 0
  mov rax, [rbp-328]
  .L1301:
  .L1299:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Measure_x46_hofLambdaCall
vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Measure_x46_hofLambdaCall:
  push rbp
  mov rbp, rsp
  sub rsp, 384
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L1308:
  mov rax, [rbp-24]
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 1
  jne .L1309
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-48], rax
  mov rdx, [rbp-32]
  mov rax, [rdx+16]
  mov qword ptr [rbp-56], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-64], rax
  mov rdx, [rbp-64]
  mov rax, [rdx]
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-80], rax
  mov rdi, [rbp-72]
  mov rsi, [rbp-80]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Measure_x46_peelLam
  mov qword ptr [rbp-96], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-104], rax
  cmp qword ptr [rbp-104], 0
  jne .L1311
  call rt_alloc16
  mov qword ptr [rbp-112], rax
  mov rdx, [rbp-112]
  mov qword ptr [rdx], 0
  mov rax, [rbp-112]
  jmp .L1312
  .L1311:
  cmp qword ptr [rbp-104], 1
  jne .L1313
  .L1311x:
  mov rdx, [rbp-96]
  mov rax, [rdx+8]
  mov qword ptr [rbp-128], rax
  mov rdx, [rbp-128]
  mov rax, [rdx]
  mov qword ptr [rbp-136], rax
  mov rdx, [rbp-128]
  mov rax, [rdx+8]
  mov qword ptr [rbp-144], rax
  mov rdi, [rbp-56]
  call vuna_Base_x46_Data_x46_List_x46_length
  mov qword ptr [rbp-152], rax
  mov rdi, [rbp-152]
  call rt_nat_to_int
  mov qword ptr [rbp-160], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-168], rax
  mov rdx, [rbp-168]
  mov rax, [rdx+16]
  mov qword ptr [rbp-176], rax
  mov rdi, [rbp-160]
  mov rsi, [rbp-176]
  call rt_eq_int
  test rax, rax
  je .L1315
  mov rax, [rbp-56]
  mov qword ptr [rbp-184], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-192], rax
  mov rdx, [rbp-192]
  mov rax, [rdx+16]
  mov qword ptr [rbp-200], rax
  mov rax, 1
  mov qword ptr [rbp-208], rax
  mov rdi, [rbp-200]
  mov rsi, [rbp-208]
  call rt_sub
  mov qword ptr [rbp-216], rax
  mov rdi, [rbp-184]
  mov rsi, [rbp-216]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Measure_x46_nthExpr
  mov qword ptr [rbp-224], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-232], rax
  cmp qword ptr [rbp-232], 1
  jne .L1317
  mov rdx, [rbp-224]
  mov rax, [rdx+8]
  mov qword ptr [rbp-240], rax
  mov rax, [rbp-136]
  mov qword ptr [rbp-248], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-256], rax
  mov rdx, [rbp-256]
  mov rax, [rdx+8]
  mov qword ptr [rbp-264], rax
  mov rdi, [rbp-248]
  mov rsi, [rbp-264]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Measure_x46_nthName
  mov qword ptr [rbp-272], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-280], rax
  cmp qword ptr [rbp-280], 1
  jne .L1319
  mov rdx, [rbp-272]
  mov rax, [rdx+8]
  mov qword ptr [rbp-296], rax
  mov rax, [rbp-240]
  mov qword ptr [rbp-304], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-312], rax
  mov rax, [rbp-144]
  mov qword ptr [rbp-320], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-328], rax
  mov rax, [rbp-296]
  mov rdx, [rbp-328]
  mov qword ptr [rdx], rax
  mov rax, [rbp-304]
  mov rdx, [rbp-328]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-312]
  mov rdx, [rbp-328]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-320]
  mov rdx, [rbp-328]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-328]
  mov qword ptr [rbp-336], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-344], rax
  mov rdx, [rbp-344]
  mov qword ptr [rdx], 1
  mov rax, [rbp-336]
  mov rdx, [rbp-344]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-344]
  jmp .L1320
  .L1319:
  cmp qword ptr [rbp-280], 0
  jne .L1321
  .L1319x:
  call rt_alloc16
  mov qword ptr [rbp-352], rax
  mov rdx, [rbp-352]
  mov qword ptr [rdx], 0
  mov rax, [rbp-352]
  jmp .L1322
  .L1321:
  call rt_trap_impossible
  .L1322:
  .L1320:
  jmp .L1318
  .L1317:
  cmp qword ptr [rbp-232], 0
  jne .L1323
  .L1317x:
  call rt_alloc16
  mov qword ptr [rbp-360], rax
  mov rdx, [rbp-360]
  mov qword ptr [rdx], 0
  mov rax, [rbp-360]
  jmp .L1324
  .L1323:
  call rt_trap_impossible
  .L1324:
  .L1318:
  jmp .L1316
  .L1315:
  call rt_alloc16
  mov qword ptr [rbp-368], rax
  mov rdx, [rbp-368]
  mov qword ptr [rdx], 0
  mov rax, [rbp-368]
  .L1316:
  jmp .L1314
  .L1313:
  call rt_trap_impossible
  .L1314:
  .L1312:
  jmp .L1310
  .L1309:
  call rt_alloc16
  mov qword ptr [rbp-376], rax
  mov rdx, [rbp-376]
  mov qword ptr [rdx], 0
  mov rax, [rbp-376]
  .L1310:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Measure_x46_extendElemSizes
vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Measure_x46_extendElemSizes:
  push rbp
  mov rbp, rsp
  sub rsp, 288
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  .L1325:
  mov rax, [rbp-24]
  mov qword ptr [rbp-40], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-48], rax
  cmp qword ptr [rbp-48], 0
  jne .L1326
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov qword ptr [rbp-56], rax
  mov rdx, [rbp-40]
  mov rax, [rdx+16]
  mov rdi, [rbp-56]
  mov rsi, [rbp-16]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Measure_x46_sizeOfVarStrict
  mov qword ptr [rbp-72], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-80], rax
  cmp qword ptr [rbp-80], 1
  jne .L1328
  mov rdx, [rbp-72]
  mov rax, [rdx+8]
  mov qword ptr [rbp-104], rax
  mov rdx, [rbp-104]
  mov rax, [rdx]
  mov qword ptr [rbp-112], rax
  mov rdx, [rbp-104]
  mov rax, [rdx+8]
  mov qword ptr [rbp-128], rax
  mov rdx, [rbp-128]
  mov rax, [rdx]
  mov qword ptr [rbp-136], rax
  mov rdx, [rbp-128]
  mov rax, [rdx+8]
  mov qword ptr [rbp-144], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-152], rax
  mov rax, [rbp-112]
  mov qword ptr [rbp-160], rax
  mov rax, [rbp-136]
  add rax, 1
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-168], rax
  mov rax, [rbp-144]
  mov qword ptr [rbp-176], rax
  mov rax, 0
  mov qword ptr [rbp-184], rax
  call rt_alloc16
  mov qword ptr [rbp-192], rax
  mov rdx, [rbp-192]
  mov qword ptr [rdx], 0
  mov rax, [rbp-192]
  mov qword ptr [rbp-200], rax
  call rt_alloc32
  mov qword ptr [rbp-208], rax
  mov rdx, [rbp-208]
  mov qword ptr [rdx], 1
  mov rax, [rbp-184]
  mov rdx, [rbp-208]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-200]
  mov rdx, [rbp-208]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-208]
  mov qword ptr [rbp-216], rax
  mov rdi, [rbp-176]
  mov rsi, [rbp-216]
  call vuna_Base_x46_Data_x46_List_x46_append
  mov qword ptr [rbp-224], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-232], rax
  mov rax, [rbp-168]
  mov rdx, [rbp-232]
  mov qword ptr [rdx], rax
  mov rax, [rbp-224]
  mov rdx, [rbp-232]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-232]
  mov qword ptr [rbp-240], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-248], rax
  mov rax, [rbp-160]
  mov rdx, [rbp-248]
  mov qword ptr [rdx], rax
  mov rax, [rbp-240]
  mov rdx, [rbp-248]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-248]
  mov qword ptr [rbp-256], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-264], rax
  mov rax, [rbp-152]
  mov rdx, [rbp-264]
  mov qword ptr [rdx], rax
  mov rax, [rbp-256]
  mov rdx, [rbp-264]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-264]
  mov qword ptr [rbp-272], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-280], rax
  call rt_alloc32
  mov qword ptr [rbp-288], rax
  mov rdx, [rbp-288]
  mov qword ptr [rdx], 1
  mov rax, [rbp-272]
  mov rdx, [rbp-288]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-280]
  mov rdx, [rbp-288]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-288]
  jmp .L1329
  .L1328:
  cmp qword ptr [rbp-80], 0
  jne .L1330
  .L1328x:
  mov rax, [rbp-16]
  jmp .L1331
  .L1330:
  call rt_trap_impossible
  .L1331:
  .L1329:
  jmp .L1327
  .L1326:
  mov rax, [rbp-16]
  .L1327:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Measure_x46_edgeStrictGo
vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Measure_x46_edgeStrictGo:
  push rbx
  push r12
  push rbp
  mov rbp, rsp
  sub rsp, 160
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-160], 0
  mov qword ptr [rbp-104], 0
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  mov r12, rcx
  mov rbx, r8
  .L1332:
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-56], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-64], rax
  cmp qword ptr [rbp-64], 1
  jne .L1333
  mov rdx, [rbp-56]
  mov rax, [rdx+8]
  mov qword ptr [rbp-72], rax
  mov rdx, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-80], rax
  mov rax, [rbp-72]
  mov qword ptr [rbp-88], rax
  mov rdx, [rbp-88]
  mov rax, [rdx]
  mov qword ptr [rbp-96], rax
  mov rdx, [rbp-88]
  mov rax, [rdx+8]
  mov rax, [rbp-96]
  mov qword ptr [rbp-112], rax
  mov rdx, [rbp-112]
  mov rax, [rdx]
  mov qword ptr [rbp-120], rax
  mov rdx, [rbp-112]
  mov rax, [rdx+8]
  mov qword ptr [rbp-128], rax
  mov rax, [rbp-120]
  mov qword ptr [rbp-136], rax
  mov rdx, [rbp-136]
  mov rax, [rdx]
  mov qword ptr [rbp-144], rax
  mov rdx, [rbp-136]
  mov rax, [rdx+8]
  mov qword ptr [rbp-152], rax
  mov rdi, [rbp-144]
  mov rsi, [rbp-16]
  call rt_str_eq
  test rax, rax
  je .L1335
  mov rdi, [rbp-152]
  mov qword ptr [rbp-152], 0
  mov rsi, [rbp-24]
  call rt_str_eq
  test rax, rax
  je .L1337
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], rax
  mov rax, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov qword ptr [rbp-32], rax
  mov r12, 1
  mov rax, [rbp-128]
  test rax, rax
  jle .L1339
  mov rax, rbx
  jmp .L1340
  .L1339:
  mov rax, 0
  .L1340:
  mov rbx, rax
  jmp .L1332
  .L1337:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], rax
  mov rax, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov qword ptr [rbp-32], rax
  jmp .L1332
  .L1335:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], rax
  mov rax, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov qword ptr [rbp-32], rax
  jmp .L1332
  .L1336:
  jmp .L1334
  .L1333:
  cmp qword ptr [rbp-64], 0
  jne .L1341
  .L1333x:
  test r12, r12
  je .L1343
  mov rax, rbx
  jmp .L1344
  .L1343:
  mov rax, 0
  .L1344:
  jmp .L1342
  .L1341:
  call rt_trap_impossible
  .L1342:
  .L1334:
  mov rsp, rbp
  pop rbp
  pop r12
  pop rbx
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Measure_x46_edgeStrict
vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Measure_x46_edgeStrict:
  push rbp
  mov rbp, rsp
  sub rsp, 80
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  .L1345:
  mov rax, [rbp-16]
  mov qword ptr [rbp-40], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-48], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-56], rax
  mov rax, 0
  mov qword ptr [rbp-64], rax
  mov rax, 1
  mov qword ptr [rbp-72], rax
  mov rdi, [rbp-40]
  mov rsi, [rbp-48]
  mov rdx, [rbp-56]
  mov rcx, [rbp-64]
  mov r8, [rbp-72]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Measure_x46_edgeStrictGo
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Measure_x46_edgeTargetsGo
vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Measure_x46_edgeTargetsGo:
  push rbp
  mov rbp, rsp
  sub rsp, 160
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-104], 0
  mov qword ptr [rbp-80], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L1346:
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 1
  jne .L1347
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
  mov rax, [rbp-72]
  mov qword ptr [rbp-88], rax
  mov rdx, [rbp-88]
  mov rax, [rdx]
  mov qword ptr [rbp-96], rax
  mov rdx, [rbp-88]
  mov rax, [rdx+8]
  mov rax, [rbp-96]
  mov qword ptr [rbp-112], rax
  mov rdx, [rbp-112]
  mov rax, [rdx]
  mov qword ptr [rbp-120], rax
  mov rdx, [rbp-112]
  mov rax, [rdx+8]
  mov qword ptr [rbp-128], rax
  mov rdi, [rbp-120]
  mov rsi, [rbp-16]
  call rt_str_eq
  test rax, rax
  je .L1349
  mov rax, [rbp-128]
  mov qword ptr [rbp-128], 0
  mov qword ptr [rbp-136], rax
  mov rdi, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov rsi, [rbp-56]
  mov qword ptr [rbp-56], 0
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Measure_x46_edgeTargetsGo
  mov qword ptr [rbp-144], rax
  call rt_alloc32
  mov qword ptr [rbp-152], rax
  mov rdx, [rbp-152]
  mov qword ptr [rdx], 1
  mov rax, [rbp-136]
  mov qword ptr [rbp-136], 0
  mov rdx, [rbp-152]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-144]
  mov qword ptr [rbp-144], 0
  mov rdx, [rbp-152]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-152]
  mov qword ptr [rbp-152], 0
  jmp .L1350
  .L1349:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-24], rax
  jmp .L1346
  .L1350:
  jmp .L1348
  .L1347:
  cmp qword ptr [rbp-40], 0
  jne .L1351
  .L1347x:
  call rt_alloc16
  mov qword ptr [rbp-160], rax
  mov rdx, [rbp-160]
  mov qword ptr [rdx], 0
  mov rax, [rbp-160]
  mov qword ptr [rbp-160], 0
  jmp .L1352
  .L1351:
  call rt_trap_impossible
  .L1352:
  .L1348:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Measure_x46_edgeTargets
vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Measure_x46_edgeTargets:
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .p2align 4
  .L1353:
  mov rdi, [rbp-16]
  mov rsi, [rbp-24]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Measure_x46_edgeTargetsGo
  mov qword ptr [rbp-32], rax
  mov rdi, [rbp-32]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Measure_x46_dedup
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Measure_x46_weakAdjGo
vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Measure_x46_weakAdjGo:
  push rbp
  mov rbp, rsp
  sub rsp, 112
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-112], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  mov qword ptr [rbp-40], rcx
  .L1354:
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-48], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-56], rax
  cmp qword ptr [rbp-56], 1
  jne .L1355
  mov rdx, [rbp-48]
  mov rax, [rdx+8]
  mov qword ptr [rbp-64], rax
  mov rdx, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-72], rax
  mov rdi, [rbp-32]
  mov rsi, [rbp-64]
  mov rdx, [rbp-24]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Measure_x46_edgeStrict
  test rax, rax
  je .L1357
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], rax
  mov rax, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov qword ptr [rbp-40], rax
  jmp .L1354
  .L1357:
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-80], rax
  mov rdi, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov rsi, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rcx, [rbp-72]
  mov qword ptr [rbp-72], 0
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Measure_x46_weakAdjGo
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
  .L1358:
  jmp .L1356
  .L1355:
  cmp qword ptr [rbp-56], 0
  jne .L1359
  .L1355x:
  call rt_alloc16
  mov qword ptr [rbp-104], rax
  mov rdx, [rbp-104]
  mov qword ptr [rdx], 0
  mov rax, [rbp-104]
  mov qword ptr [rbp-104], 0
  jmp .L1360
  .L1359:
  call rt_trap_impossible
  .L1360:
  .L1356:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Measure_x46_weakAdj
vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Measure_x46_weakAdj:
  push rbp
  mov rbp, rsp
  sub rsp, 64
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  .L1361:
  mov rax, [rbp-16]
  mov qword ptr [rbp-40], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-48], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-56], rax
  mov rdi, [rbp-32]
  mov rsi, [rbp-24]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Measure_x46_edgeTargets
  mov qword ptr [rbp-64], rax
  mov rdi, [rbp-40]
  mov rsi, [rbp-48]
  mov rdx, [rbp-56]
  mov rcx, [rbp-64]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Measure_x46_weakAdjGo
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Measure_x46_weakReachBound
vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Measure_x46_weakReachBound:
  mov rax, 100000
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Measure_x46_weakReachFuel
vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Measure_x46_weakReachFuel:
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 256
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], 0
  mov rbx, rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  mov qword ptr [rbp-40], rcx
  mov qword ptr [rbp-48], r8
  mov qword ptr [rbp-56], r9
  .L1362:
  test rbx, rbx
  jg .L1363
  .L1362x:
  mov rax, 1
  mov qword ptr [rbp-64], rax
  lea rax, [rip + .Llit_41]
  mov qword ptr [rbp-72], rax
  mov rdi, [rip + rt_caf_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Measure_x46_weakReachBound]
  call rt_str_from_int
  mov rsi, rax
  mov rdi, [rbp-72]
  mov qword ptr [rbp-72], 0
  call rt_str_concat
  mov qword ptr [rbp-72], rax
  lea rax, [rip + .Llit_42]
  mov rsi, rax
  mov rdi, [rbp-72]
  mov qword ptr [rbp-72], 0
  call rt_str_concat
  mov qword ptr [rbp-72], rax
  mov qword ptr [rbp-80], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-88], rax
  mov rdx, [rbp-88]
  mov qword ptr [rdx], 1
  mov rax, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov rdx, [rbp-88]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov qword ptr [rbp-96], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-104], rax
  mov rax, [rbp-64]
  mov rdx, [rbp-104]
  mov qword ptr [rdx], rax
  mov rax, [rbp-96]
  mov qword ptr [rbp-96], 0
  mov rdx, [rbp-104]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-104]
  mov qword ptr [rbp-104], 0
  jmp .L1364
  .L1363:
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-112], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-120], rax
  cmp qword ptr [rbp-120], 0
  jne .L1365
  mov rax, 0
  mov qword ptr [rbp-128], rax
  call rt_alloc16
  mov qword ptr [rbp-136], rax
  mov rdx, [rbp-136]
  mov qword ptr [rdx], 0
  mov rax, [rbp-136]
  mov qword ptr [rbp-136], 0
  mov qword ptr [rbp-144], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-152], rax
  mov rax, [rbp-128]
  mov rdx, [rbp-152]
  mov qword ptr [rdx], rax
  mov rax, [rbp-144]
  mov qword ptr [rbp-144], 0
  mov rdx, [rbp-152]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-152]
  mov qword ptr [rbp-152], 0
  jmp .L1366
  .L1365:
  cmp qword ptr [rbp-120], 1
  jne .L1367
  .L1365x:
  mov rdx, [rbp-112]
  mov rax, [rdx+8]
  mov qword ptr [rbp-160], rax
  mov rdx, [rbp-112]
  mov qword ptr [rbp-112], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-168], rax
  mov rdi, [rbp-160]
  mov rsi, [rbp-40]
  call rt_str_eq
  test rax, rax
  je .L1369
  mov rax, 1
  mov qword ptr [rbp-176], rax
  call rt_alloc16
  mov qword ptr [rbp-184], rax
  mov rdx, [rbp-184]
  mov qword ptr [rdx], 0
  mov rax, [rbp-184]
  mov qword ptr [rbp-184], 0
  mov qword ptr [rbp-192], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-200], rax
  mov rax, [rbp-176]
  mov rdx, [rbp-200]
  mov qword ptr [rdx], rax
  mov rax, [rbp-192]
  mov qword ptr [rbp-192], 0
  mov rdx, [rbp-200]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-200]
  mov qword ptr [rbp-200], 0
  jmp .L1370
  .L1369:
  mov rdi, [rbp-160]
  mov rsi, [rbp-56]
  call vuna_Base_x46_Data_x46_List_x46_memName
  test rax, rax
  je .L1371
  sub rbx, 1
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], rax
  mov rax, [rbp-168]
  mov qword ptr [rbp-168], 0
  mov qword ptr [rbp-48], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], rax
  jmp .L1362
  .L1371:
  sub rbx, 1
  mov rax, [rbp-24]
  mov qword ptr [rbp-208], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-216], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], rax
  mov rax, [rbp-168]
  mov qword ptr [rbp-168], 0
  mov qword ptr [rbp-224], rax
  mov rdi, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rsi, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rdx, [rbp-160]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Measure_x46_weakAdj
  mov qword ptr [rbp-232], rax
  mov rdi, [rbp-224]
  mov rsi, [rbp-232]
  call vuna_Base_x46_Data_x46_List_x46_append
  mov qword ptr [rbp-48], rax
  mov rax, [rbp-160]
  mov qword ptr [rbp-240], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-248], rax
  call rt_alloc32
  mov qword ptr [rbp-256], rax
  mov rdx, [rbp-256]
  mov qword ptr [rdx], 1
  mov rax, [rbp-240]
  mov rdx, [rbp-256]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-248]
  mov rdx, [rbp-256]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-256]
  mov qword ptr [rbp-56], rax
  mov rax, [rbp-208]
  mov qword ptr [rbp-24], rax
  mov rax, [rbp-216]
  mov qword ptr [rbp-32], rax
  jmp .L1362
  .L1370:
  jmp .L1368
  .L1367:
  call rt_trap_impossible
  .L1368:
  .L1366:
  .L1364:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Measure_x46_weakReach
vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Measure_x46_weakReach:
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
  .L1373:
  mov rdi, [rip + rt_caf_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Measure_x46_weakReachBound]
  mov rsi, [rbp-16]
  mov rdx, [rbp-24]
  mov rcx, [rbp-32]
  mov r8, [rbp-40]
  mov r9, [rbp-48]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Measure_x46_weakReachFuel
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Measure_x46_hasWeakCycleGo
vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Measure_x46_hasWeakCycleGo:
  push rbp
  mov rbp, rsp
  sub rsp, 304
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-200], 0
  mov qword ptr [rbp-144], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  .L1374:
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-40], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-48], rax
  cmp qword ptr [rbp-48], 1
  jne .L1375
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov qword ptr [rbp-56], rax
  mov rdx, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-64], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-80], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-88], rax
  mov rdi, [rbp-16]
  mov rsi, [rbp-24]
  mov rdx, [rbp-56]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Measure_x46_weakAdj
  mov qword ptr [rbp-96], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-104], rax
  call rt_alloc16
  mov qword ptr [rbp-112], rax
  mov rdx, [rbp-112]
  mov qword ptr [rdx], 0
  mov rax, [rbp-112]
  mov qword ptr [rbp-112], 0
  mov qword ptr [rbp-120], rax
  call rt_alloc32
  mov qword ptr [rbp-128], rax
  mov rdx, [rbp-128]
  mov qword ptr [rdx], 1
  mov rax, [rbp-104]
  mov qword ptr [rbp-104], 0
  mov rdx, [rbp-128]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-120]
  mov qword ptr [rbp-120], 0
  mov rdx, [rbp-128]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-128]
  mov qword ptr [rbp-128], 0
  mov qword ptr [rbp-136], rax
  mov rdi, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov rsi, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov rdx, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov rcx, [rbp-96]
  mov qword ptr [rbp-96], 0
  mov r8, [rbp-136]
  mov qword ptr [rbp-136], 0
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Measure_x46_weakReach
  mov qword ptr [rbp-152], rax
  mov rdx, [rbp-152]
  mov rax, [rdx]
  mov qword ptr [rbp-160], rax
  mov rdx, [rbp-152]
  mov qword ptr [rbp-152], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-168], rax
  mov rax, [rbp-160]
  mov qword ptr [rbp-160], 0
  test rax, rax
  je .L1377
  mov rax, 1
  mov qword ptr [rbp-176], rax
  mov rax, [rbp-168]
  mov qword ptr [rbp-168], 0
  mov qword ptr [rbp-184], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-192], rax
  mov rax, [rbp-176]
  mov rdx, [rbp-192]
  mov qword ptr [rdx], rax
  mov rax, [rbp-184]
  mov qword ptr [rbp-184], 0
  mov rdx, [rbp-192]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-192]
  mov qword ptr [rbp-192], 0
  jmp .L1378
  .L1377:
  mov rdi, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov rsi, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rdx, [rbp-64]
  mov qword ptr [rbp-64], 0
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Measure_x46_hasWeakCycleGo
  mov qword ptr [rbp-208], rax
  mov rdx, [rbp-208]
  mov rax, [rdx]
  mov qword ptr [rbp-216], rax
  mov rdx, [rbp-208]
  mov qword ptr [rbp-208], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-224], rax
  mov rax, [rbp-216]
  mov qword ptr [rbp-216], 0
  test rax, rax
  je .L1379
  mov rax, 1
  mov qword ptr [rbp-232], rax
  mov rax, [rbp-224]
  mov qword ptr [rbp-224], 0
  mov qword ptr [rbp-240], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-248], rax
  mov rax, [rbp-232]
  mov rdx, [rbp-248]
  mov qword ptr [rdx], rax
  mov rax, [rbp-240]
  mov qword ptr [rbp-240], 0
  mov rdx, [rbp-248]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-248]
  mov qword ptr [rbp-248], 0
  jmp .L1380
  .L1379:
  mov rax, 0
  mov qword ptr [rbp-256], rax
  mov rdi, [rbp-168]
  mov qword ptr [rbp-168], 0
  mov rsi, [rbp-224]
  mov qword ptr [rbp-224], 0
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Measure_x46_mergeGiveUp
  mov qword ptr [rbp-264], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-272], rax
  mov rax, [rbp-256]
  mov rdx, [rbp-272]
  mov qword ptr [rdx], rax
  mov rax, [rbp-264]
  mov qword ptr [rbp-264], 0
  mov rdx, [rbp-272]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-272]
  .L1380:
  .L1378:
  jmp .L1376
  .L1375:
  cmp qword ptr [rbp-48], 0
  jne .L1381
  .L1375x:
  mov rax, 0
  mov qword ptr [rbp-280], rax
  call rt_alloc16
  mov qword ptr [rbp-288], rax
  mov rdx, [rbp-288]
  mov qword ptr [rdx], 0
  mov rax, [rbp-288]
  mov qword ptr [rbp-288], 0
  mov qword ptr [rbp-296], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-304], rax
  mov rax, [rbp-280]
  mov rdx, [rbp-304]
  mov qword ptr [rdx], rax
  mov rax, [rbp-296]
  mov qword ptr [rbp-296], 0
  mov rdx, [rbp-304]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-304]
  mov qword ptr [rbp-304], 0
  jmp .L1382
  .L1381:
  call rt_trap_impossible
  .L1382:
  .L1376:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Measure_x46_hasWeakCycle
vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Measure_x46_hasWeakCycle:
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .p2align 4
  .L1383:
  mov rdi, [rbp-16]
  mov rsi, [rbp-24]
  mov rdx, [rbp-16]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Measure_x46_hasWeakCycleGo
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Measure_x46_relEqual
vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Measure_x46_relEqual:
  mov rax, 0
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Measure_x46_relOfArg
vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Measure_x46_relOfArg:
  push rbp
  mov rbp, rsp
  sub rsp, 576
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  mov qword ptr [rbp-40], rcx
  mov qword ptr [rbp-48], r8
  mov qword ptr [rbp-56], r9
  mov rax, [rbp+16]
  mov qword ptr [rbp-64], rax
  mov rax, [rbp+24]
  mov qword ptr [rbp-72], rax
  .L1384:
  mov rax, [rbp-24]
  mov qword ptr [rbp-80], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-88], rax
  cmp qword ptr [rbp-88], 4
  jne .L1385
  mov rdx, [rbp-80]
  mov rax, [rdx+8]
  mov qword ptr [rbp-96], rax
  mov rdx, [rbp-80]
  mov rax, [rdx+16]
  mov qword ptr [rbp-104], rax
  mov rdx, [rbp-80]
  mov rax, [rdx+24]
  mov rax, [rbp-96]
  mov qword ptr [rbp-120], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-128], rax
  cmp qword ptr [rbp-128], 0
  jne .L1387
  mov rdx, [rbp-120]
  mov rax, [rdx+8]
  mov qword ptr [rbp-136], rax
  mov rdx, [rbp-120]
  mov rax, [rdx+16]
  mov rdi, [rbp-136]
  mov rsi, [rbp-40]
  call vuna_Base_x46_Data_x46_List_x46_memName
  test rax, rax
  je .L1389
  mov rdi, [rbp-16]
  mov rsi, [rbp-104]
  mov rdx, [rbp-32]
  mov rcx, 0
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Measure_x46_findWrapField
  mov qword ptr [rbp-152], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-160], rax
  cmp qword ptr [rbp-160], 1
  jne .L1391
  mov rdx, [rbp-152]
  mov rax, [rdx+8]
  mov qword ptr [rbp-176], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-184], rax
  mov rdx, [rbp-184]
  mov qword ptr [rdx], 1
  mov rax, [rbp-176]
  mov rdx, [rbp-184]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-184]
  jmp .L1392
  .L1391:
  cmp qword ptr [rbp-160], 0
  jne .L1393
  .L1391x:
  mov rdi, [rbp-16]
  mov rsi, [rbp-104]
  mov rdx, [rbp-32]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Measure_x46_sameCtorApp
  test rax, rax
  je .L1395
  mov rax, [rip + rt_caf_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Measure_x46_relEqual]
  mov qword ptr [rbp-192], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-200], rax
  mov rdx, [rbp-200]
  mov qword ptr [rdx], 1
  mov rax, [rbp-192]
  mov rdx, [rbp-200]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-200]
  jmp .L1396
  .L1395:
  call rt_alloc16
  mov qword ptr [rbp-208], rax
  mov rdx, [rbp-208]
  mov qword ptr [rdx], 0
  mov rax, [rbp-208]
  .L1396:
  jmp .L1394
  .L1393:
  call rt_trap_impossible
  .L1394:
  .L1392:
  jmp .L1390
  .L1389:
  mov rdi, [rbp-136]
  mov rsi, [rbp-48]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Measure_x46_projHas
  test rax, rax
  je .L1397
  mov rdi, [rbp-16]
  mov rsi, [rbp-104]
  mov rdx, [rbp-32]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Measure_x46_projRel
  .L1397:
  mov rdi, [rbp-16]
  mov rsi, [rbp-24]
  mov rdx, [rbp-32]
  mov rcx, [rbp-56]
  mov r8, [rbp-64]
  mov r9, [rbp-72]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Measure_x46_arithRel
  .L1390:
  jmp .L1388
  .L1387:
  mov rdi, [rbp-16]
  mov rsi, [rbp-24]
  mov rdx, [rbp-32]
  mov rcx, [rbp-56]
  mov r8, [rbp-64]
  mov r9, [rbp-72]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Measure_x46_arithRel
  .L1388:
  jmp .L1386
  .L1385:
  cmp qword ptr [rbp-88], 9
  jne .L1399
  .L1385x:
  mov rdx, [rbp-80]
  mov rax, [rdx+8]
  mov qword ptr [rbp-216], rax
  mov rdx, [rbp-80]
  mov rax, [rdx+16]
  mov qword ptr [rbp-224], rax
  mov rdx, [rbp-80]
  mov rax, [rdx+24]
  mov qword ptr [rbp-232], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-240], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-248], rax
  mov rax, [rbp-216]
  mov qword ptr [rbp-256], rax
  mov rax, [rbp-224]
  mov qword ptr [rbp-264], rax
  mov rax, [rbp-232]
  mov qword ptr [rbp-272], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-280], rax
  mov rdx, [rbp-280]
  mov qword ptr [rdx], 9
  mov rax, [rbp-256]
  mov rdx, [rbp-280]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-264]
  mov rdx, [rbp-280]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-272]
  mov rdx, [rbp-280]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-280]
  mov qword ptr [rbp-288], rax
  mov rdi, [rbp-240]
  mov rsi, [rbp-248]
  mov rdx, [rbp-288]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Measure_x46_sizeOfExpr
  mov qword ptr [rbp-304], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-312], rax
  cmp qword ptr [rbp-312], 0
  jne .L1401
  call rt_alloc16
  mov qword ptr [rbp-320], rax
  mov rdx, [rbp-320]
  mov qword ptr [rdx], 0
  mov rax, [rbp-320]
  jmp .L1402
  .L1401:
  cmp qword ptr [rbp-312], 1
  jne .L1403
  .L1401x:
  mov rdx, [rbp-304]
  mov rax, [rdx+8]
  mov qword ptr [rbp-336], rax
  mov rdx, [rbp-336]
  mov rax, [rdx]
  mov qword ptr [rbp-344], rax
  mov rdx, [rbp-336]
  mov rax, [rdx+8]
  mov qword ptr [rbp-360], rax
  mov rdx, [rbp-360]
  mov rax, [rdx]
  mov qword ptr [rbp-368], rax
  mov rdx, [rbp-360]
  mov rax, [rdx+8]
  mov rax, [rbp-344]
  cmp rax, [rbp-16]
  jne .L1405
  mov rax, [rbp-368]
  test rax, rax
  jle .L1407
  mov rax, 1
  mov qword ptr [rbp-384], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-392], rax
  mov rdx, [rbp-392]
  mov qword ptr [rdx], 1
  mov rax, [rbp-384]
  mov rdx, [rbp-392]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-392]
  jmp .L1408
  .L1407:
  mov rax, 0
  mov qword ptr [rbp-400], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-408], rax
  mov rdx, [rbp-408]
  mov qword ptr [rdx], 1
  mov rax, [rbp-400]
  mov rdx, [rbp-408]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-408]
  .L1408:
  jmp .L1406
  .L1405:
  call rt_alloc16
  mov qword ptr [rbp-416], rax
  mov rdx, [rbp-416]
  mov qword ptr [rdx], 0
  mov rax, [rbp-416]
  .L1406:
  jmp .L1404
  .L1403:
  call rt_trap_impossible
  .L1404:
  .L1402:
  jmp .L1400
  .L1399:
  cmp qword ptr [rbp-88], 0
  jne .L1409
  .L1399x:
  mov rdx, [rbp-80]
  mov rax, [rdx+8]
  mov qword ptr [rbp-424], rax
  mov rdx, [rbp-80]
  mov rax, [rdx+16]
  mov rdi, [rbp-424]
  mov rsi, [rbp-32]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Measure_x46_sizeOfVarStrict
  mov qword ptr [rbp-440], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-448], rax
  cmp qword ptr [rbp-448], 1
  jne .L1411
  mov rdx, [rbp-440]
  mov rax, [rdx+8]
  mov qword ptr [rbp-472], rax
  mov rdx, [rbp-472]
  mov rax, [rdx]
  mov qword ptr [rbp-480], rax
  mov rdx, [rbp-472]
  mov rax, [rdx+8]
  mov qword ptr [rbp-496], rax
  mov rdx, [rbp-496]
  mov rax, [rdx]
  mov qword ptr [rbp-504], rax
  mov rdx, [rbp-496]
  mov rax, [rdx+8]
  mov rax, [rbp-480]
  cmp rax, [rbp-16]
  jne .L1413
  mov rax, [rbp-504]
  test rax, rax
  jle .L1415
  mov rax, 1
  mov qword ptr [rbp-520], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-528], rax
  mov rdx, [rbp-528]
  mov qword ptr [rdx], 1
  mov rax, [rbp-520]
  mov rdx, [rbp-528]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-528]
  jmp .L1416
  .L1415:
  mov rax, 0
  mov qword ptr [rbp-536], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-544], rax
  mov rdx, [rbp-544]
  mov qword ptr [rdx], 1
  mov rax, [rbp-536]
  mov rdx, [rbp-544]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-544]
  .L1416:
  jmp .L1414
  .L1413:
  call rt_alloc16
  mov qword ptr [rbp-552], rax
  mov rdx, [rbp-552]
  mov qword ptr [rdx], 0
  mov rax, [rbp-552]
  .L1414:
  jmp .L1412
  .L1411:
  cmp qword ptr [rbp-448], 0
  jne .L1417
  .L1411x:
  call rt_alloc16
  mov qword ptr [rbp-560], rax
  mov rdx, [rbp-560]
  mov qword ptr [rdx], 0
  mov rax, [rbp-560]
  jmp .L1418
  .L1417:
  call rt_trap_impossible
  .L1418:
  .L1412:
  jmp .L1410
  .L1409:
  call rt_alloc16
  mov qword ptr [rbp-568], rax
  mov rdx, [rbp-568]
  mov qword ptr [rdx], 0
  mov rax, [rbp-568]
  .L1410:
  .L1400:
  .L1386:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Measure_x46_argRel
vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Measure_x46_argRel:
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
  mov rax, [rbp+16]
  mov qword ptr [rbp-64], rax
  mov rax, [rbp+24]
  mov qword ptr [rbp-72], rax
  .L1419:
  mov rdi, [rbp-24]
  mov rsi, [rbp-16]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Measure_x46_nthExpr
  mov qword ptr [rbp-80], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-88], rax
  cmp qword ptr [rbp-88], 0
  jne .L1420
  call rt_alloc16
  mov qword ptr [rbp-96], rax
  mov rdx, [rbp-96]
  mov qword ptr [rdx], 0
  mov rax, [rbp-96]
  jmp .L1421
  .L1420:
  cmp qword ptr [rbp-88], 1
  jne .L1422
  .L1420x:
  mov rdx, [rbp-80]
  mov rax, [rdx+8]
  mov qword ptr [rbp-104], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-112], rax
  mov rax, [rbp-104]
  mov qword ptr [rbp-120], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-128], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-136], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-144], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-152], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-160], rax
  mov rax, [rbp-72]
  mov qword ptr [rbp-168], rax
  mov rax, [rbp-160]
  mov qword ptr [rbp+16], rax
  mov rax, [rbp-168]
  mov qword ptr [rbp+24], rax
  mov rdi, [rbp-112]
  mov rsi, [rbp-120]
  mov rdx, [rbp-128]
  mov rcx, [rbp-136]
  mov r8, [rbp-144]
  mov r9, [rbp-152]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Measure_x46_relOfArg
  .L1422:
  call rt_trap_impossible
  .L1423:
  .L1421:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Measure_x46_relStrictSub
vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Measure_x46_relStrictSub:
  mov rax, 1
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Measure_x46_relStrictMinus
vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Measure_x46_relStrictMinus:
  mov rax, 4
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Measure_x46_relUnknownSize
vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Measure_x46_relUnknownSize:
  mov rax, -1
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Measure_x46_relMissingGuard
vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Measure_x46_relMissingGuard:
  mov rax, -2
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Measure_x46_relNoRelation
vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Measure_x46_relNoRelation:
  mov rax, -3
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Measure_x46_relOtherPosition
vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Measure_x46_relOtherPosition:
  mov rax, -4
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Measure_x46_hintArith
vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Measure_x46_hintArith:
  push rbp
  mov rbp, rsp
  sub rsp, 432
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  mov qword ptr [rbp-40], rcx
  .L1424:
  mov rax, [rbp-24]
  mov qword ptr [rbp-48], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-56], rax
  cmp qword ptr [rbp-56], 1
  jne .L1425
  mov rdx, [rbp-48]
  mov rax, [rdx+8]
  mov qword ptr [rbp-64], rax
  mov rdx, [rbp-48]
  mov rax, [rdx+16]
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-80], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-88], rax
  cmp qword ptr [rbp-88], 0
  jne .L1427
  mov rdx, [rbp-80]
  mov rax, [rdx+8]
  mov qword ptr [rbp-96], rax
  mov rdx, [rbp-80]
  mov rax, [rdx+16]
  mov rax, [rbp-72]
  mov qword ptr [rbp-112], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-120], rax
  cmp qword ptr [rbp-120], 1
  jne .L1429
  mov rdx, [rbp-112]
  mov rax, [rdx+8]
  mov qword ptr [rbp-128], rax
  mov rdx, [rbp-112]
  mov rax, [rdx+16]
  mov qword ptr [rbp-136], rax
  mov rax, [rbp-128]
  mov qword ptr [rbp-144], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-152], rax
  cmp qword ptr [rbp-152], 1
  jne .L1431
  mov rdx, [rbp-144]
  mov rax, [rdx+8]
  mov qword ptr [rbp-160], rax
  mov rdx, [rbp-144]
  mov rax, [rdx+16]
  mov rdx, [rbp-136]
  mov rax, [rdx]
  mov qword ptr [rbp-184], rax
  cmp qword ptr [rbp-184], 0
  jne .L1433
  mov rax, [rbp-160]
  test rax, rax
  jg .L1435
  mov rax, [rip + rt_caf_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Measure_x46_relNoRelation]
  mov qword ptr [rbp-192], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-200], rax
  mov rdx, [rbp-200]
  mov qword ptr [rdx], 1
  mov rax, [rbp-192]
  mov rdx, [rbp-200]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-200]
  jmp .L1436
  .L1435:
  mov rdi, [rbp-96]
  mov rsi, [rbp-32]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Measure_x46_sizeOfVarStrict
  mov qword ptr [rbp-208], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-216], rax
  cmp qword ptr [rbp-216], 1
  jne .L1437
  mov rdx, [rbp-208]
  mov rax, [rdx+8]
  mov qword ptr [rbp-240], rax
  mov rdx, [rbp-240]
  mov rax, [rdx]
  mov qword ptr [rbp-248], rax
  mov rdx, [rbp-240]
  mov rax, [rdx+8]
  mov qword ptr [rbp-264], rax
  mov rdx, [rbp-264]
  mov rax, [rdx]
  mov qword ptr [rbp-272], rax
  mov rdx, [rbp-264]
  mov rax, [rdx+8]
  mov rax, [rbp-248]
  cmp rax, [rbp-16]
  jne .L1439
  mov rax, [rbp-272]
  test rax, rax
  jne .L1441
  mov rax, [rbp-40]
  mov qword ptr [rbp-288], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-296], rax
  mov rdx, [rbp-296]
  mov qword ptr [rdx], 1
  mov rax, [rbp-288]
  mov rdx, [rbp-296]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-296]
  jmp .L1442
  .L1441:
  mov rax, [rip + rt_caf_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Measure_x46_relNoRelation]
  mov qword ptr [rbp-304], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-312], rax
  mov rdx, [rbp-312]
  mov qword ptr [rdx], 1
  mov rax, [rbp-304]
  mov rdx, [rbp-312]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-312]
  .L1442:
  jmp .L1440
  .L1439:
  mov rax, [rip + rt_caf_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Measure_x46_relOtherPosition]
  mov qword ptr [rbp-320], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-328], rax
  mov rdx, [rbp-328]
  mov qword ptr [rdx], 1
  mov rax, [rbp-320]
  mov rdx, [rbp-328]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-328]
  .L1440:
  jmp .L1438
  .L1437:
  cmp qword ptr [rbp-216], 0
  jne .L1443
  .L1437x:
  mov rax, [rip + rt_caf_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Measure_x46_relUnknownSize]
  mov qword ptr [rbp-336], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-344], rax
  mov rdx, [rbp-344]
  mov qword ptr [rdx], 1
  mov rax, [rbp-336]
  mov rdx, [rbp-344]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-344]
  jmp .L1444
  .L1443:
  call rt_trap_impossible
  .L1444:
  .L1438:
  .L1436:
  jmp .L1434
  .L1433:
  mov rax, [rip + rt_caf_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Measure_x46_relNoRelation]
  mov qword ptr [rbp-352], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-360], rax
  mov rdx, [rbp-360]
  mov qword ptr [rdx], 1
  mov rax, [rbp-352]
  mov rdx, [rbp-360]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-360]
  .L1434:
  jmp .L1432
  .L1431:
  mov rax, [rip + rt_caf_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Measure_x46_relNoRelation]
  mov qword ptr [rbp-368], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-376], rax
  mov rdx, [rbp-376]
  mov qword ptr [rdx], 1
  mov rax, [rbp-368]
  mov rdx, [rbp-376]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-376]
  .L1432:
  jmp .L1430
  .L1429:
  mov rax, [rip + rt_caf_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Measure_x46_relNoRelation]
  mov qword ptr [rbp-384], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-392], rax
  mov rdx, [rbp-392]
  mov qword ptr [rdx], 1
  mov rax, [rbp-384]
  mov rdx, [rbp-392]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-392]
  .L1430:
  jmp .L1428
  .L1427:
  mov rax, [rip + rt_caf_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Measure_x46_relNoRelation]
  mov qword ptr [rbp-400], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-408], rax
  mov rdx, [rbp-408]
  mov qword ptr [rdx], 1
  mov rax, [rbp-400]
  mov rdx, [rbp-408]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-408]
  .L1428:
  jmp .L1426
  .L1425:
  mov rax, [rip + rt_caf_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Measure_x46_relNoRelation]
  mov qword ptr [rbp-416], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-424], rax
  mov rdx, [rbp-424]
  mov qword ptr [rdx], 1
  mov rax, [rbp-416]
  mov rdx, [rbp-424]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-424]
  .L1426:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Measure_x46_relAscending
vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Measure_x46_relAscending:
  mov rax, -5
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Measure_x46_argRelHint
vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Measure_x46_argRelHint:
  push rbp
  mov rbp, rsp
  sub rsp, 864
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  mov qword ptr [rbp-40], rcx
  .L1445:
  mov rdi, [rbp-24]
  mov rsi, [rbp-16]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Measure_x46_nthExpr
  mov qword ptr [rbp-48], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-56], rax
  cmp qword ptr [rbp-56], 0
  jne .L1446
  call rt_alloc16
  mov qword ptr [rbp-64], rax
  mov rdx, [rbp-64]
  mov qword ptr [rdx], 0
  mov rax, [rbp-64]
  jmp .L1447
  .L1446:
  cmp qword ptr [rbp-56], 1
  jne .L1448
  .L1446x:
  mov rdx, [rbp-48]
  mov rax, [rdx+8]
  mov qword ptr [rbp-88], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-96], rax
  cmp qword ptr [rbp-96], 14
  jne .L1450
  mov rdx, [rbp-88]
  mov rax, [rdx+8]
  mov rdx, [rbp-88]
  mov rax, [rdx+16]
  mov rax, [rip + rt_caf_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Measure_x46_relNoRelation]
  mov qword ptr [rbp-120], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-128], rax
  mov rdx, [rbp-128]
  mov qword ptr [rdx], 1
  mov rax, [rbp-120]
  mov rdx, [rbp-128]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-128]
  jmp .L1451
  .L1450:
  cmp qword ptr [rbp-96], 13
  jne .L1452
  .L1450x:
  mov rdx, [rbp-88]
  mov rax, [rdx+8]
  mov rdx, [rbp-88]
  mov rax, [rdx+16]
  mov rax, [rip + rt_caf_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Measure_x46_relNoRelation]
  mov qword ptr [rbp-152], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-160], rax
  mov rdx, [rbp-160]
  mov qword ptr [rdx], 1
  mov rax, [rbp-152]
  mov rdx, [rbp-160]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-160]
  jmp .L1453
  .L1452:
  cmp qword ptr [rbp-96], 12
  jne .L1454
  .L1452x:
  mov rdx, [rbp-88]
  mov rax, [rdx+8]
  mov rdx, [rbp-88]
  mov rax, [rdx+16]
  mov rax, [rip + rt_caf_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Measure_x46_relNoRelation]
  mov qword ptr [rbp-184], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-192], rax
  mov rdx, [rbp-192]
  mov qword ptr [rdx], 1
  mov rax, [rbp-184]
  mov rdx, [rbp-192]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-192]
  jmp .L1455
  .L1454:
  cmp qword ptr [rbp-96], 11
  jne .L1456
  .L1454x:
  mov rdx, [rbp-88]
  mov rax, [rdx+8]
  mov rdx, [rbp-88]
  mov rax, [rdx+16]
  mov rdx, [rbp-88]
  mov rax, [rdx+24]
  mov rax, [rip + rt_caf_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Measure_x46_relNoRelation]
  mov qword ptr [rbp-224], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-232], rax
  mov rdx, [rbp-232]
  mov qword ptr [rdx], 1
  mov rax, [rbp-224]
  mov rdx, [rbp-232]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-232]
  jmp .L1457
  .L1456:
  cmp qword ptr [rbp-96], 10
  jne .L1458
  .L1456x:
  mov rdx, [rbp-88]
  mov rax, [rdx+8]
  mov rdx, [rbp-88]
  mov rax, [rdx+16]
  mov rdx, [rbp-88]
  mov rax, [rdx+24]
  mov rax, [rip + rt_caf_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Measure_x46_relNoRelation]
  mov qword ptr [rbp-264], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-272], rax
  mov rdx, [rbp-272]
  mov qword ptr [rdx], 1
  mov rax, [rbp-264]
  mov rdx, [rbp-272]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-272]
  jmp .L1459
  .L1458:
  cmp qword ptr [rbp-96], 9
  jne .L1460
  .L1458x:
  mov rdx, [rbp-88]
  mov rax, [rdx+8]
  mov rdx, [rbp-88]
  mov rax, [rdx+16]
  mov rdx, [rbp-88]
  mov rax, [rdx+24]
  mov rax, [rip + rt_caf_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Measure_x46_relNoRelation]
  mov qword ptr [rbp-304], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-312], rax
  mov rdx, [rbp-312]
  mov qword ptr [rdx], 1
  mov rax, [rbp-304]
  mov rdx, [rbp-312]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-312]
  jmp .L1461
  .L1460:
  cmp qword ptr [rbp-96], 8
  jne .L1462
  .L1460x:
  mov rdx, [rbp-88]
  mov rax, [rdx+8]
  mov rdx, [rbp-88]
  mov rax, [rdx+16]
  mov rdx, [rbp-88]
  mov rax, [rdx+24]
  mov rdx, [rbp-88]
  mov rax, [rdx+32]
  mov rax, [rip + rt_caf_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Measure_x46_relNoRelation]
  mov qword ptr [rbp-352], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-360], rax
  mov rdx, [rbp-360]
  mov qword ptr [rdx], 1
  mov rax, [rbp-352]
  mov rdx, [rbp-360]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-360]
  jmp .L1463
  .L1462:
  cmp qword ptr [rbp-96], 7
  jne .L1464
  .L1462x:
  mov rdx, [rbp-88]
  mov rax, [rdx+8]
  mov rdx, [rbp-88]
  mov rax, [rdx+16]
  mov rdx, [rbp-88]
  mov rax, [rdx+24]
  mov rax, [rip + rt_caf_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Measure_x46_relNoRelation]
  mov qword ptr [rbp-392], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-400], rax
  mov rdx, [rbp-400]
  mov qword ptr [rdx], 1
  mov rax, [rbp-392]
  mov rdx, [rbp-400]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-400]
  jmp .L1465
  .L1464:
  cmp qword ptr [rbp-96], 6
  jne .L1466
  .L1464x:
  mov rdx, [rbp-88]
  mov rax, [rdx+8]
  mov rdx, [rbp-88]
  mov rax, [rdx+16]
  mov rdx, [rbp-88]
  mov rax, [rdx+24]
  mov rdx, [rbp-88]
  mov rax, [rdx+32]
  mov rax, [rip + rt_caf_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Measure_x46_relNoRelation]
  mov qword ptr [rbp-440], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-448], rax
  mov rdx, [rbp-448]
  mov qword ptr [rdx], 1
  mov rax, [rbp-440]
  mov rdx, [rbp-448]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-448]
  jmp .L1467
  .L1466:
  cmp qword ptr [rbp-96], 5
  jne .L1468
  .L1466x:
  mov rdx, [rbp-88]
  mov rax, [rdx+8]
  mov rdx, [rbp-88]
  mov rax, [rdx+16]
  mov rdx, [rbp-88]
  mov rax, [rdx+24]
  mov rdx, [rbp-88]
  mov rax, [rdx+32]
  mov rdx, [rbp-88]
  mov rax, [rdx+40]
  mov rdx, [rbp-88]
  mov rax, [rdx+48]
  mov rax, [rip + rt_caf_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Measure_x46_relNoRelation]
  mov qword ptr [rbp-504], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-512], rax
  mov rdx, [rbp-512]
  mov qword ptr [rdx], 1
  mov rax, [rbp-504]
  mov rdx, [rbp-512]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-512]
  jmp .L1469
  .L1468:
  cmp qword ptr [rbp-96], 4
  jne .L1470
  .L1468x:
  mov rdx, [rbp-88]
  mov rax, [rdx+8]
  mov qword ptr [rbp-520], rax
  mov rdx, [rbp-88]
  mov rax, [rdx+16]
  mov qword ptr [rbp-528], rax
  mov rdx, [rbp-88]
  mov rax, [rdx+24]
  mov rax, [rbp-520]
  mov qword ptr [rbp-544], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-552], rax
  cmp qword ptr [rbp-552], 0
  jne .L1472
  mov rdx, [rbp-544]
  mov rax, [rdx+8]
  mov qword ptr [rbp-560], rax
  mov rdx, [rbp-544]
  mov rax, [rdx+16]
  mov rdi, [rbp-560]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Measure_x46_isSubOpName
  test rax, rax
  je .L1474
  mov rdi, [rbp-16]
  mov rsi, [rbp-528]
  mov rdx, [rbp-32]
  mov rcx, [rip + rt_caf_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Measure_x46_relMissingGuard]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Measure_x46_hintArith
  .L1474:
  mov rdi, [rbp-560]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Measure_x46_isAddOpName
  test rax, rax
  je .L1476
  mov rdi, [rbp-16]
  mov rsi, [rbp-528]
  mov rdx, [rbp-32]
  mov rcx, [rip + rt_caf_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Measure_x46_relAscending]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Measure_x46_hintArith
  .L1476:
  mov rax, [rip + rt_caf_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Measure_x46_relNoRelation]
  mov qword ptr [rbp-576], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-584], rax
  mov rdx, [rbp-584]
  mov qword ptr [rdx], 1
  mov rax, [rbp-576]
  mov rdx, [rbp-584]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-584]
  .L1477:
  .L1475:
  jmp .L1473
  .L1472:
  mov rax, [rip + rt_caf_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Measure_x46_relNoRelation]
  mov qword ptr [rbp-592], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-600], rax
  mov rdx, [rbp-600]
  mov qword ptr [rdx], 1
  mov rax, [rbp-592]
  mov rdx, [rbp-600]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-600]
  .L1473:
  jmp .L1471
  .L1470:
  cmp qword ptr [rbp-96], 3
  jne .L1478
  .L1470x:
  mov rdx, [rbp-88]
  mov rax, [rdx+8]
  mov rdx, [rbp-88]
  mov rax, [rdx+16]
  mov rdx, [rbp-88]
  mov rax, [rdx+24]
  mov rax, [rip + rt_caf_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Measure_x46_relNoRelation]
  mov qword ptr [rbp-632], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-640], rax
  mov rdx, [rbp-640]
  mov qword ptr [rdx], 1
  mov rax, [rbp-632]
  mov rdx, [rbp-640]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-640]
  jmp .L1479
  .L1478:
  cmp qword ptr [rbp-96], 2
  jne .L1480
  .L1478x:
  mov rdx, [rbp-88]
  mov rax, [rdx+8]
  mov rdx, [rbp-88]
  mov rax, [rdx+16]
  mov rax, [rip + rt_caf_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Measure_x46_relNoRelation]
  mov qword ptr [rbp-664], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-672], rax
  mov rdx, [rbp-672]
  mov qword ptr [rdx], 1
  mov rax, [rbp-664]
  mov rdx, [rbp-672]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-672]
  jmp .L1481
  .L1480:
  cmp qword ptr [rbp-96], 1
  jne .L1482
  .L1480x:
  mov rdx, [rbp-88]
  mov rax, [rdx+8]
  mov rdx, [rbp-88]
  mov rax, [rdx+16]
  mov rax, [rip + rt_caf_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Measure_x46_relNoRelation]
  mov qword ptr [rbp-696], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-704], rax
  mov rdx, [rbp-704]
  mov qword ptr [rdx], 1
  mov rax, [rbp-696]
  mov rdx, [rbp-704]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-704]
  jmp .L1483
  .L1482:
  cmp qword ptr [rbp-96], 0
  jne .L1484
  .L1482x:
  mov rdx, [rbp-88]
  mov rax, [rdx+8]
  mov qword ptr [rbp-712], rax
  mov rdx, [rbp-88]
  mov rax, [rdx+16]
  mov rdi, [rbp-712]
  mov rsi, [rbp-40]
  call vuna_Base_x46_Data_x46_List_x46_memName
  test rax, rax
  je .L1486
  mov rax, [rip + rt_caf_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Measure_x46_relNoRelation]
  mov qword ptr [rbp-728], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-736], rax
  mov rdx, [rbp-736]
  mov qword ptr [rdx], 1
  mov rax, [rbp-728]
  mov rdx, [rbp-736]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-736]
  jmp .L1487
  .L1486:
  mov rdi, [rbp-712]
  mov rsi, [rbp-32]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Measure_x46_sizeOfVarStrict
  mov qword ptr [rbp-744], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-752], rax
  cmp qword ptr [rbp-752], 1
  jne .L1488
  mov rdx, [rbp-744]
  mov rax, [rdx+8]
  mov qword ptr [rbp-776], rax
  mov rdx, [rbp-776]
  mov rax, [rdx]
  mov qword ptr [rbp-784], rax
  mov rdx, [rbp-776]
  mov rax, [rdx+8]
  mov qword ptr [rbp-800], rax
  mov rdx, [rbp-800]
  mov rax, [rdx]
  mov rdx, [rbp-800]
  mov rax, [rdx+8]
  mov rax, [rbp-784]
  cmp rax, [rbp-16]
  jne .L1490
  mov rax, [rip + rt_caf_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Measure_x46_relNoRelation]
  mov qword ptr [rbp-824], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-832], rax
  mov rdx, [rbp-832]
  mov qword ptr [rdx], 1
  mov rax, [rbp-824]
  mov rdx, [rbp-832]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-832]
  jmp .L1491
  .L1490:
  mov rax, [rip + rt_caf_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Measure_x46_relOtherPosition]
  mov qword ptr [rbp-840], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-848], rax
  mov rdx, [rbp-848]
  mov qword ptr [rdx], 1
  mov rax, [rbp-840]
  mov rdx, [rbp-848]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-848]
  .L1491:
  jmp .L1489
  .L1488:
  cmp qword ptr [rbp-752], 0
  jne .L1492
  .L1488x:
  mov rax, [rip + rt_caf_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Measure_x46_relUnknownSize]
  mov qword ptr [rbp-856], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-864], rax
  mov rdx, [rbp-864]
  mov qword ptr [rdx], 1
  mov rax, [rbp-856]
  mov rdx, [rbp-864]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-864]
  jmp .L1493
  .L1492:
  call rt_trap_impossible
  .L1493:
  .L1489:
  .L1487:
  jmp .L1485
  .L1484:
  call rt_trap_impossible
  .L1485:
  .L1483:
  .L1481:
  .L1479:
  .L1471:
  .L1469:
  .L1467:
  .L1465:
  .L1463:
  .L1461:
  .L1459:
  .L1457:
  .L1455:
  .L1453:
  .L1451:
  jmp .L1449
  .L1448:
  call rt_trap_impossible
  .L1449:
  .L1447:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Measure_x46_relText
vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Measure_x46_relText:
  push rbp
  mov rbp, rsp
  sub rsp, 16
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L1494:
  mov rdi, [rbp-16]
  mov rsi, [rip + rt_caf_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Measure_x46_relStrictSub]
  call rt_eq_int
  test rax, rax
  je .L1495
  lea rax, [rip + .Llit_43]
  jmp .L1496
  .L1495:
  mov rdi, [rbp-16]
  mov rsi, [rip + rt_caf_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Measure_x46_relStrictMinus]
  call rt_eq_int
  test rax, rax
  je .L1497
  lea rax, [rip + .Llit_44]
  jmp .L1498
  .L1497:
  mov rdi, [rbp-16]
  mov rsi, [rip + rt_caf_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Measure_x46_relMissingGuard]
  call rt_eq_int
  test rax, rax
  je .L1499
  lea rax, [rip + .Llit_45]
  jmp .L1500
  .L1499:
  mov rdi, [rbp-16]
  mov rsi, [rip + rt_caf_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Measure_x46_relUnknownSize]
  call rt_eq_int
  test rax, rax
  je .L1501
  lea rax, [rip + .Llit_46]
  jmp .L1502
  .L1501:
  mov rdi, [rbp-16]
  mov rsi, [rip + rt_caf_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Measure_x46_relOtherPosition]
  call rt_eq_int
  test rax, rax
  je .L1503
  lea rax, [rip + .Llit_47]
  jmp .L1504
  .L1503:
  mov rdi, [rbp-16]
  mov rsi, [rip + rt_caf_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Measure_x46_relEqual]
  call rt_eq_int
  test rax, rax
  je .L1505
  lea rax, [rip + .Llit_48]
  jmp .L1506
  .L1505:
  mov rdi, [rbp-16]
  mov rsi, [rip + rt_caf_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Measure_x46_relAscending]
  call rt_eq_int
  test rax, rax
  je .L1507
  lea rax, [rip + .Llit_49]
  jmp .L1508
  .L1507:
  lea rax, [rip + .Llit_50]
  .L1508:
  .L1506:
  .L1504:
  .L1502:
  .L1500:
  .L1498:
  .L1496:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Measure_x46_isDescent
vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Measure_x46_isDescent:
  push rbp
  mov rbp, rsp
  sub rsp, 16
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .p2align 4
  .L1509:
  xor rax, rax
  mov r11, [rbp-16]
  test r11, r11
  setg al
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Measure_x46_filterModes
vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Measure_x46_filterModes:
  push rbp
  mov rbp, rsp
  sub rsp, 80
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L1510:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-32], rax
  cmp qword ptr [rbp-32], 1
  jne .L1511
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov qword ptr [rbp-40], rax
  mov rdx, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-48], rax
  mov rdi, [rbp-40]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Measure_x46_isDescent
  test rax, rax
  je .L1513
  mov rax, [rbp-40]
  mov qword ptr [rbp-56], rax
  mov rdi, [rbp-48]
  mov qword ptr [rbp-48], 0
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Measure_x46_filterModes
  mov qword ptr [rbp-64], rax
  call rt_alloc32
  mov qword ptr [rbp-72], rax
  mov rdx, [rbp-72]
  mov qword ptr [rdx], 1
  mov rax, [rbp-56]
  mov rdx, [rbp-72]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov rdx, [rbp-72]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-72]
  mov qword ptr [rbp-72], 0
  jmp .L1514
  .L1513:
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-16], rax
  jmp .L1510
  .L1514:
  jmp .L1512
  .L1511:
  cmp qword ptr [rbp-32], 0
  jne .L1515
  .L1511x:
  call rt_alloc16
  mov qword ptr [rbp-80], rax
  mov rdx, [rbp-80]
  mov qword ptr [rdx], 0
  mov rax, [rbp-80]
  mov qword ptr [rbp-80], 0
  jmp .L1516
  .L1515:
  call rt_trap_impossible
  .L1516:
  .L1512:
  mov rsp, rbp
  pop rbp
  ret
.section .note.GNU-stack,"",@progbits
