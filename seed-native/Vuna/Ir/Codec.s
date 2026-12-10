.intel_syntax noprefix
.section .rodata
.Llit_0:
  .quad 1
  .ascii "["
.Llit_1:
  .quad 1
  .ascii ":"
.Llit_2:
  .quad 1
  .ascii "0"
.Llit_3:
  .quad 1
  .ascii "1"
.section .text
.globl vuna_Vuna_x46_Ir_x46_Codec_x46_encStrs
vuna_Vuna_x46_Ir_x46_Codec_x46_encStrs:
  mov rax, 6726
  mov [rip + rt_alloc_owner], rax
  push rbp
  mov rbp, rsp
  sub rsp, 48
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .p2align 4
  .L0:
  lea rax, [rip + vuna_static_vuna_gv_Vunac_x46_Base_x46_Encoding_x46_encStr_2]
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
  jmp vuna_Vunac_x46_Base_x46_Encoding_x46_encList
.globl vuna_Vuna_x46_Ir_x46_Codec_x46_encBools
vuna_Vuna_x46_Ir_x46_Codec_x46_encBools:
  mov rax, 6727
  mov [rip + rt_alloc_owner], rax
  push rbp
  mov rbp, rsp
  sub rsp, 48
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .p2align 4
  .L1:
  lea rax, [rip + vuna_static_vuna_gv_Vunac_x46_Base_x46_Encoding_x46_encBool_2]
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
  jmp vuna_Vunac_x46_Base_x46_Encoding_x46_encList
.globl vuna_Vuna_x46_Ir_x46_Codec_x46_encSpan
vuna_Vuna_x46_Ir_x46_Codec_x46_encSpan:
  mov rax, 6728
  mov [rip + rt_alloc_owner], rax
  push rbp
  mov rbp, rsp
  sub rsp, 144
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L2:
  mov rdi, [rbp-16]
  call vuna_Vunac_x46_Base_x46_Loc_x46_spanFile
  mov qword ptr [rbp-32], rax
  mov rdi, [rbp-16]
  call vuna_Vunac_x46_Base_x46_Loc_x46_spanStartLine
  mov qword ptr [rbp-40], rax
  mov rdi, [rbp-16]
  call vuna_Vunac_x46_Base_x46_Loc_x46_spanStartCol
  mov qword ptr [rbp-48], rax
  mov rdi, [rbp-16]
  call vuna_Vunac_x46_Base_x46_Loc_x46_spanEndLine
  mov qword ptr [rbp-56], rax
  mov rdi, [rbp-16]
  call vuna_Vunac_x46_Base_x46_Loc_x46_spanEndCol
  mov qword ptr [rbp-64], rax
  mov rdi, [rbp-16]
  call vuna_Vunac_x46_Base_x46_Loc_x46_spanStartOffset
  mov qword ptr [rbp-72], rax
  mov rdi, [rbp-16]
  call vuna_Vunac_x46_Base_x46_Loc_x46_spanEndOffset
  mov qword ptr [rbp-80], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-88], rax
  mov rdi, [rbp-80]
  mov rsi, rax
  call vuna_Vunac_x46_Base_x46_Encoding_x46_encInt
  mov qword ptr [rbp-96], rax
  mov rdi, [rbp-72]
  mov rsi, rax
  call vuna_Vunac_x46_Base_x46_Encoding_x46_encInt
  mov qword ptr [rbp-104], rax
  mov rdi, [rbp-64]
  mov rsi, rax
  call vuna_Vunac_x46_Base_x46_Encoding_x46_encInt
  mov qword ptr [rbp-112], rax
  mov rdi, [rbp-56]
  mov rsi, rax
  call vuna_Vunac_x46_Base_x46_Encoding_x46_encInt
  mov qword ptr [rbp-120], rax
  mov rdi, [rbp-48]
  mov rsi, rax
  call vuna_Vunac_x46_Base_x46_Encoding_x46_encInt
  mov qword ptr [rbp-128], rax
  mov rdi, [rbp-40]
  mov rsi, rax
  call vuna_Vunac_x46_Base_x46_Encoding_x46_encInt
  mov qword ptr [rbp-136], rax
  mov rdi, [rbp-32]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vunac_x46_Base_x46_Encoding_x46_encStr
.globl vuna_gv_Vuna_x46_Ir_x46_Codec_x46_encSpan
vuna_gv_Vuna_x46_Ir_x46_Codec_x46_encSpan:
  mov rdi, rsi
  mov rsi, rdx
  jmp vuna_Vuna_x46_Ir_x46_Codec_x46_encSpan
.globl vuna_Vuna_x46_Ir_x46_Codec_x46_encSpanM
vuna_Vuna_x46_Ir_x46_Codec_x46_encSpanM:
  mov rax, 6729
  mov [rip + rt_alloc_owner], rax
  push rbp
  mov rbp, rsp
  sub rsp, 48
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .p2align 4
  .L3:
  lea rax, [rip + vuna_static_vuna_gv_Vuna_x46_Ir_x46_Codec_x46_encSpan_2]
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
  jmp vuna_Vunac_x46_Base_x46_Encoding_x46_encMaybe
.globl vuna_Vuna_x46_Ir_x46_Codec_x46_encIrTy
vuna_Vuna_x46_Ir_x46_Codec_x46_encIrTy:
  mov rax, 6730
  mov [rip + rt_alloc_owner], rax
  push rbx
  push r12
  push rbp
  mov rbp, rsp
  sub rsp, 320
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-16], 0
  mov r12, rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  .L4:
  test r12, r12
  jg .L5
  .L4x:
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  jmp .L6
  .L5:
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-40], rax
  mov rdx, rax
  mov rax, [rdx]
  mov rbx, rax
  test rbx, rbx
  jne .L7
  mov rdx, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-56], rax
  mov rax, 0
  mov qword ptr [rbp-64], rax
  mov rdi, [rbp-56]
  mov rsi, [rbp-32]
  mov qword ptr [rbp-32], 0
  call vuna_Vunac_x46_Base_x46_Encoding_x46_encInt
  mov qword ptr [rbp-72], rax
  mov rdi, [rbp-64]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  pop r12
  pop rbx
  jmp vuna_Vunac_x46_Base_x46_Encoding_x46_encTag
  .L7:
  cmp rbx, 1
  jne .L9
  .L7x:
  mov rdi, 1
  mov rsi, [rbp-32]
  mov rsp, rbp
  pop rbp
  pop r12
  pop rbx
  jmp vuna_Vunac_x46_Base_x46_Encoding_x46_encTag
  .L9:
  cmp rbx, 2
  jne .L11
  .L9x:
  mov rdi, 2
  mov rsi, [rbp-32]
  mov rsp, rbp
  pop rbp
  pop r12
  pop rbx
  jmp vuna_Vunac_x46_Base_x46_Encoding_x46_encTag
  .L11:
  cmp rbx, 3
  jne .L13
  .L11x:
  mov rdi, 3
  mov rsi, [rbp-32]
  mov rsp, rbp
  pop rbp
  pop r12
  pop rbx
  jmp vuna_Vunac_x46_Base_x46_Encoding_x46_encTag
  .L13:
  cmp rbx, 4
  jne .L15
  .L13x:
  mov rdi, 4
  mov rsi, [rbp-32]
  mov rsp, rbp
  pop rbp
  pop r12
  pop rbx
  jmp vuna_Vunac_x46_Base_x46_Encoding_x46_encTag
  .L15:
  cmp rbx, 5
  jne .L17
  .L15x:
  mov rdi, 5
  mov rsi, [rbp-32]
  mov rsp, rbp
  pop rbp
  pop r12
  pop rbx
  jmp vuna_Vunac_x46_Base_x46_Encoding_x46_encTag
  .L17:
  cmp rbx, 7
  jne .L19
  .L17x:
  mov rdx, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-80], rax
  mov rax, 6
  mov qword ptr [rbp-88], rax
  mov rax, r12
  sub rax, 1
  mov qword ptr [rbp-96], rax
  mov rax, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov qword ptr [rbp-104], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-112], rax
  mov rdi, [rbp-96]
  mov rsi, [rbp-104]
  mov qword ptr [rbp-104], 0
  mov rdx, rax
  mov qword ptr [rbp-112], 0
  call vuna_Vuna_x46_Ir_x46_Codec_x46_encIrTy
  mov qword ptr [rbp-120], rax
  mov rdi, [rbp-88]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  pop r12
  pop rbx
  jmp vuna_Vunac_x46_Base_x46_Encoding_x46_encTag
  .L19:
  cmp rbx, 8
  jne .L21
  .L19x:
  mov rdx, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-128], rax
  mov rax, 7
  mov qword ptr [rbp-136], rax
  mov rax, r12
  sub rax, 1
  mov qword ptr [rbp-144], rax
  mov rax, [rbp-128]
  mov qword ptr [rbp-128], 0
  mov qword ptr [rbp-152], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-160], rax
  mov rdi, [rbp-144]
  mov rsi, [rbp-152]
  mov qword ptr [rbp-152], 0
  mov rdx, rax
  mov qword ptr [rbp-160], 0
  call vuna_Vuna_x46_Ir_x46_Codec_x46_encIrTy
  mov qword ptr [rbp-168], rax
  mov rdi, [rbp-136]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  pop r12
  pop rbx
  jmp vuna_Vunac_x46_Base_x46_Encoding_x46_encTag
  .L21:
  cmp rbx, 9
  jne .L23
  .L21x:
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov qword ptr [rbp-176], rax
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-184], rax
  mov rax, 8
  mov qword ptr [rbp-192], rax
  mov rax, [rbp-176]
  mov qword ptr [rbp-176], 0
  mov qword ptr [rbp-200], rax
  mov rax, r12
  sub rax, 1
  mov qword ptr [rbp-208], rax
  mov rax, [rbp-184]
  mov qword ptr [rbp-184], 0
  mov qword ptr [rbp-216], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-224], rax
  mov rdi, [rbp-208]
  mov rsi, [rbp-216]
  mov qword ptr [rbp-216], 0
  mov rdx, rax
  mov qword ptr [rbp-224], 0
  call vuna_Vuna_x46_Ir_x46_Codec_x46_encIrTys
  mov qword ptr [rbp-232], rax
  mov rdi, [rbp-200]
  mov qword ptr [rbp-200], 0
  mov rsi, rax
  mov qword ptr [rbp-232], 0
  call vuna_Vunac_x46_Base_x46_Encoding_x46_encStr
  mov qword ptr [rbp-240], rax
  mov rdi, [rbp-192]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  pop r12
  pop rbx
  jmp vuna_Vunac_x46_Base_x46_Encoding_x46_encTag
  .L23:
  cmp rbx, 10
  jne .L25
  .L23x:
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov qword ptr [rbp-248], rax
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-256], rax
  mov rax, 9
  mov qword ptr [rbp-264], rax
  mov rax, r12
  sub rax, 1
  mov qword ptr [rbp-272], rax
  mov rax, [rbp-248]
  mov qword ptr [rbp-248], 0
  mov qword ptr [rbp-280], rax
  mov rax, r12
  sub rax, 1
  mov qword ptr [rbp-288], rax
  mov rax, [rbp-256]
  mov qword ptr [rbp-256], 0
  mov qword ptr [rbp-296], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-304], rax
  mov rdi, [rbp-288]
  mov rsi, [rbp-296]
  mov qword ptr [rbp-296], 0
  mov rdx, rax
  mov qword ptr [rbp-304], 0
  call vuna_Vuna_x46_Ir_x46_Codec_x46_encIrTy
  mov qword ptr [rbp-312], rax
  mov rdi, [rbp-272]
  mov rsi, [rbp-280]
  mov qword ptr [rbp-280], 0
  mov rdx, rax
  mov qword ptr [rbp-312], 0
  call vuna_Vuna_x46_Ir_x46_Codec_x46_encIrTy
  mov qword ptr [rbp-320], rax
  mov rdi, [rbp-264]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  pop r12
  pop rbx
  jmp vuna_Vunac_x46_Base_x46_Encoding_x46_encTag
  .L25:
  cmp rbx, 6
  jne .L27
  .L25x:
  mov rdi, 10
  mov rsi, [rbp-32]
  mov rsp, rbp
  pop rbp
  pop r12
  pop rbx
  jmp vuna_Vunac_x46_Base_x46_Encoding_x46_encTag
  .L27:
  call rt_trap_impossible
  .L28:
  .L26:
  .L24:
  .L22:
  .L20:
  .L18:
  .L16:
  .L14:
  .L12:
  .L10:
  .L8:
  .L6:
  mov rsp, rbp
  pop rbp
  pop r12
  pop rbx
  ret
.globl vuna_Vuna_x46_Ir_x46_Codec_x46_encIrTys
vuna_Vuna_x46_Ir_x46_Codec_x46_encIrTys:
  mov rax, 6731
  mov [rip + rt_alloc_owner], rax
  push rbp
  mov rbp, rsp
  sub rsp, 112
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  .L29:
  lea rax, [rip + .Llit_0]
  mov qword ptr [rbp-40], rax
  mov rdi, [rbp-24]
  call vuna_Vunac_x46_Base_x46_Encoding_x46_lenOf
  mov qword ptr [rbp-48], rax
  mov rdi, rax
  mov qword ptr [rbp-48], 0
  call rt_str_from_int
  mov qword ptr [rbp-56], rax
  lea rax, [rip + .Llit_1]
  mov qword ptr [rbp-64], rax
  mov rdi, [rbp-16]
  mov rsi, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  call vuna_Vuna_x46_Ir_x46_Codec_x46_encIrTysGo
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
  mov qword ptr [rbp-80], 0
  mov qword ptr [rbp-88], rax
  call rt_alloc32
  mov qword ptr [rbp-96], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-96], 0
  mov qword ptr [rbp-104], rax
  call rt_alloc32
  mov qword ptr [rbp-112], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-104]
  mov qword ptr [rbp-104], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Ir_x46_Codec_x46_encIrTysGo
vuna_Vuna_x46_Ir_x46_Codec_x46_encIrTysGo:
  mov rax, 6732
  mov [rip + rt_alloc_owner], rax
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 112
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], 0
  mov rbx, rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  .L30:
  test rbx, rbx
  jg .L31
  .L30x:
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  jmp .L32
  .L31:
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-40], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-48], rax
  cmp qword ptr [rbp-48], 0
  jne .L33
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  jmp .L34
  .L33:
  cmp qword ptr [rbp-48], 1
  jne .L35
  .L33x:
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov qword ptr [rbp-56], rax
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-64], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-80], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-88], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-96], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-104], rax
  mov rdi, [rbp-88]
  mov rsi, [rbp-96]
  mov qword ptr [rbp-96], 0
  mov rdx, rax
  mov qword ptr [rbp-104], 0
  call vuna_Vuna_x46_Ir_x46_Codec_x46_encIrTysGo
  mov qword ptr [rbp-112], rax
  mov rdi, [rbp-72]
  mov rsi, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov rdx, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Vuna_x46_Ir_x46_Codec_x46_encIrTy
  .L35:
  call rt_trap_impossible
  .L36:
  .L34:
  .L32:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Vuna_x46_Ir_x46_Codec_x46_encIrTyM
vuna_Vuna_x46_Ir_x46_Codec_x46_encIrTyM:
  mov rax, 6733
  mov [rip + rt_alloc_owner], rax
  push rbp
  mov rbp, rsp
  sub rsp, 128
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  .L37:
  mov rax, [rbp-16]
  test rax, rax
  jg .L38
  mov rax, [rbp-32]
  jmp .L39
  .L38:
  mov rax, [rbp-24]
  mov qword ptr [rbp-40], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-48], rax
  cmp qword ptr [rbp-48], 0
  jne .L40
  lea rax, [rip + .Llit_2]
  mov qword ptr [rbp-56], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-64], rax
  call rt_alloc32
  mov qword ptr [rbp-72], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-56]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-64]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  jmp .L41
  .L40:
  cmp qword ptr [rbp-48], 1
  jne .L42
  .L40x:
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov qword ptr [rbp-80], rax
  lea rax, [rip + .Llit_3]
  mov qword ptr [rbp-88], rax
  mov rax, [rbp-16]
  sub rax, 1
  mov qword ptr [rbp-96], rax
  mov rax, [rbp-80]
  mov qword ptr [rbp-104], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-112], rax
  mov rdi, [rbp-96]
  mov rsi, [rbp-104]
  mov rdx, rax
  call vuna_Vuna_x46_Ir_x46_Codec_x46_encIrTy
  mov qword ptr [rbp-120], rax
  call rt_alloc32
  mov qword ptr [rbp-128], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-88]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-120]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  jmp .L43
  .L42:
  call rt_trap_impossible
  .L43:
  .L41:
  .L39:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Ir_x46_Codec_x46_encBName
vuna_Vuna_x46_Ir_x46_Codec_x46_encBName:
  mov rax, 6734
  mov [rip + rt_alloc_owner], rax
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 112
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L44:
  mov rax, [rbp-16]
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov rbx, rax
  cmp rbx, 3
  jne .L45
  mov rdi, 3
  mov rsi, [rbp-24]
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Vunac_x46_Base_x46_Encoding_x46_encTag
  .L45:
  cmp rbx, 2
  jne .L47
  .L45x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-48], rax
  mov rax, 2
  mov qword ptr [rbp-56], rax
  mov rdi, [rbp-48]
  mov rsi, [rbp-24]
  call vuna_Vunac_x46_Base_x46_Encoding_x46_encInt
  mov qword ptr [rbp-64], rax
  mov rdi, [rbp-56]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Vunac_x46_Base_x46_Encoding_x46_encTag
  .L47:
  cmp rbx, 1
  jne .L49
  .L47x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-72], rax
  mov rax, 1
  mov qword ptr [rbp-80], rax
  mov rdi, [rbp-72]
  mov rsi, [rbp-24]
  call vuna_Vunac_x46_Base_x46_Encoding_x46_encInt
  mov qword ptr [rbp-88], rax
  mov rdi, [rbp-80]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Vunac_x46_Base_x46_Encoding_x46_encTag
  .L49:
  test rbx, rbx
  jne .L51
  .L49x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-96], rax
  mov rax, 0
  mov qword ptr [rbp-104], rax
  mov rdi, [rbp-96]
  mov rsi, [rbp-24]
  call vuna_Vunac_x46_Base_x46_Encoding_x46_encStr
  mov qword ptr [rbp-112], rax
  mov rdi, [rbp-104]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Vunac_x46_Base_x46_Encoding_x46_encTag
  .L51:
  call rt_trap_impossible
  .L52:
  .L50:
  .L48:
  .L46:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Vuna_x46_Ir_x46_Codec_x46_encBinder
vuna_Vuna_x46_Ir_x46_Codec_x46_encBinder:
  mov rax, 6735
  mov [rip + rt_alloc_owner], rax
  push rbp
  mov rbp, rsp
  sub rsp, 144
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  .L53:
  mov rax, [rbp-24]
  mov qword ptr [rbp-40], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-48], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-56], rax
  mov rdx, rax
  mov rax, [rdx+8]
  mov qword ptr [rbp-64], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-72], rax
  mov rdx, rax
  mov rax, [rdx+16]
  mov qword ptr [rbp-80], rax
  mov rax, [rbp-16]
  sub rax, 1
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-88], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-96], rax
  mov rdx, rax
  mov rax, [rdx+24]
  mov qword ptr [rbp-104], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-112], rax
  mov rdi, [rbp-88]
  mov rsi, [rbp-104]
  mov rdx, rax
  call vuna_Vuna_x46_Ir_x46_Codec_x46_encIrTyM
  mov qword ptr [rbp-120], rax
  mov rdi, [rbp-80]
  mov rsi, rax
  call vuna_Vunac_x46_Base_x46_Encoding_x46_encBool
  mov qword ptr [rbp-128], rax
  mov rdi, [rbp-64]
  mov rsi, rax
  call vuna_Vuna_x46_Ir_x46_Codec_x46_encBName
  mov qword ptr [rbp-136], rax
  mov rdi, [rbp-48]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vunac_x46_Base_x46_Encoding_x46_encInt
.globl vuna_Vuna_x46_Ir_x46_Codec_x46_encBindersGo
vuna_Vuna_x46_Ir_x46_Codec_x46_encBindersGo:
  mov rax, 6736
  mov [rip + rt_alloc_owner], rax
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 112
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], 0
  mov rbx, rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  .L54:
  test rbx, rbx
  jg .L55
  .L54x:
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  jmp .L56
  .L55:
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-40], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-48], rax
  cmp qword ptr [rbp-48], 0
  jne .L57
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  jmp .L58
  .L57:
  cmp qword ptr [rbp-48], 1
  jne .L59
  .L57x:
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov qword ptr [rbp-56], rax
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-64], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-80], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-88], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-96], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-104], rax
  mov rdi, [rbp-88]
  mov rsi, [rbp-96]
  mov qword ptr [rbp-96], 0
  mov rdx, rax
  mov qword ptr [rbp-104], 0
  call vuna_Vuna_x46_Ir_x46_Codec_x46_encBindersGo
  mov qword ptr [rbp-112], rax
  mov rdi, [rbp-72]
  mov rsi, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov rdx, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Vuna_x46_Ir_x46_Codec_x46_encBinder
  .L59:
  call rt_trap_impossible
  .L60:
  .L58:
  .L56:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Vuna_x46_Ir_x46_Codec_x46_encBinders
vuna_Vuna_x46_Ir_x46_Codec_x46_encBinders:
  mov rax, 6737
  mov [rip + rt_alloc_owner], rax
  push rbp
  mov rbp, rsp
  sub rsp, 112
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  .L61:
  lea rax, [rip + .Llit_0]
  mov qword ptr [rbp-40], rax
  mov rdi, [rbp-24]
  call vuna_Vunac_x46_Base_x46_Encoding_x46_lenOf
  mov qword ptr [rbp-48], rax
  mov rdi, rax
  call rt_str_from_int
  mov qword ptr [rbp-56], rax
  lea rax, [rip + .Llit_1]
  mov qword ptr [rbp-64], rax
  mov rdi, [rbp-16]
  mov rsi, [rbp-24]
  mov rdx, [rbp-32]
  call vuna_Vuna_x46_Ir_x46_Codec_x46_encBindersGo
  mov qword ptr [rbp-72], rax
  call rt_alloc32
  mov qword ptr [rbp-80], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-64]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-72]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-88], rdx
  call rt_alloc32
  mov qword ptr [rbp-96], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-56]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-88]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-104], rdx
  call rt_alloc32
  mov qword ptr [rbp-112], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-40]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-104]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_gv_Vuna_x46_Ir_x46_Codec_x46_encIrTy
vuna_gv_Vuna_x46_Ir_x46_Codec_x46_encIrTy:
  mov rdi, rsi
  mov rsi, rdx
  mov rdx, rcx
  jmp vuna_Vuna_x46_Ir_x46_Codec_x46_encIrTy
.globl vuna_Vuna_x46_Ir_x46_Codec_x46_encAppTy
vuna_Vuna_x46_Ir_x46_Codec_x46_encAppTy:
  mov rax, 6738
  mov [rip + rt_alloc_owner], rax
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 112
  mov qword ptr [rbp-8], 0
  mov rbx, rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  .L62:
  test rbx, rbx
  jg .L63
  .L62x:
  mov rax, [rbp-32]
  jmp .L64
  .L63:
  lea rax, [rip + vuna_static_vuna_gv_Vunac_x46_Base_x46_Encoding_x46_encPair_4]
  mov qword ptr [rbp-40], rax
  lea rax, [rip + vuna_static_vuna_gv_Vuna_x46_Ir_x46_Codec_x46_encIrTy_3]
  mov qword ptr [rbp-48], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-56], rax
  mov rax, [rbp-48]
  mov rax, [rax+8]
  cmp rax, 1
  jne .L65
  mov rsi, [rbp-56]
  mov rdi, [rbp-48]
  mov r11, [rdi]
  call r11
  jmp .L66
  .L65:
  sub rsp, 8
  mov rax, [rbp-56]
  push rax
  mov rdx, rsp
  mov rsi, 1
  mov rdi, [rbp-48]
  call rt_apply
  add rsp, 16
  .L66:
  mov qword ptr [rbp-64], rax
  lea rax, [rip + vuna_static_vuna_gv_Vuna_x46_Ir_x46_Codec_x46_encIrTy_3]
  mov qword ptr [rbp-72], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-80], rax
  mov rax, [rbp-72]
  mov rax, [rax+8]
  cmp rax, 1
  jne .L67
  mov rsi, [rbp-80]
  mov rdi, [rbp-72]
  mov r11, [rdi]
  call r11
  jmp .L68
  .L67:
  sub rsp, 8
  mov rax, [rbp-80]
  push rax
  mov rdx, rsp
  mov rsi, 1
  mov rdi, [rbp-72]
  call rt_apply
  add rsp, 16
  .L68:
  mov qword ptr [rbp-88], rax
  mov rax, [rbp-40]
  mov rax, [rax+8]
  cmp rax, 2
  jne .L69
  mov rsi, [rbp-64]
  mov rdx, [rbp-88]
  mov rdi, [rbp-40]
  mov r11, [rdi]
  call r11
  jmp .L70
  .L69:
  mov rax, [rbp-88]
  push rax
  mov rax, [rbp-64]
  push rax
  mov rdx, rsp
  mov rsi, 2
  mov rdi, [rbp-40]
  call rt_apply
  add rsp, 16
  .L70:
  mov qword ptr [rbp-96], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-104], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-112], rax
  mov rdi, [rbp-96]
  mov rsi, [rbp-104]
  mov rdx, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Vunac_x46_Base_x46_Encoding_x46_encMaybe
  .L64:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Vuna_x46_Ir_x46_Codec_x46_encAlt
vuna_Vuna_x46_Ir_x46_Codec_x46_encAlt:
  mov rax, 6739
  mov [rip + rt_alloc_owner], rax
  push rbp
  mov rbp, rsp
  sub rsp, 160
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  .L71:
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-40], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-48], rax
  mov rax, [rdx+8]
  mov qword ptr [rbp-56], rax
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-64], rax
  lea rax, [rip + vuna_static_vuna_gv_Vunac_x46_Base_x46_Encoding_x46_encPair_4]
  mov qword ptr [rbp-72], rax
  lea rax, [rip + vuna_static_vuna_gv_Vunac_x46_Base_x46_Encoding_x46_encStr_2]
  mov qword ptr [rbp-80], rax
  lea rax, [rip + vuna_static_vuna_gv_Vunac_x46_Base_x46_Encoding_x46_encStr_2]
  mov qword ptr [rbp-88], rax
  mov rax, [rbp-72]
  mov rax, [rax+8]
  cmp rax, 2
  jne .L72
  mov rsi, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov rdx, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov rdi, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov r11, [rdi]
  call r11
  jmp .L73
  .L72:
  mov rax, [rbp-88]
  push rax
  mov rax, [rbp-80]
  push rax
  mov rdx, rsp
  mov rsi, 2
  mov rdi, [rbp-72]
  call rt_apply
  add rsp, 16
  .L73:
  mov qword ptr [rbp-96], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-104], rax
  mov rax, [rbp-16]
  sub rax, 1
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-112], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-120], rax
  mov rax, [rbp-16]
  sub rax, 1
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-128], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-136], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-144], rax
  mov rdi, [rbp-128]
  mov rsi, [rbp-136]
  mov qword ptr [rbp-136], 0
  mov rdx, rax
  mov qword ptr [rbp-144], 0
  call vuna_Vuna_x46_Ir_x46_Codec_x46_encIr
  mov qword ptr [rbp-152], rax
  mov rdi, [rbp-112]
  mov rsi, [rbp-120]
  mov qword ptr [rbp-120], 0
  mov rdx, rax
  mov qword ptr [rbp-152], 0
  call vuna_Vuna_x46_Ir_x46_Codec_x46_encBinders
  mov qword ptr [rbp-160], rax
  mov rdi, [rbp-96]
  mov qword ptr [rbp-96], 0
  mov rsi, [rbp-104]
  mov qword ptr [rbp-104], 0
  mov rdx, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vunac_x46_Base_x46_Encoding_x46_encMaybe
.globl vuna_Vuna_x46_Ir_x46_Codec_x46_encAlts
vuna_Vuna_x46_Ir_x46_Codec_x46_encAlts:
  mov rax, 6740
  mov [rip + rt_alloc_owner], rax
  push rbp
  mov rbp, rsp
  sub rsp, 112
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  .L74:
  lea rax, [rip + .Llit_0]
  mov qword ptr [rbp-40], rax
  mov rdi, [rbp-24]
  call vuna_Vunac_x46_Base_x46_Encoding_x46_lenOf
  mov qword ptr [rbp-48], rax
  mov rdi, rax
  mov qword ptr [rbp-48], 0
  call rt_str_from_int
  mov qword ptr [rbp-56], rax
  lea rax, [rip + .Llit_1]
  mov qword ptr [rbp-64], rax
  mov rdi, [rbp-16]
  mov rsi, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  call vuna_Vuna_x46_Ir_x46_Codec_x46_encAltsGo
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
  mov qword ptr [rbp-80], 0
  mov qword ptr [rbp-88], rax
  call rt_alloc32
  mov qword ptr [rbp-96], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-96], 0
  mov qword ptr [rbp-104], rax
  call rt_alloc32
  mov qword ptr [rbp-112], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-104]
  mov qword ptr [rbp-104], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Ir_x46_Codec_x46_encAltsGo
vuna_Vuna_x46_Ir_x46_Codec_x46_encAltsGo:
  mov rax, 6741
  mov [rip + rt_alloc_owner], rax
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 112
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], 0
  mov rbx, rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  .L75:
  test rbx, rbx
  jg .L76
  .L75x:
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  jmp .L77
  .L76:
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-40], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-48], rax
  cmp qword ptr [rbp-48], 0
  jne .L78
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  jmp .L79
  .L78:
  cmp qword ptr [rbp-48], 1
  jne .L80
  .L78x:
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov qword ptr [rbp-56], rax
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-64], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-80], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-88], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-96], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-104], rax
  mov rdi, [rbp-88]
  mov rsi, [rbp-96]
  mov qword ptr [rbp-96], 0
  mov rdx, rax
  mov qword ptr [rbp-104], 0
  call vuna_Vuna_x46_Ir_x46_Codec_x46_encAltsGo
  mov qword ptr [rbp-112], rax
  mov rdi, [rbp-72]
  mov rsi, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov rdx, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Vuna_x46_Ir_x46_Codec_x46_encAlt
  .L80:
  call rt_trap_impossible
  .L81:
  .L79:
  .L77:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Vuna_x46_Ir_x46_Codec_x46_encAltM
vuna_Vuna_x46_Ir_x46_Codec_x46_encAltM:
  mov rax, 6742
  mov [rip + rt_alloc_owner], rax
  push rbp
  mov rbp, rsp
  sub rsp, 128
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  .L82:
  mov rax, [rbp-16]
  test rax, rax
  jg .L83
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  jmp .L84
  .L83:
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-40], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-48], rax
  cmp qword ptr [rbp-48], 0
  jne .L85
  lea rax, [rip + .Llit_2]
  mov qword ptr [rbp-56], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-64], rax
  call rt_alloc32
  mov qword ptr [rbp-72], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-72], 0
  jmp .L86
  .L85:
  cmp qword ptr [rbp-48], 1
  jne .L87
  .L85x:
  mov rdx, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-80], rax
  lea rax, [rip + .Llit_3]
  mov qword ptr [rbp-88], rax
  mov rax, [rbp-16]
  sub rax, 1
  mov qword ptr [rbp-96], rax
  mov rax, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov qword ptr [rbp-104], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-112], rax
  mov rdi, [rbp-96]
  mov rsi, [rbp-104]
  mov qword ptr [rbp-104], 0
  mov rdx, rax
  mov qword ptr [rbp-112], 0
  call vuna_Vuna_x46_Ir_x46_Codec_x46_encAlt
  mov qword ptr [rbp-120], rax
  call rt_alloc32
  mov qword ptr [rbp-128], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-120]
  mov qword ptr [rbp-120], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-128], 0
  jmp .L88
  .L87:
  call rt_trap_impossible
  .L88:
  .L86:
  .L84:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Ir_x46_Codec_x46_encFields
vuna_Vuna_x46_Ir_x46_Codec_x46_encFields:
  mov rax, 6743
  mov [rip + rt_alloc_owner], rax
  push rbp
  mov rbp, rsp
  sub rsp, 112
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  .L89:
  lea rax, [rip + .Llit_0]
  mov qword ptr [rbp-40], rax
  mov rdi, [rbp-24]
  call vuna_Vunac_x46_Base_x46_Encoding_x46_lenOf
  mov qword ptr [rbp-48], rax
  mov rdi, rax
  mov qword ptr [rbp-48], 0
  call rt_str_from_int
  mov qword ptr [rbp-56], rax
  lea rax, [rip + .Llit_1]
  mov qword ptr [rbp-64], rax
  mov rdi, [rbp-16]
  mov rsi, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  call vuna_Vuna_x46_Ir_x46_Codec_x46_encFieldsGo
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
  mov qword ptr [rbp-80], 0
  mov qword ptr [rbp-88], rax
  call rt_alloc32
  mov qword ptr [rbp-96], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-96], 0
  mov qword ptr [rbp-104], rax
  call rt_alloc32
  mov qword ptr [rbp-112], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-104]
  mov qword ptr [rbp-104], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Ir_x46_Codec_x46_encFieldsGo
vuna_Vuna_x46_Ir_x46_Codec_x46_encFieldsGo:
  mov rax, 6744
  mov [rip + rt_alloc_owner], rax
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 160
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-160], 0
  mov qword ptr [rbp-16], 0
  mov rbx, rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  .L90:
  test rbx, rbx
  jg .L91
  .L90x:
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  jmp .L92
  .L91:
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-40], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-48], rax
  cmp qword ptr [rbp-48], 1
  jne .L93
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov qword ptr [rbp-56], rax
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-64], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-72], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-80], rax
  mov qword ptr [rbp-72], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-88], rax
  mov rax, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov qword ptr [rbp-96], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-104], rax
  mov rax, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov qword ptr [rbp-112], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-120], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-128], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-136], rax
  mov rdi, [rbp-120]
  mov rsi, [rbp-128]
  mov qword ptr [rbp-128], 0
  mov rdx, rax
  mov qword ptr [rbp-136], 0
  call vuna_Vuna_x46_Ir_x46_Codec_x46_encFieldsGo
  mov qword ptr [rbp-144], rax
  mov rdi, [rbp-104]
  mov rsi, [rbp-112]
  mov qword ptr [rbp-112], 0
  mov rdx, rax
  mov qword ptr [rbp-144], 0
  call vuna_Vuna_x46_Ir_x46_Codec_x46_encIr
  mov qword ptr [rbp-152], rax
  mov rdi, [rbp-96]
  mov qword ptr [rbp-96], 0
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Vunac_x46_Base_x46_Encoding_x46_encStr
  .L93:
  cmp qword ptr [rbp-48], 0
  jne .L95
  .L93x:
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  jmp .L96
  .L95:
  call rt_trap_impossible
  .L96:
  .L94:
  .L92:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Vuna_x46_Ir_x46_Codec_x46_encIr
vuna_Vuna_x46_Ir_x46_Codec_x46_encIr:
  mov rax, 6745
  mov [rip + rt_alloc_owner], rax
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  .p2align 4
  .L97:
  mov rax, [rbp-16]
  test rax, rax
  jg .L98
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  jmp .L99
  .L98:
  mov rdi, [rbp-16]
  mov rsi, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rdx, [rbp-32]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Ir_x46_Codec_x46_encIrCases
  .L99:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Ir_x46_Codec_x46_encIrCases
vuna_Vuna_x46_Ir_x46_Codec_x46_encIrCases:
  mov rax, 6746
  mov [rip + rt_alloc_owner], rax
  push rbx
  push r12
  push rbp
  mov rbp, rsp
  sub rsp, 1856
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-16], 0
  mov rbx, rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  .L100:
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-40], rax
  mov rdx, rax
  mov rax, [rdx]
  mov r12, rax
  cmp r12, 20
  jne .L101
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov qword ptr [rbp-56], rax
  mov rax, [rdx+16]
  mov qword ptr [rbp-64], rax
  mov rax, [rdx+24]
  mov qword ptr [rbp-72], rax
  mov rax, [rdx+32]
  mov qword ptr [rbp-80], rax
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+40]
  mov qword ptr [rbp-88], rax
  mov rax, 21
  mov qword ptr [rbp-96], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-104], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-112], rax
  mov rax, rbx
  sub rax, 1
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-120], rax
  mov rax, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov qword ptr [rbp-128], rax
  mov rax, [rbp-80]
  mov qword ptr [rbp-136], rax
  mov rax, rbx
  sub rax, 1
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-144], rax
  mov rax, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov qword ptr [rbp-152], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-160], rax
  mov rdi, [rbp-144]
  mov rsi, [rbp-152]
  mov qword ptr [rbp-152], 0
  mov rdx, rax
  mov qword ptr [rbp-160], 0
  call vuna_Vuna_x46_Ir_x46_Codec_x46_encIr
  mov qword ptr [rbp-168], rax
  mov rdi, [rbp-136]
  mov rsi, rax
  mov qword ptr [rbp-168], 0
  call vuna_Vunac_x46_Base_x46_Encoding_x46_encInt
  mov qword ptr [rbp-176], rax
  mov rdi, [rbp-120]
  mov rsi, [rbp-128]
  mov qword ptr [rbp-128], 0
  mov rdx, rax
  mov qword ptr [rbp-176], 0
  call vuna_Vuna_x46_Ir_x46_Codec_x46_encIrTy
  mov qword ptr [rbp-184], rax
  mov rdi, [rbp-112]
  mov qword ptr [rbp-112], 0
  mov rsi, rax
  mov qword ptr [rbp-184], 0
  call vuna_Vunac_x46_Base_x46_Encoding_x46_encStr
  mov qword ptr [rbp-192], rax
  mov rdi, [rbp-104]
  mov qword ptr [rbp-104], 0
  mov rsi, rax
  mov qword ptr [rbp-192], 0
  call vuna_Vunac_x46_Base_x46_Encoding_x46_encStr
  mov qword ptr [rbp-200], rax
  mov rdi, [rbp-96]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  pop r12
  pop rbx
  jmp vuna_Vunac_x46_Base_x46_Encoding_x46_encTag
  .L101:
  cmp r12, 19
  jne .L103
  .L101x:
  mov rdx, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-208], rax
  mov rax, 20
  mov qword ptr [rbp-216], rax
  mov rax, rbx
  sub rax, 1
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-224], rax
  mov rax, [rbp-208]
  mov qword ptr [rbp-208], 0
  mov qword ptr [rbp-232], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-240], rax
  mov rdi, [rbp-224]
  mov rsi, [rbp-232]
  mov qword ptr [rbp-232], 0
  mov rdx, rax
  mov qword ptr [rbp-240], 0
  call vuna_Vuna_x46_Ir_x46_Codec_x46_encIrs
  mov qword ptr [rbp-248], rax
  mov rdi, [rbp-216]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  pop r12
  pop rbx
  jmp vuna_Vunac_x46_Base_x46_Encoding_x46_encTag
  .L103:
  cmp r12, 18
  jne .L105
  .L103x:
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov qword ptr [rbp-256], rax
  mov rax, [rdx+16]
  mov qword ptr [rbp-264], rax
  mov rax, [rdx+24]
  mov qword ptr [rbp-272], rax
  mov rax, [rdx+32]
  mov qword ptr [rbp-280], rax
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+40]
  mov qword ptr [rbp-288], rax
  mov rax, 19
  mov qword ptr [rbp-296], rax
  mov rax, rbx
  sub rax, 1
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-304], rax
  mov rax, [rbp-256]
  mov qword ptr [rbp-256], 0
  mov qword ptr [rbp-312], rax
  mov rax, [rbp-264]
  mov qword ptr [rbp-320], rax
  mov rax, rbx
  sub rax, 1
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-328], rax
  mov rax, [rbp-272]
  mov qword ptr [rbp-272], 0
  mov qword ptr [rbp-336], rax
  mov rax, rbx
  sub rax, 1
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-344], rax
  mov rax, [rbp-280]
  mov qword ptr [rbp-280], 0
  mov qword ptr [rbp-352], rax
  mov rax, rbx
  sub rax, 1
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-360], rax
  mov rax, [rbp-288]
  mov qword ptr [rbp-288], 0
  mov qword ptr [rbp-368], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-376], rax
  mov rdi, [rbp-360]
  mov rsi, [rbp-368]
  mov qword ptr [rbp-368], 0
  mov rdx, rax
  mov qword ptr [rbp-376], 0
  call vuna_Vuna_x46_Ir_x46_Codec_x46_encAltM
  mov qword ptr [rbp-384], rax
  mov rdi, [rbp-344]
  mov rsi, [rbp-352]
  mov qword ptr [rbp-352], 0
  mov rdx, rax
  mov qword ptr [rbp-384], 0
  call vuna_Vuna_x46_Ir_x46_Codec_x46_encAltM
  mov qword ptr [rbp-392], rax
  mov rdi, [rbp-328]
  mov rsi, [rbp-336]
  mov qword ptr [rbp-336], 0
  mov rdx, rax
  mov qword ptr [rbp-392], 0
  call vuna_Vuna_x46_Ir_x46_Codec_x46_encAltM
  mov qword ptr [rbp-400], rax
  mov rdi, [rbp-320]
  mov rsi, rax
  mov qword ptr [rbp-400], 0
  call vuna_Vunac_x46_Base_x46_Encoding_x46_encInt
  mov qword ptr [rbp-408], rax
  mov rdi, [rbp-304]
  mov rsi, [rbp-312]
  mov qword ptr [rbp-312], 0
  mov rdx, rax
  mov qword ptr [rbp-408], 0
  call vuna_Vuna_x46_Ir_x46_Codec_x46_encIr
  mov qword ptr [rbp-416], rax
  mov rdi, [rbp-296]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  pop r12
  pop rbx
  jmp vuna_Vunac_x46_Base_x46_Encoding_x46_encTag
  .L105:
  cmp r12, 17
  jne .L107
  .L105x:
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov qword ptr [rbp-424], rax
  mov rax, [rdx+16]
  mov qword ptr [rbp-432], rax
  mov rax, [rdx+24]
  mov qword ptr [rbp-440], rax
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+32]
  mov qword ptr [rbp-448], rax
  mov rax, 18
  mov qword ptr [rbp-456], rax
  mov rax, rbx
  sub rax, 1
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-464], rax
  mov rax, [rbp-424]
  mov qword ptr [rbp-424], 0
  mov qword ptr [rbp-472], rax
  mov rax, rbx
  sub rax, 1
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-480], rax
  mov rax, [rbp-432]
  mov qword ptr [rbp-432], 0
  mov qword ptr [rbp-488], rax
  mov rax, rbx
  sub rax, 1
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-496], rax
  mov rax, [rbp-440]
  mov qword ptr [rbp-440], 0
  mov qword ptr [rbp-504], rax
  mov rax, rbx
  sub rax, 1
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-512], rax
  mov rax, [rbp-448]
  mov qword ptr [rbp-448], 0
  mov qword ptr [rbp-520], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-528], rax
  mov rdi, [rbp-512]
  mov rsi, [rbp-520]
  mov qword ptr [rbp-520], 0
  mov rdx, rax
  mov qword ptr [rbp-528], 0
  call vuna_Vuna_x46_Ir_x46_Codec_x46_encAlts
  mov qword ptr [rbp-536], rax
  mov rdi, [rbp-496]
  mov rsi, [rbp-504]
  mov qword ptr [rbp-504], 0
  mov rdx, rax
  mov qword ptr [rbp-536], 0
  call vuna_Vuna_x46_Ir_x46_Codec_x46_encIr
  mov qword ptr [rbp-544], rax
  mov rdi, [rbp-480]
  mov rsi, [rbp-488]
  mov qword ptr [rbp-488], 0
  mov rdx, rax
  mov qword ptr [rbp-544], 0
  call vuna_Vuna_x46_Ir_x46_Codec_x46_encIrTyM
  mov qword ptr [rbp-552], rax
  mov rdi, [rbp-464]
  mov rsi, [rbp-472]
  mov qword ptr [rbp-472], 0
  mov rdx, rax
  mov qword ptr [rbp-552], 0
  call vuna_Vuna_x46_Ir_x46_Codec_x46_encIrTyM
  mov qword ptr [rbp-560], rax
  mov rdi, [rbp-456]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  pop r12
  pop rbx
  jmp vuna_Vunac_x46_Base_x46_Encoding_x46_encTag
  .L107:
  cmp r12, 16
  jne .L109
  .L107x:
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov qword ptr [rbp-568], rax
  mov rax, [rdx+16]
  mov qword ptr [rbp-576], rax
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+24]
  mov qword ptr [rbp-584], rax
  mov rax, 17
  mov qword ptr [rbp-592], rax
  mov rax, rbx
  sub rax, 1
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-600], rax
  mov rax, [rbp-568]
  mov qword ptr [rbp-568], 0
  mov qword ptr [rbp-608], rax
  mov rax, rbx
  sub rax, 1
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-616], rax
  mov rax, [rbp-576]
  mov qword ptr [rbp-576], 0
  mov qword ptr [rbp-624], rax
  mov rax, rbx
  sub rax, 1
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-632], rax
  mov rax, [rbp-584]
  mov qword ptr [rbp-584], 0
  mov qword ptr [rbp-640], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-648], rax
  mov rdi, [rbp-632]
  mov rsi, [rbp-640]
  mov qword ptr [rbp-640], 0
  mov rdx, rax
  mov qword ptr [rbp-648], 0
  call vuna_Vuna_x46_Ir_x46_Codec_x46_encIr
  mov qword ptr [rbp-656], rax
  mov rdi, [rbp-616]
  mov rsi, [rbp-624]
  mov qword ptr [rbp-624], 0
  mov rdx, rax
  mov qword ptr [rbp-656], 0
  call vuna_Vuna_x46_Ir_x46_Codec_x46_encIr
  mov qword ptr [rbp-664], rax
  mov rdi, [rbp-600]
  mov rsi, [rbp-608]
  mov qword ptr [rbp-608], 0
  mov rdx, rax
  mov qword ptr [rbp-664], 0
  call vuna_Vuna_x46_Ir_x46_Codec_x46_encIr
  mov qword ptr [rbp-672], rax
  mov rdi, [rbp-592]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  pop r12
  pop rbx
  jmp vuna_Vunac_x46_Base_x46_Encoding_x46_encTag
  .L109:
  cmp r12, 15
  jne .L111
  .L109x:
  mov rdx, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-680], rax
  mov rax, 16
  mov qword ptr [rbp-688], rax
  mov rax, rbx
  sub rax, 1
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-696], rax
  mov rax, [rbp-680]
  mov qword ptr [rbp-680], 0
  mov qword ptr [rbp-704], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-712], rax
  mov rdi, [rbp-696]
  mov rsi, [rbp-704]
  mov qword ptr [rbp-704], 0
  mov rdx, rax
  mov qword ptr [rbp-712], 0
  call vuna_Vuna_x46_Ir_x46_Codec_x46_encIr
  mov qword ptr [rbp-720], rax
  mov rdi, [rbp-688]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  pop r12
  pop rbx
  jmp vuna_Vunac_x46_Base_x46_Encoding_x46_encTag
  .L111:
  cmp r12, 14
  jne .L113
  .L111x:
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov qword ptr [rbp-728], rax
  mov rax, [rdx+16]
  mov qword ptr [rbp-736], rax
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+24]
  mov qword ptr [rbp-744], rax
  mov rax, 15
  mov qword ptr [rbp-752], rax
  mov rax, rbx
  sub rax, 1
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-760], rax
  mov rax, [rbp-728]
  mov qword ptr [rbp-728], 0
  mov qword ptr [rbp-768], rax
  mov rax, rbx
  sub rax, 1
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-776], rax
  mov rax, [rbp-736]
  mov qword ptr [rbp-736], 0
  mov qword ptr [rbp-784], rax
  mov rax, rbx
  sub rax, 1
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-792], rax
  mov rax, [rbp-744]
  mov qword ptr [rbp-744], 0
  mov qword ptr [rbp-800], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-808], rax
  mov rdi, [rbp-792]
  mov rsi, [rbp-800]
  mov qword ptr [rbp-800], 0
  mov rdx, rax
  mov qword ptr [rbp-808], 0
  call vuna_Vuna_x46_Ir_x46_Codec_x46_encIr
  mov qword ptr [rbp-816], rax
  mov rdi, [rbp-776]
  mov rsi, [rbp-784]
  mov qword ptr [rbp-784], 0
  mov rdx, rax
  mov qword ptr [rbp-816], 0
  call vuna_Vuna_x46_Ir_x46_Codec_x46_encIr
  mov qword ptr [rbp-824], rax
  mov rdi, [rbp-760]
  mov rsi, [rbp-768]
  mov qword ptr [rbp-768], 0
  mov rdx, rax
  mov qword ptr [rbp-824], 0
  call vuna_Vuna_x46_Ir_x46_Codec_x46_encAppTy
  mov qword ptr [rbp-832], rax
  mov rdi, [rbp-752]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  pop r12
  pop rbx
  jmp vuna_Vunac_x46_Base_x46_Encoding_x46_encTag
  .L113:
  cmp r12, 13
  jne .L115
  .L113x:
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov qword ptr [rbp-840], rax
  mov rax, [rdx+16]
  mov qword ptr [rbp-848], rax
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+24]
  mov qword ptr [rbp-856], rax
  mov rax, 14
  mov qword ptr [rbp-864], rax
  mov rax, rbx
  sub rax, 1
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-872], rax
  mov rax, [rbp-840]
  mov qword ptr [rbp-840], 0
  mov qword ptr [rbp-880], rax
  mov rax, rbx
  sub rax, 1
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-888], rax
  mov rax, [rbp-848]
  mov qword ptr [rbp-848], 0
  mov qword ptr [rbp-896], rax
  mov rax, rbx
  sub rax, 1
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-904], rax
  mov rax, [rbp-856]
  mov qword ptr [rbp-856], 0
  mov qword ptr [rbp-912], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-920], rax
  mov rdi, [rbp-904]
  mov rsi, [rbp-912]
  mov qword ptr [rbp-912], 0
  mov rdx, rax
  mov qword ptr [rbp-920], 0
  call vuna_Vuna_x46_Ir_x46_Codec_x46_encIr
  mov qword ptr [rbp-928], rax
  mov rdi, [rbp-888]
  mov rsi, [rbp-896]
  mov qword ptr [rbp-896], 0
  mov rdx, rax
  mov qword ptr [rbp-928], 0
  call vuna_Vuna_x46_Ir_x46_Codec_x46_encIrTyM
  mov qword ptr [rbp-936], rax
  mov rdi, [rbp-872]
  mov rsi, [rbp-880]
  mov qword ptr [rbp-880], 0
  mov rdx, rax
  mov qword ptr [rbp-936], 0
  call vuna_Vuna_x46_Ir_x46_Codec_x46_encBinders
  mov qword ptr [rbp-944], rax
  mov rdi, [rbp-864]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  pop r12
  pop rbx
  jmp vuna_Vunac_x46_Base_x46_Encoding_x46_encTag
  .L115:
  cmp r12, 12
  jne .L117
  .L115x:
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov qword ptr [rbp-952], rax
  mov rax, [rdx+16]
  mov qword ptr [rbp-960], rax
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+24]
  mov qword ptr [rbp-968], rax
  mov rax, 13
  mov qword ptr [rbp-976], rax
  mov rax, rbx
  sub rax, 1
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-984], rax
  mov rax, [rbp-952]
  mov qword ptr [rbp-952], 0
  mov qword ptr [rbp-992], rax
  mov rax, rbx
  sub rax, 1
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-1000], rax
  mov rax, [rbp-960]
  mov qword ptr [rbp-960], 0
  mov qword ptr [rbp-1008], rax
  mov rax, rbx
  sub rax, 1
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-1016], rax
  mov rax, [rbp-968]
  mov qword ptr [rbp-968], 0
  mov qword ptr [rbp-1024], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-1032], rax
  mov rdi, [rbp-1016]
  mov rsi, [rbp-1024]
  mov qword ptr [rbp-1024], 0
  mov rdx, rax
  mov qword ptr [rbp-1032], 0
  call vuna_Vuna_x46_Ir_x46_Codec_x46_encIr
  mov qword ptr [rbp-1040], rax
  mov rdi, [rbp-1000]
  mov rsi, [rbp-1008]
  mov qword ptr [rbp-1008], 0
  mov rdx, rax
  mov qword ptr [rbp-1040], 0
  call vuna_Vuna_x46_Ir_x46_Codec_x46_encIr
  mov qword ptr [rbp-1048], rax
  mov rdi, [rbp-984]
  mov rsi, [rbp-992]
  mov qword ptr [rbp-992], 0
  mov rdx, rax
  mov qword ptr [rbp-1048], 0
  call vuna_Vuna_x46_Ir_x46_Codec_x46_encBinders
  mov qword ptr [rbp-1056], rax
  mov rdi, [rbp-976]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  pop r12
  pop rbx
  jmp vuna_Vunac_x46_Base_x46_Encoding_x46_encTag
  .L117:
  cmp r12, 11
  jne .L119
  .L117x:
  mov rdx, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-1064], rax
  mov rax, 12
  mov qword ptr [rbp-1072], rax
  mov rdi, [rbp-1064]
  mov qword ptr [rbp-1064], 0
  mov rsi, [rbp-32]
  mov qword ptr [rbp-32], 0
  call vuna_Vunac_x46_Base_x46_Encoding_x46_encStr
  mov qword ptr [rbp-1080], rax
  mov rdi, [rbp-1072]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  pop r12
  pop rbx
  jmp vuna_Vunac_x46_Base_x46_Encoding_x46_encTag
  .L119:
  cmp r12, 10
  jne .L121
  .L119x:
  mov rdx, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-1088], rax
  mov rax, 11
  mov qword ptr [rbp-1096], rax
  mov rdi, [rbp-1088]
  mov rsi, [rbp-32]
  mov qword ptr [rbp-32], 0
  call vuna_Vunac_x46_Base_x46_Encoding_x46_encBool
  mov qword ptr [rbp-1104], rax
  mov rdi, [rbp-1096]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  pop r12
  pop rbx
  jmp vuna_Vunac_x46_Base_x46_Encoding_x46_encTag
  .L121:
  cmp r12, 9
  jne .L123
  .L121x:
  mov rdx, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-1112], rax
  mov rax, 10
  mov qword ptr [rbp-1120], rax
  mov rdi, [rbp-1112]
  mov qword ptr [rbp-1112], 0
  mov rsi, [rbp-32]
  mov qword ptr [rbp-32], 0
  call vuna_Vunac_x46_Base_x46_Encoding_x46_encStr
  mov qword ptr [rbp-1128], rax
  mov rdi, [rbp-1120]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  pop r12
  pop rbx
  jmp vuna_Vunac_x46_Base_x46_Encoding_x46_encTag
  .L123:
  cmp r12, 8
  jne .L125
  .L123x:
  mov rdx, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-1136], rax
  mov rax, 9
  mov qword ptr [rbp-1144], rax
  mov rdi, [rbp-1136]
  mov rsi, [rbp-32]
  mov qword ptr [rbp-32], 0
  call vuna_Vunac_x46_Base_x46_Encoding_x46_encInt
  mov qword ptr [rbp-1152], rax
  mov rdi, [rbp-1144]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  pop r12
  pop rbx
  jmp vuna_Vunac_x46_Base_x46_Encoding_x46_encTag
  .L125:
  cmp r12, 7
  jne .L127
  .L125x:
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov qword ptr [rbp-1160], rax
  mov rax, [rdx+16]
  mov qword ptr [rbp-1168], rax
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+24]
  mov qword ptr [rbp-1176], rax
  mov rax, 8
  mov qword ptr [rbp-1184], rax
  mov rax, rbx
  sub rax, 1
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-1192], rax
  mov rax, [rbp-1160]
  mov qword ptr [rbp-1160], 0
  mov qword ptr [rbp-1200], rax
  mov rax, rbx
  sub rax, 1
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-1208], rax
  mov rax, [rbp-1168]
  mov qword ptr [rbp-1168], 0
  mov qword ptr [rbp-1216], rax
  mov rax, rbx
  sub rax, 1
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-1224], rax
  mov rax, [rbp-1176]
  mov qword ptr [rbp-1176], 0
  mov qword ptr [rbp-1232], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-1240], rax
  mov rdi, [rbp-1224]
  mov rsi, [rbp-1232]
  mov qword ptr [rbp-1232], 0
  mov rdx, rax
  mov qword ptr [rbp-1240], 0
  call vuna_Vuna_x46_Ir_x46_Codec_x46_encIr
  mov qword ptr [rbp-1248], rax
  mov rdi, [rbp-1208]
  mov rsi, [rbp-1216]
  mov qword ptr [rbp-1216], 0
  mov rdx, rax
  mov qword ptr [rbp-1248], 0
  call vuna_Vuna_x46_Ir_x46_Codec_x46_encIrTyM
  mov qword ptr [rbp-1256], rax
  mov rdi, [rbp-1192]
  mov rsi, [rbp-1200]
  mov qword ptr [rbp-1200], 0
  mov rdx, rax
  mov qword ptr [rbp-1256], 0
  call vuna_Vuna_x46_Ir_x46_Codec_x46_encIrTyM
  mov qword ptr [rbp-1264], rax
  mov rdi, [rbp-1184]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  pop r12
  pop rbx
  jmp vuna_Vunac_x46_Base_x46_Encoding_x46_encTag
  .L127:
  cmp r12, 6
  jne .L129
  .L127x:
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov qword ptr [rbp-1272], rax
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-1280], rax
  mov rax, 7
  mov qword ptr [rbp-1288], rax
  mov rdi, [rbp-1272]
  mov qword ptr [rbp-1272], 0
  call vuna_Vuna_x46_Ir_x46_Sym_x46_irRtSymText
  mov qword ptr [rbp-1296], rax
  mov rax, rbx
  sub rax, 1
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-1304], rax
  mov rax, [rbp-1280]
  mov qword ptr [rbp-1280], 0
  mov qword ptr [rbp-1312], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-1320], rax
  mov rdi, [rbp-1304]
  mov rsi, [rbp-1312]
  mov qword ptr [rbp-1312], 0
  mov rdx, rax
  mov qword ptr [rbp-1320], 0
  call vuna_Vuna_x46_Ir_x46_Codec_x46_encIrs
  mov qword ptr [rbp-1328], rax
  mov rdi, [rbp-1296]
  mov qword ptr [rbp-1296], 0
  mov rsi, rax
  mov qword ptr [rbp-1328], 0
  call vuna_Vunac_x46_Base_x46_Encoding_x46_encStr
  mov qword ptr [rbp-1336], rax
  mov rdi, [rbp-1288]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  pop r12
  pop rbx
  jmp vuna_Vunac_x46_Base_x46_Encoding_x46_encTag
  .L129:
  cmp r12, 5
  jne .L131
  .L129x:
  mov rdx, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-1344], rax
  mov rax, 6
  mov qword ptr [rbp-1352], rax
  mov rdi, [rbp-1344]
  mov qword ptr [rbp-1344], 0
  call vuna_Vuna_x46_Ir_x46_Sym_x46_irRtSymText
  mov qword ptr [rbp-1360], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-1368], rax
  mov rdi, [rbp-1360]
  mov qword ptr [rbp-1360], 0
  mov rsi, rax
  mov qword ptr [rbp-1368], 0
  call vuna_Vunac_x46_Base_x46_Encoding_x46_encStr
  mov qword ptr [rbp-1376], rax
  mov rdi, [rbp-1352]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  pop r12
  pop rbx
  jmp vuna_Vunac_x46_Base_x46_Encoding_x46_encTag
  .L131:
  cmp r12, 4
  jne .L133
  .L131x:
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov qword ptr [rbp-1384], rax
  mov rax, [rdx+16]
  mov qword ptr [rbp-1392], rax
  mov rax, [rdx+24]
  mov qword ptr [rbp-1400], rax
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+32]
  mov qword ptr [rbp-1408], rax
  mov rax, 5
  mov qword ptr [rbp-1416], rax
  mov rax, rbx
  sub rax, 1
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-1424], rax
  mov rax, [rbp-1384]
  mov qword ptr [rbp-1384], 0
  mov qword ptr [rbp-1432], rax
  mov rax, [rbp-1392]
  mov qword ptr [rbp-1392], 0
  mov qword ptr [rbp-1440], rax
  mov rax, rbx
  sub rax, 1
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-1448], rax
  mov rax, [rbp-1400]
  mov qword ptr [rbp-1400], 0
  mov qword ptr [rbp-1456], rax
  mov rax, rbx
  sub rax, 1
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-1464], rax
  mov rax, [rbp-1408]
  mov qword ptr [rbp-1408], 0
  mov qword ptr [rbp-1472], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-1480], rax
  mov rdi, [rbp-1464]
  mov rsi, [rbp-1472]
  mov qword ptr [rbp-1472], 0
  mov rdx, rax
  mov qword ptr [rbp-1480], 0
  call vuna_Vuna_x46_Ir_x46_Codec_x46_encIrTyM
  mov qword ptr [rbp-1488], rax
  mov rdi, [rbp-1448]
  mov rsi, [rbp-1456]
  mov qword ptr [rbp-1456], 0
  mov rdx, rax
  mov qword ptr [rbp-1488], 0
  call vuna_Vuna_x46_Ir_x46_Codec_x46_encFields
  mov qword ptr [rbp-1496], rax
  mov rdi, [rbp-1440]
  mov qword ptr [rbp-1440], 0
  mov rsi, rax
  mov qword ptr [rbp-1496], 0
  call vuna_Vunac_x46_Base_x46_Encoding_x46_encStr
  mov qword ptr [rbp-1504], rax
  mov rdi, [rbp-1424]
  mov rsi, [rbp-1432]
  mov qword ptr [rbp-1432], 0
  mov rdx, rax
  mov qword ptr [rbp-1504], 0
  call vuna_Vuna_x46_Ir_x46_Codec_x46_encIr
  mov qword ptr [rbp-1512], rax
  mov rdi, [rbp-1416]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  pop r12
  pop rbx
  jmp vuna_Vunac_x46_Base_x46_Encoding_x46_encTag
  .L133:
  cmp r12, 3
  jne .L135
  .L133x:
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov qword ptr [rbp-1520], rax
  mov rax, [rdx+16]
  mov qword ptr [rbp-1528], rax
  mov rax, [rdx+24]
  mov qword ptr [rbp-1536], rax
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+32]
  mov qword ptr [rbp-1544], rax
  mov rax, 4
  mov qword ptr [rbp-1552], rax
  mov rax, rbx
  sub rax, 1
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-1560], rax
  mov rax, [rbp-1520]
  mov qword ptr [rbp-1520], 0
  mov qword ptr [rbp-1568], rax
  mov rax, [rbp-1528]
  mov qword ptr [rbp-1528], 0
  mov qword ptr [rbp-1576], rax
  mov rax, [rbp-1536]
  mov qword ptr [rbp-1536], 0
  mov qword ptr [rbp-1584], rax
  mov rax, rbx
  sub rax, 1
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-1592], rax
  mov rax, [rbp-1544]
  mov qword ptr [rbp-1544], 0
  mov qword ptr [rbp-1600], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-1608], rax
  mov rdi, [rbp-1592]
  mov rsi, [rbp-1600]
  mov qword ptr [rbp-1600], 0
  mov rdx, rax
  mov qword ptr [rbp-1608], 0
  call vuna_Vuna_x46_Ir_x46_Codec_x46_encIrTyM
  mov qword ptr [rbp-1616], rax
  mov rdi, [rbp-1584]
  mov qword ptr [rbp-1584], 0
  mov rsi, rax
  mov qword ptr [rbp-1616], 0
  call vuna_Vunac_x46_Base_x46_Encoding_x46_encStr
  mov qword ptr [rbp-1624], rax
  mov rdi, [rbp-1576]
  mov qword ptr [rbp-1576], 0
  mov rsi, rax
  mov qword ptr [rbp-1624], 0
  call vuna_Vunac_x46_Base_x46_Encoding_x46_encStr
  mov qword ptr [rbp-1632], rax
  mov rdi, [rbp-1560]
  mov rsi, [rbp-1568]
  mov qword ptr [rbp-1568], 0
  mov rdx, rax
  mov qword ptr [rbp-1632], 0
  call vuna_Vuna_x46_Ir_x46_Codec_x46_encIr
  mov qword ptr [rbp-1640], rax
  mov rdi, [rbp-1552]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  pop r12
  pop rbx
  jmp vuna_Vunac_x46_Base_x46_Encoding_x46_encTag
  .L135:
  cmp r12, 2
  jne .L137
  .L135x:
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov qword ptr [rbp-1648], rax
  mov rax, [rdx+16]
  mov qword ptr [rbp-1656], rax
  mov rax, [rdx+24]
  mov qword ptr [rbp-1664], rax
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+32]
  mov qword ptr [rbp-1672], rax
  mov rax, 2
  mov qword ptr [rbp-1680], rax
  mov rax, [rbp-1648]
  mov qword ptr [rbp-1648], 0
  mov qword ptr [rbp-1688], rax
  mov rax, [rbp-1656]
  mov qword ptr [rbp-1656], 0
  mov qword ptr [rbp-1696], rax
  lea rax, [rip + vuna_static_vuna_gv_Vuna_x46_Ir_x46_Codec_x46_encIrTys_3]
  mov qword ptr [rbp-1704], rax
  mov rax, rbx
  sub rax, 1
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-1712], rax
  mov rax, [rbp-1704]
  mov rax, [rax+8]
  cmp rax, 1
  jne .L139
  mov rsi, [rbp-1712]
  mov rdi, [rbp-1704]
  mov qword ptr [rbp-1704], 0
  mov r11, [rdi]
  call r11
  jmp .L140
  .L139:
  sub rsp, 8
  mov rax, [rbp-1712]
  push rax
  mov rdx, rsp
  mov rsi, 1
  mov rdi, [rbp-1704]
  call rt_apply
  add rsp, 16
  .L140:
  mov qword ptr [rbp-1720], rax
  mov rax, [rbp-1664]
  mov qword ptr [rbp-1664], 0
  mov qword ptr [rbp-1728], rax
  mov rax, rbx
  sub rax, 1
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-1736], rax
  mov rax, [rbp-1672]
  mov qword ptr [rbp-1672], 0
  mov qword ptr [rbp-1744], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-1752], rax
  mov rdi, [rbp-1736]
  mov rsi, [rbp-1744]
  mov qword ptr [rbp-1744], 0
  mov rdx, rax
  mov qword ptr [rbp-1752], 0
  call vuna_Vuna_x46_Ir_x46_Codec_x46_encIrs
  mov qword ptr [rbp-1760], rax
  mov rdi, [rbp-1720]
  mov qword ptr [rbp-1720], 0
  mov rsi, [rbp-1728]
  mov qword ptr [rbp-1728], 0
  mov rdx, rax
  mov qword ptr [rbp-1760], 0
  call vuna_Vunac_x46_Base_x46_Encoding_x46_encMaybe
  mov qword ptr [rbp-1768], rax
  mov rdi, [rbp-1696]
  mov qword ptr [rbp-1696], 0
  mov rsi, rax
  mov qword ptr [rbp-1768], 0
  call vuna_Vunac_x46_Base_x46_Encoding_x46_encStr
  mov qword ptr [rbp-1776], rax
  mov rdi, [rbp-1688]
  mov qword ptr [rbp-1688], 0
  mov rsi, rax
  mov qword ptr [rbp-1776], 0
  call vuna_Vunac_x46_Base_x46_Encoding_x46_encStr
  mov qword ptr [rbp-1784], rax
  mov rdi, [rbp-1680]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  pop r12
  pop rbx
  jmp vuna_Vunac_x46_Base_x46_Encoding_x46_encTag
  .L137:
  cmp r12, 1
  jne .L141
  .L137x:
  mov rdx, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-1792], rax
  mov rax, 1
  mov qword ptr [rbp-1800], rax
  mov rdi, [rbp-1792]
  mov qword ptr [rbp-1792], 0
  mov rsi, [rbp-32]
  mov qword ptr [rbp-32], 0
  call vuna_Vunac_x46_Base_x46_Encoding_x46_encStr
  mov qword ptr [rbp-1808], rax
  mov rdi, [rbp-1800]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  pop r12
  pop rbx
  jmp vuna_Vunac_x46_Base_x46_Encoding_x46_encTag
  .L141:
  test r12, r12
  jne .L143
  .L141x:
  mov rdx, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-1816], rax
  mov rax, 0
  mov qword ptr [rbp-1824], rax
  mov rax, rbx
  sub rax, 1
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-1832], rax
  mov rax, [rbp-1816]
  mov qword ptr [rbp-1816], 0
  mov qword ptr [rbp-1840], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-1848], rax
  mov rdi, [rbp-1832]
  mov rsi, [rbp-1840]
  mov qword ptr [rbp-1840], 0
  mov rdx, rax
  mov qword ptr [rbp-1848], 0
  call vuna_Vuna_x46_Ir_x46_Codec_x46_encBinder
  mov qword ptr [rbp-1856], rax
  mov rdi, [rbp-1824]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  pop r12
  pop rbx
  jmp vuna_Vunac_x46_Base_x46_Encoding_x46_encTag
  .L143:
  call rt_trap_impossible
  .L144:
  .L142:
  .L138:
  .L136:
  .L134:
  .L132:
  .L130:
  .L128:
  .L126:
  .L124:
  .L122:
  .L120:
  .L118:
  .L116:
  .L114:
  .L112:
  .L110:
  .L108:
  .L106:
  .L104:
  .L102:
  mov rsp, rbp
  pop rbp
  pop r12
  pop rbx
  ret
.globl vuna_Vuna_x46_Ir_x46_Codec_x46_encIrs
vuna_Vuna_x46_Ir_x46_Codec_x46_encIrs:
  mov rax, 6747
  mov [rip + rt_alloc_owner], rax
  push rbp
  mov rbp, rsp
  sub rsp, 112
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  .L145:
  lea rax, [rip + .Llit_0]
  mov qword ptr [rbp-40], rax
  mov rdi, [rbp-24]
  call vuna_Vunac_x46_Base_x46_Encoding_x46_lenOf
  mov qword ptr [rbp-48], rax
  mov rdi, rax
  mov qword ptr [rbp-48], 0
  call rt_str_from_int
  mov qword ptr [rbp-56], rax
  lea rax, [rip + .Llit_1]
  mov qword ptr [rbp-64], rax
  mov rdi, [rbp-16]
  mov rsi, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  call vuna_Vuna_x46_Ir_x46_Codec_x46_encIrsGo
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
  mov qword ptr [rbp-80], 0
  mov qword ptr [rbp-88], rax
  call rt_alloc32
  mov qword ptr [rbp-96], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-96], 0
  mov qword ptr [rbp-104], rax
  call rt_alloc32
  mov qword ptr [rbp-112], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-104]
  mov qword ptr [rbp-104], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Ir_x46_Codec_x46_encIrsGo
vuna_Vuna_x46_Ir_x46_Codec_x46_encIrsGo:
  mov rax, 6748
  mov [rip + rt_alloc_owner], rax
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 112
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], 0
  mov rbx, rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  .L146:
  test rbx, rbx
  jg .L147
  .L146x:
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  jmp .L148
  .L147:
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-40], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-48], rax
  cmp qword ptr [rbp-48], 0
  jne .L149
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  jmp .L150
  .L149:
  cmp qword ptr [rbp-48], 1
  jne .L151
  .L149x:
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov qword ptr [rbp-56], rax
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-64], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-80], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-88], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-96], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-104], rax
  mov rdi, [rbp-88]
  mov rsi, [rbp-96]
  mov qword ptr [rbp-96], 0
  mov rdx, rax
  mov qword ptr [rbp-104], 0
  call vuna_Vuna_x46_Ir_x46_Codec_x46_encIrsGo
  mov qword ptr [rbp-112], rax
  mov rdi, [rbp-72]
  mov rsi, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov rdx, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Vuna_x46_Ir_x46_Codec_x46_encIr
  .L151:
  call rt_trap_impossible
  .L152:
  .L150:
  .L148:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_gv_Vuna_x46_Ir_x46_Codec_x46_encIrTys
vuna_gv_Vuna_x46_Ir_x46_Codec_x46_encIrTys:
  mov rdi, rsi
  mov rsi, rdx
  mov rdx, rcx
  jmp vuna_Vuna_x46_Ir_x46_Codec_x46_encIrTys
.globl vuna_Vuna_x46_Ir_x46_Codec_x46_encTyDecl
vuna_Vuna_x46_Ir_x46_Codec_x46_encTyDecl:
  mov rax, 6749
  mov [rip + rt_alloc_owner], rax
  push rbx
  push r12
  push rbp
  mov rbp, rsp
  sub rsp, 432
  mov qword ptr [rbp-8], 0
  mov rbx, rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  .L153:
  test rbx, rbx
  jg .L154
  .L153x:
  mov rax, [rbp-32]
  jmp .L155
  .L154:
  mov rax, [rbp-24]
  mov qword ptr [rbp-40], rax
  mov rdx, rax
  mov rax, [rdx]
  mov r12, rax
  test r12, r12
  jne .L156
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov qword ptr [rbp-56], rax
  mov rax, [rdx+16]
  mov qword ptr [rbp-64], rax
  mov rax, [rdx+24]
  mov qword ptr [rbp-72], rax
  mov rax, 0
  mov qword ptr [rbp-80], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-88], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-96], rax
  lea rax, [rip + vuna_static_vuna_gv_Vunac_x46_Base_x46_Encoding_x46_encPair_4]
  mov qword ptr [rbp-104], rax
  lea rax, [rip + vuna_static_vuna_gv_Vunac_x46_Base_x46_Encoding_x46_encStr_2]
  mov qword ptr [rbp-112], rax
  lea rax, [rip + vuna_static_vuna_gv_Vuna_x46_Ir_x46_Codec_x46_encIrTys_3]
  mov qword ptr [rbp-120], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-128], rax
  mov rax, [rbp-120]
  mov rax, [rax+8]
  cmp rax, 1
  jne .L158
  mov rsi, [rbp-128]
  mov rdi, [rbp-120]
  mov r11, [rdi]
  call r11
  jmp .L159
  .L158:
  sub rsp, 8
  mov rax, [rbp-128]
  push rax
  mov rdx, rsp
  mov rsi, 1
  mov rdi, [rbp-120]
  call rt_apply
  add rsp, 16
  .L159:
  mov qword ptr [rbp-136], rax
  mov rax, [rbp-104]
  mov rax, [rax+8]
  cmp rax, 2
  jne .L160
  mov rsi, [rbp-112]
  mov rdx, [rbp-136]
  mov rdi, [rbp-104]
  mov r11, [rdi]
  call r11
  jmp .L161
  .L160:
  mov rax, [rbp-136]
  push rax
  mov rax, [rbp-112]
  push rax
  mov rdx, rsp
  mov rsi, 2
  mov rdi, [rbp-104]
  call rt_apply
  add rsp, 16
  .L161:
  mov qword ptr [rbp-144], rax
  mov rax, [rbp-72]
  mov qword ptr [rbp-152], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-160], rax
  mov rdi, [rbp-144]
  mov rsi, [rbp-152]
  mov rdx, rax
  call vuna_Vunac_x46_Base_x46_Encoding_x46_encList
  mov qword ptr [rbp-168], rax
  mov rdi, [rbp-96]
  mov rsi, rax
  call vuna_Vunac_x46_Base_x46_Encoding_x46_encInt
  mov qword ptr [rbp-176], rax
  mov rdi, [rbp-88]
  mov rsi, rax
  call vuna_Vunac_x46_Base_x46_Encoding_x46_encStr
  mov qword ptr [rbp-184], rax
  mov rdi, [rbp-80]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  pop r12
  pop rbx
  jmp vuna_Vunac_x46_Base_x46_Encoding_x46_encTag
  .L156:
  cmp r12, 1
  jne .L162
  .L156x:
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov qword ptr [rbp-192], rax
  mov rax, [rdx+16]
  mov qword ptr [rbp-200], rax
  mov rax, [rdx+24]
  mov qword ptr [rbp-208], rax
  mov rax, [rdx+32]
  mov qword ptr [rbp-216], rax
  mov rax, 1
  mov qword ptr [rbp-224], rax
  mov rax, [rbp-192]
  mov qword ptr [rbp-232], rax
  mov rax, [rbp-200]
  mov qword ptr [rbp-240], rax
  lea rax, [rip + vuna_static_vuna_gv_Vunac_x46_Base_x46_Encoding_x46_encPair_4]
  mov qword ptr [rbp-248], rax
  lea rax, [rip + vuna_static_vuna_gv_Vunac_x46_Base_x46_Encoding_x46_encInt_2]
  mov qword ptr [rbp-256], rax
  lea rax, [rip + vuna_static_vuna_gv_Vunac_x46_Base_x46_Encoding_x46_encStr_2]
  mov qword ptr [rbp-264], rax
  mov rax, [rbp-248]
  mov rax, [rax+8]
  cmp rax, 2
  jne .L164
  mov rsi, [rbp-256]
  mov rdx, [rbp-264]
  mov rdi, [rbp-248]
  mov r11, [rdi]
  call r11
  jmp .L165
  .L164:
  mov rax, [rbp-264]
  push rax
  mov rax, [rbp-256]
  push rax
  mov rdx, rsp
  mov rsi, 2
  mov rdi, [rbp-248]
  call rt_apply
  add rsp, 16
  .L165:
  mov qword ptr [rbp-272], rax
  mov rax, [rbp-208]
  mov qword ptr [rbp-280], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-288], rax
  mov rax, [rbp-216]
  mov qword ptr [rbp-296], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-304], rax
  mov rdi, [rbp-288]
  mov rsi, [rbp-296]
  mov rdx, rax
  call vuna_Vuna_x46_Ir_x46_Codec_x46_encIrTys
  mov qword ptr [rbp-312], rax
  mov rdi, [rbp-272]
  mov rsi, [rbp-280]
  mov rdx, rax
  call vuna_Vunac_x46_Base_x46_Encoding_x46_encList
  mov qword ptr [rbp-320], rax
  mov rdi, [rbp-240]
  mov rsi, rax
  call vuna_Vunac_x46_Base_x46_Encoding_x46_encInt
  mov qword ptr [rbp-328], rax
  mov rdi, [rbp-232]
  mov rsi, rax
  call vuna_Vunac_x46_Base_x46_Encoding_x46_encStr
  mov qword ptr [rbp-336], rax
  mov rdi, [rbp-224]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  pop r12
  pop rbx
  jmp vuna_Vunac_x46_Base_x46_Encoding_x46_encTag
  .L162:
  cmp r12, 2
  jne .L166
  .L162x:
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov qword ptr [rbp-344], rax
  mov rax, [rdx+16]
  mov qword ptr [rbp-352], rax
  mov rax, [rdx+24]
  mov qword ptr [rbp-360], rax
  mov rax, 2
  mov qword ptr [rbp-368], rax
  mov rax, [rbp-344]
  mov qword ptr [rbp-376], rax
  mov rax, [rbp-352]
  mov qword ptr [rbp-384], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-392], rax
  mov rax, [rbp-360]
  mov qword ptr [rbp-400], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-408], rax
  mov rdi, [rbp-392]
  mov rsi, [rbp-400]
  mov rdx, rax
  call vuna_Vuna_x46_Ir_x46_Codec_x46_encIrTy
  mov qword ptr [rbp-416], rax
  mov rdi, [rbp-384]
  mov rsi, rax
  call vuna_Vunac_x46_Base_x46_Encoding_x46_encInt
  mov qword ptr [rbp-424], rax
  mov rdi, [rbp-376]
  mov rsi, rax
  call vuna_Vunac_x46_Base_x46_Encoding_x46_encStr
  mov qword ptr [rbp-432], rax
  mov rdi, [rbp-368]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  pop r12
  pop rbx
  jmp vuna_Vunac_x46_Base_x46_Encoding_x46_encTag
  .L166:
  call rt_trap_impossible
  .L167:
  .L163:
  .L157:
  .L155:
  mov rsp, rbp
  pop rbp
  pop r12
  pop rbx
  ret
.globl vuna_Vuna_x46_Ir_x46_Codec_x46_encDef
vuna_Vuna_x46_Ir_x46_Codec_x46_encDef:
  mov rax, 6750
  mov [rip + rt_alloc_owner], rax
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 256
  mov qword ptr [rbp-8], 0
  mov rbx, rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  .L168:
  test rbx, rbx
  jg .L169
  .L168x:
  mov rax, [rbp-32]
  jmp .L170
  .L169:
  mov rax, [rbp-24]
  mov qword ptr [rbp-40], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-48], rax
  cmp qword ptr [rbp-48], 0
  jne .L171
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov qword ptr [rbp-56], rax
  mov rax, [rdx+16]
  mov qword ptr [rbp-64], rax
  mov rax, [rdx+24]
  mov qword ptr [rbp-72], rax
  mov rax, [rdx+32]
  mov qword ptr [rbp-80], rax
  mov rax, [rdx+40]
  mov qword ptr [rbp-88], rax
  mov rax, [rdx+48]
  mov qword ptr [rbp-96], rax
  mov rax, [rdx+56]
  mov qword ptr [rbp-104], rax
  mov rax, [rdx+64]
  mov qword ptr [rbp-112], rax
  mov rax, 0
  mov qword ptr [rbp-120], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-128], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-136], rax
  mov rax, [rbp-72]
  mov qword ptr [rbp-144], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-152], rax
  mov rax, [rbp-80]
  mov qword ptr [rbp-160], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-168], rax
  mov rax, [rbp-88]
  mov qword ptr [rbp-176], rax
  mov rax, [rbp-96]
  mov qword ptr [rbp-184], rax
  mov rax, [rbp-104]
  mov qword ptr [rbp-192], rax
  mov rdi, [rbp-112]
  mov rsi, [rbp-32]
  call vuna_Vuna_x46_Ir_x46_Codec_x46_encSpanM
  mov qword ptr [rbp-200], rax
  mov rdi, [rbp-192]
  mov rsi, rax
  call vuna_Vunac_x46_Base_x46_Encoding_x46_encBool
  mov qword ptr [rbp-208], rax
  mov rdi, [rbp-184]
  mov rsi, rax
  call vuna_Vunac_x46_Base_x46_Encoding_x46_encBool
  mov qword ptr [rbp-216], rax
  mov rdi, [rbp-168]
  mov rsi, [rbp-176]
  mov rdx, rax
  call vuna_Vuna_x46_Ir_x46_Codec_x46_encIr
  mov qword ptr [rbp-224], rax
  mov rdi, [rbp-152]
  mov rsi, [rbp-160]
  mov rdx, rax
  call vuna_Vuna_x46_Ir_x46_Codec_x46_encIrTyM
  mov qword ptr [rbp-232], rax
  mov rdi, [rbp-144]
  mov rsi, rax
  call vuna_Vuna_x46_Ir_x46_Codec_x46_encStrs
  mov qword ptr [rbp-240], rax
  mov rdi, [rbp-136]
  mov rsi, rax
  call vuna_Vunac_x46_Base_x46_Encoding_x46_encInt
  mov qword ptr [rbp-248], rax
  mov rdi, [rbp-128]
  mov rsi, rax
  call vuna_Vunac_x46_Base_x46_Encoding_x46_encStr
  mov qword ptr [rbp-256], rax
  mov rdi, [rbp-120]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Vunac_x46_Base_x46_Encoding_x46_encTag
  .L171:
  call rt_trap_impossible
  .L172:
  .L170:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_gv_Vuna_x46_Ir_x46_Codec_x46_encDef
vuna_gv_Vuna_x46_Ir_x46_Codec_x46_encDef:
  mov rdi, rsi
  mov rsi, rdx
  mov rdx, rcx
  jmp vuna_Vuna_x46_Ir_x46_Codec_x46_encDef
.globl vuna_Vuna_x46_Ir_x46_Codec_x46_encGroup
vuna_Vuna_x46_Ir_x46_Codec_x46_encGroup:
  mov rax, 6751
  mov [rip + rt_alloc_owner], rax
  push rbp
  mov rbp, rsp
  sub rsp, 112
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  .L173:
  mov rax, [rbp-24]
  mov qword ptr [rbp-40], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-48], rax
  mov rax, [rdx+8]
  mov qword ptr [rbp-56], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-64], rax
  lea rax, [rip + vuna_static_vuna_gv_Vuna_x46_Ir_x46_Codec_x46_encDef_3]
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-16]
  sub rax, 1
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-80], rax
  mov rax, [rbp-72]
  mov rax, [rax+8]
  cmp rax, 1
  jne .L174
  mov rsi, [rbp-80]
  mov rdi, [rbp-72]
  mov r11, [rdi]
  call r11
  jmp .L175
  .L174:
  sub rsp, 8
  mov rax, [rbp-80]
  push rax
  mov rdx, rsp
  mov rsi, 1
  mov rdi, [rbp-72]
  call rt_apply
  add rsp, 16
  .L175:
  mov qword ptr [rbp-88], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-96], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-104], rax
  mov rdi, [rbp-88]
  mov rsi, [rbp-96]
  mov rdx, rax
  call vuna_Vunac_x46_Base_x46_Encoding_x46_encList
  mov qword ptr [rbp-112], rax
  mov rdi, [rbp-64]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vunac_x46_Base_x46_Encoding_x46_encBool
.globl vuna_Vuna_x46_Ir_x46_Codec_x46_encEntry
vuna_Vuna_x46_Ir_x46_Codec_x46_encEntry:
  mov rax, 6752
  mov [rip + rt_alloc_owner], rax
  push rbp
  mov rbp, rsp
  sub rsp, 192
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  .L176:
  mov rax, [rbp-16]
  sub rax, 1
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-40], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-48], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-56], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-64], rax
  mov rdx, rax
  mov rax, [rdx+8]
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-80], rax
  mov rdx, rax
  mov rax, [rdx+16]
  mov qword ptr [rbp-88], rax
  lea rax, [rip + vuna_static_vuna_gv_Vunac_x46_Base_x46_Encoding_x46_encStr_2]
  mov qword ptr [rbp-96], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-104], rax
  mov rdx, rax
  mov rax, [rdx+24]
  mov qword ptr [rbp-112], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-120], rax
  mov rdx, rax
  mov rax, [rdx+32]
  mov qword ptr [rbp-128], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-136], rax
  mov rdx, rax
  mov rax, [rdx+40]
  mov qword ptr [rbp-144], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-152], rax
  mov rdi, [rbp-144]
  mov rsi, rax
  call vuna_Vuna_x46_Ir_x46_Codec_x46_encStrs
  mov qword ptr [rbp-160], rax
  mov rdi, [rbp-128]
  mov rsi, rax
  call vuna_Vuna_x46_Ir_x46_Codec_x46_encStrs
  mov qword ptr [rbp-168], rax
  mov rdi, [rbp-96]
  mov rsi, [rbp-112]
  mov rdx, rax
  call vuna_Vunac_x46_Base_x46_Encoding_x46_encMaybe
  mov qword ptr [rbp-176], rax
  mov rdi, [rbp-88]
  mov rsi, rax
  call vuna_Vunac_x46_Base_x46_Encoding_x46_encBool
  mov qword ptr [rbp-184], rax
  mov rdi, [rbp-72]
  mov rsi, rax
  call vuna_Vunac_x46_Base_x46_Encoding_x46_encStr
  mov qword ptr [rbp-192], rax
  mov rdi, [rbp-40]
  mov rsi, [rbp-56]
  mov rdx, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Ir_x46_Codec_x46_encIr
.globl vuna_Vuna_x46_Ir_x46_Codec_x46_encListFam
vuna_Vuna_x46_Ir_x46_Codec_x46_encListFam:
  mov rax, 6753
  mov [rip + rt_alloc_owner], rax
  push rbp
  mov rbp, rsp
  sub rsp, 96
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L177:
  mov rax, [rbp-16]
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  mov rax, [rdx+8]
  mov qword ptr [rbp-48], rax
  mov rax, [rdx+16]
  mov qword ptr [rbp-56], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-64], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-72], rax
  mov rdi, [rbp-56]
  mov rsi, [rbp-24]
  call vuna_Vunac_x46_Base_x46_Encoding_x46_encStr
  mov qword ptr [rbp-80], rax
  mov rdi, [rbp-72]
  mov rsi, rax
  call vuna_Vunac_x46_Base_x46_Encoding_x46_encStr
  mov qword ptr [rbp-88], rax
  mov rdi, [rbp-64]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vunac_x46_Base_x46_Encoding_x46_encStr
.globl vuna_Vuna_x46_Ir_x46_Codec_x46_encNamedInt
vuna_Vuna_x46_Ir_x46_Codec_x46_encNamedInt:
  mov rax, 6754
  mov [rip + rt_alloc_owner], rax
  push rbp
  mov rbp, rsp
  sub rsp, 160
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L178:
  mov rax, [rbp-16]
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  mov rax, [rdx+8]
  mov qword ptr [rbp-48], rax
  mov rax, [rdx+16]
  mov qword ptr [rbp-56], rax
  lea rax, [rip + vuna_static_vuna_gv_Vunac_x46_Base_x46_Encoding_x46_encStr_2]
  mov qword ptr [rbp-64], rax
  lea rax, [rip + vuna_static_vuna_gv_Vunac_x46_Base_x46_Encoding_x46_encPair_4]
  mov qword ptr [rbp-72], rax
  lea rax, [rip + vuna_static_vuna_gv_Vunac_x46_Base_x46_Encoding_x46_encStr_2]
  mov qword ptr [rbp-80], rax
  lea rax, [rip + vuna_static_vuna_gv_Vunac_x46_Base_x46_Encoding_x46_encInt_2]
  mov qword ptr [rbp-88], rax
  mov rax, [rbp-72]
  mov rax, [rax+8]
  cmp rax, 2
  jne .L179
  mov rsi, [rbp-80]
  mov rdx, [rbp-88]
  mov rdi, [rbp-72]
  mov r11, [rdi]
  call r11
  jmp .L180
  .L179:
  mov rax, [rbp-88]
  push rax
  mov rax, [rbp-80]
  push rax
  mov rdx, rsp
  mov rsi, 2
  mov rdi, [rbp-72]
  call rt_apply
  add rsp, 16
  .L180:
  mov qword ptr [rbp-96], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-104], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-112], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-120], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-128], rax
  mov rax, [rbp-112]
  mov rdx, [rbp-128]
  mov qword ptr [rdx], rax
  mov rax, [rbp-120]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-136], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-144], rax
  mov rax, [rbp-104]
  mov rdx, [rbp-144]
  mov qword ptr [rdx], rax
  mov rax, [rbp-136]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-152], rdx
  mov rax, [rbp-24]
  mov qword ptr [rbp-160], rax
  mov rdi, [rbp-64]
  mov rsi, [rbp-96]
  mov rdx, [rbp-152]
  mov rcx, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vunac_x46_Base_x46_Encoding_x46_encPair
.globl vuna_gv_Vuna_x46_Ir_x46_Codec_x46_encBools
vuna_gv_Vuna_x46_Ir_x46_Codec_x46_encBools:
  mov rdi, rsi
  mov rsi, rdx
  jmp vuna_Vuna_x46_Ir_x46_Codec_x46_encBools
.globl vuna_Vuna_x46_Ir_x46_Codec_x46_encCtorShape
vuna_Vuna_x46_Ir_x46_Codec_x46_encCtorShape:
  mov rax, 6755
  mov [rip + rt_alloc_owner], rax
  push rbp
  mov rbp, rsp
  sub rsp, 160
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L181:
  mov rax, [rbp-16]
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  mov rax, [rdx+8]
  mov qword ptr [rbp-48], rax
  mov rax, [rdx+16]
  mov qword ptr [rbp-56], rax
  lea rax, [rip + vuna_static_vuna_gv_Vunac_x46_Base_x46_Encoding_x46_encStr_2]
  mov qword ptr [rbp-64], rax
  lea rax, [rip + vuna_static_vuna_gv_Vunac_x46_Base_x46_Encoding_x46_encPair_4]
  mov qword ptr [rbp-72], rax
  lea rax, [rip + vuna_static_vuna_gv_Vunac_x46_Base_x46_Encoding_x46_encStr_2]
  mov qword ptr [rbp-80], rax
  lea rax, [rip + vuna_static_vuna_gv_Vuna_x46_Ir_x46_Codec_x46_encBools_2]
  mov qword ptr [rbp-88], rax
  mov rax, [rbp-72]
  mov rax, [rax+8]
  cmp rax, 2
  jne .L182
  mov rsi, [rbp-80]
  mov rdx, [rbp-88]
  mov rdi, [rbp-72]
  mov r11, [rdi]
  call r11
  jmp .L183
  .L182:
  mov rax, [rbp-88]
  push rax
  mov rax, [rbp-80]
  push rax
  mov rdx, rsp
  mov rsi, 2
  mov rdi, [rbp-72]
  call rt_apply
  add rsp, 16
  .L183:
  mov qword ptr [rbp-96], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-104], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-112], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-120], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-128], rax
  mov rax, [rbp-112]
  mov rdx, [rbp-128]
  mov qword ptr [rdx], rax
  mov rax, [rbp-120]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-136], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-144], rax
  mov rax, [rbp-104]
  mov rdx, [rbp-144]
  mov qword ptr [rdx], rax
  mov rax, [rbp-136]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-152], rdx
  mov rax, [rbp-24]
  mov qword ptr [rbp-160], rax
  mov rdi, [rbp-64]
  mov rsi, [rbp-96]
  mov rdx, [rbp-152]
  mov rcx, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vunac_x46_Base_x46_Encoding_x46_encPair
.globl vuna_gv_Vuna_x46_Ir_x46_Codec_x46_encListFam
vuna_gv_Vuna_x46_Ir_x46_Codec_x46_encListFam:
  mov rdi, rsi
  mov rsi, rdx
  jmp vuna_Vuna_x46_Ir_x46_Codec_x46_encListFam
.globl vuna_gv_Vuna_x46_Ir_x46_Codec_x46_encNamedInt
vuna_gv_Vuna_x46_Ir_x46_Codec_x46_encNamedInt:
  mov rdi, rsi
  mov rsi, rdx
  jmp vuna_Vuna_x46_Ir_x46_Codec_x46_encNamedInt
.globl vuna_gv_Vuna_x46_Ir_x46_Codec_x46_encCtorShape
vuna_gv_Vuna_x46_Ir_x46_Codec_x46_encCtorShape:
  mov rdi, rsi
  mov rsi, rdx
  jmp vuna_Vuna_x46_Ir_x46_Codec_x46_encCtorShape
.globl vuna_Vuna_x46_Ir_x46_Codec_x46_encShared
vuna_Vuna_x46_Ir_x46_Codec_x46_encShared:
  mov rax, 6756
  mov [rip + rt_alloc_owner], rax
  push rbp
  mov rbp, rsp
  sub rsp, 368
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L184:
  lea rax, [rip + vuna_static_vuna_gv_Vunac_x46_Base_x46_Encoding_x46_encPair_4]
  mov qword ptr [rbp-32], rax
  lea rax, [rip + vuna_static_vuna_gv_Vunac_x46_Base_x46_Encoding_x46_encStr_2]
  mov qword ptr [rbp-40], rax
  lea rax, [rip + vuna_static_vuna_gv_Vunac_x46_Base_x46_Encoding_x46_encList_3]
  mov qword ptr [rbp-48], rax
  lea rax, [rip + vuna_static_vuna_gv_Vunac_x46_Base_x46_Encoding_x46_encPair_4]
  mov qword ptr [rbp-56], rax
  lea rax, [rip + vuna_static_vuna_gv_Vunac_x46_Base_x46_Encoding_x46_encInt_2]
  mov qword ptr [rbp-64], rax
  lea rax, [rip + vuna_static_vuna_gv_Vunac_x46_Base_x46_Encoding_x46_encStr_2]
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-56]
  mov rax, [rax+8]
  cmp rax, 2
  jne .L185
  mov rsi, [rbp-64]
  mov rdx, [rbp-72]
  mov rdi, [rbp-56]
  mov r11, [rdi]
  call r11
  jmp .L186
  .L185:
  mov rax, [rbp-72]
  push rax
  mov rax, [rbp-64]
  push rax
  mov rdx, rsp
  mov rsi, 2
  mov rdi, [rbp-56]
  call rt_apply
  add rsp, 16
  .L186:
  mov qword ptr [rbp-80], rax
  mov rax, [rbp-48]
  mov rax, [rax+8]
  cmp rax, 1
  jne .L187
  mov rsi, [rbp-80]
  mov rdi, [rbp-48]
  mov r11, [rdi]
  call r11
  jmp .L188
  .L187:
  sub rsp, 8
  mov rax, [rbp-80]
  push rax
  mov rdx, rsp
  mov rsi, 1
  mov rdi, [rbp-48]
  call rt_apply
  add rsp, 16
  .L188:
  mov qword ptr [rbp-88], rax
  mov rax, [rbp-32]
  mov rax, [rax+8]
  cmp rax, 2
  jne .L189
  mov rsi, [rbp-40]
  mov rdx, [rbp-88]
  mov rdi, [rbp-32]
  mov r11, [rdi]
  call r11
  jmp .L190
  .L189:
  mov rax, [rbp-88]
  push rax
  mov rax, [rbp-40]
  push rax
  mov rdx, rsp
  mov rsi, 2
  mov rdi, [rbp-32]
  call rt_apply
  add rsp, 16
  .L190:
  mov qword ptr [rbp-96], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-104], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-112], rax
  lea rax, [rip + vuna_static_vuna_gv_Vuna_x46_Ir_x46_Codec_x46_encListFam_2]
  mov qword ptr [rbp-120], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-128], rax
  mov rdx, rax
  mov rax, [rdx+8]
  mov qword ptr [rbp-136], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-144], rax
  mov rdx, rax
  mov rax, [rdx+16]
  mov qword ptr [rbp-152], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-160], rax
  mov rdx, rax
  mov rax, [rdx+24]
  mov qword ptr [rbp-168], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-176], rax
  mov rdx, rax
  mov rax, [rdx+32]
  mov qword ptr [rbp-184], rax
  lea rax, [rip + vuna_static_vuna_gv_Vuna_x46_Ir_x46_Codec_x46_encNamedInt_2]
  mov qword ptr [rbp-192], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-200], rax
  mov rdx, rax
  mov rax, [rdx+40]
  mov qword ptr [rbp-208], rax
  lea rax, [rip + vuna_static_vuna_gv_Vuna_x46_Ir_x46_Codec_x46_encCtorShape_2]
  mov qword ptr [rbp-216], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-224], rax
  mov rdx, rax
  mov rax, [rdx+48]
  mov qword ptr [rbp-232], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-240], rax
  mov rdx, rax
  mov rax, [rdx+56]
  mov qword ptr [rbp-248], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-256], rax
  mov rdx, rax
  mov rax, [rdx+64]
  mov qword ptr [rbp-264], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-272], rax
  mov rdx, rax
  mov rax, [rdx+72]
  mov qword ptr [rbp-280], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-288], rax
  mov rdi, [rbp-280]
  mov rsi, rax
  call vuna_Vunac_x46_Base_x46_Encoding_x46_encBool
  mov qword ptr [rbp-296], rax
  mov rdi, [rbp-264]
  mov rsi, rax
  call vuna_Vunac_x46_Base_x46_Encoding_x46_encBool
  mov qword ptr [rbp-304], rax
  mov rdi, [rbp-248]
  mov rsi, rax
  call vuna_Vunac_x46_Base_x46_Encoding_x46_encBool
  mov qword ptr [rbp-312], rax
  mov rdi, [rbp-216]
  mov rsi, [rbp-232]
  mov rdx, rax
  call vuna_Vunac_x46_Base_x46_Encoding_x46_encList
  mov qword ptr [rbp-320], rax
  mov rdi, [rbp-192]
  mov rsi, [rbp-208]
  mov rdx, rax
  call vuna_Vunac_x46_Base_x46_Encoding_x46_encList
  mov qword ptr [rbp-328], rax
  mov rdi, [rbp-184]
  mov rsi, rax
  call vuna_Vunac_x46_Base_x46_Encoding_x46_encBool
  mov qword ptr [rbp-336], rax
  mov rdi, [rbp-168]
  mov rsi, rax
  call vuna_Vunac_x46_Base_x46_Encoding_x46_encBool
  mov qword ptr [rbp-344], rax
  mov rdi, [rbp-152]
  mov rsi, rax
  call vuna_Vunac_x46_Base_x46_Encoding_x46_encBool
  mov qword ptr [rbp-352], rax
  mov rdi, [rbp-120]
  mov rsi, [rbp-136]
  mov rdx, rax
  call vuna_Vunac_x46_Base_x46_Encoding_x46_encMaybe
  mov qword ptr [rbp-360], rax
  mov rdi, [rbp-96]
  mov rsi, [rbp-112]
  mov rdx, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vunac_x46_Base_x46_Encoding_x46_encList
.globl vuna_gv_Vuna_x46_Ir_x46_Codec_x46_encTyDecl
vuna_gv_Vuna_x46_Ir_x46_Codec_x46_encTyDecl:
  mov rdi, rsi
  mov rsi, rdx
  mov rdx, rcx
  jmp vuna_Vuna_x46_Ir_x46_Codec_x46_encTyDecl
.globl vuna_gv_Vuna_x46_Ir_x46_Codec_x46_encGroup
vuna_gv_Vuna_x46_Ir_x46_Codec_x46_encGroup:
  mov rdi, rsi
  mov rsi, rdx
  mov rdx, rcx
  jmp vuna_Vuna_x46_Ir_x46_Codec_x46_encGroup
.globl vuna_gv_Vuna_x46_Ir_x46_Codec_x46_encEntry
vuna_gv_Vuna_x46_Ir_x46_Codec_x46_encEntry:
  mov rdi, rsi
  mov rsi, rdx
  mov rdx, rcx
  jmp vuna_Vuna_x46_Ir_x46_Codec_x46_encEntry
.globl vuna_Vuna_x46_Ir_x46_Codec_x46_encUnit
vuna_Vuna_x46_Ir_x46_Codec_x46_encUnit:
  mov rax, 6757
  mov [rip + rt_alloc_owner], rax
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 224
  mov qword ptr [rbp-8], 0
  mov rbx, rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  .L191:
  test rbx, rbx
  jg .L192
  .L191x:
  mov rax, [rbp-32]
  jmp .L193
  .L192:
  lea rax, [rip + vuna_static_vuna_gv_Vuna_x46_Ir_x46_Codec_x46_encTyDecl_3]
  mov qword ptr [rbp-40], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-48], rax
  mov rax, [rbp-40]
  mov rax, [rax+8]
  cmp rax, 1
  jne .L194
  mov rsi, [rbp-48]
  mov rdi, [rbp-40]
  mov r11, [rdi]
  call r11
  jmp .L195
  .L194:
  sub rsp, 8
  mov rax, [rbp-48]
  push rax
  mov rdx, rsp
  mov rsi, 1
  mov rdi, [rbp-40]
  call rt_apply
  add rsp, 16
  .L195:
  mov qword ptr [rbp-56], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-64], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-72], rax
  lea rax, [rip + vuna_static_vuna_gv_Vuna_x46_Ir_x46_Codec_x46_encGroup_3]
  mov qword ptr [rbp-80], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-88], rax
  mov rax, [rbp-80]
  mov rax, [rax+8]
  cmp rax, 1
  jne .L196
  mov rsi, [rbp-88]
  mov rdi, [rbp-80]
  mov r11, [rdi]
  call r11
  jmp .L197
  .L196:
  sub rsp, 8
  mov rax, [rbp-88]
  push rax
  mov rdx, rsp
  mov rsi, 1
  mov rdi, [rbp-80]
  call rt_apply
  add rsp, 16
  .L197:
  mov qword ptr [rbp-96], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-104], rax
  mov rdx, rax
  mov rax, [rdx+8]
  mov qword ptr [rbp-112], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-120], rax
  mov rdx, rax
  mov rax, [rdx+16]
  mov qword ptr [rbp-128], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-136], rax
  mov rdx, rax
  mov rax, [rdx+24]
  mov qword ptr [rbp-144], rax
  lea rax, [rip + vuna_static_vuna_gv_Vuna_x46_Ir_x46_Codec_x46_encEntry_3]
  mov qword ptr [rbp-152], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-160], rax
  mov rax, [rbp-152]
  mov rax, [rax+8]
  cmp rax, 1
  jne .L198
  mov rsi, [rbp-160]
  mov rdi, [rbp-152]
  mov r11, [rdi]
  call r11
  jmp .L199
  .L198:
  sub rsp, 8
  mov rax, [rbp-160]
  push rax
  mov rdx, rsp
  mov rsi, 1
  mov rdi, [rbp-152]
  call rt_apply
  add rsp, 16
  .L199:
  mov qword ptr [rbp-168], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-176], rax
  mov rdx, rax
  mov rax, [rdx+32]
  mov qword ptr [rbp-184], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-192], rax
  mov rdi, [rbp-168]
  mov rsi, [rbp-184]
  mov rdx, rax
  call vuna_Vunac_x46_Base_x46_Encoding_x46_encMaybe
  mov qword ptr [rbp-200], rax
  mov rdi, [rbp-144]
  mov rsi, rax
  call vuna_Vuna_x46_Ir_x46_Codec_x46_encStrs
  mov qword ptr [rbp-208], rax
  mov rdi, [rbp-128]
  mov rsi, rax
  call vuna_Vunac_x46_Base_x46_Encoding_x46_encBool
  mov qword ptr [rbp-216], rax
  mov rdi, [rbp-96]
  mov rsi, [rbp-112]
  mov rdx, rax
  call vuna_Vunac_x46_Base_x46_Encoding_x46_encList
  mov qword ptr [rbp-224], rax
  mov rdi, [rbp-56]
  mov rsi, [rbp-72]
  mov rdx, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Vunac_x46_Base_x46_Encoding_x46_encList
  .L193:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Vuna_x46_Ir_x46_Codec_x46_irEncoderFuel
vuna_Vuna_x46_Ir_x46_Codec_x46_irEncoderFuel:
  mov rax, 6758
  mov [rip + rt_alloc_owner], rax
  mov rax, 16777216
  ret
.globl vuna_Vuna_x46_Ir_x46_Codec_x46_encodeProgram_lam201
vuna_Vuna_x46_Ir_x46_Codec_x46_encodeProgram_lam201:
  push rbp
  mov rbp, rsp
  sub rsp, 64
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rsi
  mov qword ptr [rbp-24], rdx
  mov rdi, rsi
  call vuna_Vuna_x46_Ir_x46_Model_x46_irProgSharedOf
  mov qword ptr [rbp-32], rax
  mov rax, [rip + rt_caf_Vuna_x46_Ir_x46_Codec_x46_irEncoderFuel]
  mov qword ptr [rbp-40], rax
  mov rdi, [rbp-16]
  call vuna_Vuna_x46_Ir_x46_Model_x46_irProgUnitOf
  mov qword ptr [rbp-48], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-56], rax
  mov rdi, [rbp-40]
  mov rsi, [rbp-48]
  mov rdx, rax
  call vuna_Vuna_x46_Ir_x46_Codec_x46_encUnit
  mov qword ptr [rbp-64], rax
  mov rdi, [rbp-32]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Ir_x46_Codec_x46_encShared
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Ir_x46_Codec_x46_encodeProgram
vuna_Vuna_x46_Ir_x46_Codec_x46_encodeProgram:
  mov rax, 6759
  mov [rip + rt_alloc_owner], rax
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .p2align 4
  .L200:
  lea rax, [rip + vuna_static_vuna_Vuna_x46_Ir_x46_Codec_x46_encodeProgram_lam201_2]
  mov qword ptr [rbp-24], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-32], rax
  mov rdi, [rbp-24]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vunac_x46_Base_x46_Encoding_x46_encTop
.globl vuna_gv_Vuna_x46_Ir_x46_Codec_x46_encodeProgram
vuna_gv_Vuna_x46_Ir_x46_Codec_x46_encodeProgram:
  mov rdi, rsi
  jmp vuna_Vuna_x46_Ir_x46_Codec_x46_encodeProgram
.section .note.GNU-stack,"",@progbits
