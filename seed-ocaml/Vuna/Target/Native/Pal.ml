open Vuna_runtime
# 22 "app/Vuna/Target/Native/Pal.vuna"
let v_sysNr = (fun (mc0 : string) -> (if (mc0 = "read") then 0 else (if (mc0 = "write") then 1 else (if (mc0 = "close") then 3 else (if (mc0 = "lseek") then 8 else (if (mc0 = "mmap") then 9 else (if (mc0 = "mprotect") then 10 else (if (mc0 = "munmap") then 11 else (if (mc0 = "rt_sigaction") then 13 else (if (mc0 = "rt_sigprocmask") then 14 else (if (mc0 = "rt_sigreturn") then 15 else (if (mc0 = "ioctl") then 16 else (if (mc0 = "sched_yield") then 24 else (if (mc0 = "nanosleep") then 35 else (if (mc0 = "setitimer") then 38 else (if (mc0 = "getpid") then 39 else (if (mc0 = "fork") then 57 else (if (mc0 = "clone") then 56 else (if (mc0 = "execve") then 59 else (if (mc0 = "exit") then 60 else (if (mc0 = "exit_group") then 231 else (if (mc0 = "wait4") then 61 else (if (mc0 = "kill") then 62 else (if (mc0 = "getcwd") then 79 else (if (mc0 = "chdir") then 80 else (if (mc0 = "rename") then 82 else (if (mc0 = "rmdir") then 84 else (if (mc0 = "readlink") then 89 else (if (mc0 = "setpgid") then 109 else (if (mc0 = "getpgid") then 121 else (if (mc0 = "gettid") then 186 else (if (mc0 = "futex") then 202 else (if (mc0 = "arch_prctl") then 158 else (if (mc0 = "sched_setaffinity") then 203 else (if (mc0 = "sched_getaffinity") then 204 else (if (mc0 = "getdents64") then 217 else (if (mc0 = "clock_gettime") then 228 else (if (mc0 = "pipe2") then 293 else (if (mc0 = "openat") then 257 else (if (mc0 = "mkdirat") then 258 else (if (mc0 = "newfstatat") then 262 else (if (mc0 = "unlinkat") then 263 else (if (mc0 = "symlinkat") then 266 else (-1))))))))))))))))))))))))))))))))))))))))))))

# 71 "app/Vuna/Target/Native/Pal.vuna"
let v_atFdCwd = (-100)

# 75 "app/Vuna/Target/Native/Pal.vuna"
let v_openWriteCreateTrunc = 577

# 80 "app/Vuna/Target/Native/Pal.vuna"
let v_openObsAppend = 525377

# 84 "app/Vuna/Target/Native/Pal.vuna"
let v_oCloexec = 524288

# 88 "app/Vuna/Target/Native/Pal.vuna"
let v_seekSet = 0

# 92 "app/Vuna/Target/Native/Pal.vuna"
let v_mmapProtReadWrite = 3

# 96 "app/Vuna/Target/Native/Pal.vuna"
let v_mmapFlagsAnonNoReserve = 16418

# 100 "app/Vuna/Target/Native/Pal.vuna"
let v_protNone = 0

# 104 "app/Vuna/Target/Native/Pal.vuna"
let v_futexWaitPrivate = 128

# 107 "app/Vuna/Target/Native/Pal.vuna"
let v_futexWakePrivate = 129

# 111 "app/Vuna/Target/Native/Pal.vuna"
let v_cloneThreadFlags = 855808

# 115 "app/Vuna/Target/Native/Pal.vuna"
let v_archSetFs = 4098

# 119 "app/Vuna/Target/Native/Pal.vuna"
let v_modeFileDefault = 438

# 122 "app/Vuna/Target/Native/Pal.vuna"
let v_modeDirDefault = 493

# 126 "app/Vuna/Target/Native/Pal.vuna"
let v_atSymlinkNofollow = 256

# 130 "app/Vuna/Target/Native/Pal.vuna"
let v_ioctlTcgets = 21505

# 137 "app/Vuna/Target/Native/Pal.vuna"
let v_statBufBytes = 256

# 140 "app/Vuna/Target/Native/Pal.vuna"
let v_statOffMode = 24

# 143 "app/Vuna/Target/Native/Pal.vuna"
let v_statOffSize = 48

# 147 "app/Vuna/Target/Native/Pal.vuna"
let v_statOffMtime = 88

# 150 "app/Vuna/Target/Native/Pal.vuna"
let v_statModeTypeMask = 61440

# 153 "app/Vuna/Target/Native/Pal.vuna"
let v_statModeDir = 16384

# 157 "app/Vuna/Target/Native/Pal.vuna"
let v_pathMaxBytes = 4096

# 160 "app/Vuna/Target/Native/Pal.vuna"
let v_pathMaxUsable = 4095

# 164 "app/Vuna/Target/Native/Pal.vuna"
let v_cpuSetBytes = 128

# 168 "app/Vuna/Target/Native/Pal.vuna"
let v_itimerBytes = 32

# 171 "app/Vuna/Target/Native/Pal.vuna"
let v_sigActBytes = 32

# 174 "app/Vuna/Target/Native/Pal.vuna"
let v_timespecBytes = 16

# 177 "app/Vuna/Target/Native/Pal.vuna"
let v_termiosBytes = 64

# 183 "app/Vuna/Target/Native/Pal.vuna"
let v_errnoEperm = 1

# 186 "app/Vuna/Target/Native/Pal.vuna"
let v_errnoEnoent = 2

# 189 "app/Vuna/Target/Native/Pal.vuna"
let v_errnoEacces = 13

# 192 "app/Vuna/Target/Native/Pal.vuna"
let v_errnoEexist = 17

# 195 "app/Vuna/Target/Native/Pal.vuna"
let v_errnoEnotdir = 20

# 199 "app/Vuna/Target/Native/Pal.vuna"
let v_errnoEinval = 22

# 202 "app/Vuna/Target/Native/Pal.vuna"
let v_errnoEisdir = 21

# 205 "app/Vuna/Target/Native/Pal.vuna"
let v_errnoEnospc = 28

# 210 "app/Vuna/Target/Native/Pal.vuna"
let v_hostCodeOfErrno = (Core.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = v_errnoEnoent; B_dData_dTuple.f_Tuple2_t2_u1 = 1 }, (Core.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = v_errnoEperm; B_dData_dTuple.f_Tuple2_t2_u1 = 2 }, (Core.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = v_errnoEacces; B_dData_dTuple.f_Tuple2_t2_u1 = 2 }, (Core.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = v_errnoEnospc; B_dData_dTuple.f_Tuple2_t2_u1 = 3 }, (Core.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = v_errnoEnotdir; B_dData_dTuple.f_Tuple2_t2_u1 = 4 }, (Core.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = v_errnoEisdir; B_dData_dTuple.f_Tuple2_t2_u1 = 5 }, (Core.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = v_errnoEexist; B_dData_dTuple.f_Tuple2_t2_u1 = 6 }, Core.C_List_Nil))))))))))))))

# 222 "app/Vuna/Target/Native/Pal.vuna"
let v_hostCodeOther = 9

# 228 "app/Vuna/Target/Native/Pal.vuna"
let v_hostCodeTooMany = 10
