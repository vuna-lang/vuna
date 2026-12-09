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
let dtp_arraySet (a : 'a array) (i : int) (v : 'a) =
  let b = Array.copy a in
  Array.set b i v; b
let dtp_arrayInsertAt (a : 'a array) (i : int) (v : 'a) =
  let n = Array.length a in
  if i < 0 || i > n then invalid_arg "index out of bounds";
  let b = Array.make (n + 1) v in
  Array.blit a 0 b 0 i;
  b.(i) <- v;
  Array.blit a i b (i + 1) (n - i);
  b
let dtp_arrayRemoveAt (a : 'a array) (i : int) =
  let n = Array.length a in
  if i < 0 || i >= n then invalid_arg "index out of bounds";
  let b = Array.make (n - 1) a.(0) in
  Array.blit a 0 b 0 i;
  Array.blit a (i + 1) b i (n - i - 1);
  b
let dtp_dynNew cap =
  ref (Obj.repr (Array.make (if cap < 1 then 1 else cap) (Obj.repr 0), 0))
let dtp_dynLen (r : Obj.t ref) = snd (Obj.obj !r : Obj.t array * int)
let dtp_dynGet (r : Obj.t ref) i =
  let (a, n) = (Obj.obj !r : Obj.t array * int) in
  if i < 0 || i >= n then invalid_arg "index out of bounds" else Obj.obj a.(i)
let dtp_dynSet (r : Obj.t ref) i v =
  let (a, n) = (Obj.obj !r : Obj.t array * int) in
  if i < 0 || i >= n then invalid_arg "index out of bounds"
  else begin a.(i) <- Obj.repr v; 0 end
let dtp_dynPush (r : Obj.t ref) v =
  let (a, n) = (Obj.obj !r : Obj.t array * int) in
  if n < Array.length a then begin
    a.(n) <- Obj.repr v;
    r := Obj.repr (a, n + 1)
  end else begin
    let cap = Array.length a in
    let ncap = if cap * 2 < 8 then 8 else cap * 2 in
    let b = Array.make ncap (Obj.repr 0) in
    Array.blit a 0 b 0 n;
    b.(n) <- Obj.repr v;
    r := Obj.repr (b, n + 1)
  end;
  0
let dtp_dynClear (r : Obj.t ref) =
  let (a, _) = (Obj.obj !r : Obj.t array * int) in
  r := Obj.repr (a, 0); 0
let dtp_dynToArray (r : Obj.t ref) =
  let (a, n) = (Obj.obj !r : Obj.t array * int) in
  Array.init n (fun i -> Obj.obj a.(i))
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
(* ------------------------------------------------------------------ *)
(* Single-threaded cooperative fiber scheduler.                        *)
(*                                                                     *)
(* Fibers are one-shot OCaml 5 continuations captured by the root      *)
(* Effect.Deep handler installed for every fiber. The scheduler loop   *)
(* outside the fibers decides what runs next; suspension is requested  *)
(* through private runtime effects (SchedYield/SchedAwait/WaitScope).  *)
(* Tasks are `Eff Nil a` thunks: their user effects are handled       *)
(* inside the fiber, and only the scheduler primitives cross fibers.   *)
(* ------------------------------------------------------------------ *)

type _ Effect.t +=
  | SchedYield : int Effect.t
  | SchedAwait : int -> int Effect.t
  | SchedWaitScope : int -> int Effect.t
  | SchedWaitScopeTimeout : int * int -> int Effect.t

type dtp_sched_step =
  | SchedStepYield of Obj.t
  | SchedStepAwait of int * Obj.t
  | SchedStepScope of int * Obj.t
  | SchedStepScopeTimeout of int * int * Obj.t
  | SchedStepDone of Obj.t
  | SchedStepFailed of exn * Printexc.raw_backtrace

type dtp_sched_wait = SchedWaitNone | SchedWaitTask of int | SchedWaitScope of int | SchedWaitTimed

type dtp_sched_state =
  | SchedQueued of Obj.t
  | SchedRunning
  | SchedSuspended
  | SchedDone of Obj.t
  | SchedFailed of exn * Printexc.raw_backtrace
  | SchedCancelled

type dtp_sched_task = {
  sched_tid : int;
  mutable sched_state : dtp_sched_state;
  mutable sched_start : (unit -> Obj.t) option;
  mutable sched_cont : Obj.t option;
  sched_scope : int;
  mutable sched_wait : dtp_sched_wait;
  mutable sched_waiters : int list;
  mutable sched_cancel : bool;
  mutable sched_grace : int;
}

type dtp_sched_scope = {
  sched_sid : int;
  mutable sched_tasks : int list;
  mutable sched_failed : string option;
  mutable sched_waiters : int list;
  mutable sched_timeout : bool;
  mutable sched_completed : int;
}

let dtp_sched_tasks : (int, dtp_sched_task) Hashtbl.t = Hashtbl.create 64
let dtp_sched_scopes : (int, dtp_sched_scope) Hashtbl.t = Hashtbl.create 16
let dtp_sched_ready : int Queue.t = Queue.create ()
let dtp_sched_next_task = ref 0
let dtp_sched_next_scope = ref 0
let dtp_sched_timeouts : (int * int * int) list ref = ref []
let dtp_sched_main_tid = ref 0
let dtp_sched_current = ref (-1)
let dtp_sched_main_result : Obj.t option ref = ref None
let dtp_sched_main_exn : (exn * Printexc.raw_backtrace) option ref = ref None
let dtp_sched_grace_steps = 64

let dtp_sched_reset () =
  Hashtbl.reset dtp_sched_tasks;
  Hashtbl.reset dtp_sched_scopes;
  dtp_cleanup_reset ();
  Queue.clear dtp_sched_ready;
  dtp_sched_next_task := 0;
  dtp_sched_next_scope := 0;
  dtp_sched_timeouts := [];
  dtp_sched_main_tid := 0;
  dtp_sched_current := -1;
  dtp_sched_main_result := None;
  dtp_sched_main_exn := None

let dtp_sched_task id =
  match Hashtbl.find_opt dtp_sched_tasks id with
  | Some t -> t
  | None -> failwith "scheduler: invalid task handle"

let dtp_sched_scope id =
  match Hashtbl.find_opt dtp_sched_scopes id with
  | Some s -> s
  | None -> failwith "scheduler: invalid scope handle"

let dtp_sched_exn_msg e =
  match e with
  | Effect.Unhandled (Perform (_, _, key, name, _)) ->
    Printf.sprintf "unhandled effect %s (instance %s)" key name
  | Failure m -> m
  | _ -> Printexc.to_string e

let dtp_sched_task_status t =
  if t.sched_cancel then 1
  else match t.sched_state with
    | SchedDone _ -> 0
    | SchedFailed _ -> 2
    | SchedCancelled -> 1
    | _ -> 0

let dtp_sched_enqueue t v =
  t.sched_state <- SchedQueued v;
  Queue.push t.sched_tid dtp_sched_ready

let dtp_sched_wake_scope s =
  if s.sched_tasks = [] && s.sched_waiters <> [] then begin
    let status =
      if s.sched_timeout then 2
      else if s.sched_failed <> None then 1
      else 0
    in
    let ws = s.sched_waiters in
    s.sched_waiters <- [];
    dtp_sched_timeouts := List.filter (fun (w, _, _) -> not (List.mem w ws)) !dtp_sched_timeouts;
    List.iter (fun wid ->
      let w = dtp_sched_task wid in
      w.sched_wait <- SchedWaitNone;
      dtp_sched_enqueue w (Obj.repr status)) ws
  end

let dtp_sched_finish t st =
  t.sched_state <- st;
  t.sched_wait <- SchedWaitNone;
  let ws = t.sched_waiters in
  t.sched_waiters <- [];
  let status = dtp_sched_task_status t in
  List.iter (fun wid ->
    let w = dtp_sched_task wid in
    w.sched_wait <- SchedWaitNone;
    dtp_sched_enqueue w (Obj.repr status)) ws;
  if t.sched_tid = !dtp_sched_main_tid then begin
    match st with
    | SchedDone v -> dtp_sched_main_result := Some v
    | SchedFailed (e, bt) -> dtp_sched_main_exn := Some (e, bt)
    | _ -> ()
  end;
  match Hashtbl.find_opt dtp_sched_scopes t.sched_scope with
  | Some s ->
    s.sched_tasks <- List.filter (fun x -> x <> t.sched_tid) s.sched_tasks;
    s.sched_completed <- s.sched_completed + 1;
    dtp_sched_wake_scope s
  | None -> ()

let dtp_sched_remove_waiter t =
  match t.sched_wait with
  | SchedWaitTask id ->
    let tg = dtp_sched_task id in
    tg.sched_waiters <- List.filter (fun x -> x <> t.sched_tid) tg.sched_waiters
  | SchedWaitScope id ->
    let s = dtp_sched_scope id in
    s.sched_waiters <- List.filter (fun x -> x <> t.sched_tid) s.sched_waiters
  | SchedWaitTimed | SchedWaitNone -> ()

let dtp_sched_cancel_task t =
  let terminal = match t.sched_state with
    | SchedDone _ | SchedFailed _ | SchedCancelled -> true
    | _ -> false
  in
  if t.sched_cancel || terminal then ()
  else begin
    t.sched_cancel <- true;
    match t.sched_state with
    | SchedQueued _ -> if t.sched_start <> None then dtp_sched_finish t SchedCancelled
      else t.sched_state <- SchedQueued (Obj.repr 1)
    | SchedSuspended ->
      let code = match t.sched_wait with
        | SchedWaitTask _ -> 1
        | SchedWaitScope _ | SchedWaitTimed -> 3
        | SchedWaitNone -> 1
      in
      dtp_sched_remove_waiter t;
      dtp_sched_timeouts := List.filter (fun (w, _, _) -> w <> t.sched_tid) !dtp_sched_timeouts;
      dtp_sched_enqueue t (Obj.repr code)
    | _ -> ()
  end

let dtp_sched_cancel_scope_tasks sid =
  let s = dtp_sched_scope sid in
  List.iter (fun id -> dtp_sched_cancel_task (dtp_sched_task id)) s.sched_tasks

let dtp_sched_effc (type a) (eff : a Effect.t)
  : ((a, Obj.t) Effect.Deep.continuation -> Obj.t) option =
  match eff with
  | SchedYield -> Some (fun k -> Obj.repr (SchedStepYield (Obj.repr k)))
  | SchedAwait id -> Some (fun k -> Obj.repr (SchedStepAwait (id, Obj.repr k)))
  | SchedWaitScope id -> Some (fun k -> Obj.repr (SchedStepScope (id, Obj.repr k)))
  | SchedWaitScopeTimeout (n, id) ->
    Some (fun k -> Obj.repr (SchedStepScopeTimeout (n, id, Obj.repr k)))
  | _ -> None

let dtp_sched_run_fresh t =
  let start = match t.sched_start with
    | Some f -> f
    | None -> failwith "scheduler: no start thunk" in
  t.sched_start <- None;
  let r = Effect.Deep.match_with
      (fun () -> start ())
      ()
      { retc = (fun x -> Obj.repr (SchedStepDone x));
        exnc = (fun e -> Obj.repr (SchedStepFailed (e, Printexc.get_raw_backtrace ())));
        effc = dtp_sched_effc } in
  (Obj.obj r : dtp_sched_step)

let dtp_sched_run_resume t v =
  let k = match t.sched_cont with
    | Some rep -> (Obj.magic rep : (Obj.t, Obj.t) Effect.Deep.continuation)
    | None -> failwith "scheduler: no continuation" in
  let r = Effect.Deep.continue k v in
  (Obj.obj r : dtp_sched_step)

let dtp_sched_new_task scope start =
  let id = !dtp_sched_next_task in
  dtp_sched_next_task := id + 1;
  let t = {
    sched_tid = id;
    sched_state = SchedQueued (Obj.repr 0);
    sched_start = Some start;
    sched_cont = None;
    sched_scope = scope;
    sched_wait = SchedWaitNone;
    sched_waiters = [];
    sched_cancel = false;
    sched_grace = dtp_sched_grace_steps;
  } in
  Hashtbl.replace dtp_sched_tasks id t;
  (match Hashtbl.find_opt dtp_sched_scopes scope with
   | Some s -> s.sched_tasks <- id :: s.sched_tasks
   | None -> ());
  Queue.push id dtp_sched_ready;
  t

let dtp_sched_new_scope () =
  let id = !dtp_sched_next_scope in
  dtp_sched_next_scope := id + 1;
  Hashtbl.replace dtp_sched_scopes id {
    sched_sid = id;
    sched_tasks = [];
    sched_failed = None;
    sched_waiters = [];
    sched_timeout = false;
    sched_completed = 0;
  };
  id

let dtp_sched_step t =
  if t.sched_cancel then t.sched_grace <- t.sched_grace - 1;
  if t.sched_cancel && t.sched_grace <= 0 then begin
    (* 硬中止：续延被丢弃，bracket 的库层 finally 不会跑；尽力执行未弹出的
       cleanup（它们只能做无效应/自包含的清理：挂起点之外没有 handler 栈）。 *)
    dtp_cleanup_run_all_for t.sched_tid;
    dtp_cleanup_forget t.sched_tid;
    dtp_sched_finish t SchedCancelled;
    None
  end
  else Some (match t.sched_start with
    | Some _ -> dtp_sched_run_fresh t
    | None -> match t.sched_state with
      | SchedQueued v -> t.sched_state <- SchedRunning; dtp_sched_run_resume t v
      | _ -> failwith "scheduler: bad task state")

let dtp_sched_apply t (st : dtp_sched_step) =
  match st with
  | SchedStepYield krep ->
    t.sched_cont <- Some krep;
    t.sched_wait <- SchedWaitNone;
    dtp_sched_enqueue t (Obj.repr (if t.sched_cancel then 1 else 0))
  | SchedStepAwait (id, krep) ->
    t.sched_cont <- Some krep;
    t.sched_wait <- SchedWaitTask id;
    t.sched_state <- SchedSuspended;
    let tg = dtp_sched_task id in
    tg.sched_waiters <- t.sched_tid :: tg.sched_waiters
  | SchedStepScope (id, krep) ->
    t.sched_cont <- Some krep;
    t.sched_wait <- SchedWaitScope id;
    t.sched_state <- SchedSuspended;
    let s = dtp_sched_scope id in
    s.sched_waiters <- t.sched_tid :: s.sched_waiters
  | SchedStepScopeTimeout (n, id, krep) ->
    t.sched_cont <- Some krep;
    t.sched_wait <- SchedWaitTimed;
    t.sched_state <- SchedSuspended;
    let s = dtp_sched_scope id in
    s.sched_waiters <- t.sched_tid :: s.sched_waiters;
    (* n 是「开始等待之后」的调度步预算：武装这次等待的那一步不算。 *)
    dtp_sched_timeouts := (t.sched_tid, id, n + 1) :: !dtp_sched_timeouts
  | SchedStepDone v ->
    (* 正常结束：bracket 已自行弹出；残留（异常边角）也一并清掉。 *)
    dtp_cleanup_run_all_for t.sched_tid;
    dtp_cleanup_forget t.sched_tid;
    dtp_sched_finish t (if t.sched_cancel then SchedCancelled else SchedDone v)
  | SchedStepFailed (e, bt) ->
    (* 异常穿过纤程根 handler：被丢弃的续延里的 bracket cleanup 在这里兜底。 *)
    dtp_cleanup_run_all_for t.sched_tid;
    dtp_cleanup_forget t.sched_tid;
    if t.sched_tid = !dtp_sched_main_tid then dtp_sched_finish t (SchedFailed (e, bt))
    else begin
      let s = dtp_sched_scope t.sched_scope in
      if s.sched_failed = None then s.sched_failed <- Some (dtp_sched_exn_msg e);
      dtp_sched_finish t (SchedFailed (e, bt));
      dtp_sched_cancel_scope_tasks t.sched_scope
    end

let dtp_sched_tick () =
  let expired = ref [] in
  dtp_sched_timeouts := List.map (fun (w, sc, n) -> (w, sc, n - 1)) !dtp_sched_timeouts;
  dtp_sched_timeouts := List.filter (fun (w, sc, n) ->
    if n > 0 then true else (expired := (w, sc) :: !expired; false)) !dtp_sched_timeouts;
  List.iter (fun (_, sc) ->
    let s = dtp_sched_scope sc in
    if not s.sched_timeout then begin
      s.sched_timeout <- true;
      dtp_sched_cancel_scope_tasks sc
    end) !expired

let dtp_sched_runnable t =
  match t.sched_state with SchedQueued _ -> true | _ -> false

let dtp_sched_run_one t =
  if dtp_sched_runnable t then begin
    dtp_sched_current := t.sched_tid;
    dtp_cleanup_fiber_set t.sched_tid;
    (match dtp_sched_step t with
     | Some st -> dtp_sched_apply t st
     | None -> ());
    dtp_cleanup_fiber_set (-1);
    dtp_sched_current := -1
  end

let dtp_sched_deadlock () = failwith "scheduler: deadlock (no runnable task)"

let dtp_sched_loop () =
  let rec loop () =
    if !dtp_sched_main_result <> None || !dtp_sched_main_exn <> None then ()
    else if Queue.is_empty dtp_sched_ready then dtp_sched_deadlock ()
    else begin
      let tid = Queue.pop dtp_sched_ready in
      dtp_sched_run_one (dtp_sched_task tid);
      dtp_sched_tick ();
      loop ()
    end
  in loop ()

let dtp_sched_drain () =
  let rec loop () =
    if Queue.is_empty dtp_sched_ready then ()
    else begin
      let tid = Queue.pop dtp_sched_ready in
      dtp_sched_run_one (dtp_sched_task tid);
      loop ()
    end
  in loop ()

let dtp_sched_cancel_leftovers () =
  Hashtbl.iter (fun _ t -> match t.sched_state with
    | SchedDone _ | SchedFailed _ | SchedCancelled -> ()
    | _ -> dtp_sched_cancel_task t) dtp_sched_tasks

let dtp_sched_main (th : unit -> 'a) : 'a =
  dtp_sched_reset ();
  ignore (dtp_sched_new_scope ());
  let main = dtp_sched_new_task 0 (fun () -> Obj.repr (th ())) in
  dtp_sched_main_tid := main.sched_tid;
  (try dtp_sched_loop ()
   with e -> dtp_sched_cancel_leftovers (); dtp_sched_drain (); raise e);
  dtp_sched_cancel_leftovers ();
  dtp_sched_drain ();
  match !dtp_sched_main_exn with
  | Some (e, bt) -> Printexc.raise_with_backtrace e bt
  | None -> match !dtp_sched_main_result with
    | Some v -> (Obj.obj v : 'a)
    | None -> failwith "scheduler: main did not finish"

(* internal scheduler helpers (used by dtp_sched_main and the obs tid lookup) *)

let dtp_sched_fork (scope : int) (f : int -> 'a) : int =
  (dtp_sched_new_task scope (fun () -> Obj.repr (f 0))).sched_tid

let dtp_sched_current_task () =
  if !dtp_sched_current < 0 then failwith "scheduler: no current fiber"
  else dtp_sched_task !dtp_sched_current

let dtp_sched_yield () : int = Effect.perform SchedYield

let dtp_sched_is_cancelled () : int =
  match Hashtbl.find_opt dtp_sched_tasks !dtp_sched_current with
  | Some t -> if t.sched_cancel then 1 else 0
  | None -> 0

let dtp_sched_await (id : int) : int =
  let self = dtp_sched_current_task () in
  if self.sched_cancel then begin ignore (Effect.perform SchedYield); 1 end
  else begin
    let target = dtp_sched_task id in
    match target.sched_state with
    | SchedDone _ | SchedFailed _ | SchedCancelled -> dtp_sched_task_status target
    | _ -> Effect.perform (SchedAwait id)
  end

let dtp_sched_task_result (id : int) : 'a =
  match (dtp_sched_task id).sched_state with
  | SchedDone v -> Obj.obj v
  | _ -> failwith "scheduler: task has no result"

let dtp_sched_task_error (id : int) : string =
  match (dtp_sched_task id).sched_state with
  | SchedFailed (e, _) -> dtp_sched_exn_msg e
  | _ -> ""

let dtp_sched_cancel_task_prim (id : int) : int =
  dtp_sched_cancel_task (dtp_sched_task id);
  0

let dtp_sched_cancel_scope (id : int) : int =
  dtp_sched_cancel_scope_tasks id;
  0

let dtp_sched_scope_status (s : dtp_sched_scope) : int =
  if s.sched_timeout then 2
  else if s.sched_failed <> None then 1
  else 0

let dtp_sched_scope_wait (id : int) : int =
  let s = dtp_sched_scope id in
  let self = dtp_sched_current_task () in
  if self.sched_cancel then begin ignore (Effect.perform SchedYield); 3 end
  else if s.sched_tasks = [] then dtp_sched_scope_status s
  else Effect.perform (SchedWaitScope id)

let dtp_sched_scope_wait_timeout (steps : int) (id : int) : int =
  let s = dtp_sched_scope id in
  let self = dtp_sched_current_task () in
  if self.sched_cancel then begin ignore (Effect.perform SchedYield); 3 end
  else if s.sched_tasks = [] then dtp_sched_scope_status s
  else if steps <= 0 then begin
    s.sched_timeout <- true;
    dtp_sched_cancel_scope_tasks id;
    Effect.perform (SchedWaitScope id)
  end else
    Effect.perform (SchedWaitScopeTimeout (steps, id))

let dtp_sched_scope_error (id : int) : string =
  let s = dtp_sched_scope id in
  match s.sched_failed with
  | Some msg -> msg
  | None -> ""

let dtp_sched_scope_count (id : int) : int =
  (dtp_sched_scope id).sched_completed
