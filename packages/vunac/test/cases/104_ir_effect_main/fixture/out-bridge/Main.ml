open Vuna_runtime
let () = dt_record_backtrace true
let () = dtp_perf_start ()
open Vuna_runtime
# 2 "/tmp/vuna-test-1796833182953367/sidecar-compiler_steps_native_104_ir_runtime_contract/p/bridge.vuna"
let v_main = (try (Core.dtp_unpack "ab") with e -> dt_report_exn e (dt_get_raw_backtrace ()); exit 2)

# 2 "/tmp/vuna-test-1796833182953367/sidecar-compiler_steps_native_104_ir_runtime_contract/p/bridge.vuna"
let v__x64_vuna_x64_main_ushow = (fun (x : int Core.t_List) -> ((Core.v_show (Core.v_Show_u3e145ddacaf73fcb_uCore_x36_46_x36_List_ua Core.v_Show_u3e145ddacaf73fcb_uCore_x36_46_x36_Int)) x))
let () =
  dt_record_backtrace true;
  dtp_perf_end ();
  try print_endline (v__x64_vuna_x64_main_ushow (v_main))
  with e -> dt_report_exn e (dt_get_raw_backtrace ()); exit 2
