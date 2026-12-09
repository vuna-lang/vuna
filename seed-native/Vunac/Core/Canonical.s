.intel_syntax noprefix
.section .rodata
.Llit_0:
  .quad 0
  .ascii ""
.Llit_1:
  .quad 1
  .ascii "#"
.Llit_2:
  .quad 1
  .ascii ";"
.Llit_3:
  .quad 1
  .ascii "s"
.Llit_4:
  .quad 1
  .ascii ":"
.Llit_5:
  .quad 1
  .ascii "["
.Llit_6:
  .quad 1
  .ascii "i"
.Llit_7:
  .quad 2
  .ascii "b1"
.Llit_8:
  .quad 2
  .ascii "b0"
.section .text
.globl vuna_Vunac_x46_Core_x46_Canonical_x46_noSpan
vuna_Vunac_x46_Core_x46_Canonical_x46_noSpan:
  mov rax, 601
  mov [rip + rt_alloc_owner], rax
  push rbp
  mov rbp, rsp
  sub rsp, 80
  mov qword ptr [rbp-8], 0
  lea rax, [rip + .Llit_0]
  mov qword ptr [rbp-16], rax
  mov rax, 0
  mov qword ptr [rbp-24], rax
  mov rax, 0
  mov qword ptr [rbp-32], rax
  mov rax, 0
  mov qword ptr [rbp-40], rax
  mov rax, 0
  mov qword ptr [rbp-48], rax
  mov rax, 0
  mov qword ptr [rbp-56], rax
  mov rax, 0
  mov qword ptr [rbp-64], rax
  mov rdi, 56
  call rt_alloc_fast
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-16]
  mov rdx, [rbp-72]
  mov qword ptr [rdx], rax
  mov rax, [rbp-24]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-32]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-40]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-48]
  mov qword ptr [rdx+32], rax
  mov rax, [rbp-56]
  mov qword ptr [rdx+40], rax
  mov rax, [rbp-64]
  mov qword ptr [rdx+48], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Core_x46_Canonical_x46_encRig
vuna_Vunac_x46_Core_x46_Canonical_x46_encRig:
  mov rax, 602
  mov [rip + rt_alloc_owner], rax
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 336
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L0:
  mov rdx, [rbp-16]
  mov rbx, [rdx]
  cmp rbx, 3
  jne .L1
  lea rax, [rip + .Llit_1]
  mov qword ptr [rbp-48], rax
  mov rdi, 2
  call rt_str_from_int
  mov qword ptr [rbp-56], rax
  lea rax, [rip + .Llit_2]
  mov qword ptr [rbp-64], rax
  mov rax, [rbp-24]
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
  mov rax, [rbp-48]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-104]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  jmp .L2
  .L1:
  cmp rbx, 2
  jne .L3
  .L1x:
  lea rax, [rip + .Llit_1]
  mov qword ptr [rbp-120], rax
  mov rdi, 3
  call rt_str_from_int
  mov qword ptr [rbp-128], rax
  lea rax, [rip + .Llit_2]
  mov qword ptr [rbp-136], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-144], rax
  call rt_alloc32
  mov qword ptr [rbp-152], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-136]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-144]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-160], rdx
  call rt_alloc32
  mov qword ptr [rbp-168], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-128]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-160]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-176], rdx
  call rt_alloc32
  mov qword ptr [rbp-184], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-120]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-176]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  jmp .L4
  .L3:
  cmp rbx, 1
  jne .L5
  .L3x:
  lea rax, [rip + .Llit_1]
  mov qword ptr [rbp-192], rax
  mov rdi, 1
  call rt_str_from_int
  mov qword ptr [rbp-200], rax
  lea rax, [rip + .Llit_2]
  mov qword ptr [rbp-208], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-216], rax
  call rt_alloc32
  mov qword ptr [rbp-224], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-208]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-216]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-232], rdx
  call rt_alloc32
  mov qword ptr [rbp-240], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-200]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-232]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-248], rdx
  call rt_alloc32
  mov qword ptr [rbp-256], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-192]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-248]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  jmp .L6
  .L5:
  test rbx, rbx
  jne .L7
  .L5x:
  lea rax, [rip + .Llit_1]
  mov qword ptr [rbp-264], rax
  mov rdi, 0
  call rt_str_from_int
  mov qword ptr [rbp-272], rax
  lea rax, [rip + .Llit_2]
  mov qword ptr [rbp-280], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-288], rax
  call rt_alloc32
  mov qword ptr [rbp-296], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-280]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-288]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-304], rdx
  call rt_alloc32
  mov qword ptr [rbp-312], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-272]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-304]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-320], rdx
  call rt_alloc32
  mov qword ptr [rbp-328], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-264]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-320]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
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
.globl vuna_Vunac_x46_Core_x46_Canonical_x46_encBinder
vuna_Vunac_x46_Core_x46_Canonical_x46_encBinder:
  mov rax, 603
  mov [rip + rt_alloc_owner], rax
  push rbp
  mov rbp, rsp
  sub rsp, 160
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L9:
  mov rax, [rbp-16]
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  mov rax, [rdx+8]
  mov qword ptr [rbp-48], rax
  lea rax, [rip + .Llit_3]
  mov qword ptr [rbp-56], rax
  mov rax, [rbp-40]
  mov rax, [rax]
  mov qword ptr [rbp-64], rax
  mov rdi, rax
  call rt_str_from_int
  mov qword ptr [rbp-72], rax
  lea rax, [rip + .Llit_4]
  mov qword ptr [rbp-80], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-88], rax
  mov rdi, [rbp-48]
  mov rsi, [rbp-24]
  call vuna_Vunac_x46_Core_x46_Canonical_x46_encRig
  mov qword ptr [rbp-96], rax
  call rt_alloc32
  mov qword ptr [rbp-104], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-88]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-96]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-112], rdx
  call rt_alloc32
  mov qword ptr [rbp-120], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-80]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-112]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-128], rdx
  call rt_alloc32
  mov qword ptr [rbp-136], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-72]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-128]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-144], rdx
  call rt_alloc32
  mov qword ptr [rbp-152], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-56]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-144]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Core_x46_Canonical_x46_encArg
vuna_Vunac_x46_Core_x46_Canonical_x46_encArg:
  mov rax, 604
  mov [rip + rt_alloc_owner], rax
  push rbp
  mov rbp, rsp
  sub rsp, 64
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L10:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-48], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-56], rax
  mov rdi, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rsi, [rbp-24]
  mov qword ptr [rbp-24], 0
  call vuna_Vunac_x46_Core_x46_Canonical_x46_encRig
  mov qword ptr [rbp-64], rax
  mov rdi, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vunac_x46_Core_x46_Canonical_x46_encTerm
.globl vuna_Vunac_x46_Core_x46_Canonical_x46_encArgs
vuna_Vunac_x46_Core_x46_Canonical_x46_encArgs:
  mov rax, 605
  mov [rip + rt_alloc_owner], rax
  push rbp
  mov rbp, rsp
  sub rsp, 112
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-112], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L11:
  lea rax, [rip + .Llit_5]
  mov qword ptr [rbp-32], rax
  mov rdi, [rbp-16]
  call vuna_Vunac_x46_Base_x46_Encoding_x46_lenOf
  mov qword ptr [rbp-40], rax
  mov rdi, rax
  mov qword ptr [rbp-40], 0
  call rt_str_from_int
  mov qword ptr [rbp-48], rax
  lea rax, [rip + .Llit_4]
  mov qword ptr [rbp-56], rax
  mov rdi, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov rsi, [rbp-24]
  mov qword ptr [rbp-24], 0
  call vuna_Vunac_x46_Core_x46_Canonical_x46_encArgsGo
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
  mov qword ptr [rbp-80], rax
  call rt_alloc32
  mov qword ptr [rbp-88], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-88], 0
  mov qword ptr [rbp-96], rax
  call rt_alloc32
  mov qword ptr [rbp-104], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-96]
  mov qword ptr [rbp-96], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Core_x46_Canonical_x46_encArgsGo
vuna_Vunac_x46_Core_x46_Canonical_x46_encArgsGo:
  mov rax, 606
  mov [rip + rt_alloc_owner], rax
  push rbp
  mov rbp, rsp
  sub rsp, 80
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-80], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L12:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 1
  jne .L13
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-48], rax
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-56], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-64], rax
  mov rdi, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov rsi, [rbp-24]
  mov qword ptr [rbp-24], 0
  call vuna_Vunac_x46_Core_x46_Canonical_x46_encArgsGo
  mov qword ptr [rbp-72], rax
  mov rdi, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vunac_x46_Core_x46_Canonical_x46_encArg
  .L13:
  cmp qword ptr [rbp-40], 0
  jne .L15
  .L13x:
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  jmp .L16
  .L15:
  call rt_trap_impossible
  .L16:
  .L14:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Core_x46_Canonical_x46_encAlt
vuna_Vunac_x46_Core_x46_Canonical_x46_encAlt:
  mov rax, 607
  mov [rip + rt_alloc_owner], rax
  push rbp
  mov rbp, rsp
  sub rsp, 288
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L17:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  mov rax, [rdx+8]
  mov qword ptr [rbp-48], rax
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-56], rax
  lea rax, [rip + .Llit_3]
  mov qword ptr [rbp-64], rax
  mov rax, [rbp-40]
  mov rax, [rax]
  mov qword ptr [rbp-72], rax
  mov rdi, rax
  call rt_str_from_int
  mov qword ptr [rbp-80], rax
  lea rax, [rip + .Llit_4]
  mov qword ptr [rbp-88], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-96], rax
  lea rax, [rip + vuna_static_vuna_gv_Vunac_x46_Core_x46_Term_x46_binderPair_1]
  mov qword ptr [rbp-104], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-112], rax
  mov rdi, [rbp-104]
  mov qword ptr [rbp-104], 0
  mov rsi, rax
  mov qword ptr [rbp-112], 0
  call vuna_Base_x46_Data_x46_List_x46_map
  mov qword ptr [rbp-120], rax
  lea rax, [rip + .Llit_5]
  mov qword ptr [rbp-128], rax
  mov rdi, [rbp-120]
  call vuna_Vunac_x46_Base_x46_Encoding_x46_lenOf
  mov qword ptr [rbp-136], rax
  mov rdi, rax
  mov qword ptr [rbp-136], 0
  call rt_str_from_int
  mov qword ptr [rbp-144], rax
  lea rax, [rip + .Llit_4]
  mov qword ptr [rbp-152], rax
  lea rax, [rip + vuna_static_vuna_gv_Vunac_x46_Core_x46_Canonical_x46_encBinder_2]
  mov qword ptr [rbp-160], rax
  mov rax, [rbp-120]
  mov qword ptr [rbp-120], 0
  mov qword ptr [rbp-168], rax
  mov rdi, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov rsi, [rbp-24]
  mov qword ptr [rbp-24], 0
  call vuna_Vunac_x46_Core_x46_Canonical_x46_encTerm
  mov qword ptr [rbp-176], rax
  mov rdi, [rbp-160]
  mov qword ptr [rbp-160], 0
  mov rsi, [rbp-168]
  mov qword ptr [rbp-168], 0
  mov rdx, rax
  mov qword ptr [rbp-176], 0
  call vuna_Vunac_x46_Base_x46_Encoding_x46_encListGo
  mov qword ptr [rbp-184], rax
  call rt_alloc32
  mov qword ptr [rbp-192], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-152]
  mov qword ptr [rbp-152], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-184]
  mov qword ptr [rbp-184], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-192], 0
  mov qword ptr [rbp-200], rax
  call rt_alloc32
  mov qword ptr [rbp-208], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-144]
  mov qword ptr [rbp-144], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-200]
  mov qword ptr [rbp-200], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-208], 0
  mov qword ptr [rbp-216], rax
  call rt_alloc32
  mov qword ptr [rbp-224], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-128]
  mov qword ptr [rbp-128], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-216]
  mov qword ptr [rbp-216], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-224], 0
  mov qword ptr [rbp-232], rax
  call rt_alloc32
  mov qword ptr [rbp-240], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-96]
  mov qword ptr [rbp-96], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-232]
  mov qword ptr [rbp-232], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-240], 0
  mov qword ptr [rbp-248], rax
  call rt_alloc32
  mov qword ptr [rbp-256], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-248]
  mov qword ptr [rbp-248], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-256], 0
  mov qword ptr [rbp-264], rax
  call rt_alloc32
  mov qword ptr [rbp-272], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-264]
  mov qword ptr [rbp-264], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-272], 0
  mov qword ptr [rbp-280], rax
  call rt_alloc32
  mov qword ptr [rbp-288], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-280]
  mov qword ptr [rbp-280], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Core_x46_Canonical_x46_encAlts
vuna_Vunac_x46_Core_x46_Canonical_x46_encAlts:
  mov rax, 608
  mov [rip + rt_alloc_owner], rax
  push rbp
  mov rbp, rsp
  sub rsp, 112
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-112], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L18:
  lea rax, [rip + .Llit_5]
  mov qword ptr [rbp-32], rax
  mov rdi, [rbp-16]
  call vuna_Vunac_x46_Base_x46_Encoding_x46_lenOf
  mov qword ptr [rbp-40], rax
  mov rdi, rax
  mov qword ptr [rbp-40], 0
  call rt_str_from_int
  mov qword ptr [rbp-48], rax
  lea rax, [rip + .Llit_4]
  mov qword ptr [rbp-56], rax
  mov rdi, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov rsi, [rbp-24]
  mov qword ptr [rbp-24], 0
  call vuna_Vunac_x46_Core_x46_Canonical_x46_encAltsGo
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
  mov qword ptr [rbp-80], rax
  call rt_alloc32
  mov qword ptr [rbp-88], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-88], 0
  mov qword ptr [rbp-96], rax
  call rt_alloc32
  mov qword ptr [rbp-104], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-96]
  mov qword ptr [rbp-96], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Core_x46_Canonical_x46_encAltsGo
vuna_Vunac_x46_Core_x46_Canonical_x46_encAltsGo:
  mov rax, 609
  mov [rip + rt_alloc_owner], rax
  push rbp
  mov rbp, rsp
  sub rsp, 80
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-80], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L19:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 1
  jne .L20
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-48], rax
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-56], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-64], rax
  mov rdi, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov rsi, [rbp-24]
  mov qword ptr [rbp-24], 0
  call vuna_Vunac_x46_Core_x46_Canonical_x46_encAltsGo
  mov qword ptr [rbp-72], rax
  mov rdi, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vunac_x46_Core_x46_Canonical_x46_encAlt
  .L20:
  cmp qword ptr [rbp-40], 0
  jne .L22
  .L20x:
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  jmp .L23
  .L22:
  call rt_trap_impossible
  .L23:
  .L21:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_gv_Vunac_x46_Core_x46_Canonical_x46_encBinder
vuna_gv_Vunac_x46_Core_x46_Canonical_x46_encBinder:
  mov rdi, rsi
  mov rsi, rdx
  jmp vuna_Vunac_x46_Core_x46_Canonical_x46_encBinder
.globl vuna_Vunac_x46_Core_x46_Canonical_x46_encTerm
vuna_Vunac_x46_Core_x46_Canonical_x46_encTerm:
  mov rax, 610
  mov [rip + rt_alloc_owner], rax
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 4000
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-3752], 0
  mov qword ptr [rbp-2736], 0
  mov qword ptr [rbp-2728], 0
  mov qword ptr [rbp-2600], 0
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L24:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov rbx, rax
  cmp rbx, 18
  jne .L25
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-48], rax
  lea rax, [rip + .Llit_1]
  mov qword ptr [rbp-56], rax
  mov rdi, 18
  call rt_str_from_int
  mov qword ptr [rbp-64], rax
  lea rax, [rip + .Llit_2]
  mov qword ptr [rbp-72], rax
  lea rax, [rip + .Llit_6]
  mov qword ptr [rbp-80], rax
  mov rdi, [rbp-48]
  call rt_str_from_int
  mov qword ptr [rbp-88], rax
  lea rax, [rip + .Llit_2]
  mov qword ptr [rbp-96], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-104], rax
  call rt_alloc32
  mov qword ptr [rbp-112], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-96]
  mov qword ptr [rbp-96], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-104]
  mov qword ptr [rbp-104], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-112], 0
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
  mov qword ptr [rbp-136], rax
  call rt_alloc32
  mov qword ptr [rbp-144], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-136]
  mov qword ptr [rbp-136], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-144], 0
  mov qword ptr [rbp-152], rax
  call rt_alloc32
  mov qword ptr [rbp-160], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-152]
  mov qword ptr [rbp-152], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-160], 0
  mov qword ptr [rbp-168], rax
  call rt_alloc32
  mov qword ptr [rbp-176], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-168]
  mov qword ptr [rbp-168], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-176], 0
  mov qword ptr [rbp-184], rax
  call rt_alloc32
  mov qword ptr [rbp-192], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-184]
  mov qword ptr [rbp-184], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-192], 0
  jmp .L26
  .L25:
  cmp rbx, 17
  jne .L27
  .L25x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-200], rax
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-208], rax
  lea rax, [rip + .Llit_1]
  mov qword ptr [rbp-216], rax
  mov rdi, 17
  call rt_str_from_int
  mov qword ptr [rbp-224], rax
  lea rax, [rip + .Llit_2]
  mov qword ptr [rbp-232], rax
  lea rax, [rip + .Llit_3]
  mov qword ptr [rbp-240], rax
  mov rax, [rbp-200]
  mov rax, [rax]
  mov qword ptr [rbp-248], rax
  mov rdi, rax
  call rt_str_from_int
  mov qword ptr [rbp-256], rax
  lea rax, [rip + .Llit_4]
  mov qword ptr [rbp-264], rax
  mov rax, [rbp-200]
  mov qword ptr [rbp-200], 0
  mov qword ptr [rbp-272], rax
  mov rdi, [rbp-208]
  mov qword ptr [rbp-208], 0
  mov rsi, [rbp-24]
  mov qword ptr [rbp-24], 0
  call vuna_Vunac_x46_Core_x46_Canonical_x46_encArgs
  mov qword ptr [rbp-280], rax
  call rt_alloc32
  mov qword ptr [rbp-288], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-272]
  mov qword ptr [rbp-272], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-280]
  mov qword ptr [rbp-280], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-288], 0
  mov qword ptr [rbp-296], rax
  call rt_alloc32
  mov qword ptr [rbp-304], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-264]
  mov qword ptr [rbp-264], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-296]
  mov qword ptr [rbp-296], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-304], 0
  mov qword ptr [rbp-312], rax
  call rt_alloc32
  mov qword ptr [rbp-320], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-256]
  mov qword ptr [rbp-256], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-312]
  mov qword ptr [rbp-312], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-320], 0
  mov qword ptr [rbp-328], rax
  call rt_alloc32
  mov qword ptr [rbp-336], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-240]
  mov qword ptr [rbp-240], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-328]
  mov qword ptr [rbp-328], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-336], 0
  mov qword ptr [rbp-344], rax
  call rt_alloc32
  mov qword ptr [rbp-352], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-232]
  mov qword ptr [rbp-232], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-344]
  mov qword ptr [rbp-344], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-352], 0
  mov qword ptr [rbp-360], rax
  call rt_alloc32
  mov qword ptr [rbp-368], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-224]
  mov qword ptr [rbp-224], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-360]
  mov qword ptr [rbp-360], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-368], 0
  mov qword ptr [rbp-376], rax
  call rt_alloc32
  mov qword ptr [rbp-384], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-216]
  mov qword ptr [rbp-216], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-376]
  mov qword ptr [rbp-376], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-384], 0
  jmp .L28
  .L27:
  cmp rbx, 16
  jne .L29
  .L27x:
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-392], rax
  lea rax, [rip + .Llit_1]
  mov qword ptr [rbp-400], rax
  mov rdi, 16
  call rt_str_from_int
  mov qword ptr [rbp-408], rax
  lea rax, [rip + .Llit_2]
  mov qword ptr [rbp-416], rax
  lea rax, [rip + .Llit_3]
  mov qword ptr [rbp-424], rax
  mov rax, [rbp-392]
  mov rax, [rax]
  mov qword ptr [rbp-432], rax
  mov rdi, rax
  call rt_str_from_int
  mov qword ptr [rbp-440], rax
  lea rax, [rip + .Llit_4]
  mov qword ptr [rbp-448], rax
  mov rax, [rbp-392]
  mov qword ptr [rbp-392], 0
  mov qword ptr [rbp-456], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-464], rax
  call rt_alloc32
  mov qword ptr [rbp-472], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-456]
  mov qword ptr [rbp-456], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-464]
  mov qword ptr [rbp-464], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-472], 0
  mov qword ptr [rbp-480], rax
  call rt_alloc32
  mov qword ptr [rbp-488], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-448]
  mov qword ptr [rbp-448], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-480]
  mov qword ptr [rbp-480], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-488], 0
  mov qword ptr [rbp-496], rax
  call rt_alloc32
  mov qword ptr [rbp-504], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-440]
  mov qword ptr [rbp-440], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-496]
  mov qword ptr [rbp-496], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-504], 0
  mov qword ptr [rbp-512], rax
  call rt_alloc32
  mov qword ptr [rbp-520], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-424]
  mov qword ptr [rbp-424], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-512]
  mov qword ptr [rbp-512], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-520], 0
  mov qword ptr [rbp-528], rax
  call rt_alloc32
  mov qword ptr [rbp-536], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-416]
  mov qword ptr [rbp-416], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-528]
  mov qword ptr [rbp-528], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-536], 0
  mov qword ptr [rbp-544], rax
  call rt_alloc32
  mov qword ptr [rbp-552], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-408]
  mov qword ptr [rbp-408], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-544]
  mov qword ptr [rbp-544], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-552], 0
  mov qword ptr [rbp-560], rax
  call rt_alloc32
  mov qword ptr [rbp-568], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-400]
  mov qword ptr [rbp-400], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-560]
  mov qword ptr [rbp-560], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-568], 0
  jmp .L30
  .L29:
  cmp rbx, 15
  jne .L31
  .L29x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-576], rax
  mov rax, [rdx+16]
  mov qword ptr [rbp-584], rax
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+24]
  mov qword ptr [rbp-592], rax
  lea rax, [rip + .Llit_1]
  mov qword ptr [rbp-600], rax
  mov rdi, 15
  call rt_str_from_int
  mov qword ptr [rbp-608], rax
  lea rax, [rip + .Llit_2]
  mov qword ptr [rbp-616], rax
  mov rax, [rbp-576]
  mov qword ptr [rbp-576], 0
  mov qword ptr [rbp-624], rax
  mov rax, [rbp-584]
  mov qword ptr [rbp-584], 0
  mov qword ptr [rbp-632], rax
  mov rdi, [rbp-592]
  mov qword ptr [rbp-592], 0
  mov rsi, [rbp-24]
  mov qword ptr [rbp-24], 0
  call vuna_Vunac_x46_Core_x46_Canonical_x46_encTerm
  mov qword ptr [rbp-640], rax
  mov rdi, [rbp-632]
  mov qword ptr [rbp-632], 0
  mov rsi, rax
  mov qword ptr [rbp-640], 0
  call vuna_Vunac_x46_Core_x46_Canonical_x46_encTerm
  mov qword ptr [rbp-648], rax
  mov rdi, [rbp-624]
  mov qword ptr [rbp-624], 0
  mov rsi, rax
  mov qword ptr [rbp-648], 0
  call vuna_Vunac_x46_Core_x46_Canonical_x46_encTerm
  mov qword ptr [rbp-656], rax
  call rt_alloc32
  mov qword ptr [rbp-664], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-616]
  mov qword ptr [rbp-616], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-656]
  mov qword ptr [rbp-656], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-664], 0
  mov qword ptr [rbp-672], rax
  call rt_alloc32
  mov qword ptr [rbp-680], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-608]
  mov qword ptr [rbp-608], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-672]
  mov qword ptr [rbp-672], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-680], 0
  mov qword ptr [rbp-688], rax
  call rt_alloc32
  mov qword ptr [rbp-696], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-600]
  mov qword ptr [rbp-600], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-688]
  mov qword ptr [rbp-688], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-696], 0
  jmp .L32
  .L31:
  cmp rbx, 14
  jne .L33
  .L31x:
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-704], rax
  lea rax, [rip + .Llit_1]
  mov qword ptr [rbp-712], rax
  mov rdi, 14
  call rt_str_from_int
  mov qword ptr [rbp-720], rax
  lea rax, [rip + .Llit_2]
  mov qword ptr [rbp-728], rax
  mov rax, [rbp-704]
  test rax, rax
  je .L35
  lea rax, [rip + .Llit_7]
  mov qword ptr [rbp-736], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-744], rax
  call rt_alloc32
  mov qword ptr [rbp-752], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-736]
  mov qword ptr [rbp-736], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-744]
  mov qword ptr [rbp-744], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-752], 0
  jmp .L36
  .L35:
  lea rax, [rip + .Llit_8]
  mov qword ptr [rbp-760], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-768], rax
  call rt_alloc32
  mov qword ptr [rbp-776], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-760]
  mov qword ptr [rbp-760], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-768]
  mov qword ptr [rbp-768], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  .L36:
  mov qword ptr [rbp-784], rax
  call rt_alloc32
  mov qword ptr [rbp-792], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-728]
  mov qword ptr [rbp-728], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-784]
  mov qword ptr [rbp-784], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-792], 0
  mov qword ptr [rbp-800], rax
  call rt_alloc32
  mov qword ptr [rbp-808], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-720]
  mov qword ptr [rbp-720], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-800]
  mov qword ptr [rbp-800], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-808], 0
  mov qword ptr [rbp-816], rax
  call rt_alloc32
  mov qword ptr [rbp-824], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-712]
  mov qword ptr [rbp-712], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-816]
  mov qword ptr [rbp-816], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-824], 0
  jmp .L34
  .L33:
  cmp rbx, 13
  jne .L37
  .L33x:
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-832], rax
  lea rax, [rip + .Llit_1]
  mov qword ptr [rbp-840], rax
  mov rdi, 13
  call rt_str_from_int
  mov qword ptr [rbp-848], rax
  lea rax, [rip + .Llit_2]
  mov qword ptr [rbp-856], rax
  lea rax, [rip + .Llit_3]
  mov qword ptr [rbp-864], rax
  mov rax, [rbp-832]
  mov rax, [rax]
  mov qword ptr [rbp-872], rax
  mov rdi, rax
  call rt_str_from_int
  mov qword ptr [rbp-880], rax
  lea rax, [rip + .Llit_4]
  mov qword ptr [rbp-888], rax
  mov rax, [rbp-832]
  mov qword ptr [rbp-832], 0
  mov qword ptr [rbp-896], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-904], rax
  call rt_alloc32
  mov qword ptr [rbp-912], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-896]
  mov qword ptr [rbp-896], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-904]
  mov qword ptr [rbp-904], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-912], 0
  mov qword ptr [rbp-920], rax
  call rt_alloc32
  mov qword ptr [rbp-928], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-888]
  mov qword ptr [rbp-888], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-920]
  mov qword ptr [rbp-920], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-928], 0
  mov qword ptr [rbp-936], rax
  call rt_alloc32
  mov qword ptr [rbp-944], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-880]
  mov qword ptr [rbp-880], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-936]
  mov qword ptr [rbp-936], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-944], 0
  mov qword ptr [rbp-952], rax
  call rt_alloc32
  mov qword ptr [rbp-960], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-864]
  mov qword ptr [rbp-864], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-952]
  mov qword ptr [rbp-952], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-960], 0
  mov qword ptr [rbp-968], rax
  call rt_alloc32
  mov qword ptr [rbp-976], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-856]
  mov qword ptr [rbp-856], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-968]
  mov qword ptr [rbp-968], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-976], 0
  mov qword ptr [rbp-984], rax
  call rt_alloc32
  mov qword ptr [rbp-992], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-848]
  mov qword ptr [rbp-848], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-984]
  mov qword ptr [rbp-984], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-992], 0
  mov qword ptr [rbp-1000], rax
  call rt_alloc32
  mov qword ptr [rbp-1008], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-840]
  mov qword ptr [rbp-840], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1000]
  mov qword ptr [rbp-1000], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-1008], 0
  jmp .L38
  .L37:
  cmp rbx, 12
  jne .L39
  .L37x:
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-1016], rax
  lea rax, [rip + .Llit_1]
  mov qword ptr [rbp-1024], rax
  mov rdi, 12
  call rt_str_from_int
  mov qword ptr [rbp-1032], rax
  lea rax, [rip + .Llit_2]
  mov qword ptr [rbp-1040], rax
  lea rax, [rip + .Llit_6]
  mov qword ptr [rbp-1048], rax
  mov rdi, [rbp-1016]
  call rt_str_from_int
  mov qword ptr [rbp-1056], rax
  lea rax, [rip + .Llit_2]
  mov qword ptr [rbp-1064], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-1072], rax
  call rt_alloc32
  mov qword ptr [rbp-1080], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1064]
  mov qword ptr [rbp-1064], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1072]
  mov qword ptr [rbp-1072], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-1080], 0
  mov qword ptr [rbp-1088], rax
  call rt_alloc32
  mov qword ptr [rbp-1096], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1056]
  mov qword ptr [rbp-1056], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1088]
  mov qword ptr [rbp-1088], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-1096], 0
  mov qword ptr [rbp-1104], rax
  call rt_alloc32
  mov qword ptr [rbp-1112], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1048]
  mov qword ptr [rbp-1048], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1104]
  mov qword ptr [rbp-1104], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-1112], 0
  mov qword ptr [rbp-1120], rax
  call rt_alloc32
  mov qword ptr [rbp-1128], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1040]
  mov qword ptr [rbp-1040], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1120]
  mov qword ptr [rbp-1120], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-1128], 0
  mov qword ptr [rbp-1136], rax
  call rt_alloc32
  mov qword ptr [rbp-1144], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1032]
  mov qword ptr [rbp-1032], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1136]
  mov qword ptr [rbp-1136], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-1144], 0
  mov qword ptr [rbp-1152], rax
  call rt_alloc32
  mov qword ptr [rbp-1160], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1024]
  mov qword ptr [rbp-1024], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1152]
  mov qword ptr [rbp-1152], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-1160], 0
  jmp .L40
  .L39:
  cmp rbx, 11
  jne .L41
  .L39x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-1168], rax
  mov rax, [rdx+16]
  mov qword ptr [rbp-1176], rax
  mov rax, [rdx+24]
  mov qword ptr [rbp-1184], rax
  mov rax, [rdx+32]
  mov qword ptr [rbp-1192], rax
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+40]
  mov qword ptr [rbp-1200], rax
  lea rax, [rip + .Llit_1]
  mov qword ptr [rbp-1208], rax
  mov rdi, 11
  call rt_str_from_int
  mov qword ptr [rbp-1216], rax
  lea rax, [rip + .Llit_2]
  mov qword ptr [rbp-1224], rax
  mov rax, [rbp-1168]
  mov qword ptr [rbp-1168], 0
  mov qword ptr [rbp-1232], rax
  lea rax, [rip + .Llit_3]
  mov qword ptr [rbp-1240], rax
  mov rax, [rbp-1176]
  mov rax, [rax]
  mov qword ptr [rbp-1248], rax
  mov rdi, rax
  call rt_str_from_int
  mov qword ptr [rbp-1256], rax
  lea rax, [rip + .Llit_4]
  mov qword ptr [rbp-1264], rax
  mov rax, [rbp-1176]
  mov qword ptr [rbp-1176], 0
  mov qword ptr [rbp-1272], rax
  lea rax, [rip + .Llit_5]
  mov qword ptr [rbp-1280], rax
  mov rdi, [rbp-1184]
  call vuna_Vunac_x46_Base_x46_Encoding_x46_lenOf
  mov qword ptr [rbp-1288], rax
  mov rdi, rax
  mov qword ptr [rbp-1288], 0
  call rt_str_from_int
  mov qword ptr [rbp-1296], rax
  lea rax, [rip + .Llit_4]
  mov qword ptr [rbp-1304], rax
  lea rax, [rip + vuna_static_vuna_gv_Vunac_x46_Core_x46_Canonical_x46_encBinder_2]
  mov qword ptr [rbp-1312], rax
  mov rax, [rbp-1184]
  mov qword ptr [rbp-1184], 0
  mov qword ptr [rbp-1320], rax
  lea rax, [rip + .Llit_5]
  mov qword ptr [rbp-1328], rax
  mov rdi, [rbp-1192]
  call vuna_Vunac_x46_Base_x46_Encoding_x46_lenOf
  mov qword ptr [rbp-1336], rax
  mov rdi, rax
  mov qword ptr [rbp-1336], 0
  call rt_str_from_int
  mov qword ptr [rbp-1344], rax
  lea rax, [rip + .Llit_4]
  mov qword ptr [rbp-1352], rax
  lea rax, [rip + vuna_static_vuna_gv_Vunac_x46_Base_x46_Encoding_x46_encInt_2]
  mov qword ptr [rbp-1360], rax
  mov rax, [rbp-1192]
  mov qword ptr [rbp-1192], 0
  mov qword ptr [rbp-1368], rax
  mov rdi, [rbp-1200]
  mov qword ptr [rbp-1200], 0
  mov rsi, [rbp-24]
  mov qword ptr [rbp-24], 0
  call vuna_Vunac_x46_Core_x46_Canonical_x46_encTerm
  mov qword ptr [rbp-1376], rax
  mov rdi, [rbp-1360]
  mov qword ptr [rbp-1360], 0
  mov rsi, [rbp-1368]
  mov qword ptr [rbp-1368], 0
  mov rdx, rax
  mov qword ptr [rbp-1376], 0
  call vuna_Vunac_x46_Base_x46_Encoding_x46_encListGo
  mov qword ptr [rbp-1384], rax
  call rt_alloc32
  mov qword ptr [rbp-1392], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1352]
  mov qword ptr [rbp-1352], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1384]
  mov qword ptr [rbp-1384], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-1392], 0
  mov qword ptr [rbp-1400], rax
  call rt_alloc32
  mov qword ptr [rbp-1408], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1344]
  mov qword ptr [rbp-1344], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1400]
  mov qword ptr [rbp-1400], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-1408], 0
  mov qword ptr [rbp-1416], rax
  call rt_alloc32
  mov qword ptr [rbp-1424], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1328]
  mov qword ptr [rbp-1328], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1416]
  mov qword ptr [rbp-1416], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-1424], 0
  mov qword ptr [rbp-1432], rax
  mov rdi, [rbp-1312]
  mov qword ptr [rbp-1312], 0
  mov rsi, [rbp-1320]
  mov qword ptr [rbp-1320], 0
  mov rdx, rax
  mov qword ptr [rbp-1432], 0
  call vuna_Vunac_x46_Base_x46_Encoding_x46_encListGo
  mov qword ptr [rbp-1440], rax
  call rt_alloc32
  mov qword ptr [rbp-1448], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1304]
  mov qword ptr [rbp-1304], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1440]
  mov qword ptr [rbp-1440], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-1448], 0
  mov qword ptr [rbp-1456], rax
  call rt_alloc32
  mov qword ptr [rbp-1464], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1296]
  mov qword ptr [rbp-1296], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1456]
  mov qword ptr [rbp-1456], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-1464], 0
  mov qword ptr [rbp-1472], rax
  call rt_alloc32
  mov qword ptr [rbp-1480], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1280]
  mov qword ptr [rbp-1280], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1472]
  mov qword ptr [rbp-1472], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-1480], 0
  mov qword ptr [rbp-1488], rax
  call rt_alloc32
  mov qword ptr [rbp-1496], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1272]
  mov qword ptr [rbp-1272], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1488]
  mov qword ptr [rbp-1488], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-1496], 0
  mov qword ptr [rbp-1504], rax
  call rt_alloc32
  mov qword ptr [rbp-1512], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1264]
  mov qword ptr [rbp-1264], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1504]
  mov qword ptr [rbp-1504], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-1512], 0
  mov qword ptr [rbp-1520], rax
  call rt_alloc32
  mov qword ptr [rbp-1528], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1256]
  mov qword ptr [rbp-1256], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1520]
  mov qword ptr [rbp-1520], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-1528], 0
  mov qword ptr [rbp-1536], rax
  call rt_alloc32
  mov qword ptr [rbp-1544], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1240]
  mov qword ptr [rbp-1240], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1536]
  mov qword ptr [rbp-1536], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-1544], 0
  mov qword ptr [rbp-1552], rax
  mov rdi, [rbp-1232]
  mov qword ptr [rbp-1232], 0
  mov rsi, rax
  mov qword ptr [rbp-1552], 0
  call vuna_Vunac_x46_Core_x46_Canonical_x46_encTerm
  mov qword ptr [rbp-1560], rax
  call rt_alloc32
  mov qword ptr [rbp-1568], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1224]
  mov qword ptr [rbp-1224], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1560]
  mov qword ptr [rbp-1560], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-1568], 0
  mov qword ptr [rbp-1576], rax
  call rt_alloc32
  mov qword ptr [rbp-1584], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1216]
  mov qword ptr [rbp-1216], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1576]
  mov qword ptr [rbp-1576], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-1584], 0
  mov qword ptr [rbp-1592], rax
  call rt_alloc32
  mov qword ptr [rbp-1600], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1208]
  mov qword ptr [rbp-1208], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1592]
  mov qword ptr [rbp-1592], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-1600], 0
  jmp .L42
  .L41:
  cmp rbx, 10
  jne .L43
  .L41x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-1608], rax
  mov rax, [rdx+16]
  mov qword ptr [rbp-1616], rax
  mov rax, [rdx+24]
  mov qword ptr [rbp-1624], rax
  mov rax, [rdx+32]
  mov qword ptr [rbp-1632], rax
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+40]
  mov qword ptr [rbp-1640], rax
  lea rax, [rip + .Llit_1]
  mov qword ptr [rbp-1648], rax
  mov rdi, 10
  call rt_str_from_int
  mov qword ptr [rbp-1656], rax
  lea rax, [rip + .Llit_2]
  mov qword ptr [rbp-1664], rax
  mov rax, [rbp-1608]
  mov qword ptr [rbp-1608], 0
  mov qword ptr [rbp-1672], rax
  lea rax, [rip + .Llit_3]
  mov qword ptr [rbp-1680], rax
  mov rax, [rbp-1616]
  mov rax, [rax]
  mov qword ptr [rbp-1688], rax
  mov rdi, rax
  call rt_str_from_int
  mov qword ptr [rbp-1696], rax
  lea rax, [rip + .Llit_4]
  mov qword ptr [rbp-1704], rax
  mov rax, [rbp-1616]
  mov qword ptr [rbp-1616], 0
  mov qword ptr [rbp-1712], rax
  lea rax, [rip + .Llit_5]
  mov qword ptr [rbp-1720], rax
  mov rdi, [rbp-1624]
  call vuna_Vunac_x46_Base_x46_Encoding_x46_lenOf
  mov qword ptr [rbp-1728], rax
  mov rdi, rax
  mov qword ptr [rbp-1728], 0
  call rt_str_from_int
  mov qword ptr [rbp-1736], rax
  lea rax, [rip + .Llit_4]
  mov qword ptr [rbp-1744], rax
  lea rax, [rip + vuna_static_vuna_gv_Vunac_x46_Core_x46_Canonical_x46_encBinder_2]
  mov qword ptr [rbp-1752], rax
  mov rax, [rbp-1624]
  mov qword ptr [rbp-1624], 0
  mov qword ptr [rbp-1760], rax
  lea rax, [rip + .Llit_6]
  mov qword ptr [rbp-1768], rax
  mov rdi, [rbp-1632]
  call rt_str_from_int
  mov qword ptr [rbp-1776], rax
  lea rax, [rip + .Llit_2]
  mov qword ptr [rbp-1784], rax
  lea rax, [rip + .Llit_6]
  mov qword ptr [rbp-1792], rax
  mov rdi, [rbp-1640]
  call rt_str_from_int
  mov qword ptr [rbp-1800], rax
  lea rax, [rip + .Llit_2]
  mov qword ptr [rbp-1808], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-1816], rax
  call rt_alloc32
  mov qword ptr [rbp-1824], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1808]
  mov qword ptr [rbp-1808], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1816]
  mov qword ptr [rbp-1816], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-1824], 0
  mov qword ptr [rbp-1832], rax
  call rt_alloc32
  mov qword ptr [rbp-1840], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1800]
  mov qword ptr [rbp-1800], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1832]
  mov qword ptr [rbp-1832], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-1840], 0
  mov qword ptr [rbp-1848], rax
  call rt_alloc32
  mov qword ptr [rbp-1856], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1792]
  mov qword ptr [rbp-1792], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1848]
  mov qword ptr [rbp-1848], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-1856], 0
  mov qword ptr [rbp-1864], rax
  call rt_alloc32
  mov qword ptr [rbp-1872], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1784]
  mov qword ptr [rbp-1784], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1864]
  mov qword ptr [rbp-1864], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-1872], 0
  mov qword ptr [rbp-1880], rax
  call rt_alloc32
  mov qword ptr [rbp-1888], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1776]
  mov qword ptr [rbp-1776], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1880]
  mov qword ptr [rbp-1880], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-1888], 0
  mov qword ptr [rbp-1896], rax
  call rt_alloc32
  mov qword ptr [rbp-1904], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1768]
  mov qword ptr [rbp-1768], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1896]
  mov qword ptr [rbp-1896], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-1904], 0
  mov qword ptr [rbp-1912], rax
  mov rdi, [rbp-1752]
  mov qword ptr [rbp-1752], 0
  mov rsi, [rbp-1760]
  mov qword ptr [rbp-1760], 0
  mov rdx, rax
  mov qword ptr [rbp-1912], 0
  call vuna_Vunac_x46_Base_x46_Encoding_x46_encListGo
  mov qword ptr [rbp-1920], rax
  call rt_alloc32
  mov qword ptr [rbp-1928], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1744]
  mov qword ptr [rbp-1744], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1920]
  mov qword ptr [rbp-1920], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-1928], 0
  mov qword ptr [rbp-1936], rax
  call rt_alloc32
  mov qword ptr [rbp-1944], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1736]
  mov qword ptr [rbp-1736], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1936]
  mov qword ptr [rbp-1936], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-1944], 0
  mov qword ptr [rbp-1952], rax
  call rt_alloc32
  mov qword ptr [rbp-1960], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1720]
  mov qword ptr [rbp-1720], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1952]
  mov qword ptr [rbp-1952], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-1960], 0
  mov qword ptr [rbp-1968], rax
  call rt_alloc32
  mov qword ptr [rbp-1976], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1712]
  mov qword ptr [rbp-1712], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1968]
  mov qword ptr [rbp-1968], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-1976], 0
  mov qword ptr [rbp-1984], rax
  call rt_alloc32
  mov qword ptr [rbp-1992], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1704]
  mov qword ptr [rbp-1704], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1984]
  mov qword ptr [rbp-1984], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-1992], 0
  mov qword ptr [rbp-2000], rax
  call rt_alloc32
  mov qword ptr [rbp-2008], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1696]
  mov qword ptr [rbp-1696], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-2000]
  mov qword ptr [rbp-2000], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-2008], 0
  mov qword ptr [rbp-2016], rax
  call rt_alloc32
  mov qword ptr [rbp-2024], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1680]
  mov qword ptr [rbp-1680], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-2016]
  mov qword ptr [rbp-2016], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-2024], 0
  mov qword ptr [rbp-2032], rax
  mov rdi, [rbp-1672]
  mov qword ptr [rbp-1672], 0
  mov rsi, rax
  mov qword ptr [rbp-2032], 0
  call vuna_Vunac_x46_Core_x46_Canonical_x46_encTerm
  mov qword ptr [rbp-2040], rax
  call rt_alloc32
  mov qword ptr [rbp-2048], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1664]
  mov qword ptr [rbp-1664], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-2040]
  mov qword ptr [rbp-2040], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-2048], 0
  mov qword ptr [rbp-2056], rax
  call rt_alloc32
  mov qword ptr [rbp-2064], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1656]
  mov qword ptr [rbp-1656], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-2056]
  mov qword ptr [rbp-2056], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-2064], 0
  mov qword ptr [rbp-2072], rax
  call rt_alloc32
  mov qword ptr [rbp-2080], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1648]
  mov qword ptr [rbp-1648], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-2072]
  mov qword ptr [rbp-2072], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-2080], 0
  jmp .L44
  .L43:
  cmp rbx, 9
  jne .L45
  .L43x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-2088], rax
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-2096], rax
  lea rax, [rip + .Llit_1]
  mov qword ptr [rbp-2104], rax
  mov rdi, 9
  call rt_str_from_int
  mov qword ptr [rbp-2112], rax
  lea rax, [rip + .Llit_2]
  mov qword ptr [rbp-2120], rax
  mov rax, [rbp-2088]
  mov qword ptr [rbp-2088], 0
  mov qword ptr [rbp-2128], rax
  mov rdi, [rbp-2096]
  mov qword ptr [rbp-2096], 0
  mov rsi, [rbp-24]
  mov qword ptr [rbp-24], 0
  call vuna_Vunac_x46_Core_x46_Canonical_x46_encAlts
  mov qword ptr [rbp-2136], rax
  mov rdi, [rbp-2128]
  mov qword ptr [rbp-2128], 0
  mov rsi, rax
  mov qword ptr [rbp-2136], 0
  call vuna_Vunac_x46_Core_x46_Canonical_x46_encTerm
  mov qword ptr [rbp-2144], rax
  call rt_alloc32
  mov qword ptr [rbp-2152], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-2120]
  mov qword ptr [rbp-2120], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-2144]
  mov qword ptr [rbp-2144], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-2152], 0
  mov qword ptr [rbp-2160], rax
  call rt_alloc32
  mov qword ptr [rbp-2168], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-2112]
  mov qword ptr [rbp-2112], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-2160]
  mov qword ptr [rbp-2160], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-2168], 0
  mov qword ptr [rbp-2176], rax
  call rt_alloc32
  mov qword ptr [rbp-2184], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-2104]
  mov qword ptr [rbp-2104], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-2176]
  mov qword ptr [rbp-2176], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-2184], 0
  jmp .L46
  .L45:
  cmp rbx, 8
  jne .L47
  .L45x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-2192], rax
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-2200], rax
  lea rax, [rip + .Llit_1]
  mov qword ptr [rbp-2208], rax
  mov rdi, 8
  call rt_str_from_int
  mov qword ptr [rbp-2216], rax
  lea rax, [rip + .Llit_2]
  mov qword ptr [rbp-2224], rax
  lea rax, [rip + .Llit_3]
  mov qword ptr [rbp-2232], rax
  mov rax, [rbp-2192]
  mov rax, [rax]
  mov qword ptr [rbp-2240], rax
  mov rdi, rax
  call rt_str_from_int
  mov qword ptr [rbp-2248], rax
  lea rax, [rip + .Llit_4]
  mov qword ptr [rbp-2256], rax
  mov rax, [rbp-2192]
  mov qword ptr [rbp-2192], 0
  mov qword ptr [rbp-2264], rax
  mov rdi, [rbp-2200]
  mov qword ptr [rbp-2200], 0
  mov rsi, [rbp-24]
  mov qword ptr [rbp-24], 0
  call vuna_Vunac_x46_Core_x46_Canonical_x46_encArgs
  mov qword ptr [rbp-2272], rax
  call rt_alloc32
  mov qword ptr [rbp-2280], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-2264]
  mov qword ptr [rbp-2264], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-2272]
  mov qword ptr [rbp-2272], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-2280], 0
  mov qword ptr [rbp-2288], rax
  call rt_alloc32
  mov qword ptr [rbp-2296], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-2256]
  mov qword ptr [rbp-2256], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-2288]
  mov qword ptr [rbp-2288], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-2296], 0
  mov qword ptr [rbp-2304], rax
  call rt_alloc32
  mov qword ptr [rbp-2312], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-2248]
  mov qword ptr [rbp-2248], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-2304]
  mov qword ptr [rbp-2304], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-2312], 0
  mov qword ptr [rbp-2320], rax
  call rt_alloc32
  mov qword ptr [rbp-2328], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-2232]
  mov qword ptr [rbp-2232], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-2320]
  mov qword ptr [rbp-2320], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-2328], 0
  mov qword ptr [rbp-2336], rax
  call rt_alloc32
  mov qword ptr [rbp-2344], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-2224]
  mov qword ptr [rbp-2224], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-2336]
  mov qword ptr [rbp-2336], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-2344], 0
  mov qword ptr [rbp-2352], rax
  call rt_alloc32
  mov qword ptr [rbp-2360], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-2216]
  mov qword ptr [rbp-2216], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-2352]
  mov qword ptr [rbp-2352], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-2360], 0
  mov qword ptr [rbp-2368], rax
  call rt_alloc32
  mov qword ptr [rbp-2376], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-2208]
  mov qword ptr [rbp-2208], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-2368]
  mov qword ptr [rbp-2368], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-2376], 0
  jmp .L48
  .L47:
  cmp rbx, 7
  jne .L49
  .L47x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-2384], rax
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-2392], rax
  lea rax, [rip + .Llit_1]
  mov qword ptr [rbp-2400], rax
  mov rdi, 7
  call rt_str_from_int
  mov qword ptr [rbp-2408], rax
  lea rax, [rip + .Llit_2]
  mov qword ptr [rbp-2416], rax
  lea rax, [rip + .Llit_3]
  mov qword ptr [rbp-2424], rax
  mov rax, [rbp-2384]
  mov rax, [rax]
  mov qword ptr [rbp-2432], rax
  mov rdi, rax
  call rt_str_from_int
  mov qword ptr [rbp-2440], rax
  lea rax, [rip + .Llit_4]
  mov qword ptr [rbp-2448], rax
  mov rax, [rbp-2384]
  mov qword ptr [rbp-2384], 0
  mov qword ptr [rbp-2456], rax
  mov rdi, [rbp-2392]
  mov qword ptr [rbp-2392], 0
  mov rsi, [rbp-24]
  mov qword ptr [rbp-24], 0
  call vuna_Vunac_x46_Core_x46_Canonical_x46_encArgs
  mov qword ptr [rbp-2464], rax
  call rt_alloc32
  mov qword ptr [rbp-2472], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-2456]
  mov qword ptr [rbp-2456], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-2464]
  mov qword ptr [rbp-2464], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-2472], 0
  mov qword ptr [rbp-2480], rax
  call rt_alloc32
  mov qword ptr [rbp-2488], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-2448]
  mov qword ptr [rbp-2448], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-2480]
  mov qword ptr [rbp-2480], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-2488], 0
  mov qword ptr [rbp-2496], rax
  call rt_alloc32
  mov qword ptr [rbp-2504], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-2440]
  mov qword ptr [rbp-2440], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-2496]
  mov qword ptr [rbp-2496], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-2504], 0
  mov qword ptr [rbp-2512], rax
  call rt_alloc32
  mov qword ptr [rbp-2520], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-2424]
  mov qword ptr [rbp-2424], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-2512]
  mov qword ptr [rbp-2512], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-2520], 0
  mov qword ptr [rbp-2528], rax
  call rt_alloc32
  mov qword ptr [rbp-2536], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-2416]
  mov qword ptr [rbp-2416], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-2528]
  mov qword ptr [rbp-2528], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-2536], 0
  mov qword ptr [rbp-2544], rax
  call rt_alloc32
  mov qword ptr [rbp-2552], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-2408]
  mov qword ptr [rbp-2408], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-2544]
  mov qword ptr [rbp-2544], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-2552], 0
  mov qword ptr [rbp-2560], rax
  call rt_alloc32
  mov qword ptr [rbp-2568], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-2400]
  mov qword ptr [rbp-2400], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-2560]
  mov qword ptr [rbp-2560], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-2568], 0
  jmp .L50
  .L49:
  cmp rbx, 6
  jne .L51
  .L49x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-2576], rax
  mov rax, [rdx+16]
  mov qword ptr [rbp-2584], rax
  mov rax, [rdx+24]
  mov qword ptr [rbp-2592], rax
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+32]
  lea rax, [rip + .Llit_1]
  mov qword ptr [rbp-2608], rax
  mov rdi, 6
  call rt_str_from_int
  mov qword ptr [rbp-2616], rax
  lea rax, [rip + .Llit_2]
  mov qword ptr [rbp-2624], rax
  mov rax, [rbp-2576]
  mov qword ptr [rbp-2576], 0
  mov qword ptr [rbp-2632], rax
  mov rax, [rbp-2584]
  mov qword ptr [rbp-2584], 0
  mov qword ptr [rbp-2640], rax
  mov rdi, [rbp-2592]
  mov qword ptr [rbp-2592], 0
  mov rsi, [rbp-24]
  mov qword ptr [rbp-24], 0
  call vuna_Vunac_x46_Core_x46_Canonical_x46_encRig
  mov qword ptr [rbp-2648], rax
  mov rdi, [rbp-2640]
  mov qword ptr [rbp-2640], 0
  mov rsi, rax
  mov qword ptr [rbp-2648], 0
  call vuna_Vunac_x46_Core_x46_Canonical_x46_encTerm
  mov qword ptr [rbp-2656], rax
  mov rdi, [rbp-2632]
  mov qword ptr [rbp-2632], 0
  mov rsi, rax
  mov qword ptr [rbp-2656], 0
  call vuna_Vunac_x46_Core_x46_Canonical_x46_encTerm
  mov qword ptr [rbp-2664], rax
  call rt_alloc32
  mov qword ptr [rbp-2672], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-2624]
  mov qword ptr [rbp-2624], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-2664]
  mov qword ptr [rbp-2664], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-2672], 0
  mov qword ptr [rbp-2680], rax
  call rt_alloc32
  mov qword ptr [rbp-2688], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-2616]
  mov qword ptr [rbp-2616], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-2680]
  mov qword ptr [rbp-2680], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-2688], 0
  mov qword ptr [rbp-2696], rax
  call rt_alloc32
  mov qword ptr [rbp-2704], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-2608]
  mov qword ptr [rbp-2608], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-2696]
  mov qword ptr [rbp-2696], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-2704], 0
  jmp .L52
  .L51:
  cmp rbx, 5
  jne .L53
  .L51x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-2712], rax
  mov rax, [rdx+16]
  mov qword ptr [rbp-2720], rax
  mov rax, [rdx+24]
  mov rax, [rdx+32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+40]
  mov qword ptr [rbp-2744], rax
  lea rax, [rip + .Llit_1]
  mov qword ptr [rbp-2752], rax
  mov rdi, 5
  call rt_str_from_int
  mov qword ptr [rbp-2760], rax
  lea rax, [rip + .Llit_2]
  mov qword ptr [rbp-2768], rax
  lea rax, [rip + .Llit_3]
  mov qword ptr [rbp-2776], rax
  mov rax, [rbp-2712]
  mov rax, [rax]
  mov qword ptr [rbp-2784], rax
  mov rdi, rax
  call rt_str_from_int
  mov qword ptr [rbp-2792], rax
  lea rax, [rip + .Llit_4]
  mov qword ptr [rbp-2800], rax
  mov rax, [rbp-2712]
  mov qword ptr [rbp-2712], 0
  mov qword ptr [rbp-2808], rax
  mov rax, [rbp-2720]
  mov qword ptr [rbp-2720], 0
  mov qword ptr [rbp-2816], rax
  mov rdi, [rbp-2744]
  mov qword ptr [rbp-2744], 0
  mov rsi, [rbp-24]
  mov qword ptr [rbp-24], 0
  call vuna_Vunac_x46_Core_x46_Canonical_x46_encTerm
  mov qword ptr [rbp-2824], rax
  mov rdi, [rbp-2816]
  mov qword ptr [rbp-2816], 0
  mov rsi, rax
  mov qword ptr [rbp-2824], 0
  call vuna_Vunac_x46_Core_x46_Canonical_x46_encRig
  mov qword ptr [rbp-2832], rax
  call rt_alloc32
  mov qword ptr [rbp-2840], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-2808]
  mov qword ptr [rbp-2808], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-2832]
  mov qword ptr [rbp-2832], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-2840], 0
  mov qword ptr [rbp-2848], rax
  call rt_alloc32
  mov qword ptr [rbp-2856], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-2800]
  mov qword ptr [rbp-2800], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-2848]
  mov qword ptr [rbp-2848], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-2856], 0
  mov qword ptr [rbp-2864], rax
  call rt_alloc32
  mov qword ptr [rbp-2872], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-2792]
  mov qword ptr [rbp-2792], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-2864]
  mov qword ptr [rbp-2864], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-2872], 0
  mov qword ptr [rbp-2880], rax
  call rt_alloc32
  mov qword ptr [rbp-2888], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-2776]
  mov qword ptr [rbp-2776], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-2880]
  mov qword ptr [rbp-2880], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-2888], 0
  mov qword ptr [rbp-2896], rax
  call rt_alloc32
  mov qword ptr [rbp-2904], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-2768]
  mov qword ptr [rbp-2768], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-2896]
  mov qword ptr [rbp-2896], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-2904], 0
  mov qword ptr [rbp-2912], rax
  call rt_alloc32
  mov qword ptr [rbp-2920], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-2760]
  mov qword ptr [rbp-2760], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-2912]
  mov qword ptr [rbp-2912], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-2920], 0
  mov qword ptr [rbp-2928], rax
  call rt_alloc32
  mov qword ptr [rbp-2936], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-2752]
  mov qword ptr [rbp-2752], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-2928]
  mov qword ptr [rbp-2928], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-2936], 0
  jmp .L54
  .L53:
  cmp rbx, 4
  jne .L55
  .L53x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-2944], rax
  mov rax, [rdx+16]
  mov qword ptr [rbp-2952], rax
  mov rax, [rdx+24]
  mov qword ptr [rbp-2960], rax
  mov rax, [rdx+32]
  mov qword ptr [rbp-2968], rax
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+40]
  mov qword ptr [rbp-2976], rax
  lea rax, [rip + .Llit_1]
  mov qword ptr [rbp-2984], rax
  mov rdi, 4
  call rt_str_from_int
  mov qword ptr [rbp-2992], rax
  lea rax, [rip + .Llit_2]
  mov qword ptr [rbp-3000], rax
  lea rax, [rip + .Llit_3]
  mov qword ptr [rbp-3008], rax
  mov rax, [rbp-2944]
  mov rax, [rax]
  mov qword ptr [rbp-3016], rax
  mov rdi, rax
  call rt_str_from_int
  mov qword ptr [rbp-3024], rax
  lea rax, [rip + .Llit_4]
  mov qword ptr [rbp-3032], rax
  mov rax, [rbp-2944]
  mov qword ptr [rbp-2944], 0
  mov qword ptr [rbp-3040], rax
  mov rax, [rbp-2960]
  mov qword ptr [rbp-2960], 0
  mov qword ptr [rbp-3048], rax
  mov rax, [rbp-2968]
  mov qword ptr [rbp-2968], 0
  mov qword ptr [rbp-3056], rax
  mov rdi, [rbp-2976]
  mov qword ptr [rbp-2976], 0
  mov rsi, [rbp-24]
  mov qword ptr [rbp-24], 0
  call vuna_Vunac_x46_Core_x46_Canonical_x46_encTerm
  mov qword ptr [rbp-3064], rax
  mov rdi, [rbp-3056]
  mov qword ptr [rbp-3056], 0
  mov rsi, rax
  mov qword ptr [rbp-3064], 0
  call vuna_Vunac_x46_Core_x46_Canonical_x46_encTerm
  mov qword ptr [rbp-3072], rax
  mov rdi, [rbp-3048]
  mov qword ptr [rbp-3048], 0
  mov rsi, rax
  mov qword ptr [rbp-3072], 0
  call vuna_Vunac_x46_Core_x46_Canonical_x46_encRig
  mov qword ptr [rbp-3080], rax
  mov rax, [rbp-2952]
  test rax, rax
  je .L57
  lea rax, [rip + .Llit_7]
  mov qword ptr [rbp-3088], rax
  mov rax, [rbp-3080]
  mov qword ptr [rbp-3080], 0
  mov qword ptr [rbp-3096], rax
  call rt_alloc32
  mov qword ptr [rbp-3104], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-3088]
  mov qword ptr [rbp-3088], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-3096]
  mov qword ptr [rbp-3096], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-3104], 0
  jmp .L58
  .L57:
  lea rax, [rip + .Llit_8]
  mov qword ptr [rbp-3112], rax
  mov rax, [rbp-3080]
  mov qword ptr [rbp-3080], 0
  mov qword ptr [rbp-3120], rax
  call rt_alloc32
  mov qword ptr [rbp-3128], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-3112]
  mov qword ptr [rbp-3112], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-3120]
  mov qword ptr [rbp-3120], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  .L58:
  mov qword ptr [rbp-3136], rax
  call rt_alloc32
  mov qword ptr [rbp-3144], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-3040]
  mov qword ptr [rbp-3040], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-3136]
  mov qword ptr [rbp-3136], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-3144], 0
  mov qword ptr [rbp-3152], rax
  call rt_alloc32
  mov qword ptr [rbp-3160], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-3032]
  mov qword ptr [rbp-3032], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-3152]
  mov qword ptr [rbp-3152], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-3160], 0
  mov qword ptr [rbp-3168], rax
  call rt_alloc32
  mov qword ptr [rbp-3176], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-3024]
  mov qword ptr [rbp-3024], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-3168]
  mov qword ptr [rbp-3168], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-3176], 0
  mov qword ptr [rbp-3184], rax
  call rt_alloc32
  mov qword ptr [rbp-3192], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-3008]
  mov qword ptr [rbp-3008], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-3184]
  mov qword ptr [rbp-3184], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-3192], 0
  mov qword ptr [rbp-3200], rax
  call rt_alloc32
  mov qword ptr [rbp-3208], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-3000]
  mov qword ptr [rbp-3000], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-3200]
  mov qword ptr [rbp-3200], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-3208], 0
  mov qword ptr [rbp-3216], rax
  call rt_alloc32
  mov qword ptr [rbp-3224], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-2992]
  mov qword ptr [rbp-2992], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-3216]
  mov qword ptr [rbp-3216], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-3224], 0
  mov qword ptr [rbp-3232], rax
  call rt_alloc32
  mov qword ptr [rbp-3240], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-2984]
  mov qword ptr [rbp-2984], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-3232]
  mov qword ptr [rbp-3232], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-3240], 0
  jmp .L56
  .L55:
  cmp rbx, 3
  jne .L59
  .L55x:
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-3248], rax
  lea rax, [rip + .Llit_1]
  mov qword ptr [rbp-3256], rax
  mov rdi, 3
  call rt_str_from_int
  mov qword ptr [rbp-3264], rax
  lea rax, [rip + .Llit_2]
  mov qword ptr [rbp-3272], rax
  lea rax, [rip + .Llit_6]
  mov qword ptr [rbp-3280], rax
  mov rdi, [rbp-3248]
  call rt_str_from_int
  mov qword ptr [rbp-3288], rax
  lea rax, [rip + .Llit_2]
  mov qword ptr [rbp-3296], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-3304], rax
  call rt_alloc32
  mov qword ptr [rbp-3312], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-3296]
  mov qword ptr [rbp-3296], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-3304]
  mov qword ptr [rbp-3304], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-3312], 0
  mov qword ptr [rbp-3320], rax
  call rt_alloc32
  mov qword ptr [rbp-3328], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-3288]
  mov qword ptr [rbp-3288], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-3320]
  mov qword ptr [rbp-3320], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-3328], 0
  mov qword ptr [rbp-3336], rax
  call rt_alloc32
  mov qword ptr [rbp-3344], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-3280]
  mov qword ptr [rbp-3280], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-3336]
  mov qword ptr [rbp-3336], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-3344], 0
  mov qword ptr [rbp-3352], rax
  call rt_alloc32
  mov qword ptr [rbp-3360], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-3272]
  mov qword ptr [rbp-3272], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-3352]
  mov qword ptr [rbp-3352], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-3360], 0
  mov qword ptr [rbp-3368], rax
  call rt_alloc32
  mov qword ptr [rbp-3376], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-3264]
  mov qword ptr [rbp-3264], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-3368]
  mov qword ptr [rbp-3368], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-3376], 0
  mov qword ptr [rbp-3384], rax
  call rt_alloc32
  mov qword ptr [rbp-3392], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-3256]
  mov qword ptr [rbp-3256], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-3384]
  mov qword ptr [rbp-3384], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-3392], 0
  jmp .L60
  .L59:
  cmp rbx, 2
  jne .L61
  .L59x:
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-3400], rax
  lea rax, [rip + .Llit_1]
  mov qword ptr [rbp-3408], rax
  mov rdi, 2
  call rt_str_from_int
  mov qword ptr [rbp-3416], rax
  lea rax, [rip + .Llit_2]
  mov qword ptr [rbp-3424], rax
  lea rax, [rip + .Llit_3]
  mov qword ptr [rbp-3432], rax
  mov rax, [rbp-3400]
  mov rax, [rax]
  mov qword ptr [rbp-3440], rax
  mov rdi, rax
  call rt_str_from_int
  mov qword ptr [rbp-3448], rax
  lea rax, [rip + .Llit_4]
  mov qword ptr [rbp-3456], rax
  mov rax, [rbp-3400]
  mov qword ptr [rbp-3400], 0
  mov qword ptr [rbp-3464], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-3472], rax
  call rt_alloc32
  mov qword ptr [rbp-3480], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-3464]
  mov qword ptr [rbp-3464], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-3472]
  mov qword ptr [rbp-3472], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-3480], 0
  mov qword ptr [rbp-3488], rax
  call rt_alloc32
  mov qword ptr [rbp-3496], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-3456]
  mov qword ptr [rbp-3456], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-3488]
  mov qword ptr [rbp-3488], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-3496], 0
  mov qword ptr [rbp-3504], rax
  call rt_alloc32
  mov qword ptr [rbp-3512], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-3448]
  mov qword ptr [rbp-3448], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-3504]
  mov qword ptr [rbp-3504], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-3512], 0
  mov qword ptr [rbp-3520], rax
  call rt_alloc32
  mov qword ptr [rbp-3528], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-3432]
  mov qword ptr [rbp-3432], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-3520]
  mov qword ptr [rbp-3520], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-3528], 0
  mov qword ptr [rbp-3536], rax
  call rt_alloc32
  mov qword ptr [rbp-3544], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-3424]
  mov qword ptr [rbp-3424], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-3536]
  mov qword ptr [rbp-3536], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-3544], 0
  mov qword ptr [rbp-3552], rax
  call rt_alloc32
  mov qword ptr [rbp-3560], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-3416]
  mov qword ptr [rbp-3416], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-3552]
  mov qword ptr [rbp-3552], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-3560], 0
  mov qword ptr [rbp-3568], rax
  call rt_alloc32
  mov qword ptr [rbp-3576], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-3408]
  mov qword ptr [rbp-3408], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-3568]
  mov qword ptr [rbp-3568], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-3576], 0
  jmp .L62
  .L61:
  cmp rbx, 1
  jne .L63
  .L61x:
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-3584], rax
  lea rax, [rip + .Llit_1]
  mov qword ptr [rbp-3592], rax
  mov rdi, 1
  call rt_str_from_int
  mov qword ptr [rbp-3600], rax
  lea rax, [rip + .Llit_2]
  mov qword ptr [rbp-3608], rax
  lea rax, [rip + .Llit_6]
  mov qword ptr [rbp-3616], rax
  mov rdi, [rbp-3584]
  call rt_str_from_int
  mov qword ptr [rbp-3624], rax
  lea rax, [rip + .Llit_2]
  mov qword ptr [rbp-3632], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-3640], rax
  call rt_alloc32
  mov qword ptr [rbp-3648], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-3632]
  mov qword ptr [rbp-3632], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-3640]
  mov qword ptr [rbp-3640], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-3648], 0
  mov qword ptr [rbp-3656], rax
  call rt_alloc32
  mov qword ptr [rbp-3664], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-3624]
  mov qword ptr [rbp-3624], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-3656]
  mov qword ptr [rbp-3656], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-3664], 0
  mov qword ptr [rbp-3672], rax
  call rt_alloc32
  mov qword ptr [rbp-3680], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-3616]
  mov qword ptr [rbp-3616], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-3672]
  mov qword ptr [rbp-3672], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-3680], 0
  mov qword ptr [rbp-3688], rax
  call rt_alloc32
  mov qword ptr [rbp-3696], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-3608]
  mov qword ptr [rbp-3608], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-3688]
  mov qword ptr [rbp-3688], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-3696], 0
  mov qword ptr [rbp-3704], rax
  call rt_alloc32
  mov qword ptr [rbp-3712], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-3600]
  mov qword ptr [rbp-3600], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-3704]
  mov qword ptr [rbp-3704], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-3712], 0
  mov qword ptr [rbp-3720], rax
  call rt_alloc32
  mov qword ptr [rbp-3728], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-3592]
  mov qword ptr [rbp-3592], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-3720]
  mov qword ptr [rbp-3720], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-3728], 0
  jmp .L64
  .L63:
  test rbx, rbx
  jne .L65
  .L63x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-3736], rax
  mov rax, [rdx+16]
  mov qword ptr [rbp-3744], rax
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+24]
  lea rax, [rip + .Llit_1]
  mov qword ptr [rbp-3760], rax
  mov rdi, 0
  call rt_str_from_int
  mov qword ptr [rbp-3768], rax
  lea rax, [rip + .Llit_2]
  mov qword ptr [rbp-3776], rax
  lea rax, [rip + .Llit_3]
  mov qword ptr [rbp-3784], rax
  mov rax, [rbp-3736]
  mov rax, [rax]
  mov qword ptr [rbp-3792], rax
  mov rdi, rax
  call rt_str_from_int
  mov qword ptr [rbp-3800], rax
  lea rax, [rip + .Llit_4]
  mov qword ptr [rbp-3808], rax
  mov rax, [rbp-3736]
  mov qword ptr [rbp-3736], 0
  mov qword ptr [rbp-3816], rax
  lea rax, [rip + .Llit_6]
  mov qword ptr [rbp-3824], rax
  mov rdi, [rbp-3744]
  call rt_str_from_int
  mov qword ptr [rbp-3832], rax
  lea rax, [rip + .Llit_2]
  mov qword ptr [rbp-3840], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-3848], rax
  call rt_alloc32
  mov qword ptr [rbp-3856], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-3840]
  mov qword ptr [rbp-3840], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-3848]
  mov qword ptr [rbp-3848], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-3856], 0
  mov qword ptr [rbp-3864], rax
  call rt_alloc32
  mov qword ptr [rbp-3872], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-3832]
  mov qword ptr [rbp-3832], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-3864]
  mov qword ptr [rbp-3864], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-3872], 0
  mov qword ptr [rbp-3880], rax
  call rt_alloc32
  mov qword ptr [rbp-3888], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-3824]
  mov qword ptr [rbp-3824], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-3880]
  mov qword ptr [rbp-3880], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-3888], 0
  mov qword ptr [rbp-3896], rax
  call rt_alloc32
  mov qword ptr [rbp-3904], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-3816]
  mov qword ptr [rbp-3816], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-3896]
  mov qword ptr [rbp-3896], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-3904], 0
  mov qword ptr [rbp-3912], rax
  call rt_alloc32
  mov qword ptr [rbp-3920], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-3808]
  mov qword ptr [rbp-3808], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-3912]
  mov qword ptr [rbp-3912], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-3920], 0
  mov qword ptr [rbp-3928], rax
  call rt_alloc32
  mov qword ptr [rbp-3936], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-3800]
  mov qword ptr [rbp-3800], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-3928]
  mov qword ptr [rbp-3928], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-3936], 0
  mov qword ptr [rbp-3944], rax
  call rt_alloc32
  mov qword ptr [rbp-3952], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-3784]
  mov qword ptr [rbp-3784], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-3944]
  mov qword ptr [rbp-3944], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-3952], 0
  mov qword ptr [rbp-3960], rax
  call rt_alloc32
  mov qword ptr [rbp-3968], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-3776]
  mov qword ptr [rbp-3776], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-3960]
  mov qword ptr [rbp-3960], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-3968], 0
  mov qword ptr [rbp-3976], rax
  call rt_alloc32
  mov qword ptr [rbp-3984], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-3768]
  mov qword ptr [rbp-3768], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-3976]
  mov qword ptr [rbp-3976], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-3984], 0
  mov qword ptr [rbp-3992], rax
  call rt_alloc32
  mov qword ptr [rbp-4000], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-3760]
  mov qword ptr [rbp-3760], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-3992]
  mov qword ptr [rbp-3992], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-4000], 0
  jmp .L66
  .L65:
  call rt_trap_impossible
  .L66:
  .L64:
  .L62:
  .L60:
  .L56:
  .L54:
  .L52:
  .L50:
  .L48:
  .L46:
  .L44:
  .L42:
  .L40:
  .L38:
  .L34:
  .L32:
  .L30:
  .L28:
  .L26:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Vunac_x46_Core_x46_Canonical_x46_decRig
vuna_Vunac_x46_Core_x46_Canonical_x46_decRig:
  mov rax, 611
  mov [rip + rt_alloc_owner], rax
  push rbp
  mov rbp, rsp
  sub rsp, 272
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L67:
  mov rax, [rbp-16]
  test rax, rax
  jg .L68
  lea rax, [rip + rt_zero_ctor]
  jmp .L69
  .L68:
  mov rdi, [rbp-16]
  mov rsi, [rbp-24]
  call vuna_Vunac_x46_Base_x46_Encoding_x46_decTag
  mov qword ptr [rbp-40], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-48], rax
  cmp qword ptr [rbp-48], 1
  jne .L70
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov qword ptr [rbp-64], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-72], rax
  mov rax, [rdx+8]
  mov qword ptr [rbp-80], rax
  mov rax, [rbp-72]
  cmp rax, 3
  ja .L77
  lea r11, [rip + .L76]
  jmp qword ptr [r11+rax*8]
  .p2align 3
  .L76:
  .quad .L72
  .quad .L73
  .quad .L74
  .quad .L75
  .L72:
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-88], rax
  mov rax, [rbp-80]
  mov qword ptr [rbp-96], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-104], rax
  mov rax, [rbp-88]
  mov rdx, [rbp-104]
  mov qword ptr [rdx], rax
  mov rax, [rbp-96]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-112], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-120], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-112]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L78
  .L73:
  call rt_alloc16
  mov qword ptr [rbp-128], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov qword ptr [rbp-136], rdx
  mov rax, [rbp-80]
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
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-168], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-160]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L78
  .L74:
  call rt_alloc16
  mov qword ptr [rbp-176], rax
  mov rdx, rax
  mov qword ptr [rdx], 3
  mov qword ptr [rbp-184], rdx
  mov rax, [rbp-80]
  mov qword ptr [rbp-192], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-200], rax
  mov rax, [rbp-184]
  mov rdx, [rbp-200]
  mov qword ptr [rdx], rax
  mov rax, [rbp-192]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-208], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-216], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-208]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L78
  .L75:
  call rt_alloc16
  mov qword ptr [rbp-224], rax
  mov rdx, rax
  mov qword ptr [rdx], 2
  mov qword ptr [rbp-232], rdx
  mov rax, [rbp-80]
  mov qword ptr [rbp-240], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-248], rax
  mov rax, [rbp-232]
  mov rdx, [rbp-248]
  mov qword ptr [rdx], rax
  mov rax, [rbp-240]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-256], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-264], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-256]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L78
  .L77:
  lea rax, [rip + rt_zero_ctor]
  .L78:
  jmp .L71
  .L70:
  cmp qword ptr [rbp-48], 0
  jne .L79
  .L70x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L80
  .L79:
  call rt_trap_impossible
  .L80:
  .L71:
  .L69:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Core_x46_Canonical_x46_decBinder
vuna_Vunac_x46_Core_x46_Canonical_x46_decBinder:
  mov rax, 612
  mov [rip + rt_alloc_owner], rax
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 240
  mov qword ptr [rbp-8], 0
  mov rbx, rdi
  mov qword ptr [rbp-24], rsi
  .L81:
  test rbx, rbx
  jg .L82
  .L81x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L83
  .L82:
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-32], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-40], rax
  mov rdi, [rbp-32]
  mov rsi, rax
  call vuna_Vunac_x46_Base_x46_Encoding_x46_decStr
  mov qword ptr [rbp-56], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-64], rax
  cmp qword ptr [rbp-64], 1
  jne .L84
  mov rdx, [rbp-56]
  mov rax, [rdx+8]
  mov qword ptr [rbp-80], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-88], rax
  mov rax, [rdx+8]
  mov qword ptr [rbp-96], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-104], rax
  mov rax, [rbp-96]
  mov qword ptr [rbp-112], rax
  mov rdi, [rbp-104]
  mov rsi, rax
  call vuna_Vunac_x46_Core_x46_Canonical_x46_decRig
  mov qword ptr [rbp-128], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-136], rax
  cmp qword ptr [rbp-136], 1
  jne .L86
  mov rdx, [rbp-128]
  mov rax, [rdx+8]
  mov qword ptr [rbp-152], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-160], rax
  mov rax, [rdx+8]
  mov qword ptr [rbp-168], rax
  mov rax, [rbp-88]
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
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-200], rdx
  mov rax, [rbp-168]
  mov qword ptr [rbp-208], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-216], rax
  mov rax, [rbp-200]
  mov rdx, [rbp-216]
  mov qword ptr [rdx], rax
  mov rax, [rbp-208]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-224], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-232], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-224]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L87
  .L86:
  cmp qword ptr [rbp-136], 0
  jne .L88
  .L86x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L89
  .L88:
  call rt_trap_impossible
  .L89:
  .L87:
  jmp .L85
  .L84:
  cmp qword ptr [rbp-64], 0
  jne .L90
  .L84x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L91
  .L90:
  call rt_trap_impossible
  .L91:
  .L85:
  .L83:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Vunac_x46_Core_x46_Canonical_x46_decArg
vuna_Vunac_x46_Core_x46_Canonical_x46_decArg:
  mov rax, 613
  mov [rip + rt_alloc_owner], rax
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 240
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-240], 0
  mov qword ptr [rbp-144], 0
  mov qword ptr [rbp-120], 0
  mov qword ptr [rbp-72], 0
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-16], 0
  mov rbx, rdi
  mov qword ptr [rbp-24], rsi
  .L92:
  test rbx, rbx
  jg .L93
  .L92x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L94
  .L93:
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-32], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-40], rax
  mov rdi, [rbp-32]
  mov rsi, rax
  mov qword ptr [rbp-40], 0
  call vuna_Vunac_x46_Core_x46_Canonical_x46_decTerm
  mov qword ptr [rbp-56], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-64], rax
  cmp qword ptr [rbp-64], 1
  jne .L95
  mov rdx, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-80], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-88], rax
  mov qword ptr [rbp-80], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-96], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-104], rax
  mov rax, [rbp-96]
  mov qword ptr [rbp-96], 0
  mov qword ptr [rbp-112], rax
  mov rdi, [rbp-104]
  mov rsi, rax
  mov qword ptr [rbp-112], 0
  call vuna_Vunac_x46_Core_x46_Canonical_x46_decRig
  mov qword ptr [rbp-128], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-136], rax
  cmp qword ptr [rbp-136], 1
  jne .L97
  mov rdx, [rbp-128]
  mov qword ptr [rbp-128], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-152], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-160], rax
  mov qword ptr [rbp-152], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-168], rax
  mov rax, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov qword ptr [rbp-176], rax
  mov rax, [rbp-160]
  mov qword ptr [rbp-160], 0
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
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-192], 0
  mov qword ptr [rbp-200], rax
  mov rax, [rbp-168]
  mov qword ptr [rbp-168], 0
  mov qword ptr [rbp-208], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-216], rax
  mov rax, [rbp-200]
  mov qword ptr [rbp-200], 0
  mov rdx, [rbp-216]
  mov qword ptr [rdx], rax
  mov rax, [rbp-208]
  mov qword ptr [rbp-208], 0
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-216], 0
  mov qword ptr [rbp-224], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-232], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-224]
  mov qword ptr [rbp-224], 0
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-232], 0
  jmp .L98
  .L97:
  cmp qword ptr [rbp-136], 0
  jne .L99
  .L97x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L100
  .L99:
  call rt_trap_impossible
  .L100:
  .L98:
  jmp .L96
  .L95:
  cmp qword ptr [rbp-64], 0
  jne .L101
  .L95x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L102
  .L101:
  call rt_trap_impossible
  .L102:
  .L96:
  .L94:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Vunac_x46_Core_x46_Canonical_x46_decAlt
vuna_Vunac_x46_Core_x46_Canonical_x46_decAlt:
  mov rax, 614
  mov [rip + rt_alloc_owner], rax
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 336
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-336], 0
  mov qword ptr [rbp-216], 0
  mov qword ptr [rbp-192], 0
  mov qword ptr [rbp-144], 0
  mov qword ptr [rbp-120], 0
  mov qword ptr [rbp-72], 0
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-16], 0
  mov rbx, rdi
  mov qword ptr [rbp-24], rsi
  .L103:
  test rbx, rbx
  jg .L104
  .L103x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L105
  .L104:
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-32], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-40], rax
  mov rdi, [rbp-32]
  mov rsi, rax
  mov qword ptr [rbp-40], 0
  call vuna_Vunac_x46_Base_x46_Encoding_x46_decStr
  mov qword ptr [rbp-56], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-64], rax
  cmp qword ptr [rbp-64], 1
  jne .L106
  mov rdx, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-80], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-88], rax
  mov qword ptr [rbp-80], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-96], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-104], rax
  mov rax, [rbp-96]
  mov qword ptr [rbp-96], 0
  mov qword ptr [rbp-112], rax
  mov rdi, [rbp-104]
  mov rsi, rax
  mov qword ptr [rbp-112], 0
  call vuna_Vunac_x46_Base_x46_Encoding_x46_decList_x36_s9341
  mov qword ptr [rbp-128], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-136], rax
  cmp qword ptr [rbp-136], 1
  jne .L108
  mov rdx, [rbp-128]
  mov qword ptr [rbp-128], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-152], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-160], rax
  mov qword ptr [rbp-152], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-168], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-176], rax
  mov rax, [rbp-168]
  mov qword ptr [rbp-168], 0
  mov qword ptr [rbp-184], rax
  mov rdi, [rbp-176]
  mov rsi, rax
  mov qword ptr [rbp-184], 0
  call vuna_Vunac_x46_Core_x46_Canonical_x46_decTerm
  mov qword ptr [rbp-200], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-208], rax
  cmp qword ptr [rbp-208], 1
  jne .L110
  mov rdx, [rbp-200]
  mov qword ptr [rbp-200], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-224], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-232], rax
  mov qword ptr [rbp-224], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-240], rax
  mov rax, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov qword ptr [rbp-248], rax
  lea rax, [rip + vuna_static_vuna_gv_Vunac_x46_Core_x46_Term_x46_binderOfPair_1]
  mov qword ptr [rbp-256], rax
  mov rax, [rbp-160]
  mov qword ptr [rbp-160], 0
  mov qword ptr [rbp-264], rax
  mov rdi, [rbp-256]
  mov qword ptr [rbp-256], 0
  mov rsi, rax
  mov qword ptr [rbp-264], 0
  call vuna_Base_x46_Data_x46_List_x46_map
  mov qword ptr [rbp-272], rax
  mov rax, [rbp-232]
  mov qword ptr [rbp-232], 0
  mov qword ptr [rbp-280], rax
  call rt_alloc32
  mov qword ptr [rbp-288], rax
  mov rax, [rbp-248]
  mov qword ptr [rbp-248], 0
  mov rdx, [rbp-288]
  mov qword ptr [rdx], rax
  mov rax, [rbp-272]
  mov qword ptr [rbp-272], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-280]
  mov qword ptr [rbp-280], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-288], 0
  mov qword ptr [rbp-296], rax
  mov rax, [rbp-240]
  mov qword ptr [rbp-240], 0
  mov qword ptr [rbp-304], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-312], rax
  mov rax, [rbp-296]
  mov qword ptr [rbp-296], 0
  mov rdx, [rbp-312]
  mov qword ptr [rdx], rax
  mov rax, [rbp-304]
  mov qword ptr [rbp-304], 0
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-312], 0
  mov qword ptr [rbp-320], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-328], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-320]
  mov qword ptr [rbp-320], 0
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-328], 0
  jmp .L111
  .L110:
  cmp qword ptr [rbp-208], 0
  jne .L112
  .L110x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L113
  .L112:
  call rt_trap_impossible
  .L113:
  .L111:
  jmp .L109
  .L108:
  cmp qword ptr [rbp-136], 0
  jne .L114
  .L108x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L115
  .L114:
  call rt_trap_impossible
  .L115:
  .L109:
  jmp .L107
  .L106:
  cmp qword ptr [rbp-64], 0
  jne .L116
  .L106x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L117
  .L116:
  call rt_trap_impossible
  .L117:
  .L107:
  .L105:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Vunac_x46_Core_x46_Canonical_x46_decTerm
vuna_Vunac_x46_Core_x46_Canonical_x46_decTerm:
  mov rax, 615
  mov [rip + rt_alloc_owner], rax
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 4384
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-4304], 0
  mov qword ptr [rbp-4280], 0
  mov qword ptr [rbp-4168], 0
  mov qword ptr [rbp-4144], 0
  mov qword ptr [rbp-4096], 0
  mov qword ptr [rbp-4072], 0
  mov qword ptr [rbp-3968], 0
  mov qword ptr [rbp-3944], 0
  mov qword ptr [rbp-3824], 0
  mov qword ptr [rbp-3800], 0
  mov qword ptr [rbp-3752], 0
  mov qword ptr [rbp-3728], 0
  mov qword ptr [rbp-3680], 0
  mov qword ptr [rbp-3656], 0
  mov qword ptr [rbp-3552], 0
  mov qword ptr [rbp-3528], 0
  mov qword ptr [rbp-3424], 0
  mov qword ptr [rbp-3400], 0
  mov qword ptr [rbp-3296], 0
  mov qword ptr [rbp-3272], 0
  mov qword ptr [rbp-3136], 0
  mov qword ptr [rbp-3112], 0
  mov qword ptr [rbp-3064], 0
  mov qword ptr [rbp-3040], 0
  mov qword ptr [rbp-2992], 0
  mov qword ptr [rbp-2968], 0
  mov qword ptr [rbp-2920], 0
  mov qword ptr [rbp-2896], 0
  mov qword ptr [rbp-2848], 0
  mov qword ptr [rbp-2824], 0
  mov qword ptr [rbp-2688], 0
  mov qword ptr [rbp-2664], 0
  mov qword ptr [rbp-2616], 0
  mov qword ptr [rbp-2592], 0
  mov qword ptr [rbp-2544], 0
  mov qword ptr [rbp-2520], 0
  mov qword ptr [rbp-2472], 0
  mov qword ptr [rbp-2448], 0
  mov qword ptr [rbp-2400], 0
  mov qword ptr [rbp-2376], 0
  mov qword ptr [rbp-2264], 0
  mov qword ptr [rbp-2240], 0
  mov qword ptr [rbp-2192], 0
  mov qword ptr [rbp-2168], 0
  mov qword ptr [rbp-2056], 0
  mov qword ptr [rbp-2032], 0
  mov qword ptr [rbp-1984], 0
  mov qword ptr [rbp-1960], 0
  mov qword ptr [rbp-1848], 0
  mov qword ptr [rbp-1824], 0
  mov qword ptr [rbp-1776], 0
  mov qword ptr [rbp-1752], 0
  mov qword ptr [rbp-1624], 0
  mov qword ptr [rbp-1600], 0
  mov qword ptr [rbp-1552], 0
  mov qword ptr [rbp-1528], 0
  mov qword ptr [rbp-1480], 0
  mov qword ptr [rbp-1456], 0
  mov qword ptr [rbp-1320], 0
  mov qword ptr [rbp-1296], 0
  mov qword ptr [rbp-1248], 0
  mov qword ptr [rbp-1224], 0
  mov qword ptr [rbp-1176], 0
  mov qword ptr [rbp-1152], 0
  mov qword ptr [rbp-1016], 0
  mov qword ptr [rbp-992], 0
  mov qword ptr [rbp-944], 0
  mov qword ptr [rbp-920], 0
  mov qword ptr [rbp-872], 0
  mov qword ptr [rbp-848], 0
  mov qword ptr [rbp-800], 0
  mov qword ptr [rbp-776], 0
  mov qword ptr [rbp-728], 0
  mov qword ptr [rbp-704], 0
  mov qword ptr [rbp-600], 0
  mov qword ptr [rbp-576], 0
  mov qword ptr [rbp-472], 0
  mov qword ptr [rbp-448], 0
  mov qword ptr [rbp-344], 0
  mov qword ptr [rbp-320], 0
  mov qword ptr [rbp-200], 0
  mov qword ptr [rbp-176], 0
  mov qword ptr [rbp-128], 0
  mov qword ptr [rbp-104], 0
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-16], 0
  mov rbx, rdi
  mov qword ptr [rbp-24], rsi
  .L118:
  test rbx, rbx
  jg .L119
  .L118x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L120
  .L119:
  mov rdi, rbx
  mov rsi, [rbp-24]
  mov qword ptr [rbp-24], 0
  call vuna_Vunac_x46_Base_x46_Encoding_x46_decTag
  mov qword ptr [rbp-40], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-48], rax
  cmp qword ptr [rbp-48], 1
  jne .L121
  mov rdx, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-64], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-72], rax
  mov qword ptr [rbp-64], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-80], rax
  mov rax, [rbp-72]
  mov qword ptr [rbp-72], 0
  cmp rax, 18
  ja .L143
  lea r11, [rip + .L142]
  jmp qword ptr [r11+rax*8]
  .p2align 3
  .L142:
  .quad .L123
  .quad .L124
  .quad .L125
  .quad .L126
  .quad .L127
  .quad .L128
  .quad .L129
  .quad .L130
  .quad .L131
  .quad .L132
  .quad .L133
  .quad .L134
  .quad .L135
  .quad .L136
  .quad .L137
  .quad .L138
  .quad .L139
  .quad .L140
  .quad .L141
  .L123:
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-88], rax
  mov rax, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov qword ptr [rbp-96], rax
  mov rdi, [rbp-88]
  mov rsi, rax
  mov qword ptr [rbp-96], 0
  call vuna_Vunac_x46_Base_x46_Encoding_x46_decStr
  mov qword ptr [rbp-112], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-120], rax
  cmp qword ptr [rbp-120], 1
  jne .L145
  mov rdx, [rbp-112]
  mov qword ptr [rbp-112], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-136], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-144], rax
  mov qword ptr [rbp-136], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-152], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-160], rax
  mov rax, [rbp-152]
  mov qword ptr [rbp-152], 0
  mov qword ptr [rbp-168], rax
  mov rdi, [rbp-160]
  mov rsi, rax
  mov qword ptr [rbp-168], 0
  call vuna_Vunac_x46_Base_x46_Encoding_x46_decInt
  mov qword ptr [rbp-184], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-192], rax
  cmp qword ptr [rbp-192], 1
  jne .L147
  mov rdx, [rbp-184]
  mov qword ptr [rbp-184], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-208], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-216], rax
  mov qword ptr [rbp-208], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-224], rax
  mov rax, [rbp-144]
  mov qword ptr [rbp-144], 0
  mov qword ptr [rbp-232], rax
  mov rax, [rbp-216]
  mov qword ptr [rbp-216], 0
  mov qword ptr [rbp-240], rax
  mov rax, [rip + rt_caf_Vunac_x46_Core_x46_Canonical_x46_noSpan]
  mov qword ptr [rbp-248], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-256], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-232]
  mov qword ptr [rbp-232], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-240]
  mov qword ptr [rbp-240], 0
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-248]
  mov qword ptr [rbp-248], 0
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  mov qword ptr [rbp-256], 0
  mov qword ptr [rbp-264], rax
  mov rax, [rbp-224]
  mov qword ptr [rbp-224], 0
  mov qword ptr [rbp-272], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-280], rax
  mov rax, [rbp-264]
  mov qword ptr [rbp-264], 0
  mov rdx, [rbp-280]
  mov qword ptr [rdx], rax
  mov rax, [rbp-272]
  mov qword ptr [rbp-272], 0
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-280], 0
  mov qword ptr [rbp-288], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-296], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-288]
  mov qword ptr [rbp-288], 0
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-296], 0
  jmp .L148
  .L147:
  cmp qword ptr [rbp-192], 0
  jne .L149
  .L147x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L150
  .L149:
  call rt_trap_impossible
  .L150:
  .L148:
  jmp .L146
  .L145:
  cmp qword ptr [rbp-120], 0
  jne .L151
  .L145x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L152
  .L151:
  call rt_trap_impossible
  .L152:
  .L146:
  jmp .L144
  .L124:
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-304], rax
  mov rax, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov qword ptr [rbp-312], rax
  mov rdi, [rbp-304]
  mov rsi, rax
  mov qword ptr [rbp-312], 0
  call vuna_Vunac_x46_Base_x46_Encoding_x46_decInt
  mov qword ptr [rbp-328], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-336], rax
  cmp qword ptr [rbp-336], 1
  jne .L153
  mov rdx, [rbp-328]
  mov qword ptr [rbp-328], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-352], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-360], rax
  mov qword ptr [rbp-352], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-368], rax
  mov rax, [rbp-360]
  mov qword ptr [rbp-360], 0
  mov qword ptr [rbp-376], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-384], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-376]
  mov qword ptr [rbp-376], 0
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-384], 0
  mov qword ptr [rbp-392], rax
  mov rax, [rbp-368]
  mov qword ptr [rbp-368], 0
  mov qword ptr [rbp-400], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-408], rax
  mov rax, [rbp-392]
  mov qword ptr [rbp-392], 0
  mov rdx, [rbp-408]
  mov qword ptr [rdx], rax
  mov rax, [rbp-400]
  mov qword ptr [rbp-400], 0
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-408], 0
  mov qword ptr [rbp-416], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-424], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-416]
  mov qword ptr [rbp-416], 0
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-424], 0
  jmp .L154
  .L153:
  cmp qword ptr [rbp-336], 0
  jne .L155
  .L153x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L156
  .L155:
  call rt_trap_impossible
  .L156:
  .L154:
  jmp .L144
  .L125:
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-432], rax
  mov rax, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov qword ptr [rbp-440], rax
  mov rdi, [rbp-432]
  mov rsi, rax
  mov qword ptr [rbp-440], 0
  call vuna_Vunac_x46_Base_x46_Encoding_x46_decStr
  mov qword ptr [rbp-456], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-464], rax
  cmp qword ptr [rbp-464], 1
  jne .L157
  mov rdx, [rbp-456]
  mov qword ptr [rbp-456], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-480], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-488], rax
  mov qword ptr [rbp-480], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-496], rax
  mov rax, [rbp-488]
  mov qword ptr [rbp-488], 0
  mov qword ptr [rbp-504], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-512], rax
  mov rdx, rax
  mov qword ptr [rdx], 2
  mov rax, [rbp-504]
  mov qword ptr [rbp-504], 0
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-512], 0
  mov qword ptr [rbp-520], rax
  mov rax, [rbp-496]
  mov qword ptr [rbp-496], 0
  mov qword ptr [rbp-528], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-536], rax
  mov rax, [rbp-520]
  mov qword ptr [rbp-520], 0
  mov rdx, [rbp-536]
  mov qword ptr [rdx], rax
  mov rax, [rbp-528]
  mov qword ptr [rbp-528], 0
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-536], 0
  mov qword ptr [rbp-544], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-552], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-544]
  mov qword ptr [rbp-544], 0
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-552], 0
  jmp .L158
  .L157:
  cmp qword ptr [rbp-464], 0
  jne .L159
  .L157x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L160
  .L159:
  call rt_trap_impossible
  .L160:
  .L158:
  jmp .L144
  .L126:
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-560], rax
  mov rax, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov qword ptr [rbp-568], rax
  mov rdi, [rbp-560]
  mov rsi, rax
  mov qword ptr [rbp-568], 0
  call vuna_Vunac_x46_Base_x46_Encoding_x46_decInt
  mov qword ptr [rbp-584], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-592], rax
  cmp qword ptr [rbp-592], 1
  jne .L161
  mov rdx, [rbp-584]
  mov qword ptr [rbp-584], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-608], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-616], rax
  mov qword ptr [rbp-608], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-624], rax
  mov rax, [rbp-616]
  mov qword ptr [rbp-616], 0
  mov qword ptr [rbp-632], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-640], rax
  mov rdx, rax
  mov qword ptr [rdx], 3
  mov rax, [rbp-632]
  mov qword ptr [rbp-632], 0
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-640], 0
  mov qword ptr [rbp-648], rax
  mov rax, [rbp-624]
  mov qword ptr [rbp-624], 0
  mov qword ptr [rbp-656], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-664], rax
  mov rax, [rbp-648]
  mov qword ptr [rbp-648], 0
  mov rdx, [rbp-664]
  mov qword ptr [rdx], rax
  mov rax, [rbp-656]
  mov qword ptr [rbp-656], 0
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-664], 0
  mov qword ptr [rbp-672], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-680], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-672]
  mov qword ptr [rbp-672], 0
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-680], 0
  jmp .L162
  .L161:
  cmp qword ptr [rbp-592], 0
  jne .L163
  .L161x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L164
  .L163:
  call rt_trap_impossible
  .L164:
  .L162:
  jmp .L144
  .L127:
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-688], rax
  mov rax, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov qword ptr [rbp-696], rax
  mov rdi, [rbp-688]
  mov rsi, rax
  mov qword ptr [rbp-696], 0
  call vuna_Vunac_x46_Base_x46_Encoding_x46_decStr
  mov qword ptr [rbp-712], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-720], rax
  cmp qword ptr [rbp-720], 1
  jne .L165
  mov rdx, [rbp-712]
  mov qword ptr [rbp-712], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-736], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-744], rax
  mov qword ptr [rbp-736], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-752], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-760], rax
  mov rax, [rbp-752]
  mov qword ptr [rbp-752], 0
  mov qword ptr [rbp-768], rax
  mov rdi, [rbp-760]
  mov rsi, rax
  mov qword ptr [rbp-768], 0
  call vuna_Vunac_x46_Base_x46_Encoding_x46_decBool
  mov qword ptr [rbp-784], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-792], rax
  cmp qword ptr [rbp-792], 1
  jne .L167
  mov rdx, [rbp-784]
  mov qword ptr [rbp-784], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-808], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-816], rax
  mov qword ptr [rbp-808], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-824], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-832], rax
  mov rax, [rbp-824]
  mov qword ptr [rbp-824], 0
  mov qword ptr [rbp-840], rax
  mov rdi, [rbp-832]
  mov rsi, rax
  mov qword ptr [rbp-840], 0
  call vuna_Vunac_x46_Core_x46_Canonical_x46_decRig
  mov qword ptr [rbp-856], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-864], rax
  cmp qword ptr [rbp-864], 1
  jne .L169
  mov rdx, [rbp-856]
  mov qword ptr [rbp-856], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-880], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-888], rax
  mov qword ptr [rbp-880], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-896], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-904], rax
  mov rax, [rbp-896]
  mov qword ptr [rbp-896], 0
  mov qword ptr [rbp-912], rax
  mov rdi, [rbp-904]
  mov rsi, rax
  mov qword ptr [rbp-912], 0
  call vuna_Vunac_x46_Core_x46_Canonical_x46_decTerm
  mov qword ptr [rbp-928], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-936], rax
  cmp qword ptr [rbp-936], 1
  jne .L171
  mov rdx, [rbp-928]
  mov qword ptr [rbp-928], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-952], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-960], rax
  mov qword ptr [rbp-952], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-968], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-976], rax
  mov rax, [rbp-968]
  mov qword ptr [rbp-968], 0
  mov qword ptr [rbp-984], rax
  mov rdi, [rbp-976]
  mov rsi, rax
  mov qword ptr [rbp-984], 0
  call vuna_Vunac_x46_Core_x46_Canonical_x46_decTerm
  mov qword ptr [rbp-1000], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-1008], rax
  cmp qword ptr [rbp-1008], 1
  jne .L173
  mov rdx, [rbp-1000]
  mov qword ptr [rbp-1000], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-1024], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-1032], rax
  mov qword ptr [rbp-1024], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-1040], rax
  mov rax, [rbp-744]
  mov qword ptr [rbp-744], 0
  mov qword ptr [rbp-1048], rax
  mov rax, [rbp-816]
  mov qword ptr [rbp-816], 0
  mov qword ptr [rbp-1056], rax
  mov rax, [rbp-888]
  mov qword ptr [rbp-888], 0
  mov qword ptr [rbp-1064], rax
  mov rax, [rbp-960]
  mov qword ptr [rbp-960], 0
  mov qword ptr [rbp-1072], rax
  mov rax, [rbp-1032]
  mov qword ptr [rbp-1032], 0
  mov qword ptr [rbp-1080], rax
  mov rdi, 48
  call rt_alloc_fast
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-1088], rax
  mov rdx, rax
  mov qword ptr [rdx], 4
  mov rax, [rbp-1048]
  mov qword ptr [rbp-1048], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1056]
  mov qword ptr [rbp-1056], 0
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-1064]
  mov qword ptr [rbp-1064], 0
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-1072]
  mov qword ptr [rbp-1072], 0
  mov qword ptr [rdx+32], rax
  mov rax, [rbp-1080]
  mov qword ptr [rbp-1080], 0
  mov qword ptr [rdx+40], rax
  mov rax, rdx
  mov qword ptr [rbp-1088], 0
  mov qword ptr [rbp-1096], rax
  mov rax, [rbp-1040]
  mov qword ptr [rbp-1040], 0
  mov qword ptr [rbp-1104], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1112], rax
  mov rax, [rbp-1096]
  mov qword ptr [rbp-1096], 0
  mov rdx, [rbp-1112]
  mov qword ptr [rdx], rax
  mov rax, [rbp-1104]
  mov qword ptr [rbp-1104], 0
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-1112], 0
  mov qword ptr [rbp-1120], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1128], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1120]
  mov qword ptr [rbp-1120], 0
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-1128], 0
  jmp .L174
  .L173:
  cmp qword ptr [rbp-1008], 0
  jne .L175
  .L173x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L176
  .L175:
  call rt_trap_impossible
  .L176:
  .L174:
  jmp .L172
  .L171:
  cmp qword ptr [rbp-936], 0
  jne .L177
  .L171x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L178
  .L177:
  call rt_trap_impossible
  .L178:
  .L172:
  jmp .L170
  .L169:
  cmp qword ptr [rbp-864], 0
  jne .L179
  .L169x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L180
  .L179:
  call rt_trap_impossible
  .L180:
  .L170:
  jmp .L168
  .L167:
  cmp qword ptr [rbp-792], 0
  jne .L181
  .L167x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L182
  .L181:
  call rt_trap_impossible
  .L182:
  .L168:
  jmp .L166
  .L165:
  cmp qword ptr [rbp-720], 0
  jne .L183
  .L165x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L184
  .L183:
  call rt_trap_impossible
  .L184:
  .L166:
  jmp .L144
  .L128:
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-1136], rax
  mov rax, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov qword ptr [rbp-1144], rax
  mov rdi, [rbp-1136]
  mov rsi, rax
  mov qword ptr [rbp-1144], 0
  call vuna_Vunac_x46_Base_x46_Encoding_x46_decStr
  mov qword ptr [rbp-1160], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-1168], rax
  cmp qword ptr [rbp-1168], 1
  jne .L185
  mov rdx, [rbp-1160]
  mov qword ptr [rbp-1160], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-1184], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-1192], rax
  mov qword ptr [rbp-1184], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-1200], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-1208], rax
  mov rax, [rbp-1200]
  mov qword ptr [rbp-1200], 0
  mov qword ptr [rbp-1216], rax
  mov rdi, [rbp-1208]
  mov rsi, rax
  mov qword ptr [rbp-1216], 0
  call vuna_Vunac_x46_Core_x46_Canonical_x46_decRig
  mov qword ptr [rbp-1232], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-1240], rax
  cmp qword ptr [rbp-1240], 1
  jne .L187
  mov rdx, [rbp-1232]
  mov qword ptr [rbp-1232], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-1256], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-1264], rax
  mov qword ptr [rbp-1256], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-1272], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-1280], rax
  mov rax, [rbp-1272]
  mov qword ptr [rbp-1272], 0
  mov qword ptr [rbp-1288], rax
  mov rdi, [rbp-1280]
  mov rsi, rax
  mov qword ptr [rbp-1288], 0
  call vuna_Vunac_x46_Core_x46_Canonical_x46_decTerm
  mov qword ptr [rbp-1304], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-1312], rax
  cmp qword ptr [rbp-1312], 1
  jne .L189
  mov rdx, [rbp-1304]
  mov qword ptr [rbp-1304], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-1328], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-1336], rax
  mov qword ptr [rbp-1328], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-1344], rax
  mov rax, [rbp-1192]
  mov qword ptr [rbp-1192], 0
  mov qword ptr [rbp-1352], rax
  mov rax, [rbp-1264]
  mov qword ptr [rbp-1264], 0
  mov qword ptr [rbp-1360], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-1368], rax
  mov rax, [rip + rt_caf_Vunac_x46_Core_x46_Canonical_x46_noSpan]
  mov qword ptr [rbp-1376], rax
  mov rax, [rbp-1336]
  mov qword ptr [rbp-1336], 0
  mov qword ptr [rbp-1384], rax
  mov rdi, 48
  call rt_alloc_fast
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-1392], rax
  mov rdx, rax
  mov qword ptr [rdx], 5
  mov rax, [rbp-1352]
  mov qword ptr [rbp-1352], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1360]
  mov qword ptr [rbp-1360], 0
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-1368]
  mov qword ptr [rbp-1368], 0
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-1376]
  mov qword ptr [rbp-1376], 0
  mov qword ptr [rdx+32], rax
  mov rax, [rbp-1384]
  mov qword ptr [rbp-1384], 0
  mov qword ptr [rdx+40], rax
  mov rax, rdx
  mov qword ptr [rbp-1392], 0
  mov qword ptr [rbp-1400], rax
  mov rax, [rbp-1344]
  mov qword ptr [rbp-1344], 0
  mov qword ptr [rbp-1408], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1416], rax
  mov rax, [rbp-1400]
  mov qword ptr [rbp-1400], 0
  mov rdx, [rbp-1416]
  mov qword ptr [rdx], rax
  mov rax, [rbp-1408]
  mov qword ptr [rbp-1408], 0
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-1416], 0
  mov qword ptr [rbp-1424], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1432], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1424]
  mov qword ptr [rbp-1424], 0
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-1432], 0
  jmp .L190
  .L189:
  cmp qword ptr [rbp-1312], 0
  jne .L191
  .L189x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L192
  .L191:
  call rt_trap_impossible
  .L192:
  .L190:
  jmp .L188
  .L187:
  cmp qword ptr [rbp-1240], 0
  jne .L193
  .L187x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L194
  .L193:
  call rt_trap_impossible
  .L194:
  .L188:
  jmp .L186
  .L185:
  cmp qword ptr [rbp-1168], 0
  jne .L195
  .L185x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L196
  .L195:
  call rt_trap_impossible
  .L196:
  .L186:
  jmp .L144
  .L129:
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-1440], rax
  mov rax, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov qword ptr [rbp-1448], rax
  mov rdi, [rbp-1440]
  mov rsi, rax
  mov qword ptr [rbp-1448], 0
  call vuna_Vunac_x46_Core_x46_Canonical_x46_decTerm
  mov qword ptr [rbp-1464], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-1472], rax
  cmp qword ptr [rbp-1472], 1
  jne .L197
  mov rdx, [rbp-1464]
  mov qword ptr [rbp-1464], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-1488], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-1496], rax
  mov qword ptr [rbp-1488], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-1504], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-1512], rax
  mov rax, [rbp-1504]
  mov qword ptr [rbp-1504], 0
  mov qword ptr [rbp-1520], rax
  mov rdi, [rbp-1512]
  mov rsi, rax
  mov qword ptr [rbp-1520], 0
  call vuna_Vunac_x46_Core_x46_Canonical_x46_decTerm
  mov qword ptr [rbp-1536], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-1544], rax
  cmp qword ptr [rbp-1544], 1
  jne .L199
  mov rdx, [rbp-1536]
  mov qword ptr [rbp-1536], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-1560], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-1568], rax
  mov qword ptr [rbp-1560], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-1576], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-1584], rax
  mov rax, [rbp-1576]
  mov qword ptr [rbp-1576], 0
  mov qword ptr [rbp-1592], rax
  mov rdi, [rbp-1584]
  mov rsi, rax
  mov qword ptr [rbp-1592], 0
  call vuna_Vunac_x46_Core_x46_Canonical_x46_decRig
  mov qword ptr [rbp-1608], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-1616], rax
  cmp qword ptr [rbp-1616], 1
  jne .L201
  mov rdx, [rbp-1608]
  mov qword ptr [rbp-1608], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-1632], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-1640], rax
  mov qword ptr [rbp-1632], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-1648], rax
  mov rax, [rbp-1496]
  mov qword ptr [rbp-1496], 0
  mov qword ptr [rbp-1656], rax
  mov rax, [rbp-1568]
  mov qword ptr [rbp-1568], 0
  mov qword ptr [rbp-1664], rax
  mov rax, [rbp-1640]
  mov qword ptr [rbp-1640], 0
  mov qword ptr [rbp-1672], rax
  mov rax, [rip + rt_caf_Vunac_x46_Core_x46_Canonical_x46_noSpan]
  mov qword ptr [rbp-1680], rax
  mov rdi, 40
  call rt_alloc_fast
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-1688], rax
  mov rdx, rax
  mov qword ptr [rdx], 6
  mov rax, [rbp-1656]
  mov qword ptr [rbp-1656], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1664]
  mov qword ptr [rbp-1664], 0
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-1672]
  mov qword ptr [rbp-1672], 0
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-1680]
  mov qword ptr [rbp-1680], 0
  mov qword ptr [rdx+32], rax
  mov rax, rdx
  mov qword ptr [rbp-1688], 0
  mov qword ptr [rbp-1696], rax
  mov rax, [rbp-1648]
  mov qword ptr [rbp-1648], 0
  mov qword ptr [rbp-1704], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1712], rax
  mov rax, [rbp-1696]
  mov qword ptr [rbp-1696], 0
  mov rdx, [rbp-1712]
  mov qword ptr [rdx], rax
  mov rax, [rbp-1704]
  mov qword ptr [rbp-1704], 0
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-1712], 0
  mov qword ptr [rbp-1720], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1728], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1720]
  mov qword ptr [rbp-1720], 0
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-1728], 0
  jmp .L202
  .L201:
  cmp qword ptr [rbp-1616], 0
  jne .L203
  .L201x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L204
  .L203:
  call rt_trap_impossible
  .L204:
  .L202:
  jmp .L200
  .L199:
  cmp qword ptr [rbp-1544], 0
  jne .L205
  .L199x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L206
  .L205:
  call rt_trap_impossible
  .L206:
  .L200:
  jmp .L198
  .L197:
  cmp qword ptr [rbp-1472], 0
  jne .L207
  .L197x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L208
  .L207:
  call rt_trap_impossible
  .L208:
  .L198:
  jmp .L144
  .L130:
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-1736], rax
  mov rax, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov qword ptr [rbp-1744], rax
  mov rdi, [rbp-1736]
  mov rsi, rax
  mov qword ptr [rbp-1744], 0
  call vuna_Vunac_x46_Base_x46_Encoding_x46_decStr
  mov qword ptr [rbp-1760], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-1768], rax
  cmp qword ptr [rbp-1768], 1
  jne .L209
  mov rdx, [rbp-1760]
  mov qword ptr [rbp-1760], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-1784], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-1792], rax
  mov qword ptr [rbp-1784], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-1800], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-1808], rax
  mov rax, [rbp-1800]
  mov qword ptr [rbp-1800], 0
  mov qword ptr [rbp-1816], rax
  mov rdi, [rbp-1808]
  mov rsi, rax
  mov qword ptr [rbp-1816], 0
  call vuna_Vunac_x46_Base_x46_Encoding_x46_decList_x36_s9342
  mov qword ptr [rbp-1832], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-1840], rax
  cmp qword ptr [rbp-1840], 1
  jne .L211
  mov rdx, [rbp-1832]
  mov qword ptr [rbp-1832], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-1856], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-1864], rax
  mov qword ptr [rbp-1856], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-1872], rax
  mov rax, [rbp-1792]
  mov qword ptr [rbp-1792], 0
  mov qword ptr [rbp-1880], rax
  mov rax, [rbp-1864]
  mov qword ptr [rbp-1864], 0
  mov qword ptr [rbp-1888], rax
  call rt_alloc32
  mov qword ptr [rbp-1896], rax
  mov rdx, rax
  mov qword ptr [rdx], 7
  mov rax, [rbp-1880]
  mov qword ptr [rbp-1880], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1888]
  mov qword ptr [rbp-1888], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-1896], 0
  mov qword ptr [rbp-1904], rax
  mov rax, [rbp-1872]
  mov qword ptr [rbp-1872], 0
  mov qword ptr [rbp-1912], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1920], rax
  mov rax, [rbp-1904]
  mov qword ptr [rbp-1904], 0
  mov rdx, [rbp-1920]
  mov qword ptr [rdx], rax
  mov rax, [rbp-1912]
  mov qword ptr [rbp-1912], 0
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-1920], 0
  mov qword ptr [rbp-1928], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1936], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1928]
  mov qword ptr [rbp-1928], 0
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-1936], 0
  jmp .L212
  .L211:
  cmp qword ptr [rbp-1840], 0
  jne .L213
  .L211x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L214
  .L213:
  call rt_trap_impossible
  .L214:
  .L212:
  jmp .L210
  .L209:
  cmp qword ptr [rbp-1768], 0
  jne .L215
  .L209x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L216
  .L215:
  call rt_trap_impossible
  .L216:
  .L210:
  jmp .L144
  .L131:
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-1944], rax
  mov rax, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov qword ptr [rbp-1952], rax
  mov rdi, [rbp-1944]
  mov rsi, rax
  mov qword ptr [rbp-1952], 0
  call vuna_Vunac_x46_Base_x46_Encoding_x46_decStr
  mov qword ptr [rbp-1968], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-1976], rax
  cmp qword ptr [rbp-1976], 1
  jne .L217
  mov rdx, [rbp-1968]
  mov qword ptr [rbp-1968], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-1992], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-2000], rax
  mov qword ptr [rbp-1992], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-2008], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-2016], rax
  mov rax, [rbp-2008]
  mov qword ptr [rbp-2008], 0
  mov qword ptr [rbp-2024], rax
  mov rdi, [rbp-2016]
  mov rsi, rax
  mov qword ptr [rbp-2024], 0
  call vuna_Vunac_x46_Base_x46_Encoding_x46_decList_x36_s9342
  mov qword ptr [rbp-2040], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-2048], rax
  cmp qword ptr [rbp-2048], 1
  jne .L219
  mov rdx, [rbp-2040]
  mov qword ptr [rbp-2040], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-2064], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-2072], rax
  mov qword ptr [rbp-2064], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-2080], rax
  mov rax, [rbp-2000]
  mov qword ptr [rbp-2000], 0
  mov qword ptr [rbp-2088], rax
  mov rax, [rbp-2072]
  mov qword ptr [rbp-2072], 0
  mov qword ptr [rbp-2096], rax
  call rt_alloc32
  mov qword ptr [rbp-2104], rax
  mov rdx, rax
  mov qword ptr [rdx], 8
  mov rax, [rbp-2088]
  mov qword ptr [rbp-2088], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-2096]
  mov qword ptr [rbp-2096], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-2104], 0
  mov qword ptr [rbp-2112], rax
  mov rax, [rbp-2080]
  mov qword ptr [rbp-2080], 0
  mov qword ptr [rbp-2120], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-2128], rax
  mov rax, [rbp-2112]
  mov qword ptr [rbp-2112], 0
  mov rdx, [rbp-2128]
  mov qword ptr [rdx], rax
  mov rax, [rbp-2120]
  mov qword ptr [rbp-2120], 0
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-2128], 0
  mov qword ptr [rbp-2136], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-2144], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-2136]
  mov qword ptr [rbp-2136], 0
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-2144], 0
  jmp .L220
  .L219:
  cmp qword ptr [rbp-2048], 0
  jne .L221
  .L219x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L222
  .L221:
  call rt_trap_impossible
  .L222:
  .L220:
  jmp .L218
  .L217:
  cmp qword ptr [rbp-1976], 0
  jne .L223
  .L217x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L224
  .L223:
  call rt_trap_impossible
  .L224:
  .L218:
  jmp .L144
  .L132:
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-2152], rax
  mov rax, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov qword ptr [rbp-2160], rax
  mov rdi, [rbp-2152]
  mov rsi, rax
  mov qword ptr [rbp-2160], 0
  call vuna_Vunac_x46_Core_x46_Canonical_x46_decTerm
  mov qword ptr [rbp-2176], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-2184], rax
  cmp qword ptr [rbp-2184], 1
  jne .L225
  mov rdx, [rbp-2176]
  mov qword ptr [rbp-2176], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-2200], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-2208], rax
  mov qword ptr [rbp-2200], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-2216], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-2224], rax
  mov rax, [rbp-2216]
  mov qword ptr [rbp-2216], 0
  mov qword ptr [rbp-2232], rax
  mov rdi, [rbp-2224]
  mov rsi, rax
  mov qword ptr [rbp-2232], 0
  call vuna_Vunac_x46_Base_x46_Encoding_x46_decList_x36_s9343
  mov qword ptr [rbp-2248], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-2256], rax
  cmp qword ptr [rbp-2256], 1
  jne .L227
  mov rdx, [rbp-2248]
  mov qword ptr [rbp-2248], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-2272], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-2280], rax
  mov qword ptr [rbp-2272], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-2288], rax
  mov rax, [rbp-2208]
  mov qword ptr [rbp-2208], 0
  mov qword ptr [rbp-2296], rax
  mov rax, [rbp-2280]
  mov qword ptr [rbp-2280], 0
  mov qword ptr [rbp-2304], rax
  call rt_alloc32
  mov qword ptr [rbp-2312], rax
  mov rdx, rax
  mov qword ptr [rdx], 9
  mov rax, [rbp-2296]
  mov qword ptr [rbp-2296], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-2304]
  mov qword ptr [rbp-2304], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-2312], 0
  mov qword ptr [rbp-2320], rax
  mov rax, [rbp-2288]
  mov qword ptr [rbp-2288], 0
  mov qword ptr [rbp-2328], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-2336], rax
  mov rax, [rbp-2320]
  mov qword ptr [rbp-2320], 0
  mov rdx, [rbp-2336]
  mov qword ptr [rdx], rax
  mov rax, [rbp-2328]
  mov qword ptr [rbp-2328], 0
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-2336], 0
  mov qword ptr [rbp-2344], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-2352], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-2344]
  mov qword ptr [rbp-2344], 0
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-2352], 0
  jmp .L228
  .L227:
  cmp qword ptr [rbp-2256], 0
  jne .L229
  .L227x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L230
  .L229:
  call rt_trap_impossible
  .L230:
  .L228:
  jmp .L226
  .L225:
  cmp qword ptr [rbp-2184], 0
  jne .L231
  .L225x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L232
  .L231:
  call rt_trap_impossible
  .L232:
  .L226:
  jmp .L144
  .L133:
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-2360], rax
  mov rax, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov qword ptr [rbp-2368], rax
  mov rdi, [rbp-2360]
  mov rsi, rax
  mov qword ptr [rbp-2368], 0
  call vuna_Vunac_x46_Core_x46_Canonical_x46_decTerm
  mov qword ptr [rbp-2384], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-2392], rax
  cmp qword ptr [rbp-2392], 1
  jne .L233
  mov rdx, [rbp-2384]
  mov qword ptr [rbp-2384], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-2408], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-2416], rax
  mov qword ptr [rbp-2408], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-2424], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-2432], rax
  mov rax, [rbp-2424]
  mov qword ptr [rbp-2424], 0
  mov qword ptr [rbp-2440], rax
  mov rdi, [rbp-2432]
  mov rsi, rax
  mov qword ptr [rbp-2440], 0
  call vuna_Vunac_x46_Base_x46_Encoding_x46_decStr
  mov qword ptr [rbp-2456], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-2464], rax
  cmp qword ptr [rbp-2464], 1
  jne .L235
  mov rdx, [rbp-2456]
  mov qword ptr [rbp-2456], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-2480], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-2488], rax
  mov qword ptr [rbp-2480], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-2496], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-2504], rax
  mov rax, [rbp-2496]
  mov qword ptr [rbp-2496], 0
  mov qword ptr [rbp-2512], rax
  mov rdi, [rbp-2504]
  mov rsi, rax
  mov qword ptr [rbp-2512], 0
  call vuna_Vunac_x46_Base_x46_Encoding_x46_decList_x36_s9341
  mov qword ptr [rbp-2528], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-2536], rax
  cmp qword ptr [rbp-2536], 1
  jne .L237
  mov rdx, [rbp-2528]
  mov qword ptr [rbp-2528], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-2552], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-2560], rax
  mov qword ptr [rbp-2552], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-2568], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-2576], rax
  mov rax, [rbp-2568]
  mov qword ptr [rbp-2568], 0
  mov qword ptr [rbp-2584], rax
  mov rdi, [rbp-2576]
  mov rsi, rax
  mov qword ptr [rbp-2584], 0
  call vuna_Vunac_x46_Base_x46_Encoding_x46_decInt
  mov qword ptr [rbp-2600], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-2608], rax
  cmp qword ptr [rbp-2608], 1
  jne .L239
  mov rdx, [rbp-2600]
  mov qword ptr [rbp-2600], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-2624], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-2632], rax
  mov qword ptr [rbp-2624], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-2640], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-2648], rax
  mov rax, [rbp-2640]
  mov qword ptr [rbp-2640], 0
  mov qword ptr [rbp-2656], rax
  mov rdi, [rbp-2648]
  mov rsi, rax
  mov qword ptr [rbp-2656], 0
  call vuna_Vunac_x46_Base_x46_Encoding_x46_decInt
  mov qword ptr [rbp-2672], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-2680], rax
  cmp qword ptr [rbp-2680], 1
  jne .L241
  mov rdx, [rbp-2672]
  mov qword ptr [rbp-2672], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-2696], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-2704], rax
  mov qword ptr [rbp-2696], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-2712], rax
  mov rax, [rbp-2416]
  mov qword ptr [rbp-2416], 0
  mov qword ptr [rbp-2720], rax
  mov rax, [rbp-2488]
  mov qword ptr [rbp-2488], 0
  mov qword ptr [rbp-2728], rax
  mov rax, [rbp-2560]
  mov qword ptr [rbp-2560], 0
  mov qword ptr [rbp-2736], rax
  mov rax, [rbp-2632]
  mov qword ptr [rbp-2632], 0
  mov qword ptr [rbp-2744], rax
  mov rax, [rbp-2704]
  mov qword ptr [rbp-2704], 0
  mov qword ptr [rbp-2752], rax
  mov rdi, 48
  call rt_alloc_fast
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-2760], rax
  mov rdx, rax
  mov qword ptr [rdx], 10
  mov rax, [rbp-2720]
  mov qword ptr [rbp-2720], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-2728]
  mov qword ptr [rbp-2728], 0
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-2736]
  mov qword ptr [rbp-2736], 0
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-2744]
  mov qword ptr [rbp-2744], 0
  mov qword ptr [rdx+32], rax
  mov rax, [rbp-2752]
  mov qword ptr [rbp-2752], 0
  mov qword ptr [rdx+40], rax
  mov rax, rdx
  mov qword ptr [rbp-2760], 0
  mov qword ptr [rbp-2768], rax
  mov rax, [rbp-2712]
  mov qword ptr [rbp-2712], 0
  mov qword ptr [rbp-2776], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-2784], rax
  mov rax, [rbp-2768]
  mov qword ptr [rbp-2768], 0
  mov rdx, [rbp-2784]
  mov qword ptr [rdx], rax
  mov rax, [rbp-2776]
  mov qword ptr [rbp-2776], 0
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-2784], 0
  mov qword ptr [rbp-2792], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-2800], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-2792]
  mov qword ptr [rbp-2792], 0
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-2800], 0
  jmp .L242
  .L241:
  cmp qword ptr [rbp-2680], 0
  jne .L243
  .L241x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L244
  .L243:
  call rt_trap_impossible
  .L244:
  .L242:
  jmp .L240
  .L239:
  cmp qword ptr [rbp-2608], 0
  jne .L245
  .L239x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L246
  .L245:
  call rt_trap_impossible
  .L246:
  .L240:
  jmp .L238
  .L237:
  cmp qword ptr [rbp-2536], 0
  jne .L247
  .L237x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L248
  .L247:
  call rt_trap_impossible
  .L248:
  .L238:
  jmp .L236
  .L235:
  cmp qword ptr [rbp-2464], 0
  jne .L249
  .L235x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L250
  .L249:
  call rt_trap_impossible
  .L250:
  .L236:
  jmp .L234
  .L233:
  cmp qword ptr [rbp-2392], 0
  jne .L251
  .L233x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L252
  .L251:
  call rt_trap_impossible
  .L252:
  .L234:
  jmp .L144
  .L134:
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-2808], rax
  mov rax, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov qword ptr [rbp-2816], rax
  mov rdi, [rbp-2808]
  mov rsi, rax
  mov qword ptr [rbp-2816], 0
  call vuna_Vunac_x46_Core_x46_Canonical_x46_decTerm
  mov qword ptr [rbp-2832], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-2840], rax
  cmp qword ptr [rbp-2840], 1
  jne .L253
  mov rdx, [rbp-2832]
  mov qword ptr [rbp-2832], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-2856], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-2864], rax
  mov qword ptr [rbp-2856], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-2872], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-2880], rax
  mov rax, [rbp-2872]
  mov qword ptr [rbp-2872], 0
  mov qword ptr [rbp-2888], rax
  mov rdi, [rbp-2880]
  mov rsi, rax
  mov qword ptr [rbp-2888], 0
  call vuna_Vunac_x46_Base_x46_Encoding_x46_decStr
  mov qword ptr [rbp-2904], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-2912], rax
  cmp qword ptr [rbp-2912], 1
  jne .L255
  mov rdx, [rbp-2904]
  mov qword ptr [rbp-2904], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-2928], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-2936], rax
  mov qword ptr [rbp-2928], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-2944], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-2952], rax
  mov rax, [rbp-2944]
  mov qword ptr [rbp-2944], 0
  mov qword ptr [rbp-2960], rax
  mov rdi, [rbp-2952]
  mov rsi, rax
  mov qword ptr [rbp-2960], 0
  call vuna_Vunac_x46_Base_x46_Encoding_x46_decList_x36_s9341
  mov qword ptr [rbp-2976], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-2984], rax
  cmp qword ptr [rbp-2984], 1
  jne .L257
  mov rdx, [rbp-2976]
  mov qword ptr [rbp-2976], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-3000], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-3008], rax
  mov qword ptr [rbp-3000], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-3016], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-3024], rax
  mov rax, [rbp-3016]
  mov qword ptr [rbp-3016], 0
  mov qword ptr [rbp-3032], rax
  mov rdi, [rbp-3024]
  mov rsi, rax
  mov qword ptr [rbp-3032], 0
  call vuna_Vunac_x46_Base_x46_Encoding_x46_decList_x36_s9344
  mov qword ptr [rbp-3048], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-3056], rax
  cmp qword ptr [rbp-3056], 1
  jne .L259
  mov rdx, [rbp-3048]
  mov qword ptr [rbp-3048], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-3072], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-3080], rax
  mov qword ptr [rbp-3072], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-3088], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-3096], rax
  mov rax, [rbp-3088]
  mov qword ptr [rbp-3088], 0
  mov qword ptr [rbp-3104], rax
  mov rdi, [rbp-3096]
  mov rsi, rax
  mov qword ptr [rbp-3104], 0
  call vuna_Vunac_x46_Core_x46_Canonical_x46_decTerm
  mov qword ptr [rbp-3120], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-3128], rax
  cmp qword ptr [rbp-3128], 1
  jne .L261
  mov rdx, [rbp-3120]
  mov qword ptr [rbp-3120], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-3144], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-3152], rax
  mov qword ptr [rbp-3144], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-3160], rax
  mov rax, [rbp-2864]
  mov qword ptr [rbp-2864], 0
  mov qword ptr [rbp-3168], rax
  mov rax, [rbp-2936]
  mov qword ptr [rbp-2936], 0
  mov qword ptr [rbp-3176], rax
  mov rax, [rbp-3008]
  mov qword ptr [rbp-3008], 0
  mov qword ptr [rbp-3184], rax
  mov rax, [rbp-3080]
  mov qword ptr [rbp-3080], 0
  mov qword ptr [rbp-3192], rax
  mov rax, [rbp-3152]
  mov qword ptr [rbp-3152], 0
  mov qword ptr [rbp-3200], rax
  mov rdi, 48
  call rt_alloc_fast
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-3208], rax
  mov rdx, rax
  mov qword ptr [rdx], 11
  mov rax, [rbp-3168]
  mov qword ptr [rbp-3168], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-3176]
  mov qword ptr [rbp-3176], 0
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-3184]
  mov qword ptr [rbp-3184], 0
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-3192]
  mov qword ptr [rbp-3192], 0
  mov qword ptr [rdx+32], rax
  mov rax, [rbp-3200]
  mov qword ptr [rbp-3200], 0
  mov qword ptr [rdx+40], rax
  mov rax, rdx
  mov qword ptr [rbp-3208], 0
  mov qword ptr [rbp-3216], rax
  mov rax, [rbp-3160]
  mov qword ptr [rbp-3160], 0
  mov qword ptr [rbp-3224], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-3232], rax
  mov rax, [rbp-3216]
  mov qword ptr [rbp-3216], 0
  mov rdx, [rbp-3232]
  mov qword ptr [rdx], rax
  mov rax, [rbp-3224]
  mov qword ptr [rbp-3224], 0
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-3232], 0
  mov qword ptr [rbp-3240], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-3248], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-3240]
  mov qword ptr [rbp-3240], 0
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-3248], 0
  jmp .L262
  .L261:
  cmp qword ptr [rbp-3128], 0
  jne .L263
  .L261x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L264
  .L263:
  call rt_trap_impossible
  .L264:
  .L262:
  jmp .L260
  .L259:
  cmp qword ptr [rbp-3056], 0
  jne .L265
  .L259x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L266
  .L265:
  call rt_trap_impossible
  .L266:
  .L260:
  jmp .L258
  .L257:
  cmp qword ptr [rbp-2984], 0
  jne .L267
  .L257x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L268
  .L267:
  call rt_trap_impossible
  .L268:
  .L258:
  jmp .L256
  .L255:
  cmp qword ptr [rbp-2912], 0
  jne .L269
  .L255x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L270
  .L269:
  call rt_trap_impossible
  .L270:
  .L256:
  jmp .L254
  .L253:
  cmp qword ptr [rbp-2840], 0
  jne .L271
  .L253x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L272
  .L271:
  call rt_trap_impossible
  .L272:
  .L254:
  jmp .L144
  .L135:
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-3256], rax
  mov rax, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov qword ptr [rbp-3264], rax
  mov rdi, [rbp-3256]
  mov rsi, rax
  mov qword ptr [rbp-3264], 0
  call vuna_Vunac_x46_Base_x46_Encoding_x46_decInt
  mov qword ptr [rbp-3280], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-3288], rax
  cmp qword ptr [rbp-3288], 1
  jne .L273
  mov rdx, [rbp-3280]
  mov qword ptr [rbp-3280], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-3304], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-3312], rax
  mov qword ptr [rbp-3304], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-3320], rax
  mov rax, [rbp-3312]
  mov qword ptr [rbp-3312], 0
  mov qword ptr [rbp-3328], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-3336], rax
  mov rdx, rax
  mov qword ptr [rdx], 12
  mov rax, [rbp-3328]
  mov qword ptr [rbp-3328], 0
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-3336], 0
  mov qword ptr [rbp-3344], rax
  mov rax, [rbp-3320]
  mov qword ptr [rbp-3320], 0
  mov qword ptr [rbp-3352], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-3360], rax
  mov rax, [rbp-3344]
  mov qword ptr [rbp-3344], 0
  mov rdx, [rbp-3360]
  mov qword ptr [rdx], rax
  mov rax, [rbp-3352]
  mov qword ptr [rbp-3352], 0
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-3360], 0
  mov qword ptr [rbp-3368], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-3376], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-3368]
  mov qword ptr [rbp-3368], 0
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-3376], 0
  jmp .L274
  .L273:
  cmp qword ptr [rbp-3288], 0
  jne .L275
  .L273x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L276
  .L275:
  call rt_trap_impossible
  .L276:
  .L274:
  jmp .L144
  .L136:
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-3384], rax
  mov rax, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov qword ptr [rbp-3392], rax
  mov rdi, [rbp-3384]
  mov rsi, rax
  mov qword ptr [rbp-3392], 0
  call vuna_Vunac_x46_Base_x46_Encoding_x46_decStr
  mov qword ptr [rbp-3408], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-3416], rax
  cmp qword ptr [rbp-3416], 1
  jne .L277
  mov rdx, [rbp-3408]
  mov qword ptr [rbp-3408], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-3432], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-3440], rax
  mov qword ptr [rbp-3432], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-3448], rax
  mov rax, [rbp-3440]
  mov qword ptr [rbp-3440], 0
  mov qword ptr [rbp-3456], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-3464], rax
  mov rdx, rax
  mov qword ptr [rdx], 13
  mov rax, [rbp-3456]
  mov qword ptr [rbp-3456], 0
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-3464], 0
  mov qword ptr [rbp-3472], rax
  mov rax, [rbp-3448]
  mov qword ptr [rbp-3448], 0
  mov qword ptr [rbp-3480], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-3488], rax
  mov rax, [rbp-3472]
  mov qword ptr [rbp-3472], 0
  mov rdx, [rbp-3488]
  mov qword ptr [rdx], rax
  mov rax, [rbp-3480]
  mov qword ptr [rbp-3480], 0
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-3488], 0
  mov qword ptr [rbp-3496], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-3504], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-3496]
  mov qword ptr [rbp-3496], 0
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-3504], 0
  jmp .L278
  .L277:
  cmp qword ptr [rbp-3416], 0
  jne .L279
  .L277x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L280
  .L279:
  call rt_trap_impossible
  .L280:
  .L278:
  jmp .L144
  .L137:
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-3512], rax
  mov rax, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov qword ptr [rbp-3520], rax
  mov rdi, [rbp-3512]
  mov rsi, rax
  mov qword ptr [rbp-3520], 0
  call vuna_Vunac_x46_Base_x46_Encoding_x46_decBool
  mov qword ptr [rbp-3536], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-3544], rax
  cmp qword ptr [rbp-3544], 1
  jne .L281
  mov rdx, [rbp-3536]
  mov qword ptr [rbp-3536], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-3560], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-3568], rax
  mov qword ptr [rbp-3560], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-3576], rax
  mov rax, [rbp-3568]
  mov qword ptr [rbp-3568], 0
  mov qword ptr [rbp-3584], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-3592], rax
  mov rdx, rax
  mov qword ptr [rdx], 14
  mov rax, [rbp-3584]
  mov qword ptr [rbp-3584], 0
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-3592], 0
  mov qword ptr [rbp-3600], rax
  mov rax, [rbp-3576]
  mov qword ptr [rbp-3576], 0
  mov qword ptr [rbp-3608], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-3616], rax
  mov rax, [rbp-3600]
  mov qword ptr [rbp-3600], 0
  mov rdx, [rbp-3616]
  mov qword ptr [rdx], rax
  mov rax, [rbp-3608]
  mov qword ptr [rbp-3608], 0
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-3616], 0
  mov qword ptr [rbp-3624], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-3632], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-3624]
  mov qword ptr [rbp-3624], 0
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-3632], 0
  jmp .L282
  .L281:
  cmp qword ptr [rbp-3544], 0
  jne .L283
  .L281x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L284
  .L283:
  call rt_trap_impossible
  .L284:
  .L282:
  jmp .L144
  .L138:
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-3640], rax
  mov rax, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov qword ptr [rbp-3648], rax
  mov rdi, [rbp-3640]
  mov rsi, rax
  mov qword ptr [rbp-3648], 0
  call vuna_Vunac_x46_Core_x46_Canonical_x46_decTerm
  mov qword ptr [rbp-3664], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-3672], rax
  cmp qword ptr [rbp-3672], 1
  jne .L285
  mov rdx, [rbp-3664]
  mov qword ptr [rbp-3664], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-3688], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-3696], rax
  mov qword ptr [rbp-3688], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-3704], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-3712], rax
  mov rax, [rbp-3704]
  mov qword ptr [rbp-3704], 0
  mov qword ptr [rbp-3720], rax
  mov rdi, [rbp-3712]
  mov rsi, rax
  mov qword ptr [rbp-3720], 0
  call vuna_Vunac_x46_Core_x46_Canonical_x46_decTerm
  mov qword ptr [rbp-3736], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-3744], rax
  cmp qword ptr [rbp-3744], 1
  jne .L287
  mov rdx, [rbp-3736]
  mov qword ptr [rbp-3736], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-3760], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-3768], rax
  mov qword ptr [rbp-3760], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-3776], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-3784], rax
  mov rax, [rbp-3776]
  mov qword ptr [rbp-3776], 0
  mov qword ptr [rbp-3792], rax
  mov rdi, [rbp-3784]
  mov rsi, rax
  mov qword ptr [rbp-3792], 0
  call vuna_Vunac_x46_Core_x46_Canonical_x46_decTerm
  mov qword ptr [rbp-3808], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-3816], rax
  cmp qword ptr [rbp-3816], 1
  jne .L289
  mov rdx, [rbp-3808]
  mov qword ptr [rbp-3808], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-3832], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-3840], rax
  mov qword ptr [rbp-3832], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-3848], rax
  mov rax, [rbp-3696]
  mov qword ptr [rbp-3696], 0
  mov qword ptr [rbp-3856], rax
  mov rax, [rbp-3768]
  mov qword ptr [rbp-3768], 0
  mov qword ptr [rbp-3864], rax
  mov rax, [rbp-3840]
  mov qword ptr [rbp-3840], 0
  mov qword ptr [rbp-3872], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-3880], rax
  mov rdx, rax
  mov qword ptr [rdx], 15
  mov rax, [rbp-3856]
  mov qword ptr [rbp-3856], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-3864]
  mov qword ptr [rbp-3864], 0
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-3872]
  mov qword ptr [rbp-3872], 0
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  mov qword ptr [rbp-3880], 0
  mov qword ptr [rbp-3888], rax
  mov rax, [rbp-3848]
  mov qword ptr [rbp-3848], 0
  mov qword ptr [rbp-3896], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-3904], rax
  mov rax, [rbp-3888]
  mov qword ptr [rbp-3888], 0
  mov rdx, [rbp-3904]
  mov qword ptr [rdx], rax
  mov rax, [rbp-3896]
  mov qword ptr [rbp-3896], 0
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-3904], 0
  mov qword ptr [rbp-3912], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-3920], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-3912]
  mov qword ptr [rbp-3912], 0
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-3920], 0
  jmp .L290
  .L289:
  cmp qword ptr [rbp-3816], 0
  jne .L291
  .L289x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L292
  .L291:
  call rt_trap_impossible
  .L292:
  .L290:
  jmp .L288
  .L287:
  cmp qword ptr [rbp-3744], 0
  jne .L293
  .L287x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L294
  .L293:
  call rt_trap_impossible
  .L294:
  .L288:
  jmp .L286
  .L285:
  cmp qword ptr [rbp-3672], 0
  jne .L295
  .L285x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L296
  .L295:
  call rt_trap_impossible
  .L296:
  .L286:
  jmp .L144
  .L139:
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-3928], rax
  mov rax, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov qword ptr [rbp-3936], rax
  mov rdi, [rbp-3928]
  mov rsi, rax
  mov qword ptr [rbp-3936], 0
  call vuna_Vunac_x46_Base_x46_Encoding_x46_decStr
  mov qword ptr [rbp-3952], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-3960], rax
  cmp qword ptr [rbp-3960], 1
  jne .L297
  mov rdx, [rbp-3952]
  mov qword ptr [rbp-3952], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-3976], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-3984], rax
  mov qword ptr [rbp-3976], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-3992], rax
  mov rax, [rbp-3984]
  mov qword ptr [rbp-3984], 0
  mov qword ptr [rbp-4000], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-4008], rax
  mov rdx, rax
  mov qword ptr [rdx], 16
  mov rax, [rbp-4000]
  mov qword ptr [rbp-4000], 0
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-4008], 0
  mov qword ptr [rbp-4016], rax
  mov rax, [rbp-3992]
  mov qword ptr [rbp-3992], 0
  mov qword ptr [rbp-4024], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-4032], rax
  mov rax, [rbp-4016]
  mov qword ptr [rbp-4016], 0
  mov rdx, [rbp-4032]
  mov qword ptr [rdx], rax
  mov rax, [rbp-4024]
  mov qword ptr [rbp-4024], 0
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-4032], 0
  mov qword ptr [rbp-4040], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-4048], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-4040]
  mov qword ptr [rbp-4040], 0
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-4048], 0
  jmp .L298
  .L297:
  cmp qword ptr [rbp-3960], 0
  jne .L299
  .L297x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L300
  .L299:
  call rt_trap_impossible
  .L300:
  .L298:
  jmp .L144
  .L140:
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-4056], rax
  mov rax, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov qword ptr [rbp-4064], rax
  mov rdi, [rbp-4056]
  mov rsi, rax
  mov qword ptr [rbp-4064], 0
  call vuna_Vunac_x46_Base_x46_Encoding_x46_decStr
  mov qword ptr [rbp-4080], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-4088], rax
  cmp qword ptr [rbp-4088], 1
  jne .L301
  mov rdx, [rbp-4080]
  mov qword ptr [rbp-4080], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-4104], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-4112], rax
  mov qword ptr [rbp-4104], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-4120], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-4128], rax
  mov rax, [rbp-4120]
  mov qword ptr [rbp-4120], 0
  mov qword ptr [rbp-4136], rax
  mov rdi, [rbp-4128]
  mov rsi, rax
  mov qword ptr [rbp-4136], 0
  call vuna_Vunac_x46_Base_x46_Encoding_x46_decList_x36_s9342
  mov qword ptr [rbp-4152], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-4160], rax
  cmp qword ptr [rbp-4160], 1
  jne .L303
  mov rdx, [rbp-4152]
  mov qword ptr [rbp-4152], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-4176], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-4184], rax
  mov qword ptr [rbp-4176], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-4192], rax
  mov rax, [rbp-4112]
  mov qword ptr [rbp-4112], 0
  mov qword ptr [rbp-4200], rax
  mov rax, [rbp-4184]
  mov qword ptr [rbp-4184], 0
  mov qword ptr [rbp-4208], rax
  call rt_alloc32
  mov qword ptr [rbp-4216], rax
  mov rdx, rax
  mov qword ptr [rdx], 17
  mov rax, [rbp-4200]
  mov qword ptr [rbp-4200], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-4208]
  mov qword ptr [rbp-4208], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-4216], 0
  mov qword ptr [rbp-4224], rax
  mov rax, [rbp-4192]
  mov qword ptr [rbp-4192], 0
  mov qword ptr [rbp-4232], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-4240], rax
  mov rax, [rbp-4224]
  mov qword ptr [rbp-4224], 0
  mov rdx, [rbp-4240]
  mov qword ptr [rdx], rax
  mov rax, [rbp-4232]
  mov qword ptr [rbp-4232], 0
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-4240], 0
  mov qword ptr [rbp-4248], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-4256], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-4248]
  mov qword ptr [rbp-4248], 0
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-4256], 0
  jmp .L304
  .L303:
  cmp qword ptr [rbp-4160], 0
  jne .L305
  .L303x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L306
  .L305:
  call rt_trap_impossible
  .L306:
  .L304:
  jmp .L302
  .L301:
  cmp qword ptr [rbp-4088], 0
  jne .L307
  .L301x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L308
  .L307:
  call rt_trap_impossible
  .L308:
  .L302:
  jmp .L144
  .L141:
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-4264], rax
  mov rax, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov qword ptr [rbp-4272], rax
  mov rdi, [rbp-4264]
  mov rsi, rax
  mov qword ptr [rbp-4272], 0
  call vuna_Vunac_x46_Base_x46_Encoding_x46_decInt
  mov qword ptr [rbp-4288], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-4296], rax
  cmp qword ptr [rbp-4296], 1
  jne .L309
  mov rdx, [rbp-4288]
  mov qword ptr [rbp-4288], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-4312], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-4320], rax
  mov qword ptr [rbp-4312], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-4328], rax
  mov rax, [rbp-4320]
  mov qword ptr [rbp-4320], 0
  mov qword ptr [rbp-4336], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-4344], rax
  mov rdx, rax
  mov qword ptr [rdx], 18
  mov rax, [rbp-4336]
  mov qword ptr [rbp-4336], 0
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-4344], 0
  mov qword ptr [rbp-4352], rax
  mov rax, [rbp-4328]
  mov qword ptr [rbp-4328], 0
  mov qword ptr [rbp-4360], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-4368], rax
  mov rax, [rbp-4352]
  mov qword ptr [rbp-4352], 0
  mov rdx, [rbp-4368]
  mov qword ptr [rdx], rax
  mov rax, [rbp-4360]
  mov qword ptr [rbp-4360], 0
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-4368], 0
  mov qword ptr [rbp-4376], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-4384], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-4376]
  mov qword ptr [rbp-4376], 0
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-4384], 0
  jmp .L310
  .L309:
  cmp qword ptr [rbp-4296], 0
  jne .L311
  .L309x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L312
  .L311:
  call rt_trap_impossible
  .L312:
  .L310:
  jmp .L144
  .L143:
  lea rax, [rip + rt_zero_ctor]
  .L144:
  jmp .L122
  .L121:
  cmp qword ptr [rbp-48], 0
  jne .L313
  .L121x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L314
  .L313:
  call rt_trap_impossible
  .L314:
  .L122:
  .L120:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_gv_Vunac_x46_Core_x46_Canonical_x46_decTerm
vuna_gv_Vunac_x46_Core_x46_Canonical_x46_decTerm:
  mov rdi, rsi
  mov rsi, rdx
  jmp vuna_Vunac_x46_Core_x46_Canonical_x46_decTerm
.globl vuna_gv_Vunac_x46_Core_x46_Canonical_x46_encTerm
vuna_gv_Vunac_x46_Core_x46_Canonical_x46_encTerm:
  mov rdi, rsi
  mov rsi, rdx
  jmp vuna_Vunac_x46_Core_x46_Canonical_x46_encTerm
.globl vuna_gv_Vunac_x46_Core_x46_Canonical_x46_decBinder
vuna_gv_Vunac_x46_Core_x46_Canonical_x46_decBinder:
  mov rdi, rsi
  mov rsi, rdx
  jmp vuna_Vunac_x46_Core_x46_Canonical_x46_decBinder
.globl vuna_gv_Vunac_x46_Core_x46_Canonical_x46_decArg
vuna_gv_Vunac_x46_Core_x46_Canonical_x46_decArg:
  mov rdi, rsi
  mov rsi, rdx
  jmp vuna_Vunac_x46_Core_x46_Canonical_x46_decArg
.globl vuna_gv_Vunac_x46_Core_x46_Canonical_x46_decAlt
vuna_gv_Vunac_x46_Core_x46_Canonical_x46_decAlt:
  mov rdi, rsi
  mov rsi, rdx
  jmp vuna_Vunac_x46_Core_x46_Canonical_x46_decAlt
.section .note.GNU-stack,"",@progbits
