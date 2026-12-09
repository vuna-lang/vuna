open Vuna_runtime
let () = dt_record_backtrace true
let () = dtp_perf_start ()
open Vuna_runtime
# 2 "/tmp/vuna-test-1796833182953367/sidecar-compiler_steps_native_104_ir_runtime_contract/p/at.vuna"
let v_main = (try (let b = "abc" in let k = 1 in if k < 0 || k >= String.length b then -1 else Char.code (String.unsafe_get b k)) with e -> dt_report_exn e (dt_get_raw_backtrace ()); exit 2)
let () =
  dt_record_backtrace true;
  dtp_perf_end ();
  try print_endline (string_of_int (v_main))
  with e -> dt_report_exn e (dt_get_raw_backtrace ()); exit 2
