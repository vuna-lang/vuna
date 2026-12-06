.intel_syntax noprefix
.section .rodata
.Llit_0:
  .quad 4711
  .ascii "type dt_gc_stat = {\012  dt_gs_minor_words : float;\012  dt_gs_promoted_words : float;\012  dt_gs_major_words : float;\012  dt_gs_minor_collections : int;\012  dt_gs_major_collections : int;\012  dt_gs_heap_words : int;\012  dt_gs_heap_chunks : int;\012  dt_gs_live_words : int;\012  dt_gs_live_blocks : int;\012  dt_gs_free_words : int;\012  dt_gs_free_blocks : int;\012  dt_gs_largest_free : int;\012  dt_gs_fragments : int;\012  dt_gs_compactions : int;\012  dt_gs_top_heap_words : int;\012  dt_gs_stack_size : int;\012}\012external dt_gc_quick_stat : unit -> dt_gc_stat = \"caml_gc_quick_stat\"\012(* GC \345\217\202\346\225\260\350\265\260 `caml_gc_get` / `caml_gc_set`\357\274\210\344\270\216 stdlib `Gc.get/set` \345\220\214\344\270\200\347\273\204 C \345\216\237\350\257\255\357\274\211\357\274\214\012   \344\270\215\345\274\225\347\224\250 `Gc` \346\250\241\345\235\227\342\200\224\342\200\224`Gc` \344\274\232\346\212\212 Printexc / Printf / Buffer \346\225\264\344\270\262\346\213\226\350\277\233\346\257\217\344\270\252\344\272\247\347\211\251\343\200\202\012   \345\255\227\346\256\265\351\241\272\345\272\217\344\270\216 `Gc.control` \344\270\200\350\207\264\357\274\210\347\211\210\346\234\254\345\215\207\347\272\247\346\227\266\350\277\231\351\207\214\350\246\201\350\267\237\347\235\200 mli \350\265\260\357\274\211\343\200\202 *)\012type dt_gc_control = {\012  dt_gc_minor_heap_size : int;\012  dt_gc_major_heap_increment : int;\012  dt_gc_space_overhead : int;\012  dt_gc_verbose : int;\012  dt_gc_max_overhead : int;\012  dt_gc_stack_limit : int;\012  dt_gc_allocation_policy : int;\012  dt_gc_window_size : int;\012  dt_gc_custom_major_ratio : int;\012  dt_gc_custom_minor_ratio : int;\012  dt_gc_custom_minor_max_size : int;\012}\012external dt_gc_get : unit -> dt_gc_control = \"caml_gc_get\"\012external dt_gc_set : dt_gc_control -> unit = \"caml_gc_set\"\012(* 8 MB minor heap\357\274\2101048576 words\357\274\211+ space_overhead 200\343\200\202\012   minor heap \346\230\257\343\200\214\345\210\206\351\205\215\345\257\206\351\233\206\345\236\213\347\237\255\347\250\213\345\272\217 vs \346\267\261\346\240\210\347\250\213\345\272\217\343\200\215\344\271\213\351\227\264\347\232\204\345\215\225\344\270\200\346\227\213\351\222\256\357\274\232\012   - 2 MB\357\274\210OCaml \351\273\230\350\256\244\357\274\211\345\257\271\347\237\255\345\221\275\345\210\206\351\205\215\346\234\200\347\234\201\357\274\210micro_concat 14ms vs 18ms\357\274\211\357\274\214\344\275\206\346\257\217\346\254\241 minor GC\012     \350\246\201\346\211\253\346\240\210\357\274\214400k \345\261\202 handler \347\232\204\346\267\261\345\272\246\345\244\271\345\205\267\345\233\240\346\255\244\344\273\216 2.2x \346\266\250\345\210\260 3.4x \345\242\236\351\225\277\357\274\210checks.vuna-effect-machine-growth\357\274\211\357\274\233\012   - 16 MB \345\257\271\346\267\261\346\240\210\346\234\200\345\217\213\345\245\275\357\274\210\345\220\214\345\244\271\345\205\267 2.2x\357\274\211\357\274\214\344\275\206\345\210\206\351\205\215\345\257\206\351\233\206\347\250\213\345\272\217\346\205\242 40%\357\274\233\012   - 8 MB \350\220\275\345\234\250\344\270\244\350\200\205\344\271\213\351\227\264\357\274\232\346\267\261\345\272\246\345\244\271\345\205\267 2.6x\357\274\210\351\227\250\347\246\201 3.0x\357\274\211\357\274\214micro_concat \347\272\246 +3ms\343\200\202\012   \350\257\273\346\225\260\350\247\201 docs/reference/performance-hotspots.md \347\232\204 GC \346\256\265\343\200\202 *)\012let () =\012  let c = dt_gc_get () in\012  dt_gc_set { c with dt_gc_minor_heap_size = 1048576; dt_gc_space_overhead = 200 }\012let () =\012  if (try Sys.getenv \"VN_PERF_STATS\" with Not_found -> \"\") <> \"\" then\012    at_exit (fun () ->\012      let s = dt_gc_quick_stat () in\012      let w = float_of_int Sys.word_size /. 8. in\012      let allocated = (s.dt_gs_minor_words +. s.dt_gs_major_words -. s.dt_gs_promoted_words) *. w in\012      prerr_string\012        (\"VN_PERF minor_words=\" ^ string_of_int (int_of_float s.dt_gs_minor_words)\012         ^ \" major_words=\" ^ string_of_int (int_of_float s.dt_gs_major_words)\012         ^ \" minor_collections=\" ^ string_of_int s.dt_gs_minor_collections\012         ^ \" major_collections=\" ^ string_of_int s.dt_gs_major_collections\012         ^ \" top_heap_words=\" ^ string_of_int s.dt_gs_top_heap_words\012         ^ \" allocated_words=\" ^ string_of_int (int_of_float allocated) ^ \"\\n\"))\012let bi_add a b = a + b\012let bi_sub a b = a - b\012let bi_mul a b = a * b\012let bi_div a b = if b = 0 then failwith \"division by zero\" else a / b\012let bi_eq_int (a : int) (b : int) = a = b\012let bi_neq_int (a : int) (b : int) = a <> b\012let bi_eq_str (a : string) (b : string) = a = b\012let bi_neq_str (a : string) (b : string) = a <> b\012let bi_strFromInt (n : int) = string_of_int n\012let bi_lt_int (a : int) (b : int) = a < b\012let bi_le_int (a : int) (b : int) = a <= b\012let bi_gt_int (a : int) (b : int) = a > b\012let bi_ge_int (a : int) (b : int) = a >= b\012let bi_lt_str (a : string) (b : string) = a < b\012let bi_le_str (a : string) (b : string) = a <= b\012let bi_gt_str (a : string) (b : string) = a > b\012let bi_ge_str (a : string) (b : string) = a >= b\012let bi_lt_bool (a : bool) (b : bool) = compare a b < 0\012let bi_le_bool (a : bool) (b : bool) = compare a b <= 0\012let bi_gt_bool (a : bool) (b : bool) = compare a b > 0\012let bi_ge_bool (a : bool) (b : bool) = compare a b >= 0\012let bi_concat a b = a ^ b\012let bi_and a b = a && b\012let bi_or a b = a || b\012let bi_bitAnd (a : int) (b : int) = a land b\012let bi_bitOr (a : int) (b : int) = a lor b\012let bi_bitXor (a : int) (b : int) = a lxor b\012let bi_bitNot (a : int) = lnot a\012let bi_bitShl (a : int) (n : int) = if n < 0 || n >= 63 then 0 else a lsl n\012let bi_bitShr (a : int) (n : int) = if n < 0 || n >= 63 then 0 else a lsr n\012let bi_natSucc (n : int) = if n >= max_int then max_int else n + 1\012let bi_natAdd (a : int) (b : int) = if a > max_int - b then max_int else a + b\012let bi_natSub (a : int) (b : int) = if a <= b then 0 else a - b\012let bi_natMul (a : int) (b : int) =\012  if a <= 0 || b <= 0 then 0 else if a > max_int / b then max_int else a * b\012let bi_natDiv (a : int) (b : int) = if b = 0 then failwith \"division by zero\" else a / b\012let bi_natToInt (n : int) = n\012let bi_natFromInt (n : int) = if n <= 0 then 0 else n\012let dt_show_bool b = if b then \"True\" else \"False\"\012"
.Llit_1:
  .quad 3337
  .ascii "type _ Effect.t += Perform : int * int * string * string * Obj.t -> Obj.t Effect.t\012\012(* \346\264\276\345\217\221 id\357\274\232\344\270\216\347\274\226\350\257\221\345\231\250 dispatchIdOf \345\217\212 native / wasm runtime \345\220\214\344\270\200\345\205\254\345\274\217\012   \357\274\210FNV-1a 32 \344\275\215\357\274\214\346\234\200\345\220\216\345\217\226\344\275\216 30 \344\275\215\357\274\211\357\274\214\344\270\211\347\253\257\345\257\271\345\220\214\344\270\200\350\267\257\347\224\261\344\270\262\345\277\205\351\241\273\345\276\227\345\210\260\345\220\214\344\270\200\344\270\252\346\225\260\343\200\202 *)\012let dtp_effectId (s : string) : int =\012  let h = ref 2166136261 in\012  for i = 0 to String.length s - 1 do\012    h := ((!h lxor Char.code (String.unsafe_get s i)) * 16777619) land 0xFFFFFFFF\012  done;\012  !h land 0x3FFFFFFF\012\012(* bracket \347\232\204 abort cleanup \347\231\273\350\256\260\350\241\250\357\274\210\346\257\217\347\272\244\347\250\213\344\270\200\344\273\275\357\274\214LIFO\357\274\211\343\200\202\012   `prim_effectHandleId` \345\234\250\345\256\211\350\243\205 handler \346\227\266\350\256\260\344\270\213\345\275\223\345\211\215\346\267\261\345\272\246 mark\357\274\233handler \346\255\243\345\270\270\350\277\224\345\233\236 /\012   \346\212\233\345\274\202\345\270\270 / \344\270\242\345\274\203\347\273\255\345\273\266\357\274\210abort\357\274\211\346\227\266\357\274\214\346\212\212 mark \344\271\213\344\270\212\344\273\215\346\234\252\345\274\271\345\207\272\347\232\204 cleanup \351\200\220\344\270\252\346\211\247\350\241\214\342\200\224\342\200\224\350\277\231\344\272\233\012   \346\255\243\346\230\257\350\242\253\344\270\242\345\274\203\347\232\204\347\273\255\345\273\266\351\207\214\346\211\223\345\274\200\347\232\204 bracket\343\200\202\347\272\244\347\250\213\347\224\250\345\275\223\345\211\215\347\272\244\347\250\213 id \345\214\272\345\210\206\357\274\210\350\260\203\345\272\246\345\231\250\345\234\250\350\277\220\350\241\214\346\237\220\344\270\252\012   \344\273\273\345\212\241\346\227\266\350\256\276\347\275\256\345\256\203\357\274\211\357\274\233\351\235\236\350\260\203\345\272\246\345\231\250\344\270\212\344\270\213\346\226\207\357\274\210-1\357\274\211\346\234\211\344\270\200\344\273\275\347\213\254\347\253\213\346\240\210\343\200\202\347\212\266\346\200\201\346\224\276\345\234\250 `Domain.DLS` \351\207\214\357\274\232\012   \346\257\217\344\270\252 domain\357\274\210\347\272\277\347\250\213\357\274\211\346\234\211\350\207\252\345\267\261\347\232\204 cleanup \346\240\210\357\274\214domain \344\271\213\351\227\264\344\272\222\344\270\215\345\271\262\346\211\260\343\200\202\012   \346\263\250\346\204\217\357\274\232cleanup \345\234\250 handler \351\200\200\345\207\272\347\202\271\346\211\247\350\241\214\357\274\214\345\217\252\350\203\275\350\256\277\351\227\256**\345\244\226\345\261\202** handler\357\274\210\345\275\223\345\211\215 handler\012   \347\232\204\346\225\210\345\272\224\345\234\250\350\257\245\347\202\271\344\270\215\345\217\257\347\224\250\357\274\211\357\274\233\346\211\247\350\241\214\346\234\237\345\274\202\345\270\270\350\242\253\345\220\236\346\216\211\357\274\214\351\201\277\345\205\215\346\261\241\346\237\223 abort \347\273\223\346\236\234\343\200\202\012   \350\241\250\347\244\272\346\230\257\343\200\214\346\225\260\347\273\204 + \346\267\261\345\272\246\343\200\215\357\274\232push / pop / mark \351\203\275\346\230\257 O(1)\357\274\214pop \346\227\266\346\270\205\346\247\275\351\207\212\346\224\276\351\227\255\345\214\205\343\200\202 *)\012type dtp_cleanup_stack = {\012  mutable dtp_cs_items : (int -> int) array;\012  mutable dtp_cs_len : int;\012}\012type dtp_cleanup_state = {\012  mutable dtp_cs_fiber : int;\012  mutable dtp_cs_stacks : (int * dtp_cleanup_stack) list;\012}\012let dtp_cleanup_stateK =\012  Domain.DLS.new_key (fun () -> { dtp_cs_fiber = -1; dtp_cs_stacks = [] })\012let dtp_cleanup_state () = Domain.DLS.get dtp_cleanup_stateK\012let dtp_cleanup_fiber_get () = (dtp_cleanup_state ()).dtp_cs_fiber\012let dtp_cleanup_fiber_set (fid : int) = (dtp_cleanup_state ()).dtp_cs_fiber <- fid\012(* \346\257\217 domain \347\232\204\346\264\273\347\272\244\347\250\213\346\225\260\345\276\210\345\260\217\357\274\210\351\200\232\345\270\270 1\342\200\2232 \346\235\241\357\274\211\357\274\214\345\205\263\350\201\224\350\241\250\346\257\224 Hashtbl \346\233\264\350\275\273\357\274\233Hashtbl \344\274\232\012   \346\212\212 Random / Printexc / Printf / Buffer \346\225\264\344\270\262\346\213\226\350\277\233\344\272\247\347\211\251\357\274\214\347\272\257\347\250\213\345\272\217\347\232\204\345\220\257\345\212\250\346\210\220\346\234\254\346\230\216\346\230\276\345\217\230\351\253\230\343\200\202 *)\012let rec dtp_cs_lookup fid = function\012  | [] -> None\012  | (k, r) :: rest -> if k = fid then Some r else dtp_cs_lookup fid rest\012let dtp_cleanup_stack_of (fid : int) =\012  let s = dtp_cleanup_state () in\012  match dtp_cs_lookup fid s.dtp_cs_stacks with\012  | Some r -> r\012  | None ->\012    let r = { dtp_cs_items = Array.make 8 (fun _ -> 0); dtp_cs_len = 0 } in\012    s.dtp_cs_stacks <- (fid, r) :: s.dtp_cs_stacks;\012    r\012let dtp_cleanup_current () = dtp_cleanup_stack_of (dtp_cleanup_fiber_get ())\012let dtp_cleanup_mark () = (dtp_cleanup_current ()).dtp_cs_len\012let dtp_cleanup_drain_to (s : dtp_cleanup_stack) (mark : int) =\012  while s.dtp_cs_len > mark do\012    let i = s.dtp_cs_len - 1 in\012    let f = s.dtp_cs_items.(i) in\012    s.dtp_cs_items.(i) <- (fun _ -> 0);\012    s.dtp_cs_len <- i;\012    (try ignore (f 0) with _ -> ())\012  done\012let dtp_cleanup_run_to (mark : int) = dtp_cleanup_drain_to (dtp_cleanup_current ()) mark\012let dtp_cleanup_run_all_for (fid : int) =\012  dtp_cleanup_drain_to (dtp_cleanup_stack_of fid) 0\012let dtp_cleanup_forget (fid : int) =\012  let s = dtp_cleanup_state () in\012  s.dtp_cs_stacks <- List.filter (fun (k, _) -> k <> fid) s.dtp_cs_stacks\012let dtp_cleanup_reset () =\012  let s = dtp_cleanup_state () in\012  s.dtp_cs_stacks <- [];\012  s.dtp_cs_fiber <- -1\012"
.Llit_2:
  .quad 1904
  .ascii "(* \345\275\223\345\211\215 handler \347\232\204 self \346\240\210\357\274\210\346\257\217\344\270\252 Domain \344\270\200\344\273\275\357\274\211\357\274\232handler \345\256\211\350\243\205\346\227\266\345\216\213\345\205\245\012   (keyId,nameId,key,name,ret,h)\357\274\214`prim_effectSelf` \347\224\250\345\256\203\346\212\212\345\255\220\350\256\241\347\256\227\351\207\215\346\226\260\350\243\205\350\277\233\345\220\214\344\270\200\344\270\252 handler\343\200\202\012   \345\270\247\345\234\250\344\270\200\346\254\241\345\256\211\350\243\205\345\206\205\344\270\215\345\217\230\357\274\214\345\217\252\345\210\206\351\205\215\344\270\200\346\254\241\357\274\233\345\216\213\346\240\210\346\214\211 handler \345\256\211\350\243\205\350\256\241\357\274\214\344\270\215\351\232\217 perform \346\254\241\346\225\260\345\242\236\351\225\277\343\200\202 *)\012let dtp_selfK = Domain.DLS.new_key (fun () -> ref ([] : Obj.t list))\012let dtp_effect_run key name kid nid ret h th =\012  let mark = dtp_cleanup_mark () in\012  let st = Domain.DLS.get dtp_selfK in\012  let frame = Obj.repr (kid, nid, key, name, Obj.repr ret, Obj.repr h) in\012  let saved = !st in\012  st := frame :: saved;\012  let finish () =\012    st := saved;\012    dtp_cleanup_run_to mark\012  in\012  (* \345\244\226\345\261\202 Obj.magic \344\270\216 continuation \347\232\204 Obj.t \350\241\250\347\244\272\344\270\200\350\207\264\357\274\232effc \347\232\204 continue \350\277\224\345\233\236 Obj.t\357\274\214\012     \345\216\273\346\216\211\345\256\203\344\274\232\350\256\251 handler \347\232\204 answer \347\261\273\345\236\213\350\242\253\351\222\211\346\210\220 Obj.t\343\200\202\012     clause \347\232\204 resume \344\277\235\346\214\201\345\260\276\344\275\215\347\275\256\357\274\232OCaml 5 \347\232\204 deep handler \345\217\252\345\234\250\350\277\231\346\235\241\350\267\257\345\276\204\344\270\212\344\270\215\346\212\212\346\257\217\346\254\241\012     perform \347\232\204\345\270\247\347\225\231\345\234\250\346\240\210\344\270\212\357\274\233\351\235\236\345\260\276 resume \344\274\232\350\256\251\347\273\255\345\273\266\346\215\225\350\216\267/\346\201\242\345\244\215\351\232\217 perform \346\254\241\346\225\260\345\242\236\351\225\277\343\200\202\346\211\200\344\273\245\012     self \346\240\210\347\232\204\346\201\242\345\244\215\344\270\216 cleanup \351\203\275\346\224\276\345\210\260 handler \351\200\200\345\207\272\347\202\271\357\274\214\350\200\214\344\270\215\346\230\257\346\257\217\346\254\241 perform \344\271\213\345\220\216\343\200\202 *)\012  try\012    let r =\012      Obj.magic\012        (match Effect.Deep.match_with th ()\012          { retc = (fun x -> (Obj.magic ret) x);\012            exnc = (fun e -> raise e);\012            effc = (fun (type a) (eff : a Effect.t) -> match eff with\012              | Perform (k, n, _, _, payload) when k = kid && n = nid ->\012                Some (fun (cont : (a, Obj.t) Effect.Deep.continuation) ->\012                  (Obj.magic h) payload (fun v -> Effect.Deep.continue cont (Obj.repr v)))\012              | _ -> None) }\012        with\012        | r -> r\012        | exception e -> raise e)\012    in\012    finish (); r\012  with e -> finish (); raise e\012let dtp_effect_handle_id key name kid nid ret h th =\012  fun u -> dtp_effect_run key name kid nid ret h (fun () -> (Obj.magic th) u)\012"
.Llit_3:
  .quad 250
  .ascii "let dtp_effect_self th =\012  match !(Domain.DLS.get dtp_selfK) with\012  | top :: _ ->\012    let (kid, nid, key, name, ret, h) = Obj.obj top in\012    dtp_effect_run key name kid nid ret h (fun () -> (Obj.magic th) 0)\012  | [] -> failwith \"self outside handler\"\012"
.Llit_4:
  .quad 574
  .ascii "let dtp_cleanup_push (f : int -> int) : int =\012  let s = dtp_cleanup_current () in\012  if s.dtp_cs_len = Array.length s.dtp_cs_items then begin\012    let b = Array.make (2 * s.dtp_cs_len + 8) (fun _ -> 0) in\012    Array.blit s.dtp_cs_items 0 b 0 s.dtp_cs_len;\012    s.dtp_cs_items <- b\012  end;\012  s.dtp_cs_items.(s.dtp_cs_len) <- f;\012  s.dtp_cs_len <- s.dtp_cs_len + 1;\012  0\012let dtp_cleanup_pop (_ : int) : int =\012  let s = dtp_cleanup_current () in\012  if s.dtp_cs_len > 0 then begin\012    let i = s.dtp_cs_len - 1 in\012    s.dtp_cs_items.(i) <- (fun _ -> 0);\012    s.dtp_cs_len <- i\012  end;\012  0\012"
.Llit_5:
  .quad 4994
  .ascii "let dtp_output_mutex = Mutex.create ()\012let dtp_with_output_lock (f : unit -> int) : int =\012  Mutex.lock dtp_output_mutex;\012  (try\012     let r = f () in\012     Mutex.unlock dtp_output_mutex; r\012   with e -> Mutex.unlock dtp_output_mutex; raise e)\012let dtp_print s =\012  (* \345\206\231\345\244\261\350\264\245\357\274\210\345\205\270\345\236\213 EPIPE\357\274\232`vuna \342\200\246 | head`\357\274\211\344\270\215\345\206\215\346\230\257\345\256\277\344\270\273\345\264\251\346\272\203\357\274\233\350\276\223\345\207\272\345\210\260\346\255\244\344\270\272\346\255\242\343\200\202\012     \351\224\201\344\277\235\350\257\201\345\244\232 domain \345\271\266\345\217\221\346\211\223\345\215\260\346\227\266\346\257\217\346\254\241\350\260\203\347\224\250\346\225\264\344\275\223\350\276\223\345\207\272\343\200\201\344\270\215\344\272\244\351\224\231\343\200\202 *)\012  dtp_with_output_lock (fun () -> try print_string s; flush stdout; String.length s with _ -> 0)\012let dtp_eprint s =\012  dtp_with_output_lock (fun () -> try prerr_string s; flush stderr; String.length s with _ -> 0)\012(* \345\256\277\344\270\273\345\244\261\350\264\245\351\200\232\351\201\223\357\274\232try \345\217\230\344\275\223\344\270\215\346\212\233\345\256\277\344\270\273\345\274\202\345\270\270\357\274\214\350\200\214\346\230\257\346\212\212\345\244\261\350\264\245\347\240\201\345\206\231\350\277\233**\345\275\223\345\211\215 Domain** \347\232\204\347\212\266\346\200\201\346\247\275\357\274\214\012   \350\277\224\345\233\236\351\273\230\350\256\244\345\200\274\357\274\233base \347\232\204\345\256\277\344\270\273 handler \351\232\217\345\220\216\350\257\273 status \350\275\254\346\210\220 typed error\343\200\2020 = \346\210\220\345\212\237\343\200\202\012   \347\224\250 Domain.DLS \350\200\214\344\270\215\346\230\257\345\205\250\345\261\200 ref\357\274\232\345\274\202\346\255\245\344\273\273\345\212\241\344\274\232\345\234\250\345\210\253\347\232\204 Domain \344\270\212\350\267\221\343\200\202 *)\012let dtp_hostStatusK = Domain.DLS.new_key (fun () -> ref 0)\012let dtp_hostSetStatus c = (Domain.DLS.get dtp_hostStatusK) := c\012let dtp_hostStatus () = !(Domain.DLS.get dtp_hostStatusK)\012let dtp_hostFail code = dtp_hostSetStatus (if code = 0 then 9 else code)\012let dtp_hostReset () = dtp_hostSetStatus 0\012let dtp_hostMark code e =\012  ignore e;\012  dtp_hostSetStatus (if code = 0 then 9 else code)\012let dtp_readFile path =\012  try\012    let ch = open_in_bin path in\012    (try\012       let r = really_input_string ch (in_channel_length ch) in\012       close_in_noerr ch; r\012     with e -> close_in_noerr ch; raise e)\012  with Sys_error msg -> failwith (\"readFile: \" ^ msg)\012let dtp_readFileRange path offset length =\012  try\012    if offset < 0 || length <= 0 then \"\"\012    else\012      let ch = open_in_bin path in\012      (try\012         let r =\012           let size = in_channel_length ch in\012           if offset >= size then \"\"\012           else (seek_in ch offset; really_input_string ch (min length (size - offset))) in\012         close_in_noerr ch; r\012       with e -> close_in_noerr ch; raise e)\012  with Sys_error msg -> failwith (\"readFileRange: \" ^ msg)\012let dtp_writeFile path contents =\012  try\012    let ch = open_out_bin path in\012    (try output_string ch contents; close_out_noerr ch\012     with e -> close_out_noerr ch; raise e);\012    String.length contents\012  with Sys_error msg -> failwith (\"writeFile: \" ^ msg)\012let dtp_getArgs () =\012  let argv = Sys.argv in\012  let n = Array.length argv in\012  if n <= 1 then [] else Array.to_list (Array.sub argv 1 (n - 1))\012let dtp_readLine () =\012  (try dtp_hostReset (); input_line stdin\012   with End_of_file -> dtp_hostSetStatus 1; \"\")\012let dtp_readBytes n =\012  if n <= 0 then (dtp_hostSetStatus 1; \"\")\012  else\012    let b = Bytes.create n in\012    let k = (try dtp_hostReset (); input stdin b 0 n with _ -> 0) in\012    if k <= 0 then (dtp_hostSetStatus 1; \"\") else Bytes.sub_string b 0 k\012let dtp_readDir path =\012  try List.sort compare (Array.to_list (Sys.readdir path))\012  with Sys_error msg -> failwith (\"readDir: \" ^ msg)\012let dtp_isDirectory path =\012  try Sys.is_directory path with Sys_error msg -> failwith (\"isDirectory: \" ^ msg)\012let dtp_makeDir path =\012  try (if Sys.file_exists path then 0 else (Sys.mkdir path 0o755; 0))\012  with Sys_error msg -> failwith (\"makeDir: \" ^ msg)\012let dtp_removeFile path =\012  try (if Sys.file_exists path then (Sys.remove path; 0) else 0)\012  with Sys_error msg -> failwith (\"removeFile: \" ^ msg)\012let dtp_fileExists path = Sys.file_exists path\012let dtp_getenv k = try Sys.getenv k with Not_found -> \"\"\012let dtp_getcwd () = try Sys.getcwd () with _ -> \".\"\012(* \350\247\243\346\236\220\347\254\246\345\217\267\351\223\276\346\216\245\344\270\216 `..`\357\274\232\344\270\216\345\206\205\346\240\270 realpath(3) \345\220\214\345\217\243\345\276\204\357\274\233\350\267\257\345\276\204\344\270\215\345\255\230\345\234\250 / \346\227\240\346\235\203\351\231\220\346\227\266\345\216\237\346\240\267\350\277\224\345\233\236\012   \345\205\245\345\217\202\357\274\210\350\260\203\347\224\250\346\226\271\345\217\252\345\205\263\345\277\203\343\200\214\345\220\214\344\270\200\347\233\256\345\275\225\347\232\204\344\270\244\347\247\215\345\206\231\346\263\225\350\220\275\345\210\260\345\220\214\344\270\200\344\270\252\345\255\227\347\254\246\344\270\262\343\200\215\357\274\211\343\200\202 *)\012let dtp_realPath p = try Unix.realpath p with _ -> p\012(* POSIX shell \345\215\225\345\274\225\345\217\267\350\275\254\344\271\211\357\274\210\344\270\216 Filename.quote \345\220\214\345\275\242\357\274\232\347\273\223\346\235\237\345\215\225\345\274\225\345\217\267 \342\206\222 \345\217\215\346\226\234\346\235\240\350\275\254\344\271\211\345\274\225\345\217\267 \342\206\222 \351\207\215\345\274\200\012   \345\215\225\345\274\225\345\217\267\357\274\211\343\200\202\344\270\215\345\274\225\347\224\250 Filename \346\250\241\345\235\227\342\200\224\342\200\224\345\256\203\344\274\232\346\212\212 Printexc / Printf / Buffer \346\213\226\350\277\233\346\257\217\344\270\252\344\272\247\347\211\251\343\200\202 *)\012let dtp_shell_quote s =\012  let q = String.make 1 (Char.chr 39) in\012  let bslash = String.make 1 (Char.chr 92) in\012  let esc = q ^ bslash ^ q ^ q in\012  q ^ String.concat esc (String.split_on_char (Char.chr 39) s) ^ q\012let dtp_net_next = ref 1\012let dtp_net_parse (addr : string) =\012  let n = String.length addr in\012  if n > 5 && String.sub addr 0 5 = \"unix:\" then `Unix (String.sub addr 5 (n - 5))\012  else if n > 4 && String.sub addr 0 4 = \"tcp:\" then\012    let rest = String.sub addr 4 (n - 4) in\012    (match (try Some (String.rindex rest ':') with Not_found -> None) with\012     | None -> failwith (\"net: invalid address (want tcp:HOST:PORT or unix:PATH): \" ^ addr)\012     | Some i ->\012       let host = String.sub rest 0 i in\012       let portstr = String.sub rest (i + 1) (String.length rest - i - 1) in\012       let port = try int_of_string portstr with _ -> failwith (\"net: invalid port: \" ^ portstr) in\012       `Tcp (host, port))\012  else failwith (\"net: invalid address (want tcp:HOST:PORT or unix:PATH): \" ^ addr)\012"
.Llit_6:
  .quad 24
  .ascii "let dtp_exit n = exit n\012"
.Llit_7:
  .quad 12
  .ascii "bi_strLength"
.Llit_8:
  .quad 12
  .ascii "bi_strUnpack"
.Llit_9:
  .quad 10
  .ascii "bi_strPack"
.Llit_10:
  .quad 14
  .ascii "dt_show_string"
.Llit_11:
  .quad 11
  .ascii "dtp_strHash"
.Llit_12:
  .quad 9
  .ascii "dtp_strAt"
.Llit_13:
  .quad 13
  .ascii "dtp_substring"
.Llit_14:
  .quad 12
  .ascii "dtp_arraySet"
.Llit_15:
  .quad 17
  .ascii "dtp_arrayInsertAt"
.Llit_16:
  .quad 17
  .ascii "dtp_arrayRemoveAt"
.Llit_17:
  .quad 10
  .ascii "dtp_dynNew"
.Llit_18:
  .quad 10
  .ascii "dtp_dynGet"
.Llit_19:
  .quad 10
  .ascii "dtp_dynSet"
.Llit_20:
  .quad 11
  .ascii "dtp_dynPush"
.Llit_21:
  .quad 10
  .ascii "dtp_dynLen"
.Llit_22:
  .quad 12
  .ascii "dtp_dynClear"
.Llit_23:
  .quad 14
  .ascii "dtp_dynToArray"
.Llit_24:
  .quad 11
  .ascii "dtp_mbufNew"
.Llit_25:
  .quad 14
  .ascii "dtp_mbufAppend"
.Llit_26:
  .quad 18
  .ascii "dtp_mbufAppendChar"
.Llit_27:
  .quad 11
  .ascii "dtp_mbufLen"
.Llit_28:
  .quad 13
  .ascii "dtp_mbufClear"
.Llit_29:
  .quad 16
  .ascii "dtp_mbufToString"
.Llit_30:
  .quad 13
  .ascii "dtp_regionNew"
.Llit_31:
  .quad 16
  .ascii "dtp_regionFinish"
.Llit_32:
  .quad 17
  .ascii "dtp_regionRelease"
.Llit_33:
  .quad 1774
  .ascii "let dtp_arraySet (a : 'a array) (i : int) (v : 'a) =\012  let b = Array.copy a in\012  Array.set b i v; b\012let dtp_arrayInsertAt (a : 'a array) (i : int) (v : 'a) =\012  let n = Array.length a in\012  if i < 0 || i > n then invalid_arg \"index out of bounds\";\012  let b = Array.make (n + 1) v in\012  Array.blit a 0 b 0 i;\012  b.(i) <- v;\012  Array.blit a i b (i + 1) (n - i);\012  b\012let dtp_arrayRemoveAt (a : 'a array) (i : int) =\012  let n = Array.length a in\012  if i < 0 || i >= n then invalid_arg \"index out of bounds\";\012  let b = Array.make (n - 1) a.(0) in\012  Array.blit a 0 b 0 i;\012  Array.blit a (i + 1) b i (n - i - 1);\012  b\012let dtp_dynNew cap =\012  ref (Obj.repr (Array.make (if cap < 1 then 1 else cap) (Obj.repr 0), 0))\012let dtp_dynLen (r : Obj.t ref) = snd (Obj.obj !r : Obj.t array * int)\012let dtp_dynGet (r : Obj.t ref) i =\012  let (a, n) = (Obj.obj !r : Obj.t array * int) in\012  if i < 0 || i >= n then invalid_arg \"index out of bounds\" else Obj.obj a.(i)\012let dtp_dynSet (r : Obj.t ref) i v =\012  let (a, n) = (Obj.obj !r : Obj.t array * int) in\012  if i < 0 || i >= n then invalid_arg \"index out of bounds\"\012  else begin a.(i) <- Obj.repr v; 0 end\012let dtp_dynPush (r : Obj.t ref) v =\012  let (a, n) = (Obj.obj !r : Obj.t array * int) in\012  if n < Array.length a then begin\012    a.(n) <- Obj.repr v;\012    r := Obj.repr (a, n + 1)\012  end else begin\012    let cap = Array.length a in\012    let ncap = if cap * 2 < 8 then 8 else cap * 2 in\012    let b = Array.make ncap (Obj.repr 0) in\012    Array.blit a 0 b 0 n;\012    b.(n) <- Obj.repr v;\012    r := Obj.repr (b, n + 1)\012  end;\012  0\012let dtp_dynClear (r : Obj.t ref) =\012  let (a, _) = (Obj.obj !r : Obj.t array * int) in\012  r := Obj.repr (a, 0); 0\012let dtp_dynToArray (r : Obj.t ref) =\012  let (a, n) = (Obj.obj !r : Obj.t array * int) in\012  Array.init n (fun i -> Obj.obj a.(i))\012"
.Llit_34:
  .quad 1641
  .ascii "type dtp_mbuf = { mutable dtp_mbuf_data : bytes; mutable dtp_mbuf_len : int }\012let dtp_mbufNew cap =\012  ref (Obj.repr { dtp_mbuf_data = Bytes.create (if cap < 1 then 16 else cap); dtp_mbuf_len = 0 })\012let dtp_mbufOf (r : Obj.t ref) = (Obj.obj !r : dtp_mbuf)\012let dtp_mbufEnsure r need =\012  let m = dtp_mbufOf r in\012  if need <= Bytes.length m.dtp_mbuf_data then ()\012  else\012    let cap = ref (Bytes.length m.dtp_mbuf_data * 2) in\012    (while !cap < need do cap := !cap * 2 done;\012     let nb = Bytes.create !cap in\012     Bytes.blit m.dtp_mbuf_data 0 nb 0 m.dtp_mbuf_len;\012     m.dtp_mbuf_data <- nb)\012let dtp_mbufAppend (r : Obj.t ref) s =\012  let m = dtp_mbufOf r in\012  let k = String.length s in\012  dtp_mbufEnsure r (m.dtp_mbuf_len + k);\012  Bytes.blit_string s 0 m.dtp_mbuf_data m.dtp_mbuf_len k;\012  m.dtp_mbuf_len <- m.dtp_mbuf_len + k; 0\012let dtp_mbufAppendChar (r : Obj.t ref) c =\012  let m = dtp_mbufOf r in\012  dtp_mbufEnsure r (m.dtp_mbuf_len + 1);\012  Bytes.set m.dtp_mbuf_data m.dtp_mbuf_len (Char.chr c);\012  m.dtp_mbuf_len <- m.dtp_mbuf_len + 1; 0\012let dtp_mbufLen (r : Obj.t ref) = (dtp_mbufOf r).dtp_mbuf_len\012let dtp_mbufClear (r : Obj.t ref) = (dtp_mbufOf r).dtp_mbuf_len <- 0; 0\012let dtp_mbufToString (r : Obj.t ref) =\012  let m = dtp_mbufOf r in\012  Bytes.sub_string m.dtp_mbuf_data 0 m.dtp_mbuf_len\012let dtp_regionAppend (r : Obj.t ref) s = ignore (dtp_mbufAppend r s); r\012let dtp_regionAppendChar (r : Obj.t ref) c = ignore (dtp_mbufAppendChar r c); r\012let dtp_regionClear (r : Obj.t ref) = ignore (dtp_mbufClear r); r\012let dtp_regionNew cap = dtp_mbufNew cap\012let dtp_regionFinish (r : Obj.t ref) = dtp_mbufToString r\012let dtp_regionRelease (_ : Obj.t ref) = 0\012"
.Llit_35:
  .quad 1566
  .ascii "let bi_strLength (s : string) = String.length s\012let bi_strUnpack (s : string) = List.init (String.length s) (fun i -> Char.code s.[i])\012let bi_strPack (cs : int list) =\012  let a = Array.of_list cs in\012  String.init (Array.length a) (fun i -> Char.chr a.(i))\012let dt_show_string s =\012  let n = String.length s in\012  let b = Bytes.create (2 * n + 2) in\012  Bytes.set b 0 (Char.chr 34);\012  let o = ref 1 in\012  String.iter (fun c ->\012    let k = Char.code c in\012    if k = 34 then (Bytes.set b !o (Char.chr 92); Bytes.set b (!o + 1) (Char.chr 34); o := !o + 2)\012    else if k = 92 then (Bytes.set b !o (Char.chr 92); Bytes.set b (!o + 1) (Char.chr 92); o := !o + 2)\012    else if k = 10 then (Bytes.set b !o (Char.chr 92); Bytes.set b (!o + 1) (Char.chr 110); o := !o + 2)\012    else if k = 9 then (Bytes.set b !o (Char.chr 92); Bytes.set b (!o + 1) (Char.chr 116); o := !o + 2)\012    else if k = 13 then (Bytes.set b !o (Char.chr 92); Bytes.set b (!o + 1) (Char.chr 114); o := !o + 2)\012    else (Bytes.set b !o c; incr o)) s;\012  Bytes.set b !o (Char.chr 34);\012  Bytes.sub_string b 0 (!o + 1)\012let dtp_strHash (s : string) =\012  let n = String.length s in\012  let rec go i h = if i >= n then h else go (i + 1) ((h * 131) + Char.code (String.unsafe_get s i)) in\012  go 0 0\012let dtp_strAt (s : string) (i : int) = if i < 0 || i >= String.length s then -1 else Char.code s.[i]\012let dtp_substring start len s =\012  let n = String.length s in\012  let st = if start < 0 then 0 else if start > n then n else start in\012  let ln = if len < 0 then 0 else if st + len > n then n - st else len in\012  String.sub s st ln\012"
.Llit_36:
  .quad 15890
  .ascii "(* ------------------------------------------------------------------ *)\012(* Single-threaded cooperative fiber scheduler.                        *)\012(*                                                                     *)\012(* Fibers are one-shot OCaml 5 continuations captured by the root      *)\012(* Effect.Deep handler installed for every fiber. The scheduler loop   *)\012(* outside the fibers decides what runs next; suspension is requested  *)\012(* through private runtime effects (SchedYield/SchedAwait/WaitScope).  *)\012(* Tasks are `Eff Nil a` thunks: their user effects are handled       *)\012(* inside the fiber, and only the scheduler primitives cross fibers.   *)\012(* ------------------------------------------------------------------ *)\012\012type _ Effect.t +=\012  | SchedYield : int Effect.t\012  | SchedAwait : int -> int Effect.t\012  | SchedWaitScope : int -> int Effect.t\012  | SchedWaitScopeTimeout : int * int -> int Effect.t\012\012type dtp_sched_step =\012  | SchedStepYield of Obj.t\012  | SchedStepAwait of int * Obj.t\012  | SchedStepScope of int * Obj.t\012  | SchedStepScopeTimeout of int * int * Obj.t\012  | SchedStepDone of Obj.t\012  | SchedStepFailed of exn * Printexc.raw_backtrace\012\012type dtp_sched_wait = SchedWaitNone | SchedWaitTask of int | SchedWaitScope of int | SchedWaitTimed\012\012type dtp_sched_state =\012  | SchedQueued of Obj.t\012  | SchedRunning\012  | SchedSuspended\012  | SchedDone of Obj.t\012  | SchedFailed of exn * Printexc.raw_backtrace\012  | SchedCancelled\012\012type dtp_sched_task = {\012  sched_tid : int;\012  mutable sched_state : dtp_sched_state;\012  mutable sched_start : (unit -> Obj.t) option;\012  mutable sched_cont : Obj.t option;\012  sched_scope : int;\012  mutable sched_wait : dtp_sched_wait;\012  mutable sched_waiters : int list;\012  mutable sched_cancel : bool;\012  mutable sched_grace : int;\012}\012\012type dtp_sched_scope = {\012  sched_sid : int;\012  mutable sched_tasks : int list;\012  mutable sched_failed : string option;\012  mutable sched_waiters : int list;\012  mutable sched_timeout : bool;\012  mutable sched_completed : int;\012}\012\012let dtp_sched_tasks : (int, dtp_sched_task) Hashtbl.t = Hashtbl.create 64\012let dtp_sched_scopes : (int, dtp_sched_scope) Hashtbl.t = Hashtbl.create 16\012let dtp_sched_ready : int Queue.t = Queue.create ()\012let dtp_sched_next_task = ref 0\012let dtp_sched_next_scope = ref 0\012let dtp_sched_timeouts : (int * int * int) list ref = ref []\012let dtp_sched_main_tid = ref 0\012let dtp_sched_current = ref (-1)\012let dtp_sched_main_result : Obj.t option ref = ref None\012let dtp_sched_main_exn : (exn * Printexc.raw_backtrace) option ref = ref None\012let dtp_sched_grace_steps = 64\012\012let dtp_sched_reset () =\012  Hashtbl.reset dtp_sched_tasks;\012  Hashtbl.reset dtp_sched_scopes;\012  dtp_cleanup_reset ();\012  Queue.clear dtp_sched_ready;\012  dtp_sched_next_task := 0;\012  dtp_sched_next_scope := 0;\012  dtp_sched_timeouts := [];\012  dtp_sched_main_tid := 0;\012  dtp_sched_current := -1;\012  dtp_sched_main_result := None;\012  dtp_sched_main_exn := None\012\012let dtp_sched_task id =\012  match Hashtbl.find_opt dtp_sched_tasks id with\012  | Some t -> t\012  | None -> failwith \"scheduler: invalid task handle\"\012\012let dtp_sched_scope id =\012  match Hashtbl.find_opt dtp_sched_scopes id with\012  | Some s -> s\012  | None -> failwith \"scheduler: invalid scope handle\"\012\012let dtp_sched_exn_msg e =\012  match e with\012  | Effect.Unhandled (Perform (_, _, key, name, _)) ->\012    Printf.sprintf \"unhandled effect %s (instance %s)\" key name\012  | Failure m -> m\012  | _ -> Printexc.to_string e\012\012let dtp_sched_task_status t =\012  if t.sched_cancel then 1\012  else match t.sched_state with\012    | SchedDone _ -> 0\012    | SchedFailed _ -> 2\012    | SchedCancelled -> 1\012    | _ -> 0\012\012let dtp_sched_enqueue t v =\012  t.sched_state <- SchedQueued v;\012  Queue.push t.sched_tid dtp_sched_ready\012\012let dtp_sched_wake_scope s =\012  if s.sched_tasks = [] && s.sched_waiters <> [] then begin\012    let status =\012      if s.sched_timeout then 2\012      else if s.sched_failed <> None then 1\012      else 0\012    in\012    let ws = s.sched_waiters in\012    s.sched_waiters <- [];\012    dtp_sched_timeouts := List.filter (fun (w, _, _) -> not (List.mem w ws)) !dtp_sched_timeouts;\012    List.iter (fun wid ->\012      let w = dtp_sched_task wid in\012      w.sched_wait <- SchedWaitNone;\012      dtp_sched_enqueue w (Obj.repr status)) ws\012  end\012\012let dtp_sched_finish t st =\012  t.sched_state <- st;\012  t.sched_wait <- SchedWaitNone;\012  let ws = t.sched_waiters in\012  t.sched_waiters <- [];\012  let status = dtp_sched_task_status t in\012  List.iter (fun wid ->\012    let w = dtp_sched_task wid in\012    w.sched_wait <- SchedWaitNone;\012    dtp_sched_enqueue w (Obj.repr status)) ws;\012  if t.sched_tid = !dtp_sched_main_tid then begin\012    match st with\012    | SchedDone v -> dtp_sched_main_result := Some v\012    | SchedFailed (e, bt) -> dtp_sched_main_exn := Some (e, bt)\012    | _ -> ()\012  end;\012  match Hashtbl.find_opt dtp_sched_scopes t.sched_scope with\012  | Some s ->\012    s.sched_tasks <- List.filter (fun x -> x <> t.sched_tid) s.sched_tasks;\012    s.sched_completed <- s.sched_completed + 1;\012    dtp_sched_wake_scope s\012  | None -> ()\012\012let dtp_sched_remove_waiter t =\012  match t.sched_wait with\012  | SchedWaitTask id ->\012    let tg = dtp_sched_task id in\012    tg.sched_waiters <- List.filter (fun x -> x <> t.sched_tid) tg.sched_waiters\012  | SchedWaitScope id ->\012    let s = dtp_sched_scope id in\012    s.sched_waiters <- List.filter (fun x -> x <> t.sched_tid) s.sched_waiters\012  | SchedWaitTimed | SchedWaitNone -> ()\012\012let dtp_sched_cancel_task t =\012  let terminal = match t.sched_state with\012    | SchedDone _ | SchedFailed _ | SchedCancelled -> true\012    | _ -> false\012  in\012  if t.sched_cancel || terminal then ()\012  else begin\012    t.sched_cancel <- true;\012    match t.sched_state with\012    | SchedQueued _ -> if t.sched_start <> None then dtp_sched_finish t SchedCancelled\012      else t.sched_state <- SchedQueued (Obj.repr 1)\012    | SchedSuspended ->\012      let code = match t.sched_wait with\012        | SchedWaitTask _ -> 1\012        | SchedWaitScope _ | SchedWaitTimed -> 3\012        | SchedWaitNone -> 1\012      in\012      dtp_sched_remove_waiter t;\012      dtp_sched_timeouts := List.filter (fun (w, _, _) -> w <> t.sched_tid) !dtp_sched_timeouts;\012      dtp_sched_enqueue t (Obj.repr code)\012    | _ -> ()\012  end\012\012let dtp_sched_cancel_scope_tasks sid =\012  let s = dtp_sched_scope sid in\012  List.iter (fun id -> dtp_sched_cancel_task (dtp_sched_task id)) s.sched_tasks\012\012let dtp_sched_effc (type a) (eff : a Effect.t)\012  : ((a, Obj.t) Effect.Deep.continuation -> Obj.t) option =\012  match eff with\012  | SchedYield -> Some (fun k -> Obj.repr (SchedStepYield (Obj.repr k)))\012  | SchedAwait id -> Some (fun k -> Obj.repr (SchedStepAwait (id, Obj.repr k)))\012  | SchedWaitScope id -> Some (fun k -> Obj.repr (SchedStepScope (id, Obj.repr k)))\012  | SchedWaitScopeTimeout (n, id) ->\012    Some (fun k -> Obj.repr (SchedStepScopeTimeout (n, id, Obj.repr k)))\012  | _ -> None\012\012let dtp_sched_run_fresh t =\012  let start = match t.sched_start with\012    | Some f -> f\012    | None -> failwith \"scheduler: no start thunk\" in\012  t.sched_start <- None;\012  let r = Effect.Deep.match_with\012      (fun () -> start ())\012      ()\012      { retc = (fun x -> Obj.repr (SchedStepDone x));\012        exnc = (fun e -> Obj.repr (SchedStepFailed (e, Printexc.get_raw_backtrace ())));\012        effc = dtp_sched_effc } in\012  (Obj.obj r : dtp_sched_step)\012\012let dtp_sched_run_resume t v =\012  let k = match t.sched_cont with\012    | Some rep -> (Obj.magic rep : (Obj.t, Obj.t) Effect.Deep.continuation)\012    | None -> failwith \"scheduler: no continuation\" in\012  let r = Effect.Deep.continue k v in\012  (Obj.obj r : dtp_sched_step)\012\012let dtp_sched_new_task scope start =\012  let id = !dtp_sched_next_task in\012  dtp_sched_next_task := id + 1;\012  let t = {\012    sched_tid = id;\012    sched_state = SchedQueued (Obj.repr 0);\012    sched_start = Some start;\012    sched_cont = None;\012    sched_scope = scope;\012    sched_wait = SchedWaitNone;\012    sched_waiters = [];\012    sched_cancel = false;\012    sched_grace = dtp_sched_grace_steps;\012  } in\012  Hashtbl.replace dtp_sched_tasks id t;\012  (match Hashtbl.find_opt dtp_sched_scopes scope with\012   | Some s -> s.sched_tasks <- id :: s.sched_tasks\012   | None -> ());\012  Queue.push id dtp_sched_ready;\012  t\012\012let dtp_sched_new_scope () =\012  let id = !dtp_sched_next_scope in\012  dtp_sched_next_scope := id + 1;\012  Hashtbl.replace dtp_sched_scopes id {\012    sched_sid = id;\012    sched_tasks = [];\012    sched_failed = None;\012    sched_waiters = [];\012    sched_timeout = false;\012    sched_completed = 0;\012  };\012  id\012\012let dtp_sched_step t =\012  if t.sched_cancel then t.sched_grace <- t.sched_grace - 1;\012  if t.sched_cancel && t.sched_grace <= 0 then begin\012    (* \347\241\254\344\270\255\346\255\242\357\274\232\347\273\255\345\273\266\350\242\253\344\270\242\345\274\203\357\274\214bracket \347\232\204\345\272\223\345\261\202 finally \344\270\215\344\274\232\350\267\221\357\274\233\345\260\275\345\212\233\346\211\247\350\241\214\346\234\252\345\274\271\345\207\272\347\232\204\012       cleanup\357\274\210\345\256\203\344\273\254\345\217\252\350\203\275\345\201\232\346\227\240\346\225\210\345\272\224/\350\207\252\345\214\205\345\220\253\347\232\204\346\270\205\347\220\206\357\274\232\346\214\202\350\265\267\347\202\271\344\271\213\345\244\226\346\262\241\346\234\211 handler \346\240\210\357\274\211\343\200\202 *)\012    dtp_cleanup_run_all_for t.sched_tid;\012    dtp_cleanup_forget t.sched_tid;\012    dtp_sched_finish t SchedCancelled;\012    None\012  end\012  else Some (match t.sched_start with\012    | Some _ -> dtp_sched_run_fresh t\012    | None -> match t.sched_state with\012      | SchedQueued v -> t.sched_state <- SchedRunning; dtp_sched_run_resume t v\012      | _ -> failwith \"scheduler: bad task state\")\012\012let dtp_sched_apply t (st : dtp_sched_step) =\012  match st with\012  | SchedStepYield krep ->\012    t.sched_cont <- Some krep;\012    t.sched_wait <- SchedWaitNone;\012    dtp_sched_enqueue t (Obj.repr (if t.sched_cancel then 1 else 0))\012  | SchedStepAwait (id, krep) ->\012    t.sched_cont <- Some krep;\012    t.sched_wait <- SchedWaitTask id;\012    t.sched_state <- SchedSuspended;\012    let tg = dtp_sched_task id in\012    tg.sched_waiters <- t.sched_tid :: tg.sched_waiters\012  | SchedStepScope (id, krep) ->\012    t.sched_cont <- Some krep;\012    t.sched_wait <- SchedWaitScope id;\012    t.sched_state <- SchedSuspended;\012    let s = dtp_sched_scope id in\012    s.sched_waiters <- t.sched_tid :: s.sched_waiters\012  | SchedStepScopeTimeout (n, id, krep) ->\012    t.sched_cont <- Some krep;\012    t.sched_wait <- SchedWaitTimed;\012    t.sched_state <- SchedSuspended;\012    let s = dtp_sched_scope id in\012    s.sched_waiters <- t.sched_tid :: s.sched_waiters;\012    (* n \346\230\257\343\200\214\345\274\200\345\247\213\347\255\211\345\276\205\344\271\213\345\220\216\343\200\215\347\232\204\350\260\203\345\272\246\346\255\245\351\242\204\347\256\227\357\274\232\346\255\246\350\243\205\350\277\231\346\254\241\347\255\211\345\276\205\347\232\204\351\202\243\344\270\200\346\255\245\344\270\215\347\256\227\343\200\202 *)\012    dtp_sched_timeouts := (t.sched_tid, id, n + 1) :: !dtp_sched_timeouts\012  | SchedStepDone v ->\012    (* \346\255\243\345\270\270\347\273\223\346\235\237\357\274\232bracket \345\267\262\350\207\252\350\241\214\345\274\271\345\207\272\357\274\233\346\256\213\347\225\231\357\274\210\345\274\202\345\270\270\350\276\271\350\247\222\357\274\211\344\271\237\344\270\200\345\271\266\346\270\205\346\216\211\343\200\202 *)\012    dtp_cleanup_run_all_for t.sched_tid;\012    dtp_cleanup_forget t.sched_tid;\012    dtp_sched_finish t (if t.sched_cancel then SchedCancelled else SchedDone v)\012  | SchedStepFailed (e, bt) ->\012    (* \345\274\202\345\270\270\347\251\277\350\277\207\347\272\244\347\250\213\346\240\271 handler\357\274\232\350\242\253\344\270\242\345\274\203\347\232\204\347\273\255\345\273\266\351\207\214\347\232\204 bracket cleanup \345\234\250\350\277\231\351\207\214\345\205\234\345\272\225\343\200\202 *)\012    dtp_cleanup_run_all_for t.sched_tid;\012    dtp_cleanup_forget t.sched_tid;\012    if t.sched_tid = !dtp_sched_main_tid then dtp_sched_finish t (SchedFailed (e, bt))\012    else begin\012      let s = dtp_sched_scope t.sched_scope in\012      if s.sched_failed = None then s.sched_failed <- Some (dtp_sched_exn_msg e);\012      dtp_sched_finish t (SchedFailed (e, bt));\012      dtp_sched_cancel_scope_tasks t.sched_scope\012    end\012\012let dtp_sched_tick () =\012  let expired = ref [] in\012  dtp_sched_timeouts := List.map (fun (w, sc, n) -> (w, sc, n - 1)) !dtp_sched_timeouts;\012  dtp_sched_timeouts := List.filter (fun (w, sc, n) ->\012    if n > 0 then true else (expired := (w, sc) :: !expired; false)) !dtp_sched_timeouts;\012  List.iter (fun (_, sc) ->\012    let s = dtp_sched_scope sc in\012    if not s.sched_timeout then begin\012      s.sched_timeout <- true;\012      dtp_sched_cancel_scope_tasks sc\012    end) !expired\012\012let dtp_sched_runnable t =\012  match t.sched_state with SchedQueued _ -> true | _ -> false\012\012let dtp_sched_run_one t =\012  if dtp_sched_runnable t then begin\012    dtp_sched_current := t.sched_tid;\012    dtp_cleanup_fiber_set t.sched_tid;\012    (match dtp_sched_step t with\012     | Some st -> dtp_sched_apply t st\012     | None -> ());\012    dtp_cleanup_fiber_set (-1);\012    dtp_sched_current := -1\012  end\012\012let dtp_sched_deadlock () = failwith \"scheduler: deadlock (no runnable task)\"\012\012let dtp_sched_loop () =\012  let rec loop () =\012    if !dtp_sched_main_result <> None || !dtp_sched_main_exn <> None then ()\012    else if Queue.is_empty dtp_sched_ready then dtp_sched_deadlock ()\012    else begin\012      let tid = Queue.pop dtp_sched_ready in\012      dtp_sched_run_one (dtp_sched_task tid);\012      dtp_sched_tick ();\012      loop ()\012    end\012  in loop ()\012\012let dtp_sched_drain () =\012  let rec loop () =\012    if Queue.is_empty dtp_sched_ready then ()\012    else begin\012      let tid = Queue.pop dtp_sched_ready in\012      dtp_sched_run_one (dtp_sched_task tid);\012      loop ()\012    end\012  in loop ()\012\012let dtp_sched_cancel_leftovers () =\012  Hashtbl.iter (fun _ t -> match t.sched_state with\012    | SchedDone _ | SchedFailed _ | SchedCancelled -> ()\012    | _ -> dtp_sched_cancel_task t) dtp_sched_tasks\012\012let dtp_sched_main (th : unit -> 'a) : 'a =\012  dtp_sched_reset ();\012  ignore (dtp_sched_new_scope ());\012  let main = dtp_sched_new_task 0 (fun () -> Obj.repr (th ())) in\012  dtp_sched_main_tid := main.sched_tid;\012  (try dtp_sched_loop ()\012   with e -> dtp_sched_cancel_leftovers (); dtp_sched_drain (); raise e);\012  dtp_sched_cancel_leftovers ();\012  dtp_sched_drain ();\012  match !dtp_sched_main_exn with\012  | Some (e, bt) -> Printexc.raise_with_backtrace e bt\012  | None -> match !dtp_sched_main_result with\012    | Some v -> (Obj.obj v : 'a)\012    | None -> failwith \"scheduler: main did not finish\"\012\012(* internal scheduler helpers (used by dtp_sched_main and the obs tid lookup) *)\012\012let dtp_sched_fork (scope : int) (f : int -> 'a) : int =\012  (dtp_sched_new_task scope (fun () -> Obj.repr (f 0))).sched_tid\012\012let dtp_sched_current_task () =\012  if !dtp_sched_current < 0 then failwith \"scheduler: no current fiber\"\012  else dtp_sched_task !dtp_sched_current\012\012let dtp_sched_yield () : int = Effect.perform SchedYield\012\012let dtp_sched_is_cancelled () : int =\012  match Hashtbl.find_opt dtp_sched_tasks !dtp_sched_current with\012  | Some t -> if t.sched_cancel then 1 else 0\012  | None -> 0\012\012let dtp_sched_await (id : int) : int =\012  let self = dtp_sched_current_task () in\012  if self.sched_cancel then begin ignore (Effect.perform SchedYield); 1 end\012  else begin\012    let target = dtp_sched_task id in\012    match target.sched_state with\012    | SchedDone _ | SchedFailed _ | SchedCancelled -> dtp_sched_task_status target\012    | _ -> Effect.perform (SchedAwait id)\012  end\012\012let dtp_sched_task_result (id : int) : 'a =\012  match (dtp_sched_task id).sched_state with\012  | SchedDone v -> Obj.obj v\012  | _ -> failwith \"scheduler: task has no result\"\012\012let dtp_sched_task_error (id : int) : string =\012  match (dtp_sched_task id).sched_state with\012  | SchedFailed (e, _) -> dtp_sched_exn_msg e\012  | _ -> \"\"\012\012let dtp_sched_cancel_task_prim (id : int) : int =\012  dtp_sched_cancel_task (dtp_sched_task id);\012  0\012\012let dtp_sched_cancel_scope (id : int) : int =\012  dtp_sched_cancel_scope_tasks id;\012  0\012\012let dtp_sched_scope_status (s : dtp_sched_scope) : int =\012  if s.sched_timeout then 2\012  else if s.sched_failed <> None then 1\012  else 0\012\012let dtp_sched_scope_wait (id : int) : int =\012  let s = dtp_sched_scope id in\012  let self = dtp_sched_current_task () in\012  if self.sched_cancel then begin ignore (Effect.perform SchedYield); 3 end\012  else if s.sched_tasks = [] then dtp_sched_scope_status s\012  else Effect.perform (SchedWaitScope id)\012\012let dtp_sched_scope_wait_timeout (steps : int) (id : int) : int =\012  let s = dtp_sched_scope id in\012  let self = dtp_sched_current_task () in\012  if self.sched_cancel then begin ignore (Effect.perform SchedYield); 3 end\012  else if s.sched_tasks = [] then dtp_sched_scope_status s\012  else if steps <= 0 then begin\012    s.sched_timeout <- true;\012    dtp_sched_cancel_scope_tasks id;\012    Effect.perform (SchedWaitScope id)\012  end else\012    Effect.perform (SchedWaitScopeTimeout (steps, id))\012\012let dtp_sched_scope_error (id : int) : string =\012  let s = dtp_sched_scope id in\012  match s.sched_failed with\012  | Some msg -> msg\012  | None -> \"\"\012\012let dtp_sched_scope_count (id : int) : int =\012  (dtp_sched_scope id).sched_completed\012"
.Llit_37:
  .quad 2367
  .ascii "(* ------------------------------------------------------------------ *)\012(* Threads and synchronization primitives (OCaml 5 domains).           *)\012(* ------------------------------------------------------------------ *)\012\012type dtp_thread_handle = {\012  mutable dtp_th_done : bool;\012  mutable dtp_th_value : Obj.t;\012  dtp_th_domain : Obj.t Domain.t;\012}\012\012let dtp_thread_spawn (th : int -> 'a) : Obj.t =\012  let d = Domain.spawn (fun () -> Obj.repr (th 0)) in\012  Obj.repr { dtp_th_done = false; dtp_th_value = Obj.repr (); dtp_th_domain = d }\012\012let dtp_thread_join (t : Obj.t) : 'a =\012  let h : dtp_thread_handle = Obj.obj t in\012  if h.dtp_th_done then Obj.obj h.dtp_th_value\012  else if Domain.get_id h.dtp_th_domain = Domain.self () then failwith \"thread: join self\"\012  else begin\012    let v = Domain.join h.dtp_th_domain in\012    h.dtp_th_value <- v;\012    h.dtp_th_done <- true;\012    Obj.obj v\012  end\012\012let dtp_thread_yield () : int =\012  (try Unix.sleepf 0.0 with _ -> ());\012  0\012\012let dtp_thread_id () : int = (Domain.self () :> int)\012\012let dtp_thread_parallelism () : int = Domain.recommended_domain_count ()\012\012let dtp_mutex_new () : Obj.t = Obj.repr (Mutex.create ())\012let dtp_mutex_lock (m : Obj.t) : int = Mutex.lock (Obj.obj m); 0\012let dtp_mutex_try_lock (m : Obj.t) : bool = Mutex.try_lock (Obj.obj m)\012let dtp_mutex_unlock (m : Obj.t) : int = Mutex.unlock (Obj.obj m); 0\012\012let dtp_condvar_new () : Obj.t = Obj.repr (Condition.create ())\012let dtp_condvar_wait (c : Obj.t) (m : Obj.t) : int =\012  Condition.wait (Obj.obj c) (Obj.obj m);\012  0\012let dtp_condvar_signal (c : Obj.t) : int = Condition.signal (Obj.obj c); 0\012let dtp_condvar_broadcast (c : Obj.t) : int = Condition.broadcast (Obj.obj c); 0\012\012let dtp_atomic_new (v : int) : Obj.t = Obj.repr (Atomic.make v)\012let dtp_atomic_load (a : Obj.t) : int = Atomic.get (Obj.obj a)\012let dtp_atomic_store (a : Obj.t) (v : int) : int =\012  Atomic.set (Obj.obj a) v;\012  0\012let dtp_atomic_fetch_add (a : Obj.t) (v : int) : int =\012  Atomic.fetch_and_add (Obj.obj a) v\012let dtp_atomic_exchange (a : Obj.t) (v : int) : int = Atomic.exchange (Obj.obj a) v\012let dtp_atomic_compare_exchange (a : Obj.t) (expected : int) (desired : int) : int =\012  let cell : int Atomic.t = Obj.obj a in\012  let rec loop () =\012    let prev = Atomic.get cell in\012    if prev <> expected then prev\012    else if Atomic.compare_and_set cell expected desired then prev\012    else loop ()\012  in\012  loop ()\012"
.Llit_38:
  .quad 20262
  .ascii "(* net \345\217\245\346\237\204\347\232\204\345\261\236\344\270\273\350\267\257\345\276\204\350\241\250\357\274\210\345\217\252\346\234\211\345\256\277\344\270\273\347\275\221\347\273\234\345\216\237\350\257\255\347\224\250\345\210\260\357\274\211\343\200\202 *)\012let dtp_net_owned : (int, string * int) Hashtbl.t = Hashtbl.create 4\012let dtp_hostCode (e : exn) : int =\012  match e with\012  | Unix.Unix_error (Unix.ENOENT, _, _) -> 1\012  | Unix.Unix_error ((Unix.EACCES | Unix.EPERM), _, _) -> 2\012  | Unix.Unix_error (Unix.ENOSPC, _, _) -> 3\012  | Unix.Unix_error (Unix.ENOTDIR, _, _) -> 4\012  | Unix.Unix_error (Unix.EISDIR, _, _) -> 5\012  | Unix.Unix_error (Unix.EEXIST, _, _) -> 6\012  | _ -> 9\012(* `Sys_error` \344\270\215\345\270\246 errno\357\274\233\345\205\210 `Unix.stat` \344\270\200\346\254\241\346\213\277\345\210\260\345\205\267\344\275\223\345\216\237\345\233\240\357\274\214\345\206\215\351\200\200\345\233\236\351\200\232\347\224\250\347\240\201\343\200\202 *)\012let dtp_hostCodeAt path (e : exn) : int =\012  try ignore (Unix.stat path); dtp_hostCode e\012  with e2 -> dtp_hostCode e2\012(* \344\270\264\346\227\266\346\226\207\344\273\266\345\220\215\345\270\246 pid + domain id\357\274\232\345\220\214\350\277\233\347\250\213\345\244\232\344\270\252 domain \345\271\266\345\217\221\345\206\231\345\220\214\344\270\200\350\267\257\345\276\204\346\227\266\344\272\222\344\270\215\350\246\206\347\233\226\343\200\202 *)\012let dtp_tmpSuffix () : string =\012  \".\" ^ string_of_int (Unix.getpid ()) ^ \".\" ^ string_of_int (Domain.self () :> int) ^ \".tmp\"\012let dtp_writeFileAtomic path contents =\012  let tmp = path ^ dtp_tmpSuffix () in\012  let write () =\012    let ch = open_out_bin tmp in\012    Fun.protect ~finally:(fun () -> close_out_noerr ch) (fun () -> output_string ch contents) in\012  (try write (); Sys.rename tmp path; String.length contents\012   with e -> (try Sys.remove tmp with _ -> ()); raise e)\012let dtp_fileMtime path =\012  (try dtp_hostReset (); int_of_float (Unix.stat path).Unix.st_mtime\012   with e -> dtp_hostMark (dtp_hostCode e) e; 0)\012let dtp_fileSize path =\012  (try dtp_hostReset (); (Unix.stat path).Unix.st_size\012   with e -> dtp_hostMark (dtp_hostCode e) e; 0)\012let dtp_tryReadFile path =\012  (try\012     dtp_hostReset ();\012     let fd = Unix.openfile path [Unix.O_RDONLY] 0 in\012     Fun.protect ~finally:(fun () -> (try Unix.close fd with _ -> ()))\012       (fun () ->\012          let buf = Buffer.create 65536 in\012          let tmp = Bytes.create 65536 in\012          let rec go () =\012            let n = Unix.read fd tmp 0 (Bytes.length tmp) in\012            if n > 0 then (Buffer.add_subbytes buf tmp 0 n; go ()) in\012          go (); Buffer.contents buf)\012   with e -> dtp_hostMark (dtp_hostCode e) e; \"\")\012let dtp_tryReadFileRange path offset length =\012  (try\012     dtp_hostReset ();\012     if offset < 0 || length <= 0 then \"\"\012     else\012       let fd = Unix.openfile path [Unix.O_RDONLY] 0 in\012       Fun.protect ~finally:(fun () -> (try Unix.close fd with _ -> ()))\012         (fun () ->\012            let size = (Unix.stat path).Unix.st_size in\012            if offset >= size then \"\"\012            else\012              let want = min length (size - offset) in\012              ignore (Unix.lseek fd offset Unix.SEEK_SET);\012              let b = Bytes.create want in\012              let rec go pos =\012                if pos < want then\012                  let k = Unix.read fd b pos (want - pos) in\012                  if k > 0 then go (pos + k) in\012              go 0; Bytes.sub_string b 0 want)\012   with e -> dtp_hostMark (dtp_hostCode e) e; \"\")\012let dtp_tryWriteFile path contents =\012  (try\012     dtp_hostReset ();\012     let fd = Unix.openfile path [Unix.O_WRONLY; Unix.O_CREAT; Unix.O_TRUNC] 0o666 in\012     Fun.protect ~finally:(fun () -> (try Unix.close fd with _ -> ()))\012       (fun () ->\012          let b = Bytes.of_string contents in\012          let n = Bytes.length b in\012          let rec go off =\012            if off < n then\012              let k = Unix.write fd b off (n - off) in\012              if k > 0 then go (off + k) in\012          go 0);\012     String.length contents\012   with e -> dtp_hostMark (dtp_hostCode e) e; 0)\012let dtp_tryWriteFileAtomic path contents =\012  let tmp = path ^ dtp_tmpSuffix () in\012  (try\012     dtp_hostReset ();\012     (let fd = Unix.openfile tmp [Unix.O_WRONLY; Unix.O_CREAT; Unix.O_TRUNC] 0o666 in\012      Fun.protect ~finally:(fun () -> (try Unix.close fd with _ -> ()))\012        (fun () ->\012           let b = Bytes.of_string contents in\012           let n = Bytes.length b in\012           let rec go off =\012             if off < n then\012               let k = Unix.write fd b off (n - off) in\012               if k > 0 then go (off + k) in\012           go 0));\012     Unix.rename tmp path;\012     String.length contents\012   with e -> (try Unix.unlink tmp with _ -> ()); dtp_hostFail (dtp_hostCode e); 0)\012let dtp_tryReadDir path =\012  (try dtp_hostReset (); List.sort compare (Array.to_list (Sys.readdir path))\012   with e -> dtp_hostFail (dtp_hostCodeAt path e); [])\012let dtp_tryIsDirectory path =\012  (try dtp_hostReset (); (Unix.stat path).Unix.st_kind = Unix.S_DIR\012   with e -> dtp_hostMark (dtp_hostCode e) e; false)\012let dtp_tryMakeDir path =\012  (try\012     dtp_hostReset ();\012     (try Unix.mkdir path 0o755 with Unix.Unix_error (Unix.EEXIST, _, _) -> ());\012     0\012   with e -> dtp_hostMark (dtp_hostCode e) e; 1)\012let dtp_tryRemoveFile path =\012  (try\012     dtp_hostReset ();\012     (try Unix.unlink path with Unix.Unix_error (Unix.ENOENT, _, _) -> ());\012     0\012   with e -> dtp_hostMark (dtp_hostCode e) e; 1)\012let dtp_tryRemoveTree path =\012  let rec go p =\012    try\012      let st = Unix.lstat p in\012      (match st.Unix.st_kind with\012       | Unix.S_DIR ->\012           Array.iter (fun e -> go (Filename.concat p e)) (Sys.readdir p);\012           Unix.rmdir p\012       | _ -> Unix.unlink p)\012    with Unix.Unix_error (Unix.ENOENT, _, _) -> () in\012  (try dtp_hostReset (); go path; 0\012   with e -> dtp_hostMark (dtp_hostCode e) e; 1)\012let dtp_tryRename src dst =\012  (try dtp_hostReset (); Unix.rename src dst; 0\012   with e -> dtp_hostMark (dtp_hostCode e) e; 1)\012let dtp_trySymlink target link =\012  (try dtp_hostReset (); Unix.symlink target link; 0\012   with e -> dtp_hostMark (dtp_hostCode e) e; 1)\012let dtp_tryMakeDirExclusive path =\012  (try dtp_hostReset (); Unix.mkdir path 0o755; 0\012   with e -> dtp_hostMark (dtp_hostCode e) e; 1)\012let dtp_isTty () = Unix.isatty Unix.stdout\012(* \345\234\250\350\267\221\347\232\204\345\255\220\350\277\233\347\250\213 pid \346\247\275\357\274\21064 \344\270\252\357\274\211\357\274\232`dtp_runIn` / `dtp_tryRunIn` / `dtp_spawn` \347\231\273\350\256\260\357\274\214\012   \345\233\236\346\224\266\346\227\266\346\221\230\346\216\211\357\274\233\347\210\266\350\277\233\347\250\213\346\224\266\345\210\260\347\273\210\346\255\242\347\261\273\344\277\241\345\217\267\346\227\266\351\200\220\344\270\252\346\224\266\346\216\211\357\274\214\350\267\257\347\224\261\345\261\202\350\242\253 kill \344\271\237\344\270\215\344\274\232\346\212\212\346\217\222\344\273\266\345\255\220\350\277\233\347\250\213\347\225\231\346\210\220\345\255\244\345\204\277\343\200\202\012\012   \350\257\273\350\200\205\346\230\257\344\277\241\345\217\267\345\244\204\347\220\206\345\231\250\357\274\232\345\256\203\345\217\257\350\203\275\346\255\243\345\245\275\346\211\223\346\226\255\345\206\231\350\200\205\357\274\214\346\211\200\344\273\245\346\247\275\347\224\250 `Atomic` \345\217\221\345\270\203\343\200\201\344\270\215\346\213\277\351\224\201\343\200\202\345\217\252\346\234\211\345\271\266\345\217\221\345\255\220\350\277\233\347\250\213\012   \350\266\205\350\277\207 64 \344\270\252\346\227\266\357\274\214\345\220\216\346\235\245\347\232\204\345\255\220\350\277\233\347\250\213\346\211\215\344\274\232\344\270\215\350\242\253\350\267\237\350\270\252\343\200\202 *)\012let dtp_child_slots = 64\012let dtp_child_pids : int Atomic.t array =\012  Array.init dtp_child_slots (fun _ -> Atomic.make 0)\012let dtp_child_add (pid : int) =\012  let rec go i =\012    if i < dtp_child_slots then\012      if Atomic.compare_and_set dtp_child_pids.(i) 0 pid then () else go (i + 1) in\012  go 0\012let dtp_child_drop (pid : int) =\012  let rec go i =\012    if i < dtp_child_slots then\012      if Atomic.compare_and_set dtp_child_pids.(i) pid 0 then () else go (i + 1) in\012  go 0\012let dtp_child_kill (sig_ : int) =\012  for i = 0 to dtp_child_slots - 1 do\012    let pid = Atomic.get dtp_child_pids.(i) in\012    if pid <> 0 then (try Unix.kill pid sig_ with _ -> ())\012  done\012(* \346\224\266\346\216\211\345\267\262\351\200\200\345\207\272\347\232\204\345\255\220\350\277\233\347\250\213\357\274\210`WNOHANG`\357\274\211\357\274\232\344\277\241\345\217\267\345\244\204\347\220\206\345\231\250\347\255\211\345\256\275\351\231\220\346\227\266\347\224\250\357\274\214\351\201\277\345\205\215\346\212\212\345\203\265\345\260\270\345\275\223\346\210\220\350\277\230\346\264\273\347\235\200\343\200\202 *)\012let dtp_child_reap () =\012  for i = 0 to dtp_child_slots - 1 do\012    let pid = Atomic.get dtp_child_pids.(i) in\012    if pid <> 0 then\012      match Unix.waitpid [Unix.WNOHANG] pid with\012      | (0, _) -> ()\012      | _ -> dtp_child_drop pid\012      | exception _ -> dtp_child_drop pid\012  done\012(* \346\230\257\345\220\246\350\277\230\346\234\211\350\242\253\350\267\237\350\270\252\347\232\204\345\255\220\350\277\233\347\250\213\357\274\210\345\220\253\346\234\252\350\242\253\345\233\236\346\224\266\347\232\204\345\203\265\345\260\270\357\274\211\343\200\202 *)\012let dtp_child_any () =\012  let any = ref false in\012  for i = 0 to dtp_child_slots - 1 do\012    if Atomic.get dtp_child_pids.(i) <> 0 then any := true\012  done;\012  !any\012(* \347\273\210\346\255\242\346\265\201\347\250\213\345\267\262\347\273\217\345\274\200\345\247\213\357\274\232\345\271\266\350\241\214 domain \351\207\214\345\210\232 spawn \347\232\204\345\255\220\350\277\233\347\250\213\350\246\201\347\253\213\345\210\273\346\224\266\346\216\211\357\274\214\345\220\246\345\210\231\345\256\203\344\274\232\344\273\216\346\224\266\345\260\276\347\232\204\012   \345\255\220\350\277\233\347\250\213\350\241\250\346\211\253\350\277\207\344\271\213\345\220\216\346\211\215\347\231\273\350\256\260\357\274\214\347\210\266\350\277\233\347\250\213\346\214\211\344\277\241\345\217\267\351\200\200\345\207\272\345\220\216\347\225\231\346\210\220\345\255\244\345\204\277\343\200\202 *)\012let dtp_terminating = ref false\012(* \347\273\210\346\255\242\347\261\273\344\277\241\345\217\267\347\232\204\347\273\237\344\270\200\345\207\272\345\217\243\357\274\232\345\205\210\346\212\212 `first` \345\217\221\347\273\231\345\255\220\350\277\233\347\250\213\357\274\214\345\256\275\351\231\220\345\206\205\344\273\215\345\234\250\345\260\261 KILL\357\274\214\346\234\200\345\220\216\346\201\242\345\244\215\351\273\230\350\256\244\345\244\204\347\220\206\345\231\250\012   \351\207\215\345\217\221 `sig_`\342\200\224\342\200\224\351\200\200\345\207\272\347\212\266\346\200\201\344\277\235\346\214\201\343\200\214\350\242\253\344\277\241\345\217\267\347\273\210\346\255\242\343\200\215\357\274\214\350\200\214\344\270\215\346\230\257\344\270\200\344\270\252\346\231\256\351\200\232\351\200\200\345\207\272\347\240\201\343\200\202 *)\012let dtp_terminate_children_and_die (first : int) (sig_ : int) =\012  dtp_terminating := true;\012  dtp_child_kill first;\012  let rec grace n =\012    if n > 0 && dtp_child_any () then begin\012      Unix.sleepf 0.02;\012      dtp_child_reap ();\012      grace (n - 1)\012    end in\012  grace 25;\012  if dtp_child_any () then dtp_child_kill Sys.sigkill;\012  Sys.set_signal sig_ Sys.Signal_default;\012  (try Unix.kill (Unix.getpid ()) sig_ with _ -> exit (128 + sig_))\012(* \351\246\226\346\254\241\350\265\267\345\255\220\350\277\233\347\250\213\346\227\266\350\243\205\344\270\212\347\273\210\346\255\242\350\275\254\345\217\221\357\274\232\346\262\241\346\234\211\345\255\220\350\277\233\347\250\213\347\232\204\347\250\213\345\272\217\350\241\214\344\270\272\344\270\215\345\217\230\343\200\202TERM / HUP / QUIT / INT \351\203\275\346\230\257\012   \343\200\214\345\205\210\350\275\254\347\273\231\345\255\220\350\277\233\347\250\213\343\200\201\345\206\215\346\214\211\345\216\237\344\277\241\345\217\267\351\200\200\345\207\272\343\200\215\357\274\233INT \345\205\210\345\217\221 INT\357\274\214\345\205\266\344\275\231\345\205\210\345\217\221 TERM\343\200\202Ctrl-C \350\246\201\345\201\234\346\216\211\346\225\264\346\243\265\345\221\275\344\273\244\346\240\221\357\274\232\012   \345\217\252\350\275\254\345\217\221\344\270\215\351\200\200\344\274\232\350\256\251\346\217\222\344\273\266\347\232\204\345\276\252\347\216\257\346\212\212\345\275\223\345\211\215\345\255\220\350\277\233\347\250\213\347\232\204\345\244\261\350\264\245\345\275\223\346\210\220\344\270\200\351\241\271\347\273\223\346\236\234\357\274\214\346\216\245\347\235\200\350\267\221\344\270\213\344\270\200\351\241\271\343\200\202 *)\012let dtp_children_armed = ref false\012let dtp_kill_children_and_die sig_ =\012  dtp_terminate_children_and_die Sys.sigterm sig_\012let dtp_handle_term sig_ _ =\012  (try dtp_kill_children_and_die sig_ with _ -> exit (128 + sig_))\012let dtp_handle_int _ =\012  (try dtp_terminate_children_and_die Sys.sigint Sys.sigint\012   with _ -> exit (128 + Sys.sigint))\012let dtp_arm_children () =\012  if not !dtp_children_armed then begin\012    dtp_children_armed := true;\012    Sys.set_signal Sys.sigterm (Sys.Signal_handle (dtp_handle_term Sys.sigterm));\012    Sys.set_signal Sys.sighup (Sys.Signal_handle (dtp_handle_term Sys.sighup));\012    Sys.set_signal Sys.sigquit (Sys.Signal_handle (dtp_handle_term Sys.sigquit));\012    Sys.set_signal Sys.sigint (Sys.Signal_handle dtp_handle_int);\012    at_exit (fun () -> dtp_child_kill Sys.sigterm)\012  end\012(* fork + exec `prog`\357\274\210argv \351\246\226\351\241\271\347\224\261\350\260\203\347\224\250\346\226\271\347\273\231\345\205\250\357\274\211\357\274\214\347\210\266\350\277\233\347\250\213\347\231\273\350\256\260\345\255\220\350\277\233\347\250\213 pid \345\271\266\350\277\224\345\233\236\343\200\202\012   \347\224\250 `Unix.create_process` \350\200\214\344\270\215\346\230\257 `Unix.fork`\357\274\232OCaml 5 \347\232\204 `Unix.fork` \345\234\250\350\277\233\347\250\213\351\207\214\346\234\211\350\277\207 domain\012   \344\271\213\345\220\216\347\233\264\346\216\245\345\244\261\350\264\245\357\274\210REPL \347\232\204\347\264\242\345\274\225\346\236\204\345\273\272\344\274\232\347\224\250 domain \345\271\266\350\241\214\357\274\211\357\274\214\350\200\214 `create_process` \346\262\241\346\234\211\350\277\231\344\270\252\351\231\220\345\210\266\357\274\233\345\256\203\012   \345\206\205\351\203\250\346\230\257 `execvp`\357\274\214\344\270\216\346\227\247\350\267\257\345\276\204\344\270\200\346\240\267\346\214\211 PATH \346\237\245\346\211\276\357\274\210`Sys.executable_name` \345\217\257\350\203\275\344\270\215\345\270\246\347\233\256\345\275\225\357\274\211\343\200\202 *)\012let dtp_spawn_prog (prog : string) (argv : string array) : int =\012  dtp_arm_children ();\012  let pid = Unix.create_process prog argv Unix.stdin Unix.stdout Unix.stderr in\012  dtp_child_add pid;\012  if !dtp_terminating then (try Unix.kill pid Sys.sigkill with _ -> ());\012  pid\012(* \350\265\267 `/bin/sh -c cmd` \345\271\266\347\255\211\345\256\203\357\274\214\350\277\224\345\233\236\351\200\200\345\207\272\347\240\201\357\274\233\350\242\253\344\277\241\345\217\267\347\273\210\346\255\242\346\227\266\347\273\231 255\357\274\210\344\270\216 `Sys.command` \345\220\214\345\217\243\345\276\204\357\274\214\012   \344\270\213\346\270\270 `processRunIn` \347\232\204\350\260\203\347\224\250\347\202\271\350\241\214\344\270\272\344\270\215\345\217\230\357\274\211\343\200\202\345\255\220\350\277\233\347\250\213\347\225\231\345\234\250\345\211\215\345\217\260\350\277\233\347\250\213\347\273\204\357\274\232\344\272\244\344\272\222\345\255\220\350\277\233\347\250\213\350\257\273\347\273\210\347\253\257\343\200\201\012   \346\224\266 Ctrl-C \347\232\204\350\241\214\344\270\272\344\270\215\345\217\230\343\200\202 *)\012let dtp_sh (cmd : string) : int =\012  (* \345\255\220\350\277\233\347\250\213\347\273\247\346\211\277 stdout/stderr\357\274\232\345\205\210\350\220\275\347\233\230\346\234\254\350\277\233\347\250\213\347\232\204\347\274\223\345\206\262\357\274\214\345\220\246\345\210\231\347\274\223\345\206\262\345\206\205\345\256\271\344\274\232\350\242\253\344\270\244\344\273\275\350\277\233\347\250\213\345\220\204\345\206\231\344\270\200\351\201\215\343\200\202 *)\012  flush_all ();\012  let pid = dtp_spawn_prog \"/bin/sh\" [| \"/bin/sh\"; \"-c\"; cmd |] in\012  let rec go () =\012    match Unix.waitpid [] pid with\012    | (_, Unix.WEXITED c) -> c\012    | (_, _) -> 255\012    | exception Unix.Unix_error (Unix.EINTR, _, _) -> go ()\012    (* \345\267\262\350\242\253\344\277\241\345\217\267\345\244\204\347\220\206\345\231\250\345\233\236\346\224\266\357\274\210\350\277\233\347\250\213\346\255\243\350\246\201\346\214\211\344\277\241\345\217\267\351\200\200\345\207\272\357\274\211\357\274\232\344\273\215\346\214\211\343\200\214\350\242\253\344\277\241\345\217\267\347\273\210\346\255\242\343\200\215\346\212\245\345\221\212\343\200\202 *)\012    | exception Unix.Unix_error (Unix.ECHILD, _, _) -> 255 in\012  let code = go () in\012  dtp_child_drop pid;\012  code\012(* \347\233\256\345\275\225\345\255\230\345\234\250\344\270\224\347\241\256\345\256\236\346\230\257\347\233\256\345\275\225\357\274\233\344\273\273\344\275\225\345\274\202\345\270\270\346\214\211\343\200\214\344\270\215\345\255\230\345\234\250\343\200\215\345\244\204\347\220\206\357\274\210\344\270\216 `Sys.chdir` \345\244\261\350\264\245\347\232\204\346\230\240\345\260\204\344\270\200\350\207\264\357\274\211\343\200\202 *)\012let dtp_dirExists path =\012  (try Sys.file_exists path && Sys.is_directory path with _ -> false)\012(* \345\275\223\345\211\215\350\277\233\347\250\213\350\203\275\345\220\246\350\277\233\345\205\245\350\277\231\344\270\252\347\233\256\345\275\225\357\274\210`X_OK` \345\234\250\347\233\256\345\275\225\344\270\212\345\260\261\346\230\257\343\200\214\345\217\257\346\220\234\347\264\242 / \347\251\277\350\277\207\343\200\215\357\274\211\357\274\233\345\274\202\345\270\270\346\214\211\344\270\215\345\217\257\347\224\250\345\244\204\347\220\206\343\200\202 *)\012let dtp_dirUsable path =\012  (try Unix.access path [Unix.X_OK]; true with _ -> false)\012let dtp_runIn dir args =\012  dtp_hostReset ();\012  let quote s = dtp_shell_quote s in\012  let cmd = String.concat \" \" (List.map quote args) in\012  (* \345\256\277\344\270\273\344\276\247\345\205\210\345\210\244\347\233\256\345\275\225\357\274\232\344\270\215\345\255\230\345\234\250 / \344\270\215\346\230\257\347\233\256\345\275\225\347\273\231\347\212\266\346\200\201 1\357\274\214\345\255\230\345\234\250\344\275\206\350\277\233\344\270\215\345\216\273\357\274\210\346\235\203\351\231\220\357\274\211\347\273\231\347\212\266\346\200\201 2\357\274\233\344\270\244\350\200\205\351\203\275\012     \344\270\215 spawn \344\271\237\344\270\215\346\211\223\345\215\260\357\274\210`sh` \347\232\204 `cd` \345\244\261\350\264\245\344\274\232\346\212\212\351\224\231\350\257\257\345\206\231\345\210\260 stderr\357\274\214\346\261\241\346\237\223\350\260\203\347\224\250\346\226\271\346\215\225\350\216\267\347\232\204\350\276\223\345\207\272\357\274\233\012     \346\227\247\345\256\236\347\216\260\345\234\250 OCaml \351\207\214 `Sys.chdir` \345\244\261\350\264\245\345\220\214\346\240\267\346\262\241\346\234\211\350\276\223\345\207\272\357\274\214\345\271\266\346\214\211 errno \345\214\272\345\210\206\350\277\231\344\270\244\347\261\273\357\274\211\343\200\202 *)\012  if not (dtp_dirExists dir) then (dtp_hostSetStatus 1; -1)\012  else if not (dtp_dirUsable dir) then (dtp_hostSetStatus 2; -1)\012  else\012    (* `cd` \344\273\215\345\234\250 shell \351\207\214\345\201\232\357\274\232\350\277\233\347\250\213\347\272\247 cwd \344\270\215\345\212\250\357\274\210\345\244\232 domain \344\270\213\344\270\215\350\203\275\346\224\271\350\277\233\347\250\213 cwd\357\274\211\343\200\202\345\210\244\347\233\256\345\275\225\344\270\216\012       spawn \344\271\213\351\227\264\347\233\256\345\275\225\345\217\257\350\203\275\350\242\253\345\210\240\357\274\210TOCTOU\357\274\211\357\274\214`cd` \347\232\204 stderr \345\261\217\350\224\275\346\216\211\357\274\214\345\244\261\350\264\245\344\273\215\346\227\247\350\265\260 125 \345\223\250\345\205\265\012       \357\274\210\344\270\216\345\221\275\344\273\244\350\207\252\345\267\261\347\232\204\351\200\200\345\207\272\347\240\201\345\214\272\345\210\206\357\274\211\342\206\222 \347\212\266\346\200\201 1\343\200\202\012       \346\234\253\345\260\276 `exec` \350\256\251 shell \347\233\264\346\216\245\345\217\230\346\210\220\345\221\275\344\273\244\357\274\232\344\270\215 exec \347\232\204 `/bin/sh` \344\274\232\345\244\232\344\270\200\345\261\202\347\210\266\350\277\233\347\250\213\357\274\214\012       \347\210\266\350\277\233\347\250\213\346\224\266\345\210\260 TERM \346\227\266\345\217\252\346\235\200\346\216\211\351\202\243\344\270\200\345\261\202\357\274\214\347\234\237\346\255\243\347\232\204\345\221\275\344\273\244\357\274\210\345\217\212\345\205\266\345\255\220\350\277\233\347\250\213\357\274\211\344\274\232\347\225\231\344\270\213\343\200\202 *)\012    let code = dtp_sh (\"cd \" ^ quote dir ^ \" 2>/dev/null || exit 125; exec \" ^ cmd) in\012    if code = 125 then (dtp_hostSetStatus 1; -1) else code\012let dtp_tryRunIn dir args =\012  (* cwd \347\224\261 `dtp_runIn` \345\234\250 shell \351\207\214\345\210\207\357\274\232\344\270\215\346\224\271\350\277\233\347\250\213 cwd\357\274\210\345\244\232 domain \344\270\213 chdir \346\230\257\350\277\233\347\250\213\347\272\247\347\232\204\357\274\211\357\274\214\012     \347\233\256\345\275\225\350\277\233\344\270\215\345\216\273\345\220\214\346\240\267\350\265\260 125 \345\223\250\345\205\265 \342\206\222 \347\212\266\346\200\201\346\247\275 1\343\200\202 *)\012  (try dtp_runIn dir args with e -> dtp_hostFail (dtp_hostCodeAt dir e); -1)\012let dtp_timeUs () = int_of_float (Unix.gettimeofday () *. 1000000.0)\012let dtp_sleep us =\012  (if us > 0 then Unix.sleepf (float_of_int us /. 1000000.0));\012  0\012let dtp_execPath () = try Unix.readlink \"/proc/self/exe\" with _ -> Sys.executable_name\012let dtp_spawn (args : string list) : int =\012  let prog = Sys.executable_name in\012  dtp_spawn_prog prog (Array.of_list (prog :: args))\012let dtp_wait (pid : int) : int =\012  let rec go () =\012    match Unix.waitpid [] pid with\012    | (_, Unix.WEXITED c) -> c\012    | (_, _) -> 1\012    | exception Unix.Unix_error (Unix.EINTR, _, _) -> go ()\012    | exception Unix.Unix_error (Unix.ECHILD, _, _) -> 1 in\012  let code = go () in\012  dtp_child_drop pid;\012  code\012let dtp_net_tbl : (int, Unix.file_descr) Hashtbl.t = Hashtbl.create 16\012(* \347\233\221\345\220\254\345\217\245\346\237\204\347\273\221\345\256\232\347\232\204 unix socket \350\267\257\345\276\204\344\270\216\345\275\223\346\227\266\347\232\204 inode\357\274\232\345\205\263\351\227\255\345\217\245\346\237\204\346\227\266\345\217\252\345\210\240\344\273\215\347\204\266\346\214\207\345\220\221\350\207\252\345\267\261\347\232\204\351\202\243\344\273\275\346\226\207\344\273\266\343\200\202\012   \346\262\241\346\234\211\350\277\231\346\235\241\350\256\260\345\275\225\357\274\210tcp \345\217\245\346\237\204 / \345\267\262\350\242\253\346\233\277\346\215\242\347\232\204\350\267\257\345\276\204\357\274\211\345\260\261\344\270\215\345\210\240\357\274\214\345\205\215\345\276\227\345\210\240\346\216\211\345\220\214\344\270\200\350\267\257\345\276\204\344\270\212\345\220\216\347\273\247\350\277\233\347\250\213\347\232\204 socket\343\200\202 *)\012let dtp_net_put (fd : Unix.file_descr) : int =\012  let k = !dtp_net_next in\012  dtp_net_next := k + 1;\012  Hashtbl.replace dtp_net_tbl k fd;\012  k\012let dtp_net_put_owned (fd : Unix.file_descr) (path : string) : int =\012  let h = dtp_net_put fd in\012  (try Hashtbl.replace dtp_net_owned h (path, (Unix.stat path).Unix.st_ino) with _ -> ());\012  h\012let dtp_net_get (h : int) : Unix.file_descr =\012  match Hashtbl.find_opt dtp_net_tbl h with\012  | Some fd -> fd\012  | None -> dtp_hostSetStatus 8; failwith \"net: invalid handle\"\012let dtp_net_unlink_owned (h : int) =\012  match Hashtbl.find_opt dtp_net_owned h with\012  | Some (path, ino) ->\012    (try if (Unix.stat path).Unix.st_ino = ino then Sys.remove path with _ -> ())\012  | None -> ()\012let dtp_net_drop (h : int) =\012  (try Hashtbl.remove dtp_net_tbl h with _ -> ());\012  (try Hashtbl.remove dtp_net_owned h with _ -> ())\012let dtp_netCodeOf (ue : Unix.error) : int =\012  match ue with\012  | Unix.ECONNREFUSED | Unix.ENOENT -> 2\012  | Unix.ETIMEDOUT -> 3\012  | Unix.EPIPE | Unix.ECONNRESET -> 4\012  | Unix.EADDRINUSE -> 5\012  | _ -> 9\012let dtp_net_error (what : string) (e : exn) : 'a =\012  (match e with\012   | Unix.Unix_error (ue, _, _) -> dtp_hostSetStatus (dtp_netCodeOf ue)\012   | _ -> dtp_hostSetStatus 9);\012  match e with\012  | Unix.Unix_error (ue, fn, arg) ->\012    failwith (\"net: \" ^ what ^ \": \" ^ Unix.error_message ue ^ (if arg = \"\" then \"\" else \" (\" ^ arg ^ \")\"))\012  | _ -> failwith (\"net: \" ^ what ^ \": \" ^ Printexc.to_string e)\012let dtp_net_listen (addr : string) : int =\012  match dtp_net_parse addr with\012  | `Unix path ->\012    (try if Sys.file_exists path then Sys.remove path with _ -> ());\012    let s = Unix.socket Unix.PF_UNIX Unix.SOCK_STREAM 0 in\012    (try Unix.bind s (Unix.ADDR_UNIX path); Unix.listen s 8; dtp_net_put_owned s path\012     with e -> (try Unix.close s with _ -> ()); dtp_net_error \"listen\" e)\012  | `Tcp (host, port) ->\012    let s = Unix.socket Unix.PF_INET Unix.SOCK_STREAM 0 in\012    (try\012       Unix.setsockopt s Unix.SO_REUSEADDR true;\012       Unix.bind s (Unix.ADDR_INET (Unix.inet_addr_of_string host, port));\012       Unix.listen s 8;\012       dtp_net_put s\012     with e -> (try Unix.close s with _ -> ()); dtp_net_error \"listen\" e)\012let dtp_net_port (h : int) : int =\012  match Unix.getsockname (dtp_net_get h) with\012  | Unix.ADDR_INET (_, p) -> p\012  | Unix.ADDR_UNIX _ -> 0\012let dtp_net_accept (h : int) : int =\012  (try let (fd, _) = Unix.accept (dtp_net_get h) in dtp_net_put fd\012   with e -> dtp_net_error \"accept\" e)\012let dtp_net_recv (h : int) (n : int) : string =\012  if n <= 0 then \"\"\012  else\012    let b = Bytes.create n in\012    (try\012       let k = Unix.read (dtp_net_get h) b 0 n in\012       if k <= 0 then \"\" else Bytes.sub_string b 0 k\012     with e -> dtp_net_error \"recv\" e)\012let dtp_net_send (h : int) (s : string) : int =\012  let fd = dtp_net_get h in\012  let n = String.length s in\012  let rec go off =\012    if off >= n then ()\012    else\012      let k = (try Unix.write_substring fd s off (n - off) with e -> dtp_net_error \"send\" e) in\012      if k <= 0 then failwith \"net: send: connection closed\" else go (off + k)\012  in\012  go 0; n\012let dtp_net_close (h : int) : int =\012  (try Unix.close (dtp_net_get h) with _ -> ());\012  dtp_net_unlink_owned h;\012  dtp_net_drop h; 0\012let dtp_netStatus (e : exn) : int =\012  match e with\012  | Unix.Unix_error (ue, _, _) -> dtp_netCodeOf ue\012  | _ -> 6\012let dtp_netMarkStatus (e : exn) =\012  let c = dtp_hostStatus () in\012  dtp_hostMark (if c = 0 then dtp_netStatus e else c) e\012let dtp_try_net_listen addr =\012  (try dtp_hostReset (); dtp_net_listen addr\012   with e -> dtp_netMarkStatus e; -1)\012let dtp_try_net_port h =\012  (try dtp_hostReset (); dtp_net_port h\012   with e -> dtp_netMarkStatus e; -1)\012let dtp_try_net_accept h =\012  (try dtp_hostReset (); dtp_net_accept h\012   with e -> dtp_netMarkStatus e; -1)\012let dtp_try_net_send h s =\012  (try dtp_hostReset (); dtp_net_send h s\012   with e -> dtp_netMarkStatus e; 0)\012let dtp_try_net_recv h n =\012  if n <= 0 then (dtp_hostSetStatus 1; \"\")\012  else\012    let b = Bytes.create n in\012    (try\012       let k = Unix.read (dtp_net_get h) b 0 n in\012       if k <= 0 then (dtp_hostSetStatus 1; \"\")\012       else (dtp_hostReset (); Bytes.sub_string b 0 k)\012     with e -> dtp_netMarkStatus e; \"\")\012let dtp_try_net_close h =\012  (try dtp_hostReset (); dtp_net_close h\012   with e -> dtp_netMarkStatus e; 0)\012let dtp_net_connect (addr : string) : int =\012  match dtp_net_parse addr with\012  | `Unix path ->\012    let s = Unix.socket Unix.PF_UNIX Unix.SOCK_STREAM 0 in\012    (try Unix.connect s (Unix.ADDR_UNIX path); dtp_net_put s\012     with e -> (try Unix.close s with _ -> ()); dtp_net_error \"connect\" e)\012  | `Tcp (host, port) ->\012    let s = Unix.socket Unix.PF_INET Unix.SOCK_STREAM 0 in\012    (try Unix.connect s (Unix.ADDR_INET (Unix.inet_addr_of_string host, port)); dtp_net_put s\012     with e -> (try Unix.close s with _ -> ()); dtp_net_error \"connect\" e)\012let dtp_try_net_connect addr =\012  (try dtp_hostReset (); dtp_net_connect addr\012   with e -> dtp_netMarkStatus e; -1)\012let dtp_try_net_accept_within h micros =\012  (try\012     dtp_hostReset ();\012     let lfd = dtp_net_get h in\012     let (r, _, _) = Unix.select [lfd] [] [] (float_of_int micros /. 1000000.0) in\012     if r = [] then (dtp_hostSetStatus 7; -1)\012     else let (fd, _) = Unix.accept lfd in dtp_net_put fd\012   with e -> dtp_netMarkStatus e; -1)\012let dtp_try_net_recv_within h n micros =\012  if n <= 0 then (dtp_hostReset (); dtp_hostSetStatus 1; \"\")\012  else\012    (try\012       dtp_hostReset ();\012       let fd = dtp_net_get h in\012       let b = Bytes.create n in\012       let (r, _, _) = Unix.select [fd] [] [] (float_of_int micros /. 1000000.0) in\012       if r = [] then (dtp_hostSetStatus 7; \"\")\012       else\012         let k = Unix.read fd b 0 n in\012         if k <= 0 then (dtp_hostSetStatus 1; \"\") else Bytes.sub_string b 0 k\012     with e -> dtp_netMarkStatus e; \"\")\012let dtp_try_net_send_within h s micros =\012  (try\012     dtp_hostReset ();\012     let fd = dtp_net_get h in\012     let n = String.length s in\012     let secs = float_of_int micros /. 1000000.0 in\012     let rec go off =\012       if off >= n then true\012       else\012         let (_, w, _) = Unix.select [] [fd] [] secs in\012         if w = [] then false\012         else\012           let k = Unix.write_substring fd s off (n - off) in\012           if k <= 0 then false else go (off + k) in\012     if go 0 then n else (dtp_hostSetStatus 7; 0)\012   with e -> dtp_netMarkStatus e; 0)\012"
.Llit_39:
  .quad 5628
  .ascii "type dt_raw_backtrace = int array\012type dt_backtrace_slot =\012  | Known_location of {\012      is_raise : bool;\012      filename : string;\012      start_lnum : int;\012      start_char : int;\012      end_offset : int;\012      end_lnum : int;\012      end_char : int;\012      is_inline : bool;\012      defname : string;\012    }\012  | Unknown_location of { is_raise : bool }\012external dt_record_backtrace : bool -> unit = \"caml_record_backtrace\"\012external dt_get_raw_backtrace_prim : unit -> dt_raw_backtrace = \"caml_get_exception_raw_backtrace\"\012external dt_convert_raw_backtrace : dt_raw_backtrace -> dt_backtrace_slot array = \"caml_convert_raw_backtrace\"\012(* \345\233\236\346\272\257 / \344\275\215\347\275\256\350\241\250\350\267\257\345\276\204\345\217\252\347\224\250\345\255\227\347\254\246\344\270\216\345\255\227\350\212\202\345\216\237\350\257\255\357\274\232\345\274\225\347\224\250 `List` / `Array` / `String` / `Bytes`\012   \344\274\232\346\212\212\346\225\264\344\270\262 stdlib \346\250\241\345\235\227\346\213\226\350\277\233\346\257\217\344\270\252\344\272\247\347\211\251\347\232\204\345\220\257\345\212\250\350\267\257\345\276\204\357\274\210\347\272\257 `main = 42` \347\232\204 text \346\234\211\344\270\200\345\215\212\346\235\245\350\207\252\350\277\231\351\207\214\357\274\211\343\200\202 *)\012external dt_str_len : string -> int = \"%string_length\"\012external dt_str_get : string -> int -> char = \"%string_safe_get\"\012external dt_arr_len : 'a array -> int = \"%array_length\"\012external dt_arr_get : 'a array -> int -> 'a = \"%array_safe_get\"\012external dt_bytes_create : int -> bytes = \"caml_create_bytes\"\012external dt_blit_string : string -> int -> bytes -> int -> int -> unit = \"caml_blit_string\" [@@noalloc]\012external dt_bytes_set : bytes -> int -> char -> unit = \"%bytes_safe_set\"\012external dt_bytes_to_string : bytes -> string = \"%bytes_to_string\"\012let dt_sub s ofs len =\012  let b = dt_bytes_create len in\012  dt_blit_string s ofs b 0 len;\012  dt_bytes_to_string b\012let dt_quote_char = dt_bytes_create 1\012let () = dt_bytes_set dt_quote_char 0 '\"'\012let dt_quote () = dt_bytes_to_string dt_quote_char\012let dt_eq_sub s ofs len (t : string) =\012  if dt_str_len t <> len then false\012  else begin\012    let ok = ref true in\012    let i = ref 0 in\012    while !ok && !i < len do\012      if dt_str_get s (ofs + !i) <> dt_str_get t !i then ok := false;\012      incr i\012    done;\012    !ok\012  end\012let dt_is_fun s a b =\012  b - a = 5 && dt_str_get s a = '(' && dt_str_get s (a + 1) = 'f'\012  && dt_str_get s (a + 2) = 'u' && dt_str_get s (a + 3) = 'n' && dt_str_get s (a + 4) = ')'\012(* \345\270\247\345\220\215 `Unit.value`\357\274\232\345\217\226\346\234\200\345\220\216\344\270\244\346\256\265\357\274\210\350\267\263\350\277\207 `(fun)`\357\274\211\357\274\214\344\270\215\345\273\272\344\270\255\351\227\264\345\210\227\350\241\250\343\200\202 *)\012let dt_frame_key nm =\012  let n = dt_str_len nm in\012  let name = ref (0, 0) and prev = ref (0, 0) and have = ref 0 in\012  let start = ref 0 in\012  let i = ref 0 in\012  while !i <= n do\012    (if !i = n || dt_str_get nm !i = '.' then begin\012      if not (dt_is_fun nm !start !i) then begin\012        prev := !name;\012        name := (!start, !i);\012        incr have\012      end;\012      start := !i + 1\012    end);\012    incr i\012  done;\012  if !have < 2 then None\012  else\012    let (a, b) = !name and (c, d) = !prev in\012    Some (dt_sub nm c (d - c) ^ \".\" ^ dt_sub nm a (b - a))\012(* \344\275\215\347\275\256\350\241\250\346\230\257\345\216\213\345\271\263\347\232\204 `key\\ndisplay\\nloc\\n` \345\255\227\347\254\246\344\270\262\357\274\232\346\214\211\350\241\214\346\211\253\346\217\217\357\274\214\344\270\215\345\273\272\344\270\255\351\227\264\345\210\227\350\241\250\343\200\202 *)\012let dt_scan_nl s pos =\012  let n = dt_str_len s in\012  let i = ref pos in\012  while !i < n && dt_str_get s !i <> '\\n' do incr i done;\012  !i\012let dt_def_loc_find key =\012  let raw = !dt_def_locs_raw_ref in\012  let n = dt_str_len raw in\012  let rec go pos =\012    if pos >= n then None\012    else\012      let k_end = dt_scan_nl raw pos in\012      if k_end >= n then None\012      else\012        let d_start = k_end + 1 in\012        let d_end = dt_scan_nl raw d_start in\012        if d_end >= n then None\012        else\012          let l_start = d_end + 1 in\012          let l_end = dt_scan_nl raw l_start in\012          if dt_eq_sub raw pos (k_end - pos) key then\012            Some (dt_sub raw d_start (d_end - d_start), dt_sub raw l_start (l_end - l_start))\012          else go (l_end + 1)\012  in go 0\012let dt_get_raw_backtrace () = try dt_get_raw_backtrace_prim () with _ -> [||]\012let dt_backtrace_slots bt = (try Some (dt_convert_raw_backtrace bt) with Failure _ -> None)\012let dt_slot_defname slot =\012  match slot with\012  | Unknown_location _ -> None\012  | Known_location l -> if l.defname = \"\" then None else Some l.defname\012(* \350\241\250\350\276\276\345\274\217\347\272\247\344\275\215\347\275\256\357\274\232`dt_at_reraise` \351\205\215\345\220\210\347\224\237\346\210\220\344\273\243\347\240\201\351\207\214\347\232\204 `try \342\200\246 with`\357\274\214\345\214\205\344\275\217\345\217\257\350\203\275\345\244\261\350\264\245\347\232\204\347\272\257\345\206\205\345\273\272\012   \357\274\210\351\231\244\351\233\266 / \350\266\212\347\225\214 / \346\226\255\350\250\200\357\274\211\343\200\202\345\256\203\345\217\252\345\244\204\347\220\206\350\277\231\344\272\233**\347\272\257**\345\216\237\350\257\255\347\232\204\345\274\202\345\270\270\357\274\214\344\270\215\347\242\260\346\225\210\345\272\224\357\274\210\346\225\210\345\272\224\345\274\202\345\270\270\344\270\215\344\274\232\347\273\217\350\277\207\012   \350\277\231\351\207\214\357\274\211\357\274\214\345\233\240\346\255\244\344\270\215\344\274\232\346\224\271\345\217\230 handler \347\232\204\346\250\241\345\274\217\345\214\271\351\205\215\343\200\202\345\265\214\345\245\227\346\227\266\344\277\235\347\225\231\346\234\200\345\206\205\345\261\202\344\275\215\347\275\256\343\200\202\012   \347\224\237\346\210\220\347\253\257\347\224\250 `try` \350\200\214\344\270\215\346\230\257\351\227\255\345\214\205\357\274\232`try` \345\234\250\346\227\240\345\274\202\345\270\270\350\267\257\345\276\204\344\270\212\344\270\215\345\210\206\351\205\215\357\274\214\347\203\255\345\276\252\347\216\257\351\207\214\347\232\204\346\257\217\346\254\241\344\270\213\346\240\207\350\257\273\345\217\226\344\270\215\345\206\215\012   \346\236\204\351\200\240\351\227\255\345\214\205\343\200\202 *)\012exception Dt_at of string * exn\012let dt_at_reraise loc e =\012  match e with\012  | Dt_at _ as inner -> raise inner\012  | _ -> raise (Dt_at (loc, e))\012let dt_exn_loc e = match e with Dt_at (loc, _) -> Some loc | _ -> None\012(* \345\270\247\347\232\204\346\272\220\347\240\201\344\275\215\347\275\256\357\274\232\344\274\230\345\205\210\347\224\250 slot \350\207\252\345\270\246\347\232\204 debug location\357\274\210\350\241\250\350\276\276\345\274\217\347\272\247 `#line` \345\267\262\346\212\212\350\241\214\345\217\267\345\206\231\346\210\220\012   `.vuna` \347\232\204\350\241\214\357\274\211\343\200\202\350\277\231\351\207\214\345\217\252\347\273\231\343\200\214\346\226\207\344\273\266:\350\241\214\343\200\215\357\274\233\347\262\276\347\241\256\345\210\227\347\224\261 `dt_at_reraise` \347\232\204\350\275\275\350\215\267\345\215\225\347\213\254\346\211\223\345\215\260\343\200\202slot \346\262\241\346\234\211\012   \344\275\215\347\275\256\346\227\266\345\233\236\350\220\275\345\210\260\345\256\232\344\271\211\344\275\215\347\275\256\350\241\250\357\274\210\346\227\240 DWARF \347\232\204\350\243\201\345\211\252\344\272\247\347\211\251\343\200\201\346\210\226\350\257\245\345\270\247\344\270\215\345\234\250 `#line` \350\246\206\347\233\226\345\206\205\357\274\211\343\200\202 *)\012let dt_slot_loc slot =\012  match slot with\012  | Unknown_location _ -> None\012  | Known_location l ->\012      if l.filename = \"\" || l.start_lnum <= 0 then None\012      else Some (l.filename ^ \":\" ^ string_of_int l.start_lnum)\012let dt_frame_label slot =\012  match dt_slot_defname slot with\012  | None -> None\012  | Some nm ->\012    match dt_frame_key nm with\012    | None -> None\012    | Some key ->\012      (match dt_def_loc_find key with\012       | Some (display, loc) ->\012         let text = match dt_slot_loc slot with Some s -> s | None -> loc in\012         Some (display ^ \" (\" ^ text ^ \")\")\012       | None -> None)\012let dt_exn_quote m = dt_quote () ^ m ^ dt_quote ()\012let rec dt_exn_msg e =\012  match e with\012  | Dt_at (_, inner) -> dt_exn_msg inner\012"
.Llit_40:
  .quad 110
  .ascii "  | Effect.Unhandled (Perform (_, _, key, name, _)) -> \"unhandled effect \" ^ key ^ \" (instance \" ^ name ^ \")\"\012"
.Llit_41:
  .quad 0
  .ascii ""
.Llit_42:
  .quad 951
  .ascii "  | Failure m -> m\012  | Invalid_argument m -> \"Invalid_argument(\" ^ dt_exn_quote m ^ \")\"\012  | Sys_error m -> \"Sys_error(\" ^ dt_exn_quote m ^ \")\"\012  | Not_found -> \"Not_found\"\012  | End_of_file -> \"End_of_file\"\012  | Division_by_zero -> \"Division_by_zero\"\012  | Stack_overflow -> \"Stack_overflow\"\012  | Out_of_memory -> \"Out_of_memory\"\012  | Sys.Break -> \"Sys.Break\"\012  | _ -> \"<exception>\"\012let dt_report_exn e bt =\012  prerr_string (\"vuna: runtime error: \" ^ dt_exn_msg e ^ \"\\n\");\012  (match dt_exn_loc e with Some loc -> prerr_string (\"  at \" ^ loc ^ \"\\n\") | None -> ());\012  match dt_backtrace_slots bt with\012  | None -> ()\012  | Some slots ->\012    let shown = ref 0 and last = ref \"\" and i = ref 0 in\012    let n = dt_arr_len slots in\012    while !i < n && !shown < 12 do\012      (match dt_frame_label (dt_arr_get slots !i) with\012       | Some s -> if s <> !last then begin prerr_string (\"  at \" ^ s ^ \"\\n\"); incr shown; last := s end\012       | None -> ());\012      incr i\012    done\012"
.Llit_43:
  .quad 492
  .ascii "let bi_add_float (a : float) (b : float) = a +. b\012let bi_sub_float (a : float) (b : float) = a -. b\012let bi_mul_float (a : float) (b : float) = a *. b\012let bi_div_float (a : float) (b : float) = a /. b\012let bi_eq_float (a : float) (b : float) = a = b\012let bi_neq_float (a : float) (b : float) = a <> b\012let bi_lt_float (a : float) (b : float) = a < b\012let bi_le_float (a : float) (b : float) = a <= b\012let bi_gt_float (a : float) (b : float) = a > b\012let bi_ge_float (a : float) (b : float) = a >= b\012"
.Llit_44:
  .quad 6239
  .ascii "(* vuna text log runtime (generated; see docs/reference/logging.md). *)\012let dtp_log_qc = Char.chr 34\012let dtp_log_bs = Char.chr 92\012let dtp_log_nl = Char.chr 10\012let dtp_log_lb = Char.chr 123\012let dtp_log_rb = Char.chr 125\012let dtp_log_ls = Char.chr 91\012let dtp_log_rs = Char.chr 93\012let dtp_log_colon = Char.chr 58\012let dtp_log_comma = Char.chr 44\012\012let dtp_log_level_value = (\012  let env = String.lowercase_ascii (try Sys.getenv \"VUNA_LOG\" with Not_found -> \"\") in\012  if env = \"\" then 1\012  else match env with\012    | \"off\" | \"none\" -> -1\012    | \"error\" -> 0\012    | \"warn\" -> 1\012    | \"info\" -> 2\012    | \"debug\" -> 3\012    | \"trace\" -> 4\012    | s -> (match int_of_string_opt s with Some n -> n | None -> 1))\012\012let dtp_log_threshold () = dtp_log_level_value\012\012let dtp_log_name (lvl : int) =\012  if lvl <= 0 then \"ERROR\"\012  else if lvl = 1 then \"WARN\"\012  else if lvl = 2 then \"INFO\"\012  else if lvl = 3 then \"DEBUG\"\012  else \"TRACE\"\012\012let dtp_log_scopes_value = (\012  let raw = try Sys.getenv \"VUNA_LOG_SCOPE\" with Not_found -> \"\" in\012  if raw = \"\" then []\012  else List.filter (fun s -> s <> \"\") (List.map String.trim (String.split_on_char ',' raw)))\012\012let dtp_log_scope_cache : (string, bool) Hashtbl.t = Hashtbl.create 16\012\012let dtp_log_glob (pat : string) (s : string) =\012  let np = String.length pat and ns = String.length s in\012  let rec go i j =\012    if i = np then j = ns\012    else match pat.[i] with\012      | '*' -> go (i + 1) j || (j < ns && go i (j + 1))\012      | '?' -> j < ns && go (i + 1) (j + 1)\012      | c -> j < ns && c = s.[j] && go (i + 1) (j + 1)\012  in go 0 0\012\012let dtp_log_scope_match (pat : string) (scope : string) =\012  if String.contains pat '*' || String.contains pat '?' then dtp_log_glob pat scope\012  else if String.contains pat '.' then\012    (* \345\270\246\347\202\271\347\232\204\346\250\241\345\274\217\346\214\211\347\202\271\350\276\271\347\225\214\345\211\215\347\274\200\345\214\271\351\205\215\357\274\232`Vuna.Compiler` \345\221\275\344\270\255 `Vuna.Compiler.*`\357\274\214\344\270\215\345\221\275\344\270\255 `Vuna.CompilerBase`\343\200\202 *)\012    scope = pat\012    || (String.length scope > String.length pat\012        && String.sub scope 0 (String.length pat) = pat\012        && scope.[String.length pat] = '.')\012  else\012    String.length scope >= String.length pat\012    && String.sub scope 0 (String.length pat) = pat\012\012let dtp_log_scope_eval (scope : string) (pats : string list) =\012  let inc = List.filter (fun p -> p <> \"\" && p.[0] <> '!') pats in\012  let exc = List.filter (fun p -> p <> \"\" && p.[0] = '!') pats in\012  let strip p = if p <> \"\" && p.[0] = '!' then String.sub p 1 (String.length p - 1) else p in\012  let base = if inc = [] then true else List.exists (fun p -> dtp_log_scope_match p scope) inc in\012  base && not (List.exists (fun p -> dtp_log_scope_match (strip p) scope) exc)\012\012let dtp_log_scope_on (scope : string) =\012  match dtp_log_scopes_value with\012  | [] -> true\012  | pats ->\012    (match Hashtbl.find_opt dtp_log_scope_cache scope with\012     | Some b -> b\012     | None ->\012       let b = dtp_log_scope_eval scope pats in\012       Hashtbl.replace dtp_log_scope_cache scope b;\012       b)\012\012let dtp_log_on (lvl : int) (scope : string) : bool =\012  lvl <= dtp_log_threshold () && dtp_log_scope_on scope\012\012let dtp_log_pid_value = Unix.getpid ()\012let dtp_log_pid () = dtp_log_pid_value\012\012let dtp_log_format_value = (\012  String.lowercase_ascii (try Sys.getenv \"VUNA_LOG_FORMAT\" with Not_found -> \"\"))\012let dtp_log_json_mode () = dtp_log_format_value = \"jsonl\"\012\012let dtp_log_out = ref None\012let dtp_log_opened = ref false\012\012let dtp_log_channel () =\012  if not !dtp_log_opened then begin\012    dtp_log_opened := true;\012    dtp_log_out := (try Some (open_out (Sys.getenv \"VUNA_LOG_FILE\")) with _ -> None)\012  end;\012  !dtp_log_out\012\012let () = at_exit (fun () -> match !dtp_log_out with Some oc -> close_out_noerr oc | None -> ())\012\012let dtp_log_write (s : string) =\012  match dtp_log_channel () with\012  | Some oc -> output_string oc s; flush oc\012  | None -> output_string stderr s; flush stderr\012\012let dtp_log_json_str b (s : string) =\012  Buffer.add_char b dtp_log_qc;\012  String.iter\012    (fun c ->\012      if Char.code c = 34 then begin Buffer.add_char b dtp_log_bs; Buffer.add_char b dtp_log_qc end\012      else if Char.code c = 92 then begin Buffer.add_char b dtp_log_bs; Buffer.add_char b dtp_log_bs end\012      else if Char.code c = 10 then begin Buffer.add_char b dtp_log_bs; Buffer.add_char b (Char.chr 110) end\012      else if Char.code c = 13 then begin Buffer.add_char b dtp_log_bs; Buffer.add_char b (Char.chr 114) end\012      else if Char.code c = 9 then begin Buffer.add_char b dtp_log_bs; Buffer.add_char b (Char.chr 116) end\012      else if Char.code c < 32 then begin\012        Buffer.add_char b dtp_log_bs;\012        Buffer.add_char b (Char.chr 117);\012        Buffer.add_string b (Printf.sprintf \"%04x\" (Char.code c))\012      end\012      else Buffer.add_char b c)\012    s;\012  Buffer.add_char b dtp_log_qc\012\012let dtp_log_json_line (ts : int) (lvl : int) (scope : string) (text : string) =\012  let b = Buffer.create 128 in\012  Buffer.add_char b dtp_log_lb;\012  dtp_log_json_str b \"ts\"; Buffer.add_char b dtp_log_colon;\012  Buffer.add_string b (string_of_int ts);\012  Buffer.add_char b dtp_log_comma;\012  dtp_log_json_str b \"pid\"; Buffer.add_char b dtp_log_colon;\012  Buffer.add_string b (string_of_int (dtp_log_pid ()));\012  Buffer.add_char b dtp_log_comma;\012  dtp_log_json_str b \"level\"; Buffer.add_char b dtp_log_colon;\012  dtp_log_json_str b (String.lowercase_ascii (dtp_log_name lvl));\012  Buffer.add_char b dtp_log_comma;\012  dtp_log_json_str b \"scope\"; Buffer.add_char b dtp_log_colon;\012  dtp_log_json_str b scope;\012  Buffer.add_char b dtp_log_comma;\012  dtp_log_json_str b \"text\"; Buffer.add_char b dtp_log_colon;\012  dtp_log_json_str b text;\012  Buffer.add_char b dtp_log_rb;\012  Buffer.add_char b dtp_log_nl;\012  dtp_log_write (Buffer.contents b)\012\012let dtp_log_text_line (ts : int) (lvl : int) (scope : string) (text : string) =\012  let b = Buffer.create 96 in\012  Buffer.add_string b (string_of_int ts);\012  Buffer.add_char b ' ';\012  Buffer.add_string b (dtp_log_name lvl);\012  Buffer.add_char b ' ';\012  Buffer.add_string b scope;\012  Buffer.add_char b ' ';\012  Buffer.add_string b text;\012  Buffer.add_char b dtp_log_nl;\012  dtp_log_write (Buffer.contents b)\012\012let dtp_log_emit (lvl : int) (scope : string) (text : string) : int =\012  if not (dtp_log_on lvl scope) then 0\012  else begin\012    let ts = dtp_timeUs () in\012    if dtp_log_json_mode () then dtp_log_json_line ts lvl scope text\012    else dtp_log_text_line ts lvl scope text;\012    0\012  end\012"
.Llit_45:
  .quad 21213
  .ascii "(* ------------------------------------------------------------------ *)\012(* vuna observability runtime (generated; see docs/reference/          *)\012(* observability.md). Off by default: probe reads one int at init.    *)\012(* Events are Chrome Trace Event JSONL, one object per line.           *)\012(*                                                                     *)\012(* This text is embedded verbatim in Codegen.Term.dtObsRuntime. It      *)\012(* therefore contains NO backslash characters and NO line comments:    *)\012(* every quote is built from Char.chr 34 so the surrounding vuna string *)\012(* literal stays straightforward to escape.                            *)\012(* ------------------------------------------------------------------ *)\012let dtp_obs_qc = Char.chr 34\012let dtp_obs_bs = Char.chr 92\012let dtp_obs_nl = Char.chr 10\012let dtp_obs_colon = Char.chr 58\012let dtp_obs_comma = Char.chr 44\012let dtp_obs_lb = Char.chr 123\012let dtp_obs_rb = Char.chr 125\012let dtp_obs_ls = Char.chr 91\012let dtp_obs_rs = Char.chr 93\012\012let dtp_obs_level_value = (\012  let env =\012    match int_of_string_opt (try Sys.getenv \"VUNA_OBS\" with Not_found -> \"\") with\012    | Some n -> n\012    | None -> 0\012  in\012  let rec scan i acc =\012    let n = Array.length Sys.argv in\012    if i >= n then acc\012    else if Sys.argv.(i) = \"--obs\" then scan (i + 1) (if acc > 2 then acc else 2)\012    else if Sys.argv.(i) = \"--obs-level\" && i + 1 < n then\012      (match int_of_string_opt Sys.argv.(i + 1) with\012       | Some v -> scan (i + 2) v\012       | None -> scan (i + 2) acc)\012    else if String.length Sys.argv.(i) > 11 && String.sub Sys.argv.(i) 0 11 = \"--obs-level\" then\012      (match int_of_string_opt (String.sub Sys.argv.(i) 12 (String.length Sys.argv.(i) - 12)) with\012       | Some v -> scan (i + 1) v\012       | None -> scan (i + 1) acc)\012    else scan (i + 1) acc\012  in\012  let l = scan 1 env in\012  if l < 0 then 0 else if l > 3 then 3 else l)\012\012let dtp_obs_level (_ : int) = dtp_obs_level_value\012let dtp_obs_on () = dtp_obs_level_value > 0\012let dtp_obs_tid () = let t = !dtp_sched_current in if t < 0 then 0 else t\012\012let dtp_obs_esc b (s : string) =\012  String.iter\012    (fun c ->\012      if Char.code c = 34 then begin Buffer.add_char b dtp_obs_bs; Buffer.add_char b dtp_obs_qc end\012      else if Char.code c = 92 then begin Buffer.add_char b dtp_obs_bs; Buffer.add_char b dtp_obs_bs end\012      else if Char.code c = 10 then begin Buffer.add_char b dtp_obs_bs; Buffer.add_char b (Char.chr 110) end\012      else if Char.code c = 13 then begin Buffer.add_char b dtp_obs_bs; Buffer.add_char b (Char.chr 114) end\012      else if Char.code c = 9 then begin Buffer.add_char b dtp_obs_bs; Buffer.add_char b (Char.chr 116) end\012      else if Char.code c < 32 then begin\012        Buffer.add_char b dtp_obs_bs;\012        Buffer.add_char b (Char.chr 117);\012        Buffer.add_string b (Printf.sprintf \"%04x\" (Char.code c))\012      end\012      else Buffer.add_char b c)\012    s\012\012let dtp_obs_key b (k : string) =\012  Buffer.add_char b dtp_obs_qc;\012  dtp_obs_esc b k;\012  Buffer.add_char b dtp_obs_qc;\012  Buffer.add_char b dtp_obs_colon\012\012let dtp_obs_str b (s : string) =\012  Buffer.add_char b dtp_obs_qc;\012  dtp_obs_esc b s;\012  Buffer.add_char b dtp_obs_qc\012\012let dtp_obs_int b (n : int) = Buffer.add_string b (string_of_int n)\012\012let dtp_obs_proc_root () =\012  match Sys.getenv_opt \"VUNA_OBS_PROC\" with\012  | Some p when p <> \"\" -> p\012  | _ -> \"/proc\"\012\012let dtp_obs_starts_with (line : string) (prefix : string) =\012  let n = String.length prefix in\012  String.length line >= n && String.sub line 0 n = prefix\012\012let dtp_obs_first_int (line : string) : int option =\012  let n = String.length line in\012  let rec digits i acc =\012    if i >= n then acc\012    else\012      let c = Char.code (String.unsafe_get line i) in\012      if c >= 48 && c <= 57 then digits (i + 1) (acc * 10 + (c - 48))\012      else acc\012  in\012  let rec skip i =\012    if i >= n then None\012    else\012      let c = Char.code (String.unsafe_get line i) in\012      if c >= 48 && c <= 57 then Some (digits i 0)\012      else skip (i + 1)\012  in\012  skip 0\012\012let dtp_obs_rss_peak_seen = ref 0\012\012let dtp_obs_read_status () : (int * int) option =\012  let path = Filename.concat (dtp_obs_proc_root ()) \"self/status\" in\012  try\012    let ic = open_in_bin path in\012    let rss = ref None in\012    let peak = ref None in\012    let rec scan () =\012      match input_line ic with\012      | line ->\012        if !rss = None && dtp_obs_starts_with line \"VmRSS:\" then rss := dtp_obs_first_int line;\012        if !peak = None && dtp_obs_starts_with line \"VmHWM:\" then peak := dtp_obs_first_int line;\012        scan ()\012      | exception End_of_file -> ()\012    in\012    scan ();\012    close_in_noerr ic;\012    (match !rss, !peak with\012     | Some r, Some p ->\012       let r = r * 1024 in\012       let p = p * 1024 in\012       let p = if p < r then r else p in\012       if p > !dtp_obs_rss_peak_seen then dtp_obs_rss_peak_seen := p;\012       Some (r, !dtp_obs_rss_peak_seen)\012     | Some r, None ->\012       let r = r * 1024 in\012       if r > !dtp_obs_rss_peak_seen then dtp_obs_rss_peak_seen := r;\012       Some (r, !dtp_obs_rss_peak_seen)\012     | None, _ -> None)\012  with _ -> None\012\012\012let dtp_obs_sink_path () =\012  match Sys.getenv_opt \"VUNA_OBS_FILE\" with\012  | Some p when p <> \"\" -> p\012  | _ ->\012    let d =\012      match Sys.getenv_opt \"VUNA_OBS_DIR\" with\012      | Some d when d <> \"\" -> d\012      | _ -> Filename.concat (Filename.get_temp_dir_name ()) \"vuna-obs\"\012    in\012    Filename.concat d (\"vuna-\" ^ string_of_int (Unix.getpid ()) ^ \".jsonl\")\012\012let dtp_obs_chan : out_channel option ref = ref None\012let dtp_obs_started = ref false\012let dtp_obs_warned = ref false\012let dtp_obs_count = ref 0\012let dtp_obs_metrics_done = ref false\012let dtp_obs_buf = Buffer.create 8192\012\012let dtp_obs_open () =\012  match !dtp_obs_chan with\012  | Some c -> Some c\012  | None ->\012    let path = dtp_obs_sink_path () in\012    let dir = Filename.dirname path in\012    (try if not (Sys.file_exists dir) then Unix.mkdir dir 0o755 with _ -> ());\012    (match (try Some (open_out_bin path) with _ -> None) with\012     | None ->\012       if not !dtp_obs_warned then begin\012         dtp_obs_warned := true;\012         Printf.eprintf \"vuna: obs: cannot write %s, events dropped\" path;\012         output_char stderr dtp_obs_nl;\012         flush stderr\012       end;\012       None\012     | Some c ->\012       dtp_obs_chan := Some c;\012       Some c)\012\012let dtp_obs_flush () =\012  (match !dtp_obs_chan with\012   | None -> ()\012   | Some c ->\012     if Buffer.length dtp_obs_buf > 0 then Buffer.output_buffer c dtp_obs_buf;\012     Buffer.clear dtp_obs_buf;\012     (try flush c with _ -> ()));\012  dtp_obs_count := 0;\012  0\012\012let dtp_obs_hdr b (ph : string) (name : string) (ts : int) =\012  Buffer.add_char b dtp_obs_lb;\012  dtp_obs_key b \"ph\";\012  dtp_obs_str b ph;\012  Buffer.add_char b dtp_obs_comma;\012  dtp_obs_key b \"ts\";\012  dtp_obs_int b ts;\012  Buffer.add_char b dtp_obs_comma;\012  dtp_obs_key b \"pid\";\012  dtp_obs_int b (Unix.getpid ());\012  Buffer.add_char b dtp_obs_comma;\012  dtp_obs_key b \"tid\";\012  dtp_obs_int b (dtp_obs_tid ());\012  Buffer.add_char b dtp_obs_comma;\012  dtp_obs_key b \"name\";\012  dtp_obs_str b name\012\012let dtp_obs_meta () =\012  let b = Buffer.create 256 in\012  Buffer.add_char b dtp_obs_lb;\012  dtp_obs_key b \"ph\";\012  dtp_obs_str b \"M\";\012  Buffer.add_char b dtp_obs_comma;\012  dtp_obs_key b \"name\";\012  dtp_obs_str b \"vuna.obs.schema\";\012  Buffer.add_char b dtp_obs_comma;\012  dtp_obs_key b \"pid\";\012  dtp_obs_int b (Unix.getpid ());\012  Buffer.add_char b dtp_obs_comma;\012  dtp_obs_key b \"tid\";\012  dtp_obs_int b 0;\012  Buffer.add_char b dtp_obs_comma;\012  dtp_obs_key b \"args\";\012  Buffer.add_char b dtp_obs_lb;\012  dtp_obs_key b \"schema\";\012  dtp_obs_str b \"vuna-obs 1\";\012  Buffer.add_char b dtp_obs_comma;\012  dtp_obs_key b \"level\";\012  dtp_obs_int b (dtp_obs_level 0);\012  Buffer.add_char b dtp_obs_comma;\012  dtp_obs_key b \"exec\";\012  dtp_obs_str b (try Sys.executable_name with _ -> \"\");\012  Buffer.add_char b dtp_obs_comma;\012  dtp_obs_key b \"argv\";\012  Buffer.add_char b dtp_obs_ls;\012  Array.iteri\012    (fun i a ->\012      if i > 0 then Buffer.add_char b dtp_obs_comma;\012      dtp_obs_str b a)\012    Sys.argv;\012  Buffer.add_char b dtp_obs_rs;\012  Buffer.add_char b dtp_obs_comma;\012  dtp_obs_key b \"t0\";\012  dtp_obs_int b (dtp_timeUs ());\012  Buffer.add_char b dtp_obs_rb;\012  Buffer.add_char b dtp_obs_rb;\012  Buffer.add_char b dtp_obs_nl;\012  Buffer.contents b\012\012let dtp_obs_emit (ev : string) =\012  match dtp_obs_open () with\012  | None -> 0\012  | Some _ ->\012    if not !dtp_obs_started then begin\012      dtp_obs_started := true;\012      Buffer.add_string dtp_obs_buf (dtp_obs_meta ())\012    end;\012    Buffer.add_string dtp_obs_buf ev;\012    incr dtp_obs_count;\012    if !dtp_obs_count >= 256 then dtp_obs_flush () else 0\012\012let dtp_obs_shutdown () =\012  ignore (dtp_obs_flush ());\012  (match !dtp_obs_chan with\012   | Some c -> dtp_obs_chan := None; (try close_out c with _ -> ())\012   | None -> ())\012\012let () = at_exit dtp_obs_shutdown\012\012let dtp_obs_span_emit (name : string) (cat : string) (label_opt : string option)\012    (t0 : int) (s0 : Gc.stat) (a0 : float) (ok : bool) =\012  let t1 = dtp_timeUs () in\012  let s1 = Gc.quick_stat () in\012  let b = Buffer.create 192 in\012  dtp_obs_hdr b \"X\" name t0;\012  Buffer.add_char b dtp_obs_comma;\012  dtp_obs_key b \"cat\";\012  dtp_obs_str b cat;\012  Buffer.add_char b dtp_obs_comma;\012  dtp_obs_key b \"dur\";\012  dtp_obs_int b (if t1 - t0 < 0 then 0 else t1 - t0);\012  Buffer.add_char b dtp_obs_comma;\012  dtp_obs_key b \"args\";\012  Buffer.add_char b dtp_obs_lb;\012  (match label_opt with\012   | None -> ()\012   | Some label ->\012     dtp_obs_key b \"def\";\012     dtp_obs_str b label;\012     Buffer.add_char b dtp_obs_comma);\012  dtp_obs_key b \"allocWords\";\012  dtp_obs_int b\012    (int_of_float\012       ((Gc.allocated_bytes () -. a0) /. (float_of_int Sys.word_size /. 8.)));\012  if not ok then begin\012    Buffer.add_char b dtp_obs_comma;\012    dtp_obs_key b \"error\";\012    Buffer.add_string b \"true\"\012  end;\012  Buffer.add_char b dtp_obs_rb;\012  Buffer.add_char b dtp_obs_rb;\012  Buffer.add_char b dtp_obs_nl;\012  ignore (dtp_obs_emit (Buffer.contents b))\012\012let dtp_obs_span (name : string) (cat : string) (f : int -> 'a) : 'a =\012  if not (dtp_obs_on ()) then f 0\012  else begin\012    let t0 = dtp_timeUs () in\012    let s0 = Gc.quick_stat () in\012    let a0 = Gc.allocated_bytes () in\012    let v = try f 0 with e -> dtp_obs_span_emit name cat None t0 s0 a0 false; raise e in\012    dtp_obs_span_emit name cat None t0 s0 a0 true;\012    v\012  end\012\012let dtp_obs_span_lab (name : string) (cat : string) (label : string) (f : int -> 'a) : 'a =\012  if not (dtp_obs_on ()) then f 0\012  else begin\012    let t0 = dtp_timeUs () in\012    let s0 = Gc.quick_stat () in\012    let a0 = Gc.allocated_bytes () in\012    let v = try f 0 with e -> dtp_obs_span_emit name cat (Some label) t0 s0 a0 false; raise e in\012    dtp_obs_span_emit name cat (Some label) t0 s0 a0 true;\012    v\012  end\012\012let dtp_obs_open_spans : (int, string * string * int * Gc.stat * float) Hashtbl.t =\012  Hashtbl.create 64\012\012let dtp_obs_span_seq = ref 0\012\012let dtp_obs_span_begin (name : string) (cat : string) : int =\012  if not (dtp_obs_on ()) then 0\012  else begin\012    incr dtp_obs_span_seq;\012    let id = !dtp_obs_span_seq in\012    Hashtbl.replace dtp_obs_open_spans id\012      (name, cat, dtp_timeUs (), Gc.quick_stat (), Gc.allocated_bytes ());\012    id\012  end\012\012let dtp_obs_span_end (id : int) : int =\012  if id = 0 then 0\012  else match Hashtbl.find_opt dtp_obs_open_spans id with\012    | None -> 0\012    | Some (name, cat, t0, s0, a0) ->\012      Hashtbl.remove dtp_obs_open_spans id;\012      dtp_obs_span_emit name cat None t0 s0 a0 true;\012      0\012\012let dtp_obs_mark_like (ph : string) (name : string) (cat : string) (kv : (Buffer.t -> unit) option) =\012  let b = Buffer.create 160 in\012  dtp_obs_hdr b ph name (dtp_timeUs ());\012  Buffer.add_char b dtp_obs_comma;\012  dtp_obs_key b \"cat\";\012  dtp_obs_str b cat;\012  (match kv with\012   | None -> ()\012   | Some put ->\012     Buffer.add_char b dtp_obs_comma;\012     dtp_obs_key b \"args\";\012     Buffer.add_char b dtp_obs_lb;\012     put b;\012     Buffer.add_char b dtp_obs_rb);\012  Buffer.add_char b dtp_obs_rb;\012  Buffer.add_char b dtp_obs_nl;\012  ignore (dtp_obs_emit (Buffer.contents b));\012  0\012\012let dtp_obs_counter (name : string) (v : int) : int =\012  if not (dtp_obs_on ()) then 0\012  else dtp_obs_mark_like \"C\" name \"vuna.counter\"\012    (Some (fun b -> dtp_obs_key b \"value\"; dtp_obs_int b v))\012\012let dtp_obs_mark (name : string) : int =\012  if not (dtp_obs_on ()) then 0\012  else dtp_obs_mark_like \"i\" name \"vuna.mark\" None\012\012let dtp_obs_emit_mem_metrics () =\012  if not (dtp_obs_on ()) then 0\012  else begin\012    dtp_obs_metrics_done := true;\012    match dtp_obs_read_status () with\012    | Some (rss, peak) ->\012      ignore (dtp_obs_counter \"vuna.counter.mem.rss_bytes\" rss);\012      ignore (dtp_obs_counter \"vuna.counter.mem.peak_rss_bytes\" peak);\012      0\012    | None -> dtp_obs_mark \"vuna.mark.mem.rss.unavailable\"\012  end\012\012let dtp_obs_cap = 8192\012\012(* Reservoir (Algorithm R): keep a uniform sample of the whole run instead of\012   its first 8192 samples. Integer-only and allocation-free, so it is safe in\012   memprof callbacks and signal handlers. Each domain owns its ring and its\012   random state, so concurrent handlers never share mutable state. *)\012\012type dtp_obs_ring = {\012  dtp_ring_slots : Printexc.raw_backtrace option array;\012  mutable dtp_ring_n : int;\012  mutable dtp_ring_seen : int;\012  mutable dtp_ring_rand : int;\012  dtp_ring_domain : int;\012}\012\012let dtp_obs_ring_make (seed : int) (domain : int) =\012  { dtp_ring_slots = Array.make dtp_obs_cap None;\012    dtp_ring_n = 0;\012    dtp_ring_seen = 0;\012    dtp_ring_rand = seed;\012    dtp_ring_domain = domain }\012\012let dtp_obs_rand (r : dtp_obs_ring) =\012  let x = r.dtp_ring_rand in\012  let x = (x lxor (x lsl 13)) land max_int in\012  let x = (x lxor (x lsr 7)) land max_int in\012  let x = (x lxor (x lsl 17)) land max_int in\012  r.dtp_ring_rand <- x;\012  x\012\012let dtp_obs_ring_add (r : dtp_obs_ring) (bt : Printexc.raw_backtrace) =\012  r.dtp_ring_seen <- r.dtp_ring_seen + 1;\012  if r.dtp_ring_n < dtp_obs_cap then begin\012    r.dtp_ring_slots.(r.dtp_ring_n) <- Some bt;\012    r.dtp_ring_n <- r.dtp_ring_n + 1\012  end else begin\012    let j = dtp_obs_rand r mod r.dtp_ring_seen in\012    if j < dtp_obs_cap then r.dtp_ring_slots.(j) <- Some bt\012  end\012\012let dtp_obs_ring_reset (r : dtp_obs_ring) =\012  for i = 0 to r.dtp_ring_n - 1 do r.dtp_ring_slots.(i) <- None done;\012  r.dtp_ring_n <- 0;\012  r.dtp_ring_seen <- 0\012\012type dtp_obs_dom = {\012  dtp_dom_cpu : dtp_obs_ring;\012  dtp_dom_mem : dtp_obs_ring;\012}\012\012type dtp_obs_dom_cell = {\012  dtp_cell_dom : dtp_obs_dom;\012  dtp_cell_next : dtp_obs_dom_cell option;\012}\012\012let dtp_obs_doms : dtp_obs_dom_cell option Atomic.t = Atomic.make None\012\012let dtp_obs_register_dom (d : dtp_obs_dom) =\012  let rec go () =\012    let old = Atomic.get dtp_obs_doms in\012    let cell = { dtp_cell_dom = d; dtp_cell_next = old } in\012    if Atomic.compare_and_set dtp_obs_doms old (Some cell) then () else go ()\012  in\012  go ()\012\012let dtp_obs_self_index () =\012  try Domain.self_index () with _ -> 0\012\012let dtp_obs_new_dom () =\012  let idx = dtp_obs_self_index () in\012  let seed = 0x2545F4914F6CDD1D lxor (idx * 2654435761) in\012  let d =\012    { dtp_dom_cpu = dtp_obs_ring_make seed idx;\012      dtp_dom_mem = dtp_obs_ring_make (seed lxor 0x5DEECE66D) idx }\012  in\012  dtp_obs_register_dom d;\012  d\012\012(* Signal handlers must not touch Domain.DLS: on a freshly spawned domain the\012   lazy DLS initializer can grow the domain-local table from signal context\012   (camlStdlib__Domain.maybe_grow), which is not reentrant and segfaults. Look\012   the ring up by domain index in the registered list instead; a missing ring\012   is created once, then lookups are allocation-free. *)\012let rec dtp_obs_find_dom (idx : int) (cell : dtp_obs_dom_cell option) =\012  match cell with\012  | None -> None\012  | Some c ->\012    if c.dtp_cell_dom.dtp_dom_cpu.dtp_ring_domain = idx then Some c.dtp_cell_dom\012    else dtp_obs_find_dom idx c.dtp_cell_next\012\012let dtp_obs_dom_of_self () =\012  let idx = dtp_obs_self_index () in\012  match dtp_obs_find_dom idx (Atomic.get dtp_obs_doms) with\012  | Some d -> d\012  | None -> dtp_obs_new_dom ()\012\012let dtp_obs_reset_doms () =\012  let rec go cell =\012    match cell with\012    | None -> ()\012    | Some c ->\012      dtp_obs_ring_reset c.dtp_cell_dom.dtp_dom_cpu;\012      dtp_obs_ring_reset c.dtp_cell_dom.dtp_dom_mem;\012      go c.dtp_cell_next\012  in\012  go (Atomic.get dtp_obs_doms)\012\012let dtp_obs_seen (pick : dtp_obs_dom -> dtp_obs_ring) =\012  let rec go cell acc =\012    match cell with\012    | None -> acc\012    | Some c -> go c.dtp_cell_next (acc + (pick c.dtp_cell_dom).dtp_ring_seen)\012  in\012  go (Atomic.get dtp_obs_doms) 0\012\012let dtp_obs_cpu_on : bool Atomic.t = Atomic.make false\012\012let dtp_obs_cpu_tick (_ : int) =\012  if Atomic.get dtp_obs_cpu_on then begin\012    let d = dtp_obs_dom_of_self () in\012    dtp_obs_ring_add d.dtp_dom_cpu (Printexc.get_callstack 32)\012  end\012\012let dtp_obs_frames b (bt : Printexc.raw_backtrace) =\012  let slots = match Printexc.backtrace_slots bt with None -> [||] | Some s -> s in\012  Buffer.add_char b dtp_obs_ls;\012  let first = ref true in\012  Array.iter\012    (fun slot ->\012      let nm = match Printexc.Slot.name slot with Some n -> n | None -> \"\" in\012      let loc =\012        match Printexc.Slot.location slot with\012        | Some l -> Printf.sprintf \"%s:%d\" l.filename l.line_number\012        | None -> \"\"\012      in\012      if !first then first := false else Buffer.add_char b dtp_obs_comma;\012      dtp_obs_str b (if loc = \"\" then nm else nm ^ \"@\" ^ loc))\012    slots;\012  Buffer.add_char b dtp_obs_rs\012\012let dtp_obs_mem_run : Gc.Memprof.t option ref = ref None\012\012let dtp_obs_mem_add (bt : Printexc.raw_backtrace) =\012  let d = dtp_obs_dom_of_self () in\012  dtp_obs_ring_add d.dtp_dom_mem bt\012\012let dtp_obs_tracker : (unit, unit) Gc.Memprof.tracker =\012  { alloc_minor =\012      (fun (i : Gc.Memprof.allocation) -> dtp_obs_mem_add i.callstack; (None : unit option));\012    alloc_major =\012      (fun (i : Gc.Memprof.allocation) -> dtp_obs_mem_add i.callstack; (None : unit option));\012    promote = (fun () -> None);\012    dealloc_minor = (fun () -> ());\012    dealloc_major = (fun () -> ()) }\012\012let dtp_obs_emit_ring (name : string) (ring : dtp_obs_ring) =\012  for i = 0 to ring.dtp_ring_n - 1 do\012    match ring.dtp_ring_slots.(i) with\012    | None -> ()\012    | Some bt ->\012      let b = Buffer.create 256 in\012      dtp_obs_hdr b \"i\" name (dtp_timeUs ());\012      Buffer.add_char b dtp_obs_comma;\012      dtp_obs_key b \"cat\";\012      dtp_obs_str b \"vuna.sample\";\012      Buffer.add_char b dtp_obs_comma;\012      dtp_obs_key b \"args\";\012      Buffer.add_char b dtp_obs_lb;\012      dtp_obs_key b \"stack\";\012      dtp_obs_frames b bt;\012      Buffer.add_char b dtp_obs_comma;\012      dtp_obs_key b \"domain\";\012      dtp_obs_int b ring.dtp_ring_domain;\012      Buffer.add_char b dtp_obs_rb;\012      Buffer.add_char b dtp_obs_rb;\012      Buffer.add_char b dtp_obs_nl;\012      ignore (dtp_obs_emit (Buffer.contents b))\012  done\012\012let dtp_obs_emit_samples (name : string) (pick : dtp_obs_dom -> dtp_obs_ring) =\012  let rec go cell =\012    match cell with\012    | None -> ()\012    | Some c -> dtp_obs_emit_ring name (pick c.dtp_cell_dom); go c.dtp_cell_next\012  in\012  go (Atomic.get dtp_obs_doms)\012\012let dtp_obs_sample_start (mode : string) (interval_us : int) : int =\012  if not (dtp_obs_on ()) then 0\012  else begin\012    ignore (dtp_obs_dom_of_self ());\012    dtp_obs_reset_doms ();\012    dtp_obs_metrics_done := false;\012    (* `mode` \344\270\272\347\251\272\344\270\262\346\227\266\346\214\211 `VUNA_OBS_SAMPLE`\357\274\210env\357\274\211\345\217\226\347\274\272\347\234\201\357\274\210`cpu`\357\274\211\357\274\233\350\277\231\346\240\267 `vuna dev obs run\012       --sample both` \347\232\204 env \346\263\250\345\205\245\350\203\275\347\224\237\346\225\210\357\274\214\350\200\214\345\272\223\345\261\202\350\260\203\347\224\250\346\200\273\346\230\257\346\230\276\345\274\217\347\273\231 mode\343\200\202 *)\012    let mode2 =\012      if mode <> \"\" then mode\012      else match Sys.getenv_opt \"VUNA_OBS_SAMPLE\" with\012        | Some m when m <> \"\" -> m\012        | _ -> \"cpu\"\012    in\012    let iv2 =\012      if interval_us > 0 then interval_us\012      else\012        match int_of_string_opt (match Sys.getenv_opt \"VUNA_OBS_INTERVAL\" with Some v -> v | None -> \"\") with\012        | Some v when v > 0 -> v\012        | _ -> 1000\012    in\012    let want_cpu = mode2 = \"cpu\" || mode2 = \"both\" in\012    let want_mem = mode2 = \"mem\" || mode2 = \"both\" in\012    (if want_cpu then\012       try\012         Sys.set_signal Sys.sigprof (Sys.Signal_handle dtp_obs_cpu_tick);\012         ignore\012           (Unix.setitimer Unix.ITIMER_PROF\012              { Unix.it_interval = float_of_int iv2 /. 1000000.0;\012                it_value = float_of_int iv2 /. 1000000.0 });\012         Atomic.set dtp_obs_cpu_on true\012       with _ -> Atomic.set dtp_obs_cpu_on false);\012    (if want_mem then\012       try\012         dtp_obs_mem_run :=\012           Some (Gc.Memprof.start ~sampling_rate:1e-4 ~callstack_size:16 dtp_obs_tracker)\012       with _ -> ());\012    0\012  end\012\012let dtp_obs_sample_stop (_ : int) : int =\012  if not (dtp_obs_on ()) then 0\012  else begin\012    Atomic.set dtp_obs_cpu_on false;\012    (try\012       ignore (Unix.setitimer Unix.ITIMER_PROF { Unix.it_interval = 0.0; it_value = 0.0 })\012     with _ -> ());\012    (try (match !dtp_obs_mem_run with Some _ -> Gc.Memprof.stop () | None -> ()) with _ -> ());\012    dtp_obs_mem_run := None;\012    let cpu_seen = dtp_obs_seen (fun d -> d.dtp_dom_cpu) in\012    let mem_seen = dtp_obs_seen (fun d -> d.dtp_dom_mem) in\012    dtp_obs_emit_samples \"vuna.sample.cpu\" (fun d -> d.dtp_dom_cpu);\012    dtp_obs_emit_samples \"vuna.sample.mem\" (fun d -> d.dtp_dom_mem);\012    ignore (dtp_obs_counter \"vuna.counter.sample.cpu\" cpu_seen);\012    ignore (dtp_obs_counter \"vuna.counter.sample.mem\" mem_seen);\012    ignore (dtp_obs_emit_mem_metrics ());\012    dtp_obs_flush ()\012  end\012\012let dtp_obs_final_metrics () =\012  if dtp_obs_on () && !dtp_obs_started && not !dtp_obs_metrics_done then\012    ignore (dtp_obs_emit_mem_metrics ())\012\012let () = at_exit dtp_obs_final_metrics\012"
.Llit_46:
  .quad 1
  .ascii "+"
.Llit_47:
  .quad 1
  .ascii "("
.Llit_48:
  .quad 3
  .ascii " + "
.Llit_49:
  .quad 1
  .ascii ")"
.Llit_50:
  .quad 1
  .ascii "-"
.Llit_51:
  .quad 3
  .ascii " - "
.Llit_52:
  .quad 1
  .ascii "*"
.Llit_53:
  .quad 3
  .ascii " * "
.Llit_54:
  .quad 1
  .ascii "/"
.Llit_55:
  .quad 4
  .ascii "(if "
.Llit_56:
  .quad 43
  .ascii " = 0 then failwith \"division by zero\" else "
.Llit_57:
  .quad 3
  .ascii " / "
.Llit_58:
  .quad 2
  .ascii "&&"
.Llit_59:
  .quad 4
  .ascii " && "
.Llit_60:
  .quad 2
  .ascii "||"
.Llit_61:
  .quad 4
  .ascii " || "
.Llit_62:
  .quad 6
  .ascii "bitAnd"
.Llit_63:
  .quad 6
  .ascii " land "
.Llit_64:
  .quad 5
  .ascii "bitOr"
.Llit_65:
  .quad 5
  .ascii " lor "
.Llit_66:
  .quad 6
  .ascii "bitXor"
.Llit_67:
  .quad 6
  .ascii " lxor "
.Llit_68:
  .quad 6
  .ascii "bitNot"
.Llit_69:
  .quad 6
  .ascii "(lnot "
.Llit_70:
  .quad 6
  .ascii "bitShl"
.Llit_71:
  .quad 8
  .ascii " < 0 || "
.Llit_72:
  .quad 19
  .ascii " >= 63 then 0 else "
.Llit_73:
  .quad 5
  .ascii " lsl "
.Llit_74:
  .quad 6
  .ascii "bitShr"
.Llit_75:
  .quad 5
  .ascii " lsr "
.Llit_76:
  .quad 9
  .ascii "strLength"
.Llit_77:
  .quad 15
  .ascii "(String.length "
.Llit_78:
  .quad 5
  .ascii "strAt"
.Llit_79:
  .quad 9
  .ascii "(let b = "
.Llit_80:
  .quad 12
  .ascii " in let k = "
.Llit_81:
  .quad 84
  .ascii " in if k < 0 || k >= String.length b then -1 else Char.code (String.unsafe_get b k))"
.Llit_82:
  .quad 10
  .ascii "strFromInt"
.Llit_83:
  .quad 15
  .ascii "(string_of_int "
.Llit_84:
  .quad 8
  .ascii "effectId"
.Llit_85:
  .quad 14
  .ascii "(dtp_effectId "
.Llit_86:
  .quad 2
  .ascii "++"
.Llit_87:
  .quad 3
  .ascii " ^ "
.Llit_88:
  .quad 9
  .ascii "bi_eq_int"
.Llit_89:
  .quad 3
  .ascii " = "
.Llit_90:
  .quad 10
  .ascii "bi_neq_int"
.Llit_91:
  .quad 4
  .ascii " <> "
.Llit_92:
  .quad 9
  .ascii "bi_eq_str"
.Llit_93:
  .quad 10
  .ascii "bi_neq_str"
.Llit_94:
  .quad 9
  .ascii "bi_lt_int"
.Llit_95:
  .quad 3
  .ascii " < "
.Llit_96:
  .quad 9
  .ascii "bi_le_int"
.Llit_97:
  .quad 4
  .ascii " <= "
.Llit_98:
  .quad 9
  .ascii "bi_gt_int"
.Llit_99:
  .quad 3
  .ascii " > "
.Llit_100:
  .quad 9
  .ascii "bi_ge_int"
.Llit_101:
  .quad 4
  .ascii " >= "
.Llit_102:
  .quad 9
  .ascii "bi_lt_str"
.Llit_103:
  .quad 9
  .ascii "bi_le_str"
.Llit_104:
  .quad 9
  .ascii "bi_gt_str"
.Llit_105:
  .quad 9
  .ascii "bi_ge_str"
.Llit_106:
  .quad 10
  .ascii "bi_lt_bool"
.Llit_107:
  .quad 9
  .ascii "(compare "
.Llit_108:
  .quad 1
  .ascii " "
.Llit_109:
  .quad 5
  .ascii " < 0)"
.Llit_110:
  .quad 10
  .ascii "bi_le_bool"
.Llit_111:
  .quad 6
  .ascii " <= 0)"
.Llit_112:
  .quad 10
  .ascii "bi_gt_bool"
.Llit_113:
  .quad 5
  .ascii " > 0)"
.Llit_114:
  .quad 10
  .ascii "bi_ge_bool"
.Llit_115:
  .quad 6
  .ascii " >= 0)"
.Llit_116:
  .quad 12
  .ascii "bi_add_float"
.Llit_117:
  .quad 4
  .ascii " +. "
.Llit_118:
  .quad 12
  .ascii "bi_sub_float"
.Llit_119:
  .quad 4
  .ascii " -. "
.Llit_120:
  .quad 12
  .ascii "bi_mul_float"
.Llit_121:
  .quad 4
  .ascii " *. "
.Llit_122:
  .quad 12
  .ascii "bi_div_float"
.Llit_123:
  .quad 4
  .ascii " /. "
.Llit_124:
  .quad 11
  .ascii "bi_eq_float"
.Llit_125:
  .quad 12
  .ascii "bi_neq_float"
.Llit_126:
  .quad 11
  .ascii "bi_lt_float"
.Llit_127:
  .quad 11
  .ascii "bi_le_float"
.Llit_128:
  .quad 11
  .ascii "bi_gt_float"
.Llit_129:
  .quad 11
  .ascii "bi_ge_float"
.Llit_130:
  .quad 8
  .ascii "natToInt"
.Llit_131:
  .quad 10
  .ascii "natFromInt"
.Llit_132:
  .quad 15
  .ascii "(bi_natFromInt "
.Llit_133:
  .quad 6
  .ascii "natAdd"
.Llit_134:
  .quad 11
  .ascii "(bi_natAdd "
.Llit_135:
  .quad 6
  .ascii "natSub"
.Llit_136:
  .quad 11
  .ascii "(bi_natSub "
.Llit_137:
  .quad 6
  .ascii "natMul"
.Llit_138:
  .quad 11
  .ascii "(bi_natMul "
.Llit_139:
  .quad 6
  .ascii "natDiv"
.Llit_140:
  .quad 11
  .ascii "(bi_natDiv "
.Llit_141:
  .quad 119
  .ascii "let dt_def_locs_raw_ref : string ref = ref \"\"\012let dt_set_locs_raw (raw : string) : unit =\012  dt_def_locs_raw_ref := raw\012"
.Llit_142:
  .quad 25
  .ascii "let dt_def_locs_raw = \"\"\012"
.Llit_143:
  .quad 22
  .ascii "let dt_def_locs_raw = "
.Llit_144:
  .quad 1
  .ascii "\012"
.Llit_145:
  .quad 54
  .ascii "let () = Vuna_runtime.dt_set_locs_raw dt_def_locs_raw\012"
.Llit_146:
  .quad 87
  .ascii "\012let dtp_unpack (s : string) =\012  let rec go i acc = if i < 0 then acc else go (i - 1) ("
.Llit_147:
  .quad 73
  .ascii " (Char.code (String.unsafe_get s i), acc)) in\012  go (String.length s - 1) "
.Llit_148:
  .quad 52
  .ascii "\012let dtp_pack xs =\012  let rec len n l = match l with "
.Llit_149:
  .quad 8
  .ascii " -> n | "
.Llit_150:
  .quad 111
  .ascii " (_, rest) -> len (n + 1) rest in\012  let buf = Bytes.create (len 0 xs) in\012  let rec go i l = match l with\012    | "
.Llit_151:
  .quad 13
  .ascii " -> ()\012    | "
.Llit_152:
  .quad 163
  .ascii " (x, rest) -> Bytes.unsafe_set buf i (Char.chr x); go (i + 1) rest\012  in\012  (go 0 xs; Bytes.unsafe_to_string buf)\012\012let dtp_listOf xs = List.fold_right (fun x acc -> "
.Llit_153:
  .quad 14
  .ascii " (x, acc)) xs "
.Llit_154:
  .quad 52
  .ascii "\012let dtp_ocamlOf xs =\012  let rec go l = match l with "
.Llit_155:
  .quad 9
  .ascii " -> [] | "
.Llit_156:
  .quad 98
  .ascii " (x, rest) -> x :: go rest in\012  go xs\012\012let dtp_concatMany xs =\012  let rec len acc l = match l with "
.Llit_157:
  .quad 10
  .ascii " -> acc | "
.Llit_158:
  .quad 143
  .ascii " (x, rest) -> len (acc + String.length x) rest in\012  let n = len 0 xs in\012  let buf = Bytes.create n in\012  let rec put off l = match l with\012    | "
.Llit_159:
  .quad 1652
  .ascii " (x, rest) ->\012      let k = String.length x in\012      Bytes.blit_string x 0 buf off k;\012      put (off + k) rest\012  in\012  (put 0 xs; Bytes.unsafe_to_string buf)\012\012let dtp_substTemplate tmpl xs =\012  let args = Array.of_list (dtp_ocamlOf xs) in\012  let n = String.length tmpl and na = Array.length args in\012  let rec scan_len i acc =\012    if i >= n then acc\012    else if tmpl.[i] = '<' then begin\012      let j = ref (i + 1) and k = ref 0 in\012      while !j < n && tmpl.[!j] >= '0' && tmpl.[!j] <= '9' do\012        k := !k * 10 + (Char.code tmpl.[!j] - 48); incr j\012      done;\012      if !j < n && tmpl.[!j] = '>' && !j > i + 1 then\012        if !k < na then scan_len (!j + 1) (acc + String.length args.(!k))\012        else scan_len (!j + 1) (acc + (!j - i + 1))\012      else scan_len (i + 1) (acc + 1)\012    end else scan_len (i + 1) (acc + 1)\012  in\012  let out = Bytes.create (scan_len 0 0) in\012  let rec fill i o =\012    if i >= n then o\012    else if tmpl.[i] = '<' then begin\012      let j = ref (i + 1) and k = ref 0 in\012      while !j < n && tmpl.[!j] >= '0' && tmpl.[!j] <= '9' do\012        k := !k * 10 + (Char.code tmpl.[!j] - 48); incr j\012      done;\012      if !j < n && tmpl.[!j] = '>' && !j > i + 1 then\012        if !k < na then begin\012          let s = args.(!k) in\012          Bytes.blit_string s 0 out o (String.length s);\012          fill (!j + 1) (o + String.length s)\012        end else begin\012          let l = !j - i + 1 in\012          Bytes.blit_string tmpl i out o l;\012          fill (!j + 1) (o + l)\012        end\012      else (Bytes.set out o '<'; fill (i + 1) (o + 1))\012    end else (Bytes.set out o tmpl.[i]; fill (i + 1) (o + 1))\012  in\012  let m = fill 0 0 in\012  Bytes.sub_string out 0 m\012"
.Llit_160:
  .quad 1
  .ascii "."
.Llit_161:
  .quad 1
  .ascii ":"
.Llit_162:
  .quad 6
  .ascii "dtio_0"
.Llit_163:
  .quad 6
  .ascii "dtio_1"
.Llit_164:
  .quad 6
  .ascii "dtio_2"
.Llit_165:
  .quad 6
  .ascii "dtio_3"
.Llit_166:
  .quad 20
  .ascii "(Obj.repr (fun (_ : "
.Llit_167:
  .quad 5
  .ascii ") -> "
.Llit_168:
  .quad 2
  .ascii "))"
.Llit_169:
  .quad 5
  .ascii "(fun "
.Llit_170:
  .quad 23
  .ascii " -> Obj.repr (fun (_ : "
.Llit_171:
  .quad 4
  .ascii "try "
.Llit_172:
  .quad 33
  .ascii " with dt_at_exn -> dt_at_reraise "
.Llit_173:
  .quad 11
  .ascii " dt_at_exn)"
.Llit_174:
  .quad 3
  .ascii "\012# "
.Llit_175:
  .quad 21
  .ascii "malformed @ir@at node"
.Llit_176:
  .quad 28
  .ascii "no inline text for builtin `"
.Llit_177:
  .quad 1
  .ascii "`"
.Llit_178:
  .quad 7
  .ascii "dtnat__"
.Llit_179:
  .quad 28
  .ascii "Eff case binder must be kept"
.Llit_180:
  .quad 9
  .ascii "Obj.obj ("
.Llit_181:
  .quad 41
  .ascii "Eff case arm must have exactly one binder"
.Llit_182:
  .quad 49
  .ascii "unboxed case arm has more than one runtime binder"
.Llit_183:
  .quad 39
  .ascii "OCaml backend received machine symbol `"
.Llit_184:
  .quad 11
  .ascii "(Obj.repr ("
.Llit_185:
  .quad 40
  .ascii "Eff thunk must have exactly one argument"
.Llit_186:
  .quad 8
  .ascii "record `"
.Llit_187:
  .quad 45
  .ascii "` constructed with the wrong number of fields"
.Llit_188:
  .quad 5
  .ascii " = 0)"
.Llit_189:
  .quad 34
  .ascii "(failwith \"DT: impossible branch\")"
.Llit_190:
  .quad 5
  .ascii " - 1)"
.Llit_191:
  .quad 48
  .ascii "Nat case arm has a binder but no runtime binding"
.Llit_192:
  .quad 45
  .ascii "Nat case arm has more than one runtime binder"
.Llit_193:
  .quad 24
  .ascii "let[@tail_mod_cons] rec "
.Llit_194:
  .quad 8
  .ascii "let rec "
.Llit_195:
  .quad 4
  .ascii "let "
.Llit_196:
  .quad 2
  .ascii "# "
.Llit_197:
  .quad 15
  .ascii "IC_AxiomRuntime"
.Llit_198:
  .quad 63
  .ascii "axiom reached runtime code generation (partition must erase it)"
.Llit_199:
  .quad 5
  .ascii "(try "
.Llit_200:
  .quad 61
  .ascii " with e -> dt_report_exn e (dt_get_raw_backtrace ()); exit 2)"
.Llit_201:
  .quad 9
  .ascii "external "
.Llit_202:
  .quad 3
  .ascii " : "
.Llit_203:
  .quad 4
  .ascii "and "
.Llit_204:
  .quad 44
  .ascii "\012let () =\012  dt_record_backtrace true;\012  try "
.Llit_205:
  .quad 63
  .ascii "\012  with e -> dt_report_exn e (dt_get_raw_backtrace ()); exit 2\012"
.Llit_206:
  .quad 15
  .ascii "print_endline ("
.Llit_207:
  .quad 2
  .ascii " ("
.Llit_208:
  .quad 8
  .ascii "ignore ("
.Llit_209:
  .quad 27
  .ascii "action entry has no runMain"
.Llit_210:
  .quad 26
  .ascii "dtp_sched_main (fun () -> "
.section .text
.globl vuna_Vuna_x46_Target_x46_Ocaml_x46_Term_x46_dtRuntime
vuna_Vuna_x46_Target_x46_Ocaml_x46_Term_x46_dtRuntime:
  lea rax, [rip + .Llit_0]
  ret
.globl vuna_Vuna_x46_Target_x46_Ocaml_x46_Term_x46_dtEffRuntimeHead
vuna_Vuna_x46_Target_x46_Ocaml_x46_Term_x46_dtEffRuntimeHead:
  lea rax, [rip + .Llit_1]
  ret
.globl vuna_Vuna_x46_Target_x46_Ocaml_x46_Term_x46_dtEffRuntimeFull
vuna_Vuna_x46_Target_x46_Ocaml_x46_Term_x46_dtEffRuntimeFull:
  lea rax, [rip + .Llit_2]
  ret
.globl vuna_Vuna_x46_Target_x46_Ocaml_x46_Term_x46_dtEffScopedRuntime
vuna_Vuna_x46_Target_x46_Ocaml_x46_Term_x46_dtEffScopedRuntime:
  lea rax, [rip + .Llit_3]
  ret
.globl vuna_Vuna_x46_Target_x46_Ocaml_x46_Term_x46_dtEffBracketRuntime
vuna_Vuna_x46_Target_x46_Ocaml_x46_Term_x46_dtEffBracketRuntime:
  lea rax, [rip + .Llit_4]
  ret
.globl vuna_Vuna_x46_Target_x46_Ocaml_x46_Term_x46_dtEffRuntimeTail
vuna_Vuna_x46_Target_x46_Ocaml_x46_Term_x46_dtEffRuntimeTail:
  lea rax, [rip + .Llit_5]
  ret
.globl vuna_Vuna_x46_Target_x46_Ocaml_x46_Term_x46_dtPrimRuntime
vuna_Vuna_x46_Target_x46_Ocaml_x46_Term_x46_dtPrimRuntime:
  lea rax, [rip + .Llit_6]
  ret
.globl vuna_Vuna_x46_Target_x46_Ocaml_x46_Term_x46_dtStrHelperNames
vuna_Vuna_x46_Target_x46_Ocaml_x46_Term_x46_dtStrHelperNames:
  push rbp
  mov rbp, rsp
  sub rsp, 192
  mov qword ptr [rbp-8], 0
  lea rax, [rip + .Llit_7]
  mov qword ptr [rbp-16], rax
  lea rax, [rip + .Llit_8]
  mov qword ptr [rbp-24], rax
  lea rax, [rip + .Llit_9]
  mov qword ptr [rbp-32], rax
  lea rax, [rip + .Llit_10]
  mov qword ptr [rbp-40], rax
  lea rax, [rip + .Llit_11]
  mov qword ptr [rbp-48], rax
  lea rax, [rip + .Llit_12]
  mov qword ptr [rbp-56], rax
  lea rax, [rip + .Llit_13]
  mov qword ptr [rbp-64], rax
  call rt_alloc16
  mov qword ptr [rbp-72], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov qword ptr [rbp-80], rdx
  call rt_alloc32
  mov qword ptr [rbp-88], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-64]
  mov rdx, [rbp-88]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-80]
  mov rdx, [rbp-88]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-96], rdx
  call rt_alloc32
  mov qword ptr [rbp-104], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-56]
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
  mov rax, [rbp-48]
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
  mov rax, [rbp-40]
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
  mov rax, [rbp-32]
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
  mov rax, [rbp-24]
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
  mov rax, [rbp-16]
  mov rdx, [rbp-184]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-176]
  mov rdx, [rbp-184]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Target_x46_Ocaml_x46_Term_x46_dtArrHelperNames
vuna_Vuna_x46_Target_x46_Ocaml_x46_Term_x46_dtArrHelperNames:
  push rbp
  mov rbp, rsp
  sub rsp, 256
  mov qword ptr [rbp-8], 0
  lea rax, [rip + .Llit_14]
  mov qword ptr [rbp-16], rax
  lea rax, [rip + .Llit_15]
  mov qword ptr [rbp-24], rax
  lea rax, [rip + .Llit_16]
  mov qword ptr [rbp-32], rax
  lea rax, [rip + .Llit_17]
  mov qword ptr [rbp-40], rax
  lea rax, [rip + .Llit_18]
  mov qword ptr [rbp-48], rax
  lea rax, [rip + .Llit_19]
  mov qword ptr [rbp-56], rax
  lea rax, [rip + .Llit_20]
  mov qword ptr [rbp-64], rax
  lea rax, [rip + .Llit_21]
  mov qword ptr [rbp-72], rax
  lea rax, [rip + .Llit_22]
  mov qword ptr [rbp-80], rax
  lea rax, [rip + .Llit_23]
  mov qword ptr [rbp-88], rax
  call rt_alloc16
  mov qword ptr [rbp-96], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov qword ptr [rbp-104], rdx
  call rt_alloc32
  mov qword ptr [rbp-112], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-88]
  mov rdx, [rbp-112]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-104]
  mov rdx, [rbp-112]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-120], rdx
  call rt_alloc32
  mov qword ptr [rbp-128], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-80]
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
  mov rax, [rbp-72]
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
  mov rax, [rbp-64]
  mov rdx, [rbp-160]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-152]
  mov rdx, [rbp-160]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-168], rdx
  call rt_alloc32
  mov qword ptr [rbp-176], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-56]
  mov rdx, [rbp-176]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-168]
  mov rdx, [rbp-176]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-184], rdx
  call rt_alloc32
  mov qword ptr [rbp-192], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-48]
  mov rdx, [rbp-192]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-184]
  mov rdx, [rbp-192]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-200], rdx
  call rt_alloc32
  mov qword ptr [rbp-208], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-40]
  mov rdx, [rbp-208]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-200]
  mov rdx, [rbp-208]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-216], rdx
  call rt_alloc32
  mov qword ptr [rbp-224], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-32]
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
  mov rax, [rbp-24]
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
  mov rax, [rbp-16]
  mov rdx, [rbp-256]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-248]
  mov rdx, [rbp-256]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Target_x46_Ocaml_x46_Term_x46_dtBufHelperNames
vuna_Vuna_x46_Target_x46_Ocaml_x46_Term_x46_dtBufHelperNames:
  push rbp
  mov rbp, rsp
  sub rsp, 240
  mov qword ptr [rbp-8], 0
  lea rax, [rip + .Llit_24]
  mov qword ptr [rbp-16], rax
  lea rax, [rip + .Llit_25]
  mov qword ptr [rbp-24], rax
  lea rax, [rip + .Llit_26]
  mov qword ptr [rbp-32], rax
  lea rax, [rip + .Llit_27]
  mov qword ptr [rbp-40], rax
  lea rax, [rip + .Llit_28]
  mov qword ptr [rbp-48], rax
  lea rax, [rip + .Llit_29]
  mov qword ptr [rbp-56], rax
  lea rax, [rip + .Llit_30]
  mov qword ptr [rbp-64], rax
  lea rax, [rip + .Llit_31]
  mov qword ptr [rbp-72], rax
  lea rax, [rip + .Llit_32]
  mov qword ptr [rbp-80], rax
  call rt_alloc16
  mov qword ptr [rbp-88], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov qword ptr [rbp-96], rdx
  call rt_alloc32
  mov qword ptr [rbp-104], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-80]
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
  mov rax, [rbp-72]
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
  mov rax, [rbp-64]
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
  mov qword ptr [rbp-160], rdx
  call rt_alloc32
  mov qword ptr [rbp-168], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-48]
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
  mov rax, [rbp-40]
  mov rdx, [rbp-184]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-176]
  mov rdx, [rbp-184]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-192], rdx
  call rt_alloc32
  mov qword ptr [rbp-200], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-32]
  mov rdx, [rbp-200]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-192]
  mov rdx, [rbp-200]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-208], rdx
  call rt_alloc32
  mov qword ptr [rbp-216], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-24]
  mov rdx, [rbp-216]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-208]
  mov rdx, [rbp-216]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-224], rdx
  call rt_alloc32
  mov qword ptr [rbp-232], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-16]
  mov rdx, [rbp-232]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-224]
  mov rdx, [rbp-232]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Target_x46_Ocaml_x46_Term_x46_dtArrRuntime
vuna_Vuna_x46_Target_x46_Ocaml_x46_Term_x46_dtArrRuntime:
  lea rax, [rip + .Llit_33]
  ret
.globl vuna_Vuna_x46_Target_x46_Ocaml_x46_Term_x46_dtBufRuntime
vuna_Vuna_x46_Target_x46_Ocaml_x46_Term_x46_dtBufRuntime:
  lea rax, [rip + .Llit_34]
  ret
.globl vuna_Vuna_x46_Target_x46_Ocaml_x46_Term_x46_dtStrRuntime
vuna_Vuna_x46_Target_x46_Ocaml_x46_Term_x46_dtStrRuntime:
  lea rax, [rip + .Llit_35]
  ret
.globl vuna_Vuna_x46_Target_x46_Ocaml_x46_Term_x46_dtSchedRuntime
vuna_Vuna_x46_Target_x46_Ocaml_x46_Term_x46_dtSchedRuntime:
  lea rax, [rip + .Llit_36]
  ret
.globl vuna_Vuna_x46_Target_x46_Ocaml_x46_Term_x46_dtThreadRuntime
vuna_Vuna_x46_Target_x46_Ocaml_x46_Term_x46_dtThreadRuntime:
  lea rax, [rip + .Llit_37]
  ret
.globl vuna_Vuna_x46_Target_x46_Ocaml_x46_Term_x46_dtHostRuntime
vuna_Vuna_x46_Target_x46_Ocaml_x46_Term_x46_dtHostRuntime:
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  lea rax, [rip + .Llit_38]
  mov qword ptr [rbp-16], rax
  mov rax, [rip + rt_caf_Vuna_x46_Target_x46_Ocaml_x46_Term_x46_dtThreadRuntime]
  mov qword ptr [rbp-24], rax
  mov rdi, [rbp-16]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp rt_str_concat
.globl vuna_Vuna_x46_Target_x46_Ocaml_x46_Term_x46_dtReporterRuntimeWith
vuna_Vuna_x46_Target_x46_Ocaml_x46_Term_x46_dtReporterRuntimeWith:
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L0:
  lea rax, [rip + .Llit_39]
  mov qword ptr [rbp-24], rax
  mov rax, [rbp-16]
  test rax, rax
  je .L1
  lea rax, [rip + .Llit_40]
  jmp .L2
  .L1:
  lea rax, [rip + .Llit_41]
  .L2:
  mov rsi, rax
  mov rdi, [rbp-24]
  call rt_str_concat
  mov qword ptr [rbp-24], rax
  lea rax, [rip + .Llit_42]
  mov rsi, rax
  mov rdi, [rbp-24]
  call rt_str_concat
  mov qword ptr [rbp-24], rax
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Target_x46_Ocaml_x46_Term_x46_dtFloatRuntime
vuna_Vuna_x46_Target_x46_Ocaml_x46_Term_x46_dtFloatRuntime:
  lea rax, [rip + .Llit_43]
  ret
.globl vuna_Vuna_x46_Target_x46_Ocaml_x46_Term_x46_dtLogRuntime
vuna_Vuna_x46_Target_x46_Ocaml_x46_Term_x46_dtLogRuntime:
  lea rax, [rip + .Llit_44]
  ret
.globl vuna_Vuna_x46_Target_x46_Ocaml_x46_Term_x46_dtObsRuntime
vuna_Vuna_x46_Target_x46_Ocaml_x46_Term_x46_dtObsRuntime:
  lea rax, [rip + .Llit_45]
  ret
.globl vuna_Vuna_x46_Target_x46_Ocaml_x46_Term_x46_inlineText
vuna_Vuna_x46_Target_x46_Ocaml_x46_Term_x46_inlineText:
  push rbp
  mov rbp, rsp
  sub rsp, 6848
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L3:
  mov rax, [rbp-16]
  mov qword ptr [rbp-32], rax
  lea rax, [rip + .Llit_46]
  mov qword ptr [rbp-40], rax
  mov rdi, [rbp-32]
  mov rsi, rax
  call rt_str_eq
  test rax, rax
  je .L4
  mov rax, [rbp-24]
  mov qword ptr [rbp-48], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-56], rax
  cmp qword ptr [rbp-56], 1
  jne .L6
  mov rdx, [rbp-48]
  mov rax, [rdx+8]
  mov qword ptr [rbp-64], rax
  mov rdx, [rbp-48]
  mov rax, [rdx+16]
  mov qword ptr [rbp-80], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-88], rax
  cmp qword ptr [rbp-88], 1
  jne .L8
  mov rdx, [rbp-80]
  mov rax, [rdx+8]
  mov qword ptr [rbp-96], rax
  mov rdx, [rbp-80]
  mov rdx, [rdx+16]
  mov rax, [rdx]
  mov qword ptr [rbp-120], rax
  cmp qword ptr [rbp-120], 0
  jne .L10
  lea rax, [rip + .Llit_47]
  mov qword ptr [rbp-128], rax
  mov rsi, [rbp-64]
  mov rdi, rax
  call rt_str_concat
  mov qword ptr [rbp-128], rax
  lea rax, [rip + .Llit_48]
  mov rsi, rax
  mov rdi, [rbp-128]
  call rt_str_concat
  mov qword ptr [rbp-128], rax
  mov rsi, [rbp-96]
  mov rdi, rax
  call rt_str_concat
  mov qword ptr [rbp-128], rax
  lea rax, [rip + .Llit_49]
  mov rsi, rax
  mov rdi, [rbp-128]
  call rt_str_concat
  mov qword ptr [rbp-128], rax
  mov qword ptr [rbp-136], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-144], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-136]
  mov rdx, [rbp-144]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L11
  .L10:
  call rt_alloc16
  mov qword ptr [rbp-152], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  .L11:
  jmp .L9
  .L8:
  call rt_alloc16
  mov qword ptr [rbp-160], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  .L9:
  jmp .L7
  .L6:
  call rt_alloc16
  mov qword ptr [rbp-168], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  .L7:
  jmp .L5
  .L4:
  mov rax, [rbp-16]
  mov qword ptr [rbp-176], rax
  lea rax, [rip + .Llit_50]
  mov qword ptr [rbp-184], rax
  mov rdi, [rbp-176]
  mov rsi, rax
  call rt_str_eq
  test rax, rax
  je .L12
  mov rax, [rbp-24]
  mov qword ptr [rbp-192], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-200], rax
  cmp qword ptr [rbp-200], 1
  jne .L14
  mov rdx, [rbp-192]
  mov rax, [rdx+8]
  mov qword ptr [rbp-208], rax
  mov rdx, [rbp-192]
  mov rax, [rdx+16]
  mov qword ptr [rbp-224], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-232], rax
  cmp qword ptr [rbp-232], 1
  jne .L16
  mov rdx, [rbp-224]
  mov rax, [rdx+8]
  mov qword ptr [rbp-240], rax
  mov rdx, [rbp-224]
  mov rdx, [rdx+16]
  mov rax, [rdx]
  mov qword ptr [rbp-264], rax
  cmp qword ptr [rbp-264], 0
  jne .L18
  lea rax, [rip + .Llit_47]
  mov qword ptr [rbp-272], rax
  mov rsi, [rbp-208]
  mov rdi, rax
  call rt_str_concat
  mov qword ptr [rbp-272], rax
  lea rax, [rip + .Llit_51]
  mov rsi, rax
  mov rdi, [rbp-272]
  call rt_str_concat
  mov qword ptr [rbp-272], rax
  mov rsi, [rbp-240]
  mov rdi, rax
  call rt_str_concat
  mov qword ptr [rbp-272], rax
  lea rax, [rip + .Llit_49]
  mov rsi, rax
  mov rdi, [rbp-272]
  call rt_str_concat
  mov qword ptr [rbp-272], rax
  mov qword ptr [rbp-280], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-288], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-280]
  mov rdx, [rbp-288]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L19
  .L18:
  call rt_alloc16
  mov qword ptr [rbp-296], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  .L19:
  jmp .L17
  .L16:
  call rt_alloc16
  mov qword ptr [rbp-304], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  .L17:
  jmp .L15
  .L14:
  call rt_alloc16
  mov qword ptr [rbp-312], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  .L15:
  jmp .L13
  .L12:
  mov rax, [rbp-16]
  mov qword ptr [rbp-320], rax
  lea rax, [rip + .Llit_52]
  mov qword ptr [rbp-328], rax
  mov rdi, [rbp-320]
  mov rsi, rax
  call rt_str_eq
  test rax, rax
  je .L20
  mov rax, [rbp-24]
  mov qword ptr [rbp-336], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-344], rax
  cmp qword ptr [rbp-344], 1
  jne .L22
  mov rdx, [rbp-336]
  mov rax, [rdx+8]
  mov qword ptr [rbp-352], rax
  mov rdx, [rbp-336]
  mov rax, [rdx+16]
  mov qword ptr [rbp-368], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-376], rax
  cmp qword ptr [rbp-376], 1
  jne .L24
  mov rdx, [rbp-368]
  mov rax, [rdx+8]
  mov qword ptr [rbp-384], rax
  mov rdx, [rbp-368]
  mov rdx, [rdx+16]
  mov rax, [rdx]
  mov qword ptr [rbp-408], rax
  cmp qword ptr [rbp-408], 0
  jne .L26
  lea rax, [rip + .Llit_47]
  mov qword ptr [rbp-416], rax
  mov rsi, [rbp-352]
  mov rdi, rax
  call rt_str_concat
  mov qword ptr [rbp-416], rax
  lea rax, [rip + .Llit_53]
  mov rsi, rax
  mov rdi, [rbp-416]
  call rt_str_concat
  mov qword ptr [rbp-416], rax
  mov rsi, [rbp-384]
  mov rdi, rax
  call rt_str_concat
  mov qword ptr [rbp-416], rax
  lea rax, [rip + .Llit_49]
  mov rsi, rax
  mov rdi, [rbp-416]
  call rt_str_concat
  mov qword ptr [rbp-416], rax
  mov qword ptr [rbp-424], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-432], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-424]
  mov rdx, [rbp-432]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L27
  .L26:
  call rt_alloc16
  mov qword ptr [rbp-440], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  .L27:
  jmp .L25
  .L24:
  call rt_alloc16
  mov qword ptr [rbp-448], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  .L25:
  jmp .L23
  .L22:
  call rt_alloc16
  mov qword ptr [rbp-456], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  .L23:
  jmp .L21
  .L20:
  mov rax, [rbp-16]
  mov qword ptr [rbp-464], rax
  lea rax, [rip + .Llit_54]
  mov qword ptr [rbp-472], rax
  mov rdi, [rbp-464]
  mov rsi, rax
  call rt_str_eq
  test rax, rax
  je .L28
  mov rax, [rbp-24]
  mov qword ptr [rbp-480], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-488], rax
  cmp qword ptr [rbp-488], 1
  jne .L30
  mov rdx, [rbp-480]
  mov rax, [rdx+8]
  mov qword ptr [rbp-496], rax
  mov rdx, [rbp-480]
  mov rax, [rdx+16]
  mov qword ptr [rbp-512], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-520], rax
  cmp qword ptr [rbp-520], 1
  jne .L32
  mov rdx, [rbp-512]
  mov rax, [rdx+8]
  mov qword ptr [rbp-528], rax
  mov rdx, [rbp-512]
  mov rdx, [rdx+16]
  mov rax, [rdx]
  mov qword ptr [rbp-552], rax
  cmp qword ptr [rbp-552], 0
  jne .L34
  lea rax, [rip + .Llit_55]
  mov qword ptr [rbp-560], rax
  mov rsi, [rbp-528]
  mov rdi, rax
  call rt_str_concat
  mov qword ptr [rbp-560], rax
  lea rax, [rip + .Llit_56]
  mov rsi, rax
  mov rdi, [rbp-560]
  call rt_str_concat
  mov qword ptr [rbp-560], rax
  mov rsi, [rbp-496]
  mov rdi, rax
  call rt_str_concat
  mov qword ptr [rbp-560], rax
  lea rax, [rip + .Llit_57]
  mov rsi, rax
  mov rdi, [rbp-560]
  call rt_str_concat
  mov qword ptr [rbp-560], rax
  mov rsi, [rbp-528]
  mov rdi, rax
  call rt_str_concat
  mov qword ptr [rbp-560], rax
  lea rax, [rip + .Llit_49]
  mov rsi, rax
  mov rdi, [rbp-560]
  call rt_str_concat
  mov qword ptr [rbp-560], rax
  mov qword ptr [rbp-568], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-576], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-568]
  mov rdx, [rbp-576]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L35
  .L34:
  call rt_alloc16
  mov qword ptr [rbp-584], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  .L35:
  jmp .L33
  .L32:
  call rt_alloc16
  mov qword ptr [rbp-592], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  .L33:
  jmp .L31
  .L30:
  call rt_alloc16
  mov qword ptr [rbp-600], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  .L31:
  jmp .L29
  .L28:
  mov rax, [rbp-16]
  mov qword ptr [rbp-608], rax
  lea rax, [rip + .Llit_58]
  mov qword ptr [rbp-616], rax
  mov rdi, [rbp-608]
  mov rsi, rax
  call rt_str_eq
  test rax, rax
  je .L36
  mov rax, [rbp-24]
  mov qword ptr [rbp-624], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-632], rax
  cmp qword ptr [rbp-632], 1
  jne .L38
  mov rdx, [rbp-624]
  mov rax, [rdx+8]
  mov qword ptr [rbp-640], rax
  mov rdx, [rbp-624]
  mov rax, [rdx+16]
  mov qword ptr [rbp-656], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-664], rax
  cmp qword ptr [rbp-664], 1
  jne .L40
  mov rdx, [rbp-656]
  mov rax, [rdx+8]
  mov qword ptr [rbp-672], rax
  mov rdx, [rbp-656]
  mov rdx, [rdx+16]
  mov rax, [rdx]
  mov qword ptr [rbp-696], rax
  cmp qword ptr [rbp-696], 0
  jne .L42
  lea rax, [rip + .Llit_47]
  mov qword ptr [rbp-704], rax
  mov rsi, [rbp-640]
  mov rdi, rax
  call rt_str_concat
  mov qword ptr [rbp-704], rax
  lea rax, [rip + .Llit_59]
  mov rsi, rax
  mov rdi, [rbp-704]
  call rt_str_concat
  mov qword ptr [rbp-704], rax
  mov rsi, [rbp-672]
  mov rdi, rax
  call rt_str_concat
  mov qword ptr [rbp-704], rax
  lea rax, [rip + .Llit_49]
  mov rsi, rax
  mov rdi, [rbp-704]
  call rt_str_concat
  mov qword ptr [rbp-704], rax
  mov qword ptr [rbp-712], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-720], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-712]
  mov rdx, [rbp-720]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L43
  .L42:
  call rt_alloc16
  mov qword ptr [rbp-728], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  .L43:
  jmp .L41
  .L40:
  call rt_alloc16
  mov qword ptr [rbp-736], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  .L41:
  jmp .L39
  .L38:
  call rt_alloc16
  mov qword ptr [rbp-744], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  .L39:
  jmp .L37
  .L36:
  mov rax, [rbp-16]
  mov qword ptr [rbp-752], rax
  lea rax, [rip + .Llit_60]
  mov qword ptr [rbp-760], rax
  mov rdi, [rbp-752]
  mov rsi, rax
  call rt_str_eq
  test rax, rax
  je .L44
  mov rax, [rbp-24]
  mov qword ptr [rbp-768], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-776], rax
  cmp qword ptr [rbp-776], 1
  jne .L46
  mov rdx, [rbp-768]
  mov rax, [rdx+8]
  mov qword ptr [rbp-784], rax
  mov rdx, [rbp-768]
  mov rax, [rdx+16]
  mov qword ptr [rbp-800], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-808], rax
  cmp qword ptr [rbp-808], 1
  jne .L48
  mov rdx, [rbp-800]
  mov rax, [rdx+8]
  mov qword ptr [rbp-816], rax
  mov rdx, [rbp-800]
  mov rdx, [rdx+16]
  mov rax, [rdx]
  mov qword ptr [rbp-840], rax
  cmp qword ptr [rbp-840], 0
  jne .L50
  lea rax, [rip + .Llit_47]
  mov qword ptr [rbp-848], rax
  mov rsi, [rbp-784]
  mov rdi, rax
  call rt_str_concat
  mov qword ptr [rbp-848], rax
  lea rax, [rip + .Llit_61]
  mov rsi, rax
  mov rdi, [rbp-848]
  call rt_str_concat
  mov qword ptr [rbp-848], rax
  mov rsi, [rbp-816]
  mov rdi, rax
  call rt_str_concat
  mov qword ptr [rbp-848], rax
  lea rax, [rip + .Llit_49]
  mov rsi, rax
  mov rdi, [rbp-848]
  call rt_str_concat
  mov qword ptr [rbp-848], rax
  mov qword ptr [rbp-856], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-864], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-856]
  mov rdx, [rbp-864]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L51
  .L50:
  call rt_alloc16
  mov qword ptr [rbp-872], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  .L51:
  jmp .L49
  .L48:
  call rt_alloc16
  mov qword ptr [rbp-880], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  .L49:
  jmp .L47
  .L46:
  call rt_alloc16
  mov qword ptr [rbp-888], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  .L47:
  jmp .L45
  .L44:
  mov rax, [rbp-16]
  mov qword ptr [rbp-896], rax
  lea rax, [rip + .Llit_62]
  mov qword ptr [rbp-904], rax
  mov rdi, [rbp-896]
  mov rsi, rax
  call rt_str_eq
  test rax, rax
  je .L52
  mov rax, [rbp-24]
  mov qword ptr [rbp-912], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-920], rax
  cmp qword ptr [rbp-920], 1
  jne .L54
  mov rdx, [rbp-912]
  mov rax, [rdx+8]
  mov qword ptr [rbp-928], rax
  mov rdx, [rbp-912]
  mov rax, [rdx+16]
  mov qword ptr [rbp-944], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-952], rax
  cmp qword ptr [rbp-952], 1
  jne .L56
  mov rdx, [rbp-944]
  mov rax, [rdx+8]
  mov qword ptr [rbp-960], rax
  mov rdx, [rbp-944]
  mov rdx, [rdx+16]
  mov rax, [rdx]
  mov qword ptr [rbp-984], rax
  cmp qword ptr [rbp-984], 0
  jne .L58
  lea rax, [rip + .Llit_47]
  mov qword ptr [rbp-992], rax
  mov rsi, [rbp-928]
  mov rdi, rax
  call rt_str_concat
  mov qword ptr [rbp-992], rax
  lea rax, [rip + .Llit_63]
  mov rsi, rax
  mov rdi, [rbp-992]
  call rt_str_concat
  mov qword ptr [rbp-992], rax
  mov rsi, [rbp-960]
  mov rdi, rax
  call rt_str_concat
  mov qword ptr [rbp-992], rax
  lea rax, [rip + .Llit_49]
  mov rsi, rax
  mov rdi, [rbp-992]
  call rt_str_concat
  mov qword ptr [rbp-992], rax
  mov qword ptr [rbp-1000], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1008], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1000]
  mov rdx, [rbp-1008]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L59
  .L58:
  call rt_alloc16
  mov qword ptr [rbp-1016], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  .L59:
  jmp .L57
  .L56:
  call rt_alloc16
  mov qword ptr [rbp-1024], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  .L57:
  jmp .L55
  .L54:
  call rt_alloc16
  mov qword ptr [rbp-1032], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  .L55:
  jmp .L53
  .L52:
  mov rax, [rbp-16]
  mov qword ptr [rbp-1040], rax
  lea rax, [rip + .Llit_64]
  mov qword ptr [rbp-1048], rax
  mov rdi, [rbp-1040]
  mov rsi, rax
  call rt_str_eq
  test rax, rax
  je .L60
  mov rax, [rbp-24]
  mov qword ptr [rbp-1056], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-1064], rax
  cmp qword ptr [rbp-1064], 1
  jne .L62
  mov rdx, [rbp-1056]
  mov rax, [rdx+8]
  mov qword ptr [rbp-1072], rax
  mov rdx, [rbp-1056]
  mov rax, [rdx+16]
  mov qword ptr [rbp-1088], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-1096], rax
  cmp qword ptr [rbp-1096], 1
  jne .L64
  mov rdx, [rbp-1088]
  mov rax, [rdx+8]
  mov qword ptr [rbp-1104], rax
  mov rdx, [rbp-1088]
  mov rdx, [rdx+16]
  mov rax, [rdx]
  mov qword ptr [rbp-1128], rax
  cmp qword ptr [rbp-1128], 0
  jne .L66
  lea rax, [rip + .Llit_47]
  mov qword ptr [rbp-1136], rax
  mov rsi, [rbp-1072]
  mov rdi, rax
  call rt_str_concat
  mov qword ptr [rbp-1136], rax
  lea rax, [rip + .Llit_65]
  mov rsi, rax
  mov rdi, [rbp-1136]
  call rt_str_concat
  mov qword ptr [rbp-1136], rax
  mov rsi, [rbp-1104]
  mov rdi, rax
  call rt_str_concat
  mov qword ptr [rbp-1136], rax
  lea rax, [rip + .Llit_49]
  mov rsi, rax
  mov rdi, [rbp-1136]
  call rt_str_concat
  mov qword ptr [rbp-1136], rax
  mov qword ptr [rbp-1144], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1152], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1144]
  mov rdx, [rbp-1152]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L67
  .L66:
  call rt_alloc16
  mov qword ptr [rbp-1160], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  .L67:
  jmp .L65
  .L64:
  call rt_alloc16
  mov qword ptr [rbp-1168], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  .L65:
  jmp .L63
  .L62:
  call rt_alloc16
  mov qword ptr [rbp-1176], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  .L63:
  jmp .L61
  .L60:
  mov rax, [rbp-16]
  mov qword ptr [rbp-1184], rax
  lea rax, [rip + .Llit_66]
  mov qword ptr [rbp-1192], rax
  mov rdi, [rbp-1184]
  mov rsi, rax
  call rt_str_eq
  test rax, rax
  je .L68
  mov rax, [rbp-24]
  mov qword ptr [rbp-1200], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-1208], rax
  cmp qword ptr [rbp-1208], 1
  jne .L70
  mov rdx, [rbp-1200]
  mov rax, [rdx+8]
  mov qword ptr [rbp-1216], rax
  mov rdx, [rbp-1200]
  mov rax, [rdx+16]
  mov qword ptr [rbp-1232], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-1240], rax
  cmp qword ptr [rbp-1240], 1
  jne .L72
  mov rdx, [rbp-1232]
  mov rax, [rdx+8]
  mov qword ptr [rbp-1248], rax
  mov rdx, [rbp-1232]
  mov rdx, [rdx+16]
  mov rax, [rdx]
  mov qword ptr [rbp-1272], rax
  cmp qword ptr [rbp-1272], 0
  jne .L74
  lea rax, [rip + .Llit_47]
  mov qword ptr [rbp-1280], rax
  mov rsi, [rbp-1216]
  mov rdi, rax
  call rt_str_concat
  mov qword ptr [rbp-1280], rax
  lea rax, [rip + .Llit_67]
  mov rsi, rax
  mov rdi, [rbp-1280]
  call rt_str_concat
  mov qword ptr [rbp-1280], rax
  mov rsi, [rbp-1248]
  mov rdi, rax
  call rt_str_concat
  mov qword ptr [rbp-1280], rax
  lea rax, [rip + .Llit_49]
  mov rsi, rax
  mov rdi, [rbp-1280]
  call rt_str_concat
  mov qword ptr [rbp-1280], rax
  mov qword ptr [rbp-1288], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1296], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1288]
  mov rdx, [rbp-1296]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L75
  .L74:
  call rt_alloc16
  mov qword ptr [rbp-1304], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  .L75:
  jmp .L73
  .L72:
  call rt_alloc16
  mov qword ptr [rbp-1312], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  .L73:
  jmp .L71
  .L70:
  call rt_alloc16
  mov qword ptr [rbp-1320], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  .L71:
  jmp .L69
  .L68:
  mov rax, [rbp-16]
  mov qword ptr [rbp-1328], rax
  lea rax, [rip + .Llit_68]
  mov qword ptr [rbp-1336], rax
  mov rdi, [rbp-1328]
  mov rsi, rax
  call rt_str_eq
  test rax, rax
  je .L76
  mov rax, [rbp-24]
  mov qword ptr [rbp-1344], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-1352], rax
  cmp qword ptr [rbp-1352], 1
  jne .L78
  mov rdx, [rbp-1344]
  mov rax, [rdx+8]
  mov qword ptr [rbp-1360], rax
  mov rdx, [rbp-1344]
  mov rdx, [rdx+16]
  mov rax, [rdx]
  mov qword ptr [rbp-1384], rax
  cmp qword ptr [rbp-1384], 0
  jne .L80
  lea rax, [rip + .Llit_69]
  mov qword ptr [rbp-1392], rax
  mov rsi, [rbp-1360]
  mov rdi, rax
  call rt_str_concat
  mov qword ptr [rbp-1392], rax
  lea rax, [rip + .Llit_49]
  mov rsi, rax
  mov rdi, [rbp-1392]
  call rt_str_concat
  mov qword ptr [rbp-1392], rax
  mov qword ptr [rbp-1400], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1408], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1400]
  mov rdx, [rbp-1408]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L81
  .L80:
  call rt_alloc16
  mov qword ptr [rbp-1416], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  .L81:
  jmp .L79
  .L78:
  call rt_alloc16
  mov qword ptr [rbp-1424], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  .L79:
  jmp .L77
  .L76:
  mov rax, [rbp-16]
  mov qword ptr [rbp-1432], rax
  lea rax, [rip + .Llit_70]
  mov qword ptr [rbp-1440], rax
  mov rdi, [rbp-1432]
  mov rsi, rax
  call rt_str_eq
  test rax, rax
  je .L82
  mov rax, [rbp-24]
  mov qword ptr [rbp-1448], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-1456], rax
  cmp qword ptr [rbp-1456], 1
  jne .L84
  mov rdx, [rbp-1448]
  mov rax, [rdx+8]
  mov qword ptr [rbp-1464], rax
  mov rdx, [rbp-1448]
  mov rax, [rdx+16]
  mov qword ptr [rbp-1480], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-1488], rax
  cmp qword ptr [rbp-1488], 1
  jne .L86
  mov rdx, [rbp-1480]
  mov rax, [rdx+8]
  mov qword ptr [rbp-1496], rax
  mov rdx, [rbp-1480]
  mov rdx, [rdx+16]
  mov rax, [rdx]
  mov qword ptr [rbp-1520], rax
  cmp qword ptr [rbp-1520], 0
  jne .L88
  lea rax, [rip + .Llit_55]
  mov qword ptr [rbp-1528], rax
  mov rsi, [rbp-1496]
  mov rdi, rax
  call rt_str_concat
  mov qword ptr [rbp-1528], rax
  lea rax, [rip + .Llit_71]
  mov rsi, rax
  mov rdi, [rbp-1528]
  call rt_str_concat
  mov qword ptr [rbp-1528], rax
  mov rsi, [rbp-1496]
  mov rdi, rax
  call rt_str_concat
  mov qword ptr [rbp-1528], rax
  lea rax, [rip + .Llit_72]
  mov rsi, rax
  mov rdi, [rbp-1528]
  call rt_str_concat
  mov qword ptr [rbp-1528], rax
  mov rsi, [rbp-1464]
  mov rdi, rax
  call rt_str_concat
  mov qword ptr [rbp-1528], rax
  lea rax, [rip + .Llit_73]
  mov rsi, rax
  mov rdi, [rbp-1528]
  call rt_str_concat
  mov qword ptr [rbp-1528], rax
  mov rsi, [rbp-1496]
  mov rdi, rax
  call rt_str_concat
  mov qword ptr [rbp-1528], rax
  lea rax, [rip + .Llit_49]
  mov rsi, rax
  mov rdi, [rbp-1528]
  call rt_str_concat
  mov qword ptr [rbp-1528], rax
  mov qword ptr [rbp-1536], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1544], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1536]
  mov rdx, [rbp-1544]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L89
  .L88:
  call rt_alloc16
  mov qword ptr [rbp-1552], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  .L89:
  jmp .L87
  .L86:
  call rt_alloc16
  mov qword ptr [rbp-1560], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  .L87:
  jmp .L85
  .L84:
  call rt_alloc16
  mov qword ptr [rbp-1568], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  .L85:
  jmp .L83
  .L82:
  mov rax, [rbp-16]
  mov qword ptr [rbp-1576], rax
  lea rax, [rip + .Llit_74]
  mov qword ptr [rbp-1584], rax
  mov rdi, [rbp-1576]
  mov rsi, rax
  call rt_str_eq
  test rax, rax
  je .L90
  mov rax, [rbp-24]
  mov qword ptr [rbp-1592], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-1600], rax
  cmp qword ptr [rbp-1600], 1
  jne .L92
  mov rdx, [rbp-1592]
  mov rax, [rdx+8]
  mov qword ptr [rbp-1608], rax
  mov rdx, [rbp-1592]
  mov rax, [rdx+16]
  mov qword ptr [rbp-1624], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-1632], rax
  cmp qword ptr [rbp-1632], 1
  jne .L94
  mov rdx, [rbp-1624]
  mov rax, [rdx+8]
  mov qword ptr [rbp-1640], rax
  mov rdx, [rbp-1624]
  mov rdx, [rdx+16]
  mov rax, [rdx]
  mov qword ptr [rbp-1664], rax
  cmp qword ptr [rbp-1664], 0
  jne .L96
  lea rax, [rip + .Llit_55]
  mov qword ptr [rbp-1672], rax
  mov rsi, [rbp-1640]
  mov rdi, rax
  call rt_str_concat
  mov qword ptr [rbp-1672], rax
  lea rax, [rip + .Llit_71]
  mov rsi, rax
  mov rdi, [rbp-1672]
  call rt_str_concat
  mov qword ptr [rbp-1672], rax
  mov rsi, [rbp-1640]
  mov rdi, rax
  call rt_str_concat
  mov qword ptr [rbp-1672], rax
  lea rax, [rip + .Llit_72]
  mov rsi, rax
  mov rdi, [rbp-1672]
  call rt_str_concat
  mov qword ptr [rbp-1672], rax
  mov rsi, [rbp-1608]
  mov rdi, rax
  call rt_str_concat
  mov qword ptr [rbp-1672], rax
  lea rax, [rip + .Llit_75]
  mov rsi, rax
  mov rdi, [rbp-1672]
  call rt_str_concat
  mov qword ptr [rbp-1672], rax
  mov rsi, [rbp-1640]
  mov rdi, rax
  call rt_str_concat
  mov qword ptr [rbp-1672], rax
  lea rax, [rip + .Llit_49]
  mov rsi, rax
  mov rdi, [rbp-1672]
  call rt_str_concat
  mov qword ptr [rbp-1672], rax
  mov qword ptr [rbp-1680], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1688], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1680]
  mov rdx, [rbp-1688]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L97
  .L96:
  call rt_alloc16
  mov qword ptr [rbp-1696], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  .L97:
  jmp .L95
  .L94:
  call rt_alloc16
  mov qword ptr [rbp-1704], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  .L95:
  jmp .L93
  .L92:
  call rt_alloc16
  mov qword ptr [rbp-1712], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  .L93:
  jmp .L91
  .L90:
  mov rax, [rbp-16]
  mov qword ptr [rbp-1720], rax
  lea rax, [rip + .Llit_76]
  mov qword ptr [rbp-1728], rax
  mov rdi, [rbp-1720]
  mov rsi, rax
  call rt_str_eq
  test rax, rax
  je .L98
  mov rax, [rbp-24]
  mov qword ptr [rbp-1736], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-1744], rax
  cmp qword ptr [rbp-1744], 1
  jne .L100
  mov rdx, [rbp-1736]
  mov rax, [rdx+8]
  mov qword ptr [rbp-1752], rax
  mov rdx, [rbp-1736]
  mov rdx, [rdx+16]
  mov rax, [rdx]
  mov qword ptr [rbp-1776], rax
  cmp qword ptr [rbp-1776], 0
  jne .L102
  lea rax, [rip + .Llit_77]
  mov qword ptr [rbp-1784], rax
  mov rsi, [rbp-1752]
  mov rdi, rax
  call rt_str_concat
  mov qword ptr [rbp-1784], rax
  lea rax, [rip + .Llit_49]
  mov rsi, rax
  mov rdi, [rbp-1784]
  call rt_str_concat
  mov qword ptr [rbp-1784], rax
  mov qword ptr [rbp-1792], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1800], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1792]
  mov rdx, [rbp-1800]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L103
  .L102:
  call rt_alloc16
  mov qword ptr [rbp-1808], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  .L103:
  jmp .L101
  .L100:
  call rt_alloc16
  mov qword ptr [rbp-1816], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  .L101:
  jmp .L99
  .L98:
  mov rax, [rbp-16]
  mov qword ptr [rbp-1824], rax
  lea rax, [rip + .Llit_78]
  mov qword ptr [rbp-1832], rax
  mov rdi, [rbp-1824]
  mov rsi, rax
  call rt_str_eq
  test rax, rax
  je .L104
  mov rax, [rbp-24]
  mov qword ptr [rbp-1840], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-1848], rax
  cmp qword ptr [rbp-1848], 1
  jne .L106
  mov rdx, [rbp-1840]
  mov rax, [rdx+8]
  mov qword ptr [rbp-1856], rax
  mov rdx, [rbp-1840]
  mov rax, [rdx+16]
  mov qword ptr [rbp-1872], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-1880], rax
  cmp qword ptr [rbp-1880], 1
  jne .L108
  mov rdx, [rbp-1872]
  mov rax, [rdx+8]
  mov qword ptr [rbp-1888], rax
  mov rdx, [rbp-1872]
  mov rdx, [rdx+16]
  mov rax, [rdx]
  mov qword ptr [rbp-1912], rax
  cmp qword ptr [rbp-1912], 0
  jne .L110
  lea rax, [rip + .Llit_79]
  mov qword ptr [rbp-1920], rax
  mov rsi, [rbp-1856]
  mov rdi, rax
  call rt_str_concat
  mov qword ptr [rbp-1920], rax
  lea rax, [rip + .Llit_80]
  mov rsi, rax
  mov rdi, [rbp-1920]
  call rt_str_concat
  mov qword ptr [rbp-1920], rax
  mov rsi, [rbp-1888]
  mov rdi, rax
  call rt_str_concat
  mov qword ptr [rbp-1920], rax
  lea rax, [rip + .Llit_81]
  mov rsi, rax
  mov rdi, [rbp-1920]
  call rt_str_concat
  mov qword ptr [rbp-1920], rax
  mov qword ptr [rbp-1928], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1936], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1928]
  mov rdx, [rbp-1936]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L111
  .L110:
  call rt_alloc16
  mov qword ptr [rbp-1944], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  .L111:
  jmp .L109
  .L108:
  call rt_alloc16
  mov qword ptr [rbp-1952], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  .L109:
  jmp .L107
  .L106:
  call rt_alloc16
  mov qword ptr [rbp-1960], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  .L107:
  jmp .L105
  .L104:
  mov rax, [rbp-16]
  mov qword ptr [rbp-1968], rax
  lea rax, [rip + .Llit_82]
  mov qword ptr [rbp-1976], rax
  mov rdi, [rbp-1968]
  mov rsi, rax
  call rt_str_eq
  test rax, rax
  je .L112
  mov rax, [rbp-24]
  mov qword ptr [rbp-1984], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-1992], rax
  cmp qword ptr [rbp-1992], 1
  jne .L114
  mov rdx, [rbp-1984]
  mov rax, [rdx+8]
  mov qword ptr [rbp-2000], rax
  mov rdx, [rbp-1984]
  mov rdx, [rdx+16]
  mov rax, [rdx]
  mov qword ptr [rbp-2024], rax
  cmp qword ptr [rbp-2024], 0
  jne .L116
  lea rax, [rip + .Llit_83]
  mov qword ptr [rbp-2032], rax
  mov rsi, [rbp-2000]
  mov rdi, rax
  call rt_str_concat
  mov qword ptr [rbp-2032], rax
  lea rax, [rip + .Llit_49]
  mov rsi, rax
  mov rdi, [rbp-2032]
  call rt_str_concat
  mov qword ptr [rbp-2032], rax
  mov qword ptr [rbp-2040], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-2048], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-2040]
  mov rdx, [rbp-2048]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L117
  .L116:
  call rt_alloc16
  mov qword ptr [rbp-2056], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  .L117:
  jmp .L115
  .L114:
  call rt_alloc16
  mov qword ptr [rbp-2064], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  .L115:
  jmp .L113
  .L112:
  mov rax, [rbp-16]
  mov qword ptr [rbp-2072], rax
  lea rax, [rip + .Llit_84]
  mov qword ptr [rbp-2080], rax
  mov rdi, [rbp-2072]
  mov rsi, rax
  call rt_str_eq
  test rax, rax
  je .L118
  mov rax, [rbp-24]
  mov qword ptr [rbp-2088], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-2096], rax
  cmp qword ptr [rbp-2096], 1
  jne .L120
  mov rdx, [rbp-2088]
  mov rax, [rdx+8]
  mov qword ptr [rbp-2104], rax
  mov rdx, [rbp-2088]
  mov rdx, [rdx+16]
  mov rax, [rdx]
  mov qword ptr [rbp-2128], rax
  cmp qword ptr [rbp-2128], 0
  jne .L122
  lea rax, [rip + .Llit_85]
  mov qword ptr [rbp-2136], rax
  mov rsi, [rbp-2104]
  mov rdi, rax
  call rt_str_concat
  mov qword ptr [rbp-2136], rax
  lea rax, [rip + .Llit_49]
  mov rsi, rax
  mov rdi, [rbp-2136]
  call rt_str_concat
  mov qword ptr [rbp-2136], rax
  mov qword ptr [rbp-2144], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-2152], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-2144]
  mov rdx, [rbp-2152]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L123
  .L122:
  call rt_alloc16
  mov qword ptr [rbp-2160], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  .L123:
  jmp .L121
  .L120:
  call rt_alloc16
  mov qword ptr [rbp-2168], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  .L121:
  jmp .L119
  .L118:
  mov rax, [rbp-16]
  mov qword ptr [rbp-2176], rax
  lea rax, [rip + .Llit_86]
  mov qword ptr [rbp-2184], rax
  mov rdi, [rbp-2176]
  mov rsi, rax
  call rt_str_eq
  test rax, rax
  je .L124
  mov rax, [rbp-24]
  mov qword ptr [rbp-2192], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-2200], rax
  cmp qword ptr [rbp-2200], 1
  jne .L126
  mov rdx, [rbp-2192]
  mov rax, [rdx+8]
  mov qword ptr [rbp-2208], rax
  mov rdx, [rbp-2192]
  mov rax, [rdx+16]
  mov qword ptr [rbp-2224], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-2232], rax
  cmp qword ptr [rbp-2232], 1
  jne .L128
  mov rdx, [rbp-2224]
  mov rax, [rdx+8]
  mov qword ptr [rbp-2240], rax
  mov rdx, [rbp-2224]
  mov rdx, [rdx+16]
  mov rax, [rdx]
  mov qword ptr [rbp-2264], rax
  cmp qword ptr [rbp-2264], 0
  jne .L130
  lea rax, [rip + .Llit_47]
  mov qword ptr [rbp-2272], rax
  mov rsi, [rbp-2208]
  mov rdi, rax
  call rt_str_concat
  mov qword ptr [rbp-2272], rax
  lea rax, [rip + .Llit_87]
  mov rsi, rax
  mov rdi, [rbp-2272]
  call rt_str_concat
  mov qword ptr [rbp-2272], rax
  mov rsi, [rbp-2240]
  mov rdi, rax
  call rt_str_concat
  mov qword ptr [rbp-2272], rax
  lea rax, [rip + .Llit_49]
  mov rsi, rax
  mov rdi, [rbp-2272]
  call rt_str_concat
  mov qword ptr [rbp-2272], rax
  mov qword ptr [rbp-2280], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-2288], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-2280]
  mov rdx, [rbp-2288]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L131
  .L130:
  call rt_alloc16
  mov qword ptr [rbp-2296], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  .L131:
  jmp .L129
  .L128:
  call rt_alloc16
  mov qword ptr [rbp-2304], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  .L129:
  jmp .L127
  .L126:
  call rt_alloc16
  mov qword ptr [rbp-2312], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  .L127:
  jmp .L125
  .L124:
  mov rax, [rbp-16]
  mov qword ptr [rbp-2320], rax
  lea rax, [rip + .Llit_88]
  mov qword ptr [rbp-2328], rax
  mov rdi, [rbp-2320]
  mov rsi, rax
  call rt_str_eq
  test rax, rax
  je .L132
  mov rax, [rbp-24]
  mov qword ptr [rbp-2336], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-2344], rax
  cmp qword ptr [rbp-2344], 1
  jne .L134
  mov rdx, [rbp-2336]
  mov rax, [rdx+8]
  mov qword ptr [rbp-2352], rax
  mov rdx, [rbp-2336]
  mov rax, [rdx+16]
  mov qword ptr [rbp-2368], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-2376], rax
  cmp qword ptr [rbp-2376], 1
  jne .L136
  mov rdx, [rbp-2368]
  mov rax, [rdx+8]
  mov qword ptr [rbp-2384], rax
  mov rdx, [rbp-2368]
  mov rdx, [rdx+16]
  mov rax, [rdx]
  mov qword ptr [rbp-2408], rax
  cmp qword ptr [rbp-2408], 0
  jne .L138
  lea rax, [rip + .Llit_47]
  mov qword ptr [rbp-2416], rax
  mov rsi, [rbp-2352]
  mov rdi, rax
  call rt_str_concat
  mov qword ptr [rbp-2416], rax
  lea rax, [rip + .Llit_89]
  mov rsi, rax
  mov rdi, [rbp-2416]
  call rt_str_concat
  mov qword ptr [rbp-2416], rax
  mov rsi, [rbp-2384]
  mov rdi, rax
  call rt_str_concat
  mov qword ptr [rbp-2416], rax
  lea rax, [rip + .Llit_49]
  mov rsi, rax
  mov rdi, [rbp-2416]
  call rt_str_concat
  mov qword ptr [rbp-2416], rax
  mov qword ptr [rbp-2424], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-2432], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-2424]
  mov rdx, [rbp-2432]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L139
  .L138:
  call rt_alloc16
  mov qword ptr [rbp-2440], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  .L139:
  jmp .L137
  .L136:
  call rt_alloc16
  mov qword ptr [rbp-2448], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  .L137:
  jmp .L135
  .L134:
  call rt_alloc16
  mov qword ptr [rbp-2456], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  .L135:
  jmp .L133
  .L132:
  mov rax, [rbp-16]
  mov qword ptr [rbp-2464], rax
  lea rax, [rip + .Llit_90]
  mov qword ptr [rbp-2472], rax
  mov rdi, [rbp-2464]
  mov rsi, rax
  call rt_str_eq
  test rax, rax
  je .L140
  mov rax, [rbp-24]
  mov qword ptr [rbp-2480], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-2488], rax
  cmp qword ptr [rbp-2488], 1
  jne .L142
  mov rdx, [rbp-2480]
  mov rax, [rdx+8]
  mov qword ptr [rbp-2496], rax
  mov rdx, [rbp-2480]
  mov rax, [rdx+16]
  mov qword ptr [rbp-2512], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-2520], rax
  cmp qword ptr [rbp-2520], 1
  jne .L144
  mov rdx, [rbp-2512]
  mov rax, [rdx+8]
  mov qword ptr [rbp-2528], rax
  mov rdx, [rbp-2512]
  mov rdx, [rdx+16]
  mov rax, [rdx]
  mov qword ptr [rbp-2552], rax
  cmp qword ptr [rbp-2552], 0
  jne .L146
  lea rax, [rip + .Llit_47]
  mov qword ptr [rbp-2560], rax
  mov rsi, [rbp-2496]
  mov rdi, rax
  call rt_str_concat
  mov qword ptr [rbp-2560], rax
  lea rax, [rip + .Llit_91]
  mov rsi, rax
  mov rdi, [rbp-2560]
  call rt_str_concat
  mov qword ptr [rbp-2560], rax
  mov rsi, [rbp-2528]
  mov rdi, rax
  call rt_str_concat
  mov qword ptr [rbp-2560], rax
  lea rax, [rip + .Llit_49]
  mov rsi, rax
  mov rdi, [rbp-2560]
  call rt_str_concat
  mov qword ptr [rbp-2560], rax
  mov qword ptr [rbp-2568], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-2576], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-2568]
  mov rdx, [rbp-2576]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L147
  .L146:
  call rt_alloc16
  mov qword ptr [rbp-2584], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  .L147:
  jmp .L145
  .L144:
  call rt_alloc16
  mov qword ptr [rbp-2592], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  .L145:
  jmp .L143
  .L142:
  call rt_alloc16
  mov qword ptr [rbp-2600], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  .L143:
  jmp .L141
  .L140:
  mov rax, [rbp-16]
  mov qword ptr [rbp-2608], rax
  lea rax, [rip + .Llit_92]
  mov qword ptr [rbp-2616], rax
  mov rdi, [rbp-2608]
  mov rsi, rax
  call rt_str_eq
  test rax, rax
  je .L148
  mov rax, [rbp-24]
  mov qword ptr [rbp-2624], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-2632], rax
  cmp qword ptr [rbp-2632], 1
  jne .L150
  mov rdx, [rbp-2624]
  mov rax, [rdx+8]
  mov qword ptr [rbp-2640], rax
  mov rdx, [rbp-2624]
  mov rax, [rdx+16]
  mov qword ptr [rbp-2656], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-2664], rax
  cmp qword ptr [rbp-2664], 1
  jne .L152
  mov rdx, [rbp-2656]
  mov rax, [rdx+8]
  mov qword ptr [rbp-2672], rax
  mov rdx, [rbp-2656]
  mov rdx, [rdx+16]
  mov rax, [rdx]
  mov qword ptr [rbp-2696], rax
  cmp qword ptr [rbp-2696], 0
  jne .L154
  lea rax, [rip + .Llit_47]
  mov qword ptr [rbp-2704], rax
  mov rsi, [rbp-2640]
  mov rdi, rax
  call rt_str_concat
  mov qword ptr [rbp-2704], rax
  lea rax, [rip + .Llit_89]
  mov rsi, rax
  mov rdi, [rbp-2704]
  call rt_str_concat
  mov qword ptr [rbp-2704], rax
  mov rsi, [rbp-2672]
  mov rdi, rax
  call rt_str_concat
  mov qword ptr [rbp-2704], rax
  lea rax, [rip + .Llit_49]
  mov rsi, rax
  mov rdi, [rbp-2704]
  call rt_str_concat
  mov qword ptr [rbp-2704], rax
  mov qword ptr [rbp-2712], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-2720], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-2712]
  mov rdx, [rbp-2720]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L155
  .L154:
  call rt_alloc16
  mov qword ptr [rbp-2728], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  .L155:
  jmp .L153
  .L152:
  call rt_alloc16
  mov qword ptr [rbp-2736], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  .L153:
  jmp .L151
  .L150:
  call rt_alloc16
  mov qword ptr [rbp-2744], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  .L151:
  jmp .L149
  .L148:
  mov rax, [rbp-16]
  mov qword ptr [rbp-2752], rax
  lea rax, [rip + .Llit_93]
  mov qword ptr [rbp-2760], rax
  mov rdi, [rbp-2752]
  mov rsi, rax
  call rt_str_eq
  test rax, rax
  je .L156
  mov rax, [rbp-24]
  mov qword ptr [rbp-2768], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-2776], rax
  cmp qword ptr [rbp-2776], 1
  jne .L158
  mov rdx, [rbp-2768]
  mov rax, [rdx+8]
  mov qword ptr [rbp-2784], rax
  mov rdx, [rbp-2768]
  mov rax, [rdx+16]
  mov qword ptr [rbp-2800], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-2808], rax
  cmp qword ptr [rbp-2808], 1
  jne .L160
  mov rdx, [rbp-2800]
  mov rax, [rdx+8]
  mov qword ptr [rbp-2816], rax
  mov rdx, [rbp-2800]
  mov rdx, [rdx+16]
  mov rax, [rdx]
  mov qword ptr [rbp-2840], rax
  cmp qword ptr [rbp-2840], 0
  jne .L162
  lea rax, [rip + .Llit_47]
  mov qword ptr [rbp-2848], rax
  mov rsi, [rbp-2784]
  mov rdi, rax
  call rt_str_concat
  mov qword ptr [rbp-2848], rax
  lea rax, [rip + .Llit_91]
  mov rsi, rax
  mov rdi, [rbp-2848]
  call rt_str_concat
  mov qword ptr [rbp-2848], rax
  mov rsi, [rbp-2816]
  mov rdi, rax
  call rt_str_concat
  mov qword ptr [rbp-2848], rax
  lea rax, [rip + .Llit_49]
  mov rsi, rax
  mov rdi, [rbp-2848]
  call rt_str_concat
  mov qword ptr [rbp-2848], rax
  mov qword ptr [rbp-2856], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-2864], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-2856]
  mov rdx, [rbp-2864]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L163
  .L162:
  call rt_alloc16
  mov qword ptr [rbp-2872], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  .L163:
  jmp .L161
  .L160:
  call rt_alloc16
  mov qword ptr [rbp-2880], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  .L161:
  jmp .L159
  .L158:
  call rt_alloc16
  mov qword ptr [rbp-2888], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  .L159:
  jmp .L157
  .L156:
  mov rax, [rbp-16]
  mov qword ptr [rbp-2896], rax
  lea rax, [rip + .Llit_94]
  mov qword ptr [rbp-2904], rax
  mov rdi, [rbp-2896]
  mov rsi, rax
  call rt_str_eq
  test rax, rax
  je .L164
  mov rax, [rbp-24]
  mov qword ptr [rbp-2912], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-2920], rax
  cmp qword ptr [rbp-2920], 1
  jne .L166
  mov rdx, [rbp-2912]
  mov rax, [rdx+8]
  mov qword ptr [rbp-2928], rax
  mov rdx, [rbp-2912]
  mov rax, [rdx+16]
  mov qword ptr [rbp-2944], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-2952], rax
  cmp qword ptr [rbp-2952], 1
  jne .L168
  mov rdx, [rbp-2944]
  mov rax, [rdx+8]
  mov qword ptr [rbp-2960], rax
  mov rdx, [rbp-2944]
  mov rdx, [rdx+16]
  mov rax, [rdx]
  mov qword ptr [rbp-2984], rax
  cmp qword ptr [rbp-2984], 0
  jne .L170
  lea rax, [rip + .Llit_47]
  mov qword ptr [rbp-2992], rax
  mov rsi, [rbp-2928]
  mov rdi, rax
  call rt_str_concat
  mov qword ptr [rbp-2992], rax
  lea rax, [rip + .Llit_95]
  mov rsi, rax
  mov rdi, [rbp-2992]
  call rt_str_concat
  mov qword ptr [rbp-2992], rax
  mov rsi, [rbp-2960]
  mov rdi, rax
  call rt_str_concat
  mov qword ptr [rbp-2992], rax
  lea rax, [rip + .Llit_49]
  mov rsi, rax
  mov rdi, [rbp-2992]
  call rt_str_concat
  mov qword ptr [rbp-2992], rax
  mov qword ptr [rbp-3000], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-3008], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-3000]
  mov rdx, [rbp-3008]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L171
  .L170:
  call rt_alloc16
  mov qword ptr [rbp-3016], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  .L171:
  jmp .L169
  .L168:
  call rt_alloc16
  mov qword ptr [rbp-3024], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  .L169:
  jmp .L167
  .L166:
  call rt_alloc16
  mov qword ptr [rbp-3032], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  .L167:
  jmp .L165
  .L164:
  mov rax, [rbp-16]
  mov qword ptr [rbp-3040], rax
  lea rax, [rip + .Llit_96]
  mov qword ptr [rbp-3048], rax
  mov rdi, [rbp-3040]
  mov rsi, rax
  call rt_str_eq
  test rax, rax
  je .L172
  mov rax, [rbp-24]
  mov qword ptr [rbp-3056], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-3064], rax
  cmp qword ptr [rbp-3064], 1
  jne .L174
  mov rdx, [rbp-3056]
  mov rax, [rdx+8]
  mov qword ptr [rbp-3072], rax
  mov rdx, [rbp-3056]
  mov rax, [rdx+16]
  mov qword ptr [rbp-3088], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-3096], rax
  cmp qword ptr [rbp-3096], 1
  jne .L176
  mov rdx, [rbp-3088]
  mov rax, [rdx+8]
  mov qword ptr [rbp-3104], rax
  mov rdx, [rbp-3088]
  mov rdx, [rdx+16]
  mov rax, [rdx]
  mov qword ptr [rbp-3128], rax
  cmp qword ptr [rbp-3128], 0
  jne .L178
  lea rax, [rip + .Llit_47]
  mov qword ptr [rbp-3136], rax
  mov rsi, [rbp-3072]
  mov rdi, rax
  call rt_str_concat
  mov qword ptr [rbp-3136], rax
  lea rax, [rip + .Llit_97]
  mov rsi, rax
  mov rdi, [rbp-3136]
  call rt_str_concat
  mov qword ptr [rbp-3136], rax
  mov rsi, [rbp-3104]
  mov rdi, rax
  call rt_str_concat
  mov qword ptr [rbp-3136], rax
  lea rax, [rip + .Llit_49]
  mov rsi, rax
  mov rdi, [rbp-3136]
  call rt_str_concat
  mov qword ptr [rbp-3136], rax
  mov qword ptr [rbp-3144], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-3152], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-3144]
  mov rdx, [rbp-3152]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L179
  .L178:
  call rt_alloc16
  mov qword ptr [rbp-3160], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  .L179:
  jmp .L177
  .L176:
  call rt_alloc16
  mov qword ptr [rbp-3168], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  .L177:
  jmp .L175
  .L174:
  call rt_alloc16
  mov qword ptr [rbp-3176], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  .L175:
  jmp .L173
  .L172:
  mov rax, [rbp-16]
  mov qword ptr [rbp-3184], rax
  lea rax, [rip + .Llit_98]
  mov qword ptr [rbp-3192], rax
  mov rdi, [rbp-3184]
  mov rsi, rax
  call rt_str_eq
  test rax, rax
  je .L180
  mov rax, [rbp-24]
  mov qword ptr [rbp-3200], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-3208], rax
  cmp qword ptr [rbp-3208], 1
  jne .L182
  mov rdx, [rbp-3200]
  mov rax, [rdx+8]
  mov qword ptr [rbp-3216], rax
  mov rdx, [rbp-3200]
  mov rax, [rdx+16]
  mov qword ptr [rbp-3232], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-3240], rax
  cmp qword ptr [rbp-3240], 1
  jne .L184
  mov rdx, [rbp-3232]
  mov rax, [rdx+8]
  mov qword ptr [rbp-3248], rax
  mov rdx, [rbp-3232]
  mov rdx, [rdx+16]
  mov rax, [rdx]
  mov qword ptr [rbp-3272], rax
  cmp qword ptr [rbp-3272], 0
  jne .L186
  lea rax, [rip + .Llit_47]
  mov qword ptr [rbp-3280], rax
  mov rsi, [rbp-3216]
  mov rdi, rax
  call rt_str_concat
  mov qword ptr [rbp-3280], rax
  lea rax, [rip + .Llit_99]
  mov rsi, rax
  mov rdi, [rbp-3280]
  call rt_str_concat
  mov qword ptr [rbp-3280], rax
  mov rsi, [rbp-3248]
  mov rdi, rax
  call rt_str_concat
  mov qword ptr [rbp-3280], rax
  lea rax, [rip + .Llit_49]
  mov rsi, rax
  mov rdi, [rbp-3280]
  call rt_str_concat
  mov qword ptr [rbp-3280], rax
  mov qword ptr [rbp-3288], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-3296], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-3288]
  mov rdx, [rbp-3296]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L187
  .L186:
  call rt_alloc16
  mov qword ptr [rbp-3304], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  .L187:
  jmp .L185
  .L184:
  call rt_alloc16
  mov qword ptr [rbp-3312], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  .L185:
  jmp .L183
  .L182:
  call rt_alloc16
  mov qword ptr [rbp-3320], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  .L183:
  jmp .L181
  .L180:
  mov rax, [rbp-16]
  mov qword ptr [rbp-3328], rax
  lea rax, [rip + .Llit_100]
  mov qword ptr [rbp-3336], rax
  mov rdi, [rbp-3328]
  mov rsi, rax
  call rt_str_eq
  test rax, rax
  je .L188
  mov rax, [rbp-24]
  mov qword ptr [rbp-3344], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-3352], rax
  cmp qword ptr [rbp-3352], 1
  jne .L190
  mov rdx, [rbp-3344]
  mov rax, [rdx+8]
  mov qword ptr [rbp-3360], rax
  mov rdx, [rbp-3344]
  mov rax, [rdx+16]
  mov qword ptr [rbp-3376], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-3384], rax
  cmp qword ptr [rbp-3384], 1
  jne .L192
  mov rdx, [rbp-3376]
  mov rax, [rdx+8]
  mov qword ptr [rbp-3392], rax
  mov rdx, [rbp-3376]
  mov rdx, [rdx+16]
  mov rax, [rdx]
  mov qword ptr [rbp-3416], rax
  cmp qword ptr [rbp-3416], 0
  jne .L194
  lea rax, [rip + .Llit_47]
  mov qword ptr [rbp-3424], rax
  mov rsi, [rbp-3360]
  mov rdi, rax
  call rt_str_concat
  mov qword ptr [rbp-3424], rax
  lea rax, [rip + .Llit_101]
  mov rsi, rax
  mov rdi, [rbp-3424]
  call rt_str_concat
  mov qword ptr [rbp-3424], rax
  mov rsi, [rbp-3392]
  mov rdi, rax
  call rt_str_concat
  mov qword ptr [rbp-3424], rax
  lea rax, [rip + .Llit_49]
  mov rsi, rax
  mov rdi, [rbp-3424]
  call rt_str_concat
  mov qword ptr [rbp-3424], rax
  mov qword ptr [rbp-3432], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-3440], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-3432]
  mov rdx, [rbp-3440]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L195
  .L194:
  call rt_alloc16
  mov qword ptr [rbp-3448], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  .L195:
  jmp .L193
  .L192:
  call rt_alloc16
  mov qword ptr [rbp-3456], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  .L193:
  jmp .L191
  .L190:
  call rt_alloc16
  mov qword ptr [rbp-3464], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  .L191:
  jmp .L189
  .L188:
  mov rax, [rbp-16]
  mov qword ptr [rbp-3472], rax
  lea rax, [rip + .Llit_102]
  mov qword ptr [rbp-3480], rax
  mov rdi, [rbp-3472]
  mov rsi, rax
  call rt_str_eq
  test rax, rax
  je .L196
  mov rax, [rbp-24]
  mov qword ptr [rbp-3488], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-3496], rax
  cmp qword ptr [rbp-3496], 1
  jne .L198
  mov rdx, [rbp-3488]
  mov rax, [rdx+8]
  mov qword ptr [rbp-3504], rax
  mov rdx, [rbp-3488]
  mov rax, [rdx+16]
  mov qword ptr [rbp-3520], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-3528], rax
  cmp qword ptr [rbp-3528], 1
  jne .L200
  mov rdx, [rbp-3520]
  mov rax, [rdx+8]
  mov qword ptr [rbp-3536], rax
  mov rdx, [rbp-3520]
  mov rdx, [rdx+16]
  mov rax, [rdx]
  mov qword ptr [rbp-3560], rax
  cmp qword ptr [rbp-3560], 0
  jne .L202
  lea rax, [rip + .Llit_47]
  mov qword ptr [rbp-3568], rax
  mov rsi, [rbp-3504]
  mov rdi, rax
  call rt_str_concat
  mov qword ptr [rbp-3568], rax
  lea rax, [rip + .Llit_95]
  mov rsi, rax
  mov rdi, [rbp-3568]
  call rt_str_concat
  mov qword ptr [rbp-3568], rax
  mov rsi, [rbp-3536]
  mov rdi, rax
  call rt_str_concat
  mov qword ptr [rbp-3568], rax
  lea rax, [rip + .Llit_49]
  mov rsi, rax
  mov rdi, [rbp-3568]
  call rt_str_concat
  mov qword ptr [rbp-3568], rax
  mov qword ptr [rbp-3576], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-3584], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-3576]
  mov rdx, [rbp-3584]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L203
  .L202:
  call rt_alloc16
  mov qword ptr [rbp-3592], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  .L203:
  jmp .L201
  .L200:
  call rt_alloc16
  mov qword ptr [rbp-3600], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  .L201:
  jmp .L199
  .L198:
  call rt_alloc16
  mov qword ptr [rbp-3608], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  .L199:
  jmp .L197
  .L196:
  mov rax, [rbp-16]
  mov qword ptr [rbp-3616], rax
  lea rax, [rip + .Llit_103]
  mov qword ptr [rbp-3624], rax
  mov rdi, [rbp-3616]
  mov rsi, rax
  call rt_str_eq
  test rax, rax
  je .L204
  mov rax, [rbp-24]
  mov qword ptr [rbp-3632], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-3640], rax
  cmp qword ptr [rbp-3640], 1
  jne .L206
  mov rdx, [rbp-3632]
  mov rax, [rdx+8]
  mov qword ptr [rbp-3648], rax
  mov rdx, [rbp-3632]
  mov rax, [rdx+16]
  mov qword ptr [rbp-3664], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-3672], rax
  cmp qword ptr [rbp-3672], 1
  jne .L208
  mov rdx, [rbp-3664]
  mov rax, [rdx+8]
  mov qword ptr [rbp-3680], rax
  mov rdx, [rbp-3664]
  mov rdx, [rdx+16]
  mov rax, [rdx]
  mov qword ptr [rbp-3704], rax
  cmp qword ptr [rbp-3704], 0
  jne .L210
  lea rax, [rip + .Llit_47]
  mov qword ptr [rbp-3712], rax
  mov rsi, [rbp-3648]
  mov rdi, rax
  call rt_str_concat
  mov qword ptr [rbp-3712], rax
  lea rax, [rip + .Llit_97]
  mov rsi, rax
  mov rdi, [rbp-3712]
  call rt_str_concat
  mov qword ptr [rbp-3712], rax
  mov rsi, [rbp-3680]
  mov rdi, rax
  call rt_str_concat
  mov qword ptr [rbp-3712], rax
  lea rax, [rip + .Llit_49]
  mov rsi, rax
  mov rdi, [rbp-3712]
  call rt_str_concat
  mov qword ptr [rbp-3712], rax
  mov qword ptr [rbp-3720], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-3728], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-3720]
  mov rdx, [rbp-3728]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L211
  .L210:
  call rt_alloc16
  mov qword ptr [rbp-3736], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  .L211:
  jmp .L209
  .L208:
  call rt_alloc16
  mov qword ptr [rbp-3744], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  .L209:
  jmp .L207
  .L206:
  call rt_alloc16
  mov qword ptr [rbp-3752], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  .L207:
  jmp .L205
  .L204:
  mov rax, [rbp-16]
  mov qword ptr [rbp-3760], rax
  lea rax, [rip + .Llit_104]
  mov qword ptr [rbp-3768], rax
  mov rdi, [rbp-3760]
  mov rsi, rax
  call rt_str_eq
  test rax, rax
  je .L212
  mov rax, [rbp-24]
  mov qword ptr [rbp-3776], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-3784], rax
  cmp qword ptr [rbp-3784], 1
  jne .L214
  mov rdx, [rbp-3776]
  mov rax, [rdx+8]
  mov qword ptr [rbp-3792], rax
  mov rdx, [rbp-3776]
  mov rax, [rdx+16]
  mov qword ptr [rbp-3808], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-3816], rax
  cmp qword ptr [rbp-3816], 1
  jne .L216
  mov rdx, [rbp-3808]
  mov rax, [rdx+8]
  mov qword ptr [rbp-3824], rax
  mov rdx, [rbp-3808]
  mov rdx, [rdx+16]
  mov rax, [rdx]
  mov qword ptr [rbp-3848], rax
  cmp qword ptr [rbp-3848], 0
  jne .L218
  lea rax, [rip + .Llit_47]
  mov qword ptr [rbp-3856], rax
  mov rsi, [rbp-3792]
  mov rdi, rax
  call rt_str_concat
  mov qword ptr [rbp-3856], rax
  lea rax, [rip + .Llit_99]
  mov rsi, rax
  mov rdi, [rbp-3856]
  call rt_str_concat
  mov qword ptr [rbp-3856], rax
  mov rsi, [rbp-3824]
  mov rdi, rax
  call rt_str_concat
  mov qword ptr [rbp-3856], rax
  lea rax, [rip + .Llit_49]
  mov rsi, rax
  mov rdi, [rbp-3856]
  call rt_str_concat
  mov qword ptr [rbp-3856], rax
  mov qword ptr [rbp-3864], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-3872], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-3864]
  mov rdx, [rbp-3872]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L219
  .L218:
  call rt_alloc16
  mov qword ptr [rbp-3880], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  .L219:
  jmp .L217
  .L216:
  call rt_alloc16
  mov qword ptr [rbp-3888], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  .L217:
  jmp .L215
  .L214:
  call rt_alloc16
  mov qword ptr [rbp-3896], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  .L215:
  jmp .L213
  .L212:
  mov rax, [rbp-16]
  mov qword ptr [rbp-3904], rax
  lea rax, [rip + .Llit_105]
  mov qword ptr [rbp-3912], rax
  mov rdi, [rbp-3904]
  mov rsi, rax
  call rt_str_eq
  test rax, rax
  je .L220
  mov rax, [rbp-24]
  mov qword ptr [rbp-3920], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-3928], rax
  cmp qword ptr [rbp-3928], 1
  jne .L222
  mov rdx, [rbp-3920]
  mov rax, [rdx+8]
  mov qword ptr [rbp-3936], rax
  mov rdx, [rbp-3920]
  mov rax, [rdx+16]
  mov qword ptr [rbp-3952], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-3960], rax
  cmp qword ptr [rbp-3960], 1
  jne .L224
  mov rdx, [rbp-3952]
  mov rax, [rdx+8]
  mov qword ptr [rbp-3968], rax
  mov rdx, [rbp-3952]
  mov rdx, [rdx+16]
  mov rax, [rdx]
  mov qword ptr [rbp-3992], rax
  cmp qword ptr [rbp-3992], 0
  jne .L226
  lea rax, [rip + .Llit_47]
  mov qword ptr [rbp-4000], rax
  mov rsi, [rbp-3936]
  mov rdi, rax
  call rt_str_concat
  mov qword ptr [rbp-4000], rax
  lea rax, [rip + .Llit_101]
  mov rsi, rax
  mov rdi, [rbp-4000]
  call rt_str_concat
  mov qword ptr [rbp-4000], rax
  mov rsi, [rbp-3968]
  mov rdi, rax
  call rt_str_concat
  mov qword ptr [rbp-4000], rax
  lea rax, [rip + .Llit_49]
  mov rsi, rax
  mov rdi, [rbp-4000]
  call rt_str_concat
  mov qword ptr [rbp-4000], rax
  mov qword ptr [rbp-4008], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-4016], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-4008]
  mov rdx, [rbp-4016]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L227
  .L226:
  call rt_alloc16
  mov qword ptr [rbp-4024], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  .L227:
  jmp .L225
  .L224:
  call rt_alloc16
  mov qword ptr [rbp-4032], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  .L225:
  jmp .L223
  .L222:
  call rt_alloc16
  mov qword ptr [rbp-4040], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  .L223:
  jmp .L221
  .L220:
  mov rax, [rbp-16]
  mov qword ptr [rbp-4048], rax
  lea rax, [rip + .Llit_106]
  mov qword ptr [rbp-4056], rax
  mov rdi, [rbp-4048]
  mov rsi, rax
  call rt_str_eq
  test rax, rax
  je .L228
  mov rax, [rbp-24]
  mov qword ptr [rbp-4064], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-4072], rax
  cmp qword ptr [rbp-4072], 1
  jne .L230
  mov rdx, [rbp-4064]
  mov rax, [rdx+8]
  mov qword ptr [rbp-4080], rax
  mov rdx, [rbp-4064]
  mov rax, [rdx+16]
  mov qword ptr [rbp-4096], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-4104], rax
  cmp qword ptr [rbp-4104], 1
  jne .L232
  mov rdx, [rbp-4096]
  mov rax, [rdx+8]
  mov qword ptr [rbp-4112], rax
  mov rdx, [rbp-4096]
  mov rdx, [rdx+16]
  mov rax, [rdx]
  mov qword ptr [rbp-4136], rax
  cmp qword ptr [rbp-4136], 0
  jne .L234
  lea rax, [rip + .Llit_107]
  mov qword ptr [rbp-4144], rax
  mov rsi, [rbp-4080]
  mov rdi, rax
  call rt_str_concat
  mov qword ptr [rbp-4144], rax
  lea rax, [rip + .Llit_108]
  mov rsi, rax
  mov rdi, [rbp-4144]
  call rt_str_concat
  mov qword ptr [rbp-4144], rax
  mov rsi, [rbp-4112]
  mov rdi, rax
  call rt_str_concat
  mov qword ptr [rbp-4144], rax
  lea rax, [rip + .Llit_109]
  mov rsi, rax
  mov rdi, [rbp-4144]
  call rt_str_concat
  mov qword ptr [rbp-4144], rax
  mov qword ptr [rbp-4152], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-4160], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-4152]
  mov rdx, [rbp-4160]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L235
  .L234:
  call rt_alloc16
  mov qword ptr [rbp-4168], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  .L235:
  jmp .L233
  .L232:
  call rt_alloc16
  mov qword ptr [rbp-4176], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  .L233:
  jmp .L231
  .L230:
  call rt_alloc16
  mov qword ptr [rbp-4184], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  .L231:
  jmp .L229
  .L228:
  mov rax, [rbp-16]
  mov qword ptr [rbp-4192], rax
  lea rax, [rip + .Llit_110]
  mov qword ptr [rbp-4200], rax
  mov rdi, [rbp-4192]
  mov rsi, rax
  call rt_str_eq
  test rax, rax
  je .L236
  mov rax, [rbp-24]
  mov qword ptr [rbp-4208], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-4216], rax
  cmp qword ptr [rbp-4216], 1
  jne .L238
  mov rdx, [rbp-4208]
  mov rax, [rdx+8]
  mov qword ptr [rbp-4224], rax
  mov rdx, [rbp-4208]
  mov rax, [rdx+16]
  mov qword ptr [rbp-4240], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-4248], rax
  cmp qword ptr [rbp-4248], 1
  jne .L240
  mov rdx, [rbp-4240]
  mov rax, [rdx+8]
  mov qword ptr [rbp-4256], rax
  mov rdx, [rbp-4240]
  mov rdx, [rdx+16]
  mov rax, [rdx]
  mov qword ptr [rbp-4280], rax
  cmp qword ptr [rbp-4280], 0
  jne .L242
  lea rax, [rip + .Llit_107]
  mov qword ptr [rbp-4288], rax
  mov rsi, [rbp-4224]
  mov rdi, rax
  call rt_str_concat
  mov qword ptr [rbp-4288], rax
  lea rax, [rip + .Llit_108]
  mov rsi, rax
  mov rdi, [rbp-4288]
  call rt_str_concat
  mov qword ptr [rbp-4288], rax
  mov rsi, [rbp-4256]
  mov rdi, rax
  call rt_str_concat
  mov qword ptr [rbp-4288], rax
  lea rax, [rip + .Llit_111]
  mov rsi, rax
  mov rdi, [rbp-4288]
  call rt_str_concat
  mov qword ptr [rbp-4288], rax
  mov qword ptr [rbp-4296], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-4304], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-4296]
  mov rdx, [rbp-4304]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L243
  .L242:
  call rt_alloc16
  mov qword ptr [rbp-4312], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  .L243:
  jmp .L241
  .L240:
  call rt_alloc16
  mov qword ptr [rbp-4320], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  .L241:
  jmp .L239
  .L238:
  call rt_alloc16
  mov qword ptr [rbp-4328], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  .L239:
  jmp .L237
  .L236:
  mov rax, [rbp-16]
  mov qword ptr [rbp-4336], rax
  lea rax, [rip + .Llit_112]
  mov qword ptr [rbp-4344], rax
  mov rdi, [rbp-4336]
  mov rsi, rax
  call rt_str_eq
  test rax, rax
  je .L244
  mov rax, [rbp-24]
  mov qword ptr [rbp-4352], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-4360], rax
  cmp qword ptr [rbp-4360], 1
  jne .L246
  mov rdx, [rbp-4352]
  mov rax, [rdx+8]
  mov qword ptr [rbp-4368], rax
  mov rdx, [rbp-4352]
  mov rax, [rdx+16]
  mov qword ptr [rbp-4384], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-4392], rax
  cmp qword ptr [rbp-4392], 1
  jne .L248
  mov rdx, [rbp-4384]
  mov rax, [rdx+8]
  mov qword ptr [rbp-4400], rax
  mov rdx, [rbp-4384]
  mov rdx, [rdx+16]
  mov rax, [rdx]
  mov qword ptr [rbp-4424], rax
  cmp qword ptr [rbp-4424], 0
  jne .L250
  lea rax, [rip + .Llit_107]
  mov qword ptr [rbp-4432], rax
  mov rsi, [rbp-4368]
  mov rdi, rax
  call rt_str_concat
  mov qword ptr [rbp-4432], rax
  lea rax, [rip + .Llit_108]
  mov rsi, rax
  mov rdi, [rbp-4432]
  call rt_str_concat
  mov qword ptr [rbp-4432], rax
  mov rsi, [rbp-4400]
  mov rdi, rax
  call rt_str_concat
  mov qword ptr [rbp-4432], rax
  lea rax, [rip + .Llit_113]
  mov rsi, rax
  mov rdi, [rbp-4432]
  call rt_str_concat
  mov qword ptr [rbp-4432], rax
  mov qword ptr [rbp-4440], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-4448], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-4440]
  mov rdx, [rbp-4448]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L251
  .L250:
  call rt_alloc16
  mov qword ptr [rbp-4456], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  .L251:
  jmp .L249
  .L248:
  call rt_alloc16
  mov qword ptr [rbp-4464], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  .L249:
  jmp .L247
  .L246:
  call rt_alloc16
  mov qword ptr [rbp-4472], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  .L247:
  jmp .L245
  .L244:
  mov rax, [rbp-16]
  mov qword ptr [rbp-4480], rax
  lea rax, [rip + .Llit_114]
  mov qword ptr [rbp-4488], rax
  mov rdi, [rbp-4480]
  mov rsi, rax
  call rt_str_eq
  test rax, rax
  je .L252
  mov rax, [rbp-24]
  mov qword ptr [rbp-4496], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-4504], rax
  cmp qword ptr [rbp-4504], 1
  jne .L254
  mov rdx, [rbp-4496]
  mov rax, [rdx+8]
  mov qword ptr [rbp-4512], rax
  mov rdx, [rbp-4496]
  mov rax, [rdx+16]
  mov qword ptr [rbp-4528], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-4536], rax
  cmp qword ptr [rbp-4536], 1
  jne .L256
  mov rdx, [rbp-4528]
  mov rax, [rdx+8]
  mov qword ptr [rbp-4544], rax
  mov rdx, [rbp-4528]
  mov rdx, [rdx+16]
  mov rax, [rdx]
  mov qword ptr [rbp-4568], rax
  cmp qword ptr [rbp-4568], 0
  jne .L258
  lea rax, [rip + .Llit_107]
  mov qword ptr [rbp-4576], rax
  mov rsi, [rbp-4512]
  mov rdi, rax
  call rt_str_concat
  mov qword ptr [rbp-4576], rax
  lea rax, [rip + .Llit_108]
  mov rsi, rax
  mov rdi, [rbp-4576]
  call rt_str_concat
  mov qword ptr [rbp-4576], rax
  mov rsi, [rbp-4544]
  mov rdi, rax
  call rt_str_concat
  mov qword ptr [rbp-4576], rax
  lea rax, [rip + .Llit_115]
  mov rsi, rax
  mov rdi, [rbp-4576]
  call rt_str_concat
  mov qword ptr [rbp-4576], rax
  mov qword ptr [rbp-4584], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-4592], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-4584]
  mov rdx, [rbp-4592]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L259
  .L258:
  call rt_alloc16
  mov qword ptr [rbp-4600], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  .L259:
  jmp .L257
  .L256:
  call rt_alloc16
  mov qword ptr [rbp-4608], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  .L257:
  jmp .L255
  .L254:
  call rt_alloc16
  mov qword ptr [rbp-4616], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  .L255:
  jmp .L253
  .L252:
  mov rax, [rbp-16]
  mov qword ptr [rbp-4624], rax
  lea rax, [rip + .Llit_116]
  mov qword ptr [rbp-4632], rax
  mov rdi, [rbp-4624]
  mov rsi, rax
  call rt_str_eq
  test rax, rax
  je .L260
  mov rax, [rbp-24]
  mov qword ptr [rbp-4640], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-4648], rax
  cmp qword ptr [rbp-4648], 1
  jne .L262
  mov rdx, [rbp-4640]
  mov rax, [rdx+8]
  mov qword ptr [rbp-4656], rax
  mov rdx, [rbp-4640]
  mov rax, [rdx+16]
  mov qword ptr [rbp-4672], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-4680], rax
  cmp qword ptr [rbp-4680], 1
  jne .L264
  mov rdx, [rbp-4672]
  mov rax, [rdx+8]
  mov qword ptr [rbp-4688], rax
  mov rdx, [rbp-4672]
  mov rdx, [rdx+16]
  mov rax, [rdx]
  mov qword ptr [rbp-4712], rax
  cmp qword ptr [rbp-4712], 0
  jne .L266
  lea rax, [rip + .Llit_47]
  mov qword ptr [rbp-4720], rax
  mov rsi, [rbp-4656]
  mov rdi, rax
  call rt_str_concat
  mov qword ptr [rbp-4720], rax
  lea rax, [rip + .Llit_117]
  mov rsi, rax
  mov rdi, [rbp-4720]
  call rt_str_concat
  mov qword ptr [rbp-4720], rax
  mov rsi, [rbp-4688]
  mov rdi, rax
  call rt_str_concat
  mov qword ptr [rbp-4720], rax
  lea rax, [rip + .Llit_49]
  mov rsi, rax
  mov rdi, [rbp-4720]
  call rt_str_concat
  mov qword ptr [rbp-4720], rax
  mov qword ptr [rbp-4728], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-4736], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-4728]
  mov rdx, [rbp-4736]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L267
  .L266:
  call rt_alloc16
  mov qword ptr [rbp-4744], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  .L267:
  jmp .L265
  .L264:
  call rt_alloc16
  mov qword ptr [rbp-4752], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  .L265:
  jmp .L263
  .L262:
  call rt_alloc16
  mov qword ptr [rbp-4760], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  .L263:
  jmp .L261
  .L260:
  mov rax, [rbp-16]
  mov qword ptr [rbp-4768], rax
  lea rax, [rip + .Llit_118]
  mov qword ptr [rbp-4776], rax
  mov rdi, [rbp-4768]
  mov rsi, rax
  call rt_str_eq
  test rax, rax
  je .L268
  mov rax, [rbp-24]
  mov qword ptr [rbp-4784], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-4792], rax
  cmp qword ptr [rbp-4792], 1
  jne .L270
  mov rdx, [rbp-4784]
  mov rax, [rdx+8]
  mov qword ptr [rbp-4800], rax
  mov rdx, [rbp-4784]
  mov rax, [rdx+16]
  mov qword ptr [rbp-4816], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-4824], rax
  cmp qword ptr [rbp-4824], 1
  jne .L272
  mov rdx, [rbp-4816]
  mov rax, [rdx+8]
  mov qword ptr [rbp-4832], rax
  mov rdx, [rbp-4816]
  mov rdx, [rdx+16]
  mov rax, [rdx]
  mov qword ptr [rbp-4856], rax
  cmp qword ptr [rbp-4856], 0
  jne .L274
  lea rax, [rip + .Llit_47]
  mov qword ptr [rbp-4864], rax
  mov rsi, [rbp-4800]
  mov rdi, rax
  call rt_str_concat
  mov qword ptr [rbp-4864], rax
  lea rax, [rip + .Llit_119]
  mov rsi, rax
  mov rdi, [rbp-4864]
  call rt_str_concat
  mov qword ptr [rbp-4864], rax
  mov rsi, [rbp-4832]
  mov rdi, rax
  call rt_str_concat
  mov qword ptr [rbp-4864], rax
  lea rax, [rip + .Llit_49]
  mov rsi, rax
  mov rdi, [rbp-4864]
  call rt_str_concat
  mov qword ptr [rbp-4864], rax
  mov qword ptr [rbp-4872], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-4880], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-4872]
  mov rdx, [rbp-4880]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L275
  .L274:
  call rt_alloc16
  mov qword ptr [rbp-4888], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  .L275:
  jmp .L273
  .L272:
  call rt_alloc16
  mov qword ptr [rbp-4896], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  .L273:
  jmp .L271
  .L270:
  call rt_alloc16
  mov qword ptr [rbp-4904], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  .L271:
  jmp .L269
  .L268:
  mov rax, [rbp-16]
  mov qword ptr [rbp-4912], rax
  lea rax, [rip + .Llit_120]
  mov qword ptr [rbp-4920], rax
  mov rdi, [rbp-4912]
  mov rsi, rax
  call rt_str_eq
  test rax, rax
  je .L276
  mov rax, [rbp-24]
  mov qword ptr [rbp-4928], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-4936], rax
  cmp qword ptr [rbp-4936], 1
  jne .L278
  mov rdx, [rbp-4928]
  mov rax, [rdx+8]
  mov qword ptr [rbp-4944], rax
  mov rdx, [rbp-4928]
  mov rax, [rdx+16]
  mov qword ptr [rbp-4960], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-4968], rax
  cmp qword ptr [rbp-4968], 1
  jne .L280
  mov rdx, [rbp-4960]
  mov rax, [rdx+8]
  mov qword ptr [rbp-4976], rax
  mov rdx, [rbp-4960]
  mov rdx, [rdx+16]
  mov rax, [rdx]
  mov qword ptr [rbp-5000], rax
  cmp qword ptr [rbp-5000], 0
  jne .L282
  lea rax, [rip + .Llit_47]
  mov qword ptr [rbp-5008], rax
  mov rsi, [rbp-4944]
  mov rdi, rax
  call rt_str_concat
  mov qword ptr [rbp-5008], rax
  lea rax, [rip + .Llit_121]
  mov rsi, rax
  mov rdi, [rbp-5008]
  call rt_str_concat
  mov qword ptr [rbp-5008], rax
  mov rsi, [rbp-4976]
  mov rdi, rax
  call rt_str_concat
  mov qword ptr [rbp-5008], rax
  lea rax, [rip + .Llit_49]
  mov rsi, rax
  mov rdi, [rbp-5008]
  call rt_str_concat
  mov qword ptr [rbp-5008], rax
  mov qword ptr [rbp-5016], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-5024], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-5016]
  mov rdx, [rbp-5024]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L283
  .L282:
  call rt_alloc16
  mov qword ptr [rbp-5032], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  .L283:
  jmp .L281
  .L280:
  call rt_alloc16
  mov qword ptr [rbp-5040], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  .L281:
  jmp .L279
  .L278:
  call rt_alloc16
  mov qword ptr [rbp-5048], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  .L279:
  jmp .L277
  .L276:
  mov rax, [rbp-16]
  mov qword ptr [rbp-5056], rax
  lea rax, [rip + .Llit_122]
  mov qword ptr [rbp-5064], rax
  mov rdi, [rbp-5056]
  mov rsi, rax
  call rt_str_eq
  test rax, rax
  je .L284
  mov rax, [rbp-24]
  mov qword ptr [rbp-5072], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-5080], rax
  cmp qword ptr [rbp-5080], 1
  jne .L286
  mov rdx, [rbp-5072]
  mov rax, [rdx+8]
  mov qword ptr [rbp-5088], rax
  mov rdx, [rbp-5072]
  mov rax, [rdx+16]
  mov qword ptr [rbp-5104], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-5112], rax
  cmp qword ptr [rbp-5112], 1
  jne .L288
  mov rdx, [rbp-5104]
  mov rax, [rdx+8]
  mov qword ptr [rbp-5120], rax
  mov rdx, [rbp-5104]
  mov rdx, [rdx+16]
  mov rax, [rdx]
  mov qword ptr [rbp-5144], rax
  cmp qword ptr [rbp-5144], 0
  jne .L290
  lea rax, [rip + .Llit_47]
  mov qword ptr [rbp-5152], rax
  mov rsi, [rbp-5088]
  mov rdi, rax
  call rt_str_concat
  mov qword ptr [rbp-5152], rax
  lea rax, [rip + .Llit_123]
  mov rsi, rax
  mov rdi, [rbp-5152]
  call rt_str_concat
  mov qword ptr [rbp-5152], rax
  mov rsi, [rbp-5120]
  mov rdi, rax
  call rt_str_concat
  mov qword ptr [rbp-5152], rax
  lea rax, [rip + .Llit_49]
  mov rsi, rax
  mov rdi, [rbp-5152]
  call rt_str_concat
  mov qword ptr [rbp-5152], rax
  mov qword ptr [rbp-5160], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-5168], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-5160]
  mov rdx, [rbp-5168]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L291
  .L290:
  call rt_alloc16
  mov qword ptr [rbp-5176], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  .L291:
  jmp .L289
  .L288:
  call rt_alloc16
  mov qword ptr [rbp-5184], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  .L289:
  jmp .L287
  .L286:
  call rt_alloc16
  mov qword ptr [rbp-5192], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  .L287:
  jmp .L285
  .L284:
  mov rax, [rbp-16]
  mov qword ptr [rbp-5200], rax
  lea rax, [rip + .Llit_124]
  mov qword ptr [rbp-5208], rax
  mov rdi, [rbp-5200]
  mov rsi, rax
  call rt_str_eq
  test rax, rax
  je .L292
  mov rax, [rbp-24]
  mov qword ptr [rbp-5216], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-5224], rax
  cmp qword ptr [rbp-5224], 1
  jne .L294
  mov rdx, [rbp-5216]
  mov rax, [rdx+8]
  mov qword ptr [rbp-5232], rax
  mov rdx, [rbp-5216]
  mov rax, [rdx+16]
  mov qword ptr [rbp-5248], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-5256], rax
  cmp qword ptr [rbp-5256], 1
  jne .L296
  mov rdx, [rbp-5248]
  mov rax, [rdx+8]
  mov qword ptr [rbp-5264], rax
  mov rdx, [rbp-5248]
  mov rdx, [rdx+16]
  mov rax, [rdx]
  mov qword ptr [rbp-5288], rax
  cmp qword ptr [rbp-5288], 0
  jne .L298
  lea rax, [rip + .Llit_47]
  mov qword ptr [rbp-5296], rax
  mov rsi, [rbp-5232]
  mov rdi, rax
  call rt_str_concat
  mov qword ptr [rbp-5296], rax
  lea rax, [rip + .Llit_89]
  mov rsi, rax
  mov rdi, [rbp-5296]
  call rt_str_concat
  mov qword ptr [rbp-5296], rax
  mov rsi, [rbp-5264]
  mov rdi, rax
  call rt_str_concat
  mov qword ptr [rbp-5296], rax
  lea rax, [rip + .Llit_49]
  mov rsi, rax
  mov rdi, [rbp-5296]
  call rt_str_concat
  mov qword ptr [rbp-5296], rax
  mov qword ptr [rbp-5304], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-5312], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-5304]
  mov rdx, [rbp-5312]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L299
  .L298:
  call rt_alloc16
  mov qword ptr [rbp-5320], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  .L299:
  jmp .L297
  .L296:
  call rt_alloc16
  mov qword ptr [rbp-5328], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  .L297:
  jmp .L295
  .L294:
  call rt_alloc16
  mov qword ptr [rbp-5336], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  .L295:
  jmp .L293
  .L292:
  mov rax, [rbp-16]
  mov qword ptr [rbp-5344], rax
  lea rax, [rip + .Llit_125]
  mov qword ptr [rbp-5352], rax
  mov rdi, [rbp-5344]
  mov rsi, rax
  call rt_str_eq
  test rax, rax
  je .L300
  mov rax, [rbp-24]
  mov qword ptr [rbp-5360], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-5368], rax
  cmp qword ptr [rbp-5368], 1
  jne .L302
  mov rdx, [rbp-5360]
  mov rax, [rdx+8]
  mov qword ptr [rbp-5376], rax
  mov rdx, [rbp-5360]
  mov rax, [rdx+16]
  mov qword ptr [rbp-5392], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-5400], rax
  cmp qword ptr [rbp-5400], 1
  jne .L304
  mov rdx, [rbp-5392]
  mov rax, [rdx+8]
  mov qword ptr [rbp-5408], rax
  mov rdx, [rbp-5392]
  mov rdx, [rdx+16]
  mov rax, [rdx]
  mov qword ptr [rbp-5432], rax
  cmp qword ptr [rbp-5432], 0
  jne .L306
  lea rax, [rip + .Llit_47]
  mov qword ptr [rbp-5440], rax
  mov rsi, [rbp-5376]
  mov rdi, rax
  call rt_str_concat
  mov qword ptr [rbp-5440], rax
  lea rax, [rip + .Llit_91]
  mov rsi, rax
  mov rdi, [rbp-5440]
  call rt_str_concat
  mov qword ptr [rbp-5440], rax
  mov rsi, [rbp-5408]
  mov rdi, rax
  call rt_str_concat
  mov qword ptr [rbp-5440], rax
  lea rax, [rip + .Llit_49]
  mov rsi, rax
  mov rdi, [rbp-5440]
  call rt_str_concat
  mov qword ptr [rbp-5440], rax
  mov qword ptr [rbp-5448], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-5456], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-5448]
  mov rdx, [rbp-5456]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L307
  .L306:
  call rt_alloc16
  mov qword ptr [rbp-5464], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  .L307:
  jmp .L305
  .L304:
  call rt_alloc16
  mov qword ptr [rbp-5472], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  .L305:
  jmp .L303
  .L302:
  call rt_alloc16
  mov qword ptr [rbp-5480], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  .L303:
  jmp .L301
  .L300:
  mov rax, [rbp-16]
  mov qword ptr [rbp-5488], rax
  lea rax, [rip + .Llit_126]
  mov qword ptr [rbp-5496], rax
  mov rdi, [rbp-5488]
  mov rsi, rax
  call rt_str_eq
  test rax, rax
  je .L308
  mov rax, [rbp-24]
  mov qword ptr [rbp-5504], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-5512], rax
  cmp qword ptr [rbp-5512], 1
  jne .L310
  mov rdx, [rbp-5504]
  mov rax, [rdx+8]
  mov qword ptr [rbp-5520], rax
  mov rdx, [rbp-5504]
  mov rax, [rdx+16]
  mov qword ptr [rbp-5536], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-5544], rax
  cmp qword ptr [rbp-5544], 1
  jne .L312
  mov rdx, [rbp-5536]
  mov rax, [rdx+8]
  mov qword ptr [rbp-5552], rax
  mov rdx, [rbp-5536]
  mov rdx, [rdx+16]
  mov rax, [rdx]
  mov qword ptr [rbp-5576], rax
  cmp qword ptr [rbp-5576], 0
  jne .L314
  lea rax, [rip + .Llit_47]
  mov qword ptr [rbp-5584], rax
  mov rsi, [rbp-5520]
  mov rdi, rax
  call rt_str_concat
  mov qword ptr [rbp-5584], rax
  lea rax, [rip + .Llit_95]
  mov rsi, rax
  mov rdi, [rbp-5584]
  call rt_str_concat
  mov qword ptr [rbp-5584], rax
  mov rsi, [rbp-5552]
  mov rdi, rax
  call rt_str_concat
  mov qword ptr [rbp-5584], rax
  lea rax, [rip + .Llit_49]
  mov rsi, rax
  mov rdi, [rbp-5584]
  call rt_str_concat
  mov qword ptr [rbp-5584], rax
  mov qword ptr [rbp-5592], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-5600], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-5592]
  mov rdx, [rbp-5600]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L315
  .L314:
  call rt_alloc16
  mov qword ptr [rbp-5608], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  .L315:
  jmp .L313
  .L312:
  call rt_alloc16
  mov qword ptr [rbp-5616], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  .L313:
  jmp .L311
  .L310:
  call rt_alloc16
  mov qword ptr [rbp-5624], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  .L311:
  jmp .L309
  .L308:
  mov rax, [rbp-16]
  mov qword ptr [rbp-5632], rax
  lea rax, [rip + .Llit_127]
  mov qword ptr [rbp-5640], rax
  mov rdi, [rbp-5632]
  mov rsi, rax
  call rt_str_eq
  test rax, rax
  je .L316
  mov rax, [rbp-24]
  mov qword ptr [rbp-5648], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-5656], rax
  cmp qword ptr [rbp-5656], 1
  jne .L318
  mov rdx, [rbp-5648]
  mov rax, [rdx+8]
  mov qword ptr [rbp-5664], rax
  mov rdx, [rbp-5648]
  mov rax, [rdx+16]
  mov qword ptr [rbp-5680], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-5688], rax
  cmp qword ptr [rbp-5688], 1
  jne .L320
  mov rdx, [rbp-5680]
  mov rax, [rdx+8]
  mov qword ptr [rbp-5696], rax
  mov rdx, [rbp-5680]
  mov rdx, [rdx+16]
  mov rax, [rdx]
  mov qword ptr [rbp-5720], rax
  cmp qword ptr [rbp-5720], 0
  jne .L322
  lea rax, [rip + .Llit_47]
  mov qword ptr [rbp-5728], rax
  mov rsi, [rbp-5664]
  mov rdi, rax
  call rt_str_concat
  mov qword ptr [rbp-5728], rax
  lea rax, [rip + .Llit_97]
  mov rsi, rax
  mov rdi, [rbp-5728]
  call rt_str_concat
  mov qword ptr [rbp-5728], rax
  mov rsi, [rbp-5696]
  mov rdi, rax
  call rt_str_concat
  mov qword ptr [rbp-5728], rax
  lea rax, [rip + .Llit_49]
  mov rsi, rax
  mov rdi, [rbp-5728]
  call rt_str_concat
  mov qword ptr [rbp-5728], rax
  mov qword ptr [rbp-5736], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-5744], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-5736]
  mov rdx, [rbp-5744]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L323
  .L322:
  call rt_alloc16
  mov qword ptr [rbp-5752], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  .L323:
  jmp .L321
  .L320:
  call rt_alloc16
  mov qword ptr [rbp-5760], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  .L321:
  jmp .L319
  .L318:
  call rt_alloc16
  mov qword ptr [rbp-5768], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  .L319:
  jmp .L317
  .L316:
  mov rax, [rbp-16]
  mov qword ptr [rbp-5776], rax
  lea rax, [rip + .Llit_128]
  mov qword ptr [rbp-5784], rax
  mov rdi, [rbp-5776]
  mov rsi, rax
  call rt_str_eq
  test rax, rax
  je .L324
  mov rax, [rbp-24]
  mov qword ptr [rbp-5792], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-5800], rax
  cmp qword ptr [rbp-5800], 1
  jne .L326
  mov rdx, [rbp-5792]
  mov rax, [rdx+8]
  mov qword ptr [rbp-5808], rax
  mov rdx, [rbp-5792]
  mov rax, [rdx+16]
  mov qword ptr [rbp-5824], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-5832], rax
  cmp qword ptr [rbp-5832], 1
  jne .L328
  mov rdx, [rbp-5824]
  mov rax, [rdx+8]
  mov qword ptr [rbp-5840], rax
  mov rdx, [rbp-5824]
  mov rdx, [rdx+16]
  mov rax, [rdx]
  mov qword ptr [rbp-5864], rax
  cmp qword ptr [rbp-5864], 0
  jne .L330
  lea rax, [rip + .Llit_47]
  mov qword ptr [rbp-5872], rax
  mov rsi, [rbp-5808]
  mov rdi, rax
  call rt_str_concat
  mov qword ptr [rbp-5872], rax
  lea rax, [rip + .Llit_99]
  mov rsi, rax
  mov rdi, [rbp-5872]
  call rt_str_concat
  mov qword ptr [rbp-5872], rax
  mov rsi, [rbp-5840]
  mov rdi, rax
  call rt_str_concat
  mov qword ptr [rbp-5872], rax
  lea rax, [rip + .Llit_49]
  mov rsi, rax
  mov rdi, [rbp-5872]
  call rt_str_concat
  mov qword ptr [rbp-5872], rax
  mov qword ptr [rbp-5880], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-5888], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-5880]
  mov rdx, [rbp-5888]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L331
  .L330:
  call rt_alloc16
  mov qword ptr [rbp-5896], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  .L331:
  jmp .L329
  .L328:
  call rt_alloc16
  mov qword ptr [rbp-5904], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  .L329:
  jmp .L327
  .L326:
  call rt_alloc16
  mov qword ptr [rbp-5912], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  .L327:
  jmp .L325
  .L324:
  mov rax, [rbp-16]
  mov qword ptr [rbp-5920], rax
  lea rax, [rip + .Llit_129]
  mov qword ptr [rbp-5928], rax
  mov rdi, [rbp-5920]
  mov rsi, rax
  call rt_str_eq
  test rax, rax
  je .L332
  mov rax, [rbp-24]
  mov qword ptr [rbp-5936], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-5944], rax
  cmp qword ptr [rbp-5944], 1
  jne .L334
  mov rdx, [rbp-5936]
  mov rax, [rdx+8]
  mov qword ptr [rbp-5952], rax
  mov rdx, [rbp-5936]
  mov rax, [rdx+16]
  mov qword ptr [rbp-5968], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-5976], rax
  cmp qword ptr [rbp-5976], 1
  jne .L336
  mov rdx, [rbp-5968]
  mov rax, [rdx+8]
  mov qword ptr [rbp-5984], rax
  mov rdx, [rbp-5968]
  mov rdx, [rdx+16]
  mov rax, [rdx]
  mov qword ptr [rbp-6008], rax
  cmp qword ptr [rbp-6008], 0
  jne .L338
  lea rax, [rip + .Llit_47]
  mov qword ptr [rbp-6016], rax
  mov rsi, [rbp-5952]
  mov rdi, rax
  call rt_str_concat
  mov qword ptr [rbp-6016], rax
  lea rax, [rip + .Llit_101]
  mov rsi, rax
  mov rdi, [rbp-6016]
  call rt_str_concat
  mov qword ptr [rbp-6016], rax
  mov rsi, [rbp-5984]
  mov rdi, rax
  call rt_str_concat
  mov qword ptr [rbp-6016], rax
  lea rax, [rip + .Llit_49]
  mov rsi, rax
  mov rdi, [rbp-6016]
  call rt_str_concat
  mov qword ptr [rbp-6016], rax
  mov qword ptr [rbp-6024], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-6032], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-6024]
  mov rdx, [rbp-6032]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L339
  .L338:
  call rt_alloc16
  mov qword ptr [rbp-6040], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  .L339:
  jmp .L337
  .L336:
  call rt_alloc16
  mov qword ptr [rbp-6048], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  .L337:
  jmp .L335
  .L334:
  call rt_alloc16
  mov qword ptr [rbp-6056], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  .L335:
  jmp .L333
  .L332:
  mov rax, [rbp-16]
  mov qword ptr [rbp-6064], rax
  lea rax, [rip + .Llit_130]
  mov qword ptr [rbp-6072], rax
  mov rdi, [rbp-6064]
  mov rsi, rax
  call rt_str_eq
  test rax, rax
  je .L340
  mov rax, [rbp-24]
  mov qword ptr [rbp-6080], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-6088], rax
  cmp qword ptr [rbp-6088], 1
  jne .L342
  mov rdx, [rbp-6080]
  mov rax, [rdx+8]
  mov qword ptr [rbp-6096], rax
  mov rdx, [rbp-6080]
  mov rdx, [rdx+16]
  mov rax, [rdx]
  mov qword ptr [rbp-6120], rax
  cmp qword ptr [rbp-6120], 0
  jne .L344
  mov rax, [rbp-6096]
  mov qword ptr [rbp-6128], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-6136], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-6128]
  mov rdx, [rbp-6136]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L345
  .L344:
  call rt_alloc16
  mov qword ptr [rbp-6144], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  .L345:
  jmp .L343
  .L342:
  call rt_alloc16
  mov qword ptr [rbp-6152], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  .L343:
  jmp .L341
  .L340:
  mov rax, [rbp-16]
  mov qword ptr [rbp-6160], rax
  lea rax, [rip + .Llit_131]
  mov qword ptr [rbp-6168], rax
  mov rdi, [rbp-6160]
  mov rsi, rax
  call rt_str_eq
  test rax, rax
  je .L346
  mov rax, [rbp-24]
  mov qword ptr [rbp-6176], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-6184], rax
  cmp qword ptr [rbp-6184], 1
  jne .L348
  mov rdx, [rbp-6176]
  mov rax, [rdx+8]
  mov qword ptr [rbp-6192], rax
  mov rdx, [rbp-6176]
  mov rdx, [rdx+16]
  mov rax, [rdx]
  mov qword ptr [rbp-6216], rax
  cmp qword ptr [rbp-6216], 0
  jne .L350
  lea rax, [rip + .Llit_132]
  mov qword ptr [rbp-6224], rax
  mov rsi, [rbp-6192]
  mov rdi, rax
  call rt_str_concat
  mov qword ptr [rbp-6224], rax
  lea rax, [rip + .Llit_49]
  mov rsi, rax
  mov rdi, [rbp-6224]
  call rt_str_concat
  mov qword ptr [rbp-6224], rax
  mov qword ptr [rbp-6232], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-6240], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-6232]
  mov rdx, [rbp-6240]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L351
  .L350:
  call rt_alloc16
  mov qword ptr [rbp-6248], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  .L351:
  jmp .L349
  .L348:
  call rt_alloc16
  mov qword ptr [rbp-6256], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  .L349:
  jmp .L347
  .L346:
  mov rax, [rbp-16]
  mov qword ptr [rbp-6264], rax
  lea rax, [rip + .Llit_133]
  mov qword ptr [rbp-6272], rax
  mov rdi, [rbp-6264]
  mov rsi, rax
  call rt_str_eq
  test rax, rax
  je .L352
  mov rax, [rbp-24]
  mov qword ptr [rbp-6280], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-6288], rax
  cmp qword ptr [rbp-6288], 1
  jne .L354
  mov rdx, [rbp-6280]
  mov rax, [rdx+8]
  mov qword ptr [rbp-6296], rax
  mov rdx, [rbp-6280]
  mov rax, [rdx+16]
  mov qword ptr [rbp-6312], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-6320], rax
  cmp qword ptr [rbp-6320], 1
  jne .L356
  mov rdx, [rbp-6312]
  mov rax, [rdx+8]
  mov qword ptr [rbp-6328], rax
  mov rdx, [rbp-6312]
  mov rdx, [rdx+16]
  mov rax, [rdx]
  mov qword ptr [rbp-6352], rax
  cmp qword ptr [rbp-6352], 0
  jne .L358
  lea rax, [rip + .Llit_134]
  mov qword ptr [rbp-6360], rax
  mov rsi, [rbp-6296]
  mov rdi, rax
  call rt_str_concat
  mov qword ptr [rbp-6360], rax
  lea rax, [rip + .Llit_108]
  mov rsi, rax
  mov rdi, [rbp-6360]
  call rt_str_concat
  mov qword ptr [rbp-6360], rax
  mov rsi, [rbp-6328]
  mov rdi, rax
  call rt_str_concat
  mov qword ptr [rbp-6360], rax
  lea rax, [rip + .Llit_49]
  mov rsi, rax
  mov rdi, [rbp-6360]
  call rt_str_concat
  mov qword ptr [rbp-6360], rax
  mov qword ptr [rbp-6368], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-6376], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-6368]
  mov rdx, [rbp-6376]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L359
  .L358:
  call rt_alloc16
  mov qword ptr [rbp-6384], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  .L359:
  jmp .L357
  .L356:
  call rt_alloc16
  mov qword ptr [rbp-6392], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  .L357:
  jmp .L355
  .L354:
  call rt_alloc16
  mov qword ptr [rbp-6400], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  .L355:
  jmp .L353
  .L352:
  mov rax, [rbp-16]
  mov qword ptr [rbp-6408], rax
  lea rax, [rip + .Llit_135]
  mov qword ptr [rbp-6416], rax
  mov rdi, [rbp-6408]
  mov rsi, rax
  call rt_str_eq
  test rax, rax
  je .L360
  mov rax, [rbp-24]
  mov qword ptr [rbp-6424], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-6432], rax
  cmp qword ptr [rbp-6432], 1
  jne .L362
  mov rdx, [rbp-6424]
  mov rax, [rdx+8]
  mov qword ptr [rbp-6440], rax
  mov rdx, [rbp-6424]
  mov rax, [rdx+16]
  mov qword ptr [rbp-6456], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-6464], rax
  cmp qword ptr [rbp-6464], 1
  jne .L364
  mov rdx, [rbp-6456]
  mov rax, [rdx+8]
  mov qword ptr [rbp-6472], rax
  mov rdx, [rbp-6456]
  mov rdx, [rdx+16]
  mov rax, [rdx]
  mov qword ptr [rbp-6496], rax
  cmp qword ptr [rbp-6496], 0
  jne .L366
  lea rax, [rip + .Llit_136]
  mov qword ptr [rbp-6504], rax
  mov rsi, [rbp-6440]
  mov rdi, rax
  call rt_str_concat
  mov qword ptr [rbp-6504], rax
  lea rax, [rip + .Llit_108]
  mov rsi, rax
  mov rdi, [rbp-6504]
  call rt_str_concat
  mov qword ptr [rbp-6504], rax
  mov rsi, [rbp-6472]
  mov rdi, rax
  call rt_str_concat
  mov qword ptr [rbp-6504], rax
  lea rax, [rip + .Llit_49]
  mov rsi, rax
  mov rdi, [rbp-6504]
  call rt_str_concat
  mov qword ptr [rbp-6504], rax
  mov qword ptr [rbp-6512], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-6520], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-6512]
  mov rdx, [rbp-6520]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L367
  .L366:
  call rt_alloc16
  mov qword ptr [rbp-6528], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  .L367:
  jmp .L365
  .L364:
  call rt_alloc16
  mov qword ptr [rbp-6536], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  .L365:
  jmp .L363
  .L362:
  call rt_alloc16
  mov qword ptr [rbp-6544], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  .L363:
  jmp .L361
  .L360:
  mov rax, [rbp-16]
  mov qword ptr [rbp-6552], rax
  lea rax, [rip + .Llit_137]
  mov qword ptr [rbp-6560], rax
  mov rdi, [rbp-6552]
  mov rsi, rax
  call rt_str_eq
  test rax, rax
  je .L368
  mov rax, [rbp-24]
  mov qword ptr [rbp-6568], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-6576], rax
  cmp qword ptr [rbp-6576], 1
  jne .L370
  mov rdx, [rbp-6568]
  mov rax, [rdx+8]
  mov qword ptr [rbp-6584], rax
  mov rdx, [rbp-6568]
  mov rax, [rdx+16]
  mov qword ptr [rbp-6600], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-6608], rax
  cmp qword ptr [rbp-6608], 1
  jne .L372
  mov rdx, [rbp-6600]
  mov rax, [rdx+8]
  mov qword ptr [rbp-6616], rax
  mov rdx, [rbp-6600]
  mov rdx, [rdx+16]
  mov rax, [rdx]
  mov qword ptr [rbp-6640], rax
  cmp qword ptr [rbp-6640], 0
  jne .L374
  lea rax, [rip + .Llit_138]
  mov qword ptr [rbp-6648], rax
  mov rsi, [rbp-6584]
  mov rdi, rax
  call rt_str_concat
  mov qword ptr [rbp-6648], rax
  lea rax, [rip + .Llit_108]
  mov rsi, rax
  mov rdi, [rbp-6648]
  call rt_str_concat
  mov qword ptr [rbp-6648], rax
  mov rsi, [rbp-6616]
  mov rdi, rax
  call rt_str_concat
  mov qword ptr [rbp-6648], rax
  lea rax, [rip + .Llit_49]
  mov rsi, rax
  mov rdi, [rbp-6648]
  call rt_str_concat
  mov qword ptr [rbp-6648], rax
  mov qword ptr [rbp-6656], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-6664], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-6656]
  mov rdx, [rbp-6664]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L375
  .L374:
  call rt_alloc16
  mov qword ptr [rbp-6672], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  .L375:
  jmp .L373
  .L372:
  call rt_alloc16
  mov qword ptr [rbp-6680], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  .L373:
  jmp .L371
  .L370:
  call rt_alloc16
  mov qword ptr [rbp-6688], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  .L371:
  jmp .L369
  .L368:
  mov rax, [rbp-16]
  mov qword ptr [rbp-6696], rax
  lea rax, [rip + .Llit_139]
  mov qword ptr [rbp-6704], rax
  mov rdi, [rbp-6696]
  mov rsi, rax
  call rt_str_eq
  test rax, rax
  je .L376
  mov rax, [rbp-24]
  mov qword ptr [rbp-6712], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-6720], rax
  cmp qword ptr [rbp-6720], 1
  jne .L378
  mov rdx, [rbp-6712]
  mov rax, [rdx+8]
  mov qword ptr [rbp-6728], rax
  mov rdx, [rbp-6712]
  mov rax, [rdx+16]
  mov qword ptr [rbp-6744], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-6752], rax
  cmp qword ptr [rbp-6752], 1
  jne .L380
  mov rdx, [rbp-6744]
  mov rax, [rdx+8]
  mov qword ptr [rbp-6760], rax
  mov rdx, [rbp-6744]
  mov rdx, [rdx+16]
  mov rax, [rdx]
  mov qword ptr [rbp-6784], rax
  cmp qword ptr [rbp-6784], 0
  jne .L382
  lea rax, [rip + .Llit_140]
  mov qword ptr [rbp-6792], rax
  mov rsi, [rbp-6728]
  mov rdi, rax
  call rt_str_concat
  mov qword ptr [rbp-6792], rax
  lea rax, [rip + .Llit_108]
  mov rsi, rax
  mov rdi, [rbp-6792]
  call rt_str_concat
  mov qword ptr [rbp-6792], rax
  mov rsi, [rbp-6760]
  mov rdi, rax
  call rt_str_concat
  mov qword ptr [rbp-6792], rax
  lea rax, [rip + .Llit_49]
  mov rsi, rax
  mov rdi, [rbp-6792]
  call rt_str_concat
  mov qword ptr [rbp-6792], rax
  mov qword ptr [rbp-6800], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-6808], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-6800]
  mov rdx, [rbp-6808]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L383
  .L382:
  call rt_alloc16
  mov qword ptr [rbp-6816], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  .L383:
  jmp .L381
  .L380:
  call rt_alloc16
  mov qword ptr [rbp-6824], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  .L381:
  jmp .L379
  .L378:
  call rt_alloc16
  mov qword ptr [rbp-6832], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  .L379:
  jmp .L377
  .L376:
  call rt_alloc16
  mov qword ptr [rbp-6840], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  .L377:
  .L369:
  .L361:
  .L353:
  .L347:
  .L341:
  .L333:
  .L325:
  .L317:
  .L309:
  .L301:
  .L293:
  .L285:
  .L277:
  .L269:
  .L261:
  .L253:
  .L245:
  .L237:
  .L229:
  .L221:
  .L213:
  .L205:
  .L197:
  .L189:
  .L181:
  .L173:
  .L165:
  .L157:
  .L149:
  .L141:
  .L133:
  .L125:
  .L119:
  .L113:
  .L105:
  .L99:
  .L91:
  .L83:
  .L77:
  .L69:
  .L61:
  .L53:
  .L45:
  .L37:
  .L29:
  .L21:
  .L13:
  .L5:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Target_x46_Ocaml_x46_Term_x46_dtDefLocsRefRuntime
vuna_Vuna_x46_Target_x46_Ocaml_x46_Term_x46_dtDefLocsRefRuntime:
  lea rax, [rip + .Llit_141]
  ret
.globl vuna_Vuna_x46_Target_x46_Ocaml_x46_Term_x46_dtRuntimeWith
vuna_Vuna_x46_Target_x46_Ocaml_x46_Term_x46_dtRuntimeWith:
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
  mov rax, [rbp+16]
  mov qword ptr [rbp-64], rax
  mov rax, [rbp+24]
  mov qword ptr [rbp-72], rax
  mov rax, [rbp+32]
  mov qword ptr [rbp-80], rax
  .L384:
  mov rax, [rbp-48]
  test rax, rax
  je .L385
  mov rax, 1
  jmp .L386
  .L385:
  mov rax, [rbp-32]
  .L386:
  mov qword ptr [rbp-88], rax
  mov rax, [rbp-56]
  test rax, rax
  je .L387
  mov rax, 1
  jmp .L388x
  .L387:
  mov rax, [rbp-88]
  .L388:
  test rax, rax
  je .L389
  .L388x:
  mov rax, 1
  jmp .L390
  .L389:
  mov rax, [rbp-40]
  .L390:
  mov qword ptr [rbp-96], rax
  mov rax, [rip + rt_caf_Vuna_x46_Target_x46_Ocaml_x46_Term_x46_dtRuntime]
  mov qword ptr [rbp-104], rax
  mov rax, [rip + rt_caf_Vuna_x46_Target_x46_Ocaml_x46_Term_x46_dtPrimRuntime]
  mov rsi, rax
  mov rdi, [rbp-104]
  call rt_str_concat
  mov qword ptr [rbp-104], rax
  mov rax, [rbp-64]
  test rax, rax
  je .L391
  mov rax, [rip + rt_caf_Vuna_x46_Target_x46_Ocaml_x46_Term_x46_dtStrRuntime]
  jmp .L392
  .L391:
  lea rax, [rip + .Llit_41]
  .L392:
  mov rsi, rax
  mov rdi, [rbp-104]
  call rt_str_concat
  mov qword ptr [rbp-104], rax
  mov rax, [rbp-72]
  test rax, rax
  je .L393
  mov rax, [rip + rt_caf_Vuna_x46_Target_x46_Ocaml_x46_Term_x46_dtArrRuntime]
  jmp .L394
  .L393:
  lea rax, [rip + .Llit_41]
  .L394:
  mov rsi, rax
  mov rdi, [rbp-104]
  call rt_str_concat
  mov qword ptr [rbp-104], rax
  mov rax, [rbp-80]
  test rax, rax
  je .L395
  mov rax, [rip + rt_caf_Vuna_x46_Target_x46_Ocaml_x46_Term_x46_dtBufRuntime]
  jmp .L396
  .L395:
  lea rax, [rip + .Llit_41]
  .L396:
  mov rsi, rax
  mov rdi, [rbp-104]
  call rt_str_concat
  mov qword ptr [rbp-104], rax
  mov rax, [rbp-96]
  test rax, rax
  je .L397
  mov rax, [rip + rt_caf_Vuna_x46_Target_x46_Ocaml_x46_Term_x46_dtEffRuntimeHead]
  jmp .L398
  .L397:
  lea rax, [rip + .Llit_41]
  .L398:
  mov rsi, rax
  mov rdi, [rbp-104]
  call rt_str_concat
  mov qword ptr [rbp-104], rax
  mov rax, [rbp-96]
  test rax, rax
  je .L399
  mov rax, [rip + rt_caf_Vuna_x46_Target_x46_Ocaml_x46_Term_x46_dtEffRuntimeFull]
  jmp .L400
  .L399:
  lea rax, [rip + .Llit_41]
  .L400:
  mov rsi, rax
  mov rdi, [rbp-104]
  call rt_str_concat
  mov qword ptr [rbp-104], rax
  mov rax, [rbp-96]
  test rax, rax
  je .L401
  mov rax, [rip + rt_caf_Vuna_x46_Target_x46_Ocaml_x46_Term_x46_dtEffScopedRuntime]
  jmp .L402
  .L401:
  lea rax, [rip + .Llit_41]
  .L402:
  mov rsi, rax
  mov rdi, [rbp-104]
  call rt_str_concat
  mov qword ptr [rbp-104], rax
  mov rax, [rbp-96]
  test rax, rax
  je .L403
  mov rax, [rip + rt_caf_Vuna_x46_Target_x46_Ocaml_x46_Term_x46_dtEffBracketRuntime]
  jmp .L404
  .L403:
  lea rax, [rip + .Llit_41]
  .L404:
  mov rsi, rax
  mov rdi, [rbp-104]
  call rt_str_concat
  mov qword ptr [rbp-104], rax
  mov rax, [rbp-96]
  test rax, rax
  je .L405
  mov rax, [rip + rt_caf_Vuna_x46_Target_x46_Ocaml_x46_Term_x46_dtEffRuntimeTail]
  jmp .L406
  .L405:
  lea rax, [rip + .Llit_41]
  .L406:
  mov rsi, rax
  mov rdi, [rbp-104]
  call rt_str_concat
  mov qword ptr [rbp-104], rax
  mov rax, [rbp-16]
  test rax, rax
  je .L407
  mov rax, [rip + rt_caf_Vuna_x46_Target_x46_Ocaml_x46_Term_x46_dtFloatRuntime]
  jmp .L408
  .L407:
  lea rax, [rip + .Llit_41]
  .L408:
  mov rsi, rax
  mov rdi, [rbp-104]
  call rt_str_concat
  mov qword ptr [rbp-104], rax
  mov rax, [rip + rt_caf_Vuna_x46_Target_x46_Ocaml_x46_Term_x46_dtDefLocsRefRuntime]
  mov rsi, rax
  mov rdi, [rbp-104]
  call rt_str_concat
  mov qword ptr [rbp-104], rax
  mov rdi, [rbp-96]
  call vuna_Vuna_x46_Target_x46_Ocaml_x46_Term_x46_dtReporterRuntimeWith
  mov rsi, rax
  mov rdi, [rbp-104]
  call rt_str_concat
  mov qword ptr [rbp-104], rax
  mov rax, [rbp-88]
  test rax, rax
  je .L409
  mov rax, [rip + rt_caf_Vuna_x46_Target_x46_Ocaml_x46_Term_x46_dtSchedRuntime]
  jmp .L410
  .L409:
  lea rax, [rip + .Llit_41]
  .L410:
  mov rsi, rax
  mov rdi, [rbp-104]
  call rt_str_concat
  mov qword ptr [rbp-104], rax
  mov rax, [rbp-40]
  test rax, rax
  je .L411
  mov rax, [rip + rt_caf_Vuna_x46_Target_x46_Ocaml_x46_Term_x46_dtHostRuntime]
  jmp .L412
  .L411:
  lea rax, [rip + .Llit_41]
  .L412:
  mov rsi, rax
  mov rdi, [rbp-104]
  call rt_str_concat
  mov qword ptr [rbp-104], rax
  mov rax, [rbp-24]
  test rax, rax
  je .L413
  mov rax, [rip + rt_caf_Vuna_x46_Target_x46_Ocaml_x46_Term_x46_dtLogRuntime]
  jmp .L414
  .L413:
  lea rax, [rip + .Llit_41]
  .L414:
  mov rsi, rax
  mov rdi, [rbp-104]
  call rt_str_concat
  mov qword ptr [rbp-104], rax
  mov rax, [rbp-32]
  test rax, rax
  je .L415
  mov rax, [rip + rt_caf_Vuna_x46_Target_x46_Ocaml_x46_Term_x46_dtObsRuntime]
  jmp .L416
  .L415:
  lea rax, [rip + .Llit_41]
  .L416:
  mov rsi, rax
  mov rdi, [rbp-104]
  call rt_str_concat
  mov qword ptr [rbp-104], rax
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Target_x46_Ocaml_x46_Term_x46_dtDefLocsUnit
vuna_Vuna_x46_Target_x46_Ocaml_x46_Term_x46_dtDefLocsUnit:
  push rbp
  mov rbp, rsp
  sub rsp, 64
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L417:
  mov rax, [rbp-16]
  mov qword ptr [rbp-24], rax
  lea rax, [rip + .Llit_41]
  mov qword ptr [rbp-32], rax
  mov rdi, [rbp-24]
  mov rsi, rax
  call rt_str_eq
  test rax, rax
  je .L418
  lea rax, [rip + .Llit_142]
  jmp .L419
  .L418:
  lea rax, [rip + .Llit_143]
  mov qword ptr [rbp-40], rax
  mov rsi, [rbp-16]
  mov rdi, rax
  call rt_str_concat
  mov qword ptr [rbp-40], rax
  lea rax, [rip + .Llit_144]
  mov rsi, rax
  mov rdi, [rbp-40]
  call rt_str_concat
  mov qword ptr [rbp-40], rax
  .L419:
  mov qword ptr [rbp-48], rax
  lea rax, [rip + .Llit_145]
  mov qword ptr [rbp-56], rax
  mov rdi, [rbp-48]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp rt_str_concat
.globl vuna_Vuna_x46_Target_x46_Ocaml_x46_Term_x46_dtListBridge
vuna_Vuna_x46_Target_x46_Ocaml_x46_Term_x46_dtListBridge:
  push rbp
  mov rbp, rsp
  sub rsp, 96
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L420:
  mov rax, [rbp-16]
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-32], rax
  cmp qword ptr [rbp-32], 1
  jne .L421
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov qword ptr [rbp-40], rax
  mov rdi, rax
  call vuna_Vuna_x46_Ir_x46_Model_x46_irListFamilyOf
  mov qword ptr [rbp-48], rax
  mov rdi, [rbp-40]
  call vuna_Vuna_x46_Ir_x46_Model_x46_irListNilOf
  mov qword ptr [rbp-56], rax
  mov rdi, [rbp-48]
  mov rsi, rax
  call vuna_Vuna_x46_Target_x46_Ocaml_x46_Decl_x46_ctorOcamlName
  mov qword ptr [rbp-64], rax
  mov rdi, [rbp-40]
  call vuna_Vuna_x46_Ir_x46_Model_x46_irListFamilyOf
  mov qword ptr [rbp-72], rax
  mov rdi, [rbp-40]
  call vuna_Vuna_x46_Ir_x46_Model_x46_irListConsOf
  mov qword ptr [rbp-80], rax
  mov rdi, [rbp-72]
  mov rsi, rax
  call vuna_Vuna_x46_Target_x46_Ocaml_x46_Decl_x46_ctorOcamlName
  mov qword ptr [rbp-88], rax
  lea rax, [rip + .Llit_146]
  mov qword ptr [rbp-96], rax
  mov rsi, [rbp-88]
  mov rdi, rax
  call rt_str_concat
  mov qword ptr [rbp-96], rax
  lea rax, [rip + .Llit_147]
  mov rsi, rax
  mov rdi, [rbp-96]
  call rt_str_concat
  mov qword ptr [rbp-96], rax
  mov rsi, [rbp-64]
  mov rdi, rax
  call rt_str_concat
  mov qword ptr [rbp-96], rax
  lea rax, [rip + .Llit_148]
  mov rsi, rax
  mov rdi, [rbp-96]
  call rt_str_concat
  mov qword ptr [rbp-96], rax
  mov rsi, [rbp-64]
  mov rdi, rax
  call rt_str_concat
  mov qword ptr [rbp-96], rax
  lea rax, [rip + .Llit_149]
  mov rsi, rax
  mov rdi, [rbp-96]
  call rt_str_concat
  mov qword ptr [rbp-96], rax
  mov rsi, [rbp-88]
  mov rdi, rax
  call rt_str_concat
  mov qword ptr [rbp-96], rax
  lea rax, [rip + .Llit_150]
  mov rsi, rax
  mov rdi, [rbp-96]
  call rt_str_concat
  mov qword ptr [rbp-96], rax
  mov rsi, [rbp-64]
  mov rdi, rax
  call rt_str_concat
  mov qword ptr [rbp-96], rax
  lea rax, [rip + .Llit_151]
  mov rsi, rax
  mov rdi, [rbp-96]
  call rt_str_concat
  mov qword ptr [rbp-96], rax
  mov rsi, [rbp-88]
  mov rdi, rax
  call rt_str_concat
  mov qword ptr [rbp-96], rax
  lea rax, [rip + .Llit_152]
  mov rsi, rax
  mov rdi, [rbp-96]
  call rt_str_concat
  mov qword ptr [rbp-96], rax
  mov rsi, [rbp-88]
  mov rdi, rax
  call rt_str_concat
  mov qword ptr [rbp-96], rax
  lea rax, [rip + .Llit_153]
  mov rsi, rax
  mov rdi, [rbp-96]
  call rt_str_concat
  mov qword ptr [rbp-96], rax
  mov rsi, [rbp-64]
  mov rdi, rax
  call rt_str_concat
  mov qword ptr [rbp-96], rax
  lea rax, [rip + .Llit_154]
  mov rsi, rax
  mov rdi, [rbp-96]
  call rt_str_concat
  mov qword ptr [rbp-96], rax
  mov rsi, [rbp-64]
  mov rdi, rax
  call rt_str_concat
  mov qword ptr [rbp-96], rax
  lea rax, [rip + .Llit_155]
  mov rsi, rax
  mov rdi, [rbp-96]
  call rt_str_concat
  mov qword ptr [rbp-96], rax
  mov rsi, [rbp-88]
  mov rdi, rax
  call rt_str_concat
  mov qword ptr [rbp-96], rax
  lea rax, [rip + .Llit_156]
  mov rsi, rax
  mov rdi, [rbp-96]
  call rt_str_concat
  mov qword ptr [rbp-96], rax
  mov rsi, [rbp-64]
  mov rdi, rax
  call rt_str_concat
  mov qword ptr [rbp-96], rax
  lea rax, [rip + .Llit_157]
  mov rsi, rax
  mov rdi, [rbp-96]
  call rt_str_concat
  mov qword ptr [rbp-96], rax
  mov rsi, [rbp-88]
  mov rdi, rax
  call rt_str_concat
  mov qword ptr [rbp-96], rax
  lea rax, [rip + .Llit_158]
  mov rsi, rax
  mov rdi, [rbp-96]
  call rt_str_concat
  mov qword ptr [rbp-96], rax
  mov rsi, [rbp-64]
  mov rdi, rax
  call rt_str_concat
  mov qword ptr [rbp-96], rax
  lea rax, [rip + .Llit_151]
  mov rsi, rax
  mov rdi, [rbp-96]
  call rt_str_concat
  mov qword ptr [rbp-96], rax
  mov rsi, [rbp-88]
  mov rdi, rax
  call rt_str_concat
  mov qword ptr [rbp-96], rax
  lea rax, [rip + .Llit_159]
  mov rsi, rax
  mov rdi, [rbp-96]
  call rt_str_concat
  mov qword ptr [rbp-96], rax
  jmp .L422
  .L421:
  cmp qword ptr [rbp-32], 0
  jne .L423
  .L421x:
  lea rax, [rip + .Llit_41]
  jmp .L424
  .L423:
  call rt_trap_impossible
  .L424:
  .L422:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Target_x46_Ocaml_x46_Term_x46_sortLocRows_lam426
vuna_Vuna_x46_Target_x46_Ocaml_x46_Term_x46_sortLocRows_lam426:
  push rbp
  mov rbp, rsp
  sub rsp, 48
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rsi
  mov qword ptr [rbp-24], rdx
  mov rax, [rip + rt_caf_Ord_771918f7a616b309_String]
  mov qword ptr [rbp-32], rax
  mov rax, rsi
  mov qword ptr [rbp-40], rax
  mov rax, rdx
  mov qword ptr [rbp-48], rax
  mov rdi, [rbp-32]
  mov rsi, [rbp-40]
  mov rdx, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Base_x46_Class_x46_Ord_x46__x60__x61_
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Target_x46_Ocaml_x46_Term_x46_sortLocRows
vuna_Vuna_x46_Target_x46_Ocaml_x46_Term_x46_sortLocRows:
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .p2align 4
  .L425:
  lea rax, [rip + vuna_static_vuna_Vuna_x46_Target_x46_Ocaml_x46_Term_x46_sortLocRows_lam426_2]
  mov qword ptr [rbp-24], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-32], rax
  mov rdi, [rbp-24]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Base_x46_Data_x46_Sort_x46_sortBy
.globl vuna_Vuna_x46_Target_x46_Ocaml_x46_Term_x46_locRowOf
vuna_Vuna_x46_Target_x46_Ocaml_x46_Term_x46_locRowOf:
  push rbp
  mov rbp, rsp
  sub rsp, 112
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  .L427:
  mov rax, [rbp-32]
  mov qword ptr [rbp-40], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-48], rax
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov qword ptr [rbp-56], rax
  mov rdx, [rbp-40]
  mov rax, [rdx+16]
  mov qword ptr [rbp-64], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-80], rax
  mov rax, [rbp-72]
  mov rax, [rax+8]
  cmp rax, 1
  jne .L428
  mov rsi, [rbp-80]
  mov rdi, [rbp-72]
  mov r11, [rdi]
  call r11
  jmp .L429
  .L428:
  sub rsp, 8
  mov rax, [rbp-80]
  push rax
  mov rdx, rsp
  mov rsi, 1
  mov rdi, [rbp-72]
  call rt_apply
  add rsp, 16
  .L429:
  mov qword ptr [rbp-88], rax
  lea rax, [rip + .Llit_160]
  mov rsi, rax
  mov rdi, [rbp-88]
  call rt_str_concat
  mov qword ptr [rbp-88], rax
  mov rdi, [rbp-48]
  call vuna_Vuna_x46_Target_x46_Ocaml_x46_Decl_x46_valueName
  mov rsi, rax
  mov rdi, [rbp-88]
  call rt_str_concat
  mov qword ptr [rbp-88], rax
  lea rax, [rip + .Llit_144]
  mov rsi, rax
  mov rdi, [rbp-88]
  call rt_str_concat
  mov qword ptr [rbp-88], rax
  mov rsi, [rbp-48]
  mov rdi, rax
  call rt_str_concat
  mov qword ptr [rbp-88], rax
  lea rax, [rip + .Llit_144]
  mov rsi, rax
  mov rdi, [rbp-88]
  call rt_str_concat
  mov qword ptr [rbp-88], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-96], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-104], rax
  mov rax, [rbp-96]
  mov rax, [rax+8]
  cmp rax, 1
  jne .L430
  mov rsi, [rbp-104]
  mov rdi, [rbp-96]
  mov r11, [rdi]
  call r11
  jmp .L431
  .L430:
  sub rsp, 8
  mov rax, [rbp-104]
  push rax
  mov rdx, rsp
  mov rsi, 1
  mov rdi, [rbp-96]
  call rt_apply
  add rsp, 16
  .L431:
  mov rsi, rax
  mov rdi, [rbp-88]
  call rt_str_concat
  mov qword ptr [rbp-88], rax
  lea rax, [rip + .Llit_161]
  mov rsi, rax
  mov rdi, [rbp-88]
  call rt_str_concat
  mov qword ptr [rbp-88], rax
  mov rdi, [rbp-64]
  call rt_str_from_int
  mov rsi, rax
  mov rdi, [rbp-88]
  call rt_str_concat
  mov qword ptr [rbp-88], rax
  lea rax, [rip + .Llit_144]
  mov rsi, rax
  mov rdi, [rbp-88]
  call rt_str_concat
  mov qword ptr [rbp-88], rax
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_gv_Vuna_x46_Target_x46_Ocaml_x46_Term_x46_locRowOf
vuna_gv_Vuna_x46_Target_x46_Ocaml_x46_Term_x46_locRowOf:
  mov rdi, rsi
  mov rsi, rdx
  mov rdx, rcx
  jmp vuna_Vuna_x46_Target_x46_Ocaml_x46_Term_x46_locRowOf
.globl vuna_Vuna_x46_Target_x46_Ocaml_x46_Term_x46_dtDefLocTable
vuna_Vuna_x46_Target_x46_Ocaml_x46_Term_x46_dtDefLocTable:
  push rbp
  mov rbp, rsp
  sub rsp, 96
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  .L432:
  lea rax, [rip + vuna_static_vuna_gv_Vuna_x46_Target_x46_Ocaml_x46_Term_x46_locRowOf_3]
  mov qword ptr [rbp-40], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-48], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-56], rax
  mov rax, [rbp-40]
  mov rax, [rax+8]
  cmp rax, 2
  jne .L433
  mov rsi, [rbp-48]
  mov rdx, [rbp-56]
  mov rdi, [rbp-40]
  mov r11, [rdi]
  call r11
  jmp .L434
  .L433:
  mov rax, [rbp-56]
  push rax
  mov rax, [rbp-48]
  push rax
  mov rdx, rsp
  mov rsi, 2
  mov rdi, [rbp-40]
  call rt_apply
  add rsp, 16
  .L434:
  mov qword ptr [rbp-64], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-72], rax
  mov rdi, [rbp-64]
  mov rsi, rax
  call vuna_Base_x46_Data_x46_List_x46_map
  mov qword ptr [rbp-80], rax
  mov rdi, rax
  call vuna_Vuna_x46_Target_x46_Ocaml_x46_Term_x46_sortLocRows
  mov qword ptr [rbp-88], rax
  mov rdi, rax
  call rt_strConcatMany
  mov qword ptr [rbp-96], rax
  mov rdi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Target_x46_Ocaml_x46_Decl_x46_ocamlString
.globl vuna_Vuna_x46_Target_x46_Ocaml_x46_Term_x46_mkGenStWith
vuna_Vuna_x46_Target_x46_Ocaml_x46_Term_x46_mkGenStWith:
  push rbp
  mov rbp, rsp
  sub rsp, 80
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  .L435:
  mov rax, [rbp-32]
  mov qword ptr [rbp-40], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-48], rax
  call rt_alloc16
  mov qword ptr [rbp-56], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov qword ptr [rbp-64], rdx
  mov rax, [rbp-16]
  mov qword ptr [rbp-72], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-80], rax
  mov rax, [rbp-40]
  mov rdx, [rbp-80]
  mov qword ptr [rdx], rax
  mov rax, [rbp-48]
  mov rdx, [rbp-80]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-64]
  mov rdx, [rbp-80]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-72]
  mov rdx, [rbp-80]
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Target_x46_Ocaml_x46_Term_x46_gsAddDep
vuna_Vuna_x46_Target_x46_Ocaml_x46_Term_x46_gsAddDep:
  push rbp
  mov rbp, rsp
  sub rsp, 160
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L436:
  mov rax, [rbp-24]
  mov qword ptr [rbp-32], rax
  lea rax, [rip + .Llit_41]
  mov qword ptr [rbp-40], rax
  mov rdi, [rbp-32]
  mov rsi, rax
  call rt_str_eq
  test rax, rax
  je .L437
  mov rax, 1
  jmp .L438x
  .L437:
  mov rax, [rbp-24]
  mov qword ptr [rbp-48], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-56], rax
  mov rdx, rax
  mov rax, [rdx+16]
  mov qword ptr [rbp-64], rax
  mov rdi, [rbp-48]
  mov rsi, rax
  call vuna_Base_x46_Data_x46_List_x46_memName
  .L438:
  test rax, rax
  je .L439
  .L438x:
  mov rax, [rbp-16]
  jmp .L440
  .L439:
  mov rax, [rbp-16]
  mov qword ptr [rbp-72], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-80], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-88], rax
  mov rdx, rax
  mov rax, [rdx+8]
  mov qword ptr [rbp-96], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-104], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-112], rax
  mov rdx, rax
  mov rax, [rdx+16]
  mov qword ptr [rbp-120], rax
  call rt_alloc32
  mov qword ptr [rbp-128], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-104]
  mov rdx, [rbp-128]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-120]
  mov rdx, [rbp-128]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-136], rdx
  mov rax, [rbp-16]
  mov qword ptr [rbp-144], rax
  mov rdx, rax
  mov rax, [rdx+24]
  mov qword ptr [rbp-152], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-160], rax
  mov rax, [rbp-80]
  mov rdx, [rbp-160]
  mov qword ptr [rdx], rax
  mov rax, [rbp-96]
  mov rdx, [rbp-160]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-136]
  mov rdx, [rbp-160]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-152]
  mov rdx, [rbp-160]
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  .L440:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Target_x46_Ocaml_x46_Term_x46_genValueRef
vuna_Vuna_x46_Target_x46_Ocaml_x46_Term_x46_genValueRef:
  push rbp
  mov rbp, rsp
  sub rsp, 96
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L441:
  mov rax, [rbp-16]
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx+8]
  mov qword ptr [rbp-40], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-48], rax
  mov rdi, [rbp-40]
  mov rsi, rax
  call vuna_Vuna_x46_Target_x46_Ocaml_x46_Decl_x46_qualValueText
  mov qword ptr [rbp-56], rax
  mov rdi, rax
  call vuna_Base_x46_Data_x46_Tuple_x46_Ops_x46_firstOf
  mov qword ptr [rbp-64], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-72], rax
  mov rdi, [rbp-56]
  call vuna_Base_x46_Data_x46_Tuple_x46_Ops_x46_secondOf
  mov qword ptr [rbp-80], rax
  mov rdi, [rbp-72]
  mov rsi, rax
  call vuna_Vuna_x46_Target_x46_Ocaml_x46_Term_x46_gsAddDep
  mov qword ptr [rbp-88], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-96], rax
  mov rax, [rbp-64]
  mov rdx, [rbp-96]
  mov qword ptr [rdx], rax
  mov rax, [rbp-88]
  mov rdx, [rbp-96]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Target_x46_Ocaml_x46_Term_x46_genCtorRef
vuna_Vuna_x46_Target_x46_Ocaml_x46_Term_x46_genCtorRef:
  push rbp
  mov rbp, rsp
  sub rsp, 112
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  .L442:
  mov rax, [rbp-16]
  mov qword ptr [rbp-40], rax
  mov rdx, rax
  mov rax, [rdx+8]
  mov qword ptr [rbp-48], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-56], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-64], rax
  mov rdi, [rbp-48]
  mov rsi, [rbp-56]
  mov rdx, rax
  call vuna_Vuna_x46_Target_x46_Ocaml_x46_Decl_x46_qualCtorText
  mov qword ptr [rbp-72], rax
  mov rdi, rax
  call vuna_Base_x46_Data_x46_Tuple_x46_Ops_x46_firstOf
  mov qword ptr [rbp-80], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-88], rax
  mov rdi, [rbp-72]
  call vuna_Base_x46_Data_x46_Tuple_x46_Ops_x46_secondOf
  mov qword ptr [rbp-96], rax
  mov rdi, [rbp-88]
  mov rsi, rax
  call vuna_Vuna_x46_Target_x46_Ocaml_x46_Term_x46_gsAddDep
  mov qword ptr [rbp-104], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-112], rax
  mov rax, [rbp-80]
  mov rdx, [rbp-112]
  mov qword ptr [rdx], rax
  mov rax, [rbp-104]
  mov rdx, [rbp-112]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Target_x46_Ocaml_x46_Term_x46_gsDepOfFamily
vuna_Vuna_x46_Target_x46_Ocaml_x46_Term_x46_gsDepOfFamily:
  push rbp
  mov rbp, rsp
  sub rsp, 112
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L443:
  mov rax, [rbp-16]
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx+8]
  mov qword ptr [rbp-40], rax
  mov rdx, rax
  mov rax, [rdx+16]
  mov qword ptr [rbp-48], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-56], rax
  mov rdi, [rbp-48]
  mov rsi, rax
  call vuna_Vuna_x46_Target_x46_Ocaml_x46_Decl_x46_unitOfTbl
  mov qword ptr [rbp-64], rax
  mov qword ptr [rbp-72], rax
  lea rax, [rip + .Llit_41]
  mov qword ptr [rbp-80], rax
  mov rdi, [rbp-72]
  mov rsi, rax
  call rt_str_eq
  test rax, rax
  je .L444
  mov rax, 1
  jmp .L445x
  .L444:
  mov rax, [rbp-64]
  mov qword ptr [rbp-88], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-96], rax
  mov rdx, rax
  mov rax, [rdx+8]
  mov qword ptr [rbp-104], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-112], rax
  mov rdi, [rbp-88]
  mov rsi, rax
  call rt_str_eq
  .L445:
  test rax, rax
  je .L446
  .L445x:
  mov rax, [rbp-16]
  jmp .L447
  .L446:
  mov rdi, [rbp-16]
  mov rsi, [rbp-64]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Target_x46_Ocaml_x46_Term_x46_gsAddDep
  .L447:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Target_x46_Ocaml_x46_Term_x46_recordLabelOf
vuna_Vuna_x46_Target_x46_Ocaml_x46_Term_x46_recordLabelOf:
  push rbp
  mov rbp, rsp
  sub rsp, 128
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  .L448:
  mov rax, [rbp-16]
  mov qword ptr [rbp-40], rax
  mov rdx, rax
  mov rax, [rdx+8]
  mov qword ptr [rbp-48], rax
  mov rdx, rax
  mov rax, [rdx+16]
  mov qword ptr [rbp-56], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-64], rax
  mov rdi, [rbp-56]
  mov rsi, rax
  call vuna_Vuna_x46_Target_x46_Ocaml_x46_Decl_x46_unitOfTbl
  mov qword ptr [rbp-72], rax
  mov qword ptr [rbp-80], rax
  lea rax, [rip + .Llit_41]
  mov qword ptr [rbp-88], rax
  mov rdi, [rbp-80]
  mov rsi, rax
  call rt_str_eq
  test rax, rax
  je .L449
  mov rax, 1
  jmp .L450x
  .L449:
  mov rax, [rbp-72]
  mov qword ptr [rbp-96], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-104], rax
  mov rdx, rax
  mov rax, [rdx+8]
  mov qword ptr [rbp-112], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-120], rax
  mov rdi, [rbp-96]
  mov rsi, rax
  call rt_str_eq
  .L450:
  test rax, rax
  je .L451
  .L450x:
  mov rax, [rbp-32]
  jmp .L452
  .L451:
  mov rax, [rbp-72]
  mov qword ptr [rbp-128], rax
  lea rax, [rip + .Llit_160]
  mov rsi, rax
  mov rdi, [rbp-128]
  call rt_str_concat
  mov qword ptr [rbp-128], rax
  mov rsi, [rbp-32]
  mov rdi, rax
  call rt_str_concat
  mov qword ptr [rbp-128], rax
  .L452:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Target_x46_Ocaml_x46_Term_x46_bridgeUnitOf
vuna_Vuna_x46_Target_x46_Ocaml_x46_Term_x46_bridgeUnitOf:
  push rbp
  mov rbp, rsp
  sub rsp, 96
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L453:
  mov rax, [rbp-16]
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx+8]
  mov qword ptr [rbp-40], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-48], rax
  cmp qword ptr [rbp-48], 1
  jne .L454
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov qword ptr [rbp-56], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-64], rax
  mov rdx, rax
  mov rax, [rdx+8]
  mov qword ptr [rbp-72], rax
  mov rdx, rax
  mov rax, [rdx+16]
  mov qword ptr [rbp-80], rax
  mov rdi, [rbp-56]
  call vuna_Vuna_x46_Ir_x46_Model_x46_irListFamilyOf
  mov qword ptr [rbp-88], rax
  mov rdi, [rbp-80]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Target_x46_Ocaml_x46_Decl_x46_unitOfTbl
  .L454:
  cmp qword ptr [rbp-48], 0
  jne .L456
  .L454x:
  lea rax, [rip + .Llit_41]
  jmp .L457
  .L456:
  call rt_trap_impossible
  .L457:
  .L455:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Target_x46_Ocaml_x46_Term_x46_replaceAll
vuna_Vuna_x46_Target_x46_Ocaml_x46_Term_x46_replaceAll:
  push rbp
  mov rbp, rsp
  sub rsp, 48
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  .p2align 4
  .L458:
  mov rax, [rbp-24]
  mov qword ptr [rbp-40], rax
  mov rdi, [rbp-16]
  mov rsi, [rbp-32]
  call vuna_Base_x46_Data_x46_String_x46_split
  mov qword ptr [rbp-48], rax
  mov rdi, [rbp-40]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Base_x46_Data_x46_String_x46_join
.globl vuna_Vuna_x46_Target_x46_Ocaml_x46_Term_x46_qualifyBridgeNames
vuna_Vuna_x46_Target_x46_Ocaml_x46_Term_x46_qualifyBridgeNames:
  push rbp
  mov rbp, rsp
  sub rsp, 112
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-112], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  .L459:
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-40], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-48], rax
  cmp qword ptr [rbp-48], 1
  jne .L460
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov qword ptr [rbp-56], rax
  mov rdx, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-64], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-24], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-80], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-88], rax
  lea rax, [rip + .Llit_160]
  mov rsi, rax
  mov rdi, [rbp-88]
  mov qword ptr [rbp-88], 0
  call rt_str_concat
  mov qword ptr [rbp-88], rax
  mov rsi, [rbp-56]
  mov rdi, rax
  mov qword ptr [rbp-88], 0
  call rt_str_concat
  mov qword ptr [rbp-88], rax
  mov qword ptr [rbp-96], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-104], rax
  mov rdi, [rbp-80]
  mov rsi, [rbp-96]
  mov rdx, rax
  call vuna_Vuna_x46_Target_x46_Ocaml_x46_Term_x46_replaceAll
  mov qword ptr [rbp-32], rax
  mov rax, [rbp-72]
  mov qword ptr [rbp-16], rax
  jmp .L459
  .L460:
  cmp qword ptr [rbp-48], 0
  jne .L462
  .L460x:
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  jmp .L463
  .L462:
  call rt_trap_impossible
  .L463:
  .L461:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Target_x46_Ocaml_x46_Term_x46_qualifyBridgeText
vuna_Vuna_x46_Target_x46_Ocaml_x46_Term_x46_qualifyBridgeText:
  push rbp
  mov rbp, rsp
  sub rsp, 48
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L464:
  mov rax, [rbp-16]
  mov qword ptr [rbp-32], rax
  lea rax, [rip + .Llit_41]
  mov qword ptr [rbp-40], rax
  mov rdi, [rbp-32]
  mov rsi, rax
  call rt_str_eq
  test rax, rax
  je .L465
  mov rax, [rbp-24]
  jmp .L466
  .L465:
  mov rdi, [rbp-16]
  mov rsi, [rip + rt_caf_Vuna_x46_Target_x46_Ocaml_x46_RuntimeSym_x46_ocamlRtHelperNames]
  mov rdx, [rbp-24]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Target_x46_Ocaml_x46_Term_x46_qualifyBridgeNames
  .L466:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Target_x46_Ocaml_x46_Term_x46_genBridgeRef
vuna_Vuna_x46_Target_x46_Ocaml_x46_Term_x46_genBridgeRef:
  push rbp
  mov rbp, rsp
  sub rsp, 64
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L467:
  mov rdi, [rbp-16]
  call vuna_Vuna_x46_Target_x46_Ocaml_x46_Term_x46_bridgeUnitOf
  mov qword ptr [rbp-32], rax
  mov rdi, rax
  mov rsi, [rbp-24]
  call vuna_Vuna_x46_Target_x46_Ocaml_x46_Term_x46_qualifyBridgeText
  mov qword ptr [rbp-40], rax
  mov rdi, [rbp-16]
  mov rsi, [rbp-32]
  call vuna_Vuna_x46_Target_x46_Ocaml_x46_Term_x46_gsAddDep
  mov qword ptr [rbp-48], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-56], rax
  mov rax, [rbp-40]
  mov rdx, [rbp-56]
  mov qword ptr [rdx], rax
  mov rax, [rbp-48]
  mov rdx, [rbp-56]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Target_x46_Ocaml_x46_Term_x46_ocamlLitText
vuna_Vuna_x46_Target_x46_Ocaml_x46_Term_x46_ocamlLitText:
  push rbp
  mov rbp, rsp
  sub rsp, 48
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L468:
  mov rax, [rbp-16]
  mov r11, 0
  mov r10, [rax]
  test r11, r11
  jl .L469
  cmp r11, r10
  jge .L469
  movzx rax, byte ptr [rax+r11+8]
  jmp .L470
  .L469:
  mov rax, -1
  .L470:
  mov qword ptr [rbp-24], rax
  mov rax, 45
  mov qword ptr [rbp-32], rax
  mov rdi, [rbp-24]
  mov rsi, rax
  call rt_eq_int
  test rax, rax
  je .L471
  lea rax, [rip + .Llit_47]
  mov qword ptr [rbp-40], rax
  mov rsi, [rbp-16]
  mov rdi, rax
  call rt_str_concat
  mov qword ptr [rbp-40], rax
  lea rax, [rip + .Llit_49]
  mov rsi, rax
  mov rdi, [rbp-40]
  call rt_str_concat
  mov qword ptr [rbp-40], rax
  jmp .L472
  .L471:
  mov rax, [rbp-16]
  .L472:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Target_x46_Ocaml_x46_Term_x46_isEffThunkAlt
vuna_Vuna_x46_Target_x46_Ocaml_x46_Term_x46_isEffThunkAlt:
  push rbp
  mov rbp, rsp
  sub rsp, 80
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L473:
  mov rdi, [rbp-16]
  call vuna_Vuna_x46_Ir_x46_Model_x46_irAltCtorOf
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 0
  jne .L474
  mov rax, 0
  jmp .L475
  .L474:
  cmp qword ptr [rbp-40], 1
  jne .L476
  .L474x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-56], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-64], rax
  mov rdx, [rbp-56]
  mov rax, [rdx+8]
  mov qword ptr [rbp-72], rax
  mov rdi, [rbp-64]
  mov rsi, [rip + rt_caf_Vuna_x46_Ir_x46_Model_x46_irEffTypeName]
  call rt_str_eq
  test rax, rax
  je .L478
  mov rdi, [rbp-72]
  mov rsi, [rip + rt_caf_Vuna_x46_Ir_x46_Model_x46_irEffMkCtor]
  mov rsp, rbp
  pop rbp
  jmp rt_str_eq
  .L478:
  mov rax, 0
  .L479:
  jmp .L477
  .L476:
  call rt_trap_impossible
  .L477:
  .L475:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Target_x46_Ocaml_x46_Term_x46_ioParamNames
vuna_Vuna_x46_Target_x46_Ocaml_x46_Term_x46_ioParamNames:
  push rbp
  mov rbp, rsp
  sub rsp, 112
  mov qword ptr [rbp-8], 0
  lea rax, [rip + .Llit_162]
  mov qword ptr [rbp-16], rax
  lea rax, [rip + .Llit_163]
  mov qword ptr [rbp-24], rax
  lea rax, [rip + .Llit_164]
  mov qword ptr [rbp-32], rax
  lea rax, [rip + .Llit_165]
  mov qword ptr [rbp-40], rax
  call rt_alloc16
  mov qword ptr [rbp-48], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov qword ptr [rbp-56], rdx
  call rt_alloc32
  mov qword ptr [rbp-64], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-40]
  mov rdx, [rbp-64]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-56]
  mov rdx, [rbp-64]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-72], rdx
  call rt_alloc32
  mov qword ptr [rbp-80], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-32]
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
  mov rax, [rbp-24]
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
  mov rax, [rbp-16]
  mov rdx, [rbp-112]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-104]
  mov rdx, [rbp-112]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Target_x46_Ocaml_x46_Term_x46_takeNames
vuna_Vuna_x46_Target_x46_Ocaml_x46_Term_x46_takeNames:
  push rbp
  mov rbp, rsp
  sub rsp, 112
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L480:
  mov rax, [rbp-16]
  test rax, rax
  jg .L481
  call rt_alloc16
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  mov qword ptr [rbp-32], 0
  jmp .L482
  .L481:
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-40], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-48], rax
  cmp qword ptr [rbp-48], 0
  jne .L483
  call rt_alloc16
  mov qword ptr [rbp-56], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  mov qword ptr [rbp-56], 0
  jmp .L484
  .L483:
  cmp qword ptr [rbp-48], 1
  jne .L485
  .L483x:
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov qword ptr [rbp-64], rax
  mov rdx, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-80], rax
  mov rax, [rbp-16]
  sub rax, 1
  mov qword ptr [rbp-88], rax
  mov rax, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov qword ptr [rbp-96], rax
  mov rdi, [rbp-88]
  mov rsi, rax
  mov qword ptr [rbp-96], 0
  call vuna_Vuna_x46_Target_x46_Ocaml_x46_Term_x46_takeNames
  mov qword ptr [rbp-104], rax
  call rt_alloc32
  mov qword ptr [rbp-112], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov rdx, [rbp-112]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-104]
  mov qword ptr [rbp-104], 0
  mov rdx, [rbp-112]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-112], 0
  jmp .L486
  .L485:
  call rt_trap_impossible
  .L486:
  .L484:
  .L482:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Target_x46_Ocaml_x46_Term_x46_effThunkText
vuna_Vuna_x46_Target_x46_Ocaml_x46_Term_x46_effThunkText:
  push rbp
  mov rbp, rsp
  sub rsp, 80
  mov qword ptr [rbp-8], 0
  mov rax, rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  mov qword ptr [rbp-40], rcx
  .L487:
  lea rax, [rip + .Llit_108]
  mov qword ptr [rbp-48], rax
  mov rdi, [rbp-40]
  mov rsi, [rip + rt_caf_Vuna_x46_Target_x46_Ocaml_x46_Term_x46_ioParamNames]
  call vuna_Vuna_x46_Target_x46_Ocaml_x46_Term_x46_takeNames
  mov qword ptr [rbp-56], rax
  mov rdi, [rbp-48]
  mov rsi, rax
  call vuna_Vuna_x46_Target_x46_Ocaml_x46_Render_x46_joinWith
  mov qword ptr [rbp-64], rax
  mov rax, [rbp-40]
  test rax, rax
  jne .L488
  lea rax, [rip + .Llit_166]
  mov qword ptr [rbp-72], rax
  mov rsi, [rbp-24]
  mov rdi, rax
  call rt_str_concat
  mov qword ptr [rbp-72], rax
  lea rax, [rip + .Llit_167]
  mov rsi, rax
  mov rdi, [rbp-72]
  call rt_str_concat
  mov qword ptr [rbp-72], rax
  mov rsi, [rbp-32]
  mov rdi, rax
  call rt_str_concat
  mov qword ptr [rbp-72], rax
  lea rax, [rip + .Llit_168]
  mov rsi, rax
  mov rdi, [rbp-72]
  call rt_str_concat
  mov qword ptr [rbp-72], rax
  jmp .L489
  .L488:
  lea rax, [rip + .Llit_169]
  mov qword ptr [rbp-80], rax
  mov rsi, [rbp-64]
  mov rdi, rax
  call rt_str_concat
  mov qword ptr [rbp-80], rax
  lea rax, [rip + .Llit_170]
  mov rsi, rax
  mov rdi, [rbp-80]
  call rt_str_concat
  mov qword ptr [rbp-80], rax
  mov rsi, [rbp-24]
  mov rdi, rax
  call rt_str_concat
  mov qword ptr [rbp-80], rax
  lea rax, [rip + .Llit_167]
  mov rsi, rax
  mov rdi, [rbp-80]
  call rt_str_concat
  mov qword ptr [rbp-80], rax
  mov rsi, [rbp-32]
  mov rdi, rax
  call rt_str_concat
  mov qword ptr [rbp-80], rax
  lea rax, [rip + .Llit_108]
  mov rsi, rax
  mov rdi, [rbp-80]
  call rt_str_concat
  mov qword ptr [rbp-80], rax
  mov rsi, [rbp-64]
  mov rdi, rax
  call rt_str_concat
  mov qword ptr [rbp-80], rax
  lea rax, [rip + .Llit_168]
  mov rsi, rax
  mov rdi, [rbp-80]
  call rt_str_concat
  mov qword ptr [rbp-80], rax
  .L489:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Target_x46_Ocaml_x46_Term_x46_genRecordFields
vuna_Vuna_x46_Target_x46_Ocaml_x46_Term_x46_genRecordFields:
  push rbp
  mov rbp, rsp
  sub rsp, 400
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-400], 0
  mov qword ptr [rbp-336], 0
  mov qword ptr [rbp-328], 0
  mov qword ptr [rbp-200], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  mov qword ptr [rbp-40], rcx
  .L490:
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-48], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-56], rax
  cmp qword ptr [rbp-56], 1
  jne .L491
  mov rdx, [rbp-48]
  mov rax, [rdx+8]
  mov qword ptr [rbp-64], rax
  mov rdx, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-80], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-88], rax
  cmp qword ptr [rbp-88], 1
  jne .L493
  mov rdx, [rbp-80]
  mov rax, [rdx+8]
  mov qword ptr [rbp-96], rax
  mov rdx, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-104], rax
  mov rdi, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov rsi, [rbp-24]
  mov rdx, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov rcx, rax
  mov qword ptr [rbp-104], 0
  call vuna_Vuna_x46_Target_x46_Ocaml_x46_Term_x46_genRecordFields
  mov qword ptr [rbp-112], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-120], rax
  cmp qword ptr [rbp-120], 1
  jne .L495
  mov rdx, [rbp-112]
  mov qword ptr [rbp-112], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-128], rax
  mov rdi, rax
  call vuna_Base_x46_Data_x46_Tuple_x46_Ops_x46_secondOf
  mov qword ptr [rbp-136], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-144], rax
  mov rdi, [rbp-136]
  mov qword ptr [rbp-136], 0
  mov rsi, rax
  mov qword ptr [rbp-144], 0
  call vuna_Vuna_x46_Target_x46_Ocaml_x46_Term_x46_gsDepOfFamily
  mov qword ptr [rbp-152], rax
  mov qword ptr [rbp-160], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-168], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-176], rax
  mov rdi, [rbp-64]
  mov qword ptr [rbp-64], 0
  call vuna_Base_x46_Data_x46_Tuple_x46_Ops_x46_secondOf
  mov qword ptr [rbp-184], rax
  mov rdi, [rbp-176]
  mov qword ptr [rbp-176], 0
  mov rsi, rax
  mov qword ptr [rbp-184], 0
  call vuna_Vuna_x46_Target_x46_Ocaml_x46_Decl_x46_recordFieldLabel
  mov qword ptr [rbp-192], rax
  mov rdi, [rbp-160]
  mov qword ptr [rbp-160], 0
  mov rsi, [rbp-168]
  mov qword ptr [rbp-168], 0
  mov rdx, rax
  mov qword ptr [rbp-192], 0
  call vuna_Vuna_x46_Target_x46_Ocaml_x46_Term_x46_recordLabelOf
  mov qword ptr [rbp-208], rax
  mov rax, [rbp-96]
  mov qword ptr [rbp-96], 0
  mov qword ptr [rbp-216], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-224], rax
  mov rax, [rbp-208]
  mov qword ptr [rbp-208], 0
  mov rdx, [rbp-224]
  mov qword ptr [rdx], rax
  mov rax, [rbp-216]
  mov qword ptr [rbp-216], 0
  mov rdx, [rbp-224]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-224], 0
  mov qword ptr [rbp-232], rax
  mov rdi, [rbp-128]
  mov qword ptr [rbp-128], 0
  call vuna_Base_x46_Data_x46_Tuple_x46_Ops_x46_firstOf
  mov qword ptr [rbp-240], rax
  call rt_alloc32
  mov qword ptr [rbp-248], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-232]
  mov qword ptr [rbp-232], 0
  mov rdx, [rbp-248]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-240]
  mov qword ptr [rbp-240], 0
  mov rdx, [rbp-248]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-248], 0
  mov qword ptr [rbp-256], rax
  mov rax, [rbp-152]
  mov qword ptr [rbp-152], 0
  mov qword ptr [rbp-264], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-272], rax
  mov rax, [rbp-256]
  mov qword ptr [rbp-256], 0
  mov rdx, [rbp-272]
  mov qword ptr [rdx], rax
  mov rax, [rbp-264]
  mov qword ptr [rbp-264], 0
  mov rdx, [rbp-272]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-272], 0
  mov qword ptr [rbp-280], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-288], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-280]
  mov qword ptr [rbp-280], 0
  mov rdx, [rbp-288]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-288], 0
  jmp .L496
  .L495:
  cmp qword ptr [rbp-120], 0
  jne .L497
  .L495x:
  call rt_alloc16
  mov qword ptr [rbp-296], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  mov qword ptr [rbp-296], 0
  jmp .L498
  .L497:
  call rt_trap_impossible
  .L498:
  .L496:
  jmp .L494
  .L493:
  cmp qword ptr [rbp-88], 0
  jne .L499
  .L493x:
  call rt_alloc16
  mov qword ptr [rbp-304], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  mov qword ptr [rbp-304], 0
  jmp .L500
  .L499:
  call rt_trap_impossible
  .L500:
  .L494:
  jmp .L492
  .L491:
  cmp qword ptr [rbp-56], 0
  jne .L501
  .L491x:
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-312], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-320], rax
  cmp qword ptr [rbp-320], 1
  jne .L503
  mov rdx, [rbp-312]
  mov rax, [rdx+8]
  mov rdx, [rbp-312]
  mov qword ptr [rbp-312], 0
  mov rax, [rdx+16]
  call rt_alloc16
  mov qword ptr [rbp-344], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  mov qword ptr [rbp-344], 0
  jmp .L504
  .L503:
  cmp qword ptr [rbp-320], 0
  jne .L505
  .L503x:
  call rt_alloc16
  mov qword ptr [rbp-352], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  mov qword ptr [rbp-352], 0
  mov qword ptr [rbp-360], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-368], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-376], rax
  mov rax, [rbp-360]
  mov qword ptr [rbp-360], 0
  mov rdx, [rbp-376]
  mov qword ptr [rdx], rax
  mov rax, [rbp-368]
  mov qword ptr [rbp-368], 0
  mov rdx, [rbp-376]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-376], 0
  mov qword ptr [rbp-384], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-392], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-384]
  mov qword ptr [rbp-384], 0
  mov rdx, [rbp-392]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-392], 0
  jmp .L506
  .L505:
  call rt_trap_impossible
  .L506:
  .L504:
  jmp .L502
  .L501:
  call rt_trap_impossible
  .L502:
  .L492:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Target_x46_Ocaml_x46_Term_x46_nonErasedBinderText
vuna_Vuna_x46_Target_x46_Ocaml_x46_Term_x46_nonErasedBinderText:
  push rbp
  mov rbp, rsp
  sub rsp, 64
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L507:
  mov rax, [rbp-16]
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov rdx, [rbp-24]
  mov rax, [rdx+16]
  mov qword ptr [rbp-48], rax
  mov rdx, [rbp-24]
  mov rax, [rdx+24]
  mov rax, [rbp-48]
  test rax, rax
  je .L508
  lea rax, [rip + .Llit_41]
  jmp .L509
  .L508:
  mov rdi, [rbp-16]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Target_x46_Ocaml_x46_Decl_x46_irBinderText
  .L509:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Target_x46_Ocaml_x46_Term_x46_gsWithTyDeps_lam511
vuna_Vuna_x46_Target_x46_Ocaml_x46_Term_x46_gsWithTyDeps_lam511:
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-16], rsi
  mov qword ptr [rbp-24], rdx
  mov rdi, rsi
  mov rsi, rdx
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Target_x46_Ocaml_x46_Term_x46_gsAddDep
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Target_x46_Ocaml_x46_Term_x46_gsWithTyDeps
vuna_Vuna_x46_Target_x46_Ocaml_x46_Term_x46_gsWithTyDeps:
  push rbp
  mov rbp, rsp
  sub rsp, 112
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L510:
  lea rax, [rip + vuna_static_vuna_Vuna_x46_Target_x46_Ocaml_x46_Term_x46_gsWithTyDeps_lam511_2]
  mov qword ptr [rbp-32], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-40], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-48], rax
  mov rdx, rax
  mov rax, [rdx+8]
  mov qword ptr [rbp-56], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-64], rax
  call rt_alloc16
  mov qword ptr [rbp-72], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov qword ptr [rbp-80], rdx
  call rt_alloc32
  mov qword ptr [rbp-88], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-64]
  mov rdx, [rbp-88]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-80]
  mov rdx, [rbp-88]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-96], rax
  mov rdi, [rbp-56]
  mov rsi, rax
  call vuna_Vuna_x46_Target_x46_Ocaml_x46_Decl_x46_irTyDeclDeps
  mov qword ptr [rbp-104], rax
  mov rdi, [rbp-32]
  mov rsi, [rbp-40]
  mov rdx, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Base_x46_Data_x46_List_x46_foldl
.globl vuna_Vuna_x46_Target_x46_Ocaml_x46_Term_x46_genLamParams_lam521
vuna_Vuna_x46_Target_x46_Ocaml_x46_Term_x46_genLamParams_lam521:
  push rbp
  mov rbp, rsp
  sub rsp, 144
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-32], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov rax, [rdi+24]
  mov qword ptr [rbp-24], rax
  mov qword ptr [rbp-40], rsi
  mov rdx, rsi
  mov rax, [rdx]
  mov qword ptr [rbp-48], rax
  mov rdx, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-56], rax
  mov rdi, [rbp-16]
  mov qword ptr [rbp-16], 0
  call vuna_Vuna_x46_Target_x46_Ocaml_x46_Decl_x46_irBinderText
  mov qword ptr [rbp-64], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-72], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-80], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov rdx, [rbp-80]
  mov qword ptr [rdx], rax
  mov rax, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov rdx, [rbp-80]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-80], 0
  mov qword ptr [rbp-88], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-96], rax
  call rt_alloc32
  mov qword ptr [rbp-104], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov rdx, [rbp-104]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-96]
  mov qword ptr [rbp-96], 0
  mov rdx, [rbp-104]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-104], 0
  mov qword ptr [rbp-112], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-120], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-128], rax
  mov rax, [rbp-112]
  mov qword ptr [rbp-112], 0
  mov rdx, [rbp-128]
  mov qword ptr [rdx], rax
  mov rax, [rbp-120]
  mov qword ptr [rbp-120], 0
  mov rdx, [rbp-128]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-128], 0
  mov qword ptr [rbp-136], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-144], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-136]
  mov qword ptr [rbp-136], 0
  mov rdx, [rbp-144]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Target_x46_Ocaml_x46_Term_x46_genLamParams
vuna_Vuna_x46_Target_x46_Ocaml_x46_Term_x46_genLamParams:
  push rbp
  mov rbp, rsp
  sub rsp, 224
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L512:
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 1
  jne .L513
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-48], rax
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-56], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-64], rax
  mov rdx, rax
  mov rax, [rdx+16]
  test rax, rax
  je .L515
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-24], rax
  jmp .L512
  .L515:
  mov rax, [rbp-48]
  mov qword ptr [rbp-72], rax
  mov rdx, rax
  mov qword ptr [rbp-72], 0
  mov rax, [rdx+24]
  mov qword ptr [rbp-80], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-88], rax
  cmp qword ptr [rbp-88], 1
  jne .L517
  mov rdx, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-96], rax
  mov rdi, rax
  call vuna_Vuna_x46_Ir_x46_Model_x46_irTyAnnotatable
  test rax, rax
  je .L519
  mov rdi, [rbp-16]
  mov rsi, [rbp-96]
  call vuna_Vuna_x46_Target_x46_Ocaml_x46_Term_x46_gsWithTyDeps
  mov qword ptr [rbp-104], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-112], rax
  mov rdx, rax
  mov qword ptr [rbp-112], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-120], rax
  mov rax, [rbp-96]
  mov qword ptr [rbp-96], 0
  mov qword ptr [rbp-128], rax
  mov rdi, [rbp-120]
  mov qword ptr [rbp-120], 0
  mov rsi, rax
  mov qword ptr [rbp-128], 0
  call vuna_Vuna_x46_Target_x46_Ocaml_x46_Decl_x46_irTyText
  mov qword ptr [rbp-136], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-144], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-136]
  mov qword ptr [rbp-136], 0
  mov rdx, [rbp-144]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-144], 0
  mov qword ptr [rbp-152], rax
  mov rdi, [rbp-104]
  mov qword ptr [rbp-104], 0
  mov rsi, [rbp-56]
  mov qword ptr [rbp-56], 0
  call vuna_Vuna_x46_Target_x46_Ocaml_x46_Term_x46_genLamParams
  mov qword ptr [rbp-160], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-168], rax
  lea rax, [rip + vuna_Vuna_x46_Target_x46_Ocaml_x46_Term_x46_genLamParams_lam521]
  mov rdx, [rbp-168]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-168]
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rdx, [rbp-168]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-152]
  mov qword ptr [rbp-152], 0
  mov rdx, [rbp-168]
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  mov qword ptr [rbp-168], 0
  mov qword ptr [rbp-176], rax
  mov rdi, [rbp-160]
  mov qword ptr [rbp-160], 0
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Common_x46_bind
  .L519:
  mov rdi, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov rsi, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rdx, [rbp-56]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Target_x46_Ocaml_x46_Term_x46_genLamParamsUnannotated
  .L517:
  cmp qword ptr [rbp-88], 0
  jne .L522
  .L517x:
  mov rdi, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov rsi, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rdx, [rbp-56]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Target_x46_Ocaml_x46_Term_x46_genLamParamsUnannotated
  .L522:
  call rt_trap_impossible
  .L523:
  .L518:
  .L516:
  jmp .L514
  .L513:
  cmp qword ptr [rbp-40], 0
  jne .L524
  .L513x:
  call rt_alloc16
  mov qword ptr [rbp-184], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  mov qword ptr [rbp-184], 0
  mov qword ptr [rbp-192], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-200], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-208], rax
  mov rax, [rbp-192]
  mov qword ptr [rbp-192], 0
  mov rdx, [rbp-208]
  mov qword ptr [rdx], rax
  mov rax, [rbp-200]
  mov qword ptr [rbp-200], 0
  mov rdx, [rbp-208]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-208], 0
  mov qword ptr [rbp-216], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-224], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-216]
  mov qword ptr [rbp-216], 0
  mov rdx, [rbp-224]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-224], 0
  jmp .L525
  .L524:
  call rt_trap_impossible
  .L525:
  .L514:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Target_x46_Ocaml_x46_Term_x46_genLamParamsUnannotated_lam527
vuna_Vuna_x46_Target_x46_Ocaml_x46_Term_x46_genLamParamsUnannotated_lam527:
  push rbp
  mov rbp, rsp
  sub rsp, 144
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-24], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov qword ptr [rbp-32], rsi
  mov rdx, rsi
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-48], rax
  mov rdi, [rbp-16]
  mov qword ptr [rbp-16], 0
  call vuna_Vuna_x46_Target_x46_Ocaml_x46_Decl_x46_irBinderText
  mov qword ptr [rbp-56], rax
  call rt_alloc16
  mov qword ptr [rbp-64], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-72], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-80], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov rdx, [rbp-80]
  mov qword ptr [rdx], rax
  mov rax, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov rdx, [rbp-80]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-80], 0
  mov qword ptr [rbp-88], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-96], rax
  call rt_alloc32
  mov qword ptr [rbp-104], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov rdx, [rbp-104]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-96]
  mov qword ptr [rbp-96], 0
  mov rdx, [rbp-104]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-104], 0
  mov qword ptr [rbp-112], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-120], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-128], rax
  mov rax, [rbp-112]
  mov qword ptr [rbp-112], 0
  mov rdx, [rbp-128]
  mov qword ptr [rdx], rax
  mov rax, [rbp-120]
  mov qword ptr [rbp-120], 0
  mov rdx, [rbp-128]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-128], 0
  mov qword ptr [rbp-136], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-144], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-136]
  mov qword ptr [rbp-136], 0
  mov rdx, [rbp-144]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Target_x46_Ocaml_x46_Term_x46_genLamParamsUnannotated
vuna_Vuna_x46_Target_x46_Ocaml_x46_Term_x46_genLamParamsUnannotated:
  push rbp
  mov rbp, rsp
  sub rsp, 64
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  .L526:
  mov rdi, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov rsi, [rbp-32]
  mov qword ptr [rbp-32], 0
  call vuna_Vuna_x46_Target_x46_Ocaml_x46_Term_x46_genLamParams
  mov qword ptr [rbp-40], rax
  call rt_alloc32
  mov qword ptr [rbp-48], rax
  lea rax, [rip + vuna_Vuna_x46_Target_x46_Ocaml_x46_Term_x46_genLamParamsUnannotated_lam527]
  mov rdx, [rbp-48]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-48]
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rdx, [rbp-48]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-56], rax
  mov rdi, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Common_x46_bind
.globl vuna_Vuna_x46_Target_x46_Ocaml_x46_Term_x46_hasCatchAll
vuna_Vuna_x46_Target_x46_Ocaml_x46_Term_x46_hasCatchAll:
  push rbp
  mov rbp, rsp
  sub rsp, 80
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-80], 0
  mov qword ptr [rbp-72], 0
  mov qword ptr [rbp-16], rdi
  .L528:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-32], rax
  cmp qword ptr [rbp-32], 1
  jne .L529
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov qword ptr [rbp-40], rax
  mov rdx, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-48], rax
  mov rdi, [rbp-40]
  call vuna_Vuna_x46_Ir_x46_Model_x46_irAltCtorOf
  mov qword ptr [rbp-56], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-64], rax
  cmp qword ptr [rbp-64], 0
  jne .L531
  mov rax, 1
  jmp .L532
  .L531:
  cmp qword ptr [rbp-64], 1
  jne .L533
  .L531x:
  mov rdx, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov rax, [rdx+8]
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-16], rax
  jmp .L528
  .L533:
  call rt_trap_impossible
  .L534:
  .L532:
  jmp .L530
  .L529:
  cmp qword ptr [rbp-32], 0
  jne .L535
  .L529x:
  mov rax, 0
  jmp .L536
  .L535:
  call rt_trap_impossible
  .L536:
  .L530:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Target_x46_Ocaml_x46_Term_x46_recordPatFields
vuna_Vuna_x46_Target_x46_Ocaml_x46_Term_x46_recordPatFields:
  push rbp
  mov rbp, rsp
  sub rsp, 224
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  mov qword ptr [rbp-40], rcx
  .L537:
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-48], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-56], rax
  cmp qword ptr [rbp-56], 1
  jne .L538
  mov rdx, [rbp-48]
  mov rax, [rdx+8]
  mov qword ptr [rbp-64], rax
  mov rdx, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-80], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-88], rax
  cmp qword ptr [rbp-88], 0
  jne .L540
  call rt_alloc16
  mov qword ptr [rbp-96], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  mov qword ptr [rbp-96], 0
  jmp .L541
  .L540:
  cmp qword ptr [rbp-88], 1
  jne .L542
  .L540x:
  mov rdx, [rbp-80]
  mov rax, [rdx+8]
  mov qword ptr [rbp-104], rax
  mov rdx, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-112], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-120], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-128], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-136], rax
  mov rdi, [rbp-64]
  mov qword ptr [rbp-64], 0
  call vuna_Base_x46_Data_x46_Tuple_x46_Ops_x46_secondOf
  mov qword ptr [rbp-144], rax
  mov rdi, [rbp-136]
  mov qword ptr [rbp-136], 0
  mov rsi, rax
  mov qword ptr [rbp-144], 0
  call vuna_Vuna_x46_Target_x46_Ocaml_x46_Decl_x46_recordFieldLabel
  mov qword ptr [rbp-152], rax
  mov rdi, [rbp-120]
  mov qword ptr [rbp-120], 0
  mov rsi, [rbp-128]
  mov qword ptr [rbp-128], 0
  mov rdx, rax
  mov qword ptr [rbp-152], 0
  call vuna_Vuna_x46_Target_x46_Ocaml_x46_Term_x46_recordLabelOf
  mov qword ptr [rbp-160], rax
  mov rax, [rbp-104]
  mov qword ptr [rbp-104], 0
  mov qword ptr [rbp-168], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-176], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-168]
  mov qword ptr [rbp-168], 0
  mov rdx, [rbp-176]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-176], 0
  mov qword ptr [rbp-184], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-192], rax
  mov rax, [rbp-160]
  mov qword ptr [rbp-160], 0
  mov rdx, [rbp-192]
  mov qword ptr [rdx], rax
  mov rax, [rbp-184]
  mov qword ptr [rbp-184], 0
  mov rdx, [rbp-192]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-192], 0
  mov qword ptr [rbp-200], rax
  mov rdi, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov rsi, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rdx, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov rcx, [rbp-112]
  mov qword ptr [rbp-112], 0
  call vuna_Vuna_x46_Target_x46_Ocaml_x46_Term_x46_recordPatFields
  mov qword ptr [rbp-208], rax
  call rt_alloc32
  mov qword ptr [rbp-216], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-200]
  mov qword ptr [rbp-200], 0
  mov rdx, [rbp-216]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-208]
  mov qword ptr [rbp-208], 0
  mov rdx, [rbp-216]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-216], 0
  jmp .L543
  .L542:
  call rt_trap_impossible
  .L543:
  .L541:
  jmp .L539
  .L538:
  cmp qword ptr [rbp-56], 0
  jne .L544
  .L538x:
  call rt_alloc16
  mov qword ptr [rbp-224], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  mov qword ptr [rbp-224], 0
  jmp .L545
  .L544:
  call rt_trap_impossible
  .L545:
  .L539:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Target_x46_Ocaml_x46_Term_x46_termOrImpossible
vuna_Vuna_x46_Target_x46_Ocaml_x46_Term_x46_termOrImpossible:
  push rbp
  mov rbp, rsp
  sub rsp, 48
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L546:
  mov rax, [rbp-16]
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 0
  jne .L547
  mov rax, [rbp-24]
  jmp .L548
  .L547:
  cmp qword ptr [rbp-40], 1
  jne .L549
  .L547x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  jmp .L550
  .L549:
  call rt_trap_impossible
  .L550:
  .L548:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Target_x46_Ocaml_x46_Term_x46_genRtLocTerm_lam552
vuna_Vuna_x46_Target_x46_Ocaml_x46_Term_x46_genRtLocTerm_lam552:
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 256
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-256], 0
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-24], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov rbx, [rdi+24]
  mov rax, [rdi+32]
  mov qword ptr [rbp-32], rax
  mov qword ptr [rbp-48], rsi
  mov rdx, rsi
  mov rax, [rdx]
  mov qword ptr [rbp-56], rax
  mov rdx, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-64], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-72], rax
  lea rax, [rip + .Llit_41]
  mov qword ptr [rbp-80], rax
  mov rdi, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov rsi, rax
  mov qword ptr [rbp-80], 0
  call rt_str_eq
  test rax, rax
  je .L553
  mov rax, 1
  jmp .L554
  .L553:
  xor rax, rax
  test rbx, rbx
  setle al
  .L554:
  test rax, rax
  je .L555
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-88], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-96], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-104], rax
  mov rax, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov rdx, [rbp-104]
  mov qword ptr [rdx], rax
  mov rax, [rbp-96]
  mov qword ptr [rbp-96], 0
  mov rdx, [rbp-104]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-104], 0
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
  jmp .L556
  .L555:
  mov rax, [rbp-64]
  mov qword ptr [rbp-128], rax
  mov rdx, rax
  mov qword ptr [rbp-128], 0
  mov rax, [rdx+24]
  mov qword ptr [rbp-136], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-144], rax
  mov rax, [rbp-136]
  mov rax, [rax+8]
  cmp rax, 1
  jne .L557
  mov rsi, [rbp-144]
  mov qword ptr [rbp-144], 0
  mov rdi, [rbp-136]
  mov qword ptr [rbp-136], 0
  mov r11, [rdi]
  call r11
  jmp .L558
  .L557:
  sub rsp, 8
  mov rax, [rbp-144]
  push rax
  mov rdx, rsp
  mov rsi, 1
  mov rdi, [rbp-136]
  call rt_apply
  add rsp, 16
  .L558:
  mov qword ptr [rbp-152], rax
  lea rax, [rip + .Llit_174]
  mov qword ptr [rbp-160], rax
  mov rdi, rbx
  call rt_str_from_int
  mov rsi, rax
  mov rdi, [rbp-160]
  mov qword ptr [rbp-160], 0
  call rt_str_concat
  mov qword ptr [rbp-160], rax
  lea rax, [rip + .Llit_108]
  mov rsi, rax
  mov rdi, [rbp-160]
  mov qword ptr [rbp-160], 0
  call rt_str_concat
  mov qword ptr [rbp-160], rax
  mov rdi, [rbp-152]
  call vuna_Vuna_x46_Target_x46_Ocaml_x46_Decl_x46_ocamlString
  mov rsi, rax
  mov rdi, [rbp-160]
  mov qword ptr [rbp-160], 0
  call rt_str_concat
  mov qword ptr [rbp-160], rax
  lea rax, [rip + .Llit_144]
  mov rsi, rax
  mov rdi, [rbp-160]
  mov qword ptr [rbp-160], 0
  call rt_str_concat
  mov qword ptr [rbp-160], rax
  mov qword ptr [rbp-168], rax
  mov rax, [rbp-152]
  mov qword ptr [rbp-152], 0
  mov qword ptr [rbp-176], rax
  lea rax, [rip + .Llit_161]
  mov rsi, rax
  mov rdi, [rbp-176]
  mov qword ptr [rbp-176], 0
  call rt_str_concat
  mov qword ptr [rbp-176], rax
  mov rdi, rbx
  call rt_str_from_int
  mov rsi, rax
  mov rdi, [rbp-176]
  mov qword ptr [rbp-176], 0
  call rt_str_concat
  mov qword ptr [rbp-176], rax
  lea rax, [rip + .Llit_161]
  mov rsi, rax
  mov rdi, [rbp-176]
  mov qword ptr [rbp-176], 0
  call rt_str_concat
  mov qword ptr [rbp-176], rax
  mov rdi, [rbp-32]
  call rt_str_from_int
  mov rsi, rax
  mov rdi, [rbp-176]
  mov qword ptr [rbp-176], 0
  call rt_str_concat
  mov qword ptr [rbp-176], rax
  mov qword ptr [rbp-184], rax
  lea rax, [rip + .Llit_47]
  mov qword ptr [rbp-192], rax
  mov rax, [rbp-168]
  mov qword ptr [rbp-168], 0
  mov rsi, rax
  mov rdi, [rbp-192]
  mov qword ptr [rbp-192], 0
  call rt_str_concat
  mov qword ptr [rbp-192], rax
  lea rax, [rip + .Llit_171]
  mov rsi, rax
  mov rdi, [rbp-192]
  mov qword ptr [rbp-192], 0
  call rt_str_concat
  mov qword ptr [rbp-192], rax
  mov rdi, [rbp-56]
  mov qword ptr [rbp-56], 0
  call vuna_Vuna_x46_Target_x46_Ocaml_x46_Render_x46_renderTerm
  mov rsi, rax
  mov rdi, [rbp-192]
  mov qword ptr [rbp-192], 0
  call rt_str_concat
  mov qword ptr [rbp-192], rax
  lea rax, [rip + .Llit_172]
  mov rsi, rax
  mov rdi, [rbp-192]
  mov qword ptr [rbp-192], 0
  call rt_str_concat
  mov qword ptr [rbp-192], rax
  mov rdi, [rbp-184]
  mov qword ptr [rbp-184], 0
  call vuna_Vuna_x46_Target_x46_Ocaml_x46_Decl_x46_ocamlString
  mov rsi, rax
  mov rdi, [rbp-192]
  mov qword ptr [rbp-192], 0
  call rt_str_concat
  mov qword ptr [rbp-192], rax
  lea rax, [rip + .Llit_173]
  mov rsi, rax
  mov rdi, [rbp-192]
  mov qword ptr [rbp-192], 0
  call rt_str_concat
  mov qword ptr [rbp-192], rax
  mov qword ptr [rbp-200], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-208], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-200]
  mov qword ptr [rbp-200], 0
  mov rdx, [rbp-208]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-208], 0
  mov qword ptr [rbp-216], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-224], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-232], rax
  mov rax, [rbp-216]
  mov qword ptr [rbp-216], 0
  mov rdx, [rbp-232]
  mov qword ptr [rdx], rax
  mov rax, [rbp-224]
  mov qword ptr [rbp-224], 0
  mov rdx, [rbp-232]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-232], 0
  mov qword ptr [rbp-240], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-248], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-240]
  mov qword ptr [rbp-240], 0
  mov rdx, [rbp-248]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  .L556:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Vuna_x46_Target_x46_Ocaml_x46_Term_x46_genRtLocTerm
vuna_Vuna_x46_Target_x46_Ocaml_x46_Term_x46_genRtLocTerm:
  push rbp
  mov rbp, rsp
  sub rsp, 80
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-80], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  mov qword ptr [rbp-40], rcx
  mov qword ptr [rbp-48], r8
  .L551:
  mov rdi, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov rsi, [rbp-24]
  mov qword ptr [rbp-24], 0
  call vuna_Vuna_x46_Target_x46_Ocaml_x46_Term_x46_genIr
  mov qword ptr [rbp-56], rax
  mov rdi, 40
  call rt_alloc_fast
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-64], rax
  lea rax, [rip + vuna_Vuna_x46_Target_x46_Ocaml_x46_Term_x46_genRtLocTerm_lam552]
  mov rdx, [rbp-64]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-64]
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rdx, [rbp-64]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-40]
  mov rdx, [rbp-64]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-48]
  mov rdx, [rbp-64]
  mov qword ptr [rdx+32], rax
  mov rax, rdx
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-72], rax
  mov rdi, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Common_x46_bind
.globl vuna_Vuna_x46_Target_x46_Ocaml_x46_Term_x46_genIr
vuna_Vuna_x46_Target_x46_Ocaml_x46_Term_x46_genIr:
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .p2align 4
  .L559:
  mov rdi, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov rsi, [rbp-24]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Target_x46_Ocaml_x46_Term_x46_genIrNode
.globl vuna_Vuna_x46_Target_x46_Ocaml_x46_Term_x46_genAppNode_lam562
vuna_Vuna_x46_Target_x46_Ocaml_x46_Term_x46_genAppNode_lam562:
  push rbp
  mov rbp, rsp
  sub rsp, 112
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-24], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov qword ptr [rbp-32], rsi
  mov rdx, rsi
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-48], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-56], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-64], rax
  call rt_alloc32
  mov qword ptr [rbp-72], rax
  mov rdx, rax
  mov qword ptr [rdx], 2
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
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-88], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-96], rax
  mov rax, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov rdx, [rbp-96]
  mov qword ptr [rdx], rax
  mov rax, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov rdx, [rbp-96]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-96], 0
  mov qword ptr [rbp-104], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-112], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-104]
  mov qword ptr [rbp-104], 0
  mov rdx, [rbp-112]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Target_x46_Ocaml_x46_Term_x46_genAppNode_lam561
vuna_Vuna_x46_Target_x46_Ocaml_x46_Term_x46_genAppNode_lam561:
  push rbp
  mov rbp, rsp
  sub rsp, 80
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-80], 0
  mov qword ptr [rbp-24], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov qword ptr [rbp-32], rsi
  mov rdx, rsi
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-48], rax
  mov rdi, rax
  mov qword ptr [rbp-48], 0
  mov rsi, [rbp-16]
  mov qword ptr [rbp-16], 0
  call vuna_Vuna_x46_Target_x46_Ocaml_x46_Term_x46_genIr
  mov qword ptr [rbp-56], rax
  call rt_alloc32
  mov qword ptr [rbp-64], rax
  lea rax, [rip + vuna_Vuna_x46_Target_x46_Ocaml_x46_Term_x46_genAppNode_lam562]
  mov rdx, [rbp-64]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-64]
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rdx, [rbp-64]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-72], rax
  mov rdi, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Common_x46_bind
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Target_x46_Ocaml_x46_Term_x46_genAppNode
vuna_Vuna_x46_Target_x46_Ocaml_x46_Term_x46_genAppNode:
  push rbp
  mov rbp, rsp
  sub rsp, 64
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  .L560:
  mov rdi, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov rsi, [rbp-24]
  mov qword ptr [rbp-24], 0
  call vuna_Vuna_x46_Target_x46_Ocaml_x46_Term_x46_genIr
  mov qword ptr [rbp-40], rax
  call rt_alloc32
  mov qword ptr [rbp-48], rax
  lea rax, [rip + vuna_Vuna_x46_Target_x46_Ocaml_x46_Term_x46_genAppNode_lam561]
  mov rdx, [rbp-48]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-48]
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rdx, [rbp-48]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-56], rax
  mov rdi, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Common_x46_bind
.globl vuna_Vuna_x46_Target_x46_Ocaml_x46_Term_x46_genCaseDefault_lam565
vuna_Vuna_x46_Target_x46_Ocaml_x46_Term_x46_genCaseDefault_lam565:
  push rbp
  mov rbp, rsp
  sub rsp, 128
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-32], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov rax, [rdi+24]
  mov qword ptr [rbp-24], rax
  mov qword ptr [rbp-40], rsi
  mov rdx, rsi
  mov rax, [rdx]
  mov qword ptr [rbp-48], rax
  mov rdx, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-56], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-64], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-72], rax
  mov rdi, [rbp-16]
  mov qword ptr [rbp-16], 0
  call vuna_Vuna_x46_Target_x46_Ocaml_x46_Term_x46_hasCatchAll
  mov qword ptr [rbp-80], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-88], rax
  mov rdx, rax
  mov qword ptr [rdx], 6
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov rdx, [rbp-88]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov rdx, [rbp-88]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov rdx, [rbp-88]
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  mov qword ptr [rbp-88], 0
  mov qword ptr [rbp-96], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-104], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-112], rax
  mov rax, [rbp-96]
  mov qword ptr [rbp-96], 0
  mov rdx, [rbp-112]
  mov qword ptr [rdx], rax
  mov rax, [rbp-104]
  mov qword ptr [rbp-104], 0
  mov rdx, [rbp-112]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-112], 0
  mov qword ptr [rbp-120], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-128], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-120]
  mov qword ptr [rbp-120], 0
  mov rdx, [rbp-128]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Target_x46_Ocaml_x46_Term_x46_genCaseDefault_lam564
vuna_Vuna_x46_Target_x46_Ocaml_x46_Term_x46_genCaseDefault_lam564:
  push rbp
  mov rbp, rsp
  sub rsp, 80
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-80], 0
  mov qword ptr [rbp-24], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov qword ptr [rbp-32], rsi
  mov rdx, rsi
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-48], rax
  mov rdi, rax
  mov qword ptr [rbp-48], 0
  mov rsi, [rbp-16]
  call vuna_Vuna_x46_Target_x46_Ocaml_x46_Term_x46_genArms
  mov qword ptr [rbp-56], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-64], rax
  lea rax, [rip + vuna_Vuna_x46_Target_x46_Ocaml_x46_Term_x46_genCaseDefault_lam565]
  mov rdx, [rbp-64]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-64]
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov rdx, [rbp-64]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rdx, [rbp-64]
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-72], rax
  mov rdi, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Common_x46_bind
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Target_x46_Ocaml_x46_Term_x46_genCaseDefault
vuna_Vuna_x46_Target_x46_Ocaml_x46_Term_x46_genCaseDefault:
  push rbp
  mov rbp, rsp
  sub rsp, 64
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  .L563:
  mov rdi, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov rsi, [rbp-24]
  mov qword ptr [rbp-24], 0
  call vuna_Vuna_x46_Target_x46_Ocaml_x46_Term_x46_genIr
  mov qword ptr [rbp-40], rax
  call rt_alloc32
  mov qword ptr [rbp-48], rax
  lea rax, [rip + vuna_Vuna_x46_Target_x46_Ocaml_x46_Term_x46_genCaseDefault_lam564]
  mov rdx, [rbp-48]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-48]
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rdx, [rbp-48]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-56], rax
  mov rdi, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Common_x46_bind
.globl vuna_Vuna_x46_Target_x46_Ocaml_x46_Term_x46_genIrNode_lam569
vuna_Vuna_x46_Target_x46_Ocaml_x46_Term_x46_genIrNode_lam569:
  push rbp
  mov rbp, rsp
  sub rsp, 224
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-224], 0
  mov qword ptr [rbp-48], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov rax, [rdi+24]
  mov qword ptr [rbp-24], rax
  mov rax, [rdi+32]
  mov qword ptr [rbp-32], rax
  mov rax, [rdi+40]
  mov qword ptr [rbp-40], rax
  mov qword ptr [rbp-56], rsi
  mov rdx, rsi
  mov rax, [rdx]
  mov qword ptr [rbp-64], rax
  mov rdx, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-72], rax
  mov rdi, rax
  mov qword ptr [rbp-72], 0
  mov rsi, [rbp-16]
  mov rdx, [rbp-24]
  mov qword ptr [rbp-24], 0
  call vuna_Vuna_x46_Target_x46_Ocaml_x46_Term_x46_genCtorRef
  mov qword ptr [rbp-80], rax
  mov rdi, rax
  call vuna_Base_x46_Data_x46_Tuple_x46_Ops_x46_secondOf
  mov qword ptr [rbp-88], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-96], rax
  mov rdi, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov rsi, rax
  mov qword ptr [rbp-96], 0
  call vuna_Vuna_x46_Target_x46_Ocaml_x46_Term_x46_gsDepOfFamily
  mov qword ptr [rbp-104], rax
  mov rdi, [rbp-80]
  mov qword ptr [rbp-80], 0
  call vuna_Base_x46_Data_x46_Tuple_x46_Ops_x46_firstOf
  mov qword ptr [rbp-112], rax
  mov rax, [rbp-104]
  mov qword ptr [rbp-120], rax
  mov rdx, rax
  mov qword ptr [rbp-120], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-128], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-136], rax
  mov rdi, [rbp-128]
  mov qword ptr [rbp-128], 0
  mov rsi, rax
  mov qword ptr [rbp-136], 0
  call vuna_Vuna_x46_Target_x46_Ocaml_x46_Decl_x46_irTyText
  mov qword ptr [rbp-144], rax
  mov rdi, [rbp-64]
  mov qword ptr [rbp-64], 0
  call vuna_Vuna_x46_Target_x46_Ocaml_x46_Render_x46_renderTerm
  mov qword ptr [rbp-152], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-160], rax
  mov rdi, [rbp-112]
  mov qword ptr [rbp-112], 0
  mov rsi, [rbp-144]
  mov qword ptr [rbp-144], 0
  mov rdx, [rbp-152]
  mov qword ptr [rbp-152], 0
  mov rcx, rax
  call vuna_Vuna_x46_Target_x46_Ocaml_x46_Term_x46_effThunkText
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
  mov qword ptr [rbp-184], rax
  mov rax, [rbp-104]
  mov qword ptr [rbp-104], 0
  mov qword ptr [rbp-192], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-200], rax
  mov rax, [rbp-184]
  mov qword ptr [rbp-184], 0
  mov rdx, [rbp-200]
  mov qword ptr [rdx], rax
  mov rax, [rbp-192]
  mov qword ptr [rbp-192], 0
  mov rdx, [rbp-200]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-200], 0
  mov qword ptr [rbp-208], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-216], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-208]
  mov qword ptr [rbp-208], 0
  mov rdx, [rbp-216]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Target_x46_Ocaml_x46_Term_x46_genIrNode_lam572
vuna_Vuna_x46_Target_x46_Ocaml_x46_Term_x46_genIrNode_lam572:
  push rbp
  mov rbp, rsp
  sub rsp, 96
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-24], rsi
  mov rdx, rsi
  mov rax, [rdx]
  mov qword ptr [rbp-32], rax
  mov rdx, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-40], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-48], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-56], rax
  mov rdx, rax
  mov qword ptr [rdx], 11
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rdx, [rbp-56]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-64], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-72], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-80], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov rdx, [rbp-80]
  mov qword ptr [rdx], rax
  mov rax, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov rdx, [rbp-80]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-80], 0
  mov qword ptr [rbp-88], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-96], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov rdx, [rbp-96]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Target_x46_Ocaml_x46_Term_x46_genIrNode_lam595
vuna_Vuna_x46_Target_x46_Ocaml_x46_Term_x46_genIrNode_lam595:
  push rbp
  mov rbp, rsp
  sub rsp, 176
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-104], 0
  mov qword ptr [rbp-24], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov qword ptr [rbp-32], rsi
  mov rdx, rsi
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-48], rax
  mov rdi, [rbp-16]
  call vuna_Vuna_x46_Ir_x46_Sym_x46_irRtSymText
  mov qword ptr [rbp-56], rax
  lea rax, [rip + vuna_static_vuna_gv_Vuna_x46_Target_x46_Ocaml_x46_Render_x46_renderTerm_1]
  mov qword ptr [rbp-64], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-72], rax
  mov rdi, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov rsi, rax
  mov qword ptr [rbp-72], 0
  call vuna_Base_x46_Data_x46_List_x46_map
  mov qword ptr [rbp-80], rax
  mov rdi, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov rsi, rax
  mov qword ptr [rbp-80], 0
  call vuna_Vuna_x46_Target_x46_Ocaml_x46_Term_x46_inlineText
  mov qword ptr [rbp-88], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-96], rax
  cmp qword ptr [rbp-96], 1
  jne .L596
  mov rdx, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-112], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-120], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-112]
  mov qword ptr [rbp-112], 0
  mov rdx, [rbp-120]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-120], 0
  mov qword ptr [rbp-128], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-136], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-144], rax
  mov rax, [rbp-128]
  mov qword ptr [rbp-128], 0
  mov rdx, [rbp-144]
  mov qword ptr [rdx], rax
  mov rax, [rbp-136]
  mov qword ptr [rbp-136], 0
  mov rdx, [rbp-144]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-144], 0
  mov qword ptr [rbp-152], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-160], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-152]
  mov qword ptr [rbp-152], 0
  mov rdx, [rbp-160]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-160], 0
  jmp .L597
  .L596:
  cmp qword ptr [rbp-96], 0
  jne .L598
  lea rax, [rip + .Llit_176]
  mov qword ptr [rbp-168], rax
  mov rdi, [rbp-16]
  mov qword ptr [rbp-16], 0
  call vuna_Vuna_x46_Ir_x46_Sym_x46_irRtSymText
  mov rsi, rax
  mov rdi, [rbp-168]
  mov qword ptr [rbp-168], 0
  call rt_str_concat
  mov qword ptr [rbp-168], rax
  lea rax, [rip + .Llit_177]
  mov rsi, rax
  mov rdi, [rbp-168]
  mov qword ptr [rbp-168], 0
  call rt_str_concat
  mov qword ptr [rbp-168], rax
  mov qword ptr [rbp-176], rax
  mov rdi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Diagnostic_x46_icInternal
  .L598:
  call rt_trap_impossible
  .L599:
  .L597:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Target_x46_Ocaml_x46_Term_x46_genIrNode_lam600
vuna_Vuna_x46_Target_x46_Ocaml_x46_Term_x46_genIrNode_lam600:
  push rbp
  mov rbp, rsp
  sub rsp, 176
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-104], 0
  mov qword ptr [rbp-24], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov qword ptr [rbp-32], rsi
  mov rdx, rsi
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-48], rax
  mov rdi, [rbp-16]
  call vuna_Vuna_x46_Ir_x46_Sym_x46_irRtSymText
  mov qword ptr [rbp-56], rax
  lea rax, [rip + vuna_static_vuna_gv_Vuna_x46_Target_x46_Ocaml_x46_Render_x46_renderTerm_1]
  mov qword ptr [rbp-64], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-72], rax
  mov rdi, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov rsi, rax
  mov qword ptr [rbp-72], 0
  call vuna_Base_x46_Data_x46_List_x46_map
  mov qword ptr [rbp-80], rax
  mov rdi, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov rsi, rax
  mov qword ptr [rbp-80], 0
  call vuna_Vuna_x46_Target_x46_Ocaml_x46_Term_x46_inlineText
  mov qword ptr [rbp-88], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-96], rax
  cmp qword ptr [rbp-96], 1
  jne .L601
  mov rdx, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-112], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-120], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-112]
  mov qword ptr [rbp-112], 0
  mov rdx, [rbp-120]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-120], 0
  mov qword ptr [rbp-128], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-136], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-144], rax
  mov rax, [rbp-128]
  mov qword ptr [rbp-128], 0
  mov rdx, [rbp-144]
  mov qword ptr [rdx], rax
  mov rax, [rbp-136]
  mov qword ptr [rbp-136], 0
  mov rdx, [rbp-144]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-144], 0
  mov qword ptr [rbp-152], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-160], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-152]
  mov qword ptr [rbp-152], 0
  mov rdx, [rbp-160]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-160], 0
  jmp .L602
  .L601:
  cmp qword ptr [rbp-96], 0
  jne .L603
  lea rax, [rip + .Llit_176]
  mov qword ptr [rbp-168], rax
  mov rdi, [rbp-16]
  mov qword ptr [rbp-16], 0
  call vuna_Vuna_x46_Ir_x46_Sym_x46_irRtSymText
  mov rsi, rax
  mov rdi, [rbp-168]
  mov qword ptr [rbp-168], 0
  call rt_str_concat
  mov qword ptr [rbp-168], rax
  lea rax, [rip + .Llit_177]
  mov rsi, rax
  mov rdi, [rbp-168]
  mov qword ptr [rbp-168], 0
  call rt_str_concat
  mov qword ptr [rbp-168], rax
  mov qword ptr [rbp-176], rax
  mov rdi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Diagnostic_x46_icInternal
  .L603:
  call rt_trap_impossible
  .L604:
  .L602:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Target_x46_Ocaml_x46_Term_x46_genIrNode_lam608
vuna_Vuna_x46_Target_x46_Ocaml_x46_Term_x46_genIrNode_lam608:
  push rbp
  mov rbp, rsp
  sub rsp, 160
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-32], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov rax, [rdi+24]
  mov qword ptr [rbp-24], rax
  mov qword ptr [rbp-40], rsi
  mov rdx, rsi
  mov rax, [rdx]
  mov qword ptr [rbp-48], rax
  mov rdx, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-56], rax
  lea rax, [rip + .Llit_178]
  mov qword ptr [rbp-64], rax
  mov rdi, [rbp-16]
  call rt_str_from_int
  mov qword ptr [rbp-72], rax
  mov rdi, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov rsi, rax
  mov qword ptr [rbp-72], 0
  call rt_str_concat
  mov qword ptr [rbp-80], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-88], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov rdx, [rbp-88]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-88], 0
  mov qword ptr [rbp-96], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-104], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-112], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-120], rax
  mov rdx, rax
  mov qword ptr [rdx], 4
  mov rax, [rbp-96]
  mov qword ptr [rbp-96], 0
  mov rdx, [rbp-120]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-104]
  mov qword ptr [rbp-104], 0
  mov rdx, [rbp-120]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-112]
  mov qword ptr [rbp-112], 0
  mov rdx, [rbp-120]
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  mov qword ptr [rbp-120], 0
  mov qword ptr [rbp-128], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-136], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-144], rax
  mov rax, [rbp-128]
  mov qword ptr [rbp-128], 0
  mov rdx, [rbp-144]
  mov qword ptr [rdx], rax
  mov rax, [rbp-136]
  mov qword ptr [rbp-136], 0
  mov rdx, [rbp-144]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-144], 0
  mov qword ptr [rbp-152], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-160], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-152]
  mov qword ptr [rbp-152], 0
  mov rdx, [rbp-160]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Target_x46_Ocaml_x46_Term_x46_genIrNode_lam607
vuna_Vuna_x46_Target_x46_Ocaml_x46_Term_x46_genIrNode_lam607:
  push rbp
  mov rbp, rsp
  sub rsp, 96
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-48], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov rax, [rdi+24]
  mov qword ptr [rbp-24], rax
  mov rax, [rdi+32]
  mov qword ptr [rbp-32], rax
  mov rax, [rdi+40]
  mov qword ptr [rbp-40], rax
  mov qword ptr [rbp-56], rsi
  mov rdx, rsi
  mov rax, [rdx]
  mov qword ptr [rbp-64], rax
  mov rdx, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-72], rax
  mov rdi, rax
  mov qword ptr [rbp-72], 0
  mov rsi, [rbp-16]
  mov rdx, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rcx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov r8, [rbp-40]
  mov qword ptr [rbp-40], 0
  call vuna_Vuna_x46_Target_x46_Ocaml_x46_Term_x46_genNatBranches
  mov qword ptr [rbp-80], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-88], rax
  lea rax, [rip + vuna_Vuna_x46_Target_x46_Ocaml_x46_Term_x46_genIrNode_lam608]
  mov rdx, [rbp-88]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-88]
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-16]
  mov rdx, [rbp-88]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov rdx, [rbp-88]
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  mov qword ptr [rbp-88], 0
  mov qword ptr [rbp-96], rax
  mov rdi, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Common_x46_bind
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Target_x46_Ocaml_x46_Term_x46_genIrNode_lam622
vuna_Vuna_x46_Target_x46_Ocaml_x46_Term_x46_genIrNode_lam622:
  push rbp
  mov rbp, rsp
  sub rsp, 176
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-176], 0
  mov qword ptr [rbp-32], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov rax, [rdi+24]
  mov qword ptr [rbp-24], rax
  mov qword ptr [rbp-40], rsi
  mov rdx, rsi
  mov rax, [rdx]
  mov qword ptr [rbp-48], rax
  mov rdx, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-56], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-64], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-72], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov rdx, [rbp-72]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-72], 0
  mov qword ptr [rbp-80], rax
  lea rax, [rip + .Llit_180]
  mov qword ptr [rbp-88], rax
  mov rdi, [rbp-16]
  mov qword ptr [rbp-16], 0
  call vuna_Vuna_x46_Target_x46_Ocaml_x46_Render_x46_renderTerm
  mov rsi, rax
  mov rdi, [rbp-88]
  mov qword ptr [rbp-88], 0
  call rt_str_concat
  mov qword ptr [rbp-88], rax
  lea rax, [rip + .Llit_49]
  mov rsi, rax
  mov rdi, [rbp-88]
  mov qword ptr [rbp-88], 0
  call rt_str_concat
  mov qword ptr [rbp-88], rax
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
  mov qword ptr [rbp-112], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-120], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-128], rax
  mov rdx, rax
  mov qword ptr [rdx], 4
  mov rax, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov rdx, [rbp-128]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-112]
  mov qword ptr [rbp-112], 0
  mov rdx, [rbp-128]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-120]
  mov qword ptr [rbp-120], 0
  mov rdx, [rbp-128]
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  mov qword ptr [rbp-128], 0
  mov qword ptr [rbp-136], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-144], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-152], rax
  mov rax, [rbp-136]
  mov qword ptr [rbp-136], 0
  mov rdx, [rbp-152]
  mov qword ptr [rdx], rax
  mov rax, [rbp-144]
  mov qword ptr [rbp-144], 0
  mov rdx, [rbp-152]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-152], 0
  mov qword ptr [rbp-160], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-168], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-160]
  mov qword ptr [rbp-160], 0
  mov rdx, [rbp-168]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Target_x46_Ocaml_x46_Term_x46_genIrNode_lam619
vuna_Vuna_x46_Target_x46_Ocaml_x46_Term_x46_genIrNode_lam619:
  push rbp
  mov rbp, rsp
  sub rsp, 128
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-32], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov rax, [rdi+24]
  mov qword ptr [rbp-24], rax
  mov qword ptr [rbp-40], rsi
  mov rdx, rsi
  mov rax, [rdx]
  mov qword ptr [rbp-48], rax
  mov rdx, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-56], rax
  mov rdi, [rbp-24]
  call vuna_Vuna_x46_Target_x46_Ocaml_x46_Term_x46_nonErasedBinderText
  mov qword ptr [rbp-64], rax
  lea rax, [rip + .Llit_41]
  mov qword ptr [rbp-72], rax
  mov rdi, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov rsi, rax
  mov qword ptr [rbp-72], 0
  call rt_str_eq
  test rax, rax
  je .L620
  lea rax, [rip + .Llit_179]
  mov qword ptr [rbp-80], rax
  mov rdi, rax
  mov qword ptr [rbp-80], 0
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Diagnostic_x46_icInternal
  jmp .L621
  .L620:
  mov rdi, [rbp-24]
  mov qword ptr [rbp-24], 0
  call vuna_Vuna_x46_Target_x46_Ocaml_x46_Term_x46_nonErasedBinderText
  mov qword ptr [rbp-88], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-96], rax
  mov rdi, [rbp-16]
  mov qword ptr [rbp-16], 0
  call vuna_Vuna_x46_Ir_x46_Model_x46_irAltBodyOf
  mov qword ptr [rbp-104], rax
  mov rdi, [rbp-96]
  mov qword ptr [rbp-96], 0
  mov rsi, rax
  mov qword ptr [rbp-104], 0
  call vuna_Vuna_x46_Target_x46_Ocaml_x46_Term_x46_genIr
  mov qword ptr [rbp-112], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-120], rax
  lea rax, [rip + vuna_Vuna_x46_Target_x46_Ocaml_x46_Term_x46_genIrNode_lam622]
  mov rdx, [rbp-120]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-120]
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rdx, [rbp-120]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov rdx, [rbp-120]
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  mov qword ptr [rbp-120], 0
  mov qword ptr [rbp-128], rax
  mov rdi, [rbp-112]
  mov qword ptr [rbp-112], 0
  mov rsi, rax
  mov qword ptr [rbp-128], 0
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Common_x46_bind
  .L621:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Target_x46_Ocaml_x46_Term_x46_genIrNode_lam629
vuna_Vuna_x46_Target_x46_Ocaml_x46_Term_x46_genIrNode_lam629:
  push rbp
  mov rbp, rsp
  sub rsp, 128
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-32], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov rax, [rdi+24]
  mov qword ptr [rbp-24], rax
  mov qword ptr [rbp-40], rsi
  mov rdx, rsi
  mov rax, [rdx]
  mov qword ptr [rbp-48], rax
  mov rdx, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-56], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-64], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-80], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-88], rax
  mov rdx, rax
  mov qword ptr [rdx], 5
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov rdx, [rbp-88]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov rdx, [rbp-88]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov rdx, [rbp-88]
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  mov qword ptr [rbp-88], 0
  mov qword ptr [rbp-96], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-104], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-112], rax
  mov rax, [rbp-96]
  mov qword ptr [rbp-96], 0
  mov rdx, [rbp-112]
  mov qword ptr [rdx], rax
  mov rax, [rbp-104]
  mov qword ptr [rbp-104], 0
  mov rdx, [rbp-112]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-112], 0
  mov qword ptr [rbp-120], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-128], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-120]
  mov qword ptr [rbp-120], 0
  mov rdx, [rbp-128]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Target_x46_Ocaml_x46_Term_x46_genIrNode_lam628
vuna_Vuna_x46_Target_x46_Ocaml_x46_Term_x46_genIrNode_lam628:
  push rbp
  mov rbp, rsp
  sub rsp, 80
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-32], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov rax, [rdi+24]
  mov qword ptr [rbp-24], rax
  mov qword ptr [rbp-40], rsi
  mov rdx, rsi
  mov rax, [rdx]
  mov qword ptr [rbp-48], rax
  mov rdx, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-56], rax
  mov rdi, rax
  mov qword ptr [rbp-56], 0
  mov rsi, [rbp-16]
  mov qword ptr [rbp-16], 0
  call vuna_Vuna_x46_Target_x46_Ocaml_x46_Term_x46_genIr
  mov qword ptr [rbp-64], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-72], rax
  lea rax, [rip + vuna_Vuna_x46_Target_x46_Ocaml_x46_Term_x46_genIrNode_lam629]
  mov rdx, [rbp-72]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-72]
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rdx, [rbp-72]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rdx, [rbp-72]
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  mov qword ptr [rbp-72], 0
  mov qword ptr [rbp-80], rax
  mov rdi, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Common_x46_bind
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Target_x46_Ocaml_x46_Term_x46_genIrNode_lam627
vuna_Vuna_x46_Target_x46_Ocaml_x46_Term_x46_genIrNode_lam627:
  push rbp
  mov rbp, rsp
  sub rsp, 80
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-32], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov rax, [rdi+24]
  mov qword ptr [rbp-24], rax
  mov qword ptr [rbp-40], rsi
  mov rdx, rsi
  mov rax, [rdx]
  mov qword ptr [rbp-48], rax
  mov rdx, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-56], rax
  mov rdi, rax
  mov qword ptr [rbp-56], 0
  mov rsi, [rbp-16]
  mov qword ptr [rbp-16], 0
  call vuna_Vuna_x46_Target_x46_Ocaml_x46_Term_x46_genIr
  mov qword ptr [rbp-64], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-72], rax
  lea rax, [rip + vuna_Vuna_x46_Target_x46_Ocaml_x46_Term_x46_genIrNode_lam628]
  mov rdx, [rbp-72]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-72]
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rdx, [rbp-72]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rdx, [rbp-72]
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  mov qword ptr [rbp-72], 0
  mov qword ptr [rbp-80], rax
  mov rdi, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Common_x46_bind
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Target_x46_Ocaml_x46_Term_x46_genIrNode_lam641
vuna_Vuna_x46_Target_x46_Ocaml_x46_Term_x46_genIrNode_lam641:
  push rbp
  mov rbp, rsp
  sub rsp, 144
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-32], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov rax, [rdi+24]
  mov qword ptr [rbp-24], rax
  mov qword ptr [rbp-40], rsi
  mov rdx, rsi
  mov rax, [rdx]
  mov qword ptr [rbp-48], rax
  mov rdx, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-56], rax
  mov rdi, [rbp-16]
  mov qword ptr [rbp-16], 0
  call vuna_Vuna_x46_Target_x46_Ocaml_x46_Term_x46_nonErasedBinderText
  mov qword ptr [rbp-64], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-72], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov rdx, [rbp-72]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-72], 0
  mov qword ptr [rbp-80], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-88], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-96], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-104], rax
  mov rdx, rax
  mov qword ptr [rdx], 4
  mov rax, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov rdx, [rbp-104]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov rdx, [rbp-104]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-96]
  mov qword ptr [rbp-96], 0
  mov rdx, [rbp-104]
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  mov qword ptr [rbp-104], 0
  mov qword ptr [rbp-112], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-120], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-128], rax
  mov rax, [rbp-112]
  mov qword ptr [rbp-112], 0
  mov rdx, [rbp-128]
  mov qword ptr [rdx], rax
  mov rax, [rbp-120]
  mov qword ptr [rbp-120], 0
  mov rdx, [rbp-128]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-128], 0
  mov qword ptr [rbp-136], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-144], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-136]
  mov qword ptr [rbp-136], 0
  mov rdx, [rbp-144]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Target_x46_Ocaml_x46_Term_x46_genIrNode_lam640
vuna_Vuna_x46_Target_x46_Ocaml_x46_Term_x46_genIrNode_lam640:
  push rbp
  mov rbp, rsp
  sub rsp, 80
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-32], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov rax, [rdi+24]
  mov qword ptr [rbp-24], rax
  mov qword ptr [rbp-40], rsi
  mov rdx, rsi
  mov rax, [rdx]
  mov qword ptr [rbp-48], rax
  mov rdx, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-56], rax
  mov rdi, rax
  mov qword ptr [rbp-56], 0
  mov rsi, [rbp-16]
  mov qword ptr [rbp-16], 0
  call vuna_Vuna_x46_Target_x46_Ocaml_x46_Term_x46_genIr
  mov qword ptr [rbp-64], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-72], rax
  lea rax, [rip + vuna_Vuna_x46_Target_x46_Ocaml_x46_Term_x46_genIrNode_lam641]
  mov rdx, [rbp-72]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-72]
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rdx, [rbp-72]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rdx, [rbp-72]
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  mov qword ptr [rbp-72], 0
  mov qword ptr [rbp-80], rax
  mov rdi, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Common_x46_bind
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Target_x46_Ocaml_x46_Term_x46_genIrNode_lam647
vuna_Vuna_x46_Target_x46_Ocaml_x46_Term_x46_genIrNode_lam647:
  push rbp
  mov rbp, rsp
  sub rsp, 112
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-24], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov qword ptr [rbp-32], rsi
  mov rdx, rsi
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-48], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-56], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-64], rax
  call rt_alloc32
  mov qword ptr [rbp-72], rax
  mov rdx, rax
  mov qword ptr [rdx], 3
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
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-88], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-96], rax
  mov rax, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov rdx, [rbp-96]
  mov qword ptr [rdx], rax
  mov rax, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov rdx, [rbp-96]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-96], 0
  mov qword ptr [rbp-104], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-112], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-104]
  mov qword ptr [rbp-104], 0
  mov rdx, [rbp-112]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Target_x46_Ocaml_x46_Term_x46_genIrNode_lam646
vuna_Vuna_x46_Target_x46_Ocaml_x46_Term_x46_genIrNode_lam646:
  push rbp
  mov rbp, rsp
  sub rsp, 80
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-80], 0
  mov qword ptr [rbp-24], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov qword ptr [rbp-32], rsi
  mov rdx, rsi
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-48], rax
  mov rdi, rax
  mov qword ptr [rbp-48], 0
  mov rsi, [rbp-16]
  mov qword ptr [rbp-16], 0
  call vuna_Vuna_x46_Target_x46_Ocaml_x46_Term_x46_genIr
  mov qword ptr [rbp-56], rax
  call rt_alloc32
  mov qword ptr [rbp-64], rax
  lea rax, [rip + vuna_Vuna_x46_Target_x46_Ocaml_x46_Term_x46_genIrNode_lam647]
  mov rdx, [rbp-64]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-64]
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rdx, [rbp-64]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-72], rax
  mov rdi, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Common_x46_bind
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Target_x46_Ocaml_x46_Term_x46_genIrNode_lam652
vuna_Vuna_x46_Target_x46_Ocaml_x46_Term_x46_genIrNode_lam652:
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-24], rsi
  lea rax, [rip + .Llit_41]
  mov qword ptr [rbp-32], rax
  mov rdi, rsi
  mov qword ptr [rbp-24], 0
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp rt_str_neq
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Target_x46_Ocaml_x46_Term_x46_genIrNode_lam651
vuna_Vuna_x46_Target_x46_Ocaml_x46_Term_x46_genIrNode_lam651:
  push rbp
  mov rbp, rsp
  sub rsp, 320
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-320], 0
  mov qword ptr [rbp-208], 0
  mov qword ptr [rbp-200], 0
  mov qword ptr [rbp-32], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov rax, [rdi+24]
  mov qword ptr [rbp-24], rax
  mov qword ptr [rbp-40], rsi
  mov rdx, rsi
  mov rax, [rdx]
  mov qword ptr [rbp-48], rax
  mov rdx, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-56], rax
  lea rax, [rip + vuna_static_vuna_Vuna_x46_Target_x46_Ocaml_x46_Term_x46_genIrNode_lam652_1]
  mov qword ptr [rbp-64], rax
  lea rax, [rip + vuna_static_vuna_gv_Vuna_x46_Target_x46_Ocaml_x46_Term_x46_nonErasedBinderText_1]
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-80], rax
  mov rdi, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov rsi, rax
  mov qword ptr [rbp-80], 0
  call vuna_Base_x46_Data_x46_List_x46_map
  mov qword ptr [rbp-88], rax
  mov rdi, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov rsi, rax
  mov qword ptr [rbp-88], 0
  call vuna_Base_x46_Data_x46_List_x46_filter
  mov qword ptr [rbp-96], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-104], rax
  cmp qword ptr [rbp-104], 0
  jne .L653
  call rt_alloc16
  mov qword ptr [rbp-112], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, rdx
  mov qword ptr [rbp-112], 0
  mov qword ptr [rbp-120], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-128], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-136], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-144], rax
  mov rdx, rax
  mov qword ptr [rdx], 4
  mov rax, [rbp-120]
  mov qword ptr [rbp-120], 0
  mov rdx, [rbp-144]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-128]
  mov qword ptr [rbp-128], 0
  mov rdx, [rbp-144]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-136]
  mov qword ptr [rbp-136], 0
  mov rdx, [rbp-144]
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  mov qword ptr [rbp-144], 0
  mov qword ptr [rbp-152], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-160], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-168], rax
  mov rax, [rbp-152]
  mov qword ptr [rbp-152], 0
  mov rdx, [rbp-168]
  mov qword ptr [rdx], rax
  mov rax, [rbp-160]
  mov qword ptr [rbp-160], 0
  mov rdx, [rbp-168]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-168], 0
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
  jmp .L654
  .L653:
  cmp qword ptr [rbp-104], 1
  jne .L655
  mov rdx, [rbp-96]
  mov rax, [rdx+8]
  mov qword ptr [rbp-192], rax
  mov rdx, [rbp-96]
  mov qword ptr [rbp-96], 0
  mov rdx, [rdx+16]
  mov rax, [rdx]
  mov qword ptr [rbp-216], rax
  cmp qword ptr [rbp-216], 0
  jne .L657
  mov rax, [rbp-192]
  mov qword ptr [rbp-192], 0
  mov qword ptr [rbp-224], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-232], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-224]
  mov qword ptr [rbp-224], 0
  mov rdx, [rbp-232]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-232], 0
  mov qword ptr [rbp-240], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-248], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-256], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-264], rax
  mov rdx, rax
  mov qword ptr [rdx], 4
  mov rax, [rbp-240]
  mov qword ptr [rbp-240], 0
  mov rdx, [rbp-264]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-248]
  mov qword ptr [rbp-248], 0
  mov rdx, [rbp-264]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-256]
  mov qword ptr [rbp-256], 0
  mov rdx, [rbp-264]
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  mov qword ptr [rbp-264], 0
  mov qword ptr [rbp-272], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-280], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-288], rax
  mov rax, [rbp-272]
  mov qword ptr [rbp-272], 0
  mov rdx, [rbp-288]
  mov qword ptr [rdx], rax
  mov rax, [rbp-280]
  mov qword ptr [rbp-280], 0
  mov rdx, [rbp-288]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-288], 0
  mov qword ptr [rbp-296], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-304], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-296]
  mov qword ptr [rbp-296], 0
  mov rdx, [rbp-304]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-304], 0
  jmp .L658
  .L657:
  lea rax, [rip + .Llit_182]
  mov qword ptr [rbp-312], rax
  mov rdi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Diagnostic_x46_icInternal
  .L658:
  jmp .L656
  .L655:
  call rt_trap_impossible
  .L656:
  .L654:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Target_x46_Ocaml_x46_Term_x46_genIrNode_lam650
vuna_Vuna_x46_Target_x46_Ocaml_x46_Term_x46_genIrNode_lam650:
  push rbp
  mov rbp, rsp
  sub rsp, 80
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-32], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov rax, [rdi+24]
  mov qword ptr [rbp-24], rax
  mov qword ptr [rbp-40], rsi
  mov rdx, rsi
  mov rax, [rdx]
  mov qword ptr [rbp-48], rax
  mov rdx, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-56], rax
  mov rdi, rax
  mov qword ptr [rbp-56], 0
  mov rsi, [rbp-24]
  mov qword ptr [rbp-24], 0
  call vuna_Vuna_x46_Target_x46_Ocaml_x46_Term_x46_genIr
  mov qword ptr [rbp-64], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-72], rax
  lea rax, [rip + vuna_Vuna_x46_Target_x46_Ocaml_x46_Term_x46_genIrNode_lam651]
  mov rdx, [rbp-72]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-72]
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov rdx, [rbp-72]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rdx, [rbp-72]
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  mov qword ptr [rbp-72], 0
  mov qword ptr [rbp-80], rax
  mov rdi, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Common_x46_bind
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Target_x46_Ocaml_x46_Term_x46_genIrNode_lam669
vuna_Vuna_x46_Target_x46_Ocaml_x46_Term_x46_genIrNode_lam669:
  push rbp
  mov rbp, rsp
  sub rsp, 240
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-240], 0
  mov qword ptr [rbp-24], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov qword ptr [rbp-32], rsi
  mov rdx, rsi
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-48], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-56], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-64], rax
  cmp qword ptr [rbp-64], 0
  jne .L670
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-72], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-80], rax
  mov rdx, rax
  mov qword ptr [rdx], 12
  mov rax, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov rdx, [rbp-80]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-80], 0
  mov qword ptr [rbp-88], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-96], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-104], rax
  mov rax, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov rdx, [rbp-104]
  mov qword ptr [rdx], rax
  mov rax, [rbp-96]
  mov qword ptr [rbp-96], 0
  mov rdx, [rbp-104]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-104], 0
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
  jmp .L671
  .L670:
  cmp qword ptr [rbp-64], 1
  jne .L672
  mov rdx, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-128], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-136], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-144], rax
  mov rdx, rax
  mov qword ptr [rdx], 12
  mov rax, [rbp-136]
  mov qword ptr [rbp-136], 0
  mov rdx, [rbp-144]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-144], 0
  mov qword ptr [rbp-152], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-160], rax
  mov rdx, rax
  mov qword ptr [rbp-160], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-168], rax
  mov rax, [rbp-128]
  mov qword ptr [rbp-128], 0
  mov qword ptr [rbp-176], rax
  mov rdi, [rbp-168]
  mov qword ptr [rbp-168], 0
  mov rsi, rax
  mov qword ptr [rbp-176], 0
  call vuna_Vuna_x46_Target_x46_Ocaml_x46_Decl_x46_irTyText
  mov qword ptr [rbp-184], rax
  call rt_alloc32
  mov qword ptr [rbp-192], rax
  mov rdx, rax
  mov qword ptr [rdx], 13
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
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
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
  mov qword ptr [rdx], 0
  mov rax, [rbp-224]
  mov qword ptr [rbp-224], 0
  mov rdx, [rbp-232]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-232], 0
  jmp .L673
  .L672:
  call rt_trap_impossible
  .L673:
  .L671:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Target_x46_Ocaml_x46_Term_x46_genIrNode_lam685
vuna_Vuna_x46_Target_x46_Ocaml_x46_Term_x46_genIrNode_lam685:
  push rbp
  mov rbp, rsp
  sub rsp, 128
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-128], 0
  mov qword ptr [rbp-32], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov rax, [rdi+24]
  mov qword ptr [rbp-24], rax
  mov qword ptr [rbp-40], rsi
  mov rdx, rsi
  mov rax, [rdx]
  mov qword ptr [rbp-48], rax
  mov rdx, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-56], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-64], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-72], rax
  call rt_alloc32
  mov qword ptr [rbp-80], rax
  mov rdx, rax
  mov qword ptr [rdx], 9
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov rdx, [rbp-80]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov rdx, [rbp-80]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-80], 0
  mov qword ptr [rbp-88], rax
  mov rdi, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov rsi, [rbp-16]
  mov qword ptr [rbp-16], 0
  call vuna_Vuna_x46_Target_x46_Ocaml_x46_Term_x46_gsDepOfFamily
  mov qword ptr [rbp-96], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-104], rax
  mov rax, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov rdx, [rbp-104]
  mov qword ptr [rdx], rax
  mov rax, [rbp-96]
  mov qword ptr [rbp-96], 0
  mov rdx, [rbp-104]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-104], 0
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
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Target_x46_Ocaml_x46_Term_x46_genIrNode_lam684
vuna_Vuna_x46_Target_x46_Ocaml_x46_Term_x46_genIrNode_lam684:
  push rbp
  mov rbp, rsp
  sub rsp, 80
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-32], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov rax, [rdi+24]
  mov qword ptr [rbp-24], rax
  mov qword ptr [rbp-40], rsi
  mov rdx, rsi
  mov rax, [rdx]
  mov qword ptr [rbp-48], rax
  mov rdx, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-56], rax
  mov rdi, rax
  mov qword ptr [rbp-56], 0
  mov rsi, [rbp-16]
  mov rdx, [rbp-24]
  mov qword ptr [rbp-24], 0
  call vuna_Vuna_x46_Target_x46_Ocaml_x46_Term_x46_genAssignedFields
  mov qword ptr [rbp-64], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-72], rax
  lea rax, [rip + vuna_Vuna_x46_Target_x46_Ocaml_x46_Term_x46_genIrNode_lam685]
  mov rdx, [rbp-72]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-72]
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov rdx, [rbp-72]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rdx, [rbp-72]
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  mov qword ptr [rbp-72], 0
  mov qword ptr [rbp-80], rax
  mov rdi, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Common_x46_bind
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Target_x46_Ocaml_x46_Term_x46_genIrNode_lam688
vuna_Vuna_x46_Target_x46_Ocaml_x46_Term_x46_genIrNode_lam688:
  push rbp
  mov rbp, rsp
  sub rsp, 144
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-144], 0
  mov qword ptr [rbp-32], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov rax, [rdi+24]
  mov qword ptr [rbp-24], rax
  mov qword ptr [rbp-40], rsi
  mov rdx, rsi
  mov rax, [rdx]
  mov qword ptr [rbp-48], rax
  mov rdx, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-56], rax
  mov rdi, rax
  mov qword ptr [rbp-56], 0
  mov rsi, [rbp-16]
  call vuna_Vuna_x46_Target_x46_Ocaml_x46_Term_x46_gsDepOfFamily
  mov qword ptr [rbp-64], rax
  mov rdi, [rbp-16]
  mov rsi, [rbp-24]
  mov qword ptr [rbp-24], 0
  call vuna_Vuna_x46_Target_x46_Ocaml_x46_Decl_x46_recordFieldLabel
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-80], rax
  mov rdi, [rbp-64]
  mov rsi, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov rdx, [rbp-72]
  mov qword ptr [rbp-72], 0
  call vuna_Vuna_x46_Target_x46_Ocaml_x46_Term_x46_recordLabelOf
  mov qword ptr [rbp-88], rax
  call rt_alloc32
  mov qword ptr [rbp-96], rax
  mov rdx, rax
  mov qword ptr [rdx], 10
  mov rax, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov rdx, [rbp-96]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov rdx, [rbp-96]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-96], 0
  mov qword ptr [rbp-104], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-112], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-120], rax
  mov rax, [rbp-104]
  mov qword ptr [rbp-104], 0
  mov rdx, [rbp-120]
  mov qword ptr [rdx], rax
  mov rax, [rbp-112]
  mov qword ptr [rbp-112], 0
  mov rdx, [rbp-120]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-120], 0
  mov qword ptr [rbp-128], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-136], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-128]
  mov qword ptr [rbp-128], 0
  mov rdx, [rbp-136]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Target_x46_Ocaml_x46_Term_x46_genIrNode_lam699
vuna_Vuna_x46_Target_x46_Ocaml_x46_Term_x46_genIrNode_lam699:
  push rbp
  mov rbp, rsp
  sub rsp, 112
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-112], 0
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-24], rsi
  mov rdx, rsi
  mov rax, [rdx]
  mov qword ptr [rbp-32], rax
  mov rdx, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-40], rax
  lea rax, [rip + .Llit_184]
  mov qword ptr [rbp-48], rax
  mov rdi, [rbp-32]
  mov qword ptr [rbp-32], 0
  call vuna_Vuna_x46_Target_x46_Ocaml_x46_Render_x46_renderTerm
  mov rsi, rax
  mov rdi, [rbp-48]
  mov qword ptr [rbp-48], 0
  call rt_str_concat
  mov qword ptr [rbp-48], rax
  lea rax, [rip + .Llit_168]
  mov rsi, rax
  mov rdi, [rbp-48]
  mov qword ptr [rbp-48], 0
  call rt_str_concat
  mov qword ptr [rbp-48], rax
  mov qword ptr [rbp-56], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-64], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov rdx, [rbp-64]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-80], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-88], rax
  mov rax, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov rdx, [rbp-88]
  mov qword ptr [rdx], rax
  mov rax, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov rdx, [rbp-88]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-88], 0
  mov qword ptr [rbp-96], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-104], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-96]
  mov qword ptr [rbp-96], 0
  mov rdx, [rbp-104]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Target_x46_Ocaml_x46_Term_x46_genIrNode_lam702
vuna_Vuna_x46_Target_x46_Ocaml_x46_Term_x46_genIrNode_lam702:
  push rbp
  mov rbp, rsp
  sub rsp, 128
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-32], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov rax, [rdi+24]
  mov qword ptr [rbp-24], rax
  mov qword ptr [rbp-40], rsi
  mov rdx, rsi
  mov rax, [rdx]
  mov qword ptr [rbp-48], rax
  mov rdx, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-56], rax
  mov rdi, rax
  mov qword ptr [rbp-56], 0
  mov rsi, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov rdx, [rbp-24]
  mov qword ptr [rbp-24], 0
  call vuna_Vuna_x46_Target_x46_Ocaml_x46_Term_x46_genCtorRef
  mov qword ptr [rbp-64], rax
  mov rdi, rax
  call vuna_Base_x46_Data_x46_Tuple_x46_Ops_x46_firstOf
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-80], rax
  call rt_alloc32
  mov qword ptr [rbp-88], rax
  mov rdx, rax
  mov qword ptr [rdx], 7
  mov rax, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov rdx, [rbp-88]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov rdx, [rbp-88]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-88], 0
  mov qword ptr [rbp-96], rax
  mov rdi, [rbp-64]
  mov qword ptr [rbp-64], 0
  call vuna_Base_x46_Data_x46_Tuple_x46_Ops_x46_secondOf
  mov qword ptr [rbp-104], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-112], rax
  mov rax, [rbp-96]
  mov qword ptr [rbp-96], 0
  mov rdx, [rbp-112]
  mov qword ptr [rdx], rax
  mov rax, [rbp-104]
  mov qword ptr [rbp-104], 0
  mov rdx, [rbp-112]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-112], 0
  mov qword ptr [rbp-120], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-128], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-120]
  mov qword ptr [rbp-120], 0
  mov rdx, [rbp-128]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Target_x46_Ocaml_x46_Term_x46_genIrNode_lam703
vuna_Vuna_x46_Target_x46_Ocaml_x46_Term_x46_genIrNode_lam703:
  push rbp
  mov rbp, rsp
  sub rsp, 176
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-176], 0
  mov qword ptr [rbp-32], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov rax, [rdi+24]
  mov qword ptr [rbp-24], rax
  mov qword ptr [rbp-40], rsi
  mov rdx, rsi
  mov rax, [rdx]
  mov qword ptr [rbp-48], rax
  mov rdx, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-56], rax
  mov rdi, rax
  mov qword ptr [rbp-56], 0
  mov rsi, [rbp-16]
  mov rdx, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rcx, [rbp-48]
  mov qword ptr [rbp-48], 0
  call vuna_Vuna_x46_Target_x46_Ocaml_x46_Term_x46_genRecordFields
  mov qword ptr [rbp-64], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-72], rax
  cmp qword ptr [rbp-72], 0
  jne .L704
  lea rax, [rip + .Llit_186]
  mov qword ptr [rbp-80], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov rsi, rax
  mov rdi, [rbp-80]
  mov qword ptr [rbp-80], 0
  call rt_str_concat
  mov qword ptr [rbp-80], rax
  lea rax, [rip + .Llit_187]
  mov rsi, rax
  mov rdi, [rbp-80]
  mov qword ptr [rbp-80], 0
  call rt_str_concat
  mov qword ptr [rbp-80], rax
  mov qword ptr [rbp-88], rax
  mov rdi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Diagnostic_x46_icInternal
  .L704:
  cmp qword ptr [rbp-72], 1
  jne .L706
  mov rdx, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-96], rax
  mov rdi, rax
  call vuna_Base_x46_Data_x46_Tuple_x46_Ops_x46_firstOf
  mov qword ptr [rbp-104], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-112], rax
  mov rdx, rax
  mov qword ptr [rdx], 8
  mov rax, [rbp-104]
  mov qword ptr [rbp-104], 0
  mov rdx, [rbp-112]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-112], 0
  mov qword ptr [rbp-120], rax
  mov rdi, [rbp-96]
  mov qword ptr [rbp-96], 0
  call vuna_Base_x46_Data_x46_Tuple_x46_Ops_x46_secondOf
  mov qword ptr [rbp-128], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-136], rax
  mov rdi, [rbp-128]
  mov qword ptr [rbp-128], 0
  mov rsi, rax
  mov qword ptr [rbp-136], 0
  call vuna_Vuna_x46_Target_x46_Ocaml_x46_Term_x46_gsDepOfFamily
  mov qword ptr [rbp-144], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-152], rax
  mov rax, [rbp-120]
  mov qword ptr [rbp-120], 0
  mov rdx, [rbp-152]
  mov qword ptr [rdx], rax
  mov rax, [rbp-144]
  mov qword ptr [rbp-144], 0
  mov rdx, [rbp-152]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-152], 0
  mov qword ptr [rbp-160], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-168], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-160]
  mov qword ptr [rbp-160], 0
  mov rdx, [rbp-168]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-168], 0
  jmp .L707
  .L706:
  call rt_trap_impossible
  .L707:
  .L705:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Target_x46_Ocaml_x46_Term_x46_genIrNode
vuna_Vuna_x46_Target_x46_Ocaml_x46_Term_x46_genIrNode:
  push rbp
  mov rbp, rsp
  sub rsp, 2048
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-1768], 0
  mov qword ptr [rbp-1760], 0
  mov qword ptr [rbp-1720], 0
  mov qword ptr [rbp-1672], 0
  mov qword ptr [rbp-1616], 0
  mov qword ptr [rbp-1360], 0
  mov qword ptr [rbp-1312], 0
  mov qword ptr [rbp-960], 0
  mov qword ptr [rbp-888], 0
  mov qword ptr [rbp-880], 0
  mov qword ptr [rbp-840], 0
  mov qword ptr [rbp-792], 0
  mov qword ptr [rbp-688], 0
  mov qword ptr [rbp-680], 0
  mov qword ptr [rbp-648], 0
  mov qword ptr [rbp-640], 0
  mov qword ptr [rbp-592], 0
  mov qword ptr [rbp-584], 0
  mov qword ptr [rbp-392], 0
  mov qword ptr [rbp-384], 0
  mov qword ptr [rbp-176], 0
  mov qword ptr [rbp-168], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L566:
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 20
  jne .L567
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-48], rax
  mov rdx, [rbp-32]
  mov rax, [rdx+16]
  mov qword ptr [rbp-56], rax
  mov rdx, [rbp-32]
  mov rax, [rdx+24]
  mov qword ptr [rbp-64], rax
  mov rdx, [rbp-32]
  mov rax, [rdx+32]
  mov qword ptr [rbp-72], rax
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+40]
  mov qword ptr [rbp-80], rax
  mov rdi, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov rsi, rax
  mov qword ptr [rbp-80], 0
  call vuna_Vuna_x46_Target_x46_Ocaml_x46_Term_x46_genIr
  mov qword ptr [rbp-88], rax
  mov rdi, 48
  call rt_alloc_fast
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-96], rax
  lea rax, [rip + vuna_Vuna_x46_Target_x46_Ocaml_x46_Term_x46_genIrNode_lam569]
  mov rdx, [rbp-96]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-96]
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rdx, [rbp-96]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov rdx, [rbp-96]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov rdx, [rbp-96]
  mov qword ptr [rdx+32], rax
  mov rax, [rbp-72]
  mov rdx, [rbp-96]
  mov qword ptr [rdx+40], rax
  mov rax, rdx
  mov qword ptr [rbp-96], 0
  mov qword ptr [rbp-104], rax
  mov rdi, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Common_x46_bind
  .L567:
  cmp qword ptr [rbp-40], 19
  jne .L570
  .L567x:
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-112], rax
  mov rdi, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov rsi, rax
  mov qword ptr [rbp-112], 0
  call vuna_Vuna_x46_Target_x46_Ocaml_x46_Term_x46_genIrArgs
  mov qword ptr [rbp-120], rax
  lea rax, [rip + vuna_static_vuna_Vuna_x46_Target_x46_Ocaml_x46_Term_x46_genIrNode_lam572_1]
  mov qword ptr [rbp-128], rax
  mov rdi, [rbp-120]
  mov qword ptr [rbp-120], 0
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Common_x46_bind
  .L570:
  cmp qword ptr [rbp-40], 6
  jne .L573
  .L570x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-136], rax
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-144], rax
  mov rax, [rbp-136]
  mov qword ptr [rbp-152], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-160], rax
  cmp qword ptr [rbp-160], 0
  jne .L575
  mov rdx, [rbp-152]
  mov qword ptr [rbp-152], 0
  mov rdx, [rdx+8]
  mov rax, [rdx]
  mov qword ptr [rbp-184], rax
  cmp qword ptr [rbp-184], 201
  jne .L577
  mov rax, [rbp-144]
  mov qword ptr [rbp-144], 0
  mov qword ptr [rbp-192], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-200], rax
  cmp qword ptr [rbp-200], 1
  jne .L579
  mov rdx, [rbp-192]
  mov rax, [rdx+8]
  mov qword ptr [rbp-208], rax
  mov rdx, [rbp-192]
  mov qword ptr [rbp-192], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-216], rax
  mov rax, [rbp-208]
  mov qword ptr [rbp-208], 0
  mov qword ptr [rbp-224], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-232], rax
  cmp qword ptr [rbp-232], 9
  jne .L581
  mov rdx, [rbp-224]
  mov qword ptr [rbp-224], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-240], rax
  mov rax, [rbp-216]
  mov qword ptr [rbp-216], 0
  mov qword ptr [rbp-248], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-256], rax
  cmp qword ptr [rbp-256], 1
  jne .L583
  mov rdx, [rbp-248]
  mov rax, [rdx+8]
  mov qword ptr [rbp-264], rax
  mov rdx, [rbp-248]
  mov qword ptr [rbp-248], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-272], rax
  mov rax, [rbp-264]
  mov qword ptr [rbp-264], 0
  mov qword ptr [rbp-280], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-288], rax
  cmp qword ptr [rbp-288], 8
  jne .L585
  mov rdx, [rbp-280]
  mov qword ptr [rbp-280], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-296], rax
  mov rax, [rbp-272]
  mov qword ptr [rbp-272], 0
  mov qword ptr [rbp-304], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-312], rax
  cmp qword ptr [rbp-312], 1
  jne .L587
  mov rdx, [rbp-304]
  mov rax, [rdx+8]
  mov qword ptr [rbp-320], rax
  mov rdx, [rbp-304]
  mov qword ptr [rbp-304], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-328], rax
  mov rax, [rbp-320]
  mov qword ptr [rbp-320], 0
  mov qword ptr [rbp-336], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-344], rax
  cmp qword ptr [rbp-344], 8
  jne .L589
  mov rdx, [rbp-336]
  mov qword ptr [rbp-336], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-352], rax
  mov rax, [rbp-328]
  mov qword ptr [rbp-328], 0
  mov qword ptr [rbp-360], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-368], rax
  cmp qword ptr [rbp-368], 1
  jne .L591
  mov rdx, [rbp-360]
  mov rax, [rdx+8]
  mov qword ptr [rbp-376], rax
  mov rdx, [rbp-360]
  mov qword ptr [rbp-360], 0
  mov rdx, [rdx+16]
  mov rax, [rdx]
  mov qword ptr [rbp-400], rax
  cmp qword ptr [rbp-400], 0
  jne .L593
  mov rdi, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov rsi, [rbp-376]
  mov qword ptr [rbp-376], 0
  mov rdx, [rbp-240]
  mov qword ptr [rbp-240], 0
  mov rcx, [rbp-296]
  mov r8, [rbp-352]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Target_x46_Ocaml_x46_Term_x46_genRtLocTerm
  .L593:
  lea rax, [rip + .Llit_175]
  mov qword ptr [rbp-408], rax
  mov rdi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Diagnostic_x46_icInternal
  .L591:
  lea rax, [rip + .Llit_175]
  mov qword ptr [rbp-416], rax
  mov rdi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Diagnostic_x46_icInternal
  .L592:
  jmp .L590
  .L589:
  lea rax, [rip + .Llit_175]
  mov qword ptr [rbp-424], rax
  mov rdi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Diagnostic_x46_icInternal
  .L590:
  jmp .L588
  .L587:
  lea rax, [rip + .Llit_175]
  mov qword ptr [rbp-432], rax
  mov rdi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Diagnostic_x46_icInternal
  .L588:
  jmp .L586
  .L585:
  lea rax, [rip + .Llit_175]
  mov qword ptr [rbp-440], rax
  mov rdi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Diagnostic_x46_icInternal
  .L586:
  jmp .L584
  .L583:
  lea rax, [rip + .Llit_175]
  mov qword ptr [rbp-448], rax
  mov rdi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Diagnostic_x46_icInternal
  .L584:
  jmp .L582
  .L581:
  lea rax, [rip + .Llit_175]
  mov qword ptr [rbp-456], rax
  mov rdi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Diagnostic_x46_icInternal
  .L582:
  jmp .L580
  .L579:
  lea rax, [rip + .Llit_175]
  mov qword ptr [rbp-464], rax
  mov rdi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Diagnostic_x46_icInternal
  .L580:
  jmp .L578
  .L577:
  mov rdi, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov rsi, [rbp-144]
  mov qword ptr [rbp-144], 0
  call vuna_Vuna_x46_Target_x46_Ocaml_x46_Term_x46_genIrArgs
  mov qword ptr [rbp-472], rax
  call rt_alloc32
  mov qword ptr [rbp-480], rax
  lea rax, [rip + vuna_Vuna_x46_Target_x46_Ocaml_x46_Term_x46_genIrNode_lam595]
  mov rdx, [rbp-480]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-480]
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-136]
  mov qword ptr [rbp-136], 0
  mov rdx, [rbp-480]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-480], 0
  mov qword ptr [rbp-488], rax
  mov rdi, [rbp-472]
  mov qword ptr [rbp-472], 0
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Common_x46_bind
  .L578:
  jmp .L576
  .L575:
  mov rdi, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov rsi, [rbp-144]
  mov qword ptr [rbp-144], 0
  call vuna_Vuna_x46_Target_x46_Ocaml_x46_Term_x46_genIrArgs
  mov qword ptr [rbp-496], rax
  call rt_alloc32
  mov qword ptr [rbp-504], rax
  lea rax, [rip + vuna_Vuna_x46_Target_x46_Ocaml_x46_Term_x46_genIrNode_lam600]
  mov rdx, [rbp-504]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-504]
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-136]
  mov qword ptr [rbp-136], 0
  mov rdx, [rbp-504]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-504], 0
  mov qword ptr [rbp-512], rax
  mov rdi, [rbp-496]
  mov qword ptr [rbp-496], 0
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Common_x46_bind
  .L576:
  jmp .L574
  .L573:
  cmp qword ptr [rbp-40], 18
  jne .L605
  .L573x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-520], rax
  mov rdx, [rbp-32]
  mov rax, [rdx+16]
  mov qword ptr [rbp-528], rax
  mov rdx, [rbp-32]
  mov rax, [rdx+24]
  mov qword ptr [rbp-536], rax
  mov rdx, [rbp-32]
  mov rax, [rdx+32]
  mov qword ptr [rbp-544], rax
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+40]
  mov qword ptr [rbp-552], rax
  mov rdi, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov rsi, [rbp-520]
  mov qword ptr [rbp-520], 0
  call vuna_Vuna_x46_Target_x46_Ocaml_x46_Term_x46_genIr
  mov qword ptr [rbp-560], rax
  mov rdi, 48
  call rt_alloc_fast
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-568], rax
  lea rax, [rip + vuna_Vuna_x46_Target_x46_Ocaml_x46_Term_x46_genIrNode_lam607]
  mov rdx, [rbp-568]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-568]
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-528]
  mov rdx, [rbp-568]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-536]
  mov qword ptr [rbp-536], 0
  mov rdx, [rbp-568]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-544]
  mov qword ptr [rbp-544], 0
  mov rdx, [rbp-568]
  mov qword ptr [rdx+32], rax
  mov rax, [rbp-552]
  mov qword ptr [rbp-552], 0
  mov rdx, [rbp-568]
  mov qword ptr [rdx+40], rax
  mov rax, rdx
  mov qword ptr [rbp-568], 0
  mov qword ptr [rbp-576], rax
  mov rdi, [rbp-560]
  mov qword ptr [rbp-560], 0
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Common_x46_bind
  .L605:
  cmp qword ptr [rbp-40], 17
  jne .L609
  .L605x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov rdx, [rbp-32]
  mov rax, [rdx+16]
  mov rdx, [rbp-32]
  mov rax, [rdx+24]
  mov qword ptr [rbp-600], rax
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+32]
  mov qword ptr [rbp-608], rax
  mov qword ptr [rbp-616], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-624], rax
  cmp qword ptr [rbp-624], 1
  jne .L611
  mov rdx, [rbp-616]
  mov rax, [rdx+8]
  mov qword ptr [rbp-632], rax
  mov rdx, [rbp-616]
  mov qword ptr [rbp-616], 0
  mov rax, [rdx+16]
  mov rdi, [rbp-632]
  call vuna_Vuna_x46_Target_x46_Ocaml_x46_Term_x46_isEffThunkAlt
  test rax, rax
  je .L613
  mov rdi, [rbp-632]
  call vuna_Vuna_x46_Ir_x46_Model_x46_irAltBindersOf
  mov qword ptr [rbp-656], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-664], rax
  cmp qword ptr [rbp-664], 1
  jne .L615
  mov rdx, [rbp-656]
  mov rax, [rdx+8]
  mov qword ptr [rbp-672], rax
  mov rdx, [rbp-656]
  mov qword ptr [rbp-656], 0
  mov rdx, [rdx+16]
  mov rax, [rdx]
  mov qword ptr [rbp-696], rax
  cmp qword ptr [rbp-696], 0
  jne .L617
  mov rdi, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov rsi, [rbp-600]
  mov qword ptr [rbp-600], 0
  call vuna_Vuna_x46_Target_x46_Ocaml_x46_Term_x46_genIr
  mov qword ptr [rbp-704], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-712], rax
  lea rax, [rip + vuna_Vuna_x46_Target_x46_Ocaml_x46_Term_x46_genIrNode_lam619]
  mov rdx, [rbp-712]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-712]
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-632]
  mov qword ptr [rbp-632], 0
  mov rdx, [rbp-712]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-672]
  mov qword ptr [rbp-672], 0
  mov rdx, [rbp-712]
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  mov qword ptr [rbp-712], 0
  mov qword ptr [rbp-720], rax
  mov rdi, [rbp-704]
  mov qword ptr [rbp-704], 0
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Common_x46_bind
  .L617:
  lea rax, [rip + .Llit_181]
  mov qword ptr [rbp-728], rax
  mov rdi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Diagnostic_x46_icInternal
  .L615:
  lea rax, [rip + .Llit_181]
  mov qword ptr [rbp-736], rax
  mov rdi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Diagnostic_x46_icInternal
  .L616:
  jmp .L614
  .L613:
  mov rdi, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov rsi, [rbp-600]
  mov qword ptr [rbp-600], 0
  mov rdx, [rbp-608]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Target_x46_Ocaml_x46_Term_x46_genCaseDefault
  .L614:
  jmp .L612
  .L611:
  cmp qword ptr [rbp-624], 0
  jne .L623
  .L611x:
  mov rdi, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov rsi, [rbp-600]
  mov qword ptr [rbp-600], 0
  mov rdx, [rbp-608]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Target_x46_Ocaml_x46_Term_x46_genCaseDefault
  .L623:
  call rt_trap_impossible
  .L624:
  .L612:
  jmp .L610
  .L609:
  cmp qword ptr [rbp-40], 16
  jne .L625
  .L609x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-744], rax
  mov rdx, [rbp-32]
  mov rax, [rdx+16]
  mov qword ptr [rbp-752], rax
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+24]
  mov qword ptr [rbp-760], rax
  mov rdi, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov rsi, [rbp-744]
  mov qword ptr [rbp-744], 0
  call vuna_Vuna_x46_Target_x46_Ocaml_x46_Term_x46_genIr
  mov qword ptr [rbp-768], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-776], rax
  lea rax, [rip + vuna_Vuna_x46_Target_x46_Ocaml_x46_Term_x46_genIrNode_lam627]
  mov rdx, [rbp-776]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-776]
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-752]
  mov qword ptr [rbp-752], 0
  mov rdx, [rbp-776]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-760]
  mov qword ptr [rbp-760], 0
  mov rdx, [rbp-776]
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  mov qword ptr [rbp-776], 0
  mov qword ptr [rbp-784], rax
  mov rdi, [rbp-768]
  mov qword ptr [rbp-768], 0
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Common_x46_bind
  .L625:
  cmp qword ptr [rbp-40], 14
  jne .L630
  .L625x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov rdx, [rbp-32]
  mov rax, [rdx+16]
  mov qword ptr [rbp-800], rax
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+24]
  mov qword ptr [rbp-808], rax
  mov rax, [rbp-800]
  mov qword ptr [rbp-816], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-824], rax
  cmp qword ptr [rbp-824], 13
  jne .L632
  mov rdx, [rbp-816]
  mov rax, [rdx+8]
  mov qword ptr [rbp-832], rax
  mov rdx, [rbp-816]
  mov rax, [rdx+16]
  mov rdx, [rbp-816]
  mov qword ptr [rbp-816], 0
  mov rax, [rdx+24]
  mov qword ptr [rbp-848], rax
  mov rax, [rbp-832]
  mov qword ptr [rbp-832], 0
  mov qword ptr [rbp-856], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-864], rax
  cmp qword ptr [rbp-864], 1
  jne .L634
  mov rdx, [rbp-856]
  mov rax, [rdx+8]
  mov qword ptr [rbp-872], rax
  mov rdx, [rbp-856]
  mov qword ptr [rbp-856], 0
  mov rdx, [rdx+16]
  mov rax, [rdx]
  mov qword ptr [rbp-896], rax
  cmp qword ptr [rbp-896], 0
  jne .L636
  mov rdi, [rbp-872]
  call vuna_Vuna_x46_Target_x46_Ocaml_x46_Term_x46_nonErasedBinderText
  mov qword ptr [rbp-904], rax
  lea rax, [rip + .Llit_41]
  mov qword ptr [rbp-912], rax
  mov rdi, [rbp-904]
  mov qword ptr [rbp-904], 0
  mov rsi, rax
  mov qword ptr [rbp-912], 0
  call rt_str_eq
  test rax, rax
  je .L638
  mov rdi, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov rsi, [rbp-800]
  mov qword ptr [rbp-800], 0
  mov rdx, [rbp-808]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Target_x46_Ocaml_x46_Term_x46_genAppNode
  .L638:
  mov rdi, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov rsi, [rbp-808]
  mov qword ptr [rbp-808], 0
  call vuna_Vuna_x46_Target_x46_Ocaml_x46_Term_x46_genIr
  mov qword ptr [rbp-920], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-928], rax
  lea rax, [rip + vuna_Vuna_x46_Target_x46_Ocaml_x46_Term_x46_genIrNode_lam640]
  mov rdx, [rbp-928]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-928]
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-848]
  mov qword ptr [rbp-848], 0
  mov rdx, [rbp-928]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-872]
  mov qword ptr [rbp-872], 0
  mov rdx, [rbp-928]
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  mov qword ptr [rbp-928], 0
  mov qword ptr [rbp-936], rax
  mov rdi, [rbp-920]
  mov qword ptr [rbp-920], 0
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Common_x46_bind
  .L636:
  mov rdi, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov rsi, [rbp-800]
  mov qword ptr [rbp-800], 0
  mov rdx, [rbp-808]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Target_x46_Ocaml_x46_Term_x46_genAppNode
  .L637:
  jmp .L635
  .L634:
  mov rdi, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov rsi, [rbp-800]
  mov qword ptr [rbp-800], 0
  mov rdx, [rbp-808]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Target_x46_Ocaml_x46_Term_x46_genAppNode
  .L635:
  jmp .L633
  .L632:
  mov rdi, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov rsi, [rbp-800]
  mov qword ptr [rbp-800], 0
  mov rdx, [rbp-808]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Target_x46_Ocaml_x46_Term_x46_genAppNode
  .L633:
  jmp .L631
  .L630:
  cmp qword ptr [rbp-40], 15
  jne .L642
  .L630x:
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-944], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], rax
  mov rax, [rbp-944]
  mov qword ptr [rbp-24], rax
  jmp .L566
  .L642:
  cmp qword ptr [rbp-40], 13
  jne .L644
  .L642x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-952], rax
  mov rdx, [rbp-32]
  mov rax, [rdx+16]
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+24]
  mov qword ptr [rbp-968], rax
  mov rdi, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov rsi, [rbp-952]
  mov qword ptr [rbp-952], 0
  call vuna_Vuna_x46_Target_x46_Ocaml_x46_Term_x46_genLamParams
  mov qword ptr [rbp-976], rax
  call rt_alloc32
  mov qword ptr [rbp-984], rax
  lea rax, [rip + vuna_Vuna_x46_Target_x46_Ocaml_x46_Term_x46_genIrNode_lam646]
  mov rdx, [rbp-984]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-984]
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-968]
  mov qword ptr [rbp-968], 0
  mov rdx, [rbp-984]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-984], 0
  mov qword ptr [rbp-992], rax
  mov rdi, [rbp-976]
  mov qword ptr [rbp-976], 0
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Common_x46_bind
  .L644:
  cmp qword ptr [rbp-40], 12
  jne .L648
  .L644x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-1000], rax
  mov rdx, [rbp-32]
  mov rax, [rdx+16]
  mov qword ptr [rbp-1008], rax
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+24]
  mov qword ptr [rbp-1016], rax
  mov rdi, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov rsi, [rbp-1008]
  mov qword ptr [rbp-1008], 0
  call vuna_Vuna_x46_Target_x46_Ocaml_x46_Term_x46_genIr
  mov qword ptr [rbp-1024], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-1032], rax
  lea rax, [rip + vuna_Vuna_x46_Target_x46_Ocaml_x46_Term_x46_genIrNode_lam650]
  mov rdx, [rbp-1032]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-1032]
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-1000]
  mov qword ptr [rbp-1000], 0
  mov rdx, [rbp-1032]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-1016]
  mov qword ptr [rbp-1016], 0
  mov rdx, [rbp-1032]
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  mov qword ptr [rbp-1032], 0
  mov qword ptr [rbp-1040], rax
  mov rdi, [rbp-1024]
  mov qword ptr [rbp-1024], 0
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Common_x46_bind
  .L648:
  cmp qword ptr [rbp-40], 11
  jne .L659
  .L648x:
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-1048], rax
  mov rdi, rax
  mov qword ptr [rbp-1048], 0
  call vuna_Vuna_x46_Target_x46_Ocaml_x46_Term_x46_ocamlLitText
  mov qword ptr [rbp-1056], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1064], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-1056]
  mov qword ptr [rbp-1056], 0
  mov rdx, [rbp-1064]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-1064], 0
  mov qword ptr [rbp-1072], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-1080], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1088], rax
  mov rax, [rbp-1072]
  mov qword ptr [rbp-1072], 0
  mov rdx, [rbp-1088]
  mov qword ptr [rdx], rax
  mov rax, [rbp-1080]
  mov qword ptr [rbp-1080], 0
  mov rdx, [rbp-1088]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-1088], 0
  mov qword ptr [rbp-1096], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1104], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-1096]
  mov qword ptr [rbp-1096], 0
  mov rdx, [rbp-1104]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-1104], 0
  jmp .L660
  .L659:
  cmp qword ptr [rbp-40], 10
  jne .L661
  .L659x:
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-1112], rax
  mov rdi, rax
  call vuna_Vuna_x46_Target_x46_Ocaml_x46_Decl_x46_boolText
  mov qword ptr [rbp-1120], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1128], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-1120]
  mov qword ptr [rbp-1120], 0
  mov rdx, [rbp-1128]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-1128], 0
  mov qword ptr [rbp-1136], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-1144], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1152], rax
  mov rax, [rbp-1136]
  mov qword ptr [rbp-1136], 0
  mov rdx, [rbp-1152]
  mov qword ptr [rdx], rax
  mov rax, [rbp-1144]
  mov qword ptr [rbp-1144], 0
  mov rdx, [rbp-1152]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-1152], 0
  mov qword ptr [rbp-1160], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1168], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-1160]
  mov qword ptr [rbp-1160], 0
  mov rdx, [rbp-1168]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-1168], 0
  jmp .L662
  .L661:
  cmp qword ptr [rbp-40], 9
  jne .L663
  .L661x:
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-1176], rax
  mov rdi, rax
  mov qword ptr [rbp-1176], 0
  call vuna_Vuna_x46_Target_x46_Ocaml_x46_Decl_x46_ocamlString
  mov qword ptr [rbp-1184], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1192], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-1184]
  mov qword ptr [rbp-1184], 0
  mov rdx, [rbp-1192]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-1192], 0
  mov qword ptr [rbp-1200], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-1208], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1216], rax
  mov rax, [rbp-1200]
  mov qword ptr [rbp-1200], 0
  mov rdx, [rbp-1216]
  mov qword ptr [rdx], rax
  mov rax, [rbp-1208]
  mov qword ptr [rbp-1208], 0
  mov rdx, [rbp-1216]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-1216], 0
  mov qword ptr [rbp-1224], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1232], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-1224]
  mov qword ptr [rbp-1224], 0
  mov rdx, [rbp-1232]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-1232], 0
  jmp .L664
  .L663:
  cmp qword ptr [rbp-40], 8
  jne .L665
  .L663x:
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-1240], rax
  mov rdi, rax
  call rt_str_from_int
  mov qword ptr [rbp-1248], rax
  mov rdi, rax
  mov qword ptr [rbp-1248], 0
  call vuna_Vuna_x46_Target_x46_Ocaml_x46_Term_x46_ocamlLitText
  mov qword ptr [rbp-1256], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1264], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-1256]
  mov qword ptr [rbp-1256], 0
  mov rdx, [rbp-1264]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-1264], 0
  mov qword ptr [rbp-1272], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-1280], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1288], rax
  mov rax, [rbp-1272]
  mov qword ptr [rbp-1272], 0
  mov rdx, [rbp-1288]
  mov qword ptr [rdx], rax
  mov rax, [rbp-1280]
  mov qword ptr [rbp-1280], 0
  mov rdx, [rbp-1288]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-1288], 0
  mov qword ptr [rbp-1296], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1304], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-1296]
  mov qword ptr [rbp-1296], 0
  mov rdx, [rbp-1304]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-1304], 0
  jmp .L666
  .L665:
  cmp qword ptr [rbp-40], 7
  jne .L667
  .L665x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov rdx, [rbp-32]
  mov rax, [rdx+16]
  mov qword ptr [rbp-1320], rax
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+24]
  mov qword ptr [rbp-1328], rax
  mov rdi, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov rsi, rax
  mov qword ptr [rbp-1328], 0
  call vuna_Vuna_x46_Target_x46_Ocaml_x46_Term_x46_genIr
  mov qword ptr [rbp-1336], rax
  call rt_alloc32
  mov qword ptr [rbp-1344], rax
  lea rax, [rip + vuna_Vuna_x46_Target_x46_Ocaml_x46_Term_x46_genIrNode_lam669]
  mov rdx, [rbp-1344]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-1344]
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-1320]
  mov qword ptr [rbp-1320], 0
  mov rdx, [rbp-1344]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-1344], 0
  mov qword ptr [rbp-1352], rax
  mov rdi, [rbp-1336]
  mov qword ptr [rbp-1336], 0
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Common_x46_bind
  .L667:
  cmp qword ptr [rbp-40], 5
  jne .L674
  .L667x:
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-1368], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-1376], rax
  cmp qword ptr [rbp-1376], 1
  jne .L676
  mov rdx, [rbp-1368]
  mov qword ptr [rbp-1368], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-1384], rax
  lea rax, [rip + .Llit_183]
  mov qword ptr [rbp-1392], rax
  mov rax, [rbp-1384]
  mov qword ptr [rbp-1384], 0
  mov qword ptr [rbp-1400], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1408], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1400]
  mov qword ptr [rbp-1400], 0
  mov rdx, [rbp-1408]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-1408], 0
  mov qword ptr [rbp-1416], rax
  mov rdi, rax
  mov qword ptr [rbp-1416], 0
  call vuna_Vuna_x46_Ir_x46_Sym_x46_irRtSymText
  mov rsi, rax
  mov rdi, [rbp-1392]
  mov qword ptr [rbp-1392], 0
  call rt_str_concat
  mov qword ptr [rbp-1392], rax
  lea rax, [rip + .Llit_177]
  mov rsi, rax
  mov rdi, [rbp-1392]
  mov qword ptr [rbp-1392], 0
  call rt_str_concat
  mov qword ptr [rbp-1392], rax
  mov qword ptr [rbp-1424], rax
  mov rdi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Diagnostic_x46_icInternal
  .L676:
  cmp qword ptr [rbp-1376], 0
  jne .L678
  .L676x:
  mov rdx, [rbp-1368]
  mov qword ptr [rbp-1368], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-1432], rax
  mov rdi, rax
  call vuna_Vuna_x46_Target_x46_Ocaml_x46_RuntimeSym_x46_ocamlRtText
  mov qword ptr [rbp-1440], rax
  mov rax, [rbp-1432]
  mov qword ptr [rbp-1432], 0
  mov qword ptr [rbp-1448], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1456], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-1448]
  mov qword ptr [rbp-1448], 0
  mov rdx, [rbp-1456]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-1456], 0
  mov qword ptr [rbp-1464], rax
  mov rdi, rax
  mov qword ptr [rbp-1464], 0
  call vuna_Vuna_x46_Ir_x46_RuntimeContract_x46_irRtBridgesList
  test rax, rax
  je .L680
  mov rdi, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov rsi, [rbp-1440]
  mov qword ptr [rbp-1440], 0
  call vuna_Vuna_x46_Target_x46_Ocaml_x46_Term_x46_genBridgeRef
  mov qword ptr [rbp-1472], rax
  mov rdi, rax
  call vuna_Base_x46_Data_x46_Tuple_x46_Ops_x46_firstOf
  mov qword ptr [rbp-1480], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1488], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1480]
  mov qword ptr [rbp-1480], 0
  mov rdx, [rbp-1488]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-1488], 0
  mov qword ptr [rbp-1496], rax
  mov rdi, [rbp-1472]
  mov qword ptr [rbp-1472], 0
  call vuna_Base_x46_Data_x46_Tuple_x46_Ops_x46_secondOf
  mov qword ptr [rbp-1504], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1512], rax
  mov rax, [rbp-1496]
  mov qword ptr [rbp-1496], 0
  mov rdx, [rbp-1512]
  mov qword ptr [rdx], rax
  mov rax, [rbp-1504]
  mov qword ptr [rbp-1504], 0
  mov rdx, [rbp-1512]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-1512], 0
  mov qword ptr [rbp-1520], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1528], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-1520]
  mov qword ptr [rbp-1520], 0
  mov rdx, [rbp-1528]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-1528], 0
  jmp .L681
  .L680:
  mov rax, [rbp-1440]
  mov qword ptr [rbp-1440], 0
  mov qword ptr [rbp-1536], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1544], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1536]
  mov qword ptr [rbp-1536], 0
  mov rdx, [rbp-1544]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-1544], 0
  mov qword ptr [rbp-1552], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-1560], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1568], rax
  mov rax, [rbp-1552]
  mov qword ptr [rbp-1552], 0
  mov rdx, [rbp-1568]
  mov qword ptr [rdx], rax
  mov rax, [rbp-1560]
  mov qword ptr [rbp-1560], 0
  mov rdx, [rbp-1568]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-1568], 0
  mov qword ptr [rbp-1576], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1584], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-1576]
  mov qword ptr [rbp-1576], 0
  mov rdx, [rbp-1584]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  .L681:
  jmp .L679
  .L678:
  call rt_trap_impossible
  .L679:
  .L677:
  jmp .L675
  .L674:
  cmp qword ptr [rbp-40], 4
  jne .L682
  .L674x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-1592], rax
  mov rdx, [rbp-32]
  mov rax, [rdx+16]
  mov qword ptr [rbp-1600], rax
  mov rdx, [rbp-32]
  mov rax, [rdx+24]
  mov qword ptr [rbp-1608], rax
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+32]
  mov rdi, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov rsi, [rbp-1592]
  mov qword ptr [rbp-1592], 0
  call vuna_Vuna_x46_Target_x46_Ocaml_x46_Term_x46_genIr
  mov qword ptr [rbp-1624], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-1632], rax
  lea rax, [rip + vuna_Vuna_x46_Target_x46_Ocaml_x46_Term_x46_genIrNode_lam684]
  mov rdx, [rbp-1632]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-1632]
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-1600]
  mov qword ptr [rbp-1600], 0
  mov rdx, [rbp-1632]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-1608]
  mov qword ptr [rbp-1608], 0
  mov rdx, [rbp-1632]
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  mov qword ptr [rbp-1632], 0
  mov qword ptr [rbp-1640], rax
  mov rdi, [rbp-1624]
  mov qword ptr [rbp-1624], 0
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Common_x46_bind
  .L682:
  cmp qword ptr [rbp-40], 3
  jne .L686
  .L682x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-1648], rax
  mov rdx, [rbp-32]
  mov rax, [rdx+16]
  mov qword ptr [rbp-1656], rax
  mov rdx, [rbp-32]
  mov rax, [rdx+24]
  mov qword ptr [rbp-1664], rax
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+32]
  mov rdi, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov rsi, [rbp-1648]
  mov qword ptr [rbp-1648], 0
  call vuna_Vuna_x46_Target_x46_Ocaml_x46_Term_x46_genIr
  mov qword ptr [rbp-1680], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-1688], rax
  lea rax, [rip + vuna_Vuna_x46_Target_x46_Ocaml_x46_Term_x46_genIrNode_lam688]
  mov rdx, [rbp-1688]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-1688]
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-1656]
  mov qword ptr [rbp-1656], 0
  mov rdx, [rbp-1688]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-1664]
  mov qword ptr [rbp-1664], 0
  mov rdx, [rbp-1688]
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  mov qword ptr [rbp-1688], 0
  mov qword ptr [rbp-1696], rax
  mov rdi, [rbp-1680]
  mov qword ptr [rbp-1680], 0
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Common_x46_bind
  .L686:
  cmp qword ptr [rbp-40], 2
  jne .L689
  .L686x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-1704], rax
  mov rdx, [rbp-32]
  mov rax, [rdx+16]
  mov qword ptr [rbp-1712], rax
  mov rdx, [rbp-32]
  mov rax, [rdx+24]
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+32]
  mov qword ptr [rbp-1728], rax
  mov rdi, [rbp-1704]
  mov rsi, [rip + rt_caf_Vuna_x46_Ir_x46_Model_x46_irEffTypeName]
  call rt_str_eq
  test rax, rax
  je .L691
  mov rdi, [rbp-1712]
  mov rsi, [rip + rt_caf_Vuna_x46_Ir_x46_Model_x46_irEffMkCtor]
  call rt_str_eq
  jmp .L692
  .L691:
  mov rax, 0
  .L692:
  test rax, rax
  je .L693
  .L692x:
  mov rax, [rbp-1728]
  mov qword ptr [rbp-1728], 0
  mov qword ptr [rbp-1736], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-1744], rax
  cmp qword ptr [rbp-1744], 1
  jne .L695
  mov rdx, [rbp-1736]
  mov rax, [rdx+8]
  mov qword ptr [rbp-1752], rax
  mov rdx, [rbp-1736]
  mov qword ptr [rbp-1736], 0
  mov rdx, [rdx+16]
  mov rax, [rdx]
  mov qword ptr [rbp-1776], rax
  cmp qword ptr [rbp-1776], 0
  jne .L697
  mov rdi, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov rsi, [rbp-1752]
  mov qword ptr [rbp-1752], 0
  call vuna_Vuna_x46_Target_x46_Ocaml_x46_Term_x46_genIr
  mov qword ptr [rbp-1784], rax
  lea rax, [rip + vuna_static_vuna_Vuna_x46_Target_x46_Ocaml_x46_Term_x46_genIrNode_lam699_1]
  mov qword ptr [rbp-1792], rax
  mov rdi, [rbp-1784]
  mov qword ptr [rbp-1784], 0
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Common_x46_bind
  .L697:
  lea rax, [rip + .Llit_185]
  mov qword ptr [rbp-1800], rax
  mov rdi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Diagnostic_x46_icInternal
  .L695:
  lea rax, [rip + .Llit_185]
  mov qword ptr [rbp-1808], rax
  mov rdi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Diagnostic_x46_icInternal
  .L696:
  jmp .L694
  .L693:
  mov rax, [rbp-1704]
  mov qword ptr [rbp-1816], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-1824], rax
  mov rdx, rax
  mov qword ptr [rbp-1824], 0
  mov rax, [rdx]
  mov qword ptr [rbp-1832], rax
  mov rdx, rax
  mov qword ptr [rbp-1832], 0
  mov rax, [rdx]
  mov qword ptr [rbp-1840], rax
  mov rdi, [rbp-1816]
  mov qword ptr [rbp-1816], 0
  mov rsi, rax
  mov qword ptr [rbp-1840], 0
  call vuna_Vuna_x46_Ir_x46_Model_x46_irSharedRecordFieldsOf
  mov qword ptr [rbp-1848], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-1856], rax
  cmp qword ptr [rbp-1856], 0
  jne .L700
  mov rdi, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov rsi, [rbp-1728]
  mov qword ptr [rbp-1728], 0
  call vuna_Vuna_x46_Target_x46_Ocaml_x46_Term_x46_genIrArgs
  mov qword ptr [rbp-1864], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-1872], rax
  lea rax, [rip + vuna_Vuna_x46_Target_x46_Ocaml_x46_Term_x46_genIrNode_lam702]
  mov rdx, [rbp-1872]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-1872]
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-1704]
  mov qword ptr [rbp-1704], 0
  mov rdx, [rbp-1872]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-1712]
  mov qword ptr [rbp-1712], 0
  mov rdx, [rbp-1872]
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  mov qword ptr [rbp-1872], 0
  mov qword ptr [rbp-1880], rax
  mov rdi, [rbp-1864]
  mov qword ptr [rbp-1864], 0
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Common_x46_bind
  .L700:
  mov rax, [rbp-1848]
  mov qword ptr [rbp-1848], 0
  mov qword ptr [rbp-1888], rax
  mov rdi, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov rsi, [rbp-1728]
  mov qword ptr [rbp-1728], 0
  call vuna_Vuna_x46_Target_x46_Ocaml_x46_Term_x46_genIrArgs
  mov qword ptr [rbp-1896], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-1904], rax
  lea rax, [rip + vuna_Vuna_x46_Target_x46_Ocaml_x46_Term_x46_genIrNode_lam703]
  mov rdx, [rbp-1904]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-1904]
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-1704]
  mov qword ptr [rbp-1704], 0
  mov rdx, [rbp-1904]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-1888]
  mov qword ptr [rbp-1888], 0
  mov rdx, [rbp-1904]
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  mov qword ptr [rbp-1904], 0
  mov qword ptr [rbp-1912], rax
  mov rdi, [rbp-1896]
  mov qword ptr [rbp-1896], 0
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Common_x46_bind
  .L694:
  jmp .L690
  .L689:
  cmp qword ptr [rbp-40], 1
  jne .L708
  .L689x:
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-1920], rax
  mov rdi, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov rsi, rax
  mov qword ptr [rbp-1920], 0
  call vuna_Vuna_x46_Target_x46_Ocaml_x46_Term_x46_genValueRef
  mov qword ptr [rbp-1928], rax
  mov rdi, rax
  call vuna_Base_x46_Data_x46_Tuple_x46_Ops_x46_firstOf
  mov qword ptr [rbp-1936], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1944], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-1936]
  mov qword ptr [rbp-1936], 0
  mov rdx, [rbp-1944]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-1944], 0
  mov qword ptr [rbp-1952], rax
  mov rdi, [rbp-1928]
  mov qword ptr [rbp-1928], 0
  call vuna_Base_x46_Data_x46_Tuple_x46_Ops_x46_secondOf
  mov qword ptr [rbp-1960], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1968], rax
  mov rax, [rbp-1952]
  mov qword ptr [rbp-1952], 0
  mov rdx, [rbp-1968]
  mov qword ptr [rdx], rax
  mov rax, [rbp-1960]
  mov qword ptr [rbp-1960], 0
  mov rdx, [rbp-1968]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-1968], 0
  mov qword ptr [rbp-1976], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1984], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-1976]
  mov qword ptr [rbp-1976], 0
  mov rdx, [rbp-1984]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-1984], 0
  jmp .L709
  .L708:
  cmp qword ptr [rbp-40], 0
  jne .L710
  .L708x:
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-1992], rax
  mov rdi, rax
  mov qword ptr [rbp-1992], 0
  call vuna_Vuna_x46_Target_x46_Ocaml_x46_Decl_x46_irBinderText
  mov qword ptr [rbp-2000], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-2008], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-2000]
  mov qword ptr [rbp-2000], 0
  mov rdx, [rbp-2008]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-2008], 0
  mov qword ptr [rbp-2016], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-2024], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-2032], rax
  mov rax, [rbp-2016]
  mov qword ptr [rbp-2016], 0
  mov rdx, [rbp-2032]
  mov qword ptr [rdx], rax
  mov rax, [rbp-2024]
  mov qword ptr [rbp-2024], 0
  mov rdx, [rbp-2032]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-2032], 0
  mov qword ptr [rbp-2040], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-2048], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-2040]
  mov qword ptr [rbp-2040], 0
  mov rdx, [rbp-2048]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-2048], 0
  jmp .L711
  .L710:
  call rt_trap_impossible
  .L711:
  .L709:
  .L690:
  .L687:
  .L683:
  .L675:
  .L668:
  .L666:
  .L664:
  .L662:
  .L660:
  .L649:
  .L645:
  .L643:
  .L631:
  .L626:
  .L610:
  .L606:
  .L574:
  .L571:
  .L568:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Target_x46_Ocaml_x46_Term_x46_genIrArgs_lam716
vuna_Vuna_x46_Target_x46_Ocaml_x46_Term_x46_genIrArgs_lam716:
  push rbp
  mov rbp, rsp
  sub rsp, 112
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-24], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov qword ptr [rbp-32], rsi
  mov rdx, rsi
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-48], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-56], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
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
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-88], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-96], rax
  mov rax, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov rdx, [rbp-96]
  mov qword ptr [rdx], rax
  mov rax, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov rdx, [rbp-96]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-96], 0
  mov qword ptr [rbp-104], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-112], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-104]
  mov qword ptr [rbp-104], 0
  mov rdx, [rbp-112]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Target_x46_Ocaml_x46_Term_x46_genIrArgs_lam715
vuna_Vuna_x46_Target_x46_Ocaml_x46_Term_x46_genIrArgs_lam715:
  push rbp
  mov rbp, rsp
  sub rsp, 80
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-80], 0
  mov qword ptr [rbp-24], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov qword ptr [rbp-32], rsi
  mov rdx, rsi
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-48], rax
  mov rdi, rax
  mov qword ptr [rbp-48], 0
  mov rsi, [rbp-16]
  mov qword ptr [rbp-16], 0
  call vuna_Vuna_x46_Target_x46_Ocaml_x46_Term_x46_genIrArgs
  mov qword ptr [rbp-56], rax
  call rt_alloc32
  mov qword ptr [rbp-64], rax
  lea rax, [rip + vuna_Vuna_x46_Target_x46_Ocaml_x46_Term_x46_genIrArgs_lam716]
  mov rdx, [rbp-64]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-64]
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rdx, [rbp-64]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-72], rax
  mov rdi, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Common_x46_bind
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Target_x46_Ocaml_x46_Term_x46_genIrArgs
vuna_Vuna_x46_Target_x46_Ocaml_x46_Term_x46_genIrArgs:
  push rbp
  mov rbp, rsp
  sub rsp, 128
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L712:
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 1
  jne .L713
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-48], rax
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-56], rax
  mov rdi, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov rsi, [rbp-48]
  mov qword ptr [rbp-48], 0
  call vuna_Vuna_x46_Target_x46_Ocaml_x46_Term_x46_genIr
  mov qword ptr [rbp-64], rax
  call rt_alloc32
  mov qword ptr [rbp-72], rax
  lea rax, [rip + vuna_Vuna_x46_Target_x46_Ocaml_x46_Term_x46_genIrArgs_lam715]
  mov rdx, [rbp-72]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-72]
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov rdx, [rbp-72]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-72], 0
  mov qword ptr [rbp-80], rax
  mov rdi, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Common_x46_bind
  .L713:
  cmp qword ptr [rbp-40], 0
  jne .L717
  .L713x:
  call rt_alloc16
  mov qword ptr [rbp-88], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  mov qword ptr [rbp-88], 0
  mov qword ptr [rbp-96], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-104], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-112], rax
  mov rax, [rbp-96]
  mov qword ptr [rbp-96], 0
  mov rdx, [rbp-112]
  mov qword ptr [rdx], rax
  mov rax, [rbp-104]
  mov qword ptr [rbp-104], 0
  mov rdx, [rbp-112]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-112], 0
  mov qword ptr [rbp-120], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-128], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-120]
  mov qword ptr [rbp-120], 0
  mov rdx, [rbp-128]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-128], 0
  jmp .L718
  .L717:
  call rt_trap_impossible
  .L718:
  .L714:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Target_x46_Ocaml_x46_Term_x46_genAssignedFields_lam723
vuna_Vuna_x46_Target_x46_Ocaml_x46_Term_x46_genAssignedFields_lam723:
  push rbp
  mov rbp, rsp
  sub rsp, 208
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-120], 0
  mov qword ptr [rbp-40], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov rax, [rdi+24]
  mov qword ptr [rbp-24], rax
  mov rax, [rdi+32]
  mov qword ptr [rbp-32], rax
  mov qword ptr [rbp-48], rsi
  mov rdx, rsi
  mov rax, [rdx]
  mov qword ptr [rbp-56], rax
  mov rdx, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-64], rax
  mov rdi, rax
  mov qword ptr [rbp-64], 0
  mov rsi, [rbp-16]
  call vuna_Vuna_x46_Target_x46_Ocaml_x46_Term_x46_gsDepOfFamily
  mov qword ptr [rbp-72], rax
  mov qword ptr [rbp-80], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-88], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-96], rax
  mov rdi, [rbp-24]
  mov qword ptr [rbp-24], 0
  call vuna_Base_x46_Data_x46_Tuple_x46_Ops_x46_firstOf
  mov qword ptr [rbp-104], rax
  mov rdi, [rbp-96]
  mov qword ptr [rbp-96], 0
  mov rsi, rax
  mov qword ptr [rbp-104], 0
  call vuna_Vuna_x46_Target_x46_Ocaml_x46_Decl_x46_recordFieldLabel
  mov qword ptr [rbp-112], rax
  mov rdi, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov rsi, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov rdx, rax
  mov qword ptr [rbp-112], 0
  call vuna_Vuna_x46_Target_x46_Ocaml_x46_Term_x46_recordLabelOf
  mov qword ptr [rbp-128], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-136], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-144], rax
  mov rax, [rbp-128]
  mov qword ptr [rbp-128], 0
  mov rdx, [rbp-144]
  mov qword ptr [rdx], rax
  mov rax, [rbp-136]
  mov qword ptr [rbp-136], 0
  mov rdx, [rbp-144]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-144], 0
  mov qword ptr [rbp-152], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-160], rax
  call rt_alloc32
  mov qword ptr [rbp-168], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-152]
  mov qword ptr [rbp-152], 0
  mov rdx, [rbp-168]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-160]
  mov qword ptr [rbp-160], 0
  mov rdx, [rbp-168]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-168], 0
  mov qword ptr [rbp-176], rax
  mov rax, [rbp-72]
  mov qword ptr [rbp-72], 0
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
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-208], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-200]
  mov qword ptr [rbp-200], 0
  mov rdx, [rbp-208]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Target_x46_Ocaml_x46_Term_x46_genAssignedFields_lam722
vuna_Vuna_x46_Target_x46_Ocaml_x46_Term_x46_genAssignedFields_lam722:
  push rbp
  mov rbp, rsp
  sub rsp, 96
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-96], 0
  mov qword ptr [rbp-40], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov rax, [rdi+24]
  mov qword ptr [rbp-24], rax
  mov rax, [rdi+32]
  mov qword ptr [rbp-32], rax
  mov qword ptr [rbp-48], rsi
  mov rdx, rsi
  mov rax, [rdx]
  mov qword ptr [rbp-56], rax
  mov rdx, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-64], rax
  mov rdi, rax
  mov qword ptr [rbp-64], 0
  mov rsi, [rbp-16]
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  call vuna_Vuna_x46_Target_x46_Ocaml_x46_Term_x46_genAssignedFields
  mov qword ptr [rbp-72], rax
  mov rdi, 40
  call rt_alloc_fast
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-80], rax
  lea rax, [rip + vuna_Vuna_x46_Target_x46_Ocaml_x46_Term_x46_genAssignedFields_lam723]
  mov rdx, [rbp-80]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-80]
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov rdx, [rbp-80]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rdx, [rbp-80]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov rdx, [rbp-80]
  mov qword ptr [rdx+32], rax
  mov rax, rdx
  mov qword ptr [rbp-80], 0
  mov qword ptr [rbp-88], rax
  mov rdi, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Common_x46_bind
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Target_x46_Ocaml_x46_Term_x46_genAssignedFields
vuna_Vuna_x46_Target_x46_Ocaml_x46_Term_x46_genAssignedFields:
  push rbp
  mov rbp, rsp
  sub rsp, 160
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-160], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  .L719:
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-40], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-48], rax
  cmp qword ptr [rbp-48], 1
  jne .L720
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov qword ptr [rbp-56], rax
  mov rdx, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-64], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-72], rax
  mov rdi, [rbp-56]
  call vuna_Base_x46_Data_x46_Tuple_x46_Ops_x46_secondOf
  mov qword ptr [rbp-80], rax
  mov rdi, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov rsi, rax
  mov qword ptr [rbp-80], 0
  call vuna_Vuna_x46_Target_x46_Ocaml_x46_Term_x46_genIr
  mov qword ptr [rbp-88], rax
  mov rdi, 40
  call rt_alloc_fast
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-96], rax
  lea rax, [rip + vuna_Vuna_x46_Target_x46_Ocaml_x46_Term_x46_genAssignedFields_lam722]
  mov rdx, [rbp-96]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-96]
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rdx, [rbp-96]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov rdx, [rbp-96]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov rdx, [rbp-96]
  mov qword ptr [rdx+32], rax
  mov rax, rdx
  mov qword ptr [rbp-96], 0
  mov qword ptr [rbp-104], rax
  mov rdi, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Common_x46_bind
  .L720:
  cmp qword ptr [rbp-48], 0
  jne .L724
  .L720x:
  call rt_alloc16
  mov qword ptr [rbp-112], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  mov qword ptr [rbp-112], 0
  mov qword ptr [rbp-120], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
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
  jmp .L725
  .L724:
  call rt_trap_impossible
  .L725:
  .L721:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Target_x46_Ocaml_x46_Term_x46_genArms_lam730
vuna_Vuna_x46_Target_x46_Ocaml_x46_Term_x46_genArms_lam730:
  push rbp
  mov rbp, rsp
  sub rsp, 112
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-24], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov qword ptr [rbp-32], rsi
  mov rdx, rsi
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-48], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-56], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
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
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-88], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-96], rax
  mov rax, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov rdx, [rbp-96]
  mov qword ptr [rdx], rax
  mov rax, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov rdx, [rbp-96]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-96], 0
  mov qword ptr [rbp-104], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-112], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-104]
  mov qword ptr [rbp-104], 0
  mov rdx, [rbp-112]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Target_x46_Ocaml_x46_Term_x46_genArms_lam729
vuna_Vuna_x46_Target_x46_Ocaml_x46_Term_x46_genArms_lam729:
  push rbp
  mov rbp, rsp
  sub rsp, 80
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-80], 0
  mov qword ptr [rbp-24], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov qword ptr [rbp-32], rsi
  mov rdx, rsi
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-48], rax
  mov rdi, rax
  mov qword ptr [rbp-48], 0
  mov rsi, [rbp-16]
  mov qword ptr [rbp-16], 0
  call vuna_Vuna_x46_Target_x46_Ocaml_x46_Term_x46_genArms
  mov qword ptr [rbp-56], rax
  call rt_alloc32
  mov qword ptr [rbp-64], rax
  lea rax, [rip + vuna_Vuna_x46_Target_x46_Ocaml_x46_Term_x46_genArms_lam730]
  mov rdx, [rbp-64]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-64]
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rdx, [rbp-64]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-72], rax
  mov rdi, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Common_x46_bind
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Target_x46_Ocaml_x46_Term_x46_genArms
vuna_Vuna_x46_Target_x46_Ocaml_x46_Term_x46_genArms:
  push rbp
  mov rbp, rsp
  sub rsp, 128
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L726:
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 1
  jne .L727
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-48], rax
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-56], rax
  mov rdi, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov rsi, [rbp-48]
  mov qword ptr [rbp-48], 0
  call vuna_Vuna_x46_Target_x46_Ocaml_x46_Term_x46_genArm
  mov qword ptr [rbp-64], rax
  call rt_alloc32
  mov qword ptr [rbp-72], rax
  lea rax, [rip + vuna_Vuna_x46_Target_x46_Ocaml_x46_Term_x46_genArms_lam729]
  mov rdx, [rbp-72]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-72]
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov rdx, [rbp-72]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-72], 0
  mov qword ptr [rbp-80], rax
  mov rdi, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Common_x46_bind
  .L727:
  cmp qword ptr [rbp-40], 0
  jne .L731
  .L727x:
  call rt_alloc16
  mov qword ptr [rbp-88], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  mov qword ptr [rbp-88], 0
  mov qword ptr [rbp-96], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-104], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-112], rax
  mov rax, [rbp-96]
  mov qword ptr [rbp-96], 0
  mov rdx, [rbp-112]
  mov qword ptr [rdx], rax
  mov rax, [rbp-104]
  mov qword ptr [rbp-104], 0
  mov rdx, [rbp-112]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-112], 0
  mov qword ptr [rbp-120], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-128], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-120]
  mov qword ptr [rbp-120], 0
  mov rdx, [rbp-128]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-128], 0
  jmp .L732
  .L731:
  call rt_trap_impossible
  .L732:
  .L728:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Target_x46_Ocaml_x46_Term_x46_genArm_lam734
vuna_Vuna_x46_Target_x46_Ocaml_x46_Term_x46_genArm_lam734:
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-24], rsi
  lea rax, [rip + .Llit_41]
  mov qword ptr [rbp-32], rax
  mov rdi, rsi
  mov qword ptr [rbp-24], 0
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp rt_str_neq
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Target_x46_Ocaml_x46_Term_x46_genArm_lam740
vuna_Vuna_x46_Target_x46_Ocaml_x46_Term_x46_genArm_lam740:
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
  mov qword ptr [rbp-24], 0
  mov rdx, [rbp-32]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Target_x46_Ocaml_x46_Term_x46_genArm_lam735
vuna_Vuna_x46_Target_x46_Ocaml_x46_Term_x46_genArm_lam735:
  push rbp
  mov rbp, rsp
  sub rsp, 496
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-496], 0
  mov qword ptr [rbp-424], 0
  mov qword ptr [rbp-400], 0
  mov qword ptr [rbp-88], 0
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-32], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov rax, [rdi+24]
  mov qword ptr [rbp-24], rax
  mov qword ptr [rbp-40], rsi
  mov rdx, rsi
  mov rax, [rdx]
  mov qword ptr [rbp-48], rax
  mov rdx, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-56], rax
  mov rdi, [rbp-16]
  mov qword ptr [rbp-16], 0
  call vuna_Vuna_x46_Ir_x46_Model_x46_irAltCtorOf
  mov qword ptr [rbp-72], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-80], rax
  cmp qword ptr [rbp-80], 1
  jne .L736
  mov rdx, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-96], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-104], rax
  mov rdx, [rbp-96]
  mov qword ptr [rbp-96], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-112], rax
  mov rax, [rbp-104]
  mov qword ptr [rbp-120], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-128], rax
  mov rdx, rax
  mov qword ptr [rbp-128], 0
  mov rax, [rdx]
  mov qword ptr [rbp-136], rax
  mov rdx, rax
  mov qword ptr [rbp-136], 0
  mov rax, [rdx]
  mov qword ptr [rbp-144], rax
  mov rdi, [rbp-120]
  mov qword ptr [rbp-120], 0
  mov rsi, rax
  mov qword ptr [rbp-144], 0
  call vuna_Vuna_x46_Ir_x46_Model_x46_irSharedRecordFieldsOf
  mov qword ptr [rbp-152], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-160], rax
  cmp qword ptr [rbp-160], 0
  jne .L738
  mov rdi, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov rsi, [rbp-104]
  mov qword ptr [rbp-104], 0
  mov rdx, [rbp-112]
  mov qword ptr [rbp-112], 0
  call vuna_Vuna_x46_Target_x46_Ocaml_x46_Term_x46_genCtorRef
  mov qword ptr [rbp-168], rax
  mov rdi, rax
  call vuna_Base_x46_Data_x46_Tuple_x46_Ops_x46_firstOf
  mov qword ptr [rbp-176], rax
  lea rax, [rip + vuna_static_vuna_Vuna_x46_Target_x46_Ocaml_x46_Term_x46_genArm_lam740_1]
  mov qword ptr [rbp-184], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-192], rax
  mov rdi, [rbp-184]
  mov qword ptr [rbp-184], 0
  mov rsi, rax
  mov qword ptr [rbp-192], 0
  call vuna_Base_x46_Data_x46_List_x46_map
  mov qword ptr [rbp-200], rax
  call rt_alloc32
  mov qword ptr [rbp-208], rax
  mov rdx, rax
  mov qword ptr [rdx], 2
  mov rax, [rbp-176]
  mov qword ptr [rbp-176], 0
  mov rdx, [rbp-208]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-200]
  mov qword ptr [rbp-200], 0
  mov rdx, [rbp-208]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-208], 0
  mov qword ptr [rbp-216], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-224], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-232], rax
  mov rax, [rbp-216]
  mov qword ptr [rbp-216], 0
  mov rdx, [rbp-232]
  mov qword ptr [rdx], rax
  mov rax, [rbp-224]
  mov qword ptr [rbp-224], 0
  mov rdx, [rbp-232]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-232], 0
  mov qword ptr [rbp-240], rax
  mov rdi, [rbp-168]
  mov qword ptr [rbp-168], 0
  call vuna_Base_x46_Data_x46_Tuple_x46_Ops_x46_secondOf
  mov qword ptr [rbp-248], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-256], rax
  mov rax, [rbp-240]
  mov qword ptr [rbp-240], 0
  mov rdx, [rbp-256]
  mov qword ptr [rdx], rax
  mov rax, [rbp-248]
  mov qword ptr [rbp-248], 0
  mov rdx, [rbp-256]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-256], 0
  mov qword ptr [rbp-264], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-272], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-264]
  mov qword ptr [rbp-264], 0
  mov rdx, [rbp-272]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-272], 0
  jmp .L739
  .L738:
  mov rax, [rbp-152]
  mov qword ptr [rbp-152], 0
  mov qword ptr [rbp-280], rax
  mov rdi, [rbp-56]
  mov rsi, [rbp-104]
  mov rdx, rax
  mov qword ptr [rbp-280], 0
  mov rcx, [rbp-24]
  mov qword ptr [rbp-24], 0
  call vuna_Vuna_x46_Target_x46_Ocaml_x46_Term_x46_recordPatFields
  mov qword ptr [rbp-288], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-296], rax
  mov rdx, rax
  mov qword ptr [rdx], 3
  mov rax, [rbp-288]
  mov qword ptr [rbp-288], 0
  mov rdx, [rbp-296]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-296], 0
  mov qword ptr [rbp-304], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-312], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-320], rax
  mov rax, [rbp-304]
  mov qword ptr [rbp-304], 0
  mov rdx, [rbp-320]
  mov qword ptr [rdx], rax
  mov rax, [rbp-312]
  mov qword ptr [rbp-312], 0
  mov rdx, [rbp-320]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-320], 0
  mov qword ptr [rbp-328], rax
  mov rdi, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov rsi, [rbp-104]
  mov qword ptr [rbp-104], 0
  call vuna_Vuna_x46_Target_x46_Ocaml_x46_Term_x46_gsDepOfFamily
  mov qword ptr [rbp-336], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-344], rax
  mov rax, [rbp-328]
  mov qword ptr [rbp-328], 0
  mov rdx, [rbp-344]
  mov qword ptr [rdx], rax
  mov rax, [rbp-336]
  mov qword ptr [rbp-336], 0
  mov rdx, [rbp-344]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-344], 0
  mov qword ptr [rbp-352], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-360], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-352]
  mov qword ptr [rbp-352], 0
  mov rdx, [rbp-360]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  .L739:
  jmp .L737
  .L736:
  cmp qword ptr [rbp-80], 0
  jne .L741
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-368], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-376], rax
  cmp qword ptr [rbp-376], 0
  jne .L743
  call rt_alloc16
  mov qword ptr [rbp-384], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, rdx
  mov qword ptr [rbp-384], 0
  jmp .L744
  .L743:
  cmp qword ptr [rbp-376], 1
  jne .L745
  mov rdx, [rbp-368]
  mov rax, [rdx+8]
  mov qword ptr [rbp-392], rax
  mov rdx, [rbp-368]
  mov qword ptr [rbp-368], 0
  mov rax, [rdx+16]
  mov rax, [rbp-392]
  mov qword ptr [rbp-392], 0
  mov qword ptr [rbp-408], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-416], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-408]
  mov qword ptr [rbp-408], 0
  mov rdx, [rbp-416]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-416], 0
  jmp .L746
  .L745:
  call rt_trap_impossible
  .L746:
  .L744:
  mov qword ptr [rbp-432], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-440], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-448], rax
  mov rax, [rbp-432]
  mov qword ptr [rbp-432], 0
  mov rdx, [rbp-448]
  mov qword ptr [rdx], rax
  mov rax, [rbp-440]
  mov qword ptr [rbp-440], 0
  mov rdx, [rbp-448]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-448], 0
  mov qword ptr [rbp-456], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-464], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-472], rax
  mov rax, [rbp-456]
  mov qword ptr [rbp-456], 0
  mov rdx, [rbp-472]
  mov qword ptr [rdx], rax
  mov rax, [rbp-464]
  mov qword ptr [rbp-464], 0
  mov rdx, [rbp-472]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-472], 0
  mov qword ptr [rbp-480], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-488], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-480]
  mov qword ptr [rbp-480], 0
  mov rdx, [rbp-488]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-488], 0
  jmp .L742
  .L741:
  call rt_trap_impossible
  .L742:
  .L737:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Target_x46_Ocaml_x46_Term_x46_genArm
vuna_Vuna_x46_Target_x46_Ocaml_x46_Term_x46_genArm:
  push rbp
  mov rbp, rsp
  sub rsp, 112
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-112], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L733:
  lea rax, [rip + vuna_static_vuna_Vuna_x46_Target_x46_Ocaml_x46_Term_x46_genArm_lam734_1]
  mov qword ptr [rbp-32], rax
  lea rax, [rip + vuna_static_vuna_gv_Vuna_x46_Target_x46_Ocaml_x46_Term_x46_nonErasedBinderText_1]
  mov qword ptr [rbp-40], rax
  mov rdi, [rbp-24]
  call vuna_Vuna_x46_Ir_x46_Model_x46_irAltBindersOf
  mov qword ptr [rbp-48], rax
  mov rdi, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rsi, rax
  mov qword ptr [rbp-48], 0
  call vuna_Base_x46_Data_x46_List_x46_map
  mov qword ptr [rbp-56], rax
  mov rdi, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rsi, rax
  mov qword ptr [rbp-56], 0
  call vuna_Base_x46_Data_x46_List_x46_filter
  mov qword ptr [rbp-64], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-72], rax
  mov rdi, [rbp-24]
  call vuna_Vuna_x46_Ir_x46_Model_x46_irAltBodyOf
  mov qword ptr [rbp-80], rax
  mov rdi, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov rsi, rax
  mov qword ptr [rbp-80], 0
  call vuna_Vuna_x46_Target_x46_Ocaml_x46_Term_x46_genIr
  mov qword ptr [rbp-88], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-96], rax
  lea rax, [rip + vuna_Vuna_x46_Target_x46_Ocaml_x46_Term_x46_genArm_lam735]
  mov rdx, [rbp-96]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-96]
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rdx, [rbp-96]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov rdx, [rbp-96]
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  mov qword ptr [rbp-96], 0
  mov qword ptr [rbp-104], rax
  mov rdi, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Common_x46_bind
.globl vuna_Vuna_x46_Target_x46_Ocaml_x46_Term_x46_genNatBranches_lam750
vuna_Vuna_x46_Target_x46_Ocaml_x46_Term_x46_genNatBranches_lam750:
  push rbp
  mov rbp, rsp
  sub rsp, 304
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-200], 0
  mov qword ptr [rbp-176], 0
  mov qword ptr [rbp-144], 0
  mov qword ptr [rbp-120], 0
  mov qword ptr [rbp-72], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov rax, [rdi+24]
  mov qword ptr [rbp-24], rax
  mov rax, [rdi+32]
  mov qword ptr [rbp-32], rax
  mov rax, [rdi+40]
  mov qword ptr [rbp-40], rax
  mov rax, [rdi+48]
  mov qword ptr [rbp-48], rax
  mov rax, [rdi+56]
  mov qword ptr [rbp-56], rax
  mov rax, [rdi+64]
  mov qword ptr [rbp-64], rax
  mov qword ptr [rbp-80], rsi
  mov rdx, rsi
  mov rax, [rdx]
  mov qword ptr [rbp-88], rax
  mov rdx, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-96], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-104], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-112], rax
  cmp qword ptr [rbp-112], 1
  jne .L751
  mov rdx, [rbp-104]
  mov qword ptr [rbp-104], 0
  mov rax, [rdx+8]
  mov rdi, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov rsi, [rbp-48]
  call vuna_Vuna_x46_Target_x46_Ocaml_x46_Term_x46_termOrImpossible
  jmp .L752
  .L751:
  cmp qword ptr [rbp-112], 0
  jne .L753
  mov rax, [rbp-32]
  mov qword ptr [rbp-128], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-136], rax
  cmp qword ptr [rbp-136], 1
  jne .L755
  mov rdx, [rbp-128]
  mov qword ptr [rbp-128], 0
  mov rax, [rdx+8]
  mov rdi, [rbp-88]
  mov rsi, [rbp-48]
  call vuna_Vuna_x46_Target_x46_Ocaml_x46_Term_x46_termOrImpossible
  jmp .L756
  .L755:
  cmp qword ptr [rbp-136], 0
  jne .L757
  mov rax, [rbp-48]
  jmp .L758
  .L757:
  call rt_trap_impossible
  .L758:
  .L756:
  jmp .L754
  .L753:
  call rt_trap_impossible
  .L754:
  .L752:
  mov qword ptr [rbp-152], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-160], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-168], rax
  cmp qword ptr [rbp-168], 1
  jne .L759
  mov rdx, [rbp-160]
  mov qword ptr [rbp-160], 0
  mov rax, [rdx+8]
  mov rdi, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov rsi, [rbp-48]
  mov qword ptr [rbp-48], 0
  call vuna_Vuna_x46_Target_x46_Ocaml_x46_Term_x46_termOrImpossible
  jmp .L760
  .L759:
  cmp qword ptr [rbp-168], 0
  jne .L761
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-184], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-192], rax
  cmp qword ptr [rbp-192], 1
  jne .L763
  mov rdx, [rbp-184]
  mov qword ptr [rbp-184], 0
  mov rax, [rdx+8]
  mov rdi, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov rsi, [rbp-48]
  mov qword ptr [rbp-48], 0
  call vuna_Vuna_x46_Target_x46_Ocaml_x46_Term_x46_termOrImpossible
  jmp .L764
  .L763:
  cmp qword ptr [rbp-192], 0
  jne .L765
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  jmp .L766
  .L765:
  call rt_trap_impossible
  .L766:
  .L764:
  jmp .L762
  .L761:
  call rt_trap_impossible
  .L762:
  .L760:
  mov qword ptr [rbp-208], rax
  lea rax, [rip + .Llit_47]
  mov qword ptr [rbp-216], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rsi, rax
  mov rdi, [rbp-216]
  mov qword ptr [rbp-216], 0
  call rt_str_concat
  mov qword ptr [rbp-216], rax
  lea rax, [rip + .Llit_188]
  mov rsi, rax
  mov rdi, [rbp-216]
  mov qword ptr [rbp-216], 0
  call rt_str_concat
  mov qword ptr [rbp-216], rax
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
  mov qword ptr [rbp-240], rax
  mov rax, [rbp-152]
  mov qword ptr [rbp-152], 0
  mov qword ptr [rbp-248], rax
  mov rax, [rbp-208]
  mov qword ptr [rbp-208], 0
  mov qword ptr [rbp-256], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-264], rax
  mov rdx, rax
  mov qword ptr [rdx], 5
  mov rax, [rbp-240]
  mov qword ptr [rbp-240], 0
  mov rdx, [rbp-264]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-248]
  mov qword ptr [rbp-248], 0
  mov rdx, [rbp-264]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-256]
  mov qword ptr [rbp-256], 0
  mov rdx, [rbp-264]
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  mov qword ptr [rbp-264], 0
  mov qword ptr [rbp-272], rax
  mov rax, [rbp-96]
  mov qword ptr [rbp-96], 0
  mov qword ptr [rbp-280], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-288], rax
  mov rax, [rbp-272]
  mov qword ptr [rbp-272], 0
  mov rdx, [rbp-288]
  mov qword ptr [rdx], rax
  mov rax, [rbp-280]
  mov qword ptr [rbp-280], 0
  mov rdx, [rbp-288]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-288], 0
  mov qword ptr [rbp-296], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-304], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-296]
  mov qword ptr [rbp-296], 0
  mov rdx, [rbp-304]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Target_x46_Ocaml_x46_Term_x46_genNatBranches_lam749
vuna_Vuna_x46_Target_x46_Ocaml_x46_Term_x46_genNatBranches_lam749:
  push rbp
  mov rbp, rsp
  sub rsp, 160
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-160], 0
  mov qword ptr [rbp-88], 0
  mov qword ptr [rbp-64], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov rax, [rdi+24]
  mov qword ptr [rbp-24], rax
  mov rax, [rdi+32]
  mov qword ptr [rbp-32], rax
  mov rax, [rdi+40]
  mov qword ptr [rbp-40], rax
  mov rax, [rdi+48]
  mov qword ptr [rbp-48], rax
  mov rax, [rdi+56]
  mov qword ptr [rbp-56], rax
  mov qword ptr [rbp-72], rsi
  mov rdx, rsi
  mov rax, [rdx]
  mov qword ptr [rbp-80], rax
  mov rdx, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-96], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-104], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-112], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-120], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-112]
  mov qword ptr [rbp-112], 0
  mov rdx, [rbp-120]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-120], 0
  mov qword ptr [rbp-128], rax
  mov rdi, [rbp-96]
  mov qword ptr [rbp-96], 0
  mov rsi, [rbp-104]
  mov qword ptr [rbp-104], 0
  mov rdx, rax
  mov qword ptr [rbp-128], 0
  call vuna_Vuna_x46_Target_x46_Ocaml_x46_Term_x46_genNatAlt
  mov qword ptr [rbp-136], rax
  mov rdi, 72
  call rt_alloc_fast
  mov qword ptr [rax+72], 0
  mov qword ptr [rax+80], 0
  mov qword ptr [rax+88], 0
  mov qword ptr [rax+96], 0
  mov qword ptr [rax+104], 0
  mov qword ptr [rax+112], 0
  mov qword ptr [rbp-144], rax
  lea rax, [rip + vuna_Vuna_x46_Target_x46_Ocaml_x46_Term_x46_genNatBranches_lam750]
  mov rdx, [rbp-144]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-144]
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov rdx, [rbp-144]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rdx, [rbp-144]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rdx, [rbp-144]
  mov qword ptr [rdx+32], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rdx, [rbp-144]
  mov qword ptr [rdx+40], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rdx, [rbp-144]
  mov qword ptr [rdx+48], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov rdx, [rbp-144]
  mov qword ptr [rdx+56], rax
  mov rax, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov rdx, [rbp-144]
  mov qword ptr [rdx+64], rax
  mov rax, rdx
  mov qword ptr [rbp-144], 0
  mov qword ptr [rbp-152], rax
  mov rdi, [rbp-136]
  mov qword ptr [rbp-136], 0
  mov rsi, rax
  mov qword ptr [rbp-152], 0
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Common_x46_bind
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Target_x46_Ocaml_x46_Term_x46_genNatBranches_lam748
vuna_Vuna_x46_Target_x46_Ocaml_x46_Term_x46_genNatBranches_lam748:
  push rbp
  mov rbp, rsp
  sub rsp, 160
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-160], 0
  mov qword ptr [rbp-88], 0
  mov qword ptr [rbp-64], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov rax, [rdi+24]
  mov qword ptr [rbp-24], rax
  mov rax, [rdi+32]
  mov qword ptr [rbp-32], rax
  mov rax, [rdi+40]
  mov qword ptr [rbp-40], rax
  mov rax, [rdi+48]
  mov qword ptr [rbp-48], rax
  mov rax, [rdi+56]
  mov qword ptr [rbp-56], rax
  mov qword ptr [rbp-72], rsi
  mov rdx, rsi
  mov rax, [rdx]
  mov qword ptr [rbp-80], rax
  mov rdx, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-96], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-104], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-112], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-120], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-112]
  mov qword ptr [rbp-112], 0
  mov rdx, [rbp-120]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-120], 0
  mov qword ptr [rbp-128], rax
  mov rdi, [rbp-96]
  mov qword ptr [rbp-96], 0
  mov rsi, [rbp-104]
  mov qword ptr [rbp-104], 0
  mov rdx, rax
  mov qword ptr [rbp-128], 0
  call vuna_Vuna_x46_Target_x46_Ocaml_x46_Term_x46_genNatAlt
  mov qword ptr [rbp-136], rax
  mov rdi, 64
  call rt_alloc_fast
  mov qword ptr [rax+64], 0
  mov qword ptr [rax+72], 0
  mov qword ptr [rax+80], 0
  mov qword ptr [rax+88], 0
  mov qword ptr [rax+96], 0
  mov qword ptr [rax+104], 0
  mov qword ptr [rax+112], 0
  mov qword ptr [rbp-144], rax
  lea rax, [rip + vuna_Vuna_x46_Target_x46_Ocaml_x46_Term_x46_genNatBranches_lam749]
  mov rdx, [rbp-144]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-144]
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov rdx, [rbp-144]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rdx, [rbp-144]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rdx, [rbp-144]
  mov qword ptr [rdx+32], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rdx, [rbp-144]
  mov qword ptr [rdx+40], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov rdx, [rbp-144]
  mov qword ptr [rdx+48], rax
  mov rax, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov rdx, [rbp-144]
  mov qword ptr [rdx+56], rax
  mov rax, rdx
  mov qword ptr [rbp-144], 0
  mov qword ptr [rbp-152], rax
  mov rdi, [rbp-136]
  mov qword ptr [rbp-136], 0
  mov rsi, rax
  mov qword ptr [rbp-152], 0
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Common_x46_bind
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Target_x46_Ocaml_x46_Term_x46_genNatBranches
vuna_Vuna_x46_Target_x46_Ocaml_x46_Term_x46_genNatBranches:
  push rbp
  mov rbp, rsp
  sub rsp, 176
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-176], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  mov qword ptr [rbp-40], rcx
  mov qword ptr [rbp-48], r8
  .L747:
  lea rax, [rip + .Llit_178]
  mov qword ptr [rbp-56], rax
  mov rdi, [rbp-24]
  call rt_str_from_int
  mov qword ptr [rbp-64], rax
  mov rdi, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov rsi, rax
  mov qword ptr [rbp-64], 0
  call rt_str_concat
  mov qword ptr [rbp-72], rax
  lea rax, [rip + .Llit_47]
  mov qword ptr [rbp-80], rax
  mov rsi, [rbp-72]
  mov rdi, rax
  mov qword ptr [rbp-80], 0
  call rt_str_concat
  mov qword ptr [rbp-80], rax
  lea rax, [rip + .Llit_190]
  mov rsi, rax
  mov rdi, [rbp-80]
  mov qword ptr [rbp-80], 0
  call rt_str_concat
  mov qword ptr [rbp-80], rax
  mov qword ptr [rbp-88], rax
  lea rax, [rip + .Llit_189]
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
  mov qword ptr [rbp-112], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-120], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-128], rax
  call rt_alloc16
  mov qword ptr [rbp-136], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  mov qword ptr [rbp-136], 0
  mov qword ptr [rbp-144], rax
  mov rdi, [rbp-120]
  mov qword ptr [rbp-120], 0
  mov rsi, [rbp-128]
  mov qword ptr [rbp-128], 0
  mov rdx, rax
  mov qword ptr [rbp-144], 0
  call vuna_Vuna_x46_Target_x46_Ocaml_x46_Term_x46_genNatAlt
  mov qword ptr [rbp-152], rax
  mov rdi, 64
  call rt_alloc_fast
  mov qword ptr [rax+64], 0
  mov qword ptr [rax+72], 0
  mov qword ptr [rax+80], 0
  mov qword ptr [rax+88], 0
  mov qword ptr [rax+96], 0
  mov qword ptr [rax+104], 0
  mov qword ptr [rax+112], 0
  mov qword ptr [rbp-160], rax
  lea rax, [rip + vuna_Vuna_x46_Target_x46_Ocaml_x46_Term_x46_genNatBranches_lam748]
  mov rdx, [rbp-160]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-160]
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rdx, [rbp-160]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rdx, [rbp-160]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rdx, [rbp-160]
  mov qword ptr [rdx+32], rax
  mov rax, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov rdx, [rbp-160]
  mov qword ptr [rdx+40], rax
  mov rax, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov rdx, [rbp-160]
  mov qword ptr [rdx+48], rax
  mov rax, [rbp-112]
  mov qword ptr [rbp-112], 0
  mov rdx, [rbp-160]
  mov qword ptr [rdx+56], rax
  mov rax, rdx
  mov qword ptr [rbp-160], 0
  mov qword ptr [rbp-168], rax
  mov rdi, [rbp-152]
  mov qword ptr [rbp-152], 0
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Common_x46_bind
.globl vuna_Vuna_x46_Target_x46_Ocaml_x46_Term_x46_genNatAlt_lam771
vuna_Vuna_x46_Target_x46_Ocaml_x46_Term_x46_genNatAlt_lam771:
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-24], rsi
  lea rax, [rip + .Llit_41]
  mov qword ptr [rbp-32], rax
  mov rdi, rsi
  mov qword ptr [rbp-24], 0
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp rt_str_neq
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_gv_Vuna_x46_Target_x46_Ocaml_x46_Term_x46_nonErasedBinderText
vuna_gv_Vuna_x46_Target_x46_Ocaml_x46_Term_x46_nonErasedBinderText:
  mov rdi, rsi
  jmp vuna_Vuna_x46_Target_x46_Ocaml_x46_Term_x46_nonErasedBinderText
.globl vuna_Vuna_x46_Target_x46_Ocaml_x46_Term_x46_genNatAlt_lam770
vuna_Vuna_x46_Target_x46_Ocaml_x46_Term_x46_genNatAlt_lam770:
  push rbp
  mov rbp, rsp
  sub rsp, 352
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-184], 0
  mov qword ptr [rbp-176], 0
  mov qword ptr [rbp-32], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov rax, [rdi+24]
  mov qword ptr [rbp-24], rax
  mov qword ptr [rbp-40], rsi
  mov rdx, rsi
  mov rax, [rdx]
  mov qword ptr [rbp-48], rax
  mov rdx, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-56], rax
  lea rax, [rip + vuna_static_vuna_Vuna_x46_Target_x46_Ocaml_x46_Term_x46_genNatAlt_lam771_1]
  mov qword ptr [rbp-64], rax
  lea rax, [rip + vuna_static_vuna_gv_Vuna_x46_Target_x46_Ocaml_x46_Term_x46_nonErasedBinderText_1]
  mov qword ptr [rbp-72], rax
  mov rdi, [rbp-24]
  mov qword ptr [rbp-24], 0
  call vuna_Vuna_x46_Ir_x46_Model_x46_irAltBindersOf
  mov qword ptr [rbp-80], rax
  mov rdi, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov rsi, rax
  mov qword ptr [rbp-80], 0
  call vuna_Base_x46_Data_x46_List_x46_map
  mov qword ptr [rbp-88], rax
  mov rdi, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov rsi, rax
  mov qword ptr [rbp-88], 0
  call vuna_Base_x46_Data_x46_List_x46_filter
  mov qword ptr [rbp-96], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-104], rax
  cmp qword ptr [rbp-104], 0
  jne .L772
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-112], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-120], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-112]
  mov qword ptr [rbp-112], 0
  mov rdx, [rbp-120]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-120], 0
  mov qword ptr [rbp-128], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-136], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-144], rax
  mov rax, [rbp-128]
  mov qword ptr [rbp-128], 0
  mov rdx, [rbp-144]
  mov qword ptr [rdx], rax
  mov rax, [rbp-136]
  mov qword ptr [rbp-136], 0
  mov rdx, [rbp-144]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-144], 0
  mov qword ptr [rbp-152], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-160], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-152]
  mov qword ptr [rbp-152], 0
  mov rdx, [rbp-160]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-160], 0
  jmp .L773
  .L772:
  cmp qword ptr [rbp-104], 1
  jne .L774
  mov rdx, [rbp-96]
  mov rax, [rdx+8]
  mov qword ptr [rbp-168], rax
  mov rdx, [rbp-96]
  mov qword ptr [rbp-96], 0
  mov rdx, [rdx+16]
  mov rax, [rdx]
  mov qword ptr [rbp-192], rax
  cmp qword ptr [rbp-192], 0
  jne .L776
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-200], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-208], rax
  cmp qword ptr [rbp-208], 1
  jne .L778
  mov rdx, [rbp-200]
  mov qword ptr [rbp-200], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-216], rax
  mov rax, [rbp-168]
  mov qword ptr [rbp-168], 0
  mov qword ptr [rbp-224], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-232], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-224]
  mov qword ptr [rbp-224], 0
  mov rdx, [rbp-232]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-232], 0
  mov qword ptr [rbp-240], rax
  mov rax, [rbp-216]
  mov qword ptr [rbp-216], 0
  mov qword ptr [rbp-248], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-256], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-248]
  mov qword ptr [rbp-248], 0
  mov rdx, [rbp-256]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-256], 0
  mov qword ptr [rbp-264], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-272], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-280], rax
  mov rdx, rax
  mov qword ptr [rdx], 4
  mov rax, [rbp-240]
  mov qword ptr [rbp-240], 0
  mov rdx, [rbp-280]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-264]
  mov qword ptr [rbp-264], 0
  mov rdx, [rbp-280]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-272]
  mov qword ptr [rbp-272], 0
  mov rdx, [rbp-280]
  mov qword ptr [rdx+24], rax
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
  mov qword ptr [rbp-304], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-312], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-320], rax
  mov rax, [rbp-304]
  mov qword ptr [rbp-304], 0
  mov rdx, [rbp-320]
  mov qword ptr [rdx], rax
  mov rax, [rbp-312]
  mov qword ptr [rbp-312], 0
  mov rdx, [rbp-320]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-320], 0
  mov qword ptr [rbp-328], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-336], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-328]
  mov qword ptr [rbp-328], 0
  mov rdx, [rbp-336]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-336], 0
  jmp .L779
  .L778:
  cmp qword ptr [rbp-208], 0
  jne .L780
  lea rax, [rip + .Llit_191]
  mov qword ptr [rbp-344], rax
  mov rdi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Diagnostic_x46_icInternal
  .L780:
  call rt_trap_impossible
  .L781:
  .L779:
  jmp .L777
  .L776:
  lea rax, [rip + .Llit_192]
  mov qword ptr [rbp-352], rax
  mov rdi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Diagnostic_x46_icInternal
  .L777:
  jmp .L775
  .L774:
  call rt_trap_impossible
  .L775:
  .L773:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Target_x46_Ocaml_x46_Term_x46_genNatAlt
vuna_Vuna_x46_Target_x46_Ocaml_x46_Term_x46_genNatAlt:
  push rbp
  mov rbp, rsp
  sub rsp, 144
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  .L767:
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-40], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-48], rax
  cmp qword ptr [rbp-48], 1
  jne .L768
  mov rdx, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-56], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-64], rax
  mov rdi, [rbp-56]
  call vuna_Vuna_x46_Ir_x46_Model_x46_irAltBodyOf
  mov qword ptr [rbp-72], rax
  mov rdi, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov rsi, rax
  mov qword ptr [rbp-72], 0
  call vuna_Vuna_x46_Target_x46_Ocaml_x46_Term_x46_genIr
  mov qword ptr [rbp-80], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-88], rax
  lea rax, [rip + vuna_Vuna_x46_Target_x46_Ocaml_x46_Term_x46_genNatAlt_lam770]
  mov rdx, [rbp-88]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-88]
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rdx, [rbp-88]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov rdx, [rbp-88]
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  mov qword ptr [rbp-88], 0
  mov qword ptr [rbp-96], rax
  mov rdi, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Common_x46_bind
  .L768:
  cmp qword ptr [rbp-48], 0
  jne .L782
  .L768x:
  call rt_alloc16
  mov qword ptr [rbp-104], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  mov qword ptr [rbp-104], 0
  mov qword ptr [rbp-112], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-120], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-128], rax
  mov rax, [rbp-112]
  mov qword ptr [rbp-112], 0
  mov rdx, [rbp-128]
  mov qword ptr [rdx], rax
  mov rax, [rbp-120]
  mov qword ptr [rbp-120], 0
  mov rdx, [rbp-128]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-128], 0
  mov qword ptr [rbp-136], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-144], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-136]
  mov qword ptr [rbp-136], 0
  mov rdx, [rbp-144]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-144], 0
  jmp .L783
  .L782:
  call rt_trap_impossible
  .L783:
  .L769:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Target_x46_Ocaml_x46_Term_x46_anyDefMentions
vuna_Vuna_x46_Target_x46_Ocaml_x46_Term_x46_anyDefMentions:
  push rbp
  mov rbp, rsp
  sub rsp, 96
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L784:
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 1
  jne .L785
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-48], rax
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-56], rax
  mov rdi, [rbp-48]
  call vuna_Vuna_x46_Ir_x46_Model_x46_irDefBody
  mov qword ptr [rbp-64], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-72], rax
  cmp qword ptr [rbp-72], 0
  jne .L787
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-24], rax
  jmp .L784
  .L787:
  cmp qword ptr [rbp-72], 1
  jne .L789
  .L787x:
  mov rdx, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-80], rax
  mov rdi, rax
  call vuna_Vuna_x46_Ir_x46_Analysis_x46_irGlobalsOf
  mov qword ptr [rbp-88], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-96], rax
  mov rdi, [rbp-88]
  mov rsi, rax
  call vuna_Base_x46_Data_x46_List_x46_anyMem
  test rax, rax
  je .L791
  mov rax, 1
  jmp .L792
  .L791:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-24], rax
  jmp .L784
  .L792:
  jmp .L790
  .L789:
  call rt_trap_impossible
  .L790:
  .L788:
  jmp .L786
  .L785:
  cmp qword ptr [rbp-40], 0
  jne .L793
  .L785x:
  mov rax, 0
  jmp .L794
  .L793:
  call rt_trap_impossible
  .L794:
  .L786:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Target_x46_Ocaml_x46_Term_x46_groupReallyRec
vuna_Vuna_x46_Target_x46_Ocaml_x46_Term_x46_groupReallyRec:
  push rbp
  mov rbp, rsp
  sub rsp, 80
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L795:
  mov rdi, [rbp-16]
  call vuna_Vuna_x46_Ir_x46_Model_x46_irGroupIsRec
  test rax, rax
  je .L796
  lea rax, [rip + vuna_static_vuna_gv_Vuna_x46_Ir_x46_Model_x46_irDefName_1]
  mov qword ptr [rbp-24], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx+8]
  mov qword ptr [rbp-40], rax
  mov rdi, [rbp-24]
  mov rsi, rax
  call vuna_Base_x46_Data_x46_List_x46_map
  mov qword ptr [rbp-56], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-64], rax
  mov rdx, rax
  mov rax, [rdx+8]
  mov qword ptr [rbp-72], rax
  mov rdi, [rbp-56]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Target_x46_Ocaml_x46_Term_x46_anyDefMentions
  .L796:
  mov rax, 0
  .L797:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Target_x46_Ocaml_x46_Term_x46_bindKeywordOf
vuna_Vuna_x46_Target_x46_Ocaml_x46_Term_x46_bindKeywordOf:
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L798:
  mov rdi, [rbp-16]
  call vuna_Vuna_x46_Target_x46_Ocaml_x46_Term_x46_groupReallyRec
  test rax, rax
  je .L799
  mov rdi, [rbp-24]
  call vuna_Vuna_x46_Ir_x46_TailMark_x46_tmcCandidate
  test rax, rax
  je .L801
  lea rax, [rip + .Llit_193]
  jmp .L802
  .L801:
  lea rax, [rip + .Llit_194]
  .L802:
  jmp .L800
  .L799:
  lea rax, [rip + .Llit_195]
  .L800:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Target_x46_Ocaml_x46_Term_x46_lineDirectiveOf
vuna_Vuna_x46_Target_x46_Ocaml_x46_Term_x46_lineDirectiveOf:
  push rbp
  mov rbp, rsp
  sub rsp, 128
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L803:
  mov rdi, [rbp-24]
  call vuna_Vuna_x46_Ir_x46_Model_x46_irDefSpan
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 0
  jne .L804
  lea rax, [rip + .Llit_41]
  jmp .L805
  .L804:
  cmp qword ptr [rbp-40], 1
  jne .L806
  .L804x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-48], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-56], rax
  mov rdx, rax
  mov rax, [rdx+24]
  mov qword ptr [rbp-64], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-72], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-80], rax
  mov rax, [rbp-64]
  mov rax, [rax+8]
  cmp rax, 1
  jne .L808
  mov rsi, [rbp-80]
  mov rdi, [rbp-64]
  mov r11, [rdi]
  call r11
  jmp .L809
  .L808:
  sub rsp, 8
  mov rax, [rbp-80]
  push rax
  mov rdx, rsp
  mov rsi, 1
  mov rdi, [rbp-64]
  call rt_apply
  add rsp, 16
  .L809:
  mov qword ptr [rbp-88], rax
  mov qword ptr [rbp-96], rax
  lea rax, [rip + .Llit_41]
  mov qword ptr [rbp-104], rax
  mov rdi, [rbp-96]
  mov rsi, rax
  call rt_str_eq
  test rax, rax
  je .L810
  lea rax, [rip + .Llit_41]
  jmp .L811
  .L810:
  lea rax, [rip + .Llit_196]
  mov qword ptr [rbp-112], rax
  mov rdi, [rbp-48]
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Loc_x46_spanStartLine
  mov qword ptr [rbp-120], rax
  mov rdi, rax
  call rt_str_from_int
  mov rsi, rax
  mov rdi, [rbp-112]
  call rt_str_concat
  mov qword ptr [rbp-112], rax
  lea rax, [rip + .Llit_108]
  mov rsi, rax
  mov rdi, [rbp-112]
  call rt_str_concat
  mov qword ptr [rbp-112], rax
  mov rdi, [rbp-88]
  call vuna_Vuna_x46_Target_x46_Ocaml_x46_Decl_x46_ocamlString
  mov rsi, rax
  mov rdi, [rbp-112]
  call rt_str_concat
  mov qword ptr [rbp-112], rax
  lea rax, [rip + .Llit_144]
  mov rsi, rax
  mov rdi, [rbp-112]
  call rt_str_concat
  mov qword ptr [rbp-112], rax
  .L811:
  jmp .L807
  .L806:
  call rt_trap_impossible
  .L807:
  .L805:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Target_x46_Ocaml_x46_Term_x46_genDef_lam819
vuna_Vuna_x46_Target_x46_Ocaml_x46_Term_x46_genDef_lam819:
  push rbp
  mov rbp, rsp
  sub rsp, 160
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-160], 0
  mov qword ptr [rbp-24], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov qword ptr [rbp-32], rsi
  mov rdx, rsi
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-48], rax
  mov rdi, [rbp-16]
  call vuna_Vuna_x46_Ir_x46_Model_x46_irDefInitGuard
  test rax, rax
  je .L820
  lea rax, [rip + .Llit_199]
  mov qword ptr [rbp-56], rax
  mov rdi, [rbp-40]
  call vuna_Vuna_x46_Target_x46_Ocaml_x46_Render_x46_renderTerm
  mov rsi, rax
  mov rdi, [rbp-56]
  call rt_str_concat
  mov qword ptr [rbp-56], rax
  lea rax, [rip + .Llit_200]
  mov rsi, rax
  mov rdi, [rbp-56]
  call rt_str_concat
  mov qword ptr [rbp-56], rax
  mov qword ptr [rbp-64], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-72], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-64]
  mov rdx, [rbp-72]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L821
  .L820:
  mov rax, [rbp-40]
  .L821:
  mov qword ptr [rbp-80], rax
  mov rdi, [rbp-16]
  call vuna_Vuna_x46_Ir_x46_Model_x46_irDefName
  mov qword ptr [rbp-88], rax
  mov rdi, rax
  call vuna_Vuna_x46_Target_x46_Ocaml_x46_Decl_x46_valueName
  mov qword ptr [rbp-96], rax
  mov rax, [rbp-80]
  mov qword ptr [rbp-104], rax
  call rt_alloc32
  mov qword ptr [rbp-112], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-96]
  mov rdx, [rbp-112]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-104]
  mov rdx, [rbp-112]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-120], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-128], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-136], rax
  mov rax, [rbp-120]
  mov rdx, [rbp-136]
  mov qword ptr [rdx], rax
  mov rax, [rbp-128]
  mov rdx, [rbp-136]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-144], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-152], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-144]
  mov rdx, [rbp-152]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Target_x46_Ocaml_x46_Term_x46_genDef
vuna_Vuna_x46_Target_x46_Ocaml_x46_Term_x46_genDef:
  push rbp
  mov rbp, rsp
  sub rsp, 336
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L812:
  mov rdi, [rbp-24]
  call vuna_Vuna_x46_Ir_x46_Model_x46_irDefExtern
  mov qword ptr [rbp-40], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-48], rax
  cmp qword ptr [rbp-48], 0
  jne .L813
  mov rdi, [rbp-24]
  call vuna_Vuna_x46_Ir_x46_Model_x46_irDefBody
  mov qword ptr [rbp-56], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-64], rax
  cmp qword ptr [rbp-64], 0
  jne .L815
  mov rdi, [rbp-24]
  call vuna_Vuna_x46_Ir_x46_Model_x46_irDefSpan
  mov qword ptr [rbp-72], rax
  mov rdi, [rbp-24]
  call vuna_Vuna_x46_Ir_x46_Model_x46_irDefName
  mov qword ptr [rbp-80], rax
  call rt_alloc16
  mov qword ptr [rbp-88], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov qword ptr [rbp-96], rdx
  call rt_alloc16
  mov qword ptr [rbp-104], rax
  mov rdx, rax
  mov qword ptr [rdx], 13
  mov qword ptr [rbp-112], rdx
  call rt_alloc16
  mov qword ptr [rbp-120], rax
  mov rdx, rax
  mov qword ptr [rdx], 13
  mov qword ptr [rbp-128], rdx
  lea rax, [rip + .Llit_197]
  mov qword ptr [rbp-136], rax
  lea rax, [rip + .Llit_198]
  mov qword ptr [rbp-144], rax
  mov rdi, [rbp-96]
  mov rsi, [rbp-112]
  mov rdx, [rbp-128]
  mov rcx, [rbp-136]
  mov r8, rax
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Diagnostic_x46_diagNoLoc
  mov qword ptr [rbp-152], rax
  mov rdi, [rbp-72]
  mov rsi, [rbp-80]
  mov rdx, rax
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Diagnostic_x46_withContext
  mov qword ptr [rbp-160], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-168], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-160]
  mov rdx, [rbp-168]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L816
  .L815:
  cmp qword ptr [rbp-64], 1
  jne .L817
  .L815x:
  mov rdx, [rbp-56]
  mov rax, [rdx+8]
  mov qword ptr [rbp-176], rax
  mov rdi, [rbp-16]
  mov rsi, rax
  call vuna_Vuna_x46_Target_x46_Ocaml_x46_Term_x46_genIr
  mov qword ptr [rbp-184], rax
  call rt_alloc32
  mov qword ptr [rbp-192], rax
  lea rax, [rip + vuna_Vuna_x46_Target_x46_Ocaml_x46_Term_x46_genDef_lam819]
  mov rdx, [rbp-192]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-192]
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-24]
  mov rdx, [rbp-192]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-200], rax
  mov rdi, [rbp-184]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Common_x46_bind
  .L817:
  call rt_trap_impossible
  .L818:
  .L816:
  jmp .L814
  .L813:
  cmp qword ptr [rbp-48], 1
  jne .L822
  .L813x:
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov qword ptr [rbp-216], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-224], rax
  mov rdx, [rbp-216]
  mov rax, [rdx+8]
  mov qword ptr [rbp-232], rax
  mov rdi, [rbp-24]
  call vuna_Vuna_x46_Ir_x46_Model_x46_irDefName
  mov qword ptr [rbp-240], rax
  mov rdi, rax
  call vuna_Vuna_x46_Target_x46_Ocaml_x46_Decl_x46_valueName
  mov qword ptr [rbp-248], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-256], rax
  mov rdx, rax
  mov rax, [rdx+8]
  mov qword ptr [rbp-264], rax
  mov rax, [rbp-224]
  mov qword ptr [rbp-272], rax
  mov rdi, [rbp-264]
  mov rsi, rax
  call vuna_Vuna_x46_Target_x46_Ocaml_x46_Decl_x46_irTyText
  mov qword ptr [rbp-280], rax
  mov rax, [rbp-232]
  mov qword ptr [rbp-288], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-296], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-248]
  mov rdx, [rbp-296]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-280]
  mov rdx, [rbp-296]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-288]
  mov rdx, [rbp-296]
  mov qword ptr [rdx+24], rax
  mov qword ptr [rbp-304], rdx
  mov rax, [rbp-16]
  mov qword ptr [rbp-312], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-320], rax
  mov rax, [rbp-304]
  mov rdx, [rbp-320]
  mov qword ptr [rdx], rax
  mov rax, [rbp-312]
  mov rdx, [rbp-320]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-328], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-336], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-328]
  mov rdx, [rbp-336]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L823
  .L822:
  call rt_trap_impossible
  .L823:
  .L814:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Target_x46_Ocaml_x46_Term_x46_genGroupDefs_lam828
vuna_Vuna_x46_Target_x46_Ocaml_x46_Term_x46_genGroupDefs_lam828:
  push rbp
  mov rbp, rsp
  sub rsp, 144
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-32], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov rax, [rdi+24]
  mov qword ptr [rbp-24], rax
  mov qword ptr [rbp-40], rsi
  mov rdx, rsi
  mov rax, [rdx]
  mov qword ptr [rbp-48], rax
  mov rdx, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-56], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-64], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-72], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-80], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov rdx, [rbp-80]
  mov qword ptr [rdx], rax
  mov rax, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov rdx, [rbp-80]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-80], 0
  mov qword ptr [rbp-88], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-96], rax
  call rt_alloc32
  mov qword ptr [rbp-104], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov rdx, [rbp-104]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-96]
  mov qword ptr [rbp-96], 0
  mov rdx, [rbp-104]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-104], 0
  mov qword ptr [rbp-112], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-120], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-128], rax
  mov rax, [rbp-112]
  mov qword ptr [rbp-112], 0
  mov rdx, [rbp-128]
  mov qword ptr [rdx], rax
  mov rax, [rbp-120]
  mov qword ptr [rbp-120], 0
  mov rdx, [rbp-128]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-128], 0
  mov qword ptr [rbp-136], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-144], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-136]
  mov qword ptr [rbp-136], 0
  mov rdx, [rbp-144]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Target_x46_Ocaml_x46_Term_x46_genGroupDefs_lam827
vuna_Vuna_x46_Target_x46_Ocaml_x46_Term_x46_genGroupDefs_lam827:
  push rbp
  mov rbp, rsp
  sub rsp, 80
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-32], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov rax, [rdi+24]
  mov qword ptr [rbp-24], rax
  mov qword ptr [rbp-40], rsi
  mov rdx, rsi
  mov rax, [rdx]
  mov qword ptr [rbp-48], rax
  mov rdx, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-56], rax
  mov rdi, rax
  mov qword ptr [rbp-56], 0
  mov rsi, [rbp-24]
  mov qword ptr [rbp-24], 0
  call vuna_Vuna_x46_Target_x46_Ocaml_x46_Term_x46_genGroupDefs
  mov qword ptr [rbp-64], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-72], rax
  lea rax, [rip + vuna_Vuna_x46_Target_x46_Ocaml_x46_Term_x46_genGroupDefs_lam828]
  mov rdx, [rbp-72]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-72]
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov rdx, [rbp-72]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rdx, [rbp-72]
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  mov qword ptr [rbp-72], 0
  mov qword ptr [rbp-80], rax
  mov rdi, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Common_x46_bind
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Target_x46_Ocaml_x46_Term_x46_genGroupDefs
vuna_Vuna_x46_Target_x46_Ocaml_x46_Term_x46_genGroupDefs:
  push rbp
  mov rbp, rsp
  sub rsp, 128
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L824:
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 1
  jne .L825
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-48], rax
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-56], rax
  mov rdi, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov rsi, [rbp-48]
  call vuna_Vuna_x46_Target_x46_Ocaml_x46_Term_x46_genDef
  mov qword ptr [rbp-64], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-72], rax
  lea rax, [rip + vuna_Vuna_x46_Target_x46_Ocaml_x46_Term_x46_genGroupDefs_lam827]
  mov rdx, [rbp-72]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-72]
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rdx, [rbp-72]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov rdx, [rbp-72]
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  mov qword ptr [rbp-72], 0
  mov qword ptr [rbp-80], rax
  mov rdi, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Common_x46_bind
  .L825:
  cmp qword ptr [rbp-40], 0
  jne .L829
  .L825x:
  call rt_alloc16
  mov qword ptr [rbp-88], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  mov qword ptr [rbp-88], 0
  mov qword ptr [rbp-96], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-104], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-112], rax
  mov rax, [rbp-96]
  mov qword ptr [rbp-96], 0
  mov rdx, [rbp-112]
  mov qword ptr [rdx], rax
  mov rax, [rbp-104]
  mov qword ptr [rbp-104], 0
  mov rdx, [rbp-112]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-112], 0
  mov qword ptr [rbp-120], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-128], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-120]
  mov qword ptr [rbp-120], 0
  mov rdx, [rbp-128]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-128], 0
  jmp .L830
  .L829:
  call rt_trap_impossible
  .L830:
  .L826:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Target_x46_Ocaml_x46_Term_x46_renderDefOf
vuna_Vuna_x46_Target_x46_Ocaml_x46_Term_x46_renderDefOf:
  push rbp
  mov rbp, rsp
  sub rsp, 96
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L831:
  mov rax, [rbp-16]
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-32], rax
  cmp qword ptr [rbp-32], 1
  jne .L832
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov qword ptr [rbp-40], rax
  mov rdx, [rbp-24]
  mov rax, [rdx+16]
  mov qword ptr [rbp-48], rax
  mov rdx, [rbp-24]
  mov rax, [rdx+24]
  mov qword ptr [rbp-56], rax
  lea rax, [rip + .Llit_201]
  mov qword ptr [rbp-64], rax
  mov rsi, [rbp-40]
  mov rdi, rax
  call rt_str_concat
  mov qword ptr [rbp-64], rax
  lea rax, [rip + .Llit_202]
  mov rsi, rax
  mov rdi, [rbp-64]
  call rt_str_concat
  mov qword ptr [rbp-64], rax
  mov rsi, [rbp-48]
  mov rdi, rax
  call rt_str_concat
  mov qword ptr [rbp-64], rax
  lea rax, [rip + .Llit_89]
  mov rsi, rax
  mov rdi, [rbp-64]
  call rt_str_concat
  mov qword ptr [rbp-64], rax
  mov rdi, [rbp-56]
  call vuna_Vuna_x46_Target_x46_Ocaml_x46_Decl_x46_ocamlString
  mov rsi, rax
  mov rdi, [rbp-64]
  call rt_str_concat
  mov qword ptr [rbp-64], rax
  jmp .L833
  .L832:
  cmp qword ptr [rbp-32], 0
  jne .L834
  .L832x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov qword ptr [rbp-72], rax
  mov rdx, [rbp-24]
  mov rax, [rdx+16]
  mov qword ptr [rbp-80], rax
  mov rax, [rbp-72]
  mov qword ptr [rbp-88], rax
  lea rax, [rip + .Llit_89]
  mov rsi, rax
  mov rdi, [rbp-88]
  call rt_str_concat
  mov qword ptr [rbp-88], rax
  mov rdi, [rbp-80]
  call vuna_Vuna_x46_Target_x46_Ocaml_x46_Render_x46_renderTerm
  mov rsi, rax
  mov rdi, [rbp-88]
  call rt_str_concat
  mov qword ptr [rbp-88], rax
  jmp .L835
  .L834:
  call rt_trap_impossible
  .L835:
  .L833:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Target_x46_Ocaml_x46_Term_x46_bindFirstOf
vuna_Vuna_x46_Target_x46_Ocaml_x46_Term_x46_bindFirstOf:
  push rbp
  mov rbp, rsp
  sub rsp, 64
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  .L836:
  mov rax, [rbp-32]
  mov qword ptr [rbp-40], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-48], rax
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov qword ptr [rbp-56], rax
  mov rdi, [rbp-16]
  mov rsi, [rbp-48]
  call vuna_Vuna_x46_Target_x46_Ocaml_x46_Term_x46_lineDirectiveOf
  mov qword ptr [rbp-64], rax
  mov rdi, [rbp-24]
  mov rsi, [rbp-48]
  call vuna_Vuna_x46_Target_x46_Ocaml_x46_Term_x46_bindKeywordOf
  mov rsi, rax
  mov rdi, [rbp-64]
  call rt_str_concat
  mov qword ptr [rbp-64], rax
  mov rdi, [rbp-56]
  call vuna_Vuna_x46_Target_x46_Ocaml_x46_Term_x46_renderDefOf
  mov rsi, rax
  mov rdi, [rbp-64]
  call rt_str_concat
  mov qword ptr [rbp-64], rax
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Target_x46_Ocaml_x46_Term_x46_bindAndOf
vuna_Vuna_x46_Target_x46_Ocaml_x46_Term_x46_bindAndOf:
  push rbp
  mov rbp, rsp
  sub rsp, 64
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L837:
  mov rax, [rbp-24]
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-48], rax
  mov rdi, [rbp-16]
  mov rsi, [rbp-40]
  call vuna_Vuna_x46_Target_x46_Ocaml_x46_Term_x46_lineDirectiveOf
  mov qword ptr [rbp-56], rax
  lea rax, [rip + .Llit_203]
  mov rsi, rax
  mov rdi, [rbp-56]
  call rt_str_concat
  mov qword ptr [rbp-56], rax
  mov rdi, [rbp-48]
  call vuna_Vuna_x46_Target_x46_Ocaml_x46_Term_x46_renderDefOf
  mov rsi, rax
  mov rdi, [rbp-56]
  call rt_str_concat
  mov qword ptr [rbp-56], rax
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_gv_Vuna_x46_Target_x46_Ocaml_x46_Term_x46_bindAndOf
vuna_gv_Vuna_x46_Target_x46_Ocaml_x46_Term_x46_bindAndOf:
  mov rdi, rsi
  mov rsi, rdx
  jmp vuna_Vuna_x46_Target_x46_Ocaml_x46_Term_x46_bindAndOf
.globl vuna_Vuna_x46_Target_x46_Ocaml_x46_Term_x46_bindGroupOf
vuna_Vuna_x46_Target_x46_Ocaml_x46_Term_x46_bindGroupOf:
  push rbp
  mov rbp, rsp
  sub rsp, 144
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  .L838:
  mov rax, [rbp-32]
  mov qword ptr [rbp-40], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-48], rax
  cmp qword ptr [rbp-48], 1
  jne .L839
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov qword ptr [rbp-56], rax
  mov rdx, [rbp-40]
  mov rax, [rdx+16]
  mov qword ptr [rbp-64], rax
  lea rax, [rip + .Llit_144]
  mov qword ptr [rbp-72], rax
  mov rdi, [rbp-16]
  mov rsi, [rbp-24]
  mov rdx, [rbp-56]
  call vuna_Vuna_x46_Target_x46_Ocaml_x46_Term_x46_bindFirstOf
  mov qword ptr [rbp-80], rax
  lea rax, [rip + vuna_static_vuna_gv_Vuna_x46_Target_x46_Ocaml_x46_Term_x46_bindAndOf_2]
  mov qword ptr [rbp-88], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-96], rax
  mov rax, [rbp-88]
  mov rax, [rax+8]
  cmp rax, 1
  jne .L841
  mov rsi, [rbp-96]
  mov rdi, [rbp-88]
  mov r11, [rdi]
  call r11
  jmp .L842
  .L841:
  sub rsp, 8
  mov rax, [rbp-96]
  push rax
  mov rdx, rsp
  mov rsi, 1
  mov rdi, [rbp-88]
  call rt_apply
  add rsp, 16
  .L842:
  mov qword ptr [rbp-104], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-112], rax
  mov rdi, [rbp-104]
  mov rsi, rax
  call vuna_Base_x46_Data_x46_List_x46_map
  mov qword ptr [rbp-120], rax
  call rt_alloc32
  mov qword ptr [rbp-128], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-80]
  mov rdx, [rbp-128]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-120]
  mov rdx, [rbp-128]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-136], rax
  mov rdi, [rbp-72]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Target_x46_Ocaml_x46_Render_x46_joinWith
  .L839:
  cmp qword ptr [rbp-48], 0
  jne .L843
  .L839x:
  lea rax, [rip + .Llit_41]
  jmp .L844
  .L843:
  call rt_trap_impossible
  .L844:
  .L840:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Target_x46_Ocaml_x46_Term_x46_genGroup_lam853
vuna_Vuna_x46_Target_x46_Ocaml_x46_Term_x46_genGroup_lam853:
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-24], rsi
  mov rdi, rsi
  call vuna_Base_x46_Data_x46_Tuple_x46_Ops_x46_secondOf
  mov qword ptr [rbp-32], rax
  mov rdi, rax
  call vuna_Vuna_x46_Target_x46_Ocaml_x46_Term_x46_renderDefOf
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Target_x46_Ocaml_x46_Term_x46_genGroup_lam846
vuna_Vuna_x46_Target_x46_Ocaml_x46_Term_x46_genGroup_lam846:
  push rbp
  mov rbp, rsp
  sub rsp, 320
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-128], 0
  mov qword ptr [rbp-96], 0
  mov qword ptr [rbp-88], 0
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-24], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov qword ptr [rbp-32], rsi
  mov rdx, rsi
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-48], rax
  mov rdi, [rbp-16]
  call vuna_Vuna_x46_Ir_x46_Model_x46_irGroupDefs
  mov qword ptr [rbp-64], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-72], rax
  cmp qword ptr [rbp-72], 1
  jne .L847
  mov rdx, [rbp-64]
  mov rax, [rdx+8]
  mov qword ptr [rbp-80], rax
  mov rdx, [rbp-64]
  mov rdx, [rdx+16]
  mov rax, [rdx]
  mov qword ptr [rbp-104], rax
  cmp qword ptr [rbp-104], 0
  jne .L849
  mov rdi, [rbp-80]
  call vuna_Vuna_x46_Ir_x46_Model_x46_irDefExtern
  mov qword ptr [rbp-112], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-120], rax
  cmp qword ptr [rbp-120], 1
  jne .L851
  mov rdx, [rbp-112]
  mov rax, [rdx+8]
  lea rax, [rip + .Llit_144]
  mov qword ptr [rbp-136], rax
  lea rax, [rip + vuna_static_vuna_Vuna_x46_Target_x46_Ocaml_x46_Term_x46_genGroup_lam853_1]
  mov qword ptr [rbp-144], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-152], rax
  mov rdi, [rbp-144]
  mov rsi, rax
  call vuna_Base_x46_Data_x46_List_x46_map
  mov qword ptr [rbp-160], rax
  mov rdi, [rbp-136]
  mov rsi, rax
  call vuna_Vuna_x46_Target_x46_Ocaml_x46_Render_x46_joinWith
  mov qword ptr [rbp-168], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-176], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-184], rax
  mov rax, [rbp-168]
  mov rdx, [rbp-184]
  mov qword ptr [rdx], rax
  mov rax, [rbp-176]
  mov rdx, [rbp-184]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-192], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-200], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-192]
  mov rdx, [rbp-200]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L852
  .L851:
  cmp qword ptr [rbp-120], 0
  jne .L854
  mov rdi, [rbp-48]
  mov rsi, [rbp-16]
  mov rdx, [rbp-40]
  call vuna_Vuna_x46_Target_x46_Ocaml_x46_Term_x46_bindGroupOf
  mov qword ptr [rbp-208], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-216], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-224], rax
  mov rax, [rbp-208]
  mov rdx, [rbp-224]
  mov qword ptr [rdx], rax
  mov rax, [rbp-216]
  mov rdx, [rbp-224]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-232], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-240], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-232]
  mov rdx, [rbp-240]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L855
  .L854:
  call rt_trap_impossible
  .L855:
  .L852:
  jmp .L850
  .L849:
  mov rdi, [rbp-48]
  mov rsi, [rbp-16]
  mov rdx, [rbp-40]
  call vuna_Vuna_x46_Target_x46_Ocaml_x46_Term_x46_bindGroupOf
  mov qword ptr [rbp-248], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-256], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-264], rax
  mov rax, [rbp-248]
  mov rdx, [rbp-264]
  mov qword ptr [rdx], rax
  mov rax, [rbp-256]
  mov rdx, [rbp-264]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-272], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-280], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-272]
  mov rdx, [rbp-280]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  .L850:
  jmp .L848
  .L847:
  mov rdi, [rbp-48]
  mov rsi, [rbp-16]
  mov rdx, [rbp-40]
  call vuna_Vuna_x46_Target_x46_Ocaml_x46_Term_x46_bindGroupOf
  mov qword ptr [rbp-288], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-296], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-304], rax
  mov rax, [rbp-288]
  mov rdx, [rbp-304]
  mov qword ptr [rdx], rax
  mov rax, [rbp-296]
  mov rdx, [rbp-304]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-312], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-320], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-312]
  mov rdx, [rbp-320]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  .L848:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Target_x46_Ocaml_x46_Term_x46_genGroup
vuna_Vuna_x46_Target_x46_Ocaml_x46_Term_x46_genGroup:
  push rbp
  mov rbp, rsp
  sub rsp, 64
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L845:
  mov rax, [rbp-16]
  mov qword ptr [rbp-32], rax
  mov rdi, [rbp-24]
  call vuna_Vuna_x46_Ir_x46_Model_x46_irGroupDefs
  mov qword ptr [rbp-40], rax
  mov rdi, [rbp-32]
  mov rsi, rax
  call vuna_Vuna_x46_Target_x46_Ocaml_x46_Term_x46_genGroupDefs
  mov qword ptr [rbp-48], rax
  call rt_alloc32
  mov qword ptr [rbp-56], rax
  lea rax, [rip + vuna_Vuna_x46_Target_x46_Ocaml_x46_Term_x46_genGroup_lam846]
  mov rdx, [rbp-56]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-56]
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-24]
  mov rdx, [rbp-56]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-64], rax
  mov rdi, [rbp-48]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Common_x46_bind
.globl vuna_Vuna_x46_Target_x46_Ocaml_x46_Term_x46_genGroups_lam860
vuna_Vuna_x46_Target_x46_Ocaml_x46_Term_x46_genGroups_lam860:
  push rbp
  mov rbp, rsp
  sub rsp, 112
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-24], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov qword ptr [rbp-32], rsi
  mov rdx, rsi
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-48], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-56], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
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
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-88], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-96], rax
  mov rax, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov rdx, [rbp-96]
  mov qword ptr [rdx], rax
  mov rax, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov rdx, [rbp-96]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-96], 0
  mov qword ptr [rbp-104], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-112], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-104]
  mov qword ptr [rbp-104], 0
  mov rdx, [rbp-112]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Target_x46_Ocaml_x46_Term_x46_genGroups_lam859
vuna_Vuna_x46_Target_x46_Ocaml_x46_Term_x46_genGroups_lam859:
  push rbp
  mov rbp, rsp
  sub rsp, 80
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-80], 0
  mov qword ptr [rbp-24], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov qword ptr [rbp-32], rsi
  mov rdx, rsi
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-48], rax
  mov rdi, rax
  mov qword ptr [rbp-48], 0
  mov rsi, [rbp-16]
  mov qword ptr [rbp-16], 0
  call vuna_Vuna_x46_Target_x46_Ocaml_x46_Term_x46_genGroups
  mov qword ptr [rbp-56], rax
  call rt_alloc32
  mov qword ptr [rbp-64], rax
  lea rax, [rip + vuna_Vuna_x46_Target_x46_Ocaml_x46_Term_x46_genGroups_lam860]
  mov rdx, [rbp-64]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-64]
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rdx, [rbp-64]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-72], rax
  mov rdi, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Common_x46_bind
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Target_x46_Ocaml_x46_Term_x46_genGroups
vuna_Vuna_x46_Target_x46_Ocaml_x46_Term_x46_genGroups:
  push rbp
  mov rbp, rsp
  sub rsp, 128
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L856:
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 1
  jne .L857
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-48], rax
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-56], rax
  mov rdi, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov rsi, [rbp-48]
  mov qword ptr [rbp-48], 0
  call vuna_Vuna_x46_Target_x46_Ocaml_x46_Term_x46_genGroup
  mov qword ptr [rbp-64], rax
  call rt_alloc32
  mov qword ptr [rbp-72], rax
  lea rax, [rip + vuna_Vuna_x46_Target_x46_Ocaml_x46_Term_x46_genGroups_lam859]
  mov rdx, [rbp-72]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-72]
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov rdx, [rbp-72]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-72], 0
  mov qword ptr [rbp-80], rax
  mov rdi, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Common_x46_bind
  .L857:
  cmp qword ptr [rbp-40], 0
  jne .L861
  .L857x:
  call rt_alloc16
  mov qword ptr [rbp-88], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  mov qword ptr [rbp-88], 0
  mov qword ptr [rbp-96], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-104], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-112], rax
  mov rax, [rbp-96]
  mov qword ptr [rbp-96], 0
  mov rdx, [rbp-112]
  mov qword ptr [rdx], rax
  mov rax, [rbp-104]
  mov qword ptr [rbp-104], 0
  mov rdx, [rbp-112]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-112], 0
  mov qword ptr [rbp-120], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-128], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-120]
  mov qword ptr [rbp-120], 0
  mov rdx, [rbp-128]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-128], 0
  jmp .L862
  .L861:
  call rt_trap_impossible
  .L862:
  .L858:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Target_x46_Ocaml_x46_Term_x46_foldHandlers
vuna_Vuna_x46_Target_x46_Ocaml_x46_Term_x46_foldHandlers:
  push rbp
  mov rbp, rsp
  sub rsp, 112
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-112], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  .L863:
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-40], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-48], rax
  cmp qword ptr [rbp-48], 1
  jne .L864
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov qword ptr [rbp-56], rax
  mov rdx, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-64], rax
  mov rdi, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov rsi, [rbp-56]
  call vuna_Vuna_x46_Target_x46_Ocaml_x46_Term_x46_genValueRef
  mov qword ptr [rbp-72], rax
  mov rdi, rax
  call vuna_Base_x46_Data_x46_Tuple_x46_Ops_x46_secondOf
  mov qword ptr [rbp-16], rax
  lea rax, [rip + .Llit_47]
  mov qword ptr [rbp-80], rax
  mov rdi, [rbp-72]
  call vuna_Base_x46_Data_x46_Tuple_x46_Ops_x46_firstOf
  mov rsi, rax
  mov rdi, [rbp-80]
  mov qword ptr [rbp-80], 0
  call rt_str_concat
  mov qword ptr [rbp-80], rax
  lea rax, [rip + .Llit_108]
  mov rsi, rax
  mov rdi, [rbp-80]
  mov qword ptr [rbp-80], 0
  call rt_str_concat
  mov qword ptr [rbp-80], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rsi, rax
  mov rdi, [rbp-80]
  mov qword ptr [rbp-80], 0
  call rt_str_concat
  mov qword ptr [rbp-80], rax
  lea rax, [rip + .Llit_49]
  mov rsi, rax
  mov rdi, [rbp-80]
  mov qword ptr [rbp-80], 0
  call rt_str_concat
  mov qword ptr [rbp-80], rax
  mov qword ptr [rbp-24], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-32], rax
  jmp .L863
  .L864:
  cmp qword ptr [rbp-48], 0
  jne .L866
  .L864x:
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-88], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-96], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-104], rax
  mov rax, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov rdx, [rbp-104]
  mov qword ptr [rdx], rax
  mov rax, [rbp-96]
  mov qword ptr [rbp-96], 0
  mov rdx, [rbp-104]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-104], 0
  jmp .L867
  .L866:
  call rt_trap_impossible
  .L867:
  .L865:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Target_x46_Ocaml_x46_Term_x46_hookText
vuna_Vuna_x46_Target_x46_Ocaml_x46_Term_x46_hookText:
  push rbp
  mov rbp, rsp
  sub rsp, 64
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  .L868:
  mov rax, [rbp-32]
  test rax, rax
  je .L869
  lea rax, [rip + .Llit_206]
  mov qword ptr [rbp-40], rax
  mov rsi, [rbp-16]
  mov rdi, rax
  call rt_str_concat
  mov qword ptr [rbp-40], rax
  lea rax, [rip + .Llit_207]
  mov rsi, rax
  mov rdi, [rbp-40]
  call rt_str_concat
  mov qword ptr [rbp-40], rax
  mov rsi, [rbp-24]
  mov rdi, rax
  call rt_str_concat
  mov qword ptr [rbp-40], rax
  lea rax, [rip + .Llit_168]
  mov rsi, rax
  mov rdi, [rbp-40]
  call rt_str_concat
  mov qword ptr [rbp-40], rax
  jmp .L870
  .L869:
  lea rax, [rip + .Llit_208]
  mov qword ptr [rbp-48], rax
  mov rsi, [rbp-24]
  mov rdi, rax
  call rt_str_concat
  mov qword ptr [rbp-48], rax
  lea rax, [rip + .Llit_49]
  mov rsi, rax
  mov rdi, [rbp-48]
  call rt_str_concat
  mov qword ptr [rbp-48], rax
  .L870:
  mov qword ptr [rbp-56], rax
  lea rax, [rip + .Llit_204]
  mov qword ptr [rbp-64], rax
  mov rsi, [rbp-56]
  mov rdi, rax
  call rt_str_concat
  mov qword ptr [rbp-64], rax
  lea rax, [rip + .Llit_205]
  mov rsi, rax
  mov rdi, [rbp-64]
  call rt_str_concat
  mov qword ptr [rbp-64], rax
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Target_x46_Ocaml_x46_Term_x46_genEntryHook_lam872
vuna_Vuna_x46_Target_x46_Ocaml_x46_Term_x46_genEntryHook_lam872:
  push rbp
  mov rbp, rsp
  sub rsp, 368
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-136], 0
  mov qword ptr [rbp-32], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov rax, [rdi+24]
  mov qword ptr [rbp-24], rax
  mov qword ptr [rbp-40], rsi
  mov rdx, rsi
  mov rax, [rdx]
  mov qword ptr [rbp-48], rax
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov qword ptr [rbp-56], rax
  mov rdi, [rbp-16]
  call vuna_Vuna_x46_Ir_x46_Model_x46_irEntryIsActionOf
  test rax, rax
  je .L873
  mov rdi, [rbp-16]
  call vuna_Vuna_x46_Ir_x46_Model_x46_irEntryRunMainOf
  mov qword ptr [rbp-64], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-72], rax
  cmp qword ptr [rbp-72], 0
  jne .L875
  lea rax, [rip + .Llit_209]
  mov qword ptr [rbp-80], rax
  mov rdi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Diagnostic_x46_icInternal
  .L875:
  cmp qword ptr [rbp-72], 1
  jne .L877
  mov rdx, [rbp-64]
  mov rax, [rdx+8]
  mov qword ptr [rbp-88], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-96], rax
  mov rdi, [rbp-16]
  call vuna_Vuna_x46_Ir_x46_Model_x46_irEntryMainOf
  mov qword ptr [rbp-104], rax
  mov rdi, [rbp-96]
  mov rsi, rax
  call vuna_Vuna_x46_Target_x46_Ocaml_x46_Term_x46_genValueRef
  mov qword ptr [rbp-112], rax
  mov rdi, rax
  call vuna_Base_x46_Data_x46_Tuple_x46_Ops_x46_secondOf
  mov qword ptr [rbp-120], rax
  mov rdi, rax
  mov rsi, [rbp-88]
  call vuna_Vuna_x46_Target_x46_Ocaml_x46_Term_x46_genValueRef
  mov qword ptr [rbp-128], rax
  mov rdi, rax
  call vuna_Base_x46_Data_x46_Tuple_x46_Ops_x46_secondOf
  mov qword ptr [rbp-144], rax
  mov rdi, [rbp-112]
  call vuna_Base_x46_Data_x46_Tuple_x46_Ops_x46_firstOf
  mov qword ptr [rbp-152], rax
  mov rdi, [rbp-16]
  call vuna_Vuna_x46_Ir_x46_Model_x46_irEntryHandlersOf
  mov qword ptr [rbp-160], rax
  mov rdi, [rbp-144]
  mov rsi, [rbp-152]
  mov rdx, rax
  call vuna_Vuna_x46_Target_x46_Ocaml_x46_Term_x46_foldHandlers
  mov qword ptr [rbp-168], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-176], rax
  mov rdx, [rbp-168]
  mov rax, [rdx+8]
  mov qword ptr [rbp-184], rax
  lea rax, [rip + .Llit_210]
  mov qword ptr [rbp-192], rax
  mov rdi, [rbp-128]
  call vuna_Base_x46_Data_x46_Tuple_x46_Ops_x46_firstOf
  mov rsi, rax
  mov rdi, [rbp-192]
  call rt_str_concat
  mov qword ptr [rbp-192], rax
  lea rax, [rip + .Llit_108]
  mov rsi, rax
  mov rdi, [rbp-192]
  call rt_str_concat
  mov qword ptr [rbp-192], rax
  mov rsi, [rbp-176]
  mov rdi, rax
  call rt_str_concat
  mov qword ptr [rbp-192], rax
  lea rax, [rip + .Llit_49]
  mov rsi, rax
  mov rdi, [rbp-192]
  call rt_str_concat
  mov qword ptr [rbp-192], rax
  mov qword ptr [rbp-200], rax
  mov rdi, [rbp-48]
  call vuna_Vuna_x46_Target_x46_Ocaml_x46_Render_x46_renderTerm
  mov qword ptr [rbp-208], rax
  mov rax, [rbp-200]
  mov qword ptr [rbp-216], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-224], rax
  mov rdi, [rbp-208]
  mov rsi, [rbp-216]
  mov rdx, rax
  call vuna_Vuna_x46_Target_x46_Ocaml_x46_Term_x46_hookText
  mov qword ptr [rbp-232], rax
  mov rax, [rbp-184]
  mov qword ptr [rbp-240], rax
  mov rdx, rax
  mov rax, [rdx+16]
  mov qword ptr [rbp-248], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-256], rax
  mov rax, [rbp-232]
  mov rdx, [rbp-256]
  mov qword ptr [rdx], rax
  mov rax, [rbp-248]
  mov rdx, [rbp-256]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-264], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-272], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-264]
  mov rdx, [rbp-272]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L878
  .L877:
  call rt_trap_impossible
  .L878:
  .L876:
  jmp .L874
  .L873:
  mov rax, [rbp-56]
  mov qword ptr [rbp-280], rax
  mov rdi, [rbp-16]
  call vuna_Vuna_x46_Ir_x46_Model_x46_irEntryMainOf
  mov qword ptr [rbp-288], rax
  mov rdi, [rbp-280]
  mov rsi, rax
  call vuna_Vuna_x46_Target_x46_Ocaml_x46_Term_x46_genValueRef
  mov qword ptr [rbp-296], rax
  mov rdi, [rbp-48]
  call vuna_Vuna_x46_Target_x46_Ocaml_x46_Render_x46_renderTerm
  mov qword ptr [rbp-304], rax
  mov rdi, [rbp-296]
  call vuna_Base_x46_Data_x46_Tuple_x46_Ops_x46_firstOf
  mov qword ptr [rbp-312], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-320], rax
  mov rdi, [rbp-304]
  mov rsi, [rbp-312]
  mov rdx, rax
  call vuna_Vuna_x46_Target_x46_Ocaml_x46_Term_x46_hookText
  mov qword ptr [rbp-328], rax
  mov rdi, [rbp-296]
  call vuna_Base_x46_Data_x46_Tuple_x46_Ops_x46_secondOf
  mov qword ptr [rbp-336], rax
  mov rdx, rax
  mov rax, [rdx+16]
  mov qword ptr [rbp-344], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-352], rax
  mov rax, [rbp-328]
  mov rdx, [rbp-352]
  mov qword ptr [rdx], rax
  mov rax, [rbp-344]
  mov rdx, [rbp-352]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-360], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-368], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-360]
  mov rdx, [rbp-368]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  .L874:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Target_x46_Ocaml_x46_Term_x46_genEntryHook
vuna_Vuna_x46_Target_x46_Ocaml_x46_Term_x46_genEntryHook:
  push rbp
  mov rbp, rsp
  sub rsp, 80
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  .L871:
  mov rax, [rbp-16]
  mov qword ptr [rbp-40], rax
  mov rdi, [rbp-24]
  call vuna_Vuna_x46_Ir_x46_Model_x46_irEntryShowOf
  mov qword ptr [rbp-48], rax
  mov rdi, [rbp-40]
  mov rsi, rax
  call vuna_Vuna_x46_Target_x46_Ocaml_x46_Term_x46_genIr
  mov qword ptr [rbp-56], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-64], rax
  lea rax, [rip + vuna_Vuna_x46_Target_x46_Ocaml_x46_Term_x46_genEntryHook_lam872]
  mov rdx, [rbp-64]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-64]
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-24]
  mov rdx, [rbp-64]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-32]
  mov rdx, [rbp-64]
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  mov qword ptr [rbp-72], rax
  mov rdi, [rbp-56]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Common_x46_bind
.section .note.GNU-stack,"",@progbits
