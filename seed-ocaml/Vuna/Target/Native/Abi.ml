open Vuna_runtime
# 32 "app/Vuna/Target/Native/Abi.vuna"
let v_nativeRuntimeModule = (Core.C_List__x58__x58_ ("runtime", Core.C_List_Nil))

# 36 "app/Vuna/Target/Native/Abi.vuna"
let v_nativeArgRegs = (Core.C_List__x58__x58_ (Vuna_dTarget_dNative_dModel.C_Reg_Rdi, (Core.C_List__x58__x58_ (Vuna_dTarget_dNative_dModel.C_Reg_Rsi, (Core.C_List__x58__x58_ (Vuna_dTarget_dNative_dModel.C_Reg_Rdx, (Core.C_List__x58__x58_ (Vuna_dTarget_dNative_dModel.C_Reg_Rcx, (Core.C_List__x58__x58_ (Vuna_dTarget_dNative_dModel.C_Reg_R8, (Core.C_List__x58__x58_ (Vuna_dTarget_dNative_dModel.C_Reg_R9, Core.C_List_Nil))))))))))))

# 40 "app/Vuna/Target/Native/Abi.vuna"
let v_nativeMaxArgs = 6

# 46 "app/Vuna/Target/Native/Abi.vuna"
let v_nativeStackArgOff = (fun (i : int) -> (16 + (8 * (i - v_nativeMaxArgs))))

# 51 "app/Vuna/Target/Native/Abi.vuna"
let v_nativeDescriptorOff = (0 - 8)

# 55 "app/Vuna/Target/Native/Abi.vuna"
let v_nativeSlotOff = (fun (slot : int) -> (0 - (8 * (slot + 2))))

# 59 "app/Vuna/Target/Native/Abi.vuna"
let v_nativeFrameBytes = (fun (slots : int) -> (let raw = (8 * (slots + 1)) in (if (raw = 0) then 0 else ((if 16 = 0 then failwith "division by zero" else (raw + 15) / 16) * 16))))

# 66 "app/Vuna/Target/Native/Abi.vuna"
let v_nativeStackArgCount = (fun (arity : int) (regs : int) -> (let k = (arity - regs) in (if (k <= 0) then 0 else k)))

# 73 "app/Vuna/Target/Native/Abi.vuna"
let v_nativeStackPadBytes = (fun (k : int) -> (if ((k - ((if 2 = 0 then failwith "division by zero" else k / 2) * 2)) = 1) then 8 else 0))

# 78 "app/Vuna/Target/Native/Abi.vuna"
let v_nativeTailRoomBytes = (fun (k : int) -> ((8 * k) + (v_nativeStackPadBytes k)))

# 82 "app/Vuna/Target/Native/Abi.vuna"
let v_nativeMaxInt = 4611686018427387903

# 86 "app/Vuna/Target/Native/Abi.vuna"
let v_nativeMinInt = ((-4611686018427387903) - 1)

# 90 "app/Vuna/Target/Native/Abi.vuna"
let v_sameReg = (fun (a : Vuna_dTarget_dNative_dModel.t_Reg) (b : Vuna_dTarget_dNative_dModel.t_Reg) -> ((Vuna_dTarget_dNative_dModel.v_regText a) = (Vuna_dTarget_dNative_dModel.v_regText b)))

# 97 "app/Vuna/Target/Native/Abi.vuna"
let v_nativeStrHeaderBytes = 8

# 101 "app/Vuna/Target/Native/Abi.vuna"
let v_nativeBlockHeaderBytes = 8

# 105 "app/Vuna/Target/Native/Abi.vuna"
let v_nativeMarkFlag = 1

# 108 "app/Vuna/Target/Native/Abi.vuna"
let v_nativeFreeFlag = 2

# 112 "app/Vuna/Target/Native/Abi.vuna"
let v_nativeLeafFlag = 4

# 116 "app/Vuna/Target/Native/Abi.vuna"
let v_nativeOldFlag = 8

# 120 "app/Vuna/Target/Native/Abi.vuna"
let v_nativeMinBlockBytes = 16

# 124 "app/Vuna/Target/Native/Abi.vuna"
let v_nativeMaxClassBytes = 67108864

# 128 "app/Vuna/Target/Native/Abi.vuna"
let v_nativeClassCount = 23

# 132 "app/Vuna/Target/Native/Abi.vuna"
let v_nativeFreeTableBytes = 256

# 137 "app/Vuna/Target/Native/Abi.vuna"
let v_nativeSegHeaderBytes = 48

# 141 "app/Vuna/Target/Native/Abi.vuna"
let v_nativeHeapBytes = 1048576

# 145 "app/Vuna/Target/Native/Abi.vuna"
let v_nativeCardShift = 9

# 148 "app/Vuna/Target/Native/Abi.vuna"
let v_nativeCardBytes = 512

# 152 "app/Vuna/Target/Native/Abi.vuna"
let v_nativeHeapCardsLabel = "rt_heap_cards"

# 155 "app/Vuna/Target/Native/Abi.vuna"
let v_nativeHeapCardTableBytes = (
# 155 "app/Vuna/Target/Native/Abi.vuna"
try (if v_nativeCardBytes = 0 then failwith "division by zero" else ((v_nativeHeapBytes + v_nativeCardBytes) - 1) / v_nativeCardBytes) with dt_at_exn -> dt_at_reraise "app/Vuna/Target/Native/Abi.vuna:155:68" dt_at_exn)

# 159 "app/Vuna/Target/Native/Abi.vuna"
let v_nativeHeapSegLabel = "rt_heap_seg"

# 163 "app/Vuna/Target/Native/Abi.vuna"
let v_nativeHeapLabel = "rt_heap"

# 167 "app/Vuna/Target/Native/Abi.vuna"
let v_nativeHeapEndLabel = "rt_heap_end"

# 171 "app/Vuna/Target/Native/Abi.vuna"
let v_nativeHeapPtrLabel = "rt_heap_ptr"

# 175 "app/Vuna/Target/Native/Abi.vuna"
let v_nativeArenaEndLabel = "rt_arena_end"

# 179 "app/Vuna/Target/Native/Abi.vuna"
let v_nativeSegsLabel = "rt_segs"

# 183 "app/Vuna/Target/Native/Abi.vuna"
let v_nativeCurSegLabel = "rt_cur_seg"

# 187 "app/Vuna/Target/Native/Abi.vuna"
let v_nativeFreeTableLabel = "rt_free_tbl"

# 191 "app/Vuna/Target/Native/Abi.vuna"
let v_nativeHugeFreeLabel = "rt_huge_free"

# 201 "app/Vuna/Target/Native/Abi.vuna"
let v_nativeGcMinDefaultBytes = 4194304

# 205 "app/Vuna/Target/Native/Abi.vuna"
let v_nativeMemLimitLabel = "rt_mem_limit"

# 210 "app/Vuna/Target/Native/Abi.vuna"
let v_nativeMemSlackBytes = 268435456

# 217 "app/Vuna/Target/Native/Abi.vuna"
let v_nativeStackTopLabel = "rt_stack_top"

# 221 "app/Vuna/Target/Native/Abi.vuna"
let v_nativeGcForceMajorLabel = "rt_gc_force_major"

# 225 "app/Vuna/Target/Native/Abi.vuna"
let v_nativeThreadCountLabel = "rt_thread_count"

# 232 "app/Vuna/Target/Native/Abi.vuna"
let v_nativeTcbSelfOff = 0

# 235 "app/Vuna/Target/Native/Abi.vuna"
let v_nativeTcbStackTopOff = 8

# 238 "app/Vuna/Target/Native/Abi.vuna"
let v_nativeTcbSavedRspOff = 16

# 242 "app/Vuna/Target/Native/Abi.vuna"
let v_nativeTcbStateOff = 24

# 247 "app/Vuna/Target/Native/Abi.vuna"
let v_nativeTcbHostStatusOff = 32

# 253 "app/Vuna/Target/Native/Abi.vuna"
let v_nativeTcbScratchOff = 40

# 259 "app/Vuna/Target/Native/Abi.vuna"
let v_nativeTcbCleanupOff = 48

# 263 "app/Vuna/Target/Native/Abi.vuna"
let v_nativeTcbIdOff = 56

# 269 "app/Vuna/Target/Native/Abi.vuna"
let v_nativeTcbMagicOff = 64

# 272 "app/Vuna/Target/Native/Abi.vuna"
let v_nativeTcbMagic = 1413697057

# 279 "app/Vuna/Target/Native/Abi.vuna"
let v_nativeTcbRetiredOff = 72

# 291 "app/Vuna/Target/Native/Abi.vuna"
let v_scratchPathOff = 0

# 295 "app/Vuna/Target/Native/Abi.vuna"
let v_scratchPath2Off = (v_scratchPathOff + Vuna_dTarget_dNative_dPal.v_pathMaxBytes)

# 299 "app/Vuna/Target/Native/Abi.vuna"
let v_scratchStatOff = (v_scratchPath2Off + Vuna_dTarget_dNative_dPal.v_pathMaxBytes)

# 303 "app/Vuna/Target/Native/Abi.vuna"
let v_scratchDirBufOff = (v_scratchStatOff + Vuna_dTarget_dNative_dPal.v_statBufBytes)

# 308 "app/Vuna/Target/Native/Abi.vuna"
let v_dirNamesPointersCap = 32768

# 311 "app/Vuna/Target/Native/Abi.vuna"
let v_dirNamesPointersBytes = 262144

# 314 "app/Vuna/Target/Native/Abi.vuna"
let v_dirNamesArenaBytes = 2097152

# 317 "app/Vuna/Target/Native/Abi.vuna"
let v_dirNamesRegionBytes = 2359296

# 320 "app/Vuna/Target/Native/Abi.vuna"
let v_scratchDirNamesOff = (v_scratchDirBufOff + 32768)

# 325 "app/Vuna/Target/Native/Abi.vuna"
let v_scratchCmdOff = (v_scratchDirNamesOff + v_dirNamesRegionBytes)

# 330 "app/Vuna/Target/Native/Abi.vuna"
let v_scratchPipeOff = (v_scratchCmdOff + 65536)

# 334 "app/Vuna/Target/Native/Abi.vuna"
let v_scratchPipe2Off = (v_scratchPipeOff + 8)

# 337 "app/Vuna/Target/Native/Abi.vuna"
let v_scratchSpawnArgvOff = (v_scratchPipeOff + Vuna_dTarget_dNative_dPal.v_pathMaxBytes)

# 340 "app/Vuna/Target/Native/Abi.vuna"
let v_scratchSpawnBufOff = (v_scratchSpawnArgvOff + 2048)

# 343 "app/Vuna/Target/Native/Abi.vuna"
let v_scratchShArgvOff = (v_scratchSpawnBufOff + 65536)

# 347 "app/Vuna/Target/Native/Abi.vuna"
let v_scratchReadOff = (v_scratchShArgvOff + 32)

# 351 "app/Vuna/Target/Native/Abi.vuna"
let v_scratchTsOff = (v_scratchReadOff + 8388608)

# 354 "app/Vuna/Target/Native/Abi.vuna"
let v_scratchTermiosOff = (v_scratchTsOff + Vuna_dTarget_dNative_dPal.v_timespecBytes)

# 358 "app/Vuna/Target/Native/Abi.vuna"
let v_scratchWinsizeOff = (v_scratchTermiosOff + Vuna_dTarget_dNative_dPal.v_termiosBytes)

# 361 "app/Vuna/Target/Native/Abi.vuna"
let v_scratchPollOff = (v_scratchWinsizeOff + Vuna_dTarget_dNative_dPal.v_winsizeBytes)

# 364 "app/Vuna/Target/Native/Abi.vuna"
let v_scratchPtyOff = (v_scratchPollOff + Vuna_dTarget_dNative_dPal.v_pollfdBytes)

# 368 "app/Vuna/Target/Native/Abi.vuna"
let v_scratchAffinityOff = (v_scratchPtyOff + 8)

# 372 "app/Vuna/Target/Native/Abi.vuna"
let v_scratchEnvChildOff = (v_scratchAffinityOff + Vuna_dTarget_dNative_dPal.v_cpuSetBytes)

# 376 "app/Vuna/Target/Native/Abi.vuna"
let v_scratchBytes = (v_scratchEnvChildOff + 8192)

# 380 "app/Vuna/Target/Native/Abi.vuna"
let v_nativeMainTcbLabel = "rt_main_tcb"

# 386 "app/Vuna/Target/Native/Abi.vuna"
let v_threadSlots = 4096

# 390 "app/Vuna/Target/Native/Abi.vuna"
let v_nativeThreadTabLabel = "rt_thread_tab"

# 394 "app/Vuna/Target/Native/Abi.vuna"
let v_nativeLiveThreadsLabel = "rt_live_threads"

# 398 "app/Vuna/Target/Native/Abi.vuna"
let v_nativeParkedLabel = "rt_parked_threads"

# 404 "app/Vuna/Target/Native/Abi.vuna"
let v_nativeThreadHiLabel = "rt_thread_hi"

# 408 "app/Vuna/Target/Native/Abi.vuna"
let v_nativeThreadEventLabel = "rt_thread_event"

# 412 "app/Vuna/Target/Native/Abi.vuna"
let v_nativeGcRequestedLabel = "rt_gc_requested"

# 416 "app/Vuna/Target/Native/Abi.vuna"
let v_nativeGcEpochLabel = "rt_gc_epoch"

# 421 "app/Vuna/Target/Native/Abi.vuna"
let v_nativeCafBeginLabel = "rt_caf_begin"

# 424 "app/Vuna/Target/Native/Abi.vuna"
let v_nativeCafEndLabel = "rt_caf_end"

# 441 "app/Vuna/Target/Native/Abi.vuna"
let v_nativePrologueOf = (fun (frame : int) (holes : int Core.t_List) -> ((B_dData_dList.v_append (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IPush (Vuna_dTarget_dNative_dModel.C_Reg_Rbp)), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rbp)), (Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rsp)))), Core.C_List_Nil))))) ((B_dData_dList.v_append (if (frame = 0) then Core.C_List_Nil else (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IBinReg ("sub", Vuna_dTarget_dNative_dModel.C_Reg_Rsp, (Vuna_dTarget_dNative_dModel.C_Operand_OpImm (frame)))), Core.C_List_Nil)))) (if (frame = 0) then Core.C_List_Nil else (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, v_nativeDescriptorOff)), (Vuna_dTarget_dNative_dModel.C_Operand_OpImm (0)))), ((B_dData_dList.v_map (fun (off : int) -> (Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, (0 - off))), (Vuna_dTarget_dNative_dModel.C_Operand_OpImm (0)))))) holes)))))))

# 436 "app/Vuna/Target/Native/Abi.vuna"
let v_nativePrologue = (fun (frame : int) -> ((v_nativePrologueOf frame) Core.C_List_Nil))

# 448 "app/Vuna/Target/Native/Abi.vuna"
let v_nativeEpilogue = (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rsp)), (Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rbp)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IPop (Vuna_dTarget_dNative_dModel.C_Reg_Rbp)), (Core.C_List__x58__x58_ (Vuna_dTarget_dNative_dModel.C_Instr_IRet, Core.C_List_Nil))))))

# 452 "app/Vuna/Target/Native/Abi.vuna"
let[@tail_mod_cons] rec v_mapRetTo = (fun (mc0 : string) (mc1 : Vuna_dTarget_dNative_dModel.t_Instr Core.t_List) -> (match mc1 with
  | Core.C_List__x58__x58_ (dtb__0, dtb__1) -> (match dtb__0 with
  | Vuna_dTarget_dNative_dModel.C_Instr_IRet -> (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IJmp (mc0)), ((v_mapRetTo mc0) dtb__1)))
  | _ -> (Core.C_List__x58__x58_ (dtb__0, ((v_mapRetTo mc0) dtb__1)))
)
  | Core.C_List_Nil -> Core.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 479 "app/Vuna/Target/Native/Abi.vuna"
let v_isNativeNameChar = (fun (c : int) -> (if (if (if (if (c >= 48) then (c <= 57) else false) then true else (if (c >= 65) then (c <= 90) else false)) then true else (if (c >= 97) then (c <= 122) else false)) then true else (c = 95)))

# 482 "app/Vuna/Target/Native/Abi.vuna"
let v_nativeNameChar = (fun (c : int) -> (if (v_isNativeNameChar c) then (Core.dtp_pack (Core.C_List__x58__x58_ (c, Core.C_List_Nil))) else (String.concat "" ["_x"; (string_of_int c); "_"])))

# 486 "app/Vuna/Target/Native/Abi.vuna"
let v_nativeName = (fun (name : string) -> (Core.dtp_pack ((B_dData_dList.v_concatMap (fun (c : int) -> (Core.dtp_unpack (v_nativeNameChar c)))) (Core.dtp_unpack name))))

# 428 "app/Vuna/Target/Native/Abi.vuna"
let v_nativeCafCellLabel = (fun (name : string) -> ("rt_caf_" ^ (v_nativeName name)))

# 490 "app/Vuna/Target/Native/Abi.vuna"
let v_nativeFuncLabel = (fun (name : string) -> ("vuna_" ^ (v_nativeName name)))

# 494 "app/Vuna/Target/Native/Abi.vuna"
let v_nativeRtLabel = (fun (name : string) -> ("rt_" ^ (v_nativeName name)))

# 460 "app/Vuna/Target/Native/Abi.vuna"
let v_rtFunc = (fun (name : string) (frame : int) (body : Vuna_dTarget_dNative_dModel.t_Instr Core.t_List) -> (let endLabel = ((v_nativeRtLabel name) ^ "_end") in (let actual = (frame + 8) in { Vuna_dTarget_dNative_dModel.f_NativeFunc_nfLabel = (v_nativeRtLabel name); Vuna_dTarget_dNative_dModel.f_NativeFunc_nfFrame = actual; Vuna_dTarget_dNative_dModel.f_NativeFunc_nfBody = ((B_dData_dList.v_append (v_nativePrologue actual)) ((B_dData_dList.v_append ((v_mapRetTo endLabel) body)) ((B_dData_dList.v_append (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ILabel (endLabel)), Core.C_List_Nil))) v_nativeEpilogue))); Vuna_dTarget_dNative_dModel.f_NativeFunc_nfModule = v_nativeRuntimeModule })))

# 473 "app/Vuna/Target/Native/Abi.vuna"
let v_rtRawFunc = (fun (name : string) (body : Vuna_dTarget_dNative_dModel.t_Instr Core.t_List) -> { Vuna_dTarget_dNative_dModel.f_NativeFunc_nfLabel = (v_nativeRtLabel name); Vuna_dTarget_dNative_dModel.f_NativeFunc_nfFrame = 0; Vuna_dTarget_dNative_dModel.f_NativeFunc_nfBody = body; Vuna_dTarget_dNative_dModel.f_NativeFunc_nfModule = v_nativeRuntimeModule })

# 498 "app/Vuna/Target/Native/Abi.vuna"
let v_nativeGlobalValueLabel = (fun (name : string) -> ("vuna_gv_" ^ (v_nativeName name)))

# 502 "app/Vuna/Target/Native/Abi.vuna"
let v_nativeRtValueLabel = (fun (sym : string) -> ("rt_gv_" ^ (v_nativeName sym)))

# 507 "app/Vuna/Target/Native/Abi.vuna"
let v_nativeAllocClassLabel = (fun (cls : int) -> (v_nativeRtLabel ("alloc" ^ (string_of_int cls))))

# 511 "app/Vuna/Target/Native/Abi.vuna"
let v_nativeEntryLabel = "_start"

# 516 "app/Vuna/Target/Native/Abi.vuna"
let v_nativeJumpLabel = (fun (n : int) -> (".L" ^ (string_of_int n)))

# 520 "app/Vuna/Target/Native/Abi.vuna"
let v_nativeDataLabel = (fun (name : string) -> ("rt_data_" ^ (v_nativeName name)))

# 524 "app/Vuna/Target/Native/Abi.vuna"
let v_nativeStrLitLabel = (fun (n : int) -> (".Llit_" ^ (string_of_int n)))

# 528 "app/Vuna/Target/Native/Abi.vuna"
let v_nativeFloatLitLabel = (fun (n : int) -> (".Lflt_" ^ (string_of_int n)))
