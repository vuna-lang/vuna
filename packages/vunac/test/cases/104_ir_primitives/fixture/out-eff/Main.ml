open Vuna_runtime
let () = dt_record_backtrace true
let () = dtp_perf_start ()
open Vuna_runtime
# 5 "/tmp/vuna-test-1796833182953367/sidecar-compiler_steps_native_104_ir_runtime_contract/p/eff.vuna"
let v_main = (try (Obj.repr ((fun dtb_u_u5 -> (let dtb_u_u8 = (((B_dEffect_dConsole.v_consolePrint_u_udirect "default") "x") dtb_u_u5) in (let dtb_u_u10 = 0 in dtb_u_u10))))) with e -> dt_report_exn e (dt_get_raw_backtrace ()); exit 2)
let () =
  dt_record_backtrace true;
  dtp_perf_start ();
  let r = try dtp_sched_main (fun () -> Core.v_runMain (B_dEffect_dConsole.v_runConsoleHost v_main)) with e -> dt_report_exn e (dt_get_raw_backtrace ()); exit 2 in
  dtp_perf_end ();
  print_endline (string_of_int r)
