open Vuna_runtime
let () = dt_record_backtrace true
let () = dtp_perf_start ()
open Vuna_runtime
# 4 "/tmp/vuna-test-1796833182953367/sidecar-compiler_steps_native_104_ir_runtime_contract/p/cat.vuna"
let v_main = (try (String.concat "" ["a"; "b"; "c"]) with e -> dt_report_exn e (dt_get_raw_backtrace ()); exit 2)
let () =
  dt_record_backtrace true;
  dtp_perf_end ();
  try print_endline (dt_show_string (v_main))
  with e -> dt_report_exn e (dt_get_raw_backtrace ()); exit 2
