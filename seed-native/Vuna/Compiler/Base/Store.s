.intel_syntax noprefix
.section .rodata
.Llit_0:
  .quad 18
  .ascii "vuna-cache-frame 2"
.Llit_1:
  .quad 1
  .ascii "|"
.Llit_2:
  .quad 1
  .ascii "\012"
.Llit_3:
  .quad 14
  .ascii "vuna-object 1/"
.Llit_4:
  .quad 1
  .ascii "."
.Llit_5:
  .quad 0
  .ascii ""
.Llit_6:
  .quad 1
  .ascii "/"
.section .text
.globl vuna_Vuna_x46_Compiler_x46_Base_x46_Store_x46_storeMagic
vuna_Vuna_x46_Compiler_x46_Base_x46_Store_x46_storeMagic:
  lea rax, [rip + .Llit_0]
  ret
.globl vuna_Vuna_x46_Compiler_x46_Base_x46_Store_x46_frameHeader
vuna_Vuna_x46_Compiler_x46_Base_x46_Store_x46_frameHeader:
  push rbp
  mov rbp, rsp
  sub rsp, 48
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  mov qword ptr [rbp-40], rcx
  .L0:
  mov rax, [rip + rt_caf_Vuna_x46_Compiler_x46_Base_x46_Store_x46_storeMagic]
  mov qword ptr [rbp-48], rax
  lea rax, [rip + .Llit_1]
  mov rsi, rax
  mov rdi, [rbp-48]
  call rt_str_concat
  mov qword ptr [rbp-48], rax
  mov rsi, [rbp-16]
  mov rdi, rax
  call rt_str_concat
  mov qword ptr [rbp-48], rax
  lea rax, [rip + .Llit_1]
  mov rsi, rax
  mov rdi, [rbp-48]
  call rt_str_concat
  mov qword ptr [rbp-48], rax
  mov rsi, [rbp-24]
  mov rdi, rax
  call rt_str_concat
  mov qword ptr [rbp-48], rax
  lea rax, [rip + .Llit_1]
  mov rsi, rax
  mov rdi, [rbp-48]
  call rt_str_concat
  mov qword ptr [rbp-48], rax
  mov rdi, [rbp-32]
  call rt_str_from_int
  mov rsi, rax
  mov rdi, [rbp-48]
  call rt_str_concat
  mov qword ptr [rbp-48], rax
  lea rax, [rip + .Llit_1]
  mov rsi, rax
  mov rdi, [rbp-48]
  call rt_str_concat
  mov qword ptr [rbp-48], rax
  mov rsi, [rbp-40]
  mov rdi, rax
  call rt_str_concat
  mov qword ptr [rbp-48], rax
  lea rax, [rip + .Llit_2]
  mov rsi, rax
  mov rdi, [rbp-48]
  call rt_str_concat
  mov qword ptr [rbp-48], rax
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Base_x46_Store_x46_storeEncode
vuna_Vuna_x46_Compiler_x46_Base_x46_Store_x46_storeEncode:
  push rbp
  mov rbp, rsp
  sub rsp, 80
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  .L1:
  mov rax, [rbp-16]
  mov qword ptr [rbp-40], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-48], rax
  mov rax, [rbp-32]
  mov rax, [rax]
  mov qword ptr [rbp-56], rax
  mov rdi, [rbp-32]
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Hash_x46_contentAddress
  mov qword ptr [rbp-64], rax
  mov rdi, [rbp-40]
  mov rsi, [rbp-48]
  mov rdx, [rbp-56]
  mov rcx, rax
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Store_x46_frameHeader
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-80], rax
  mov rdi, [rbp-72]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp rt_str_concat
.globl vuna_Vuna_x46_Compiler_x46_Base_x46_Store_x46_storeObjectTag
vuna_Vuna_x46_Compiler_x46_Base_x46_Store_x46_storeObjectTag:
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .p2align 4
  .L2:
  lea rax, [rip + .Llit_3]
  mov qword ptr [rbp-24], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-32], rax
  mov rdi, [rbp-24]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp rt_str_concat
.globl vuna_Vuna_x46_Compiler_x46_Base_x46_Store_x46_headerFields
vuna_Vuna_x46_Compiler_x46_Base_x46_Store_x46_headerFields:
  push rbp
  mov rbp, rsp
  sub rsp, 336
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L3:
  lea rax, [rip + .Llit_1]
  mov qword ptr [rbp-24], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-32], rax
  mov rdi, [rbp-24]
  mov rsi, rax
  call vuna_Base_x46_Data_x46_String_x46_split
  mov qword ptr [rbp-48], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-56], rax
  cmp qword ptr [rbp-56], 1
  jne .L4
  mov rdx, [rbp-48]
  mov rax, [rdx+8]
  mov qword ptr [rbp-64], rax
  mov rdx, [rbp-48]
  mov rax, [rdx+16]
  mov qword ptr [rbp-80], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-88], rax
  cmp qword ptr [rbp-88], 1
  jne .L6
  mov rdx, [rbp-80]
  mov rax, [rdx+8]
  mov qword ptr [rbp-96], rax
  mov rdx, [rbp-80]
  mov rax, [rdx+16]
  mov qword ptr [rbp-112], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-120], rax
  cmp qword ptr [rbp-120], 1
  jne .L8
  mov rdx, [rbp-112]
  mov rax, [rdx+8]
  mov qword ptr [rbp-128], rax
  mov rdx, [rbp-112]
  mov rax, [rdx+16]
  mov qword ptr [rbp-144], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-152], rax
  cmp qword ptr [rbp-152], 1
  jne .L10
  mov rdx, [rbp-144]
  mov rax, [rdx+8]
  mov qword ptr [rbp-160], rax
  mov rdx, [rbp-144]
  mov rax, [rdx+16]
  mov qword ptr [rbp-176], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-184], rax
  cmp qword ptr [rbp-184], 1
  jne .L12
  mov rdx, [rbp-176]
  mov rax, [rdx+8]
  mov qword ptr [rbp-192], rax
  mov rdx, [rbp-176]
  mov rdx, [rdx+16]
  mov rax, [rdx]
  mov qword ptr [rbp-216], rax
  cmp qword ptr [rbp-216], 0
  jne .L14
  mov rax, [rbp-64]
  mov qword ptr [rbp-224], rax
  mov rax, [rbp-96]
  mov qword ptr [rbp-232], rax
  mov rax, [rbp-128]
  mov qword ptr [rbp-240], rax
  mov rax, [rbp-160]
  mov qword ptr [rbp-248], rax
  mov rax, [rbp-192]
  mov qword ptr [rbp-256], rax
  mov rdi, 40
  call rt_alloc_fast
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-264], rax
  mov rax, [rbp-224]
  mov rdx, [rbp-264]
  mov qword ptr [rdx], rax
  mov rax, [rbp-232]
  mov rdx, [rbp-264]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-240]
  mov rdx, [rbp-264]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-248]
  mov rdx, [rbp-264]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-256]
  mov rdx, [rbp-264]
  mov qword ptr [rdx+32], rax
  mov qword ptr [rbp-272], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-280], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-272]
  mov rdx, [rbp-280]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L15
  .L14:
  call rt_alloc16
  mov qword ptr [rbp-288], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  .L15:
  jmp .L13
  .L12:
  call rt_alloc16
  mov qword ptr [rbp-296], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  .L13:
  jmp .L11
  .L10:
  call rt_alloc16
  mov qword ptr [rbp-304], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  .L11:
  jmp .L9
  .L8:
  call rt_alloc16
  mov qword ptr [rbp-312], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  .L9:
  jmp .L7
  .L6:
  call rt_alloc16
  mov qword ptr [rbp-320], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  .L7:
  jmp .L5
  .L4:
  call rt_alloc16
  mov qword ptr [rbp-328], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  .L5:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Base_x46_Store_x46_breakFirstNewline
vuna_Vuna_x46_Compiler_x46_Base_x46_Store_x46_breakFirstNewline:
  push rbx
  push r12
  push r13
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 96
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-96], 0
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-16], 0
  mov r13, rdi
  mov rbx, rsi
  mov r12, rdx
  mov qword ptr [rbp-40], rcx
  .L16:
  test r13, r13
  jg .L17
  .L16x:
  call rt_alloc16
  mov qword ptr [rbp-48], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  mov qword ptr [rbp-48], 0
  jmp .L18
  .L17:
  cmp rbx, r12
  jl .L19
  .L17x:
  call rt_alloc16
  mov qword ptr [rbp-56], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  mov qword ptr [rbp-56], 0
  jmp .L20
  .L19:
  mov rax, [rbp-40]
  mov r11, rbx
  mov r10, [rax]
  test r11, r11
  jl .L21
  cmp r11, r10
  jge .L21
  movzx rax, byte ptr [rax+r11+8]
  jmp .L22
  .L21:
  mov rax, -1
  .L22:
  mov qword ptr [rbp-64], rax
  mov rax, 10
  mov qword ptr [rbp-72], rax
  mov rdi, [rbp-64]
  mov rsi, rax
  call rt_eq_int
  test rax, rax
  je .L23
  mov qword ptr [rbp-80], rbx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-88], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, rbx
  mov rdx, [rbp-88]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-88], 0
  jmp .L24
  .L23:
  sub r13, 1
  add rbx, 1
  shl rbx, 1
  sar rbx, 1
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], rax
  jmp .L16
  .L24:
  .L20:
  .L18:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop r13
  pop r12
  pop rbx
  ret
.globl vuna_Vuna_x46_Compiler_x46_Base_x46_Store_x46_frameSplit
vuna_Vuna_x46_Compiler_x46_Base_x46_Store_x46_frameSplit:
  push rbp
  mov rbp, rsp
  sub rsp, 160
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L25:
  mov rax, [rbp-16]
  mov rax, [rax]
  mov qword ptr [rbp-24], rax
  cmp rax, 512
  jge .L26
  mov rax, [rbp-24]
  jmp .L27
  .L26:
  mov rax, 512
  .L27:
  mov qword ptr [rbp-32], rax
  add rax, 1
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-40], rax
  mov rax, 0
  mov qword ptr [rbp-48], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-56], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-64], rax
  mov rdi, [rbp-40]
  mov rsi, [rbp-48]
  mov rdx, [rbp-56]
  mov rcx, rax
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Store_x46_breakFirstNewline
  mov qword ptr [rbp-72], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-80], rax
  cmp qword ptr [rbp-80], 0
  jne .L28
  call rt_alloc16
  mov qword ptr [rbp-88], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  jmp .L29
  .L28:
  cmp qword ptr [rbp-80], 1
  jne .L30
  .L28x:
  mov rdx, [rbp-72]
  mov rax, [rdx+8]
  mov qword ptr [rbp-96], rax
  mov rdi, 0
  mov rsi, rax
  mov rdx, [rbp-16]
  call rt_str_substring
  mov qword ptr [rbp-104], rax
  mov rax, [rbp-96]
  add rax, 1
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-112], rax
  mov rax, [rbp-24]
  mov r11, [rbp-96]
  sub rax, r11
  sub rax, 1
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-120], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-128], rax
  mov rdi, [rbp-112]
  mov rsi, [rbp-120]
  mov rdx, rax
  call rt_str_substring
  mov qword ptr [rbp-136], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-144], rax
  mov rax, [rbp-104]
  mov rdx, [rbp-144]
  mov qword ptr [rdx], rax
  mov rax, [rbp-136]
  mov rdx, [rbp-144]
  mov qword ptr [rdx+8], rax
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
  jmp .L31
  .L30:
  call rt_trap_impossible
  .L31:
  .L29:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Base_x46_Store_x46_headerOk
vuna_Vuna_x46_Compiler_x46_Base_x46_Store_x46_headerOk:
  push rbp
  mov rbp, rsp
  sub rsp, 144
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  mov qword ptr [rbp-40], rcx
  .L32:
  mov rdi, [rbp-32]
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Store_x46_headerFields
  mov qword ptr [rbp-56], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-64], rax
  cmp qword ptr [rbp-64], 1
  jne .L33
  mov rdx, [rbp-56]
  mov rax, [rdx+8]
  mov qword ptr [rbp-80], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-88], rax
  mov rdx, [rbp-80]
  mov rax, [rdx+8]
  mov qword ptr [rbp-96], rax
  mov rdx, [rbp-80]
  mov rax, [rdx+16]
  mov qword ptr [rbp-104], rax
  mov rdx, [rbp-80]
  mov rax, [rdx+24]
  mov qword ptr [rbp-112], rax
  mov rdx, [rbp-80]
  mov rax, [rdx+32]
  mov rdi, [rbp-88]
  mov rsi, [rip + rt_caf_Vuna_x46_Compiler_x46_Base_x46_Store_x46_storeMagic]
  call rt_str_eq
  test rax, rax
  je .L35
  mov rdi, [rbp-96]
  mov rsi, [rbp-16]
  call rt_str_eq
  jmp .L36
  .L35:
  mov rax, 0
  .L36:
  test rax, rax
  je .L37
  .L36x:
  mov rdi, [rbp-104]
  mov rsi, [rbp-24]
  call rt_str_eq
  jmp .L38
  .L37:
  mov rax, 0
  .L38:
  test rax, rax
  je .L39
  .L38x:
  mov rax, [rbp-112]
  mov qword ptr [rbp-128], rax
  mov rax, [rbp-40]
  mov rax, [rax]
  mov qword ptr [rbp-136], rax
  mov rdi, rax
  call rt_str_from_int
  mov qword ptr [rbp-144], rax
  mov rdi, [rbp-128]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp rt_str_eq
  .L39:
  mov rax, 0
  .L40:
  jmp .L34
  .L33:
  cmp qword ptr [rbp-64], 0
  jne .L41
  .L33x:
  mov rax, 0
  jmp .L42
  .L41:
  call rt_trap_impossible
  .L42:
  .L34:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Base_x46_Store_x46_headerDigestOf
vuna_Vuna_x46_Compiler_x46_Base_x46_Store_x46_headerDigestOf:
  push rbp
  mov rbp, rsp
  sub rsp, 128
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L43:
  mov rdi, [rbp-16]
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Store_x46_headerFields
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 1
  jne .L44
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-56], rax
  mov rdx, rax
  mov rax, [rdx]
  mov rdx, [rbp-56]
  mov rax, [rdx+8]
  mov rdx, [rbp-56]
  mov rax, [rdx+16]
  mov rdx, [rbp-56]
  mov rax, [rdx+24]
  mov rdx, [rbp-56]
  mov rax, [rdx+32]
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
  jmp .L45
  .L44:
  cmp qword ptr [rbp-40], 0
  jne .L46
  .L44x:
  call rt_alloc16
  mov qword ptr [rbp-120], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  jmp .L47
  .L46:
  call rt_trap_impossible
  .L47:
  .L45:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Base_x46_Store_x46_storeHeaderOfRaw
vuna_Vuna_x46_Compiler_x46_Base_x46_Store_x46_storeHeaderOfRaw:
  push rbp
  mov rbp, rsp
  sub rsp, 240
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L48:
  mov rdi, [rbp-16]
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Store_x46_frameSplit
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-32], rax
  cmp qword ptr [rbp-32], 0
  jne .L49
  call rt_alloc16
  mov qword ptr [rbp-40], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  jmp .L50
  .L49:
  cmp qword ptr [rbp-32], 1
  jne .L51
  .L49x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov qword ptr [rbp-48], rax
  mov rdi, rax
  call vuna_Base_x46_Data_x46_Tuple_x46_Ops_x46_firstOf
  mov qword ptr [rbp-56], rax
  mov rdi, rax
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Store_x46_headerFields
  mov qword ptr [rbp-72], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-80], rax
  cmp qword ptr [rbp-80], 1
  jne .L53
  mov rdx, [rbp-72]
  mov rax, [rdx+8]
  mov qword ptr [rbp-96], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-104], rax
  mov rdx, [rbp-96]
  mov rax, [rdx+8]
  mov qword ptr [rbp-112], rax
  mov rdx, [rbp-96]
  mov rax, [rdx+16]
  mov qword ptr [rbp-120], rax
  mov rdx, [rbp-96]
  mov rax, [rdx+24]
  mov qword ptr [rbp-128], rax
  mov rdx, [rbp-96]
  mov rax, [rdx+32]
  mov qword ptr [rbp-136], rax
  mov rdi, [rbp-104]
  mov rsi, [rip + rt_caf_Vuna_x46_Compiler_x46_Base_x46_Store_x46_storeMagic]
  call rt_str_eq
  test rax, rax
  je .L55
  mov rdi, [rbp-128]
  call vuna_Base_x46_Data_x46_String_x46_parseInt
  mov qword ptr [rbp-144], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-152], rax
  cmp qword ptr [rbp-152], 1
  jne .L57
  mov rdx, [rbp-144]
  mov rax, [rdx+8]
  mov qword ptr [rbp-160], rax
  mov rax, [rbp-112]
  mov qword ptr [rbp-168], rax
  mov rax, [rbp-120]
  mov qword ptr [rbp-176], rax
  mov rax, [rbp-160]
  mov qword ptr [rbp-184], rax
  mov rax, [rbp-136]
  mov qword ptr [rbp-192], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-200], rax
  mov rax, [rbp-168]
  mov rdx, [rbp-200]
  mov qword ptr [rdx], rax
  mov rax, [rbp-176]
  mov rdx, [rbp-200]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-184]
  mov rdx, [rbp-200]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-192]
  mov rdx, [rbp-200]
  mov qword ptr [rdx+24], rax
  mov qword ptr [rbp-208], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-216], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-208]
  mov rdx, [rbp-216]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L58
  .L57:
  cmp qword ptr [rbp-152], 0
  jne .L59
  .L57x:
  call rt_alloc16
  mov qword ptr [rbp-224], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  jmp .L60
  .L59:
  call rt_trap_impossible
  .L60:
  .L58:
  jmp .L56
  .L55:
  call rt_alloc16
  mov qword ptr [rbp-232], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  .L56:
  jmp .L54
  .L53:
  cmp qword ptr [rbp-80], 0
  jne .L61
  .L53x:
  call rt_alloc16
  mov qword ptr [rbp-240], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  jmp .L62
  .L61:
  call rt_trap_impossible
  .L62:
  .L54:
  jmp .L52
  .L51:
  call rt_trap_impossible
  .L52:
  .L50:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Base_x46_Store_x46_storeReadHeaderEff_lam68
vuna_Vuna_x46_Compiler_x46_Base_x46_Store_x46_storeReadHeaderEff_lam68:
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
  mov rdx, [rbp-56]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-48]
  mov rdx, [rbp-56]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Base_x46_Store_x46_storeReadHeaderEff_lam67
vuna_Vuna_x46_Compiler_x46_Base_x46_Store_x46_storeReadHeaderEff_lam67:
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rsi
  mov rdi, rsi
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Store_x46_storeHeaderOfRaw
  mov qword ptr [rbp-24], rax
  call rt_alloc32
  mov qword ptr [rbp-32], rax
  lea rax, [rip + vuna_Vuna_x46_Compiler_x46_Base_x46_Store_x46_storeReadHeaderEff_lam68]
  mov rdx, [rbp-32]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-32]
  mov qword ptr [rdx+8], 2
  mov rax, [rbp-24]
  mov rdx, [rbp-32]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Base_x46_Store_x46_storeReadHeaderEff_lam70
vuna_Vuna_x46_Compiler_x46_Base_x46_Store_x46_storeReadHeaderEff_lam70:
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
  jne .L71
  mov rsi, [rbp-80]
  mov rdx, [rbp-88]
  mov rdi, [rbp-72]
  mov r11, [rdi]
  call r11
  jmp .L72
  .L71:
  mov rax, [rbp-88]
  push rax
  mov rax, [rbp-80]
  push rax
  mov rdx, rsp
  mov rsi, 2
  mov rdi, [rbp-72]
  call rt_apply
  add rsp, 16
  .L72:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Base_x46_Store_x46_storeReadHeaderEff_lam69
vuna_Vuna_x46_Compiler_x46_Base_x46_Store_x46_storeReadHeaderEff_lam69:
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
  lea rax, [rip + vuna_Vuna_x46_Compiler_x46_Base_x46_Store_x46_storeReadHeaderEff_lam70]
  mov rdx, [rbp-64]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-64]
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-24]
  mov rdx, [rbp-64]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-32]
  mov rdx, [rbp-64]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-40]
  mov rdx, [rbp-64]
  mov qword ptr [rdx+32], rax
  mov rax, rdx
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-48]
  mov rax, [rax+8]
  cmp rax, 2
  jne .L73
  mov rsi, [rbp-56]
  mov rdx, [rbp-72]
  mov rdi, [rbp-48]
  mov r11, [rdi]
  call r11
  jmp .L74
  .L73:
  mov rax, [rbp-72]
  push rax
  mov rax, [rbp-56]
  push rax
  mov rdx, rsp
  mov rsi, 2
  mov rdi, [rbp-48]
  call rt_apply
  add rsp, 16
  .L74:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Base_x46_Store_x46_storeReadHeaderEff_lam75
vuna_Vuna_x46_Compiler_x46_Base_x46_Store_x46_storeReadHeaderEff_lam75:
  push rbp
  mov rbp, rsp
  sub rsp, 64
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-16], 0
  mov rax, rsi
  mov qword ptr [rbp-32], rdx
  call rt_alloc16
  mov qword ptr [rbp-40], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  mov qword ptr [rbp-48], rax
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
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Base_x46_Store_x46_storeReadHeaderEff_lam64
vuna_Vuna_x46_Compiler_x46_Base_x46_Store_x46_storeReadHeaderEff_lam64:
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
  test rsi, rsi
  je .L65
  mov rdi, [rbp-16]
  mov rsi, rax
  mov rdx, 0
  mov rcx, 512
  call vuna_Base_x46_Effect_x46_Fs_x46_fsReadFileRange
  mov qword ptr [rbp-40], rax
  lea rax, [rip + vuna_static_vuna_Vuna_x46_Compiler_x46_Base_x46_Store_x46_storeReadHeaderEff_lam67_1]
  mov qword ptr [rbp-48], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-56], rax
  lea rax, [rip + vuna_Vuna_x46_Compiler_x46_Base_x46_Store_x46_storeReadHeaderEff_lam69]
  mov rdx, [rbp-56]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-56]
  mov qword ptr [rdx+8], 2
  mov rax, [rbp-40]
  mov rdx, [rbp-56]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-48]
  mov rdx, [rbp-56]
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  jmp .L66
  .L65:
  lea rax, [rip + vuna_static_vuna_Vuna_x46_Compiler_x46_Base_x46_Store_x46_storeReadHeaderEff_lam75_2]
  .L66:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Base_x46_Store_x46_storeReadHeaderEff_lam77
vuna_Vuna_x46_Compiler_x46_Base_x46_Store_x46_storeReadHeaderEff_lam77:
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
  jne .L78
  mov rsi, [rbp-80]
  mov rdx, [rbp-88]
  mov rdi, [rbp-72]
  mov r11, [rdi]
  call r11
  jmp .L79
  .L78:
  mov rax, [rbp-88]
  push rax
  mov rax, [rbp-80]
  push rax
  mov rdx, rsp
  mov rsi, 2
  mov rdi, [rbp-72]
  call rt_apply
  add rsp, 16
  .L79:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Base_x46_Store_x46_storeReadHeaderEff_lam76
vuna_Vuna_x46_Compiler_x46_Base_x46_Store_x46_storeReadHeaderEff_lam76:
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
  lea rax, [rip + vuna_Vuna_x46_Compiler_x46_Base_x46_Store_x46_storeReadHeaderEff_lam77]
  mov rdx, [rbp-64]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-64]
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-24]
  mov rdx, [rbp-64]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-32]
  mov rdx, [rbp-64]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-40]
  mov rdx, [rbp-64]
  mov qword ptr [rdx+32], rax
  mov rax, rdx
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-48]
  mov rax, [rax+8]
  cmp rax, 2
  jne .L80
  mov rsi, [rbp-56]
  mov rdx, [rbp-72]
  mov rdi, [rbp-48]
  mov r11, [rdi]
  call r11
  jmp .L81
  .L80:
  mov rax, [rbp-72]
  push rax
  mov rax, [rbp-56]
  push rax
  mov rdx, rsp
  mov rsi, 2
  mov rdi, [rbp-48]
  call rt_apply
  add rsp, 16
  .L81:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Base_x46_Store_x46_storeReadHeaderEff
vuna_Vuna_x46_Compiler_x46_Base_x46_Store_x46_storeReadHeaderEff:
  push rbp
  mov rbp, rsp
  sub rsp, 64
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L63:
  mov rdi, [rbp-16]
  mov rsi, [rbp-24]
  call vuna_Base_x46_Effect_x46_Fs_x46_fsFileExists
  mov qword ptr [rbp-32], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-40], rax
  lea rax, [rip + vuna_Vuna_x46_Compiler_x46_Base_x46_Store_x46_storeReadHeaderEff_lam64]
  mov rdx, [rbp-40]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-40]
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-16]
  mov rdx, [rbp-40]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-24]
  mov rdx, [rbp-40]
  mov qword ptr [rdx+24], rax
  mov qword ptr [rbp-48], rdx
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-56], rax
  lea rax, [rip + vuna_Vuna_x46_Compiler_x46_Base_x46_Store_x46_storeReadHeaderEff_lam76]
  mov rdx, [rbp-56]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-56]
  mov qword ptr [rdx+8], 2
  mov rax, [rbp-32]
  mov rdx, [rbp-56]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-48]
  mov rdx, [rbp-56]
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Base_x46_Store_x46_storeDecode
vuna_Vuna_x46_Compiler_x46_Base_x46_Store_x46_storeDecode:
  push rbp
  mov rbp, rsp
  sub rsp, 176
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  .L82:
  mov rdi, [rbp-32]
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Store_x46_frameSplit
  mov qword ptr [rbp-40], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-48], rax
  cmp qword ptr [rbp-48], 0
  jne .L83
  call rt_alloc16
  mov qword ptr [rbp-56], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  jmp .L84
  .L83:
  cmp qword ptr [rbp-48], 1
  jne .L85
  .L83x:
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov qword ptr [rbp-64], rax
  mov rdi, rax
  call vuna_Base_x46_Data_x46_Tuple_x46_Ops_x46_secondOf
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-80], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-88], rax
  mov rdi, [rbp-64]
  call vuna_Base_x46_Data_x46_Tuple_x46_Ops_x46_firstOf
  mov qword ptr [rbp-96], rax
  mov rax, [rbp-72]
  mov qword ptr [rbp-104], rax
  mov rdi, [rbp-80]
  mov rsi, [rbp-88]
  mov rdx, [rbp-96]
  mov rcx, rax
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Store_x46_headerOk
  test rax, rax
  je .L87
  mov rdi, [rip + rt_caf_Eq_3a1097edcb32d251_String]
  call vuna_Eq_3a1097edcb32d251_Base_x36_46_x36_Data_x36_46_x36_Maybe_x36_46_x36_Maybe_a
  mov qword ptr [rbp-112], rax
  mov rdi, [rbp-64]
  call vuna_Base_x46_Data_x46_Tuple_x46_Ops_x46_firstOf
  mov qword ptr [rbp-120], rax
  mov rdi, rax
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Store_x46_headerDigestOf
  mov qword ptr [rbp-128], rax
  mov rdi, [rbp-72]
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Hash_x46_contentAddress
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
  mov qword ptr [rbp-152], rax
  mov rdi, [rbp-112]
  mov rsi, [rbp-128]
  mov rdx, rax
  call vuna_Base_x46_Class_x46_Eq_x46__x61__x61_
  jmp .L88
  .L87:
  mov rax, 0
  .L88:
  test rax, rax
  je .L89
  .L88x:
  mov rax, [rbp-72]
  mov qword ptr [rbp-160], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-168], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-160]
  mov rdx, [rbp-168]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L90
  .L89:
  call rt_alloc16
  mov qword ptr [rbp-176], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  .L90:
  jmp .L86
  .L85:
  call rt_trap_impossible
  .L86:
  .L84:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Base_x46_Store_x46_storeWriteIfChangedEff_lam98
vuna_Vuna_x46_Compiler_x46_Base_x46_Store_x46_storeWriteIfChangedEff_lam98:
  push rbp
  mov rbp, rsp
  sub rsp, 48
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-16], 0
  mov rax, rsi
  mov qword ptr [rbp-32], rdx
  mov rax, 0
  mov qword ptr [rbp-40], rax
  call rt_alloc32
  mov qword ptr [rbp-48], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-32]
  mov rdx, [rbp-48]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-40]
  mov rdx, [rbp-48]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Base_x46_Store_x46_storeWriteIfChangedEff_lam95
vuna_Vuna_x46_Compiler_x46_Base_x46_Store_x46_storeWriteIfChangedEff_lam95:
  push rbp
  mov rbp, rsp
  sub rsp, 48
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-48], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov rax, [rdi+24]
  mov qword ptr [rbp-24], rax
  mov rax, [rdi+32]
  mov qword ptr [rbp-32], rax
  mov qword ptr [rbp-40], rsi
  mov rdi, rsi
  mov rsi, rax
  call rt_str_eq
  test rax, rax
  je .L96
  lea rax, [rip + vuna_static_vuna_Vuna_x46_Compiler_x46_Base_x46_Store_x46_storeWriteIfChangedEff_lam98_2]
  jmp .L97
  .L96:
  mov rdi, [rbp-16]
  mov rsi, [rbp-24]
  mov rdx, [rbp-32]
  call vuna_Base_x46_Effect_x46_Fs_x46_fsWriteFileAtomic
  .L97:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Base_x46_Store_x46_storeWriteIfChangedEff_lam100
vuna_Vuna_x46_Compiler_x46_Base_x46_Store_x46_storeWriteIfChangedEff_lam100:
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
  jne .L101
  mov rsi, [rbp-80]
  mov rdx, [rbp-88]
  mov rdi, [rbp-72]
  mov r11, [rdi]
  call r11
  jmp .L102
  .L101:
  mov rax, [rbp-88]
  push rax
  mov rax, [rbp-80]
  push rax
  mov rdx, rsp
  mov rsi, 2
  mov rdi, [rbp-72]
  call rt_apply
  add rsp, 16
  .L102:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Base_x46_Store_x46_storeWriteIfChangedEff_lam99
vuna_Vuna_x46_Compiler_x46_Base_x46_Store_x46_storeWriteIfChangedEff_lam99:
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
  lea rax, [rip + vuna_Vuna_x46_Compiler_x46_Base_x46_Store_x46_storeWriteIfChangedEff_lam100]
  mov rdx, [rbp-64]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-64]
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-24]
  mov rdx, [rbp-64]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-32]
  mov rdx, [rbp-64]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-40]
  mov rdx, [rbp-64]
  mov qword ptr [rdx+32], rax
  mov rax, rdx
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-48]
  mov rax, [rax+8]
  cmp rax, 2
  jne .L103
  mov rsi, [rbp-56]
  mov rdx, [rbp-72]
  mov rdi, [rbp-48]
  mov r11, [rdi]
  call r11
  jmp .L104
  .L103:
  mov rax, [rbp-72]
  push rax
  mov rax, [rbp-56]
  push rax
  mov rdx, rsp
  mov rsi, 2
  mov rdi, [rbp-48]
  call rt_apply
  add rsp, 16
  .L104:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Base_x46_Store_x46_storeWriteIfChangedEff_lam92
vuna_Vuna_x46_Compiler_x46_Base_x46_Store_x46_storeWriteIfChangedEff_lam92:
  push rbp
  mov rbp, rsp
  sub rsp, 80
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-80], 0
  mov qword ptr [rbp-40], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov rax, [rdi+24]
  mov qword ptr [rbp-24], rax
  mov rax, [rdi+32]
  mov qword ptr [rbp-32], rax
  test rsi, rsi
  je .L93
  mov rdi, [rbp-16]
  mov rsi, [rbp-24]
  call vuna_Base_x46_Effect_x46_Fs_x46_fsReadFile
  mov qword ptr [rbp-48], rax
  mov rdi, 40
  call rt_alloc_fast
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-56], rax
  lea rax, [rip + vuna_Vuna_x46_Compiler_x46_Base_x46_Store_x46_storeWriteIfChangedEff_lam95]
  mov rdx, [rbp-56]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-56]
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-16]
  mov rdx, [rbp-56]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-24]
  mov rdx, [rbp-56]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-32]
  mov rdx, [rbp-56]
  mov qword ptr [rdx+32], rax
  mov rax, rdx
  mov qword ptr [rbp-64], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-72], rax
  lea rax, [rip + vuna_Vuna_x46_Compiler_x46_Base_x46_Store_x46_storeWriteIfChangedEff_lam99]
  mov rdx, [rbp-72]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-72]
  mov qword ptr [rdx+8], 2
  mov rax, [rbp-48]
  mov rdx, [rbp-72]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-64]
  mov rdx, [rbp-72]
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  jmp .L94
  .L93:
  mov rdi, [rbp-16]
  mov rsi, [rbp-24]
  mov rdx, [rbp-32]
  call vuna_Base_x46_Effect_x46_Fs_x46_fsWriteFileAtomic
  .L94:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Base_x46_Store_x46_storeWriteIfChangedEff_lam106
vuna_Vuna_x46_Compiler_x46_Base_x46_Store_x46_storeWriteIfChangedEff_lam106:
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
  jne .L107
  mov rsi, [rbp-80]
  mov rdx, [rbp-88]
  mov rdi, [rbp-72]
  mov r11, [rdi]
  call r11
  jmp .L108
  .L107:
  mov rax, [rbp-88]
  push rax
  mov rax, [rbp-80]
  push rax
  mov rdx, rsp
  mov rsi, 2
  mov rdi, [rbp-72]
  call rt_apply
  add rsp, 16
  .L108:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Base_x46_Store_x46_storeWriteIfChangedEff_lam105
vuna_Vuna_x46_Compiler_x46_Base_x46_Store_x46_storeWriteIfChangedEff_lam105:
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
  lea rax, [rip + vuna_Vuna_x46_Compiler_x46_Base_x46_Store_x46_storeWriteIfChangedEff_lam106]
  mov rdx, [rbp-64]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-64]
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-24]
  mov rdx, [rbp-64]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-32]
  mov rdx, [rbp-64]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-40]
  mov rdx, [rbp-64]
  mov qword ptr [rdx+32], rax
  mov rax, rdx
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-48]
  mov rax, [rax+8]
  cmp rax, 2
  jne .L109
  mov rsi, [rbp-56]
  mov rdx, [rbp-72]
  mov rdi, [rbp-48]
  mov r11, [rdi]
  call r11
  jmp .L110
  .L109:
  mov rax, [rbp-72]
  push rax
  mov rax, [rbp-56]
  push rax
  mov rdx, rsp
  mov rsi, 2
  mov rdi, [rbp-48]
  call rt_apply
  add rsp, 16
  .L110:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Base_x46_Store_x46_storeWriteIfChangedEff
vuna_Vuna_x46_Compiler_x46_Base_x46_Store_x46_storeWriteIfChangedEff:
  push rbp
  mov rbp, rsp
  sub rsp, 96
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  mov qword ptr [rbp-40], rcx
  mov qword ptr [rbp-48], r8
  .L91:
  mov rdi, [rbp-24]
  mov rsi, [rbp-32]
  mov rdx, [rbp-48]
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Store_x46_storeEncode
  mov qword ptr [rbp-56], rax
  mov rdi, [rbp-16]
  mov rsi, [rbp-40]
  call vuna_Base_x46_Effect_x46_Fs_x46_fsFileExists
  mov qword ptr [rbp-64], rax
  mov rdi, 40
  call rt_alloc_fast
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-72], rax
  lea rax, [rip + vuna_Vuna_x46_Compiler_x46_Base_x46_Store_x46_storeWriteIfChangedEff_lam92]
  mov rdx, [rbp-72]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-72]
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-16]
  mov rdx, [rbp-72]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-40]
  mov rdx, [rbp-72]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-56]
  mov rdx, [rbp-72]
  mov qword ptr [rdx+32], rax
  mov qword ptr [rbp-80], rdx
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-88], rax
  lea rax, [rip + vuna_Vuna_x46_Compiler_x46_Base_x46_Store_x46_storeWriteIfChangedEff_lam105]
  mov rdx, [rbp-88]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-88]
  mov qword ptr [rdx+8], 2
  mov rax, [rbp-64]
  mov rdx, [rbp-88]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-80]
  mov rdx, [rbp-88]
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Base_x46_Store_x46_storeDropPastSlash
vuna_Vuna_x46_Compiler_x46_Base_x46_Store_x46_storeDropPastSlash:
  push rbp
  mov rbp, rsp
  sub rsp, 64
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-16], rdi
  .L111:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-32], rax
  cmp qword ptr [rbp-32], 1
  jne .L112
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov qword ptr [rbp-40], rax
  mov rdx, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-48], rax
  mov rax, [rbp-40]
  cmp rax, 47
  jne .L114
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  jmp .L115
  .L114:
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-16], rax
  jmp .L111
  .L115:
  jmp .L113
  .L112:
  cmp qword ptr [rbp-32], 0
  jne .L116
  .L112x:
  call rt_alloc16
  mov qword ptr [rbp-56], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  mov qword ptr [rbp-56], 0
  jmp .L117
  .L116:
  call rt_trap_impossible
  .L117:
  .L113:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Base_x46_Store_x46_storeParentOf
vuna_Vuna_x46_Compiler_x46_Base_x46_Store_x46_storeParentOf:
  push rbp
  mov rbp, rsp
  sub rsp, 192
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L118:
  mov rdi, [rbp-16]
  call rt_strUnpack
  mov qword ptr [rbp-24], rax
  mov rdi, rax
  call vuna_Base_x46_Data_x46_List_x46_reverse
  mov qword ptr [rbp-32], rax
  mov rdi, rax
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Store_x46_storeDropPastSlash
  mov qword ptr [rbp-40], rax
  mov rdi, rax
  call vuna_Base_x46_Data_x46_List_x46_length
  mov qword ptr [rbp-48], rax
  mov rdi, rax
  call rt_nat_to_int
  mov qword ptr [rbp-56], rax
  mov rdi, [rbp-24]
  call vuna_Base_x46_Data_x46_List_x46_reverse
  mov qword ptr [rbp-64], rax
  mov rdi, rax
  call vuna_Base_x46_Data_x46_List_x46_length
  mov qword ptr [rbp-72], rax
  mov rdi, rax
  call rt_nat_to_int
  mov qword ptr [rbp-80], rax
  mov rdi, [rbp-56]
  mov rsi, rax
  call rt_eq_int
  test rax, rax
  je .L119
  lea rax, [rip + .Llit_4]
  jmp .L120
  .L119:
  mov rdi, [rbp-40]
  call vuna_Base_x46_Data_x46_List_x46_reverse
  mov qword ptr [rbp-88], rax
  mov rdi, rax
  call rt_strPack
  mov qword ptr [rbp-96], rax
  mov qword ptr [rbp-104], rax
  lea rax, [rip + .Llit_5]
  mov qword ptr [rbp-112], rax
  mov rdi, [rbp-104]
  mov rsi, rax
  call rt_str_eq
  test rax, rax
  je .L121
  lea rax, [rip + .Llit_6]
  mov qword ptr [rbp-120], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-128], rax
  mov rdi, [rbp-120]
  mov rsi, rax
  call vuna_Base_x46_Data_x46_String_x46_startsWith
  test rax, rax
  je .L123
  lea rax, [rip + .Llit_6]
  jmp .L124
  .L123:
  lea rax, [rip + .Llit_4]
  .L124:
  jmp .L122
  .L121:
  lea rax, [rip + .Llit_6]
  mov qword ptr [rbp-136], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-144], rax
  mov rdi, [rbp-136]
  mov rsi, rax
  call vuna_Base_x46_Data_x46_String_x46_startsWith
  test rax, rax
  je .L125
  lea rax, [rip + .Llit_6]
  mov qword ptr [rbp-152], rax
  mov rax, [rbp-96]
  mov qword ptr [rbp-160], rax
  mov rdi, [rbp-152]
  mov rsi, rax
  call vuna_Base_x46_Data_x46_String_x46_startsWith
  mov qword ptr [rbp-168], rax
  mov rdi, rax
  call vuna_Base_x46_Data_x46_Bool_x46_not
  jmp .L126
  .L125:
  mov rax, 0
  .L126:
  test rax, rax
  je .L127
  .L126x:
  lea rax, [rip + .Llit_6]
  mov qword ptr [rbp-176], rax
  mov rax, [rbp-96]
  mov qword ptr [rbp-184], rax
  mov rdi, [rbp-176]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp rt_str_concat
  .L127:
  mov rax, [rbp-96]
  .L128:
  .L122:
  .L120:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_gv_Vuna_x46_Compiler_x46_Base_x46_Store_x46_storeParentOf
vuna_gv_Vuna_x46_Compiler_x46_Base_x46_Store_x46_storeParentOf:
  mov rdi, rsi
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Store_x46_storeParentOf
.globl vuna_Vuna_x46_Compiler_x46_Base_x46_Store_x46_storeParentPathOf
vuna_Vuna_x46_Compiler_x46_Base_x46_Store_x46_storeParentPathOf:
  lea rax, [rip + vuna_static_vuna_gv_Vuna_x46_Compiler_x46_Base_x46_Store_x46_storeParentOf_1]
  ret
.section .note.GNU-stack,"",@progbits
