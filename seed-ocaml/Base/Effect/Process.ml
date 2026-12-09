open Vuna_runtime
type t_ChildReadResult = C_ChildReadResult_ChildData of (string) | C_ChildReadResult_ChildEof | C_ChildReadResult_ChildTimeout
and t_ProcessOp = C_ProcessOp_SelfArgs | C_ProcessOp_SelfExit of (int) | C_ProcessOp_ChildRunIn of (string) * (string Core.t_List) | C_ProcessOp_ChildSpawn of (string Core.t_List) | C_ProcessOp_ChildWait of (int) | C_ProcessOp_ChildSpawnPiped of (string Core.t_List) | C_ProcessOp_ChildSpawnPty of (int) * (int) * (string Core.t_List) | C_ProcessOp_ChildWrite of (int) * (string) | C_ProcessOp_ChildRead of (int) * (int) * (int) | C_ProcessOp_ChildClose of (int) | C_ProcessOp_ChildResize of (int) * (int) * (int)
and t_ProcessError = C_ProcessError_ProcessNoDir of (string) | C_ProcessError_ProcessLaunchDenied of (string) | C_ProcessError_ProcessTooManyChildren of (string) | C_ProcessError_ProcessHostIo of (string)
and t_ProcessErrorOp = C_ProcessErrorOp_ProcessFail of (t_ProcessError)

# 60 "Base/Effect/Process.vuna"
let v_selfArgs = (fun (n : string) -> (((((Core.v_sendCoreId "process") n) 485051770) (dtp_effectId n)) C_ProcessOp_SelfArgs))

# 60 "Base/Effect/Process.vuna"
let v_selfArgs_u_udirect = (fun (n : string) _u_ueffTok -> ((((((Core.v_sendCoreId_u_udirect "process") n) 485051770) (dtp_effectId n)) C_ProcessOp_SelfArgs) _u_ueffTok))

# 64 "Base/Effect/Process.vuna"
let v_selfExit = (fun (n : string) (c : int) -> (((((Core.v_sendCoreId "process") n) 485051770) (dtp_effectId n)) (C_ProcessOp_SelfExit (c))))

# 64 "Base/Effect/Process.vuna"
let v_selfExit_u_udirect = (fun (n : string) (c : int) _u_ueffTok -> ((((((Core.v_sendCoreId_u_udirect "process") n) 485051770) (dtp_effectId n)) (C_ProcessOp_SelfExit (c))) _u_ueffTok))

# 68 "Base/Effect/Process.vuna"
let v_childRunIn = (fun (n : string) (dir : string) (args : string Core.t_List) -> (((((Core.v_sendCoreId "process") n) 485051770) (dtp_effectId n)) (C_ProcessOp_ChildRunIn (dir, args))))

# 68 "Base/Effect/Process.vuna"
let v_childRunIn_u_udirect = (fun (n : string) (dir : string) (args : string Core.t_List) _u_ueffTok -> ((((((Core.v_sendCoreId_u_udirect "process") n) 485051770) (dtp_effectId n)) (C_ProcessOp_ChildRunIn (dir, args))) _u_ueffTok))

# 74 "Base/Effect/Process.vuna"
let v_childSpawn = (fun (n : string) (args : string Core.t_List) -> (((((Core.v_sendCoreId "process") n) 485051770) (dtp_effectId n)) (C_ProcessOp_ChildSpawn (args))))

# 74 "Base/Effect/Process.vuna"
let v_childSpawn_u_udirect = (fun (n : string) (args : string Core.t_List) _u_ueffTok -> ((((((Core.v_sendCoreId_u_udirect "process") n) 485051770) (dtp_effectId n)) (C_ProcessOp_ChildSpawn (args))) _u_ueffTok))

# 80 "Base/Effect/Process.vuna"
let v_childWait = (fun (n : string) (h : int) -> (((((Core.v_sendCoreId "process") n) 485051770) (dtp_effectId n)) (C_ProcessOp_ChildWait (h))))

# 80 "Base/Effect/Process.vuna"
let v_childWait_u_udirect = (fun (n : string) (h : int) _u_ueffTok -> ((((((Core.v_sendCoreId_u_udirect "process") n) 485051770) (dtp_effectId n)) (C_ProcessOp_ChildWait (h))) _u_ueffTok))

# 84 "Base/Effect/Process.vuna"
let v_childSpawnPiped = (fun (n : string) (args : string Core.t_List) -> (((((Core.v_sendCoreId "process") n) 485051770) (dtp_effectId n)) (C_ProcessOp_ChildSpawnPiped (args))))

# 84 "Base/Effect/Process.vuna"
let v_childSpawnPiped_u_udirect = (fun (n : string) (args : string Core.t_List) _u_ueffTok -> ((((((Core.v_sendCoreId_u_udirect "process") n) 485051770) (dtp_effectId n)) (C_ProcessOp_ChildSpawnPiped (args))) _u_ueffTok))

# 88 "Base/Effect/Process.vuna"
let v_childSpawnPty = (fun (n : string) (cols : int) (rows : int) (args : string Core.t_List) -> (((((Core.v_sendCoreId "process") n) 485051770) (dtp_effectId n)) (C_ProcessOp_ChildSpawnPty (cols, rows, args))))

# 88 "Base/Effect/Process.vuna"
let v_childSpawnPty_u_udirect = (fun (n : string) (cols : int) (rows : int) (args : string Core.t_List) _u_ueffTok -> ((((((Core.v_sendCoreId_u_udirect "process") n) 485051770) (dtp_effectId n)) (C_ProcessOp_ChildSpawnPty (cols, rows, args))) _u_ueffTok))

# 93 "Base/Effect/Process.vuna"
let v_childWrite = (fun (n : string) (h : int) (s : string) -> (((((Core.v_sendCoreId "process") n) 485051770) (dtp_effectId n)) (C_ProcessOp_ChildWrite (h, s))))

# 93 "Base/Effect/Process.vuna"
let v_childWrite_u_udirect = (fun (n : string) (h : int) (s : string) _u_ueffTok -> ((((((Core.v_sendCoreId_u_udirect "process") n) 485051770) (dtp_effectId n)) (C_ProcessOp_ChildWrite (h, s))) _u_ueffTok))

# 97 "Base/Effect/Process.vuna"
let v_childRead = (fun (n : string) (h : int) (maxBytes : int) (timeoutMicros : int) -> (((((Core.v_sendCoreId "process") n) 485051770) (dtp_effectId n)) (C_ProcessOp_ChildRead (h, maxBytes, timeoutMicros))))

# 97 "Base/Effect/Process.vuna"
let v_childRead_u_udirect = (fun (n : string) (h : int) (maxBytes : int) (timeoutMicros : int) _u_ueffTok -> ((((((Core.v_sendCoreId_u_udirect "process") n) 485051770) (dtp_effectId n)) (C_ProcessOp_ChildRead (h, maxBytes, timeoutMicros))) _u_ueffTok))

# 102 "Base/Effect/Process.vuna"
let v_childClose = (fun (n : string) (h : int) -> (((((Core.v_sendCoreId "process") n) 485051770) (dtp_effectId n)) (C_ProcessOp_ChildClose (h))))

# 102 "Base/Effect/Process.vuna"
let v_childClose_u_udirect = (fun (n : string) (h : int) _u_ueffTok -> ((((((Core.v_sendCoreId_u_udirect "process") n) 485051770) (dtp_effectId n)) (C_ProcessOp_ChildClose (h))) _u_ueffTok))

# 106 "Base/Effect/Process.vuna"
let v_childResize = (fun (n : string) (h : int) (cols : int) (rows : int) -> (((((Core.v_sendCoreId "process") n) 485051770) (dtp_effectId n)) (C_ProcessOp_ChildResize (h, cols, rows))))

# 106 "Base/Effect/Process.vuna"
let v_childResize_u_udirect = (fun (n : string) (h : int) (cols : int) (rows : int) _u_ueffTok -> ((((((Core.v_sendCoreId_u_udirect "process") n) 485051770) (dtp_effectId n)) (C_ProcessOp_ChildResize (h, cols, rows))) _u_ueffTok))

# 126 "Base/Effect/Process.vuna"
let v_processFail = (fun (n : string) (e : t_ProcessError) -> (((((Core.v_sendCoreId "process-error") n) 44116993) (dtp_effectId n)) (C_ProcessErrorOp_ProcessFail (e))))

# 126 "Base/Effect/Process.vuna"
let v_processFail_u_udirect = (fun (n : string) (e : t_ProcessError) _u_ueffTok -> ((((((Core.v_sendCoreId_u_udirect "process-error") n) 44116993) (dtp_effectId n)) (C_ProcessErrorOp_ProcessFail (e))) _u_ueffTok))

# 130 "Base/Effect/Process.vuna"
let v_processErrorOfCode = (fun (mc0 : string) (mc1 : int) -> (if (mc1 = 1) then (C_ProcessError_ProcessNoDir (mc0)) else (if (mc1 = 2) then (C_ProcessError_ProcessLaunchDenied (mc0)) else (if (mc1 = 10) then (C_ProcessError_ProcessTooManyChildren (mc0)) else (C_ProcessError_ProcessHostIo (mc0))))))

# 137 "Base/Effect/Process.vuna"
let v_processErrorText = (fun (mc0 : t_ProcessError) -> (match mc0 with
  | C_ProcessError_ProcessHostIo (dtb__0) -> (String.concat "" ["process: "; dtb__0; ": host I/O error"])
  | C_ProcessError_ProcessTooManyChildren (dtb__1) -> (String.concat "" ["process: "; dtb__1; ": too many concurrent child processes"])
  | C_ProcessError_ProcessLaunchDenied (dtb__2) -> (String.concat "" ["process: "; dtb__2; ": permission denied"])
  | C_ProcessError_ProcessNoDir (dtb__3) -> (String.concat "" ["process: "; dtb__3; ": no such directory"])
  | _ -> failwith "DT: impossible branch"
))

# 144 "Base/Effect/Process.vuna"
let v_handleProcess = (fun (n : string) ret opH comp -> (((((((Core.v_handleCoreId "process") n) 485051770) (dtp_effectId n)) ret) (Obj.magic opH)) comp))

# 144 "Base/Effect/Process.vuna"
let v_handleProcess_u_udirect = (fun (n : string) ret opH comp _u_ueffTok -> ((((((((Core.v_handleCoreId_u_udirect "process") n) 485051770) (dtp_effectId n)) ret) (Obj.magic opH)) comp) _u_ueffTok))

# 148 "Base/Effect/Process.vuna"
let v_processOpHIOWith = (fun (dtb_u_u76 : t_ProcessOp) dtb_u_u77 -> (match dtb_u_u76 with
  | C_ProcessOp_SelfArgs -> (Obj.repr ((fun dtb_u_u82 -> (let dtb_u_u85 = (Core.dtp_listOf (dtp_getArgs ())) in ((Obj.magic ((Obj.magic dtb_u_u77) dtb_u_u85)) dtb_u_u82)))))
  | C_ProcessOp_SelfExit (dtb_u_u86) -> ((Obj.magic dtb_u_u77) dtb_u_u86)
  | C_ProcessOp_ChildRunIn (dtb_u_u87, dtb_u_u88) -> (Obj.repr ((fun dtb_u_u93 -> (let dtb_u_u96 = (((fun dir args -> dtp_runIn dir (Core.dtp_ocamlOf args)) dtb_u_u87) dtb_u_u88) in ((Obj.magic ((Obj.magic dtb_u_u77) dtb_u_u96)) dtb_u_u93)))))
  | C_ProcessOp_ChildSpawn (dtb_u_u97) -> (Obj.repr ((fun dtb_u_u102 -> (let dtb_u_u105 = ((fun args -> dtp_spawn (Core.dtp_ocamlOf args)) dtb_u_u97) in (let dtb_u_u113 = ((B_dEffect_dHost.v_hostSync_u_udirect (Obj.repr (fun (_ : Core.t_EffUnit) -> (dtp_hostStatus ())))) dtb_u_u102) in (if (dtb_u_u113 <> 0) then ((Obj.magic (
# 163 "Base/Effect/Process.vuna"
try ((fun msg -> failwith msg) (v_processErrorText ((v_processErrorOfCode "spawn") dtb_u_u113))) with dt_at_exn -> dt_at_reraise "Base/Effect/Process.vuna:163:35" dt_at_exn)) dtb_u_u102) else ((Obj.magic ((Obj.magic dtb_u_u77) dtb_u_u105)) dtb_u_u102)))))))
  | C_ProcessOp_ChildWait (dtb_u_u114) -> (Obj.repr ((fun dtb_u_u119 -> (let dtb_u_u122 = (dtp_wait dtb_u_u114) in (let dtb_u_u130 = ((B_dEffect_dHost.v_hostSync_u_udirect (Obj.repr (fun (_ : Core.t_EffUnit) -> (dtp_hostStatus ())))) dtb_u_u119) in (if (dtb_u_u130 <> 0) then ((Obj.magic (
# 168 "Base/Effect/Process.vuna"
try ((fun msg -> failwith msg) (v_processErrorText ((v_processErrorOfCode "wait") dtb_u_u130))) with dt_at_exn -> dt_at_reraise "Base/Effect/Process.vuna:168:35" dt_at_exn)) dtb_u_u119) else ((Obj.magic ((Obj.magic dtb_u_u77) dtb_u_u122)) dtb_u_u119)))))))
  | C_ProcessOp_ChildSpawnPiped (dtb_u_u131) -> (Obj.repr ((fun dtb_u_u136 -> (let dtb_u_u139 = ((fun args -> dtp_spawnPiped (Core.dtp_ocamlOf args)) dtb_u_u131) in (let dtb_u_u147 = ((B_dEffect_dHost.v_hostSync_u_udirect (Obj.repr (fun (_ : Core.t_EffUnit) -> (dtp_hostStatus ())))) dtb_u_u136) in (if (dtb_u_u147 <> 0) then ((Obj.magic (
# 173 "Base/Effect/Process.vuna"
try ((fun msg -> failwith msg) (v_processErrorText ((v_processErrorOfCode "spawnPiped") dtb_u_u147))) with dt_at_exn -> dt_at_reraise "Base/Effect/Process.vuna:173:35" dt_at_exn)) dtb_u_u136) else ((Obj.magic ((Obj.magic dtb_u_u77) dtb_u_u139)) dtb_u_u136)))))))
  | C_ProcessOp_ChildSpawnPty (dtb_u_u148, dtb_u_u149, dtb_u_u150) -> (Obj.repr ((fun dtb_u_u155 -> (let dtb_u_u158 = ((((fun cols rows args -> dtp_spawnPty cols rows (Core.dtp_ocamlOf args)) dtb_u_u148) dtb_u_u149) dtb_u_u150) in (let dtb_u_u166 = ((B_dEffect_dHost.v_hostSync_u_udirect (Obj.repr (fun (_ : Core.t_EffUnit) -> (dtp_hostStatus ())))) dtb_u_u155) in (if (dtb_u_u166 <> 0) then ((Obj.magic (
# 178 "Base/Effect/Process.vuna"
try ((fun msg -> failwith msg) (v_processErrorText ((v_processErrorOfCode "spawnPty") dtb_u_u166))) with dt_at_exn -> dt_at_reraise "Base/Effect/Process.vuna:178:35" dt_at_exn)) dtb_u_u155) else ((Obj.magic ((Obj.magic dtb_u_u77) dtb_u_u158)) dtb_u_u155)))))))
  | C_ProcessOp_ChildWrite (dtb_u_u167, dtb_u_u168) -> (Obj.repr ((fun dtb_u_u173 -> (let dtb_u_u176 = ((dtp_childWrite dtb_u_u167) dtb_u_u168) in (let dtb_u_u184 = ((B_dEffect_dHost.v_hostSync_u_udirect (Obj.repr (fun (_ : Core.t_EffUnit) -> (dtp_hostStatus ())))) dtb_u_u173) in (if (dtb_u_u184 <> 0) then ((Obj.magic (
# 183 "Base/Effect/Process.vuna"
try ((fun msg -> failwith msg) (v_processErrorText ((v_processErrorOfCode "write") dtb_u_u184))) with dt_at_exn -> dt_at_reraise "Base/Effect/Process.vuna:183:35" dt_at_exn)) dtb_u_u173) else ((Obj.magic ((Obj.magic dtb_u_u77) dtb_u_u176)) dtb_u_u173)))))))
  | C_ProcessOp_ChildRead (dtb_u_u185, dtb_u_u186, dtb_u_u187) -> (Obj.repr ((fun dtb_u_u192 -> (let dtb_u_u195 = (((dtp_childRead dtb_u_u185) dtb_u_u186) dtb_u_u187) in (let dtb_u_u203 = ((B_dEffect_dHost.v_hostSync_u_udirect (Obj.repr (fun (_ : Core.t_EffUnit) -> (dtp_hostStatus ())))) dtb_u_u192) in (if (dtb_u_u203 = 1) then ((Obj.magic ((Obj.magic dtb_u_u77) C_ChildReadResult_ChildEof)) dtb_u_u192) else (if (dtb_u_u203 = 2) then ((Obj.magic ((Obj.magic dtb_u_u77) C_ChildReadResult_ChildTimeout)) dtb_u_u192) else (if (dtb_u_u203 <> 0) then ((Obj.magic (
# 193 "Base/Effect/Process.vuna"
try ((fun msg -> failwith msg) (v_processErrorText ((v_processErrorOfCode "read") dtb_u_u203))) with dt_at_exn -> dt_at_reraise "Base/Effect/Process.vuna:193:21" dt_at_exn)) dtb_u_u192) else ((Obj.magic ((Obj.magic dtb_u_u77) (C_ChildReadResult_ChildData (dtb_u_u195)))) dtb_u_u192)))))))))
  | C_ProcessOp_ChildClose (dtb_u_u204) -> (Obj.repr ((fun dtb_u_u209 -> (let dtb_u_u212 = (dtp_childClose dtb_u_u204) in (let dtb_u_u220 = ((B_dEffect_dHost.v_hostSync_u_udirect (Obj.repr (fun (_ : Core.t_EffUnit) -> (dtp_hostStatus ())))) dtb_u_u209) in (if (dtb_u_u220 <> 0) then ((Obj.magic (
# 200 "Base/Effect/Process.vuna"
try ((fun msg -> failwith msg) (v_processErrorText ((v_processErrorOfCode "close") dtb_u_u220))) with dt_at_exn -> dt_at_reraise "Base/Effect/Process.vuna:200:35" dt_at_exn)) dtb_u_u209) else ((Obj.magic ((Obj.magic dtb_u_u77) dtb_u_u212)) dtb_u_u209)))))))
  | C_ProcessOp_ChildResize (dtb_u_u221, dtb_u_u222, dtb_u_u223) -> (Obj.repr ((fun dtb_u_u228 -> (let dtb_u_u231 = (((dtp_childResize dtb_u_u221) dtb_u_u222) dtb_u_u223) in (let dtb_u_u239 = ((B_dEffect_dHost.v_hostSync_u_udirect (Obj.repr (fun (_ : Core.t_EffUnit) -> (dtp_hostStatus ())))) dtb_u_u228) in (if (dtb_u_u239 <> 0) then ((Obj.magic (
# 205 "Base/Effect/Process.vuna"
try ((fun msg -> failwith msg) (v_processErrorText ((v_processErrorOfCode "resize") dtb_u_u239))) with dt_at_exn -> dt_at_reraise "Base/Effect/Process.vuna:205:35" dt_at_exn)) dtb_u_u228) else ((Obj.magic ((Obj.magic dtb_u_u77) dtb_u_u231)) dtb_u_u228)))))))
  | _ -> failwith "DT: impossible branch"
))

# 148 "Base/Effect/Process.vuna"
let v_processOpHIOWith_u_udirect = (fun (op : t_ProcessOp) k _u_ueffTok -> (match op with
  | C_ProcessOp_SelfArgs -> (let dtb_u_u85 = (Core.dtp_listOf (dtp_getArgs ())) in ((Obj.magic ((Obj.magic k) dtb_u_u85)) _u_ueffTok))
  | C_ProcessOp_SelfExit (dtb_u_u86) -> ((Obj.magic ((Obj.magic k) dtb_u_u86)) _u_ueffTok)
  | C_ProcessOp_ChildRunIn (dtb_u_u87, dtb_u_u88) -> (let dtb_u_u96 = (((fun dir args -> dtp_runIn dir (Core.dtp_ocamlOf args)) dtb_u_u87) dtb_u_u88) in ((Obj.magic ((Obj.magic k) dtb_u_u96)) _u_ueffTok))
  | C_ProcessOp_ChildSpawn (dtb_u_u97) -> (let dtb_u_u105 = ((fun args -> dtp_spawn (Core.dtp_ocamlOf args)) dtb_u_u97) in (let dtb_u_u113 = ((B_dEffect_dHost.v_hostSync_u_udirect (Obj.repr (fun (_ : Core.t_EffUnit) -> (dtp_hostStatus ())))) _u_ueffTok) in (if (dtb_u_u113 <> 0) then ((Obj.magic (
# 163 "Base/Effect/Process.vuna"
try ((fun msg -> failwith msg) (v_processErrorText ((v_processErrorOfCode "spawn") dtb_u_u113))) with dt_at_exn -> dt_at_reraise "Base/Effect/Process.vuna:163:35" dt_at_exn)) _u_ueffTok) else ((Obj.magic ((Obj.magic k) dtb_u_u105)) _u_ueffTok))))
  | C_ProcessOp_ChildWait (dtb_u_u114) -> (let dtb_u_u122 = (dtp_wait dtb_u_u114) in (let dtb_u_u130 = ((B_dEffect_dHost.v_hostSync_u_udirect (Obj.repr (fun (_ : Core.t_EffUnit) -> (dtp_hostStatus ())))) _u_ueffTok) in (if (dtb_u_u130 <> 0) then ((Obj.magic (
# 168 "Base/Effect/Process.vuna"
try ((fun msg -> failwith msg) (v_processErrorText ((v_processErrorOfCode "wait") dtb_u_u130))) with dt_at_exn -> dt_at_reraise "Base/Effect/Process.vuna:168:35" dt_at_exn)) _u_ueffTok) else ((Obj.magic ((Obj.magic k) dtb_u_u122)) _u_ueffTok))))
  | C_ProcessOp_ChildSpawnPiped (dtb_u_u131) -> (let dtb_u_u139 = ((fun args -> dtp_spawnPiped (Core.dtp_ocamlOf args)) dtb_u_u131) in (let dtb_u_u147 = ((B_dEffect_dHost.v_hostSync_u_udirect (Obj.repr (fun (_ : Core.t_EffUnit) -> (dtp_hostStatus ())))) _u_ueffTok) in (if (dtb_u_u147 <> 0) then ((Obj.magic (
# 173 "Base/Effect/Process.vuna"
try ((fun msg -> failwith msg) (v_processErrorText ((v_processErrorOfCode "spawnPiped") dtb_u_u147))) with dt_at_exn -> dt_at_reraise "Base/Effect/Process.vuna:173:35" dt_at_exn)) _u_ueffTok) else ((Obj.magic ((Obj.magic k) dtb_u_u139)) _u_ueffTok))))
  | C_ProcessOp_ChildSpawnPty (dtb_u_u148, dtb_u_u149, dtb_u_u150) -> (let dtb_u_u158 = ((((fun cols rows args -> dtp_spawnPty cols rows (Core.dtp_ocamlOf args)) dtb_u_u148) dtb_u_u149) dtb_u_u150) in (let dtb_u_u166 = ((B_dEffect_dHost.v_hostSync_u_udirect (Obj.repr (fun (_ : Core.t_EffUnit) -> (dtp_hostStatus ())))) _u_ueffTok) in (if (dtb_u_u166 <> 0) then ((Obj.magic (
# 178 "Base/Effect/Process.vuna"
try ((fun msg -> failwith msg) (v_processErrorText ((v_processErrorOfCode "spawnPty") dtb_u_u166))) with dt_at_exn -> dt_at_reraise "Base/Effect/Process.vuna:178:35" dt_at_exn)) _u_ueffTok) else ((Obj.magic ((Obj.magic k) dtb_u_u158)) _u_ueffTok))))
  | C_ProcessOp_ChildWrite (dtb_u_u167, dtb_u_u168) -> (let dtb_u_u176 = ((dtp_childWrite dtb_u_u167) dtb_u_u168) in (let dtb_u_u184 = ((B_dEffect_dHost.v_hostSync_u_udirect (Obj.repr (fun (_ : Core.t_EffUnit) -> (dtp_hostStatus ())))) _u_ueffTok) in (if (dtb_u_u184 <> 0) then ((Obj.magic (
# 183 "Base/Effect/Process.vuna"
try ((fun msg -> failwith msg) (v_processErrorText ((v_processErrorOfCode "write") dtb_u_u184))) with dt_at_exn -> dt_at_reraise "Base/Effect/Process.vuna:183:35" dt_at_exn)) _u_ueffTok) else ((Obj.magic ((Obj.magic k) dtb_u_u176)) _u_ueffTok))))
  | C_ProcessOp_ChildRead (dtb_u_u185, dtb_u_u186, dtb_u_u187) -> (let dtb_u_u195 = (((dtp_childRead dtb_u_u185) dtb_u_u186) dtb_u_u187) in (let dtb_u_u203 = ((B_dEffect_dHost.v_hostSync_u_udirect (Obj.repr (fun (_ : Core.t_EffUnit) -> (dtp_hostStatus ())))) _u_ueffTok) in (if (dtb_u_u203 = 1) then ((Obj.magic ((Obj.magic k) C_ChildReadResult_ChildEof)) _u_ueffTok) else (if (dtb_u_u203 = 2) then ((Obj.magic ((Obj.magic k) C_ChildReadResult_ChildTimeout)) _u_ueffTok) else (if (dtb_u_u203 <> 0) then ((Obj.magic (
# 193 "Base/Effect/Process.vuna"
try ((fun msg -> failwith msg) (v_processErrorText ((v_processErrorOfCode "read") dtb_u_u203))) with dt_at_exn -> dt_at_reraise "Base/Effect/Process.vuna:193:21" dt_at_exn)) _u_ueffTok) else ((Obj.magic ((Obj.magic k) (C_ChildReadResult_ChildData (dtb_u_u195)))) _u_ueffTok))))))
  | C_ProcessOp_ChildClose (dtb_u_u204) -> (let dtb_u_u212 = (dtp_childClose dtb_u_u204) in (let dtb_u_u220 = ((B_dEffect_dHost.v_hostSync_u_udirect (Obj.repr (fun (_ : Core.t_EffUnit) -> (dtp_hostStatus ())))) _u_ueffTok) in (if (dtb_u_u220 <> 0) then ((Obj.magic (
# 200 "Base/Effect/Process.vuna"
try ((fun msg -> failwith msg) (v_processErrorText ((v_processErrorOfCode "close") dtb_u_u220))) with dt_at_exn -> dt_at_reraise "Base/Effect/Process.vuna:200:35" dt_at_exn)) _u_ueffTok) else ((Obj.magic ((Obj.magic k) dtb_u_u212)) _u_ueffTok))))
  | C_ProcessOp_ChildResize (dtb_u_u221, dtb_u_u222, dtb_u_u223) -> (let dtb_u_u231 = (((dtp_childResize dtb_u_u221) dtb_u_u222) dtb_u_u223) in (let dtb_u_u239 = ((B_dEffect_dHost.v_hostSync_u_udirect (Obj.repr (fun (_ : Core.t_EffUnit) -> (dtp_hostStatus ())))) _u_ueffTok) in (if (dtb_u_u239 <> 0) then ((Obj.magic (
# 205 "Base/Effect/Process.vuna"
try ((fun msg -> failwith msg) (v_processErrorText ((v_processErrorOfCode "resize") dtb_u_u239))) with dt_at_exn -> dt_at_reraise "Base/Effect/Process.vuna:205:35" dt_at_exn)) _u_ueffTok) else ((Obj.magic ((Obj.magic k) dtb_u_u231)) _u_ueffTok))))
  | _ -> failwith "DT: impossible branch"
))

# 209 "Base/Effect/Process.vuna"
let v_handleProcessHostWith = (fun (dtb_u_u242 : string) dtb_u_u243 -> (((((((Core.v_handleCoreAtId "process") dtb_u_u242) 485051770) (dtp_effectId dtb_u_u242)) (fun dtb_u_u244 -> (let dtb_u_u246 = (Obj.magic dtb_u_u244) in (Obj.repr ((fun dtb_u_u247 -> dtb_u_u246)))))) v_processOpHIOWith) dtb_u_u243))

# 209 "Base/Effect/Process.vuna"
let v_handleProcessHostWith_u_udirect = (fun (n : string) comp _u_ueffTok -> ((((((((Core.v_handleCoreAtId_u_udirect "process") n) 485051770) (dtp_effectId n)) (fun dtb_u_u244 -> (let dtb_u_u246 = (Obj.magic dtb_u_u244) in (Obj.repr ((fun dtb_u_u247 -> dtb_u_u246)))))) v_processOpHIOWith) comp) _u_ueffTok))

# 217 "Base/Effect/Process.vuna"
let v_processHostStatus = (B_dEffect_dHost.v_hostSync (Obj.repr (fun (_ : Core.t_EffUnit) -> (dtp_hostStatus ()))))

# 221 "Base/Effect/Process.vuna"
let v_processOpHIOWithHost = (fun (dtb_u_u251 : t_ProcessOp) dtb_u_u252 -> (match dtb_u_u251 with
  | C_ProcessOp_SelfArgs -> (Obj.repr ((fun dtb_u_u257 -> (let dtb_u_u260 = ((B_dEffect_dHost.v_hostSync_u_udirect (Obj.repr (fun (_ : Core.t_EffUnit) -> (Core.dtp_listOf (dtp_getArgs ()))))) dtb_u_u257) in ((Obj.magic ((Obj.magic dtb_u_u252) dtb_u_u260)) dtb_u_u257)))))
  | C_ProcessOp_SelfExit (dtb_u_u261) -> ((Obj.magic dtb_u_u252) (B_dEffect_dHost.v_runHost ((fun dtio_0 -> Obj.repr (fun (_ : Core.t_EffUnit) -> dtp_exit dtio_0)) dtb_u_u261)))
  | C_ProcessOp_ChildRunIn (dtb_u_u262, dtb_u_u263) -> (Obj.repr ((fun dtb_u_u268 -> (let dtb_u_u271 = ((B_dEffect_dHost.v_hostSync_u_udirect (((fun dtio_0 dtio_1 -> Obj.repr (fun (_ : Core.t_EffUnit) -> (fun dir args -> dtp_tryRunIn dir (Core.dtp_ocamlOf args)) dtio_0 dtio_1)) dtb_u_u262) dtb_u_u263)) dtb_u_u268) in (let dtb_u_u277 = Obj.obj (v_processHostStatus) in (let dtb_u_u279 = (dtb_u_u277 dtb_u_u268) in (if (dtb_u_u279 <> 0) then (((v_processFail_u_udirect "process-error") ((v_processErrorOfCode ("runIn " ^ dtb_u_u262)) dtb_u_u279)) dtb_u_u268) else ((Obj.magic ((Obj.magic dtb_u_u252) dtb_u_u271)) dtb_u_u268))))))))
  | C_ProcessOp_ChildSpawn (dtb_u_u280) -> (Obj.repr ((fun dtb_u_u285 -> (let dtb_u_u288 = ((B_dEffect_dHost.v_hostSync_u_udirect ((fun dtio_0 -> Obj.repr (fun (_ : Core.t_EffUnit) -> (fun args -> dtp_spawn (Core.dtp_ocamlOf args)) dtio_0)) dtb_u_u280)) dtb_u_u285) in (let dtb_u_u294 = Obj.obj (v_processHostStatus) in (let dtb_u_u296 = (dtb_u_u294 dtb_u_u285) in (if (dtb_u_u296 <> 0) then (((v_processFail_u_udirect "process-error") ((v_processErrorOfCode "spawn") dtb_u_u296)) dtb_u_u285) else ((Obj.magic ((Obj.magic dtb_u_u252) dtb_u_u288)) dtb_u_u285))))))))
  | C_ProcessOp_ChildWait (dtb_u_u297) -> (Obj.repr ((fun dtb_u_u302 -> (let dtb_u_u305 = ((B_dEffect_dHost.v_hostSync_u_udirect ((fun dtio_0 -> Obj.repr (fun (_ : Core.t_EffUnit) -> dtp_wait dtio_0)) dtb_u_u297)) dtb_u_u302) in (let dtb_u_u311 = Obj.obj (v_processHostStatus) in (let dtb_u_u313 = (dtb_u_u311 dtb_u_u302) in (if (dtb_u_u313 <> 0) then (((v_processFail_u_udirect "process-error") ((v_processErrorOfCode "wait") dtb_u_u313)) dtb_u_u302) else ((Obj.magic ((Obj.magic dtb_u_u252) dtb_u_u305)) dtb_u_u302))))))))
  | C_ProcessOp_ChildSpawnPiped (dtb_u_u314) -> (Obj.repr ((fun dtb_u_u319 -> (let dtb_u_u322 = ((B_dEffect_dHost.v_hostSync_u_udirect ((fun dtio_0 -> Obj.repr (fun (_ : Core.t_EffUnit) -> (fun args -> dtp_spawnPiped (Core.dtp_ocamlOf args)) dtio_0)) dtb_u_u314)) dtb_u_u319) in (let dtb_u_u328 = Obj.obj (v_processHostStatus) in (let dtb_u_u330 = (dtb_u_u328 dtb_u_u319) in (if (dtb_u_u330 <> 0) then (((v_processFail_u_udirect "process-error") ((v_processErrorOfCode "spawnPiped") dtb_u_u330)) dtb_u_u319) else ((Obj.magic ((Obj.magic dtb_u_u252) dtb_u_u322)) dtb_u_u319))))))))
  | C_ProcessOp_ChildSpawnPty (dtb_u_u331, dtb_u_u332, dtb_u_u333) -> (Obj.repr ((fun dtb_u_u338 -> (let dtb_u_u341 = ((B_dEffect_dHost.v_hostSync_u_udirect ((((fun dtio_0 dtio_1 dtio_2 -> Obj.repr (fun (_ : Core.t_EffUnit) -> (fun cols rows args -> dtp_spawnPty cols rows (Core.dtp_ocamlOf args)) dtio_0 dtio_1 dtio_2)) dtb_u_u331) dtb_u_u332) dtb_u_u333)) dtb_u_u338) in (let dtb_u_u347 = Obj.obj (v_processHostStatus) in (let dtb_u_u349 = (dtb_u_u347 dtb_u_u338) in (if (dtb_u_u349 <> 0) then (((v_processFail_u_udirect "process-error") ((v_processErrorOfCode "spawnPty") dtb_u_u349)) dtb_u_u338) else ((Obj.magic ((Obj.magic dtb_u_u252) dtb_u_u341)) dtb_u_u338))))))))
  | C_ProcessOp_ChildWrite (dtb_u_u350, dtb_u_u351) -> (Obj.repr ((fun dtb_u_u356 -> (let dtb_u_u359 = ((B_dEffect_dHost.v_hostSync_u_udirect (((fun dtio_0 dtio_1 -> Obj.repr (fun (_ : Core.t_EffUnit) -> dtp_childWrite dtio_0 dtio_1)) dtb_u_u350) dtb_u_u351)) dtb_u_u356) in (let dtb_u_u365 = Obj.obj (v_processHostStatus) in (let dtb_u_u367 = (dtb_u_u365 dtb_u_u356) in (if (dtb_u_u367 <> 0) then (((v_processFail_u_udirect "process-error") ((v_processErrorOfCode "write") dtb_u_u367)) dtb_u_u356) else ((Obj.magic ((Obj.magic dtb_u_u252) dtb_u_u359)) dtb_u_u356))))))))
  | C_ProcessOp_ChildRead (dtb_u_u368, dtb_u_u369, dtb_u_u370) -> (Obj.repr ((fun dtb_u_u375 -> (let dtb_u_u378 = ((B_dEffect_dHost.v_hostSync_u_udirect ((((fun dtio_0 dtio_1 dtio_2 -> Obj.repr (fun (_ : Core.t_EffUnit) -> dtp_childRead dtio_0 dtio_1 dtio_2)) dtb_u_u368) dtb_u_u369) dtb_u_u370)) dtb_u_u375) in (let dtb_u_u384 = Obj.obj (v_processHostStatus) in (let dtb_u_u386 = (dtb_u_u384 dtb_u_u375) in (if (dtb_u_u386 = 1) then ((Obj.magic ((Obj.magic dtb_u_u252) C_ChildReadResult_ChildEof)) dtb_u_u375) else (if (dtb_u_u386 = 2) then ((Obj.magic ((Obj.magic dtb_u_u252) C_ChildReadResult_ChildTimeout)) dtb_u_u375) else (if (dtb_u_u386 <> 0) then (((v_processFail_u_udirect "process-error") ((v_processErrorOfCode "read") dtb_u_u386)) dtb_u_u375) else ((Obj.magic ((Obj.magic dtb_u_u252) (C_ChildReadResult_ChildData (dtb_u_u378)))) dtb_u_u375))))))))))
  | C_ProcessOp_ChildClose (dtb_u_u387) -> (Obj.repr ((fun dtb_u_u392 -> (let dtb_u_u395 = ((B_dEffect_dHost.v_hostSync_u_udirect ((fun dtio_0 -> Obj.repr (fun (_ : Core.t_EffUnit) -> dtp_childClose dtio_0)) dtb_u_u387)) dtb_u_u392) in (let dtb_u_u401 = Obj.obj (v_processHostStatus) in (let dtb_u_u403 = (dtb_u_u401 dtb_u_u392) in (if (dtb_u_u403 <> 0) then (((v_processFail_u_udirect "process-error") ((v_processErrorOfCode "close") dtb_u_u403)) dtb_u_u392) else ((Obj.magic ((Obj.magic dtb_u_u252) dtb_u_u395)) dtb_u_u392))))))))
  | C_ProcessOp_ChildResize (dtb_u_u404, dtb_u_u405, dtb_u_u406) -> (Obj.repr ((fun dtb_u_u411 -> (let dtb_u_u414 = ((B_dEffect_dHost.v_hostSync_u_udirect ((((fun dtio_0 dtio_1 dtio_2 -> Obj.repr (fun (_ : Core.t_EffUnit) -> dtp_childResize dtio_0 dtio_1 dtio_2)) dtb_u_u404) dtb_u_u405) dtb_u_u406)) dtb_u_u411) in (let dtb_u_u420 = Obj.obj (v_processHostStatus) in (let dtb_u_u422 = (dtb_u_u420 dtb_u_u411) in (if (dtb_u_u422 <> 0) then (((v_processFail_u_udirect "process-error") ((v_processErrorOfCode "resize") dtb_u_u422)) dtb_u_u411) else ((Obj.magic ((Obj.magic dtb_u_u252) dtb_u_u414)) dtb_u_u411))))))))
  | _ -> failwith "DT: impossible branch"
))

# 221 "Base/Effect/Process.vuna"
let v_processOpHIOWithHost_u_udirect = (fun (op : t_ProcessOp) k _u_ueffTok -> (match op with
  | C_ProcessOp_SelfArgs -> (let dtb_u_u260 = ((B_dEffect_dHost.v_hostSync_u_udirect (Obj.repr (fun (_ : Core.t_EffUnit) -> (Core.dtp_listOf (dtp_getArgs ()))))) _u_ueffTok) in ((Obj.magic ((Obj.magic k) dtb_u_u260)) _u_ueffTok))
  | C_ProcessOp_SelfExit (dtb_u_u261) -> ((Obj.magic ((Obj.magic k) (B_dEffect_dHost.v_runHost ((fun dtio_0 -> Obj.repr (fun (_ : Core.t_EffUnit) -> dtp_exit dtio_0)) dtb_u_u261)))) _u_ueffTok)
  | C_ProcessOp_ChildRunIn (dtb_u_u262, dtb_u_u263) -> (let dtb_u_u271 = ((B_dEffect_dHost.v_hostSync_u_udirect (((fun dtio_0 dtio_1 -> Obj.repr (fun (_ : Core.t_EffUnit) -> (fun dir args -> dtp_tryRunIn dir (Core.dtp_ocamlOf args)) dtio_0 dtio_1)) dtb_u_u262) dtb_u_u263)) _u_ueffTok) in (let dtb_u_u277 = Obj.obj (v_processHostStatus) in (let dtb_u_u279 = (dtb_u_u277 _u_ueffTok) in (if (dtb_u_u279 <> 0) then (((v_processFail_u_udirect "process-error") ((v_processErrorOfCode ("runIn " ^ dtb_u_u262)) dtb_u_u279)) _u_ueffTok) else ((Obj.magic ((Obj.magic k) dtb_u_u271)) _u_ueffTok)))))
  | C_ProcessOp_ChildSpawn (dtb_u_u280) -> (let dtb_u_u288 = ((B_dEffect_dHost.v_hostSync_u_udirect ((fun dtio_0 -> Obj.repr (fun (_ : Core.t_EffUnit) -> (fun args -> dtp_spawn (Core.dtp_ocamlOf args)) dtio_0)) dtb_u_u280)) _u_ueffTok) in (let dtb_u_u294 = Obj.obj (v_processHostStatus) in (let dtb_u_u296 = (dtb_u_u294 _u_ueffTok) in (if (dtb_u_u296 <> 0) then (((v_processFail_u_udirect "process-error") ((v_processErrorOfCode "spawn") dtb_u_u296)) _u_ueffTok) else ((Obj.magic ((Obj.magic k) dtb_u_u288)) _u_ueffTok)))))
  | C_ProcessOp_ChildWait (dtb_u_u297) -> (let dtb_u_u305 = ((B_dEffect_dHost.v_hostSync_u_udirect ((fun dtio_0 -> Obj.repr (fun (_ : Core.t_EffUnit) -> dtp_wait dtio_0)) dtb_u_u297)) _u_ueffTok) in (let dtb_u_u311 = Obj.obj (v_processHostStatus) in (let dtb_u_u313 = (dtb_u_u311 _u_ueffTok) in (if (dtb_u_u313 <> 0) then (((v_processFail_u_udirect "process-error") ((v_processErrorOfCode "wait") dtb_u_u313)) _u_ueffTok) else ((Obj.magic ((Obj.magic k) dtb_u_u305)) _u_ueffTok)))))
  | C_ProcessOp_ChildSpawnPiped (dtb_u_u314) -> (let dtb_u_u322 = ((B_dEffect_dHost.v_hostSync_u_udirect ((fun dtio_0 -> Obj.repr (fun (_ : Core.t_EffUnit) -> (fun args -> dtp_spawnPiped (Core.dtp_ocamlOf args)) dtio_0)) dtb_u_u314)) _u_ueffTok) in (let dtb_u_u328 = Obj.obj (v_processHostStatus) in (let dtb_u_u330 = (dtb_u_u328 _u_ueffTok) in (if (dtb_u_u330 <> 0) then (((v_processFail_u_udirect "process-error") ((v_processErrorOfCode "spawnPiped") dtb_u_u330)) _u_ueffTok) else ((Obj.magic ((Obj.magic k) dtb_u_u322)) _u_ueffTok)))))
  | C_ProcessOp_ChildSpawnPty (dtb_u_u331, dtb_u_u332, dtb_u_u333) -> (let dtb_u_u341 = ((B_dEffect_dHost.v_hostSync_u_udirect ((((fun dtio_0 dtio_1 dtio_2 -> Obj.repr (fun (_ : Core.t_EffUnit) -> (fun cols rows args -> dtp_spawnPty cols rows (Core.dtp_ocamlOf args)) dtio_0 dtio_1 dtio_2)) dtb_u_u331) dtb_u_u332) dtb_u_u333)) _u_ueffTok) in (let dtb_u_u347 = Obj.obj (v_processHostStatus) in (let dtb_u_u349 = (dtb_u_u347 _u_ueffTok) in (if (dtb_u_u349 <> 0) then (((v_processFail_u_udirect "process-error") ((v_processErrorOfCode "spawnPty") dtb_u_u349)) _u_ueffTok) else ((Obj.magic ((Obj.magic k) dtb_u_u341)) _u_ueffTok)))))
  | C_ProcessOp_ChildWrite (dtb_u_u350, dtb_u_u351) -> (let dtb_u_u359 = ((B_dEffect_dHost.v_hostSync_u_udirect (((fun dtio_0 dtio_1 -> Obj.repr (fun (_ : Core.t_EffUnit) -> dtp_childWrite dtio_0 dtio_1)) dtb_u_u350) dtb_u_u351)) _u_ueffTok) in (let dtb_u_u365 = Obj.obj (v_processHostStatus) in (let dtb_u_u367 = (dtb_u_u365 _u_ueffTok) in (if (dtb_u_u367 <> 0) then (((v_processFail_u_udirect "process-error") ((v_processErrorOfCode "write") dtb_u_u367)) _u_ueffTok) else ((Obj.magic ((Obj.magic k) dtb_u_u359)) _u_ueffTok)))))
  | C_ProcessOp_ChildRead (dtb_u_u368, dtb_u_u369, dtb_u_u370) -> (let dtb_u_u378 = ((B_dEffect_dHost.v_hostSync_u_udirect ((((fun dtio_0 dtio_1 dtio_2 -> Obj.repr (fun (_ : Core.t_EffUnit) -> dtp_childRead dtio_0 dtio_1 dtio_2)) dtb_u_u368) dtb_u_u369) dtb_u_u370)) _u_ueffTok) in (let dtb_u_u384 = Obj.obj (v_processHostStatus) in (let dtb_u_u386 = (dtb_u_u384 _u_ueffTok) in (if (dtb_u_u386 = 1) then ((Obj.magic ((Obj.magic k) C_ChildReadResult_ChildEof)) _u_ueffTok) else (if (dtb_u_u386 = 2) then ((Obj.magic ((Obj.magic k) C_ChildReadResult_ChildTimeout)) _u_ueffTok) else (if (dtb_u_u386 <> 0) then (((v_processFail_u_udirect "process-error") ((v_processErrorOfCode "read") dtb_u_u386)) _u_ueffTok) else ((Obj.magic ((Obj.magic k) (C_ChildReadResult_ChildData (dtb_u_u378)))) _u_ueffTok)))))))
  | C_ProcessOp_ChildClose (dtb_u_u387) -> (let dtb_u_u395 = ((B_dEffect_dHost.v_hostSync_u_udirect ((fun dtio_0 -> Obj.repr (fun (_ : Core.t_EffUnit) -> dtp_childClose dtio_0)) dtb_u_u387)) _u_ueffTok) in (let dtb_u_u401 = Obj.obj (v_processHostStatus) in (let dtb_u_u403 = (dtb_u_u401 _u_ueffTok) in (if (dtb_u_u403 <> 0) then (((v_processFail_u_udirect "process-error") ((v_processErrorOfCode "close") dtb_u_u403)) _u_ueffTok) else ((Obj.magic ((Obj.magic k) dtb_u_u395)) _u_ueffTok)))))
  | C_ProcessOp_ChildResize (dtb_u_u404, dtb_u_u405, dtb_u_u406) -> (let dtb_u_u414 = ((B_dEffect_dHost.v_hostSync_u_udirect ((((fun dtio_0 dtio_1 dtio_2 -> Obj.repr (fun (_ : Core.t_EffUnit) -> dtp_childResize dtio_0 dtio_1 dtio_2)) dtb_u_u404) dtb_u_u405) dtb_u_u406)) _u_ueffTok) in (let dtb_u_u420 = Obj.obj (v_processHostStatus) in (let dtb_u_u422 = (dtb_u_u420 _u_ueffTok) in (if (dtb_u_u422 <> 0) then (((v_processFail_u_udirect "process-error") ((v_processErrorOfCode "resize") dtb_u_u422)) _u_ueffTok) else ((Obj.magic ((Obj.magic k) dtb_u_u414)) _u_ueffTok)))))
  | _ -> failwith "DT: impossible branch"
))

# 280 "Base/Effect/Process.vuna"
let v_handleProcessHostWithHost = (fun (dtb_u_u425 : string) dtb_u_u426 -> (((((((Core.v_handleCoreAtId "process") dtb_u_u425) 485051770) (dtp_effectId dtb_u_u425)) (fun dtb_u_u427 -> (let dtb_u_u429 = (Obj.magic dtb_u_u427) in (Obj.repr ((fun dtb_u_u430 -> dtb_u_u429)))))) v_processOpHIOWithHost) dtb_u_u426))

# 280 "Base/Effect/Process.vuna"
let v_handleProcessHostWithHost_u_udirect = (fun (n : string) comp _u_ueffTok -> ((((((((Core.v_handleCoreAtId_u_udirect "process") n) 485051770) (dtp_effectId n)) (fun dtb_u_u427 -> (let dtb_u_u429 = (Obj.magic dtb_u_u427) in (Obj.repr ((fun dtb_u_u430 -> dtb_u_u429)))))) v_processOpHIOWithHost) comp) _u_ueffTok))

# 285 "Base/Effect/Process.vuna"
let v_runProcessHost = (fun comp -> (Core.v_joinEff ((v_handleProcessHostWithHost "default") comp)))

# 285 "Base/Effect/Process.vuna"
let v_runProcessHost_u_udirect = (fun comp _u_ueffTok -> ((Core.v_joinEff_u_udirect ((v_handleProcessHostWithHost "default") comp)) _u_ueffTok))

# 289 "Base/Effect/Process.vuna"
let v_processErrorRet = (fun a -> (B_dData_dResult.C_Result_Ok (a)))

# 293 "Base/Effect/Process.vuna"
let v_processErrorOpHR = (fun (op : t_ProcessErrorOp) _u -> (match op with
  | C_ProcessErrorOp_ProcessFail (dtb__114) -> (B_dData_dResult.C_Result_Err ((v_processErrorText dtb__114)))
  | _ -> failwith "DT: impossible branch"
))

# 299 "Base/Effect/Process.vuna"
let v_runProcessError = (fun (n : string) comp -> (((((((Core.v_handleCoreAtId "process-error") n) 44116993) (dtp_effectId n)) v_processErrorRet) v_processErrorOpHR) comp))

# 299 "Base/Effect/Process.vuna"
let v_runProcessError_u_udirect = (fun (n : string) comp _u_ueffTok -> ((((((((Core.v_handleCoreAtId_u_udirect "process-error") n) 44116993) (dtp_effectId n)) v_processErrorRet) v_processErrorOpHR) comp) _u_ueffTok))

# 305 "Base/Effect/Process.vuna"
let v_runProcessIn = (fun dtb_u_u447 -> (Obj.repr ((fun dtb_u_u452 -> (let dtb_u_u455 = (((v_handleProcessHostWithHost_u_udirect "default") dtb_u_u447) dtb_u_u452) in (((v_runProcessError_u_udirect "process-error") dtb_u_u455) dtb_u_u452))))))

# 305 "Base/Effect/Process.vuna"
let v_runProcessIn_u_udirect = (fun comp _u_ueffTok -> (let dtb_u_u455 = (((v_handleProcessHostWithHost_u_udirect "default") comp) _u_ueffTok) in (((v_runProcessError_u_udirect "process-error") dtb_u_u455) _u_ueffTok)))

# 311 "Base/Effect/Process.vuna"
let v_runProcessResult = (fun comp -> ((v_runProcessError "process-error") (v_runProcessHost comp)))

# 311 "Base/Effect/Process.vuna"
let v_runProcessResult_u_udirect = (fun comp _u_ueffTok -> (((v_runProcessError_u_udirect "process-error") (v_runProcessHost comp)) _u_ueffTok))

# 315 "Base/Effect/Process.vuna"
let v_runProcessErrorHost = (fun dtb_u_u460 -> (Obj.repr ((fun dtb_u_u465 -> (let dtb_u_u468 = (((v_runProcessError_u_udirect "process-error") dtb_u_u460) dtb_u_u465) in (match dtb_u_u468 with
  | B_dData_dResult.C_Result_Ok (dtb_u_u469) -> (let dtb_u_u471 = dtb_u_u469 in dtb_u_u471)
  | B_dData_dResult.C_Result_Err (dtb_u_u473) -> (let dtb_u_u481 = ((B_dEffect_dHost.v_hostSync_u_udirect ((fun dtio_0 -> Obj.repr (fun (_ : Core.t_EffUnit) -> dtp_eprint dtio_0)) (String.concat "" ["vuna: "; dtb_u_u473; "\n"]))) dtb_u_u465) in (let dtb_u_u489 = ((B_dEffect_dHost.v_hostSync_u_udirect ((fun dtio_0 -> Obj.repr (fun (_ : Core.t_EffUnit) -> dtp_exit dtio_0)) 1)) dtb_u_u465) in ((Obj.magic (
# 324 "Base/Effect/Process.vuna"
try ((fun msg -> failwith msg) "unreachable: process error handler") with dt_at_exn -> dt_at_reraise "Base/Effect/Process.vuna:324:11" dt_at_exn)) dtb_u_u465)))
  | _ -> failwith "DT: impossible branch"
))))))

# 315 "Base/Effect/Process.vuna"
let v_runProcessErrorHost_u_udirect = (fun comp _u_ueffTok -> (let dtb_u_u468 = (((v_runProcessError_u_udirect "process-error") comp) _u_ueffTok) in (match dtb_u_u468 with
  | B_dData_dResult.C_Result_Ok (dtb_u_u469) -> (let dtb_u_u471 = dtb_u_u469 in dtb_u_u471)
  | B_dData_dResult.C_Result_Err (dtb_u_u473) -> (let dtb_u_u481 = ((B_dEffect_dHost.v_hostSync_u_udirect ((fun dtio_0 -> Obj.repr (fun (_ : Core.t_EffUnit) -> dtp_eprint dtio_0)) (String.concat "" ["vuna: "; dtb_u_u473; "\n"]))) _u_ueffTok) in (let dtb_u_u489 = ((B_dEffect_dHost.v_hostSync_u_udirect ((fun dtio_0 -> Obj.repr (fun (_ : Core.t_EffUnit) -> dtp_exit dtio_0)) 1)) _u_ueffTok) in ((Obj.magic (
# 324 "Base/Effect/Process.vuna"
try ((fun msg -> failwith msg) "unreachable: process error handler") with dt_at_exn -> dt_at_reraise "Base/Effect/Process.vuna:324:11" dt_at_exn)) _u_ueffTok)))
  | _ -> failwith "DT: impossible branch"
)))
