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
  mov rdx, [rbp-72]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-32]
  mov rdx, [rbp-72]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-40]
  mov rdx, [rbp-72]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-48]
  mov rdx, [rbp-72]
  mov qword ptr [rdx+32], rax
  mov rax, [rbp-56]
  mov rdx, [rbp-72]
  mov qword ptr [rdx+40], rax
  mov rax, [rbp-64]
  mov rdx, [rbp-72]
  mov qword ptr [rdx+48], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Core_x46_Canonical_x46_encRig
vuna_Vunac_x46_Core_x46_Canonical_x46_encRig:
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 256
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L0:
  mov rdx, [rbp-16]
  mov rbx, [rdx]
  cmp rbx, 2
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
  mov rax, rdx
  jmp .L2
  .L1:
  cmp rbx, 1
  jne .L3
  .L1x:
  lea rax, [rip + .Llit_1]
  mov qword ptr [rbp-120], rax
  mov rdi, 1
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
  mov rdx, [rbp-152]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-144]
  mov rdx, [rbp-152]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-160], rdx
  call rt_alloc32
  mov qword ptr [rbp-168], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-128]
  mov rdx, [rbp-168]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-160]
  mov rdx, [rbp-168]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-176], rdx
  call rt_alloc32
  mov qword ptr [rbp-184], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-120]
  mov rdx, [rbp-184]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-176]
  mov rdx, [rbp-184]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  jmp .L4
  .L3:
  test rbx, rbx
  jne .L5
  .L3x:
  lea rax, [rip + .Llit_1]
  mov qword ptr [rbp-192], rax
  mov rdi, 0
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
  mov rdx, [rbp-224]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-216]
  mov rdx, [rbp-224]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-232], rdx
  call rt_alloc32
  mov qword ptr [rbp-240], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-200]
  mov rdx, [rbp-240]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-232]
  mov rdx, [rbp-240]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-248], rdx
  call rt_alloc32
  mov qword ptr [rbp-256], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-192]
  mov rdx, [rbp-256]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-248]
  mov rdx, [rbp-256]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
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
.globl vuna_Vunac_x46_Core_x46_Canonical_x46_encBinder
vuna_Vunac_x46_Core_x46_Canonical_x46_encBinder:
  push rbp
  mov rbp, rsp
  sub rsp, 160
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L7:
  mov rax, [rbp-16]
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  mov rdx, [rbp-32]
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
  mov rax, [rbp-80]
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
  mov rax, [rbp-72]
  mov rdx, [rbp-136]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-128]
  mov rdx, [rbp-136]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-144], rdx
  call rt_alloc32
  mov qword ptr [rbp-152], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-56]
  mov rdx, [rbp-152]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-144]
  mov rdx, [rbp-152]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Core_x46_Canonical_x46_encArg
vuna_Vunac_x46_Core_x46_Canonical_x46_encArg:
  push rbp
  mov rbp, rsp
  sub rsp, 64
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L8:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  mov rdx, [rbp-32]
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
  push rbp
  mov rbp, rsp
  sub rsp, 112
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-112], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L9:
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
  mov rdx, [rbp-72]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov rdx, [rbp-72]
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
  mov rdx, [rbp-88]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov rdx, [rbp-88]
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
  mov rdx, [rbp-104]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-96]
  mov qword ptr [rbp-96], 0
  mov rdx, [rbp-104]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Core_x46_Canonical_x46_encArgsGo
vuna_Vunac_x46_Core_x46_Canonical_x46_encArgsGo:
  push rbp
  mov rbp, rsp
  sub rsp, 80
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-80], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L10:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 1
  jne .L11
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
  .L11:
  cmp qword ptr [rbp-40], 0
  jne .L13
  .L11x:
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  jmp .L14
  .L13:
  call rt_trap_impossible
  .L14:
  .L12:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Core_x46_Canonical_x46_encAlt
vuna_Vunac_x46_Core_x46_Canonical_x46_encAlt:
  push rbp
  mov rbp, rsp
  sub rsp, 288
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L15:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-48], rax
  mov rdx, [rbp-32]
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
  mov rdx, [rbp-192]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-184]
  mov qword ptr [rbp-184], 0
  mov rdx, [rbp-192]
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
  mov rdx, [rbp-208]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-200]
  mov qword ptr [rbp-200], 0
  mov rdx, [rbp-208]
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
  mov rdx, [rbp-224]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-216]
  mov qword ptr [rbp-216], 0
  mov rdx, [rbp-224]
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
  mov rdx, [rbp-240]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-232]
  mov qword ptr [rbp-232], 0
  mov rdx, [rbp-240]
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
  mov rdx, [rbp-256]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-248]
  mov qword ptr [rbp-248], 0
  mov rdx, [rbp-256]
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
  mov rdx, [rbp-272]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-264]
  mov qword ptr [rbp-264], 0
  mov rdx, [rbp-272]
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
  mov rdx, [rbp-288]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-280]
  mov qword ptr [rbp-280], 0
  mov rdx, [rbp-288]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Core_x46_Canonical_x46_encAlts
vuna_Vunac_x46_Core_x46_Canonical_x46_encAlts:
  push rbp
  mov rbp, rsp
  sub rsp, 112
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-112], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L16:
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
  mov rdx, [rbp-72]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov rdx, [rbp-72]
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
  mov rdx, [rbp-88]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov rdx, [rbp-88]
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
  mov rdx, [rbp-104]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-96]
  mov qword ptr [rbp-96], 0
  mov rdx, [rbp-104]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Core_x46_Canonical_x46_encAltsGo
vuna_Vunac_x46_Core_x46_Canonical_x46_encAltsGo:
  push rbp
  mov rbp, rsp
  sub rsp, 80
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-80], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L17:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 1
  jne .L18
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
  .L18:
  cmp qword ptr [rbp-40], 0
  jne .L20
  .L18x:
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  jmp .L21
  .L20:
  call rt_trap_impossible
  .L21:
  .L19:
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
  .L22:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov rbx, rax
  cmp rbx, 18
  jne .L23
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
  mov rdx, [rbp-112]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-104]
  mov qword ptr [rbp-104], 0
  mov rdx, [rbp-112]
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
  mov rdx, [rbp-128]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-120]
  mov qword ptr [rbp-120], 0
  mov rdx, [rbp-128]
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
  mov rdx, [rbp-144]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-136]
  mov qword ptr [rbp-136], 0
  mov rdx, [rbp-144]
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
  mov rdx, [rbp-160]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-152]
  mov qword ptr [rbp-152], 0
  mov rdx, [rbp-160]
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
  mov rdx, [rbp-176]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-168]
  mov qword ptr [rbp-168], 0
  mov rdx, [rbp-176]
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
  mov rdx, [rbp-192]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-184]
  mov qword ptr [rbp-184], 0
  mov rdx, [rbp-192]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-192], 0
  jmp .L24
  .L23:
  cmp rbx, 17
  jne .L25
  .L23x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-200], rax
  mov rdx, [rbp-32]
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
  mov rdx, [rbp-288]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-280]
  mov qword ptr [rbp-280], 0
  mov rdx, [rbp-288]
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
  mov rdx, [rbp-304]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-296]
  mov qword ptr [rbp-296], 0
  mov rdx, [rbp-304]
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
  mov rdx, [rbp-320]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-312]
  mov qword ptr [rbp-312], 0
  mov rdx, [rbp-320]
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
  mov rdx, [rbp-336]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-328]
  mov qword ptr [rbp-328], 0
  mov rdx, [rbp-336]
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
  mov rdx, [rbp-352]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-344]
  mov qword ptr [rbp-344], 0
  mov rdx, [rbp-352]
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
  mov rdx, [rbp-368]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-360]
  mov qword ptr [rbp-360], 0
  mov rdx, [rbp-368]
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
  mov rdx, [rbp-384]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-376]
  mov qword ptr [rbp-376], 0
  mov rdx, [rbp-384]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-384], 0
  jmp .L26
  .L25:
  cmp rbx, 16
  jne .L27
  .L25x:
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
  mov rdx, [rbp-472]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-464]
  mov qword ptr [rbp-464], 0
  mov rdx, [rbp-472]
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
  mov rdx, [rbp-488]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-480]
  mov qword ptr [rbp-480], 0
  mov rdx, [rbp-488]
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
  mov rdx, [rbp-504]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-496]
  mov qword ptr [rbp-496], 0
  mov rdx, [rbp-504]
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
  mov rdx, [rbp-520]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-512]
  mov qword ptr [rbp-512], 0
  mov rdx, [rbp-520]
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
  mov rdx, [rbp-536]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-528]
  mov qword ptr [rbp-528], 0
  mov rdx, [rbp-536]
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
  mov rdx, [rbp-552]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-544]
  mov qword ptr [rbp-544], 0
  mov rdx, [rbp-552]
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
  mov rdx, [rbp-568]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-560]
  mov qword ptr [rbp-560], 0
  mov rdx, [rbp-568]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-568], 0
  jmp .L28
  .L27:
  cmp rbx, 15
  jne .L29
  .L27x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-576], rax
  mov rdx, [rbp-32]
  mov rax, [rdx+16]
  mov qword ptr [rbp-584], rax
  mov rdx, [rbp-32]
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
  mov rdx, [rbp-664]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-656]
  mov qword ptr [rbp-656], 0
  mov rdx, [rbp-664]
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
  mov rdx, [rbp-680]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-672]
  mov qword ptr [rbp-672], 0
  mov rdx, [rbp-680]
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
  mov rdx, [rbp-696]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-688]
  mov qword ptr [rbp-688], 0
  mov rdx, [rbp-696]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-696], 0
  jmp .L30
  .L29:
  cmp rbx, 14
  jne .L31
  .L29x:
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
  je .L33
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
  mov rdx, [rbp-752]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-744]
  mov qword ptr [rbp-744], 0
  mov rdx, [rbp-752]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-752], 0
  jmp .L34
  .L33:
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
  mov rdx, [rbp-776]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-768]
  mov qword ptr [rbp-768], 0
  mov rdx, [rbp-776]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  .L34:
  mov qword ptr [rbp-784], rax
  call rt_alloc32
  mov qword ptr [rbp-792], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-728]
  mov qword ptr [rbp-728], 0
  mov rdx, [rbp-792]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-784]
  mov qword ptr [rbp-784], 0
  mov rdx, [rbp-792]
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
  mov rdx, [rbp-808]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-800]
  mov qword ptr [rbp-800], 0
  mov rdx, [rbp-808]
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
  mov rdx, [rbp-824]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-816]
  mov qword ptr [rbp-816], 0
  mov rdx, [rbp-824]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-824], 0
  jmp .L32
  .L31:
  cmp rbx, 13
  jne .L35
  .L31x:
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
  mov rdx, [rbp-912]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-904]
  mov qword ptr [rbp-904], 0
  mov rdx, [rbp-912]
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
  mov rdx, [rbp-928]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-920]
  mov qword ptr [rbp-920], 0
  mov rdx, [rbp-928]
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
  mov rdx, [rbp-944]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-936]
  mov qword ptr [rbp-936], 0
  mov rdx, [rbp-944]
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
  mov rdx, [rbp-960]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-952]
  mov qword ptr [rbp-952], 0
  mov rdx, [rbp-960]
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
  mov rdx, [rbp-976]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-968]
  mov qword ptr [rbp-968], 0
  mov rdx, [rbp-976]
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
  mov rdx, [rbp-992]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-984]
  mov qword ptr [rbp-984], 0
  mov rdx, [rbp-992]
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
  mov rdx, [rbp-1008]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1000]
  mov qword ptr [rbp-1000], 0
  mov rdx, [rbp-1008]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-1008], 0
  jmp .L36
  .L35:
  cmp rbx, 12
  jne .L37
  .L35x:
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
  mov rdx, [rbp-1080]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1072]
  mov qword ptr [rbp-1072], 0
  mov rdx, [rbp-1080]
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
  mov rdx, [rbp-1096]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1088]
  mov qword ptr [rbp-1088], 0
  mov rdx, [rbp-1096]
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
  mov rdx, [rbp-1112]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1104]
  mov qword ptr [rbp-1104], 0
  mov rdx, [rbp-1112]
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
  mov rdx, [rbp-1128]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1120]
  mov qword ptr [rbp-1120], 0
  mov rdx, [rbp-1128]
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
  mov rdx, [rbp-1144]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1136]
  mov qword ptr [rbp-1136], 0
  mov rdx, [rbp-1144]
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
  mov rdx, [rbp-1160]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1152]
  mov qword ptr [rbp-1152], 0
  mov rdx, [rbp-1160]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-1160], 0
  jmp .L38
  .L37:
  cmp rbx, 11
  jne .L39
  .L37x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-1168], rax
  mov rdx, [rbp-32]
  mov rax, [rdx+16]
  mov qword ptr [rbp-1176], rax
  mov rdx, [rbp-32]
  mov rax, [rdx+24]
  mov qword ptr [rbp-1184], rax
  mov rdx, [rbp-32]
  mov rax, [rdx+32]
  mov qword ptr [rbp-1192], rax
  mov rdx, [rbp-32]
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
  mov rdx, [rbp-1392]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1384]
  mov qword ptr [rbp-1384], 0
  mov rdx, [rbp-1392]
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
  mov rdx, [rbp-1408]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1400]
  mov qword ptr [rbp-1400], 0
  mov rdx, [rbp-1408]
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
  mov rdx, [rbp-1424]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1416]
  mov qword ptr [rbp-1416], 0
  mov rdx, [rbp-1424]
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
  mov rdx, [rbp-1448]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1440]
  mov qword ptr [rbp-1440], 0
  mov rdx, [rbp-1448]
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
  mov rdx, [rbp-1464]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1456]
  mov qword ptr [rbp-1456], 0
  mov rdx, [rbp-1464]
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
  mov rdx, [rbp-1480]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1472]
  mov qword ptr [rbp-1472], 0
  mov rdx, [rbp-1480]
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
  mov rdx, [rbp-1496]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1488]
  mov qword ptr [rbp-1488], 0
  mov rdx, [rbp-1496]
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
  mov rdx, [rbp-1512]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1504]
  mov qword ptr [rbp-1504], 0
  mov rdx, [rbp-1512]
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
  mov rdx, [rbp-1528]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1520]
  mov qword ptr [rbp-1520], 0
  mov rdx, [rbp-1528]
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
  mov rdx, [rbp-1544]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1536]
  mov qword ptr [rbp-1536], 0
  mov rdx, [rbp-1544]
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
  mov rdx, [rbp-1568]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1560]
  mov qword ptr [rbp-1560], 0
  mov rdx, [rbp-1568]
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
  mov rdx, [rbp-1584]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1576]
  mov qword ptr [rbp-1576], 0
  mov rdx, [rbp-1584]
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
  mov rdx, [rbp-1600]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1592]
  mov qword ptr [rbp-1592], 0
  mov rdx, [rbp-1600]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-1600], 0
  jmp .L40
  .L39:
  cmp rbx, 10
  jne .L41
  .L39x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-1608], rax
  mov rdx, [rbp-32]
  mov rax, [rdx+16]
  mov qword ptr [rbp-1616], rax
  mov rdx, [rbp-32]
  mov rax, [rdx+24]
  mov qword ptr [rbp-1624], rax
  mov rdx, [rbp-32]
  mov rax, [rdx+32]
  mov qword ptr [rbp-1632], rax
  mov rdx, [rbp-32]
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
  mov rdx, [rbp-1824]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1816]
  mov qword ptr [rbp-1816], 0
  mov rdx, [rbp-1824]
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
  mov rdx, [rbp-1840]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1832]
  mov qword ptr [rbp-1832], 0
  mov rdx, [rbp-1840]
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
  mov rdx, [rbp-1856]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1848]
  mov qword ptr [rbp-1848], 0
  mov rdx, [rbp-1856]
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
  mov rdx, [rbp-1872]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1864]
  mov qword ptr [rbp-1864], 0
  mov rdx, [rbp-1872]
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
  mov rdx, [rbp-1888]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1880]
  mov qword ptr [rbp-1880], 0
  mov rdx, [rbp-1888]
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
  mov rdx, [rbp-1904]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1896]
  mov qword ptr [rbp-1896], 0
  mov rdx, [rbp-1904]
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
  mov rdx, [rbp-1928]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1920]
  mov qword ptr [rbp-1920], 0
  mov rdx, [rbp-1928]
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
  mov rdx, [rbp-1944]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1936]
  mov qword ptr [rbp-1936], 0
  mov rdx, [rbp-1944]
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
  mov rdx, [rbp-1960]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1952]
  mov qword ptr [rbp-1952], 0
  mov rdx, [rbp-1960]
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
  mov rdx, [rbp-1976]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1968]
  mov qword ptr [rbp-1968], 0
  mov rdx, [rbp-1976]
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
  mov rdx, [rbp-1992]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1984]
  mov qword ptr [rbp-1984], 0
  mov rdx, [rbp-1992]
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
  mov rdx, [rbp-2008]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-2000]
  mov qword ptr [rbp-2000], 0
  mov rdx, [rbp-2008]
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
  mov rdx, [rbp-2024]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-2016]
  mov qword ptr [rbp-2016], 0
  mov rdx, [rbp-2024]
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
  mov rdx, [rbp-2048]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-2040]
  mov qword ptr [rbp-2040], 0
  mov rdx, [rbp-2048]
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
  mov rdx, [rbp-2064]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-2056]
  mov qword ptr [rbp-2056], 0
  mov rdx, [rbp-2064]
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
  mov rdx, [rbp-2080]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-2072]
  mov qword ptr [rbp-2072], 0
  mov rdx, [rbp-2080]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-2080], 0
  jmp .L42
  .L41:
  cmp rbx, 9
  jne .L43
  .L41x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-2088], rax
  mov rdx, [rbp-32]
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
  mov rdx, [rbp-2152]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-2144]
  mov qword ptr [rbp-2144], 0
  mov rdx, [rbp-2152]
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
  mov rdx, [rbp-2168]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-2160]
  mov qword ptr [rbp-2160], 0
  mov rdx, [rbp-2168]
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
  mov rdx, [rbp-2184]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-2176]
  mov qword ptr [rbp-2176], 0
  mov rdx, [rbp-2184]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-2184], 0
  jmp .L44
  .L43:
  cmp rbx, 8
  jne .L45
  .L43x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-2192], rax
  mov rdx, [rbp-32]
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
  mov rdx, [rbp-2280]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-2272]
  mov qword ptr [rbp-2272], 0
  mov rdx, [rbp-2280]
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
  mov rdx, [rbp-2296]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-2288]
  mov qword ptr [rbp-2288], 0
  mov rdx, [rbp-2296]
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
  mov rdx, [rbp-2312]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-2304]
  mov qword ptr [rbp-2304], 0
  mov rdx, [rbp-2312]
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
  mov rdx, [rbp-2328]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-2320]
  mov qword ptr [rbp-2320], 0
  mov rdx, [rbp-2328]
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
  mov rdx, [rbp-2344]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-2336]
  mov qword ptr [rbp-2336], 0
  mov rdx, [rbp-2344]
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
  mov rdx, [rbp-2360]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-2352]
  mov qword ptr [rbp-2352], 0
  mov rdx, [rbp-2360]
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
  mov rdx, [rbp-2376]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-2368]
  mov qword ptr [rbp-2368], 0
  mov rdx, [rbp-2376]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-2376], 0
  jmp .L46
  .L45:
  cmp rbx, 7
  jne .L47
  .L45x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-2384], rax
  mov rdx, [rbp-32]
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
  mov rdx, [rbp-2472]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-2464]
  mov qword ptr [rbp-2464], 0
  mov rdx, [rbp-2472]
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
  mov rdx, [rbp-2488]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-2480]
  mov qword ptr [rbp-2480], 0
  mov rdx, [rbp-2488]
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
  mov rdx, [rbp-2504]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-2496]
  mov qword ptr [rbp-2496], 0
  mov rdx, [rbp-2504]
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
  mov rdx, [rbp-2520]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-2512]
  mov qword ptr [rbp-2512], 0
  mov rdx, [rbp-2520]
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
  mov rdx, [rbp-2536]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-2528]
  mov qword ptr [rbp-2528], 0
  mov rdx, [rbp-2536]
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
  mov rdx, [rbp-2552]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-2544]
  mov qword ptr [rbp-2544], 0
  mov rdx, [rbp-2552]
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
  mov rdx, [rbp-2568]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-2560]
  mov qword ptr [rbp-2560], 0
  mov rdx, [rbp-2568]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-2568], 0
  jmp .L48
  .L47:
  cmp rbx, 6
  jne .L49
  .L47x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-2576], rax
  mov rdx, [rbp-32]
  mov rax, [rdx+16]
  mov qword ptr [rbp-2584], rax
  mov rdx, [rbp-32]
  mov rax, [rdx+24]
  mov qword ptr [rbp-2592], rax
  mov rdx, [rbp-32]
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
  mov rdx, [rbp-2672]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-2664]
  mov qword ptr [rbp-2664], 0
  mov rdx, [rbp-2672]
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
  mov rdx, [rbp-2688]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-2680]
  mov qword ptr [rbp-2680], 0
  mov rdx, [rbp-2688]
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
  mov rdx, [rbp-2704]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-2696]
  mov qword ptr [rbp-2696], 0
  mov rdx, [rbp-2704]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-2704], 0
  jmp .L50
  .L49:
  cmp rbx, 5
  jne .L51
  .L49x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-2712], rax
  mov rdx, [rbp-32]
  mov rax, [rdx+16]
  mov qword ptr [rbp-2720], rax
  mov rdx, [rbp-32]
  mov rax, [rdx+24]
  mov rdx, [rbp-32]
  mov rax, [rdx+32]
  mov rdx, [rbp-32]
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
  mov rdx, [rbp-2840]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-2832]
  mov qword ptr [rbp-2832], 0
  mov rdx, [rbp-2840]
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
  mov rdx, [rbp-2856]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-2848]
  mov qword ptr [rbp-2848], 0
  mov rdx, [rbp-2856]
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
  mov rdx, [rbp-2872]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-2864]
  mov qword ptr [rbp-2864], 0
  mov rdx, [rbp-2872]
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
  mov rdx, [rbp-2888]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-2880]
  mov qword ptr [rbp-2880], 0
  mov rdx, [rbp-2888]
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
  mov rdx, [rbp-2904]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-2896]
  mov qword ptr [rbp-2896], 0
  mov rdx, [rbp-2904]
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
  mov rdx, [rbp-2920]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-2912]
  mov qword ptr [rbp-2912], 0
  mov rdx, [rbp-2920]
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
  mov rdx, [rbp-2936]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-2928]
  mov qword ptr [rbp-2928], 0
  mov rdx, [rbp-2936]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-2936], 0
  jmp .L52
  .L51:
  cmp rbx, 4
  jne .L53
  .L51x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-2944], rax
  mov rdx, [rbp-32]
  mov rax, [rdx+16]
  mov qword ptr [rbp-2952], rax
  mov rdx, [rbp-32]
  mov rax, [rdx+24]
  mov qword ptr [rbp-2960], rax
  mov rdx, [rbp-32]
  mov rax, [rdx+32]
  mov qword ptr [rbp-2968], rax
  mov rdx, [rbp-32]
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
  je .L55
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
  mov rdx, [rbp-3104]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-3096]
  mov qword ptr [rbp-3096], 0
  mov rdx, [rbp-3104]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-3104], 0
  jmp .L56
  .L55:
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
  mov rdx, [rbp-3128]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-3120]
  mov qword ptr [rbp-3120], 0
  mov rdx, [rbp-3128]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  .L56:
  mov qword ptr [rbp-3136], rax
  call rt_alloc32
  mov qword ptr [rbp-3144], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-3040]
  mov qword ptr [rbp-3040], 0
  mov rdx, [rbp-3144]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-3136]
  mov qword ptr [rbp-3136], 0
  mov rdx, [rbp-3144]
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
  mov rdx, [rbp-3160]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-3152]
  mov qword ptr [rbp-3152], 0
  mov rdx, [rbp-3160]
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
  mov rdx, [rbp-3176]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-3168]
  mov qword ptr [rbp-3168], 0
  mov rdx, [rbp-3176]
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
  mov rdx, [rbp-3192]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-3184]
  mov qword ptr [rbp-3184], 0
  mov rdx, [rbp-3192]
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
  mov rdx, [rbp-3208]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-3200]
  mov qword ptr [rbp-3200], 0
  mov rdx, [rbp-3208]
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
  mov rdx, [rbp-3224]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-3216]
  mov qword ptr [rbp-3216], 0
  mov rdx, [rbp-3224]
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
  mov rdx, [rbp-3240]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-3232]
  mov qword ptr [rbp-3232], 0
  mov rdx, [rbp-3240]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-3240], 0
  jmp .L54
  .L53:
  cmp rbx, 3
  jne .L57
  .L53x:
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
  mov rdx, [rbp-3312]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-3304]
  mov qword ptr [rbp-3304], 0
  mov rdx, [rbp-3312]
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
  mov rdx, [rbp-3328]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-3320]
  mov qword ptr [rbp-3320], 0
  mov rdx, [rbp-3328]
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
  mov rdx, [rbp-3344]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-3336]
  mov qword ptr [rbp-3336], 0
  mov rdx, [rbp-3344]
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
  mov rdx, [rbp-3360]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-3352]
  mov qword ptr [rbp-3352], 0
  mov rdx, [rbp-3360]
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
  mov rdx, [rbp-3376]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-3368]
  mov qword ptr [rbp-3368], 0
  mov rdx, [rbp-3376]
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
  mov rdx, [rbp-3392]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-3384]
  mov qword ptr [rbp-3384], 0
  mov rdx, [rbp-3392]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-3392], 0
  jmp .L58
  .L57:
  cmp rbx, 2
  jne .L59
  .L57x:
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
  mov rdx, [rbp-3480]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-3472]
  mov qword ptr [rbp-3472], 0
  mov rdx, [rbp-3480]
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
  mov rdx, [rbp-3496]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-3488]
  mov qword ptr [rbp-3488], 0
  mov rdx, [rbp-3496]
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
  mov rdx, [rbp-3512]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-3504]
  mov qword ptr [rbp-3504], 0
  mov rdx, [rbp-3512]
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
  mov rdx, [rbp-3528]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-3520]
  mov qword ptr [rbp-3520], 0
  mov rdx, [rbp-3528]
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
  mov rdx, [rbp-3544]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-3536]
  mov qword ptr [rbp-3536], 0
  mov rdx, [rbp-3544]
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
  mov rdx, [rbp-3560]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-3552]
  mov qword ptr [rbp-3552], 0
  mov rdx, [rbp-3560]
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
  mov rdx, [rbp-3576]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-3568]
  mov qword ptr [rbp-3568], 0
  mov rdx, [rbp-3576]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-3576], 0
  jmp .L60
  .L59:
  cmp rbx, 1
  jne .L61
  .L59x:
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
  mov rdx, [rbp-3648]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-3640]
  mov qword ptr [rbp-3640], 0
  mov rdx, [rbp-3648]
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
  mov rdx, [rbp-3664]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-3656]
  mov qword ptr [rbp-3656], 0
  mov rdx, [rbp-3664]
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
  mov rdx, [rbp-3680]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-3672]
  mov qword ptr [rbp-3672], 0
  mov rdx, [rbp-3680]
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
  mov rdx, [rbp-3696]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-3688]
  mov qword ptr [rbp-3688], 0
  mov rdx, [rbp-3696]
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
  mov rdx, [rbp-3712]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-3704]
  mov qword ptr [rbp-3704], 0
  mov rdx, [rbp-3712]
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
  mov rdx, [rbp-3728]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-3720]
  mov qword ptr [rbp-3720], 0
  mov rdx, [rbp-3728]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-3728], 0
  jmp .L62
  .L61:
  test rbx, rbx
  jne .L63
  .L61x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-3736], rax
  mov rdx, [rbp-32]
  mov rax, [rdx+16]
  mov qword ptr [rbp-3744], rax
  mov rdx, [rbp-32]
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
  mov rdx, [rbp-3856]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-3848]
  mov qword ptr [rbp-3848], 0
  mov rdx, [rbp-3856]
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
  mov rdx, [rbp-3872]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-3864]
  mov qword ptr [rbp-3864], 0
  mov rdx, [rbp-3872]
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
  mov rdx, [rbp-3888]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-3880]
  mov qword ptr [rbp-3880], 0
  mov rdx, [rbp-3888]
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
  mov rdx, [rbp-3904]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-3896]
  mov qword ptr [rbp-3896], 0
  mov rdx, [rbp-3904]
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
  mov rdx, [rbp-3920]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-3912]
  mov qword ptr [rbp-3912], 0
  mov rdx, [rbp-3920]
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
  mov rdx, [rbp-3936]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-3928]
  mov qword ptr [rbp-3928], 0
  mov rdx, [rbp-3936]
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
  mov rdx, [rbp-3952]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-3944]
  mov qword ptr [rbp-3944], 0
  mov rdx, [rbp-3952]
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
  mov rdx, [rbp-3968]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-3960]
  mov qword ptr [rbp-3960], 0
  mov rdx, [rbp-3968]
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
  mov rdx, [rbp-3984]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-3976]
  mov qword ptr [rbp-3976], 0
  mov rdx, [rbp-3984]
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
  mov rdx, [rbp-4000]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-3992]
  mov qword ptr [rbp-3992], 0
  mov rdx, [rbp-4000]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-4000], 0
  jmp .L64
  .L63:
  call rt_trap_impossible
  .L64:
  .L62:
  .L60:
  .L58:
  .L54:
  .L52:
  .L50:
  .L48:
  .L46:
  .L44:
  .L42:
  .L40:
  .L38:
  .L36:
  .L32:
  .L30:
  .L28:
  .L26:
  .L24:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Vunac_x46_Core_x46_Canonical_x46_decRig
vuna_Vunac_x46_Core_x46_Canonical_x46_decRig:
  push rbp
  mov rbp, rsp
  sub rsp, 224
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
  mov rdi, [rbp-16]
  mov rsi, [rbp-24]
  call vuna_Vunac_x46_Base_x46_Encoding_x46_decTag
  mov qword ptr [rbp-40], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-48], rax
  cmp qword ptr [rbp-48], 1
  jne .L68
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov qword ptr [rbp-64], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-72], rax
  mov rdx, [rbp-64]
  mov rax, [rdx+8]
  mov qword ptr [rbp-80], rax
  mov rax, [rbp-72]
  test rax, rax
  jne .L70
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
  jmp .L71
  .L70:
  mov rax, [rbp-72]
  cmp rax, 1
  jne .L72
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
  mov rdx, [rbp-152]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-160], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-168], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-160]
  mov rdx, [rbp-168]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L73
  .L72:
  mov rax, [rbp-72]
  cmp rax, 2
  jne .L74
  call rt_alloc16
  mov qword ptr [rbp-176], rax
  mov rdx, rax
  mov qword ptr [rdx], 2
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
  jmp .L75
  .L74:
  lea rax, [rip + rt_zero_ctor]
  .L75:
  .L73:
  .L71:
  jmp .L69
  .L68:
  cmp qword ptr [rbp-48], 0
  jne .L76
  .L68x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L77
  .L76:
  call rt_trap_impossible
  .L77:
  .L69:
  .L67:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Core_x46_Canonical_x46_decBinder
vuna_Vunac_x46_Core_x46_Canonical_x46_decBinder:
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 240
  mov qword ptr [rbp-8], 0
  mov rbx, rdi
  mov qword ptr [rbp-24], rsi
  .L78:
  test rbx, rbx
  jg .L79
  .L78x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L80
  .L79:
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
  jne .L81
  mov rdx, [rbp-56]
  mov rax, [rdx+8]
  mov qword ptr [rbp-80], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-88], rax
  mov rdx, [rbp-80]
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
  jne .L83
  mov rdx, [rbp-128]
  mov rax, [rdx+8]
  mov qword ptr [rbp-152], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-160], rax
  mov rdx, [rbp-152]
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
  mov rdx, [rbp-192]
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
  mov rdx, [rbp-216]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-224], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-232], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-224]
  mov rdx, [rbp-232]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L84
  .L83:
  cmp qword ptr [rbp-136], 0
  jne .L85
  .L83x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L86
  .L85:
  call rt_trap_impossible
  .L86:
  .L84:
  jmp .L82
  .L81:
  cmp qword ptr [rbp-64], 0
  jne .L87
  .L81x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L88
  .L87:
  call rt_trap_impossible
  .L88:
  .L82:
  .L80:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Vunac_x46_Core_x46_Canonical_x46_decArg
vuna_Vunac_x46_Core_x46_Canonical_x46_decArg:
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
  .L89:
  test rbx, rbx
  jg .L90
  .L89x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L91
  .L90:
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
  jne .L92
  mov rdx, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-80], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-88], rax
  mov rdx, [rbp-80]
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
  jne .L94
  mov rdx, [rbp-128]
  mov qword ptr [rbp-128], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-152], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-160], rax
  mov rdx, [rbp-152]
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
  mov rdx, [rbp-192]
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
  mov rdx, [rbp-216]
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
  mov rdx, [rbp-232]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-232], 0
  jmp .L95
  .L94:
  cmp qword ptr [rbp-136], 0
  jne .L96
  .L94x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L97
  .L96:
  call rt_trap_impossible
  .L97:
  .L95:
  jmp .L93
  .L92:
  cmp qword ptr [rbp-64], 0
  jne .L98
  .L92x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L99
  .L98:
  call rt_trap_impossible
  .L99:
  .L93:
  .L91:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Vunac_x46_Core_x46_Canonical_x46_decAlt
vuna_Vunac_x46_Core_x46_Canonical_x46_decAlt:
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
  .L100:
  test rbx, rbx
  jg .L101
  .L100x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L102
  .L101:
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
  jne .L103
  mov rdx, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-80], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-88], rax
  mov rdx, [rbp-80]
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
  call vuna_Vunac_x46_Base_x46_Encoding_x46_decList_x36_s9190
  mov qword ptr [rbp-128], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-136], rax
  cmp qword ptr [rbp-136], 1
  jne .L105
  mov rdx, [rbp-128]
  mov qword ptr [rbp-128], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-152], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-160], rax
  mov rdx, [rbp-152]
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
  jne .L107
  mov rdx, [rbp-200]
  mov qword ptr [rbp-200], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-224], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-232], rax
  mov rdx, [rbp-224]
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
  mov rdx, [rbp-288]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-280]
  mov qword ptr [rbp-280], 0
  mov rdx, [rbp-288]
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
  mov rdx, [rbp-312]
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
  mov rdx, [rbp-328]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-328], 0
  jmp .L108
  .L107:
  cmp qword ptr [rbp-208], 0
  jne .L109
  .L107x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L110
  .L109:
  call rt_trap_impossible
  .L110:
  .L108:
  jmp .L106
  .L105:
  cmp qword ptr [rbp-136], 0
  jne .L111
  .L105x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L112
  .L111:
  call rt_trap_impossible
  .L112:
  .L106:
  jmp .L104
  .L103:
  cmp qword ptr [rbp-64], 0
  jne .L113
  .L103x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L114
  .L113:
  call rt_trap_impossible
  .L114:
  .L104:
  .L102:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Vunac_x46_Core_x46_Canonical_x46_decTerm
vuna_Vunac_x46_Core_x46_Canonical_x46_decTerm:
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
  .L115:
  test rbx, rbx
  jg .L116
  .L115x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L117
  .L116:
  mov rdi, rbx
  mov rsi, [rbp-24]
  mov qword ptr [rbp-24], 0
  call vuna_Vunac_x46_Base_x46_Encoding_x46_decTag
  mov qword ptr [rbp-40], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-48], rax
  cmp qword ptr [rbp-48], 1
  jne .L118
  mov rdx, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-64], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-72], rax
  mov rdx, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-80], rax
  mov rax, [rbp-72]
  mov qword ptr [rbp-72], 0
  cmp rax, 18
  ja .L140
  lea r11, [rip + .L139]
  jmp qword ptr [r11+rax*8]
  .p2align 3
  .L139:
  .quad .L120
  .quad .L121
  .quad .L122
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
  .L120:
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
  jne .L142
  mov rdx, [rbp-112]
  mov qword ptr [rbp-112], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-136], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-144], rax
  mov rdx, [rbp-136]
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
  jne .L144
  mov rdx, [rbp-184]
  mov qword ptr [rbp-184], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-208], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-216], rax
  mov rdx, [rbp-208]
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
  mov rdx, [rbp-256]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-240]
  mov qword ptr [rbp-240], 0
  mov rdx, [rbp-256]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-248]
  mov qword ptr [rbp-248], 0
  mov rdx, [rbp-256]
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
  mov rdx, [rbp-280]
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
  mov rdx, [rbp-296]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-296], 0
  jmp .L145
  .L144:
  cmp qword ptr [rbp-192], 0
  jne .L146
  .L144x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L147
  .L146:
  call rt_trap_impossible
  .L147:
  .L145:
  jmp .L143
  .L142:
  cmp qword ptr [rbp-120], 0
  jne .L148
  .L142x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L149
  .L148:
  call rt_trap_impossible
  .L149:
  .L143:
  jmp .L141
  .L121:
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
  jne .L150
  mov rdx, [rbp-328]
  mov qword ptr [rbp-328], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-352], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-360], rax
  mov rdx, [rbp-352]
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
  mov rdx, [rbp-384]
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
  mov rdx, [rbp-408]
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
  mov rdx, [rbp-424]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-424], 0
  jmp .L151
  .L150:
  cmp qword ptr [rbp-336], 0
  jne .L152
  .L150x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L153
  .L152:
  call rt_trap_impossible
  .L153:
  .L151:
  jmp .L141
  .L122:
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
  jne .L154
  mov rdx, [rbp-456]
  mov qword ptr [rbp-456], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-480], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-488], rax
  mov rdx, [rbp-480]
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
  mov rdx, [rbp-512]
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
  mov rdx, [rbp-536]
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
  mov rdx, [rbp-552]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-552], 0
  jmp .L155
  .L154:
  cmp qword ptr [rbp-464], 0
  jne .L156
  .L154x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L157
  .L156:
  call rt_trap_impossible
  .L157:
  .L155:
  jmp .L141
  .L123:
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
  jne .L158
  mov rdx, [rbp-584]
  mov qword ptr [rbp-584], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-608], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-616], rax
  mov rdx, [rbp-608]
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
  mov rdx, [rbp-640]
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
  mov rdx, [rbp-664]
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
  mov rdx, [rbp-680]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-680], 0
  jmp .L159
  .L158:
  cmp qword ptr [rbp-592], 0
  jne .L160
  .L158x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L161
  .L160:
  call rt_trap_impossible
  .L161:
  .L159:
  jmp .L141
  .L124:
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
  jne .L162
  mov rdx, [rbp-712]
  mov qword ptr [rbp-712], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-736], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-744], rax
  mov rdx, [rbp-736]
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
  jne .L164
  mov rdx, [rbp-784]
  mov qword ptr [rbp-784], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-808], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-816], rax
  mov rdx, [rbp-808]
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
  jne .L166
  mov rdx, [rbp-856]
  mov qword ptr [rbp-856], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-880], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-888], rax
  mov rdx, [rbp-880]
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
  jne .L168
  mov rdx, [rbp-928]
  mov qword ptr [rbp-928], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-952], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-960], rax
  mov rdx, [rbp-952]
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
  jne .L170
  mov rdx, [rbp-1000]
  mov qword ptr [rbp-1000], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-1024], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-1032], rax
  mov rdx, [rbp-1024]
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
  mov rdx, [rbp-1088]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1056]
  mov qword ptr [rbp-1056], 0
  mov rdx, [rbp-1088]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-1064]
  mov qword ptr [rbp-1064], 0
  mov rdx, [rbp-1088]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-1072]
  mov qword ptr [rbp-1072], 0
  mov rdx, [rbp-1088]
  mov qword ptr [rdx+32], rax
  mov rax, [rbp-1080]
  mov qword ptr [rbp-1080], 0
  mov rdx, [rbp-1088]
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
  mov rdx, [rbp-1112]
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
  mov rdx, [rbp-1128]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-1128], 0
  jmp .L171
  .L170:
  cmp qword ptr [rbp-1008], 0
  jne .L172
  .L170x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L173
  .L172:
  call rt_trap_impossible
  .L173:
  .L171:
  jmp .L169
  .L168:
  cmp qword ptr [rbp-936], 0
  jne .L174
  .L168x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L175
  .L174:
  call rt_trap_impossible
  .L175:
  .L169:
  jmp .L167
  .L166:
  cmp qword ptr [rbp-864], 0
  jne .L176
  .L166x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L177
  .L176:
  call rt_trap_impossible
  .L177:
  .L167:
  jmp .L165
  .L164:
  cmp qword ptr [rbp-792], 0
  jne .L178
  .L164x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L179
  .L178:
  call rt_trap_impossible
  .L179:
  .L165:
  jmp .L163
  .L162:
  cmp qword ptr [rbp-720], 0
  jne .L180
  .L162x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L181
  .L180:
  call rt_trap_impossible
  .L181:
  .L163:
  jmp .L141
  .L125:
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
  jne .L182
  mov rdx, [rbp-1160]
  mov qword ptr [rbp-1160], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-1184], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-1192], rax
  mov rdx, [rbp-1184]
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
  jne .L184
  mov rdx, [rbp-1232]
  mov qword ptr [rbp-1232], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-1256], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-1264], rax
  mov rdx, [rbp-1256]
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
  jne .L186
  mov rdx, [rbp-1304]
  mov qword ptr [rbp-1304], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-1328], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-1336], rax
  mov rdx, [rbp-1328]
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
  mov rdx, [rbp-1392]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1360]
  mov qword ptr [rbp-1360], 0
  mov rdx, [rbp-1392]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-1368]
  mov qword ptr [rbp-1368], 0
  mov rdx, [rbp-1392]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-1376]
  mov qword ptr [rbp-1376], 0
  mov rdx, [rbp-1392]
  mov qword ptr [rdx+32], rax
  mov rax, [rbp-1384]
  mov qword ptr [rbp-1384], 0
  mov rdx, [rbp-1392]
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
  mov rdx, [rbp-1416]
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
  mov rdx, [rbp-1432]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-1432], 0
  jmp .L187
  .L186:
  cmp qword ptr [rbp-1312], 0
  jne .L188
  .L186x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L189
  .L188:
  call rt_trap_impossible
  .L189:
  .L187:
  jmp .L185
  .L184:
  cmp qword ptr [rbp-1240], 0
  jne .L190
  .L184x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L191
  .L190:
  call rt_trap_impossible
  .L191:
  .L185:
  jmp .L183
  .L182:
  cmp qword ptr [rbp-1168], 0
  jne .L192
  .L182x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L193
  .L192:
  call rt_trap_impossible
  .L193:
  .L183:
  jmp .L141
  .L126:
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
  jne .L194
  mov rdx, [rbp-1464]
  mov qword ptr [rbp-1464], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-1488], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-1496], rax
  mov rdx, [rbp-1488]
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
  jne .L196
  mov rdx, [rbp-1536]
  mov qword ptr [rbp-1536], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-1560], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-1568], rax
  mov rdx, [rbp-1560]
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
  jne .L198
  mov rdx, [rbp-1608]
  mov qword ptr [rbp-1608], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-1632], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-1640], rax
  mov rdx, [rbp-1632]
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
  mov rdx, [rbp-1688]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1664]
  mov qword ptr [rbp-1664], 0
  mov rdx, [rbp-1688]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-1672]
  mov qword ptr [rbp-1672], 0
  mov rdx, [rbp-1688]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-1680]
  mov qword ptr [rbp-1680], 0
  mov rdx, [rbp-1688]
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
  mov rdx, [rbp-1712]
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
  mov rdx, [rbp-1728]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-1728], 0
  jmp .L199
  .L198:
  cmp qword ptr [rbp-1616], 0
  jne .L200
  .L198x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L201
  .L200:
  call rt_trap_impossible
  .L201:
  .L199:
  jmp .L197
  .L196:
  cmp qword ptr [rbp-1544], 0
  jne .L202
  .L196x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L203
  .L202:
  call rt_trap_impossible
  .L203:
  .L197:
  jmp .L195
  .L194:
  cmp qword ptr [rbp-1472], 0
  jne .L204
  .L194x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L205
  .L204:
  call rt_trap_impossible
  .L205:
  .L195:
  jmp .L141
  .L127:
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
  jne .L206
  mov rdx, [rbp-1760]
  mov qword ptr [rbp-1760], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-1784], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-1792], rax
  mov rdx, [rbp-1784]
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
  call vuna_Vunac_x46_Base_x46_Encoding_x46_decList_x36_s9191
  mov qword ptr [rbp-1832], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-1840], rax
  cmp qword ptr [rbp-1840], 1
  jne .L208
  mov rdx, [rbp-1832]
  mov qword ptr [rbp-1832], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-1856], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-1864], rax
  mov rdx, [rbp-1856]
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
  mov rdx, [rbp-1896]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1888]
  mov qword ptr [rbp-1888], 0
  mov rdx, [rbp-1896]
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
  mov rdx, [rbp-1920]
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
  mov rdx, [rbp-1936]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-1936], 0
  jmp .L209
  .L208:
  cmp qword ptr [rbp-1840], 0
  jne .L210
  .L208x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L211
  .L210:
  call rt_trap_impossible
  .L211:
  .L209:
  jmp .L207
  .L206:
  cmp qword ptr [rbp-1768], 0
  jne .L212
  .L206x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L213
  .L212:
  call rt_trap_impossible
  .L213:
  .L207:
  jmp .L141
  .L128:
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
  jne .L214
  mov rdx, [rbp-1968]
  mov qword ptr [rbp-1968], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-1992], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-2000], rax
  mov rdx, [rbp-1992]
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
  call vuna_Vunac_x46_Base_x46_Encoding_x46_decList_x36_s9191
  mov qword ptr [rbp-2040], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-2048], rax
  cmp qword ptr [rbp-2048], 1
  jne .L216
  mov rdx, [rbp-2040]
  mov qword ptr [rbp-2040], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-2064], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-2072], rax
  mov rdx, [rbp-2064]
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
  mov rdx, [rbp-2104]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-2096]
  mov qword ptr [rbp-2096], 0
  mov rdx, [rbp-2104]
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
  mov rdx, [rbp-2128]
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
  mov rdx, [rbp-2144]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-2144], 0
  jmp .L217
  .L216:
  cmp qword ptr [rbp-2048], 0
  jne .L218
  .L216x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L219
  .L218:
  call rt_trap_impossible
  .L219:
  .L217:
  jmp .L215
  .L214:
  cmp qword ptr [rbp-1976], 0
  jne .L220
  .L214x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L221
  .L220:
  call rt_trap_impossible
  .L221:
  .L215:
  jmp .L141
  .L129:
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
  jne .L222
  mov rdx, [rbp-2176]
  mov qword ptr [rbp-2176], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-2200], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-2208], rax
  mov rdx, [rbp-2200]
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
  call vuna_Vunac_x46_Base_x46_Encoding_x46_decList_x36_s9192
  mov qword ptr [rbp-2248], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-2256], rax
  cmp qword ptr [rbp-2256], 1
  jne .L224
  mov rdx, [rbp-2248]
  mov qword ptr [rbp-2248], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-2272], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-2280], rax
  mov rdx, [rbp-2272]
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
  mov rdx, [rbp-2312]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-2304]
  mov qword ptr [rbp-2304], 0
  mov rdx, [rbp-2312]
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
  mov rdx, [rbp-2336]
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
  mov rdx, [rbp-2352]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-2352], 0
  jmp .L225
  .L224:
  cmp qword ptr [rbp-2256], 0
  jne .L226
  .L224x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L227
  .L226:
  call rt_trap_impossible
  .L227:
  .L225:
  jmp .L223
  .L222:
  cmp qword ptr [rbp-2184], 0
  jne .L228
  .L222x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L229
  .L228:
  call rt_trap_impossible
  .L229:
  .L223:
  jmp .L141
  .L130:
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
  jne .L230
  mov rdx, [rbp-2384]
  mov qword ptr [rbp-2384], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-2408], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-2416], rax
  mov rdx, [rbp-2408]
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
  jne .L232
  mov rdx, [rbp-2456]
  mov qword ptr [rbp-2456], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-2480], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-2488], rax
  mov rdx, [rbp-2480]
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
  call vuna_Vunac_x46_Base_x46_Encoding_x46_decList_x36_s9190
  mov qword ptr [rbp-2528], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-2536], rax
  cmp qword ptr [rbp-2536], 1
  jne .L234
  mov rdx, [rbp-2528]
  mov qword ptr [rbp-2528], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-2552], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-2560], rax
  mov rdx, [rbp-2552]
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
  jne .L236
  mov rdx, [rbp-2600]
  mov qword ptr [rbp-2600], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-2624], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-2632], rax
  mov rdx, [rbp-2624]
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
  jne .L238
  mov rdx, [rbp-2672]
  mov qword ptr [rbp-2672], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-2696], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-2704], rax
  mov rdx, [rbp-2696]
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
  mov rdx, [rbp-2760]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-2728]
  mov qword ptr [rbp-2728], 0
  mov rdx, [rbp-2760]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-2736]
  mov qword ptr [rbp-2736], 0
  mov rdx, [rbp-2760]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-2744]
  mov qword ptr [rbp-2744], 0
  mov rdx, [rbp-2760]
  mov qword ptr [rdx+32], rax
  mov rax, [rbp-2752]
  mov qword ptr [rbp-2752], 0
  mov rdx, [rbp-2760]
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
  mov rdx, [rbp-2784]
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
  mov rdx, [rbp-2800]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-2800], 0
  jmp .L239
  .L238:
  cmp qword ptr [rbp-2680], 0
  jne .L240
  .L238x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L241
  .L240:
  call rt_trap_impossible
  .L241:
  .L239:
  jmp .L237
  .L236:
  cmp qword ptr [rbp-2608], 0
  jne .L242
  .L236x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L243
  .L242:
  call rt_trap_impossible
  .L243:
  .L237:
  jmp .L235
  .L234:
  cmp qword ptr [rbp-2536], 0
  jne .L244
  .L234x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L245
  .L244:
  call rt_trap_impossible
  .L245:
  .L235:
  jmp .L233
  .L232:
  cmp qword ptr [rbp-2464], 0
  jne .L246
  .L232x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L247
  .L246:
  call rt_trap_impossible
  .L247:
  .L233:
  jmp .L231
  .L230:
  cmp qword ptr [rbp-2392], 0
  jne .L248
  .L230x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L249
  .L248:
  call rt_trap_impossible
  .L249:
  .L231:
  jmp .L141
  .L131:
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
  jne .L250
  mov rdx, [rbp-2832]
  mov qword ptr [rbp-2832], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-2856], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-2864], rax
  mov rdx, [rbp-2856]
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
  jne .L252
  mov rdx, [rbp-2904]
  mov qword ptr [rbp-2904], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-2928], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-2936], rax
  mov rdx, [rbp-2928]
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
  call vuna_Vunac_x46_Base_x46_Encoding_x46_decList_x36_s9190
  mov qword ptr [rbp-2976], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-2984], rax
  cmp qword ptr [rbp-2984], 1
  jne .L254
  mov rdx, [rbp-2976]
  mov qword ptr [rbp-2976], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-3000], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-3008], rax
  mov rdx, [rbp-3000]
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
  call vuna_Vunac_x46_Base_x46_Encoding_x46_decList_x36_s9193
  mov qword ptr [rbp-3048], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-3056], rax
  cmp qword ptr [rbp-3056], 1
  jne .L256
  mov rdx, [rbp-3048]
  mov qword ptr [rbp-3048], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-3072], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-3080], rax
  mov rdx, [rbp-3072]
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
  jne .L258
  mov rdx, [rbp-3120]
  mov qword ptr [rbp-3120], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-3144], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-3152], rax
  mov rdx, [rbp-3144]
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
  mov rdx, [rbp-3208]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-3176]
  mov qword ptr [rbp-3176], 0
  mov rdx, [rbp-3208]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-3184]
  mov qword ptr [rbp-3184], 0
  mov rdx, [rbp-3208]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-3192]
  mov qword ptr [rbp-3192], 0
  mov rdx, [rbp-3208]
  mov qword ptr [rdx+32], rax
  mov rax, [rbp-3200]
  mov qword ptr [rbp-3200], 0
  mov rdx, [rbp-3208]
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
  mov rdx, [rbp-3232]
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
  mov rdx, [rbp-3248]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-3248], 0
  jmp .L259
  .L258:
  cmp qword ptr [rbp-3128], 0
  jne .L260
  .L258x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L261
  .L260:
  call rt_trap_impossible
  .L261:
  .L259:
  jmp .L257
  .L256:
  cmp qword ptr [rbp-3056], 0
  jne .L262
  .L256x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L263
  .L262:
  call rt_trap_impossible
  .L263:
  .L257:
  jmp .L255
  .L254:
  cmp qword ptr [rbp-2984], 0
  jne .L264
  .L254x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L265
  .L264:
  call rt_trap_impossible
  .L265:
  .L255:
  jmp .L253
  .L252:
  cmp qword ptr [rbp-2912], 0
  jne .L266
  .L252x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L267
  .L266:
  call rt_trap_impossible
  .L267:
  .L253:
  jmp .L251
  .L250:
  cmp qword ptr [rbp-2840], 0
  jne .L268
  .L250x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L269
  .L268:
  call rt_trap_impossible
  .L269:
  .L251:
  jmp .L141
  .L132:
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
  jne .L270
  mov rdx, [rbp-3280]
  mov qword ptr [rbp-3280], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-3304], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-3312], rax
  mov rdx, [rbp-3304]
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
  mov rdx, [rbp-3336]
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
  mov rdx, [rbp-3360]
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
  mov rdx, [rbp-3376]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-3376], 0
  jmp .L271
  .L270:
  cmp qword ptr [rbp-3288], 0
  jne .L272
  .L270x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L273
  .L272:
  call rt_trap_impossible
  .L273:
  .L271:
  jmp .L141
  .L133:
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
  jne .L274
  mov rdx, [rbp-3408]
  mov qword ptr [rbp-3408], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-3432], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-3440], rax
  mov rdx, [rbp-3432]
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
  mov rdx, [rbp-3464]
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
  mov rdx, [rbp-3488]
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
  mov rdx, [rbp-3504]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-3504], 0
  jmp .L275
  .L274:
  cmp qword ptr [rbp-3416], 0
  jne .L276
  .L274x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L277
  .L276:
  call rt_trap_impossible
  .L277:
  .L275:
  jmp .L141
  .L134:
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
  jne .L278
  mov rdx, [rbp-3536]
  mov qword ptr [rbp-3536], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-3560], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-3568], rax
  mov rdx, [rbp-3560]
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
  mov rdx, [rbp-3592]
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
  mov rdx, [rbp-3616]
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
  mov rdx, [rbp-3632]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-3632], 0
  jmp .L279
  .L278:
  cmp qword ptr [rbp-3544], 0
  jne .L280
  .L278x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L281
  .L280:
  call rt_trap_impossible
  .L281:
  .L279:
  jmp .L141
  .L135:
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
  jne .L282
  mov rdx, [rbp-3664]
  mov qword ptr [rbp-3664], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-3688], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-3696], rax
  mov rdx, [rbp-3688]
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
  jne .L284
  mov rdx, [rbp-3736]
  mov qword ptr [rbp-3736], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-3760], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-3768], rax
  mov rdx, [rbp-3760]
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
  jne .L286
  mov rdx, [rbp-3808]
  mov qword ptr [rbp-3808], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-3832], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-3840], rax
  mov rdx, [rbp-3832]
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
  mov rdx, [rbp-3880]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-3864]
  mov qword ptr [rbp-3864], 0
  mov rdx, [rbp-3880]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-3872]
  mov qword ptr [rbp-3872], 0
  mov rdx, [rbp-3880]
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
  mov rdx, [rbp-3904]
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
  mov rdx, [rbp-3920]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-3920], 0
  jmp .L287
  .L286:
  cmp qword ptr [rbp-3816], 0
  jne .L288
  .L286x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L289
  .L288:
  call rt_trap_impossible
  .L289:
  .L287:
  jmp .L285
  .L284:
  cmp qword ptr [rbp-3744], 0
  jne .L290
  .L284x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L291
  .L290:
  call rt_trap_impossible
  .L291:
  .L285:
  jmp .L283
  .L282:
  cmp qword ptr [rbp-3672], 0
  jne .L292
  .L282x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L293
  .L292:
  call rt_trap_impossible
  .L293:
  .L283:
  jmp .L141
  .L136:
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
  jne .L294
  mov rdx, [rbp-3952]
  mov qword ptr [rbp-3952], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-3976], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-3984], rax
  mov rdx, [rbp-3976]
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
  mov rdx, [rbp-4008]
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
  mov rdx, [rbp-4032]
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
  mov rdx, [rbp-4048]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-4048], 0
  jmp .L295
  .L294:
  cmp qword ptr [rbp-3960], 0
  jne .L296
  .L294x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L297
  .L296:
  call rt_trap_impossible
  .L297:
  .L295:
  jmp .L141
  .L137:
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
  jne .L298
  mov rdx, [rbp-4080]
  mov qword ptr [rbp-4080], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-4104], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-4112], rax
  mov rdx, [rbp-4104]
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
  call vuna_Vunac_x46_Base_x46_Encoding_x46_decList_x36_s9191
  mov qword ptr [rbp-4152], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-4160], rax
  cmp qword ptr [rbp-4160], 1
  jne .L300
  mov rdx, [rbp-4152]
  mov qword ptr [rbp-4152], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-4176], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-4184], rax
  mov rdx, [rbp-4176]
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
  mov rdx, [rbp-4216]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-4208]
  mov qword ptr [rbp-4208], 0
  mov rdx, [rbp-4216]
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
  mov rdx, [rbp-4240]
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
  mov rdx, [rbp-4256]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-4256], 0
  jmp .L301
  .L300:
  cmp qword ptr [rbp-4160], 0
  jne .L302
  .L300x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L303
  .L302:
  call rt_trap_impossible
  .L303:
  .L301:
  jmp .L299
  .L298:
  cmp qword ptr [rbp-4088], 0
  jne .L304
  .L298x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L305
  .L304:
  call rt_trap_impossible
  .L305:
  .L299:
  jmp .L141
  .L138:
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
  jne .L306
  mov rdx, [rbp-4288]
  mov qword ptr [rbp-4288], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-4312], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-4320], rax
  mov rdx, [rbp-4312]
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
  mov rdx, [rbp-4344]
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
  mov rdx, [rbp-4368]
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
  mov rdx, [rbp-4384]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-4384], 0
  jmp .L307
  .L306:
  cmp qword ptr [rbp-4296], 0
  jne .L308
  .L306x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L309
  .L308:
  call rt_trap_impossible
  .L309:
  .L307:
  jmp .L141
  .L140:
  lea rax, [rip + rt_zero_ctor]
  .L141:
  jmp .L119
  .L118:
  cmp qword ptr [rbp-48], 0
  jne .L310
  .L118x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L311
  .L310:
  call rt_trap_impossible
  .L311:
  .L119:
  .L117:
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
