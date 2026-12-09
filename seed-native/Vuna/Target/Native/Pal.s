.intel_syntax noprefix
.section .rodata
.Llit_0:
  .quad 4
  .ascii "read"
.Llit_1:
  .quad 5
  .ascii "write"
.Llit_2:
  .quad 4
  .ascii "poll"
.Llit_3:
  .quad 5
  .ascii "close"
.Llit_4:
  .quad 4
  .ascii "dup2"
.Llit_5:
  .quad 5
  .ascii "lseek"
.Llit_6:
  .quad 4
  .ascii "mmap"
.Llit_7:
  .quad 8
  .ascii "mprotect"
.Llit_8:
  .quad 6
  .ascii "munmap"
.Llit_9:
  .quad 12
  .ascii "rt_sigaction"
.Llit_10:
  .quad 14
  .ascii "rt_sigprocmask"
.Llit_11:
  .quad 12
  .ascii "rt_sigreturn"
.Llit_12:
  .quad 5
  .ascii "ioctl"
.Llit_13:
  .quad 11
  .ascii "sched_yield"
.Llit_14:
  .quad 9
  .ascii "nanosleep"
.Llit_15:
  .quad 9
  .ascii "setitimer"
.Llit_16:
  .quad 6
  .ascii "getpid"
.Llit_17:
  .quad 4
  .ascii "fork"
.Llit_18:
  .quad 5
  .ascii "clone"
.Llit_19:
  .quad 6
  .ascii "execve"
.Llit_20:
  .quad 4
  .ascii "exit"
.Llit_21:
  .quad 10
  .ascii "exit_group"
.Llit_22:
  .quad 5
  .ascii "wait4"
.Llit_23:
  .quad 4
  .ascii "kill"
.Llit_24:
  .quad 6
  .ascii "getcwd"
.Llit_25:
  .quad 5
  .ascii "chdir"
.Llit_26:
  .quad 6
  .ascii "rename"
.Llit_27:
  .quad 5
  .ascii "rmdir"
.Llit_28:
  .quad 8
  .ascii "readlink"
.Llit_29:
  .quad 7
  .ascii "setpgid"
.Llit_30:
  .quad 6
  .ascii "setsid"
.Llit_31:
  .quad 7
  .ascii "getpgid"
.Llit_32:
  .quad 6
  .ascii "gettid"
.Llit_33:
  .quad 5
  .ascii "futex"
.Llit_34:
  .quad 10
  .ascii "arch_prctl"
.Llit_35:
  .quad 17
  .ascii "sched_setaffinity"
.Llit_36:
  .quad 17
  .ascii "sched_getaffinity"
.Llit_37:
  .quad 10
  .ascii "getdents64"
.Llit_38:
  .quad 13
  .ascii "clock_gettime"
.Llit_39:
  .quad 5
  .ascii "pipe2"
.Llit_40:
  .quad 6
  .ascii "openat"
.Llit_41:
  .quad 7
  .ascii "mkdirat"
.Llit_42:
  .quad 10
  .ascii "newfstatat"
.Llit_43:
  .quad 8
  .ascii "unlinkat"
.Llit_44:
  .quad 9
  .ascii "symlinkat"
.section .text
.globl vuna_Vuna_x46_Target_x46_Native_x46_Pal_x46_sysNr
vuna_Vuna_x46_Target_x46_Native_x46_Pal_x46_sysNr:
  mov rax, 619
  mov [rip + rt_alloc_owner], rax
  push rbp
  mov rbp, rsp
  sub rsp, 736
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L0:
  mov rax, [rbp-16]
  mov qword ptr [rbp-24], rax
  lea rax, [rip + .Llit_0]
  mov qword ptr [rbp-32], rax
  mov rdi, [rbp-24]
  mov rsi, rax
  call rt_str_eq
  test rax, rax
  je .L1
  mov rax, 0
  jmp .L2
  .L1:
  mov rax, [rbp-16]
  mov qword ptr [rbp-40], rax
  lea rax, [rip + .Llit_1]
  mov qword ptr [rbp-48], rax
  mov rdi, [rbp-40]
  mov rsi, rax
  call rt_str_eq
  test rax, rax
  je .L3
  mov rax, 1
  jmp .L4
  .L3:
  mov rax, [rbp-16]
  mov qword ptr [rbp-56], rax
  lea rax, [rip + .Llit_2]
  mov qword ptr [rbp-64], rax
  mov rdi, [rbp-56]
  mov rsi, rax
  call rt_str_eq
  test rax, rax
  je .L5
  mov rax, 7
  jmp .L6
  .L5:
  mov rax, [rbp-16]
  mov qword ptr [rbp-72], rax
  lea rax, [rip + .Llit_3]
  mov qword ptr [rbp-80], rax
  mov rdi, [rbp-72]
  mov rsi, rax
  call rt_str_eq
  test rax, rax
  je .L7
  mov rax, 3
  jmp .L8
  .L7:
  mov rax, [rbp-16]
  mov qword ptr [rbp-88], rax
  lea rax, [rip + .Llit_4]
  mov qword ptr [rbp-96], rax
  mov rdi, [rbp-88]
  mov rsi, rax
  call rt_str_eq
  test rax, rax
  je .L9
  mov rax, 33
  jmp .L10
  .L9:
  mov rax, [rbp-16]
  mov qword ptr [rbp-104], rax
  lea rax, [rip + .Llit_5]
  mov qword ptr [rbp-112], rax
  mov rdi, [rbp-104]
  mov rsi, rax
  call rt_str_eq
  test rax, rax
  je .L11
  mov rax, 8
  jmp .L12
  .L11:
  mov rax, [rbp-16]
  mov qword ptr [rbp-120], rax
  lea rax, [rip + .Llit_6]
  mov qword ptr [rbp-128], rax
  mov rdi, [rbp-120]
  mov rsi, rax
  call rt_str_eq
  test rax, rax
  je .L13
  mov rax, 9
  jmp .L14
  .L13:
  mov rax, [rbp-16]
  mov qword ptr [rbp-136], rax
  lea rax, [rip + .Llit_7]
  mov qword ptr [rbp-144], rax
  mov rdi, [rbp-136]
  mov rsi, rax
  call rt_str_eq
  test rax, rax
  je .L15
  mov rax, 10
  jmp .L16
  .L15:
  mov rax, [rbp-16]
  mov qword ptr [rbp-152], rax
  lea rax, [rip + .Llit_8]
  mov qword ptr [rbp-160], rax
  mov rdi, [rbp-152]
  mov rsi, rax
  call rt_str_eq
  test rax, rax
  je .L17
  mov rax, 11
  jmp .L18
  .L17:
  mov rax, [rbp-16]
  mov qword ptr [rbp-168], rax
  lea rax, [rip + .Llit_9]
  mov qword ptr [rbp-176], rax
  mov rdi, [rbp-168]
  mov rsi, rax
  call rt_str_eq
  test rax, rax
  je .L19
  mov rax, 13
  jmp .L20
  .L19:
  mov rax, [rbp-16]
  mov qword ptr [rbp-184], rax
  lea rax, [rip + .Llit_10]
  mov qword ptr [rbp-192], rax
  mov rdi, [rbp-184]
  mov rsi, rax
  call rt_str_eq
  test rax, rax
  je .L21
  mov rax, 14
  jmp .L22
  .L21:
  mov rax, [rbp-16]
  mov qword ptr [rbp-200], rax
  lea rax, [rip + .Llit_11]
  mov qword ptr [rbp-208], rax
  mov rdi, [rbp-200]
  mov rsi, rax
  call rt_str_eq
  test rax, rax
  je .L23
  mov rax, 15
  jmp .L24
  .L23:
  mov rax, [rbp-16]
  mov qword ptr [rbp-216], rax
  lea rax, [rip + .Llit_12]
  mov qword ptr [rbp-224], rax
  mov rdi, [rbp-216]
  mov rsi, rax
  call rt_str_eq
  test rax, rax
  je .L25
  mov rax, 16
  jmp .L26
  .L25:
  mov rax, [rbp-16]
  mov qword ptr [rbp-232], rax
  lea rax, [rip + .Llit_13]
  mov qword ptr [rbp-240], rax
  mov rdi, [rbp-232]
  mov rsi, rax
  call rt_str_eq
  test rax, rax
  je .L27
  mov rax, 24
  jmp .L28
  .L27:
  mov rax, [rbp-16]
  mov qword ptr [rbp-248], rax
  lea rax, [rip + .Llit_14]
  mov qword ptr [rbp-256], rax
  mov rdi, [rbp-248]
  mov rsi, rax
  call rt_str_eq
  test rax, rax
  je .L29
  mov rax, 35
  jmp .L30
  .L29:
  mov rax, [rbp-16]
  mov qword ptr [rbp-264], rax
  lea rax, [rip + .Llit_15]
  mov qword ptr [rbp-272], rax
  mov rdi, [rbp-264]
  mov rsi, rax
  call rt_str_eq
  test rax, rax
  je .L31
  mov rax, 38
  jmp .L32
  .L31:
  mov rax, [rbp-16]
  mov qword ptr [rbp-280], rax
  lea rax, [rip + .Llit_16]
  mov qword ptr [rbp-288], rax
  mov rdi, [rbp-280]
  mov rsi, rax
  call rt_str_eq
  test rax, rax
  je .L33
  mov rax, 39
  jmp .L34
  .L33:
  mov rax, [rbp-16]
  mov qword ptr [rbp-296], rax
  lea rax, [rip + .Llit_17]
  mov qword ptr [rbp-304], rax
  mov rdi, [rbp-296]
  mov rsi, rax
  call rt_str_eq
  test rax, rax
  je .L35
  mov rax, 57
  jmp .L36
  .L35:
  mov rax, [rbp-16]
  mov qword ptr [rbp-312], rax
  lea rax, [rip + .Llit_18]
  mov qword ptr [rbp-320], rax
  mov rdi, [rbp-312]
  mov rsi, rax
  call rt_str_eq
  test rax, rax
  je .L37
  mov rax, 56
  jmp .L38
  .L37:
  mov rax, [rbp-16]
  mov qword ptr [rbp-328], rax
  lea rax, [rip + .Llit_19]
  mov qword ptr [rbp-336], rax
  mov rdi, [rbp-328]
  mov rsi, rax
  call rt_str_eq
  test rax, rax
  je .L39
  mov rax, 59
  jmp .L40
  .L39:
  mov rax, [rbp-16]
  mov qword ptr [rbp-344], rax
  lea rax, [rip + .Llit_20]
  mov qword ptr [rbp-352], rax
  mov rdi, [rbp-344]
  mov rsi, rax
  call rt_str_eq
  test rax, rax
  je .L41
  mov rax, 60
  jmp .L42
  .L41:
  mov rax, [rbp-16]
  mov qword ptr [rbp-360], rax
  lea rax, [rip + .Llit_21]
  mov qword ptr [rbp-368], rax
  mov rdi, [rbp-360]
  mov rsi, rax
  call rt_str_eq
  test rax, rax
  je .L43
  mov rax, 231
  jmp .L44
  .L43:
  mov rax, [rbp-16]
  mov qword ptr [rbp-376], rax
  lea rax, [rip + .Llit_22]
  mov qword ptr [rbp-384], rax
  mov rdi, [rbp-376]
  mov rsi, rax
  call rt_str_eq
  test rax, rax
  je .L45
  mov rax, 61
  jmp .L46
  .L45:
  mov rax, [rbp-16]
  mov qword ptr [rbp-392], rax
  lea rax, [rip + .Llit_23]
  mov qword ptr [rbp-400], rax
  mov rdi, [rbp-392]
  mov rsi, rax
  call rt_str_eq
  test rax, rax
  je .L47
  mov rax, 62
  jmp .L48
  .L47:
  mov rax, [rbp-16]
  mov qword ptr [rbp-408], rax
  lea rax, [rip + .Llit_24]
  mov qword ptr [rbp-416], rax
  mov rdi, [rbp-408]
  mov rsi, rax
  call rt_str_eq
  test rax, rax
  je .L49
  mov rax, 79
  jmp .L50
  .L49:
  mov rax, [rbp-16]
  mov qword ptr [rbp-424], rax
  lea rax, [rip + .Llit_25]
  mov qword ptr [rbp-432], rax
  mov rdi, [rbp-424]
  mov rsi, rax
  call rt_str_eq
  test rax, rax
  je .L51
  mov rax, 80
  jmp .L52
  .L51:
  mov rax, [rbp-16]
  mov qword ptr [rbp-440], rax
  lea rax, [rip + .Llit_26]
  mov qword ptr [rbp-448], rax
  mov rdi, [rbp-440]
  mov rsi, rax
  call rt_str_eq
  test rax, rax
  je .L53
  mov rax, 82
  jmp .L54
  .L53:
  mov rax, [rbp-16]
  mov qword ptr [rbp-456], rax
  lea rax, [rip + .Llit_27]
  mov qword ptr [rbp-464], rax
  mov rdi, [rbp-456]
  mov rsi, rax
  call rt_str_eq
  test rax, rax
  je .L55
  mov rax, 84
  jmp .L56
  .L55:
  mov rax, [rbp-16]
  mov qword ptr [rbp-472], rax
  lea rax, [rip + .Llit_28]
  mov qword ptr [rbp-480], rax
  mov rdi, [rbp-472]
  mov rsi, rax
  call rt_str_eq
  test rax, rax
  je .L57
  mov rax, 89
  jmp .L58
  .L57:
  mov rax, [rbp-16]
  mov qword ptr [rbp-488], rax
  lea rax, [rip + .Llit_29]
  mov qword ptr [rbp-496], rax
  mov rdi, [rbp-488]
  mov rsi, rax
  call rt_str_eq
  test rax, rax
  je .L59
  mov rax, 109
  jmp .L60
  .L59:
  mov rax, [rbp-16]
  mov qword ptr [rbp-504], rax
  lea rax, [rip + .Llit_30]
  mov qword ptr [rbp-512], rax
  mov rdi, [rbp-504]
  mov rsi, rax
  call rt_str_eq
  test rax, rax
  je .L61
  mov rax, 112
  jmp .L62
  .L61:
  mov rax, [rbp-16]
  mov qword ptr [rbp-520], rax
  lea rax, [rip + .Llit_31]
  mov qword ptr [rbp-528], rax
  mov rdi, [rbp-520]
  mov rsi, rax
  call rt_str_eq
  test rax, rax
  je .L63
  mov rax, 121
  jmp .L64
  .L63:
  mov rax, [rbp-16]
  mov qword ptr [rbp-536], rax
  lea rax, [rip + .Llit_32]
  mov qword ptr [rbp-544], rax
  mov rdi, [rbp-536]
  mov rsi, rax
  call rt_str_eq
  test rax, rax
  je .L65
  mov rax, 186
  jmp .L66
  .L65:
  mov rax, [rbp-16]
  mov qword ptr [rbp-552], rax
  lea rax, [rip + .Llit_33]
  mov qword ptr [rbp-560], rax
  mov rdi, [rbp-552]
  mov rsi, rax
  call rt_str_eq
  test rax, rax
  je .L67
  mov rax, 202
  jmp .L68
  .L67:
  mov rax, [rbp-16]
  mov qword ptr [rbp-568], rax
  lea rax, [rip + .Llit_34]
  mov qword ptr [rbp-576], rax
  mov rdi, [rbp-568]
  mov rsi, rax
  call rt_str_eq
  test rax, rax
  je .L69
  mov rax, 158
  jmp .L70
  .L69:
  mov rax, [rbp-16]
  mov qword ptr [rbp-584], rax
  lea rax, [rip + .Llit_35]
  mov qword ptr [rbp-592], rax
  mov rdi, [rbp-584]
  mov rsi, rax
  call rt_str_eq
  test rax, rax
  je .L71
  mov rax, 203
  jmp .L72
  .L71:
  mov rax, [rbp-16]
  mov qword ptr [rbp-600], rax
  lea rax, [rip + .Llit_36]
  mov qword ptr [rbp-608], rax
  mov rdi, [rbp-600]
  mov rsi, rax
  call rt_str_eq
  test rax, rax
  je .L73
  mov rax, 204
  jmp .L74
  .L73:
  mov rax, [rbp-16]
  mov qword ptr [rbp-616], rax
  lea rax, [rip + .Llit_37]
  mov qword ptr [rbp-624], rax
  mov rdi, [rbp-616]
  mov rsi, rax
  call rt_str_eq
  test rax, rax
  je .L75
  mov rax, 217
  jmp .L76
  .L75:
  mov rax, [rbp-16]
  mov qword ptr [rbp-632], rax
  lea rax, [rip + .Llit_38]
  mov qword ptr [rbp-640], rax
  mov rdi, [rbp-632]
  mov rsi, rax
  call rt_str_eq
  test rax, rax
  je .L77
  mov rax, 228
  jmp .L78
  .L77:
  mov rax, [rbp-16]
  mov qword ptr [rbp-648], rax
  lea rax, [rip + .Llit_39]
  mov qword ptr [rbp-656], rax
  mov rdi, [rbp-648]
  mov rsi, rax
  call rt_str_eq
  test rax, rax
  je .L79
  mov rax, 293
  jmp .L80
  .L79:
  mov rax, [rbp-16]
  mov qword ptr [rbp-664], rax
  lea rax, [rip + .Llit_40]
  mov qword ptr [rbp-672], rax
  mov rdi, [rbp-664]
  mov rsi, rax
  call rt_str_eq
  test rax, rax
  je .L81
  mov rax, 257
  jmp .L82
  .L81:
  mov rax, [rbp-16]
  mov qword ptr [rbp-680], rax
  lea rax, [rip + .Llit_41]
  mov qword ptr [rbp-688], rax
  mov rdi, [rbp-680]
  mov rsi, rax
  call rt_str_eq
  test rax, rax
  je .L83
  mov rax, 258
  jmp .L84
  .L83:
  mov rax, [rbp-16]
  mov qword ptr [rbp-696], rax
  lea rax, [rip + .Llit_42]
  mov qword ptr [rbp-704], rax
  mov rdi, [rbp-696]
  mov rsi, rax
  call rt_str_eq
  test rax, rax
  je .L85
  mov rax, 262
  jmp .L86
  .L85:
  mov rax, [rbp-16]
  mov qword ptr [rbp-712], rax
  lea rax, [rip + .Llit_43]
  mov qword ptr [rbp-720], rax
  mov rdi, [rbp-712]
  mov rsi, rax
  call rt_str_eq
  test rax, rax
  je .L87
  mov rax, 263
  jmp .L88
  .L87:
  mov rax, [rbp-16]
  mov qword ptr [rbp-728], rax
  lea rax, [rip + .Llit_44]
  mov qword ptr [rbp-736], rax
  mov rdi, [rbp-728]
  mov rsi, rax
  call rt_str_eq
  test rax, rax
  je .L89
  mov rax, 266
  jmp .L90
  .L89:
  mov rax, -1
  .L90:
  .L88:
  .L86:
  .L84:
  .L82:
  .L80:
  .L78:
  .L76:
  .L74:
  .L72:
  .L70:
  .L68:
  .L66:
  .L64:
  .L62:
  .L60:
  .L58:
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
  .L36:
  .L34:
  .L32:
  .L30:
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
  .L4:
  .L2:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Pal_x46_atFdCwd
vuna_Vuna_x46_Target_x46_Native_x46_Pal_x46_atFdCwd:
  mov rax, 620
  mov [rip + rt_alloc_owner], rax
  mov rax, -100
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Pal_x46_openWriteCreateTrunc
vuna_Vuna_x46_Target_x46_Native_x46_Pal_x46_openWriteCreateTrunc:
  mov rax, 621
  mov [rip + rt_alloc_owner], rax
  mov rax, 577
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Pal_x46_openObsAppend
vuna_Vuna_x46_Target_x46_Native_x46_Pal_x46_openObsAppend:
  mov rax, 622
  mov [rip + rt_alloc_owner], rax
  mov rax, 525377
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Pal_x46_oCloexec
vuna_Vuna_x46_Target_x46_Native_x46_Pal_x46_oCloexec:
  mov rax, 623
  mov [rip + rt_alloc_owner], rax
  mov rax, 524288
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Pal_x46_seekSet
vuna_Vuna_x46_Target_x46_Native_x46_Pal_x46_seekSet:
  mov rax, 624
  mov [rip + rt_alloc_owner], rax
  mov rax, 0
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Pal_x46_mmapProtReadWrite
vuna_Vuna_x46_Target_x46_Native_x46_Pal_x46_mmapProtReadWrite:
  mov rax, 625
  mov [rip + rt_alloc_owner], rax
  mov rax, 3
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Pal_x46_mmapFlagsAnonNoReserve
vuna_Vuna_x46_Target_x46_Native_x46_Pal_x46_mmapFlagsAnonNoReserve:
  mov rax, 626
  mov [rip + rt_alloc_owner], rax
  mov rax, 16418
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Pal_x46_protNone
vuna_Vuna_x46_Target_x46_Native_x46_Pal_x46_protNone:
  mov rax, 627
  mov [rip + rt_alloc_owner], rax
  mov rax, 0
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Pal_x46_futexWaitPrivate
vuna_Vuna_x46_Target_x46_Native_x46_Pal_x46_futexWaitPrivate:
  mov rax, 628
  mov [rip + rt_alloc_owner], rax
  mov rax, 128
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Pal_x46_futexWakePrivate
vuna_Vuna_x46_Target_x46_Native_x46_Pal_x46_futexWakePrivate:
  mov rax, 629
  mov [rip + rt_alloc_owner], rax
  mov rax, 129
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Pal_x46_cloneThreadFlags
vuna_Vuna_x46_Target_x46_Native_x46_Pal_x46_cloneThreadFlags:
  mov rax, 630
  mov [rip + rt_alloc_owner], rax
  mov rax, 855808
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Pal_x46_archSetFs
vuna_Vuna_x46_Target_x46_Native_x46_Pal_x46_archSetFs:
  mov rax, 631
  mov [rip + rt_alloc_owner], rax
  mov rax, 4098
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Pal_x46_modeFileDefault
vuna_Vuna_x46_Target_x46_Native_x46_Pal_x46_modeFileDefault:
  mov rax, 632
  mov [rip + rt_alloc_owner], rax
  mov rax, 438
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Pal_x46_modeDirDefault
vuna_Vuna_x46_Target_x46_Native_x46_Pal_x46_modeDirDefault:
  mov rax, 633
  mov [rip + rt_alloc_owner], rax
  mov rax, 493
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Pal_x46_atSymlinkNofollow
vuna_Vuna_x46_Target_x46_Native_x46_Pal_x46_atSymlinkNofollow:
  mov rax, 634
  mov [rip + rt_alloc_owner], rax
  mov rax, 256
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Pal_x46_ioctlTcgets
vuna_Vuna_x46_Target_x46_Native_x46_Pal_x46_ioctlTcgets:
  mov rax, 635
  mov [rip + rt_alloc_owner], rax
  mov rax, 21505
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Pal_x46_ioctlSptlck
vuna_Vuna_x46_Target_x46_Native_x46_Pal_x46_ioctlSptlck:
  mov rax, 636
  mov [rip + rt_alloc_owner], rax
  mov rax, 1074025521
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Pal_x46_ioctlGptn
vuna_Vuna_x46_Target_x46_Native_x46_Pal_x46_ioctlGptn:
  mov rax, 637
  mov [rip + rt_alloc_owner], rax
  mov rax, 2147767344
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Pal_x46_ioctlSctty
vuna_Vuna_x46_Target_x46_Native_x46_Pal_x46_ioctlSctty:
  mov rax, 638
  mov [rip + rt_alloc_owner], rax
  mov rax, 21518
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Pal_x46_ioctlSwinsz
vuna_Vuna_x46_Target_x46_Native_x46_Pal_x46_ioctlSwinsz:
  mov rax, 639
  mov [rip + rt_alloc_owner], rax
  mov rax, 21524
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Pal_x46_openPtmx
vuna_Vuna_x46_Target_x46_Native_x46_Pal_x46_openPtmx:
  mov rax, 640
  mov [rip + rt_alloc_owner], rax
  mov rax, 258
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Pal_x46_pollIn
vuna_Vuna_x46_Target_x46_Native_x46_Pal_x46_pollIn:
  mov rax, 641
  mov [rip + rt_alloc_owner], rax
  mov rax, 1
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Pal_x46_winsizeBytes
vuna_Vuna_x46_Target_x46_Native_x46_Pal_x46_winsizeBytes:
  mov rax, 642
  mov [rip + rt_alloc_owner], rax
  mov rax, 8
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Pal_x46_pollfdBytes
vuna_Vuna_x46_Target_x46_Native_x46_Pal_x46_pollfdBytes:
  mov rax, 643
  mov [rip + rt_alloc_owner], rax
  mov rax, 8
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Pal_x46_statBufBytes
vuna_Vuna_x46_Target_x46_Native_x46_Pal_x46_statBufBytes:
  mov rax, 644
  mov [rip + rt_alloc_owner], rax
  mov rax, 256
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Pal_x46_statOffMode
vuna_Vuna_x46_Target_x46_Native_x46_Pal_x46_statOffMode:
  mov rax, 645
  mov [rip + rt_alloc_owner], rax
  mov rax, 24
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Pal_x46_statOffSize
vuna_Vuna_x46_Target_x46_Native_x46_Pal_x46_statOffSize:
  mov rax, 646
  mov [rip + rt_alloc_owner], rax
  mov rax, 48
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Pal_x46_statOffMtime
vuna_Vuna_x46_Target_x46_Native_x46_Pal_x46_statOffMtime:
  mov rax, 647
  mov [rip + rt_alloc_owner], rax
  mov rax, 88
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Pal_x46_statModeTypeMask
vuna_Vuna_x46_Target_x46_Native_x46_Pal_x46_statModeTypeMask:
  mov rax, 648
  mov [rip + rt_alloc_owner], rax
  mov rax, 61440
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Pal_x46_statModeDir
vuna_Vuna_x46_Target_x46_Native_x46_Pal_x46_statModeDir:
  mov rax, 649
  mov [rip + rt_alloc_owner], rax
  mov rax, 16384
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Pal_x46_pathMaxBytes
vuna_Vuna_x46_Target_x46_Native_x46_Pal_x46_pathMaxBytes:
  mov rax, 650
  mov [rip + rt_alloc_owner], rax
  mov rax, 4096
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Pal_x46_pathMaxUsable
vuna_Vuna_x46_Target_x46_Native_x46_Pal_x46_pathMaxUsable:
  mov rax, 651
  mov [rip + rt_alloc_owner], rax
  mov rax, 4095
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Pal_x46_cpuSetBytes
vuna_Vuna_x46_Target_x46_Native_x46_Pal_x46_cpuSetBytes:
  mov rax, 652
  mov [rip + rt_alloc_owner], rax
  mov rax, 128
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Pal_x46_itimerBytes
vuna_Vuna_x46_Target_x46_Native_x46_Pal_x46_itimerBytes:
  mov rax, 653
  mov [rip + rt_alloc_owner], rax
  mov rax, 32
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Pal_x46_sigActBytes
vuna_Vuna_x46_Target_x46_Native_x46_Pal_x46_sigActBytes:
  mov rax, 654
  mov [rip + rt_alloc_owner], rax
  mov rax, 32
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Pal_x46_timespecBytes
vuna_Vuna_x46_Target_x46_Native_x46_Pal_x46_timespecBytes:
  mov rax, 655
  mov [rip + rt_alloc_owner], rax
  mov rax, 16
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Pal_x46_termiosBytes
vuna_Vuna_x46_Target_x46_Native_x46_Pal_x46_termiosBytes:
  mov rax, 656
  mov [rip + rt_alloc_owner], rax
  mov rax, 64
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Pal_x46_errnoEperm
vuna_Vuna_x46_Target_x46_Native_x46_Pal_x46_errnoEperm:
  mov rax, 657
  mov [rip + rt_alloc_owner], rax
  mov rax, 1
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Pal_x46_errnoEnoent
vuna_Vuna_x46_Target_x46_Native_x46_Pal_x46_errnoEnoent:
  mov rax, 658
  mov [rip + rt_alloc_owner], rax
  mov rax, 2
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Pal_x46_errnoEacces
vuna_Vuna_x46_Target_x46_Native_x46_Pal_x46_errnoEacces:
  mov rax, 659
  mov [rip + rt_alloc_owner], rax
  mov rax, 13
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Pal_x46_errnoEexist
vuna_Vuna_x46_Target_x46_Native_x46_Pal_x46_errnoEexist:
  mov rax, 660
  mov [rip + rt_alloc_owner], rax
  mov rax, 17
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Pal_x46_errnoEnotdir
vuna_Vuna_x46_Target_x46_Native_x46_Pal_x46_errnoEnotdir:
  mov rax, 661
  mov [rip + rt_alloc_owner], rax
  mov rax, 20
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Pal_x46_errnoEinval
vuna_Vuna_x46_Target_x46_Native_x46_Pal_x46_errnoEinval:
  mov rax, 662
  mov [rip + rt_alloc_owner], rax
  mov rax, 22
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Pal_x46_errnoEisdir
vuna_Vuna_x46_Target_x46_Native_x46_Pal_x46_errnoEisdir:
  mov rax, 663
  mov [rip + rt_alloc_owner], rax
  mov rax, 21
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Pal_x46_errnoEio
vuna_Vuna_x46_Target_x46_Native_x46_Pal_x46_errnoEio:
  mov rax, 664
  mov [rip + rt_alloc_owner], rax
  mov rax, 5
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Pal_x46_errnoEnospc
vuna_Vuna_x46_Target_x46_Native_x46_Pal_x46_errnoEnospc:
  mov rax, 665
  mov [rip + rt_alloc_owner], rax
  mov rax, 28
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Pal_x46_hostCodeOfErrno
vuna_Vuna_x46_Target_x46_Native_x46_Pal_x46_hostCodeOfErrno:
  mov rax, 666
  mov [rip + rt_alloc_owner], rax
  push rbp
  mov rbp, rsp
  sub rsp, 352
  mov qword ptr [rbp-8], 0
  mov rax, [rip + rt_caf_Vuna_x46_Target_x46_Native_x46_Pal_x46_errnoEnoent]
  mov qword ptr [rbp-16], rax
  mov rax, 1
  mov qword ptr [rbp-24], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-32], rax
  mov rax, [rbp-16]
  mov rdx, [rbp-32]
  mov qword ptr [rdx], rax
  mov rax, [rbp-24]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-40], rdx
  mov rax, [rip + rt_caf_Vuna_x46_Target_x46_Native_x46_Pal_x46_errnoEperm]
  mov qword ptr [rbp-48], rax
  mov rax, 2
  mov qword ptr [rbp-56], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-64], rax
  mov rax, [rbp-48]
  mov rdx, [rbp-64]
  mov qword ptr [rdx], rax
  mov rax, [rbp-56]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-72], rdx
  mov rax, [rip + rt_caf_Vuna_x46_Target_x46_Native_x46_Pal_x46_errnoEacces]
  mov qword ptr [rbp-80], rax
  mov rax, 2
  mov qword ptr [rbp-88], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-96], rax
  mov rax, [rbp-80]
  mov rdx, [rbp-96]
  mov qword ptr [rdx], rax
  mov rax, [rbp-88]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-104], rdx
  mov rax, [rip + rt_caf_Vuna_x46_Target_x46_Native_x46_Pal_x46_errnoEnospc]
  mov qword ptr [rbp-112], rax
  mov rax, 3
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
  mov rax, [rip + rt_caf_Vuna_x46_Target_x46_Native_x46_Pal_x46_errnoEnotdir]
  mov qword ptr [rbp-144], rax
  mov rax, 4
  mov qword ptr [rbp-152], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-160], rax
  mov rax, [rbp-144]
  mov rdx, [rbp-160]
  mov qword ptr [rdx], rax
  mov rax, [rbp-152]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-168], rdx
  mov rax, [rip + rt_caf_Vuna_x46_Target_x46_Native_x46_Pal_x46_errnoEisdir]
  mov qword ptr [rbp-176], rax
  mov rax, 5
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
  mov rax, [rip + rt_caf_Vuna_x46_Target_x46_Native_x46_Pal_x46_errnoEexist]
  mov qword ptr [rbp-208], rax
  mov rax, 6
  mov qword ptr [rbp-216], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-224], rax
  mov rax, [rbp-208]
  mov rdx, [rbp-224]
  mov qword ptr [rdx], rax
  mov rax, [rbp-216]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-232], rdx
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-240], rax
  call rt_alloc32
  mov qword ptr [rbp-248], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-232]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-240]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-256], rdx
  call rt_alloc32
  mov qword ptr [rbp-264], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-200]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-256]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-272], rdx
  call rt_alloc32
  mov qword ptr [rbp-280], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-168]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-272]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-288], rdx
  call rt_alloc32
  mov qword ptr [rbp-296], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-136]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-288]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-304], rdx
  call rt_alloc32
  mov qword ptr [rbp-312], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-104]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-304]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-320], rdx
  call rt_alloc32
  mov qword ptr [rbp-328], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-72]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-320]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-336], rdx
  call rt_alloc32
  mov qword ptr [rbp-344], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-40]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-336]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Pal_x46_hostCodeOther
vuna_Vuna_x46_Target_x46_Native_x46_Pal_x46_hostCodeOther:
  mov rax, 667
  mov [rip + rt_alloc_owner], rax
  mov rax, 9
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Pal_x46_hostCodeTooMany
vuna_Vuna_x46_Target_x46_Native_x46_Pal_x46_hostCodeTooMany:
  mov rax, 668
  mov [rip + rt_alloc_owner], rax
  mov rax, 10
  ret
.section .note.GNU-stack,"",@progbits
