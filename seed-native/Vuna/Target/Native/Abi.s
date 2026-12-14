.intel_syntax noprefix
.section .rodata
.p2align 3
.Lnat_max:
.quad 0x7fffffffffffffff
.Llit_0:
  .quad 7
  .ascii "runtime"
.Llit_1:
  .quad 13
  .ascii "rt_heap_cards"
.Llit_2:
  .quad 11
  .ascii "rt_heap_seg"
.Llit_3:
  .quad 7
  .ascii "rt_heap"
.Llit_4:
  .quad 11
  .ascii "rt_heap_end"
.Llit_5:
  .quad 11
  .ascii "rt_heap_ptr"
.Llit_6:
  .quad 12
  .ascii "rt_arena_end"
.Llit_7:
  .quad 7
  .ascii "rt_segs"
.Llit_8:
  .quad 10
  .ascii "rt_cur_seg"
.Llit_9:
  .quad 11
  .ascii "rt_free_tbl"
.Llit_10:
  .quad 12
  .ascii "rt_huge_free"
.Llit_11:
  .quad 12
  .ascii "rt_mem_limit"
.Llit_12:
  .quad 12
  .ascii "rt_stack_top"
.Llit_13:
  .quad 18
  .ascii "rt_alloc_fast_mode"
.Llit_14:
  .quad 18
  .ascii "rt_alloc_sites_ptr"
.Llit_15:
  .quad 14
  .ascii "rt_alloc_owner"
.Llit_16:
  .quad 15
  .ascii "rt_alloc_counts"
.Llit_17:
  .quad 17
  .ascii "rt_gc_force_major"
.Llit_18:
  .quad 15
  .ascii "rt_thread_count"
.Llit_19:
  .quad 13
  .ascii "rt_alloc_gate"
.Llit_20:
  .quad 11
  .ascii "rt_main_tcb"
.Llit_21:
  .quad 13
  .ascii "rt_thread_tab"
.Llit_22:
  .quad 15
  .ascii "rt_live_threads"
.Llit_23:
  .quad 17
  .ascii "rt_parked_threads"
.Llit_24:
  .quad 12
  .ascii "rt_thread_hi"
.Llit_25:
  .quad 15
  .ascii "rt_thread_event"
.Llit_26:
  .quad 15
  .ascii "rt_gc_requested"
.Llit_27:
  .quad 11
  .ascii "rt_gc_epoch"
.Llit_28:
  .quad 12
  .ascii "rt_caf_begin"
.Llit_29:
  .quad 10
  .ascii "rt_caf_end"
.Llit_30:
  .quad 3
  .ascii "sub"
.Llit_31:
  .quad 32
  .ascii "Vuna.Target.Native.Abi.mapRetTo\000"
.Llit_32:
  .quad 2
  .ascii "_x"
.Llit_33:
  .quad 1
  .ascii "_"
.Llit_34:
  .quad 7
  .ascii "rt_caf_"
.Llit_35:
  .quad 5
  .ascii "vuna_"
.Llit_36:
  .quad 3
  .ascii "rt_"
.Llit_37:
  .quad 4
  .ascii "_end"
.Llit_38:
  .quad 8
  .ascii "vuna_gv_"
.Llit_39:
  .quad 6
  .ascii "rt_gv_"
.Llit_40:
  .quad 5
  .ascii "alloc"
.Llit_41:
  .quad 6
  .ascii "_start"
.Llit_42:
  .quad 2
  .ascii ".L"
.Llit_43:
  .quad 8
  .ascii "rt_data_"
.Llit_44:
  .quad 6
  .ascii ".Llit_"
.Llit_45:
  .quad 6
  .ascii ".Lflt_"
.section .text
.globl vuna_Vuna_x46_Target_x46_Native_x46_Abi_x46_nativeRuntimeModule
vuna_Vuna_x46_Target_x46_Native_x46_Abi_x46_nativeRuntimeModule:
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  lea rax, [rip + .Llit_0]
  mov qword ptr [rbp-16], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-24], rax
  call rt_alloc32
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-16]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-24]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Abi_x46_nativeArgRegs
vuna_Vuna_x46_Target_x46_Native_x46_Abi_x46_nativeArgRegs:
  push rbp
  mov rbp, rsp
  sub rsp, 208
  mov qword ptr [rbp-8], 0
  call rt_alloc16
  mov qword ptr [rbp-16], rax
  mov rdx, rax
  mov qword ptr [rdx], 4
  mov qword ptr [rbp-24], rdx
  call rt_alloc16
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov qword ptr [rdx], 3
  mov qword ptr [rbp-40], rdx
  call rt_alloc16
  mov qword ptr [rbp-48], rax
  mov rdx, rax
  mov qword ptr [rdx], 2
  mov qword ptr [rbp-56], rdx
  call rt_alloc16
  mov qword ptr [rbp-64], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov qword ptr [rbp-72], rdx
  call rt_alloc16
  mov qword ptr [rbp-80], rax
  mov rdx, rax
  mov qword ptr [rdx], 7
  mov qword ptr [rbp-88], rdx
  call rt_alloc16
  mov qword ptr [rbp-96], rax
  mov rdx, rax
  mov qword ptr [rdx], 8
  mov qword ptr [rbp-104], rdx
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-112], rax
  call rt_alloc32
  mov qword ptr [rbp-120], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-104]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-112]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-128], rdx
  call rt_alloc32
  mov qword ptr [rbp-136], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-88]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-128]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-144], rdx
  call rt_alloc32
  mov qword ptr [rbp-152], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-72]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-144]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-160], rdx
  call rt_alloc32
  mov qword ptr [rbp-168], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-56]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-160]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-176], rdx
  call rt_alloc32
  mov qword ptr [rbp-184], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-40]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-176]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-192], rdx
  call rt_alloc32
  mov qword ptr [rbp-200], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-24]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-192]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Abi_x46_nativeMaxArgs
vuna_Vuna_x46_Target_x46_Native_x46_Abi_x46_nativeMaxArgs:
  mov rax, 6
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Abi_x46_nativeStackArgOff
vuna_Vuna_x46_Target_x46_Native_x46_Abi_x46_nativeStackArgOff:
  push rbp
  mov rbp, rsp
  sub rsp, 16
  mov qword ptr [rbp-8], 0
  .p2align 4
  .L0:
  mov rax, 16
  mov r11, 8
  mov r10, rdi
  mov r8, [rip + rt_caf_Vuna_x46_Target_x46_Native_x46_Abi_x46_nativeMaxArgs]
  sub r10, r8
  imul r11, r10
  add rax, r11
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Abi_x46_nativeDescriptorOff
vuna_Vuna_x46_Target_x46_Native_x46_Abi_x46_nativeDescriptorOff:
  mov rax, -8
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Abi_x46_nativeSlotOff
vuna_Vuna_x46_Target_x46_Native_x46_Abi_x46_nativeSlotOff:
  push rbp
  mov rbp, rsp
  sub rsp, 16
  mov qword ptr [rbp-8], 0
  .p2align 4
  .L1:
  mov rax, 0
  mov r11, 8
  mov r10, rdi
  mov r8, 2
  add r10, r8
  imul r11, r10
  sub rax, r11
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Abi_x46_nativeFrameBytes
vuna_Vuna_x46_Target_x46_Native_x46_Abi_x46_nativeFrameBytes:
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  .L2:
  mov rax, 8
  mov r11, rdi
  add r11, 1
  imul rax, r11
  mov qword ptr [rbp-24], rax
  test rax, rax
  jne .L3
  mov rax, 0
  jmp .L4
  .L3:
  mov rax, [rbp-24]
  add rax, 15
  test rax, rax
  lea r11, [rax+15]
  cmovns r11, rax
  sar r11, 4
  mov rax, 16
  imul r11, rax
  mov rax, r11
  .L4:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Abi_x46_nativeStackArgCount
vuna_Vuna_x46_Target_x46_Native_x46_Abi_x46_nativeStackArgCount:
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  .p2align 4
  .L5:
  mov rax, rdi
  sub rax, rsi
  mov qword ptr [rbp-32], rax
  test rax, rax
  jg .L6
  mov rax, 0
  jmp .L7
  .L6:
  mov rax, [rbp-32]
  .L7:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Abi_x46_nativeStackPadBytes
vuna_Vuna_x46_Target_x46_Native_x46_Abi_x46_nativeStackPadBytes:
  push rbp
  mov rbp, rsp
  sub rsp, 16
  mov qword ptr [rbp-8], 0
  .p2align 4
  .L8:
  mov rax, rdi
  mov r11, rdi
  test r11, r11
  lea r10, [r11+1]
  cmovns r10, r11
  sar r10, 1
  lea r10, [r10+r10*1]
  sub rax, r10
  cmp rax, 1
  jne .L9
  mov rax, 8
  jmp .L10
  .L9:
  mov rax, 0
  .L10:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Abi_x46_nativeTailRoomBytes
vuna_Vuna_x46_Target_x46_Native_x46_Abi_x46_nativeTailRoomBytes:
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .p2align 4
  .L11:
  mov rax, 8
  mov r11, [rbp-16]
  imul rax, r11
  mov qword ptr [rbp-24], rax
  mov rdi, r11
  call vuna_Vuna_x46_Target_x46_Native_x46_Abi_x46_nativeStackPadBytes
  mov qword ptr [rbp-32], rax
  mov rdi, [rbp-24]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp rt_add
.globl vuna_Vuna_x46_Target_x46_Native_x46_Abi_x46_nativeMaxInt
vuna_Vuna_x46_Target_x46_Native_x46_Abi_x46_nativeMaxInt:
  mov rax, [rip + rt_caf_Base_x46_Data_x46_Int_x46_maxInt]
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Abi_x46_nativeMinInt
vuna_Vuna_x46_Target_x46_Native_x46_Abi_x46_nativeMinInt:
  mov rax, [rip + rt_caf_Base_x46_Data_x46_Int_x46_minInt]
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Abi_x46_sameReg
vuna_Vuna_x46_Target_x46_Native_x46_Abi_x46_sameReg:
  push rbp
  mov rbp, rsp
  sub rsp, 48
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .p2align 4
  .L12:
  mov rdi, [rbp-16]
  call vuna_Vuna_x46_Target_x46_Native_x46_Model_x46_regText
  mov qword ptr [rbp-32], rax
  mov rdi, [rbp-24]
  call vuna_Vuna_x46_Target_x46_Native_x46_Model_x46_regText
  mov qword ptr [rbp-40], rax
  mov rdi, [rbp-32]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp rt_str_eq
.globl vuna_Vuna_x46_Target_x46_Native_x46_Abi_x46_nativeStrHeaderBytes
vuna_Vuna_x46_Target_x46_Native_x46_Abi_x46_nativeStrHeaderBytes:
  mov rax, 8
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Abi_x46_nativeBlockHeaderBytes
vuna_Vuna_x46_Target_x46_Native_x46_Abi_x46_nativeBlockHeaderBytes:
  mov rax, 8
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Abi_x46_nativeMarkFlag
vuna_Vuna_x46_Target_x46_Native_x46_Abi_x46_nativeMarkFlag:
  mov rax, 1
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Abi_x46_nativeFreeFlag
vuna_Vuna_x46_Target_x46_Native_x46_Abi_x46_nativeFreeFlag:
  mov rax, 2
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Abi_x46_nativeLeafFlag
vuna_Vuna_x46_Target_x46_Native_x46_Abi_x46_nativeLeafFlag:
  mov rax, 4
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Abi_x46_nativeOldFlag
vuna_Vuna_x46_Target_x46_Native_x46_Abi_x46_nativeOldFlag:
  mov rax, 8
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Abi_x46_nativeMinBlockBytes
vuna_Vuna_x46_Target_x46_Native_x46_Abi_x46_nativeMinBlockBytes:
  mov rax, 16
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Abi_x46_nativeMaxClassBytes
vuna_Vuna_x46_Target_x46_Native_x46_Abi_x46_nativeMaxClassBytes:
  mov rax, 67108864
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Abi_x46_nativeClassCount
vuna_Vuna_x46_Target_x46_Native_x46_Abi_x46_nativeClassCount:
  mov rax, 23
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Abi_x46_nativeFreeTableBytes
vuna_Vuna_x46_Target_x46_Native_x46_Abi_x46_nativeFreeTableBytes:
  mov rax, 256
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Abi_x46_nativeSegHeaderBytes
vuna_Vuna_x46_Target_x46_Native_x46_Abi_x46_nativeSegHeaderBytes:
  mov rax, 48
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Abi_x46_nativeHeapBytes
vuna_Vuna_x46_Target_x46_Native_x46_Abi_x46_nativeHeapBytes:
  mov rax, 1048576
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Abi_x46_nativeCardShift
vuna_Vuna_x46_Target_x46_Native_x46_Abi_x46_nativeCardShift:
  mov rax, 9
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Abi_x46_nativeCardBytes
vuna_Vuna_x46_Target_x46_Native_x46_Abi_x46_nativeCardBytes:
  mov rax, 512
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Abi_x46_nativeHeapCardsLabel
vuna_Vuna_x46_Target_x46_Native_x46_Abi_x46_nativeHeapCardsLabel:
  lea rax, [rip + .Llit_1]
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Abi_x46_nativeHeapCardTableBytes
vuna_Vuna_x46_Target_x46_Native_x46_Abi_x46_nativeHeapCardTableBytes:
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  mov rax, [rip + rt_caf_Vuna_x46_Target_x46_Native_x46_Abi_x46_nativeHeapBytes]
  mov r11, [rip + rt_caf_Vuna_x46_Target_x46_Native_x46_Abi_x46_nativeCardBytes]
  add rax, r11
  sub rax, 1
  mov qword ptr [rbp-16], rax
  mov rax, [rip + rt_caf_Vuna_x46_Target_x46_Native_x46_Abi_x46_nativeCardBytes]
  mov qword ptr [rbp-24], rax
  mov rdi, [rbp-16]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp rt_div
.globl vuna_Vuna_x46_Target_x46_Native_x46_Abi_x46_nativeHeapSegLabel
vuna_Vuna_x46_Target_x46_Native_x46_Abi_x46_nativeHeapSegLabel:
  lea rax, [rip + .Llit_2]
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Abi_x46_nativeHeapLabel
vuna_Vuna_x46_Target_x46_Native_x46_Abi_x46_nativeHeapLabel:
  lea rax, [rip + .Llit_3]
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Abi_x46_nativeHeapEndLabel
vuna_Vuna_x46_Target_x46_Native_x46_Abi_x46_nativeHeapEndLabel:
  lea rax, [rip + .Llit_4]
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Abi_x46_nativeHeapPtrLabel
vuna_Vuna_x46_Target_x46_Native_x46_Abi_x46_nativeHeapPtrLabel:
  lea rax, [rip + .Llit_5]
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Abi_x46_nativeArenaEndLabel
vuna_Vuna_x46_Target_x46_Native_x46_Abi_x46_nativeArenaEndLabel:
  lea rax, [rip + .Llit_6]
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Abi_x46_nativeSegsLabel
vuna_Vuna_x46_Target_x46_Native_x46_Abi_x46_nativeSegsLabel:
  lea rax, [rip + .Llit_7]
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Abi_x46_nativeCurSegLabel
vuna_Vuna_x46_Target_x46_Native_x46_Abi_x46_nativeCurSegLabel:
  lea rax, [rip + .Llit_8]
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Abi_x46_nativeFreeTableLabel
vuna_Vuna_x46_Target_x46_Native_x46_Abi_x46_nativeFreeTableLabel:
  lea rax, [rip + .Llit_9]
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Abi_x46_nativeHugeFreeLabel
vuna_Vuna_x46_Target_x46_Native_x46_Abi_x46_nativeHugeFreeLabel:
  lea rax, [rip + .Llit_10]
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Abi_x46_nativeGcMinDefaultBytes
vuna_Vuna_x46_Target_x46_Native_x46_Abi_x46_nativeGcMinDefaultBytes:
  mov rax, 4194304
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Abi_x46_nativeMemLimitLabel
vuna_Vuna_x46_Target_x46_Native_x46_Abi_x46_nativeMemLimitLabel:
  lea rax, [rip + .Llit_11]
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Abi_x46_nativeMemSlackBytes
vuna_Vuna_x46_Target_x46_Native_x46_Abi_x46_nativeMemSlackBytes:
  mov rax, 268435456
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Abi_x46_nativeStackTopLabel
vuna_Vuna_x46_Target_x46_Native_x46_Abi_x46_nativeStackTopLabel:
  lea rax, [rip + .Llit_12]
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Abi_x46_allocFastLabel
vuna_Vuna_x46_Target_x46_Native_x46_Abi_x46_allocFastLabel:
  lea rax, [rip + .Llit_13]
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Abi_x46_allocSitePtrLabel
vuna_Vuna_x46_Target_x46_Native_x46_Abi_x46_allocSitePtrLabel:
  lea rax, [rip + .Llit_14]
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Abi_x46_allocOwnerLabel
vuna_Vuna_x46_Target_x46_Native_x46_Abi_x46_allocOwnerLabel:
  lea rax, [rip + .Llit_15]
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Abi_x46_allocCountsLabel
vuna_Vuna_x46_Target_x46_Native_x46_Abi_x46_allocCountsLabel:
  lea rax, [rip + .Llit_16]
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Abi_x46_nativeGcForceMajorLabel
vuna_Vuna_x46_Target_x46_Native_x46_Abi_x46_nativeGcForceMajorLabel:
  lea rax, [rip + .Llit_17]
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Abi_x46_nativeThreadCountLabel
vuna_Vuna_x46_Target_x46_Native_x46_Abi_x46_nativeThreadCountLabel:
  lea rax, [rip + .Llit_18]
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Abi_x46_nativeTcbSelfOff
vuna_Vuna_x46_Target_x46_Native_x46_Abi_x46_nativeTcbSelfOff:
  mov rax, 0
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Abi_x46_nativeTcbStackTopOff
vuna_Vuna_x46_Target_x46_Native_x46_Abi_x46_nativeTcbStackTopOff:
  mov rax, 8
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Abi_x46_nativeTcbSavedRspOff
vuna_Vuna_x46_Target_x46_Native_x46_Abi_x46_nativeTcbSavedRspOff:
  mov rax, 16
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Abi_x46_nativeTcbStateOff
vuna_Vuna_x46_Target_x46_Native_x46_Abi_x46_nativeTcbStateOff:
  mov rax, 24
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Abi_x46_nativeTcbHostStatusOff
vuna_Vuna_x46_Target_x46_Native_x46_Abi_x46_nativeTcbHostStatusOff:
  mov rax, 32
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Abi_x46_nativeTcbScratchOff
vuna_Vuna_x46_Target_x46_Native_x46_Abi_x46_nativeTcbScratchOff:
  mov rax, 40
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Abi_x46_nativeTcbCleanupOff
vuna_Vuna_x46_Target_x46_Native_x46_Abi_x46_nativeTcbCleanupOff:
  mov rax, 48
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Abi_x46_nativeTcbIdOff
vuna_Vuna_x46_Target_x46_Native_x46_Abi_x46_nativeTcbIdOff:
  mov rax, 56
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Abi_x46_nativeTcbMagicOff
vuna_Vuna_x46_Target_x46_Native_x46_Abi_x46_nativeTcbMagicOff:
  mov rax, 64
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Abi_x46_nativeTcbMagic
vuna_Vuna_x46_Target_x46_Native_x46_Abi_x46_nativeTcbMagic:
  mov rax, 1413697057
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Abi_x46_nativeTcbRetiredOff
vuna_Vuna_x46_Target_x46_Native_x46_Abi_x46_nativeTcbRetiredOff:
  mov rax, 72
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Abi_x46_nativeTcbCacheClasses
vuna_Vuna_x46_Target_x46_Native_x46_Abi_x46_nativeTcbCacheClasses:
  mov rax, 9
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Abi_x46_nativeTcbCacheOff
vuna_Vuna_x46_Target_x46_Native_x46_Abi_x46_nativeTcbCacheOff:
  mov rax, 80
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Abi_x46_nativeTcbCacheSlotOff
vuna_Vuna_x46_Target_x46_Native_x46_Abi_x46_nativeTcbCacheSlotOff:
  push rbp
  mov rbp, rsp
  sub rsp, 16
  mov qword ptr [rbp-8], 0
  .p2align 4
  .L13:
  mov rax, [rip + rt_caf_Vuna_x46_Target_x46_Native_x46_Abi_x46_nativeTcbCacheOff]
  mov r11, 8
  imul r11, rdi
  add rax, r11
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Abi_x46_nativeAllocGateLabel
vuna_Vuna_x46_Target_x46_Native_x46_Abi_x46_nativeAllocGateLabel:
  lea rax, [rip + .Llit_19]
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Abi_x46_classBytesOf
vuna_Vuna_x46_Target_x46_Native_x46_Abi_x46_classBytesOf:
  push rbp
  mov rbp, rsp
  sub rsp, 48
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-16], rdi
  .L14:
  mov rax, [rbp-16]
  test rax, rax
  jg .L15
  mov rax, [rip + rt_caf_Vuna_x46_Target_x46_Native_x46_Abi_x46_nativeMinBlockBytes]
  jmp .L16
  .L15:
  mov rax, 2
  mov qword ptr [rbp-24], rax
  mov rax, [rbp-16]
  sub rax, 1
  mov qword ptr [rbp-32], rax
  mov rdi, rax
  call vuna_Vuna_x46_Target_x46_Native_x46_Abi_x46_classBytesOf
  mov qword ptr [rbp-40], rax
  mov rdi, [rbp-24]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp rt_mul
  .L16:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Abi_x46_nativeTcbCacheMaxBlockBytes
vuna_Vuna_x46_Target_x46_Native_x46_Abi_x46_nativeTcbCacheMaxBlockBytes:
  push rbp
  mov rbp, rsp
  sub rsp, 16
  mov qword ptr [rbp-8], 0
  mov rax, [rip + rt_caf_Vuna_x46_Target_x46_Native_x46_Abi_x46_nativeTcbCacheClasses]
  sub rax, 1
  mov qword ptr [rbp-16], rax
  mov rdi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Target_x46_Native_x46_Abi_x46_classBytesOf
.globl vuna_Vuna_x46_Target_x46_Native_x46_Abi_x46_nativeTcbSinceOff
vuna_Vuna_x46_Target_x46_Native_x46_Abi_x46_nativeTcbSinceOff:
  mov rax, [rip + rt_caf_Vuna_x46_Target_x46_Native_x46_Abi_x46_nativeTcbCacheOff]
  mov r11, 8
  mov r10, [rip + rt_caf_Vuna_x46_Target_x46_Native_x46_Abi_x46_nativeTcbCacheClasses]
  imul r11, r10
  add rax, r11
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Abi_x46_nativeTcbBytes
vuna_Vuna_x46_Target_x46_Native_x46_Abi_x46_nativeTcbBytes:
  mov rax, 256
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Abi_x46_scratchPathOff
vuna_Vuna_x46_Target_x46_Native_x46_Abi_x46_scratchPathOff:
  mov rax, 0
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Abi_x46_scratchPath2Off
vuna_Vuna_x46_Target_x46_Native_x46_Abi_x46_scratchPath2Off:
  mov rax, [rip + rt_caf_Vuna_x46_Target_x46_Native_x46_Abi_x46_scratchPathOff]
  mov r11, [rip + rt_caf_Vuna_x46_Target_x46_Native_x46_Pal_x46_pathMaxBytes]
  add rax, r11
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Abi_x46_scratchStatOff
vuna_Vuna_x46_Target_x46_Native_x46_Abi_x46_scratchStatOff:
  mov rax, [rip + rt_caf_Vuna_x46_Target_x46_Native_x46_Abi_x46_scratchPath2Off]
  mov r11, [rip + rt_caf_Vuna_x46_Target_x46_Native_x46_Pal_x46_pathMaxBytes]
  add rax, r11
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Abi_x46_scratchDirBufOff
vuna_Vuna_x46_Target_x46_Native_x46_Abi_x46_scratchDirBufOff:
  mov rax, [rip + rt_caf_Vuna_x46_Target_x46_Native_x46_Abi_x46_scratchStatOff]
  mov r11, [rip + rt_caf_Vuna_x46_Target_x46_Native_x46_Pal_x46_statBufBytes]
  add rax, r11
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Abi_x46_dirNamesPointersCap
vuna_Vuna_x46_Target_x46_Native_x46_Abi_x46_dirNamesPointersCap:
  mov rax, 32768
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Abi_x46_dirNamesPointersBytes
vuna_Vuna_x46_Target_x46_Native_x46_Abi_x46_dirNamesPointersBytes:
  mov rax, 262144
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Abi_x46_dirNamesArenaBytes
vuna_Vuna_x46_Target_x46_Native_x46_Abi_x46_dirNamesArenaBytes:
  mov rax, 2097152
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Abi_x46_dirNamesRegionBytes
vuna_Vuna_x46_Target_x46_Native_x46_Abi_x46_dirNamesRegionBytes:
  mov rax, 2359296
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Abi_x46_scratchDirNamesOff
vuna_Vuna_x46_Target_x46_Native_x46_Abi_x46_scratchDirNamesOff:
  mov rax, [rip + rt_caf_Vuna_x46_Target_x46_Native_x46_Abi_x46_scratchDirBufOff]
  add rax, 32768
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Abi_x46_scratchCmdOff
vuna_Vuna_x46_Target_x46_Native_x46_Abi_x46_scratchCmdOff:
  mov rax, [rip + rt_caf_Vuna_x46_Target_x46_Native_x46_Abi_x46_scratchDirNamesOff]
  mov r11, [rip + rt_caf_Vuna_x46_Target_x46_Native_x46_Abi_x46_dirNamesRegionBytes]
  add rax, r11
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Abi_x46_scratchPipeOff
vuna_Vuna_x46_Target_x46_Native_x46_Abi_x46_scratchPipeOff:
  mov rax, [rip + rt_caf_Vuna_x46_Target_x46_Native_x46_Abi_x46_scratchCmdOff]
  add rax, 65536
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Abi_x46_scratchPipe2Off
vuna_Vuna_x46_Target_x46_Native_x46_Abi_x46_scratchPipe2Off:
  mov rax, [rip + rt_caf_Vuna_x46_Target_x46_Native_x46_Abi_x46_scratchPipeOff]
  add rax, 8
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Abi_x46_scratchSpawnArgvOff
vuna_Vuna_x46_Target_x46_Native_x46_Abi_x46_scratchSpawnArgvOff:
  mov rax, [rip + rt_caf_Vuna_x46_Target_x46_Native_x46_Abi_x46_scratchPipeOff]
  mov r11, [rip + rt_caf_Vuna_x46_Target_x46_Native_x46_Pal_x46_pathMaxBytes]
  add rax, r11
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Abi_x46_scratchSpawnBufOff
vuna_Vuna_x46_Target_x46_Native_x46_Abi_x46_scratchSpawnBufOff:
  mov rax, [rip + rt_caf_Vuna_x46_Target_x46_Native_x46_Abi_x46_scratchSpawnArgvOff]
  add rax, 2048
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Abi_x46_scratchShArgvOff
vuna_Vuna_x46_Target_x46_Native_x46_Abi_x46_scratchShArgvOff:
  mov rax, [rip + rt_caf_Vuna_x46_Target_x46_Native_x46_Abi_x46_scratchSpawnBufOff]
  add rax, 65536
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Abi_x46_scratchReadOff
vuna_Vuna_x46_Target_x46_Native_x46_Abi_x46_scratchReadOff:
  mov rax, [rip + rt_caf_Vuna_x46_Target_x46_Native_x46_Abi_x46_scratchShArgvOff]
  add rax, 32
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Abi_x46_scratchTsOff
vuna_Vuna_x46_Target_x46_Native_x46_Abi_x46_scratchTsOff:
  mov rax, [rip + rt_caf_Vuna_x46_Target_x46_Native_x46_Abi_x46_scratchReadOff]
  add rax, 8388608
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Abi_x46_scratchTermiosOff
vuna_Vuna_x46_Target_x46_Native_x46_Abi_x46_scratchTermiosOff:
  mov rax, [rip + rt_caf_Vuna_x46_Target_x46_Native_x46_Abi_x46_scratchTsOff]
  mov r11, [rip + rt_caf_Vuna_x46_Target_x46_Native_x46_Pal_x46_timespecBytes]
  add rax, r11
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Abi_x46_scratchWinsizeOff
vuna_Vuna_x46_Target_x46_Native_x46_Abi_x46_scratchWinsizeOff:
  mov rax, [rip + rt_caf_Vuna_x46_Target_x46_Native_x46_Abi_x46_scratchTermiosOff]
  mov r11, [rip + rt_caf_Vuna_x46_Target_x46_Native_x46_Pal_x46_termiosBytes]
  add rax, r11
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Abi_x46_scratchPollOff
vuna_Vuna_x46_Target_x46_Native_x46_Abi_x46_scratchPollOff:
  mov rax, [rip + rt_caf_Vuna_x46_Target_x46_Native_x46_Abi_x46_scratchWinsizeOff]
  mov r11, [rip + rt_caf_Vuna_x46_Target_x46_Native_x46_Pal_x46_winsizeBytes]
  add rax, r11
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Abi_x46_scratchPtyOff
vuna_Vuna_x46_Target_x46_Native_x46_Abi_x46_scratchPtyOff:
  mov rax, [rip + rt_caf_Vuna_x46_Target_x46_Native_x46_Abi_x46_scratchPollOff]
  mov r11, [rip + rt_caf_Vuna_x46_Target_x46_Native_x46_Pal_x46_pollfdBytes]
  add rax, r11
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Abi_x46_scratchAffinityOff
vuna_Vuna_x46_Target_x46_Native_x46_Abi_x46_scratchAffinityOff:
  mov rax, [rip + rt_caf_Vuna_x46_Target_x46_Native_x46_Abi_x46_scratchPtyOff]
  add rax, 8
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Abi_x46_scratchEnvChildOff
vuna_Vuna_x46_Target_x46_Native_x46_Abi_x46_scratchEnvChildOff:
  mov rax, [rip + rt_caf_Vuna_x46_Target_x46_Native_x46_Abi_x46_scratchAffinityOff]
  mov r11, [rip + rt_caf_Vuna_x46_Target_x46_Native_x46_Pal_x46_cpuSetBytes]
  add rax, r11
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Abi_x46_scratchBytes
vuna_Vuna_x46_Target_x46_Native_x46_Abi_x46_scratchBytes:
  mov rax, [rip + rt_caf_Vuna_x46_Target_x46_Native_x46_Abi_x46_scratchEnvChildOff]
  add rax, 8192
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Abi_x46_nativeMainTcbLabel
vuna_Vuna_x46_Target_x46_Native_x46_Abi_x46_nativeMainTcbLabel:
  lea rax, [rip + .Llit_20]
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Abi_x46_threadSlots
vuna_Vuna_x46_Target_x46_Native_x46_Abi_x46_threadSlots:
  mov rax, 4096
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Abi_x46_nativeThreadTabLabel
vuna_Vuna_x46_Target_x46_Native_x46_Abi_x46_nativeThreadTabLabel:
  lea rax, [rip + .Llit_21]
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Abi_x46_nativeLiveThreadsLabel
vuna_Vuna_x46_Target_x46_Native_x46_Abi_x46_nativeLiveThreadsLabel:
  lea rax, [rip + .Llit_22]
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Abi_x46_nativeParkedLabel
vuna_Vuna_x46_Target_x46_Native_x46_Abi_x46_nativeParkedLabel:
  lea rax, [rip + .Llit_23]
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Abi_x46_nativeThreadHiLabel
vuna_Vuna_x46_Target_x46_Native_x46_Abi_x46_nativeThreadHiLabel:
  lea rax, [rip + .Llit_24]
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Abi_x46_nativeThreadEventLabel
vuna_Vuna_x46_Target_x46_Native_x46_Abi_x46_nativeThreadEventLabel:
  lea rax, [rip + .Llit_25]
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Abi_x46_nativeGcRequestedLabel
vuna_Vuna_x46_Target_x46_Native_x46_Abi_x46_nativeGcRequestedLabel:
  lea rax, [rip + .Llit_26]
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Abi_x46_nativeGcEpochLabel
vuna_Vuna_x46_Target_x46_Native_x46_Abi_x46_nativeGcEpochLabel:
  lea rax, [rip + .Llit_27]
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Abi_x46_nativeCafBeginLabel
vuna_Vuna_x46_Target_x46_Native_x46_Abi_x46_nativeCafBeginLabel:
  lea rax, [rip + .Llit_28]
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Abi_x46_nativeCafEndLabel
vuna_Vuna_x46_Target_x46_Native_x46_Abi_x46_nativeCafEndLabel:
  lea rax, [rip + .Llit_29]
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Abi_x46_nativePrologueOf_lam22
vuna_Vuna_x46_Target_x46_Native_x46_Abi_x46_nativePrologueOf_lam22:
  push rbp
  mov rbp, rsp
  sub rsp, 96
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-96], 0
  mov qword ptr [rbp-16], rsi
  call rt_alloc16
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov qword ptr [rdx], 5
  mov rax, rdx
  mov qword ptr [rbp-32], rax
  mov rax, 0
  mov r11, [rbp-16]
  sub rax, r11
  mov qword ptr [rbp-40], rax
  call rt_alloc32
  mov qword ptr [rbp-48], rax
  mov rdx, rax
  mov qword ptr [rdx], 2
  mov rax, [rbp-32]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-40]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-56], rax
  mov rax, 0
  mov qword ptr [rbp-64], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-72], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-64]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-80], rax
  call rt_alloc32
  mov qword ptr [rbp-88], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-56]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-80]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Abi_x46_nativePrologueOf
vuna_Vuna_x46_Target_x46_Native_x46_Abi_x46_nativePrologueOf:
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 400
  mov qword ptr [rbp-8], 0
  mov rbx, rdi
  mov qword ptr [rbp-24], rsi
  .L17:
  call rt_alloc16
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov qword ptr [rdx], 5
  mov qword ptr [rbp-40], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-48], rax
  mov rdx, rax
  mov qword ptr [rdx], 58
  mov rax, [rbp-40]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-56], rdx
  call rt_alloc16
  mov qword ptr [rbp-64], rax
  mov rdx, rax
  mov qword ptr [rdx], 5
  mov qword ptr [rbp-72], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-80], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-72]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-88], rdx
  call rt_alloc16
  mov qword ptr [rbp-96], rax
  mov rdx, rax
  mov qword ptr [rdx], 6
  mov qword ptr [rbp-104], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-112], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-104]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-120], rdx
  call rt_alloc32
  mov qword ptr [rbp-128], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-88]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-120]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-136], rdx
  lea rax, [rip + rt_zero_ctor]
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
  mov rax, [rbp-56]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-160]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-176], rdx
  test rbx, rbx
  jne .L18
  lea rax, [rip + rt_zero_ctor]
  jmp .L19
  .L18:
  lea rax, [rip + .Llit_30]
  mov qword ptr [rbp-184], rax
  call rt_alloc16
  mov qword ptr [rbp-192], rax
  mov rdx, rax
  mov qword ptr [rdx], 6
  mov qword ptr [rbp-200], rdx
  mov qword ptr [rbp-208], rbx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-216], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov qword ptr [rdx+8], rbx
  mov qword ptr [rbp-224], rdx
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-232], rax
  mov rdx, rax
  mov qword ptr [rdx], 23
  mov rax, [rbp-184]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-200]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-224]
  mov qword ptr [rdx+24], rax
  mov qword ptr [rbp-240], rdx
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-248], rax
  call rt_alloc32
  mov qword ptr [rbp-256], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-240]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-248]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  .L19:
  mov qword ptr [rbp-264], rax
  test rbx, rbx
  jne .L20
  lea rax, [rip + rt_zero_ctor]
  jmp .L21
  .L20:
  call rt_alloc16
  mov qword ptr [rbp-272], rax
  mov rdx, rax
  mov qword ptr [rdx], 5
  mov qword ptr [rbp-280], rdx
  mov rax, [rip + rt_caf_Vuna_x46_Target_x46_Native_x46_Abi_x46_nativeDescriptorOff]
  mov qword ptr [rbp-288], rax
  call rt_alloc32
  mov qword ptr [rbp-296], rax
  mov rdx, rax
  mov qword ptr [rdx], 2
  mov rax, [rbp-280]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-288]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-304], rdx
  mov rax, 0
  mov qword ptr [rbp-312], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-320], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-312]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-328], rdx
  call rt_alloc32
  mov qword ptr [rbp-336], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-304]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-328]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-344], rdx
  lea rax, [rip + vuna_static_vuna_Vuna_x46_Target_x46_Native_x46_Abi_x46_nativePrologueOf_lam22_1]
  mov qword ptr [rbp-352], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-360], rax
  mov rdi, [rbp-352]
  mov rsi, rax
  call vuna_Base_x46_Data_x46_List_x46_map
  mov qword ptr [rbp-368], rax
  call rt_alloc32
  mov qword ptr [rbp-376], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-344]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-368]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  .L21:
  mov qword ptr [rbp-384], rax
  mov rdi, [rbp-264]
  mov rsi, rax
  call vuna_Base_x46_Data_x46_List_x46_append
  mov qword ptr [rbp-392], rax
  mov rdi, [rbp-176]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Base_x46_Data_x46_List_x46_append
.globl vuna_Vuna_x46_Target_x46_Native_x46_Abi_x46_nativePrologue
vuna_Vuna_x46_Target_x46_Native_x46_Abi_x46_nativePrologue:
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .p2align 4
  .L23:
  mov rax, [rbp-16]
  mov qword ptr [rbp-24], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-32], rax
  mov rdi, [rbp-24]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Target_x46_Native_x46_Abi_x46_nativePrologueOf
.globl vuna_Vuna_x46_Target_x46_Native_x46_Abi_x46_nativeEpilogue
vuna_Vuna_x46_Target_x46_Native_x46_Abi_x46_nativeEpilogue:
  push rbp
  mov rbp, rsp
  sub rsp, 192
  mov qword ptr [rbp-8], 0
  call rt_alloc16
  mov qword ptr [rbp-16], rax
  mov rdx, rax
  mov qword ptr [rdx], 6
  mov qword ptr [rbp-24], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-24]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-40], rdx
  call rt_alloc16
  mov qword ptr [rbp-48], rax
  mov rdx, rax
  mov qword ptr [rdx], 5
  mov qword ptr [rbp-56], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-64], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-56]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-72], rdx
  call rt_alloc32
  mov qword ptr [rbp-80], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-40]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-72]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-88], rdx
  call rt_alloc16
  mov qword ptr [rbp-96], rax
  mov rdx, rax
  mov qword ptr [rdx], 5
  mov qword ptr [rbp-104], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-112], rax
  mov rdx, rax
  mov qword ptr [rdx], 59
  mov rax, [rbp-104]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-120], rdx
  call rt_alloc16
  mov qword ptr [rbp-128], rax
  mov rdx, rax
  mov qword ptr [rdx], 56
  mov qword ptr [rbp-136], rdx
  lea rax, [rip + rt_zero_ctor]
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
  mov rax, [rbp-120]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-160]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-176], rdx
  call rt_alloc32
  mov qword ptr [rbp-184], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-88]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-176]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Abi_x46_mapRetTo
vuna_Vuna_x46_Target_x46_Native_x46_Abi_x46_mapRetTo:
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 144
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-144], 0
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L24:
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov rbx, rax
  cmp rbx, 1
  jne .L25
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-48], rax
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-56], rax
  mov rdx, [rbp-48]
  mov rax, [rdx]
  mov qword ptr [rbp-72], rax
  cmp qword ptr [rbp-72], 56
  jne .L27
  mov rax, [rbp-16]
  mov qword ptr [rbp-80], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-88], rax
  mov rdx, rax
  mov qword ptr [rdx], 36
  mov rax, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-88], 0
  mov qword ptr [rbp-96], rax
  mov rdi, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov rsi, [rbp-56]
  mov qword ptr [rbp-56], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Abi_x46_mapRetTo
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
  jmp .L28
  .L27:
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-120], rax
  mov rdi, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov rsi, [rbp-56]
  mov qword ptr [rbp-56], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Abi_x46_mapRetTo
  mov qword ptr [rbp-128], rax
  call rt_alloc32
  mov qword ptr [rbp-136], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-120]
  mov qword ptr [rbp-120], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-128]
  mov qword ptr [rbp-128], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  .L28:
  jmp .L26
  .L25:
  test rbx, rbx
  jne .L29
  .L25x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L30
  .L29:
  lea rdi, [rip + .Llit_31]
  add rdi, 8
  mov rsi, rbx
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  call rt_trap_case
  .L30:
  .L26:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Abi_x46_isNativeNameChar
vuna_Vuna_x46_Target_x46_Native_x46_Abi_x46_isNativeNameChar:
  push rbp
  mov rbp, rsp
  sub rsp, 16
  mov qword ptr [rbp-8], 0
  .L31:
  mov rax, rdi
  cmp rax, 48
  jl .L32
  mov r11, rdi
  mov r10, 57
  xor rax, rax
  cmp r11, r10
  setle al
  jmp .L33
  .L32:
  mov rax, 0
  .L33:
  test rax, rax
  je .L34
  .L33x:
  mov rax, 1
  jmp .L35x
  .L34:
  mov rax, rdi
  cmp rax, 65
  jl .L36
  mov r11, rdi
  mov r10, 90
  xor rax, rax
  cmp r11, r10
  setle al
  jmp .L37
  .L36:
  mov rax, 0
  .L37:
  .L35:
  test rax, rax
  je .L38
  .L35x:
  mov rax, 1
  jmp .L39x
  .L38:
  mov rax, rdi
  cmp rax, 97
  jl .L40
  mov r11, rdi
  mov r10, 122
  xor rax, rax
  cmp r11, r10
  setle al
  jmp .L41
  .L40:
  mov rax, 0
  .L41:
  .L39:
  test rax, rax
  je .L42
  .L39x:
  mov rax, 1
  jmp .L43
  .L42:
  mov r11, rdi
  mov r10, 95
  xor rax, rax
  cmp r11, r10
  sete al
  .L43:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Abi_x46_nativeNameChar
vuna_Vuna_x46_Target_x46_Native_x46_Abi_x46_nativeNameChar:
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 64
  mov qword ptr [rbp-8], 0
  mov rbx, rdi
  .L44:
  mov rdi, rbx
  call vuna_Vuna_x46_Target_x46_Native_x46_Abi_x46_isNativeNameChar
  test rax, rax
  je .L45
  mov qword ptr [rbp-24], rbx
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-32], rax
  call rt_alloc32
  mov qword ptr [rbp-40], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov qword ptr [rdx+8], rbx
  mov rax, [rbp-32]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-48], rax
  mov rdi, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp rt_strPack
  .L45:
  lea rax, [rip + .Llit_32]
  mov qword ptr [rbp-56], rax
  mov rdi, rbx
  call rt_str_from_int
  mov rsi, rax
  mov rdi, [rbp-56]
  call rt_str_concat
  mov qword ptr [rbp-56], rax
  lea rax, [rip + .Llit_33]
  mov rsi, rax
  mov rdi, [rbp-56]
  call rt_str_concat
  mov qword ptr [rbp-56], rax
  .L46:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Abi_x46_nativeName_lam48
vuna_Vuna_x46_Target_x46_Native_x46_Abi_x46_nativeName_lam48:
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-16], rsi
  mov rdi, rsi
  call vuna_Vuna_x46_Target_x46_Native_x46_Abi_x46_nativeNameChar
  mov qword ptr [rbp-24], rax
  mov rdi, rax
  mov rsp, rbp
  pop rbp
  jmp rt_strUnpack
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Abi_x46_nativeName
vuna_Vuna_x46_Target_x46_Native_x46_Abi_x46_nativeName:
  push rbp
  mov rbp, rsp
  sub rsp, 48
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .p2align 4
  .L47:
  lea rax, [rip + vuna_static_vuna_Vuna_x46_Target_x46_Native_x46_Abi_x46_nativeName_lam48_1]
  mov qword ptr [rbp-24], rax
  mov rdi, [rbp-16]
  call rt_strUnpack
  mov qword ptr [rbp-32], rax
  mov rdi, [rbp-24]
  mov rsi, rax
  call vuna_Base_x46_Data_x46_List_x46_concatMap
  mov qword ptr [rbp-40], rax
  mov rdi, rax
  mov rsp, rbp
  pop rbp
  jmp rt_strPack
.globl vuna_Vuna_x46_Target_x46_Native_x46_Abi_x46_nativeCafCellLabel
vuna_Vuna_x46_Target_x46_Native_x46_Abi_x46_nativeCafCellLabel:
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .p2align 4
  .L49:
  lea rax, [rip + .Llit_34]
  mov qword ptr [rbp-24], rax
  mov rdi, [rbp-16]
  call vuna_Vuna_x46_Target_x46_Native_x46_Abi_x46_nativeName
  mov qword ptr [rbp-32], rax
  mov rdi, [rbp-24]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp rt_str_concat
.globl vuna_Vuna_x46_Target_x46_Native_x46_Abi_x46_nativeFuncLabel
vuna_Vuna_x46_Target_x46_Native_x46_Abi_x46_nativeFuncLabel:
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .p2align 4
  .L50:
  lea rax, [rip + .Llit_35]
  mov qword ptr [rbp-24], rax
  mov rdi, [rbp-16]
  call vuna_Vuna_x46_Target_x46_Native_x46_Abi_x46_nativeName
  mov qword ptr [rbp-32], rax
  mov rdi, [rbp-24]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp rt_str_concat
.globl vuna_Vuna_x46_Target_x46_Native_x46_Abi_x46_nativeRtLabel
vuna_Vuna_x46_Target_x46_Native_x46_Abi_x46_nativeRtLabel:
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .p2align 4
  .L51:
  lea rax, [rip + .Llit_36]
  mov qword ptr [rbp-24], rax
  mov rdi, [rbp-16]
  call vuna_Vuna_x46_Target_x46_Native_x46_Abi_x46_nativeName
  mov qword ptr [rbp-32], rax
  mov rdi, [rbp-24]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp rt_str_concat
.globl vuna_Vuna_x46_Target_x46_Native_x46_Abi_x46_rtFunc
vuna_Vuna_x46_Target_x46_Native_x46_Abi_x46_rtFunc:
  push rbp
  mov rbp, rsp
  sub rsp, 192
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  .L52:
  mov rdi, [rbp-16]
  call vuna_Vuna_x46_Target_x46_Native_x46_Abi_x46_nativeRtLabel
  mov qword ptr [rbp-40], rax
  lea rax, [rip + .Llit_37]
  mov qword ptr [rbp-48], rax
  mov rdi, [rbp-40]
  mov rsi, rax
  call rt_str_concat
  mov qword ptr [rbp-56], rax
  mov rax, [rbp-24]
  add rax, 8
  mov qword ptr [rbp-64], rax
  mov rdi, [rbp-16]
  call vuna_Vuna_x46_Target_x46_Native_x46_Abi_x46_nativeRtLabel
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-80], rax
  mov rdi, rax
  call vuna_Vuna_x46_Target_x46_Native_x46_Abi_x46_nativePrologue
  mov qword ptr [rbp-88], rax
  mov rdi, [rbp-56]
  mov rsi, [rbp-32]
  call vuna_Vuna_x46_Target_x46_Native_x46_Abi_x46_mapRetTo
  mov qword ptr [rbp-96], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-104], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-112], rax
  mov rdx, rax
  mov qword ptr [rdx], 35
  mov rax, [rbp-104]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-120], rdx
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-128], rax
  call rt_alloc32
  mov qword ptr [rbp-136], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-120]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-128]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-144], rdx
  mov rax, [rip + rt_caf_Vuna_x46_Target_x46_Native_x46_Abi_x46_nativeEpilogue]
  mov qword ptr [rbp-152], rax
  mov rdi, [rbp-144]
  mov rsi, rax
  call vuna_Base_x46_Data_x46_List_x46_append
  mov qword ptr [rbp-160], rax
  mov rdi, [rbp-96]
  mov rsi, rax
  call vuna_Base_x46_Data_x46_List_x46_append
  mov qword ptr [rbp-168], rax
  mov rdi, [rbp-88]
  mov rsi, rax
  call vuna_Base_x46_Data_x46_List_x46_append
  mov qword ptr [rbp-176], rax
  mov rax, [rip + rt_caf_Vuna_x46_Target_x46_Native_x46_Abi_x46_nativeRuntimeModule]
  mov qword ptr [rbp-184], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-192], rax
  mov rax, [rbp-72]
  mov rdx, [rbp-192]
  mov qword ptr [rdx], rax
  mov rax, [rbp-80]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-176]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-184]
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Abi_x46_rtRawFunc
vuna_Vuna_x46_Target_x46_Native_x46_Abi_x46_rtRawFunc:
  push rbp
  mov rbp, rsp
  sub rsp, 64
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L53:
  mov rdi, [rbp-16]
  call vuna_Vuna_x46_Target_x46_Native_x46_Abi_x46_nativeRtLabel
  mov qword ptr [rbp-32], rax
  mov rax, 0
  mov qword ptr [rbp-40], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-48], rax
  mov rax, [rip + rt_caf_Vuna_x46_Target_x46_Native_x46_Abi_x46_nativeRuntimeModule]
  mov qword ptr [rbp-56], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-64], rax
  mov rax, [rbp-32]
  mov rdx, [rbp-64]
  mov qword ptr [rdx], rax
  mov rax, [rbp-40]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-48]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-56]
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Abi_x46_nativeGlobalValueLabel
vuna_Vuna_x46_Target_x46_Native_x46_Abi_x46_nativeGlobalValueLabel:
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .p2align 4
  .L54:
  lea rax, [rip + .Llit_38]
  mov qword ptr [rbp-24], rax
  mov rdi, [rbp-16]
  call vuna_Vuna_x46_Target_x46_Native_x46_Abi_x46_nativeName
  mov qword ptr [rbp-32], rax
  mov rdi, [rbp-24]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp rt_str_concat
.globl vuna_Vuna_x46_Target_x46_Native_x46_Abi_x46_nativeRtValueLabel
vuna_Vuna_x46_Target_x46_Native_x46_Abi_x46_nativeRtValueLabel:
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .p2align 4
  .L55:
  lea rax, [rip + .Llit_39]
  mov qword ptr [rbp-24], rax
  mov rdi, [rbp-16]
  call vuna_Vuna_x46_Target_x46_Native_x46_Abi_x46_nativeName
  mov qword ptr [rbp-32], rax
  mov rdi, [rbp-24]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp rt_str_concat
.globl vuna_Vuna_x46_Target_x46_Native_x46_Abi_x46_nativeAllocClassLabel
vuna_Vuna_x46_Target_x46_Native_x46_Abi_x46_nativeAllocClassLabel:
  push rbp
  mov rbp, rsp
  sub rsp, 48
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .p2align 4
  .L56:
  lea rax, [rip + .Llit_40]
  mov qword ptr [rbp-24], rax
  mov rdi, [rbp-16]
  call rt_str_from_int
  mov qword ptr [rbp-32], rax
  mov rdi, [rbp-24]
  mov rsi, rax
  call rt_str_concat
  mov qword ptr [rbp-40], rax
  mov rdi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Target_x46_Native_x46_Abi_x46_nativeRtLabel
.globl vuna_Vuna_x46_Target_x46_Native_x46_Abi_x46_nativeEntryLabel
vuna_Vuna_x46_Target_x46_Native_x46_Abi_x46_nativeEntryLabel:
  lea rax, [rip + .Llit_41]
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Abi_x46_nativeJumpLabel
vuna_Vuna_x46_Target_x46_Native_x46_Abi_x46_nativeJumpLabel:
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .p2align 4
  .L57:
  lea rax, [rip + .Llit_42]
  mov qword ptr [rbp-24], rax
  mov rdi, [rbp-16]
  call rt_str_from_int
  mov qword ptr [rbp-32], rax
  mov rdi, [rbp-24]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp rt_str_concat
.globl vuna_Vuna_x46_Target_x46_Native_x46_Abi_x46_nativeDataLabel
vuna_Vuna_x46_Target_x46_Native_x46_Abi_x46_nativeDataLabel:
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .p2align 4
  .L58:
  lea rax, [rip + .Llit_43]
  mov qword ptr [rbp-24], rax
  mov rdi, [rbp-16]
  call vuna_Vuna_x46_Target_x46_Native_x46_Abi_x46_nativeName
  mov qword ptr [rbp-32], rax
  mov rdi, [rbp-24]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp rt_str_concat
.globl vuna_Vuna_x46_Target_x46_Native_x46_Abi_x46_nativeStrLitLabel
vuna_Vuna_x46_Target_x46_Native_x46_Abi_x46_nativeStrLitLabel:
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .p2align 4
  .L59:
  lea rax, [rip + .Llit_44]
  mov qword ptr [rbp-24], rax
  mov rdi, [rbp-16]
  call rt_str_from_int
  mov qword ptr [rbp-32], rax
  mov rdi, [rbp-24]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp rt_str_concat
.globl vuna_Vuna_x46_Target_x46_Native_x46_Abi_x46_nativeFloatLitLabel
vuna_Vuna_x46_Target_x46_Native_x46_Abi_x46_nativeFloatLitLabel:
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .p2align 4
  .L60:
  lea rax, [rip + .Llit_45]
  mov qword ptr [rbp-24], rax
  mov rdi, [rbp-16]
  call rt_str_from_int
  mov qword ptr [rbp-32], rax
  mov rdi, [rbp-24]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp rt_str_concat
.section .note.GNU-stack,"",@progbits
