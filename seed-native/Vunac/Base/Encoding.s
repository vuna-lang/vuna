.intel_syntax noprefix
.section .rodata
.Llit_0:
  .quad 1
  .ascii "#"
.Llit_1:
  .quad 1
  .ascii ";"
.Llit_2:
  .quad 1
  .ascii "i"
.Llit_3:
  .quad 1
  .ascii "s"
.Llit_4:
  .quad 1
  .ascii ":"
.Llit_5:
  .quad 2
  .ascii "b1"
.Llit_6:
  .quad 2
  .ascii "b0"
.Llit_7:
  .quad 1
  .ascii "["
.Llit_8:
  .quad 1
  .ascii "1"
.Llit_9:
  .quad 1
  .ascii "0"
.section .text
.globl vuna_Vunac_x46_Base_x46_Encoding_x46_curOf
vuna_Vunac_x46_Base_x46_Encoding_x46_curOf:
  push rbp
  mov rbp, rsp
  sub rsp, 48
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .p2align 4
  .L0:
  mov rax, [rbp-16]
  mov qword ptr [rbp-24], rax
  mov rax, 0
  mov qword ptr [rbp-32], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-40], rax
  mov rax, [rbp-24]
  mov rdx, [rbp-40]
  mov qword ptr [rdx], rax
  mov rax, [rbp-32]
  mov rdx, [rbp-40]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Base_x46_Encoding_x46_curAtEnd
vuna_Vunac_x46_Base_x46_Encoding_x46_curAtEnd:
  push rbp
  mov rbp, rsp
  sub rsp, 64
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L1:
  mov rax, [rbp-16]
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx+8]
  mov qword ptr [rbp-32], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-40], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-48], rax
  mov rdi, rax
  call rt_str_length
  mov qword ptr [rbp-56], rax
  mov rdi, [rbp-32]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp rt_ge_int
.globl vuna_Vunac_x46_Base_x46_Encoding_x46_curChar
vuna_Vunac_x46_Base_x46_Encoding_x46_curChar:
  push rbp
  mov rbp, rsp
  sub rsp, 96
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L2:
  mov rax, [rbp-16]
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx+8]
  mov qword ptr [rbp-32], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-40], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-48], rax
  mov rdi, rax
  call rt_str_length
  mov qword ptr [rbp-56], rax
  mov rdi, [rbp-32]
  mov rsi, rax
  call rt_lt_int
  test rax, rax
  je .L3
  mov rax, [rbp-16]
  mov qword ptr [rbp-64], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-80], rax
  mov rdx, rax
  mov rax, [rdx+8]
  mov qword ptr [rbp-88], rax
  mov rdi, [rbp-72]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp rt_str_at
  .L3:
  mov rax, -1
  .L4:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Base_x46_Encoding_x46_curSkip
vuna_Vunac_x46_Base_x46_Encoding_x46_curSkip:
  push rbp
  mov rbp, rsp
  sub rsp, 80
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L5:
  mov rax, [rbp-16]
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-32], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-40], rax
  mov rdx, rax
  mov rax, [rdx+8]
  mov qword ptr [rbp-48], rax
  mov rax, 1
  mov qword ptr [rbp-56], rax
  mov rdi, [rbp-48]
  mov rsi, rax
  call rt_add
  mov qword ptr [rbp-64], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-32]
  mov rdx, [rbp-72]
  mov qword ptr [rdx], rax
  mov rax, [rbp-64]
  mov rdx, [rbp-72]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Base_x46_Encoding_x46_curSlice
vuna_Vunac_x46_Base_x46_Encoding_x46_curSlice:
  push rbp
  mov rbp, rsp
  sub rsp, 64
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  .p2align 4
  .L6:
  mov rax, [rbp-24]
  mov qword ptr [rbp-40], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-48], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-56], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-64], rax
  mov rdi, [rbp-40]
  mov rsi, [rbp-48]
  mov rdx, rax
  mov rsp, rbp
  pop rbp
  jmp rt_str_substring
.globl vuna_Vunac_x46_Base_x46_Encoding_x46_lenOf
vuna_Vunac_x46_Base_x46_Encoding_x46_lenOf:
  push rbp
  mov rbp, rsp
  sub rsp, 64
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-16], rdi
  .L7:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-32], rax
  cmp qword ptr [rbp-32], 1
  jne .L8
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov rdx, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-48], rax
  mov rax, 1
  mov qword ptr [rbp-56], rax
  mov rdi, [rbp-48]
  mov qword ptr [rbp-48], 0
  call vuna_Vunac_x46_Base_x46_Encoding_x46_lenOf
  mov qword ptr [rbp-64], rax
  mov rdi, [rbp-56]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp rt_add
  .L8:
  cmp qword ptr [rbp-32], 0
  jne .L10
  .L8x:
  mov rax, 0
  jmp .L11
  .L10:
  call rt_trap_impossible
  .L11:
  .L9:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Base_x46_Encoding_x46_encConcat
vuna_Vunac_x46_Base_x46_Encoding_x46_encConcat:
  push rbp
  mov rbp, rsp
  sub rsp, 16
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .p2align 4
  .L12:
  mov rdi, [rbp-16]
  mov rsp, rbp
  pop rbp
  jmp rt_strConcatMany
.globl vuna_Vunac_x46_Base_x46_Encoding_x46_encTop
vuna_Vunac_x46_Base_x46_Encoding_x46_encTop:
  push rbp
  mov rbp, rsp
  sub rsp, 64
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L13:
  mov rax, [rbp-16]
  mov qword ptr [rbp-32], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-40], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-48], rax
  mov rax, [rbp-32]
  mov rax, [rax+8]
  cmp rax, 2
  jne .L14
  mov rsi, [rbp-40]
  mov rdx, [rbp-48]
  mov rdi, [rbp-32]
  mov r11, [rdi]
  call r11
  jmp .L15
  .L14:
  mov rax, [rbp-48]
  push rax
  mov rax, [rbp-40]
  push rax
  mov rdx, rsp
  mov rsi, 2
  mov rdi, [rbp-32]
  call rt_apply
  add rsp, 16
  .L15:
  mov qword ptr [rbp-56], rax
  mov rdi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vunac_x46_Base_x46_Encoding_x46_encConcat
.globl vuna_Vunac_x46_Base_x46_Encoding_x46_encTag
vuna_Vunac_x46_Base_x46_Encoding_x46_encTag:
  push rbp
  mov rbp, rsp
  sub rsp, 96
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L16:
  lea rax, [rip + .Llit_0]
  mov qword ptr [rbp-32], rax
  mov rdi, [rbp-16]
  call rt_str_from_int
  mov qword ptr [rbp-40], rax
  lea rax, [rip + .Llit_1]
  mov qword ptr [rbp-48], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-56], rax
  call rt_alloc32
  mov qword ptr [rbp-64], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-48]
  mov rdx, [rbp-64]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-56]
  mov rdx, [rbp-64]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-72], rdx
  call rt_alloc32
  mov qword ptr [rbp-80], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-40]
  mov rdx, [rbp-80]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-72]
  mov rdx, [rbp-80]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-88], rdx
  call rt_alloc32
  mov qword ptr [rbp-96], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-32]
  mov rdx, [rbp-96]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-88]
  mov rdx, [rbp-96]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Base_x46_Encoding_x46_encInt
vuna_Vunac_x46_Base_x46_Encoding_x46_encInt:
  push rbp
  mov rbp, rsp
  sub rsp, 96
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L17:
  lea rax, [rip + .Llit_2]
  mov qword ptr [rbp-32], rax
  mov rdi, [rbp-16]
  call rt_str_from_int
  mov qword ptr [rbp-40], rax
  lea rax, [rip + .Llit_1]
  mov qword ptr [rbp-48], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-56], rax
  call rt_alloc32
  mov qword ptr [rbp-64], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-48]
  mov rdx, [rbp-64]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-56]
  mov rdx, [rbp-64]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-72], rdx
  call rt_alloc32
  mov qword ptr [rbp-80], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-40]
  mov rdx, [rbp-80]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-72]
  mov rdx, [rbp-80]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-88], rdx
  call rt_alloc32
  mov qword ptr [rbp-96], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-32]
  mov rdx, [rbp-96]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-88]
  mov rdx, [rbp-96]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Base_x46_Encoding_x46_encStr
vuna_Vunac_x46_Base_x46_Encoding_x46_encStr:
  push rbp
  mov rbp, rsp
  sub rsp, 128
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L18:
  lea rax, [rip + .Llit_3]
  mov qword ptr [rbp-32], rax
  mov rax, [rbp-16]
  mov rax, [rax]
  mov qword ptr [rbp-40], rax
  mov rdi, rax
  call rt_str_from_int
  mov qword ptr [rbp-48], rax
  lea rax, [rip + .Llit_4]
  mov qword ptr [rbp-56], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-64], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-72], rax
  call rt_alloc32
  mov qword ptr [rbp-80], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-64]
  mov rdx, [rbp-80]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-72]
  mov rdx, [rbp-80]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-88], rdx
  call rt_alloc32
  mov qword ptr [rbp-96], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-56]
  mov rdx, [rbp-96]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-88]
  mov rdx, [rbp-96]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-104], rdx
  call rt_alloc32
  mov qword ptr [rbp-112], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-48]
  mov rdx, [rbp-112]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-104]
  mov rdx, [rbp-112]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-120], rdx
  call rt_alloc32
  mov qword ptr [rbp-128], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-32]
  mov rdx, [rbp-128]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-120]
  mov rdx, [rbp-128]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Base_x46_Encoding_x46_encBool
vuna_Vunac_x46_Base_x46_Encoding_x46_encBool:
  push rbp
  mov rbp, rsp
  sub rsp, 80
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L19:
  mov rax, [rbp-16]
  test rax, rax
  je .L20
  lea rax, [rip + .Llit_5]
  mov qword ptr [rbp-32], rax
  mov rax, [rbp-24]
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
  jmp .L21
  .L20:
  lea rax, [rip + .Llit_6]
  mov qword ptr [rbp-56], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-64], rax
  call rt_alloc32
  mov qword ptr [rbp-72], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-56]
  mov rdx, [rbp-72]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-64]
  mov rdx, [rbp-72]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  .L21:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Base_x46_Encoding_x46_encListGo
vuna_Vunac_x46_Base_x46_Encoding_x46_encListGo:
  push rbp
  mov rbp, rsp
  sub rsp, 96
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-96], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  .L22:
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-40], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-48], rax
  cmp qword ptr [rbp-48], 1
  jne .L23
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov qword ptr [rbp-56], rax
  mov rdx, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-64], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-80], rax
  mov rdi, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov rsi, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  call vuna_Vunac_x46_Base_x46_Encoding_x46_encListGo
  mov qword ptr [rbp-88], rax
  mov rax, [rbp-72]
  mov rax, [rax+8]
  cmp rax, 2
  jne .L25
  mov rsi, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov rdx, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov rdi, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov r11, [rdi]
  mov rsp, rbp
  pop rbp
  jmp r11
  .L25:
  mov rax, [rbp-88]
  push rax
  mov rax, [rbp-80]
  push rax
  mov rdx, rsp
  mov rsi, 2
  mov rdi, [rbp-72]
  call rt_apply
  add rsp, 16
  .L26:
  jmp .L24
  .L23:
  cmp qword ptr [rbp-48], 0
  jne .L27
  .L23x:
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  jmp .L28
  .L27:
  call rt_trap_impossible
  .L28:
  .L24:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Base_x46_Encoding_x46_encList
vuna_Vunac_x46_Base_x46_Encoding_x46_encList:
  push rbp
  mov rbp, rsp
  sub rsp, 112
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  .L29:
  lea rax, [rip + .Llit_7]
  mov qword ptr [rbp-40], rax
  mov rdi, [rbp-24]
  call vuna_Vunac_x46_Base_x46_Encoding_x46_lenOf
  mov qword ptr [rbp-48], rax
  mov rdi, rax
  call rt_str_from_int
  mov qword ptr [rbp-56], rax
  lea rax, [rip + .Llit_4]
  mov qword ptr [rbp-64], rax
  mov rdi, [rbp-16]
  mov rsi, [rbp-24]
  mov rdx, [rbp-32]
  call vuna_Vunac_x46_Base_x46_Encoding_x46_encListGo
  mov qword ptr [rbp-72], rax
  call rt_alloc32
  mov qword ptr [rbp-80], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-64]
  mov rdx, [rbp-80]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-72]
  mov rdx, [rbp-80]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-88], rdx
  call rt_alloc32
  mov qword ptr [rbp-96], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-56]
  mov rdx, [rbp-96]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-88]
  mov rdx, [rbp-96]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-104], rdx
  call rt_alloc32
  mov qword ptr [rbp-112], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-40]
  mov rdx, [rbp-112]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-104]
  mov rdx, [rbp-112]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Base_x46_Encoding_x46_encMaybe
vuna_Vunac_x46_Base_x46_Encoding_x46_encMaybe:
  push rbp
  mov rbp, rsp
  sub rsp, 128
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  .L30:
  mov rax, [rbp-24]
  mov qword ptr [rbp-40], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-48], rax
  cmp qword ptr [rbp-48], 1
  jne .L31
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov qword ptr [rbp-56], rax
  lea rax, [rip + .Llit_8]
  mov qword ptr [rbp-64], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-80], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-88], rax
  mov rax, [rbp-72]
  mov rax, [rax+8]
  cmp rax, 2
  jne .L33
  mov rsi, [rbp-80]
  mov rdx, [rbp-88]
  mov rdi, [rbp-72]
  mov r11, [rdi]
  call r11
  jmp .L34
  .L33:
  mov rax, [rbp-88]
  push rax
  mov rax, [rbp-80]
  push rax
  mov rdx, rsp
  mov rsi, 2
  mov rdi, [rbp-72]
  call rt_apply
  add rsp, 16
  .L34:
  mov qword ptr [rbp-96], rax
  call rt_alloc32
  mov qword ptr [rbp-104], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-64]
  mov rdx, [rbp-104]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-96]
  mov rdx, [rbp-104]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  jmp .L32
  .L31:
  cmp qword ptr [rbp-48], 0
  jne .L35
  .L31x:
  lea rax, [rip + .Llit_9]
  mov qword ptr [rbp-112], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-120], rax
  call rt_alloc32
  mov qword ptr [rbp-128], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-112]
  mov rdx, [rbp-128]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-120]
  mov rdx, [rbp-128]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  jmp .L36
  .L35:
  call rt_trap_impossible
  .L36:
  .L32:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Base_x46_Encoding_x46_encPair
vuna_Vunac_x46_Base_x46_Encoding_x46_encPair:
  push rbp
  mov rbp, rsp
  sub rsp, 112
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  mov qword ptr [rbp-40], rcx
  .L37:
  mov rax, [rbp-32]
  mov qword ptr [rbp-48], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-56], rax
  mov rdx, [rbp-48]
  mov rax, [rdx+8]
  mov qword ptr [rbp-64], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-80], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-88], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-96], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-104], rax
  mov rax, [rbp-88]
  mov rax, [rax+8]
  cmp rax, 2
  jne .L38
  mov rsi, [rbp-96]
  mov rdx, [rbp-104]
  mov rdi, [rbp-88]
  mov r11, [rdi]
  call r11
  jmp .L39
  .L38:
  mov rax, [rbp-104]
  push rax
  mov rax, [rbp-96]
  push rax
  mov rdx, rsp
  mov rsi, 2
  mov rdi, [rbp-88]
  call rt_apply
  add rsp, 16
  .L39:
  mov qword ptr [rbp-112], rax
  mov rax, [rbp-72]
  mov rax, [rax+8]
  cmp rax, 2
  jne .L40
  mov rsi, [rbp-80]
  mov rdx, [rbp-112]
  mov rdi, [rbp-72]
  mov r11, [rdi]
  mov rsp, rbp
  pop rbp
  jmp r11
  .L40:
  mov rax, [rbp-112]
  push rax
  mov rax, [rbp-80]
  push rax
  mov rdx, rsp
  mov rsi, 2
  mov rdi, [rbp-72]
  call rt_apply
  add rsp, 16
  .L41:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Base_x46_Encoding_x46_thenPair
vuna_Vunac_x46_Base_x46_Encoding_x46_thenPair:
  push rbp
  mov rbp, rsp
  sub rsp, 96
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L42:
  mov rax, [rbp-16]
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 1
  jne .L43
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-56], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-64], rax
  mov rdx, [rbp-56]
  mov rax, [rdx+8]
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-80], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-88], rax
  mov rax, [rbp-72]
  mov qword ptr [rbp-96], rax
  mov rax, [rbp-80]
  mov rax, [rax+8]
  cmp rax, 2
  jne .L45
  mov rsi, [rbp-88]
  mov rdx, [rbp-96]
  mov rdi, [rbp-80]
  mov r11, [rdi]
  mov rsp, rbp
  pop rbp
  jmp r11
  .L45:
  mov rax, [rbp-96]
  push rax
  mov rax, [rbp-88]
  push rax
  mov rdx, rsp
  mov rsi, 2
  mov rdi, [rbp-80]
  call rt_apply
  add rsp, 16
  .L46:
  jmp .L44
  .L43:
  cmp qword ptr [rbp-40], 0
  jne .L47
  .L43x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L48
  .L47:
  call rt_trap_impossible
  .L48:
  .L44:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Base_x46_Encoding_x46_decNumStopGo
vuna_Vunac_x46_Base_x46_Encoding_x46_decNumStopGo:
  push rbx
  push r12
  push r13
  push r14
  push rbp
  mov rbp, rsp
  sub rsp, 144
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-144], 0
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-16], 0
  mov r14, rdi
  mov r13, rsi
  mov r12, rdx
  mov qword ptr [rbp-40], rcx
  mov rbx, r8
  .L49:
  test r14, r14
  jg .L50
  .L49x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L51
  .L50:
  mov r11, rbx
  mov rax, [rbp-40]
  mov rax, [rax]
  mov qword ptr [rbp-64], rax
  mov rdi, r11
  mov rsi, rax
  call rt_ge_int
  test rax, rax
  je .L52
  lea rax, [rip + rt_zero_ctor]
  jmp .L53
  .L52:
  mov rax, [rbp-40]
  mov r11, rbx
  mov r10, [rax]
  test r11, r11
  jl .L54
  cmp r11, r10
  jge .L54
  movzx rax, byte ptr [rax+r11+8]
  jmp .L55
  .L54:
  mov rax, -1
  .L55:
  mov qword ptr [rbp-72], rax
  cmp rax, r13
  jne .L56
  mov rax, r12
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-80], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-88], rax
  mov rax, rbx
  add rax, 1
  shl rax, 1
  sar rax, 1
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
  mov rax, rdx
  mov qword ptr [rbp-104], 0
  mov qword ptr [rbp-112], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-120], rax
  mov rax, [rbp-80]
  mov rdx, [rbp-120]
  mov qword ptr [rdx], rax
  mov rax, [rbp-112]
  mov qword ptr [rbp-112], 0
  mov rdx, [rbp-120]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-120], 0
  mov qword ptr [rbp-128], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-136], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-128]
  mov qword ptr [rbp-128], 0
  mov rdx, [rbp-136]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-136], 0
  jmp .L57
  .L56:
  mov rax, [rbp-72]
  cmp rax, 48
  jl .L58
  xor rax, rax
  mov r11, [rbp-72]
  cmp r11, 57
  setle al
  jmp .L59
  .L58:
  mov rax, 0
  .L59:
  test rax, rax
  je .L60
  .L59x:
  sub r14, 1
  mov rax, r12
  imul rax, 10
  mov r11, [rbp-72]
  mov qword ptr [rbp-72], 0
  sub r11, 48
  add rax, r11
  mov r12, rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], rax
  add rbx, 1
  shl rbx, 1
  sar rbx, 1
  jmp .L49
  .L60:
  lea rax, [rip + rt_zero_ctor]
  .L61:
  .L57:
  .L53:
  .L51:
  mov rsp, rbp
  pop rbp
  pop r14
  pop r13
  pop r12
  pop rbx
  ret
.globl vuna_Vunac_x46_Base_x46_Encoding_x46_decNumStop
vuna_Vunac_x46_Base_x46_Encoding_x46_decNumStop:
  push rbp
  mov rbp, rsp
  sub rsp, 96
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  mov qword ptr [rbp-40], rcx
  .L62:
  mov rax, [rbp-16]
  test rax, rax
  jg .L63
  lea rax, [rip + rt_zero_ctor]
  jmp .L64
  .L63:
  mov rax, [rbp-16]
  mov qword ptr [rbp-48], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-56], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-64], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-72], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-80], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-88], rax
  mov rdx, rax
  mov rax, [rdx+8]
  mov qword ptr [rbp-96], rax
  mov rdi, [rbp-48]
  mov rsi, [rbp-56]
  mov rdx, [rbp-64]
  mov rcx, [rbp-80]
  mov r8, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vunac_x46_Base_x46_Encoding_x46_decNumStopGo
  .L64:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Base_x46_Encoding_x46_decTag
vuna_Vunac_x46_Base_x46_Encoding_x46_decTag:
  push rbp
  mov rbp, rsp
  sub rsp, 208
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L65:
  mov rax, [rbp-16]
  test rax, rax
  jg .L66
  lea rax, [rip + rt_zero_ctor]
  jmp .L67
  .L66:
  mov rax, [rbp-24]
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx+8]
  mov qword ptr [rbp-40], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-48], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-56], rax
  mov rdi, rax
  call rt_str_length
  mov qword ptr [rbp-64], rax
  mov rdi, [rbp-40]
  mov rsi, rax
  call rt_lt_int
  test rax, rax
  je .L68
  mov rax, [rbp-24]
  mov qword ptr [rbp-72], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-80], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-88], rax
  mov rdx, rax
  mov rax, [rdx+8]
  mov qword ptr [rbp-96], rax
  mov rdi, [rbp-80]
  mov rsi, rax
  call rt_str_at
  mov qword ptr [rbp-104], rax
  mov rax, 35
  mov qword ptr [rbp-112], rax
  mov rdi, [rbp-104]
  mov rsi, rax
  call rt_eq_int
  jmp .L69
  .L68:
  xor rax, rax
  mov r11, -1
  cmp r11, 35
  sete al
  .L69:
  test rax, rax
  je .L70
  .L69x:
  mov rax, [rbp-16]
  sub rax, 1
  mov qword ptr [rbp-120], rax
  mov rax, 59
  mov qword ptr [rbp-128], rax
  mov rax, 0
  mov qword ptr [rbp-136], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-144], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-152], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-160], rax
  mov rdx, rax
  mov rax, [rdx+8]
  mov qword ptr [rbp-168], rax
  mov rax, 1
  mov qword ptr [rbp-176], rax
  mov rdi, [rbp-168]
  mov rsi, rax
  call rt_add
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
  mov rax, rdx
  mov qword ptr [rbp-200], rax
  mov rdi, [rbp-120]
  mov rsi, [rbp-128]
  mov rdx, [rbp-136]
  mov rcx, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vunac_x46_Base_x46_Encoding_x46_decNumStop
  .L70:
  lea rax, [rip + rt_zero_ctor]
  .L71:
  .L67:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Base_x46_Encoding_x46_decInt
vuna_Vunac_x46_Base_x46_Encoding_x46_decInt:
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 528
  mov qword ptr [rbp-8], 0
  mov rbx, rdi
  mov qword ptr [rbp-24], rsi
  .L72:
  test rbx, rbx
  jg .L73
  .L72x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L74
  .L73:
  mov rax, [rbp-24]
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx+8]
  mov qword ptr [rbp-40], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-48], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-56], rax
  mov rdi, rax
  call rt_str_length
  mov qword ptr [rbp-64], rax
  mov rdi, [rbp-40]
  mov rsi, rax
  call rt_lt_int
  test rax, rax
  je .L75
  mov rax, [rbp-24]
  mov qword ptr [rbp-72], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-80], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-88], rax
  mov rdx, rax
  mov rax, [rdx+8]
  mov qword ptr [rbp-96], rax
  mov rdi, [rbp-80]
  mov rsi, rax
  call rt_str_at
  mov qword ptr [rbp-104], rax
  mov rax, 105
  mov qword ptr [rbp-112], rax
  mov rdi, [rbp-104]
  mov rsi, rax
  call rt_eq_int
  jmp .L76
  .L75:
  xor rax, rax
  mov r11, -1
  cmp r11, 105
  sete al
  .L76:
  test rax, rax
  je .L77
  .L76x:
  mov rax, [rbp-24]
  mov qword ptr [rbp-120], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-128], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-136], rax
  mov rdx, rax
  mov rax, [rdx+8]
  mov qword ptr [rbp-144], rax
  mov rax, 1
  mov qword ptr [rbp-152], rax
  mov rdi, [rbp-144]
  mov rsi, rax
  call rt_add
  mov qword ptr [rbp-160], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-168], rax
  mov rax, [rbp-128]
  mov rdx, [rbp-168]
  mov qword ptr [rdx], rax
  mov rax, [rbp-160]
  mov rdx, [rbp-168]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-176], rax
  mov qword ptr [rbp-184], rax
  mov rdx, rax
  mov rax, [rdx+8]
  mov qword ptr [rbp-192], rax
  mov rax, [rbp-176]
  mov qword ptr [rbp-200], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-208], rax
  mov rdi, rax
  call rt_str_length
  mov qword ptr [rbp-216], rax
  mov rdi, [rbp-192]
  mov rsi, rax
  call rt_lt_int
  test rax, rax
  je .L79
  mov rax, [rbp-176]
  mov qword ptr [rbp-224], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-232], rax
  mov rax, [rbp-176]
  mov qword ptr [rbp-240], rax
  mov rdx, rax
  mov rax, [rdx+8]
  mov qword ptr [rbp-248], rax
  mov rdi, [rbp-232]
  mov rsi, rax
  call rt_str_at
  jmp .L80
  .L79:
  mov rax, -1
  .L80:
  mov qword ptr [rbp-256], rax
  mov rax, 45
  mov qword ptr [rbp-264], rax
  mov rdi, [rbp-256]
  mov rsi, rax
  call rt_eq_int
  test rax, rax
  je .L81
  mov rax, [rbp-24]
  mov qword ptr [rbp-272], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-280], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-288], rax
  mov rdx, rax
  mov rax, [rdx+8]
  mov qword ptr [rbp-296], rax
  mov rax, 1
  mov qword ptr [rbp-304], rax
  mov rdi, [rbp-296]
  mov rsi, rax
  call rt_add
  mov qword ptr [rbp-312], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-320], rax
  mov rax, [rbp-280]
  mov rdx, [rbp-320]
  mov qword ptr [rdx], rax
  mov rax, [rbp-312]
  mov rdx, [rbp-320]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-328], rdx
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-336], rax
  mov rax, 59
  mov qword ptr [rbp-344], rax
  mov rax, 0
  mov qword ptr [rbp-352], rax
  mov rax, [rbp-328]
  mov qword ptr [rbp-360], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-368], rax
  mov rax, [rbp-328]
  mov qword ptr [rbp-376], rax
  mov rdx, rax
  mov rax, [rdx+8]
  mov qword ptr [rbp-384], rax
  mov rax, 1
  mov qword ptr [rbp-392], rax
  mov rdi, [rbp-384]
  mov rsi, rax
  call rt_add
  mov qword ptr [rbp-400], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-408], rax
  mov rax, [rbp-368]
  mov rdx, [rbp-408]
  mov qword ptr [rdx], rax
  mov rax, [rbp-400]
  mov rdx, [rbp-408]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-416], rax
  mov rdi, [rbp-336]
  mov rsi, [rbp-344]
  mov rdx, [rbp-352]
  mov rcx, rax
  call vuna_Vunac_x46_Base_x46_Encoding_x46_decNumStop
  mov qword ptr [rbp-424], rax
  mov rdi, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Vunac_x46_Base_x46_Encoding_x46_thenPair_x36_s6
  .L81:
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-432], rax
  mov rax, 59
  mov qword ptr [rbp-440], rax
  mov rax, 0
  mov qword ptr [rbp-448], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-456], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-464], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-472], rax
  mov rdx, rax
  mov rax, [rdx+8]
  mov qword ptr [rbp-480], rax
  mov rax, 1
  mov qword ptr [rbp-488], rax
  mov rdi, [rbp-480]
  mov rsi, rax
  call rt_add
  mov qword ptr [rbp-496], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-504], rax
  mov rax, [rbp-464]
  mov rdx, [rbp-504]
  mov qword ptr [rdx], rax
  mov rax, [rbp-496]
  mov rdx, [rbp-504]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-512], rax
  mov rdi, [rbp-432]
  mov rsi, [rbp-440]
  mov rdx, [rbp-448]
  mov rcx, rax
  call vuna_Vunac_x46_Base_x46_Encoding_x46_decNumStop
  mov qword ptr [rbp-520], rax
  mov rdi, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Vunac_x46_Base_x46_Encoding_x46_thenPair_x36_s7
  .L77:
  lea rax, [rip + rt_zero_ctor]
  .L78:
  .L74:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Vunac_x46_Base_x46_Encoding_x46_decBool
vuna_Vunac_x46_Base_x46_Encoding_x46_decBool:
  push rbp
  mov rbp, rsp
  sub rsp, 736
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L83:
  mov rax, [rbp-16]
  test rax, rax
  jg .L84
  lea rax, [rip + rt_zero_ctor]
  jmp .L85
  .L84:
  mov rax, [rbp-24]
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx+8]
  mov qword ptr [rbp-40], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-48], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-56], rax
  mov rdi, rax
  call rt_str_length
  mov qword ptr [rbp-64], rax
  mov rdi, [rbp-40]
  mov rsi, rax
  call rt_lt_int
  test rax, rax
  je .L86
  mov rax, [rbp-24]
  mov qword ptr [rbp-72], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-80], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-88], rax
  mov rdx, rax
  mov rax, [rdx+8]
  mov qword ptr [rbp-96], rax
  mov rdi, [rbp-80]
  mov rsi, rax
  call rt_str_at
  mov qword ptr [rbp-104], rax
  mov rax, 98
  mov qword ptr [rbp-112], rax
  mov rdi, [rbp-104]
  mov rsi, rax
  call rt_eq_int
  jmp .L87
  .L86:
  xor rax, rax
  mov r11, -1
  cmp r11, 98
  sete al
  .L87:
  test rax, rax
  je .L88
  .L87x:
  mov rax, [rbp-24]
  mov qword ptr [rbp-120], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-128], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-136], rax
  mov rdx, rax
  mov rax, [rdx+8]
  mov qword ptr [rbp-144], rax
  mov rax, 1
  mov qword ptr [rbp-152], rax
  mov rdi, [rbp-144]
  mov rsi, rax
  call rt_add
  mov qword ptr [rbp-160], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-168], rax
  mov rax, [rbp-128]
  mov rdx, [rbp-168]
  mov qword ptr [rdx], rax
  mov rax, [rbp-160]
  mov rdx, [rbp-168]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-176], rax
  mov qword ptr [rbp-184], rax
  mov rdx, rax
  mov rax, [rdx+8]
  mov qword ptr [rbp-192], rax
  mov rax, [rbp-176]
  mov qword ptr [rbp-200], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-208], rax
  mov rdi, rax
  call rt_str_length
  mov qword ptr [rbp-216], rax
  mov rdi, [rbp-192]
  mov rsi, rax
  call rt_lt_int
  test rax, rax
  je .L90
  mov rax, [rbp-176]
  mov qword ptr [rbp-224], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-232], rax
  mov rax, [rbp-176]
  mov qword ptr [rbp-240], rax
  mov rdx, rax
  mov rax, [rdx+8]
  mov qword ptr [rbp-248], rax
  mov rdi, [rbp-232]
  mov rsi, rax
  call rt_str_at
  jmp .L91
  .L90:
  mov rax, -1
  .L91:
  mov qword ptr [rbp-256], rax
  mov rax, 49
  mov qword ptr [rbp-264], rax
  mov rdi, [rbp-256]
  mov rsi, rax
  call rt_eq_int
  test rax, rax
  je .L92
  mov rax, 1
  mov qword ptr [rbp-272], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-280], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-288], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-296], rax
  mov rdx, rax
  mov rax, [rdx+8]
  mov qword ptr [rbp-304], rax
  mov rax, 1
  mov qword ptr [rbp-312], rax
  mov rdi, [rbp-304]
  mov rsi, rax
  call rt_add
  mov qword ptr [rbp-320], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-328], rax
  mov rax, [rbp-288]
  mov rdx, [rbp-328]
  mov qword ptr [rdx], rax
  mov rax, [rbp-320]
  mov rdx, [rbp-328]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-336], rax
  mov qword ptr [rbp-344], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-352], rax
  mov rax, [rbp-336]
  mov qword ptr [rbp-360], rax
  mov rdx, rax
  mov rax, [rdx+8]
  mov qword ptr [rbp-368], rax
  mov rax, 1
  mov qword ptr [rbp-376], rax
  mov rdi, [rbp-368]
  mov rsi, rax
  call rt_add
  mov qword ptr [rbp-384], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-392], rax
  mov rax, [rbp-352]
  mov rdx, [rbp-392]
  mov qword ptr [rdx], rax
  mov rax, [rbp-384]
  mov rdx, [rbp-392]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-400], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-408], rax
  mov rax, [rbp-272]
  mov rdx, [rbp-408]
  mov qword ptr [rdx], rax
  mov rax, [rbp-400]
  mov rdx, [rbp-408]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-416], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-424], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-416]
  mov rdx, [rbp-424]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L93
  .L92:
  mov rax, [rbp-24]
  mov qword ptr [rbp-432], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-440], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-448], rax
  mov rdx, rax
  mov rax, [rdx+8]
  mov qword ptr [rbp-456], rax
  mov rax, 1
  mov qword ptr [rbp-464], rax
  mov rdi, [rbp-456]
  mov rsi, rax
  call rt_add
  mov qword ptr [rbp-472], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-480], rax
  mov rax, [rbp-440]
  mov rdx, [rbp-480]
  mov qword ptr [rdx], rax
  mov rax, [rbp-472]
  mov rdx, [rbp-480]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-488], rax
  mov qword ptr [rbp-496], rax
  mov rdx, rax
  mov rax, [rdx+8]
  mov qword ptr [rbp-504], rax
  mov rax, [rbp-488]
  mov qword ptr [rbp-512], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-520], rax
  mov rdi, rax
  call rt_str_length
  mov qword ptr [rbp-528], rax
  mov rdi, [rbp-504]
  mov rsi, rax
  call rt_lt_int
  test rax, rax
  je .L94
  mov rax, [rbp-488]
  mov qword ptr [rbp-536], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-544], rax
  mov rax, [rbp-488]
  mov qword ptr [rbp-552], rax
  mov rdx, rax
  mov rax, [rdx+8]
  mov qword ptr [rbp-560], rax
  mov rdi, [rbp-544]
  mov rsi, rax
  call rt_str_at
  jmp .L95
  .L94:
  mov rax, -1
  .L95:
  mov qword ptr [rbp-568], rax
  mov rax, 48
  mov qword ptr [rbp-576], rax
  mov rdi, [rbp-568]
  mov rsi, rax
  call rt_eq_int
  test rax, rax
  je .L96
  mov rax, 0
  mov qword ptr [rbp-584], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-592], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-600], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-608], rax
  mov rdx, rax
  mov rax, [rdx+8]
  mov qword ptr [rbp-616], rax
  mov rax, 1
  mov qword ptr [rbp-624], rax
  mov rdi, [rbp-616]
  mov rsi, rax
  call rt_add
  mov qword ptr [rbp-632], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-640], rax
  mov rax, [rbp-600]
  mov rdx, [rbp-640]
  mov qword ptr [rdx], rax
  mov rax, [rbp-632]
  mov rdx, [rbp-640]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-648], rax
  mov qword ptr [rbp-656], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-664], rax
  mov rax, [rbp-648]
  mov qword ptr [rbp-672], rax
  mov rdx, rax
  mov rax, [rdx+8]
  mov qword ptr [rbp-680], rax
  mov rax, 1
  mov qword ptr [rbp-688], rax
  mov rdi, [rbp-680]
  mov rsi, rax
  call rt_add
  mov qword ptr [rbp-696], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-704], rax
  mov rax, [rbp-664]
  mov rdx, [rbp-704]
  mov qword ptr [rdx], rax
  mov rax, [rbp-696]
  mov rdx, [rbp-704]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-712], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-720], rax
  mov rax, [rbp-584]
  mov rdx, [rbp-720]
  mov qword ptr [rdx], rax
  mov rax, [rbp-712]
  mov rdx, [rbp-720]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-728], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-736], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-728]
  mov rdx, [rbp-736]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L97
  .L96:
  lea rax, [rip + rt_zero_ctor]
  .L97:
  .L93:
  jmp .L89
  .L88:
  lea rax, [rip + rt_zero_ctor]
  .L89:
  .L85:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Base_x46_Encoding_x46_decStr
vuna_Vunac_x46_Base_x46_Encoding_x46_decStr:
  push rbp
  mov rbp, rsp
  sub rsp, 208
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L98:
  mov rax, [rbp-16]
  test rax, rax
  jg .L99
  lea rax, [rip + rt_zero_ctor]
  jmp .L100
  .L99:
  mov rax, [rbp-24]
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx+8]
  mov qword ptr [rbp-40], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-48], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-56], rax
  mov rdi, rax
  call rt_str_length
  mov qword ptr [rbp-64], rax
  mov rdi, [rbp-40]
  mov rsi, rax
  call rt_lt_int
  test rax, rax
  je .L101
  mov rax, [rbp-24]
  mov qword ptr [rbp-72], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-80], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-88], rax
  mov rdx, rax
  mov rax, [rdx+8]
  mov qword ptr [rbp-96], rax
  mov rdi, [rbp-80]
  mov rsi, rax
  call rt_str_at
  mov qword ptr [rbp-104], rax
  mov rax, 115
  mov qword ptr [rbp-112], rax
  mov rdi, [rbp-104]
  mov rsi, rax
  call rt_eq_int
  jmp .L102
  .L101:
  xor rax, rax
  mov r11, -1
  cmp r11, 115
  sete al
  .L102:
  test rax, rax
  je .L103
  .L102x:
  mov rax, [rbp-16]
  sub rax, 1
  mov qword ptr [rbp-120], rax
  mov rax, 58
  mov qword ptr [rbp-128], rax
  mov rax, 0
  mov qword ptr [rbp-136], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-144], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-152], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-160], rax
  mov rdx, rax
  mov rax, [rdx+8]
  mov qword ptr [rbp-168], rax
  mov rax, 1
  mov qword ptr [rbp-176], rax
  mov rdi, [rbp-168]
  mov rsi, rax
  call rt_add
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
  mov rax, rdx
  mov qword ptr [rbp-200], rax
  mov rdi, [rbp-120]
  mov rsi, [rbp-128]
  mov rdx, [rbp-136]
  mov rcx, rax
  call vuna_Vunac_x46_Base_x46_Encoding_x46_decNumStop
  mov qword ptr [rbp-208], rax
  mov rdi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vunac_x46_Base_x46_Encoding_x46_thenPair_x36_s8
  .L103:
  lea rax, [rip + rt_zero_ctor]
  .L104:
  .L100:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Base_x46_Encoding_x46_decItems_lam112
vuna_Vunac_x46_Base_x46_Encoding_x46_decItems_lam112:
  push rbp
  mov rbp, rsp
  sub rsp, 128
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-128], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov rax, [rdi+24]
  mov qword ptr [rbp-24], rax
  mov rax, [rdi+32]
  mov qword ptr [rbp-32], rax
  mov rax, [rdi+40]
  mov qword ptr [rbp-40], rax
  mov qword ptr [rbp-48], rsi
  mov qword ptr [rbp-56], rdx
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-64], rax
  mov rax, [rbp-24]
  sub rax, 1
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-32]
  sub rax, 1
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-80], rax
  mov rax, rdx
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-88], rax
  mov rax, rsi
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-96], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-104], rax
  call rt_alloc32
  mov qword ptr [rbp-112], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-96]
  mov qword ptr [rbp-96], 0
  mov rdx, [rbp-112]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-104]
  mov qword ptr [rbp-104], 0
  mov rdx, [rbp-112]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-112], 0
  mov qword ptr [rbp-120], rax
  mov rdi, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov rsi, [rbp-72]
  mov rdx, [rbp-80]
  mov rcx, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov r8, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vunac_x46_Base_x46_Encoding_x46_decItems
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Base_x46_Encoding_x46_decItems
vuna_Vunac_x46_Base_x46_Encoding_x46_decItems:
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 160
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-160], 0
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov rbx, rdx
  mov qword ptr [rbp-40], rcx
  mov qword ptr [rbp-48], r8
  .L105:
  mov rax, [rbp-24]
  test rax, rax
  jg .L106
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-56], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-64], rax
  mov rdi, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov rsi, rax
  mov qword ptr [rbp-64], 0
  call vuna_Base_x46_Data_x46_List_x46_reverseOnto
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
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
  mov rax, rdx
  mov qword ptr [rbp-88], 0
  mov qword ptr [rbp-96], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-104], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-96]
  mov qword ptr [rbp-96], 0
  mov rdx, [rbp-104]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-104], 0
  jmp .L107
  .L106:
  test rbx, rbx
  jg .L108
  .L106x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L109
  .L108:
  mov rax, [rbp-16]
  mov qword ptr [rbp-112], rax
  mov qword ptr [rbp-120], rbx
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-128], rax
  mov rax, [rbp-112]
  mov rax, [rax+8]
  cmp rax, 2
  jne .L110
  mov rsi, rbx
  mov rdx, [rbp-128]
  mov qword ptr [rbp-128], 0
  mov rdi, [rbp-112]
  mov qword ptr [rbp-112], 0
  mov r11, [rdi]
  call r11
  jmp .L111
  .L110:
  mov rax, [rbp-128]
  push rax
  mov rax, [rbp-120]
  push rax
  mov rdx, rsp
  mov rsi, 2
  mov rdi, [rbp-112]
  call rt_apply
  add rsp, 16
  .L111:
  mov qword ptr [rbp-136], rax
  mov rdi, 48
  call rt_alloc_fast
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-144], rax
  lea rax, [rip + vuna_Vunac_x46_Base_x46_Encoding_x46_decItems_lam112]
  mov rdx, [rbp-144]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-144]
  mov qword ptr [rdx+8], 2
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov rdx, [rbp-144]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-24]
  mov rdx, [rbp-144]
  mov qword ptr [rdx+24], rax
  mov rax, rbx
  mov rdx, [rbp-144]
  mov qword ptr [rdx+32], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rdx, [rbp-144]
  mov qword ptr [rdx+40], rax
  mov rax, rdx
  mov qword ptr [rbp-144], 0
  mov qword ptr [rbp-152], rax
  mov rdi, [rbp-136]
  mov qword ptr [rbp-136], 0
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Vunac_x46_Base_x46_Encoding_x46_thenPair
  .L109:
  .L107:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Vunac_x46_Base_x46_Encoding_x46_decList_lam120
vuna_Vunac_x46_Base_x46_Encoding_x46_decList_lam120:
  push rbp
  mov rbp, rsp
  sub rsp, 80
  mov qword ptr [rbp-8], 0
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
  mov rax, [rbp-24]
  sub rax, 1
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-64], rax
  mov rax, rdx
  mov qword ptr [rbp-72], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-80], rax
  mov rdi, [rbp-48]
  mov rsi, [rbp-56]
  mov rdx, [rbp-64]
  mov rcx, [rbp-72]
  mov r8, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vunac_x46_Base_x46_Encoding_x46_decItems
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Base_x46_Encoding_x46_decList
vuna_Vunac_x46_Base_x46_Encoding_x46_decList:
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 240
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov rbx, rsi
  mov qword ptr [rbp-32], rdx
  .L113:
  test rbx, rbx
  jg .L114
  .L113x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L115
  .L114:
  mov rax, [rbp-32]
  mov qword ptr [rbp-40], rax
  mov rdx, rax
  mov rax, [rdx+8]
  mov qword ptr [rbp-48], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-56], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-64], rax
  mov rdi, rax
  call rt_str_length
  mov qword ptr [rbp-72], rax
  mov rdi, [rbp-48]
  mov rsi, rax
  call rt_lt_int
  test rax, rax
  je .L116
  mov rax, [rbp-32]
  mov qword ptr [rbp-80], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-88], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-96], rax
  mov rdx, rax
  mov rax, [rdx+8]
  mov qword ptr [rbp-104], rax
  mov rdi, [rbp-88]
  mov rsi, rax
  call rt_str_at
  mov qword ptr [rbp-112], rax
  mov rax, 91
  mov qword ptr [rbp-120], rax
  mov rdi, [rbp-112]
  mov rsi, rax
  call rt_eq_int
  jmp .L117
  .L116:
  xor rax, rax
  mov r11, -1
  cmp r11, 91
  sete al
  .L117:
  test rax, rax
  je .L118
  .L117x:
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-128], rax
  mov rax, 58
  mov qword ptr [rbp-136], rax
  mov rax, 0
  mov qword ptr [rbp-144], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-152], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-160], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-168], rax
  mov rdx, rax
  mov rax, [rdx+8]
  mov qword ptr [rbp-176], rax
  mov rax, 1
  mov qword ptr [rbp-184], rax
  mov rdi, [rbp-176]
  mov rsi, rax
  call rt_add
  mov qword ptr [rbp-192], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-200], rax
  mov rax, [rbp-160]
  mov rdx, [rbp-200]
  mov qword ptr [rdx], rax
  mov rax, [rbp-192]
  mov rdx, [rbp-200]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-208], rax
  mov rdi, [rbp-128]
  mov rsi, [rbp-136]
  mov rdx, [rbp-144]
  mov rcx, rax
  call vuna_Vunac_x46_Base_x46_Encoding_x46_decNumStop
  mov qword ptr [rbp-216], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-224], rax
  lea rax, [rip + vuna_Vunac_x46_Base_x46_Encoding_x46_decList_lam120]
  mov rdx, [rbp-224]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-224]
  mov qword ptr [rdx+8], 2
  mov rax, [rbp-16]
  mov rdx, [rbp-224]
  mov qword ptr [rdx+16], rax
  mov rax, rbx
  mov rdx, [rbp-224]
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  mov qword ptr [rbp-232], rax
  mov rdi, [rbp-216]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Vunac_x46_Base_x46_Encoding_x46_thenPair
  .L118:
  lea rax, [rip + rt_zero_ctor]
  .L119:
  .L115:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Vunac_x46_Base_x46_Encoding_x46_decMaybe
vuna_Vunac_x46_Base_x46_Encoding_x46_decMaybe:
  push rbp
  mov rbp, rsp
  sub rsp, 400
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  .L121:
  mov rax, [rbp-24]
  test rax, rax
  jg .L122
  lea rax, [rip + rt_zero_ctor]
  jmp .L123
  .L122:
  mov rax, [rbp-32]
  mov qword ptr [rbp-40], rax
  mov rdx, rax
  mov rax, [rdx+8]
  mov qword ptr [rbp-48], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-56], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-64], rax
  mov rdi, rax
  call rt_str_length
  mov qword ptr [rbp-72], rax
  mov rdi, [rbp-48]
  mov rsi, rax
  call rt_lt_int
  test rax, rax
  je .L124
  mov rax, [rbp-32]
  mov qword ptr [rbp-80], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-88], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-96], rax
  mov rdx, rax
  mov rax, [rdx+8]
  mov qword ptr [rbp-104], rax
  mov rdi, [rbp-88]
  mov rsi, rax
  call rt_str_at
  mov qword ptr [rbp-112], rax
  mov rax, 48
  mov qword ptr [rbp-120], rax
  mov rdi, [rbp-112]
  mov rsi, rax
  call rt_eq_int
  jmp .L125
  .L124:
  xor rax, rax
  mov r11, -1
  cmp r11, 48
  sete al
  .L125:
  test rax, rax
  je .L126
  .L125x:
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-128], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-136], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-144], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-152], rax
  mov rdx, rax
  mov rax, [rdx+8]
  mov qword ptr [rbp-160], rax
  mov rax, 1
  mov qword ptr [rbp-168], rax
  mov rdi, [rbp-160]
  mov rsi, rax
  call rt_add
  mov qword ptr [rbp-176], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-184], rax
  mov rax, [rbp-144]
  mov rdx, [rbp-184]
  mov qword ptr [rdx], rax
  mov rax, [rbp-176]
  mov rdx, [rbp-184]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-192], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-200], rax
  mov rax, [rbp-128]
  mov rdx, [rbp-200]
  mov qword ptr [rdx], rax
  mov rax, [rbp-192]
  mov rdx, [rbp-200]
  mov qword ptr [rdx+8], rax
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
  jmp .L127
  .L126:
  mov rax, [rbp-32]
  mov qword ptr [rbp-224], rax
  mov rdx, rax
  mov rax, [rdx+8]
  mov qword ptr [rbp-232], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-240], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-248], rax
  mov rdi, rax
  call rt_str_length
  mov qword ptr [rbp-256], rax
  mov rdi, [rbp-232]
  mov rsi, rax
  call rt_lt_int
  test rax, rax
  je .L128
  mov rax, [rbp-32]
  mov qword ptr [rbp-264], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-272], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-280], rax
  mov rdx, rax
  mov rax, [rdx+8]
  mov qword ptr [rbp-288], rax
  mov rdi, [rbp-272]
  mov rsi, rax
  call rt_str_at
  mov qword ptr [rbp-296], rax
  mov rax, 49
  mov qword ptr [rbp-304], rax
  mov rdi, [rbp-296]
  mov rsi, rax
  call rt_eq_int
  jmp .L129
  .L128:
  xor rax, rax
  mov r11, -1
  cmp r11, 49
  sete al
  .L129:
  test rax, rax
  je .L130
  .L129x:
  mov rax, [rbp-16]
  mov qword ptr [rbp-312], rax
  mov rax, [rbp-24]
  sub rax, 1
  mov qword ptr [rbp-320], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-328], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-336], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-344], rax
  mov rdx, rax
  mov rax, [rdx+8]
  mov qword ptr [rbp-352], rax
  mov rax, 1
  mov qword ptr [rbp-360], rax
  mov rdi, [rbp-352]
  mov rsi, rax
  call rt_add
  mov qword ptr [rbp-368], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-376], rax
  mov rax, [rbp-336]
  mov rdx, [rbp-376]
  mov qword ptr [rdx], rax
  mov rax, [rbp-368]
  mov rdx, [rbp-376]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-384], rdx
  mov rax, [rbp-312]
  mov rax, [rax+8]
  cmp rax, 2
  jne .L132
  mov rsi, [rbp-320]
  mov rdx, [rbp-384]
  mov rdi, [rbp-312]
  mov r11, [rdi]
  call r11
  jmp .L133
  .L132:
  mov rax, [rbp-384]
  push rax
  mov rax, [rbp-320]
  push rax
  mov rdx, rsp
  mov rsi, 2
  mov rdi, [rbp-312]
  call rt_apply
  add rsp, 16
  .L133:
  mov qword ptr [rbp-392], rax
  mov rdi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vunac_x46_Base_x46_Encoding_x46_thenPair_x36_s9
  .L130:
  lea rax, [rip + rt_zero_ctor]
  .L131:
  .L127:
  .L123:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Base_x46_Encoding_x46_decPair_lam140
vuna_Vunac_x46_Base_x46_Encoding_x46_decPair_lam140:
  push rbp
  mov rbp, rsp
  sub rsp, 96
  mov qword ptr [rbp-8], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  mov rax, [rbp-16]
  mov qword ptr [rbp-40], rax
  mov rax, rsi
  mov qword ptr [rbp-48], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-56], rax
  mov rax, [rbp-40]
  mov rdx, [rbp-56]
  mov qword ptr [rdx], rax
  mov rax, [rbp-48]
  mov rdx, [rbp-56]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-64], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-72], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-80], rax
  mov rax, [rbp-64]
  mov rdx, [rbp-80]
  mov qword ptr [rdx], rax
  mov rax, [rbp-72]
  mov rdx, [rbp-80]
  mov qword ptr [rdx+8], rax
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
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Base_x46_Encoding_x46_decPair_lam137
vuna_Vunac_x46_Base_x46_Encoding_x46_decPair_lam137:
  push rbp
  mov rbp, rsp
  sub rsp, 96
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-96], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov rax, [rdi+24]
  mov qword ptr [rbp-24], rax
  mov qword ptr [rbp-32], rsi
  mov qword ptr [rbp-40], rdx
  mov rax, [rbp-16]
  mov qword ptr [rbp-48], rax
  mov rax, [rbp-24]
  sub rax, 1
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-56], rax
  mov rax, rdx
  mov qword ptr [rbp-64], rax
  mov rax, [rbp-48]
  mov rax, [rax+8]
  cmp rax, 2
  jne .L138
  mov rsi, [rbp-56]
  mov rdx, [rbp-64]
  mov rdi, [rbp-48]
  mov r11, [rdi]
  call r11
  jmp .L139
  .L138:
  mov rax, [rbp-64]
  push rax
  mov rax, [rbp-56]
  push rax
  mov rdx, rsp
  mov rsi, 2
  mov rdi, [rbp-48]
  call rt_apply
  add rsp, 16
  .L139:
  mov qword ptr [rbp-72], rax
  call rt_alloc32
  mov qword ptr [rbp-80], rax
  lea rax, [rip + vuna_Vunac_x46_Base_x46_Encoding_x46_decPair_lam140]
  mov rdx, [rbp-80]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-80]
  mov qword ptr [rdx+8], 2
  mov rax, [rbp-32]
  mov rdx, [rbp-80]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-88], rax
  mov rdi, [rbp-72]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vunac_x46_Base_x46_Encoding_x46_thenPair
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Base_x46_Encoding_x46_decPair
vuna_Vunac_x46_Base_x46_Encoding_x46_decPair:
  push rbp
  mov rbp, rsp
  sub rsp, 96
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  mov qword ptr [rbp-40], rcx
  .L134:
  mov rax, [rbp-16]
  mov qword ptr [rbp-48], rax
  mov rax, [rbp-32]
  sub rax, 1
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-56], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-64], rax
  mov rax, [rbp-48]
  mov rax, [rax+8]
  cmp rax, 2
  jne .L135
  mov rsi, [rbp-56]
  mov rdx, [rbp-64]
  mov rdi, [rbp-48]
  mov r11, [rdi]
  call r11
  jmp .L136
  .L135:
  mov rax, [rbp-64]
  push rax
  mov rax, [rbp-56]
  push rax
  mov rdx, rsp
  mov rsi, 2
  mov rdi, [rbp-48]
  call rt_apply
  add rsp, 16
  .L136:
  mov qword ptr [rbp-72], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-80], rax
  lea rax, [rip + vuna_Vunac_x46_Base_x46_Encoding_x46_decPair_lam137]
  mov rdx, [rbp-80]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-80]
  mov qword ptr [rdx+8], 2
  mov rax, [rbp-24]
  mov rdx, [rbp-80]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-32]
  mov rdx, [rbp-80]
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  mov qword ptr [rbp-88], rax
  mov rdi, [rbp-72]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vunac_x46_Base_x46_Encoding_x46_thenPair
.globl vuna_gv_Vunac_x46_Base_x46_Encoding_x46_encMaybe
vuna_gv_Vunac_x46_Base_x46_Encoding_x46_encMaybe:
  mov rdi, rsi
  mov rsi, rdx
  mov rdx, rcx
  jmp vuna_Vunac_x46_Base_x46_Encoding_x46_encMaybe
.globl vuna_gv_Vunac_x46_Base_x46_Encoding_x46_decPair
vuna_gv_Vunac_x46_Base_x46_Encoding_x46_decPair:
  mov rdi, rsi
  mov rsi, rdx
  mov rdx, rcx
  mov rcx, r8
  jmp vuna_Vunac_x46_Base_x46_Encoding_x46_decPair
.globl vuna_gv_Vunac_x46_Base_x46_Encoding_x46_decStr
vuna_gv_Vunac_x46_Base_x46_Encoding_x46_decStr:
  mov rdi, rsi
  mov rsi, rdx
  jmp vuna_Vunac_x46_Base_x46_Encoding_x46_decStr
.globl vuna_gv_Vunac_x46_Base_x46_Encoding_x46_decTag
vuna_gv_Vunac_x46_Base_x46_Encoding_x46_decTag:
  mov rdi, rsi
  mov rsi, rdx
  jmp vuna_Vunac_x46_Base_x46_Encoding_x46_decTag
.globl vuna_gv_Vunac_x46_Base_x46_Encoding_x46_encBool
vuna_gv_Vunac_x46_Base_x46_Encoding_x46_encBool:
  mov rdi, rsi
  mov rsi, rdx
  jmp vuna_Vunac_x46_Base_x46_Encoding_x46_encBool
.globl vuna_gv_Vunac_x46_Base_x46_Encoding_x46_encPair
vuna_gv_Vunac_x46_Base_x46_Encoding_x46_encPair:
  mov rdi, rsi
  mov rsi, rdx
  mov rdx, rcx
  mov rcx, r8
  jmp vuna_Vunac_x46_Base_x46_Encoding_x46_encPair
.globl vuna_gv_Vunac_x46_Base_x46_Encoding_x46_encList
vuna_gv_Vunac_x46_Base_x46_Encoding_x46_encList:
  mov rdi, rsi
  mov rsi, rdx
  mov rdx, rcx
  jmp vuna_Vunac_x46_Base_x46_Encoding_x46_encList
.globl vuna_gv_Vunac_x46_Base_x46_Encoding_x46_encInt
vuna_gv_Vunac_x46_Base_x46_Encoding_x46_encInt:
  mov rdi, rsi
  mov rsi, rdx
  jmp vuna_Vunac_x46_Base_x46_Encoding_x46_encInt
.globl vuna_Vunac_x46_Base_x46_Encoding_x46_thenPair_x36_s6
vuna_Vunac_x46_Base_x46_Encoding_x46_thenPair_x36_s6:
  push rbp
  mov rbp, rsp
  sub rsp, 112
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
  mov qword ptr [rbp-56], rax
  mov rdx, [rbp-48]
  mov rax, [rdx+8]
  mov qword ptr [rbp-64], rax
  mov rax, 0
  mov r11, [rbp-56]
  sub rax, r11
  shl rax, 1
  sar rax, 1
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
  mov qword ptr [rbp-96], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-104], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-96]
  mov rdx, [rbp-104]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L143
  .L142:
  cmp qword ptr [rbp-32], 0
  jne .L144
  .L142x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L145
  .L144:
  call rt_trap_impossible
  .L145:
  .L143:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Base_x46_Encoding_x46_thenPair_x36_s7
vuna_Vunac_x46_Base_x46_Encoding_x46_thenPair_x36_s7:
  push rbp
  mov rbp, rsp
  sub rsp, 112
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L146:
  mov rax, [rbp-16]
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-32], rax
  cmp qword ptr [rbp-32], 1
  jne .L147
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov qword ptr [rbp-48], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-56], rax
  mov rdx, [rbp-48]
  mov rax, [rdx+8]
  mov qword ptr [rbp-64], rax
  mov rax, [rbp-56]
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
  mov qword ptr [rbp-96], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-104], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-96]
  mov rdx, [rbp-104]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L148
  .L147:
  cmp qword ptr [rbp-32], 0
  jne .L149
  .L147x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L150
  .L149:
  call rt_trap_impossible
  .L150:
  .L148:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Base_x46_Encoding_x46_thenPair_x36_s8
vuna_Vunac_x46_Base_x46_Encoding_x46_thenPair_x36_s8:
  push rbp
  mov rbp, rsp
  sub rsp, 256
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L151:
  mov rax, [rbp-16]
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-32], rax
  cmp qword ptr [rbp-32], 1
  jne .L152
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov qword ptr [rbp-48], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-56], rax
  mov rdx, [rbp-48]
  mov rax, [rdx+8]
  mov qword ptr [rbp-64], rax
  mov rax, [rbp-56]
  test rax, rax
  jge .L154
  mov rax, 1
  jmp .L155x
  .L154:
  mov rax, [rbp-64]
  mov qword ptr [rbp-72], rax
  mov rdx, rax
  mov rax, [rdx+8]
  mov qword ptr [rbp-80], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-88], rax
  mov rdi, [rbp-80]
  mov rsi, rax
  call rt_add
  mov qword ptr [rbp-96], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-104], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-112], rax
  mov rdi, rax
  call rt_str_length
  mov qword ptr [rbp-120], rax
  mov rdi, [rbp-96]
  mov rsi, rax
  call rt_gt_int
  .L155:
  test rax, rax
  je .L156
  .L155x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L157
  .L156:
  mov rax, [rbp-64]
  mov qword ptr [rbp-128], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-136], rax
  mov rdx, rax
  mov rax, [rdx+8]
  mov qword ptr [rbp-144], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-152], rax
  mov rdi, [rbp-128]
  mov rsi, [rbp-144]
  mov rdx, rax
  call vuna_Vunac_x46_Base_x46_Encoding_x46_curSlice
  mov qword ptr [rbp-160], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-168], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-176], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-184], rax
  mov rdx, rax
  mov rax, [rdx+8]
  mov qword ptr [rbp-192], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-200], rax
  mov rdi, [rbp-192]
  mov rsi, rax
  call rt_add
  mov qword ptr [rbp-208], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-216], rax
  mov rax, [rbp-176]
  mov rdx, [rbp-216]
  mov qword ptr [rdx], rax
  mov rax, [rbp-208]
  mov rdx, [rbp-216]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-224], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-232], rax
  mov rax, [rbp-160]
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
  .L157:
  jmp .L153
  .L152:
  cmp qword ptr [rbp-32], 0
  jne .L158
  .L152x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L159
  .L158:
  call rt_trap_impossible
  .L159:
  .L153:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Base_x46_Encoding_x46_thenPair_x36_s9
vuna_Vunac_x46_Base_x46_Encoding_x46_thenPair_x36_s9:
  push rbp
  mov rbp, rsp
  sub rsp, 128
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L160:
  mov rax, [rbp-16]
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-32], rax
  cmp qword ptr [rbp-32], 1
  jne .L161
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov qword ptr [rbp-48], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-56], rax
  mov rdx, [rbp-48]
  mov rax, [rdx+8]
  mov qword ptr [rbp-64], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-72], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-80], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-72]
  mov rdx, [rbp-80]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-88], rdx
  mov rax, [rbp-64]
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
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-112]
  mov rdx, [rbp-120]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L162
  .L161:
  cmp qword ptr [rbp-32], 0
  jne .L163
  .L161x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L164
  .L163:
  call rt_trap_impossible
  .L164:
  .L162:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Base_x46_Encoding_x46_decList_x36_s26_lam170
vuna_Vunac_x46_Base_x46_Encoding_x46_decList_x36_s26_lam170:
  push rbp
  mov rbp, rsp
  sub rsp, 80
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-80], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  lea rax, [rip + vuna_static_vuna_gv_Vunac_x46_Core_x46_Canonical_x46_decBinder_2]
  mov qword ptr [rbp-40], rax
  mov rax, rsi
  mov qword ptr [rbp-48], rax
  mov rax, [rbp-16]
  sub rax, 1
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-56], rax
  mov rax, rdx
  mov qword ptr [rbp-64], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-72], rax
  mov rdi, [rbp-40]
  mov rsi, [rbp-48]
  mov rdx, [rbp-56]
  mov rcx, [rbp-64]
  mov r8, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vunac_x46_Base_x46_Encoding_x46_decItems
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Base_x46_Encoding_x46_decList_x36_s26
vuna_Vunac_x46_Base_x46_Encoding_x46_decList_x36_s26:
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 96
  mov qword ptr [rbp-8], 0
  mov rbx, rdi
  mov qword ptr [rbp-24], rsi
  .L165:
  test rbx, rbx
  jg .L166
  .L165x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L167
  .L166:
  mov rdi, [rbp-24]
  call vuna_Vunac_x46_Base_x46_Encoding_x46_curChar
  mov qword ptr [rbp-32], rax
  mov rax, 91
  mov qword ptr [rbp-40], rax
  mov rdi, [rbp-32]
  mov rsi, rax
  call rt_eq_int
  test rax, rax
  je .L168
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-48], rax
  mov rax, 58
  mov qword ptr [rbp-56], rax
  mov rax, 0
  mov qword ptr [rbp-64], rax
  mov rdi, [rbp-24]
  call vuna_Vunac_x46_Base_x46_Encoding_x46_curSkip
  mov qword ptr [rbp-72], rax
  mov rdi, [rbp-48]
  mov rsi, [rbp-56]
  mov rdx, [rbp-64]
  mov rcx, rax
  call vuna_Vunac_x46_Base_x46_Encoding_x46_decNumStop
  mov qword ptr [rbp-80], rax
  call rt_alloc32
  mov qword ptr [rbp-88], rax
  lea rax, [rip + vuna_Vunac_x46_Base_x46_Encoding_x46_decList_x36_s26_lam170]
  mov rdx, [rbp-88]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-88]
  mov qword ptr [rdx+8], 2
  mov rax, rbx
  mov rdx, [rbp-88]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-96], rax
  mov rdi, [rbp-80]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Vunac_x46_Base_x46_Encoding_x46_thenPair
  .L168:
  lea rax, [rip + rt_zero_ctor]
  .L169:
  .L167:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Vunac_x46_Base_x46_Encoding_x46_decList_x36_s27_lam176
vuna_Vunac_x46_Base_x46_Encoding_x46_decList_x36_s27_lam176:
  push rbp
  mov rbp, rsp
  sub rsp, 80
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-80], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  lea rax, [rip + vuna_static_vuna_gv_Vunac_x46_Core_x46_Canonical_x46_decArg_2]
  mov qword ptr [rbp-40], rax
  mov rax, rsi
  mov qword ptr [rbp-48], rax
  mov rax, [rbp-16]
  sub rax, 1
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-56], rax
  mov rax, rdx
  mov qword ptr [rbp-64], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-72], rax
  mov rdi, [rbp-40]
  mov rsi, [rbp-48]
  mov rdx, [rbp-56]
  mov rcx, [rbp-64]
  mov r8, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vunac_x46_Base_x46_Encoding_x46_decItems
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Base_x46_Encoding_x46_decList_x36_s27
vuna_Vunac_x46_Base_x46_Encoding_x46_decList_x36_s27:
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 96
  mov qword ptr [rbp-8], 0
  mov rbx, rdi
  mov qword ptr [rbp-24], rsi
  .L171:
  test rbx, rbx
  jg .L172
  .L171x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L173
  .L172:
  mov rdi, [rbp-24]
  call vuna_Vunac_x46_Base_x46_Encoding_x46_curChar
  mov qword ptr [rbp-32], rax
  mov rax, 91
  mov qword ptr [rbp-40], rax
  mov rdi, [rbp-32]
  mov rsi, rax
  call rt_eq_int
  test rax, rax
  je .L174
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-48], rax
  mov rax, 58
  mov qword ptr [rbp-56], rax
  mov rax, 0
  mov qword ptr [rbp-64], rax
  mov rdi, [rbp-24]
  call vuna_Vunac_x46_Base_x46_Encoding_x46_curSkip
  mov qword ptr [rbp-72], rax
  mov rdi, [rbp-48]
  mov rsi, [rbp-56]
  mov rdx, [rbp-64]
  mov rcx, rax
  call vuna_Vunac_x46_Base_x46_Encoding_x46_decNumStop
  mov qword ptr [rbp-80], rax
  call rt_alloc32
  mov qword ptr [rbp-88], rax
  lea rax, [rip + vuna_Vunac_x46_Base_x46_Encoding_x46_decList_x36_s27_lam176]
  mov rdx, [rbp-88]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-88]
  mov qword ptr [rdx+8], 2
  mov rax, rbx
  mov rdx, [rbp-88]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-96], rax
  mov rdi, [rbp-80]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Vunac_x46_Base_x46_Encoding_x46_thenPair
  .L174:
  lea rax, [rip + rt_zero_ctor]
  .L175:
  .L173:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Vunac_x46_Base_x46_Encoding_x46_decList_x36_s28_lam182
vuna_Vunac_x46_Base_x46_Encoding_x46_decList_x36_s28_lam182:
  push rbp
  mov rbp, rsp
  sub rsp, 80
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-80], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  lea rax, [rip + vuna_static_vuna_gv_Vunac_x46_Core_x46_Canonical_x46_decAlt_2]
  mov qword ptr [rbp-40], rax
  mov rax, rsi
  mov qword ptr [rbp-48], rax
  mov rax, [rbp-16]
  sub rax, 1
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-56], rax
  mov rax, rdx
  mov qword ptr [rbp-64], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-72], rax
  mov rdi, [rbp-40]
  mov rsi, [rbp-48]
  mov rdx, [rbp-56]
  mov rcx, [rbp-64]
  mov r8, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vunac_x46_Base_x46_Encoding_x46_decItems
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Base_x46_Encoding_x46_decList_x36_s28
vuna_Vunac_x46_Base_x46_Encoding_x46_decList_x36_s28:
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 96
  mov qword ptr [rbp-8], 0
  mov rbx, rdi
  mov qword ptr [rbp-24], rsi
  .L177:
  test rbx, rbx
  jg .L178
  .L177x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L179
  .L178:
  mov rdi, [rbp-24]
  call vuna_Vunac_x46_Base_x46_Encoding_x46_curChar
  mov qword ptr [rbp-32], rax
  mov rax, 91
  mov qword ptr [rbp-40], rax
  mov rdi, [rbp-32]
  mov rsi, rax
  call rt_eq_int
  test rax, rax
  je .L180
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-48], rax
  mov rax, 58
  mov qword ptr [rbp-56], rax
  mov rax, 0
  mov qword ptr [rbp-64], rax
  mov rdi, [rbp-24]
  call vuna_Vunac_x46_Base_x46_Encoding_x46_curSkip
  mov qword ptr [rbp-72], rax
  mov rdi, [rbp-48]
  mov rsi, [rbp-56]
  mov rdx, [rbp-64]
  mov rcx, rax
  call vuna_Vunac_x46_Base_x46_Encoding_x46_decNumStop
  mov qword ptr [rbp-80], rax
  call rt_alloc32
  mov qword ptr [rbp-88], rax
  lea rax, [rip + vuna_Vunac_x46_Base_x46_Encoding_x46_decList_x36_s28_lam182]
  mov rdx, [rbp-88]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-88]
  mov qword ptr [rdx+8], 2
  mov rax, rbx
  mov rdx, [rbp-88]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-96], rax
  mov rdi, [rbp-80]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Vunac_x46_Base_x46_Encoding_x46_thenPair
  .L180:
  lea rax, [rip + rt_zero_ctor]
  .L181:
  .L179:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_gv_Vunac_x46_Base_x46_Encoding_x46_decInt
vuna_gv_Vunac_x46_Base_x46_Encoding_x46_decInt:
  mov rdi, rsi
  mov rsi, rdx
  jmp vuna_Vunac_x46_Base_x46_Encoding_x46_decInt
.globl vuna_Vunac_x46_Base_x46_Encoding_x46_decList_x36_s29_lam188
vuna_Vunac_x46_Base_x46_Encoding_x46_decList_x36_s29_lam188:
  push rbp
  mov rbp, rsp
  sub rsp, 80
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-80], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  lea rax, [rip + vuna_static_vuna_gv_Vunac_x46_Base_x46_Encoding_x46_decInt_2]
  mov qword ptr [rbp-40], rax
  mov rax, rsi
  mov qword ptr [rbp-48], rax
  mov rax, [rbp-16]
  sub rax, 1
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-56], rax
  mov rax, rdx
  mov qword ptr [rbp-64], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-72], rax
  mov rdi, [rbp-40]
  mov rsi, [rbp-48]
  mov rdx, [rbp-56]
  mov rcx, [rbp-64]
  mov r8, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vunac_x46_Base_x46_Encoding_x46_decItems
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Base_x46_Encoding_x46_decList_x36_s29
vuna_Vunac_x46_Base_x46_Encoding_x46_decList_x36_s29:
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 96
  mov qword ptr [rbp-8], 0
  mov rbx, rdi
  mov qword ptr [rbp-24], rsi
  .L183:
  test rbx, rbx
  jg .L184
  .L183x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L185
  .L184:
  mov rdi, [rbp-24]
  call vuna_Vunac_x46_Base_x46_Encoding_x46_curChar
  mov qword ptr [rbp-32], rax
  mov rax, 91
  mov qword ptr [rbp-40], rax
  mov rdi, [rbp-32]
  mov rsi, rax
  call rt_eq_int
  test rax, rax
  je .L186
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-48], rax
  mov rax, 58
  mov qword ptr [rbp-56], rax
  mov rax, 0
  mov qword ptr [rbp-64], rax
  mov rdi, [rbp-24]
  call vuna_Vunac_x46_Base_x46_Encoding_x46_curSkip
  mov qword ptr [rbp-72], rax
  mov rdi, [rbp-48]
  mov rsi, [rbp-56]
  mov rdx, [rbp-64]
  mov rcx, rax
  call vuna_Vunac_x46_Base_x46_Encoding_x46_decNumStop
  mov qword ptr [rbp-80], rax
  call rt_alloc32
  mov qword ptr [rbp-88], rax
  lea rax, [rip + vuna_Vunac_x46_Base_x46_Encoding_x46_decList_x36_s29_lam188]
  mov rdx, [rbp-88]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-88]
  mov qword ptr [rdx+8], 2
  mov rax, rbx
  mov rdx, [rbp-88]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-96], rax
  mov rdi, [rbp-80]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Vunac_x46_Base_x46_Encoding_x46_thenPair
  .L186:
  lea rax, [rip + rt_zero_ctor]
  .L187:
  .L185:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Vunac_x46_Base_x46_Encoding_x46_thenPair_x36_s37
vuna_Vunac_x46_Base_x46_Encoding_x46_thenPair_x36_s37:
  push rbp
  mov rbp, rsp
  sub rsp, 208
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L189:
  mov rax, [rbp-16]
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-32], rax
  cmp qword ptr [rbp-32], 1
  jne .L190
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov qword ptr [rbp-48], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-56], rax
  mov rdx, [rbp-48]
  mov rax, [rdx+8]
  mov qword ptr [rbp-64], rax
  mov rdi, [rip + rt_caf_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_qtyTags]
  mov rsi, [rbp-56]
  call vuna_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_tagOfIndex
  mov qword ptr [rbp-80], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-88], rax
  cmp qword ptr [rbp-88], 1
  jne .L192
  mov rdx, [rbp-80]
  mov rdx, [rdx+8]
  mov rax, [rdx]
  mov qword ptr [rbp-112], rax
  cmp qword ptr [rbp-112], 1
  jne .L194
  call rt_alloc16
  mov qword ptr [rbp-120], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov qword ptr [rbp-128], rdx
  mov rax, [rbp-64]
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
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-160], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-152]
  mov rdx, [rbp-160]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L195
  .L194:
  cmp qword ptr [rbp-112], 0
  jne .L196
  .L194x:
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-168], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-176], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-184], rax
  mov rax, [rbp-168]
  mov rdx, [rbp-184]
  mov qword ptr [rdx], rax
  mov rax, [rbp-176]
  mov rdx, [rbp-184]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-192], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-200], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-192]
  mov rdx, [rbp-200]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L197
  .L196:
  call rt_trap_impossible
  .L197:
  .L195:
  jmp .L193
  .L192:
  cmp qword ptr [rbp-88], 0
  jne .L198
  .L192x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L199
  .L198:
  call rt_trap_impossible
  .L199:
  .L193:
  jmp .L191
  .L190:
  cmp qword ptr [rbp-32], 0
  jne .L200
  .L190x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L201
  .L200:
  call rt_trap_impossible
  .L201:
  .L191:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Base_x46_Encoding_x46_thenPair_x36_s38
vuna_Vunac_x46_Base_x46_Encoding_x46_thenPair_x36_s38:
  push rbp
  mov rbp, rsp
  sub rsp, 208
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L202:
  mov rax, [rbp-16]
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-32], rax
  cmp qword ptr [rbp-32], 1
  jne .L203
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov qword ptr [rbp-48], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-56], rax
  mov rdx, [rbp-48]
  mov rax, [rdx+8]
  mov qword ptr [rbp-64], rax
  mov rdi, [rip + rt_caf_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_dataKindTags]
  mov rsi, [rbp-56]
  call vuna_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_tagOfIndex
  mov qword ptr [rbp-80], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-88], rax
  cmp qword ptr [rbp-88], 1
  jne .L205
  mov rdx, [rbp-80]
  mov rdx, [rdx+8]
  mov rax, [rdx]
  mov qword ptr [rbp-112], rax
  cmp qword ptr [rbp-112], 1
  jne .L207
  call rt_alloc16
  mov qword ptr [rbp-120], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov qword ptr [rbp-128], rdx
  mov rax, [rbp-64]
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
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-160], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-152]
  mov rdx, [rbp-160]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L208
  .L207:
  cmp qword ptr [rbp-112], 0
  jne .L209
  .L207x:
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-168], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-176], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-184], rax
  mov rax, [rbp-168]
  mov rdx, [rbp-184]
  mov qword ptr [rdx], rax
  mov rax, [rbp-176]
  mov rdx, [rbp-184]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-192], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-200], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-192]
  mov rdx, [rbp-200]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L210
  .L209:
  call rt_trap_impossible
  .L210:
  .L208:
  jmp .L206
  .L205:
  cmp qword ptr [rbp-88], 0
  jne .L211
  .L205x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L212
  .L211:
  call rt_trap_impossible
  .L212:
  .L206:
  jmp .L204
  .L203:
  cmp qword ptr [rbp-32], 0
  jne .L213
  .L203x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L214
  .L213:
  call rt_trap_impossible
  .L214:
  .L204:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Base_x46_Encoding_x46_thenPair_x36_s39
vuna_Vunac_x46_Base_x46_Encoding_x46_thenPair_x36_s39:
  push rbp
  mov rbp, rsp
  sub rsp, 208
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L215:
  mov rax, [rbp-16]
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-32], rax
  cmp qword ptr [rbp-32], 1
  jne .L216
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov qword ptr [rbp-48], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-56], rax
  mov rdx, [rbp-48]
  mov rax, [rdx+8]
  mov qword ptr [rbp-64], rax
  mov rdi, [rip + rt_caf_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_dataStyleTags]
  mov rsi, [rbp-56]
  call vuna_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_tagOfIndex
  mov qword ptr [rbp-80], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-88], rax
  cmp qword ptr [rbp-88], 1
  jne .L218
  mov rdx, [rbp-80]
  mov rdx, [rdx+8]
  mov rax, [rdx]
  mov qword ptr [rbp-112], rax
  cmp qword ptr [rbp-112], 1
  jne .L220
  call rt_alloc16
  mov qword ptr [rbp-120], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov qword ptr [rbp-128], rdx
  mov rax, [rbp-64]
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
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-160], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-152]
  mov rdx, [rbp-160]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L221
  .L220:
  cmp qword ptr [rbp-112], 0
  jne .L222
  .L220x:
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-168], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-176], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-184], rax
  mov rax, [rbp-168]
  mov rdx, [rbp-184]
  mov qword ptr [rdx], rax
  mov rax, [rbp-176]
  mov rdx, [rbp-184]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-192], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-200], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-192]
  mov rdx, [rbp-200]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L223
  .L222:
  call rt_trap_impossible
  .L223:
  .L221:
  jmp .L219
  .L218:
  cmp qword ptr [rbp-88], 0
  jne .L224
  .L218x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L225
  .L224:
  call rt_trap_impossible
  .L225:
  .L219:
  jmp .L217
  .L216:
  cmp qword ptr [rbp-32], 0
  jne .L226
  .L216x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L227
  .L226:
  call rt_trap_impossible
  .L227:
  .L217:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Base_x46_Encoding_x46_decList_x36_s40_lam233
vuna_Vunac_x46_Base_x46_Encoding_x46_decList_x36_s40_lam233:
  push rbp
  mov rbp, rsp
  sub rsp, 80
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-80], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  lea rax, [rip + vuna_static_vuna_gv_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_decStrPat_2]
  mov qword ptr [rbp-40], rax
  mov rax, rsi
  mov qword ptr [rbp-48], rax
  mov rax, [rbp-16]
  sub rax, 1
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-56], rax
  mov rax, rdx
  mov qword ptr [rbp-64], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-72], rax
  mov rdi, [rbp-40]
  mov rsi, [rbp-48]
  mov rdx, [rbp-56]
  mov rcx, [rbp-64]
  mov r8, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vunac_x46_Base_x46_Encoding_x46_decItems
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Base_x46_Encoding_x46_decList_x36_s40
vuna_Vunac_x46_Base_x46_Encoding_x46_decList_x36_s40:
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 96
  mov qword ptr [rbp-8], 0
  mov rbx, rdi
  mov qword ptr [rbp-24], rsi
  .L228:
  test rbx, rbx
  jg .L229
  .L228x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L230
  .L229:
  mov rdi, [rbp-24]
  call vuna_Vunac_x46_Base_x46_Encoding_x46_curChar
  mov qword ptr [rbp-32], rax
  mov rax, 91
  mov qword ptr [rbp-40], rax
  mov rdi, [rbp-32]
  mov rsi, rax
  call rt_eq_int
  test rax, rax
  je .L231
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-48], rax
  mov rax, 58
  mov qword ptr [rbp-56], rax
  mov rax, 0
  mov qword ptr [rbp-64], rax
  mov rdi, [rbp-24]
  call vuna_Vunac_x46_Base_x46_Encoding_x46_curSkip
  mov qword ptr [rbp-72], rax
  mov rdi, [rbp-48]
  mov rsi, [rbp-56]
  mov rdx, [rbp-64]
  mov rcx, rax
  call vuna_Vunac_x46_Base_x46_Encoding_x46_decNumStop
  mov qword ptr [rbp-80], rax
  call rt_alloc32
  mov qword ptr [rbp-88], rax
  lea rax, [rip + vuna_Vunac_x46_Base_x46_Encoding_x46_decList_x36_s40_lam233]
  mov rdx, [rbp-88]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-88]
  mov qword ptr [rdx+8], 2
  mov rax, rbx
  mov rdx, [rbp-88]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-96], rax
  mov rdi, [rbp-80]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Vunac_x46_Base_x46_Encoding_x46_thenPair
  .L231:
  lea rax, [rip + rt_zero_ctor]
  .L232:
  .L230:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Vunac_x46_Base_x46_Encoding_x46_thenPair_x36_s41
vuna_Vunac_x46_Base_x46_Encoding_x46_thenPair_x36_s41:
  push rbp
  mov rbp, rsp
  sub rsp, 128
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L234:
  mov rax, [rbp-16]
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-32], rax
  cmp qword ptr [rbp-32], 1
  jne .L235
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov qword ptr [rbp-48], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-56], rax
  mov rdx, [rbp-48]
  mov rax, [rdx+8]
  mov qword ptr [rbp-64], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-72], rax
  mov rdi, [rip + rt_caf_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_noSpan]
  call vuna_Vunac_x46_Frontend_x46_Ast_x46_detachedNodeRef
  mov qword ptr [rbp-80], rax
  call rt_alloc32
  mov qword ptr [rbp-88], rax
  mov rdx, rax
  mov qword ptr [rdx], 5
  mov rax, [rbp-72]
  mov rdx, [rbp-88]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-80]
  mov rdx, [rbp-88]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-96], rdx
  mov rax, [rbp-64]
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
  jmp .L236
  .L235:
  cmp qword ptr [rbp-32], 0
  jne .L237
  .L235x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L238
  .L237:
  call rt_trap_impossible
  .L238:
  .L236:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Base_x46_Encoding_x46_decList_x36_s42_lam244
vuna_Vunac_x46_Base_x46_Encoding_x46_decList_x36_s42_lam244:
  push rbp
  mov rbp, rsp
  sub rsp, 80
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-80], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  lea rax, [rip + vuna_static_vuna_gv_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_decBinding_2]
  mov qword ptr [rbp-40], rax
  mov rax, rsi
  mov qword ptr [rbp-48], rax
  mov rax, [rbp-16]
  sub rax, 1
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-56], rax
  mov rax, rdx
  mov qword ptr [rbp-64], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-72], rax
  mov rdi, [rbp-40]
  mov rsi, [rbp-48]
  mov rdx, [rbp-56]
  mov rcx, [rbp-64]
  mov r8, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vunac_x46_Base_x46_Encoding_x46_decItems
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Base_x46_Encoding_x46_decList_x36_s42
vuna_Vunac_x46_Base_x46_Encoding_x46_decList_x36_s42:
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 96
  mov qword ptr [rbp-8], 0
  mov rbx, rdi
  mov qword ptr [rbp-24], rsi
  .L239:
  test rbx, rbx
  jg .L240
  .L239x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L241
  .L240:
  mov rdi, [rbp-24]
  call vuna_Vunac_x46_Base_x46_Encoding_x46_curChar
  mov qword ptr [rbp-32], rax
  mov rax, 91
  mov qword ptr [rbp-40], rax
  mov rdi, [rbp-32]
  mov rsi, rax
  call rt_eq_int
  test rax, rax
  je .L242
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-48], rax
  mov rax, 58
  mov qword ptr [rbp-56], rax
  mov rax, 0
  mov qword ptr [rbp-64], rax
  mov rdi, [rbp-24]
  call vuna_Vunac_x46_Base_x46_Encoding_x46_curSkip
  mov qword ptr [rbp-72], rax
  mov rdi, [rbp-48]
  mov rsi, [rbp-56]
  mov rdx, [rbp-64]
  mov rcx, rax
  call vuna_Vunac_x46_Base_x46_Encoding_x46_decNumStop
  mov qword ptr [rbp-80], rax
  call rt_alloc32
  mov qword ptr [rbp-88], rax
  lea rax, [rip + vuna_Vunac_x46_Base_x46_Encoding_x46_decList_x36_s42_lam244]
  mov rdx, [rbp-88]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-88]
  mov qword ptr [rdx+8], 2
  mov rax, rbx
  mov rdx, [rbp-88]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-96], rax
  mov rdi, [rbp-80]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Vunac_x46_Base_x46_Encoding_x46_thenPair
  .L242:
  lea rax, [rip + rt_zero_ctor]
  .L243:
  .L241:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Vunac_x46_Base_x46_Encoding_x46_decList_x36_s43_lam250
vuna_Vunac_x46_Base_x46_Encoding_x46_decList_x36_s43_lam250:
  push rbp
  mov rbp, rsp
  sub rsp, 80
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-80], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  lea rax, [rip + vuna_static_vuna_gv_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_decInterpPart_2]
  mov qword ptr [rbp-40], rax
  mov rax, rsi
  mov qword ptr [rbp-48], rax
  mov rax, [rbp-16]
  sub rax, 1
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-56], rax
  mov rax, rdx
  mov qword ptr [rbp-64], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-72], rax
  mov rdi, [rbp-40]
  mov rsi, [rbp-48]
  mov rdx, [rbp-56]
  mov rcx, [rbp-64]
  mov r8, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vunac_x46_Base_x46_Encoding_x46_decItems
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Base_x46_Encoding_x46_decList_x36_s43
vuna_Vunac_x46_Base_x46_Encoding_x46_decList_x36_s43:
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 96
  mov qword ptr [rbp-8], 0
  mov rbx, rdi
  mov qword ptr [rbp-24], rsi
  .L245:
  test rbx, rbx
  jg .L246
  .L245x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L247
  .L246:
  mov rdi, [rbp-24]
  call vuna_Vunac_x46_Base_x46_Encoding_x46_curChar
  mov qword ptr [rbp-32], rax
  mov rax, 91
  mov qword ptr [rbp-40], rax
  mov rdi, [rbp-32]
  mov rsi, rax
  call rt_eq_int
  test rax, rax
  je .L248
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-48], rax
  mov rax, 58
  mov qword ptr [rbp-56], rax
  mov rax, 0
  mov qword ptr [rbp-64], rax
  mov rdi, [rbp-24]
  call vuna_Vunac_x46_Base_x46_Encoding_x46_curSkip
  mov qword ptr [rbp-72], rax
  mov rdi, [rbp-48]
  mov rsi, [rbp-56]
  mov rdx, [rbp-64]
  mov rcx, rax
  call vuna_Vunac_x46_Base_x46_Encoding_x46_decNumStop
  mov qword ptr [rbp-80], rax
  call rt_alloc32
  mov qword ptr [rbp-88], rax
  lea rax, [rip + vuna_Vunac_x46_Base_x46_Encoding_x46_decList_x36_s43_lam250]
  mov rdx, [rbp-88]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-88]
  mov qword ptr [rdx+8], 2
  mov rax, rbx
  mov rdx, [rbp-88]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-96], rax
  mov rdi, [rbp-80]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Vunac_x46_Base_x46_Encoding_x46_thenPair
  .L248:
  lea rax, [rip + rt_zero_ctor]
  .L249:
  .L247:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Vunac_x46_Base_x46_Encoding_x46_decList_x36_s44_lam256
vuna_Vunac_x46_Base_x46_Encoding_x46_decList_x36_s44_lam256:
  push rbp
  mov rbp, rsp
  sub rsp, 80
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-80], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  lea rax, [rip + vuna_static_vuna_gv_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_decDoStmt_2]
  mov qword ptr [rbp-40], rax
  mov rax, rsi
  mov qword ptr [rbp-48], rax
  mov rax, [rbp-16]
  sub rax, 1
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-56], rax
  mov rax, rdx
  mov qword ptr [rbp-64], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-72], rax
  mov rdi, [rbp-40]
  mov rsi, [rbp-48]
  mov rdx, [rbp-56]
  mov rcx, [rbp-64]
  mov r8, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vunac_x46_Base_x46_Encoding_x46_decItems
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Base_x46_Encoding_x46_decList_x36_s44
vuna_Vunac_x46_Base_x46_Encoding_x46_decList_x36_s44:
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 96
  mov qword ptr [rbp-8], 0
  mov rbx, rdi
  mov qword ptr [rbp-24], rsi
  .L251:
  test rbx, rbx
  jg .L252
  .L251x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L253
  .L252:
  mov rdi, [rbp-24]
  call vuna_Vunac_x46_Base_x46_Encoding_x46_curChar
  mov qword ptr [rbp-32], rax
  mov rax, 91
  mov qword ptr [rbp-40], rax
  mov rdi, [rbp-32]
  mov rsi, rax
  call rt_eq_int
  test rax, rax
  je .L254
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-48], rax
  mov rax, 58
  mov qword ptr [rbp-56], rax
  mov rax, 0
  mov qword ptr [rbp-64], rax
  mov rdi, [rbp-24]
  call vuna_Vunac_x46_Base_x46_Encoding_x46_curSkip
  mov qword ptr [rbp-72], rax
  mov rdi, [rbp-48]
  mov rsi, [rbp-56]
  mov rdx, [rbp-64]
  mov rcx, rax
  call vuna_Vunac_x46_Base_x46_Encoding_x46_decNumStop
  mov qword ptr [rbp-80], rax
  call rt_alloc32
  mov qword ptr [rbp-88], rax
  lea rax, [rip + vuna_Vunac_x46_Base_x46_Encoding_x46_decList_x36_s44_lam256]
  mov rdx, [rbp-88]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-88]
  mov qword ptr [rdx+8], 2
  mov rax, rbx
  mov rdx, [rbp-88]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-96], rax
  mov rdi, [rbp-80]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Vunac_x46_Base_x46_Encoding_x46_thenPair
  .L254:
  lea rax, [rip + rt_zero_ctor]
  .L255:
  .L253:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Vunac_x46_Base_x46_Encoding_x46_decMaybe_x36_s45
vuna_Vunac_x46_Base_x46_Encoding_x46_decMaybe_x36_s45:
  push rbp
  mov rbp, rsp
  sub rsp, 128
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L257:
  mov rax, [rbp-16]
  test rax, rax
  jg .L258
  lea rax, [rip + rt_zero_ctor]
  jmp .L259
  .L258:
  mov rdi, [rbp-24]
  call vuna_Vunac_x46_Base_x46_Encoding_x46_curChar
  mov qword ptr [rbp-32], rax
  mov rax, 48
  mov qword ptr [rbp-40], rax
  mov rdi, [rbp-32]
  mov rsi, rax
  call rt_eq_int
  test rax, rax
  je .L260
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-48], rax
  mov rdi, [rbp-24]
  call vuna_Vunac_x46_Base_x46_Encoding_x46_curSkip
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
  jmp .L261
  .L260:
  mov rdi, [rbp-24]
  call vuna_Vunac_x46_Base_x46_Encoding_x46_curChar
  mov qword ptr [rbp-88], rax
  mov rax, 49
  mov qword ptr [rbp-96], rax
  mov rdi, [rbp-88]
  mov rsi, rax
  call rt_eq_int
  test rax, rax
  je .L262
  mov rax, [rbp-16]
  sub rax, 1
  mov qword ptr [rbp-104], rax
  mov rdi, [rbp-24]
  call vuna_Vunac_x46_Base_x46_Encoding_x46_curSkip
  mov qword ptr [rbp-112], rax
  mov rdi, [rbp-104]
  mov rsi, rax
  call vuna_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_decQty
  mov qword ptr [rbp-120], rax
  mov rdi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vunac_x46_Base_x46_Encoding_x46_thenPair_x36_s9
  .L262:
  lea rax, [rip + rt_zero_ctor]
  .L263:
  .L261:
  .L259:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Base_x46_Encoding_x46_decMaybe_x36_s46
vuna_Vunac_x46_Base_x46_Encoding_x46_decMaybe_x36_s46:
  push rbp
  mov rbp, rsp
  sub rsp, 128
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L264:
  mov rax, [rbp-16]
  test rax, rax
  jg .L265
  lea rax, [rip + rt_zero_ctor]
  jmp .L266
  .L265:
  mov rdi, [rbp-24]
  call vuna_Vunac_x46_Base_x46_Encoding_x46_curChar
  mov qword ptr [rbp-32], rax
  mov rax, 48
  mov qword ptr [rbp-40], rax
  mov rdi, [rbp-32]
  mov rsi, rax
  call rt_eq_int
  test rax, rax
  je .L267
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-48], rax
  mov rdi, [rbp-24]
  call vuna_Vunac_x46_Base_x46_Encoding_x46_curSkip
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
  jmp .L268
  .L267:
  mov rdi, [rbp-24]
  call vuna_Vunac_x46_Base_x46_Encoding_x46_curChar
  mov qword ptr [rbp-88], rax
  mov rax, 49
  mov qword ptr [rbp-96], rax
  mov rdi, [rbp-88]
  mov rsi, rax
  call rt_eq_int
  test rax, rax
  je .L269
  mov rax, [rbp-16]
  sub rax, 1
  mov qword ptr [rbp-104], rax
  mov rdi, [rbp-24]
  call vuna_Vunac_x46_Base_x46_Encoding_x46_curSkip
  mov qword ptr [rbp-112], rax
  mov rdi, [rbp-104]
  mov rsi, rax
  call vuna_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_decExpr
  mov qword ptr [rbp-120], rax
  mov rdi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vunac_x46_Base_x46_Encoding_x46_thenPair_x36_s9
  .L269:
  lea rax, [rip + rt_zero_ctor]
  .L270:
  .L268:
  .L266:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Base_x46_Encoding_x46_encMaybe_x36_s47
vuna_Vunac_x46_Base_x46_Encoding_x46_encMaybe_x36_s47:
  push rbp
  mov rbp, rsp
  sub rsp, 96
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L271:
  mov rax, [rbp-16]
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 1
  jne .L272
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-48], rax
  lea rax, [rip + .Llit_8]
  mov qword ptr [rbp-56], rax
  mov rdi, [rbp-48]
  mov rsi, [rbp-24]
  call vuna_Vunac_x46_Base_x46_Encoding_x46_encStr
  mov qword ptr [rbp-64], rax
  call rt_alloc32
  mov qword ptr [rbp-72], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-56]
  mov rdx, [rbp-72]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-64]
  mov rdx, [rbp-72]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  jmp .L273
  .L272:
  cmp qword ptr [rbp-40], 0
  jne .L274
  .L272x:
  lea rax, [rip + .Llit_9]
  mov qword ptr [rbp-80], rax
  mov rax, [rbp-24]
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
  mov rax, rdx
  jmp .L275
  .L274:
  call rt_trap_impossible
  .L275:
  .L273:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_gv_Vunac_x46_Base_x46_Encoding_x46_encStr
vuna_gv_Vunac_x46_Base_x46_Encoding_x46_encStr:
  mov rdi, rsi
  mov rsi, rdx
  jmp vuna_Vunac_x46_Base_x46_Encoding_x46_encStr
.globl vuna_Vunac_x46_Base_x46_Encoding_x46_encList_x36_s48
vuna_Vunac_x46_Base_x46_Encoding_x46_encList_x36_s48:
  push rbp
  mov rbp, rsp
  sub rsp, 128
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L276:
  lea rax, [rip + .Llit_7]
  mov qword ptr [rbp-32], rax
  mov rdi, [rbp-16]
  call vuna_Vunac_x46_Base_x46_Encoding_x46_lenOf
  mov qword ptr [rbp-40], rax
  mov rdi, rax
  call rt_str_from_int
  mov qword ptr [rbp-48], rax
  lea rax, [rip + .Llit_4]
  mov qword ptr [rbp-56], rax
  lea rax, [rip + vuna_static_vuna_gv_Vunac_x46_Base_x46_Encoding_x46_encStr_2]
  mov qword ptr [rbp-64], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-80], rax
  mov rdi, [rbp-64]
  mov rsi, [rbp-72]
  mov rdx, rax
  call vuna_Vunac_x46_Base_x46_Encoding_x46_encListGo
  mov qword ptr [rbp-88], rax
  call rt_alloc32
  mov qword ptr [rbp-96], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-56]
  mov rdx, [rbp-96]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-88]
  mov rdx, [rbp-96]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-104], rdx
  call rt_alloc32
  mov qword ptr [rbp-112], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-48]
  mov rdx, [rbp-112]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-104]
  mov rdx, [rbp-112]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-120], rdx
  call rt_alloc32
  mov qword ptr [rbp-128], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-32]
  mov rdx, [rbp-128]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-120]
  mov rdx, [rbp-128]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Base_x46_Encoding_x46_decMaybe_x36_s49
vuna_Vunac_x46_Base_x46_Encoding_x46_decMaybe_x36_s49:
  push rbp
  mov rbp, rsp
  sub rsp, 128
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L277:
  mov rax, [rbp-16]
  test rax, rax
  jg .L278
  lea rax, [rip + rt_zero_ctor]
  jmp .L279
  .L278:
  mov rdi, [rbp-24]
  call vuna_Vunac_x46_Base_x46_Encoding_x46_curChar
  mov qword ptr [rbp-32], rax
  mov rax, 48
  mov qword ptr [rbp-40], rax
  mov rdi, [rbp-32]
  mov rsi, rax
  call rt_eq_int
  test rax, rax
  je .L280
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-48], rax
  mov rdi, [rbp-24]
  call vuna_Vunac_x46_Base_x46_Encoding_x46_curSkip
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
  jmp .L281
  .L280:
  mov rdi, [rbp-24]
  call vuna_Vunac_x46_Base_x46_Encoding_x46_curChar
  mov qword ptr [rbp-88], rax
  mov rax, 49
  mov qword ptr [rbp-96], rax
  mov rdi, [rbp-88]
  mov rsi, rax
  call rt_eq_int
  test rax, rax
  je .L282
  mov rax, [rbp-16]
  sub rax, 1
  mov qword ptr [rbp-104], rax
  mov rdi, [rbp-24]
  call vuna_Vunac_x46_Base_x46_Encoding_x46_curSkip
  mov qword ptr [rbp-112], rax
  mov rdi, [rbp-104]
  mov rsi, rax
  call vuna_Vunac_x46_Base_x46_Encoding_x46_decStr
  mov qword ptr [rbp-120], rax
  mov rdi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vunac_x46_Base_x46_Encoding_x46_thenPair_x36_s9
  .L282:
  lea rax, [rip + rt_zero_ctor]
  .L283:
  .L281:
  .L279:
  mov rsp, rbp
  pop rbp
  ret
.section .note.GNU-stack,"",@progbits
