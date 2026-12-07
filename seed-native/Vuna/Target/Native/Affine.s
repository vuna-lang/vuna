.intel_syntax noprefix
.section .rodata
.Llit_0:
  .quad 3
  .ascii "acc"
.Llit_1:
  .quad 12
  .ascii "loop$sumfast"
.Llit_2:
  .quad 4
  .ascii "$acc"
.Llit_3:
  .quad 7
  .ascii "missing"
.Llit_4:
  .quad 5
  .ascii "$loop"
.Llit_5:
  .quad 8
  .ascii "$sumslow"
.Llit_6:
  .quad 8
  .ascii "$sumfast"
.section .text
.globl vuna_Vuna_x46_Target_x46_Native_x46_Affine_x46_bidOf
vuna_Vuna_x46_Target_x46_Native_x46_Affine_x46_bidOf:
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .p2align 4
  .L0:
  mov rax, [rbp-16]
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Affine_x46_memBinder
vuna_Vuna_x46_Target_x46_Native_x46_Affine_x46_memBinder:
  push rbp
  mov rbp, rsp
  sub rsp, 80
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-80], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L1:
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 1
  jne .L2
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-48], rax
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-56], rax
  mov rdi, [rbp-16]
  call vuna_Vuna_x46_Target_x46_Native_x46_Affine_x46_bidOf
  mov qword ptr [rbp-64], rax
  mov rdi, [rbp-48]
  call vuna_Vuna_x46_Target_x46_Native_x46_Affine_x46_bidOf
  mov qword ptr [rbp-72], rax
  mov rdi, [rbp-64]
  mov rsi, rax
  call rt_eq_int
  test rax, rax
  je .L4
  mov rax, 1
  jmp .L5
  .L4:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-24], rax
  jmp .L1
  .L5:
  jmp .L3
  .L2:
  cmp qword ptr [rbp-40], 0
  jne .L6
  .L2x:
  mov rax, 0
  jmp .L7
  .L6:
  call rt_trap_impossible
  .L7:
  .L3:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Affine_x46_sameBinder
vuna_Vuna_x46_Target_x46_Native_x46_Affine_x46_sameBinder:
  push rbp
  mov rbp, rsp
  sub rsp, 48
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .p2align 4
  .L8:
  mov rdi, [rbp-16]
  call vuna_Vuna_x46_Target_x46_Native_x46_Affine_x46_bidOf
  mov qword ptr [rbp-32], rax
  mov rdi, [rbp-24]
  call vuna_Vuna_x46_Target_x46_Native_x46_Affine_x46_bidOf
  mov qword ptr [rbp-40], rax
  mov rdi, [rbp-32]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp rt_eq_int
.globl vuna_Vuna_x46_Target_x46_Native_x46_Affine_x46_addTerm
vuna_Vuna_x46_Target_x46_Native_x46_Affine_x46_addTerm:
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 304
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-304], 0
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L9:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rbx, [rdx+8]
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-56], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-64], rax
  cmp qword ptr [rbp-64], 1
  jne .L10
  mov rdx, [rbp-56]
  mov rax, [rdx+8]
  mov qword ptr [rbp-72], rax
  mov rdx, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-80], rax
  mov rax, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov qword ptr [rbp-88], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-96], rax
  mov rdx, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-104], rax
  mov rdi, [rbp-40]
  mov rsi, [rbp-96]
  call vuna_Vuna_x46_Target_x46_Native_x46_Affine_x46_sameBinder
  test rax, rax
  je .L12
  mov rax, [rbp-104]
  add rax, rbx
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-112], rax
  test rax, rax
  jne .L14
  mov rax, [rbp-80]
  mov qword ptr [rbp-80], 0
  jmp .L15
  .L14:
  mov rax, [rbp-96]
  mov qword ptr [rbp-96], 0
  mov qword ptr [rbp-120], rax
  mov rax, [rbp-112]
  mov qword ptr [rbp-112], 0
  mov qword ptr [rbp-128], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-136], rax
  mov rax, [rbp-120]
  mov qword ptr [rbp-120], 0
  mov rdx, [rbp-136]
  mov qword ptr [rdx], rax
  mov rax, [rbp-128]
  mov qword ptr [rbp-128], 0
  mov rdx, [rbp-136]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-136], 0
  mov qword ptr [rbp-144], rax
  mov rax, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov qword ptr [rbp-152], rax
  call rt_alloc32
  mov qword ptr [rbp-160], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-144]
  mov qword ptr [rbp-144], 0
  mov rdx, [rbp-160]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-152]
  mov qword ptr [rbp-152], 0
  mov rdx, [rbp-160]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  .L15:
  jmp .L13
  .L12:
  mov rax, [rbp-96]
  mov qword ptr [rbp-96], 0
  mov qword ptr [rbp-168], rax
  mov rax, [rbp-104]
  mov qword ptr [rbp-176], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-184], rax
  mov rax, [rbp-168]
  mov qword ptr [rbp-168], 0
  mov rdx, [rbp-184]
  mov qword ptr [rdx], rax
  mov rax, [rbp-176]
  mov rdx, [rbp-184]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-184], 0
  mov qword ptr [rbp-192], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-200], rax
  mov qword ptr [rbp-208], rbx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-216], rax
  mov rax, [rbp-200]
  mov qword ptr [rbp-200], 0
  mov rdx, [rbp-216]
  mov qword ptr [rdx], rax
  mov rax, rbx
  mov rdx, [rbp-216]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-216], 0
  mov qword ptr [rbp-224], rax
  mov rax, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov qword ptr [rbp-232], rax
  mov rdi, [rbp-224]
  mov qword ptr [rbp-224], 0
  mov rsi, rax
  mov qword ptr [rbp-232], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Affine_x46_addTerm
  mov qword ptr [rbp-240], rax
  call rt_alloc32
  mov qword ptr [rbp-248], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-192]
  mov qword ptr [rbp-192], 0
  mov rdx, [rbp-248]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-240]
  mov qword ptr [rbp-240], 0
  mov rdx, [rbp-248]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  .L13:
  jmp .L11
  .L10:
  cmp qword ptr [rbp-64], 0
  jne .L16
  .L10x:
  test rbx, rbx
  jne .L18
  lea rax, [rip + rt_zero_ctor]
  jmp .L19
  .L18:
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-256], rax
  mov qword ptr [rbp-264], rbx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-272], rax
  mov rax, [rbp-256]
  mov qword ptr [rbp-256], 0
  mov rdx, [rbp-272]
  mov qword ptr [rdx], rax
  mov rax, rbx
  mov rdx, [rbp-272]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-272], 0
  mov qword ptr [rbp-280], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-288], rax
  call rt_alloc32
  mov qword ptr [rbp-296], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-280]
  mov qword ptr [rbp-280], 0
  mov rdx, [rbp-296]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-288]
  mov qword ptr [rbp-288], 0
  mov rdx, [rbp-296]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  .L19:
  jmp .L17
  .L16:
  call rt_trap_impossible
  .L17:
  .L11:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Affine_x46_mergeTerms_lam21
vuna_Vuna_x46_Target_x46_Native_x46_Affine_x46_mergeTerms_lam21:
  push rbp
  mov rbp, rsp
  sub rsp, 48
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-24], rsi
  mov rdi, rsi
  call vuna_Base_x46_Data_x46_Tuple_x46_Ops_x46_secondOf
  mov qword ptr [rbp-32], rax
  mov rax, 0
  mov qword ptr [rbp-40], rax
  mov rdi, [rbp-32]
  mov rsi, rax
  call rt_eq_int
  mov qword ptr [rbp-48], rax
  mov rdi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Core_x46_not
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Affine_x46_mergeTerms_lam22
vuna_Vuna_x46_Target_x46_Native_x46_Affine_x46_mergeTerms_lam22:
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-16], rsi
  mov qword ptr [rbp-24], rdx
  mov rdi, rdx
  mov rsi, [rbp-16]
  call vuna_Vuna_x46_Target_x46_Native_x46_Affine_x46_addTerm
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Affine_x46_mergeTerms
vuna_Vuna_x46_Target_x46_Native_x46_Affine_x46_mergeTerms:
  push rbp
  mov rbp, rsp
  sub rsp, 80
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L20:
  lea rax, [rip + vuna_static_vuna_Vuna_x46_Target_x46_Native_x46_Affine_x46_mergeTerms_lam21_1]
  mov qword ptr [rbp-32], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-40], rax
  mov rdi, [rbp-32]
  mov rsi, rax
  call vuna_Base_x46_Data_x46_List_x46_filter
  mov qword ptr [rbp-48], rax
  lea rax, [rip + vuna_static_vuna_Vuna_x46_Target_x46_Native_x46_Affine_x46_mergeTerms_lam22_2]
  mov qword ptr [rbp-56], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-64], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-72], rax
  mov rdi, [rbp-56]
  mov rsi, [rbp-64]
  mov rdx, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Base_x46_Data_x46_List_x46_foldl
.globl vuna_Vuna_x46_Target_x46_Native_x46_Affine_x46_affZero
vuna_Vuna_x46_Target_x46_Native_x46_Affine_x46_affZero:
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-16], rax
  mov rax, 0
  mov qword ptr [rbp-24], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-32], rax
  mov rax, [rbp-16]
  mov rdx, [rbp-32]
  mov qword ptr [rdx], rax
  mov rax, [rbp-24]
  mov rdx, [rbp-32]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Affine_x46_affConstant
vuna_Vuna_x46_Target_x46_Native_x46_Affine_x46_affConstant:
  push rbp
  mov rbp, rsp
  sub rsp, 48
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .p2align 4
  .L23:
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-24], rax
  mov rax, [rbp-16]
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
.globl vuna_Vuna_x46_Target_x46_Native_x46_Affine_x46_affVar
vuna_Vuna_x46_Target_x46_Native_x46_Affine_x46_affVar:
  push rbp
  mov rbp, rsp
  sub rsp, 96
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L24:
  mov rax, [rbp-16]
  mov qword ptr [rbp-24], rax
  mov rax, 1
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
  mov qword ptr [rbp-48], rdx
  lea rax, [rip + rt_zero_ctor]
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
  mov rax, 0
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
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Affine_x46_affAdd
vuna_Vuna_x46_Target_x46_Native_x46_Affine_x46_affAdd:
  push rbp
  mov rbp, rsp
  sub rsp, 112
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L25:
  mov rax, [rbp-16]
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-48], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-56], rax
  mov rdi, [rbp-40]
  mov rsi, rax
  call vuna_Vuna_x46_Target_x46_Native_x46_Affine_x46_mergeTerms
  mov qword ptr [rbp-64], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-72], rax
  mov rdx, rax
  mov rax, [rdx+8]
  mov qword ptr [rbp-80], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-88], rax
  mov rdx, rax
  mov rax, [rdx+8]
  mov qword ptr [rbp-96], rax
  mov rdi, [rbp-80]
  mov rsi, rax
  call rt_add
  mov qword ptr [rbp-104], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-112], rax
  mov rax, [rbp-64]
  mov rdx, [rbp-112]
  mov qword ptr [rdx], rax
  mov rax, [rbp-104]
  mov rdx, [rbp-112]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Affine_x46_affScale_lam27
vuna_Vuna_x46_Target_x46_Native_x46_Affine_x46_affScale_lam27:
  push rbp
  mov rbp, rsp
  sub rsp, 96
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-96], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  mov rdi, rdx
  call vuna_Base_x46_Data_x46_Tuple_x46_Ops_x46_firstOf
  mov qword ptr [rbp-40], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-48], rax
  mov rdi, [rbp-32]
  call vuna_Base_x46_Data_x46_Tuple_x46_Ops_x46_secondOf
  mov qword ptr [rbp-56], rax
  mov rdi, [rbp-48]
  mov rsi, rax
  call rt_mul
  mov qword ptr [rbp-64], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-40]
  mov rdx, [rbp-72]
  mov qword ptr [rdx], rax
  mov rax, [rbp-64]
  mov rdx, [rbp-72]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-80], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-88], rax
  mov rdi, [rbp-80]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Target_x46_Native_x46_Affine_x46_addTerm
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Affine_x46_affScale
vuna_Vuna_x46_Target_x46_Native_x46_Affine_x46_affScale:
  push rbp
  mov rbp, rsp
  sub rsp, 112
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L26:
  call rt_alloc32
  mov qword ptr [rbp-32], rax
  lea rax, [rip + vuna_Vuna_x46_Target_x46_Native_x46_Affine_x46_affScale_lam27]
  mov rdx, [rbp-32]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-32]
  mov qword ptr [rdx+8], 2
  mov rax, [rbp-16]
  mov rdx, [rbp-32]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-40], rdx
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-48], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-56], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-64], rax
  mov rdi, [rbp-40]
  mov rsi, [rbp-48]
  mov rdx, rax
  call vuna_Base_x46_Data_x46_List_x46_foldl
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-80], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-88], rax
  mov rdx, rax
  mov rax, [rdx+8]
  mov qword ptr [rbp-96], rax
  mov rdi, [rbp-80]
  mov rsi, rax
  call rt_mul
  mov qword ptr [rbp-104], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-112], rax
  mov rax, [rbp-72]
  mov rdx, [rbp-112]
  mov qword ptr [rdx], rax
  mov rax, [rbp-104]
  mov rdx, [rbp-112]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Affine_x46_affSub
vuna_Vuna_x46_Target_x46_Native_x46_Affine_x46_affSub:
  push rbp
  mov rbp, rsp
  sub rsp, 48
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .p2align 4
  .L28:
  mov rax, [rbp-16]
  mov qword ptr [rbp-32], rax
  mov rdi, -1
  mov rsi, [rbp-24]
  call vuna_Vuna_x46_Target_x46_Native_x46_Affine_x46_affScale
  mov qword ptr [rbp-40], rax
  mov rdi, [rbp-32]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Target_x46_Native_x46_Affine_x46_affAdd
.globl vuna_Vuna_x46_Target_x46_Native_x46_Affine_x46_affIsZero
vuna_Vuna_x46_Target_x46_Native_x46_Affine_x46_affIsZero:
  push rbp
  mov rbp, rsp
  sub rsp, 80
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L29:
  mov rax, [rbp-16]
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-32], rax
  mov rdi, rax
  call vuna_Base_x46_Data_x46_List_x46_length
  mov qword ptr [rbp-40], rax
  mov rdi, rax
  call rt_nat_to_int
  mov qword ptr [rbp-48], rax
  mov rax, 0
  mov qword ptr [rbp-56], rax
  mov rdi, [rbp-48]
  mov rsi, rax
  call rt_eq_int
  test rax, rax
  je .L30
  mov rax, [rbp-16]
  mov qword ptr [rbp-64], rax
  mov rdx, rax
  mov rax, [rdx+8]
  mov qword ptr [rbp-72], rax
  mov rax, 0
  mov qword ptr [rbp-80], rax
  mov rdi, [rbp-72]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp rt_eq_int
  .L30:
  mov rax, 0
  .L31:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Affine_x46_affTermsSubset_lam33
vuna_Vuna_x46_Target_x46_Native_x46_Affine_x46_affTermsSubset_lam33:
  push rbp
  mov rbp, rsp
  sub rsp, 64
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-64], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  mov rax, rsi
  test rax, rax
  je .L34
  mov rax, rdx
  mov qword ptr [rbp-40], rax
  mov rdi, rax
  call vuna_Base_x46_Data_x46_Tuple_x46_Ops_x46_firstOf
  mov qword ptr [rbp-48], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-56], rax
  mov rdi, [rbp-48]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Target_x46_Native_x46_Affine_x46_memBinder
  .L34:
  mov rax, 0
  .L35:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Affine_x46_affTermsSubset
vuna_Vuna_x46_Target_x46_Native_x46_Affine_x46_affTermsSubset:
  push rbp
  mov rbp, rsp
  sub rsp, 64
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L32:
  call rt_alloc32
  mov qword ptr [rbp-32], rax
  lea rax, [rip + vuna_Vuna_x46_Target_x46_Native_x46_Affine_x46_affTermsSubset_lam33]
  mov rdx, [rbp-32]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-32]
  mov qword ptr [rdx+8], 2
  mov rax, [rbp-16]
  mov rdx, [rbp-32]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-40], rdx
  mov rax, 1
  mov qword ptr [rbp-48], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-56], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-64], rax
  mov rdi, [rbp-40]
  mov rsi, [rbp-48]
  mov rdx, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Base_x46_Data_x46_List_x46_foldl
.globl vuna_gv_Vuna_x46_Target_x46_Native_x46_Affine_x46_affScale
vuna_gv_Vuna_x46_Target_x46_Native_x46_Affine_x46_affScale:
  mov rdi, rsi
  mov rsi, rdx
  jmp vuna_Vuna_x46_Target_x46_Native_x46_Affine_x46_affScale
.globl vuna_gv_Vuna_x46_Target_x46_Native_x46_Affine_x46_affSub
vuna_gv_Vuna_x46_Target_x46_Native_x46_Affine_x46_affSub:
  mov rdi, rsi
  mov rsi, rdx
  jmp vuna_Vuna_x46_Target_x46_Native_x46_Affine_x46_affSub
.globl vuna_gv_Vuna_x46_Target_x46_Native_x46_Affine_x46_affAdd
vuna_gv_Vuna_x46_Target_x46_Native_x46_Affine_x46_affAdd:
  mov rdi, rsi
  mov rsi, rdx
  jmp vuna_Vuna_x46_Target_x46_Native_x46_Affine_x46_affAdd
.globl vuna_Vuna_x46_Target_x46_Native_x46_Affine_x46_affOf
vuna_Vuna_x46_Target_x46_Native_x46_Affine_x46_affOf:
  push rbp
  mov rbp, rsp
  sub rsp, 816
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-816], 0
  mov qword ptr [rbp-648], 0
  mov qword ptr [rbp-640], 0
  mov qword ptr [rbp-608], 0
  mov qword ptr [rbp-536], 0
  mov qword ptr [rbp-528], 0
  mov qword ptr [rbp-496], 0
  mov qword ptr [rbp-416], 0
  mov qword ptr [rbp-304], 0
  mov qword ptr [rbp-248], 0
  mov qword ptr [rbp-240], 0
  mov qword ptr [rbp-120], 0
  mov qword ptr [rbp-112], 0
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L36:
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 15
  jne .L37
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-48], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-24], rax
  jmp .L36
  .L37:
  cmp qword ptr [rbp-40], 7
  jne .L39
  .L37x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov rdx, [rbp-32]
  mov rax, [rdx+16]
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+24]
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], rax
  mov rax, [rbp-72]
  mov qword ptr [rbp-24], rax
  jmp .L36
  .L39:
  cmp qword ptr [rbp-40], 6
  jne .L41
  .L39x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-80], rax
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-88], rax
  mov rax, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov qword ptr [rbp-96], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-104], rax
  cmp qword ptr [rbp-104], 0
  jne .L43
  mov rdx, [rbp-96]
  mov qword ptr [rbp-96], 0
  mov rdx, [rdx+8]
  mov rax, [rdx]
  mov qword ptr [rbp-128], rax
  cmp qword ptr [rbp-128], 2
  jne .L45
  mov rax, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov qword ptr [rbp-136], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-144], rax
  cmp qword ptr [rbp-144], 1
  jne .L47
  mov rdx, [rbp-136]
  mov rax, [rdx+8]
  mov qword ptr [rbp-152], rax
  mov rdx, [rbp-136]
  mov qword ptr [rbp-136], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-160], rax
  mov rax, [rbp-152]
  mov qword ptr [rbp-168], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-176], rax
  cmp qword ptr [rbp-176], 8
  jne .L49
  mov rdx, [rbp-168]
  mov qword ptr [rbp-168], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-184], rax
  mov rax, [rbp-160]
  mov qword ptr [rbp-160], 0
  mov qword ptr [rbp-192], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-200], rax
  cmp qword ptr [rbp-200], 1
  jne .L51
  mov rdx, [rbp-192]
  mov rax, [rdx+8]
  mov qword ptr [rbp-208], rax
  mov rdx, [rbp-192]
  mov qword ptr [rbp-192], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-216], rax
  mov rax, [rbp-208]
  mov qword ptr [rbp-224], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-232], rax
  cmp qword ptr [rbp-232], 8
  jne .L53
  mov rdx, [rbp-224]
  mov qword ptr [rbp-224], 0
  mov rax, [rdx+8]
  mov rax, [rbp-216]
  mov qword ptr [rbp-216], 0
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-256], rax
  cmp qword ptr [rbp-256], 0
  jne .L55
  mov rax, [rip + rt_caf_Functor_1585bd5821564ec3_Base_x36_46_x36_Data_x36_46_x36_Maybe_x36_46_x36_Maybe]
  mov qword ptr [rbp-264], rax
  lea rax, [rip + vuna_static_vuna_gv_Vuna_x46_Target_x46_Native_x46_Affine_x46_affScale_2]
  mov qword ptr [rbp-272], rax
  mov rax, [rbp-184]
  mov qword ptr [rbp-280], rax
  mov rax, [rbp-272]
  mov rax, [rax+8]
  cmp rax, 1
  jne .L57
  mov rsi, [rbp-280]
  mov rdi, [rbp-272]
  mov qword ptr [rbp-272], 0
  mov r11, [rdi]
  call r11
  jmp .L58
  .L57:
  sub rsp, 8
  mov rax, [rbp-280]
  push rax
  mov rdx, rsp
  mov rsi, 1
  mov rdi, [rbp-272]
  call rt_apply
  add rsp, 16
  .L58:
  mov qword ptr [rbp-288], rax
  mov rdi, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov rsi, [rbp-208]
  mov qword ptr [rbp-208], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Affine_x46_affOf
  mov qword ptr [rbp-296], rax
  mov rdi, [rbp-264]
  mov qword ptr [rbp-264], 0
  mov rsi, [rbp-288]
  mov qword ptr [rbp-288], 0
  mov rdx, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Core_x46_fmap
  .L55:
  lea rax, [rip + rt_zero_ctor]
  .L56:
  jmp .L54
  .L53:
  mov rax, [rbp-216]
  mov qword ptr [rbp-216], 0
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-312], rax
  cmp qword ptr [rbp-312], 0
  jne .L59
  mov rax, [rip + rt_caf_Functor_1585bd5821564ec3_Base_x36_46_x36_Data_x36_46_x36_Maybe_x36_46_x36_Maybe]
  mov qword ptr [rbp-320], rax
  lea rax, [rip + vuna_static_vuna_gv_Vuna_x46_Target_x46_Native_x46_Affine_x46_affScale_2]
  mov qword ptr [rbp-328], rax
  mov rax, [rbp-184]
  mov qword ptr [rbp-336], rax
  mov rax, [rbp-328]
  mov rax, [rax+8]
  cmp rax, 1
  jne .L61
  mov rsi, [rbp-336]
  mov rdi, [rbp-328]
  mov qword ptr [rbp-328], 0
  mov r11, [rdi]
  call r11
  jmp .L62
  .L61:
  sub rsp, 8
  mov rax, [rbp-336]
  push rax
  mov rdx, rsp
  mov rsi, 1
  mov rdi, [rbp-328]
  call rt_apply
  add rsp, 16
  .L62:
  mov qword ptr [rbp-344], rax
  mov rdi, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov rsi, [rbp-208]
  mov qword ptr [rbp-208], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Affine_x46_affOf
  mov qword ptr [rbp-352], rax
  mov rdi, [rbp-320]
  mov qword ptr [rbp-320], 0
  mov rsi, [rbp-344]
  mov qword ptr [rbp-344], 0
  mov rdx, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Core_x46_fmap
  .L59:
  lea rax, [rip + rt_zero_ctor]
  .L60:
  .L54:
  jmp .L52
  .L51:
  lea rax, [rip + rt_zero_ctor]
  .L52:
  jmp .L50
  .L49:
  mov rax, [rbp-160]
  mov qword ptr [rbp-160], 0
  mov qword ptr [rbp-360], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-368], rax
  cmp qword ptr [rbp-368], 1
  jne .L63
  mov rdx, [rbp-360]
  mov rax, [rdx+8]
  mov qword ptr [rbp-376], rax
  mov rdx, [rbp-360]
  mov qword ptr [rbp-360], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-384], rax
  mov rax, [rbp-376]
  mov qword ptr [rbp-376], 0
  mov qword ptr [rbp-392], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-400], rax
  cmp qword ptr [rbp-400], 8
  jne .L65
  mov rdx, [rbp-392]
  mov qword ptr [rbp-392], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-408], rax
  mov rax, [rbp-384]
  mov qword ptr [rbp-384], 0
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-424], rax
  cmp qword ptr [rbp-424], 0
  jne .L67
  mov rax, [rip + rt_caf_Functor_1585bd5821564ec3_Base_x36_46_x36_Data_x36_46_x36_Maybe_x36_46_x36_Maybe]
  mov qword ptr [rbp-432], rax
  lea rax, [rip + vuna_static_vuna_gv_Vuna_x46_Target_x46_Native_x46_Affine_x46_affScale_2]
  mov qword ptr [rbp-440], rax
  mov rax, [rbp-408]
  mov qword ptr [rbp-448], rax
  mov rax, [rbp-440]
  mov rax, [rax+8]
  cmp rax, 1
  jne .L69
  mov rsi, [rbp-448]
  mov rdi, [rbp-440]
  mov qword ptr [rbp-440], 0
  mov r11, [rdi]
  call r11
  jmp .L70
  .L69:
  sub rsp, 8
  mov rax, [rbp-448]
  push rax
  mov rdx, rsp
  mov rsi, 1
  mov rdi, [rbp-440]
  call rt_apply
  add rsp, 16
  .L70:
  mov qword ptr [rbp-456], rax
  mov rdi, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov rsi, [rbp-152]
  mov qword ptr [rbp-152], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Affine_x46_affOf
  mov qword ptr [rbp-464], rax
  mov rdi, [rbp-432]
  mov qword ptr [rbp-432], 0
  mov rsi, [rbp-456]
  mov qword ptr [rbp-456], 0
  mov rdx, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Core_x46_fmap
  .L67:
  lea rax, [rip + rt_zero_ctor]
  .L68:
  jmp .L66
  .L65:
  lea rax, [rip + rt_zero_ctor]
  .L66:
  jmp .L64
  .L63:
  lea rax, [rip + rt_zero_ctor]
  .L64:
  .L50:
  jmp .L48
  .L47:
  lea rax, [rip + rt_zero_ctor]
  .L48:
  jmp .L46
  .L45:
  cmp qword ptr [rbp-128], 1
  jne .L71
  .L45x:
  mov rax, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov qword ptr [rbp-472], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-480], rax
  cmp qword ptr [rbp-480], 1
  jne .L73
  mov rdx, [rbp-472]
  mov rax, [rdx+8]
  mov qword ptr [rbp-488], rax
  mov rdx, [rbp-472]
  mov qword ptr [rbp-472], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-504], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-512], rax
  cmp qword ptr [rbp-512], 1
  jne .L75
  mov rdx, [rbp-504]
  mov rax, [rdx+8]
  mov qword ptr [rbp-520], rax
  mov rdx, [rbp-504]
  mov qword ptr [rbp-504], 0
  mov rdx, [rdx+16]
  mov rax, [rdx]
  mov qword ptr [rbp-544], rax
  cmp qword ptr [rbp-544], 0
  jne .L77
  lea rax, [rip + vuna_static_vuna_gv_Vuna_x46_Target_x46_Native_x46_Affine_x46_affSub_2]
  mov qword ptr [rbp-552], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-560], rax
  mov rax, [rbp-488]
  mov qword ptr [rbp-488], 0
  mov qword ptr [rbp-568], rax
  mov rax, [rbp-520]
  mov qword ptr [rbp-520], 0
  mov qword ptr [rbp-576], rax
  mov rdi, [rbp-552]
  mov qword ptr [rbp-552], 0
  mov rsi, [rbp-560]
  mov qword ptr [rbp-560], 0
  mov rdx, [rbp-568]
  mov qword ptr [rbp-568], 0
  mov rcx, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Target_x46_Native_x46_Affine_x46_affBin
  .L77:
  lea rax, [rip + rt_zero_ctor]
  .L78:
  jmp .L76
  .L75:
  lea rax, [rip + rt_zero_ctor]
  .L76:
  jmp .L74
  .L73:
  lea rax, [rip + rt_zero_ctor]
  .L74:
  jmp .L72
  .L71:
  cmp qword ptr [rbp-128], 0
  jne .L79
  .L71x:
  mov rax, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov qword ptr [rbp-584], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-592], rax
  cmp qword ptr [rbp-592], 1
  jne .L81
  mov rdx, [rbp-584]
  mov rax, [rdx+8]
  mov qword ptr [rbp-600], rax
  mov rdx, [rbp-584]
  mov qword ptr [rbp-584], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-616], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-624], rax
  cmp qword ptr [rbp-624], 1
  jne .L83
  mov rdx, [rbp-616]
  mov rax, [rdx+8]
  mov qword ptr [rbp-632], rax
  mov rdx, [rbp-616]
  mov qword ptr [rbp-616], 0
  mov rdx, [rdx+16]
  mov rax, [rdx]
  mov qword ptr [rbp-656], rax
  cmp qword ptr [rbp-656], 0
  jne .L85
  lea rax, [rip + vuna_static_vuna_gv_Vuna_x46_Target_x46_Native_x46_Affine_x46_affAdd_2]
  mov qword ptr [rbp-664], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-672], rax
  mov rax, [rbp-600]
  mov qword ptr [rbp-600], 0
  mov qword ptr [rbp-680], rax
  mov rax, [rbp-632]
  mov qword ptr [rbp-632], 0
  mov qword ptr [rbp-688], rax
  mov rdi, [rbp-664]
  mov qword ptr [rbp-664], 0
  mov rsi, [rbp-672]
  mov qword ptr [rbp-672], 0
  mov rdx, [rbp-680]
  mov qword ptr [rbp-680], 0
  mov rcx, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Target_x46_Native_x46_Affine_x46_affBin
  .L85:
  lea rax, [rip + rt_zero_ctor]
  .L86:
  jmp .L84
  .L83:
  lea rax, [rip + rt_zero_ctor]
  .L84:
  jmp .L82
  .L81:
  lea rax, [rip + rt_zero_ctor]
  .L82:
  jmp .L80
  .L79:
  lea rax, [rip + rt_zero_ctor]
  .L80:
  .L72:
  .L46:
  jmp .L44
  .L43:
  lea rax, [rip + rt_zero_ctor]
  .L44:
  jmp .L42
  .L41:
  cmp qword ptr [rbp-40], 0
  jne .L87
  .L41x:
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-696], rax
  mov rdi, rax
  mov rsi, [rbp-16]
  mov qword ptr [rbp-16], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Affine_x46_memBinder
  test rax, rax
  je .L89
  mov rax, [rbp-696]
  mov qword ptr [rbp-696], 0
  mov qword ptr [rbp-704], rax
  mov rax, 1
  mov qword ptr [rbp-712], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-720], rax
  mov rax, [rbp-704]
  mov qword ptr [rbp-704], 0
  mov rdx, [rbp-720]
  mov qword ptr [rdx], rax
  mov rax, [rbp-712]
  mov rdx, [rbp-720]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-720], 0
  mov qword ptr [rbp-728], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-736], rax
  call rt_alloc32
  mov qword ptr [rbp-744], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-728]
  mov qword ptr [rbp-728], 0
  mov rdx, [rbp-744]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-736]
  mov qword ptr [rbp-736], 0
  mov rdx, [rbp-744]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-744], 0
  mov qword ptr [rbp-752], rax
  mov rax, 0
  mov qword ptr [rbp-760], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-768], rax
  mov rax, [rbp-752]
  mov qword ptr [rbp-752], 0
  mov rdx, [rbp-768]
  mov qword ptr [rdx], rax
  mov rax, [rbp-760]
  mov rdx, [rbp-768]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-768], 0
  mov qword ptr [rbp-776], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-784], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-776]
  mov qword ptr [rbp-776], 0
  mov rdx, [rbp-784]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-784], 0
  jmp .L90
  .L89:
  lea rax, [rip + rt_zero_ctor]
  .L90:
  jmp .L88
  .L87:
  cmp qword ptr [rbp-40], 8
  jne .L91
  .L87x:
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-792], rax
  mov rdi, rax
  call vuna_Vuna_x46_Target_x46_Native_x46_Affine_x46_affConstant
  mov qword ptr [rbp-800], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-808], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-800]
  mov qword ptr [rbp-800], 0
  mov rdx, [rbp-808]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-808], 0
  jmp .L92
  .L91:
  lea rax, [rip + rt_zero_ctor]
  .L92:
  .L88:
  .L42:
  .L40:
  .L38:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Affine_x46_affBin
vuna_Vuna_x46_Target_x46_Native_x46_Affine_x46_affBin:
  push rbp
  mov rbp, rsp
  sub rsp, 128
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  mov qword ptr [rbp-40], rcx
  .L93:
  mov rdi, [rbp-24]
  mov rsi, [rbp-32]
  mov qword ptr [rbp-32], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Affine_x46_affOf
  mov qword ptr [rbp-48], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-56], rax
  cmp qword ptr [rbp-56], 0
  jne .L94
  lea rax, [rip + rt_zero_ctor]
  jmp .L95
  .L94:
  cmp qword ptr [rbp-56], 1
  jne .L96
  .L94x:
  mov rdx, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-64], rax
  mov rdi, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rsi, [rbp-40]
  mov qword ptr [rbp-40], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Affine_x46_affOf
  mov qword ptr [rbp-72], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-80], rax
  cmp qword ptr [rbp-80], 0
  jne .L98
  lea rax, [rip + rt_zero_ctor]
  jmp .L99
  .L98:
  cmp qword ptr [rbp-80], 1
  jne .L100
  .L98x:
  mov rdx, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-88], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-96], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-104], rax
  mov rax, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov qword ptr [rbp-112], rax
  mov rax, [rbp-96]
  mov rax, [rax+8]
  cmp rax, 2
  jne .L102
  mov rsi, [rbp-104]
  mov qword ptr [rbp-104], 0
  mov rdx, [rbp-112]
  mov qword ptr [rbp-112], 0
  mov rdi, [rbp-96]
  mov qword ptr [rbp-96], 0
  mov r11, [rdi]
  call r11
  jmp .L103
  .L102:
  mov rax, [rbp-112]
  push rax
  mov rax, [rbp-104]
  push rax
  mov rdx, rsp
  mov rsi, 2
  mov rdi, [rbp-96]
  call rt_apply
  add rsp, 16
  .L103:
  mov qword ptr [rbp-120], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-128], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-120]
  mov qword ptr [rbp-120], 0
  mov rdx, [rbp-128]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-128], 0
  jmp .L101
  .L100:
  call rt_trap_impossible
  .L101:
  .L99:
  jmp .L97
  .L96:
  call rt_trap_impossible
  .L97:
  .L95:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Affine_x46_termOf
vuna_Vuna_x46_Target_x46_Native_x46_Affine_x46_termOf:
  push rbp
  mov rbp, rsp
  sub rsp, 304
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L104:
  mov rdi, [rbp-16]
  call vuna_Base_x46_Data_x46_Tuple_x46_Ops_x46_firstOf
  mov qword ptr [rbp-24], rax
  mov rdi, [rbp-16]
  call vuna_Base_x46_Data_x46_Tuple_x46_Ops_x46_secondOf
  mov qword ptr [rbp-32], rax
  cmp rax, 1
  jne .L105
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
  mov rax, rdx
  jmp .L106
  .L105:
  mov rax, [rbp-32]
  cmp rax, -1
  jne .L107
  call rt_alloc16
  mov qword ptr [rbp-56], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov qword ptr [rbp-64], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-72], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-64]
  mov rdx, [rbp-72]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-80], rdx
  mov rax, 0
  mov qword ptr [rbp-88], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-96], rax
  mov rdx, rax
  mov qword ptr [rdx], 8
  mov rax, [rbp-88]
  mov rdx, [rbp-96]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-104], rdx
  mov rax, [rbp-24]
  mov qword ptr [rbp-112], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-120], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-112]
  mov rdx, [rbp-120]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-128], rdx
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-136], rax
  call rt_alloc32
  mov qword ptr [rbp-144], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-128]
  mov rdx, [rbp-144]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-136]
  mov rdx, [rbp-144]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-152], rdx
  call rt_alloc32
  mov qword ptr [rbp-160], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-104]
  mov rdx, [rbp-160]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-152]
  mov rdx, [rbp-160]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-168], rdx
  call rt_alloc32
  mov qword ptr [rbp-176], rax
  mov rdx, rax
  mov qword ptr [rdx], 6
  mov rax, [rbp-80]
  mov rdx, [rbp-176]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-168]
  mov rdx, [rbp-176]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  jmp .L108
  .L107:
  call rt_alloc16
  mov qword ptr [rbp-184], rax
  mov rdx, rax
  mov qword ptr [rdx], 2
  mov qword ptr [rbp-192], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-200], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-192]
  mov rdx, [rbp-200]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-208], rdx
  mov rax, [rbp-24]
  mov qword ptr [rbp-216], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-224], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-216]
  mov rdx, [rbp-224]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-232], rdx
  mov rax, [rbp-32]
  mov qword ptr [rbp-240], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-248], rax
  mov rdx, rax
  mov qword ptr [rdx], 8
  mov rax, [rbp-240]
  mov rdx, [rbp-248]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-256], rdx
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-264], rax
  call rt_alloc32
  mov qword ptr [rbp-272], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-256]
  mov rdx, [rbp-272]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-264]
  mov rdx, [rbp-272]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-280], rdx
  call rt_alloc32
  mov qword ptr [rbp-288], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-232]
  mov rdx, [rbp-288]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-280]
  mov rdx, [rbp-288]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-296], rdx
  call rt_alloc32
  mov qword ptr [rbp-304], rax
  mov rdx, rax
  mov qword ptr [rdx], 6
  mov rax, [rbp-208]
  mov rdx, [rbp-304]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-296]
  mov rdx, [rbp-304]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  .L108:
  .L106:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Affine_x46_foldAdd_lam114
vuna_Vuna_x46_Target_x46_Native_x46_Affine_x46_foldAdd_lam114:
  push rbp
  mov rbp, rsp
  sub rsp, 112
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rsi
  mov qword ptr [rbp-24], rdx
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-32], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-40], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-32]
  mov rdx, [rbp-40]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-48], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-56], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-64], rax
  lea rax, [rip + rt_zero_ctor]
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
  mov rax, rdx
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
  mov rax, rdx
  mov qword ptr [rbp-104], rax
  call rt_alloc32
  mov qword ptr [rbp-112], rax
  mov rdx, rax
  mov qword ptr [rdx], 6
  mov rax, [rbp-48]
  mov rdx, [rbp-112]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-104]
  mov rdx, [rbp-112]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Affine_x46_foldAdd
vuna_Vuna_x46_Target_x46_Native_x46_Affine_x46_foldAdd:
  push rbp
  mov rbp, rsp
  sub rsp, 112
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L109:
  mov rax, [rbp-16]
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-32], rax
  cmp qword ptr [rbp-32], 1
  jne .L110
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov qword ptr [rbp-40], rax
  mov rdx, [rbp-24]
  mov rax, [rdx+16]
  mov qword ptr [rbp-48], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-64], rax
  cmp qword ptr [rbp-64], 0
  jne .L112
  mov rax, [rbp-40]
  jmp .L113
  .L112:
  lea rax, [rip + vuna_static_vuna_Vuna_x46_Target_x46_Native_x46_Affine_x46_foldAdd_lam114_2]
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-80], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-88], rax
  mov rdi, [rbp-72]
  mov rsi, [rbp-80]
  mov rdx, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Base_x46_Data_x46_List_x46_foldl
  .L113:
  jmp .L111
  .L110:
  cmp qword ptr [rbp-32], 0
  jne .L115
  .L110x:
  mov rax, 0
  mov qword ptr [rbp-96], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-104], rax
  mov rdx, rax
  mov qword ptr [rdx], 8
  mov rax, [rbp-96]
  mov rdx, [rbp-104]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L116
  .L115:
  call rt_trap_impossible
  .L116:
  .L111:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_gv_Vuna_x46_Target_x46_Native_x46_Affine_x46_termOf
vuna_gv_Vuna_x46_Target_x46_Native_x46_Affine_x46_termOf:
  mov rdi, rsi
  jmp vuna_Vuna_x46_Target_x46_Native_x46_Affine_x46_termOf
.globl vuna_Vuna_x46_Target_x46_Native_x46_Affine_x46_affToIr
vuna_Vuna_x46_Target_x46_Native_x46_Affine_x46_affToIr:
  push rbp
  mov rbp, rsp
  sub rsp, 192
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L117:
  mov rax, [rbp-16]
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rdx, [rdx]
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 0
  jne .L118
  mov rax, [rbp-16]
  mov qword ptr [rbp-48], rax
  mov rdx, rax
  mov rax, [rdx+8]
  mov qword ptr [rbp-56], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-64], rax
  mov rdx, rax
  mov qword ptr [rdx], 8
  mov rax, [rbp-56]
  mov rdx, [rbp-64]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L119
  .L118:
  lea rax, [rip + vuna_static_vuna_gv_Vuna_x46_Target_x46_Native_x46_Affine_x46_termOf_1]
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-80], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-88], rax
  mov rdi, [rbp-72]
  mov rsi, rax
  call vuna_Base_x46_Data_x46_List_x46_map
  mov qword ptr [rbp-96], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-104], rax
  mov rdx, rax
  mov rax, [rdx+8]
  mov qword ptr [rbp-112], rax
  mov rax, 0
  mov qword ptr [rbp-120], rax
  mov rdi, [rbp-112]
  mov rsi, rax
  call rt_eq_int
  test rax, rax
  je .L120
  mov rax, [rbp-96]
  jmp .L121
  .L120:
  mov rax, [rbp-96]
  mov qword ptr [rbp-128], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-136], rax
  mov rdx, rax
  mov rax, [rdx+8]
  mov qword ptr [rbp-144], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-152], rax
  mov rdx, rax
  mov qword ptr [rdx], 8
  mov rax, [rbp-144]
  mov rdx, [rbp-152]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-160], rdx
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-168], rax
  call rt_alloc32
  mov qword ptr [rbp-176], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-160]
  mov rdx, [rbp-176]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-168]
  mov rdx, [rbp-176]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-184], rax
  mov rdi, [rbp-128]
  mov rsi, rax
  call vuna_Base_x46_Data_x46_List_x46_append
  .L121:
  mov qword ptr [rbp-192], rax
  mov rdi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Target_x46_Native_x46_Affine_x46_foldAdd
  .L119:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Affine_x46_intArrowTy
vuna_Vuna_x46_Target_x46_Native_x46_Affine_x46_intArrowTy:
  push rbp
  mov rbp, rsp
  sub rsp, 64
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L122:
  mov rax, [rbp-16]
  cmp rax, 1
  jg .L123
  call rt_alloc16
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, rdx
  mov qword ptr [rbp-24], 0
  jmp .L124
  .L123:
  call rt_alloc16
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, rdx
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-40], rax
  mov rax, [rbp-16]
  sub rax, 1
  mov qword ptr [rbp-48], rax
  mov rdi, rax
  call vuna_Vuna_x46_Target_x46_Native_x46_Affine_x46_intArrowTy
  mov qword ptr [rbp-56], rax
  call rt_alloc32
  mov qword ptr [rbp-64], rax
  mov rdx, rax
  mov qword ptr [rdx], 9
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rdx, [rbp-64]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov rdx, [rbp-64]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  .L124:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Affine_x46_indexGo
vuna_Vuna_x46_Target_x46_Native_x46_Affine_x46_indexGo:
  push rbx
  push r12
  push rbp
  mov rbp, rsp
  sub rsp, 80
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-16], 0
  mov r12, rdi
  mov rbx, rsi
  mov qword ptr [rbp-32], rdx
  .L125:
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-40], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-48], rax
  cmp qword ptr [rbp-48], 1
  jne .L126
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov qword ptr [rbp-56], rax
  mov rdx, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-64], rax
  mov rax, [rbp-56]
  cmp rax, rbx
  jne .L128
  mov rax, r12
  shl rax, 1
  sar rax, 1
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
  mov qword ptr [rbp-80], 0
  jmp .L129
  .L128:
  add r12, 1
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-32], rax
  jmp .L125
  .L129:
  jmp .L127
  .L126:
  cmp qword ptr [rbp-48], 0
  jne .L130
  .L126x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L131
  .L130:
  call rt_trap_impossible
  .L131:
  .L127:
  mov rsp, rbp
  pop rbp
  pop r12
  pop rbx
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Affine_x46_indexOfBid
vuna_Vuna_x46_Target_x46_Native_x46_Affine_x46_indexOfBid:
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .p2align 4
  .L132:
  mov rdi, 0
  mov rsi, [rbp-16]
  mov rdx, [rbp-24]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Target_x46_Native_x46_Affine_x46_indexGo
.globl vuna_Vuna_x46_Target_x46_Native_x46_Affine_x46_nthAff
vuna_Vuna_x46_Target_x46_Native_x46_Affine_x46_nthAff:
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 80
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-80], 0
  mov qword ptr [rbp-16], 0
  mov rbx, rdi
  mov qword ptr [rbp-24], rsi
  .L133:
  test rbx, rbx
  jge .L134
  .L133x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L135
  .L134:
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 0
  jne .L136
  lea rax, [rip + rt_zero_ctor]
  jmp .L137
  .L136:
  cmp qword ptr [rbp-40], 1
  jne .L138
  .L136x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-48], rax
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-56], rax
  test rbx, rbx
  jne .L140
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-64], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-72], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov rdx, [rbp-72]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-72], 0
  jmp .L141
  .L140:
  sub rbx, 1
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-24], rax
  jmp .L133
  .L141:
  jmp .L139
  .L138:
  call rt_trap_impossible
  .L139:
  .L137:
  .L135:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Affine_x46_condBinders
vuna_Vuna_x46_Target_x46_Native_x46_Affine_x46_condBinders:
  push rbp
  mov rbp, rsp
  sub rsp, 368
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-368], 0
  mov qword ptr [rbp-320], 0
  mov qword ptr [rbp-304], 0
  mov qword ptr [rbp-296], 0
  mov qword ptr [rbp-288], 0
  mov qword ptr [rbp-280], 0
  mov qword ptr [rbp-272], 0
  mov qword ptr [rbp-184], 0
  mov qword ptr [rbp-160], 0
  mov qword ptr [rbp-136], 0
  mov qword ptr [rbp-112], 0
  mov qword ptr [rbp-88], 0
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-16], rdi
  .L142:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-32], rax
  cmp qword ptr [rbp-32], 11
  jne .L143
  mov rdx, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rax, [rdx+8]
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-48], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-56], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rdx, [rbp-56]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-56], 0
  jmp .L144
  .L143:
  cmp qword ptr [rbp-32], 10
  jne .L145
  .L143x:
  mov rdx, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rax, [rdx+8]
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-72], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-80], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov rdx, [rbp-80]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-80], 0
  jmp .L146
  .L145:
  cmp qword ptr [rbp-32], 9
  jne .L147
  .L145x:
  mov rdx, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rax, [rdx+8]
  lea rax, [rip + rt_zero_ctor]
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
  jmp .L148
  .L147:
  cmp qword ptr [rbp-32], 8
  jne .L149
  .L147x:
  mov rdx, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rax, [rdx+8]
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-120], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-128], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-120]
  mov qword ptr [rbp-120], 0
  mov rdx, [rbp-128]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-128], 0
  jmp .L150
  .L149:
  cmp qword ptr [rbp-32], 5
  jne .L151
  .L149x:
  mov rdx, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rax, [rdx+8]
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-144], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-152], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-144]
  mov qword ptr [rbp-144], 0
  mov rdx, [rbp-152]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-152], 0
  jmp .L152
  .L151:
  cmp qword ptr [rbp-32], 1
  jne .L153
  .L151x:
  mov rdx, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rax, [rdx+8]
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-168], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-176], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-168]
  mov qword ptr [rbp-168], 0
  mov rdx, [rbp-176]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-176], 0
  jmp .L154
  .L153:
  cmp qword ptr [rbp-32], 14
  jne .L155
  .L153x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov rdx, [rbp-24]
  mov rax, [rdx+16]
  mov qword ptr [rbp-192], rax
  mov rdx, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rax, [rdx+24]
  mov qword ptr [rbp-200], rax
  mov rdi, [rbp-192]
  mov qword ptr [rbp-192], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Affine_x46_condBinders
  mov qword ptr [rbp-208], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-216], rax
  cmp qword ptr [rbp-216], 0
  jne .L157
  lea rax, [rip + rt_zero_ctor]
  jmp .L158
  .L157:
  cmp qword ptr [rbp-216], 1
  jne .L159
  .L157x:
  mov rdx, [rbp-208]
  mov qword ptr [rbp-208], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-224], rax
  mov rdi, [rbp-200]
  mov qword ptr [rbp-200], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Affine_x46_condBinders
  mov qword ptr [rbp-232], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-240], rax
  cmp qword ptr [rbp-240], 0
  jne .L161
  lea rax, [rip + rt_zero_ctor]
  jmp .L162
  .L161:
  cmp qword ptr [rbp-240], 1
  jne .L163
  .L161x:
  mov rdx, [rbp-232]
  mov qword ptr [rbp-232], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-248], rax
  mov rdi, [rbp-224]
  mov qword ptr [rbp-224], 0
  mov rsi, rax
  mov qword ptr [rbp-248], 0
  call vuna_Base_x46_Data_x46_List_x46_append
  mov qword ptr [rbp-256], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-264], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-256]
  mov qword ptr [rbp-256], 0
  mov rdx, [rbp-264]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-264], 0
  jmp .L164
  .L163:
  call rt_trap_impossible
  .L164:
  .L162:
  jmp .L160
  .L159:
  call rt_trap_impossible
  .L160:
  .L158:
  jmp .L156
  .L155:
  cmp qword ptr [rbp-32], 15
  jne .L165
  .L155x:
  mov rdx, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-16], rax
  jmp .L142
  .L165:
  cmp qword ptr [rbp-32], 7
  jne .L167
  .L165x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov rdx, [rbp-24]
  mov rax, [rdx+16]
  mov rdx, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rax, [rdx+24]
  mov qword ptr [rbp-16], rax
  jmp .L142
  .L167:
  cmp qword ptr [rbp-32], 6
  jne .L169
  .L167x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov rdx, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-312], rax
  mov rdi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Target_x46_Native_x46_Affine_x46_condBindersList
  .L169:
  cmp qword ptr [rbp-32], 0
  jne .L171
  .L169x:
  mov rdx, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-328], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-336], rax
  call rt_alloc32
  mov qword ptr [rbp-344], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-328]
  mov qword ptr [rbp-328], 0
  mov rdx, [rbp-344]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-336]
  mov qword ptr [rbp-336], 0
  mov rdx, [rbp-344]
  mov qword ptr [rdx+16], rax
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
  jmp .L172
  .L171:
  lea rax, [rip + rt_zero_ctor]
  .L172:
  .L170:
  .L168:
  .L166:
  .L156:
  .L154:
  .L152:
  .L150:
  .L148:
  .L146:
  .L144:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Affine_x46_condBindersList
vuna_Vuna_x46_Target_x46_Native_x46_Affine_x46_condBindersList:
  push rbp
  mov rbp, rsp
  sub rsp, 128
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L173:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-32], rax
  cmp qword ptr [rbp-32], 1
  jne .L174
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov qword ptr [rbp-40], rax
  mov rdx, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-48], rax
  mov rdi, [rbp-40]
  mov qword ptr [rbp-40], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Affine_x46_condBinders
  mov qword ptr [rbp-56], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-64], rax
  cmp qword ptr [rbp-64], 0
  jne .L176
  lea rax, [rip + rt_zero_ctor]
  jmp .L177
  .L176:
  cmp qword ptr [rbp-64], 1
  jne .L178
  .L176x:
  mov rdx, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-72], rax
  mov rdi, [rbp-48]
  mov qword ptr [rbp-48], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Affine_x46_condBindersList
  mov qword ptr [rbp-80], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-88], rax
  cmp qword ptr [rbp-88], 0
  jne .L180
  lea rax, [rip + rt_zero_ctor]
  jmp .L181
  .L180:
  cmp qword ptr [rbp-88], 1
  jne .L182
  .L180x:
  mov rdx, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-96], rax
  mov rdi, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov rsi, rax
  mov qword ptr [rbp-96], 0
  call vuna_Base_x46_Data_x46_List_x46_append
  mov qword ptr [rbp-104], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-112], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-104]
  mov qword ptr [rbp-104], 0
  mov rdx, [rbp-112]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-112], 0
  jmp .L183
  .L182:
  call rt_trap_impossible
  .L183:
  .L181:
  jmp .L179
  .L178:
  call rt_trap_impossible
  .L179:
  .L177:
  jmp .L175
  .L174:
  cmp qword ptr [rbp-32], 0
  jne .L184
  .L174x:
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-120], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-128], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-120]
  mov qword ptr [rbp-120], 0
  mov rdx, [rbp-128]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-128], 0
  jmp .L185
  .L184:
  call rt_trap_impossible
  .L185:
  .L175:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Affine_x46_selfArgsOf
vuna_Vuna_x46_Target_x46_Native_x46_Affine_x46_selfArgsOf:
  push rbp
  mov rbp, rsp
  sub rsp, 144
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  .L186:
  mov rdi, [rbp-32]
  call vuna_Vuna_x46_Ir_x46_TailMark_x46_stripTail
  mov qword ptr [rbp-40], rax
  mov rdi, rax
  call vuna_Vuna_x46_Ir_x46_Analysis_x46_flattenApp
  mov qword ptr [rbp-56], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-64], rax
  mov rdx, [rbp-56]
  mov rax, [rdx+8]
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-80], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-88], rax
  cmp qword ptr [rbp-88], 1
  jne .L187
  mov rdx, [rbp-80]
  mov rax, [rdx+8]
  mov qword ptr [rbp-96], rax
  mov rdi, rax
  mov rsi, [rbp-16]
  call rt_str_eq
  test rax, rax
  je .L189
  mov rdi, [rbp-72]
  call vuna_Base_x46_Data_x46_List_x46_length
  mov qword ptr [rbp-104], rax
  mov rdi, rax
  call rt_nat_to_int
  mov qword ptr [rbp-112], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-120], rax
  mov rdi, [rbp-112]
  mov rsi, rax
  call rt_eq_int
  jmp .L190
  .L189:
  mov rax, 0
  .L190:
  test rax, rax
  je .L191
  .L190x:
  mov rax, [rbp-72]
  mov qword ptr [rbp-128], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-136], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-128]
  mov rdx, [rbp-136]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L192
  .L191:
  lea rax, [rip + rt_zero_ctor]
  .L192:
  jmp .L188
  .L187:
  lea rax, [rip + rt_zero_ctor]
  .L188:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Affine_x46_isSelfCall
vuna_Vuna_x46_Target_x46_Native_x46_Affine_x46_isSelfCall:
  push rbp
  mov rbp, rsp
  sub rsp, 64
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  .L193:
  mov rdi, [rbp-16]
  mov rsi, [rbp-24]
  mov rdx, [rbp-32]
  call vuna_Vuna_x46_Target_x46_Native_x46_Affine_x46_selfArgsOf
  mov qword ptr [rbp-40], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-48], rax
  cmp qword ptr [rbp-48], 1
  jne .L194
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov rax, 1
  jmp .L195
  .L194:
  cmp qword ptr [rbp-48], 0
  jne .L196
  .L194x:
  mov rax, 0
  jmp .L197
  .L196:
  call rt_trap_impossible
  .L197:
  .L195:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Affine_x46_loopOf
vuna_Vuna_x46_Target_x46_Native_x46_Affine_x46_loopOf:
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 224
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov rbx, rsi
  mov qword ptr [rbp-32], rdx
  .L198:
  mov rdi, [rbp-32]
  call vuna_Vuna_x46_Ir_x46_TailMark_x46_stripTail
  mov qword ptr [rbp-40], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-48], rax
  cmp qword ptr [rbp-48], 16
  jne .L199
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov qword ptr [rbp-56], rax
  mov rdx, [rbp-40]
  mov rax, [rdx+16]
  mov qword ptr [rbp-64], rax
  mov rdx, [rbp-40]
  mov rax, [rdx+24]
  mov qword ptr [rbp-72], rax
  mov rdi, [rbp-16]
  mov rsi, rbx
  mov rdx, [rbp-64]
  call vuna_Vuna_x46_Target_x46_Native_x46_Affine_x46_selfArgsOf
  mov qword ptr [rbp-80], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-88], rax
  cmp qword ptr [rbp-88], 1
  jne .L201
  mov rdx, [rbp-80]
  mov rax, [rdx+8]
  mov qword ptr [rbp-96], rax
  mov rdi, [rbp-16]
  mov rsi, rbx
  mov rdx, [rbp-72]
  call vuna_Vuna_x46_Target_x46_Native_x46_Affine_x46_isSelfCall
  test rax, rax
  je .L203
  lea rax, [rip + rt_zero_ctor]
  jmp .L204
  .L203:
  mov rax, [rbp-56]
  mov qword ptr [rbp-104], rax
  mov rax, [rbp-72]
  mov qword ptr [rbp-112], rax
  mov rax, [rbp-96]
  mov qword ptr [rbp-120], rax
  call rt_alloc32
  mov qword ptr [rbp-128], rax
  mov rax, [rbp-104]
  mov rdx, [rbp-128]
  mov qword ptr [rdx], rax
  mov rax, [rbp-112]
  mov rdx, [rbp-128]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-120]
  mov rdx, [rbp-128]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-136], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-144], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-136]
  mov rdx, [rbp-144]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  .L204:
  jmp .L202
  .L201:
  cmp qword ptr [rbp-88], 0
  jne .L205
  .L201x:
  mov rdi, [rbp-16]
  mov rsi, rbx
  mov rdx, [rbp-72]
  call vuna_Vuna_x46_Target_x46_Native_x46_Affine_x46_selfArgsOf
  mov qword ptr [rbp-152], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-160], rax
  cmp qword ptr [rbp-160], 1
  jne .L207
  mov rdx, [rbp-152]
  mov rax, [rdx+8]
  mov qword ptr [rbp-168], rax
  mov rdi, [rbp-16]
  mov rsi, rbx
  mov rdx, [rbp-64]
  call vuna_Vuna_x46_Target_x46_Native_x46_Affine_x46_isSelfCall
  test rax, rax
  je .L209
  lea rax, [rip + rt_zero_ctor]
  jmp .L210
  .L209:
  mov rax, [rbp-56]
  mov qword ptr [rbp-176], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-184], rax
  mov rax, [rbp-168]
  mov qword ptr [rbp-192], rax
  call rt_alloc32
  mov qword ptr [rbp-200], rax
  mov rax, [rbp-176]
  mov rdx, [rbp-200]
  mov qword ptr [rdx], rax
  mov rax, [rbp-184]
  mov rdx, [rbp-200]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-192]
  mov rdx, [rbp-200]
  mov qword ptr [rdx+16], rax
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
  .L210:
  jmp .L208
  .L207:
  cmp qword ptr [rbp-160], 0
  jne .L211
  .L207x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L212
  .L211:
  call rt_trap_impossible
  .L212:
  .L208:
  jmp .L206
  .L205:
  call rt_trap_impossible
  .L206:
  .L202:
  jmp .L200
  .L199:
  lea rax, [rip + rt_zero_ctor]
  .L200:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Affine_x46_allParamBinders_lam214
vuna_Vuna_x46_Target_x46_Native_x46_Affine_x46_allParamBinders_lam214:
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  mov rax, rsi
  test rax, rax
  je .L215
  mov rdi, rdx
  mov rsi, [rbp-16]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Target_x46_Native_x46_Affine_x46_memBinder
  .L215:
  mov rax, 0
  .L216:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Affine_x46_allParamBinders
vuna_Vuna_x46_Target_x46_Native_x46_Affine_x46_allParamBinders:
  push rbp
  mov rbp, rsp
  sub rsp, 64
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L213:
  call rt_alloc32
  mov qword ptr [rbp-32], rax
  lea rax, [rip + vuna_Vuna_x46_Target_x46_Native_x46_Affine_x46_allParamBinders_lam214]
  mov rdx, [rbp-32]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-32]
  mov qword ptr [rdx+8], 2
  mov rax, [rbp-16]
  mov rdx, [rbp-32]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-40], rdx
  mov rax, 1
  mov qword ptr [rbp-48], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-56], rax
  mov rdi, [rbp-40]
  mov rsi, [rbp-48]
  mov rdx, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Base_x46_Data_x46_List_x46_foldl
.globl vuna_Vuna_x46_Target_x46_Native_x46_Affine_x46_updatesSubset_lam218
vuna_Vuna_x46_Target_x46_Native_x46_Affine_x46_updatesSubset_lam218:
  push rbp
  mov rbp, rsp
  sub rsp, 128
  mov qword ptr [rbp-8], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov rax, [rdi+24]
  mov qword ptr [rbp-24], rax
  mov rax, [rdi+32]
  mov qword ptr [rbp-32], rax
  mov qword ptr [rbp-40], rsi
  mov qword ptr [rbp-48], rdx
  mov rdi, rdx
  call vuna_Vuna_x46_Target_x46_Native_x46_Affine_x46_bidOf
  mov qword ptr [rbp-56], rax
  lea rax, [rip + vuna_static_vuna_gv_Vuna_x46_Target_x46_Native_x46_Affine_x46_bidOf_1]
  mov qword ptr [rbp-64], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-72], rax
  mov rdi, [rbp-64]
  mov rsi, rax
  call vuna_Base_x46_Data_x46_List_x46_map
  mov qword ptr [rbp-80], rax
  mov rdi, [rbp-56]
  mov rsi, rax
  call vuna_Vuna_x46_Target_x46_Native_x46_Affine_x46_indexOfBid
  mov qword ptr [rbp-88], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-96], rax
  cmp qword ptr [rbp-96], 0
  jne .L219
  mov rax, 0
  jmp .L220
  .L219:
  cmp qword ptr [rbp-96], 1
  jne .L221
  mov rdx, [rbp-88]
  mov rax, [rdx+8]
  mov qword ptr [rbp-104], rax
  mov rdi, rax
  mov rsi, [rbp-32]
  call vuna_Vuna_x46_Target_x46_Native_x46_Affine_x46_nthAff
  mov qword ptr [rbp-112], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-120], rax
  cmp qword ptr [rbp-120], 0
  jne .L223
  mov rax, 0
  jmp .L224
  .L223:
  cmp qword ptr [rbp-120], 1
  jne .L225
  mov rdx, [rbp-112]
  mov rax, [rdx+8]
  mov qword ptr [rbp-128], rax
  mov rax, [rbp-40]
  test rax, rax
  je .L227
  mov rdi, [rbp-16]
  mov rsi, [rbp-128]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Target_x46_Native_x46_Affine_x46_affTermsSubset
  .L227:
  mov rax, 0
  .L228:
  jmp .L226
  .L225:
  call rt_trap_impossible
  .L226:
  .L224:
  jmp .L222
  .L221:
  call rt_trap_impossible
  .L222:
  .L220:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Affine_x46_updatesSubset
vuna_Vuna_x46_Target_x46_Native_x46_Affine_x46_updatesSubset:
  push rbp
  mov rbp, rsp
  sub rsp, 64
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  .L217:
  mov rdi, 40
  call rt_alloc_fast
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-40], rax
  lea rax, [rip + vuna_Vuna_x46_Target_x46_Native_x46_Affine_x46_updatesSubset_lam218]
  mov rdx, [rbp-40]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-40]
  mov qword ptr [rdx+8], 2
  mov rax, [rbp-16]
  mov rdx, [rbp-40]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-24]
  mov rdx, [rbp-40]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-32]
  mov rdx, [rbp-40]
  mov qword ptr [rdx+32], rax
  mov qword ptr [rbp-48], rdx
  mov rax, 1
  mov qword ptr [rbp-56], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-64], rax
  mov rdi, [rbp-48]
  mov rsi, [rbp-56]
  mov rdx, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Base_x46_Data_x46_List_x46_foldl
.globl vuna_Vuna_x46_Target_x46_Native_x46_Affine_x46_mapMaybeAff
vuna_Vuna_x46_Target_x46_Native_x46_Affine_x46_mapMaybeAff:
  push rbp
  mov rbp, rsp
  sub rsp, 160
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-160], 0
  mov qword ptr [rbp-16], rdi
  .L229:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-32], rax
  cmp qword ptr [rbp-32], 1
  jne .L230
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
  jne .L232
  lea rax, [rip + rt_zero_ctor]
  jmp .L233
  .L232:
  cmp qword ptr [rbp-64], 1
  jne .L234
  .L232x:
  mov rdx, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-72], rax
  mov rdi, [rbp-48]
  mov qword ptr [rbp-48], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Affine_x46_mapMaybeAff
  mov qword ptr [rbp-80], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-88], rax
  cmp qword ptr [rbp-88], 0
  jne .L236
  lea rax, [rip + rt_zero_ctor]
  jmp .L237
  .L236:
  cmp qword ptr [rbp-88], 1
  jne .L238
  .L236x:
  mov rdx, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-96], rax
  mov rax, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov qword ptr [rbp-104], rax
  mov rax, [rbp-96]
  mov qword ptr [rbp-96], 0
  mov qword ptr [rbp-112], rax
  call rt_alloc32
  mov qword ptr [rbp-120], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-104]
  mov qword ptr [rbp-104], 0
  mov rdx, [rbp-120]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-112]
  mov qword ptr [rbp-112], 0
  mov rdx, [rbp-120]
  mov qword ptr [rdx+16], rax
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
  jmp .L239
  .L238:
  call rt_trap_impossible
  .L239:
  .L237:
  jmp .L235
  .L234:
  call rt_trap_impossible
  .L235:
  .L233:
  jmp .L231
  .L230:
  cmp qword ptr [rbp-32], 0
  jne .L240
  .L230x:
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-144], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-152], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-144]
  mov qword ptr [rbp-144], 0
  mov rdx, [rbp-152]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-152], 0
  jmp .L241
  .L240:
  call rt_trap_impossible
  .L241:
  .L231:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_gv_Vuna_x46_Target_x46_Native_x46_Affine_x46_affOf
vuna_gv_Vuna_x46_Target_x46_Native_x46_Affine_x46_affOf:
  mov rdi, rsi
  mov rsi, rdx
  jmp vuna_Vuna_x46_Target_x46_Native_x46_Affine_x46_affOf
.globl vuna_Vuna_x46_Target_x46_Native_x46_Affine_x46_updatesOf
vuna_Vuna_x46_Target_x46_Native_x46_Affine_x46_updatesOf:
  push rbp
  mov rbp, rsp
  sub rsp, 64
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L242:
  lea rax, [rip + vuna_static_vuna_gv_Vuna_x46_Target_x46_Native_x46_Affine_x46_affOf_2]
  mov qword ptr [rbp-32], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-40], rax
  mov rax, [rbp-32]
  mov rax, [rax+8]
  cmp rax, 1
  jne .L243
  mov rsi, [rbp-40]
  mov rdi, [rbp-32]
  mov r11, [rdi]
  call r11
  jmp .L244
  .L243:
  sub rsp, 8
  mov rax, [rbp-40]
  push rax
  mov rdx, rsp
  mov rsi, 1
  mov rdi, [rbp-32]
  call rt_apply
  add rsp, 16
  .L244:
  mov qword ptr [rbp-48], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-56], rax
  mov rdi, [rbp-48]
  mov rsi, rax
  call vuna_Base_x46_Data_x46_List_x46_map
  mov qword ptr [rbp-64], rax
  mov rdi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Target_x46_Native_x46_Affine_x46_mapMaybeAff
.globl vuna_Vuna_x46_Target_x46_Native_x46_Affine_x46_composeGo
vuna_Vuna_x46_Target_x46_Native_x46_Affine_x46_composeGo:
  push rbp
  mov rbp, rsp
  sub rsp, 192
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  mov qword ptr [rbp-40], rcx
  .L245:
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-48], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-56], rax
  cmp qword ptr [rbp-56], 1
  jne .L246
  mov rdx, [rbp-48]
  mov rax, [rdx+8]
  mov qword ptr [rbp-64], rax
  mov rdx, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-72], rax
  mov rdi, [rbp-64]
  call vuna_Base_x46_Data_x46_Tuple_x46_Ops_x46_firstOf
  mov qword ptr [rbp-80], rax
  mov rdi, rax
  call vuna_Vuna_x46_Target_x46_Native_x46_Affine_x46_bidOf
  mov qword ptr [rbp-88], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-96], rax
  mov rdi, [rbp-88]
  mov rsi, rax
  call vuna_Vuna_x46_Target_x46_Native_x46_Affine_x46_indexOfBid
  mov qword ptr [rbp-104], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-112], rax
  cmp qword ptr [rbp-112], 0
  jne .L248
  lea rax, [rip + rt_zero_ctor]
  jmp .L249
  .L248:
  cmp qword ptr [rbp-112], 1
  jne .L250
  .L248x:
  mov rdx, [rbp-104]
  mov qword ptr [rbp-104], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-120], rax
  mov rdi, rax
  mov rsi, [rbp-32]
  call vuna_Vuna_x46_Target_x46_Native_x46_Affine_x46_nthAff
  mov qword ptr [rbp-128], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-136], rax
  cmp qword ptr [rbp-136], 0
  jne .L252
  lea rax, [rip + rt_zero_ctor]
  jmp .L253
  .L252:
  cmp qword ptr [rbp-136], 1
  jne .L254
  .L252x:
  mov rdx, [rbp-128]
  mov qword ptr [rbp-128], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-144], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-152], rax
  mov rdi, [rbp-64]
  call vuna_Base_x46_Data_x46_Tuple_x46_Ops_x46_secondOf
  mov qword ptr [rbp-160], rax
  mov rax, [rbp-144]
  mov qword ptr [rbp-168], rax
  mov rdi, [rbp-160]
  mov rsi, rax
  call vuna_Vuna_x46_Target_x46_Native_x46_Affine_x46_affScale
  mov qword ptr [rbp-176], rax
  mov rdi, [rbp-152]
  mov rsi, rax
  call vuna_Vuna_x46_Target_x46_Native_x46_Affine_x46_affAdd
  mov qword ptr [rbp-16], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], rax
  mov rax, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov qword ptr [rbp-40], rax
  jmp .L245
  .L254:
  call rt_trap_impossible
  .L255:
  .L253:
  jmp .L251
  .L250:
  call rt_trap_impossible
  .L251:
  .L249:
  jmp .L247
  .L246:
  cmp qword ptr [rbp-56], 0
  jne .L256
  .L246x:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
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
  jmp .L257
  .L256:
  call rt_trap_impossible
  .L257:
  .L247:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Affine_x46_composeAff
vuna_Vuna_x46_Target_x46_Native_x46_Affine_x46_composeAff:
  push rbp
  mov rbp, rsp
  sub rsp, 112
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  .L258:
  mov rax, [rbp-16]
  mov qword ptr [rbp-40], rax
  mov rdx, rax
  mov rax, [rdx+8]
  mov qword ptr [rbp-48], rax
  mov rdi, rax
  call vuna_Vuna_x46_Target_x46_Native_x46_Affine_x46_affConstant
  mov qword ptr [rbp-56], rax
  lea rax, [rip + vuna_static_vuna_gv_Vuna_x46_Target_x46_Native_x46_Affine_x46_bidOf_1]
  mov qword ptr [rbp-64], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-72], rax
  mov rdi, [rbp-64]
  mov rsi, rax
  call vuna_Base_x46_Data_x46_List_x46_map
  mov qword ptr [rbp-80], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-88], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-96], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-104], rax
  mov rdi, [rbp-56]
  mov rsi, [rbp-80]
  mov rdx, [rbp-88]
  mov rcx, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Target_x46_Native_x46_Affine_x46_composeGo
.globl vuna_Vuna_x46_Target_x46_Native_x46_Affine_x46_dedupeBinders
vuna_Vuna_x46_Target_x46_Native_x46_Affine_x46_dedupeBinders:
  push rbp
  mov rbp, rsp
  sub rsp, 80
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-80], 0
  mov qword ptr [rbp-16], rdi
  .L259:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-32], rax
  cmp qword ptr [rbp-32], 1
  jne .L260
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov qword ptr [rbp-40], rax
  mov rdx, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-48], rax
  mov rdi, [rbp-40]
  mov rsi, rax
  call vuna_Vuna_x46_Target_x46_Native_x46_Affine_x46_memBinder
  test rax, rax
  je .L262
  mov rax, [rbp-48]
  mov qword ptr [rbp-16], rax
  jmp .L259
  .L262:
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-56], rax
  mov rdi, [rbp-48]
  mov qword ptr [rbp-48], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Affine_x46_dedupeBinders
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
  .L263:
  jmp .L261
  .L260:
  cmp qword ptr [rbp-32], 0
  jne .L264
  .L260x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L265
  .L264:
  call rt_trap_impossible
  .L265:
  .L261:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Affine_x46_closeRetained_lam269
vuna_Vuna_x46_Target_x46_Native_x46_Affine_x46_closeRetained_lam269:
  push rbp
  mov rbp, rsp
  sub rsp, 144
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-144], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov rax, [rdi+24]
  mov qword ptr [rbp-24], rax
  mov qword ptr [rbp-32], rsi
  mov rdi, rsi
  mov qword ptr [rbp-32], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Affine_x46_bidOf
  mov qword ptr [rbp-40], rax
  lea rax, [rip + vuna_static_vuna_gv_Vuna_x46_Target_x46_Native_x46_Affine_x46_bidOf_1]
  mov qword ptr [rbp-48], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-56], rax
  mov rdi, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rsi, rax
  mov qword ptr [rbp-56], 0
  call vuna_Base_x46_Data_x46_List_x46_map
  mov qword ptr [rbp-64], rax
  mov rdi, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rsi, rax
  mov qword ptr [rbp-64], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Affine_x46_indexOfBid
  mov qword ptr [rbp-72], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-80], rax
  cmp qword ptr [rbp-80], 0
  jne .L270
  lea rax, [rip + rt_zero_ctor]
  jmp .L271
  .L270:
  cmp qword ptr [rbp-80], 1
  jne .L272
  mov rdx, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-88], rax
  mov rdi, rax
  mov qword ptr [rbp-88], 0
  mov rsi, [rbp-24]
  mov qword ptr [rbp-24], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Affine_x46_nthAff
  mov qword ptr [rbp-96], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-104], rax
  cmp qword ptr [rbp-104], 0
  jne .L274
  lea rax, [rip + rt_zero_ctor]
  jmp .L275
  .L274:
  cmp qword ptr [rbp-104], 1
  jne .L276
  mov rdx, [rbp-96]
  mov qword ptr [rbp-96], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-112], rax
  lea rax, [rip + vuna_static_vuna_gv_Base_x46_Data_x46_Tuple_x46_Ops_x46_firstOf_1]
  mov qword ptr [rbp-120], rax
  mov rax, [rbp-112]
  mov qword ptr [rbp-112], 0
  mov qword ptr [rbp-128], rax
  mov rdx, rax
  mov qword ptr [rbp-128], 0
  mov rax, [rdx]
  mov qword ptr [rbp-136], rax
  mov rdi, [rbp-120]
  mov qword ptr [rbp-120], 0
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Base_x46_Data_x46_List_x46_map
  .L276:
  call rt_trap_impossible
  .L277:
  .L275:
  jmp .L273
  .L272:
  call rt_trap_impossible
  .L273:
  .L271:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Affine_x46_closeRetained
vuna_Vuna_x46_Target_x46_Native_x46_Affine_x46_closeRetained:
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 128
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-128], 0
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov rbx, rdx
  mov qword ptr [rbp-40], rcx
  .L266:
  test rbx, rbx
  jg .L267
  .L266x:
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  jmp .L268
  .L267:
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-48], rax
  lea rax, [rip + vuna_Vuna_x46_Target_x46_Native_x46_Affine_x46_closeRetained_lam269]
  mov rdx, [rbp-48]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-48]
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-16]
  mov rdx, [rbp-48]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-24]
  mov rdx, [rbp-48]
  mov qword ptr [rdx+24], rax
  mov qword ptr [rbp-56], rdx
  mov rax, [rbp-40]
  mov qword ptr [rbp-64], rax
  mov rdi, [rbp-56]
  mov rsi, rax
  call vuna_Base_x46_Data_x46_List_x46_concatMap
  mov qword ptr [rbp-72], rax
  mov rdi, [rbp-40]
  mov rsi, rax
  call vuna_Base_x46_Data_x46_List_x46_append
  mov qword ptr [rbp-80], rax
  mov rdi, rax
  call vuna_Vuna_x46_Target_x46_Native_x46_Affine_x46_dedupeBinders
  mov qword ptr [rbp-88], rax
  mov rdi, rax
  call vuna_Base_x46_Data_x46_List_x46_length
  mov qword ptr [rbp-96], rax
  mov rdi, rax
  call rt_nat_to_int
  mov qword ptr [rbp-104], rax
  mov rdi, [rbp-40]
  call vuna_Base_x46_Data_x46_List_x46_length
  mov qword ptr [rbp-112], rax
  mov rdi, rax
  call rt_nat_to_int
  mov qword ptr [rbp-120], rax
  mov rdi, [rbp-104]
  mov rsi, rax
  call rt_eq_int
  test rax, rax
  je .L278
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  jmp .L279
  .L278:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], rax
  sub rbx, 1
  mov rax, [rbp-88]
  mov qword ptr [rbp-40], rax
  jmp .L266
  .L279:
  .L268:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Affine_x46_runtimeBindersOf
vuna_Vuna_x46_Target_x46_Native_x46_Affine_x46_runtimeBindersOf:
  push rbp
  mov rbp, rsp
  sub rsp, 80
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L280:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-32], rax
  cmp qword ptr [rbp-32], 1
  jne .L281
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
  mov rax, [rdx+16]
  test rax, rax
  je .L283
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-16], rax
  jmp .L280
  .L283:
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-64], rax
  mov rdi, [rbp-48]
  mov qword ptr [rbp-48], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Affine_x46_runtimeBindersOf
  mov qword ptr [rbp-72], rax
  call rt_alloc32
  mov qword ptr [rbp-80], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov rdx, [rbp-80]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov rdx, [rbp-80]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  .L284:
  jmp .L282
  .L281:
  cmp qword ptr [rbp-32], 0
  jne .L285
  .L281x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L286
  .L285:
  call rt_trap_impossible
  .L286:
  .L282:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Affine_x46_allIntParams
vuna_Vuna_x46_Target_x46_Native_x46_Affine_x46_allIntParams:
  push rbp
  mov rbp, rsp
  sub rsp, 96
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-88], 0
  mov qword ptr [rbp-80], 0
  mov qword ptr [rbp-16], rdi
  .L287:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-32], rax
  cmp qword ptr [rbp-32], 1
  jne .L288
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
  mov rax, [rdx+24]
  mov qword ptr [rbp-64], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-72], rax
  cmp qword ptr [rbp-72], 1
  jne .L290
  mov rdx, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov rdx, [rdx+8]
  mov rax, [rdx]
  mov qword ptr [rbp-96], rax
  cmp qword ptr [rbp-96], 1
  jne .L292
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-16], rax
  jmp .L287
  .L292:
  mov rax, 0
  .L293:
  jmp .L291
  .L290:
  mov rax, 0
  .L291:
  jmp .L289
  .L288:
  cmp qword ptr [rbp-32], 0
  jne .L294
  .L288x:
  mov rax, 1
  jmp .L295
  .L294:
  call rt_trap_impossible
  .L295:
  .L289:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Affine_x46_hasDefNamed
vuna_Vuna_x46_Target_x46_Native_x46_Affine_x46_hasDefNamed:
  push rbp
  mov rbp, rsp
  sub rsp, 80
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-80], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L296:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 1
  jne .L297
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-48], rax
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-56], rax
  mov rdi, [rbp-48]
  call vuna_Vuna_x46_Ir_x46_Model_x46_irDefName
  mov qword ptr [rbp-64], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-72], rax
  mov rdi, [rbp-64]
  mov rsi, rax
  call rt_str_eq
  test rax, rax
  je .L299
  mov rax, 1
  jmp .L300
  .L299:
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-16], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], rax
  jmp .L296
  .L300:
  jmp .L298
  .L297:
  cmp qword ptr [rbp-40], 0
  jne .L301
  .L297x:
  mov rax, 0
  jmp .L302
  .L301:
  call rt_trap_impossible
  .L302:
  .L298:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Affine_x46_entryAff
vuna_Vuna_x46_Target_x46_Native_x46_Affine_x46_entryAff:
  push rbp
  mov rbp, rsp
  sub rsp, 48
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L303:
  mov rdi, [rbp-16]
  mov rsi, [rbp-24]
  call vuna_Vuna_x46_Target_x46_Native_x46_Affine_x46_affOf
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 1
  jne .L304
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  jmp .L305
  .L304:
  cmp qword ptr [rbp-40], 0
  jne .L306
  .L304x:
  mov rax, [rip + rt_caf_Vuna_x46_Target_x46_Native_x46_Affine_x46_affZero]
  jmp .L307
  .L306:
  call rt_trap_impossible
  .L307:
  .L305:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Affine_x46_updateFor
vuna_Vuna_x46_Target_x46_Native_x46_Affine_x46_updateFor:
  push rbp
  mov rbp, rsp
  sub rsp, 112
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  .L308:
  mov rdi, [rbp-16]
  call vuna_Vuna_x46_Target_x46_Native_x46_Affine_x46_bidOf
  mov qword ptr [rbp-40], rax
  lea rax, [rip + vuna_static_vuna_gv_Vuna_x46_Target_x46_Native_x46_Affine_x46_bidOf_1]
  mov qword ptr [rbp-48], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-56], rax
  mov rdi, [rbp-48]
  mov rsi, rax
  call vuna_Base_x46_Data_x46_List_x46_map
  mov qword ptr [rbp-64], rax
  mov rdi, [rbp-40]
  mov rsi, rax
  call vuna_Vuna_x46_Target_x46_Native_x46_Affine_x46_indexOfBid
  mov qword ptr [rbp-72], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-80], rax
  cmp qword ptr [rbp-80], 1
  jne .L309
  mov rdx, [rbp-72]
  mov rax, [rdx+8]
  mov qword ptr [rbp-88], rax
  mov rdi, rax
  mov rsi, [rbp-32]
  call vuna_Vuna_x46_Target_x46_Native_x46_Affine_x46_nthAff
  mov qword ptr [rbp-96], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-104], rax
  cmp qword ptr [rbp-104], 1
  jne .L311
  mov rdx, [rbp-96]
  mov rax, [rdx+8]
  jmp .L312
  .L311:
  cmp qword ptr [rbp-104], 0
  jne .L313
  .L311x:
  mov rax, [rip + rt_caf_Vuna_x46_Target_x46_Native_x46_Affine_x46_affZero]
  jmp .L314
  .L313:
  call rt_trap_impossible
  .L314:
  .L312:
  jmp .L310
  .L309:
  cmp qword ptr [rbp-80], 0
  jne .L315
  .L309x:
  mov rax, [rip + rt_caf_Vuna_x46_Target_x46_Native_x46_Affine_x46_affZero]
  jmp .L316
  .L315:
  call rt_trap_impossible
  .L316:
  .L310:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Affine_x46_eligibleShift
vuna_Vuna_x46_Target_x46_Native_x46_Affine_x46_eligibleShift:
  push rbp
  mov rbp, rsp
  sub rsp, 368
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-136], 0
  mov qword ptr [rbp-128], 0
  mov qword ptr [rbp-80], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  mov qword ptr [rbp-40], rcx
  .L317:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-48], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-56], rax
  cmp qword ptr [rbp-56], 1
  jne .L318
  mov rdx, [rbp-48]
  mov rax, [rdx+8]
  mov qword ptr [rbp-64], rax
  mov rdx, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-72], rax
  mov rdi, [rbp-64]
  mov rsi, [rbp-24]
  mov rdx, [rbp-32]
  call vuna_Vuna_x46_Target_x46_Native_x46_Affine_x46_updateFor
  mov qword ptr [rbp-88], rax
  mov qword ptr [rbp-96], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-104], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-112], rax
  cmp qword ptr [rbp-112], 1
  jne .L320
  mov rdx, [rbp-104]
  mov rax, [rdx+8]
  mov qword ptr [rbp-120], rax
  mov rdx, [rbp-104]
  mov qword ptr [rbp-104], 0
  mov rdx, [rdx+16]
  mov rax, [rdx]
  mov qword ptr [rbp-144], rax
  cmp qword ptr [rbp-144], 0
  jne .L322
  mov rdi, [rbp-120]
  call vuna_Base_x46_Data_x46_Tuple_x46_Ops_x46_firstOf
  mov qword ptr [rbp-152], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-160], rax
  mov rdi, [rbp-152]
  mov rsi, rax
  call vuna_Vuna_x46_Target_x46_Native_x46_Affine_x46_sameBinder
  test rax, rax
  je .L324
  mov rdi, [rbp-120]
  mov qword ptr [rbp-120], 0
  call vuna_Base_x46_Data_x46_Tuple_x46_Ops_x46_secondOf
  mov qword ptr [rbp-168], rax
  mov rax, 1
  mov qword ptr [rbp-176], rax
  mov rdi, [rbp-168]
  mov rsi, rax
  call rt_eq_int
  jmp .L325
  .L324:
  mov rax, 0
  .L325:
  test rax, rax
  je .L326
  .L325x:
  mov rax, [rbp-88]
  mov qword ptr [rbp-184], rax
  mov rdx, rax
  mov rax, [rdx+8]
  mov qword ptr [rbp-192], rax
  mov rax, 0
  mov qword ptr [rbp-200], rax
  mov rdi, [rbp-192]
  mov rsi, rax
  call rt_eq_int
  mov qword ptr [rbp-208], rax
  mov rdi, rax
  call vuna_Core_x46_not
  jmp .L327
  .L326:
  mov rax, 0
  .L327:
  test rax, rax
  je .L328
  .L327x:
  mov rax, 0
  mov qword ptr [rbp-216], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-224], rax
  mov rdx, rax
  mov rax, [rdx+8]
  mov qword ptr [rbp-232], rax
  mov rdi, [rbp-216]
  mov rsi, rax
  call rt_sub
  mov qword ptr [rbp-240], rax
  mov rax, [rbp-88]
  mov qword ptr [rbp-248], rax
  mov rdx, rax
  mov rax, [rdx+8]
  mov qword ptr [rbp-256], rax
  mov rdi, [rbp-240]
  mov rsi, rax
  call rt_div
  mov qword ptr [rbp-264], rax
  mov qword ptr [rbp-272], rax
  mov rax, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov qword ptr [rbp-280], rax
  mov rdx, rax
  mov rax, [rdx+8]
  mov qword ptr [rbp-288], rax
  mov rdi, [rbp-272]
  mov rsi, rax
  call rt_mul
  mov qword ptr [rbp-296], rax
  mov rax, 0
  mov qword ptr [rbp-304], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-312], rax
  mov rdx, rax
  mov rax, [rdx+8]
  mov qword ptr [rbp-320], rax
  mov rdi, [rbp-304]
  mov rsi, rax
  call rt_sub
  mov qword ptr [rbp-328], rax
  mov rdi, [rbp-296]
  mov rsi, rax
  call rt_eq_int
  test rax, rax
  je .L330
  mov rax, [rbp-264]
  mov qword ptr [rbp-264], 0
  mov qword ptr [rbp-336], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-344], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-352], rax
  mov rax, [rbp-336]
  mov qword ptr [rbp-336], 0
  mov rdx, [rbp-352]
  mov qword ptr [rdx], rax
  mov rax, [rbp-344]
  mov qword ptr [rbp-344], 0
  mov rdx, [rbp-352]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-352], 0
  mov qword ptr [rbp-360], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-368], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-360]
  mov qword ptr [rbp-360], 0
  mov rdx, [rbp-368]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-368], 0
  jmp .L331
  .L330:
  mov rax, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov qword ptr [rbp-16], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], rax
  jmp .L317
  .L331:
  jmp .L329
  .L328:
  mov rax, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov qword ptr [rbp-16], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], rax
  jmp .L317
  .L329:
  jmp .L323
  .L322:
  mov rax, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov qword ptr [rbp-16], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], rax
  jmp .L317
  .L323:
  jmp .L321
  .L320:
  mov rax, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov qword ptr [rbp-16], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], rax
  jmp .L317
  .L321:
  jmp .L319
  .L318:
  cmp qword ptr [rbp-56], 0
  jne .L332
  .L318x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L333
  .L332:
  call rt_trap_impossible
  .L333:
  .L319:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Affine_x46_applyShift
vuna_Vuna_x46_Target_x46_Native_x46_Affine_x46_applyShift:
  push rbp
  mov rbp, rsp
  sub rsp, 336
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  mov qword ptr [rbp-40], rcx
  .L334:
  mov rax, [rbp-40]
  mov qword ptr [rbp-48], rax
  mov rdx, rax
  mov rax, [rdx+8]
  mov qword ptr [rbp-56], rax
  mov rax, 0
  mov qword ptr [rbp-64], rax
  mov rdi, [rbp-56]
  mov rsi, rax
  call rt_eq_int
  test rax, rax
  je .L335
  mov rax, [rbp-24]
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-80], rax
  mov rax, [rip + rt_caf_Vuna_x46_Target_x46_Native_x46_Affine_x46_affZero]
  mov qword ptr [rbp-88], rax
  mov rax, [rip + rt_caf_Vuna_x46_Target_x46_Native_x46_Affine_x46_affZero]
  mov qword ptr [rbp-96], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-104], rax
  mov rdi, 40
  call rt_alloc_fast
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-112], rax
  mov rax, [rbp-72]
  mov rdx, [rbp-112]
  mov qword ptr [rdx], rax
  mov rax, [rbp-80]
  mov rdx, [rbp-112]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-88]
  mov rdx, [rbp-112]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-96]
  mov rdx, [rbp-112]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-104]
  mov rdx, [rbp-112]
  mov qword ptr [rdx+32], rax
  mov rax, rdx
  jmp .L336
  .L335:
  mov rdi, [rbp-24]
  mov rsi, [rbp-16]
  mov rdx, [rbp-32]
  mov rcx, [rbp-40]
  call vuna_Vuna_x46_Target_x46_Native_x46_Affine_x46_eligibleShift
  mov qword ptr [rbp-120], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-128], rax
  cmp qword ptr [rbp-128], 0
  jne .L337
  mov rax, [rbp-24]
  mov qword ptr [rbp-136], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-144], rax
  mov rax, [rip + rt_caf_Vuna_x46_Target_x46_Native_x46_Affine_x46_affZero]
  mov qword ptr [rbp-152], rax
  mov rax, [rip + rt_caf_Vuna_x46_Target_x46_Native_x46_Affine_x46_affZero]
  mov qword ptr [rbp-160], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-168], rax
  mov rdi, 40
  call rt_alloc_fast
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-176], rax
  mov rax, [rbp-136]
  mov rdx, [rbp-176]
  mov qword ptr [rdx], rax
  mov rax, [rbp-144]
  mov rdx, [rbp-176]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-152]
  mov rdx, [rbp-176]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-160]
  mov rdx, [rbp-176]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-168]
  mov rdx, [rbp-176]
  mov qword ptr [rdx+32], rax
  mov rax, rdx
  jmp .L338
  .L337:
  cmp qword ptr [rbp-128], 1
  jne .L339
  .L337x:
  mov rdx, [rbp-120]
  mov rax, [rdx+8]
  mov qword ptr [rbp-184], rax
  mov rdi, rax
  call vuna_Base_x46_Data_x46_Tuple_x46_Ops_x46_firstOf
  mov qword ptr [rbp-192], rax
  mov rdi, [rbp-184]
  call vuna_Base_x46_Data_x46_Tuple_x46_Ops_x46_secondOf
  mov qword ptr [rbp-200], rax
  mov rdi, rax
  mov rsi, [rbp-16]
  mov rdx, [rbp-32]
  call vuna_Vuna_x46_Target_x46_Native_x46_Affine_x46_updateFor
  mov qword ptr [rbp-208], rax
  mov rdx, rax
  mov rax, [rdx+8]
  mov qword ptr [rbp-216], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-224], rax
  mov rax, [rbp-192]
  mov r11, [rbp-216]
  imul rax, r11
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-232], rax
  mov rdi, rax
  call vuna_Vuna_x46_Target_x46_Native_x46_Affine_x46_affConstant
  mov qword ptr [rbp-240], rax
  mov rdi, [rbp-224]
  mov rsi, rax
  call vuna_Vuna_x46_Target_x46_Native_x46_Affine_x46_affAdd
  mov qword ptr [rbp-248], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-256], rax
  mov rax, [rbp-248]
  mov qword ptr [rbp-264], rax
  mov rax, [rbp-192]
  mov qword ptr [rbp-272], rax
  mov rdi, [rbp-200]
  call vuna_Vuna_x46_Target_x46_Native_x46_Affine_x46_affVar
  mov qword ptr [rbp-280], rax
  mov rdi, [rbp-272]
  mov rsi, rax
  call vuna_Vuna_x46_Target_x46_Native_x46_Affine_x46_affScale
  mov qword ptr [rbp-288], rax
  mov rax, 0
  mov r11, [rbp-192]
  sub rax, r11
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-296], rax
  mov rdi, [rbp-200]
  call vuna_Vuna_x46_Target_x46_Native_x46_Affine_x46_affVar
  mov qword ptr [rbp-304], rax
  mov rdi, [rbp-296]
  mov rsi, rax
  call vuna_Vuna_x46_Target_x46_Native_x46_Affine_x46_affScale
  mov qword ptr [rbp-312], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-320], rax
  mov rdi, 40
  call rt_alloc_fast
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-328], rax
  mov rax, [rbp-256]
  mov rdx, [rbp-328]
  mov qword ptr [rdx], rax
  mov rax, [rbp-264]
  mov rdx, [rbp-328]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-288]
  mov rdx, [rbp-328]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-312]
  mov rdx, [rbp-328]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-320]
  mov rdx, [rbp-328]
  mov qword ptr [rdx+32], rax
  mov rax, rdx
  jmp .L340
  .L339:
  call rt_trap_impossible
  .L340:
  .L338:
  .L336:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Affine_x46_foldOfLoop_lam360
vuna_Vuna_x46_Target_x46_Native_x46_Affine_x46_foldOfLoop_lam360:
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-32], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov qword ptr [rbp-24], rsi
  mov rdi, rsi
  mov rsi, rax
  call vuna_Vuna_x46_Target_x46_Native_x46_Affine_x46_memBinder
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Affine_x46_foldOfLoop
vuna_Vuna_x46_Target_x46_Native_x46_Affine_x46_foldOfLoop:
  push rbp
  mov rbp, rsp
  sub rsp, 416
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L341:
  mov rax, [rbp-16]
  mov qword ptr [rbp-32], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-40], rax
  mov rdx, rax
  mov rax, [rdx+8]
  mov qword ptr [rbp-48], rax
  mov rdi, [rbp-32]
  mov rsi, rax
  call vuna_Vuna_x46_Target_x46_Native_x46_Affine_x46_affOf
  mov qword ptr [rbp-56], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-64], rax
  cmp qword ptr [rbp-64], 0
  jne .L342
  lea rax, [rip + rt_zero_ctor]
  jmp .L343
  .L342:
  cmp qword ptr [rbp-64], 1
  jne .L344
  .L342x:
  mov rdx, [rbp-56]
  mov rax, [rdx+8]
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-80], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-88], rax
  mov rdx, rax
  mov rax, [rdx+16]
  mov qword ptr [rbp-96], rax
  mov rdi, [rbp-80]
  mov rsi, rax
  call vuna_Vuna_x46_Target_x46_Native_x46_Affine_x46_updatesOf
  mov qword ptr [rbp-104], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-112], rax
  cmp qword ptr [rbp-112], 0
  jne .L346
  lea rax, [rip + rt_zero_ctor]
  jmp .L347
  .L346:
  cmp qword ptr [rbp-112], 1
  jne .L348
  .L346x:
  mov rdx, [rbp-104]
  mov rax, [rdx+8]
  mov qword ptr [rbp-120], rax
  mov rdi, [rbp-72]
  mov rsi, [rbp-16]
  mov rdx, rax
  call vuna_Vuna_x46_Target_x46_Native_x46_Affine_x46_composeAff
  mov qword ptr [rbp-128], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-136], rax
  cmp qword ptr [rbp-136], 0
  jne .L350
  lea rax, [rip + rt_zero_ctor]
  jmp .L351
  .L350:
  cmp qword ptr [rbp-136], 1
  jne .L352
  .L350x:
  mov rdx, [rbp-128]
  mov rax, [rdx+8]
  mov qword ptr [rbp-144], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-152], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-160], rax
  mov rdi, rax
  call vuna_Vuna_x46_Target_x46_Native_x46_Affine_x46_condBinders
  mov qword ptr [rbp-168], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-176], rax
  cmp qword ptr [rbp-176], 0
  jne .L354
  lea rax, [rip + rt_zero_ctor]
  jmp .L355
  .L354:
  cmp qword ptr [rbp-176], 1
  jne .L356
  .L354x:
  mov rdx, [rbp-168]
  mov rax, [rdx+8]
  mov qword ptr [rbp-184], rax
  mov rdi, [rbp-16]
  mov rsi, rax
  call vuna_Vuna_x46_Target_x46_Native_x46_Affine_x46_allParamBinders
  mov qword ptr [rbp-192], rax
  mov rdi, rax
  call vuna_Core_x46_not
  test rax, rax
  je .L358
  lea rax, [rip + rt_zero_ctor]
  jmp .L359
  .L358:
  mov rdi, [rbp-144]
  mov rsi, [rbp-72]
  call vuna_Vuna_x46_Target_x46_Native_x46_Affine_x46_affSub
  mov qword ptr [rbp-200], rax
  mov rax, [rbp-184]
  mov qword ptr [rbp-208], rax
  lea rax, [rip + vuna_static_vuna_gv_Base_x46_Data_x46_Tuple_x46_Ops_x46_firstOf_1]
  mov qword ptr [rbp-216], rax
  mov rax, [rbp-200]
  mov qword ptr [rbp-224], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-232], rax
  mov rdi, [rbp-216]
  mov rsi, rax
  call vuna_Base_x46_Data_x46_List_x46_map
  mov qword ptr [rbp-240], rax
  mov rdi, [rbp-208]
  mov rsi, rax
  call vuna_Base_x46_Data_x46_List_x46_append
  mov qword ptr [rbp-248], rax
  mov rdi, rax
  call vuna_Vuna_x46_Target_x46_Native_x46_Affine_x46_dedupeBinders
  mov qword ptr [rbp-256], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-264], rax
  mov rax, [rbp-120]
  mov qword ptr [rbp-272], rax
  mov rdi, [rbp-16]
  call vuna_Base_x46_Data_x46_List_x46_length
  mov qword ptr [rbp-280], rax
  mov rdi, rax
  call rt_nat_to_int
  mov qword ptr [rbp-288], rax
  mov rax, 1
  mov qword ptr [rbp-296], rax
  mov rdi, [rbp-288]
  mov rsi, rax
  call rt_add
  mov qword ptr [rbp-304], rax
  mov rax, [rbp-256]
  mov qword ptr [rbp-312], rax
  mov rdi, [rbp-264]
  mov rsi, [rbp-272]
  mov rdx, [rbp-304]
  mov rcx, rax
  call vuna_Vuna_x46_Target_x46_Native_x46_Affine_x46_closeRetained
  mov qword ptr [rbp-320], rax
  call rt_alloc32
  mov qword ptr [rbp-328], rax
  lea rax, [rip + vuna_Vuna_x46_Target_x46_Native_x46_Affine_x46_foldOfLoop_lam360]
  mov rdx, [rbp-328]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-328]
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-320]
  mov rdx, [rbp-328]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-336], rdx
  mov rax, [rbp-16]
  mov qword ptr [rbp-344], rax
  mov rdi, [rbp-336]
  mov rsi, rax
  call vuna_Base_x46_Data_x46_List_x46_filter
  mov qword ptr [rbp-352], rax
  mov rdi, rax
  call vuna_Base_x46_Data_x46_List_x46_length
  mov qword ptr [rbp-360], rax
  mov rax, 1
  mov qword ptr [rbp-368], rax
  mov rdi, [rbp-360]
  mov rsi, rax
  call rt_nat_add
  mov qword ptr [rbp-376], rax
  mov rdi, rax
  call rt_nat_to_int
  mov qword ptr [rbp-384], rax
  mov rdi, [rbp-16]
  call vuna_Base_x46_Data_x46_List_x46_length
  mov qword ptr [rbp-392], rax
  mov rdi, rax
  call rt_nat_to_int
  mov qword ptr [rbp-400], rax
  mov rdi, [rbp-384]
  mov rsi, rax
  call rt_lt_int
  test rax, rax
  je .L361
  mov rdi, [rbp-352]
  mov rsi, [rbp-16]
  mov rdx, [rbp-120]
  call vuna_Vuna_x46_Target_x46_Native_x46_Affine_x46_updatesSubset
  jmp .L362
  .L361:
  mov rax, 0
  .L362:
  test rax, rax
  je .L363
  .L362x:
  mov rdi, [rbp-352]
  mov rsi, [rbp-200]
  call vuna_Vuna_x46_Target_x46_Native_x46_Affine_x46_affTermsSubset
  jmp .L364
  .L363:
  mov rax, 0
  .L364:
  test rax, rax
  je .L365
  .L364x:
  mov rdi, [rbp-16]
  mov rsi, [rbp-352]
  mov rdx, [rbp-120]
  mov rcx, [rbp-200]
  call vuna_Vuna_x46_Target_x46_Native_x46_Affine_x46_applyShift
  mov qword ptr [rbp-408], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-416], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-408]
  mov rdx, [rbp-416]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L366
  .L365:
  lea rax, [rip + rt_zero_ctor]
  .L366:
  .L359:
  jmp .L357
  .L356:
  call rt_trap_impossible
  .L357:
  .L355:
  jmp .L353
  .L352:
  call rt_trap_impossible
  .L353:
  .L351:
  jmp .L349
  .L348:
  call rt_trap_impossible
  .L349:
  .L347:
  jmp .L345
  .L344:
  call rt_trap_impossible
  .L345:
  .L343:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Affine_x46_buildFold_lam372
vuna_Vuna_x46_Target_x46_Native_x46_Affine_x46_buildFold_lam372:
  push rbp
  mov rbp, rsp
  sub rsp, 80
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-80], 0
  mov qword ptr [rbp-32], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov rax, [rdi+24]
  mov qword ptr [rbp-24], rax
  mov qword ptr [rbp-40], rsi
  mov rax, [rbp-16]
  mov qword ptr [rbp-48], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-56], rax
  mov rdx, rax
  mov rax, [rdx+32]
  mov qword ptr [rbp-64], rax
  mov rdi, rsi
  mov rsi, [rbp-48]
  mov rdx, rax
  call vuna_Vuna_x46_Target_x46_Native_x46_Affine_x46_updateFor
  mov qword ptr [rbp-72], rax
  mov rdi, rax
  call vuna_Vuna_x46_Target_x46_Native_x46_Affine_x46_affToIr
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Affine_x46_buildFold_lam375
vuna_Vuna_x46_Target_x46_Native_x46_Affine_x46_buildFold_lam375:
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-24], rsi
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-24]
  mov rdx, [rbp-32]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Affine_x46_buildFold
vuna_Vuna_x46_Target_x46_Native_x46_Affine_x46_buildFold:
  push rbp
  mov rbp, rsp
  sub rsp, 1216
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
  mov rax, [rbp+32]
  mov qword ptr [rbp-80], rax
  .L367:
  mov rax, [rbp-40]
  mov qword ptr [rbp-88], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-96], rax
  cmp qword ptr [rbp-96], 0
  jne .L368
  mov rdx, [rbp-88]
  mov rax, [rdx+8]
  mov rdx, [rbp-88]
  mov rax, [rdx+16]
  mov qword ptr [rbp-112], rax
  mov rdx, [rbp-88]
  mov rax, [rdx+24]
  mov qword ptr [rbp-120], rax
  mov rdx, [rbp-88]
  mov rax, [rdx+32]
  mov qword ptr [rbp-128], rax
  mov rdx, [rbp-88]
  mov rax, [rdx+40]
  mov rdx, [rbp-88]
  mov rax, [rdx+48]
  mov qword ptr [rbp-144], rax
  mov rdx, [rbp-88]
  mov rax, [rdx+56]
  mov qword ptr [rbp-152], rax
  mov rdx, [rbp-88]
  mov rax, [rdx+64]
  mov qword ptr [rbp-160], rax
  mov rax, 300
  mov r11, [rbp-32]
  add rax, r11
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-168], rax
  mov rdi, rax
  call vuna_Vuna_x46_Ir_x46_Synthetic_x46_backendBinderId
  mov qword ptr [rbp-176], rax
  lea rax, [rip + .Llit_0]
  mov qword ptr [rbp-184], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-192], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-184]
  mov rdx, [rbp-192]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-200], rdx
  mov rax, 0
  mov qword ptr [rbp-208], rax
  call rt_alloc16
  mov qword ptr [rbp-216], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov qword ptr [rbp-224], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-232], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-224]
  mov rdx, [rbp-232]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-240], rdx
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-248], rax
  mov rax, [rbp-176]
  mov rdx, [rbp-248]
  mov qword ptr [rdx], rax
  mov rax, [rbp-200]
  mov rdx, [rbp-248]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-208]
  mov rdx, [rbp-248]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-240]
  mov rdx, [rbp-248]
  mov qword ptr [rdx+24], rax
  mov qword ptr [rbp-256], rdx
  mov rax, [rbp-80]
  mov qword ptr [rbp-264], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-272], rax
  mov rax, [rbp-80]
  mov qword ptr [rbp-280], rax
  mov rdx, rax
  mov rax, [rdx+8]
  mov qword ptr [rbp-288], rax
  mov rdi, rax
  call vuna_Vuna_x46_Target_x46_Native_x46_Affine_x46_affIsZero
  test rax, rax
  je .L370
  mov rax, [rbp-256]
  mov qword ptr [rbp-296], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-304], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-296]
  mov rdx, [rbp-304]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L371
  .L370:
  mov rax, [rbp-256]
  mov qword ptr [rbp-312], rax
  mov rax, 1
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
  mov qword ptr [rbp-336], rdx
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-344], rax
  call rt_alloc32
  mov qword ptr [rbp-352], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-336]
  mov rdx, [rbp-352]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-344]
  mov rdx, [rbp-352]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-360], rdx
  mov rax, 0
  mov qword ptr [rbp-368], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-376], rax
  mov rax, [rbp-360]
  mov rdx, [rbp-376]
  mov qword ptr [rdx], rax
  mov rax, [rbp-368]
  mov rdx, [rbp-376]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-384], rdx
  mov rax, [rbp-288]
  mov qword ptr [rbp-392], rax
  mov rdi, [rbp-384]
  mov rsi, rax
  call vuna_Vuna_x46_Target_x46_Native_x46_Affine_x46_affAdd
  mov qword ptr [rbp-400], rax
  mov rdi, rax
  call vuna_Vuna_x46_Target_x46_Native_x46_Affine_x46_affToIr
  .L371:
  mov qword ptr [rbp-408], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-416], rax
  lea rax, [rip + vuna_Vuna_x46_Target_x46_Native_x46_Affine_x46_buildFold_lam372]
  mov rdx, [rbp-416]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-416]
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-64]
  mov rdx, [rbp-416]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-80]
  mov rdx, [rbp-416]
  mov qword ptr [rdx+24], rax
  mov qword ptr [rbp-424], rdx
  mov rax, [rbp-272]
  mov qword ptr [rbp-432], rax
  mov rdi, [rbp-424]
  mov rsi, rax
  call vuna_Base_x46_Data_x46_List_x46_map
  mov qword ptr [rbp-440], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-448], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-456], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-448]
  mov rdx, [rbp-456]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-464], rdx
  mov rax, [rbp-408]
  mov qword ptr [rbp-472], rax
  mov rax, [rbp-440]
  mov qword ptr [rbp-480], rax
  call rt_alloc32
  mov qword ptr [rbp-488], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-472]
  mov rdx, [rbp-488]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-480]
  mov rdx, [rbp-488]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-496], rax
  mov rdi, [rbp-464]
  mov rsi, rax
  call vuna_Vuna_x46_Ir_x46_Synthetic_x46_applyAllIr
  mov qword ptr [rbp-504], rax
  mov rax, [rbp-80]
  mov qword ptr [rbp-512], rax
  mov rdx, rax
  mov rax, [rdx+24]
  mov qword ptr [rbp-520], rax
  mov rdi, rax
  call vuna_Vuna_x46_Target_x46_Native_x46_Affine_x46_affIsZero
  test rax, rax
  je .L373
  mov rax, [rbp-256]
  mov qword ptr [rbp-528], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-536], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-528]
  mov rdx, [rbp-536]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L374
  .L373:
  mov rax, [rbp-256]
  mov qword ptr [rbp-544], rax
  mov rax, 1
  mov qword ptr [rbp-552], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-560], rax
  mov rax, [rbp-544]
  mov rdx, [rbp-560]
  mov qword ptr [rdx], rax
  mov rax, [rbp-552]
  mov rdx, [rbp-560]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-568], rdx
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-576], rax
  call rt_alloc32
  mov qword ptr [rbp-584], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-568]
  mov rdx, [rbp-584]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-576]
  mov rdx, [rbp-584]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-592], rdx
  mov rax, 0
  mov qword ptr [rbp-600], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-608], rax
  mov rax, [rbp-592]
  mov rdx, [rbp-608]
  mov qword ptr [rdx], rax
  mov rax, [rbp-600]
  mov rdx, [rbp-608]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-616], rdx
  mov rax, [rbp-80]
  mov qword ptr [rbp-624], rax
  mov rdx, rax
  mov rax, [rdx+24]
  mov qword ptr [rbp-632], rax
  mov rdi, [rbp-616]
  mov rsi, rax
  call vuna_Vuna_x46_Target_x46_Native_x46_Affine_x46_affAdd
  mov qword ptr [rbp-640], rax
  mov rdi, rax
  call vuna_Vuna_x46_Target_x46_Native_x46_Affine_x46_affToIr
  .L374:
  mov qword ptr [rbp-648], rax
  mov rax, 1
  mov qword ptr [rbp-656], rax
  mov rdi, [rbp-272]
  call vuna_Base_x46_Data_x46_List_x46_length
  mov qword ptr [rbp-664], rax
  mov rdi, [rbp-656]
  mov rsi, rax
  call rt_nat_add
  mov qword ptr [rbp-672], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-680], rax
  mov rax, [rbp-672]
  mov qword ptr [rbp-688], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-696], rax
  mov rax, [rbp-672]
  mov qword ptr [rbp-704], rax
  mov rdi, rax
  call vuna_Vuna_x46_Target_x46_Native_x46_Affine_x46_intArrowTy
  mov qword ptr [rbp-712], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-720], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-712]
  mov rdx, [rbp-720]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-728], rdx
  mov rax, [rbp-256]
  mov qword ptr [rbp-736], rax
  mov rax, [rbp-272]
  mov qword ptr [rbp-744], rax
  call rt_alloc32
  mov qword ptr [rbp-752], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-736]
  mov rdx, [rbp-752]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-744]
  mov rdx, [rbp-752]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-760], rdx
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-768], rax
  mov rax, [rbp-72]
  mov qword ptr [rbp-776], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-784], rax
  mov rax, [rbp-648]
  mov qword ptr [rbp-792], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-800], rax
  mov rdx, rax
  mov qword ptr [rdx], 15
  mov rax, [rbp-792]
  mov rdx, [rbp-800]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-808], rdx
  mov rax, [rbp-504]
  mov qword ptr [rbp-816], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-824], rax
  mov rdx, rax
  mov qword ptr [rdx], 15
  mov rax, [rbp-816]
  mov rdx, [rbp-824]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-832], rdx
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-840], rax
  mov rdx, rax
  mov qword ptr [rdx], 16
  mov rax, [rbp-784]
  mov rdx, [rbp-840]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-808]
  mov rdx, [rbp-840]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-832]
  mov rdx, [rbp-840]
  mov qword ptr [rdx+24], rax
  mov qword ptr [rbp-848], rdx
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-856], rax
  mov rdx, rax
  mov qword ptr [rdx], 13
  mov rax, [rbp-760]
  mov rdx, [rbp-856]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-768]
  mov rdx, [rbp-856]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-848]
  mov rdx, [rbp-856]
  mov qword ptr [rdx+24], rax
  mov qword ptr [rbp-864], rdx
  mov rax, 1
  mov qword ptr [rbp-872], rax
  mov rax, 0
  mov qword ptr [rbp-880], rax
  mov rax, [rbp-160]
  mov qword ptr [rbp-888], rax
  mov rdi, 72
  call rt_alloc_fast
  mov qword ptr [rax+72], 0
  mov qword ptr [rax+80], 0
  mov qword ptr [rax+88], 0
  mov qword ptr [rax+96], 0
  mov qword ptr [rax+104], 0
  mov qword ptr [rax+112], 0
  mov qword ptr [rbp-896], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-680]
  mov rdx, [rbp-896]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-688]
  mov rdx, [rbp-896]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-696]
  mov rdx, [rbp-896]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-728]
  mov rdx, [rbp-896]
  mov qword ptr [rdx+32], rax
  mov rax, [rbp-864]
  mov rdx, [rbp-896]
  mov qword ptr [rdx+40], rax
  mov rax, [rbp-872]
  mov rdx, [rbp-896]
  mov qword ptr [rdx+48], rax
  mov rax, [rbp-880]
  mov rdx, [rbp-896]
  mov qword ptr [rdx+56], rax
  mov rax, [rbp-888]
  mov rdx, [rbp-896]
  mov qword ptr [rdx+64], rax
  mov qword ptr [rbp-904], rdx
  mov rax, [rbp-64]
  mov qword ptr [rbp-912], rax
  mov rax, [rbp-72]
  mov qword ptr [rbp-920], rax
  mov rdx, rax
  mov rax, [rdx+8]
  mov qword ptr [rbp-928], rax
  mov rdi, [rbp-912]
  mov rsi, rax
  call vuna_Vuna_x46_Target_x46_Native_x46_Affine_x46_entryAff
  mov qword ptr [rbp-936], rax
  mov rax, [rbp-80]
  mov qword ptr [rbp-944], rax
  mov rdx, rax
  mov rax, [rdx+16]
  mov qword ptr [rbp-952], rax
  mov rdi, [rbp-936]
  mov rsi, rax
  call vuna_Vuna_x46_Target_x46_Native_x46_Affine_x46_affAdd
  mov qword ptr [rbp-960], rax
  mov rdi, rax
  call vuna_Vuna_x46_Target_x46_Native_x46_Affine_x46_affToIr
  mov qword ptr [rbp-968], rax
  lea rax, [rip + vuna_static_vuna_Vuna_x46_Target_x46_Native_x46_Affine_x46_buildFold_lam375_1]
  mov qword ptr [rbp-976], rax
  mov rax, [rbp-272]
  mov qword ptr [rbp-984], rax
  mov rdi, [rbp-976]
  mov rsi, rax
  call vuna_Base_x46_Data_x46_List_x46_map
  mov qword ptr [rbp-992], rax
  call rt_alloc32
  mov qword ptr [rbp-1000], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-968]
  mov rdx, [rbp-1000]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-992]
  mov rdx, [rbp-1000]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-1008], rdx
  mov rax, [rbp-24]
  mov qword ptr [rbp-1016], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1024], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1016]
  mov rdx, [rbp-1024]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-1032], rdx
  mov rax, [rbp-1008]
  mov qword ptr [rbp-1040], rax
  mov rdi, [rbp-1032]
  mov rsi, rax
  call vuna_Vuna_x46_Ir_x46_Synthetic_x46_applyAllIr
  mov qword ptr [rbp-1048], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1056], rax
  mov rdx, rax
  mov qword ptr [rdx], 15
  mov rax, [rbp-1048]
  mov rdx, [rbp-1056]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-1064], rdx
  mov rax, [rbp-904]
  mov qword ptr [rbp-1072], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-1080], rax
  mov rax, [rbp-112]
  mov qword ptr [rbp-1088], rax
  mov rax, [rbp-120]
  mov qword ptr [rbp-1096], rax
  mov rax, [rbp-128]
  mov qword ptr [rbp-1104], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-1112], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-1120], rax
  mov rax, [rbp-1064]
  mov qword ptr [rbp-1128], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-1136], rax
  mov rdx, rax
  mov qword ptr [rdx], 13
  mov rax, [rbp-1112]
  mov rdx, [rbp-1136]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1120]
  mov rdx, [rbp-1136]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-1128]
  mov rdx, [rbp-1136]
  mov qword ptr [rdx+24], rax
  mov qword ptr [rbp-1144], rdx
  mov rax, [rbp-144]
  mov qword ptr [rbp-1152], rax
  mov rax, [rbp-152]
  mov qword ptr [rbp-1160], rax
  mov rax, [rbp-160]
  mov qword ptr [rbp-1168], rax
  mov rdi, 72
  call rt_alloc_fast
  mov qword ptr [rax+72], 0
  mov qword ptr [rax+80], 0
  mov qword ptr [rax+88], 0
  mov qword ptr [rax+96], 0
  mov qword ptr [rax+104], 0
  mov qword ptr [rax+112], 0
  mov qword ptr [rbp-1176], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-1080]
  mov rdx, [rbp-1176]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1088]
  mov rdx, [rbp-1176]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-1096]
  mov rdx, [rbp-1176]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-1104]
  mov rdx, [rbp-1176]
  mov qword ptr [rdx+32], rax
  mov rax, [rbp-1144]
  mov rdx, [rbp-1176]
  mov qword ptr [rdx+40], rax
  mov rax, [rbp-1152]
  mov rdx, [rbp-1176]
  mov qword ptr [rdx+48], rax
  mov rax, [rbp-1160]
  mov rdx, [rbp-1176]
  mov qword ptr [rdx+56], rax
  mov rax, [rbp-1168]
  mov rdx, [rbp-1176]
  mov qword ptr [rdx+64], rax
  mov qword ptr [rbp-1184], rdx
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-1192], rax
  call rt_alloc32
  mov qword ptr [rbp-1200], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1184]
  mov rdx, [rbp-1200]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1192]
  mov rdx, [rbp-1200]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-1208], rdx
  call rt_alloc32
  mov qword ptr [rbp-1216], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1072]
  mov rdx, [rbp-1216]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1208]
  mov rdx, [rbp-1216]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  jmp .L369
  .L368:
  call rt_trap_impossible
  .L369:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Affine_x46_foldAffineGo
vuna_Vuna_x46_Target_x46_Native_x46_Affine_x46_foldAffineGo:
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 832
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-832], 0
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov rbx, rdx
  mov qword ptr [rbp-40], rcx
  mov qword ptr [rbp-48], r8
  .L376:
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-56], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-64], rax
  cmp qword ptr [rbp-64], 1
  jne .L377
  mov rdx, [rbp-56]
  mov rax, [rdx+8]
  mov qword ptr [rbp-72], rax
  mov rdx, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-80], rax
  mov rax, [rbp-72]
  mov qword ptr [rbp-88], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-96], rax
  cmp qword ptr [rbp-96], 0
  jne .L379
  mov rdx, [rbp-88]
  mov rax, [rdx+8]
  mov qword ptr [rbp-104], rax
  mov rdx, [rbp-88]
  mov rax, [rdx+16]
  mov qword ptr [rbp-112], rax
  mov rdx, [rbp-88]
  mov rax, [rdx+24]
  mov qword ptr [rbp-120], rax
  mov rdx, [rbp-88]
  mov rax, [rdx+32]
  mov qword ptr [rbp-128], rax
  mov rdx, [rbp-88]
  mov rax, [rdx+40]
  mov qword ptr [rbp-136], rax
  mov rdx, [rbp-88]
  mov rax, [rdx+48]
  mov qword ptr [rbp-144], rax
  mov rdx, [rbp-88]
  mov rax, [rdx+56]
  mov qword ptr [rbp-152], rax
  mov rdx, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov rax, [rdx+64]
  mov qword ptr [rbp-160], rax
  mov rax, [rbp-136]
  mov qword ptr [rbp-168], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-176], rax
  cmp qword ptr [rbp-176], 13
  jne .L381
  mov rdx, [rbp-168]
  mov rax, [rdx+8]
  mov qword ptr [rbp-184], rax
  mov rdx, [rbp-168]
  mov rax, [rdx+16]
  mov qword ptr [rbp-192], rax
  mov rdx, [rbp-168]
  mov qword ptr [rbp-168], 0
  mov rax, [rdx+24]
  mov qword ptr [rbp-200], rax
  mov rdi, [rbp-184]
  call vuna_Vuna_x46_Target_x46_Native_x46_Affine_x46_runtimeBindersOf
  mov qword ptr [rbp-208], rax
  mov rax, [rbp-104]
  mov qword ptr [rbp-216], rax
  lea rax, [rip + .Llit_2]
  mov qword ptr [rbp-224], rax
  mov rdi, [rbp-216]
  mov rsi, rax
  call rt_str_concat
  mov qword ptr [rbp-232], rax
  mov rdi, [rbp-16]
  mov rsi, rax
  call vuna_Vuna_x46_Target_x46_Native_x46_Affine_x46_hasDefNamed
  test rax, rax
  je .L383
  mov rax, 1
  jmp .L384x
  .L383:
  mov rdi, [rbp-208]
  call vuna_Base_x46_Data_x46_List_x46_length
  mov qword ptr [rbp-240], rax
  mov rdi, rax
  call rt_nat_to_int
  mov qword ptr [rbp-248], rax
  mov rax, [rbp-112]
  mov qword ptr [rbp-256], rax
  mov rdi, [rbp-248]
  mov rsi, rax
  call rt_neq_int
  .L384:
  test rax, rax
  je .L385
  .L384x:
  mov rax, 1
  jmp .L386x
  .L385:
  mov rdi, [rbp-208]
  call vuna_Vuna_x46_Target_x46_Native_x46_Affine_x46_allIntParams
  mov qword ptr [rbp-264], rax
  mov rdi, rax
  call vuna_Core_x46_not
  .L386:
  test rax, rax
  je .L387
  .L386x:
  mov rax, [rbp-104]
  mov qword ptr [rbp-272], rax
  lea rax, [rip + .Llit_1]
  mov qword ptr [rbp-280], rax
  mov rdi, [rbp-272]
  mov rsi, rax
  call rt_str_eq
  test rax, rax
  je .L389
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], rax
  mov rax, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov qword ptr [rbp-24], rax
  mov rax, [rbp-104]
  mov qword ptr [rbp-104], 0
  mov qword ptr [rbp-288], rax
  mov rax, [rbp-112]
  mov qword ptr [rbp-296], rax
  mov rax, [rbp-120]
  mov qword ptr [rbp-120], 0
  mov qword ptr [rbp-304], rax
  mov rax, [rbp-128]
  mov qword ptr [rbp-128], 0
  mov qword ptr [rbp-312], rax
  mov rax, [rbp-184]
  mov qword ptr [rbp-320], rax
  mov rax, [rbp-192]
  mov qword ptr [rbp-192], 0
  mov qword ptr [rbp-328], rax
  mov rdi, [rbp-208]
  call vuna_Vuna_x46_Target_x46_Native_x46_Affine_x46_allIntParams
  test rax, rax
  je .L391
  mov rdi, [rbp-208]
  mov qword ptr [rbp-208], 0
  call vuna_Base_x46_Data_x46_List_x46_length
  mov qword ptr [rbp-336], rax
  mov rdi, rax
  call rt_nat_to_int
  mov qword ptr [rbp-344], rax
  mov rax, 10000
  mov qword ptr [rbp-352], rax
  mov rdi, [rbp-344]
  mov rsi, rax
  call rt_mul
  mov qword ptr [rbp-360], rax
  mov rax, [rbp-112]
  imul rax, 100
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-368], rax
  mov rdi, [rbp-360]
  mov rsi, rax
  call rt_add
  mov qword ptr [rbp-376], rax
  mov rax, 1
  mov qword ptr [rbp-384], rax
  mov rdi, [rbp-376]
  mov rsi, rax
  call rt_add
  jmp .L392
  .L391:
  mov rdi, [rbp-208]
  mov qword ptr [rbp-208], 0
  call vuna_Base_x46_Data_x46_List_x46_length
  mov qword ptr [rbp-392], rax
  mov rdi, rax
  call rt_nat_to_int
  mov qword ptr [rbp-400], rax
  mov rax, 10000
  mov qword ptr [rbp-408], rax
  mov rdi, [rbp-400]
  mov rsi, rax
  call rt_mul
  mov qword ptr [rbp-416], rax
  mov rax, [rbp-112]
  imul rax, 100
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-424], rax
  mov rdi, [rbp-416]
  mov rsi, rax
  call rt_add
  mov qword ptr [rbp-432], rax
  mov rax, 0
  mov qword ptr [rbp-440], rax
  mov rdi, [rbp-432]
  mov rsi, rax
  call rt_add
  .L392:
  mov qword ptr [rbp-448], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-456], rax
  mov rdx, rax
  mov qword ptr [rdx], 8
  mov rax, [rbp-448]
  mov rdx, [rbp-456]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-464], rdx
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-472], rax
  mov rdx, rax
  mov qword ptr [rdx], 13
  mov rax, [rbp-320]
  mov qword ptr [rbp-320], 0
  mov rdx, [rbp-472]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-328]
  mov qword ptr [rbp-328], 0
  mov rdx, [rbp-472]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-464]
  mov rdx, [rbp-472]
  mov qword ptr [rdx+24], rax
  mov qword ptr [rbp-480], rdx
  mov rax, [rbp-144]
  mov qword ptr [rbp-488], rax
  mov rax, [rbp-152]
  mov qword ptr [rbp-496], rax
  mov rax, [rbp-160]
  mov qword ptr [rbp-160], 0
  mov qword ptr [rbp-504], rax
  mov rdi, 72
  call rt_alloc_fast
  mov qword ptr [rax+72], 0
  mov qword ptr [rax+80], 0
  mov qword ptr [rax+88], 0
  mov qword ptr [rax+96], 0
  mov qword ptr [rax+104], 0
  mov qword ptr [rax+112], 0
  mov qword ptr [rbp-512], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-288]
  mov qword ptr [rbp-288], 0
  mov rdx, [rbp-512]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-296]
  mov rdx, [rbp-512]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-304]
  mov qword ptr [rbp-304], 0
  mov rdx, [rbp-512]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-312]
  mov qword ptr [rbp-312], 0
  mov rdx, [rbp-512]
  mov qword ptr [rdx+32], rax
  mov rax, [rbp-480]
  mov rdx, [rbp-512]
  mov qword ptr [rdx+40], rax
  mov rax, [rbp-488]
  mov rdx, [rbp-512]
  mov qword ptr [rdx+48], rax
  mov rax, [rbp-496]
  mov rdx, [rbp-512]
  mov qword ptr [rdx+56], rax
  mov rax, [rbp-504]
  mov rdx, [rbp-512]
  mov qword ptr [rdx+64], rax
  mov qword ptr [rbp-520], rdx
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-528], rax
  call rt_alloc32
  mov qword ptr [rbp-536], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-520]
  mov rdx, [rbp-536]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-528]
  mov rdx, [rbp-536]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-40], rdx
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], rax
  jmp .L376
  .L389:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], rax
  mov rax, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov qword ptr [rbp-24], rax
  mov rax, [rbp-72]
  mov qword ptr [rbp-544], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-552], rax
  call rt_alloc32
  mov qword ptr [rbp-560], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-544]
  mov rdx, [rbp-560]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-552]
  mov rdx, [rbp-560]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-40], rdx
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], rax
  jmp .L376
  .L387:
  mov rdi, [rbp-104]
  mov rsi, [rbp-112]
  mov rdx, [rbp-200]
  mov qword ptr [rbp-200], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Affine_x46_loopOf
  mov qword ptr [rbp-568], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-576], rax
  cmp qword ptr [rbp-576], 0
  jne .L393
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], rax
  mov rax, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov qword ptr [rbp-24], rax
  mov rax, [rbp-72]
  mov qword ptr [rbp-584], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-592], rax
  call rt_alloc32
  mov qword ptr [rbp-600], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-584]
  mov rdx, [rbp-600]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-592]
  mov rdx, [rbp-600]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-40], rdx
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], rax
  jmp .L376
  .L393:
  cmp qword ptr [rbp-576], 1
  jne .L395
  .L393x:
  mov rdx, [rbp-568]
  mov qword ptr [rbp-568], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-608], rax
  mov rdi, [rbp-208]
  mov rsi, rax
  call vuna_Vuna_x46_Target_x46_Native_x46_Affine_x46_foldOfLoop
  mov qword ptr [rbp-616], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-624], rax
  cmp qword ptr [rbp-624], 0
  jne .L397
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], rax
  mov rax, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov qword ptr [rbp-24], rax
  mov rax, [rbp-72]
  mov qword ptr [rbp-632], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-640], rax
  call rt_alloc32
  mov qword ptr [rbp-648], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-632]
  mov rdx, [rbp-648]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-640]
  mov rdx, [rbp-648]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-40], rdx
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], rax
  jmp .L376
  .L397:
  cmp qword ptr [rbp-624], 1
  jne .L399
  .L397x:
  mov rdx, [rbp-616]
  mov qword ptr [rbp-616], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-656], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], rax
  mov rax, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov qword ptr [rbp-24], rax
  mov rax, rbx
  add rax, 1
  mov qword ptr [rbp-664], rax
  mov rax, [rbp-104]
  mov qword ptr [rbp-104], 0
  mov qword ptr [rbp-672], rax
  mov rax, [rbp-232]
  mov qword ptr [rbp-680], rax
  mov rax, rbx
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-688], rax
  mov rax, [rbp-72]
  mov qword ptr [rbp-696], rax
  mov rax, [rbp-192]
  mov qword ptr [rbp-192], 0
  mov qword ptr [rbp-704], rax
  mov rax, [rbp-184]
  mov qword ptr [rbp-712], rax
  mov rax, [rbp-208]
  mov qword ptr [rbp-208], 0
  mov qword ptr [rbp-720], rax
  mov rax, [rbp-608]
  mov qword ptr [rbp-728], rax
  mov rax, [rbp-656]
  mov qword ptr [rbp-736], rax
  sub rsp, 8
  mov rax, [rbp-736]
  push rax
  mov rax, [rbp-728]
  push rax
  mov rax, [rbp-720]
  push rax
  mov rdi, [rbp-672]
  mov rsi, [rbp-680]
  mov rdx, [rbp-688]
  mov rcx, [rbp-696]
  mov r8, [rbp-704]
  mov r9, [rbp-712]
  call vuna_Vuna_x46_Target_x46_Native_x46_Affine_x46_buildFold
  add rsp, 32
  mov qword ptr [rbp-744], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-752], rax
  mov rdi, [rbp-744]
  mov rsi, rax
  call vuna_Base_x46_Data_x46_List_x46_append
  mov qword ptr [rbp-40], rax
  mov rax, [rbp-232]
  mov qword ptr [rbp-760], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-768], rax
  call rt_alloc32
  mov qword ptr [rbp-776], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-760]
  mov rdx, [rbp-776]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-768]
  mov rdx, [rbp-776]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-48], rdx
  mov rax, [rbp-664]
  mov rbx, rax
  jmp .L376
  .L399:
  call rt_trap_impossible
  .L400:
  .L398:
  jmp .L396
  .L395:
  call rt_trap_impossible
  .L396:
  .L394:
  .L388:
  jmp .L382
  .L381:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], rax
  mov rax, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov qword ptr [rbp-24], rax
  mov rax, [rbp-72]
  mov qword ptr [rbp-784], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-792], rax
  call rt_alloc32
  mov qword ptr [rbp-800], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-784]
  mov rdx, [rbp-800]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-792]
  mov rdx, [rbp-800]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-40], rdx
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], rax
  jmp .L376
  .L382:
  jmp .L380
  .L379:
  call rt_trap_impossible
  .L380:
  jmp .L378
  .L377:
  cmp qword ptr [rbp-64], 0
  jne .L401
  .L377x:
  mov rdi, [rbp-40]
  mov qword ptr [rbp-40], 0
  call vuna_Base_x46_Data_x46_List_x46_reverse
  mov qword ptr [rbp-808], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-816], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-824], rax
  mov rax, [rbp-808]
  mov qword ptr [rbp-808], 0
  mov rdx, [rbp-824]
  mov qword ptr [rdx], rax
  mov rax, [rbp-816]
  mov qword ptr [rbp-816], 0
  mov rdx, [rbp-824]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-824], 0
  jmp .L402
  .L401:
  call rt_trap_impossible
  .L402:
  .L378:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Affine_x46_foldAffineDefs
vuna_Vuna_x46_Target_x46_Native_x46_Affine_x46_foldAffineDefs:
  push rbp
  mov rbp, rsp
  sub rsp, 64
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L403:
  mov rax, [rbp-16]
  mov qword ptr [rbp-24], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-32], rax
  mov rax, 0
  mov qword ptr [rbp-40], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-48], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-56], rax
  mov rdi, [rbp-24]
  mov rsi, [rbp-32]
  mov rdx, [rbp-40]
  mov rcx, [rbp-48]
  mov r8, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Target_x46_Native_x46_Affine_x46_foldAffineGo
.globl vuna_Vuna_x46_Target_x46_Native_x46_Affine_x46_natSumLimit
vuna_Vuna_x46_Target_x46_Native_x46_Affine_x46_natSumLimit:
  mov rax, 2000000000
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Affine_x46_nthIr
vuna_Vuna_x46_Target_x46_Native_x46_Affine_x46_nthIr:
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 80
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-80], 0
  mov qword ptr [rbp-16], 0
  mov rbx, rdi
  mov qword ptr [rbp-24], rsi
  .L404:
  test rbx, rbx
  jge .L405
  .L404x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L406
  .L405:
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 0
  jne .L407
  lea rax, [rip + rt_zero_ctor]
  jmp .L408
  .L407:
  cmp qword ptr [rbp-40], 1
  jne .L409
  .L407x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-48], rax
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-56], rax
  test rbx, rbx
  jne .L411
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-64], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-72], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov rdx, [rbp-72]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-72], 0
  jmp .L412
  .L411:
  sub rbx, 1
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-24], rax
  jmp .L404
  .L412:
  jmp .L410
  .L409:
  call rt_trap_impossible
  .L410:
  .L408:
  .L406:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Affine_x46_restOk
vuna_Vuna_x46_Target_x46_Native_x46_Affine_x46_restOk:
  push rbx
  push r12
  push r13
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 160
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-160], 0
  mov qword ptr [rbp-128], 0
  mov qword ptr [rbp-104], 0
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-16], 0
  mov r13, rdi
  mov r12, rsi
  mov rbx, rdx
  mov qword ptr [rbp-40], rcx
  mov qword ptr [rbp-48], r8
  .L413:
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-56], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-64], rax
  cmp qword ptr [rbp-64], 1
  jne .L414
  mov rdx, [rbp-56]
  mov rax, [rdx+8]
  mov qword ptr [rbp-72], rax
  mov rdx, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-80], rax
  mov rax, rbx
  shl rax, 1
  sar rax, 1
  cmp rax, r13
  jne .L416
  mov rax, 1
  jmp .L417x
  .L416:
  xor rax, rax
  mov r11, rbx
  shl r11, 1
  sar r11, 1
  cmp r11, r12
  sete al
  .L417:
  test rax, rax
  je .L418
  .L417x:
  add rbx, 1
  mov rax, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov qword ptr [rbp-40], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], rax
  jmp .L413
  .L418:
  mov rax, rbx
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-88], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-96], rax
  mov rdi, [rbp-88]
  mov rsi, rax
  call vuna_Vuna_x46_Target_x46_Native_x46_Affine_x46_nthIr
  mov qword ptr [rbp-112], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-120], rax
  cmp qword ptr [rbp-120], 1
  jne .L420
  mov rdx, [rbp-112]
  mov qword ptr [rbp-112], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-136], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-144], rax
  cmp qword ptr [rbp-144], 0
  jne .L422
  mov rdx, [rbp-136]
  mov qword ptr [rbp-136], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-152], rax
  mov rdi, rax
  mov rsi, [rbp-72]
  mov qword ptr [rbp-72], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Affine_x46_sameBinder
  test rax, rax
  je .L424
  add rbx, 1
  mov rax, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov qword ptr [rbp-40], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], rax
  jmp .L413
  .L424:
  mov rax, 0
  .L425:
  jmp .L423
  .L422:
  mov rax, 0
  .L423:
  jmp .L421
  .L420:
  mov rax, 0
  .L421:
  .L419:
  jmp .L415
  .L414:
  cmp qword ptr [rbp-64], 0
  jne .L426
  .L414x:
  mov rax, 1
  jmp .L427
  .L426:
  call rt_trap_impossible
  .L427:
  .L415:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop r13
  pop r12
  pop rbx
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Affine_x46_sumArgsOk
vuna_Vuna_x46_Target_x46_Native_x46_Affine_x46_sumArgsOk:
  push rbp
  mov rbp, rsp
  sub rsp, 352
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  mov qword ptr [rbp-40], rcx
  mov qword ptr [rbp-48], r8
  mov qword ptr [rbp-56], r9
  .L428:
  mov rdi, [rbp-24]
  mov rsi, [rbp-56]
  call vuna_Vuna_x46_Target_x46_Native_x46_Affine_x46_nthIr
  mov qword ptr [rbp-72], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-80], rax
  cmp qword ptr [rbp-80], 1
  jne .L429
  mov rdx, [rbp-72]
  mov rax, [rdx+8]
  mov qword ptr [rbp-96], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-104], rax
  cmp qword ptr [rbp-104], 6
  jne .L431
  mov rdx, [rbp-96]
  mov rax, [rdx+8]
  mov qword ptr [rbp-112], rax
  mov rdx, [rbp-96]
  mov rax, [rdx+16]
  mov qword ptr [rbp-120], rax
  mov rax, [rbp-112]
  mov qword ptr [rbp-128], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-136], rax
  cmp qword ptr [rbp-136], 0
  jne .L433
  mov rdx, [rbp-128]
  mov rdx, [rdx+8]
  mov rax, [rdx]
  mov qword ptr [rbp-160], rax
  cmp qword ptr [rbp-160], 23
  jne .L435
  mov rax, [rbp-120]
  mov qword ptr [rbp-168], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-176], rax
  cmp qword ptr [rbp-176], 1
  jne .L437
  mov rdx, [rbp-168]
  mov rax, [rdx+8]
  mov qword ptr [rbp-184], rax
  mov rdx, [rbp-168]
  mov rax, [rdx+16]
  mov qword ptr [rbp-192], rax
  mov rax, [rbp-184]
  mov qword ptr [rbp-200], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-208], rax
  cmp qword ptr [rbp-208], 0
  jne .L439
  mov rdx, [rbp-200]
  mov rax, [rdx+8]
  mov qword ptr [rbp-216], rax
  mov rax, [rbp-192]
  mov qword ptr [rbp-224], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-232], rax
  cmp qword ptr [rbp-232], 1
  jne .L441
  mov rdx, [rbp-224]
  mov rax, [rdx+8]
  mov qword ptr [rbp-240], rax
  mov rdx, [rbp-224]
  mov rax, [rdx+16]
  mov qword ptr [rbp-248], rax
  mov rax, [rbp-240]
  mov qword ptr [rbp-256], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-264], rax
  cmp qword ptr [rbp-264], 0
  jne .L443
  mov rdx, [rbp-256]
  mov rax, [rdx+8]
  mov qword ptr [rbp-272], rax
  mov rdx, [rbp-248]
  mov rax, [rdx]
  mov qword ptr [rbp-288], rax
  cmp qword ptr [rbp-288], 0
  jne .L445
  mov rdi, [rbp-216]
  mov rsi, [rbp-48]
  call vuna_Vuna_x46_Target_x46_Native_x46_Affine_x46_sameBinder
  test rax, rax
  je .L447
  mov rdi, [rbp-272]
  mov rsi, [rbp-40]
  call vuna_Vuna_x46_Target_x46_Native_x46_Affine_x46_sameBinder
  jmp .L448
  .L447:
  mov rax, 0
  .L448:
  test rax, rax
  je .L449
  .L448x:
  mov rdi, [rbp-32]
  mov rsi, [rbp-56]
  call vuna_Vuna_x46_Target_x46_Native_x46_Affine_x46_nthIr
  mov qword ptr [rbp-304], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-312], rax
  cmp qword ptr [rbp-312], 1
  jne .L451
  mov rdx, [rbp-304]
  mov rax, [rdx+8]
  mov qword ptr [rbp-328], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-336], rax
  cmp qword ptr [rbp-336], 0
  jne .L453
  mov rdx, [rbp-328]
  mov rax, [rdx+8]
  mov qword ptr [rbp-344], rax
  mov rdi, rax
  mov rsi, [rbp-40]
  call vuna_Vuna_x46_Target_x46_Native_x46_Affine_x46_sameBinder
  test rax, rax
  je .L455
  mov rdi, [rbp-24]
  mov rsi, [rbp-32]
  mov rdx, 0
  mov rcx, [rbp-16]
  mov r8, [rbp-56]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Target_x46_Native_x46_Affine_x46_restOk
  .L455:
  mov rax, 0
  .L456:
  jmp .L454
  .L453:
  mov rax, 0
  .L454:
  jmp .L452
  .L451:
  mov rax, 0
  .L452:
  jmp .L450
  .L449:
  mov rax, 0
  .L450:
  jmp .L446
  .L445:
  mov rax, 0
  .L446:
  jmp .L444
  .L443:
  mov rax, 0
  .L444:
  jmp .L442
  .L441:
  mov rax, 0
  .L442:
  jmp .L440
  .L439:
  mov rax, 0
  .L440:
  jmp .L438
  .L437:
  mov rax, 0
  .L438:
  jmp .L436
  .L435:
  mov rax, 0
  .L436:
  jmp .L434
  .L433:
  mov rax, 0
  .L434:
  jmp .L432
  .L431:
  mov rax, 0
  .L432:
  jmp .L430
  .L429:
  mov rax, 0
  .L430:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Affine_x46_nthBinder
vuna_Vuna_x46_Target_x46_Native_x46_Affine_x46_nthBinder:
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 80
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-80], 0
  mov qword ptr [rbp-16], 0
  mov rbx, rdi
  mov qword ptr [rbp-24], rsi
  .L457:
  test rbx, rbx
  jge .L458
  .L457x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L459
  .L458:
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 0
  jne .L460
  lea rax, [rip + rt_zero_ctor]
  jmp .L461
  .L460:
  cmp qword ptr [rbp-40], 1
  jne .L462
  .L460x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-48], rax
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-56], rax
  test rbx, rbx
  jne .L464
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-64], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-72], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov rdx, [rbp-72]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-72], 0
  jmp .L465
  .L464:
  sub rbx, 1
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-24], rax
  jmp .L457
  .L465:
  jmp .L463
  .L462:
  call rt_trap_impossible
  .L463:
  .L461:
  .L459:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Affine_x46_fastLoopBody
vuna_Vuna_x46_Target_x46_Native_x46_Affine_x46_fastLoopBody:
  push rbp
  mov rbp, rsp
  sub rsp, 672
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  .L466:
  call rt_alloc16
  mov qword ptr [rbp-40], rax
  mov rdx, rax
  mov qword ptr [rdx], 52
  mov qword ptr [rbp-48], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-56], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-48]
  mov rdx, [rbp-56]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-64], rdx
  mov rax, [rbp-32]
  mov qword ptr [rbp-72], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-80], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-72]
  mov rdx, [rbp-80]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-88], rdx
  mov rax, 0
  mov qword ptr [rbp-96], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-104], rax
  mov rdx, rax
  mov qword ptr [rdx], 8
  mov rax, [rbp-96]
  mov rdx, [rbp-104]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-112], rdx
  lea rax, [rip + rt_zero_ctor]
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
  mov qword ptr [rbp-136], rdx
  call rt_alloc32
  mov qword ptr [rbp-144], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-88]
  mov rdx, [rbp-144]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-136]
  mov rdx, [rbp-144]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-152], rdx
  call rt_alloc32
  mov qword ptr [rbp-160], rax
  mov rdx, rax
  mov qword ptr [rdx], 6
  mov rax, [rbp-64]
  mov rdx, [rbp-160]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-152]
  mov rdx, [rbp-160]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-168], rdx
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-176], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-184], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-176]
  mov rdx, [rbp-184]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-192], rdx
  mov rax, [rbp-24]
  mov qword ptr [rbp-200], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-208], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-200]
  mov rdx, [rbp-208]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-216], rdx
  mov rax, [rbp-32]
  mov qword ptr [rbp-224], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-232], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-224]
  mov rdx, [rbp-232]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-240], rdx
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-248], rax
  call rt_alloc32
  mov qword ptr [rbp-256], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-240]
  mov rdx, [rbp-256]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-248]
  mov rdx, [rbp-256]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-264], rdx
  call rt_alloc32
  mov qword ptr [rbp-272], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-216]
  mov rdx, [rbp-272]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-264]
  mov rdx, [rbp-272]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-280], rdx
  call rt_alloc32
  mov qword ptr [rbp-288], rax
  mov rdx, rax
  mov qword ptr [rdx], 6
  mov rax, [rbp-192]
  mov rdx, [rbp-288]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-280]
  mov rdx, [rbp-288]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-296], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-304], rax
  mov rdx, rax
  mov qword ptr [rdx], 15
  mov rax, [rbp-296]
  mov rdx, [rbp-304]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-312], rdx
  mov rax, [rbp-16]
  mov qword ptr [rbp-320], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-328], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-320]
  mov rdx, [rbp-328]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-336], rdx
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-344], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-352], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-344]
  mov rdx, [rbp-352]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-360], rdx
  mov rax, [rbp-24]
  mov qword ptr [rbp-368], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-376], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-368]
  mov rdx, [rbp-376]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-384], rdx
  mov rax, [rbp-32]
  mov qword ptr [rbp-392], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-400], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-392]
  mov rdx, [rbp-400]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-408], rdx
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-416], rax
  call rt_alloc32
  mov qword ptr [rbp-424], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-408]
  mov rdx, [rbp-424]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-416]
  mov rdx, [rbp-424]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-432], rdx
  call rt_alloc32
  mov qword ptr [rbp-440], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-384]
  mov rdx, [rbp-440]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-432]
  mov rdx, [rbp-440]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-448], rdx
  call rt_alloc32
  mov qword ptr [rbp-456], rax
  mov rdx, rax
  mov qword ptr [rdx], 6
  mov rax, [rbp-360]
  mov rdx, [rbp-456]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-448]
  mov rdx, [rbp-456]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-464], rdx
  call rt_alloc16
  mov qword ptr [rbp-472], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov qword ptr [rbp-480], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-488], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-480]
  mov rdx, [rbp-488]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-496], rdx
  mov rax, [rbp-32]
  mov qword ptr [rbp-504], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-512], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-504]
  mov rdx, [rbp-512]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-520], rdx
  mov rax, 1
  mov qword ptr [rbp-528], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-536], rax
  mov rdx, rax
  mov qword ptr [rdx], 8
  mov rax, [rbp-528]
  mov rdx, [rbp-536]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-544], rdx
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-552], rax
  call rt_alloc32
  mov qword ptr [rbp-560], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-544]
  mov rdx, [rbp-560]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-552]
  mov rdx, [rbp-560]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-568], rdx
  call rt_alloc32
  mov qword ptr [rbp-576], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-520]
  mov rdx, [rbp-576]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-568]
  mov rdx, [rbp-576]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-584], rdx
  call rt_alloc32
  mov qword ptr [rbp-592], rax
  mov rdx, rax
  mov qword ptr [rdx], 6
  mov rax, [rbp-496]
  mov rdx, [rbp-592]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-584]
  mov rdx, [rbp-592]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-600], rdx
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-608], rax
  call rt_alloc32
  mov qword ptr [rbp-616], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-600]
  mov rdx, [rbp-616]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-608]
  mov rdx, [rbp-616]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-624], rdx
  call rt_alloc32
  mov qword ptr [rbp-632], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-464]
  mov rdx, [rbp-632]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-624]
  mov rdx, [rbp-632]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-640], rax
  mov rdi, [rbp-336]
  mov rsi, rax
  call vuna_Vuna_x46_Ir_x46_Synthetic_x46_applyAllIr
  mov qword ptr [rbp-648], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-656], rax
  mov rdx, rax
  mov qword ptr [rdx], 15
  mov rax, [rbp-648]
  mov rdx, [rbp-656]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-664], rdx
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-672], rax
  mov rdx, rax
  mov qword ptr [rdx], 16
  mov rax, [rbp-168]
  mov rdx, [rbp-672]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-312]
  mov rdx, [rbp-672]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-664]
  mov rdx, [rbp-672]
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Affine_x46_rewriteArgs
vuna_Vuna_x46_Target_x46_Native_x46_Affine_x46_rewriteArgs:
  push rbp
  mov rbp, rsp
  sub rsp, 304
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  mov qword ptr [rbp-40], rcx
  mov qword ptr [rbp-48], r8
  .L467:
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-56], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-64], rax
  cmp qword ptr [rbp-64], 1
  jne .L468
  mov rdx, [rbp-56]
  mov rax, [rdx+8]
  mov qword ptr [rbp-72], rax
  mov rdx, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-80], rax
  mov rax, [rbp-40]
  test rax, rax
  je .L470
  mov rax, [rbp-16]
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-88], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-96], rax
  mov rdx, rax
  mov qword ptr [rbp-96], 0
  mov rax, [rdx+40]
  mov qword ptr [rbp-104], rax
  mov rdi, [rbp-88]
  mov rsi, rax
  mov qword ptr [rbp-104], 0
  call rt_eq_int
  jmp .L471
  .L470:
  mov rax, 0
  .L471:
  test rax, rax
  je .L472
  .L471x:
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-112], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-120], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-112]
  mov qword ptr [rbp-112], 0
  mov rdx, [rbp-120]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-120], 0
  mov qword ptr [rbp-128], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-136], rax
  mov rdx, rax
  mov qword ptr [rbp-136], 0
  mov rax, [rdx+64]
  mov qword ptr [rbp-144], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-152], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-144]
  mov qword ptr [rbp-144], 0
  mov rdx, [rbp-152]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-152], 0
  mov qword ptr [rbp-160], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-168], rax
  mov rdx, rax
  mov qword ptr [rbp-168], 0
  mov rax, [rdx+56]
  mov qword ptr [rbp-176], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-184], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-176]
  mov qword ptr [rbp-176], 0
  mov rdx, [rbp-184]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-184], 0
  mov qword ptr [rbp-192], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-200], rax
  call rt_alloc32
  mov qword ptr [rbp-208], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-192]
  mov qword ptr [rbp-192], 0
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
  mov rax, [rbp-160]
  mov qword ptr [rbp-160], 0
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
  mov qword ptr [rdx], 6
  mov rax, [rbp-128]
  mov qword ptr [rbp-128], 0
  mov rdx, [rbp-240]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-232]
  mov qword ptr [rbp-232], 0
  mov rdx, [rbp-240]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-240], 0
  jmp .L473
  .L472:
  mov rax, [rbp-72]
  .L473:
  mov qword ptr [rbp-248], rax
  mov rax, [rbp-16]
  add rax, 1
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-256], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-264], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-272], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-280], rax
  mov rax, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov qword ptr [rbp-288], rax
  mov rdi, [rbp-256]
  mov rsi, [rbp-264]
  mov qword ptr [rbp-264], 0
  mov rdx, [rbp-272]
  mov qword ptr [rbp-272], 0
  mov rcx, [rbp-280]
  mov r8, rax
  mov qword ptr [rbp-288], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Affine_x46_rewriteArgs
  mov qword ptr [rbp-296], rax
  call rt_alloc32
  mov qword ptr [rbp-304], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-248]
  mov qword ptr [rbp-248], 0
  mov rdx, [rbp-304]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-296]
  mov qword ptr [rbp-296], 0
  mov rdx, [rbp-304]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-304], 0
  jmp .L469
  .L468:
  cmp qword ptr [rbp-64], 0
  jne .L474
  .L468x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L475
  .L474:
  call rt_trap_impossible
  .L475:
  .L469:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Affine_x46_nthBinderDflt
vuna_Vuna_x46_Target_x46_Native_x46_Affine_x46_nthBinderDflt:
  push rbp
  mov rbp, rsp
  sub rsp, 112
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L476:
  mov rdi, [rbp-16]
  mov rsi, [rbp-24]
  call vuna_Vuna_x46_Target_x46_Native_x46_Affine_x46_nthBinder
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 1
  jne .L477
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  jmp .L478
  .L477:
  cmp qword ptr [rbp-40], 0
  jne .L479
  .L477x:
  mov rax, 0
  mov qword ptr [rbp-56], rax
  lea rax, [rip + .Llit_3]
  mov qword ptr [rbp-64], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-72], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-64]
  mov rdx, [rbp-72]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-80], rdx
  mov rax, 0
  mov qword ptr [rbp-88], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-96], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-104], rax
  mov rax, [rbp-56]
  mov rdx, [rbp-104]
  mov qword ptr [rdx], rax
  mov rax, [rbp-80]
  mov rdx, [rbp-104]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-88]
  mov rdx, [rbp-104]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-96]
  mov rdx, [rbp-104]
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  jmp .L480
  .L479:
  call rt_trap_impossible
  .L480:
  .L478:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Affine_x46_stripTailIr
vuna_Vuna_x46_Target_x46_Native_x46_Affine_x46_stripTailIr:
  push rbp
  mov rbp, rsp
  sub rsp, 16
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .p2align 4
  .L481:
  mov rdi, [rbp-16]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Ir_x46_TailMark_x46_stripTail
.globl vuna_Vuna_x46_Target_x46_Native_x46_Affine_x46_flattenApp
vuna_Vuna_x46_Target_x46_Native_x46_Affine_x46_flattenApp:
  push rbp
  mov rbp, rsp
  sub rsp, 16
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .p2align 4
  .L482:
  mov rdi, [rbp-16]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Ir_x46_Analysis_x46_flattenApp
.globl vuna_Vuna_x46_Target_x46_Native_x46_Affine_x46_selfCallArgsOf
vuna_Vuna_x46_Target_x46_Native_x46_Affine_x46_selfCallArgsOf:
  push rbp
  mov rbp, rsp
  sub rsp, 128
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  .L483:
  mov rdi, [rbp-32]
  call vuna_Vuna_x46_Target_x46_Native_x46_Affine_x46_flattenApp
  mov qword ptr [rbp-48], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-56], rax
  mov rdx, [rbp-48]
  mov rax, [rdx+8]
  mov qword ptr [rbp-64], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-72], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-80], rax
  cmp qword ptr [rbp-80], 1
  jne .L484
  mov rdx, [rbp-72]
  mov rax, [rdx+8]
  mov qword ptr [rbp-88], rax
  mov rdi, rax
  mov rsi, [rbp-16]
  call rt_str_eq
  test rax, rax
  je .L486
  mov rdi, [rbp-64]
  call vuna_Base_x46_Data_x46_List_x46_length
  mov qword ptr [rbp-96], rax
  mov rdi, rax
  call rt_nat_to_int
  mov qword ptr [rbp-104], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-112], rax
  mov rdi, [rbp-104]
  mov rsi, rax
  call rt_eq_int
  jmp .L487
  .L486:
  mov rax, 0
  .L487:
  test rax, rax
  je .L488
  .L487x:
  mov rax, [rbp-64]
  mov qword ptr [rbp-120], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-128], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-120]
  mov rdx, [rbp-128]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L489
  .L488:
  lea rax, [rip + rt_zero_ctor]
  .L489:
  jmp .L485
  .L484:
  lea rax, [rip + rt_zero_ctor]
  .L485:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_gv_Vuna_x46_Target_x46_Native_x46_Affine_x46_bidOf
vuna_gv_Vuna_x46_Target_x46_Native_x46_Affine_x46_bidOf:
  mov rdi, rsi
  jmp vuna_Vuna_x46_Target_x46_Native_x46_Affine_x46_bidOf
.globl vuna_Vuna_x46_Target_x46_Native_x46_Affine_x46_natSumOf
vuna_Vuna_x46_Target_x46_Native_x46_Affine_x46_natSumOf:
  push rbp
  mov rbp, rsp
  sub rsp, 560
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  mov qword ptr [rbp-40], rcx
  .L490:
  mov rdi, [rbp-40]
  call vuna_Vuna_x46_Target_x46_Native_x46_Affine_x46_stripTailIr
  mov qword ptr [rbp-56], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-64], rax
  cmp qword ptr [rbp-64], 18
  jne .L491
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
  mov rax, [rdx+40]
  mov qword ptr [rbp-104], rax
  mov rax, [rbp-72]
  mov qword ptr [rbp-112], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-120], rax
  cmp qword ptr [rbp-120], 0
  jne .L493
  mov rdx, [rbp-112]
  mov rax, [rdx+8]
  mov qword ptr [rbp-128], rax
  mov rdi, rax
  call vuna_Vuna_x46_Target_x46_Native_x46_Affine_x46_bidOf
  mov qword ptr [rbp-136], rax
  lea rax, [rip + vuna_static_vuna_gv_Vuna_x46_Target_x46_Native_x46_Affine_x46_bidOf_1]
  mov qword ptr [rbp-144], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-152], rax
  mov rdi, [rbp-144]
  mov rsi, rax
  call vuna_Base_x46_Data_x46_List_x46_map
  mov qword ptr [rbp-160], rax
  mov rdi, [rbp-136]
  mov rsi, rax
  call vuna_Vuna_x46_Target_x46_Native_x46_Affine_x46_indexOfBid
  mov qword ptr [rbp-168], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-176], rax
  cmp qword ptr [rbp-176], 0
  jne .L495
  lea rax, [rip + rt_zero_ctor]
  jmp .L496
  .L495:
  cmp qword ptr [rbp-176], 1
  jne .L497
  .L495x:
  mov rdx, [rbp-168]
  mov rax, [rdx+8]
  mov qword ptr [rbp-184], rax
  mov rax, [rbp-88]
  mov qword ptr [rbp-192], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-200], rax
  cmp qword ptr [rbp-200], 1
  jne .L499
  mov rdx, [rbp-192]
  mov rax, [rdx+8]
  mov qword ptr [rbp-216], rax
  mov rdx, rax
  mov rax, [rdx+16]
  mov qword ptr [rbp-224], rax
  mov rdi, rax
  call vuna_Vuna_x46_Target_x46_Native_x46_Affine_x46_stripTailIr
  mov qword ptr [rbp-232], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-240], rax
  cmp qword ptr [rbp-240], 0
  jne .L501
  mov rdx, [rbp-232]
  mov rax, [rdx+8]
  mov qword ptr [rbp-248], rax
  mov rdi, rax
  call vuna_Vuna_x46_Target_x46_Native_x46_Affine_x46_bidOf
  mov qword ptr [rbp-256], rax
  lea rax, [rip + vuna_static_vuna_gv_Vuna_x46_Target_x46_Native_x46_Affine_x46_bidOf_1]
  mov qword ptr [rbp-264], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-272], rax
  mov rdi, [rbp-264]
  mov rsi, rax
  call vuna_Base_x46_Data_x46_List_x46_map
  mov qword ptr [rbp-280], rax
  mov rdi, [rbp-256]
  mov rsi, rax
  call vuna_Vuna_x46_Target_x46_Native_x46_Affine_x46_indexOfBid
  mov qword ptr [rbp-288], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-296], rax
  cmp qword ptr [rbp-296], 0
  jne .L503
  lea rax, [rip + rt_zero_ctor]
  jmp .L504
  .L503:
  cmp qword ptr [rbp-296], 1
  jne .L505
  .L503x:
  mov rdx, [rbp-288]
  mov rax, [rdx+8]
  mov qword ptr [rbp-304], rax
  mov rax, [rbp-96]
  mov qword ptr [rbp-312], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-320], rax
  cmp qword ptr [rbp-320], 1
  jne .L507
  mov rdx, [rbp-312]
  mov rax, [rdx+8]
  mov qword ptr [rbp-328], rax
  mov qword ptr [rbp-336], rax
  mov rdx, rax
  mov rax, [rdx+8]
  mov qword ptr [rbp-344], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-352], rax
  cmp qword ptr [rbp-352], 1
  jne .L509
  mov rdx, [rbp-344]
  mov rax, [rdx+8]
  mov qword ptr [rbp-360], rax
  mov rdx, [rbp-344]
  mov rdx, [rdx+16]
  mov rax, [rdx]
  mov qword ptr [rbp-384], rax
  cmp qword ptr [rbp-384], 0
  jne .L511
  mov rax, [rbp-16]
  mov qword ptr [rbp-392], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-400], rax
  mov rax, [rbp-328]
  mov qword ptr [rbp-408], rax
  mov rdx, rax
  mov rax, [rdx+16]
  mov qword ptr [rbp-416], rax
  mov rdi, rax
  call vuna_Vuna_x46_Target_x46_Native_x46_Affine_x46_stripTailIr
  mov qword ptr [rbp-424], rax
  mov rdi, [rbp-392]
  mov rsi, [rbp-400]
  mov rdx, rax
  call vuna_Vuna_x46_Target_x46_Native_x46_Affine_x46_selfCallArgsOf
  mov qword ptr [rbp-432], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-440], rax
  cmp qword ptr [rbp-440], 1
  jne .L513
  mov rdx, [rbp-432]
  mov rax, [rdx+8]
  mov qword ptr [rbp-448], rax
  mov rdi, [rbp-32]
  mov rsi, [rbp-304]
  mov rdx, [rbp-184]
  mov rcx, [rbp-360]
  mov r8, [rbp-248]
  mov r9, rax
  call vuna_Vuna_x46_Target_x46_Native_x46_Affine_x46_sumArgsOk
  test rax, rax
  je .L515
  mov rax, [rbp-128]
  mov qword ptr [rbp-456], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-464], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-456]
  mov rdx, [rbp-464]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-472], rdx
  mov rax, [rbp-80]
  mov qword ptr [rbp-480], rax
  mov rax, [rbp-88]
  mov qword ptr [rbp-488], rax
  mov rax, [rbp-328]
  mov qword ptr [rbp-496], rax
  mov rax, [rbp-104]
  mov qword ptr [rbp-504], rax
  mov rax, [rbp-304]
  mov qword ptr [rbp-512], rax
  mov rax, [rbp-184]
  mov qword ptr [rbp-520], rax
  mov rax, [rbp-360]
  mov qword ptr [rbp-528], rax
  mov rax, [rbp-248]
  mov qword ptr [rbp-536], rax
  mov rdi, 72
  call rt_alloc_fast
  mov qword ptr [rax+72], 0
  mov qword ptr [rax+80], 0
  mov qword ptr [rax+88], 0
  mov qword ptr [rax+96], 0
  mov qword ptr [rax+104], 0
  mov qword ptr [rax+112], 0
  mov qword ptr [rbp-544], rax
  mov rax, [rbp-472]
  mov rdx, [rbp-544]
  mov qword ptr [rdx], rax
  mov rax, [rbp-480]
  mov rdx, [rbp-544]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-488]
  mov rdx, [rbp-544]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-496]
  mov rdx, [rbp-544]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-504]
  mov rdx, [rbp-544]
  mov qword ptr [rdx+32], rax
  mov rax, [rbp-512]
  mov rdx, [rbp-544]
  mov qword ptr [rdx+40], rax
  mov rax, [rbp-520]
  mov rdx, [rbp-544]
  mov qword ptr [rdx+48], rax
  mov rax, [rbp-528]
  mov rdx, [rbp-544]
  mov qword ptr [rdx+56], rax
  mov rax, [rbp-536]
  mov rdx, [rbp-544]
  mov qword ptr [rdx+64], rax
  mov qword ptr [rbp-552], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-560], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-552]
  mov rdx, [rbp-560]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L516
  .L515:
  lea rax, [rip + rt_zero_ctor]
  .L516:
  jmp .L514
  .L513:
  cmp qword ptr [rbp-440], 0
  jne .L517
  .L513x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L518
  .L517:
  call rt_trap_impossible
  .L518:
  .L514:
  jmp .L512
  .L511:
  lea rax, [rip + rt_zero_ctor]
  .L512:
  jmp .L510
  .L509:
  lea rax, [rip + rt_zero_ctor]
  .L510:
  jmp .L508
  .L507:
  cmp qword ptr [rbp-320], 0
  jne .L519
  .L507x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L520
  .L519:
  call rt_trap_impossible
  .L520:
  .L508:
  jmp .L506
  .L505:
  call rt_trap_impossible
  .L506:
  .L504:
  jmp .L502
  .L501:
  lea rax, [rip + rt_zero_ctor]
  .L502:
  jmp .L500
  .L499:
  cmp qword ptr [rbp-200], 0
  jne .L521
  .L499x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L522
  .L521:
  call rt_trap_impossible
  .L522:
  .L500:
  jmp .L498
  .L497:
  call rt_trap_impossible
  .L498:
  .L496:
  jmp .L494
  .L493:
  lea rax, [rip + rt_zero_ctor]
  .L494:
  jmp .L492
  .L491:
  lea rax, [rip + rt_zero_ctor]
  .L492:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Affine_x46_rewriteCall
vuna_Vuna_x46_Target_x46_Native_x46_Affine_x46_rewriteCall:
  push rbp
  mov rbp, rsp
  sub rsp, 144
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  mov qword ptr [rbp-40], rcx
  mov qword ptr [rbp-48], r8
  mov qword ptr [rbp-56], r9
  .L523:
  mov rdi, [rbp-56]
  call vuna_Vuna_x46_Target_x46_Native_x46_Affine_x46_flattenApp
  mov qword ptr [rbp-72], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-80], rax
  mov rdx, [rbp-72]
  mov rax, [rdx+8]
  mov qword ptr [rbp-88], rax
  mov rax, [rbp-80]
  mov qword ptr [rbp-96], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-104], rax
  cmp qword ptr [rbp-104], 1
  jne .L524
  mov rdx, [rbp-96]
  mov rax, [rdx+8]
  mov qword ptr [rbp-112], rax
  mov rdi, rax
  mov rsi, [rbp-16]
  call rt_str_eq
  test rax, rax
  je .L526
  mov rax, [rbp-24]
  mov qword ptr [rbp-120], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-128], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-120]
  mov rdx, [rbp-128]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-136], rdx
  mov rdi, 0
  mov rsi, [rbp-32]
  mov rdx, [rbp-40]
  mov rcx, [rbp-48]
  mov r8, [rbp-88]
  call vuna_Vuna_x46_Target_x46_Native_x46_Affine_x46_rewriteArgs
  mov qword ptr [rbp-144], rax
  mov rdi, [rbp-136]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Ir_x46_Synthetic_x46_applyAllIr
  .L526:
  mov rax, [rbp-56]
  .L527:
  jmp .L525
  .L524:
  mov rax, [rbp-56]
  .L525:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Affine_x46_rewriteVariant
vuna_Vuna_x46_Target_x46_Native_x46_Affine_x46_rewriteVariant:
  push rbp
  mov rbp, rsp
  sub rsp, 112
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  mov qword ptr [rbp-40], rcx
  mov qword ptr [rbp-48], r8
  mov qword ptr [rbp-56], r9
  .L528:
  mov rax, [rbp-56]
  mov qword ptr [rbp-64], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-72], rax
  cmp qword ptr [rbp-72], 15
  jne .L529
  mov rdx, [rbp-64]
  mov rax, [rdx+8]
  mov qword ptr [rbp-80], rax
  mov rdi, [rbp-16]
  mov rsi, [rbp-24]
  mov rdx, [rbp-32]
  mov rcx, [rbp-40]
  mov r8, [rbp-48]
  mov r9, rax
  call vuna_Vuna_x46_Target_x46_Native_x46_Affine_x46_rewriteCall
  mov qword ptr [rbp-88], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-96], rax
  mov rdx, rax
  mov qword ptr [rdx], 15
  mov rax, [rbp-88]
  mov rdx, [rbp-96]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L530
  .L529:
  mov rdi, [rbp-16]
  mov rsi, [rbp-24]
  mov rdx, [rbp-32]
  mov rcx, [rbp-40]
  mov r8, [rbp-48]
  mov r9, [rbp-56]
  call vuna_Vuna_x46_Target_x46_Native_x46_Affine_x46_rewriteCall
  mov qword ptr [rbp-104], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-112], rax
  mov rdx, rax
  mov qword ptr [rdx], 15
  mov rax, [rbp-104]
  mov rdx, [rbp-112]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  .L530:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Affine_x46_variantInner
vuna_Vuna_x46_Target_x46_Native_x46_Affine_x46_variantInner:
  push rbp
  mov rbp, rsp
  sub rsp, 288
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  mov qword ptr [rbp-40], rcx
  mov qword ptr [rbp-48], r8
  .L531:
  mov rax, [rbp-40]
  mov qword ptr [rbp-56], rax
  mov rdx, rax
  mov rax, [rdx+24]
  mov qword ptr [rbp-64], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-80], rax
  mov rdx, rax
  mov rax, [rdx+24]
  mov qword ptr [rbp-88], rax
  mov rdx, rax
  mov rax, [rdx+8]
  mov qword ptr [rbp-96], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-104], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-112], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-120], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-128], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-136], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-144], rax
  mov rdx, rax
  mov rax, [rdx+24]
  mov qword ptr [rbp-152], rax
  mov rdx, rax
  mov rax, [rdx+16]
  mov qword ptr [rbp-160], rax
  mov rdi, [rbp-104]
  mov rsi, [rbp-112]
  mov rdx, [rbp-120]
  mov rcx, [rbp-128]
  mov r8, [rbp-136]
  mov r9, rax
  call vuna_Vuna_x46_Target_x46_Native_x46_Affine_x46_rewriteVariant
  mov qword ptr [rbp-168], rax
  call rt_alloc32
  mov qword ptr [rbp-176], rax
  mov rax, [rbp-72]
  mov rdx, [rbp-176]
  mov qword ptr [rdx], rax
  mov rax, [rbp-96]
  mov rdx, [rbp-176]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-168]
  mov rdx, [rbp-176]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-184], rdx
  mov rax, [rbp-40]
  mov qword ptr [rbp-192], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-200], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-208], rax
  mov rdx, rax
  mov rax, [rdx+8]
  mov qword ptr [rbp-216], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-224], rax
  mov rdx, rax
  mov rax, [rdx+16]
  mov qword ptr [rbp-232], rax
  mov rax, [rbp-184]
  mov qword ptr [rbp-240], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-248], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-240]
  mov rdx, [rbp-248]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-256], rdx
  mov rax, [rbp-40]
  mov qword ptr [rbp-264], rax
  mov rdx, rax
  mov rax, [rdx+32]
  mov qword ptr [rbp-272], rax
  mov rdi, 48
  call rt_alloc_fast
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-280], rax
  mov rdx, rax
  mov qword ptr [rdx], 18
  mov rax, [rbp-200]
  mov rdx, [rbp-280]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-216]
  mov rdx, [rbp-280]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-232]
  mov rdx, [rbp-280]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-256]
  mov rdx, [rbp-280]
  mov qword ptr [rdx+32], rax
  mov rax, [rbp-272]
  mov rdx, [rbp-280]
  mov qword ptr [rdx+40], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Affine_x46_intifyBinder
vuna_Vuna_x46_Target_x46_Native_x46_Affine_x46_intifyBinder:
  push rbp
  mov rbp, rsp
  sub rsp, 96
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L532:
  mov rax, [rbp-16]
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx+16]
  test rax, rax
  je .L533
  mov rax, [rbp-16]
  jmp .L534
  .L533:
  mov rax, [rbp-16]
  mov qword ptr [rbp-32], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-40], rax
  mov rdx, [rbp-32]
  mov rax, [rdx]
  mov rdx, [rbp-40]
  mov qword ptr [rdx], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov rdx, [rbp-40]
  mov qword ptr [rdx+8], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-32]
  mov rax, [rdx+16]
  mov rdx, [rbp-40]
  mov qword ptr [rdx+16], rax
  mov rdi, rdx
  call rt_write_barrier
  call rt_alloc16
  mov qword ptr [rbp-72], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov qword ptr [rbp-80], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-88], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-80]
  mov rdx, [rbp-88]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov rdx, [rbp-40]
  mov qword ptr [rdx+24], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rax, [rbp-40]
  .L534:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_gv_Vuna_x46_Target_x46_Native_x46_Affine_x46_intifyBinder
vuna_gv_Vuna_x46_Target_x46_Native_x46_Affine_x46_intifyBinder:
  mov rdi, rsi
  jmp vuna_Vuna_x46_Target_x46_Native_x46_Affine_x46_intifyBinder
.globl vuna_Vuna_x46_Target_x46_Native_x46_Affine_x46_intifyBinders
vuna_Vuna_x46_Target_x46_Native_x46_Affine_x46_intifyBinders:
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .p2align 4
  .L535:
  lea rax, [rip + vuna_static_vuna_gv_Vuna_x46_Target_x46_Native_x46_Affine_x46_intifyBinder_1]
  mov qword ptr [rbp-24], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-32], rax
  mov rdi, [rbp-24]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Base_x46_Data_x46_List_x46_map
.globl vuna_Vuna_x46_Target_x46_Native_x46_Affine_x46_buildNat_lam539
vuna_Vuna_x46_Target_x46_Native_x46_Affine_x46_buildNat_lam539:
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-24], rsi
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-24]
  mov rdx, [rbp-32]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Affine_x46_buildNat_lam540
vuna_Vuna_x46_Target_x46_Native_x46_Affine_x46_buildNat_lam540:
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-24], rsi
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-24]
  mov rdx, [rbp-32]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Affine_x46_buildNat
vuna_Vuna_x46_Target_x46_Native_x46_Affine_x46_buildNat:
  push rbx
  push r12
  push rbp
  mov rbp, rsp
  sub rsp, 1536
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  mov qword ptr [rbp-40], rcx
  mov qword ptr [rbp-48], r8
  mov qword ptr [rbp-56], r9
  mov rax, [rbp+32]
  mov qword ptr [rbp-64], rax
  mov rax, [rbp+40]
  mov qword ptr [rbp-72], rax
  .L536:
  mov rax, [rbp-40]
  mov qword ptr [rbp-80], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-88], rax
  cmp qword ptr [rbp-88], 0
  jne .L537
  mov rdx, [rbp-80]
  mov rax, [rdx+8]
  mov rdx, [rbp-80]
  mov r12, [rdx+16]
  mov rdx, [rbp-80]
  mov rax, [rdx+24]
  mov qword ptr [rbp-112], rax
  mov rdx, [rbp-80]
  mov rax, [rdx+32]
  mov qword ptr [rbp-120], rax
  mov rdx, [rbp-80]
  mov rax, [rdx+40]
  mov rdx, [rbp-80]
  mov rbx, [rdx+48]
  mov rdx, [rbp-80]
  mov rax, [rdx+56]
  mov qword ptr [rbp-144], rax
  mov rdx, [rbp-80]
  mov rax, [rdx+64]
  mov qword ptr [rbp-152], rax
  mov rax, [rbp-72]
  mov qword ptr [rbp-160], rax
  mov rdx, rax
  mov rax, [rdx+48]
  mov qword ptr [rbp-168], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-176], rax
  mov rdi, [rbp-168]
  mov rsi, rax
  call vuna_Vuna_x46_Target_x46_Native_x46_Affine_x46_nthBinderDflt
  mov qword ptr [rbp-184], rax
  mov rax, 400
  mov qword ptr [rbp-192], rax
  mov rax, [rbp-72]
  mov qword ptr [rbp-200], rax
  mov rdx, rax
  mov rax, [rdx+40]
  mov qword ptr [rbp-208], rax
  mov rdi, [rbp-192]
  mov rsi, rax
  call rt_add
  mov qword ptr [rbp-216], rax
  mov rdi, rax
  call vuna_Vuna_x46_Ir_x46_Synthetic_x46_backendBinderId
  mov qword ptr [rbp-224], rax
  lea rax, [rip + .Llit_0]
  mov qword ptr [rbp-232], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-240], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-232]
  mov rdx, [rbp-240]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-248], rdx
  mov rax, 0
  mov qword ptr [rbp-256], rax
  call rt_alloc16
  mov qword ptr [rbp-264], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov qword ptr [rbp-272], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-280], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-272]
  mov rdx, [rbp-280]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-288], rdx
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-296], rax
  mov rax, [rbp-224]
  mov rdx, [rbp-296]
  mov qword ptr [rdx], rax
  mov rax, [rbp-248]
  mov rdx, [rbp-296]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-256]
  mov rdx, [rbp-296]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-288]
  mov rdx, [rbp-296]
  mov qword ptr [rdx+24], rax
  mov qword ptr [rbp-304], rdx
  mov rdi, [rbp-184]
  call vuna_Vuna_x46_Target_x46_Native_x46_Affine_x46_intifyBinder
  mov qword ptr [rbp-312], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-320], rax
  lea rax, [rip + .Llit_4]
  mov qword ptr [rbp-328], rax
  mov rdi, [rbp-320]
  mov rsi, rax
  call rt_str_concat
  mov qword ptr [rbp-336], rax
  mov qword ptr [rbp-344], rax
  mov rax, 2
  mov qword ptr [rbp-352], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-360], rax
  mov rdi, 2
  call vuna_Vuna_x46_Target_x46_Native_x46_Affine_x46_intArrowTy
  mov qword ptr [rbp-368], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-376], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-368]
  mov rdx, [rbp-376]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-384], rdx
  mov rax, [rbp-304]
  mov qword ptr [rbp-392], rax
  mov rax, [rbp-312]
  mov qword ptr [rbp-400], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-408], rax
  call rt_alloc32
  mov qword ptr [rbp-416], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-400]
  mov rdx, [rbp-416]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-408]
  mov rdx, [rbp-416]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-424], rdx
  call rt_alloc32
  mov qword ptr [rbp-432], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-392]
  mov rdx, [rbp-432]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-424]
  mov rdx, [rbp-432]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-440], rdx
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-448], rax
  mov rdi, [rbp-336]
  mov rsi, [rbp-304]
  mov rdx, [rbp-312]
  call vuna_Vuna_x46_Target_x46_Native_x46_Affine_x46_fastLoopBody
  mov qword ptr [rbp-456], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-464], rax
  mov rdx, rax
  mov qword ptr [rdx], 13
  mov rax, [rbp-440]
  mov rdx, [rbp-464]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-448]
  mov rdx, [rbp-464]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-456]
  mov rdx, [rbp-464]
  mov qword ptr [rdx+24], rax
  mov qword ptr [rbp-472], rdx
  mov rax, 1
  mov qword ptr [rbp-480], rax
  mov rax, 0
  mov qword ptr [rbp-488], rax
  mov rax, [rbp-152]
  mov qword ptr [rbp-496], rax
  mov rdi, 72
  call rt_alloc_fast
  mov qword ptr [rax+72], 0
  mov qword ptr [rax+80], 0
  mov qword ptr [rax+88], 0
  mov qword ptr [rax+96], 0
  mov qword ptr [rax+104], 0
  mov qword ptr [rax+112], 0
  mov qword ptr [rbp-504], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-344]
  mov rdx, [rbp-504]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-352]
  mov rdx, [rbp-504]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-360]
  mov rdx, [rbp-504]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-384]
  mov rdx, [rbp-504]
  mov qword ptr [rdx+32], rax
  mov rax, [rbp-472]
  mov rdx, [rbp-504]
  mov qword ptr [rdx+40], rax
  mov rax, [rbp-480]
  mov rdx, [rbp-504]
  mov qword ptr [rdx+48], rax
  mov rax, [rbp-488]
  mov rdx, [rbp-504]
  mov qword ptr [rdx+56], rax
  mov rax, [rbp-496]
  mov rdx, [rbp-504]
  mov qword ptr [rdx+64], rax
  mov qword ptr [rbp-512], rdx
  mov rax, [rbp-24]
  mov qword ptr [rbp-520], rax
  mov qword ptr [rbp-528], r12
  mov rax, [rbp-112]
  mov qword ptr [rbp-536], rax
  mov rax, [rbp-120]
  mov qword ptr [rbp-544], rax
  mov rdi, [rbp-48]
  call vuna_Vuna_x46_Target_x46_Native_x46_Affine_x46_intifyBinders
  mov qword ptr [rbp-552], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-560], rax
  mov rax, [rbp-336]
  mov qword ptr [rbp-568], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-576], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-568]
  mov rdx, [rbp-576]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-584], rdx
  call rt_alloc16
  mov qword ptr [rbp-592], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov qword ptr [rbp-600], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-608], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-600]
  mov rdx, [rbp-608]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-616], rdx
  mov rax, [rbp-72]
  mov qword ptr [rbp-624], rax
  mov rdx, rax
  mov rax, [rdx+64]
  mov qword ptr [rbp-632], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-640], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-632]
  mov rdx, [rbp-640]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-648], rdx
  mov rax, [rbp-184]
  mov qword ptr [rbp-656], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-664], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-656]
  mov rdx, [rbp-664]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-672], rdx
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-680], rax
  call rt_alloc32
  mov qword ptr [rbp-688], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-672]
  mov rdx, [rbp-688]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-680]
  mov rdx, [rbp-688]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-696], rdx
  call rt_alloc32
  mov qword ptr [rbp-704], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-648]
  mov rdx, [rbp-704]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-696]
  mov rdx, [rbp-704]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-712], rdx
  call rt_alloc32
  mov qword ptr [rbp-720], rax
  mov rdx, rax
  mov qword ptr [rdx], 6
  mov rax, [rbp-616]
  mov rdx, [rbp-720]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-712]
  mov rdx, [rbp-720]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-728], rdx
  mov rax, [rbp-184]
  mov qword ptr [rbp-736], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-744], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-736]
  mov rdx, [rbp-744]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-752], rdx
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-760], rax
  call rt_alloc32
  mov qword ptr [rbp-768], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-752]
  mov rdx, [rbp-768]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-760]
  mov rdx, [rbp-768]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-776], rdx
  call rt_alloc32
  mov qword ptr [rbp-784], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-728]
  mov rdx, [rbp-784]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-776]
  mov rdx, [rbp-784]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-792], rax
  mov rdi, [rbp-584]
  mov rsi, rax
  call vuna_Vuna_x46_Ir_x46_Synthetic_x46_applyAllIr
  mov qword ptr [rbp-800], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-808], rax
  mov rdx, rax
  mov qword ptr [rdx], 15
  mov rax, [rbp-800]
  mov rdx, [rbp-808]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-816], rdx
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-824], rax
  mov rdx, rax
  mov qword ptr [rdx], 13
  mov rax, [rbp-552]
  mov rdx, [rbp-824]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-560]
  mov rdx, [rbp-824]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-816]
  mov rdx, [rbp-824]
  mov qword ptr [rdx+24], rax
  mov qword ptr [rbp-832], rdx
  mov qword ptr [rbp-840], rbx
  mov rax, 0
  mov qword ptr [rbp-848], rax
  mov rax, [rbp-152]
  mov qword ptr [rbp-856], rax
  mov rdi, 72
  call rt_alloc_fast
  mov qword ptr [rax+72], 0
  mov qword ptr [rax+80], 0
  mov qword ptr [rax+88], 0
  mov qword ptr [rax+96], 0
  mov qword ptr [rax+104], 0
  mov qword ptr [rax+112], 0
  mov qword ptr [rbp-864], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-520]
  mov rdx, [rbp-864]
  mov qword ptr [rdx+8], rax
  mov rax, r12
  mov rdx, [rbp-864]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-536]
  mov rdx, [rbp-864]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-544]
  mov rdx, [rbp-864]
  mov qword ptr [rdx+32], rax
  mov rax, [rbp-832]
  mov rdx, [rbp-864]
  mov qword ptr [rdx+40], rax
  mov rax, rbx
  mov rdx, [rbp-864]
  mov qword ptr [rdx+48], rax
  mov rax, [rbp-848]
  mov rdx, [rbp-864]
  mov qword ptr [rdx+56], rax
  mov rax, [rbp-856]
  mov rdx, [rbp-864]
  mov qword ptr [rdx+64], rax
  mov qword ptr [rbp-872], rdx
  mov rax, [rbp-16]
  mov qword ptr [rbp-880], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-888], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-896], rax
  mov rax, [rbp-72]
  mov qword ptr [rbp-904], rax
  mov rax, 0
  mov qword ptr [rbp-912], rax
  mov rdi, [rbp-880]
  mov rsi, [rbp-888]
  mov rdx, [rbp-896]
  mov rcx, [rbp-904]
  mov r8, rax
  call vuna_Vuna_x46_Target_x46_Native_x46_Affine_x46_variantInner
  mov qword ptr [rbp-920], rax
  call rt_alloc16
  mov qword ptr [rbp-928], rax
  mov rdx, rax
  mov qword ptr [rdx], 52
  mov qword ptr [rbp-936], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-944], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-936]
  mov rdx, [rbp-944]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-952], rdx
  mov rax, [rbp-184]
  mov qword ptr [rbp-960], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-968], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-960]
  mov rdx, [rbp-968]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-976], rdx
  mov rax, [rip + rt_caf_Vuna_x46_Target_x46_Native_x46_Affine_x46_natSumLimit]
  mov qword ptr [rbp-984], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-992], rax
  mov rdx, rax
  mov qword ptr [rdx], 8
  mov rax, [rbp-984]
  mov rdx, [rbp-992]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-1000], rdx
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-1008], rax
  call rt_alloc32
  mov qword ptr [rbp-1016], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1000]
  mov rdx, [rbp-1016]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1008]
  mov rdx, [rbp-1016]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-1024], rdx
  call rt_alloc32
  mov qword ptr [rbp-1032], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-976]
  mov rdx, [rbp-1032]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1024]
  mov rdx, [rbp-1032]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-1040], rdx
  call rt_alloc32
  mov qword ptr [rbp-1048], rax
  mov rdx, rax
  mov qword ptr [rdx], 6
  mov rax, [rbp-952]
  mov rdx, [rbp-1048]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1040]
  mov rdx, [rbp-1048]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-1056], rdx
  mov rax, [rbp-24]
  mov qword ptr [rbp-1064], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1072], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1064]
  mov rdx, [rbp-1072]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-1080], rdx
  lea rax, [rip + vuna_static_vuna_Vuna_x46_Target_x46_Native_x46_Affine_x46_buildNat_lam539_1]
  mov qword ptr [rbp-1088], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-1096], rax
  mov rdi, [rbp-1088]
  mov rsi, rax
  call vuna_Base_x46_Data_x46_List_x46_map
  mov qword ptr [rbp-1104], rax
  mov rdi, [rbp-1080]
  mov rsi, rax
  call vuna_Vuna_x46_Ir_x46_Synthetic_x46_applyAllIr
  mov qword ptr [rbp-1112], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-1120], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1128], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1120]
  mov rdx, [rbp-1128]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-1136], rdx
  lea rax, [rip + vuna_static_vuna_Vuna_x46_Target_x46_Native_x46_Affine_x46_buildNat_lam540_1]
  mov qword ptr [rbp-1144], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-1152], rax
  mov rdi, [rbp-1144]
  mov rsi, rax
  call vuna_Base_x46_Data_x46_List_x46_map
  mov qword ptr [rbp-1160], rax
  mov rdi, [rbp-1136]
  mov rsi, rax
  call vuna_Vuna_x46_Ir_x46_Synthetic_x46_applyAllIr
  mov qword ptr [rbp-1168], rax
  mov rax, [rbp-512]
  mov qword ptr [rbp-1176], rax
  mov rax, [rbp-872]
  mov qword ptr [rbp-1184], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-1192], rax
  mov qword ptr [rbp-1200], r12
  mov rax, [rbp-112]
  mov qword ptr [rbp-1208], rax
  mov rax, [rbp-120]
  mov qword ptr [rbp-1216], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-1224], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-1232], rax
  mov rax, [rbp-920]
  mov qword ptr [rbp-1240], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-1248], rax
  mov rdx, rax
  mov qword ptr [rdx], 13
  mov rax, [rbp-1224]
  mov rdx, [rbp-1248]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1232]
  mov rdx, [rbp-1248]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-1240]
  mov rdx, [rbp-1248]
  mov qword ptr [rdx+24], rax
  mov qword ptr [rbp-1256], rdx
  mov qword ptr [rbp-1264], rbx
  mov rax, 0
  mov qword ptr [rbp-1272], rax
  mov rax, [rbp-152]
  mov qword ptr [rbp-1280], rax
  mov rdi, 72
  call rt_alloc_fast
  mov qword ptr [rax+72], 0
  mov qword ptr [rax+80], 0
  mov qword ptr [rax+88], 0
  mov qword ptr [rax+96], 0
  mov qword ptr [rax+104], 0
  mov qword ptr [rax+112], 0
  mov qword ptr [rbp-1288], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-1192]
  mov rdx, [rbp-1288]
  mov qword ptr [rdx+8], rax
  mov rax, r12
  mov rdx, [rbp-1288]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-1208]
  mov rdx, [rbp-1288]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-1216]
  mov rdx, [rbp-1288]
  mov qword ptr [rdx+32], rax
  mov rax, [rbp-1256]
  mov rdx, [rbp-1288]
  mov qword ptr [rdx+40], rax
  mov rax, rbx
  mov rdx, [rbp-1288]
  mov qword ptr [rdx+48], rax
  mov rax, [rbp-1272]
  mov rdx, [rbp-1288]
  mov qword ptr [rdx+56], rax
  mov rax, [rbp-1280]
  mov rdx, [rbp-1288]
  mov qword ptr [rdx+64], rax
  mov qword ptr [rbp-1296], rdx
  mov rax, [rbp-16]
  mov qword ptr [rbp-1304], rax
  mov qword ptr [rbp-1312], r12
  mov rax, [rbp-112]
  mov qword ptr [rbp-1320], rax
  mov rax, [rbp-120]
  mov qword ptr [rbp-1328], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-1336], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-1344], rax
  mov rax, [rbp-1056]
  mov qword ptr [rbp-1352], rax
  mov rax, [rbp-1112]
  mov qword ptr [rbp-1360], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1368], rax
  mov rdx, rax
  mov qword ptr [rdx], 15
  mov rax, [rbp-1360]
  mov rdx, [rbp-1368]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-1376], rdx
  mov rax, [rbp-1168]
  mov qword ptr [rbp-1384], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1392], rax
  mov rdx, rax
  mov qword ptr [rdx], 15
  mov rax, [rbp-1384]
  mov rdx, [rbp-1392]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-1400], rdx
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-1408], rax
  mov rdx, rax
  mov qword ptr [rdx], 16
  mov rax, [rbp-1352]
  mov rdx, [rbp-1408]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1376]
  mov rdx, [rbp-1408]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-1400]
  mov rdx, [rbp-1408]
  mov qword ptr [rdx+24], rax
  mov qword ptr [rbp-1416], rdx
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-1424], rax
  mov rdx, rax
  mov qword ptr [rdx], 13
  mov rax, [rbp-1336]
  mov rdx, [rbp-1424]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1344]
  mov rdx, [rbp-1424]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-1416]
  mov rdx, [rbp-1424]
  mov qword ptr [rdx+24], rax
  mov qword ptr [rbp-1432], rdx
  mov qword ptr [rbp-1440], rbx
  mov rax, [rbp-144]
  mov qword ptr [rbp-1448], rax
  mov rax, [rbp-152]
  mov qword ptr [rbp-1456], rax
  mov rdi, 72
  call rt_alloc_fast
  mov qword ptr [rax+72], 0
  mov qword ptr [rax+80], 0
  mov qword ptr [rax+88], 0
  mov qword ptr [rax+96], 0
  mov qword ptr [rax+104], 0
  mov qword ptr [rax+112], 0
  mov qword ptr [rbp-1464], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-1304]
  mov rdx, [rbp-1464]
  mov qword ptr [rdx+8], rax
  mov rax, r12
  mov rdx, [rbp-1464]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-1320]
  mov rdx, [rbp-1464]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-1328]
  mov rdx, [rbp-1464]
  mov qword ptr [rdx+32], rax
  mov rax, [rbp-1432]
  mov rdx, [rbp-1464]
  mov qword ptr [rdx+40], rax
  mov rax, rbx
  mov rdx, [rbp-1464]
  mov qword ptr [rdx+48], rax
  mov rax, [rbp-1448]
  mov rdx, [rbp-1464]
  mov qword ptr [rdx+56], rax
  mov rax, [rbp-1456]
  mov rdx, [rbp-1464]
  mov qword ptr [rdx+64], rax
  mov qword ptr [rbp-1472], rdx
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-1480], rax
  call rt_alloc32
  mov qword ptr [rbp-1488], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1472]
  mov rdx, [rbp-1488]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1480]
  mov rdx, [rbp-1488]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-1496], rdx
  call rt_alloc32
  mov qword ptr [rbp-1504], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1296]
  mov rdx, [rbp-1504]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1496]
  mov rdx, [rbp-1504]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-1512], rdx
  call rt_alloc32
  mov qword ptr [rbp-1520], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1184]
  mov rdx, [rbp-1520]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1512]
  mov rdx, [rbp-1520]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-1528], rdx
  call rt_alloc32
  mov qword ptr [rbp-1536], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1176]
  mov rdx, [rbp-1536]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1528]
  mov rdx, [rbp-1536]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  jmp .L538
  .L537:
  call rt_trap_impossible
  .L538:
  mov rsp, rbp
  pop rbp
  pop r12
  pop rbx
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Affine_x46_natGo
vuna_Vuna_x46_Target_x46_Native_x46_Affine_x46_natGo:
  push rbp
  mov rbp, rsp
  sub rsp, 608
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-608], 0
  mov qword ptr [rbp-448], 0
  mov qword ptr [rbp-152], 0
  mov qword ptr [rbp-144], 0
  mov qword ptr [rbp-136], 0
  mov qword ptr [rbp-120], 0
  mov qword ptr [rbp-112], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  mov qword ptr [rbp-40], rcx
  .L541:
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-48], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-56], rax
  cmp qword ptr [rbp-56], 1
  jne .L542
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
  jne .L544
  mov rdx, [rbp-80]
  mov rax, [rdx+8]
  mov qword ptr [rbp-96], rax
  mov rdx, [rbp-80]
  mov rax, [rdx+16]
  mov qword ptr [rbp-104], rax
  mov rdx, [rbp-80]
  mov rax, [rdx+24]
  mov rdx, [rbp-80]
  mov rax, [rdx+32]
  mov rdx, [rbp-80]
  mov rax, [rdx+40]
  mov qword ptr [rbp-128], rax
  mov rdx, [rbp-80]
  mov rax, [rdx+48]
  mov rdx, [rbp-80]
  mov rax, [rdx+56]
  mov rdx, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov rax, [rdx+64]
  mov rax, [rbp-128]
  mov qword ptr [rbp-160], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-168], rax
  cmp qword ptr [rbp-168], 13
  jne .L546
  mov rdx, [rbp-160]
  mov rax, [rdx+8]
  mov qword ptr [rbp-176], rax
  mov rdx, [rbp-160]
  mov rax, [rdx+16]
  mov qword ptr [rbp-184], rax
  mov rdx, [rbp-160]
  mov qword ptr [rbp-160], 0
  mov rax, [rdx+24]
  mov qword ptr [rbp-192], rax
  mov rdi, [rbp-176]
  call vuna_Vuna_x46_Target_x46_Native_x46_Affine_x46_runtimeBindersOf
  mov qword ptr [rbp-200], rax
  mov rax, [rbp-96]
  mov qword ptr [rbp-208], rax
  lea rax, [rip + .Llit_6]
  mov qword ptr [rbp-216], rax
  mov rdi, [rbp-208]
  mov rsi, rax
  call rt_str_concat
  mov qword ptr [rbp-224], rax
  mov rax, [rbp-96]
  mov qword ptr [rbp-232], rax
  lea rax, [rip + .Llit_5]
  mov qword ptr [rbp-240], rax
  mov rdi, [rbp-232]
  mov rsi, rax
  call rt_str_concat
  mov qword ptr [rbp-248], rax
  mov rdi, [rbp-16]
  mov rsi, [rbp-224]
  call vuna_Vuna_x46_Target_x46_Native_x46_Affine_x46_hasDefNamed
  test rax, rax
  je .L548
  mov rax, 1
  jmp .L549x
  .L548:
  mov rdi, [rbp-16]
  mov rsi, [rbp-248]
  call vuna_Vuna_x46_Target_x46_Native_x46_Affine_x46_hasDefNamed
  .L549:
  test rax, rax
  je .L550
  .L549x:
  mov rax, 1
  jmp .L551x
  .L550:
  mov rdi, [rbp-200]
  call vuna_Base_x46_Data_x46_List_x46_length
  mov qword ptr [rbp-256], rax
  mov rdi, rax
  call rt_nat_to_int
  mov qword ptr [rbp-264], rax
  mov rax, [rbp-104]
  mov qword ptr [rbp-272], rax
  mov rdi, [rbp-264]
  mov rsi, rax
  call rt_neq_int
  .L551:
  test rax, rax
  je .L552
  .L551x:
  mov rax, 1
  jmp .L553x
  .L552:
  mov rdi, [rbp-176]
  call vuna_Base_x46_Data_x46_List_x46_length
  mov qword ptr [rbp-280], rax
  mov rdi, rax
  call rt_nat_to_int
  mov qword ptr [rbp-288], rax
  mov rdi, [rbp-200]
  call vuna_Base_x46_Data_x46_List_x46_length
  mov qword ptr [rbp-296], rax
  mov rdi, rax
  call rt_nat_to_int
  mov qword ptr [rbp-304], rax
  mov rdi, [rbp-288]
  mov rsi, rax
  call rt_eq_int
  mov qword ptr [rbp-312], rax
  mov rdi, rax
  call vuna_Core_x46_not
  .L553:
  test rax, rax
  je .L554
  .L553x:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], rax
  mov rax, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov qword ptr [rbp-24], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-320], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-328], rax
  call rt_alloc32
  mov qword ptr [rbp-336], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-320]
  mov rdx, [rbp-336]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-328]
  mov rdx, [rbp-336]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-32], rdx
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], rax
  jmp .L541
  .L554:
  mov rdi, [rbp-96]
  mov rsi, [rbp-104]
  mov rdx, [rbp-200]
  mov rcx, [rbp-192]
  mov qword ptr [rbp-192], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Affine_x46_natSumOf
  mov qword ptr [rbp-344], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-352], rax
  cmp qword ptr [rbp-352], 0
  jne .L556
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], rax
  mov rax, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov qword ptr [rbp-24], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-360], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-368], rax
  call rt_alloc32
  mov qword ptr [rbp-376], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-360]
  mov rdx, [rbp-376]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-368]
  mov rdx, [rbp-376]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-32], rdx
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], rax
  jmp .L541
  .L556:
  cmp qword ptr [rbp-352], 1
  jne .L558
  .L556x:
  mov rdx, [rbp-344]
  mov qword ptr [rbp-344], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-384], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], rax
  mov rax, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov qword ptr [rbp-24], rax
  mov rax, [rbp-96]
  mov qword ptr [rbp-96], 0
  mov qword ptr [rbp-392], rax
  mov rax, [rbp-224]
  mov qword ptr [rbp-400], rax
  mov rax, [rbp-248]
  mov qword ptr [rbp-408], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-416], rax
  mov rax, [rbp-176]
  mov qword ptr [rbp-424], rax
  mov rax, [rbp-184]
  mov qword ptr [rbp-184], 0
  mov qword ptr [rbp-432], rax
  mov rax, [rbp-200]
  mov qword ptr [rbp-200], 0
  mov qword ptr [rbp-440], rax
  mov rax, [rbp-384]
  push rax
  mov rax, [rbp-440]
  push rax
  mov rdi, [rbp-392]
  mov rsi, [rbp-400]
  mov rdx, [rbp-408]
  mov rcx, [rbp-416]
  mov r8, [rbp-424]
  mov r9, [rbp-432]
  call vuna_Vuna_x46_Target_x46_Native_x46_Affine_x46_buildNat
  add rsp, 16
  mov qword ptr [rbp-456], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-464], rax
  mov rdi, [rbp-456]
  mov rsi, rax
  call vuna_Base_x46_Data_x46_List_x46_append
  mov qword ptr [rbp-32], rax
  mov rax, [rbp-248]
  mov qword ptr [rbp-248], 0
  mov qword ptr [rbp-472], rax
  mov rax, [rbp-224]
  mov qword ptr [rbp-480], rax
  lea rax, [rip + .Llit_4]
  mov qword ptr [rbp-488], rax
  mov rdi, [rbp-480]
  mov rsi, rax
  call rt_str_concat
  mov qword ptr [rbp-496], rax
  mov rax, [rbp-224]
  mov qword ptr [rbp-504], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-512], rax
  call rt_alloc32
  mov qword ptr [rbp-520], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-504]
  mov rdx, [rbp-520]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-512]
  mov rdx, [rbp-520]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-528], rdx
  call rt_alloc32
  mov qword ptr [rbp-536], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-496]
  mov rdx, [rbp-536]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-528]
  mov rdx, [rbp-536]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-544], rdx
  call rt_alloc32
  mov qword ptr [rbp-552], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-472]
  mov rdx, [rbp-552]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-544]
  mov rdx, [rbp-552]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-40], rdx
  jmp .L541
  .L558:
  call rt_trap_impossible
  .L559:
  .L557:
  .L555:
  jmp .L547
  .L546:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], rax
  mov rax, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov qword ptr [rbp-24], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-560], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-568], rax
  call rt_alloc32
  mov qword ptr [rbp-576], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-560]
  mov rdx, [rbp-576]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-568]
  mov rdx, [rbp-576]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-32], rdx
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], rax
  jmp .L541
  .L547:
  jmp .L545
  .L544:
  call rt_trap_impossible
  .L545:
  jmp .L543
  .L542:
  cmp qword ptr [rbp-56], 0
  jne .L560
  .L542x:
  mov rdi, [rbp-32]
  mov qword ptr [rbp-32], 0
  call vuna_Base_x46_Data_x46_List_x46_reverse
  mov qword ptr [rbp-584], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-592], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-600], rax
  mov rax, [rbp-584]
  mov qword ptr [rbp-584], 0
  mov rdx, [rbp-600]
  mov qword ptr [rdx], rax
  mov rax, [rbp-592]
  mov qword ptr [rbp-592], 0
  mov rdx, [rbp-600]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-600], 0
  jmp .L561
  .L560:
  call rt_trap_impossible
  .L561:
  .L543:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Affine_x46_foldNatSums
vuna_Vuna_x46_Target_x46_Native_x46_Affine_x46_foldNatSums:
  push rbp
  mov rbp, rsp
  sub rsp, 48
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .p2align 4
  .L562:
  mov rax, [rbp-16]
  mov qword ptr [rbp-24], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-32], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-40], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-48], rax
  mov rdi, [rbp-24]
  mov rsi, [rbp-32]
  mov rdx, [rbp-40]
  mov rcx, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Target_x46_Native_x46_Affine_x46_natGo
.section .note.GNU-stack,"",@progbits
