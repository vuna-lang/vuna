type dt_gc_stat = {
  dt_gs_minor_words : float;
  dt_gs_promoted_words : float;
  dt_gs_major_words : float;
  dt_gs_minor_collections : int;
  dt_gs_major_collections : int;
  dt_gs_heap_words : int;
  dt_gs_heap_chunks : int;
  dt_gs_live_words : int;
  dt_gs_live_blocks : int;
  dt_gs_free_words : int;
  dt_gs_free_blocks : int;
  dt_gs_largest_free : int;
  dt_gs_fragments : int;
  dt_gs_compactions : int;
  dt_gs_top_heap_words : int;
  dt_gs_stack_size : int;
}
external dt_gc_quick_stat : unit -> dt_gc_stat = "caml_gc_quick_stat"
(* GC 参数走 `caml_gc_get` / `caml_gc_set`（与 stdlib `Gc.get/set` 同一组 C 原语），
   不引用 `Gc` 模块——`Gc` 会把 Printexc / Printf / Buffer 整串拖进每个产物。
   字段顺序与 `Gc.control` 一致（版本升级时这里要跟着 mli 走）。 *)
type dt_gc_control = {
  dt_gc_minor_heap_size : int;
  dt_gc_major_heap_increment : int;
  dt_gc_space_overhead : int;
  dt_gc_verbose : int;
  dt_gc_max_overhead : int;
  dt_gc_stack_limit : int;
  dt_gc_allocation_policy : int;
  dt_gc_window_size : int;
  dt_gc_custom_major_ratio : int;
  dt_gc_custom_minor_ratio : int;
  dt_gc_custom_minor_max_size : int;
}
external dt_gc_get : unit -> dt_gc_control = "caml_gc_get"
external dt_gc_set : dt_gc_control -> unit = "caml_gc_set"
(* 8 MB minor heap（1048576 words）+ space_overhead 200。
   minor heap 是「分配密集型短程序 vs 深栈程序」之间的单一旋钮：
   - 2 MB（OCaml 默认）对短命分配最省（micro_concat 14ms vs 18ms），但每次 minor GC
     要扫栈，400k 层 handler 的深度夹具因此从 2.2x 涨到 3.4x 增长（checks.vuna-effect-machine-growth）；
   - 16 MB 对深栈最友好（同夹具 2.2x），但分配密集程序慢 40%；
   - 8 MB 落在两者之间：深度夹具 2.6x（门禁 3.0x），micro_concat 约 +3ms。
   读数见 docs/reference/performance-hotspots.md 的 GC 段。 *)
let () =
  let c = dt_gc_get () in
  dt_gc_set { c with dt_gc_minor_heap_size = 1048576; dt_gc_space_overhead = 200 }
let dtp_perf_on = lazy ((try Sys.getenv "VN_PERF_STATS" with Not_found -> "") <> "")
(* `Gc.allocated_bytes ()` 每次调用会为返回的 float 自分配一次；差值里固定带上起点那一次。
   启动时标定一次，稳态差值减掉它，零分配才读成 0。 *)
let dtp_probe_overhead = lazy (
  let a = Gc.allocated_bytes () in
  int_of_float (Gc.allocated_bytes () -. a))
let dtp_perf_alloc0 = ref 0.0
let dtp_perf_minor0 = ref 0
let dtp_perf_major0 = ref 0
let dtp_perf_end_alloc = ref 0.0
let dtp_perf_end_minor = ref 0
let dtp_perf_end_major = ref 0
let dtp_perf_ended = ref false
let dtp_perf_start () =
  if Lazy.force dtp_perf_on then begin
    let s = dt_gc_quick_stat () in
    dtp_perf_minor0 := s.dt_gs_minor_collections;
    dtp_perf_major0 := s.dt_gs_major_collections;
    prerr_string
      ("VN_PERF_START allocated_bytes=" ^ string_of_int (int_of_float (Gc.allocated_bytes ()))
       ^ " minor_collections=" ^ string_of_int s.dt_gs_minor_collections
       ^ " major_collections=" ^ string_of_int s.dt_gs_major_collections ^ "\n");
    (* 基线取在起始行打印之后：读数自身的分配不能算进稳态差值。 *)
    dtp_perf_alloc0 := Gc.allocated_bytes ();
    dtp_perf_end_alloc := !dtp_perf_alloc0;
    dtp_perf_end_minor := s.dt_gs_minor_collections;
    dtp_perf_end_major := s.dt_gs_major_collections;
    dtp_perf_ended := false
  end
let dtp_perf_end () =
  if Lazy.force dtp_perf_on then begin
    (* 先读累计分配，再取 `quick_stat`：后者的 record 分配不能算进稳态。 *)
    dtp_perf_end_alloc := Gc.allocated_bytes ();
    let s = dt_gc_quick_stat () in
    dtp_perf_end_minor := s.dt_gs_minor_collections;
    dtp_perf_end_major := s.dt_gs_major_collections;
    dtp_perf_ended := true
  end
let () =
  if (try Sys.getenv "VN_PERF_STATS" with Not_found -> "") <> "" then
    at_exit (fun () ->
      let s = dt_gc_quick_stat () in
      let w = float_of_int Sys.word_size /. 8. in
      let allocated = (s.dt_gs_minor_words +. s.dt_gs_major_words -. s.dt_gs_promoted_words) *. w in
      let ealloc = if !dtp_perf_ended then !dtp_perf_end_alloc else Gc.allocated_bytes () in
      let eminor = if !dtp_perf_ended then !dtp_perf_end_minor else s.dt_gs_minor_collections in
      let emajor = if !dtp_perf_ended then !dtp_perf_end_major else s.dt_gs_major_collections in
      let steady = ealloc -. !dtp_perf_alloc0 -. float_of_int (Lazy.force dtp_probe_overhead) in
      let steady = if steady < 0.0 then 0.0 else steady in
      prerr_string
        ("VN_PERF minor_words=" ^ string_of_int (int_of_float s.dt_gs_minor_words)
         ^ " major_words=" ^ string_of_int (int_of_float s.dt_gs_major_words)
         ^ " minor_collections=" ^ string_of_int s.dt_gs_minor_collections
         ^ " major_collections=" ^ string_of_int s.dt_gs_major_collections
         ^ " top_heap_words=" ^ string_of_int s.dt_gs_top_heap_words
         ^ " allocated_words=" ^ string_of_int (int_of_float allocated)
         ^ " allocated_bytes=" ^ string_of_int (int_of_float (Gc.allocated_bytes ()))
         ^ " steady_alloc_bytes=" ^ string_of_int (int_of_float steady)
         ^ " steady_minor_collections=" ^ string_of_int (eminor - !dtp_perf_minor0)
         ^ " steady_major_collections=" ^ string_of_int (emajor - !dtp_perf_major0)
         ^ "\n"))
let bi_add a b = a + b
let bi_sub a b = a - b
let bi_mul a b = a * b
let bi_div a b = if b = 0 then failwith "division by zero" else a / b
let bi_eq_int (a : int) (b : int) = a = b
let bi_neq_int (a : int) (b : int) = a <> b
let bi_eq_str (a : string) (b : string) = a = b
let bi_neq_str (a : string) (b : string) = a <> b
let bi_strFromInt (n : int) = string_of_int n
let bi_lt_int (a : int) (b : int) = a < b
let bi_le_int (a : int) (b : int) = a <= b
let bi_gt_int (a : int) (b : int) = a > b
let bi_ge_int (a : int) (b : int) = a >= b
let bi_lt_str (a : string) (b : string) = a < b
let bi_le_str (a : string) (b : string) = a <= b
let bi_gt_str (a : string) (b : string) = a > b
let bi_ge_str (a : string) (b : string) = a >= b
let bi_lt_bool (a : bool) (b : bool) = compare a b < 0
let bi_le_bool (a : bool) (b : bool) = compare a b <= 0
let bi_gt_bool (a : bool) (b : bool) = compare a b > 0
let bi_ge_bool (a : bool) (b : bool) = compare a b >= 0
let bi_concat a b = a ^ b
let bi_and a b = a && b
let bi_or a b = a || b
let bi_bitAnd (a : int) (b : int) = a land b
let bi_bitOr (a : int) (b : int) = a lor b
let bi_bitXor (a : int) (b : int) = a lxor b
let bi_bitNot (a : int) = lnot a
let bi_bitShl (a : int) (n : int) = if n < 0 || n >= 63 then 0 else a lsl n
let bi_bitShr (a : int) (n : int) = if n < 0 || n >= 63 then 0 else a lsr n
let bi_natSucc (n : int) = if n >= max_int then max_int else n + 1
let bi_natAdd (a : int) (b : int) = if a > max_int - b then max_int else a + b
let bi_natSub (a : int) (b : int) = if a <= b then 0 else a - b
let bi_natMul (a : int) (b : int) =
  if a <= 0 || b <= 0 then 0 else if a > max_int / b then max_int else a * b
let bi_natDiv (a : int) (b : int) = if b = 0 then failwith "division by zero" else a / b
let bi_natToInt (n : int) = n
let bi_natFromInt (n : int) = if n <= 0 then 0 else n
let dt_show_bool b = if b then "True" else "False"
let dtp_exit n = exit n
let bi_strLength (s : string) = String.length s
let bi_strUnpack (s : string) = List.init (String.length s) (fun i -> Char.code s.[i])
let bi_strPack (cs : int list) =
  let a = Array.of_list cs in
  String.init (Array.length a) (fun i -> Char.chr a.(i))
let dt_show_string s =
  let n = String.length s in
  let b = Bytes.create (2 * n + 2) in
  Bytes.set b 0 (Char.chr 34);
  let o = ref 1 in
  String.iter (fun c ->
    let k = Char.code c in
    if k = 34 then (Bytes.set b !o (Char.chr 92); Bytes.set b (!o + 1) (Char.chr 34); o := !o + 2)
    else if k = 92 then (Bytes.set b !o (Char.chr 92); Bytes.set b (!o + 1) (Char.chr 92); o := !o + 2)
    else if k = 10 then (Bytes.set b !o (Char.chr 92); Bytes.set b (!o + 1) (Char.chr 110); o := !o + 2)
    else if k = 9 then (Bytes.set b !o (Char.chr 92); Bytes.set b (!o + 1) (Char.chr 116); o := !o + 2)
    else if k = 13 then (Bytes.set b !o (Char.chr 92); Bytes.set b (!o + 1) (Char.chr 114); o := !o + 2)
    else (Bytes.set b !o c; incr o)) s;
  Bytes.set b !o (Char.chr 34);
  Bytes.sub_string b 0 (!o + 1)
let dtp_strHash (s : string) =
  let n = String.length s in
  let rec go i h = if i >= n then h else go (i + 1) ((h * 131) + Char.code (String.unsafe_get s i)) in
  go 0 0
let dtp_strAt (s : string) (i : int) = if i < 0 || i >= String.length s then -1 else Char.code s.[i]
let dtp_substring start len s =
  let n = String.length s in
  let st = if start < 0 then 0 else if start > n then n else start in
  let ln = if len < 0 then 0 else if st + len > n then n - st else len in
  String.sub s st ln
type _ Effect.t += Perform : int * int * string * string * Obj.t -> Obj.t Effect.t

(* 派发 id：与编译器 dispatchIdOf 及 native / wasm runtime 同一公式
   （FNV-1a 32 位，最后取低 30 位），三端对同一路由串必须得到同一个数。 *)
let dtp_effectId (s : string) : int =
  let h = ref 2166136261 in
  for i = 0 to String.length s - 1 do
    h := ((!h lxor Char.code (String.unsafe_get s i)) * 16777619) land 0xFFFFFFFF
  done;
  !h land 0x3FFFFFFF

(* bracket 的 abort cleanup 登记表（每纤程一份，LIFO）。
   `prim_effectHandleId` 在安装 handler 时记下当前深度 mark；handler 正常返回 /
   抛异常 / 丢弃续延（abort）时，把 mark 之上仍未弹出的 cleanup 逐个执行——这些
   正是被丢弃的续延里打开的 bracket。纤程用当前纤程 id 区分（调度器在运行某个
   任务时设置它）；非调度器上下文（-1）有一份独立栈。状态放在 `Domain.DLS` 里：
   每个 domain（线程）有自己的 cleanup 栈，domain 之间互不干扰。
   注意：cleanup 在 handler 退出点执行，只能访问**外层** handler（当前 handler
   的效应在该点不可用）；执行期异常被吞掉，避免污染 abort 结果。
   表示是「数组 + 深度」：push / pop / mark 都是 O(1)，pop 时清槽释放闭包。 *)
type dtp_cleanup_stack = {
  mutable dtp_cs_items : (int -> int) array;
  mutable dtp_cs_len : int;
}
type dtp_cleanup_state = {
  mutable dtp_cs_fiber : int;
  mutable dtp_cs_stacks : (int * dtp_cleanup_stack) list;
}
let dtp_cleanup_stateK =
  Domain.DLS.new_key (fun () -> { dtp_cs_fiber = -1; dtp_cs_stacks = [] })
let dtp_cleanup_state () = Domain.DLS.get dtp_cleanup_stateK
let dtp_cleanup_fiber_get () = (dtp_cleanup_state ()).dtp_cs_fiber
let dtp_cleanup_fiber_set (fid : int) = (dtp_cleanup_state ()).dtp_cs_fiber <- fid
(* 每 domain 的活纤程数很小（通常 1–2 条），关联表比 Hashtbl 更轻；Hashtbl 会
   把 Random / Printexc / Printf / Buffer 整串拖进产物，纯程序的启动成本明显变高。 *)
let rec dtp_cs_lookup fid = function
  | [] -> None
  | (k, r) :: rest -> if k = fid then Some r else dtp_cs_lookup fid rest
let dtp_cleanup_stack_of (fid : int) =
  let s = dtp_cleanup_state () in
  match dtp_cs_lookup fid s.dtp_cs_stacks with
  | Some r -> r
  | None ->
    let r = { dtp_cs_items = Array.make 8 (fun _ -> 0); dtp_cs_len = 0 } in
    s.dtp_cs_stacks <- (fid, r) :: s.dtp_cs_stacks;
    r
let dtp_cleanup_current () = dtp_cleanup_stack_of (dtp_cleanup_fiber_get ())
let dtp_cleanup_mark () = (dtp_cleanup_current ()).dtp_cs_len
let dtp_cleanup_drain_to (s : dtp_cleanup_stack) (mark : int) =
  while s.dtp_cs_len > mark do
    let i = s.dtp_cs_len - 1 in
    let f = s.dtp_cs_items.(i) in
    s.dtp_cs_items.(i) <- (fun _ -> 0);
    s.dtp_cs_len <- i;
    (try ignore (f 0) with _ -> ())
  done
let dtp_cleanup_run_to (mark : int) = dtp_cleanup_drain_to (dtp_cleanup_current ()) mark
let dtp_cleanup_run_all_for (fid : int) =
  dtp_cleanup_drain_to (dtp_cleanup_stack_of fid) 0
let dtp_cleanup_forget (fid : int) =
  let s = dtp_cleanup_state () in
  s.dtp_cs_stacks <- List.filter (fun (k, _) -> k <> fid) s.dtp_cs_stacks
let dtp_cleanup_reset () =
  let s = dtp_cleanup_state () in
  s.dtp_cs_stacks <- [];
  s.dtp_cs_fiber <- -1
(* 当前 handler 的 self 栈（每个 Domain 一份）：handler 安装时压入
   (keyId,nameId,key,name,ret,h)，`prim_effectSelf` 用它把子计算重新装进同一个 handler。
   帧在一次安装内不变，只分配一次；压栈按 handler 安装计，不随 perform 次数增长。 *)
let dtp_selfK = Domain.DLS.new_key (fun () -> ref ([] : Obj.t list))
let dtp_effect_run key name kid nid ret h th =
  let mark = dtp_cleanup_mark () in
  let st = Domain.DLS.get dtp_selfK in
  let frame = Obj.repr (kid, nid, key, name, Obj.repr ret, Obj.repr h) in
  let saved = !st in
  st := frame :: saved;
  let finish () =
    st := saved;
    dtp_cleanup_run_to mark
  in
  (* 外层 Obj.magic 与 continuation 的 Obj.t 表示一致：effc 的 continue 返回 Obj.t，
     去掉它会让 handler 的 answer 类型被钉成 Obj.t。
     clause 的 resume 保持尾位置：OCaml 5 的 deep handler 只在这条路径上不把每次
     perform 的帧留在栈上；非尾 resume 会让续延捕获/恢复随 perform 次数增长。所以
     self 栈的恢复与 cleanup 都放到 handler 退出点，而不是每次 perform 之后。 *)
  try
    let r =
      Obj.magic
        (match Effect.Deep.match_with th ()
          { retc = (fun x -> (Obj.magic ret) x);
            exnc = (fun e -> raise e);
            effc = (fun (type a) (eff : a Effect.t) -> match eff with
              | Perform (k, n, _, _, payload) when k = kid && n = nid ->
                Some (fun (cont : (a, Obj.t) Effect.Deep.continuation) ->
                  (Obj.magic h) payload (fun v -> Effect.Deep.continue cont (Obj.repr v)))
              | _ -> None) }
        with
        | r -> r
        | exception e -> raise e)
    in
    finish (); r
  with e -> finish (); raise e
let dtp_effect_handle_id key name kid nid ret h th =
  fun u -> dtp_effect_run key name kid nid ret h (fun () -> (Obj.magic th) u)
let dtp_effect_self th =
  match !(Domain.DLS.get dtp_selfK) with
  | top :: _ ->
    let (kid, nid, key, name, ret, h) = Obj.obj top in
    dtp_effect_run key name kid nid ret h (fun () -> (Obj.magic th) 0)
  | [] -> failwith "self outside handler"
let dtp_cleanup_push (f : int -> int) : int =
  let s = dtp_cleanup_current () in
  if s.dtp_cs_len = Array.length s.dtp_cs_items then begin
    let b = Array.make (2 * s.dtp_cs_len + 8) (fun _ -> 0) in
    Array.blit s.dtp_cs_items 0 b 0 s.dtp_cs_len;
    s.dtp_cs_items <- b
  end;
  s.dtp_cs_items.(s.dtp_cs_len) <- f;
  s.dtp_cs_len <- s.dtp_cs_len + 1;
  0
let dtp_cleanup_pop (_ : int) : int =
  let s = dtp_cleanup_current () in
  if s.dtp_cs_len > 0 then begin
    let i = s.dtp_cs_len - 1 in
    s.dtp_cs_items.(i) <- (fun _ -> 0);
    s.dtp_cs_len <- i
  end;
  0
let dtp_output_mutex = Mutex.create ()
let dtp_with_output_lock (f : unit -> int) : int =
  Mutex.lock dtp_output_mutex;
  (try
     let r = f () in
     Mutex.unlock dtp_output_mutex; r
   with e -> Mutex.unlock dtp_output_mutex; raise e)
let dtp_print s =
  (* 写失败（典型 EPIPE：`vuna … | head`）不再是宿主崩溃；输出到此为止。
     锁保证多 domain 并发打印时每次调用整体输出、不交错。 *)
  dtp_with_output_lock (fun () -> try print_string s; flush stdout; String.length s with _ -> 0)
let dtp_eprint s =
  dtp_with_output_lock (fun () -> try prerr_string s; flush stderr; String.length s with _ -> 0)
(* 宿主失败通道：try 变体不抛宿主异常，而是把失败码写进**当前 Domain** 的状态槽，
   返回默认值；base 的宿主 handler 随后读 status 转成 typed error。0 = 成功。
   用 Domain.DLS 而不是全局 ref：异步任务会在别的 Domain 上跑。 *)
let dtp_hostStatusK = Domain.DLS.new_key (fun () -> ref 0)
let dtp_hostSetStatus c = (Domain.DLS.get dtp_hostStatusK) := c
let dtp_hostStatus () = !(Domain.DLS.get dtp_hostStatusK)
let dtp_hostFail code = dtp_hostSetStatus (if code = 0 then 9 else code)
let dtp_hostReset () = dtp_hostSetStatus 0
let dtp_hostMark code e =
  ignore e;
  dtp_hostSetStatus (if code = 0 then 9 else code)
let dtp_readFile path =
  try
    let ch = open_in_bin path in
    (try
       let r = really_input_string ch (in_channel_length ch) in
       close_in_noerr ch; r
     with e -> close_in_noerr ch; raise e)
  with Sys_error msg -> failwith ("readFile: " ^ msg)
let dtp_readFileRange path offset length =
  try
    if offset < 0 || length <= 0 then ""
    else
      let ch = open_in_bin path in
      (try
         let r =
           let size = in_channel_length ch in
           if offset >= size then ""
           else (seek_in ch offset; really_input_string ch (min length (size - offset))) in
         close_in_noerr ch; r
       with e -> close_in_noerr ch; raise e)
  with Sys_error msg -> failwith ("readFileRange: " ^ msg)
let dtp_writeFile path contents =
  try
    let ch = open_out_bin path in
    (try output_string ch contents; close_out_noerr ch
     with e -> close_out_noerr ch; raise e);
    String.length contents
  with Sys_error msg -> failwith ("writeFile: " ^ msg)
let dtp_getArgs () =
  let argv = Sys.argv in
  let n = Array.length argv in
  if n <= 1 then [] else Array.to_list (Array.sub argv 1 (n - 1))
let dtp_readLine () =
  (try dtp_hostReset (); input_line stdin
   with End_of_file -> dtp_hostSetStatus 1; "")
let dtp_readBytes n =
  if n <= 0 then (dtp_hostSetStatus 1; "")
  else
    let b = Bytes.create n in
    let k = (try dtp_hostReset (); input stdin b 0 n with _ -> 0) in
    if k <= 0 then (dtp_hostSetStatus 1; "") else Bytes.sub_string b 0 k
let dtp_readDir path =
  try List.sort compare (Array.to_list (Sys.readdir path))
  with Sys_error msg -> failwith ("readDir: " ^ msg)
let dtp_isDirectory path =
  try Sys.is_directory path with Sys_error msg -> failwith ("isDirectory: " ^ msg)
let dtp_makeDir path =
  try (if Sys.file_exists path then 0 else (Sys.mkdir path 0o755; 0))
  with Sys_error msg -> failwith ("makeDir: " ^ msg)
let dtp_removeFile path =
  try (if Sys.file_exists path then (Sys.remove path; 0) else 0)
  with Sys_error msg -> failwith ("removeFile: " ^ msg)
let dtp_fileExists path = Sys.file_exists path
let dtp_getenv k = try Sys.getenv k with Not_found -> ""
let dtp_getcwd () = try Sys.getcwd () with _ -> "."
(* 解析符号链接与 `..`：与内核 realpath(3) 同口径；路径不存在 / 无权限时原样返回
   入参（调用方只关心「同一目录的两种写法落到同一个字符串」）。 *)
let dtp_realPath p = try Unix.realpath p with _ -> p
(* POSIX shell 单引号转义（与 Filename.quote 同形：结束单引号 → 反斜杠转义引号 → 重开
   单引号）。不引用 Filename 模块——它会把 Printexc / Printf / Buffer 拖进每个产物。 *)
let dtp_shell_quote s =
  let q = String.make 1 (Char.chr 39) in
  let bslash = String.make 1 (Char.chr 92) in
  let esc = q ^ bslash ^ q ^ q in
  q ^ String.concat esc (String.split_on_char (Char.chr 39) s) ^ q
let bi_add_float (a : float) (b : float) = a +. b
let bi_sub_float (a : float) (b : float) = a -. b
let bi_mul_float (a : float) (b : float) = a *. b
let bi_div_float (a : float) (b : float) = a /. b
let bi_eq_float (a : float) (b : float) = a = b
let bi_neq_float (a : float) (b : float) = a <> b
let bi_lt_float (a : float) (b : float) = a < b
let bi_le_float (a : float) (b : float) = a <= b
let bi_gt_float (a : float) (b : float) = a > b
let bi_ge_float (a : float) (b : float) = a >= b
let dt_def_locs_raw_ref : string ref = ref ""
let dt_set_locs_raw (raw : string) : unit =
  dt_def_locs_raw_ref := raw
type dt_raw_backtrace = int array
type dt_backtrace_slot =
  | Known_location of {
      is_raise : bool;
      filename : string;
      start_lnum : int;
      start_char : int;
      end_offset : int;
      end_lnum : int;
      end_char : int;
      is_inline : bool;
      defname : string;
    }
  | Unknown_location of { is_raise : bool }
external dt_record_backtrace : bool -> unit = "caml_record_backtrace"
external dt_get_raw_backtrace_prim : unit -> dt_raw_backtrace = "caml_get_exception_raw_backtrace"
external dt_convert_raw_backtrace : dt_raw_backtrace -> dt_backtrace_slot array = "caml_convert_raw_backtrace"
(* 回溯 / 位置表路径只用字符与字节原语：引用 `List` / `Array` / `String` / `Bytes`
   会把整串 stdlib 模块拖进每个产物的启动路径（纯 `main = 42` 的 text 有一半来自这里）。 *)
external dt_str_len : string -> int = "%string_length"
external dt_str_get : string -> int -> char = "%string_safe_get"
external dt_arr_len : 'a array -> int = "%array_length"
external dt_arr_get : 'a array -> int -> 'a = "%array_safe_get"
external dt_bytes_create : int -> bytes = "caml_create_bytes"
external dt_blit_string : string -> int -> bytes -> int -> int -> unit = "caml_blit_string" [@@noalloc]
external dt_bytes_set : bytes -> int -> char -> unit = "%bytes_safe_set"
external dt_bytes_to_string : bytes -> string = "%bytes_to_string"
let dt_sub s ofs len =
  let b = dt_bytes_create len in
  dt_blit_string s ofs b 0 len;
  dt_bytes_to_string b
let dt_quote_char = dt_bytes_create 1
let () = dt_bytes_set dt_quote_char 0 '"'
let dt_quote () = dt_bytes_to_string dt_quote_char
let dt_eq_sub s ofs len (t : string) =
  if dt_str_len t <> len then false
  else begin
    let ok = ref true in
    let i = ref 0 in
    while !ok && !i < len do
      if dt_str_get s (ofs + !i) <> dt_str_get t !i then ok := false;
      incr i
    done;
    !ok
  end
let dt_is_fun s a b =
  b - a = 5 && dt_str_get s a = '(' && dt_str_get s (a + 1) = 'f'
  && dt_str_get s (a + 2) = 'u' && dt_str_get s (a + 3) = 'n' && dt_str_get s (a + 4) = ')'
(* 帧名 `Unit.value`：取最后两段（跳过 `(fun)`），不建中间列表。 *)
let dt_frame_key nm =
  let n = dt_str_len nm in
  let name = ref (0, 0) and prev = ref (0, 0) and have = ref 0 in
  let start = ref 0 in
  let i = ref 0 in
  while !i <= n do
    (if !i = n || dt_str_get nm !i = '.' then begin
      if not (dt_is_fun nm !start !i) then begin
        prev := !name;
        name := (!start, !i);
        incr have
      end;
      start := !i + 1
    end);
    incr i
  done;
  if !have < 2 then None
  else
    let (a, b) = !name and (c, d) = !prev in
    Some (dt_sub nm c (d - c) ^ "." ^ dt_sub nm a (b - a))
(* 位置表是压平的 `key\ndisplay\nloc\n` 字符串：按行扫描，不建中间列表。 *)
let dt_scan_nl s pos =
  let n = dt_str_len s in
  let i = ref pos in
  while !i < n && dt_str_get s !i <> '\n' do incr i done;
  !i
let dt_def_loc_find key =
  let raw = !dt_def_locs_raw_ref in
  let n = dt_str_len raw in
  let rec go pos =
    if pos >= n then None
    else
      let k_end = dt_scan_nl raw pos in
      if k_end >= n then None
      else
        let d_start = k_end + 1 in
        let d_end = dt_scan_nl raw d_start in
        if d_end >= n then None
        else
          let l_start = d_end + 1 in
          let l_end = dt_scan_nl raw l_start in
          if dt_eq_sub raw pos (k_end - pos) key then
            Some (dt_sub raw d_start (d_end - d_start), dt_sub raw l_start (l_end - l_start))
          else go (l_end + 1)
  in go 0
let dt_get_raw_backtrace () = try dt_get_raw_backtrace_prim () with _ -> [||]
let dt_backtrace_slots bt = (try Some (dt_convert_raw_backtrace bt) with Failure _ -> None)
let dt_slot_defname slot =
  match slot with
  | Unknown_location _ -> None
  | Known_location l -> if l.defname = "" then None else Some l.defname
(* 表达式级位置：`dt_at_reraise` 配合生成代码里的 `try … with`，包住可能失败的纯内建
   （除零 / 越界 / 断言）。它只处理这些**纯**原语的异常，不碰效应（效应异常不会经过
   这里），因此不会改变 handler 的模式匹配。嵌套时保留最内层位置。
   生成端用 `try` 而不是闭包：`try` 在无异常路径上不分配，热循环里的每次下标读取不再
   构造闭包。 *)
exception Dt_at of string * exn
let dt_at_reraise loc e =
  match e with
  | Dt_at _ as inner -> raise inner
  | _ -> raise (Dt_at (loc, e))
let dt_exn_loc e = match e with Dt_at (loc, _) -> Some loc | _ -> None
(* 帧的源码位置：优先用 slot 自带的 debug location（表达式级 `#line` 已把行号写成
   `.vuna` 的行）。这里只给「文件:行」；精确列由 `dt_at_reraise` 的载荷单独打印。slot 没有
   位置时回落到定义位置表（无 DWARF 的裁剪产物、或该帧不在 `#line` 覆盖内）。 *)
let dt_slot_loc slot =
  match slot with
  | Unknown_location _ -> None
  | Known_location l ->
      if l.filename = "" || l.start_lnum <= 0 then None
      else Some (l.filename ^ ":" ^ string_of_int l.start_lnum)
let dt_frame_label slot =
  match dt_slot_defname slot with
  | None -> None
  | Some nm ->
    match dt_frame_key nm with
    | None -> None
    | Some key ->
      (match dt_def_loc_find key with
       | Some (display, loc) ->
         let text = match dt_slot_loc slot with Some s -> s | None -> loc in
         Some (display ^ " (" ^ text ^ ")")
       | None -> None)
let dt_exn_quote m = dt_quote () ^ m ^ dt_quote ()
let rec dt_exn_msg e =
  match e with
  | Dt_at (_, inner) -> dt_exn_msg inner
  | Effect.Unhandled (Perform (_, _, key, name, _)) -> "unhandled effect " ^ key ^ " (instance " ^ name ^ ")"
  | Failure m -> m
  | Invalid_argument m -> "Invalid_argument(" ^ dt_exn_quote m ^ ")"
  | Sys_error m -> "Sys_error(" ^ dt_exn_quote m ^ ")"
  | Not_found -> "Not_found"
  | End_of_file -> "End_of_file"
  | Division_by_zero -> "Division_by_zero"
  | Stack_overflow -> "Stack_overflow"
  | Out_of_memory -> "Out_of_memory"
  | Sys.Break -> "Sys.Break"
  | _ -> "<exception>"
let dt_report_exn e bt =
  prerr_string ("vuna: runtime error: " ^ dt_exn_msg e ^ "\n");
  (match dt_exn_loc e with Some loc -> prerr_string ("  at " ^ loc ^ "\n") | None -> ());
  match dt_backtrace_slots bt with
  | None -> ()
  | Some slots ->
    let shown = ref 0 and last = ref "" and i = ref 0 in
    let n = dt_arr_len slots in
    while !i < n && !shown < 12 do
      (match dt_frame_label (dt_arr_get slots !i) with
       | Some s -> if s <> !last then begin prerr_string ("  at " ^ s ^ "\n"); incr shown; last := s end
       | None -> ());
      incr i
    done
let dtp_hostCode (e : exn) : int =
  match e with
  | Unix.Unix_error (Unix.ENOENT, _, _) -> 1
  | Unix.Unix_error ((Unix.EACCES | Unix.EPERM), _, _) -> 2
  | Unix.Unix_error (Unix.ENOSPC, _, _) -> 3
  | Unix.Unix_error (Unix.ENOTDIR, _, _) -> 4
  | Unix.Unix_error (Unix.EISDIR, _, _) -> 5
  | Unix.Unix_error (Unix.EEXIST, _, _) -> 6
  | _ -> 9
(* `Sys_error` 不带 errno；先 `Unix.stat` 一次拿到具体原因，再退回通用码。 *)
let dtp_hostCodeAt path (e : exn) : int =
  try ignore (Unix.stat path); dtp_hostCode e
  with e2 -> dtp_hostCode e2
(* 临时文件名带 pid + domain id：同进程多个 domain 并发写同一路径时互不覆盖。 *)
let dtp_tmpSuffix () : string =
  "." ^ string_of_int (Unix.getpid ()) ^ "." ^ string_of_int (Domain.self () :> int) ^ ".tmp"
let dtp_writeFileAtomic path contents =
  let tmp = path ^ dtp_tmpSuffix () in
  let write () =
    let ch = open_out_bin tmp in
    Fun.protect ~finally:(fun () -> close_out_noerr ch) (fun () -> output_string ch contents) in
  (try write (); Sys.rename tmp path; String.length contents
   with e -> (try Sys.remove tmp with _ -> ()); raise e)
let dtp_fileMtime path =
  (try dtp_hostReset (); int_of_float (Unix.stat path).Unix.st_mtime
   with e -> dtp_hostMark (dtp_hostCode e) e; 0)
let dtp_fileSize path =
  (try dtp_hostReset (); (Unix.stat path).Unix.st_size
   with e -> dtp_hostMark (dtp_hostCode e) e; 0)
let dtp_tryReadFile path =
  (try
     dtp_hostReset ();
     let fd = Unix.openfile path [Unix.O_RDONLY] 0 in
     Fun.protect ~finally:(fun () -> (try Unix.close fd with _ -> ()))
       (fun () ->
          let buf = Buffer.create 65536 in
          let tmp = Bytes.create 65536 in
          let rec go () =
            let n = Unix.read fd tmp 0 (Bytes.length tmp) in
            if n > 0 then (Buffer.add_subbytes buf tmp 0 n; go ()) in
          go (); Buffer.contents buf)
   with e -> dtp_hostMark (dtp_hostCode e) e; "")
let dtp_tryReadFileRange path offset length =
  (try
     dtp_hostReset ();
     if offset < 0 || length <= 0 then ""
     else
       let fd = Unix.openfile path [Unix.O_RDONLY] 0 in
       Fun.protect ~finally:(fun () -> (try Unix.close fd with _ -> ()))
         (fun () ->
            let size = (Unix.stat path).Unix.st_size in
            if offset >= size then ""
            else
              let want = min length (size - offset) in
              ignore (Unix.lseek fd offset Unix.SEEK_SET);
              let b = Bytes.create want in
              let rec go pos =
                if pos < want then
                  let k = Unix.read fd b pos (want - pos) in
                  if k > 0 then go (pos + k) in
              go 0; Bytes.sub_string b 0 want)
   with e -> dtp_hostMark (dtp_hostCode e) e; "")
let dtp_tryWriteFile path contents =
  (try
     dtp_hostReset ();
     let fd = Unix.openfile path [Unix.O_WRONLY; Unix.O_CREAT; Unix.O_TRUNC] 0o666 in
     Fun.protect ~finally:(fun () -> (try Unix.close fd with _ -> ()))
       (fun () ->
          let b = Bytes.of_string contents in
          let n = Bytes.length b in
          let rec go off =
            if off < n then
              let k = Unix.write fd b off (n - off) in
              if k > 0 then go (off + k) in
          go 0);
     String.length contents
   with e -> dtp_hostMark (dtp_hostCode e) e; 0)
let dtp_tryWriteFileAtomic path contents =
  let tmp = path ^ dtp_tmpSuffix () in
  (try
     dtp_hostReset ();
     (let fd = Unix.openfile tmp [Unix.O_WRONLY; Unix.O_CREAT; Unix.O_TRUNC] 0o666 in
      Fun.protect ~finally:(fun () -> (try Unix.close fd with _ -> ()))
        (fun () ->
           let b = Bytes.of_string contents in
           let n = Bytes.length b in
           let rec go off =
             if off < n then
               let k = Unix.write fd b off (n - off) in
               if k > 0 then go (off + k) in
           go 0));
     Unix.rename tmp path;
     String.length contents
   with e -> (try Unix.unlink tmp with _ -> ()); dtp_hostFail (dtp_hostCode e); 0)
let dtp_tryReadDir path =
  (try dtp_hostReset (); List.sort compare (Array.to_list (Sys.readdir path))
   with e -> dtp_hostFail (dtp_hostCodeAt path e); [])
let dtp_tryIsDirectory path =
  (try dtp_hostReset (); (Unix.stat path).Unix.st_kind = Unix.S_DIR
   with e -> dtp_hostMark (dtp_hostCode e) e; false)
let dtp_tryMakeDir path =
  (try
     dtp_hostReset ();
     (try Unix.mkdir path 0o755 with Unix.Unix_error (Unix.EEXIST, _, _) -> ());
     0
   with e -> dtp_hostMark (dtp_hostCode e) e; 1)
let dtp_tryRemoveFile path =
  (try
     dtp_hostReset ();
     (try Unix.unlink path with Unix.Unix_error (Unix.ENOENT, _, _) -> ());
     0
   with e -> dtp_hostMark (dtp_hostCode e) e; 1)
let dtp_tryRemoveTree path =
  let rec go p =
    try
      let st = Unix.lstat p in
      (match st.Unix.st_kind with
       | Unix.S_DIR ->
           Array.iter (fun e -> go (Filename.concat p e)) (Sys.readdir p);
           Unix.rmdir p
       | _ -> Unix.unlink p)
    with Unix.Unix_error (Unix.ENOENT, _, _) -> () in
  (try dtp_hostReset (); go path; 0
   with e -> dtp_hostMark (dtp_hostCode e) e; 1)
let dtp_tryRename src dst =
  (try dtp_hostReset (); Unix.rename src dst; 0
   with e -> dtp_hostMark (dtp_hostCode e) e; 1)
let dtp_trySymlink target link =
  (try dtp_hostReset (); Unix.symlink target link; 0
   with e -> dtp_hostMark (dtp_hostCode e) e; 1)
let dtp_tryMakeDirExclusive path =
  (try dtp_hostReset (); Unix.mkdir path 0o755; 0
   with e -> dtp_hostMark (dtp_hostCode e) e; 1)
let dtp_isTty () = Unix.isatty Unix.stdout
(* 在跑的子进程 pid 槽（64 个）：`dtp_runIn` / `dtp_tryRunIn` / `dtp_spawn` 登记，
   回收时摘掉；父进程收到终止类信号时逐个收掉，路由层被 kill 也不会把插件子进程留成孤儿。

   读者是信号处理器：它可能正好打断写者，所以槽用 `Atomic` 发布、不拿锁。只有并发子进程
   超过 64 个时，后来的子进程才会不被跟踪。 *)
let dtp_child_slots = 64
let dtp_child_pids : int Atomic.t array =
  Array.init dtp_child_slots (fun _ -> Atomic.make 0)
let dtp_child_add (pid : int) =
  let rec go i =
    if i < dtp_child_slots then
      if Atomic.compare_and_set dtp_child_pids.(i) 0 pid then () else go (i + 1) in
  go 0
let dtp_child_drop (pid : int) =
  let rec go i =
    if i < dtp_child_slots then
      if Atomic.compare_and_set dtp_child_pids.(i) pid 0 then () else go (i + 1) in
  go 0
let dtp_child_kill (sig_ : int) =
  for i = 0 to dtp_child_slots - 1 do
    let pid = Atomic.get dtp_child_pids.(i) in
    if pid <> 0 then (try Unix.kill pid sig_ with _ -> ())
  done
(* 收掉已退出的子进程（`WNOHANG`）：信号处理器等宽限时用，避免把僵尸当成还活着。 *)
let dtp_child_reap () =
  for i = 0 to dtp_child_slots - 1 do
    let pid = Atomic.get dtp_child_pids.(i) in
    if pid <> 0 then
      match Unix.waitpid [Unix.WNOHANG] pid with
      | (0, _) -> ()
      | _ -> dtp_child_drop pid
      | exception _ -> dtp_child_drop pid
  done
(* 是否还有被跟踪的子进程（含未被回收的僵尸）。 *)
let dtp_child_any () =
  let any = ref false in
  for i = 0 to dtp_child_slots - 1 do
    if Atomic.get dtp_child_pids.(i) <> 0 then any := true
  done;
  !any
(* 终止流程已经开始：并行 domain 里刚 spawn 的子进程要立刻收掉，否则它会从收尾的
   子进程表扫过之后才登记，父进程按信号退出后留成孤儿。 *)
let dtp_terminating = ref false
(* 终止类信号的统一出口：先把 `first` 发给子进程，宽限内仍在就 KILL，最后恢复默认处理器
   重发 `sig_`——退出状态保持「被信号终止」，而不是一个普通退出码。 *)
let dtp_terminate_children_and_die (first : int) (sig_ : int) =
  dtp_terminating := true;
  dtp_child_kill first;
  let rec grace n =
    if n > 0 && dtp_child_any () then begin
      Unix.sleepf 0.02;
      dtp_child_reap ();
      grace (n - 1)
    end in
  grace 25;
  if dtp_child_any () then dtp_child_kill Sys.sigkill;
  Sys.set_signal sig_ Sys.Signal_default;
  (try Unix.kill (Unix.getpid ()) sig_ with _ -> exit (128 + sig_))
(* 首次起子进程时装上终止转发：没有子进程的程序行为不变。TERM / HUP / QUIT / INT 都是
   「先转给子进程、再按原信号退出」；INT 先发 INT，其余先发 TERM。Ctrl-C 要停掉整棵命令树：
   只转发不退会让插件的循环把当前子进程的失败当成一项结果，接着跑下一项。 *)
let dtp_children_armed = ref false
let dtp_kill_children_and_die sig_ =
  dtp_terminate_children_and_die Sys.sigterm sig_
let dtp_handle_term sig_ _ =
  (try dtp_kill_children_and_die sig_ with _ -> exit (128 + sig_))
let dtp_handle_int _ =
  (try dtp_terminate_children_and_die Sys.sigint Sys.sigint
   with _ -> exit (128 + Sys.sigint))
let dtp_arm_children () =
  if not !dtp_children_armed then begin
    dtp_children_armed := true;
    Sys.set_signal Sys.sigterm (Sys.Signal_handle (dtp_handle_term Sys.sigterm));
    Sys.set_signal Sys.sighup (Sys.Signal_handle (dtp_handle_term Sys.sighup));
    Sys.set_signal Sys.sigquit (Sys.Signal_handle (dtp_handle_term Sys.sigquit));
    Sys.set_signal Sys.sigint (Sys.Signal_handle dtp_handle_int);
    at_exit (fun () -> dtp_child_kill Sys.sigterm)
  end
(* fork + exec `prog`（argv 首项由调用方给全），父进程登记子进程 pid 并返回。
   用 `Unix.create_process` 而不是 `Unix.fork`：OCaml 5 的 `Unix.fork` 在进程里有过 domain
   之后直接失败（REPL 的索引构建会用 domain 并行），而 `create_process` 没有这个限制；它
   内部是 `execvp`，与旧路径一样按 PATH 查找（`Sys.executable_name` 可能不带目录）。 *)
let dtp_spawn_prog (prog : string) (argv : string array) : int =
  dtp_arm_children ();
  dtp_hostReset ();
  let pid = Unix.create_process prog argv Unix.stdin Unix.stdout Unix.stderr in
  dtp_child_add pid;
  if !dtp_terminating then (try Unix.kill pid Sys.sigkill with _ -> ());
  pid
(* 起 `/bin/sh -c cmd` 并等它，返回退出码；被信号终止时给 255（与 `Sys.command` 同口径，
   下游 `childRunIn` 的调用点行为不变）。子进程留在前台进程组：交互子进程读终端、
   收 Ctrl-C 的行为不变。 *)
let dtp_sh (cmd : string) : int =
  (* 子进程继承 stdout/stderr：先落盘本进程的缓冲，否则缓冲内容会被两份进程各写一遍。 *)
  flush_all ();
  let pid = dtp_spawn_prog "/bin/sh" [| "/bin/sh"; "-c"; cmd |] in
  let rec go () =
    match Unix.waitpid [] pid with
    | (_, Unix.WEXITED c) -> c
    | (_, _) -> 255
    | exception Unix.Unix_error (Unix.EINTR, _, _) -> go ()
    (* 已被信号处理器回收（进程正要按信号退出）：仍按「被信号终止」报告。 *)
    | exception Unix.Unix_error (Unix.ECHILD, _, _) -> 255 in
  let code = go () in
  dtp_child_drop pid;
  code
(* 目录存在且确实是目录；任何异常按「不存在」处理（与 `Sys.chdir` 失败的映射一致）。 *)
let dtp_dirExists path =
  (try Sys.file_exists path && Sys.is_directory path with _ -> false)
(* 当前进程能否进入这个目录（`X_OK` 在目录上就是「可搜索 / 穿过」）；异常按不可用处理。 *)
let dtp_dirUsable path =
  (try Unix.access path [Unix.X_OK]; true with _ -> false)
let dtp_runIn dir args =
  dtp_hostReset ();
  let quote s = dtp_shell_quote s in
  let cmd = String.concat " " (List.map quote args) in
  (* 宿主侧先判目录：不存在 / 不是目录给状态 1，存在但进不去（权限）给状态 2；两者都
     不 spawn 也不打印（`sh` 的 `cd` 失败会把错误写到 stderr，污染调用方捕获的输出；
     旧实现在 OCaml 里 `Sys.chdir` 失败同样没有输出，并按 errno 区分这两类）。 *)
  if not (dtp_dirExists dir) then (dtp_hostSetStatus 1; -1)
  else if not (dtp_dirUsable dir) then (dtp_hostSetStatus 2; -1)
  else
    (* `cd` 仍在 shell 里做：进程级 cwd 不动（多 domain 下不能改进程 cwd）。判目录与
       spawn 之间目录可能被删（TOCTOU），`cd` 的 stderr 屏蔽掉，失败仍旧走 125 哨兵
       （与命令自己的退出码区分）→ 状态 1。
       末尾 `exec` 让 shell 直接变成命令：不 exec 的 `/bin/sh` 会多一层父进程，
       父进程收到 TERM 时只杀掉那一层，真正的命令（及其子进程）会留下。 *)
    let code = dtp_sh ("cd " ^ quote dir ^ " 2>/dev/null || exit 125; exec " ^ cmd) in
    if code = 125 then (dtp_hostSetStatus 1; -1) else code
let dtp_tryRunIn dir args =
  (* cwd 由 `dtp_runIn` 在 shell 里切：不改进程 cwd（多 domain 下 chdir 是进程级的），
     目录进不去同样走 125 哨兵 → 状态槽 1。 *)
  (try dtp_runIn dir args with e -> dtp_hostFail (dtp_hostCodeAt dir e); -1)
let dtp_timeUs () = int_of_float (Unix.gettimeofday () *. 1000000.0)
let dtp_sleep us =
  (if us > 0 then Unix.sleepf (float_of_int us /. 1000000.0));
  0
let dtp_execPath () = try Unix.readlink "/proc/self/exe" with _ -> Sys.executable_name
let dtp_spawn (args : string list) : int =
  let prog = Sys.executable_name in
  dtp_spawn_prog prog (Array.of_list (prog :: args))
let dtp_wait (pid : int) : int =
  dtp_hostReset ();
  let rec go () =
    match Unix.waitpid [] pid with
    | (_, Unix.WEXITED c) -> c
    | (_, _) -> 1
    | exception Unix.Unix_error (Unix.EINTR, _, _) -> go ()
    | exception Unix.Unix_error (Unix.ECHILD, _, _) -> 1 in
  let code = go () in
  dtp_child_drop pid;
  code
(* 交互式子进程：会话表按 pid 索引（与 `dtp_spawn` 返回的句柄同一空间）。`s_rd` / `s_wr`
   是父进程这一端的 fd；pty 会话两者同为 master。会话在 `dtp_childClose` 或进程退出时
   关闭；`dtp_wait` 只回收 pid，内核里已缓冲的数据仍可继续读到 EOF。 *)
type dtp_session = {
  s_pid : int;
  s_rd : Unix.file_descr;
  s_wr : Unix.file_descr;
  mutable s_closed : bool;
}
let dtp_session_slots = 64
let dtp_sessions : dtp_session option Atomic.t array =
  Array.init dtp_session_slots (fun _ -> Atomic.make None)
let dtp_session_add pid rd wr =
  let s = Some { s_pid = pid; s_rd = rd; s_wr = wr; s_closed = false } in
  let rec go i =
    if i >= dtp_session_slots then false
    else if Atomic.compare_and_set dtp_sessions.(i) None s then true
    else go (i + 1) in
  go 0
let dtp_session_find pid =
  let rec go i =
    if i >= dtp_session_slots then None
    else match Atomic.get dtp_sessions.(i) with
      | Some s when s.s_pid = pid -> Some s
      | _ -> go (i + 1) in
  go 0
let dtp_session_close s =
  if not s.s_closed then begin
    s.s_closed <- true;
    (try Unix.close s.s_rd with _ -> ());
    if s.s_wr <> s.s_rd then (try Unix.close s.s_wr with _ -> ())
  end
let dtp_session_release pid =
  let rec go i =
    if i >= dtp_session_slots then ()
    else match Atomic.get dtp_sessions.(i) with
      | Some s when s.s_pid = pid -> dtp_session_close s
      | _ -> go (i + 1) in
  go 0
let dtp_sessions_close_all () =
  for i = 0 to dtp_session_slots - 1 do
    match Atomic.get dtp_sessions.(i) with
    | Some s -> dtp_session_close s
    | None -> ()
  done
let () = at_exit dtp_sessions_close_all
(* pty 分配 / 窗口尺寸走 C 桩（OCaml 的 Unix 没有 ioctl）；子进程用 posix_spawn 起，
   不在 fork 之后进 OCaml runtime。 *)
external dtp_ptyOpen : int -> int -> Unix.file_descr * Unix.file_descr = "vuna_pty_open"
external dtp_ptySpawn : Unix.file_descr -> string array -> int = "vuna_pty_spawn"
external dtp_ptyResize : Unix.file_descr -> int -> int -> int = "vuna_pty_resize"
let dtp_spawnPiped (args : string list) : int =
  dtp_arm_children ();
  dtp_hostReset ();
  match args with
  | [] -> dtp_hostSetStatus 2; -1
  | _ ->
    let argv = Array.of_list args in
    let (rd, cwr) = Unix.pipe ~cloexec:true () in
    let (crd, wr) = Unix.pipe ~cloexec:true () in
    (match (try Ok (Unix.create_process argv.(0) argv rd wr Unix.stderr) with e -> Error e) with
     | Error e ->
       List.iter (fun fd -> (try Unix.close fd with _ -> ())) [rd; cwr; crd; wr];
       dtp_hostMark (dtp_hostCode e) e; -1
     | Ok pid ->
       (try Unix.close rd with _ -> ());
       (try Unix.close wr with _ -> ());
       dtp_child_add pid;
       if dtp_session_add pid crd cwr then begin
         if !dtp_terminating then (try Unix.kill pid Sys.sigkill with _ -> ());
         pid
       end else begin
         dtp_session_release pid;
         (try Unix.kill pid Sys.sigkill with _ -> ());
         (try ignore (Unix.waitpid [] pid) with _ -> ());
         dtp_child_drop pid;
         dtp_hostSetStatus 10; -1
       end)
let dtp_spawnPty (cols : int) (rows : int) (args : string list) : int =
  dtp_arm_children ();
  dtp_hostReset ();
  match args with
  | [] -> dtp_hostSetStatus 2; -1
  | _ ->
    (try
       let (master, slave) = dtp_ptyOpen cols rows in
       let pid = dtp_ptySpawn slave (Array.of_list args) in
       (try Unix.close slave with _ -> ());
       if pid < 0 then begin
         (try Unix.close master with _ -> ());
         dtp_hostSetStatus 2; -1
       end else begin
         dtp_child_add pid;
         if dtp_session_add pid master master then begin
           if !dtp_terminating then (try Unix.kill pid Sys.sigkill with _ -> ());
           pid
         end else begin
           dtp_session_release pid;
           (try Unix.kill pid Sys.sigkill with _ -> ());
           (try ignore (Unix.waitpid [] pid) with _ -> ());
           dtp_child_drop pid;
           dtp_hostSetStatus 10; -1
         end
       end
     with e -> dtp_hostMark (dtp_hostCode e) e; -1)
let dtp_childWrite pid (s : string) : int =
  dtp_hostReset ();
  match dtp_session_find pid with
  | None -> dtp_hostSetStatus 9; -1
  | Some sess ->
    let len = String.length s in
    let rec go off =
      if off >= len then off
      else
        match Unix.write_substring sess.s_wr s off (len - off) with
        | 0 -> off
        | k -> go (off + k)
        | exception Unix.Unix_error (Unix.EINTR, _, _) -> go off in
    (try go 0 with e -> dtp_hostMark (dtp_hostCode e) e; -1)
let dtp_childRead pid (maxBytes : int) (timeoutUs : int) : string =
  dtp_hostReset ();
  match dtp_session_find pid with
  | None -> dtp_hostSetStatus 9; ""
  | Some sess ->
    if maxBytes <= 0 then ""
    else
      let ready =
        try
          let t = if timeoutUs < 0 then -1.0 else float_of_int timeoutUs /. 1000000.0 in
          let r, _, _ = Unix.select [sess.s_rd] [] [] t in
          r <> []
        with Unix.Unix_error (Unix.EINTR, _, _) -> false
           | e -> dtp_hostMark (dtp_hostCode e) e; false in
      if not ready then (dtp_hostSetStatus 2; "")
      else
        let buf = Bytes.create maxBytes in
        match Unix.read sess.s_rd buf 0 maxBytes with
        | 0 -> dtp_hostSetStatus 1; ""
        | k -> Bytes.sub_string buf 0 k
        | exception Unix.Unix_error (Unix.EIO, _, _) ->
          (* pty 对端关闭后 master 的 read 给 EIO，按 EOF 处理。 *)
          dtp_hostSetStatus 1; ""
        | exception Unix.Unix_error (Unix.EINTR, _, _) -> ""
        | exception e -> dtp_hostMark (dtp_hostCode e) e; ""
let dtp_childClose pid : int =
  dtp_hostReset ();
  match dtp_session_find pid with
  | None -> 0
  | Some sess -> dtp_session_close sess; 0
let dtp_childResize pid (cols : int) (rows : int) : int =
  dtp_hostReset ();
  match dtp_session_find pid with
  | None -> dtp_hostSetStatus 9; -1
  | Some sess ->
    let rc = dtp_ptyResize sess.s_wr cols rows in
    if rc < 0 then (dtp_hostSetStatus 9; -1) else 0
(* ------------------------------------------------------------------ *)
(* Threads and synchronization primitives (OCaml 5 domains).           *)
(* ------------------------------------------------------------------ *)

type dtp_thread_handle = {
  mutable dtp_th_done : bool;
  mutable dtp_th_value : Obj.t;
  dtp_th_domain : Obj.t Domain.t;
}

let dtp_thread_spawn (th : int -> 'a) : Obj.t =
  let d = Domain.spawn (fun () -> Obj.repr (th 0)) in
  Obj.repr { dtp_th_done = false; dtp_th_value = Obj.repr (); dtp_th_domain = d }

let dtp_thread_join (t : Obj.t) : 'a =
  let h : dtp_thread_handle = Obj.obj t in
  if h.dtp_th_done then Obj.obj h.dtp_th_value
  else if Domain.get_id h.dtp_th_domain = Domain.self () then failwith "thread: join self"
  else begin
    let v = Domain.join h.dtp_th_domain in
    h.dtp_th_value <- v;
    h.dtp_th_done <- true;
    Obj.obj v
  end

let dtp_thread_yield () : int =
  (try Unix.sleepf 0.0 with _ -> ());
  0

let dtp_thread_id () : int = (Domain.self () :> int)

let dtp_thread_parallelism () : int = Domain.recommended_domain_count ()

let dtp_mutex_new () : Obj.t = Obj.repr (Mutex.create ())
let dtp_mutex_lock (m : Obj.t) : int = Mutex.lock (Obj.obj m); 0
let dtp_mutex_try_lock (m : Obj.t) : bool = Mutex.try_lock (Obj.obj m)
let dtp_mutex_unlock (m : Obj.t) : int = Mutex.unlock (Obj.obj m); 0

let dtp_condvar_new () : Obj.t = Obj.repr (Condition.create ())
let dtp_condvar_wait (c : Obj.t) (m : Obj.t) : int =
  Condition.wait (Obj.obj c) (Obj.obj m);
  0
let dtp_condvar_signal (c : Obj.t) : int = Condition.signal (Obj.obj c); 0
let dtp_condvar_broadcast (c : Obj.t) : int = Condition.broadcast (Obj.obj c); 0

let dtp_atomic_new (v : int) : Obj.t = Obj.repr (Atomic.make v)
let dtp_atomic_load (a : Obj.t) : int = Atomic.get (Obj.obj a)
let dtp_atomic_store (a : Obj.t) (v : int) : int =
  Atomic.set (Obj.obj a) v;
  0
let dtp_atomic_fetch_add (a : Obj.t) (v : int) : int =
  Atomic.fetch_and_add (Obj.obj a) v
let dtp_atomic_exchange (a : Obj.t) (v : int) : int = Atomic.exchange (Obj.obj a) v
let dtp_atomic_compare_exchange (a : Obj.t) (expected : int) (desired : int) : int =
  let cell : int Atomic.t = Obj.obj a in
  let rec loop () =
    let prev = Atomic.get cell in
    if prev <> expected then prev
    else if Atomic.compare_and_set cell expected desired then prev
    else loop ()
  in
  loop ()
(* vuna text log runtime (generated; see docs/reference/logging.md). *)
let dtp_log_qc = Char.chr 34
let dtp_log_bs = Char.chr 92
let dtp_log_nl = Char.chr 10
let dtp_log_lb = Char.chr 123
let dtp_log_rb = Char.chr 125
let dtp_log_ls = Char.chr 91
let dtp_log_rs = Char.chr 93
let dtp_log_colon = Char.chr 58
let dtp_log_comma = Char.chr 44

let dtp_log_level_value = (
  let env = String.lowercase_ascii (try Sys.getenv "VUNA_LOG" with Not_found -> "") in
  if env = "" then 1
  else match env with
    | "off" | "none" -> -1
    | "error" -> 0
    | "warn" -> 1
    | "info" -> 2
    | "debug" -> 3
    | "trace" -> 4
    | s -> (match int_of_string_opt s with Some n -> n | None -> 1))

let dtp_log_threshold () = dtp_log_level_value

let dtp_log_name (lvl : int) =
  if lvl <= 0 then "ERROR"
  else if lvl = 1 then "WARN"
  else if lvl = 2 then "INFO"
  else if lvl = 3 then "DEBUG"
  else "TRACE"

let dtp_log_scopes_value = (
  let raw = try Sys.getenv "VUNA_LOG_SCOPE" with Not_found -> "" in
  if raw = "" then []
  else List.filter (fun s -> s <> "") (List.map String.trim (String.split_on_char ',' raw)))

let dtp_log_scope_cache : (string, bool) Hashtbl.t = Hashtbl.create 16

let dtp_log_glob (pat : string) (s : string) =
  let np = String.length pat and ns = String.length s in
  let rec go i j =
    if i = np then j = ns
    else match pat.[i] with
      | '*' -> go (i + 1) j || (j < ns && go i (j + 1))
      | '?' -> j < ns && go (i + 1) (j + 1)
      | c -> j < ns && c = s.[j] && go (i + 1) (j + 1)
  in go 0 0

let dtp_log_scope_match (pat : string) (scope : string) =
  if String.contains pat '*' || String.contains pat '?' then dtp_log_glob pat scope
  else if String.contains pat '.' then
    (* 带点的模式按点边界前缀匹配：`Vunac` 命中 `Vunac.*`，不命中 `VunacBase`。 *)
    scope = pat
    || (String.length scope > String.length pat
        && String.sub scope 0 (String.length pat) = pat
        && scope.[String.length pat] = '.')
  else
    String.length scope >= String.length pat
    && String.sub scope 0 (String.length pat) = pat

let dtp_log_scope_eval (scope : string) (pats : string list) =
  let inc = List.filter (fun p -> p <> "" && p.[0] <> '!') pats in
  let exc = List.filter (fun p -> p <> "" && p.[0] = '!') pats in
  let strip p = if p <> "" && p.[0] = '!' then String.sub p 1 (String.length p - 1) else p in
  let base = if inc = [] then true else List.exists (fun p -> dtp_log_scope_match p scope) inc in
  base && not (List.exists (fun p -> dtp_log_scope_match (strip p) scope) exc)

let dtp_log_scope_on (scope : string) =
  match dtp_log_scopes_value with
  | [] -> true
  | pats ->
    (match Hashtbl.find_opt dtp_log_scope_cache scope with
     | Some b -> b
     | None ->
       let b = dtp_log_scope_eval scope pats in
       Hashtbl.replace dtp_log_scope_cache scope b;
       b)

let dtp_log_on (lvl : int) (scope : string) : bool =
  lvl <= dtp_log_threshold () && dtp_log_scope_on scope

let dtp_log_pid_value = Unix.getpid ()
let dtp_log_pid () = dtp_log_pid_value

let dtp_log_format_value = (
  String.lowercase_ascii (try Sys.getenv "VUNA_LOG_FORMAT" with Not_found -> ""))
let dtp_log_json_mode () = dtp_log_format_value = "jsonl"

let dtp_log_out = ref None
let dtp_log_opened = ref false

let dtp_log_channel () =
  if not !dtp_log_opened then begin
    dtp_log_opened := true;
    dtp_log_out := (try Some (open_out (Sys.getenv "VUNA_LOG_FILE")) with _ -> None)
  end;
  !dtp_log_out

let () = at_exit (fun () -> match !dtp_log_out with Some oc -> close_out_noerr oc | None -> ())

let dtp_log_write (s : string) =
  match dtp_log_channel () with
  | Some oc -> output_string oc s; flush oc
  | None -> output_string stderr s; flush stderr

let dtp_log_json_str b (s : string) =
  Buffer.add_char b dtp_log_qc;
  String.iter
    (fun c ->
      if Char.code c = 34 then begin Buffer.add_char b dtp_log_bs; Buffer.add_char b dtp_log_qc end
      else if Char.code c = 92 then begin Buffer.add_char b dtp_log_bs; Buffer.add_char b dtp_log_bs end
      else if Char.code c = 10 then begin Buffer.add_char b dtp_log_bs; Buffer.add_char b (Char.chr 110) end
      else if Char.code c = 13 then begin Buffer.add_char b dtp_log_bs; Buffer.add_char b (Char.chr 114) end
      else if Char.code c = 9 then begin Buffer.add_char b dtp_log_bs; Buffer.add_char b (Char.chr 116) end
      else if Char.code c < 32 then begin
        Buffer.add_char b dtp_log_bs;
        Buffer.add_char b (Char.chr 117);
        Buffer.add_string b (Printf.sprintf "%04x" (Char.code c))
      end
      else Buffer.add_char b c)
    s;
  Buffer.add_char b dtp_log_qc

let dtp_log_json_line (ts : int) (lvl : int) (scope : string) (text : string) =
  let b = Buffer.create 128 in
  Buffer.add_char b dtp_log_lb;
  dtp_log_json_str b "ts"; Buffer.add_char b dtp_log_colon;
  Buffer.add_string b (string_of_int ts);
  Buffer.add_char b dtp_log_comma;
  dtp_log_json_str b "pid"; Buffer.add_char b dtp_log_colon;
  Buffer.add_string b (string_of_int (dtp_log_pid ()));
  Buffer.add_char b dtp_log_comma;
  dtp_log_json_str b "level"; Buffer.add_char b dtp_log_colon;
  dtp_log_json_str b (String.lowercase_ascii (dtp_log_name lvl));
  Buffer.add_char b dtp_log_comma;
  dtp_log_json_str b "scope"; Buffer.add_char b dtp_log_colon;
  dtp_log_json_str b scope;
  Buffer.add_char b dtp_log_comma;
  dtp_log_json_str b "text"; Buffer.add_char b dtp_log_colon;
  dtp_log_json_str b text;
  Buffer.add_char b dtp_log_rb;
  Buffer.add_char b dtp_log_nl;
  dtp_log_write (Buffer.contents b)

let dtp_log_text_line (ts : int) (lvl : int) (scope : string) (text : string) =
  let b = Buffer.create 96 in
  Buffer.add_string b (string_of_int ts);
  Buffer.add_char b ' ';
  Buffer.add_string b (dtp_log_name lvl);
  Buffer.add_char b ' ';
  Buffer.add_string b scope;
  Buffer.add_char b ' ';
  Buffer.add_string b text;
  Buffer.add_char b dtp_log_nl;
  dtp_log_write (Buffer.contents b)

let dtp_log_emit (lvl : int) (scope : string) (text : string) : int =
  if not (dtp_log_on lvl scope) then 0
  else begin
    let ts = dtp_timeUs () in
    if dtp_log_json_mode () then dtp_log_json_line ts lvl scope text
    else dtp_log_text_line ts lvl scope text;
    0
  end
